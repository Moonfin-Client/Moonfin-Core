// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Ziada';

  @override
  String get animeMarkerMixed => 'Kilichochanganywa';

  @override
  String get animeMarkerAnimeCanon => 'Anime Asilia';

  @override
  String get animeMarkerMangaCanon => 'Manga Asilia';

  @override
  String get animeMarkerSubbed => 'Yenye Manukuu';

  @override
  String get animeMarkerDubbed => 'Sauti Iliyotafsiriwa';

  @override
  String get animeMarkerSubbedAndDubbed => 'Manukuu/Tafsiri ya Sauti';

  @override
  String get animeMarkerSubbedShort => 'Manukuu';

  @override
  String get animeMarkerDubbedShort => 'Tafsiri ya Sauti';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Manukuu/Sauti';

  @override
  String get animeMarkerPending => 'Inasubiri';

  @override
  String get animeMarkerRecap => 'Muhtasari';

  @override
  String get interfaceLanguage => 'Lugha ya Kiolesura';

  @override
  String get systemLanguageDefault => 'Chaguo-msingi la Mfumo';

  @override
  String get signIn => 'Ingia';

  @override
  String get signingIn => 'Inaingia...';

  @override
  String get empty => 'Tupu';

  @override
  String connectingToServer(String serverName) {
    return 'Inaunganisha kwenye $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Nenosiri';

  @override
  String get username => 'Jina la mtumiaji';

  @override
  String get email => 'Barua pepe';

  @override
  String get quickConnectInstruction =>
      'Ingiza msimbo huu kwenye dashibodi ya wavuti ya seva yako:';

  @override
  String get quickConnectScanHint =>
      'Au changanua msimbo huu kwa simu iliyoingia kwenye seva yako';

  @override
  String get quickConnectTapOrScanHint =>
      'Gusa ili uidhinishe kwenye kivinjari chako, au changanua msimbo huu kwa kifaa kingine';

  @override
  String get timesUpTitle => 'Muda umeisha';

  @override
  String get timesUpMessage => 'Akaunti hii haipatikani kwa sasa.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Akaunti ya $name haipatikani kwa sasa.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Inapatikana tena baada ya dakika $minutes',
      one: 'Inapatikana tena baada ya dakika 1',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Unaweza kuitumia tena leo saa $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Unaweza kuitumia tena kesho saa $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Unaweza kuitumia tena $day saa $time.';
  }

  @override
  String get waitingForAuthorization => 'Inasubiri idhini...';

  @override
  String get back => 'Nyuma';

  @override
  String get serverUnavailable => 'Seva haipatikani';

  @override
  String get loginFailed => 'Kuingia kumeshindwa';

  @override
  String get loginForbidden =>
      'Akaunti hii haiwezi kuingia sasa hivi. Huenda iko nje ya saa zake zinazoruhusiwa, imefungwa au imezimwa. Jaribu tena baadaye au muulize msimamizi.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect haipatikani: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect haipatikani ($status): $detail';
  }

  @override
  String get whosWatching => 'Nani anatazama?';

  @override
  String get signedInOnThisDevice => 'Ameingia kwenye kifaa hiki';

  @override
  String get pinRequired => 'PIN inahitajika';

  @override
  String get passwordRequired => 'Nenosiri linahitajika';

  @override
  String continueAsUser(String name) {
    return 'Endelea kama $name';
  }

  @override
  String switchToUser(String name) {
    return 'Hamia kwa $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Umeingia kama $user kwenye $server';
  }

  @override
  String get accountActive => 'Inayotumika';

  @override
  String get profilePictureChange => 'Badilisha picha';

  @override
  String get profilePictureRemove => 'Ondoa picha';

  @override
  String get profilePictureEditHint => 'Badilisha picha ya wasifu';

  @override
  String profilePictureUnsupported(String server) {
    return 'Picha hii haiwezi kutumika kama picha ya wasifu kwenye $server';
  }

  @override
  String get profilePictureFailed => 'Imeshindwa kusasisha picha ya wasifu';

  @override
  String get avatarPickerTitle => 'Chagua Avata';

  @override
  String get avatarPickerSubtitle =>
      'Hii itakuwa picha yako ya wasifu kwenye seva hii.';

  @override
  String get avatarPickerPeople => 'Watu';

  @override
  String get avatarPickerAnimals => 'Wanyama';

  @override
  String get avatarPickerUse => 'Tumia avata hii';

  @override
  String get avatarPickerUpdated => 'Picha ya wasifu imesasishwa';

  @override
  String get avatarPickerUploadPhoto => 'Pakia picha';

  @override
  String get avatarPickerNow => 'Sasa';

  @override
  String get avatarPickerNew => 'Mpya';

  @override
  String get avatarPickerYourPicture => 'Picha yako ya sasa';

  @override
  String get avatarPickerKeepCurrent => 'Baki na picha yako ya sasa';

  @override
  String get addUser => 'Ongeza Mtumiaji';

  @override
  String get selectServer => 'Chagua Seva';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin toleo $version';
  }

  @override
  String get savedServers => 'Seva Zilizohifadhiwa';

  @override
  String get discoveredServers => 'Seva Zilizogunduliwa';

  @override
  String get noneFound => 'Hakuna iliyopatikana';

  @override
  String get unableToConnectToServer => 'Imeshindwa kuunganisha kwenye seva';

  @override
  String get addServer => 'Ongeza Seva';

  @override
  String get embyConnect => 'Emby Unganisha';

  @override
  String get removeServer => 'Ondoa Seva';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Ondoa \"$serverName\" kutoka kwa seva zako?';
  }

  @override
  String get cancel => 'Ghairi';

  @override
  String get remove => 'Ondoa';

  @override
  String get connectToServer => 'Unganisha kwa Seva';

  @override
  String get serverAddress => 'Anwani ya Seva';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Unganisha';

  @override
  String get secureStorageUnavailable => 'Hifadhi Salama Haipatikani';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin haikuweza kufikia ufunguo wa mfumo wako. Kuingia kunaweza kuendelea, lakini hifadhi salama ya tokeni huenda isipatikane hadi ufunguo ufunguliwe.';

  @override
  String get ok => 'Sawa';

  @override
  String get settingsAppearanceTheme => 'Mandhari ya Programu';

  @override
  String get detailScreenStyle => 'Mtindo wa skrini ya maelezo';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasiki ni mpangilio asili wa Moonfin ulio katikati. Kisasa ni mpangilio wa kisinema unaojirekebisha.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Hutumika kwa muziki, vitabu na orodha za kucheza wakati muundo wa $themeName umewashwa';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasiki';

  @override
  String get detailScreenStyleModern => 'Kisasa';

  @override
  String get detailScreenStyleSpotlight => 'Mwangaza';

  @override
  String get spotlightMoreActions => 'Vitendo Zaidi';

  @override
  String get spotlightCastCrewStudios =>
      'Waigizaji, Timu ya Utayarishaji na Studio';

  @override
  String get spotlightChaptersExtras => 'Sura na Maudhui ya Ziada';

  @override
  String get spotlightFileDetails => 'Maelezo ya Faili';

  @override
  String get spotlightSimilarRecommendations => 'Zinazofanana na Mapendekezo';

  @override
  String get spotlightSeasonsEpisodes => 'Misimu na Vipindi';

  @override
  String get spotlightMoreEpisodes => 'Vipindi Zaidi';

  @override
  String get spotlightFilmography => 'Kazi za Filamu';

  @override
  String get spotlightCollectionsCard => 'Mikusanyiko';

  @override
  String get spotlightPlaylistOrder => 'Mpangilio wa Orodha ya Kucheza';

  @override
  String get spotlightMoviesAndShows => 'Filamu na Mifululizo';

  @override
  String get spotlightSimilarSeerr => 'Zinazofanana (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Mapendekezo (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'watu $count',
      one: 'mtu 1',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'taarifa $count',
      one: 'taarifa 1',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'lebo $count',
      one: 'lebo 1',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'studio $count',
      one: 'studio 1',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sura $count',
      one: 'sura 1',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nyongeza $count',
      one: 'nyongeza 1',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'misimu $count',
      one: 'msimu 1',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vipindi $count',
      one: 'kipindi 1',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'filamu $count',
      one: 'filamu 1',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mifululizo $count',
      one: 'mfululizo 1',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mikondo $count ya sauti',
      one: 'mkondo 1 wa sauti',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vipengele $count',
      one: 'kipengele 1',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'albamu $count',
      one: 'albamu 1',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mikusanyiko $count',
      one: 'mkusanyiko 1',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vipengele $count',
      one: 'kipengele 1',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Sahili';

  @override
  String get detailScreenStyleStage => 'Jukwaa';

  @override
  String get detailScreenStylePremiere => 'Onyesho la kwanza';

  @override
  String get detailScreenStyleQuickLook => 'Mwonekano wa Haraka';

  @override
  String get detailScreenStyleFrost => 'Barafu';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Fungua ukurasa kamili';

  @override
  String get quickLookBackToClose => 'Nyuma ili kufunga';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played kati ya $total';
  }

  @override
  String get expandedTabs => 'Vichupo Vilivyopanuliwa';

  @override
  String get expandedTabsSubtitle =>
      'Onyesha maudhui ya kichupo kiotomatiki unapovinjari vichupo. Zima ili kufungua na kufunga kila kichupo mwenyewe.';

  @override
  String get showTechnicalDetails => 'Onyesha Maelezo ya Kiufundi?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Onyesha maelezo ya kodeki, mwonekano, na mtiririko katika muhtasari wa bango';

  @override
  String get detailShowFullDate => 'Onyesha Tarehe Kamili';

  @override
  String get detailShowFullDateSubtitle =>
      'Onyesha tarehe kamili ya kutolewa au kuonyeshwa hewani badala ya mwaka pekee kwenye kurasa za maelezo';

  @override
  String get recommendationSystem => 'Mfumo wa Mapendekezo';

  @override
  String get recommendationSystemSubtitle =>
      'Tumia algoriti ya maktaba ya ndani ya Moonfin Recommends au Vipimo vya Ufanano vya TMDb mtandaoni. Kumbuka: Mapendekezo ya mtandaoni yanahitaji muunganisho wa Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Mapendekezo ya Seva';

  @override
  String get recommendationSystemTmdb => 'Ufanano wa TMDb';

  @override
  String get recommendationSystemHybrid => 'Mseto';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Tumia Kikomo cha Ukadiriaji wa Wazazi?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Punguza mapendekezo ya Moonfin Recommends kulingana na ukadiriaji wa wazazi wa maudhui lengwa';

  @override
  String get interfaceStyle => 'Mtindo wa Kiolesura';

  @override
  String get interfaceStyleSubtitle =>
      'Kiotomatiki hulingana na kifaa chako. Chagua Apple au Material ili kulazimisha muonekano.';

  @override
  String get appIcon => 'Aikoni ya Programu';

  @override
  String get appIconClassic => 'Klasiki';

  @override
  String get appIconDeepSea => 'Bahari ya Kina';

  @override
  String get appIconPearl => 'Lulu';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'Machweo';

  @override
  String get appIconEmber => 'Kaa la Moto';

  @override
  String get appIconLagoon => 'Laguni';

  @override
  String get appIconGilded => 'Dhahabu';

  @override
  String get appIconNeon => 'Neon';

  @override
  String get appIconGraphite => 'Grafiti';

  @override
  String get appIconBlossom => 'Mchanuo';

  @override
  String get appIconStarlight => 'Nuru ya Nyota';

  @override
  String get appIconAndroidCloses =>
      'Moonfin itafungwa ili kubadilisha aikoni yake. Ifungue tena kupitia aikoni mpya.';

  @override
  String get interfaceStyleAutomatic => 'Kiotomatiki';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Muundo wa Kiolesura';

  @override
  String get interfaceLayoutSubtitle =>
      'Batilisha muundo uliotambuliwa iwapo kifaa hiki hakitambuliwi ipasavyo. Anzisha upya Moonfin ili mabadiliko yaanze kutumika.';

  @override
  String get interfaceLayoutAutomatic => 'Kiotomatiki';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Eneo-kazi';

  @override
  String get interfaceLayoutPhone => 'Simu';

  @override
  String get glassQuality => 'Ubora wa Glass';

  @override
  String get oledMode => 'Hali ya OLED';

  @override
  String get oledModeSubtitle =>
      'Zidisha weusi na uboreshe picha. Bora zaidi kwenye skrini za OLED.';

  @override
  String get oledModeSubtle => 'Nyepesi';

  @override
  String get oledModeVivid => 'Ng\'avu';

  @override
  String get glassQualitySubtitle =>
      'Otomatiki huchagua athari bora ya glass kwa kifaa hiki. Kamili hulazimisha ukungu halisi; Iliyopunguzwa hutumia glass nyepesi inayookoa nguvu ya GPU.';

  @override
  String get glassQualityAuto => 'Otomatiki';

  @override
  String get glassQualityFull => 'Kamili';

  @override
  String get glassQualityReduced => 'Iliyopunguzwa';

  @override
  String get performanceMode => 'Utendaji';

  @override
  String get performanceModeSubtitle =>
      'Otomatiki hupima uwezo wa kifaa hiki na kupunguza matumizi kwenye vifaa vyenye kumbukumbu ndogo, hivyo kuweka picha chache kwenye kumbukumbu na kuonyesha vionjo kama picha tuli. Huanza kutumika kikamilifu programu ikifunguliwa tena.';

  @override
  String get performanceModeAuto => 'Otomatiki';

  @override
  String get performanceModeStandard => 'Kawaida';

  @override
  String get performanceModeReduced => 'Iliyopunguzwa';

  @override
  String get rendererMode => 'Kichakata Picha';

  @override
  String get rendererModeSubtitle =>
      'Otomatiki hutumia Impeller kwenye vifaa vyenye uwezo wa kuiendesha kwa ulaini na Skia kwingine kote. Chagua Skia iwapo uhuishaji au video vinaonekana vibaya. Huanza kutumika programu ikifunguliwa tena.';

  @override
  String get rendererModeAuto => 'Otomatiki';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Imezimwa kwa sababu Utendaji umewekwa kwenye Iliyopunguzwa kwa kifaa hiki';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Badili kati ya Moonfin na Neon Pulse bila kuanzisha upya programu';

  @override
  String get customThemeTitle => 'Mandhari Maalum';

  @override
  String get customThemeSubtitle =>
      'Mandhari maalum hubadilisha vipengele vya kuonekana katika Moonfin nzima. Chagua mojawapo ya chaguo hizi ili kuendana na mtindo wako.';

  @override
  String get keyboardStyle => 'Mtindo wa Kibodi';

  @override
  String get keyboardStyleDescription =>
      'Asilia hutumia kibodi ya TV yako yenyewe. Ya Kawaida ni kibodi ya awali ya Moonfin. Kioo ni paneli yenye ukungu na vitufe vikubwa zaidi. Ya Chini hujaza sehemu ya chini ya skrini na huonyesha unachoandika juu ya vitufe.';

  @override
  String get keyboardStyleNative => 'Asilia';

  @override
  String get keyboardStyleClassic => 'Klasiki';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => 'Iliyopachikwa';

  @override
  String get keyboardSpace => 'nafasi';

  @override
  String get keyboardHoldForAccents => 'shikilia kwa alama za lafudhi';

  @override
  String get keyboardClose => 'funga';

  @override
  String get controller => 'Kidhibiti';

  @override
  String get gamepadNavigation => 'Urambazaji kwa Kidhibiti';

  @override
  String get gamepadNavigationDescription =>
      'Ruhusu kidhibiti cha michezo kilichounganishwa kusogeza uteuzi na kuchagua vipengee';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Mwonekano wa sasa wa Moonfin nyote mmependa';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Mtindo wa Synthwave wenye mng\'ao wa magenta, maandishi ya samawati na utofautishaji thabiti wa chrome';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Mtindo wa glasi-tiririka wenye mandharinyuma ya rangi inayosogea, nyuso zenye ukungu, na rangi ya samawati ya Apple';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Mtindo wa sanaa ya pikseli wa zamani wenye rangi nzito, mipaka ya vitalu, vivuli vikali, na fonti ya pikseli';

  @override
  String get embyConnectSignInSubtitle =>
      'Ingia ukitumia akaunti yako ya Emby Connect';

  @override
  String get emailOrUsername => 'Barua pepe au Jina la mtumiaji';

  @override
  String get selectAServer => 'Chagua Seva';

  @override
  String get tryAgain => 'Jaribu Tena';

  @override
  String get noLinkedServers =>
      'Hakuna seva zilizounganishwa kwenye akaunti hii ya Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'Kitambulisho batili cha Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Emby batili Unganisha jina la mtumiaji au nenosiri';

  @override
  String get embyConnectExchangeNotSupported =>
      'Seva haitumii ubadilishaji wa Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Hitilafu ya mtandao wakati unawasiliana na Emby Connect au seva iliyochaguliwa';

  @override
  String get signInWithPlex => 'Ingia kwa Plex';

  @override
  String get plexLinkInstructions =>
      'Fungua plex.tv/link kwenye kifaa chochote na uweke msimbo huu';

  @override
  String get plexOpenLink => 'Fungua plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Inasubiri uidhinishe msimbo...';

  @override
  String get plexSignInWithPassword => 'Ingia kwa nenosiri';

  @override
  String get plexVerificationCode => 'Msimbo wa uthibitishaji';

  @override
  String get plexNoServers =>
      'Hakuna seva za Plex zilizopatikana kwenye akaunti hii';

  @override
  String get loadingLinkedServers => 'Inapakia seva zilizounganishwa...';

  @override
  String get connectingToServerEllipsis => 'Inaunganisha kwenye seva...';

  @override
  String get noReachableAddress =>
      'Hakuna anwani inayoweza kufikiwa iliyotolewa';

  @override
  String get invalidServerExchangeResponse =>
      'Jibu batili kutoka kwa sehemu ya mwisho ya ubadilishaji wa seva';

  @override
  String unableToConnectTo(String target) {
    return 'Imeshindwa kuunganisha kwenye $target';
  }

  @override
  String get exitApp => 'Ungependa kufunga Moonfin?';

  @override
  String get exitAppConfirmation => 'Je, una uhakika unataka kuondoka?';

  @override
  String get exit => 'Utgång';

  @override
  String get gameMenu => 'Menyu';

  @override
  String get gamePaused => 'Imesitishwa';

  @override
  String get gameSaveState => 'Hifadhi hali';

  @override
  String get games => 'Michezo';

  @override
  String get gameLoadState => 'Pakia hali';

  @override
  String get gameFastForward => 'Sogeza mbele haraka';

  @override
  String get gameOrientation => 'Mwelekeo wa mchezo';

  @override
  String get gameOrientationSubtitle =>
      'Mwelekeo wa skrini wakati wa kucheza michezo';

  @override
  String get landscape => 'Mlalo';

  @override
  String get portrait => 'Wima';

  @override
  String get gameEmulatorSettings => 'Mipangilio ya emulator';

  @override
  String get gameNoCoreOptions =>
      'Kiini hiki hakina chaguo zinazoweza kurekebishwa.';

  @override
  String get gameHoldToOpenMenu => 'Shikilia ili kufungua menyu';

  @override
  String get gameKeepPlaying => 'Endelea kucheza';

  @override
  String get gameSaveAndExit => 'Hifadhi na toka';

  @override
  String get gameExitGame => 'Toka kwenye mchezo';

  @override
  String get gameSavingBeforeExit => 'Inahifadhi…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Imeshindwa kuhifadhi hali. Bado unacheza.';

  @override
  String get gamePlaybackUnsupported =>
      'Kucheza michezo hakutumiki kwenye kifaa hiki bado.';

  @override
  String get noHomeRowsLoaded =>
      'Hakuna safu mlalo za mwanzo zilizoweza kupakiwa';

  @override
  String get noHomeRowsHint =>
      'Jaribu kuonyesha upya au kupunguza sehemu za nyumbani zinazotumika.';

  @override
  String get retryHomeRows => 'Jaribu tena Safu Mlalo za Nyumbani';

  @override
  String get guide => 'Mwongozo';

  @override
  String get recordings => 'Rekodi';

  @override
  String get schedule => 'Ratiba';

  @override
  String get series => 'Mifululizo';

  @override
  String get noItemsFound => 'Hakuna vipengee vilivyopatikana';

  @override
  String get home => 'Mwanzo';

  @override
  String get browseAll => 'Vinjari Vyote';

  @override
  String get genres => 'Aina';

  @override
  String get collectionPlaceholder =>
      'Vipengee vya mkusanyiko vitaonekana hapa';

  @override
  String get browseByLetter => 'Vinjari kwa Barua';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Kuvinjari kwa alfabeti kutaonekana hapa';

  @override
  String get suggestions => 'Mapendekezo';

  @override
  String get suggestionsPlaceholder =>
      'Vipengee vilivyopendekezwa vitaonekana hapa';

  @override
  String get failedToLoadLibraries => 'Imeshindwa kupakia maktaba';

  @override
  String get noLibrariesFound => 'Hakuna maktaba zilizopatikana';

  @override
  String get library => 'Maktaba';

  @override
  String get displaySettings => 'Mipangilio ya Maonyesho';

  @override
  String get allGenres => 'Aina Zote';

  @override
  String get noGenresFound => 'Hakuna aina zilizopatikana';

  @override
  String failedToLoadFolderError(String error) {
    return 'Imeshindwa kupakia folda: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Folda hii haina chochote';

  @override
  String itemCountLabel(int count) {
    return 'vipengee $count';
  }

  @override
  String get failedToLoadFavorites => 'Imeshindwa kupakia vipendwa';

  @override
  String get retry => 'Jaribu tena';

  @override
  String get noFavoritesYet => 'Bado hakuna vipendwa';

  @override
  String get favorites => 'Vipendwa';

  @override
  String totalCountItems(int count) {
    return 'Vipengee $count';
  }

  @override
  String get continuing => 'Kuendelea';

  @override
  String get ended => 'Imeisha';

  @override
  String get seriesStatusUnreleased => 'Haujatolewa';

  @override
  String get sortAndFilter => 'Panga & Chuja';

  @override
  String get type => 'Aina';

  @override
  String get sortBy => 'Panga Kwa';

  @override
  String get display => 'Onyesho';

  @override
  String get imageType => 'Aina ya Picha';

  @override
  String get posterSize => 'Ukubwa wa Bango';

  @override
  String get small => 'Ndogo';

  @override
  String get medium => 'Kati';

  @override
  String get large => 'Kubwa';

  @override
  String get extraLarge => 'Kubwa Zaidi';

  @override
  String get uiScaleGrandparents => 'Babu na Bibi';

  @override
  String get uiScaleGreatGrandparents => 'Babu na Bibi Wakuu';

  @override
  String get scrollDirection => 'Mwelekeo wa Kusogeza';

  @override
  String get scrollDirectionVertical => 'Wima';

  @override
  String get scrollDirectionHorizontal => 'Mlalo';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Aina';
  }

  @override
  String get views => 'Maoni';

  @override
  String get albums => 'Albamu';

  @override
  String get albumArtists => 'Wasanii wa Albamu';

  @override
  String get artists => 'Wasanii';

  @override
  String get bookmarks => 'Alamisho';

  @override
  String get noSavedBookmarks =>
      'Bado hakuna alamisho zilizohifadhiwa za kichwa hiki.';

  @override
  String get openBook => 'Fungua Kitabu';

  @override
  String get chapter => 'Sura';

  @override
  String get page => 'Ukurasa';

  @override
  String get bookmark => 'Alamisho';

  @override
  String get justNow => 'Sasa hivi';

  @override
  String minutesAgo(int count) {
    return 'dk $count zilizopita';
  }

  @override
  String hoursAgo(int count) {
    return 'saa $count zilizopita';
  }

  @override
  String daysAgo(int count) {
    return 'siku $count zilizopita';
  }

  @override
  String get discoverySubjects => 'Masomo ya Ugunduzi';

  @override
  String get apply => 'Tumia';

  @override
  String get openLink => 'Fungua Kiungo';

  @override
  String get scanWithYourPhone => 'Changanua kwa simu yako';

  @override
  String get audiobookGenres => 'Aina za vitabu vya sauti';

  @override
  String get scrollLeft => 'Sogeza kushoto';

  @override
  String get scrollRight => 'Sogeza kulia';

  @override
  String get scrollToTop => 'Sogeza hadi juu';

  @override
  String get couldNotLoadGenre => 'Haikuweza kupakia aina hii kwa sasa.';

  @override
  String get continueReading => 'Endelea Kusoma';

  @override
  String get savedHighlights => 'Vivutio Vilivyohifadhiwa';

  @override
  String get continueListening => 'Endelea Kusikiliza';

  @override
  String get listen => 'Sikiliza';

  @override
  String get resume => 'Endelea';

  @override
  String get failedToLoadLibrary => 'Imeshindwa kupakia maktaba';

  @override
  String get popularNow => 'Maarufu Sasa';

  @override
  String get savedForLater => 'Imehifadhiwa Baadaye';

  @override
  String get topListens => 'Usikilizaji wa Juu';

  @override
  String get unreadDiscoveries => 'Uvumbuzi ambao haujasomwa';

  @override
  String get pickUpAgain => 'Chukua Tena';

  @override
  String get bookHighlightsDescription =>
      'Vitabu vyako vilivyo na vivutio, vipendwa au maendeleo ya usomaji.';

  @override
  String get handPickedFromLibrary =>
      'Imechaguliwa kwa mkono kutoka kwa maktaba yako.';

  @override
  String get handPickedFromListeningQueue =>
      'Imechaguliwa kwa mkono kutoka kwenye foleni yako ya kusikiliza.';

  @override
  String get booksWithHighlights =>
      'Vitabu vilivyo na vivutio, vipendwa au maendeleo ya usomaji.';

  @override
  String get jumpBackNarration =>
      'Rudi kwenye simulizi bila kuwinda eneo lako.';

  @override
  String get unreadBooksReady =>
      'Vitabu ambavyo havijasomwa tayari kwa saa inayofuata ya utulivu.';

  @override
  String get quickAccessFavorites =>
      'Ufikiaji wa haraka wa vitabu unavyoendelea kurejea.';

  @override
  String get searchAudiobooks => 'Tafuta vitabu vya sauti';

  @override
  String get searchYourLibrary => 'Tafuta maktaba yako';

  @override
  String get pickUpStory => 'Endelea hadithi pale ulipoishia';

  @override
  String get savedPlacesChapters =>
      'Maeneo uliyohifadhi na sura ambazo hazijakamilika';

  @override
  String authorsCount(int count) {
    return 'waandishi $count';
  }

  @override
  String genresCount(int count) {
    return 'aina $count';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% imekamilika';
  }

  @override
  String get readyWhenYouAre => 'Tayari wakati wewe ni';

  @override
  String get details => 'Maelezo';

  @override
  String get listeningRoom => 'Chumba cha Kusikiliza';

  @override
  String get bookmarksAndProgress => 'Alamisho na Maendeleo';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'Vichwa $count vimepangwa kwa uvinjari unaotanguliza usomaji.';
  }

  @override
  String get titles => 'Vichwa';

  @override
  String get allTitles => 'Majina Yote';

  @override
  String get authors => 'Waandishi';

  @override
  String get browseByAuthor => 'Vinjari Kwa Mwandishi';

  @override
  String get browseByGenre => 'Vinjari Kwa Aina';

  @override
  String get discover => 'Gundua';

  @override
  String get noBookmarkedItems => 'Bado hakuna vipengee vilivyoalamishwa';

  @override
  String get nothingMatchesSection =>
      'Bado hakuna kinacholingana na sehemu hii. Jaribu kichupo kingine au urudi baada ya kusawazisha maktaba kukamilika.';

  @override
  String get audiobooks => 'Vitabu vya sauti';

  @override
  String noLabelFound(String label) {
    return 'Hakuna $label';
  }

  @override
  String get folder => 'Folda';

  @override
  String get filters => 'Vichujio';

  @override
  String get readingStatus => 'Hali ya Kusoma';

  @override
  String get playedStatus => 'Hali Iliyochezwa';

  @override
  String get readStatus => 'Soma';

  @override
  String get watched => 'Zilizotazamwa';

  @override
  String get unread => 'Haijasomwa';

  @override
  String get unwatched => 'Zisizotazamwa';

  @override
  String get seriesStatus => 'Hali ya Mfululizo';

  @override
  String get allLibraries => 'Maktaba Zote';

  @override
  String get books => 'Vitabu';

  @override
  String get latestBooks => 'Vitabu vya Hivi Punde';

  @override
  String get latestAudiobooks => 'Vitabu vya Sauti vya Hivi Punde';

  @override
  String get latestComics => 'Katuni za Hivi Karibuni';

  @override
  String get comics => 'Komiki';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vitabu $count',
      one: 'kitabu 1',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Kitabu';

  @override
  String get bookFormatAudiobook => 'Kitabu cha Sauti';

  @override
  String get bookFormatComic => 'Komiki';

  @override
  String get noBooksFound =>
      'Hakuna vitabu vilivyopatikana vya mwandishi huyu.';

  @override
  String get noBooksFoundDescription =>
      'Maktaba hii bado haina vitabu, vitabu vya kusikiliza au katuni.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% kimesomwa';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time zimesalia';
  }

  @override
  String get bookHeroRead => 'Soma';

  @override
  String get bookHeroListen => 'Sikiliza';

  @override
  String get author => 'Mwandishi';

  @override
  String get unknownAuthor => 'Mwandishi asiyejulikana';

  @override
  String get uncategorized => 'Isiyowekwa katika kundi';

  @override
  String get overview => 'Muhtasari';

  @override
  String get noLibrivoxDescription =>
      'Bado hakuna maelezo yaliyotolewa na LibriVox kwa jina hili.';

  @override
  String get readers => 'Wasomaji';

  @override
  String get openLinks => 'Fungua Viungo';

  @override
  String get librivoxPage => 'Ukurasa wa LibriVox';

  @override
  String get internetArchive => 'Hifadhi ya Mtandao';

  @override
  String get rssFeed => 'Mlisho wa RSS';

  @override
  String get downloadZip => 'Pakua Zip';

  @override
  String sectionCountLabel(int count) {
    return 'sehemu $count';
  }

  @override
  String firstPublished(int year) {
    return 'Ilichapishwa kwa mara ya kwanza $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Bado hakuna muhtasari unaopatikana kutoka Open Library wa mada hii.';

  @override
  String get subjects => 'Masomo';

  @override
  String get all => 'Wote';

  @override
  String booksCount(int count) {
    return 'vitabu $count';
  }

  @override
  String get couldNotLoadSubject => 'Haikuweza kupakia mada hii sasa hivi.';

  @override
  String get audiobookDetails => 'Maelezo ya Kitabu cha Sauti';

  @override
  String authorsCountTitle(int count) {
    return 'Waandishi $count';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vitabu $count vya sauti',
      one: 'kitabu 1 cha sauti',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Orodha ya Orodha';

  @override
  String get itemListPlaceholder => 'Orodha ya bidhaa itaonekana hapa';

  @override
  String get failedToLoad => 'Imeshindwa kupakia';

  @override
  String get delete => 'Futa';

  @override
  String get save => 'Hifadhi';

  @override
  String get moreLikeThis => 'Zaidi Kama Hii';

  @override
  String get castAndCrew => 'Waigizaji na Wafanyakazi';

  @override
  String get collection => 'Mkusanyiko';

  @override
  String get episodes => 'Vipindi';

  @override
  String get nextUp => 'Inayofuata';

  @override
  String get seasons => 'Misimu';

  @override
  String get chapters => 'Sura';

  @override
  String get features => 'Vipengele';

  @override
  String get movies => 'Filamu';

  @override
  String get musicVideos => 'Video za Muziki';

  @override
  String get other => 'Nyingine';

  @override
  String get discography => 'Diskografia';

  @override
  String get similarArtists => 'Wasanii Wanaofanana';

  @override
  String get tableOfContents => 'Jedwali la Yaliyomo';

  @override
  String get tracklist => 'Orodha ya nyimbo';

  @override
  String discNumber(int number) {
    return 'Diski $number';
  }

  @override
  String get biography => 'Wasifu';

  @override
  String get authorDetails => 'Maelezo ya Mwandishi';

  @override
  String get noOverviewAvailable => 'Bado hakuna muhtasari wa mada hii.';

  @override
  String get noBiographyAvailable =>
      'Hakuna wasifu unaopatikana kwa mwandishi huyu.';

  @override
  String get unableToLoadAuthorDetails =>
      'Imeshindwa kupakia maelezo ya mwandishi kwa sasa.';

  @override
  String published(int year) {
    return 'Ilichapishwa $year';
  }

  @override
  String get publicationDateUnknown => 'Tarehe ya kuchapishwa haijulikani';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Misimu $count',
      one: 'Msimu 1',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Inaisha $time';
  }

  @override
  String get items => 'Vipengee';

  @override
  String get extras => 'Nyongeza';

  @override
  String get additionalParts => 'Sehemu za Ziada';

  @override
  String get behindTheScenes => 'Nyuma ya Pazia';

  @override
  String get deletedScenes => 'Matukio Yaliyofutwa';

  @override
  String get featurettes => 'Vipengele Vifupi';

  @override
  String get interviews => 'Mahojiano';

  @override
  String get scenes => 'Matukio';

  @override
  String get shorts => 'Filamu Fupi';

  @override
  String get trailers => 'Trela';

  @override
  String timeRemaining(String time) {
    return '$time zimesalia';
  }

  @override
  String endsIn(String time) {
    return 'Inaisha baada ya $time';
  }

  @override
  String get view => 'Tazama';

  @override
  String get resumeReading => 'Endelea Kusoma';

  @override
  String get read => 'Soma';

  @override
  String resumeFrom(String position) {
    return 'Endelea kutoka $position';
  }

  @override
  String get play => 'Cheza';

  @override
  String get startOver => 'Anza upya';

  @override
  String get restart => 'Anzisha upya';

  @override
  String get readOffline => 'Soma Nje ya Mtandao';

  @override
  String get playOffline => 'Cheza Nje ya Mtandao';

  @override
  String get audio => 'Sauti';

  @override
  String get subtitles => 'Manukuu';

  @override
  String get version => 'Toleo';

  @override
  String get cast => 'Tuma';

  @override
  String get castMembers => 'Tuma';

  @override
  String get trailer => 'Trela';

  @override
  String get finished => 'Imekamilika';

  @override
  String get favorited => 'Imependekezwa';

  @override
  String get favorite => 'Kipendwa';

  @override
  String get playlist => 'Orodha ya kucheza';

  @override
  String get downloaded => 'Imepakuliwa';

  @override
  String get finalizingDownload => 'Inakamilisha…';

  @override
  String get queuedDownload => 'Kwenye Foleni';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zaidi kwenye foleni',
      one: '1 zaidi kwenye foleni',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Pakua Zote';

  @override
  String get download => 'Pakua';

  @override
  String get deleteDownloaded => 'Futa Iliyopakuliwa';

  @override
  String get goToSeries => 'Nenda kwenye Series';

  @override
  String get goToAlbum => 'Nenda kwa Albamu';

  @override
  String get goToArtist => 'Nenda kwa Msanii';

  @override
  String get goToAlbumOrArtist => 'Nenda kwenye Albamu au Msanii';

  @override
  String get editMetadata => 'Hariri Metadata';

  @override
  String get less => 'Chini';

  @override
  String get more => 'Zaidi';

  @override
  String get deleteItem => 'Futa Kipengee';

  @override
  String get deletePlaylist => 'Futa Orodha ya Kucheza';

  @override
  String get deletePlaylistMessage =>
      'Je, ungependa kufuta orodha hii ya kucheza kutoka kwa seva?';

  @override
  String get deleteItemMessage =>
      'Ungependa kufuta kipengee hiki kutoka kwa seva?';

  @override
  String get failedToDeletePlaylist => 'Imeshindwa kufuta orodha ya kucheza';

  @override
  String get failedToDeleteItem => 'Imeshindwa kufuta kipengee';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Kufuta kumeshindwa kwa hitilafu ifuatayo: $error';
  }

  @override
  String get renamePlaylist => 'Badilisha Jina la Orodha ya Kucheza';

  @override
  String get playlistName => 'Jina la orodha ya kucheza';

  @override
  String get deleteDownloadedAlbum => 'Futa Albamu Iliyopakuliwa';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Futa nyimbo zilizopakuliwa za \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Nyimbo zilizopakuliwa zimefutwa';

  @override
  String get downloadedTracksDeleteFailed =>
      'Baadhi ya nyimbo zilizopakuliwa hazikuweza kufutwa';

  @override
  String get noTracksLoaded => 'Hakuna nyimbo zilizopakiwa';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Hakuna $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Inapakua $title (vipengee $count)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Una uhakika unataka kufuta \"$name\" kutoka kwa seva? Kitendo hiki hakiwezi kutenduliwa.';
  }

  @override
  String get itemDeleted => 'Kipengee kimefutwa';

  @override
  String get noPlayableTrailerFound =>
      'Hakuna trela inayoweza kucheza iliyopatikana.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Muundo wa kitabu hauhimiliwi: .$extension';
  }

  @override
  String get audioTrack => 'Wimbo wa Sauti';

  @override
  String get noOtherAudioTracks => 'Hakuna mikondo mingine ya sauti';

  @override
  String get subtitleTrack => 'Wimbo wa Manukuu';

  @override
  String get none => 'Hakuna';

  @override
  String get downloadSubtitlesLabel => 'Pakua manukuu...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Tafuta kwa kutumia programu-jalizi ya OpenSubtitles';

  @override
  String get downloadSubtitles => 'Pakua Manukuu';

  @override
  String get searchingSubtitles => 'Inatafuta manukuu…';

  @override
  String get fetchingSubtitles => 'Inaleta manukuu';

  @override
  String get downloadingSubtitle => 'Inapakua nukuu…';

  @override
  String get selectedSubtitleInvalid => 'Manukuu yaliyochaguliwa ni batili.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Manukuu yamepakuliwa na kuchaguliwa: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Manukuu yamepakuliwa. Inaweza kuchukua muda kuonekana Jellyfin inapoonyesha upya kipengee.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Hakuna manukuu ya mbali yaliyopatikana kwa $language.';
  }

  @override
  String get selectVersion => 'Chagua Toleo';

  @override
  String versionNumber(int number) {
    return 'Toleo $number';
  }

  @override
  String get downloadAllQuality => 'Pakua Zote - Ubora';

  @override
  String get downloadQuality => 'Ubora wa Kupakua';

  @override
  String get downloadQualityHigh => 'Juu';

  @override
  String get downloadQualityMedium => 'Kati';

  @override
  String get downloadQualityLow => 'Chini';

  @override
  String get downloadQualityMobile => 'Simu ya Mkononi';

  @override
  String get originalFileNoReencoding => 'Faili asili, hakuna usimbaji upya';

  @override
  String get originalFilesNoReencoding => 'Faili asili, hakuna usimbaji upya';

  @override
  String get noEpisodesLoaded => 'Hakuna vipindi vilivyopakiwa';

  @override
  String get downloadScopeTitle => 'Chagua vya kupakua';

  @override
  String get downloadAllEpisodes => 'Vipindi vyote';

  @override
  String get downloadUnwatchedEpisodes => 'Vipindi vyote ambavyo havijatazamwa';

  @override
  String get downloadAllMovies => 'Filamu zote';

  @override
  String get downloadUnwatchedMovies => 'Filamu zote ambazo hazijatazamwa';

  @override
  String get downloadAllItems => 'Vipengee vyote';

  @override
  String get downloadUnwatchedItems => 'Vipengee vyote ambavyo havijatazamwa';

  @override
  String get downloadScopeLoading => 'Inapakia vipengee...';

  @override
  String get downloadScopeLoadFailed =>
      'Imeshindwa kupakia vipengee vya kupakua';

  @override
  String downloadEstimateTotal(String size) {
    return 'Jumla ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received kati ya $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'Jumla $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count haijulikani';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Inapakua $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Futa Faili Zilizopakuliwa';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Futa faili za ndani za $typeLabel?\n\nHii itaachilia nafasi ya hifadhi. Unaweza kupakua tena baadaye.';
  }

  @override
  String get downloadedFilesDeleted => 'Faili zilizopakuliwa zimefutwa';

  @override
  String get failedToDeleteFiles => 'Imeshindwa kufuta faili';

  @override
  String get deleteFiles => 'Futa Faili';

  @override
  String get director => 'MKURUGENZI';

  @override
  String get starring => 'WAIGIZAJI WAKUU';

  @override
  String get directors => 'WAKURUGENZI';

  @override
  String get writer => 'MWANDISHI';

  @override
  String get writers => 'WAANDISHI';

  @override
  String get episodeDirector => 'Mwongozaji wa Kipindi';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Mwongozaji wa Kipindi)';
  }

  @override
  String get episodeWriter => 'Mwandishi wa Kipindi';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Mwandishi wa Kipindi)';
  }

  @override
  String get guestStar => 'Mwigizaji Mgeni';

  @override
  String guestStarWithRole(String role) {
    return '$role (Mwigizaji Mgeni)';
  }

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count zaidi';
  }

  @override
  String totalEpisodes(int count) {
    return 'Vipindi $count';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Kipindi $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Sura $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nyimbo $count',
      one: 'wimbo 1',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sura $count',
      one: 'sura 1',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Alizaliwa $date';
  }

  @override
  String died(String date) {
    return 'Alifariki $date';
  }

  @override
  String age(int age) {
    return 'Umri $age';
  }

  @override
  String get showLess => 'Onyesha Chini';

  @override
  String get readMore => 'Soma Zaidi';

  @override
  String get shuffle => 'Changanya';

  @override
  String get shuffleAll => 'Changanya Zote';

  @override
  String get shuffleAllMusic => 'Changanya muziki wote';

  @override
  String get carSignInPrompt => 'Ingia kwenye Moonfin kwenye simu yako';

  @override
  String get carServerUnreachable => 'Haiwezi kufikia seva yako';

  @override
  String get carListenNow => 'Sikiliza Sasa';

  @override
  String get carRecentlyPlayed => 'Zilizochezwa Hivi Karibuni';

  @override
  String get carInstantMix => 'Mchanganyiko wa Haraka';

  @override
  String downloadsCount(int count) {
    return 'vipakuliwa $count';
  }

  @override
  String get perfectMatch => 'Mechi kamili';

  @override
  String get aiTranslated => 'Imetafsiriwa na AI';

  @override
  String get machineTranslated => 'Tafsiri ya Mashine';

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
    return '$action ya manukuu ya mbali inahitaji ruhusa ya usimamizi wa manukuu ya Jellyfin kwa mtumiaji huyu.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Kipengee hiki hakikupatikana kwenye seva kwa $action ya manukuu ya mbali.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return '$action ya manukuu ya mbali imeshindwa: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return '$action ya manukuu ya mbali imeshindwa (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Imeshindwa kufanya $action ya manukuu ya mbali.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'vipindi vyote vilivyopakuliwa vya \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'vipindi vyote vilivyopakuliwa katika msimu huu';

  @override
  String get stillWatching => 'Bado Unatazama?';

  @override
  String get unableToLoadTrailerStream =>
      'Imeshindwa kupakia mtiririko wa trela.';

  @override
  String get trailerTimedOut => 'Muda wa trela umeisha wakati wa kupakia.';

  @override
  String get playbackFailedForTrailer => 'Uchezaji haujafaulu kwa trela hii.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Kutuma hakupatikani wakati wa kucheza nje ya mtandao.';

  @override
  String castActionFailed(String label, String error) {
    return 'Kitendo cha $label kimeshindwa: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Imeshindwa kuweka sauti ya utumaji: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Vidhibiti vya $label';
  }

  @override
  String get deviceVolume => 'Kiasi cha Kifaa';

  @override
  String get unavailable => 'Haipatikani';

  @override
  String get pause => 'Sitisha';

  @override
  String get syncPosition => 'Nafasi ya Usawazishaji';

  @override
  String stopCast(String label) {
    return 'Simamisha $label';
  }

  @override
  String get playerQueue => 'Foleni ya kucheza';

  @override
  String get playerPreviousQueueItem =>
      'Kipengee kilichotangulia kwenye foleni';

  @override
  String get playerNextQueueItem => 'Kipengee kinachofuata kwenye foleni';

  @override
  String get queueIsEmpty => 'Foleni ni tupu';

  @override
  String trackNumber(int number) {
    return 'Wimbo $number';
  }

  @override
  String get remotePlayback => 'Uchezaji wa Mbali';

  @override
  String get castingToGoogleCast => 'Inatuma kwenye Google Cast';

  @override
  String get castingViaAirPlay => 'Inatuma kupitia AirPlay';

  @override
  String get castingViaDlna => 'Inatuma kupitia DLNA';

  @override
  String secondsCount(int seconds) {
    return 'sekunde $seconds';
  }

  @override
  String get longPressToUnlock => 'Bonyeza kwa muda mrefu ili kufungua';

  @override
  String get off => 'Imezimwa';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Otomatiki';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Kuchelewa kwa Sauti';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Ucheleweshaji wa Manukuu';

  @override
  String get reset => 'Weka upya';

  @override
  String get unknown => 'Haijulikani';

  @override
  String get unknownSize => 'Ukubwa Haujulikani';

  @override
  String get unknownCodec => 'Kodeki Isiyojulikana';

  @override
  String get playbackInformation => 'Maelezo ya Uchezaji';

  @override
  String get showMpvStats => 'Onyesha Takwimu za mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Ficha Takwimu za mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Onyesha Takwimu za Uchezaji';

  @override
  String get hidePlaybackStats => 'Ficha Takwimu za Uchezaji';

  @override
  String get playbackStatsNetworkActivity => 'Shughuli za Mtandao';

  @override
  String get playbackStatsBufferHealth => 'Hali ya Hifadhi ya Muda';

  @override
  String get playbackStatsBufferMemory => 'Kumbukumbu ya Hifadhi ya Muda';

  @override
  String get playbackStatsRebuffers => 'Kusimama Kupakia';

  @override
  String get keyboardShortcutsTitle => 'Njia za mkato za kibodi';

  @override
  String get keyboardShortcutsSubtitle =>
      'Vitufe vya programu, kicheza video na kisomaji';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Bonyeza ? au F1 wakati video inacheza ili kuona orodha hii bila kuondoka kwenye kichezaji.';

  @override
  String get keyboardShortcutsSectionApp => 'Kila mahali';

  @override
  String get keyboardShortcutsSectionAppScope => 'Kwenye skrini yoyote';

  @override
  String get keyboardShortcutsSectionPlayer => 'Kicheza video';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Wakati video imefunguliwa, inacheza au imesitishwa';

  @override
  String get keyboardShortcutsSectionReader => 'Kisomaji cha vitabu na katuni';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Wakati wa kusoma kitabu au katuni';

  @override
  String get keyNameArrowKeys => 'Vitufe vya mishale';

  @override
  String get keyNameSpace => 'Space';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Futa nyuma';

  @override
  String get keyNameDelete => 'Futa';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Mwanzo';

  @override
  String get keyNameEnd => 'Mwisho';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Guridumu la kusogeza';

  @override
  String get shortcutMoveFocus => 'Sogea kati ya vipengee';

  @override
  String get shortcutActivate => 'Fungua kipengee kilichochaguliwa';

  @override
  String get shortcutGoBack => 'Rudi nyuma';

  @override
  String get shortcutToggleFullscreen => 'Washa au zima skrini nzima';

  @override
  String get shortcutQuit => 'Funga Moonfin';

  @override
  String get shortcutPlayPause => 'Cheza au sitisha';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Onyesha vidhibiti, au cheza/sitisha kama vinaonekana';

  @override
  String get shortcutSeekBack =>
      'Peleka nyuma (shikilia kwa miruko mikubwa zaidi)';

  @override
  String get shortcutSeekForward =>
      'Peleka mbele (shikilia kwa miruko mikubwa zaidi)';

  @override
  String get shortcutVolumeUp => 'Ongeza sauti';

  @override
  String get shortcutVolumeDown => 'Punguza sauti';

  @override
  String get shortcutMute => 'Nyamazisha au rejesha sauti';

  @override
  String get shortcutToggleSubtitles => 'Washa au zima manukuu';

  @override
  String get shortcutSlower => 'Punguza kasi';

  @override
  String get shortcutFaster => 'Ongeza kasi';

  @override
  String get shortcutPlaybackInfo => 'Onyesha maelezo ya uchezaji';

  @override
  String get shortcutMpvStats => 'Washa au zima takwimu za mpv';

  @override
  String get shortcutRecropBlackBars => 'Kata upya kingo nyeusi';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Toka kwenye skrini nzima, au simamisha kama si skrini nzima';

  @override
  String get shortcutHideControls => 'Ficha vidhibiti';

  @override
  String get shortcutStopPlayback => 'Simamisha uchezaji';

  @override
  String get shortcutNextItem => 'Kipengee kinachofuata';

  @override
  String get shortcutPreviousItem => 'Kipengee kilichotangulia';

  @override
  String get shortcutSkipSegment =>
      'Ruka utangulizi au majina ya mwisho chaguo linapotolewa';

  @override
  String get shortcutShowShortcuts => 'Onyesha orodha hii';

  @override
  String get shortcutNextPage => 'Ukurasa unaofuata';

  @override
  String get shortcutPreviousPage => 'Ukurasa uliotangulia';

  @override
  String get shortcutScrollPage => 'Sogeza ukurasa (vitabu vya kielektroniki)';

  @override
  String get shortcutFirstPage => 'Ukurasa wa kwanza, au mwanzo wa sura';

  @override
  String get shortcutLastPage => 'Ukurasa wa mwisho, au mwisho wa sura';

  @override
  String get shortcutZoom => 'Kuza au punguza ukubwa (katuni)';

  @override
  String get shortcutResetZoom => 'Rejesha ukubwa wa awali (katuni)';

  @override
  String get playback => 'Uchezaji';

  @override
  String get playMethod => 'Mbinu ya Kucheza';

  @override
  String get directPlay => 'Kucheza moja kwa moja';

  @override
  String get directStream => 'Mtiririko wa moja kwa moja';

  @override
  String get transcoding => 'Kubadilisha msimbo';

  @override
  String get transcodeReasons => 'Sababu za Transcode';

  @override
  String get player => 'Kichezaji';

  @override
  String get container => 'Chombo';

  @override
  String get bitrate => 'Kasi ya biti';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Azimio';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Kionyeshi cha Video';

  @override
  String get videoRendererDescription =>
      'Dirisha asili hutoa mwendo laini zaidi na hutuma HDR kwenye skrini bila mabadiliko. Jaribu chaguo jingine ikiwa video haifanyi kazi vizuri.';

  @override
  String get videoRendererNativeWindow => 'Dirisha asili (linapendekezwa)';

  @override
  String get videoRendererNativeHdrOnly => 'Dirisha asili kwa HDR pekee';

  @override
  String get videoRendererInApp => 'Ndani ya programu (ya zamani)';

  @override
  String get track => 'Wimbo';

  @override
  String get channels => 'Vituo';

  @override
  String get format => 'Umbizo';

  @override
  String get external => 'Nje';

  @override
  String get embedded => 'Imepachikwa';

  @override
  String castSessionError(String protocol) {
    return 'Hitilafu ya kipindi cha $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Imeshindwa kupakia maelezo ya kitabu: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Utoaji wa EPUB ndani ya programu bado haupatikani kwenye mfumo huu.';

  @override
  String get bookReadingUnavailableTitle =>
      'Vitabu haviwezi kusomwa kwenye Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Kifungue kwenye Moonfin katika simu, kompyuta kibao au kompyuta ili kukisoma. Vitabu vya sauti bado vinacheza hapa.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Muundo huu (.$extension) hauwezi kuonyeshwa ndani ya programu bado.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Utoaji wa hati iliyopachikwa haupatikani kwenye jukwaa hili.';

  @override
  String get couldNotOpenExternalViewer =>
      'Haikuweza kufungua kitazamaji cha nje.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Imeshindwa kufungua kisomaji cha ndani ya programu: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Alamisho tayari limehifadhiwa kwenye $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Alamisho limeongezwa: $label';
  }

  @override
  String get noBookmarksYet =>
      'Bado hakuna alamisho.\nGusa aikoni ya alamisho unaposoma ili kuhifadhi nafasi yako.';

  @override
  String get noTableOfContentsAvailable =>
      'Hakuna jedwali la yaliyomo linalopatikana';

  @override
  String pageLabel(int number) {
    return 'Ukurasa $number';
  }

  @override
  String get position => 'Nafasi';

  @override
  String get bookReader => 'Msomaji wa Kitabu';

  @override
  String formatExtension(String extension) {
    return 'Muundo: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% kimesomwa';
  }

  @override
  String get updating => 'Inasasisha...';

  @override
  String get markUnread => 'Weka alama kuwa haijasomwa';

  @override
  String get markAsRead => 'Weka alama kama Imesomwa';

  @override
  String get reloadReader => 'Pakia upya Kisomaji';

  @override
  String get noPagesFound => 'Hakuna kurasa zilizopatikana.';

  @override
  String get failedToDecodePageImage => 'Imeshindwa kusimbua picha ya ukurasa.';

  @override
  String resetZoom(String zoom) {
    return 'Weka Upya Ukuzaji (${zoom}x)';
  }

  @override
  String get singlePage => 'Ukurasa Mmoja';

  @override
  String get twoPageSpread => 'Kuenea kwa Kurasa Mbili';

  @override
  String get addBookmark => 'Ongeza Alamisho';

  @override
  String get bookmarksEllipsis => 'Alamisho...';

  @override
  String get markedAsRead => 'Imetiwa alama kuwa imesomwa';

  @override
  String get markedAsUnread => 'Imetiwa alama kuwa haijasomwa';

  @override
  String failedToUpdateReadState(String error) {
    return 'Imeshindwa kusasisha hali ya kusoma: $error';
  }

  @override
  String get themeSystem => 'Mada: Mfumo';

  @override
  String get themeLight => 'Mandhari: Mwanga';

  @override
  String get themeDark => 'Mandhari: Giza';

  @override
  String get themeSepia => 'Mandhari: Sepia';

  @override
  String get invertColorsFixedLayout => 'Geuza Rangi (mpangilio thabiti)';

  @override
  String get invertColorsPdf => 'Geuza Rangi (PDF)';

  @override
  String get preparingInAppReader =>
      'Inatayarisha kisomaji cha ndani ya programu...';

  @override
  String get pdfDataNotAvailable => 'Data ya PDF haipatikani.';

  @override
  String get readerFallbackModeActive => 'Hali mbadala ya kisomaji imewashwa';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Jukwaa hili haliwezi kuendesha injini ya hati iliyopachikwa kwa faili za $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Tumia Kisomaji Upya baada ya kuhamia lengwa la jukwaa linalotumika (Android, iOS, macOS).';

  @override
  String get openExternally => 'Fungua Nje';

  @override
  String get noEpubChaptersFound => 'Hakuna sura za EPUB zilizopatikana.';

  @override
  String get readerNotReady => 'Msomaji hayuko tayari.';

  @override
  String get seriesRecordings => 'Rekodi za Mfululizo';

  @override
  String get now => 'Sasa';

  @override
  String get sports => 'Michezo';

  @override
  String get news => 'Habari';

  @override
  String get kids => 'Watoto';

  @override
  String get premiere => 'Onyesho la kwanza';

  @override
  String get guideRepeatBadge => 'Rudia';

  @override
  String get guideTimeline => 'Mwongozo wa kalenda';

  @override
  String failedToLoadGuide(String error) {
    return 'Imeshindwa kupakia mwongozo: $error';
  }

  @override
  String get noChannelsFound => 'Hakuna vituo vilivyopatikana';

  @override
  String get noProgramData => 'Hakuna taarifa za kipindi';

  @override
  String get liveBadge => 'MUBASHARA';

  @override
  String get liveTvJumpToLive => 'Ruka hadi Moja kwa Moja';

  @override
  String guideNextProgram(String time, String title) {
    return 'Inayofuata: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'dk $minutes zimesalia';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'saa $hours zimesalia';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'saa $hours dk $minutes zimesalia';
  }

  @override
  String get movie => 'Filamu';

  @override
  String get removedFromFavoriteChannels =>
      'Imeondolewa kwenye vituo unavyopenda';

  @override
  String get addedToFavoriteChannels => 'Imeongezwa kwa vituo unavyopenda';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Imeshindwa kusasisha kituo unachokipenda';

  @override
  String get unfavoriteChannel => 'Chaneli Usiyoipenda';

  @override
  String get favoriteChannel => 'Idhaa Unayoipenda';

  @override
  String get record => 'Rekodi';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Rekodi inayofuata ya mfululizo: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Rekodi ya mfululizo imepangwa, lakini mwongozo hauna vipindi vijavyo';

  @override
  String get seriesRecordingSkipsShowing =>
      'Rekodi ya mfululizo itaruka onyesho hili';

  @override
  String get seriesRecordingEpisodesQuestion => 'Ni vipindi vipi virekodiwe?';

  @override
  String get seriesRecordingAllEpisodes => 'Vipindi Vyote';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Kila onyesho, pamoja na marudio';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Vipindi Ambavyo Havijarekodiwa';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Huruka vipindi ambavyo tayari vimo kwenye maktaba yako na kurekodi kila kipindi mara moja';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Vipindi Vipya Pekee';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Matangazo ya kwanza pekee, bila marudio';

  @override
  String get seriesRecordingSettings => 'Mipangilio ya Mfululizo';

  @override
  String get seriesRecordingUpdated => 'Rekodi ya mfululizo imesasishwa';

  @override
  String get failedToUpdateSeriesRecording =>
      'Imeshindwa kusasisha rekodi ya mfululizo';

  @override
  String get recordCurrentEpisode => 'Rekodi Kipindi Hiki';

  @override
  String get recordCurrentProgram => 'Rekodi Kipindi Hiki cha TV';

  @override
  String get cancelCurrentRecording => 'Ghairi Rekodi Hii';

  @override
  String get cancelRecordingAction => 'Ghairi Kurekodi';

  @override
  String get programSetToRecord => 'Kipindi kimewekwa kurekodiwa';

  @override
  String get recordingCancelled => 'Kurekodi kumeghairiwa';

  @override
  String get unableToCreateRecording => 'Imeshindwa kuunda rekodi';

  @override
  String get recordSeries => 'Rekodi Mfululizo';

  @override
  String get seriesSetToRecord => 'Mfululizo umepangwa kurekodiwa';

  @override
  String get seriesRecordingCancelled => 'Rekodi ya mfululizo imeghairiwa';

  @override
  String get unableToCreateSeriesRecording =>
      'Imeshindwa kuunda rekodi ya mfululizo';

  @override
  String get watch => 'Tazama';

  @override
  String get watchChannelLive => 'Tazama kituo moja kwa moja';

  @override
  String get liveTvWatchFromStart => 'Tazama kuanzia mwanzo';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Kipindi hiki kinarekodiwa, kwa hivyo unaweza kukitazama tangu mwanzo.';

  @override
  String get close => 'Funga';

  @override
  String failedToPlayChannel(String name) {
    return 'Imeshindwa kucheza $name';
  }

  @override
  String get playbackStreamLost =>
      'Uchezaji umesimama na haukuweza kurejeshwa.';

  @override
  String get playbackVideoUnsupported =>
      'Kifaa hiki hakiwezi kucheza umbizo la video hii. Jaribu kichezaji cha nje.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Inaunganisha tena… ($attempt kati ya $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Inaoanisha skrini na $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Inapakia Mtiririko...';

  @override
  String get playerStoppingPrevious => 'Inasimamisha uchezaji uliotangulia...';

  @override
  String get playerRestoringPosition => 'Inarejesha ulipoishia...';

  @override
  String get failedToLoadRecordings => 'Imeshindwa kupakia rekodi';

  @override
  String get scheduledInNext24Hours => 'Imepangwa katika Saa 24 Zinazofuata';

  @override
  String get recentRecordings => 'Rekodi za Hivi Punde';

  @override
  String get tvSeries => 'Mfululizo wa TV';

  @override
  String get failedToLoadSchedule => 'Imeshindwa kupakia ratiba';

  @override
  String get noScheduledRecordings => 'Hakuna rekodi zilizoratibiwa';

  @override
  String get cancelRecording => 'Ungependa Kughairi Kurekodi?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Ghairi kurekodi kulikopangwa kwa \"$name\"?';
  }

  @override
  String get no => 'Hapana';

  @override
  String get yesCancel => 'Ndiyo, Ghairi';

  @override
  String get failedToCancelRecording => 'Imeshindwa kughairi kurekodi';

  @override
  String get failedToLoadSeriesRecordings =>
      'Imeshindwa kupakia rekodi za mfululizo';

  @override
  String get noSeriesRecordings => 'Hakuna rekodi za mfululizo';

  @override
  String get cancelSeriesRecording => 'Ghairi Kurekodi Mfululizo';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Ungependa Kughairi Kurekodi Mfululizo?';

  @override
  String stopRecordingName(String name) {
    return 'Simamisha kurekodi \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Imeshindwa kughairi kurekodi mfululizo';

  @override
  String get searchThisLibrary => 'Tafuta maktaba hii...';

  @override
  String get searchEllipsis => 'Tafuta...';

  @override
  String noResultsForQuery(String query) {
    return 'Hakuna matokeo ya \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Utafutaji umeshindwa: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Bado inatafuta kwenye $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Aina ya Akaunti ya Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Ndani';

  @override
  String get savedMedia => 'Media Iliyohifadhiwa';

  @override
  String get tvShows => 'Vipindi vya Televisheni';

  @override
  String get music => 'Muziki';

  @override
  String get musicAlbums => 'Albamu za Muziki';

  @override
  String get noMediaInFilter => 'Hakuna midia katika kichujio hiki';

  @override
  String get noDownloadedMediaYet => 'Bado hakuna media iliyopakuliwa';

  @override
  String get browseLibrary => 'Vinjari Maktaba';

  @override
  String get deleteDownload => 'Futa Upakuaji';

  @override
  String removeItemAndFiles(String name) {
    return 'Ondoa \"$name\" na faili zake?';
  }

  @override
  String tracksCount(int count) {
    return 'nyimbo $count';
  }

  @override
  String get album => 'Albamu';

  @override
  String get playAlbum => 'Cheza Albamu';

  @override
  String failedToLoadAlbum(String error) {
    return 'Imeshindwa kupakia albamu: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Hakuna nyimbo zilizopakuliwa zilizopatikana za $name.';
  }

  @override
  String get season => 'Msimu';

  @override
  String get errorLoadingEpisodes => 'Hitilafu katika kupakia vipindi';

  @override
  String get noDownloadedEpisodes => 'Hakuna vipindi vilivyopakuliwa';

  @override
  String get deleteEpisode => 'Futa Kipindi';

  @override
  String removeName(String name) {
    return 'Ondoa \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return 'dk $minutes';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'M$season K$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'S$season:E$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Kipindi $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Vipindi $first-$last';
  }

  @override
  String get seriesNotFound => 'Mfululizo haujapatikana';

  @override
  String get errorLoadingSeries => 'Hitilafu katika kupakia mfululizo';

  @override
  String get downloadedEpisodes => 'Vipindi Vilivyopakuliwa';

  @override
  String seasonNumber(int number) {
    return 'Msimu $number';
  }

  @override
  String seasonChip(int number) {
    return 'M$number';
  }

  @override
  String get specials => 'Maalum';

  @override
  String get deleteSeason => 'Futa Msimu';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Futa vipindi vyote vilivyopakuliwa katika $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vipindi $count',
      one: 'kipindi 1',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Usimamizi wa Hifadhi';

  @override
  String get storageBreakdown => 'Uchanganuzi wa Hifadhi';

  @override
  String get downloadedItems => 'Vipengee Vilivyopakuliwa';

  @override
  String get activeDownloads => 'Vipakuliwa Vinavyotumika';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vipengele $count',
      one: 'kipengele 1',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used kati ya $limit';
  }

  @override
  String get savedMediaSelectItems => 'Chagua vipengee';

  @override
  String get savedMediaNoDownloads => 'Hakuna kilichohifadhiwa bado';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Vipakuliwa utakavyoanza vitaonekana hapa na vitacheza bila mtandao.';

  @override
  String get savedMediaNoActiveDownloads => 'Hakuna kinachopakuliwa kwa sasa';

  @override
  String get savedMediaNoResults =>
      'Hakuna vipakuliwa vinavyolingana na utafutaji huo';

  @override
  String get savedMediaPlayFromStart => 'Cheza kuanzia mwanzo';

  @override
  String get savedMediaGoToDetails => 'Nenda kwenye maelezo';

  @override
  String get savedMediaDeleteDownload => 'Futa kipakuliwa';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Futa $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Futa vipindi $count',
      one: 'Futa kipindi 1',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Fungua mfululizo';

  @override
  String get savedMediaPlayNextUnwatched => 'Cheza kinachofuata kisichotazamwa';

  @override
  String get savedMediaRead => 'Soma';

  @override
  String get savedMediaCancelDownload => 'Ghairi upakuaji';

  @override
  String get sortBySize => 'Ukubwa';

  @override
  String get sortByName => 'Jina';

  @override
  String get sortByDateAdded => 'Tarehe iliyoongezwa';

  @override
  String get storageLimit => 'Kikomo cha Hifadhi';

  @override
  String get noLimit => 'Hakuna kikomo';

  @override
  String get deleteAllDownloads => 'Futa Vipakuliwa Vyote';

  @override
  String get deleteAllDownloadsWarning =>
      'Hii itaondoa faili zote za midia zilizopakuliwa na haiwezi kutenduliwa.';

  @override
  String get deleteAll => 'Futa Zote';

  @override
  String get deleteSelected => 'Futa Uliochaguliwa';

  @override
  String deleteSelectedCount(int count) {
    return 'Futa vipengee $count vilivyopakuliwa?';
  }

  @override
  String get musicAndAudiobooks => 'Vitabu vya Muziki na Sikizi';

  @override
  String get images => 'Picha';

  @override
  String get database => 'Hifadhidata';

  @override
  String ofStorageLimit(String limit) {
    return 'kati ya kikomo cha $limit';
  }

  @override
  String get settings => 'Mipangilio';

  @override
  String get settingsSearchHint => 'Tafuta mipangilio';

  @override
  String get authentication => 'Uthibitishaji';

  @override
  String get autoLoginServerManagement =>
      'Kuingia kiotomatiki, usimamizi wa seva';

  @override
  String get pinCode => 'Msimbo wa PIN';

  @override
  String get setUpPinCodeProtection => 'Weka ulinzi wa msimbo wa PIN';

  @override
  String get parentalControls => 'Udhibiti wa Wazazi';

  @override
  String get contentRatingRestrictions => 'Vikwazo vya ukadiriaji wa maudhui';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, azimio, tabia';

  @override
  String get languageSizeAppearance => 'Lugha, ukubwa, muonekano';

  @override
  String get qualityStorage => 'Ubora, uhifadhi';

  @override
  String get mediaRequestIntegration => 'Ujumuishaji wa ombi la media';

  @override
  String get switchServer => 'Badilisha Seva';

  @override
  String get signOut => 'Ondoka';

  @override
  String get versionLicenses => 'Toleo, leseni';

  @override
  String get account => 'Akaunti';

  @override
  String get signInAndSecurity => 'Ingia na usalama';

  @override
  String get administration => 'Utawala';

  @override
  String get serverSettingsUsersLibraries =>
      'Mipangilio ya seva, watumiaji, maktaba';

  @override
  String get customization => 'Kubinafsisha';

  @override
  String get themeAndLayout => 'Mandhari na mpangilio';

  @override
  String get videoAndSubtitles => 'Video na manukuu';

  @override
  String get pluginAndRequests => 'Programu-jalizi na maombi';

  @override
  String get customizeAccountPlaybackInterface =>
      'Geuza kukufaa akaunti, uchezaji na tabia ya kiolesura';

  @override
  String optionsCount(int count) {
    return 'chaguo $count';
  }

  @override
  String get themeAndAppearance => 'Mandhari na Mwonekano';

  @override
  String get focusBorderColor => 'Lenga Rangi ya Mpaka';

  @override
  String get focusColorThemeDefault => 'Chaguo-msingi la Mandhari';

  @override
  String get watchedIndicators => 'Viashiria Vilivyotazamwa';

  @override
  String get showPosterLabels => 'Lebo za Mabango';

  @override
  String get showPosterLabelsSubtitle =>
      'Onyesha lebo kwenye mabango, kama vile 4K au HDR.';

  @override
  String get always => 'Daima';

  @override
  String get mixedRowsOnly => 'Safu mchanganyiko pekee';

  @override
  String get hideUnwatched => 'Ficha Isiyotazamwa';

  @override
  String get episodesOnly => 'Vipindi Pekee';

  @override
  String get never => 'Kamwe';

  @override
  String get focusExpansionAnimation => 'Lenga Upanuzi Uhuishaji';

  @override
  String get desktopUiScale => 'Kiwango cha UI cha Kompyuta ya Mezani';

  @override
  String get scaleFocusedCards => 'Kadi na vigae vilivyolengwa au kuelea juu';

  @override
  String get seriesThumbnails => 'Vijipicha vya mfululizo';

  @override
  String get seriesThumbnailsDescription =>
      'Vipindi pekee: tumia mchoro wa mfululizo unaolingana na kila aina ya picha ya safu mlalo';

  @override
  String get homeRowInfoOverlay => 'Uwekeleaji wa Taarifa za Safu ya Nyumbani';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Onyesha kichwa na metadata unapovinjari safu mlalo za mwanzo';

  @override
  String get clockDisplay => 'Onyesho la Saa';

  @override
  String get inMenus => 'Katika Menyu';

  @override
  String get inVideo => 'Katika Video';

  @override
  String get seasonalEffects => 'Athari za Msimu';

  @override
  String get seasonalEffectsDescription =>
      'Athari za kuona na mapambo ya msimu';

  @override
  String get loadingAnimation => 'Uhuishaji wa Kupakia';

  @override
  String get loadingAnimationDescription =>
      'Geuza kukufaa uhuishaji wa kupakia unaotumika kote katika Moonfin';

  @override
  String get loadingAnimationConfiguration => 'Usanidi wa Uhuishaji wa Kupakia';

  @override
  String get loadingAnimationImage => 'Picha';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Nembo ya Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Kizunguko';

  @override
  String get loadingAnimationImageRunner => 'Mkimbiaji';

  @override
  String get loadingAnimationImageMoonPhases => 'Awamu za Mwezi';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Awamu za Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Awamu za Neonfin';

  @override
  String get loadingAnimationSize => 'Ukubwa wa Uhuishaji';

  @override
  String get loadingAnimationSizeThumbnail => 'Kijipicha';

  @override
  String get loadingAnimationSizeSmall => 'Ndogo';

  @override
  String get loadingAnimationSizeMedium => 'Kati';

  @override
  String get loadingAnimationSizeLarge => 'Kubwa';

  @override
  String get loadingAnimationPosition => 'Nafasi ya Uhuishaji';

  @override
  String get loadingAnimationPositionTopLeft => 'Juu-Kushoto';

  @override
  String get loadingAnimationPositionTopCenter => 'Juu-Katikati';

  @override
  String get loadingAnimationPositionTopRight => 'Juu-Kulia';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Katikati-Kushoto';

  @override
  String get loadingAnimationPositionMiddle => 'Katikati';

  @override
  String get loadingAnimationPositionMiddleRight => 'Katikati-Kulia';

  @override
  String get loadingAnimationPositionBottomLeft => 'Chini-Kushoto';

  @override
  String get loadingAnimationPositionBottomCenter => 'Chini-Katikati';

  @override
  String get loadingAnimationPositionBottomRight => 'Chini-Kulia';

  @override
  String get loadingAnimationPositionBouncing => 'Inayoruka';

  @override
  String get loadingAnimationSpeed => 'Kasi ya Uhuishaji';

  @override
  String get loadingAnimationSpeedSlow => 'Polepole';

  @override
  String get loadingAnimationSpeedModerate => 'Wastani';

  @override
  String get loadingAnimationSpeedFast => 'Haraka';

  @override
  String get loadingAnimationSpeedUltra => 'Haraka Zaidi';

  @override
  String get showLoadingAnimationText => 'Onyesha Maandishi';

  @override
  String get loadingAnimationPreview => 'Onyesho la Awali';

  @override
  String get snow => 'Theluji';

  @override
  String get fireworks => 'Fataki';

  @override
  String get confetti => 'Konfeti';

  @override
  String get fallingLeaves => 'Kuanguka Majani';

  @override
  String get seasonalChristmas => 'Krismasi';

  @override
  String get seasonalPetals => 'Petali za Majira ya Kuchipua';

  @override
  String get seasonalFireflies => 'Vimulimuli';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Msongamano';

  @override
  String get seasonalDensityLight => 'Nyepesi';

  @override
  String get seasonalDensityNormal => 'Kawaida';

  @override
  String get seasonalDensityHeavy => 'Nzito';

  @override
  String get seasonalFollower => 'Kifuata Chaguo';

  @override
  String get seasonalFollowerDescription =>
      'Pambo la sikukuu, kama vile planchette ya Halloween, linafuata unachokichagua kwenye Mwanzo';

  @override
  String get seasonalFollowerPointerDescription =>
      'Kipambo cha sikukuu, kama planchette ya Halloween, huchukua nafasi ya kielekezi cha kipanya kwenye Mwanzo';

  @override
  String get seasonalRow => 'Safu ya Msimu';

  @override
  String get seasonalRowDescription =>
      'Onyesha safu ya filamu za sikukuu kutoka kwenye maktaba yako, pamoja na mapendekezo ya Seerr yanapopatikana.';

  @override
  String get seasonalRowSubtitle => 'Ya Msimu';

  @override
  String get seasonalRowCountry => 'Nchi';

  @override
  String get seasonalRowCountryAuto => 'Kiotomatiki';

  @override
  String get countryUnitedStates => 'Marekani';

  @override
  String get countryCanada => 'Kanada';

  @override
  String get seasonalRowCountryOther => 'Nyingine';

  @override
  String get seasonalRowHolidays => 'Sikukuu';

  @override
  String get seasonalRowHolidaysHint =>
      'Ondoa tiki kwenye sikukuu ili kuficha safu yake.';

  @override
  String get seasonalRowAllYear => 'Onyesha Mwaka Mzima';

  @override
  String get seasonalRowAllYearDescription =>
      'Onyesha pia safu ya sikukuu nje ya tarehe za sikukuu, sikukuu tofauti iliyotiwa tiki kila siku.';

  @override
  String get holidayNewYear => 'Mwaka Mpya';

  @override
  String get holidayValentines => 'Siku ya Wapendanao';

  @override
  String get holidayEaster => 'Pasaka';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Sikukuu ya Shukrani';

  @override
  String get holidayChristmas => 'Filamu za Krismasi';

  @override
  String get holidayLunarNewYear => 'Mwaka Mpya wa Mwezi';

  @override
  String get holidayDiwali => 'Diwali';

  @override
  String get themeMusic => 'Muziki wa Mandhari';

  @override
  String get playThemeMusicOnDetailPages =>
      'Cheza muziki wa mandhari kwenye kurasa za maelezo';

  @override
  String get themeMusicVolume => 'Sauti ya Muziki wa Mandhari';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows =>
      'Muziki wa Mandhari kwenye Safu Mlalo za Nyumbani';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Cheza unapovinjari skrini ya nyumbani';

  @override
  String get loopThemeMusic => 'Rudia Muziki wa Mandhari';

  @override
  String get loopThemeMusicSubtitle =>
      'Rudia wimbo badala ya kuucheza mara moja';

  @override
  String get detailsBackgroundBlur => 'Ukungu wa Mandharinyuma ya Maelezo';

  @override
  String get detailsBackgroundOpacity => 'Uwazi wa Mandharinyuma';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Ukungu wa Mandharinyuma ya Kuvinjari';

  @override
  String get maxStreamingBitrate => 'Upeo wa Bitrate ya Utiririshaji';

  @override
  String get maxResolution => 'Azimio la Juu';

  @override
  String get playerZoomMode => 'Modi ya Kukuza Mchezaji';

  @override
  String get settingsScrollWheelAction => 'Gurudumu la kusogeza la kipanya';

  @override
  String get settingsScrollWheelActionDescription =>
      'Chagua kitendo cha kusogeza gurudumu la kipanya juu ya video wakati wa uchezaji.';

  @override
  String get scrollWheelActionOff => 'Imezimwa';

  @override
  String get scrollWheelActionSeek => 'Sogeza (mbele / nyuma)';

  @override
  String get scrollWheelActionVolume => 'Sauti';

  @override
  String get playerTooltipVolume => 'Sauti';

  @override
  String get fit => 'Inafaa';

  @override
  String get autoCrop => 'Mazao ya Kiotomatiki';

  @override
  String get cropBlackBars => 'Kata Kingo Nyeusi';

  @override
  String get settingsCropBlackBarsDescription =>
      'Tambua kingo nyeusi zilizowekwa kwenye video baada ya uchezaji kuanza, zikate, kisha jaza skrini. Kata upya kupitia kitufe cha kukuza kwenye kichezaji.';

  @override
  String get cropBlackBarsRecropInterval => 'Muda wa Kukata Upya';

  @override
  String get cropBlackBarsOnce => 'Mara moja mwanzoni';

  @override
  String get cropBlackBarsEverySecond => 'Kila sekunde';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Fuata mabadiliko ya uwiano wa picha wakati wa uchezaji.';

  @override
  String get playerRecroppingBlackBars => 'Inakata upya kingo nyeusi';

  @override
  String get playerBlackBarsCropped => 'Kingo nyeusi zimekatwa';

  @override
  String get playerNoBlackBarsFound => 'Hakuna kingo nyeusi zilizopatikana';

  @override
  String get playerBlackBarsNotDetected =>
      'Imeshindwa kutambua kingo nyeusi. Jaribu tena kwenye sehemu yenye mwanga zaidi';

  @override
  String get stretch => 'Nyosha';

  @override
  String get refreshRateSwitching => 'Onyesha upya Kiwango cha Kubadilisha';

  @override
  String get disabled => 'Imezimwa';

  @override
  String get manual => 'Kwa Mkono';

  @override
  String get autoDetect => 'Tambua Otomatiki';

  @override
  String get scaleOnTv => 'Kiwango kwenye TV';

  @override
  String get scaleOnDevice => 'Kupima kwenye Kifaa';

  @override
  String get trickPlay => 'Mchezo wa hila';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Onyesha vijipicha vya kukagua unapotafuta';

  @override
  String get trickplayDisplayStyleSingle => 'Picha Ndogo Moja';

  @override
  String get trickplayDisplayStyleStrip => 'Ukanda wa Picha';

  @override
  String get trickplayModeFull => 'Skrini Nzima';

  @override
  String get trickplaySettingsPreviewHint =>
      'Buruta kitelezi ili kuona onyesho la awali la kusogeza';

  @override
  String get trickplayPreviewScale => 'Ukubwa wa Onyesho la Awali';

  @override
  String get trickplayVerticalOffset => 'Umbali Kutoka Upau wa Muda';

  @override
  String get trickplayFollowScrubPosition => 'Fuata Sehemu ya Kusogeza';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Onyesho la awali linateleza kwenye upau wa muda unaposogeza, badala ya kubaki katikati';

  @override
  String get trickplayPauseWhileScrubbing => 'Sitisha Wakati wa Kusogeza';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Uchezaji husitishwa unaposogeza na kuendelea unapobonyeza cheza. Zima chaguo hili ili uendelee kucheza na kuruka moja kwa moja hadi sehemu mpya';

  @override
  String get showDescriptionOnPause => 'Onyesha Maelezo kuhusu Kusitisha';

  @override
  String get dimVideoShowOverview =>
      'Fifisha video na uonyeshe maandishi ya muhtasari huku umesitishwa';

  @override
  String get showChapterMarkers => 'Alama za Sura';

  @override
  String get showChapterMarkersDescription =>
      'Weka alama mahali kila sura inapoanza kwenye upau wa kusogeza';

  @override
  String get osdLockButton => 'Kitufe cha Kufunga OSD';

  @override
  String get osdLockButtonDescription =>
      'Onyesha kitufe cha kufunga kinachozuia ingizo la mguso hadi kibonyezwe kwa muda mrefu';

  @override
  String get playerSwipeGestures => 'Kutelezesha kwa Sauti na Mwangaza';

  @override
  String get playerSwipeGesturesDescription =>
      'Telezesha juu au chini kwenye kichezaji ili kubadilisha mwangaza upande wa kushoto na sauti upande wa kulia';

  @override
  String get playerSwipeSeek => 'Telezesha ili Kusogeza';

  @override
  String get playerSwipeSeekDescription =>
      'Telezesha kushoto au kulia kwenye kichezaji ili kurudi nyuma au kwenda mbele vidhibiti vikiwa vimefichwa';

  @override
  String get invertGestureIndicators => 'Geuza Viashiria vya Ishara';

  @override
  String get invertGestureIndicatorsDescription =>
      'Weka viashiria vya mwangaza na sauti upande uleule au upande wa pili wa skrini kutoka upande ulipotelezesha';

  @override
  String get gestureIndicatorSame => 'Upande Uleule';

  @override
  String get gestureIndicatorInverted => 'Kinyume';

  @override
  String get osdButtons => 'Vitufe vya Kichezaji';

  @override
  String get osdButtonsDescription =>
      'Chagua vitufe vinavyoonyeshwa kwenye kichezaji';

  @override
  String get osdButtonsSectionDescription =>
      'Vidhibiti vya uchezaji huonyeshwa kila wakati. Kila kitu kilicho hapa chini ni chaguo lako, na kila aina ya kifaa huhifadhi orodha yake.';

  @override
  String get detailButtons => 'Vitufe vya Vitendo';

  @override
  String get detailButtonsDescription =>
      'Chagua vitufe vinavyoonyeshwa kwenye skrini ya maelezo';

  @override
  String get detailButtonsSectionDescription =>
      'Kitufe cha Cheza huwa cha kwanza kila wakati na vitufe vilivyofungwa huonyeshwa kila wakati. Kila kitu kingine ni chaguo lako, na kila aina ya kifaa huhifadhi orodha yake.';

  @override
  String get actionButtonsOnScreen => 'Vitufe vya Vitendo kwenye Skrini';

  @override
  String get actionButtonsOnScreenDescription =>
      'Geuza kukufaa ni vitufe vingapi vya vitendo vinavyoonekana kabla ya kuwekwa kwenye menyu ya Vitendo Zaidi.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage huonyesha vitufe visivyozidi 5, Quick Look 6, na Frost 5 au 6 kulingana na skrini. Vingine viko chini ya Zaidi.';

  @override
  String get actionButtonsOnScreenAuto =>
      'Otomatiki (Chaguo-msingi la Mandhari)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (Cheza pekee)';

  @override
  String get actionButtonsOnScreenAll => 'Vyote (Kusogeza Mlalo)';

  @override
  String get detailMetadata => 'Safu ya Metadata';

  @override
  String get detailMetadataDescription =>
      'Chagua na upange upya taarifa za maudhui zinazoonyeshwa kwenye skrini ya maelezo';

  @override
  String get detailMetadataSectionDescription =>
      'Washa au zima vipengee vya metadata, na upange mpangilio wake kwenye skrini ya maelezo. Kila aina ya kifaa huhifadhi orodha yake.';

  @override
  String get detailMetadataYear => 'Mwaka wa Kutolewa';

  @override
  String get detailMetadataParentalRating => 'Ukadiriaji wa Wazazi';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Muda na Misimu';

  @override
  String get detailMetadataStatus => 'Hali ya Mfululizo';

  @override
  String get detailMetadataStatusSubtitle =>
      'Huonyesha kama mfululizo unaendelea, umemalizika, au unarejea';

  @override
  String get detailMetadataGenres => 'Aina';

  @override
  String get detailMetadataSeerrAvailability => 'Upatikanaji wa Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Huonyesha hali ya ombi na upatikanaji wa maudhui kutoka Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Vipindi Vijavyo';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Hutumia Sonarr na TMDB kuonyesha tarehe za matoleo yajayo';

  @override
  String get detailSections => 'Sehemu';

  @override
  String get detailSectionsDescription =>
      'Chagua sehemu za skrini ya Maelezo za kuonyesha';

  @override
  String get detailSectionsScreenDescription =>
      'Sehemu zinazoweza kuonyeshwa na mtindo wa sasa wa skrini ya Maelezo pekee ndizo zilizoorodheshwa. Kuficha moja huificha katika kila mtindo ulio nayo.';

  @override
  String get detailSectionGroupHeader => 'Kichwa';

  @override
  String get detailSectionGroupSections => 'Sehemu';

  @override
  String get detailSectionGroupPerson => 'Kurasa za watu';

  @override
  String get detailSectionGroupCollection => 'Kurasa za mkusanyiko';

  @override
  String get detailSectionGroupOther => 'Nyingine';

  @override
  String get detailSectionLogo => 'Nembo';

  @override
  String get detailSectionLogoSubtitle =>
      'Huonyesha kichwa kama maandishi ikiwa imezimwa';

  @override
  String get detailSectionTagline => 'Mstari wa tagi';

  @override
  String get detailSectionPoster => 'Bango';

  @override
  String get detailSectionVersionBadge => 'Beji ya toleo';

  @override
  String get detailSectionUpNext => 'Inayofuata';

  @override
  String get detailSectionLyrics => 'Maneno ya Wimbo';

  @override
  String get detailSectionCast => 'Tuma';

  @override
  String get detailSectionCastSubtitle => 'Pia kwenye kurasa za mikusanyiko';

  @override
  String get detailSectionCrew => 'Waongozaji na waandishi';

  @override
  String get detailSectionStudios => 'Studio';

  @override
  String get detailSectionChapters => 'Sura';

  @override
  String get detailSectionExtras => 'Nyongeza';

  @override
  String get detailSectionCollections => 'Mikusanyiko';

  @override
  String get detailSectionMoreLikeThis => 'Zaidi Kama Hii';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Pia albamu na wasanii wanaofanana';

  @override
  String get detailSectionMoreEpisodes => 'Vipindi zaidi';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Kwenye kurasa za vipindi';

  @override
  String get detailSectionMediaInfo => 'Taarifa za maudhui';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Faili, mitiririko na ukaguzi wa Uchezaji wa Moja kwa Moja';

  @override
  String get detailSectionSeerrGenresTags => 'Aina na lebo';

  @override
  String get detailSectionSeerrStats => 'Takwimu';

  @override
  String get detailSectionSeerrStreaming => 'Huduma za utiririshaji';

  @override
  String get seerrStreamingOn => 'Inatiririshwa kwenye';

  @override
  String get detailSectionSeerrRecommendations => 'Mapendekezo';

  @override
  String get detailSectionSeerrSimilar => 'Maudhui yanayofanana';

  @override
  String get detailSectionSeerrCollection => 'Bango pana la mkusanyiko';

  @override
  String get detailSectionSeerrPersonAppearances => 'Mionekano';

  @override
  String get detailSectionSeerrPersonCrew => 'Kazi za timu ya utayarishaji';

  @override
  String get detailSectionPersonPagesSubtitle => 'Kwenye kurasa za watu';

  @override
  String get detailSectionBiography => 'Wasifu';

  @override
  String get detailSectionBirthplace => 'Mahali pa kuzaliwa';

  @override
  String get detailSectionPersonLinks => 'Viungo';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB na mitandao ya kijamii';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Huonyeshwa kwenye kurasa ambazo Minimalist huziachia Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Ushiriki kama mgeni';

  @override
  String get detailSectionMusicVideos => 'Video za muziki';

  @override
  String get detailSectionPlaylistOrder => 'Mpangilio wa orodha ya kucheza';

  @override
  String get detailSectionBookGenres => 'Aina za vitabu';

  @override
  String get detailSectionPhotoExif => 'Maelezo ya picha';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Inayofuata: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Leo';

  @override
  String get upcomingEpisodeTomorrow => 'Kesho';

  @override
  String get radarrCalendarRow => 'Filamu Zijazo (Radarr)';

  @override
  String get sonarrCalendarRow => 'Vipindi Vijavyo vya TV (Sonarr)';

  @override
  String get mergedCalendarRow => 'Matoleo Yajayo';

  @override
  String get arrCalendarsRowSubtitle => 'Kalenda za Radarr na Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Kalenda ya Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Kalenda ya Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Baada ya siku $days',
      one: 'Kesho',
      zero: 'Leo',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Sinema';

  @override
  String get calendarReleaseDigital => 'Dijitali';

  @override
  String get calendarReleasePhysical => 'Nakala Halisi';

  @override
  String get upcomingCalendars => 'Kalenda Zijazo';

  @override
  String get upcomingCalendarsDescription =>
      'Chagua kinachoonyeshwa na safu za Radarr na Sonarr.';

  @override
  String get radarrCalendarShowCinema => 'Onyesha Matoleo Yajayo ya Sinema';

  @override
  String get radarrCalendarShowDigital =>
      'Onyesha Matoleo Yajayo ya Kidijitali';

  @override
  String get radarrCalendarShowPhysical =>
      'Onyesha Matoleo Yajayo ya Nakala Halisi';

  @override
  String get calendarShowReleaseDate =>
      'Onyesha Tarehe ya Kutolewa kwenye Skrini ya Mwanzo';

  @override
  String get radarrCalendarHideDownloaded =>
      'Ficha Filamu Zilizopo Tayari kwenye Seva';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Onyesha Maelezo ya Kipindi';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Ficha Vipindi Vilivyopo Tayari kwenye Seva';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Unganisha Kalenda za Sonarr na Radarr';

  @override
  String get moveUp => 'Sogeza Juu';

  @override
  String get moveDown => 'Sogeza Chini';

  @override
  String get buttonOrderHint =>
      'Tumia mishale kubadilisha mpangilio. Kwenye rimoti, kushoto na kulia husogeza kitufe kilichoangaziwa. Kukizima hukishusha chini ya vingine.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Huonekana tu ukiwa kwenye kikundi cha kutazama pamoja';

  @override
  String get orientationLock => 'Funga Mwelekeo';

  @override
  String get fullscreen => 'Skrini Nzima';

  @override
  String get audioBehavior => 'Tabia ya Sauti';

  @override
  String get downmixToStereo => 'Mchanganyiko wa chini hadi Stereo';

  @override
  String get defaultAudioLanguage => 'Lugha Chaguomsingi ya Sauti';

  @override
  String get fallbackAudioLanguage => 'Lugha Mbadala ya Sauti';

  @override
  String get preferDefaultAudioTrack =>
      'Pendelea Mkondo Chaguo-msingi wa Sauti';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Chagua mkondo ambao faili limeuweka kama chaguo-msingi kabla ya kuoanisha lugha.';

  @override
  String get preferAudioDescription => 'Pendelea Mikondo ya Maelezo ya Sauti';

  @override
  String get preferAudioDescriptionDescription =>
      'Pendelea mikondo ya maelezo ya sauti kuliko mikondo ya kawaida.';

  @override
  String get autoServerDefault => 'Otomatiki (Chaguomsingi ya Seva)';

  @override
  String get english => 'Kiingereza';

  @override
  String get spanish => 'Kihispania';

  @override
  String get french => 'Kifaransa';

  @override
  String get german => 'Kijerumani';

  @override
  String get italian => 'Kiitaliano';

  @override
  String get portuguese => 'Kireno';

  @override
  String get japanese => 'Kijapani';

  @override
  String get korean => 'Kikorea';

  @override
  String get chinese => 'Kichina';

  @override
  String get russian => 'Kirusi';

  @override
  String get arabic => 'Kiarabu';

  @override
  String get hindi => 'Kihindi';

  @override
  String get dutch => 'Kiholanzi';

  @override
  String get swedish => 'Kiswidi';

  @override
  String get norwegian => 'Kinorwe';

  @override
  String get danish => 'Kideni';

  @override
  String get finnish => 'Kifini';

  @override
  String get polish => 'Kipolandi';

  @override
  String get ac3Passthrough => 'Njia ya AC3';

  @override
  String get dtsPassthrough => 'Njia ya DTS';

  @override
  String get trueHdSupport => 'Msaada wa TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Sauti ya Bitstream DTS kwa AVR pekee; inahitaji usaidizi wa mpokeaji na wimbo wa chanzo wa DTS';

  @override
  String get settingsAudioFallbackCodec => 'Kodeki Mbadala ya Sauti';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Chagua muundo lengwa wa kubadilisha msimbo wa sauti ya chaneli nyingi wakati mkondo asili hauwezi kuchezwa moja kwa moja au kupitishwa.';

  @override
  String get transcodeAudioCodecs => 'Kodeki za Sauti za Kugeuza Umbizo';

  @override
  String get transcodeAudioCodecsDescription =>
      'Seva inageuza sauti katika miundo hii badala ya kuituma jinsi ilivyo.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Tambua Kiotomatiki\n(Inapendekezwa)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Chaguo-msingi)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Stereo Pekee)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Yenye Ufanisi)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Bila Hasara)';

  @override
  String get settingsMaxAudioChannels => 'Chaneli za Juu za Sauti';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Sanidi idadi ya juu ya chaneli za mfumo wako wa sauti. Mikondo ya chaneli nyingi inayozidi kikomo hiki itapunguzwa au kubadilishwa msimbo.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Tambua Kiotomatiki\n(Chaguo-msingi la Maunzi)';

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
  String get settingsAudioPassthroughAdvanced => 'Passthrough (Ya Kina)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough ya Kodeki';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Washa miundo ambayo AVR au kifaa chako cha HDMI kinaunga mkono pekee.';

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
      'Jinsi sauti ya kuzingira iliyobanwa inavyofika kwenye TV au kipokea sauti chako.';

  @override
  String get settingsAudioDelayDecoded =>
      'Ucheleweshaji wa Sauti (Iliyosimbuliwa)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Hutumika kwa kila video kifaa hiki kinaposimbua sauti. Thamani hasi hucheza sauti mapema zaidi.';

  @override
  String get settingsAudioDelayPassthrough =>
      'Ucheleweshaji wa Sauti (Upitishaji wa Sauti)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Hutumika kwa kila video sauti inapopitishwa kwenye TV au kipokezi chako. Thamani hasi hucheza sauti mapema zaidi.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Imezimwa (simbua kila wakati kwenye kifaa hiki)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Otomatiki (lingana na uwezo wa kifaa uliotambuliwa)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Kwa Mkono (chagua maumbizo hapa chini)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Kifaa chako cha Apple huamua chenyewe ni sauti ipi inafika kwenye kipokezi chako bila mabadiliko. DTS na TrueHD husimbuliwa kwanza kwenye kifaa kila wakati.';

  @override
  String get settingsAudioPassthroughOutput => 'Toleo la Upitishaji wa Sauti';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Kinachofunga mikondo ya biti kwa muunganisho wa HDMI. Jaribu kifungaji cha programu ikiwa upitishaji wa sauti hauna sauti au unasuasua kwenye kifaa hiki.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Otomatiki, kifungaji cha mfumo (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Kifungaji cha programu (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Programu (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Kifungaji cha programu kwa TrueHD pekee';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Programu (TrueHD pekee)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Hufanya kazi na TV na vipokezi vingi. Anza hapa.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Jaribu chaguo hili ikiwa upitishaji wa sauti hauna sauti au unasuasua kwa Otomatiki.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Jaribu chaguo hili ikiwa TrueHD inacheza bila Atmos kwa Otomatiki, lakini miundo mingine haianzi kwa kifungaji cha programu.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Simbua Upitishaji wa Sauti Kimya';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Ikiwa toleo haliwezi kucheza mkondo wa upitishaji wa sauti na likabaki kimya, usimbue kwenye kifaa hiki badala yake.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Changanya sauti yote iliyosimbuliwa iwe mikondo miwili.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Pitisha sauti ya E-AC-3 moja kwa moja, ikijumuisha Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Pitisha sauti ya DTS-HD moja kwa moja, ikijumuisha DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Pitisha sauti ya TrueHD moja kwa moja, ikijumuisha Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD Passthrough';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Uwezo wa Sauti Uliotambuliwa';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Hakuna muhtasari wa uwezo wa wakati wa utekelezaji unaopatikana bado.';

  @override
  String get settingsAudioRouteLabel => 'Njia';

  @override
  String get settingsAudioDecodeLabel => 'Usimbuaji';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Njia ya sauti ya HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Spika';

  @override
  String get settingsAudioRouteHeadphones => 'Vipokea sauti';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'Hali ya Usiku';

  @override
  String get compressDynamicRange => 'Finyaza masafa yanayobadilika';

  @override
  String get advancedMpv => 'mpv ya hali ya juu';

  @override
  String get enableCustomMpvConf => 'Washa Custom mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Tumia mpv.conf iliyoainishwa na mtumiaji kabla ya uchezaji kuanza';

  @override
  String get unsafeAdvancedMpvOptions => 'Chaguo za Kina za mpv zisizo salama';

  @override
  String get unsafeMpvOptionsDescription =>
      'Ruhusu seti pana ya chaguzi za mpv. Inaweza kuvunja tabia ya kucheza tena.';

  @override
  String get hardwareDecoding => 'Usimbuaji wa maunzi';

  @override
  String get hardwareDecodingSubtitle =>
      'Inaweza kuboresha utendakazi lakini inaweza kusababisha matatizo ya kucheza kwenye baadhi ya vifaa.';

  @override
  String get nextUpAndQueuing => 'Inayofuata na Kuweka Foleni';

  @override
  String get nextUpDisplay => 'Onyesho linalofuata';

  @override
  String get extended => 'Imepanuliwa';

  @override
  String get minimal => 'Ndogo';

  @override
  String get nextUpTimeout => 'Muda Unaofuata Umekwisha';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Kuweka Foleni kwa Vyombo vya Habari';

  @override
  String get autoQueueNextEpisodes => 'Panga vipindi vifuatavyo';

  @override
  String get stillWatchingPrompt => 'Bado Unatazama Uhakika';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Baada ya vipindi $episodes / saa $hours';
  }

  @override
  String get resumeAndSkip => 'Endelea na Uruke';

  @override
  String get resumeRewind => 'Endelea Kurudisha nyuma';

  @override
  String get unpauseRewind => 'Acha Kurejesha nyuma';

  @override
  String get fiveSeconds => '5 sekunde';

  @override
  String get tenSeconds => 'Sekunde 10';

  @override
  String get fifteenSeconds => 'Sekunde 15';

  @override
  String get thirtySeconds => 'Sekunde 30';

  @override
  String get skipBackLength => 'Ruka Urefu wa Nyuma';

  @override
  String get skipForwardLength => 'Ruka Urefu wa Mbele';

  @override
  String get customMpvConfPath => 'Njia maalum ya mpv.conf';

  @override
  String get notSetMpvConf =>
      'Haijawekwa. Moonfin itajaribu mpv.conf chaguo-msingi katika folda za programu/data.';

  @override
  String get selectMpvConf => 'Chagua mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Mipangilio ya mtindo (ukubwa, rangi, mkato) inatumika kwa manukuu yanayotegemea maandishi (SRT, VTT, TTML). Manukuu ya ASS/SSA hutumia mtindo wao wenyewe uliopachikwa isipokuwa \"ASS/SSA Direct Play\" imezimwa. Manukuu ya Bitmap (PGS, DVB, VobSub) hayawezi kubadilishwa mtindo.';

  @override
  String get defaultSubtitleLanguage => 'Lugha Chaguomsingi ya Manukuu';

  @override
  String get subtitleDownloadLanguages => 'Lugha za Kupakua Manukuu';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Lugha za kutafuta unapopakua manukuu, hadi 5. Otomatiki hutafuta lugha moja iliyochaguliwa kutoka kwenye lugha yako chaguo-msingi ya manukuu au ya video.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Lugha Inayopendelewa ya Manukuu ya Pili';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Onyesha mkondo wa pili wa manukuu kwa wakati mmoja. Menyu ya manukuu kisha itakuuliza uchague mkondo mkuu au wa pili kwanza';

  @override
  String get defaultToNoSubtitles => 'Chaguomsingi kwa Hakuna Manukuu';

  @override
  String get turnOffSubtitlesByDefault => 'Zima manukuu kwa chaguomsingi';

  @override
  String get subtitleSize => 'Ukubwa wa Manukuu';

  @override
  String get primarySubtitleSlot => 'Mkondo Mkuu';

  @override
  String get secondarySubtitleSlot => 'Mkondo wa Pili';

  @override
  String get secondarySubtitleTrack => 'Manukuu ya Pili';

  @override
  String get secondaryDelayAdjustment => 'Marekebisho ya Ucheleweshaji wa Pili';

  @override
  String decreaseValue(String setting) {
    return 'Punguza $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Ongeza $setting';
  }

  @override
  String get textFillColor => 'Rangi ya Kujaza Maandishi';

  @override
  String get backgroundColor => 'Rangi ya Mandharinyuma';

  @override
  String get textStrokeColor => 'Rangi ya Kiharusi cha Maandishi';

  @override
  String get subtitleCustomization => 'Kubinafsisha Manukuu';

  @override
  String get subtitleCustomizationDescription =>
      'Badilisha mwonekano wa manukuu kukufaa';

  @override
  String get subtitleMode => 'Modi ya Manukuu';

  @override
  String get subtitleModeFlagged => 'Yaliyoalamishwa';

  @override
  String get subtitleModeAlways => 'Kila Wakati';

  @override
  String get subtitleModeForeign => 'Lugha ya Kigeni';

  @override
  String get subtitleModeForced => 'Yaliyolazimishwa';

  @override
  String get subtitleModeFlaggedDescription =>
      'Hucheza mikondo iliyoalamishwa katika metadata ya faili la maudhui kama \"default\" au \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Hupakia na kuonyesha manukuu kiotomatiki kila video inapoanza.';

  @override
  String get subtitleModeForeignDescription =>
      'Huwasha manukuu kiotomatiki ikiwa mkondo chaguo-msingi wa sauti uko katika lugha ya kigeni.';

  @override
  String get subtitleModeForcedDescription =>
      'Hupakia manukuu yaliyowekwa alama ya \"forced\" pekee.';

  @override
  String get subtitleModeNoneDescription =>
      'Huzima kabisa upakiaji wa manukuu wa kiotomatiki.';

  @override
  String get fallbackSubtitleLanguage => 'Lugha Mbadala ya Manukuu';

  @override
  String get subtitleStream => 'Mkondo wa Manukuu';

  @override
  String get subtitlePreviewText =>
      'Mbweha wa kahawia haraka anaruka juu ya mbwa mvivu';

  @override
  String get verticalOffset => 'Wima Offset';

  @override
  String get pgsDirectPlay => 'Uchezaji wa moja kwa moja wa PGS';

  @override
  String get directPlayPgsSubtitles => 'Cheza manukuu ya PGS moja kwa moja';

  @override
  String get assSsaDirectPlay => 'Uchezaji wa moja kwa moja wa ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Cheza manukuu ya ASS/SSA moja kwa moja';

  @override
  String get white => 'Nyeupe';

  @override
  String get black => 'Nyeusi';

  @override
  String get yellow => 'Njano';

  @override
  String get green => 'Kijani';

  @override
  String get cyan => 'Samawati';

  @override
  String get red => 'Nyekundu';

  @override
  String get transparent => 'Uwazi';

  @override
  String get semiTransparentBlack => 'Nusu-wazi Nyeusi';

  @override
  String get semiTransparentWhite => 'Nyeupe Nusu-wazi';

  @override
  String get lightGray => 'Kijivu Hafifu';

  @override
  String get darkGray => 'Kijivu Kilichokolea';

  @override
  String get blue => 'Bluu';

  @override
  String get magenta => 'Majenta';

  @override
  String get global => 'Ulimwenguni';

  @override
  String get desktop => 'Eneo-kazi';

  @override
  String get mobile => 'Simu ya Mkononi';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Mipangilio ya wasifu wa $profile imepakiwa.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Imeshindwa kupakia mipangilio ya wasifu wa $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Mipangilio ya ndani imesawazishwa na wasifu wa $profile.';
  }

  @override
  String get syncing => 'Inasawazisha...';

  @override
  String resetProfileTitle(String profile) {
    return 'Weka upya $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Hatua hii itafuta wasifu wa $profile kwenye seva na kurejesha kila mpangilio uliosawazishwa kwenye kifaa hiki katika chaguo-msingi.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Hatua hii itafuta kila wasifu uliohifadhiwa kwenye seva na kurejesha kila mpangilio uliosawazishwa kwenye kifaa hiki katika chaguo-msingi.';

  @override
  String profileReset(String profile) {
    return 'Wasifu wa $profile umewekwa upya kwenye chaguo-msingi.';
  }

  @override
  String get resetRatingsTitle => 'Weka upya ukadiriaji?';

  @override
  String get resetRatingsDescription =>
      'Hatua hii inarejesha kila mpangilio wa ukadiriaji kwenye chaguo-msingi, ikiwa ni pamoja na vyanzo vinavyoonyeshwa na utaratibu wa kuonekana kwake.';

  @override
  String get ratingsReset => 'Ukadiriaji umewekwa upya kwenye chaguo-msingi.';

  @override
  String failedToResetProfile(String profile) {
    return 'Imeshindwa kuweka upya wasifu wa $profile.';
  }

  @override
  String get profileSyncHidden => 'Usawazishaji wa Wasifu Umefichwa';

  @override
  String get enablePluginSyncDescription =>
      'Washa Usawazishaji wa Programu-jalizi ya Seva katika mipangilio ya Programu-jalizi ili kuonyesha vidhibiti vya wasifu hapa.';

  @override
  String get quality => 'Ubora';

  @override
  String get defaultDownloadQuality => 'Ubora Chaguomsingi wa Upakuaji';

  @override
  String get network => 'Mtandao';

  @override
  String get wifiOnlyDownloads => 'Vipakuliwa vya WiFi Pekee';

  @override
  String get tvOfflineDownloads => 'Washa Vipakuliwa vya Nje ya Mtandao';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Onyesha vitendo vya kupakua kwenye kurasa za vipengee';

  @override
  String get reportDownloadsActivity => 'Onyesha vipakuliwa kwenye seva';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Ruhusu msimamizi wa seva aone vipakuliwa vyako vilivyobadilishwa msimbo kwenye dashibodi';

  @override
  String get onlyDownloadOnWifi => 'Pakua tu wakati umeunganishwa kwenye WiFi';

  @override
  String get storage => 'Hifadhi';

  @override
  String get storageUsed => 'Hifadhi Imetumika';

  @override
  String get manage => 'Dhibiti';

  @override
  String get calculating => 'Inakokotoa...';

  @override
  String get downloadLocation => 'Pakua Mahali';

  @override
  String get defaultLabel => 'Chaguomsingi';

  @override
  String get sdCard => 'Kadi ya SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android inaruhusu Moonfin kuandika kwenye folda zake pekee, na kifaa hiki hakina hifadhi inayoweza kuondolewa. Washa Hifadhi kwenye folda ya Vipakuliwa hapo juu ili kuhifadhi vipakuliwa mahali ambapo programu nyingine zinaweza kuvifikia.';

  @override
  String get saveToDownloadsFolder => 'Hifadhi kwenye folda ya Vipakuliwa';

  @override
  String get downloadsVisibleToOtherApps =>
      'Vipakuliwa/Moonfin — inaonekana kwa programu zingine';

  @override
  String get dangerZone => 'Eneo la Hatari';

  @override
  String get clearAllDownloads => 'Futa Vipakuliwa Vyote';

  @override
  String get original => 'Asili';

  @override
  String get changeDownloadLocation => 'Badilisha Mahali pa Kupakua';

  @override
  String get changeDownloadLocationDescription =>
      'Vipakuliwa vipya vitahifadhiwa kwenye folda iliyochaguliwa. Vipakuliwa vilivyopo vitasalia katika eneo vilipo sasa na vinaweza kudhibitiwa kutoka kwa mipangilio ya Hifadhi.';

  @override
  String get confirm => 'Thibitisha';

  @override
  String get cannotWriteToFolder =>
      'Haiwezi kuandika kwa folda iliyochaguliwa. Tafadhali chagua eneo tofauti au toa vibali vya kuhifadhi.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Ungependa kuhifadhi kwenye folda ya Vipakuliwa?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Midia iliyopakuliwa itahifadhiwa kwenye Vipakuliwa/Moonfin kwenye kifaa chako. Faili hizi zitaonekana kwa programu zingine kama vile ghala yako au kicheza muziki.\n\nVipakuliwa vilivyopo vitasalia katika eneo vilipo sasa.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Inageuza Umbizo: Muda Uliobaki Haupatikani';

  @override
  String get enable => 'Wezesha';

  @override
  String get clearAllDownloadsWarning =>
      'Hii itafuta midia yote iliyopakuliwa na haiwezi kutenduliwa.';

  @override
  String get clearAll => 'Futa Zote';

  @override
  String get navigationStyle => 'Mtindo wa Urambazaji';

  @override
  String get topBar => 'Upau wa Juu';

  @override
  String get leftSidebar => 'Utepe wa Kushoto';

  @override
  String get showShuffleButton => 'Onyesha Kitufe cha Changanya';

  @override
  String get showGenresButton => 'Onyesha Kitufe cha Aina';

  @override
  String get showFavoritesButton => 'Onyesha Kitufe cha Vipendwa';

  @override
  String get showLiveTvButton => 'Onyesha Kitufe cha TV ya Moja kwa Moja';

  @override
  String get showDownloadsButton => 'Onyesha Kitufe cha Vipakuliwa';

  @override
  String get showLibrariesInButton => 'Onyesha Maktaba kwenye Upauzana';

  @override
  String get showLibrariesIndividually => 'Onyesha Maktaba Moja Moja';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Onyesha kila maktaba kama kitufe chake kwenye upau wa uelekezaji badala ya katika menyu ya Maktaba';

  @override
  String get navbarAlwaysExpanded =>
      'Panua Lebo za Upau wa Urambazaji Kila Wakati';

  @override
  String get showSeerrButton => 'Onyesha Kitufe cha Seerr';

  @override
  String get navbarOpacity => 'Uwazi wa Upau wa Urambazaji';

  @override
  String get navbarColor => 'Rangi ya Upau wa Urambazaji';

  @override
  String get mediaBarOverlayColor => 'Rangi ya Tabaka la Juu';

  @override
  String get mediaBarOverlayOpacity => 'Ukolezi wa Tabaka la Juu';

  @override
  String get gray => 'Kijivu';

  @override
  String get darkBlue => 'Bluu iliyokolea';

  @override
  String get purple => 'Zambarau';

  @override
  String get teal => 'Kijani-buluu';

  @override
  String get navy => 'Buluu Nyeusi';

  @override
  String get charcoal => 'Mkaa';

  @override
  String get brown => 'Kahawia';

  @override
  String get darkRed => 'Nyekundu Iliyokolea';

  @override
  String get darkGreen => 'Kijani Kijani';

  @override
  String get slate => 'Kijivu-buluu';

  @override
  String get indigo => 'Kihindi';

  @override
  String get libraryDisplay => 'Onyesho la Maktaba';

  @override
  String get posterLabel => 'Bango';

  @override
  String get thumbnailLabel => 'Kijipicha';

  @override
  String get bannerLabel => 'Bango';

  @override
  String get overridePerLibrarySettings =>
      'Batilisha Mipangilio ya Kila Maktaba';

  @override
  String get applyImageTypeToAllLibraries =>
      'Tumia aina ya picha kwenye maktaba zote';

  @override
  String get multiServerLibraries => 'Maktaba za Seva nyingi';

  @override
  String get showLibrariesFromAllServers =>
      'Onyesha maktaba kutoka kwa seva zote zilizounganishwa';

  @override
  String get mergeLibrariesByType =>
      'Unganisha Maktaba za Filamu na Vipindi vya TV';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Maktaba za seva nyingi zinapowashwa, onyesha maktaba moja ya Filamu na maktaba moja ya Vipindi vya TV kwa seva zote. Maudhui yaliyo kwenye seva kadhaa huorodheshwa mara moja.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kwenye seva $count',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Haijabadilishwa kwenye $servers';
  }

  @override
  String get recentlyAddedAndReleased =>
      'Zilizoongezwa na Kutolewa Hivi Karibuni';

  @override
  String get hideWatchedInRecentRows => 'Ficha Vilivyotazamwa';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Ficha maudhui yaliyotazamwa kwenye safu za Mwanzo za Vilivyoongezwa Hivi Karibuni na Vilivyotolewa Hivi Karibuni.';

  @override
  String get mergeRecentRowsByType =>
      'Unganisha Safu za Hivi Karibuni kwa Aina';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Unganisha maktaba tofauti za aina moja kwa safu za Mwanzo za Zilizoongezwa Hivi Karibuni na Zilizotolewa Hivi Karibuni.';

  @override
  String get libraryView => 'Mwonekano wa Maktaba';

  @override
  String get libraryStyle => 'Mtindo wa Maktaba ya Video';

  @override
  String get libraryStyleDescription =>
      'Ya Kawaida ni kichwa halisi chenye vitufe vya aikoni. Ya Kisasa inaweka utafutaji na vitufe vyenye lebo vya kupanga, kuweka makundi na kuchuja kwenye upau mmoja. Iliyopachikwa inahamisha vidhibiti na herufi kwenye paneli ya pembeni.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Ya Kawaida ni kichwa halisi chenye vitufe vya aikoni. Ya Kisasa inaongeza vitufe vidogo vyenye lebo vya kupanga, kuweka makundi na kuchuja chini ya utafutaji. Iliyopachikwa inaweka vidhibiti kwenye upau ulio chini ya skrini.';

  @override
  String get libraryStyleClassic => 'Klasiki';

  @override
  String get libraryStyleModern => 'Kisasa';

  @override
  String get libraryStyleDocked => 'Iliyopachikwa';

  @override
  String get bookLibraryStyle => 'Mtindo wa Maktaba ya Vitabu';

  @override
  String get bookLibraryStyleDescription =>
      'Ya Kawaida ni rafu asilia chini ya kitabu kilichoangaziwa. Chumba cha Kusoma hutanguliza unachokisoma kwenye kadi kubwa. Duka la Vitabu huvinjari maktaba nzima katika gridi.';

  @override
  String get bookLibraryStyleClassic => 'Klasiki';

  @override
  String get bookLibraryStyleReadingRoom => 'Chumba cha Kusomea';

  @override
  String get bookLibraryStyleBookstore => 'Duka la Vitabu';

  @override
  String get musicLibraryStyle => 'Mtindo wa Maktaba ya Muziki';

  @override
  String get musicLibraryStyleDescription =>
      'Ya Kawaida ni safu asilia chini ya kadi ya Rudi Tena. Ufikiaji wa Haraka huanza na gridi ya albamu na orodha zako za kucheza za hivi karibuni. Ya Kuzama hutanguliza albamu unayosikiliza.';

  @override
  String get musicLibraryStyleClassic => 'Klasiki';

  @override
  String get musicLibraryStyleQuickAccess => 'Ufikiaji wa Haraka';

  @override
  String get musicLibraryStyleImmersive => 'Yenye Mvuto';

  @override
  String get jumpBackIn => 'Rudi Ulipoishia';

  @override
  String get yourPlaylists => 'Orodha Zako za Kucheza';

  @override
  String get fromThisAlbum => 'Kutoka kwenye Albamu Hii';

  @override
  String get searchMusic => 'Tafuta Muziki';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mifululizo $count',
      one: 'mfululizo 1',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count vinaendelea';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vinjari vipengele vyote $count',
      one: 'Vinjari kipengele 1',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Tafuta vitabu';

  @override
  String get libraryShowLabel => 'Onyesha';

  @override
  String get libraryAToZ => 'A hadi Z';

  @override
  String get libraryJumpToLetter => 'Ruka hadi herufi';

  @override
  String get groupItemsIntoCollections => 'Panga Vipengee katika Makusanyo';

  @override
  String get hideCollectionAssociatedItems =>
      'Ficha vipengee vya maktaba vinavyohusiana na Mkusanyo unapovinjari maktaba';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'Ilani ya Kupanga Maktaba';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Ili kutumia mpangilio huu, tafadhali hakikisha mipangilio ya maktaba ya \"Panga filamu katika makusanyo\" na/au \"Panga vipindi katika makusanyo\" imewashwa chini ya mipangilio ya Onyesho ya maktaba yako kwenye seva yako ya Jellyfin au Emby.';

  @override
  String get libraryVisibility => 'Mwonekano wa Maktaba';

  @override
  String get libraryVisibilityDescription =>
      'Geuza mwonekano wa ukurasa wa nyumbani kwa kila maktaba. Anzisha tena Moonfin ili mabadiliko yaanze kutumika.';

  @override
  String get showInNavigation => 'Onyesha katika urambazaji';

  @override
  String get showInLatestMedia => 'Onyesha kwenye media za hivi punde';

  @override
  String get libraryOrder => 'Utaratibu wa Maktaba';

  @override
  String get libraryOrderSubtitle => 'Chagua mpangilio wa maktaba zako';

  @override
  String get libraryOrderDescription =>
      'Maktaba zako huonekana kwa mpangilio huu kwenye Maudhui Yangu, safu za Zilizoongezwa Hivi Karibuni na upau wa urambazaji. Mpangilio huu huhifadhiwa kwenye akaunti yako ya seva, kwa hivyo programu nyingine unazoingia pia huutumia.';

  @override
  String get libraryOrderTvHint =>
      'Bonyeza kushoto au kulia ili kusogeza maktaba iliyoangaziwa.';

  @override
  String get libraryOrderSaveFailed =>
      'Imeshindwa kuhifadhi mpangilio wa maktaba';

  @override
  String get sourceLibraries => 'Maktaba za Chanzo';

  @override
  String get sourceCollections => 'Makusanyo ya Chanzo';

  @override
  String get excludedGenres => 'Aina Zisizojumuishwa';

  @override
  String get selectAll => 'Chagua Zote';

  @override
  String itemsSelected(int count) {
    return '$count vimechaguliwa';
  }

  @override
  String get mediaBar => 'Upau wa Vyombo vya habari';

  @override
  String get mediaSources => 'Vyanzo vya Vyombo vya Habari';

  @override
  String get behavior => 'Tabia';

  @override
  String get seconds => 'sekunde';

  @override
  String get mediaBarMode => 'Mtindo wa Baa ya Vyombo vya habari';

  @override
  String get mediaBarModeDescription =>
      'Chagua kati ya mitindo mbalimbali ya upau wa midia, au zima upau wa midia';

  @override
  String get peekHomeRows => 'Chungulia Safu za Mwanzo';

  @override
  String get peekHomeRowsDescription =>
      'Onyesha nusu ya juu ya safu ya kwanza chini ya upau wa maudhui';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Imezimwa';

  @override
  String get mediaBarModeBookshelf => 'Rafu ya Vitabu';

  @override
  String get mediaBarModeGallery => 'Matunzio';

  @override
  String get mediaBarModeBanner => 'Bango';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Washa Upau wa Midia';

  @override
  String get showFeaturedContentSlideshow =>
      'Onyesha onyesho la slaidi la maudhui yaliyoangaziwa nyumbani';

  @override
  String get contentType => 'Aina ya Maudhui';

  @override
  String get mediaBarSourceType => 'Chanzo';

  @override
  String get mediaBarSourceRandom => 'Nasibu';

  @override
  String get mediaBarSortOrder => 'Utaratibu wa Kupanga';

  @override
  String get mediaBarSortOrderDescription =>
      'Mpangilio wa kuonyesha slaidi zilizochaguliwa kwenye upau wa midia';

  @override
  String get mediaBarSortDefault => 'Chaguo-msingi la Chanzo';

  @override
  String get mediaBarSortRandom => 'Nasibu';

  @override
  String get mediaBarSortDateAddedNewest => 'Tarehe ya Kuongezwa (Mpya Kwanza)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Tarehe ya Kuongezwa (Za Zamani Kwanza)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Tarehe ya Kutolewa (Mpya Zaidi Kwanza)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Tarehe ya Kutolewa (Ya Zamani Zaidi Kwanza)';

  @override
  String get mediaBarNewReleaseBanner => 'Bango Pana la Toleo Jipya';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Muda ambao kipindi bado kitahesabiwa kuwa kipya baada ya kuonyeshwa.';

  @override
  String get mediaBarNewSeries => 'Mfululizo Mpya';

  @override
  String get mediaBarNewSeason => 'Msimu Mpya';

  @override
  String get mediaBarNewEpisode => 'Kipindi Kipya';

  @override
  String get mediaBarNewEpisodes => 'Vipindi Vipya';

  @override
  String get mediaBarNewMovie => 'Filamu Mpya';

  @override
  String get mediaBarNewReleasesSection => 'Matoleo Mapya';

  @override
  String get mediaBarSourceNewReleasesAll => 'Matoleo Mapya';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Weka alama kwenye mifululizo, misimu, vipindi na filamu mpya.';

  @override
  String get mediaBarNewReleaseKinds => 'Lebo';

  @override
  String get mediaBarNewEpisodeDays => 'Muda wa Kipindi Kipya';

  @override
  String get mediaBarNewMovieDays => 'Muda wa Filamu Mpya';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Muda ambao filamu inahesabika kuwa mpya baada ya kutolewa. Filamu za sinema mara nyingi hufika kwenye seva muda mrefu baada ya kutolewa, kwa hivyo ipe muda mrefu zaidi kuliko vipindi.';

  @override
  String get mediaBarNewMovieDetail => 'Onyesha Kauli Mbiu';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Chini ya Filamu Mpya, onyesha kauli mbiu ya filamu. Ikiwa haipo, lebo itabaki yenyewe.';

  @override
  String get mediaBarFollowedFirst => 'Mifululizo Unayoifuatilia Kwanza';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Mifululizo uliyoianza au kuiweka kama kipendwa huja kwanza.';

  @override
  String get moviesAndTvShows => 'Filamu na Vipindi vya Televisheni';

  @override
  String get moviesOnly => 'Filamu Pekee';

  @override
  String get tvShowsOnly => 'Vipindi vya Televisheni Pekee';

  @override
  String get itemCount => 'Hesabu ya Bidhaa';

  @override
  String get noneSelected => 'Hakuna iliyochaguliwa';

  @override
  String get noneExcluded => 'Hakuna iliyotengwa';

  @override
  String get autoAdvance => 'Maendeleo ya Kiotomatiki';

  @override
  String get autoAdvanceSlides =>
      'Sogeza kiotomatiki hadi kwenye slaidi inayofuata';

  @override
  String get autoAdvanceInterval => 'Muda wa Mapema Otomatiki';

  @override
  String get trailerPreview => 'Onyesho la Kuchungulia Trela';

  @override
  String get autoPlayTrailers =>
      'Cheza trela kiotomatiki kwenye upau wa midia baada ya sekunde 3';

  @override
  String get trailerAudio => 'Sauti ya Trela';

  @override
  String get enableTrailerAudio =>
      'Washa sauti ya trela kwenye upau wa maudhui';

  @override
  String get trailerVolume => 'Kiwango cha Sauti ya Vionjo';

  @override
  String get trailerVolumeDescription =>
      'Kiwango cha sauti cha vionjo vinavyochezwa kwenye upau wa maudhui';

  @override
  String get trailerCaptions => 'Manukuu ya Vionjo';

  @override
  String get trailerCaptionsDescription =>
      'Onyesha manukuu kwenye vionjo vya YouTube';

  @override
  String get episodePreview => 'Muhtasari wa Kipindi';

  @override
  String get mediaPreview => 'Hakiki ya Vyombo vya Habari';

  @override
  String get episodePreviewDescription =>
      'Cheza onyesho la kuchungulia la ndani la sekunde 30 kwenye kadi zilizolengwa, zinazoelea au zilizobonyezwa kwa muda mrefu';

  @override
  String get mediaPreviewDescription =>
      'Cheza onyesho la kuchungulia la ndani la sekunde 30 kwenye kadi zilizolengwa, zinazoelea au zilizobonyezwa kwa muda mrefu';

  @override
  String get previewAudio => 'Hakiki Sauti';

  @override
  String get enablePreviewAudio =>
      'Washa sauti kwa maonyesho ya trela na vipindi';

  @override
  String get previewVolume => 'Sauti ya Onyesho la Awali';

  @override
  String get previewVolumeDescription =>
      'Kiwango cha sauti ya maonyesho ya awali kwenye kadi';

  @override
  String get latestMedia => 'Vyombo vya Habari vya Hivi Punde';

  @override
  String get recentlyReleased => 'Iliyotolewa Hivi Karibuni';

  @override
  String get recentlyReleasedSeriesType =>
      'Upangaji wa Mifululizo Iliyotolewa Hivi Karibuni';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Panga safu za Mwanzo za mifululizo iliyotolewa hivi karibuni kwa tarehe ya kurushwa ya mfululizo, msimu wa hivi karibuni au kipindi cha hivi karibuni';

  @override
  String get myMedia => 'Vyombo vya Habari Vyangu';

  @override
  String get myMediaSmall => 'Vyombo vya Habari Vyangu (Ndogo)';

  @override
  String get continueWatching => 'Endelea Kutazama';

  @override
  String get resumeAudio => 'Rejesha Sauti';

  @override
  String get resumeBooks => 'Rejesha Vitabu';

  @override
  String get activeRecordings => 'Rekodi Zinazotumika';

  @override
  String get playlists => 'Orodha za kucheza';

  @override
  String get liveTV => 'TV ya moja kwa moja';

  @override
  String get favoriteChannels => 'Vituo Vipendwa';

  @override
  String get resetToDefaults => 'Weka upya kwa chaguomsingi';

  @override
  String get homeRowPosterSize => 'Ukubwa wa Bango la Safu ya Nyumbani';

  @override
  String get configureImageTypeForEachRow =>
      'Sanidi aina ya picha kwa kila safu mlalo ya nyumbani iliyowezeshwa';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Unganisha Endelea Kutazama na Inayofuata';

  @override
  String get combineBothRows =>
      'Changanya safu zote mbili kwenye sehemu moja ya nyumbani';

  @override
  String get continueWatchingDefaultAction => 'Kitendo cha Chaguo-msingi';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Kinachofanyika unapochagua kipengee cha Endelea Kutazama au Inayofuata';

  @override
  String get goToDetailsScreen => 'Nenda kwenye Maelezo';

  @override
  String get playImmediately => 'Cheza mara moja';

  @override
  String get nextUpMaxDays => 'Upeo wa siku katika Inayofuata';

  @override
  String get nextUpMaxDaysDescription =>
      'Muda ambao mfululizo hukaa katika Inayofuata baada ya kuutazama mara ya mwisho';

  @override
  String daysValue(int days) {
    return 'siku $days';
  }

  @override
  String get fullScreenRows => 'Safu za Nyumbani Zilizopanuliwa';

  @override
  String get fullScreenRowsDescription =>
      'Punguza safu za nyumbani hadi safu 1 kwa kila skrini';

  @override
  String get homeRowsPadding => 'Nafasi ya Safu';

  @override
  String get homeRowsPaddingDescription =>
      'Geuza kukufaa nafasi kati ya safu za Mwanzo';

  @override
  String get homeRowsPaddingClassic => 'Nafasi ya Safu ya Kawaida';

  @override
  String get homeRowsPaddingModern => 'Nafasi ya Safu ya Kisasa';

  @override
  String get homeRowsGenresAndStudios => 'Aina na Studio';

  @override
  String get homeRowsExternalLists => 'Orodha za Nje';

  @override
  String get homeRowsStreamingServices => 'Huduma za Utiririshaji';

  @override
  String get perRowSettings => 'Mipangilio ya Kila Safu';

  @override
  String get autoLogin => 'Ingia kiotomatiki';

  @override
  String get lastUser => 'Mtumiaji wa Mwisho';

  @override
  String get currentUser => 'Mtumiaji wa Sasa';

  @override
  String get alwaysAuthenticate => 'Thibitisha kila wakati';

  @override
  String get requirePasswordWithToken =>
      'Inahitaji nenosiri hata kwa tokeni iliyohifadhiwa';

  @override
  String get confirmExit => 'Thibitisha Toka';

  @override
  String get showConfirmationBeforeExiting =>
      'Onyesha uthibitisho kabla ya kuondoka';

  @override
  String get blockContentWithRatings => 'Zuia maudhui kwa ukadiriaji ufuatao:';

  @override
  String get noContentRatingsFound =>
      'Bado hakuna ukadiriaji wa maudhui uliopatikana kwenye seva hii.';

  @override
  String get couldNotLoadServerRatings =>
      'Haikuweza kupakia ukadiriaji wa seva. Inaonyesha ukadiriaji uliohifadhiwa pekee.';

  @override
  String get couldNotRefreshRatings =>
      'Haikuweza kuonyesha upya ukadiriaji kutoka kwa seva. Inaonyesha ukadiriaji uliohifadhiwa.';

  @override
  String get enablePinCode => 'Washa Msimbo wa PIN';

  @override
  String get pinSynced => 'PIN imesawazishwa';

  @override
  String get pinResetFailed =>
      'PIN iliyo kwenye seva haikuweza kufutwa. Ikiwa bado imewekwa, muombe msimamizi wa seva aiondoe.';

  @override
  String get requirePinToAccess => 'Inahitaji PIN ili kufikia akaunti yako';

  @override
  String get changePin => 'Badilisha PIN';

  @override
  String get setNewPinCode => 'Weka msimbo mpya wa PIN';

  @override
  String get removePin => 'Ondoa PIN';

  @override
  String get removePinProtection => 'Ondoa ulinzi wa msimbo wa PIN';

  @override
  String get screensaver => 'Bongo';

  @override
  String get inAppScreensaver => 'Kiokoa skrini cha Ndani ya Programu';

  @override
  String get enableBuiltInScreensaver =>
      'Washa kihifadhi skrini kilichojengewa ndani';

  @override
  String get mode => 'Modi';

  @override
  String get libraryArt => 'Sanaa ya Maktaba';

  @override
  String get logo => 'Nembo';

  @override
  String get clock => 'Saa';

  @override
  String get timeout => 'Muda umekwisha';

  @override
  String minutesShort(int minutes) {
    return 'dk $minutes';
  }

  @override
  String get dimmingLevel => 'Kiwango cha Kufifia';

  @override
  String get screensaverDuringAudio =>
      'Onyesha Wakati wa Muziki na Vitabu vya Sauti';

  @override
  String get screensaverDuringAudioDescription =>
      'Ruhusu kihifadhi skrini kianze wakati sauti inachezwa, ili picha ya jalada isikae kwenye skrini kwa saa nyingi.';

  @override
  String get sleepAfterIdle => 'Ruhusu TV Ilale Baada ya';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Funga Moonfin baada ya muda huu bila kubonyeza kitufe ili kihifadhi skrini na kipima muda cha kulala cha TV yako vichukue nafasi. Chochote kilichositishwa husimamishwa kwanza ili kihifadhi sehemu yake ya kuendelea.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Baada ya muda huu bila kubonyeza kitufe, rejesha skrini kwenye kihifadhi skrini na mpangilio wa kulala wa Apple TV yako. Moonfin itabaki wazi, ili uendelee pale ulipoachia.';

  @override
  String get maxAgeRating => 'Ukadiriaji wa Umri wa Juu';

  @override
  String get any => 'Yoyote';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Inahitaji Ukadiriaji wa Umri';

  @override
  String get onlyShowRatedContent => 'Onyesha maudhui yaliyokadiriwa pekee';

  @override
  String get displayClockDuringScreensaver => 'Onyesha saa wakati wa skrini';

  @override
  String get clockModeStatic => 'Tuli';

  @override
  String get clockModeBouncing => 'Inayoruka';

  @override
  String get screensaverGeneralSettings => 'Mipangilio ya Jumla';

  @override
  String get screensaverVisualComponents => 'Vipengele vya Kuonekana';

  @override
  String get screensaverLibraryContent => 'Maudhui ya Maktaba';

  @override
  String get screensaverBackdrop => 'Mandhari';

  @override
  String get screensaverBackdropBlack => 'Nyeusi';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Utulivu';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Kipengele cha Ziada';

  @override
  String get screensaverComponentMoonfinLogo => 'Nembo ya Moonfin';

  @override
  String get screensaverComponentRunner => 'Mkimbiaji';

  @override
  String get screensaverComponentMovement => 'Mwendo wa Kipengele';

  @override
  String get screensaverComponentPosition => 'Mahali pa Kipengele';

  @override
  String get screensaverComponentSize => 'Ukubwa wa Kipengele';

  @override
  String get screensaverSourceLibrariesDefault => 'Zote (Chaguo-msingi)';

  @override
  String get rottenTomatoesCritics => 'Nyanya zilizooza (Wakosoaji)';

  @override
  String get rottenTomatoesAudience => 'Nyanya zilizooza (Hadhira)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (Mtumiaji)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Ukadiriaji wa Jumuiya';

  @override
  String get ratings => 'Ukadiriaji';

  @override
  String get additionalRatings => 'Ukadiriaji wa Ziada';

  @override
  String get mdblistWatchingNow => 'Vinavyotazamwa kwenye MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count wanatazama';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users wanatazama sasa · filamu $movies · mifululizo $shows';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users wametazama leo · filamu $movies · mifululizo $shows';
  }

  @override
  String get showMdbListAndTmdbRatings =>
      'Onyesha ukadiriaji wa MDBList na TMDB';

  @override
  String get ratingLabels => 'Lebo za Ukadiriaji';

  @override
  String get showLabelsNextToIcons =>
      'Onyesha lebo karibu na aikoni za ukadiriaji';

  @override
  String get ratingBadges => 'Beji za Ukadiriaji';

  @override
  String get showDecorativeBadges =>
      'Onyesha beji za mapambo nyuma ya ukadiriaji';

  @override
  String get episodeRatings => 'Ukadiriaji wa Vipindi';

  @override
  String get showRatingsOnEpisodes =>
      'Onyesha ukadiriaji kwenye vipindi mahususi';

  @override
  String get ratingSources => 'Vyanzo vya Ukadiriaji';

  @override
  String get ratingSourcesDescription =>
      'Washa na upange upya vyanzo vya ukadiriaji vinavyoonyeshwa kwenye programu nzima';

  @override
  String get pluginDetected => 'Programu-jalizi Imegunduliwa';

  @override
  String get pluginNotDetected => 'Programu-jalizi Haijagunduliwa';

  @override
  String get pluginNotDetectedDescription =>
      'Programu-jalizi ya seva haijatambuliwa kwa sasa. Mipangilio ya ndani bado inatumia thamani zilizohifadhiwa au chaguomsingi zilizojumuishwa.';

  @override
  String get moonbaseAddress => 'Anwani ya Moonbase';

  @override
  String get pluginConnected => 'Imeunganishwa';

  @override
  String pluginConnectedVersion(String version) {
    return 'Imeunganishwa, toleo la $version';
  }

  @override
  String get pluginSyncOn => 'Usawazishaji umewashwa';

  @override
  String get pluginSyncOff => 'Usawazishaji umezimwa';

  @override
  String get syncProfileDescription =>
      'Kifaa hiki husawazishwa na wasifu unaouchagua hadi utakapochagua mwingine.';

  @override
  String get profileAppliesEverywhere => 'Inatumika kila mahali';

  @override
  String get profileOverridesGlobal => 'Inabatilisha ya Jumla';

  @override
  String get profileThisDevice => 'Kifaa hiki';

  @override
  String get profileLoad => 'Pakia';

  @override
  String get profileLoadSubtitle => 'Seva hadi kifaa hiki';

  @override
  String get profileSaveSubtitle => 'Kifaa hiki kwenda seva';

  @override
  String resetNamedProfile(String profile) {
    return 'Weka Upya Wasifu wa $profile';
  }

  @override
  String get recentRequests => 'Maombi ya Hivi Karibuni';

  @override
  String get recentlyAdded => 'Iliyoongezwa Hivi Karibuni';

  @override
  String get trending => 'Zinazovuma';

  @override
  String get popularMovies => 'Filamu Maarufu';

  @override
  String get movieGenres => 'Aina za Filamu';

  @override
  String get upcomingMovies => 'Filamu Zinazokuja';

  @override
  String get studios => 'Studio';

  @override
  String get popularSeries => 'Mfululizo Maarufu';

  @override
  String get seriesGenres => 'Aina za Msururu';

  @override
  String get upcomingSeries => 'Msururu Ujao';

  @override
  String get networks => 'Mitandao';

  @override
  String get tags => 'Lebo';

  @override
  String get genresAndTags => 'Aina na Lebo';

  @override
  String get seerrDiscoveryRows => 'Safu za Ugunduzi za Seerr';

  @override
  String get seerrDiscoverSliders => 'Vitelezi vya Gundua kwenye Seerr';

  @override
  String get yourWatchlist => 'Orodha Yako ya Kutazama';

  @override
  String get resetRowsToDefaults => 'Weka upya safu mlalo ziwe chaguomsingi';

  @override
  String get enableSeerr => 'Washa Seerr';

  @override
  String get showSeerrInNavigation =>
      'Onyesha Seerr katika urambazaji (inahitaji programu-jalizi ya seva)';

  @override
  String get seerrUnavailable =>
      'Haipatikani kwa sababu utumizi wa programu-jalizi ya seva ya Seerr umezimwa.';

  @override
  String get nsfwFilter => 'Kichujio cha NSFW';

  @override
  String get hideAdultContent => 'Ficha maudhui ya watu wazima katika matokeo';

  @override
  String get showMissingCollectionItems =>
      'Onyesha Vipengee vya Mkusanyiko Vinavyokosekana';

  @override
  String get showMissingCollectionItemsDesc =>
      'Jumuisha vipengee vinavyokosekana kwenye kurasa za Mkusanyiko';

  @override
  String get showSeerrAvailabilityBadges =>
      'Onyesha Beji za Upatikanaji wa Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Onyesha hali ya Seerr kwenye mabango na misimu katika programu nzima';

  @override
  String get seerrBadgeStyle => 'Mtindo wa Beji';

  @override
  String get seerrBadgeStyleDescription =>
      'Beji huweka nukta ya Seerr kwenye pembe. Bango Pana huonyesha hali juu ya bango zima.';

  @override
  String get seerrBadgeStyleBadge => 'Beji';

  @override
  String get seerrNotificationsSection => 'Arifa';

  @override
  String get seerrNotifyNewRequestsTitle => 'Arifa za maombi mapya';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Nijulishe mtu anapowasilisha ombi';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Masasisho ya maombi';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Yaliyoidhinishwa, yaliyokataliwa, na yaliyoongezwa kwenye maktaba yako';

  @override
  String get seerrNotifyIssuesTitle => 'Masasisho ya matatizo';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Matatizo mapya, majibu, na masuluhisho';

  @override
  String get seerrNotifyNewMediaTitle => 'Maudhui Mapya Yameongezwa';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Chochote kipya kinachoongezwa kwenye maktaba ya seva';

  @override
  String get seerrTestNotification => 'Tuma Arifa ya Jaribio';

  @override
  String get seerrTestNotificationDesc =>
      'Thibitisha uwasilishaji wa arifa za programu na za chinichini';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vifaa $countString',
      one: 'kifaa 1',
    );
    return 'Imetumwa kwenye $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Arifa ya ndani ya programu imetumwa. Arifa zinazotumwa kutoka seva hazijawashwa.';

  @override
  String get seerrTestNotificationFailed =>
      'Imeshindwa kutuma arifa ya jaribio';

  @override
  String get seerrPushServerStatus => 'Arifa za Seva';

  @override
  String get seerrPushDeviceStatus => 'Arifa za Kifaa';

  @override
  String get seerrPushDeviceRegistered => 'Imesajiliwa';

  @override
  String get seerrPushDeviceNotRegistered => 'Haijasajiliwa';

  @override
  String get notificationsTitle => 'Arifa';

  @override
  String get notificationsSettingsSubtitle =>
      'Arifa kutoka kwenye seva yako, saa za utulivu na historia';

  @override
  String get notificationsSeerrLink =>
      'Chagua arifa za maombi, matatizo na maktaba unazotaka kupokea';

  @override
  String get notificationsLibrarySection => 'Maktaba';

  @override
  String get notificationsNewEpisodes => 'Vipindi Vipya';

  @override
  String get notificationsNewEpisodesDescription =>
      'Filamu hutoa arifa kila wakati. Mifululizo unayotazama ni ile uliyoiweka kwenye vipendwa au uliyoianza.';

  @override
  String get notificationsNewEpisodesAll => 'Mifululizo yote';

  @override
  String get notificationsNewEpisodesWatching =>
      'Mifululizo ninayotazama pekee';

  @override
  String get notificationsRecordings => 'Rekodi';

  @override
  String get notificationsRecordingsSubtitle =>
      'Wakati rekodi uliyoipangia ratiba inakamilika au inashindwa';

  @override
  String get notificationsOtherSection => 'Nyingine';

  @override
  String get quietHours => 'Saa za Utulivu';

  @override
  String get quietHoursSubtitle =>
      'Shikilia arifa za simu na utume muhtasari mmoja saa hizo zinapoisha';

  @override
  String get quietHoursStart => 'Inaanza';

  @override
  String get quietHoursEnd => 'Inaisha';

  @override
  String get notificationHistory => 'Historia ya Arifa';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString zisizosomwa',
      one: '1 isiyosomwa',
      zero: 'Hakuna isiyosomwa',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Hakuna arifa bado';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vifaa $countString',
      one: 'kifaa 1',
    );
    return 'Imetumwa kwenye $_temp0.';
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
      other: 'Vifaa $countString havina usajili tena na vimeondolewa.',
      one: 'Kifaa 1 hakina usajili tena na kimeondolewa.',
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
      other: 'Vifaa $countString havikuweza kufikiwa.',
      one: 'Kifaa 1 hakikuweza kufikiwa.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Arifa ya ndani ya programu imetumwa. Hakuna vifaa vilivyosajiliwa kupokea arifa.';

  @override
  String get notificationChannelGeneral => 'Jumla';

  @override
  String get notificationChannelRequests => 'Maombi mapya';

  @override
  String get notificationChannelRequestUpdates => 'Masasisho ya maombi';

  @override
  String get notificationChannelIssues => 'Matatizo';

  @override
  String get notificationChannelNewMedia => 'Maudhui mapya';

  @override
  String get notificationChannelReminders => 'Vikumbusho';

  @override
  String get notificationChannelMessages => 'Ujumbe wa seva';

  @override
  String get notificationChannelWatchParty => 'Vikundi vya kutazama pamoja';

  @override
  String get notificationChannelRecordings => 'Rekodi';

  @override
  String loggedInAs(String username) {
    return 'Umeingia kama: $username';
  }

  @override
  String get discoverRows => 'Ukurasa wa Ugunduzi wa Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Washa safu za kuonyesha kwenye ukurasa mkuu wa Seerr. Buruta ili kupanga upya. Mpangilio maalum husawazishwa na Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Washa safu za kuonyesha kwenye ukurasa mkuu wa Seerr. Buruta ili kupanga upya. Mpangilio maalum husawazishwa na Moonbase.';

  @override
  String get enabled => 'Imewashwa';

  @override
  String get hidden => 'Imefichwa';

  @override
  String get aboutTitle => 'Kuhusu';

  @override
  String versionValue(String version) {
    return 'Toleo $version';
  }

  @override
  String get openSourceLicenses => 'Leseni za Chanzo Huria';

  @override
  String get sourceCode => 'Msimbo wa Chanzo';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Angalia Sasisho Sasa';

  @override
  String get checksLatestDesktopRelease =>
      'Huangalia toleo jipya zaidi la eneo-kazi la jukwaa hili';

  @override
  String get youAreUpToDate => 'Umesasishwa.';

  @override
  String get couldNotCheckForUpdates =>
      'Haikuweza kuangalia masasisho kwa sasa.';

  @override
  String get noCompatibleUpdate =>
      'Hakuna kifurushi kinachooana cha sasisho kilichopatikana kwa mfumo huu.';

  @override
  String get updateChecksNotSupported =>
      'Ukaguzi wa sasisho hautumiki kwenye mfumo huu.';

  @override
  String get updateNotificationsDisabled => 'Arifa za sasisho zimezimwa.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Tafadhali subiri kabla ya kuangalia tena.';

  @override
  String get latestUpdateAlreadyShown =>
      'Sasisho la hivi punde tayari limeonyeshwa.';

  @override
  String get updateAvailable => 'Sasisho linapatikana.';

  @override
  String updateAvailableVersion(String version) {
    return 'Sasisho linapatikana: v$version';
  }

  @override
  String get updateNotifications => 'Sasisha Arifa';

  @override
  String get showWhenUpdatesAvailable =>
      'Onyesha wakati masasisho yanapatikana';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Inapatikana';
  }

  @override
  String get readReleaseNotes => 'Soma Vidokezo vya Kutolewa';

  @override
  String get downloadingUpdate => 'Inapakua sasisho...';

  @override
  String get updateDownloadFailed =>
      'Imeshindwa kupakua. Tafadhali jaribu tena.';

  @override
  String get openReleasesPage => 'Fungua Ukurasa wa Matoleo';

  @override
  String get navigation => 'Urambazaji';

  @override
  String get watchedIndicatorsBackdrops => 'Viashiria vilivyotazamwa, mandhari';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Rangi ya kuzingatia, viashiria vilivyotazamwa, mandhari';

  @override
  String get navbarStyleToolbarAppearance =>
      'Mtindo wa Upau wa Uelekezaji, vifungo vya upau wa vidhibiti, mwonekano';

  @override
  String get featuredContentAppearance => 'Maudhui yaliyoangaziwa, mwonekano';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Kikomo cha akiba ya picha';

  @override
  String get clearImageCache => 'Futa akiba ya picha';

  @override
  String get imageCacheCleared => 'Akiba ya picha imefutwa';

  @override
  String get clear => 'Futa';

  @override
  String get browse => 'Vinjari';

  @override
  String get noResults => 'Hakuna matokeo';

  @override
  String get seerrAvailableStatus => 'Inapatikana';

  @override
  String get seerrRequestedStatus => 'Umeomba';

  @override
  String get seerrDownloading => 'Inapakua';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Inapakua · $done / $total';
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
    return 'Inapakua · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Inaingiza';

  @override
  String get seerrWaitingForImport => 'Imepakuliwa, inasubiri kuingizwa';

  @override
  String get seerrDownloadStalled => 'Imekwama';

  @override
  String get seerrDownloadFailed => 'Upakuaji umeshindikana';

  @override
  String get seerrImportBlocked => 'Uingizaji umezuiwa';

  @override
  String get seerrNotFoundYet => 'Haijapatikana bado';

  @override
  String get seerrSearchingIndexers => 'Inatafuta kwenye fahirisi';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Haijapatikana bado · ilitafutwa $when';
  }

  @override
  String get seerrNotAvailableYet => 'Haipatikani bado';

  @override
  String seerrAvailableOn(String date) {
    return 'Itapatikana $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Kipindi kijacho $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Pata toleo tofauti';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service itaondoa $release kwenye programu ya kupakua, italizuia lisichukuliwe tena, na kutafuta toleo jingine.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Imeondolewa. $service inatafuta toleo jingine.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Imeshindwa kuondoa upakuaji';

  @override
  String itemsCount(int count) {
    return 'Vipengee $count';
  }

  @override
  String get seerrSettings => 'Mipangilio ya Seerr';

  @override
  String get requestMore => 'Omba Zaidi';

  @override
  String get requestMore4k => 'Omba Zaidi kwa 4K';

  @override
  String get request => 'Ombi';

  @override
  String get request4k => 'Omba 4K';

  @override
  String get requested4k => '4K Imeombwa';

  @override
  String get cancelRequest => 'Ghairi Ombi';

  @override
  String get cancelRequest4k => 'Ghairi Ombi la 4K';

  @override
  String get playInMoonfin => 'Cheza katika Moonfin';

  @override
  String get requestedByLabel => 'Imeombwa na';

  @override
  String requestedByName(String name) {
    return 'Imeombwa na $name';
  }

  @override
  String get manageRequests => 'Dhibiti Maombi';

  @override
  String get watchlist => 'Orodha ya Kutazama';

  @override
  String get onWatchlist => 'Kwenye Orodha ya Kutazama';

  @override
  String get approve => 'Idhinisha';

  @override
  String get declineAction => 'Kataa';

  @override
  String get similar => 'Sawa';

  @override
  String get recommendations => 'Mapendekezo';

  @override
  String cancelRequestForTitle(String title) {
    return 'Ghairi ombi la \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Ghairi maombi $count ya \"$title\"?';
  }

  @override
  String get keep => 'Weka';

  @override
  String get removeRequest => 'Ondoa Ombi';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Ombi lako lililoshindwa la \"$title\" litafutwa. Unaweza kuliomba tena baadaye.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Ombi halikuondolewa. Limejaribiwa tena, au sehemu yake imefika.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Ombi lililoshindwa la \"$title\" kutoka kwa $name litafutwa. Anaweza kuliomba tena baadaye.';
  }

  @override
  String get removeFailedRequestError =>
      'Haikuwezekana kuondoa ombi. Jaribu tena.';

  @override
  String get itemNotFoundInLibrary =>
      'Kipengee hakipatikani kwenye maktaba yako ya Moonfin';

  @override
  String get errorSearchingLibrary => 'Hitilafu katika kutafuta maktaba';

  @override
  String budgetAmount(String amount) {
    return 'Bajeti: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Mapato: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$label $count';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Omba $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Omba $type katika 4K';
  }

  @override
  String get submitRequest => 'Wasilisha Ombi';

  @override
  String get allSeasons => 'Misimu Yote';

  @override
  String get seerrSeriesContinuing =>
      'Mfululizo Unaendelea · Misimu Ijayo Inaweza Kuombwa';

  @override
  String get seerrSeriesMatchDescription =>
      'Hatukuweza kulinganisha mfululizo huu kiotomatiki. Chagua unaofaa hapa chini.';

  @override
  String get seerrSeriesNoMatch =>
      'Hatukuweza kupata mfululizo unaolingana, kwa hivyo hauwezi kuombwa.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr haikuweza kupata mfululizo unaolingana, au haikufikiwa. Jaribu tena, au angalia mfululizo huu kwenye Seerr.';

  @override
  String get advancedOptions => 'Chaguzi za Juu';

  @override
  String get noServiceServersConfigured =>
      'Hakuna seva za huduma zilizosanidiwa';

  @override
  String get server => 'Seva';

  @override
  String get qualityProfile => 'Wasifu wa Ubora';

  @override
  String get rootFolder => 'Folda ya Mizizi';

  @override
  String get showMore => 'Onyesha Zaidi';

  @override
  String get appearances => 'Mionekano';

  @override
  String get crewSection => 'Wafanyakazi';

  @override
  String get noRequests => 'Hakuna maombi';

  @override
  String get pendingStatus => 'Inasubiri';

  @override
  String get declinedStatus => 'Imekataliwa';

  @override
  String get partiallyAvailable => 'Inapatikana kwa Kiasi';

  @override
  String get downloadingStatus => 'Inapakua';

  @override
  String get approvedStatus => 'Imeidhinishwa';

  @override
  String get notRequestedStatus => 'Haijaombwa';

  @override
  String get blocklistedStatus => 'Imezuiwa';

  @override
  String get deletedStatus => 'Imefutwa';

  @override
  String get failedStatus => 'Imeshindwa';

  @override
  String get processingStatus => 'Inachakatwa';

  @override
  String modifiedByName(String name) {
    return 'Imebadilishwa na $name';
  }

  @override
  String get completedStatus => 'Imekamilika';

  @override
  String get requestErrorDuplicate => 'Kichwa hiki tayari kimeombwa';

  @override
  String get requestErrorQuota => 'Umefikia kikomo cha maombi';

  @override
  String get requestErrorBlocklisted => 'Kichwa hiki kimezuiwa';

  @override
  String get requestErrorNoSeasons => 'Hakuna misimu iliyosalia ya kuomba';

  @override
  String get requestErrorPermission => 'Huna ruhusa ya kufanya ombi hili';

  @override
  String get seerrRequestsTitle => 'Maombi';

  @override
  String get seerrIssuesTitle => 'Matatizo';

  @override
  String get sortNewest => 'Mapya Zaidi';

  @override
  String get sortLastModified => 'Yaliyobadilishwa Mwisho';

  @override
  String get noIssues => 'Hakuna matatizo';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Maombi $remaining kati ya $limit ya filamu yamesalia';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Maombi $remaining kati ya $limit ya misimu yamesalia';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Sehemu ya $name';
  }

  @override
  String get viewCollection => 'Angalia Mkusanyo';

  @override
  String get requestCollection => 'Omba Mkusanyo';

  @override
  String requestMoviesCount(int count) {
    return 'Omba filamu $count';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Inaomba $current kati ya $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Filamu $count zimeombwa';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Filamu $ok kati ya $total zimeombwa';
  }

  @override
  String get reportIssue => 'Ripoti Tatizo';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Sauti';

  @override
  String get issueTypeMetadata => 'Maelezo au picha';

  @override
  String get issueTypeVersion => 'Toleo au nakala isiyo sahihi';

  @override
  String get issueDetailsOptional => 'Maelezo (si lazima)';

  @override
  String get issueDetailsRequiredHint =>
      'Eleza tatizo ili kuliripoti chini ya Nyingine.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Tumia herufi $max au chache zaidi.';
  }

  @override
  String get issueReportPrivate =>
      'Ni wewe na wasimamizi pekee mnaoweza kuona ripoti yako.';

  @override
  String get issueReportSharedWithTracker =>
      'Ni wewe na wasimamizi pekee mnaoweza kuona ripoti yako kwenye Silo. Pia hutumwa, pamoja na jina lako, kwenye mfumo wa kufuatilia matatizo unaotumiwa na wasimamizi.';

  @override
  String get issueReported => 'Tatizo limeripotiwa';

  @override
  String get issueStatusDismissed => 'Imetupiliwa mbali';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ripoti $count',
      one: 'ripoti 1',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Imeripotiwa na $name na wengine $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Maoni pia hutumwa kwenye mfumo wa kufuatilia matatizo unaotumiwa na wasimamizi wa seva yako.';

  @override
  String get withdrawIssueAction => 'Ondoa ripoti ya tatizo';

  @override
  String get withdrawIssueConfirm =>
      'Ondoa ripoti ya tatizo hili? Ripoti na maoni yako yatafutwa.';

  @override
  String get deleteSiloIssueConfirm =>
      'Futa tatizo hili? Ripoti zake na rekodi ya matukio zitafutwa. Nakala yoyote iliyo kwenye kifuatiliaji cha matatizo itabaki.';

  @override
  String get issueReportDisabled =>
      'Kuripoti matatizo kumezimwa kwenye seva hii.';

  @override
  String get issueReportUnavailable => 'Maudhui haya hayapatikani tena kwako.';

  @override
  String get issueReportQuota =>
      'Una ripoti nyingi sana ambazo hazijashughulikiwa. Unaweza kuripoti zaidi baadhi zikishatatuliwa.';

  @override
  String get issueReportLater =>
      'Huwezi kuripoti matatizo zaidi kwa sasa. Jaribu tena baadaye.';

  @override
  String get issueReportFailed =>
      'Imeshindwa kuripoti tatizo hili. Jaribu tena.';

  @override
  String get issueActionFailed =>
      'Imeshindwa kusasisha tatizo hili. Jaribu tena.';

  @override
  String get whatsWrong => 'Kuna tatizo gani?';

  @override
  String get allEpisodes => 'Vipindi Vyote';

  @override
  String get episode => 'Kipindi';

  @override
  String get openStatus => 'Imefunguliwa';

  @override
  String get resolvedStatus => 'Limetatuliwa';

  @override
  String get resolveAction => 'Tatua';

  @override
  String get reopenAction => 'Fungua Tena';

  @override
  String reportedByName(String name) {
    return 'Imeripotiwa na $name';
  }

  @override
  String commentsCount(int count) {
    return 'maoni $count';
  }

  @override
  String get addComment => 'Ongeza maoni';

  @override
  String get deleteIssueConfirm => 'Futa tatizo hili?';

  @override
  String get submitReport => 'Wasilisha Ripoti';

  @override
  String get tmdbScore => 'Alama ya TMDB';

  @override
  String get releaseDateLabel => 'Tarehe ya Kutolewa';

  @override
  String get firstAirDateLabel => 'Tarehe ya Kwanza ya Hewa';

  @override
  String get revenueLabel => 'Mapato';

  @override
  String get runtimeLabel => 'Muda wa kukimbia';

  @override
  String get budgetLabel => 'Bajeti';

  @override
  String get originalLanguageLabel => 'Lugha Asilia';

  @override
  String get seasonsLabel => 'Misimu';

  @override
  String get episodesLabel => 'Vipindi';

  @override
  String get access => 'Ufikiaji';

  @override
  String get add => 'Ongeza';

  @override
  String get address => 'Anwani';

  @override
  String get analytics => 'Uchanganuzi';

  @override
  String get catalog => 'Katalogi';

  @override
  String get content => 'Maudhui';

  @override
  String get copy => 'Nakili';

  @override
  String get create => 'Unda';

  @override
  String get disable => 'Zima';

  @override
  String get done => 'Imekamilika';

  @override
  String get edit => 'Hariri';

  @override
  String get encoding => 'Usimbaji';

  @override
  String get error => 'Hitilafu';

  @override
  String get forward => 'Mbele';

  @override
  String get general => 'Jumla';

  @override
  String get go => 'Nenda';

  @override
  String get install => 'Sakinisha';

  @override
  String get installed => 'Imesakinishwa';

  @override
  String get interval => 'Muda';

  @override
  String get name => 'Jina';

  @override
  String get networking => 'Mtandao';

  @override
  String get next => 'Inayofuata';

  @override
  String get path => 'Njia';

  @override
  String get paused => 'Imesitishwa';

  @override
  String get permissions => 'Ruhusa';

  @override
  String get processing => 'Inachakata';

  @override
  String get profile => 'Wasifu';

  @override
  String get provider => 'Mtoa huduma';

  @override
  String get refresh => 'Onyesha upya';

  @override
  String get remote => 'Rimoti';

  @override
  String get rename => 'Badilisha jina';

  @override
  String get revoke => 'Batilisha';

  @override
  String get role => 'Jukumu';

  @override
  String get root => 'Mzizi';

  @override
  String get run => 'Kimbia';

  @override
  String get search => 'Tafuta';

  @override
  String get select => 'Chagua';

  @override
  String get send => 'Tuma';

  @override
  String get sessions => 'Vikao';

  @override
  String get set => 'Weka';

  @override
  String get status => 'Hali';

  @override
  String get stop => 'Simamisha';

  @override
  String get streaming => 'Kutiririsha';

  @override
  String get time => 'Muda';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Sanidua';

  @override
  String get up => 'Juu';

  @override
  String get update => 'Sasisha';

  @override
  String get upload => 'Pakia';

  @override
  String get unmute => 'Rejesha sauti';

  @override
  String get mute => 'Zima sauti';

  @override
  String get branding => 'Kuweka chapa';

  @override
  String get adminDrawerDashboard => 'Dashibodi';

  @override
  String get adminDrawerAnalytics => 'Uchanganuzi';

  @override
  String get adminDrawerSettings => 'Mipangilio';

  @override
  String get adminDrawerBranding => 'Kuweka chapa';

  @override
  String get adminDrawerUsers => 'Watumiaji';

  @override
  String get adminDrawerLibraries => 'Maktaba';

  @override
  String get adminDrawerDisplay => 'Onyesho';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'Mipangilio ya NFO';

  @override
  String get adminDrawerTranscoding => 'Kubadilisha msimbo';

  @override
  String get adminDrawerResume => 'Endelea';

  @override
  String get adminDrawerStreaming => 'Kutiririsha';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Vifaa';

  @override
  String get adminDrawerActivity => 'Shughuli';

  @override
  String get adminDrawerNetworking => 'Mtandao';

  @override
  String get adminDrawerApiKeys => 'Vifunguo vya API';

  @override
  String get adminDrawerBackups => 'Hifadhi rudufu';

  @override
  String get adminDrawerLogs => 'Kumbukumbu';

  @override
  String get adminDrawerScheduledTasks => 'Kazi Zilizoratibiwa';

  @override
  String get adminDrawerPlugins => 'Programu-jalizi';

  @override
  String get adminDrawerRepositories => 'hazina';

  @override
  String get adminDrawerLiveTv => 'TV ya moja kwa moja';

  @override
  String get adminExitTooltip => 'Ondoka kwa Msimamizi';

  @override
  String get adminPremiereNoteLiveTv =>
      'TV ya Moja kwa Moja inahitaji Emby Premiere. Bila hiyo, seva haileti vituo wala kurekodi chochote.';

  @override
  String get adminPremiereNoteBackups =>
      'Hifadhi Rudufu na Urejeshaji unahitaji Emby Premiere baada ya muda wa majaribio kuisha.';

  @override
  String get adminGeneralRunAtStartup => 'Endesha seva wakati wa kuwasha';

  @override
  String get adminGeneralLaunchWebApp =>
      'Fungua programu ya wavuti kwenye kivinjari seva inapowashwa';

  @override
  String get adminGeneralBannerText =>
      'Maandishi ya bango pana kwenye skrini ya mwanzo';

  @override
  String get adminGeneralBannerTextHelp =>
      'Huonyeshwa kwa kila mtumiaji kwenye skrini yake ya mwanzo';

  @override
  String get adminGeneralSectionMaintenance => 'Hali ya matengenezo';

  @override
  String get adminGeneralMaintenanceMode =>
      'Weka seva kwenye hali ya matengenezo';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Watumiaji huona ujumbe wa matengenezo pekee.';

  @override
  String get adminGeneralMaintenanceMessage => 'Ujumbe wa matengenezo';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Acha wazi ili kuonyesha ujumbe wa jumla katika lugha ya kila mtumiaji.';

  @override
  String get adminGeneralSectionUpdates => 'Masasisho ya kiotomatiki';

  @override
  String get adminGeneralAutoUpdate => 'Sasisha seva kiotomatiki';

  @override
  String get adminGeneralAutoRestart =>
      'Anzisha upya kiotomatiki ili kutumia masasisho';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Seva huanzishwa upya tu wakati hakuna watumiaji wanaotumika.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Baada ya tukio la mfumo ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Inahitaji Emby Premiere baada ya majaribio ya bure ya siku 14';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby hutengeneza hifadhi rudufu kupitia programu-jalizi yake ya Hifadhi Rudufu na Urejeshaji.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Programu-jalizi ya Hifadhi Rudufu na Urejeshaji haijasakinishwa. Isakinishe kutoka kwenye orodha ya programu-jalizi ili kutengeneza hifadhi rudufu ya seva hii.';

  @override
  String get adminEmbyBackupNow => 'Hifadhi rudufu sasa';

  @override
  String get adminEmbyFullBackup => 'Hifadhi rudufu kamili';

  @override
  String get adminEmbyLightBackups => 'Hifadhi rudufu za hifadhidata';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Rejesha $name? Hatua hii itabadilisha maktaba, mipangilio, watumiaji na manenosiri ya seva hii, na seva itazimwa ikikamilika. Huenda ukahitaji kuiwasha tena mwenyewe.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Rejesha kitambulisho cha seva';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Zima chaguo hili unaporejesha hifadhi rudufu ileile kwenye seva zaidi ya moja.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Urejeshaji umekamilika na seva inazimwa. Iwashe tena ikiwa haitaanza upya yenyewe.';

  @override
  String get adminHiddenRemotely =>
      'Ficha kwenye skrini za kuingia ukiwa umeunganishwa kutoka mbali';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Ficha kwenye skrini za kuingia za vifaa ambavyo hajawahi kuingia';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Hudhibiti idadi ya video ambazo mtumiaji huyu anaweza kucheza kwa wakati mmoja.';

  @override
  String get adminUnlimited => 'Bila kikomo';

  @override
  String get adminAutoRemoteQuality => 'Ubora wa mbali wa kiotomatiki (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Hutumika ukiwa mbali kichezaji kinapowekwa kwenye ubora wa kiotomatiki. Acha wazi ili itambuliwe.';

  @override
  String get adminAllowCameraUpload => 'Ruhusu upakiaji wa kamera';

  @override
  String get adminAllowSubtitleDownloading => 'Ruhusu upakuaji wa manukuu';

  @override
  String get adminAllowMediaConversion => 'Ruhusu ugeuzaji wa midia';

  @override
  String get adminAllowSyncTranscoding =>
      'Ruhusu upakuaji unaohitaji ugeuzaji umbizo';

  @override
  String get adminAllowSharingPersonalItems =>
      'Ruhusu kushiriki orodha za kucheza na watumiaji wengine';

  @override
  String get adminAllowPreferenceAccess =>
      'Ruhusu kubadilisha nenosiri lake na picha yake ya wasifu';

  @override
  String get adminTagMode => 'Hali ya lebo';

  @override
  String get adminEmbyConnect => 'Emby Unganisha';

  @override
  String get adminEmbyConnectUser =>
      'Jina la mtumiaji au barua pepe ya Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Humruhusu mtumiaji huyu kuingia kupitia programu yoyote ya Emby bila kujua anwani ya seva.';

  @override
  String get adminEmbyConnectLink => 'Unganisha';

  @override
  String get adminEmbyConnectUnlink => 'Tenganisha';

  @override
  String get adminEmbyConnectLinked => 'Imeunganishwa na Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Mwaliko umetumwa. Muunganisho utakamilika akishaukubali.';

  @override
  String get adminEmbyConnectUnlinked =>
      'Muunganisho wa Emby Connect umeondolewa';

  @override
  String get adminEmbyConnectNotFound =>
      'Hakuna akaunti ya Emby Connect yenye jina hilo la mtumiaji au barua pepe hiyo.';

  @override
  String get adminLibImportPlaylists => 'Leta faili za orodha za kucheza';

  @override
  String get adminLibExcludeFromSearch =>
      'Usijumuishe kwenye utafutaji wa jumla';

  @override
  String get adminLibForcedSubtitlesOnly => 'Pakua manukuu ya lazima pekee';

  @override
  String get adminLibImportCollections =>
      'Leta mikusanyiko kutoka kwenye vipakuzi vya metadata';

  @override
  String get adminLibThumbnailInterval => 'Muda kati ya picha ndogo za hakiki';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Kila sekunde $count';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Kwenye alama za sura';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Hifadhi picha ndogo za hakiki kwenye folda za midia';

  @override
  String get adminLibrarySectionMarkers => 'Alama za utangulizi';

  @override
  String get adminLibIntroDetection => 'Tambua tangulizi';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Tambua tangulizi wakati wa ukaguzi wa maktaba';

  @override
  String get adminProviderEmbyGuide => 'Data ya Mwongozo wa Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Chagua orodha ya vituo. Kama hakuna iliyoorodheshwa, kagua msimbo wa posta. Orodha za vituo zinahitaji Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Amsha seva kwa ajili ya rekodi';

  @override
  String get adminDrawerLiveTvChannels => 'Vituo vya TV ya Moja kwa Moja';

  @override
  String get adminPageDescLiveTvChannels =>
      'Washa na uzime vituo na upange mpangilio wake';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Hakuna vituo bado. Vitaonekana hapa kipokea mawimbi kikishawekwa na seva ikishaleta vituo vyake.';

  @override
  String get adminTranscodingHwaAdvanced => 'Ya Kina';

  @override
  String get adminTranscodingHwaHelp =>
      'Mipangilio ya kina hukuruhusu kuchagua na kupanga kodeki za maunzi.';

  @override
  String get adminTranscodingHwDecoders =>
      'Visimbuzi vya maunzi vinavyopendelewa';

  @override
  String get adminTranscodingHwEncoders =>
      'Visimbaji vya maunzi vinavyopendelewa';

  @override
  String get adminTranscodingTempPathHelp =>
      'Mahali ambapo kigeuza umbizo huhifadhi faili zake za kazi. Acha wazi ili kutumia folda ya data ya seva.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Hupunguza kasi ya ugeuzaji umbizo bafa ikishajaa vya kutosha, ili kupunguza matumizi ya CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Huongeza kiwango cha sauti wakati mikondo ya sauti inapochanganywa kuwa michache. 1 huhifadhi kiwango cha awali.';

  @override
  String get adminTranscodingFontExtraction => 'Ruhusu kutoa fonti papo hapo';

  @override
  String get adminTranscodingMaxResolution =>
      'Mwonekano wa juu zaidi wa ugeuzaji umbizo';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Kikomo kwa kila ugeuzaji umbizo, bila kujali ubora ambao programu inauomba.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Usawazishaji wa mwanga na rangi katika ugeuzaji umbizo wa programu';

  @override
  String get adminTranscodingToneMapHardware =>
      'Usawazishaji wa mwanga na rangi katika ugeuzaji umbizo wa maunzi';

  @override
  String get adminTranscodingToneMapHelp =>
      'Huzuia video ya HDR kuonekana yenye giza na iliyofifia inapogeuzwa umbizo.';

  @override
  String get adminNetworkingLocalAddress => 'Anwani ya IP ya ndani';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Anwani ya ndani ambayo seva hutoa kwa programu. Acha wazi ili itambuliwe kiotomatiki.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS inasimamiwa na proksi ya kinyume';

  @override
  String get adminNetworkingExternalDomain => 'Kikoa cha nje';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Kikoa au jina la DNS inayobadilika kwa miunganisho ya mbali, bila itifaki au mlango. Cheti maalum kinakihitaji.';

  @override
  String get adminNetworkingUpnp => 'Washa upangaji wa milango wa kiotomatiki';

  @override
  String get adminNetworkingUpnpHelp =>
      'Hujaribu kuunganisha mlango wa umma na mlango wa ndani kwa kutumia UPnP. Baadhi ya ruta haziungi mkono kipengele hiki.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Soma vichwa vya proksi ili kupata anwani za wateja';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Hutumia vichwa kama X-Forwarded-For kupata anwani ya kila mteja. Washa chaguo hili tu nyuma ya proksi ya kinyume.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Pale tu vinapokuwa na anwani za mbali';

  @override
  String get adminNetworkingIpv4Only => 'Tumia IPv4 kwa maombi yanayotoka';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Endapo watoa huduma za metadata na huduma nyingine haziwezi kufikiwa kupitia IPv6.';

  @override
  String get adminOnePerLine => 'Moja kwa kila mstari';

  @override
  String get adminStreamingStreamLimit =>
      'Idadi ya juu zaidi ya mitiririko ya video kwa wakati mmoja';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Ni video ngapi zinaweza kuchezwa kwa wakati mmoja kwenye seva nzima. 0 inamaanisha hakuna kikomo.';

  @override
  String get adminSyncJobsConversions => 'Kazi za ugeuzaji';

  @override
  String get adminSyncJobsDownloads => 'Kazi za upakuaji';

  @override
  String get adminSyncJobsEmpty => 'Hakuna kazi';

  @override
  String get adminSyncJobCancel => 'Ghairi kazi';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Ghairi $name na uiondoe kwenye orodha?';
  }

  @override
  String get adminSyncJobConverting => 'Inageuza';

  @override
  String get adminSyncJobReady => 'Tayari kuhamishwa';

  @override
  String get adminSyncJobTransferring => 'Inahamisha';

  @override
  String get adminSyncJobCompletedWithError => 'Imekamilika ikiwa na hitilafu';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vipengele $count',
      one: 'kipengele 1',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Hifadhidata';

  @override
  String get adminPageDescDatabase => 'Ukubwa na matunzo ya hifadhi ya muda';

  @override
  String get adminDatabaseWarning =>
      'Haya ni machaguo ya kina. Yaache kwenye mipangilio ya chaguo-msingi isipokuwa una sababu ya kuyabadilisha.';

  @override
  String get adminDatabaseCacheSize =>
      'Ukubwa wa hifadhi ya muda ya hifadhidata (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Kiasi cha kila faili ya hifadhidata ambacho seva huhifadhi kwenye kumbukumbu. Kiasi kikubwa zaidi kinaweza kufanya seva iwe na kasi zaidi. Huanza kutumika baada ya kuwasha upya.';

  @override
  String get adminDatabaseOptimize => 'Boresha hifadhidata seva inapozimwa';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Kwa kawaida chaguo hili halifanyi chochote, lakini mara kwa mara huendesha uchambuzi unaosaidia hoja za seva. Kuzima seva kunaweza kuchukua muda mrefu zaidi.';

  @override
  String get adminDatabaseAnalysisLimit => 'Kikomo cha safumlalo za uchambuzi';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Takriban safumlalo ngapi za kila faharasa ambazo hatua ya uboreshaji husoma. Safumlalo nyingi zaidi hufanya kazi vizuri zaidi lakini zinaweza kuchelewesha kuzima seva.';

  @override
  String get adminDatabaseVacuum =>
      'Safisha hifadhidata wakati wa uwashaji ujao';

  @override
  String get adminDatabaseVacuumHelp =>
      'Hujenga upya faili ya hifadhidata ili itumie nafasi ndogo zaidi, jambo linaloweza kuboresha utendaji. Seva haiwezi kutumika wakati hatua hii inapofanya kazi na haionyeshi maendeleo, kwa hivyo usilazimishe kuifunga. Chaguo hili hujizima lenyewe baada ya uwashaji huo.';

  @override
  String get adminDrawerCinemaIntros => 'Tangulizi za Sinema';

  @override
  String get adminPageDescCinemaIntros =>
      'Vionjo na tangulizi kabla ya kucheza';

  @override
  String get adminCinemaIntrosPlayBefore => 'Cheza tangulizi kabla ya';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Jumuisha vionjo vya filamu mpya na zijazo';

  @override
  String get adminCinemaIntrosOlder => 'Jumuisha vionjo vya filamu za zamani';

  @override
  String get adminCinemaIntrosLibrary =>
      'Jumuisha vionjo vya filamu kwenye maktaba zangu';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Inahitaji vionjo vya ndani viwe vimewekwa.';

  @override
  String get adminCinemaIntrosCount => 'Idadi ya vionjo vya kucheza';

  @override
  String get adminCinemaIntrosParental => 'Udhibiti mahiri wa wazazi';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Huchagua vionjo vyenye ukadiriaji sawa na au wa chini kuliko kile kinachotazamwa.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Cheza tangulizi kabla ya maudhui ambayo hayajatazamwa pekee';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Cheza vionjo vinavyofanana na kile kinachotazamwa pekee';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Kulingana na aina, lebo, studio zinazofanana na kadhalika.';

  @override
  String get adminCinemaIntrosCustom => 'Tangulizi maalum';

  @override
  String get adminCinemaIntrosCustomPath => 'Folda ya tangulizi maalum';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Folda ya video. Moja huchaguliwa nasibu na kuchezwa baada ya vionjo.';

  @override
  String get adminCinemaIntrosCodecPath => 'Folda ya tangulizi za kodeki';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Folda ya video. Moja yenye jina la faili linalolingana na kodeki ya video, kodeki ya sauti, wasifu wa sauti au lebo huchezwa kabla ya filamu kuu.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To na seva ya DLNA';

  @override
  String get adminDlnaPlayTo => 'Washa DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby inaweza kupata vifaa kwenye mtandao wako na kuvidhibiti ukiwa mbali.';

  @override
  String get adminDlnaServer => 'Washa seva ya DLNA';

  @override
  String get adminDlnaServerHelp =>
      'Huiruhusu seva kutiririsha midia kwenye vifaa vya DLNA.';

  @override
  String get adminDlnaDefaultUser => 'Mtumiaji chaguo-msingi';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Maktaba za mtumiaji zinazoonekana na vifaa vilivyounganishwa. Wasifu wa kifaa unaweza kubatilisha chaguo hili.';

  @override
  String get adminDlnaDebugLog => 'Washa kumbukumbu za utatuzi wa DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Huunda faili kubwa za kumbukumbu. Washa chaguo hili tu wakati wa kutatua matatizo.';

  @override
  String get adminDrawerCameraUpload => 'Upakiaji wa Kamera';

  @override
  String get adminPageDescCameraUpload =>
      'Mahali ambapo picha kutoka kwenye simu huhifadhiwa';

  @override
  String get adminCameraUploadPath => 'Folda ya upakiaji wa kamera';

  @override
  String get adminCameraUploadPathHelp =>
      'Acha wazi ili kutumia folda chaguo-msingi. Folda maalum pia inapaswa kuongezwa kama maktaba.';

  @override
  String get adminCameraUploadSubfolders => 'Unda folda ndogo kwa kila kifaa';

  @override
  String get adminDrawerConversions => 'Ugeuzaji';

  @override
  String get adminPageDescConversions => 'Midia iliyogeuzwa na vipakuliwa';

  @override
  String get adminConversionsTempPath => 'Folda ya faili za muda';

  @override
  String get adminConversionsTempPathHelp =>
      'Mahali ambapo midia huhifadhiwa inapokuwa inageuzwa.';

  @override
  String get adminConversionsFullSpeed => 'Geuza kwa kasi kamili';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Ugeuzaji huendeshwa polepole kwa chaguo-msingi ili kupunguza mzigo.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Hali ya leseni na ufunguo';

  @override
  String get adminPremiereActive => 'Premiere inatumika kwenye seva hii.';

  @override
  String get adminPremiereInactive => 'Seva hii haina ufunguo wa Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Ufunguo umewekwa lakini hautumiki. Huenda umeandikwa vibaya au muda wake umeisha.';

  @override
  String get adminPremiereCurrentKey => 'Ufunguo wa sasa';

  @override
  String get adminPremiereNewKey => 'Ufunguo mpya';

  @override
  String get adminPremiereNewKeyHint =>
      'Bandika ufunguo kutoka kwenye barua pepe yako ya Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Hifadhi Ufunguo';

  @override
  String get adminPremiereRemoveKey => 'Ondoa Ufunguo';

  @override
  String get adminPremiereKeyRejected =>
      'Emby ilihifadhi ufunguo lakini haikuukubali.';

  @override
  String get adminPremiereLoadFailed => 'Imeshindwa kupakia hali ya Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere inahitajika';

  @override
  String get embyPremiereRequiredBody =>
      'Hii inahitaji usajili wa Emby Premiere unaotumika kwenye seva.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Hii inahitaji usajili wa Emby Premiere unaotumika. Emby inahifadhi mpangilio huu lakini haitautumia hadi Premiere itakapokuwa inatumika.';

  @override
  String get embyPremiereLearnMore => 'Jifunze Zaidi';

  @override
  String get embyPremiereSaveAnyway => 'Hifadhi Hivyo Hivyo';

  @override
  String get embyPremiereEnterKey => 'Ingiza Ufunguo';

  @override
  String get adminPremiereNote =>
      'Inahitaji Emby Premiere. Seva inahifadhi mpangilio huu lakini haitautumia hadi Premiere itakapokuwa inatumika.';

  @override
  String adminExternalIdLabel(String name) {
    return 'Kitambulisho cha $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Mtu';

  @override
  String get adminExternalIdTypeArtist => 'Msanii';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Msanii wa Albamu';

  @override
  String get adminExternalIdTypeOtherArtist => 'Msanii Mwingine';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Kundi la Toleo';

  @override
  String get adminExternalIdTypeBook => 'Kitabu';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Uongezaji kasi wa maunzi unaweza kutokuwa thabiti kwenye baadhi ya mifumo. Hakikisha mfumo wa uendeshaji na viendeshi vya video vimesasishwa, na urejeshe mpangilio huu kwenye Hakuna ikiwa video itaacha kucheza.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Mabadiliko kwenye mipangilio ya metadata yanatumika kwa maudhui mapya. Ili kusasisha maudhui yaliyopo, yaonyeshe upya kutoka kwenye ukurasa wake wa maelezo au onyesha upya maktaba.';

  @override
  String get adminLibFetcherSettings => 'Mipangilio ya vipakuaji';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Machaguo ya picha kwa $type';
  }

  @override
  String get adminLibFetchImages => 'Pakua Picha';

  @override
  String get adminLibMaxBackdrops =>
      'Idadi ya juu ya mandharinyuma kwa kila kipengee';

  @override
  String get adminLibMinBackdropWidth =>
      'Upana wa chini wa kupakua mandharinyuma';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Kasha';

  @override
  String get adminImageTypeBoxRear => 'Kasha (nyuma)';

  @override
  String get adminImageTypeDisc => 'Diski';

  @override
  String get adminImageTypeMenu => 'Menyu';

  @override
  String get adminActivityMediaDetails => 'Maelezo ya media';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'k.m. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Lugha ya asili';

  @override
  String get adminMetadataFieldDateAdded => 'Tarehe iliyoongezwa';

  @override
  String get adminMetadataFieldArtists => 'Wasanii';

  @override
  String get adminMetadataFieldAlbumArtists => 'Wasanii wa albamu';

  @override
  String get adminMetadataFieldAlbum => 'Albamu';

  @override
  String get adminMetadataFieldSeriesName => 'Jina la mfululizo';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Nambari ya kipindi';

  @override
  String get adminMetadataFieldSeasonNumber => 'Nambari ya msimu';

  @override
  String get adminMetadataFieldTrackNumber => 'Nambari ya wimbo';

  @override
  String get adminMetadataFieldDiscNumber => 'Nambari ya diski';

  @override
  String get adminMetadataFieldAirTime => 'Muda wa kurushwa hewani';

  @override
  String get adminMetadataFieldRuntime => 'Muda wa kucheza kwa dakika';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Mahali pa kuzaliwa';

  @override
  String get adminMetadataFieldBirthDate => 'Tarehe ya kuzaliwa';

  @override
  String get adminMetadataFieldBirthYear => 'Mwaka wa kuzaliwa';

  @override
  String get adminMetadataFieldDeathDate => 'Tarehe ya kifo';

  @override
  String get adminMetadataFieldAspectRatio => 'Uwiano asili wa picha';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Kinarushwa kabla ya msimu';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Kinarushwa baada ya msimu';

  @override
  String get adminMetadataFieldAirsBeforeEpisode =>
      'Kinarushwa kabla ya kipindi';

  @override
  String get adminMetadataNamesHelp =>
      'Tenganisha majina kadhaa kwa nuktamkato (;).';

  @override
  String get adminMetadataSectionRatings => 'Ukadiriaji';

  @override
  String get adminMetadataItemLocked =>
      'Metadata ya kipengee hiki imefungwa. Kifungue kabla ya kukitambua.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Ingiza jina au kitambulisho cha nje.';

  @override
  String get adminLibMetadataReaders => 'Visomaji vya metadata';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Watoa huduma wa vipengee vinavyofanana: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Watoa huduma wa sehemu za media';

  @override
  String get adminLibEnableLibrary => 'Washa Maktaba';

  @override
  String get adminLibEnableLibraryHelp =>
      'Kuzima maktaba kunaificha kwenye mionekano yote ya watumiaji.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Hifadhi maneno ya nyimbo kwenye folda za media';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Tumia kitenganishi maalum cha lebo';

  @override
  String get adminLibCustomTagDelimiters => 'Kitenganishi maalum cha lebo';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Herufi zitakazochukuliwa kama vitenganishi vinavyotenganisha lebo.';

  @override
  String get adminLibDelimiterWhitelist =>
      'Orodha ya vitenganishi vinavyoruhusiwa';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Vipengee vya kuacha nje ya mgawanyo wa lebo, kimoja kwa kila mstari.';

  @override
  String get adminLibDownloadLanguages => 'Lugha za kupakua';

  @override
  String get adminLibraryFolderRequired =>
      'Ongeza angalau folda moja kwenye maktaba hii.';

  @override
  String get adminRenameLibraryWarning =>
      'Kubadilisha jina la maktaba kunapoteza metadata yake yote. Endelea kwa tahadhari.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Ondoa maktaba \"$name\"? Faili kwenye diski hazitafutwa.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Maeneo haya ya media yataondolewa kwenye maktaba:';

  @override
  String get adminRefreshMode => 'Hali ya kuonyesha upya';

  @override
  String get adminRefreshModeScan => 'Changanua faili mpya na zilizosasishwa';

  @override
  String get adminRefreshModeMissing => 'Tafuta metadata inayokosekana';

  @override
  String get adminReplaceTrickplayImages =>
      'Badilisha picha zilizopo za trickplay';

  @override
  String get adminRefreshDialogHelp =>
      'Metadata inaonyeshwa upya kulingana na mipangilio na huduma za intaneti zilizowashwa kwenye dashibodi.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown kati ya $total';
  }

  @override
  String get adminLiveTvTabSources => 'Vitafuta Mawimbi na Mwongozo';

  @override
  String get adminLiveTvTabRecordings => 'Rekodi';

  @override
  String get adminLiveTvAddTuner => 'Ongeza Kifaa cha Kitafuta Mawimbi';

  @override
  String get adminLiveTvEditTuner => 'Hariri Kifaa cha Kitafuta Mawimbi';

  @override
  String get adminLiveTvTunerType => 'Aina ya kitafuta mawimbi';

  @override
  String get adminLiveTvDetectDevices => 'Tambua Vifaa Vyangu';

  @override
  String get adminLiveTvNoNewDevices => 'Hakuna vifaa vipya vilivyopatikana';

  @override
  String get adminLiveTvDrmNote => 'Vituo vyenye DRM havitaletwa.';

  @override
  String get adminLiveTvTunerSaved => 'Kitafuta mawimbi kimehifadhiwa';

  @override
  String get adminLiveTvDeleteTuner => 'Futa Kifaa cha Kitafuta Mawimbi';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Una uhakika unataka kufuta kifaa hiki cha kitafuta mawimbi?';

  @override
  String get adminLiveTvDeleteProvider => 'Futa Mtoa Huduma wa Mwongozo';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Una uhakika unataka kufuta mtoa huduma huyu wa mwongozo?';

  @override
  String get adminLiveTvProviderSaved => 'Mtoa huduma wa mwongozo amehifadhiwa';

  @override
  String get adminLiveTvAddProvider => 'Ongeza Mtoa Huduma';

  @override
  String get adminLiveTvRefreshGuide => 'Onyesha Upya Data ya Mwongozo';

  @override
  String get adminLiveTvMapChannels => 'Oanisha Vituo';

  @override
  String get adminLiveTvNoTunerChannels =>
      'Hakuna vituo vya kitafuta mawimbi vilivyopatikana';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Njia au URL ya faili ya XMLTV. Seva inaisoma na kuikagua kuona kama kuna masasisho. Unawajibika kuunda na kusasisha faili hiyo.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Fungua akaunti kwenye $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Ingia';

  @override
  String get adminLiveTvSdLineup => 'Mpangilio wa vituo';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Chagua mpangilio wa vituo. Ikiwa hakuna mipangilio iliyoorodheshwa, kagua jina lako la mtumiaji, nenosiri na msimbo wa posta.';

  @override
  String get adminLiveTvGuideDays =>
      'Idadi ya siku za kupakua data ya mwongozo';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Siku nyingi zaidi hukuruhusu kupanga ratiba mbeleni zaidi na kuona orodha zaidi za vipindi, lakini upakuaji huchukua muda mrefu zaidi. Otomatiki huchagua thamani kulingana na idadi ya vituo.';

  @override
  String get adminLiveTvRecordingPath => 'Njia chaguo-msingi ya rekodi';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Mahali ambapo rekodi zinahifadhiwa. Ikiwa ni tupu, folda ya data ya programu ya seva inatumika.';

  @override
  String get adminLiveTvStartWhenPossible => 'Anza inapowezekana';

  @override
  String get adminLiveTvStopWhenPossible => 'Simama inapowezekana';

  @override
  String get adminLiveTvMinutesBefore => 'dakika kabla';

  @override
  String get adminLiveTvMinutesAfter => 'dakika baada';

  @override
  String get adminLiveTvSectionGuide => 'Data ya mwongozo';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Mipangilio chaguo-msingi ya rekodi';

  @override
  String get adminLiveTvSectionMetadata => 'Metadata ya rekodi';

  @override
  String adminUserLastActivity(String time) {
    return 'Shughuli ya mwisho $time';
  }

  @override
  String get adminCurrentPassword => 'Nenosiri la sasa';

  @override
  String get adminChannelAccess => 'Ufikiaji wa vituo';

  @override
  String get adminDeviceAccess => 'Ufikiaji wa vifaa';

  @override
  String get adminDeleteFromAllLibraries => 'Maktaba zote';

  @override
  String get adminUserDisabledBanner =>
      'Mtumiaji huyu amezimwa. Zima Imezimwa chini ya Ruhusa ili kumruhusu aingie tena.';

  @override
  String get adminNewPasswordEmpty => 'Nenosiri jipya haliwezi kuwa tupu';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Muda wa kuanza lazima uwe kabla ya muda wa kumaliza';

  @override
  String get adminDashboardAlerts => 'Tahadhari';

  @override
  String get adminSessionGoHome => 'Nenda kwenye Skrini ya Mwanzo';

  @override
  String get adminPlayMethodRemux => 'Inabadilisha kontena';

  @override
  String get adminPlayMethodDirectStream => 'Inatiririsha moja kwa moja';

  @override
  String get adminPlayMethodDirectPlay => 'Inacheza moja kwa moja';

  @override
  String get adminLogLevelTrace => 'Ufuatiliaji';

  @override
  String get adminLogLevelDebug => 'Utatuzi';

  @override
  String get adminLogLevelInformation => 'Taarifa';

  @override
  String get adminLogLevelWarning => 'Onyo';

  @override
  String get adminLogLevelError => 'Hitilafu';

  @override
  String get adminLogLevelCritical => 'Hatari';

  @override
  String get adminLogLevelNone => 'Hakuna';

  @override
  String get adminActivityAllUsers => 'Watumiaji wote';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Iliendeshwa mara ya mwisho $time, ikachukua $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Imeshindwa';

  @override
  String get adminTaskResultCancelled => 'Imeghairiwa';

  @override
  String get adminTaskResultAborted => 'Imekatizwa na kuzimwa kwa seva';

  @override
  String adminDurationSecondsShort(String seconds) {
    return 'sekunde $seconds';
  }

  @override
  String get adminDeleteTaskTrigger => 'Futa kichochezi cha kazi';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Una uhakika unataka kufuta kichochezi hiki cha kazi?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Kila baada ya dakika $minutes';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Kila baada ya saa $hours';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return 'Dakika $minutes';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return 'Saa $hours';
  }

  @override
  String get adminTimeLimitHours => 'Kikomo cha muda (saa)';

  @override
  String get adminTranscodingDecodingFor => 'Washa usimbuaji wa maunzi kwa';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Idadi kubwa zaidi ya nyuzi ambazo ugeuzaji umbizo unaweza kutumia. Nyuzi chache hupunguza matumizi ya CPU lakini zinaweza kuwa polepole sana kwa uchezaji laini.';

  @override
  String get adminTranscodingThreadMax => 'Upeo';

  @override
  String get adminTranscodingFfmpegPath => 'Njia ya FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'FFmpeg inayoendeshwa na seva. Huwekwa kwenye seva, si hapa.';

  @override
  String get adminTranscodingAudioSeek => 'Mbinu ya kusogeza muda wa sauti';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Jinsi seva inavyoshughulikia sauti unaposogeza muda katika mtiririko wa HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Punguza sauti iliyonakiliwa';

  @override
  String get adminTranscodingTranscodeAudio => 'Geuza umbizo la sauti';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Muda wa chini wa kuendelea na kitabu cha sauti (dakika)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Vitabu vya sauti vilivyosimamishwa kabla ya muda huu huhesabiwa kama havijachezwa.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Dakika zilizosalia kuendelea na kitabu cha sauti';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Vitabu vya sauti vilivyosimamishwa vikiwa na chini ya dakika hizi zilizosalia huhesabiwa kama vimechezwa.';

  @override
  String get adminBrandingSplashSection => 'Skrini ya mwanzo';

  @override
  String get adminBrandingSectionWebClient => 'Programu ya wavuti';

  @override
  String get adminBrandingSplashSizeHint =>
      'Picha maalum zinapaswa kuwa na uwiano wa 16x9 na ukubwa wa chini wa 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Mipangilio ya anwani ya seva';

  @override
  String get adminNetworkingSectionHttps => 'Mipangilio ya HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Mipangilio ya ufikiaji wa mbali';

  @override
  String get adminNetworkingSectionIpProtocols => 'Itifaki za IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Utambuzi wa mtandao';

  @override
  String get adminNetworkingSectionFirewall => 'Mipangilio ya ngome na proksi';

  @override
  String get adminNetworkingLocalHttpPort =>
      'Nambari ya mlango wa ndani wa HTTP';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Nambari ya mlango wa TCP kwa seva ya HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Sikiliza kwenye mlango wa HTTPS. Cheti halali lazima pia kiwekwe ili hili lifanye kazi.';

  @override
  String get adminNetworkingLocalHttpsPort =>
      'Nambari ya mlango wa ndani wa HTTPS';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Nambari ya mlango wa TCP kwa seva ya HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Huongeza saraka ndogo kwenye URL ya seva, kwa mfano https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress =>
      'Unganisha na anwani ya mtandao wa ndani';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Huchukua nafasi ya anwani ya IP ya ndani ya seva ya HTTP. Acha wazi ili kuunganisha na anwani zote. Mabadiliko yanahitaji kuanzisha upya.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Anwani za IP au maingizo ya IP/netmask ya mitandao inayohesabiwa kuwa ya ndani kwa vikomo vya kipimo data na ufikiaji wa mbali. Acha wazi ili anwani zote za RFC1918 zihesabiwe kuwa za ndani.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Anwani za IP au majina ya pangishi ya proksi zilizo mbele ya seva hii. Zinahitajika ili kusoma vichwa vya X-Forwarded-For. Mabadiliko yanahitaji kuanzisha upya.';

  @override
  String get adminNetworkingCustomCertPath => 'Njia ya cheti maalum cha SSL';

  @override
  String get adminNetworkingCertPathHelp =>
      'Njia ya faili ya PKCS #12 yenye cheti na ufunguo wa faragha, kwa TLS kwenye kikoa maalum.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Ingiza nenosiri ikiwa cheti chako kinahitaji.';

  @override
  String get adminNetworkingAllowRemote =>
      'Ruhusu miunganisho ya mbali kwenye seva hii';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Ikizimwa, miunganisho yote ya mbali huzuiwa.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Anwani za IP au maingizo ya IP/netmask ya mitandao ya mbali. Acha wazi ili kuruhusu kila anwani ya mbali.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Hali ya kichujio cha anwani za IP za mbali';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Mlango wa umma uliounganishwa na mlango wa ndani wa HTTP.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Mlango wa umma uliounganishwa na mlango wa ndani wa HTTPS.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'Washa utambuzi otomatiki';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Huruhusu programu kupata seva hii kwenye mlango wa UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Tumia URI ileile ya seva iliyochapishwa kwa ufikiaji wa ndani na wa nje';

  @override
  String get adminNetworkingPublishedUri => 'URI ya seva iliyochapishwa';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Huchukua nafasi ya URI inayotolewa na seva, kulingana na kiolesura au anwani ya IP ya mteja.';

  @override
  String get adminNetworkingInternalUri => 'URI ya ndani';

  @override
  String get adminNetworkingInternalUriHelp =>
      'URI ya seva iliyochapishwa kwa ufikiaji wa ndani.';

  @override
  String get adminNetworkingExternalUri => 'URI ya nje';

  @override
  String get adminNetworkingExternalUriHelp =>
      'URI ya seva iliyochapishwa kwa ufikiaji wa nje.';

  @override
  String get adminNetworkingOtherPublishedUris =>
      'URI nyingine zilizochapishwa';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI za mtandao mdogo au kiolesura kimoja, zikiandikwa kama subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'Unda na urejeshe nakala za hali za seva yako. Zinaweza kujumuisha hifadhidata, metadata, manukuu na picha za trickplay.';

  @override
  String get adminBackupDisclaimer =>
      'Kulingana na ukubwa wa maktaba yako, uundaji wa nakala rudufu unaweza kuchukua muda.';

  @override
  String get adminBackupTasksWarningTitle => 'Kazi zilizoratibiwa zinaendelea';

  @override
  String get adminBackupTasksWarning =>
      'Simamisha kazi hizi au subiri zimalizike kabla ya kuunda nakala rudufu.';

  @override
  String get adminBackupArchiveNotFound =>
      'Seva haikuweza kupata kumbukumbu hii ya nakala rudufu.';

  @override
  String get adminRestoreInProgress => 'Urejeshaji unaendelea';

  @override
  String get adminRestoreWaitingForServer => 'Inasubiri seva irudi mtandaoni.';

  @override
  String get adminRestoreSucceeded => 'Urejeshaji umekamilika';

  @override
  String get adminLogWatch => 'Tazama';

  @override
  String get adminLogStopWatching => 'Acha kutazama';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Thibitisha usakinishaji wa programu-jalizi';

  @override
  String get adminPluginInstallDisclaimer =>
      'Kusakinisha programu-jalizi ya wahusika wengine kuna hatari. Inaweza kuwa na msimbo usio thabiti au hasidi, na inaweza kubadilika wakati wowote. Sakinisha tu programu-jalizi kutoka kwa waandishi unaowaamini, na ujue zinachoweza kufanya, kama vile kuhoji huduma za nje, kupunguza kasi ya uchanganuzi wa maktaba au kuongeza kazi za chinichini.';

  @override
  String get adminGroupOverview => 'Muhtasari';

  @override
  String get adminGroupLibrary => 'Maktaba';

  @override
  String get adminGroupPlayback => 'Uchezaji';

  @override
  String get adminGroupPeople => 'Watu';

  @override
  String get adminGroupSystem => 'Mfumo';

  @override
  String get adminAreasLabel => 'Maeneo ya usimamizi';

  @override
  String get adminPagesLabel => 'Kurasa';

  @override
  String get adminPageDescDashboard =>
      'Hali ya seva, vipindi na shughuli za hivi karibuni';

  @override
  String get adminPageDescAnalytics => 'Ukubwa wa maktaba, kodeki na maumbizo';

  @override
  String get adminPageDescActivity => 'Kila kilichotokea kwenye seva';

  @override
  String get adminPageDescTasks =>
      'Uchanganuzi, usafishaji na vichochezi vyake';

  @override
  String get adminPageDescLibraries =>
      'Folda, vichanganuzi na vikusanyaji vya metadata';

  @override
  String get adminPageDescDisplay =>
      'Jinsi maktaba zinavyoonekana kwa watumiaji';

  @override
  String get adminPageDescMetadata => 'Lugha chaguo-msingi, nchi na picha';

  @override
  String get adminPageDescNfo => 'Usomaji na uhifadhi wa Kodi NFO';

  @override
  String get adminPageDescLiveTv =>
      'Vinasa mawimbi, data ya mwongozo na rekodi';

  @override
  String get adminPageDescTranscoding =>
      'Uongezaji kasi wa maunzi, visimbaji, upatanishi wa rangi';

  @override
  String get adminPageDescResume =>
      'Wakati vipengee vinapohesabiwa kama vimeanza au vimechezwa';

  @override
  String get adminPageDescStreaming =>
      'Kikomo cha kasi ya biti kwa ufikiaji wa mbali';

  @override
  String get adminPageDescTrickplay => 'Picha ndogo za hakikisho unaposogeza';

  @override
  String get adminPageDescUsers => 'Akaunti, ufikiaji na udhibiti wa wazazi';

  @override
  String get adminPageDescDevices => 'Vifaa vilivyoingia na majina yake';

  @override
  String get adminPageDescApiKeys => 'Funguo za programu na hati';

  @override
  String get adminPageDescSettings => 'Jina la seva, lugha, njia, utendaji';

  @override
  String get adminPageDescBranding =>
      'Ujumbe wa kuingia, CSS maalum, skrini ya mwanzo';

  @override
  String get adminPageDescNetworking =>
      'Milango, HTTPS, LAN na ufikiaji wa mbali';

  @override
  String get adminPageDescPlugins =>
      'Programu-jalizi zilizosakinishwa na katalogi';

  @override
  String get adminPageDescRepositories => 'Mahali programu-jalizi zinapotoka';

  @override
  String get adminPageDescBackups => 'Unda na urejeshe nakala rudufu za seva';

  @override
  String get adminPageDescLogs => 'Faili za kumbukumbu za seva';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Tafuta mipangilio $count';
  }

  @override
  String get adminSearchNoResults => 'Hakuna mipangilio inayolingana';

  @override
  String get adminSearchClear => 'Futa utafutaji';

  @override
  String get adminUnsavedChanges => 'Mabadiliko ambayo hayajahifadhiwa';

  @override
  String get adminDiscard => 'Tupa';

  @override
  String get adminLeaveTitle => 'Tupa mabadiliko ambayo hayajahifadhiwa?';

  @override
  String get adminLeaveMessage =>
      'Mabadiliko kwenye ukurasa huu bado hayajahifadhiwa.';

  @override
  String get adminKeepEditing => 'Endelea kuhariri';

  @override
  String get adminDashboardLoadFailed => 'Imeshindwa kupakia dashibodi';

  @override
  String get adminMediaOverview => 'Muhtasari wa Vyombo vya Habari';

  @override
  String get adminMediaTotalsError =>
      'Haikuweza kupakia jumla ya midia ya seva.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Usomaji wa haraka wa ni kiasi gani cha maudhui kwenye seva hii.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Masasisho ya programu-jalizi yanayopatikana: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Programu-jalizi zinazohitaji kuanzishwa upya: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Kazi zilizoratibiwa zilizoshindwa: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Usambazaji wa Vyombo vya Habari';

  @override
  String get analyticsVideoCodecs => 'Codecs za Video';

  @override
  String get analyticsAudioCodecs => 'Kodeki za Sauti';

  @override
  String get analyticsContainers => 'Vyombo';

  @override
  String get analyticsTopGenres => 'Aina za Juu';

  @override
  String get analyticsReleaseYears => 'Miaka ya Kutolewa';

  @override
  String get analyticsContentRatings => 'Ukadiriaji wa Maudhui';

  @override
  String get analyticsRuntimeBuckets => 'Ndoo za Runtime';

  @override
  String get analyticsFileFormats => 'Miundo ya Faili';

  @override
  String get analyticsNoData => 'Hakuna Data Inayopatikana.';

  @override
  String get adminServerInfo => 'Taarifa za Seva';

  @override
  String get adminRestartPending => 'Anzisha tena Inasubiri';

  @override
  String get adminServerPaths => 'Njia za seva';

  @override
  String get adminServerActions => 'Vitendo vya Seva';

  @override
  String get adminRestartServer => 'Anzisha tena Seva';

  @override
  String get adminShutdownServer => 'Zima Seva';

  @override
  String get adminLibraryScanStarted => 'Uchanganuzi wa maktaba umeanza';

  @override
  String errorGeneric(String error) {
    return 'Hitilafu: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Kuwasha upya seva kunaendelea';

  @override
  String get adminServerRebootMessage =>
      'Kuwasha upya seva kunaendelea, tafadhali anzisha upya Moonfin';

  @override
  String get adminActiveSessions => 'Vipindi Amilifu';

  @override
  String get adminSessionsLoadFailed => 'Imeshindwa kupakia vipindi';

  @override
  String get adminNoActiveSessions => 'Hakuna vipindi vinavyotumika';

  @override
  String get adminRecentActivity => 'Shughuli ya Hivi Karibuni';

  @override
  String get adminNoRecentActivity => 'Hakuna shughuli za hivi majuzi';

  @override
  String adminCommandFailed(String error) {
    return 'Amri imeshindwa: $error';
  }

  @override
  String get adminSendMessage => 'Tuma Ujumbe';

  @override
  String get adminMessageTextHint => 'Nakala ya ujumbe';

  @override
  String get adminSetVolume => 'Weka Kiasi';

  @override
  String get sessionPrev => 'Iliyotangulia';

  @override
  String get sessionRewind => 'Rudisha nyuma';

  @override
  String get sessionForward => 'Mbele';

  @override
  String get sessionNext => 'Inayofuata';

  @override
  String get sessionVolumeDown => 'Volu -';

  @override
  String get sessionVolumeUp => 'Juzuu +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Sasa Inacheza';

  @override
  String get volume => 'Sauti';

  @override
  String get actions => 'Vitendo';

  @override
  String get videoCodec => 'Kodeki ya Video';

  @override
  String get audioCodec => 'Kodeki ya Sauti';

  @override
  String get hwAccel => 'Kasi ya Maunzi';

  @override
  String get completion => 'Kukamilika';

  @override
  String get adminClearDates => 'Tarehe wazi';

  @override
  String get adminActivitySeverityAll => 'Viwango vyote vya ukali';

  @override
  String get adminActivityDateRange => 'Kipindi cha tarehe';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Imeshindwa kupakia kumbukumbu ya shughuli: $error';
  }

  @override
  String get adminNoActivityEntries => 'Hakuna maingizo ya shughuli';

  @override
  String get adminEditDeviceName => 'Hariri Jina la Kifaa';

  @override
  String get adminCustomName => 'Jina Maalum';

  @override
  String get adminDeviceNameUpdated => 'Jina la kifaa limesasishwa';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Imeshindwa kusasisha kifaa: $error';
  }

  @override
  String get adminDeleteDevice => 'Futa Kifaa';

  @override
  String get adminDeviceDeleted => 'Kifaa kimefutwa';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Imeshindwa kufuta kifaa: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Ondoa kifaa \"$name\"? Mtumiaji atahitaji kuingia tena kwenye kifaa hiki.';
  }

  @override
  String get adminDeleteAllDevices => 'Futa vifaa vyote';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Ondoa vifaa $count? Watumiaji walioathirika watahitaji kuingia tena. Kifaa chako cha sasa hakiathiriwi.';
  }

  @override
  String get adminDevicesDeletedAll => 'Vifaa vimeondolewa';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Baadhi ya vifaa vimeondolewa; $count havikuweza kuondolewa.';
  }

  @override
  String get adminDevicesLoadFailed => 'Imeshindwa kupakia vifaa';

  @override
  String get adminSearchDevices => 'Tafuta vifaa';

  @override
  String get adminThisDevice => 'Kifaa hiki';

  @override
  String get adminEditName => 'Hariri Jina';

  @override
  String get adminLibrariesLoadFailed => 'Imeshindwa kupakia maktaba';

  @override
  String get adminNoLibraries => 'Hakuna maktaba zilizosanidiwa';

  @override
  String get adminScanAllLibraries => 'Changanua Maktaba Zote';

  @override
  String get adminAddLibrary => 'Ongeza Maktaba';

  @override
  String adminScanFailed(String error) {
    return 'Imeshindwa kuanza kuchanganua: $error';
  }

  @override
  String get adminRenameLibrary => 'Badilisha jina la Maktaba';

  @override
  String get adminNewName => 'Jina jipya';

  @override
  String adminLibraryRenamed(String name) {
    return 'Maktaba imepewa jina jipya \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Imeshindwa kubadilisha jina: $error';
  }

  @override
  String get adminDeleteLibrary => 'Futa Maktaba';

  @override
  String adminLibraryDeleted(String name) {
    return 'Maktaba \"$name\" imefutwa';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Imeshindwa kufuta maktaba: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Imeshindwa kuongeza njia: $error';
  }

  @override
  String get adminRemovePath => 'Ondoa Njia';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Ondoa \"$path\" kutoka kwa maktaba hii?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Imeshindwa kuondoa njia: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Imeshindwa kupakia maktaba';

  @override
  String get adminNoMediaPaths => 'Hakuna njia za midia zilizosanidiwa';

  @override
  String get adminAddPath => 'Ongeza Njia';

  @override
  String get adminBrowseFilesystem => 'Vinjari mfumo wa faili wa seva:';

  @override
  String get adminPreferredMetadataLanguage =>
      'Lugha ya metadata inayopendekezwa';

  @override
  String get adminMetadataLanguageHint => 'k.m. sw, de, fr';

  @override
  String get adminMetadataCountryCode => 'Msimbo wa nchi wa metadata';

  @override
  String get adminMetadataCountryHint => 'k.m. Marekani, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Njia';

  @override
  String get adminLibraryTabOptions => 'Chaguo';

  @override
  String get adminLibraryTabDownloaders => 'Vipakuzi';

  @override
  String get adminLibMetadataSavers => 'Vihifadhi vya metadata';

  @override
  String get adminLibSubtitleDownloaders => 'Vipakuzi vya manukuu';

  @override
  String get adminLibLyricDownloaders => 'Vipakuzi vya maneno ya nyimbo';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Vipakuzi vya metadata: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Vichukuzi vya picha: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Seva hii haitoi vipakuzi vyovyote kwa aina hii ya maktaba.';

  @override
  String get adminLibrarySectionGeneral => 'Jumla';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Maelezo Yaliyopachikwa';

  @override
  String get adminLibrarySectionSubtitles => 'Manukuu';

  @override
  String get adminLibrarySectionImages => 'Picha';

  @override
  String get adminLibrarySectionSeries => 'Mifululizo';

  @override
  String get adminLibrarySectionMusic => 'Muziki';

  @override
  String get adminLibrarySectionMovies => 'Filamu';

  @override
  String get adminLibRealtimeMonitor => 'Washa ufuatiliaji wa wakati halisi';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Tambua mabadiliko ya faili na uyachakate kiotomatiki.';

  @override
  String get adminLibEnablePhotos => 'Onyesha picha';

  @override
  String get adminLibSaveLocalMetadata =>
      'Hifadhi sanaa katika folda za maudhui';

  @override
  String get adminLibRefreshInterval => 'Kuonyesha upya metadata kiotomatiki';

  @override
  String get adminLibRefreshNever => 'Kamwe';

  @override
  String get adminLibDefault => 'Chaguo-msingi';

  @override
  String get adminLibDisplayTitle => 'Onyesho';

  @override
  String get adminLibDisplaySection => 'Onyesho la maktaba';

  @override
  String get adminLibFolderView =>
      'Onyesha mwonekano wa folda ili kuonyesha folda za maudhui za kawaida';

  @override
  String get adminLibSpecialsInSeasons =>
      'Onyesha vipindi maalum ndani ya misimu vilivyorushwa';

  @override
  String get adminLibGroupMovies => 'Panga filamu katika makusanyo';

  @override
  String get adminLibGroupShows => 'Panga vipindi katika makusanyo';

  @override
  String get adminLibExternalSuggestions =>
      'Onyesha maudhui ya nje katika mapendekezo';

  @override
  String get adminLibDateAddedSection => 'Tabia ya tarehe ya kuongezwa';

  @override
  String get adminLibDateAddedLabel => 'Tumia tarehe ya kuongezwa kutoka';

  @override
  String get adminLibDateAddedImport =>
      'Tarehe iliyochanganuliwa kwenye maktaba';

  @override
  String get adminLibDateAddedFile => 'Tarehe faili lilipoundwa';

  @override
  String get adminLibMetadataTitle => 'Metadata na Picha';

  @override
  String get adminLibMetadataLangSection => 'Lugha inayopendelewa ya metadata';

  @override
  String get adminLibChaptersSection => 'Sura';

  @override
  String get adminLibDummyChapterDuration => 'Muda wa sura bandia (sekunde)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Urefu wa sura zinazotengenezwa kwa maudhui yasiyo na sura. Weka 0 ili kuzima.';

  @override
  String get adminLibChapterImageResolution => 'Mwonekano wa picha za sura';

  @override
  String get adminLibNfoTitle => 'Mipangilio ya NFO';

  @override
  String get adminLibNfoHelp =>
      'Metadata ya NFO inaoana na Kodi na programu-mteja zinazofanana. Mipangilio hutumika kwa maktaba zote zinazohifadhi metadata ya NFO.';

  @override
  String get adminLibKodiUser =>
      'Mtumiaji wa kuhifadhia data ya utazamaji katika faili za NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Hifadhi njia za picha ndani ya faili za NFO';

  @override
  String get adminLibPathSubstitution =>
      'Washa ubadilishaji wa njia kwa njia za picha za NFO';

  @override
  String get adminLibExtraThumbs =>
      'Nakili picha za extrafanart kwenye folda ya extrathumbs';

  @override
  String get adminLibNone => 'Hakuna';

  @override
  String adminLibRefreshDays(int days) {
    return 'siku $days';
  }

  @override
  String get adminLibEmbeddedTitles => 'Tumia vichwa vilivyopachikwa';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Tumia vichwa vilivyopachikwa kwa nyongeza';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Tumia maelezo ya kipindi yaliyopachikwa';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Ruhusu manukuu yaliyopachikwa';

  @override
  String get adminLibEmbeddedAllowAll => 'Ruhusu yote';

  @override
  String get adminLibEmbeddedAllowText => 'Maandishi pekee';

  @override
  String get adminLibEmbeddedAllowImage => 'Picha pekee';

  @override
  String get adminLibEmbeddedAllowNone => 'Hakuna';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Ruka upakuaji ikiwa manukuu yaliyopachikwa yapo';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Ruka upakuaji ikiwa mkondo wa sauti unalingana na lugha ya upakuaji';

  @override
  String get adminLibRequirePerfectMatch =>
      'Hitaji ulinganifu kamili wa manukuu';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Hifadhi manukuu katika folda za maudhui';

  @override
  String get adminLibChapterImageExtraction => 'Toa picha za sura';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Toa picha za sura wakati wa kuchanganua maktaba';

  @override
  String get adminLibTrickplayExtraction =>
      'Washa utoaji wa picha za Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Toa picha za Trickplay wakati wa kuchanganua maktaba';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Hifadhi picha za Trickplay katika folda za maudhui';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Unganisha kiotomatiki mifululizo iliyosambaa katika folda nyingi';

  @override
  String get adminLibSeasonZeroName => 'Jina la kuonyesha la msimu sifuri';

  @override
  String get adminLibLufsScan =>
      'Washa uchanganuzi wa LUFS kwa usawazishaji wa sauti';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Pendelea lebo isiyo ya kawaida ya wasanii';

  @override
  String get adminLibAutoAddToCollection =>
      'Ongeza filamu kwenye makusanyo kiotomatiki';

  @override
  String get adminLibraryNameRequired => 'Jina la maktaba linahitajika';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Imeshindwa kuunda maktaba: $error';
  }

  @override
  String get adminLibraryName => 'Jina la Maktaba';

  @override
  String get adminSelectedPaths => 'Njia Zilizochaguliwa:';

  @override
  String get adminCreateLibrary => 'Unda Maktaba';

  @override
  String get paths => 'Njia:';

  @override
  String get adminDisableUser => 'Zima Mtumiaji';

  @override
  String get adminEnableUser => 'Wezesha Mtumiaji';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Zima $name? Hataweza kuingia.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Washa $name? Ataweza kuingia tena.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Mtumiaji \"$name\" amezimwa';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Mtumiaji \"$name\" amewashwa';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Imeshindwa kusasisha sera ya mtumiaji: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Imeshindwa kupakia watumiaji';

  @override
  String get adminSearchUsers => 'Tafuta watumiaji';

  @override
  String get adminEditUser => 'Badilisha Mtumiaji';

  @override
  String get adminAddUser => 'Ongeza Mtumiaji';

  @override
  String adminUserCreateFailed(String error) {
    return 'Imeshindwa kuunda mtumiaji: $error';
  }

  @override
  String get adminCreateUser => 'Unda Mtumiaji';

  @override
  String get adminPasswordOptional => 'Nenosiri (si lazima)';

  @override
  String get adminUsernameRequired => 'Jina la mtumiaji haliwezi kuwa tupu';

  @override
  String adminSaveFailed(String error) {
    return 'Imeshindwa kuhifadhi: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Manenosiri hayalingani';

  @override
  String adminFailed(String error) {
    return 'Imeshindwa: $error';
  }

  @override
  String get adminUserLoadFailed => 'Imeshindwa kupakia mtumiaji';

  @override
  String get adminDeleteUser => 'Futa Mtumiaji';

  @override
  String get admin => 'Msimamizi';

  @override
  String get adminFullAccessWarning =>
      'Wasimamizi wana ufikiaji kamili kwa seva. Toa kwa tahadhari.';

  @override
  String get administrator => 'Msimamizi';

  @override
  String get adminHiddenUser => 'Mtumiaji aliyefichwa';

  @override
  String get adminAllowMediaPlayback => 'Ruhusu uchezaji wa maudhui';

  @override
  String get adminAllowAudioTranscoding => 'Ruhusu upitishaji wa sauti';

  @override
  String get adminAllowVideoTranscoding => 'Ruhusu upitishaji msimbo wa video';

  @override
  String get adminAllowRemuxing => 'Ruhusu remuxing';

  @override
  String get adminForceRemoteTranscoding =>
      'Lazimisha upitishaji wa chanzo cha mbali';

  @override
  String get adminAllowContentDownloading => 'Ruhusu upakuaji wa maudhui';

  @override
  String get adminAllowPublicSharing => 'Ruhusu kushiriki kwa umma';

  @override
  String get adminAllowRemoteControl =>
      'Ruhusu udhibiti wa mbali wa watumiaji wengine';

  @override
  String get adminAllowSharedDeviceControl =>
      'Ruhusu udhibiti wa kifaa kilichoshirikiwa';

  @override
  String get adminAllowRemoteAccess => 'Ruhusu ufikiaji wa mbali';

  @override
  String get adminLeaveEmptyNoLimit => 'Acha tupu bila kikomo';

  @override
  String get adminMaxActiveSessions => 'Upeo wa vipindi vinavyotumika';

  @override
  String get adminAllowLiveTvAccess => 'Ruhusu ufikiaji wa TV ya Moja kwa Moja';

  @override
  String get adminAllowLiveTvManagement =>
      'Ruhusu udhibiti wa TV ya Moja kwa Moja';

  @override
  String get adminAllowCollectionManagement => 'Ruhusu usimamizi wa mkusanyiko';

  @override
  String get adminAllowSubtitleManagement => 'Ruhusu usimamizi wa manukuu';

  @override
  String get adminAllowLyricManagement => 'Ruhusu usimamizi wa sauti';

  @override
  String get adminEnableAllLibraryAccess => 'Washa ufikiaji wa maktaba zote';

  @override
  String get adminChangePassword => 'Badilisha Nenosiri';

  @override
  String get adminNewPassword => 'Nenosiri Mpya';

  @override
  String get adminConfirmPassword => 'Thibitisha Nenosiri';

  @override
  String get adminSetPassword => 'Weka Nenosiri';

  @override
  String get adminResetPassword => 'Weka upya Nenosiri';

  @override
  String get adminPasswordReset => 'Weka upya nenosiri';

  @override
  String get adminPasswordUpdated => 'Nenosiri limesasishwa';

  @override
  String get adminUserSettings => 'Mipangilio ya Mtumiaji';

  @override
  String get adminLibraryAccess => 'Ufikiaji wa Maktaba';

  @override
  String get adminEnableAllDevices => 'Washa ufikiaji wa vifaa vyote';

  @override
  String get adminEnableAllChannels => 'Washa ufikiaji wa vituo vyote';

  @override
  String get adminParentalControl => 'Udhibiti wa Wazazi';

  @override
  String get adminMaxParentalRating =>
      'Ukadiriaji wa juu wa wazazi unaoruhusiwa';

  @override
  String get adminMaxParentalRatingHint =>
      'Maudhui yenye ukadiriaji wa juu zaidi yatafichwa kwa mtumiaji huyu.';

  @override
  String get adminParentalRatingNone => 'Hakuna';

  @override
  String get adminBlockUnratedItems =>
      'Zuia vipengee visivyo na maelezo ya ukadiriaji au visivyotambulika';

  @override
  String get adminUnratedBook => 'Vitabu';

  @override
  String get adminUnratedChannelContent => 'Chaneli';

  @override
  String get adminUnratedLiveTvChannel => 'TV ya moja kwa moja';

  @override
  String get adminUnratedMovie => 'Filamu';

  @override
  String get adminUnratedMusic => 'Muziki';

  @override
  String get adminUnratedTrailer => 'Trela';

  @override
  String get adminUnratedSeries => 'Vipindi';

  @override
  String get adminAccessSchedules => 'Ratiba za Ufikiaji';

  @override
  String get adminAccessSchedulesHint =>
      'Ruhusu ufikiaji wakati wa nyakati zilizoratibiwa hapa chini pekee. Ufikiaji unaruhusiwa siku nzima wakati hakuna ratiba iliyowekwa.';

  @override
  String get adminAddSchedule => 'Ongeza Ratiba';

  @override
  String get adminScheduleDay => 'Siku';

  @override
  String get adminScheduleStart => 'Mwanzo';

  @override
  String get adminScheduleEnd => 'Mwisho';

  @override
  String get adminDayEveryday => 'Kila siku';

  @override
  String get adminDayWeekday => 'Siku ya kazi';

  @override
  String get adminDayWeekend => 'Wikendi';

  @override
  String get adminDaySunday => 'Jumapili';

  @override
  String get adminDayMonday => 'Jumatatu';

  @override
  String get adminDayTuesday => 'Jumanne';

  @override
  String get adminDayWednesday => 'Jumatano';

  @override
  String get adminDayThursday => 'Alhamisi';

  @override
  String get adminDayFriday => 'Ijumaa';

  @override
  String get adminDaySaturday => 'Jumamosi';

  @override
  String get adminAllowedTags => 'Lebo zinazoruhusiwa';

  @override
  String get adminAllowedTagsHint =>
      'Maudhui yenye lebo hizi pekee ndiyo yanaonyeshwa. Acha wazi ili kuruhusu yote.';

  @override
  String get adminBlockedTags => 'Lebo zilizozuiwa';

  @override
  String get adminBlockedTagsHint =>
      'Maudhui yenye lebo hizi yamefichwa kwa mtumiaji huyu.';

  @override
  String get adminAddTag => 'Ongeza lebo';

  @override
  String get adminAuthProvider => 'Mtoa huduma wa uthibitishaji';

  @override
  String get adminPasswordResetProvider =>
      'Mtoa huduma wa kuweka upya nenosiri';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Idadi ya juu ya majaribio ya kuingia yaliyoshindwa kabla ya kufungiwa';

  @override
  String get adminLoginAttemptsHint =>
      'Weka 0 kwa chaguo-msingi, au -1 ili kuzima kufungiwa.';

  @override
  String get adminSyncPlayAccess => 'Ufikiaji wa SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Ruhusu kuunda na kujiunga na vikundi';

  @override
  String get adminSyncPlayJoin => 'Ruhusu kujiunga na vikundi';

  @override
  String get adminSyncPlayNone => 'Hakuna ufikiaji';

  @override
  String get adminContentDeletionFolders => 'Ruhusu kufuta maudhui kutoka';

  @override
  String get adminResetPasswordWarning =>
      'Hii itaondoa nenosiri. Mtumiaji ataweza kuingia bila nenosiri.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Seva imerudisha HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Una uhakika unataka kufuta $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Mtumiaji \"$name\" amefutwa';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Imeshindwa kufuta mtumiaji: $error';
  }

  @override
  String get adminCreateApiKey => 'Unda Ufunguo wa API';

  @override
  String get adminAppName => 'Jina la programu';

  @override
  String get adminApiKeyCreated => 'Ufunguo wa API Umeundwa';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ufunguo umeundwa. Seva haikurudisha tokeni. Angalia funguo za API za seva.';

  @override
  String get adminKeyCopied => 'Ufunguo umenakiliwa kwenye ubao wa kunakili';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Imeshindwa kuunda ufunguo: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Tokeni muhimu haipo kwenye jibu la seva';

  @override
  String get adminRevokeApiKey => 'Batilisha Ufunguo wa API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Batilisha ufunguo wa $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Kitufe cha API kimebatilishwa';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Imeshindwa kubatilisha ufunguo: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Imeshindwa kupakia vitufe vya API';

  @override
  String get adminApiKeysTitle => 'Vifunguo vya API';

  @override
  String get adminCreateKey => 'Unda Ufunguo';

  @override
  String get adminNoApiKeys => 'Hakuna funguo za API zilizopatikana';

  @override
  String get adminUnknownApp => 'Programu Isiyojulikana';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Tokeni: $token\\nImeundwa: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Unda Nakala Rudufu';

  @override
  String get adminBackupDatabase => 'Hifadhidata';

  @override
  String get adminBackupDatabaseAlways => 'Hujumuishwa kila wakati';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Manukuu';

  @override
  String get adminBackupTrickplay => 'Picha za Trickplay';

  @override
  String get adminCreatingBackup => 'Inaunda nakala rudufu...';

  @override
  String get adminBackupCreated => 'Hifadhi rudufu imeundwa';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Imeshindwa kuunda nakala rudufu: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Njia mbadala haipo katika majibu ya seva';

  @override
  String adminBackupManifest(String name) {
    return 'Manifesti: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Imeshindwa kupakia manifesti: $error';
  }

  @override
  String get adminConfirmRestore => 'Thibitisha Kurejesha';

  @override
  String get adminRestoringBackup => 'Inarejesha nakala rudufu...';

  @override
  String adminRestoreFailed(String error) {
    return 'Imeshindwa kurejesha nakala rudufu: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Imeshindwa kupakia nakala rudufu';

  @override
  String get adminCreateBackup => 'Unda Hifadhi Nakala';

  @override
  String get adminNoBackups => 'Hakuna chelezo zilizopatikana';

  @override
  String get adminViewDetails => 'Tazama Maelezo';

  @override
  String get restore => 'Rejesha';

  @override
  String get adminLogsLoadFailed => 'Imeshindwa kupakia kumbukumbu za seva';

  @override
  String get adminNoLogFiles => 'Hakuna faili za kumbukumbu zilizopatikana';

  @override
  String get adminLogCopied => 'Kumbukumbu imenakiliwa kwenye ubao wa kunakili';

  @override
  String get adminSaveLogFile => 'Hifadhi faili ya kumbukumbu';

  @override
  String adminSavedTo(String path) {
    return 'Imehifadhiwa kwenye $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Imeshindwa kuhifadhi faili: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Imeshindwa kupakia $fileName';
  }

  @override
  String get adminSearchInLog => 'Tafuta kwenye logi';

  @override
  String get adminNoMatchingLines => 'Hakuna mistari inayolingana';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Imeshindwa kupakia kazi: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Hakuna kazi zilizoratibiwa kupatikana';

  @override
  String get adminNoTasksMatchFilter =>
      'Hakuna kazi zinazolingana na kichujio cha sasa';

  @override
  String adminTaskStartFailed(String error) {
    return 'Imeshindwa kuanzisha kazi: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Imeshindwa kusimamisha kazi: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Imeshindwa kupakia kazi: $error';
  }

  @override
  String get adminRunNow => 'Endesha Sasa';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Imeshindwa kuondoa kichochezi: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Imeshindwa kuongeza kichochezi: $error';
  }

  @override
  String get adminLastExecution => 'Utekelezaji wa Mwisho';

  @override
  String get adminTriggers => 'Vichochezi';

  @override
  String get adminAddTrigger => 'Ongeza Kichochezi';

  @override
  String get adminNoTriggers => 'Hakuna vichochezi vilivyosanidiwa';

  @override
  String get adminTriggerType => 'Anzisha Aina';

  @override
  String get adminNoLimit => 'Hakuna kikomo';

  @override
  String adminHours(String hours) {
    return 'saa $hours';
  }

  @override
  String get adminDayOfWeek => 'Siku ya wiki';

  @override
  String get adminSearchPlugins => 'Tafuta programu jalizi...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Imeshindwa kubadilisha programu-jalizi: $error';
  }

  @override
  String get adminUninstallPlugin => 'Sanidua programu-jalizi';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Una uhakika unataka kuondoa \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Imeshindwa kuondoa programu-jalizi: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Imeshindwa kusakinisha kifurushi: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Imeshindwa kusakinisha sasisho: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Imeshindwa kupakia programu-jalizi: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Hakuna programu-jalizi zinazolingana na utafutaji wako';

  @override
  String get adminNoPluginsInstalled =>
      'Hakuna programu-jalizi zilizosakinishwa';

  @override
  String adminInstallUpdate(String version) {
    return 'Sakinisha sasisho (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Imeshindwa kupakia katalogi: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Hakuna vifurushi vinavyolingana na utafutaji wako';

  @override
  String get adminNoPackagesAvailable => 'Hakuna vifurushi vinavyopatikana';

  @override
  String get adminExperimentalIntegration => 'Ujumuishaji wa Majaribio';

  @override
  String get adminExperimentalWarning =>
      'Muunganisho wa mipangilio ya programu-jalizi bado ni wa majaribio. Baadhi ya kurasa za mipangilio haziwezi kutoa ipasavyo.';

  @override
  String get continueAction => 'Endelea';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" itaondolewa baada ya seva kuanzishwa upya';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Imeshindwa kuondoa: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Inasasisha \"$name\" hadi v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Imeshindwa kupakia programu-jalizi: $error';
  }

  @override
  String get adminPluginNotFound => 'Programu-jalizi haijapatikana';

  @override
  String adminPluginVersion(String version) {
    return 'Toleo $version';
  }

  @override
  String get adminEnablePlugin => 'Washa Programu-jalizi';

  @override
  String get adminPluginSettingsPage =>
      'Ukurasa wa mipangilio ya programu-jalizi';

  @override
  String get adminRevisionHistory => 'Historia ya Marekebisho';

  @override
  String get adminNoChangelog => 'Hakuna logi inayopatikana.';

  @override
  String get adminRemoveRepository => 'Ondoa Hifadhi';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Una uhakika unataka kuondoa \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Imeshindwa kuhifadhi hazina: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Imeshindwa kupakia hazina: $error';
  }

  @override
  String get adminRepositoryNameHint => 'k.m. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'URL ya hifadhi';

  @override
  String get adminAddEntry => 'Ongeza kiingilio';

  @override
  String get adminInvalidUrl => 'URL batili';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Imeshindwa kupakia mipangilio ya programu-jalizi: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Imeshindwa kufungua $uri';
  }

  @override
  String get adminOpenInBrowser => 'Fungua katika Kivinjari';

  @override
  String get adminOpenExternally => 'Fungua nje';

  @override
  String get adminGeneralSettings => 'Mipangilio ya Jumla';

  @override
  String get adminServerName => 'Jina la seva';

  @override
  String get adminPreferredMetadataCountry => 'Nchi ya metadata inayopendelewa';

  @override
  String get adminCachePath => 'Njia ya akiba';

  @override
  String get adminMetadataPath => 'Njia ya metadata';

  @override
  String get adminLibraryScanConcurrency => 'Uchanganuzi wa sarafu ya maktaba';

  @override
  String get adminParallelImageEncodingLimit =>
      'Kikomo cha usimbaji wa picha sambamba';

  @override
  String get adminSlowResponseThreshold => 'Kiwango cha chini cha majibu (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Imeshindwa kupakia mipangilio ya chapa';

  @override
  String get adminLoginDisclaimer => 'Kanusho la kuingia';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML iliyoonyeshwa chini ya fomu ya kuingia';

  @override
  String get adminCustomCss => 'CSS maalum';

  @override
  String get adminCustomCssHint =>
      'CSS maalum inatumika kwenye kiolesura cha wavuti';

  @override
  String get adminEnableSplashScreen => 'Washa skrini ya Splash';

  @override
  String get adminStreamingLoadFailed =>
      'Imeshindwa kupakia mipangilio ya utiririshaji';

  @override
  String get adminStreamingDescription =>
      'Weka vikomo vya kasi biti ya utiririshaji ulimwenguni kwa miunganisho ya mbali.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Kikomo cha kasi ya biti ya mteja wa mbali (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Acha tupu au 0 kwa ukomo';

  @override
  String get adminPlaybackLoadFailed =>
      'Imeshindwa kupakia mipangilio ya kucheza tena';

  @override
  String get adminHardwareAcceleration => 'Kuongeza kasi ya vifaa';

  @override
  String get adminVaapiDevice => 'Kifaa cha VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Washa usimbaji maunzi';

  @override
  String get adminEnableHardwareDecoding => 'Washa usimbaji maunzi kwa:';

  @override
  String get adminEncodingThreads => 'Usimbaji nyuzi';

  @override
  String get adminAutomatic => '0 = moja kwa moja';

  @override
  String get adminTranscodingTempPath => 'Njia ya joto ya kubadilisha msimbo';

  @override
  String get adminEnableFallbackFont => 'Washa fonti mbadala';

  @override
  String get adminFallbackFontPath => 'Njia ya fonti ya kurudi nyuma';

  @override
  String get adminAllowSegmentDeletion => 'Ruhusu kufutwa kwa sehemu';

  @override
  String get adminSegmentKeepSeconds => 'Weka sehemu (sekunde)';

  @override
  String get adminThrottleBuffering => 'Kuakibisha kaba';

  @override
  String get adminTrickplayLoadFailed =>
      'Imeshindwa kupakia mipangilio ya Trickplay';

  @override
  String get adminEnableHardwareAcceleration => 'Washa kuongeza kasi ya maunzi';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Washa uchimbaji wa fremu muhimu pekee';

  @override
  String get adminKeyFrameSubtitle => 'Usahihi wa haraka lakini wa chini';

  @override
  String get adminScanBehavior => 'Skena tabia';

  @override
  String get adminProcessPriority => 'Kipaumbele cha mchakato';

  @override
  String get adminImageSettings => 'Mipangilio ya Picha';

  @override
  String get adminIntervalMs => 'Muda (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Ni mara ngapi kunasa fremu';

  @override
  String get adminWidthResolutions => 'Maamuzi ya upana';

  @override
  String get adminTileWidth => 'Upana wa tile';

  @override
  String get adminTileHeight => 'Urefu wa tile';

  @override
  String get adminQualitySubtitle =>
      'Thamani za chini = ubora bora, faili kubwa';

  @override
  String get adminProcessThreads => 'Mchakato wa nyuzi';

  @override
  String get adminResumeLoadFailed =>
      'Imeshindwa kupakia mipangilio ya kuendelea';

  @override
  String get adminResumeDescription =>
      'Sanidi wakati maudhui yanapaswa kutiwa alama kuwa yamechezwa kwa kiasi au kuchezwa kikamilifu.';

  @override
  String get adminMinResumePercentage => 'Asilimia ya chini ya wasifu';

  @override
  String get adminMinResumeSubtitle =>
      'Ni lazima maudhui yachezwe kupita asilimia hii ili kuokoa maendeleo';

  @override
  String get adminMaxResumePercentage => 'Asilimia ya juu zaidi ya wasifu';

  @override
  String get adminMaxResumeSubtitle =>
      'Maudhui yanazingatiwa kuchezwa kikamilifu baada ya asilimia hii';

  @override
  String get adminMinResumeDuration => 'Muda wa chini wa kuendelea (sekunde)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Vipengee vifupi kuliko hivi havitumiki tena';

  @override
  String get adminMinAudiobookResume =>
      'Asilimia ya chini ya urejeshaji wa kitabu cha kusikiliza';

  @override
  String get adminMaxAudiobookResume =>
      'Upeo wa asilimia ya urejeshaji wa kitabu cha kusikiliza';

  @override
  String get adminNetworkingLoadFailed =>
      'Imeshindwa kupakia mipangilio ya mtandao';

  @override
  String get adminNetworkingWarning =>
      'Mabadiliko ya mipangilio ya mtandao yanaweza kuhitaji kuanzishwa upya kwa seva.';

  @override
  String get adminEnableRemoteAccess => 'Washa ufikiaji wa mbali';

  @override
  String get ports => 'Bandari';

  @override
  String get adminHttpPort => 'Mlango wa HTTP';

  @override
  String get adminHttpsPort => 'Mlango wa HTTPS';

  @override
  String get adminPublicHttpsPort => 'Mlango wa HTTPS wa umma';

  @override
  String get adminBaseUrl => 'URL ya msingi';

  @override
  String get adminBaseUrlHint => 'k.m. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Washa HTTPS';

  @override
  String get adminLocalNetwork => 'Mtandao wa Ndani';

  @override
  String get adminLocalNetworkAddresses => 'Anwani za mtandao wa ndani';

  @override
  String get adminKnownProxies => 'Wawakilishi wanaojulikana';

  @override
  String get adminRemoteIpFilter => 'Kichujio cha IP cha mbali';

  @override
  String get adminRemoteIpFilterEntries => 'Kichujio cha IP cha mbali';

  @override
  String get adminCertificatePath => 'Njia ya cheti';

  @override
  String get whitelist => 'Orodha iliyoidhinishwa';

  @override
  String get blacklist => 'Orodha nyeusi';

  @override
  String get notSet => 'Haijawekwa';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Imeshindwa kupakia metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'Onyesha upya Metadata';

  @override
  String get recursive => 'Inajirudia';

  @override
  String get adminReplaceAllMetadata => 'Badilisha metadata zote';

  @override
  String get adminMetadataRefreshRequested => 'Ombi la kuonyesha upya metadata';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Imeshindwa kuonyesha upya metadata: $error';
  }

  @override
  String get adminNoRemoteMatches =>
      'Hakuna zinazolingana za mbali zilizopatikana';

  @override
  String get adminRemoteResults => 'Matokeo ya Mbali';

  @override
  String get adminRemoteMetadataApplied => 'Metadata ya mbali imetumika';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Utafutaji wa mbali umeshindwa: $error';
  }

  @override
  String get adminUpdateContentType => 'Sasisha Aina ya Maudhui';

  @override
  String get adminContentType => 'Aina ya maudhui';

  @override
  String get adminContentTypeUpdated => 'Aina ya maudhui imesasishwa';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Imeshindwa kusasisha aina ya maudhui: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Imeshindwa kupakia kihariri cha metadata';

  @override
  String get adminNoPeopleEntries => 'Hakuna maingizo ya watu';

  @override
  String get adminNoExternalIds =>
      'Hakuna vitambulisho vya nje vinavyopatikana';

  @override
  String adminImageUpdated(String imageType) {
    return 'Picha ya $imageType imesasishwa';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Imeshindwa kupakua picha: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Umbizo la picha lisilotumika';

  @override
  String get adminImageReadFailed => 'Imeshindwa kusoma picha iliyochaguliwa';

  @override
  String adminImageUploaded(String imageType) {
    return 'Picha ya $imageType imepakiwa';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Imeshindwa kupakia picha: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Futa picha ya $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Picha ya $imageType imefutwa';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Imeshindwa kufuta picha: $error';
  }

  @override
  String get adminAllProviders => 'Watoa huduma wote';

  @override
  String get adminNoRemoteImages => 'Hakuna picha za mbali zilizopatikana';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Ugunduzi wa Tuner umeshindwa: $error';
  }

  @override
  String get adminTunerTypeM3u => 'Tuner ya M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Faili au URL';

  @override
  String get adminTunerIpAddress => 'Anwani ya IP ya Tuner';

  @override
  String get adminTunerFriendlyName => 'Jina rafiki';

  @override
  String get adminTunerUserAgent => 'Wakala wa mtumiaji';

  @override
  String get adminTunerCount => 'Kikomo cha miunganisho ya wakati mmoja';

  @override
  String get adminTunerCountHelp =>
      'Idadi ya juu ya mitiririko ambayo Tuner huruhusu kwa wakati mmoja. Weka 0 kwa isiyo na kikomo.';

  @override
  String get adminTunerFallbackBitrate =>
      'Kasi ya juu mbadala ya biti ya utiririshaji';

  @override
  String get adminTunerImportFavoritesOnly => 'Ingiza chaneli vipendwa pekee';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Ruhusu kubadilisha msimbo kwa maunzi';

  @override
  String get adminTunerAllowFmp4 =>
      'Ruhusu kontena la kubadilisha msimbo la fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Ruhusu kushiriki mtiririko';

  @override
  String get adminTunerEnableStreamLooping => 'Washa kurudia mtiririko';

  @override
  String get adminTunerIgnoreDts => 'Puuza DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Soma ingizo kwa kasi asili ya fremu';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Faili au URL';

  @override
  String get adminXmltvMoviePrefix => 'Kiambishi awali cha filamu';

  @override
  String get adminXmltvMovieCategories => 'Kategoria za filamu';

  @override
  String get adminXmltvCategoriesHelp =>
      'Tenganisha kategoria nyingi kwa mstari wima.';

  @override
  String get adminXmltvKidsCategories => 'Kategoria za watoto';

  @override
  String get adminXmltvNewsCategories => 'Kategoria za habari';

  @override
  String get adminXmltvSportsCategories => 'Kategoria za michezo';

  @override
  String get adminSdUsername => 'Jina la mtumiaji';

  @override
  String get adminSdPassword => 'Nenosiri';

  @override
  String get adminSdCountry => 'Nchi';

  @override
  String get adminSdCountrySelect => 'Chagua nchi';

  @override
  String get adminSdPostalCode => 'Msimbo wa posta';

  @override
  String get adminEnableAllTuners => 'Washa Tuner zote';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Imeshindwa kuondoa Tuner: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Imeshindwa kuondoa mtoa huduma: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Njia ya kurekodi mfululizo';

  @override
  String get adminMovieRecordingPath => 'Njia ya kurekodi filamu';

  @override
  String get adminGuideDaysAuto => 'Kiotomatiki';

  @override
  String get adminRecordingPostProcessor =>
      'Njia ya programu ya uchakataji-baadaye';

  @override
  String get adminRecordingPostProcessorArgs => 'Hoja za kichakataji-baadaye';

  @override
  String get adminSaveRecordingNfo => 'Hifadhi metadata ya NFO ya rekodi';

  @override
  String get adminSaveRecordingImages => 'Hifadhi picha za rekodi';

  @override
  String get adminLiveTvSectionPaths => 'Njia za kurekodi';

  @override
  String get adminLiveTvSectionPostProcessing => 'Uchakataji-baadaye';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Imeshindwa kuhifadhi mipangilio: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Imeshindwa kupakia usimamizi wa TV ya Moja kwa Moja';

  @override
  String get adminTunerDevices => 'Vifaa vya Kitafuta sauti';

  @override
  String get adminNoTunerHosts =>
      'Hakuna seva pangishi za kitafuta njia zilizosanidiwa';

  @override
  String get adminGuideProviders => 'Watoa Mwongozo';

  @override
  String get adminGuideRefreshStarted =>
      'Kuonyesha upya data ya mwongozo kumeanza';

  @override
  String get adminGuideRefreshUnavailable =>
      'Kazi ya kuonyesha upya mwongozo haipatikani kwenye seva hii.';

  @override
  String get adminNoListingProviders =>
      'Hakuna watoa huduma za uorodheshaji waliosanidiwa';

  @override
  String get adminSettingsSaved => 'Mipangilio imehifadhiwa';

  @override
  String get adminBackupsNotAvailable =>
      'Hifadhi rudufu hazipatikani kwenye muundo huu wa seva.';

  @override
  String get adminRestoreWarning1 =>
      'Kurejesha kutabadilisha data YOTE ya sasa ya seva na data mbadala.';

  @override
  String get adminRestoreWarning2 =>
      'Mipangilio ya sasa ya seva, watumiaji, na data ya maktaba itafutwa.';

  @override
  String get adminRestoreWarning3 => 'Seva itaanza upya baada ya kurejeshwa.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Rejesha nakala rudufu $name sasa?';
  }

  @override
  String get adminBackupsTitle => 'Hifadhi rudufu';

  @override
  String get adminUnknownDate => 'Tarehe isiyojulikana';

  @override
  String get adminUnnamedBackup => 'Hifadhi Nakala Isiyo na Jina';

  @override
  String get adminApply => 'Tumia';

  @override
  String get adminLogsTitle => 'Kumbukumbu za Seva';

  @override
  String get adminLogsNewestFirst => 'Mpya Zaidi Kwanza';

  @override
  String get adminLogsOldestFirst => 'Mzee Kwanza';

  @override
  String get adminLogsJustNow => 'Sasa hivi';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'dk $minutes zilizopita';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'saa $hours zilizopita';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'siku $days zilizopita';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Imeshindwa kupakia $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return 'matokeo $count';
  }

  @override
  String get adminLogViewerNoMatches => 'Hakuna mistari inayolingana';

  @override
  String get adminMetadataEditorTitle => 'Mhariri wa Metadata';

  @override
  String get adminMetadataIdentify => 'Tambua';

  @override
  String get adminMetadataType => 'Aina';

  @override
  String get adminMetadataDetails => 'Maelezo';

  @override
  String get adminMetadataExternalIds => 'Vitambulisho vya nje';

  @override
  String get adminMetadataImages => 'Picha';

  @override
  String get adminMetadataFieldTitle => 'Kichwa';

  @override
  String get adminMetadataFieldSortTitle => 'Panga kichwa';

  @override
  String get adminMetadataFieldOriginalTitle => 'Kichwa asili';

  @override
  String get adminMetadataFieldPremiereDate =>
      'Tarehe ya onyesho la kwanza (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Tarehe ya mwisho (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Mwaka wa uzalishaji';

  @override
  String get adminMetadataFieldOfficialRating => 'Ukadiriaji rasmi';

  @override
  String get adminMetadataFieldCommunityRating => 'Ukadiriaji wa jumuiya';

  @override
  String get adminMetadataFieldCriticRating => 'Ukadiriaji mkosoaji';

  @override
  String get adminMetadataFieldCustomRating => 'Ukadiriaji maalum';

  @override
  String get adminMetadataFieldTagline => 'Mstari wa tagi';

  @override
  String get adminMetadataFieldOverview => 'Muhtasari';

  @override
  String get adminMetadataFieldDisplayOrder => 'Mpangilio wa kuonyesha';

  @override
  String get adminMetadataDisplayOrderAired => 'Ilivyorushwa';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Tarehe ya awali ya kurushwa';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Halisi';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Dijitali';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Mtiririko wa hadithi';

  @override
  String get adminMetadataDisplayOrderProduction => 'Utayarishaji';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Mbadala';

  @override
  String get adminMetadataDisplayOrderRegional => 'Kikanda';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'DVD mbadala';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Tarehe ya marekebisho';

  @override
  String get adminMetadataDisplayOrderSortName => 'Jina la kupanga';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Tarehe ya kutolewa';

  @override
  String get adminMetadataSettings => 'Mipangilio ya Metadata';

  @override
  String get adminMetadataDownloadLanguage =>
      'Lugha inayopendelewa kwa upakuaji';

  @override
  String get adminMetadataCountryRegion => 'Nchi/Eneo';

  @override
  String get adminMetadataInheritHelp =>
      'Acha chaguo hili kwenye Chaguo-msingi ili kurithi mpangilio kutoka kwa kipengee kikuu, au kutoka kwenye chaguo-msingi la seva.';

  @override
  String get adminMetadataField3DFormat => 'Umbizo la 3D';

  @override
  String get adminMetadataPersonKindActor => 'Mwigizaji';

  @override
  String get adminMetadataPersonKindDirector => 'Mwongozaji';

  @override
  String get adminMetadataPersonKindComposer => 'Mtunzi wa muziki';

  @override
  String get adminMetadataPersonKindWriter => 'Mwandishi';

  @override
  String get adminMetadataPersonKindGuestStar => 'Mwigizaji mgeni';

  @override
  String get adminMetadataPersonKindProducer => 'Mtayarishaji';

  @override
  String get adminMetadataPersonKindConductor => 'Kiongozi wa muziki';

  @override
  String get adminMetadataPersonKindLyricist => 'Mtunzi wa mashairi';

  @override
  String get adminMetadataPersonKindArranger => 'Mpangaji wa muziki';

  @override
  String get adminMetadataPersonKindEngineer => 'Mhandisi';

  @override
  String get adminMetadataPersonKindMixer => 'Mchanganyaji wa sauti';

  @override
  String get adminMetadataPersonKindRemixer => 'Mchanganyaji upya';

  @override
  String get adminMetadataPersonKindCreator => 'Mbunifu';

  @override
  String get adminMetadataPersonKindArtist => 'Msanii';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Msanii wa albamu';

  @override
  String get adminMetadataPersonKindAuthor => 'Mwandishi';

  @override
  String get adminMetadataPersonKindIllustrator => 'Mchoraji';

  @override
  String get adminMetadataPersonKindPenciller => 'Mchoraji wa penseli';

  @override
  String get adminMetadataPersonKindInker => 'Mchoraji wa wino';

  @override
  String get adminMetadataPersonKindColorist => 'Mpaka rangi';

  @override
  String get adminMetadataPersonKindLetterer => 'Mchoraji wa herufi';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Msanii wa jalada';

  @override
  String get adminMetadataPersonKindEditor => 'Mhariri';

  @override
  String get adminMetadataPersonKindTranslator => 'Mfasiri';

  @override
  String get adminMetadataPersonKindNarrator => 'Msimulizi';

  @override
  String get adminMetadataAirDays => 'Siku za kuonyeshwa';

  @override
  String get adminMetadataLockItem =>
      'Funga kipengee hiki ili kuzuia mabadiliko ya baadaye ya metadata';

  @override
  String get adminMetadataEnabledFields => 'Sehemu Zilizowashwa';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Ondoa tiki kwenye sehemu ili kuifunga na kuzuia data yake isibadilishwe.';

  @override
  String get adminMetadataLockFieldName => 'Jina';

  @override
  String get adminMetadataLockFieldOverview => 'Muhtasari';

  @override
  String get adminMetadataLockFieldGenres => 'Aina';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Ukadiriaji wa wazazi';

  @override
  String get adminMetadataLockFieldCast => 'Watu';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Maeneo ya utayarishaji';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Mahali pa kuzaliwa';

  @override
  String get adminMetadataLockFieldRuntime => 'Muda wa kukimbia';

  @override
  String get adminMetadataLockFieldStudios => 'Studio';

  @override
  String get adminMetadataLockFieldTags => 'Lebo';

  @override
  String get adminMetadataGenres => 'Aina';

  @override
  String get adminMetadataTags => 'Lebo';

  @override
  String get adminMetadataStudios => 'Studio';

  @override
  String get adminMetadataPeople => 'Watu';

  @override
  String get adminMetadataAddGenre => 'Ongeza aina';

  @override
  String get adminMetadataAddTag => 'Ongeza lebo';

  @override
  String get adminMetadataAddStudio => 'Ongeza studio';

  @override
  String get adminMetadataAddPerson => 'Ongeza Mtu';

  @override
  String get adminMetadataEditPerson => 'Hariri Mtu';

  @override
  String get adminMetadataRole => 'Jukumu';

  @override
  String get adminMetadataImagePrimary => 'Msingi';

  @override
  String get adminMetadataImageBackdrop => 'Mandhari';

  @override
  String get adminMetadataImageLogo => 'Nembo';

  @override
  String get adminMetadataImageBanner => 'Bango';

  @override
  String get adminMetadataImageThumb => 'Kidole gumba';

  @override
  String get adminMetadataProvider => 'Mtoa huduma';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Picha ya $imageType imesasishwa';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Picha ya $imageType imepakiwa';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Picha ya $imageType imefutwa';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Imeshindwa kupakua picha: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Imeshindwa kusoma picha iliyochaguliwa';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Imeshindwa kupakia picha: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Futa picha ya $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Hii huondoa picha ya sasa kutoka kwa kipengee.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Imeshindwa kufuta picha: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Chagua picha ya $imageType';
  }

  @override
  String get adminMetadataUpload => 'Pakia';

  @override
  String get adminMetadataUpdate => 'Sasisha';

  @override
  String get adminMetadataRemoteImage => 'Picha ya mbali';

  @override
  String get adminPluginsInstalled => 'Imesakinishwa';

  @override
  String get adminPluginsCatalog => 'Katalogi';

  @override
  String get adminPluginsActive => 'Inayotumika';

  @override
  String get adminPluginsRestart => 'Anzisha upya';

  @override
  String get adminPluginsRestartRequired => 'Kuanzisha upya kunahitajika';

  @override
  String get adminPluginsNoSearchResults =>
      'Hakuna programu-jalizi zinazolingana na utafutaji wako';

  @override
  String get adminPluginsNoneInstalled =>
      'Hakuna programu-jalizi zilizosakinishwa';

  @override
  String get adminPluginsNoneActive => 'Hakuna programu-jalizi zinazotumika';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Hakuna programu-jalizi zinazohitaji kuwasha upya seva';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Sasisho linapatikana: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Sasisho linapatikana';

  @override
  String get adminPluginsPendingRemoval =>
      'Inasubiri kuondolewa baada ya kuanza upya';

  @override
  String get adminPluginsChangesPending =>
      'Mabadiliko yanasubiri kuanzishwa upya';

  @override
  String get adminPluginsEnable => 'Wezesha';

  @override
  String get adminPluginsDisable => 'Zima';

  @override
  String get adminPluginsInstallUpdate => 'Sakinisha sasisho';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Sakinisha sasisho (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Hakuna vifurushi vinavyolingana na utafutaji wako';

  @override
  String get adminPluginsCatalogEmpty => 'Hakuna vifurushi vinavyopatikana';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" inasakinishwa...';
  }

  @override
  String get adminPluginDetailExperimental => 'Ujumuishaji wa Majaribio';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Muunganisho wa mipangilio ya programu-jalizi bado ni wa majaribio. Baadhi ya sehemu au miundo huenda isitoe ipasavyo bado.';

  @override
  String get adminPluginDetailToggle404 =>
      'Imeshindwa kugeuza programu-jalizi. Seva haikuweza kupata toleo hili la programu-jalizi. Jaribu kuonyesha upya programu-jalizi, kisha ujaribu tena.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Imeshindwa kugeuza programu-jalizi. Tafadhali angalia kumbukumbu za seva kwa maelezo.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Mipangilio ya $name';
  }

  @override
  String get adminPluginDetailDetails => 'Maelezo';

  @override
  String get adminPluginDetailDeveloper => 'Msanidi';

  @override
  String get adminPluginDetailRepository => 'Hifadhi';

  @override
  String get adminPluginDetailBundled => 'Imeunganishwa';

  @override
  String get adminPluginDetailEnablePlugin => 'Washa Programu-jalizi';

  @override
  String get adminPluginDetailRestartRequired =>
      'Kuanzisha upya seva kunahitajika ili mabadiliko yaanze kutumika.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Programu-jalizi hii itaondolewa baada ya seva kuwasha upya.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Programu-jalizi hii imeharibika na huenda isifanye kazi ipasavyo.';

  @override
  String get adminPluginDetailNotSupported =>
      'Programu-jalizi hii haitumiki na toleo la sasa la seva.';

  @override
  String get adminPluginDetailSuperseded =>
      'Programu-jalizi hii imebadilishwa na toleo jipya zaidi.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Imeshindwa kupakia hazina: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Ondoa Hifadhi';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Una uhakika unataka kuondoa \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Ondoa';

  @override
  String adminReposSaveFailed(String error) {
    return 'Imeshindwa kuhifadhi hazina: $error';
  }

  @override
  String get adminReposEmpty => 'Hakuna hazina zilizosanidiwa';

  @override
  String get adminReposEmptySubtitle =>
      'Ongeza hazina ili kuvinjari programu-jalizi zinazopatikana';

  @override
  String get adminReposUnnamed => '(bila jina)';

  @override
  String get adminReposEditTitle => 'Hariri Hifadhi';

  @override
  String get adminReposAddTitle => 'Ongeza Hifadhi';

  @override
  String get adminReposUrl => 'URL ya hifadhi';

  @override
  String get adminReposNameHint => 'k.m. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL batili';

  @override
  String get adminGeneralSettingsTitle => 'Mipangilio ya Jumla';

  @override
  String get adminGeneralMetadataLanguage =>
      'Lugha ya metadata inayopendekezwa';

  @override
  String get adminGeneralMetadataLanguageHint => 'k.m. sw, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Nchi ya metadata inayopendelewa';

  @override
  String get adminGeneralMetadataCountryHint => 'k.m. Marekani, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Uchanganuzi wa sarafu ya maktaba';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Kikomo cha usimbaji wa picha sambamba';

  @override
  String get adminUnknownError => 'Hitilafu isiyojulikana';

  @override
  String get adminBrowse => 'Vinjari';

  @override
  String get adminCloseBrowser => 'Funga kivinjari';

  @override
  String get adminNetworkingTitle => 'Mtandao';

  @override
  String get adminNetworkingRestartWarning =>
      'Mabadiliko ya mipangilio ya mtandao yanaweza kuhitaji kuanzisha upya seva.';

  @override
  String get adminNetworkingEnableHttps => 'Washa HTTPS';

  @override
  String get adminNetworkingAddressHint => 'k.m. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Wawakilishi wanaojulikana';

  @override
  String get adminNetworkingProxyHint => 'k.m. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Orodha iliyoidhinishwa';

  @override
  String get adminNetworkingBlacklist => 'Orodha nyeusi';

  @override
  String get adminNetworkingAddEntry => 'Ongeza kiingilio';

  @override
  String get adminBrandingTitle => 'Kuweka chapa';

  @override
  String get adminBrandingLoginDisclaimer => 'Kanusho la kuingia';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML iliyoonyeshwa chini ya fomu ya kuingia';

  @override
  String get adminBrandingCustomCss => 'CSS maalum';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS maalum inatumika kwenye kiolesura cha wavuti';

  @override
  String get adminBrandingEnableSplash => 'Washa skrini ya Splash';

  @override
  String get adminBrandingSplashUpload => 'Pakia picha';

  @override
  String get adminBrandingSplashUploaded => 'Skrini ya utangulizi imesasishwa';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Imeshindwa kupakia skrini ya utangulizi';

  @override
  String get adminBrandingSplashDeleted => 'Skrini ya utangulizi imeondolewa';

  @override
  String get adminBrandingNoSplash => 'Hakuna skrini maalum ya utangulizi';

  @override
  String get adminPlaybackHwAccel => 'Kuongeza kasi ya vifaa';

  @override
  String get adminPlaybackHwAccelLabel => 'Kuongeza kasi ya vifaa';

  @override
  String get adminPlaybackEnableHwEncoding => 'Washa usimbaji maunzi';

  @override
  String get adminPlaybackQsvDevice => 'Kifaa cha QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Washa kisimbuzi cha NVDEC kilichoboreshwa';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Pendelea kisimbuzi asili cha maunzi cha mfumo';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Usimbuaji wa HEVC wa biti 10';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Usimbuaji wa VP9 wa biti 10';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'Usimbuaji wa HEVC RExt wa biti 8/10';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'Usimbuaji wa HEVC RExt wa biti 12';

  @override
  String get adminPlaybackHwEncodingSection => 'Usimbaji wa maunzi';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Ruhusu usimbaji wa HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Ruhusu usimbaji wa AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Washa kisimbaji cha Intel cha nguvu ndogo cha H.264';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Washa kisimbaji cha Intel cha nguvu ndogo cha HEVC';

  @override
  String get adminPlaybackToneMapping => 'Uchoraji wa Toni';

  @override
  String get adminPlaybackEnableTonemapping => 'Washa uchoraji wa toni';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Washa uchoraji wa toni wa VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Washa uchoraji wa toni wa VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Algoriti ya uchoraji wa toni';

  @override
  String get adminPlaybackTonemappingMode => 'Modi ya uchoraji wa toni';

  @override
  String get adminPlaybackTonemappingRange => 'Masafa ya uchoraji wa toni';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Upunguzaji wa ukolezi wa uchoraji wa toni';

  @override
  String get adminPlaybackTonemappingPeak => 'Kilele cha uchoraji wa toni';

  @override
  String get adminPlaybackTonemappingParam => 'Kigezo cha uchoraji wa toni';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Mwangaza wa uchoraji wa toni wa VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Utofautishaji wa uchoraji wa toni wa VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Mpangilio wa awali wa kisimbaji';

  @override
  String get adminPlaybackH264Crf => 'CRF ya usimbaji wa H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF ya usimbaji wa H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Mbinu ya kuondoa mwingiliano';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Maradufu kasi ya fremu wakati wa kuondoa mwingiliano';

  @override
  String get adminPlaybackAudioSection => 'Sauti';

  @override
  String get adminPlaybackEnableAudioVbr => 'Washa usimbaji wa VBR wa sauti';

  @override
  String get adminPlaybackDownmixBoost =>
      'Nyongeza ya upunguzaji wa chaneli za sauti';

  @override
  String get adminPlaybackDownmixAlgorithm =>
      'Algoriti ya upunguzaji hadi stereo';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Ukubwa wa juu wa foleni ya muxing';

  @override
  String get adminPlaybackAutoOption => 'Otomatiki';

  @override
  String get adminPlaybackEncoding => 'Usimbaji';

  @override
  String get adminPlaybackEncodingThreads => 'Usimbaji nyuzi';

  @override
  String get adminPlaybackFallbackFont => 'Washa fonti mbadala';

  @override
  String get adminPlaybackFallbackFontPath => 'Njia ya fonti ya kurudi nyuma';

  @override
  String get adminPlaybackStreaming => 'Kutiririsha';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Vitabu vya sauti';

  @override
  String get adminStreamingBitrateLimit =>
      'Kikomo cha kasi ya biti ya mteja wa mbali (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'Acha tupu au 0 kwa ukomo';

  @override
  String get adminTrickplayHwAccel => 'Washa kuongeza kasi ya maunzi';

  @override
  String get adminTrickplayHwEncoding => 'Washa usimbaji maunzi';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Washa uchimbaji wa fremu muhimu pekee';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Usahihi wa haraka lakini wa chini';

  @override
  String get adminTrickplayNonBlocking => 'Isiyo ya Kuzuia';

  @override
  String get adminTrickplayBlocking => 'Kuzuia';

  @override
  String get adminTrickplayPriorityHigh => 'Juu';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Juu ya Kawaida';

  @override
  String get adminTrickplayPriorityNormal => 'Kawaida';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Chini ya Kawaida';

  @override
  String get adminTrickplayPriorityIdle => 'Bila kufanya kitu';

  @override
  String get adminTrickplayImageSettings => 'Mipangilio ya Picha';

  @override
  String get adminTrickplayInterval => 'Muda (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Ni mara ngapi kunasa fremu';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Upana wa pikseli uliotenganishwa kwa koma (k.m. 320)';

  @override
  String get adminTrickplayQuality => 'Ubora';

  @override
  String get adminTrickplayQScale => 'Kiwango cha ubora';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Thamani za chini = ubora bora, faili kubwa';

  @override
  String get adminTrickplayJpegQuality => 'Ubora wa JPEG';

  @override
  String get adminTrickplayProcessing => 'Inachakata';

  @override
  String get adminTasksEmpty => 'Hakuna kazi zilizoratibiwa kupatikana';

  @override
  String get adminTasksNoFilterMatch =>
      'Hakuna kazi zinazolingana na kichujio cha sasa';

  @override
  String get adminTaskCancelling => 'Inaghairi...';

  @override
  String get adminTaskRunning => 'Inakimbia...';

  @override
  String get adminTaskNeverRun => 'Usiwahi kukimbia';

  @override
  String get adminTaskStop => 'Simamisha';

  @override
  String get adminRunningTasks => 'Kazi Zinazoendelea';

  @override
  String get adminTaskRun => 'Kimbia';

  @override
  String get adminTaskDetailLastExecution => 'Utekelezaji wa Mwisho';

  @override
  String get adminTaskDetailStarted => 'Imeanza';

  @override
  String get adminTaskDetailEnded => 'Imeisha';

  @override
  String get adminTaskDetailDuration => 'Muda';

  @override
  String get adminTaskDetailErrorLabel => 'Hitilafu:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Kila siku saa $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Kila $day saa $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Wakati wa kuanza maombi';

  @override
  String get adminTaskTriggerTypeDaily => 'Kila siku';

  @override
  String get adminTaskTriggerTypeWeekly => 'Kila wiki';

  @override
  String get adminTaskTriggerTypeInterval => 'Kwa muda';

  @override
  String get adminTaskTriggerIntervalLabel => 'Muda';

  @override
  String get adminTaskTriggerEveryHour => 'Kila saa';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'saa $count',
      one: 'saa 1',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Muda';

  @override
  String get adminActivityJustNow => 'Sasa hivi';

  @override
  String get adminActivityLastHour => 'Saa iliyopita';

  @override
  String get adminActivityToday => 'Leo';

  @override
  String get adminActivityYesterday => 'Jana';

  @override
  String get adminActivityOlder => 'Mzee';

  @override
  String adminActivityDaysAgo(int days) {
    return 'siku $days zilizopita';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'saa $hours zilizopita';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'dk $minutes zilizopita';
  }

  @override
  String get adminActivityNow => 'sasa';

  @override
  String adminActivityMinutesShort(int minutes) {
    return 'dk $minutes';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return 'saa $hours';
  }

  @override
  String adminActivityDaysShort(int days) {
    return 'siku $days';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Sanidi utengenezaji wa picha za Trickplay kwa vijipicha vya onyesho la kutafuta.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Mlango wa HTTPS wa umma';

  @override
  String get adminNetworkingBaseUrl => 'URL ya msingi';

  @override
  String get adminNetworkingBaseUrlHint => 'k.m. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Mlango wa umma wa HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Hitaji HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Elekeza maombi yote ya mbali kwa HTTPS. Haina athari ikiwa seva haina cheti halali.';

  @override
  String get adminNetworkingCertPassword => 'Nenosiri la cheti';

  @override
  String get adminNetworkingEnableIpv4 => 'Washa IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Washa IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Mitandao ya LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Kichujio cha IP cha mbali';

  @override
  String get adminPlaybackVaapiDevice => 'Kifaa cha VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = moja kwa moja';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Njia ya joto ya kubadilisha msimbo';

  @override
  String get adminPlaybackSegmentDeletion => 'Ruhusu kufutwa kwa sehemu';

  @override
  String get adminPlaybackSegmentKeep => 'Weka sehemu (sekunde)';

  @override
  String get adminPlaybackThrottleBuffering => 'Kuakibisha kaba';

  @override
  String get adminPlaybackThrottleDelay =>
      'Ucheleweshaji wa kupunguza kasi (sekunde)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Ruhusu utoaji wa manukuu papo hapo';

  @override
  String get adminResumeMinPct => 'Asilimia ya chini ya wasifu';

  @override
  String get adminResumeMinPctSubtitle =>
      'Ni lazima maudhui yachezwe kupita asilimia hii ili kuokoa maendeleo';

  @override
  String get adminResumeMaxPct => 'Asilimia ya juu zaidi ya wasifu';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Maudhui yanazingatiwa kuchezwa kikamilifu baada ya asilimia hii';

  @override
  String get adminResumeMinDuration => 'Muda wa chini wa kuendelea (sekunde)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Vipengee vifupi kuliko hivi havitumiki tena';

  @override
  String get adminTrickplayScanBehavior => 'Skena tabia';

  @override
  String get adminTrickplayProcessPriority => 'Kipaumbele cha mchakato';

  @override
  String get adminTrickplayTileWidth => 'Upana wa tile';

  @override
  String get adminTrickplayTileHeight => 'Urefu wa tile';

  @override
  String get adminTrickplayProcessThreads => 'Mchakato wa nyuzi';

  @override
  String get adminTrickplayWidthResolutions => 'Maamuzi ya upana';

  @override
  String get adminMetadataDefault => 'Chaguomsingi';

  @override
  String get adminMetadataContentTypeUpdated => 'Aina ya maudhui imesasishwa';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Imeshindwa kusasisha aina ya maudhui: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Kiwango cha chini cha majibu (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Washa maonyo ya majibu ya polepole';

  @override
  String get adminGeneralQuickConnect => 'Washa Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Seva';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Njia';

  @override
  String get adminGeneralSectionPerformance => 'Utendaji';

  @override
  String get adminGeneralCachePath => 'Njia ya akiba';

  @override
  String get adminGeneralMetadataPath => 'Njia ya metadata';

  @override
  String get adminGeneralServerName => 'Jina la seva';

  @override
  String get adminGeneralDisplayLanguage => 'Lugha inayopendelewa ya kuonyesha';

  @override
  String get adminSettingsLoadFailed => 'Imeshindwa kupakia mipangilio';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Imeshindwa kusasisha ulinganishaji: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Kikomo cha muda: $duration';
  }

  @override
  String get folders => 'Folda';

  @override
  String get libraries => 'Maktaba';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay imezimwa';

  @override
  String get syncPlayDisabledMessage =>
      'Washa SyncPlay katika Mipangilio ili kutumia uchezaji uliosawazishwa.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Seva haitumiki';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay inahitaji seva ya Jellyfin. Seva ya sasa haiauni.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Kikundi';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay kikundi';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'washiriki #',
      one: 'mshiriki #',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Puuza kusubiri';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Usisimamishe kikundi wakati kifaa hiki kinaakibishwa';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Endelea ndani ya nchi bila kusubiri wanachama wa polepole';

  @override
  String get syncPlayRepeat => 'Rudia';

  @override
  String get syncPlayRepeatSubtitle => 'Rudia kipengee kimoja au foleni nzima';

  @override
  String get syncPlayRepeatOne => 'Moja';

  @override
  String get syncPlayShuffleSubtitle =>
      'Cheza foleni kwa mpangilio au bila mpangilio';

  @override
  String get syncPlayShuffleModeShuffled => 'Imechanganyikiwa';

  @override
  String get syncPlayShuffleModeSorted => 'Imepangwa';

  @override
  String get syncPlayParticipantYou => 'Wewe';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'hakuna kilicho kwenye foleni bado';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Wengine wanaweza kujiunga kutoka skrini yao ya SyncPlay wakati kikundi hiki bado kipo.';

  @override
  String get syncPlaySyncCurrentQueue => 'Sawazisha foleni ya kucheza ya sasa';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Badilisha foleni ya kikundi na kile kinachocheza ndani ya nchi';

  @override
  String get syncPlayLeaveGroup => 'Ondoka kwenye kikundi';

  @override
  String get syncPlayGroupQueue => 'Foleni ya kikundi';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Kipengee $index';
  }

  @override
  String get syncPlayPlayNow => 'Cheza sasa';

  @override
  String get syncPlayCreateNewGroup => 'Unda kikundi kipya';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Tazama pamoja na kila mtu anayejiunga';

  @override
  String get syncPlayGroupName => 'Jina la kikundi';

  @override
  String get syncPlayDefaultGroupName => 'Kikundi changu cha SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Unda kikundi';

  @override
  String get syncPlayAvailableGroups => 'Vikundi vinavyopatikana';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Vikundi vinavyopatikana · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Hakuna vikundi vinavyopatikana';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Vikundi vinavyoundwa na watu wengine kwenye seva hii vitaonekana hapa.';

  @override
  String get syncPlayJoinGroupQuestion =>
      'Je, ungependa kujiunga na kikundi cha SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Kujiunga na kikundi cha SyncPlay kunaweza kuchukua nafasi ya foleni yako ya uchezaji ya sasa. Ungependa kuendelea?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Kujiunga na kikundi kunaweza kubadilisha foleni yako ya kucheza ya sasa.';

  @override
  String get syncPlayJoin => 'Jiunge';

  @override
  String get syncPlayStateIdle => 'Bila kufanya kitu';

  @override
  String get syncPlayStateWaiting => 'Kusubiri';

  @override
  String get syncPlayStatePaused => 'Imesitishwa';

  @override
  String get syncPlayStatePlaying => 'Inacheza';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName amejiunga na kikundi cha SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName ameondoka kwenye kikundi cha SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Ufikiaji wa SyncPlay umekataliwa';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Huna ufikiaji wa kipengee kimoja au zaidi katika kikundi hiki cha SyncPlay. Uliza mmiliki wa kikundi athibitishe ruhusa za maktaba au achague foleni tofauti.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Inasawazisha uchezaji na $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Utafutaji wa sauti haupatikani.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Kucheza kwa Moja kwa Moja kwa Dolby Vision Imeshindwa';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Uchezaji wa moja kwa moja umeshindwa kuanza kwa mtiririko huu wa Dolby Vision. Ungependa kujaribu tena kutumia msimbo wa kusambaza seva?';

  @override
  String get retryWithTranscode => 'Jaribu tena kwa kutumia msimbo';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Haitumiki';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Kifaa hiki hakiwezi kusimbua maudhui ya Dolby Vision moja kwa moja. Tumia njia mbadala ya HDR10 au uombe upitishaji wa msimbo wa seva.';

  @override
  String get rememberMyChoice => 'Kumbuka chaguo langu';

  @override
  String get playHdr10Fallback => 'Cheza njia mbadala ya HDR10';

  @override
  String get requestTranscode => 'Omba transcode';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'safu # zimegunduliwa',
      one: 'safu # imegunduliwa',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Tazama Yote';

  @override
  String get noItems => 'Hakuna vitu';

  @override
  String get switchUser => 'Badilisha Mtumiaji';

  @override
  String get remoteControl => 'Udhibiti wa Kijijini';

  @override
  String get mediaBarLoading => 'Inapakia upau wa midia...';

  @override
  String get mediaBarError => 'Upau wa midia imeshindwa kupakia';

  @override
  String get offlineServerUnavailable =>
      'Imeunganishwa kwenye mtandao, lakini seva ya sasa haipatikani.';

  @override
  String get offlineNoInternet =>
      'Hauko mtandaoni. Maudhui yaliyopakuliwa pekee yanapatikana.';

  @override
  String get offlineFileNotAvailable => 'Faili haipatikani';

  @override
  String get offlineSwitchServer => 'Badilisha Seva';

  @override
  String get offlineSavedMedia => 'Media Iliyohifadhiwa';

  @override
  String get offlineBannerTitle => 'Uko nje ya mtandao';

  @override
  String get offlineBannerSubtitle => 'Inaonyesha vipakuliwa vyako';

  @override
  String get serverUnreachableBannerTitle => 'Haiwezi kufikia seva yako';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Inacheza kutoka kwa vipakuliwa hadi itakaporejea';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Uchezaji wa Mbali';

  @override
  String castControlFailed(String error) {
    return 'Udhibiti wa utumaji umeshindwa: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Vidhibiti vya $kind';
  }

  @override
  String get castDeviceVolume => 'Kiasi cha Kifaa';

  @override
  String get castVolumeUnavailable => 'Haipatikani';

  @override
  String castStopKind(String kind) {
    return 'Simamisha $kind';
  }

  @override
  String get audioLabel => 'Sauti';

  @override
  String get subtitlesLabel => 'Manukuu';

  @override
  String get pinConfirmTitle => 'Thibitisha PIN';

  @override
  String get pinSetTitle => 'Weka PIN';

  @override
  String get pinEnterTitle => 'Weka PIN';

  @override
  String get pinReenterToConfirm => 'Weka tena PIN yako ili kuthibitisha';

  @override
  String pinEnterNDigit(int length) {
    return 'Weka PIN ya tarakimu $length';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Weka PIN yako ya tarakimu $length';
  }

  @override
  String get kidsMode => 'Hali ya Watoto';

  @override
  String get kidsModeSubtitle =>
      'Rahisisha programu na ufunge njia ya kutoka kwa PIN';

  @override
  String get kidsModeExit => 'Toka kwenye Hali ya Watoto';

  @override
  String get kidsModeExitSubtitle =>
      'Weka PIN yako ili kurejesha programu kamili';

  @override
  String get kidsModeNoPin =>
      'Hakuna PIN ya Hali ya Watoto kwenye kifaa hiki, kwa hiyo Hali ya Watoto inabaki imewashwa. Kufuta data ya programu kutaizima.';

  @override
  String get kidsShowsTitle => 'Mifululizo Yangu';

  @override
  String get kidsShowsSayIt => 'Sema';

  @override
  String get kidsShowsSpellIt => 'Endeleza';

  @override
  String get kidsShowsEmpty => 'Hakuna mifululizo hapa bado';

  @override
  String get kidsSpellPickLetter => 'Chagua herufi';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Hakuna kinachoitwa “$letters”';
  }

  @override
  String get kidsSpellTryAnother =>
      'Jaribu herufi nyingine, au chagua kimoja kati ya hivi';

  @override
  String get kidsMoviesTitle => 'Filamu Zangu';

  @override
  String get kidsMoviesEmpty => 'Hakuna filamu hapa bado';

  @override
  String get kidsGamesTitle => 'Michezo Yangu';

  @override
  String get kidsGamesEmpty => 'Hakuna michezo hapa bado';

  @override
  String kidsHomeGreeting(String name) {
    return 'Hujambo, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Mwombe $names';
  }

  @override
  String get kidsModeAskSubtitle => 'Huwatumia ujumbe wa kuzima Hali ya Watoto';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first au $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Inasubiri $names ajibu';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title amesema ndiyo';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title amesema si sasa';
  }

  @override
  String get kidsModeAskEnded =>
      'Hakuna aliyejibu. Unaweza kuomba tena baadaye.';

  @override
  String get kidsModeAskFailed => 'Ujumbe haukufika. Jaribu tena.';

  @override
  String kidsAskTitle(String name) {
    return '$name anataka kuondoka kwenye Hali ya Watoto';
  }

  @override
  String kidsAskBody(String name) {
    return 'Kuidhinisha kunazima Hali ya Watoto kwenye kifaa anachotumia $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Hali ya Watoto inazimwa kwa $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Hali ya Watoto inabaki imewashwa kwa $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title ameshajibu';
  }

  @override
  String get kidsAskGone => 'Ombi hili limeisha';

  @override
  String get kidsAskInKidsMode =>
      'Kifaa hiki kipo kwenye Hali ya Watoto, kwa hivyo mtu mzima anapaswa kujibu kwenye kifaa chake.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Weka PIN ya Hali ya Watoto ili uhamie kwa $name';
  }

  @override
  String get kidsPlayerWords => 'Maneno kwenye skrini';

  @override
  String get kidsPlayerAlmostDone => 'Karibu kuisha!';

  @override
  String get pinIncorrect => 'PIN si sahihi';

  @override
  String pinTryAgainIn(String wait) {
    return 'Majaribio mengi mno. Jaribu tena baada ya $wait.';
  }

  @override
  String get pinMismatch => 'PIN hazilingani';

  @override
  String get pinForgot => 'Je, umesahau PIN?';

  @override
  String get pinClear => 'Futa';

  @override
  String get pinBackspace => 'Futa nyuma';

  @override
  String get quickConnectAuthorized => 'Ombi la Quick Connect limeidhinishwa.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Msimbo wa Quick Connect ni batili au muda wake umeisha.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect haitumiki kwenye seva hii.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Imeshindwa kuidhinisha msimbo wa Quick Connect.';

  @override
  String get quickConnectDisabled => 'Quick Connect imezimwa kwenye seva hii.';

  @override
  String get quickConnectForbidden =>
      'Akaunti yako haiwezi kuidhinisha ombi hili la Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Msimbo wa Quick Connect haukupatikana. Jaribu nambari mpya ya kuthibitisha.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect imeshindwa: $message';
  }

  @override
  String get quickConnectEnterCode => 'Weka msimbo';

  @override
  String get quickConnectAuthorize => 'Kuidhinisha';

  @override
  String remoteCommandFailed(String error) {
    return 'Amri imeshindwa: $error';
  }

  @override
  String get remoteControlTitle => 'Udhibiti wa Kijijini';

  @override
  String get remoteFailedToLoadSessions => 'Imeshindwa kupakia vipindi';

  @override
  String get remoteNoSessions => 'Hakuna vipindi vinavyoweza kudhibitiwa';

  @override
  String get remoteStartPlayback => 'Anza kucheza kwenye kifaa kingine';

  @override
  String get unknownUser => 'Haijulikani';

  @override
  String get unknownItem => 'Haijulikani';

  @override
  String get remoteNothingPlaying => 'Hakuna kinachocheza kwenye kipindi hiki';

  @override
  String get castingStarted => 'Utumaji umeanza kwenye kifaa ulichochagua';

  @override
  String castingFailed(String error) {
    return 'Imeshindwa kuanza kutuma: $error';
  }

  @override
  String get noRemoteDevices =>
      'Hakuna vifaa vya kucheza kwa mbali vinavyopatikana.';

  @override
  String get noRemoteDevicesIos =>
      'Hakuna vifaa vya kucheza kwa mbali vinavyopatikana.\n\nKwenye iOS, malengo ya AirPlay yanaweza yasipatikane kwenye kiigaji.';

  @override
  String get trackActionPlayNext => 'Cheza Inayofuata';

  @override
  String get trackActionViewDetails => 'Tazama Maelezo';

  @override
  String get trackActionAddToQueue => 'Ongeza kwenye Foleni';

  @override
  String get trackActionAddToPlaylist => 'Ongeza kwenye Orodha ya kucheza';

  @override
  String get trackActionCancelDownload => 'Ghairi Upakuaji';

  @override
  String get trackActionDeleteFromPlaylist => 'Futa kwenye Orodha ya kucheza';

  @override
  String get trackActionMoveUp => 'Sogeza Juu';

  @override
  String get trackActionMoveDown => 'Sogeza Chini';

  @override
  String get trackActionRemoveFromFavorites => 'Ondoa kutoka kwa Vipendwa';

  @override
  String get trackActionAddToFavorites => 'Ongeza kwa Vipendwa';

  @override
  String get trackActionGoToAlbum => 'Nenda kwa Albamu';

  @override
  String get trackActionGoToArtist => 'Nenda kwa Msanii';

  @override
  String trackActionDownloading(String name) {
    return 'Inapakua $name...';
  }

  @override
  String get trackActionDeletedFile => 'Faili iliyopakuliwa imefutwa';

  @override
  String get trackActionDeleteFileFailed =>
      'Haikuweza kufuta faili iliyopakuliwa';

  @override
  String get shuffleBy => 'Changanya Kwa';

  @override
  String get shuffleLibrary => 'Maktaba';

  @override
  String get shuffleGenre => 'Aina';

  @override
  String get posterDisplayTitle => 'Onyesho';

  @override
  String get posterImageType => 'Aina ya Picha';

  @override
  String get imageTypePoster => 'Bango';

  @override
  String get imageTypeThumbnail => 'Kijipicha';

  @override
  String get imageTypeBanner => 'Bango';

  @override
  String get playlistAddFailed =>
      'Imeshindwa kuongeza kwenye orodha ya kucheza';

  @override
  String get playlistCreateFailed => 'Imeshindwa kuunda orodha ya kucheza';

  @override
  String get playlistNew => 'Orodha Mpya ya Kucheza';

  @override
  String get playlistCreate => 'Unda';

  @override
  String get playlistCreateNew => 'Unda Orodha Mpya ya Kucheza';

  @override
  String get playlistNoneFound => 'Hakuna orodha za kucheza zilizopatikana';

  @override
  String get addToPlaylist => 'Ongeza kwenye Orodha ya kucheza';

  @override
  String get removeFromPlaylist => 'Ondoa kwenye Orodha ya Kucheza';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Ondoa $item kwenye $playlist?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Imeshindwa kuondoa kwenye orodha ya kucheza';

  @override
  String get lyricsNotAvailable => 'Hakuna maneno yanayopatikana';

  @override
  String get upNext => 'Juu Inayofuata';

  @override
  String get playNext => 'Cheza Inayofuata';

  @override
  String get stillWatchingContent =>
      'Uchezaji umesitishwa. Je, bado unatazama?';

  @override
  String get stillWatchingStop => 'Simamisha';

  @override
  String get stillWatchingContinue => 'Endelea';

  @override
  String skipSegment(String segment) {
    return 'Ruka $segment';
  }

  @override
  String get liveTv => 'TV ya moja kwa moja';

  @override
  String get continueWatchingAndNextUp => 'Endelea Kutazama & Inayofuata';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Inapakua $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Inapakua $fileName';
  }

  @override
  String get nextEpisode => 'Kipindi Kinachofuata';

  @override
  String get moreFromThisSeason => 'Zaidi Kutoka Msimu Huu';

  @override
  String get playerTooltipPlaybackSpeed => 'Kasi ya uchezaji';

  @override
  String get playerTooltipCastControls => 'Vidhibiti vya kutuma';

  @override
  String get playerTooltipPlaybackQuality => 'Kasi ya biti';

  @override
  String get playerTooltipEnterFullscreen => 'Ingiza skrini nzima';

  @override
  String get playerTooltipExitFullscreen => 'Ondoka kwenye skrini nzima';

  @override
  String get playerTooltipFloatOnTop => 'Kuelea juu';

  @override
  String get playerTooltipExitFloatOnTop => 'Lemaza kuelea juu';

  @override
  String get playerTooltipPictureInPicture => 'Picha ndani ya picha';

  @override
  String get playerTooltipExitPictureInPicture =>
      'Toka kwenye picha ndani ya picha';

  @override
  String get playerPlayingInPictureInPicture =>
      'Inacheza kwenye picha ndani ya picha';

  @override
  String get playerTooltipLockLandscape => 'Funga mandhari';

  @override
  String get playerTooltipUnlockOrientation => 'Ruhusu mzunguko';

  @override
  String get playerTooltipPrevious => 'Iliyotangulia';

  @override
  String get playerTooltipSeekBack => 'Tafuta nyuma';

  @override
  String get playerTooltipSeekForward => 'Tafuta mbele';

  @override
  String get playerTooltipMinimize => 'Punguza kichezaji';

  @override
  String get miniPlayerOpenPlayer => 'Fungua kichezaji';

  @override
  String get contextMenuMarkWatched => 'Weka alama kama Imetazamwa';

  @override
  String get contextMenuMarkUnwatched => 'Weka alama kuwa haijatazamwa';

  @override
  String get contextMenuAddToFavorites => 'Ongeza kwa Vipendwa';

  @override
  String get contextMenuRemoveFromFavorites => 'Ondoa kutoka kwa Vipendwa';

  @override
  String get contextMenuGoToSeason => 'Nenda kwenye Msimu';

  @override
  String get contextMenuGoToSeries => 'Nenda kwenye Series';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Ficha kutoka Endelea Kutazama';

  @override
  String get contextMenuHideFromNextUp => 'Ficha kutoka Inayofuata';

  @override
  String get contextMenuAddToCollection => 'Ongeza kwenye Mkusanyo';

  @override
  String get contextMenuRemoveFromCollection => 'Ondoa kwenye Mkusanyiko';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Ondoa $item kwenye $collection? Kipengee hiki kinabaki kwenye maktaba yako.';
  }

  @override
  String get removeFromCollectionFailed =>
      'Imeshindwa kuondoa kwenye mkusanyiko';

  @override
  String get settingsAdministrationSubtitle =>
      'Fikia paneli ya usimamizi wa seva';

  @override
  String get settingsDynamicContent => 'Maudhui Yanayobadilika';

  @override
  String get settingsDynamicContentSubtitle =>
      'Upau wa Midia na viwekeleo vya kuona';

  @override
  String get settingsAboutSubtitle =>
      'Toleo la programu, maelezo ya kisheria na mikopo';

  @override
  String get settingsSortServersBy => 'Panga Seva Kwa';

  @override
  String get settingsLastUsed => 'Iliyotumika Mwisho';

  @override
  String get settingsAlphabetical => 'Kialfabeti';

  @override
  String get settingsAllowSelfSignedCerts => 'Ruhusu vyeti vilivyojitia saini';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Amini seva zinazotumia vyeti vya TLS vilivyojitia saini au vya CA binafsi. Washa kwa seva unazodhibiti pekee. Hii huzima uthibitishaji wa vyeti kwa miunganisho yote.';

  @override
  String get untrustedServerCertificate =>
      'Cheti cha seva hii hakiaminiki. Ikiwa ni seva yako mwenyewe na inatumia cheti kilichosainiwa chenyewe au cha faragha, unaweza kukiruhusu hapa.';

  @override
  String get clientCertTitle => 'Cheti cha Mteja';

  @override
  String clientCertHost(String host) {
    return 'Cheti cha $host';
  }

  @override
  String get clientCertChooseFile => 'Chagua faili';

  @override
  String get clientCertPassword => 'Nenosiri la cheti';

  @override
  String get clientCertStartUpload => 'Tuma kutoka simuni';

  @override
  String get clientCertUploadHint =>
      'Changanua msimbo huu kwa simu yako, au fungua anwani kwenye kivinjari chake, kisha chagua faili na uweke nenosiri lake.';

  @override
  String get clientCertStopUpload => 'Acha kusubiri';

  @override
  String get clientCertNoFileData => 'Imeshindwa kusoma faili. Jaribu tena.';

  @override
  String get clientCertPickFailed => 'Imeshindwa kufungua kichagua faili.';

  @override
  String get clientCertUploadFailed =>
      'Imeshindwa kuanzisha ukurasa wa kupakia. Jaribu tena.';

  @override
  String get clientCertNoSecureStorage =>
      'Kifaa hiki hakina hifadhi salama, kwa hivyo cheti hakiwezi kuhifadhiwa. Kwenye Linux, sakinisha libsecret kisha ujaribu tena.';

  @override
  String get clientCertDecodeFailed =>
      'Imeshindwa kusoma faili hilo kama cheti. Hakikisha ni .p12 au .pfx.';

  @override
  String get clientCertWrongPassword => 'Nenosiri hilo halifungui cheti hiki.';

  @override
  String get clientCertRequired =>
      'Seva hii inahitaji cheti cha mteja (mTLS). Ongeza kimoja kwa anwani hii ili kuendelea.';

  @override
  String clientCertExpired(String date) {
    return 'Cheti cha seva hii kimeisha muda wake tarehe $date. Kibadilishe ili kuendelea.';
  }

  @override
  String get clientCertAddButton => 'Ongeza Cheti cha Mteja';

  @override
  String get settingsClientCertificates => 'Vyeti vya Mteja';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Vyeti ambavyo programu hii huwasilisha kwa seva zinazovihitaji (mTLS)';

  @override
  String get clientCertSubject => 'Mmiliki';

  @override
  String clientCertExpires(String date) {
    return 'Kinaisha muda $date';
  }

  @override
  String get clientCertReplace => 'Badilisha';

  @override
  String get clientCertAdd => 'Ongeza Cheti';

  @override
  String get clientCertAddHostPrompt =>
      'Ni anwani ipi ya seva inayohitaji cheti?';

  @override
  String get itemBlockedByParentalControls => 'Hii haipatikani';

  @override
  String get blockedRatingsCeilingHint =>
      'Kuzuia ukadiriaji pia kunazuia ukadiriaji wote mkali zaidi ya huo.';

  @override
  String get blockedRatingsUnrankedSection => 'Huzuia ukadiriaji huo pekee';

  @override
  String get settingsHomePage => 'Ukurasa wa Nyumbani';

  @override
  String get settingsTwentyFourHourClock => 'Saa ya Saa 24';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Tumia uumbizaji wa muda wa saa 24 popote saa inapoonyeshwa';

  @override
  String get settingsDateFormat => 'Muundo wa Tarehe';

  @override
  String get settingsDateFormatDescription =>
      'Chagua kati ya mwezi-siku, siku-mwezi, au chaguo-msingi la eneo kwa kalenda na tarehe za kutolewa';

  @override
  String get dateFormatSystem => 'Chaguo-msingi la Eneo';

  @override
  String get dateFormatMonthDay => 'Mwezi / Siku (Nov 10)';

  @override
  String get dateFormatDayMonth => 'Siku / Mwezi (10 Nov)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Onyesha kitufe cha kuchanganya kwenye upau wa kusogeza';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Onyesha kitufe cha aina kwenye upau wa kusogeza';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Onyesha kitufe cha vipendwa kwenye upau wa kusogeza';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Onyesha kitufe cha TV ya Moja kwa Moja kwenye upau wa uelekezaji wakati seva ina maktaba ya TV ya Moja kwa Moja';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Onyesha kitufe cha maktaba kwenye upau wa kusogeza';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Onyesha kitufe cha Seerr kwenye upau wa urambazaji';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Onyesha lebo za maandishi kwenye upau wa juu wa urambazaji kila wakati';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Geuza mwonekano wa ukurasa wa nyumbani kwa kila maktaba. Anzisha tena Moonfin ili mabadiliko yaanze kutumika.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Upau wa Midia na Uhakiki wa Karibu Nawe';

  @override
  String get settingsVisualOverlays => 'Viwekeleo vya Kuonekana';

  @override
  String get settingsSeasonalSurprise => 'Mshangao wa Msimu';

  @override
  String get useNativeEmulator => 'Uigaji wa Asili';

  @override
  String get useNativeEmulatorSubtitle =>
      'Cheza michezo kwa viini asili badala ya kichezaji cha wavuti cha EmulatorJS';

  @override
  String get emulatorCores => 'Viini vya Kiigaji';

  @override
  String get emulatorCoresSubtitle =>
      'Pakua mifumo ili ucheze michezo moja kwa moja kwenye kifaa';

  @override
  String get emulatorCoresDescription =>
      'Chagua mifumo ya kusakinisha. Viini vinatolewa na mradi wa libretro na hufanya michezo ichezwe moja kwa moja kwenye kifaa badala ya ndani ya kivinjari.';

  @override
  String get emulatorCoreDownloading => 'Inapakua';

  @override
  String get emulatorCoreUnavailable => 'Haipatikani kwa kifaa hiki';

  @override
  String get emulatorCoreDownloadFailed =>
      'Imeshindwa kupakua kiini. Angalia muunganisho wako kisha ujaribu tena.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Weka upya mipangilio ya $system kwenye chaguo-msingi';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Mipangilio imewekwa upya kwenye chaguo-msingi.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Imeshindwa kuweka upya mipangilio. Angalia muunganisho wako kisha ujaribu tena.';

  @override
  String get downloadedGames => 'Michezo Iliyopakuliwa';

  @override
  String get downloadedGamesSubtitle =>
      'Toa nafasi inayotumiwa na faili za michezo';

  @override
  String get downloadedGamesDescription =>
      'Michezo hunakiliwa kwenye kifaa hiki kabla ya kuchezwa. Ondoa uliyomaliza ili kutoa nafasi. Hifadhi za michezo zinatunzwa kwenye seva na hazifutwi.';

  @override
  String get downloadedGamesEmpty =>
      'Hakuna michezo iliyopakuliwa kwenye kifaa hiki bado.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return 'Michezo $count, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Ondoa Yote';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Ondoa $title kwenye kifaa hiki? Mchezo huu utapakuliwa tena mara ijayo utakapoucheza.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Ondoa michezo yote iliyopakuliwa kwenye kifaa hiki? Itapakuliwa tena mara ijayo utakapoicheza.';

  @override
  String get settingsHigh => 'Juu';

  @override
  String get settingsLow => 'Chini';

  @override
  String get settingsCustomPath => 'Njia Maalum';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Ingiza njia ya folda ya kupakua';

  @override
  String get settingsConcurrentDownloads => 'Vipakuliwa kwa Pamoja';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Idadi ya juu zaidi ya vipengee vya kupakua mara moja.';

  @override
  String get settingsAppInfo => 'MAELEZO YA APP';

  @override
  String get settingsReportAnIssue => 'Ripoti Tatizo';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Fungua tracker ya suala kwenye GitHub';

  @override
  String get settingsJoinDiscord => 'Jiunge na Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Piga gumzo na jumuiya';

  @override
  String get settingsJoinTheDiscord => 'Jiunge na Discord';

  @override
  String get settingsSupportMoonfin => 'Msaada Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Mchangie msanidi kahawa';

  @override
  String get settingsLegal => 'KISHERIA';

  @override
  String get settingsLicenses => 'Leseni';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Notisi za leseni ya chanzo huria';

  @override
  String get settingsPrivacyPolicy => 'Sera ya Faragha';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Jinsi Moonfin hushughulikia data yako';

  @override
  String get settingsCheckForUpdates => 'Angalia Usasisho';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Angalia toleo jipya zaidi la Moonfin';

  @override
  String get settingsBoth => 'Zote mbili';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Changanya Kichujio cha Aina ya Maudhui';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Nyimbo za sauti, kuchakata na chaguzi za upitishaji';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Uchezaji na mpangilio wa kiotomatiki';

  @override
  String get settingsSyncplaySubtitle =>
      'Mantiki ya ulandanishi kwa vikao vya kikundi';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Ungependa Kuruka Utambulisho na Outros?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Sehemu za $segment';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Hesabu ya Kurudi Nyuma ya Sehemu ya Maudhui';

  @override
  String get settingsProgressBar => 'Upau wa Maendeleo';

  @override
  String get settingsTimer => 'Kipima Muda';

  @override
  String get settingsNone => 'Hakuna';

  @override
  String get settingsSkipButtonAutoHide =>
      'Ficha Kitufe cha Kuruka Kiotomatiki';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Ondoa kiotomatiki kitufe cha ruka utangulizi na mwisho baada ya sekunde chache.';

  @override
  String get settingsPromptUser => 'Mtumiaji wa haraka';

  @override
  String get settingsSkip => 'Ruka';

  @override
  String get settingsDoNothing => 'Usifanye Chochote';

  @override
  String get settingsMaxBitrateDescription =>
      'Zuia kasi ya utiririshaji. Maudhui yaliyo juu ya kiwango hiki yatabadilishwa ili yatoshee.';

  @override
  String get settingsMaxResolutionDescription =>
      'Weka kiwango cha juu cha azimio ambacho mchezaji ataomba. Maudhui ya ubora wa juu yatapitishwa chini.';

  @override
  String get settingsPlayerZoomDescription =>
      'Jinsi video inapaswa kuongezwa ili kutoshea skrini.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Injini ya Uchezaji (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Chagua injini chaguo-msingi ya kucheza kwenye vifaa vya Android TV. Mabadiliko yatatumika kwa kipindi kijacho cha kucheza tena.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (inapendekezwa)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (urithi)';

  @override
  String get settingsRedetectDisplay => 'Tambua upya skrini';

  @override
  String get settingsRedetectDisplayDescription =>
      'Iulize TV tena ni maumbizo gani ya HDR inayoauni. Tumia chaguo hili ikiwa maudhui ya Dolby Vision au HDR10 yanageuzwa umbizo baada ya TV au kipokezi kuwashwa kwa kuchelewa.';

  @override
  String get settingsDisplayIsSdr => 'TV yangu haina HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Acha kutangaza usaidizi wa HDR kwa skrini hii. Tumia chaguo hili tu ikiwa utambuzi unaendelea kuripoti HDR ambayo TV yako haiwezi kuionyesha.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Skrini imetambuliwa upya: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected =>
      'Hakuna maumbizo ya HDR yaliyotambuliwa';

  @override
  String get settingsDisplayMarkedSdr => 'Skrini imehifadhiwa kama SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Njia mbadala';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Tabia ya mada za Dolby Vision kwenye vifaa visivyo na usimbaji wa Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Uliza kila wakati';

  @override
  String get settingsPreferHdr10Fallback => 'Pendelea njia mbadala ya HDR10';

  @override
  String get settingsPreferServerTranscode =>
      'Pendelea msimbo wa kupitisha seva';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Wasifu 7 Uchezaji wa Moja kwa Moja';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Hudhibiti ikiwa mitiririko ya safu 7 ya uboreshaji wa wasifu wa Dolby Vision inapaswa kuelekeza kucheza.';

  @override
  String get settingsAutoAftkrtEnabled => 'Otomatiki';

  @override
  String get settingsEnabledOnThisDevice => 'Imewashwa';

  @override
  String get settingsDisabledPreferTranscode => 'Imezimwa';

  @override
  String get settingsResumeRewindDescription =>
      'Unaporejesha uchezaji (kutoka Endelea Kutazama au ukurasa wa kipengee cha maudhui), ni sekunde ngapi zinapaswa kurejeshwa?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Unapoanza kucheza tena baada ya kubofya kitufe cha kusitisha, ni sekunde ngapi zinapaswa kurejeshwa?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Sekunde ngapi za kuruka nyuma baada ya kubonyeza kitufe cha kurejesha nyuma.';

  @override
  String get settingsOneSecond => 'Sekunde 1';

  @override
  String get settingsThreeSeconds => '3 sekunde';

  @override
  String get settingsFortyFiveSeconds => 'Sekunde 45';

  @override
  String get settingsSixtySeconds => 'Sekunde 60';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Sekunde ngapi za kuruka mbele baada ya kubonyeza kitufe cha kusonga mbele kwa haraka.';

  @override
  String get settingsHideControlsAfter => 'Ficha Vidhibiti Baada ya';

  @override
  String get settingsHideControlsAfterDescription =>
      'Muda ambao vidhibiti vya kichezaji hubaki kwenye skrini baada ya kubonyeza kitufe, kugusa au kusogeza kipanya mara ya mwisho.';

  @override
  String get settingsHdrControlsDimming => 'Fifisha Vidhibiti katika HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Rangi nyeupe huonekana angavu zaidi karibu na video ya HDR, kwa hivyo vidhibiti vya kichezaji hufifia kwa kiasi hiki video inapochezwa.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 hadi avkodare ya nje';

  @override
  String get settingsCinemaMode => 'Njia ya Sinema';

  @override
  String get settingsCinemaModeSubtitle =>
      'Cheza vionjo/vionjo kabla ya kipengele kikuu';

  @override
  String get settingsCinemaModeEpisodes => 'Hali ya Sinema kwa vipindi';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Cheza pia video za utangulizi kabla ya vipindi vya TV';

  @override
  String get settingsNextUpDisplayDescription =>
      'Iliyopanuliwa inaonyesha kadi kamili iliyo na mchoro wa kipindi na maelezo. Ndogo inaonyesha kuwekelea kwa kuhesabu kurudi nyuma. Imezimwa huficha kidokezo kabisa.';

  @override
  String get settingsShort => 'Mfupi';

  @override
  String get settingsLong => 'Muda mrefu';

  @override
  String get settingsVeryLong => 'Mrefu Sana';

  @override
  String get settingsVideoStartDelay => 'Kuchelewa Kuanza kwa Video';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'TV ya moja kwa moja';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Washa uchezaji wa moja kwa moja kwa Live TV';

  @override
  String get settingsOpenGroups => 'Fungua Vikundi';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Unda, jiunge au udhibiti vikundi vya SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Imewashwa';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Washa vipengele vya kutazama kikundi';

  @override
  String get settingsSyncplayButton => 'Kitufe cha SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Onyesha kitufe cha SyncPlay kwenye upau wa kusogeza';

  @override
  String get settingsSyncplayAdvancedCorrection =>
      'Urekebishaji wa hali ya juu';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Washa mantiki ya usawazishaji iliyoboreshwa';

  @override
  String get settingsSyncplaySyncCorrection => 'Usahihishaji wa Usawazishaji';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Rekebisha uchezaji kiotomatiki ili uendelee kusawazisha';

  @override
  String get settingsSyncplaySpeedToSync => 'Kasi ya Kusawazisha';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Tumia marekebisho ya kasi ya uchezaji kusawazisha';

  @override
  String get settingsSyncplaySkipToSync => 'Ruka hadi Usawazishaji';

  @override
  String get settingsSyncplaySkipToSyncSubtitle => 'Tumia kutafuta kusawazisha';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Kiwango cha Chini cha Kuchelewa kwa Kasi';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Ucheleweshaji wa Kasi ya Juu';

  @override
  String get settingsSyncplaySpeedDuration => 'Muda wa Kasi';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Kiwango cha Chini cha Kuchelewa Kuruka';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Upungufu wa Ziada';

  @override
  String get onNow => 'Ipo Sasa';

  @override
  String get collections => 'Mikusanyiko';

  @override
  String get lastPlayed => 'Iliyochezwa Mwisho';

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
    return 'Zilizotolewa Hivi Karibuni katika $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Cheza Kipindi Kinachofuata Kiotomatiki';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Cheza kipindi kinachofuata kiotomatiki kinapopatikana.';

  @override
  String get skipSilenceTitle => 'Ruka ukimya';

  @override
  String get skipSilenceSubtitle =>
      'Ruka kiotomatiki sehemu za sauti zenye ukimya inapotumika na mtiririko.';

  @override
  String get allowExternalAudioEffectsTitle => 'Ruhusu athari za sauti za nje';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Ruhusu programu za kisawazishi na athari (k.m. Wavelet) zijiunganishe na vipindi vya uchezaji vya Media3.';

  @override
  String get disableTunnelingTitle => 'Zima tunneling';

  @override
  String get disableTunnelingSubtitle =>
      'Lazimisha uchezaji usio wa tunneling. Ni muhimu kwenye vifaa vyenye mikatizo ya sauti/video ya tunneling.';

  @override
  String get enableTunnelingTitle => 'Washa tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'Ya kina. Huelekeza sauti na video kupitia njia ya maunzi iliyounganishwa. Imezimwa kwa chaguo-msingi kwa sababu husababisha mikatizo ya sauti/video kwenye baadhi ya vifaa.';

  @override
  String get mapDolbyVisionP7Title => 'Unganisha Dolby Vision wasifu 7 na HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Cheza mitiririko ya Dolby Vision wasifu 7 kama HEVC inayooana na HDR10 kwenye vifaa visivyo vya DV.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Cheza Dolby Vision yenye HDR10+ kama HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Ondoa safu ya Dolby Vision kwenye video ambazo pia zina HDR10+. Washa chaguo hili ikiwa video hizo zinacheza zikiwa na sauti lakini skrini ni nyeusi.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Tumia mitindo ya manukuu iliyopachikwa';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Tumia rangi, fonti, na uwekaji vilivyopachikwa katika mkondo wa manukuu. Zima ili kutumia mapendeleo yako ya mtindo wa manukuu badala yake.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Tumia saizi za fonti za manukuu zilizopachikwa';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Tumia vidokezo vya saizi ya fonti vilivyopachikwa katika mkondo wa manukuu. Zima ili kutumia saizi ya manukuu kutoka kwa mapendeleo yako ya mtindo.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Onyesha Maelezo ya Maudhui';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Onyesha maelezo ya kipengee kilichochaguliwa juu ya kurasa za Maktaba.';

  @override
  String get libraryCardTitles => 'Vichwa Chini ya Mabango';

  @override
  String get libraryCardTitlesDescription =>
      'Onyesha kichwa na maelezo ya kila kipengee chini ya picha yake kwenye gridi za maktaba.';

  @override
  String get useDetailedSubHeadings => 'Tumia Vichwa Vidogo vya Kina';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Onyesha safu ndogo ya kina au ya kawaida kwenye kurasa za Maktaba.';

  @override
  String get savedThemesDeleteDialogTitle => 'Futa mandhari iliyohifadhiwa?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Ondoa \"$themeName\" kutoka kwa akiba ya kifaa hiki?';
  }

  @override
  String get themeStore => 'Duka la Mandhari';

  @override
  String get themeStoreSubtitle => 'Vinjari na uhifadhi mandhari za jamii';

  @override
  String get themeStoreDescription =>
      'Hifadhi mandhari ili kuitumia kama mandhari zako nyingine zilizohifadhiwa.';

  @override
  String get themeStoreEmpty => 'Hakuna mandhari zinazopatikana kwa sasa.';

  @override
  String get themeStoreLoadFailed =>
      'Imeshindwa kupakia Duka la Mandhari. Angalia muunganisho wako na ujaribu tena.';

  @override
  String get themeStoreSave => 'Hifadhi';

  @override
  String get themeStoreSaveAndApply => 'Hifadhi na utumie';

  @override
  String get themeStoreSaved => 'Imehifadhiwa';

  @override
  String get themeStoreInvalidMessage => 'Mandhari hii haikuweza kupakiwa.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Imeshindwa kupakua mandhari hii. Kagua muunganisho wako na ujaribu tena.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" imehifadhiwa.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" imefutwa kutoka kwa kifaa hiki.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Imeshindwa kufuta \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Mandhari zilizohifadhiwa';

  @override
  String get savedThemesEmpty =>
      'Hakuna mandhari zilizohifadhiwa zilizopatikana kwa seva hii.';

  @override
  String get savedThemesListDescription =>
      'Mandhari kutoka kwenye seva yako na zile ulizohifadhi kutoka Duka la Mandhari. Ni mandhari za Duka la Mandhari pekee zinazoweza kufutwa hapa.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Inatumika sasa';
  }

  @override
  String get savedThemesDeleteTooltip => 'Futa mandhari iliyohifadhiwa';

  @override
  String get savedThemesManageSubtitle =>
      'Dhibiti mandhari za programu-jalizi zilizopakuliwa kwenye kifaa hiki';

  @override
  String get themePreview => 'Onyesho la Awali';

  @override
  String get themePreviewKeep => 'Weka';

  @override
  String get themePreviewRevert => 'Rejesha';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName ina mpangilio wake';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Tumia mpangilio wake kwenye kifaa hiki pia? Inabadilisha: $settings.';
  }

  @override
  String get themeLayoutUse => 'Tumia Mpangilio Wake';

  @override
  String get themeLayoutKeepMine => 'Baki na yangu';

  @override
  String get themeLayoutRestore => 'Rejesha mpangilio wangu uliopita';

  @override
  String get themeLayoutScreens => 'Mpangilio wa Ukurasa wa Maelezo';

  @override
  String get themeLayoutMediaBar => 'Mpangilio wa Upau wa Maudhui';

  @override
  String get themeScreenLayouts => 'Tumia Mpangilio wa Mandhari';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName hupanga upau wa maudhui kwa njia yake, badala ya hali iliyo hapo juu';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName hupanga ukurasa huu kwa njia yake, badala ya mtindo ulio hapo juu';
  }

  @override
  String get themeEditor => 'Kihariri cha Mandhari';

  @override
  String get themeEditorSubtitle =>
      'Fungua Kihariri cha Mandhari cha Moonfin kwenye kivinjari chako';

  @override
  String get homeScreen => 'Skrini ya Nyumbani';

  @override
  String get bottomBar => 'Upau wa Chini';

  @override
  String get homeRowsStyleClassic => 'Klasiki';

  @override
  String get homeRowsStyleModern => 'Kisasa';

  @override
  String get homeRowsStyleCarousel => 'Karuseli';

  @override
  String get homeRowsSection => 'Safu za Nyumbani';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Klasiki huhifadhi aina ya picha ya kila safu na kifuniko cha maelezo. Kisasa hutumia safu za wima hadi mandharinyuma.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Kadi za kisasa kwenye safu ya Maudhui Yangu';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Onyesha mabango yanayoweza kubinafsishwa ambayo hupanuka yanapoangaziwa. Zima ili kuonyesha picha ndogo ya mlalo kila wakati.';

  @override
  String get homeRowsAllRows => 'Safu zote';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Safu zilizowekwa kuwa Fuata safu zote hutumia mpangilio huu';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Picha ya kadi kwa safu zilizowekwa kuwa Fuata safu zote';

  @override
  String get homeRowTypeCarouselDescription =>
      'Paneli ya maelezo chini ya safu';

  @override
  String get homeRowTypeModernDescription =>
      'Mstari mfupi wa maelezo chini ya kadi';

  @override
  String get homeRowTypeClassicDescription =>
      'Chagua aina ya picha, maelezo juu ya Mwanzo';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Kadi hubaki na umbo lao, bila maelezo';

  @override
  String get homeRowFollowAllRows => 'Fuata safu zote';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '$type kwa sasa';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Fuata safu zote ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Maelezo yamewashwa';

  @override
  String get homeRowDetailsOff => 'Maelezo yamezimwa';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Onyesha maelezo ya kipengee kilicholengwa kwenye paneli chini ya safu';

  @override
  String get homeRowDetailsModernDescription =>
      'Onyesha ukadiriaji na muhtasari wa kipengee kilicholengwa chini ya kadi yake';

  @override
  String get homeRowDetailsClassicDescription =>
      'Onyesha maelezo ya kipengee kilicholengwa juu ya Mwanzo';

  @override
  String get homeRowImageTypeDescription => 'Picha ya kadi kwa safu hii';

  @override
  String get homeRowOptions => 'Chaguo';

  @override
  String get homeRowShowOnHome => 'Onyesha kwenye Mwanzo';

  @override
  String get homeRowMusicNote =>
      'Safu za muziki zinabaki na majalada ya mraba na hazionyeshi maelezo kamwe, kwa hivyo Carousel, Aina ya Picha na Maelezo havitolewi hapa.';

  @override
  String get homeRowMyMediaNote =>
      'Midia Yangu inabaki na vigae vyake vya maktaba na haionyeshi maelezo kamwe, kwa hivyo Carousel, Aina ya Picha na Maelezo havitolewi hapa.';

  @override
  String get homeRowMergedNextUpNote =>
      'Imeunganishwa na Endelea Kutazama, ambayo huamua mwonekano wa safu hii.';

  @override
  String get sortOrder => 'Utaratibu wa Kupanga';

  @override
  String get ascending => 'Kupanda';

  @override
  String get descending => 'Kushuka';

  @override
  String get displayFavoritesRows => 'Onyesha Safu za Vipendwa';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Onyesha Filamu Vipendwa, Mifululizo, na safu nyingine za vipendwa katika Sehemu za Nyumbani.';

  @override
  String get favoritesRowSorting => 'Upangaji wa Safu za Vipendwa';

  @override
  String get favoritesRowSortingDescription =>
      'Panga safu za Vipendwa kwa tarehe ya kuongezwa, tarehe ya kutolewa, kialfabeti, na zaidi.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Panga safu za Vipendwa kwa mpangilio wa kupanda au kushuka.';

  @override
  String get displayCollectionsRows => 'Onyesha Safu za Makusanyo';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Onyesha safu za Makusanyo katika Sehemu za Nyumbani.';

  @override
  String get collectionsRowSorting => 'Upangaji wa Safu za Makusanyo';

  @override
  String get collectionsRowSortingDescription =>
      'Panga safu za Makusanyo kwa tarehe ya kuongezwa, tarehe ya kutolewa, kialfabeti, na zaidi.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Panga safu za Mikusanyiko kwa mpangilio wa kupanda au kushuka.';

  @override
  String get collectionsRowShowEpisodes => 'Onyesha Vipindi Kimoja Kimoja';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Panua mifululizo ya TV ili kuonyesha kila kipindi kando.';

  @override
  String get displayGenresRows => 'Onyesha Safu za Aina';

  @override
  String get displayGenresRowsSubtitle =>
      'Onyesha safu za Aina katika Sehemu za Nyumbani.';

  @override
  String get genresRowSorting => 'Upangaji wa Safu za Aina';

  @override
  String get genresRowSortingDescription =>
      'Panga safu za Aina kwa tarehe ya kuongezwa, tarehe ya kutolewa, kialfabeti, na zaidi.';

  @override
  String get genresRowSortOrderDescription =>
      'Panga safu za Aina kwa mpangilio wa kupanda au kushuka.';

  @override
  String get genresRowItems => 'Vipengee vya Safu za Aina';

  @override
  String get genresRowItemsDescription =>
      'Onyesha Filamu, Mifululizo, au vyote viwili katika safu za Aina.';

  @override
  String get displayStudiosRows => 'Onyesha Safu ya Studio';

  @override
  String get displayStudiosRowsSubtitle =>
      'Onyesha safu ya Studio katika Sehemu za Mwanzo.';

  @override
  String get sinceYouWatched => 'Kwa Kuwa Ulitazama';

  @override
  String get sinceYouWatchedRowTitle => 'Kwa kuwa ulitazama';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Kwa kuwa ulitazama \"$title\"';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Safu ya Kwa Kuwa Ulitazama $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Onyesha Safu za Kwa Kuwa Ulitazama';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Onyesha na ubinafsishe safu za Kwa Kuwa Ulitazama katika Sehemu za Mwanzo.';

  @override
  String get sinceYouWatchedSource => 'Chanzo cha Mapendekezo';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Chagua chanzo cha mapendekezo (Moonfin Inapendekeza yenye algoriti maalum ya ndani, Seva Inapendekeza kutoka kwenye seva yako ya maudhui, au vipimo vya mfanano vya TMDb. Kumbuka: Mapendekezo ya mtandaoni yanahitaji muunganisho wa Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Mapendekezo ya Seva';

  @override
  String get sinceYouWatchedSourceOnline => 'Ufanano wa TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Aina ya Chanzo';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Chagua aina ya vipengee vya kupendekeza';

  @override
  String get sinceYouWatchedSourceItem => 'Kipengee cha Chanzo';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Chagua kipengee cha msingi ambacho mapendekezo yatategemea';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Iliyotazamwa Hivi Karibuni';

  @override
  String get sinceYouWatchedNumRows => 'Idadi ya Safu za Kuongeza';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Chagua idadi ya safu za Kwa Kuwa Ulitazama za kuonyesha (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Jumuisha Zilizotazamwa Awali';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Jumuisha vipengee vilivyotazamwa katika mapendekezo';

  @override
  String get studiosRowSorting => 'Upangaji wa Safu ya Studio';

  @override
  String get studiosRowSortingDescription =>
      'Safu ya studio kwa jina, zilizoongezwa hivi karibuni, na zaidi.';

  @override
  String get studiosRowSortOrderDescription =>
      'Chagua mpangilio wa Kupanda au Kushuka.';

  @override
  String get selectStudiosToInclude => 'Chagua Studio za Kujumuisha';

  @override
  String get selectStudiosToIncludeDescription =>
      'Chagua studio zinazopaswa kujumuishwa kwenye safu ya Mwanzo.';

  @override
  String get selectAllStudios => 'Chagua Zote';

  @override
  String get deselectAllStudios => 'Ondoa Uteuzi Wote';

  @override
  String get tvStudiosFilter => 'Studio za TV';

  @override
  String get movieStudiosFilter => 'Studio za Filamu';

  @override
  String get selectedStudiosFilter => 'Studio Zilizochaguliwa';

  @override
  String get unselectedStudiosFilter => 'Studio Zisizochaguliwa';

  @override
  String get filtersHeader => 'Vichujio';

  @override
  String get showHeader => 'Onyesha';

  @override
  String get displayPlaylistsRows => 'Onyesha Safu za Orodha za Kucheza';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Onyesha safu za Orodha za Kucheza katika Sehemu za Nyumbani.';

  @override
  String get playlistsRowSorting => 'Upangaji wa Safu za Orodha za Kucheza';

  @override
  String get playlistsRowSortingDescription =>
      'Panga safu za Orodha za Kucheza kwa tarehe ya kuongezwa, tarehe ya kutolewa, kialfabeti, na zaidi.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Panga safu za Orodha ya Kucheza kwa mpangilio wa kupanda au kushuka.';

  @override
  String get playlistsRowShowEpisodes => 'Onyesha Vipindi Kimoja Kimoja';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Panua mifululizo ya TV ili kuonyesha kila kipindi kando.';

  @override
  String get displayAudioRows => 'Onyesha Safu za Sauti';

  @override
  String get displayAudioRowsSubtitle =>
      'Onyesha safu za Sauti katika Sehemu za Nyumbani.';

  @override
  String get audioRowsSorting => 'Upangaji wa Safu za Sauti';

  @override
  String get audioRowsSortingDescription =>
      'Panga safu za Sauti kwa tarehe ya kuongezwa, tarehe ya kutolewa, kialfabeti, na zaidi.';

  @override
  String get audioRowsSortOrderDescription =>
      'Panga safu za Sauti kwa mpangilio wa kupanda au kushuka.';

  @override
  String get sorting => 'Upangaji';

  @override
  String get imdbRowsSorting => 'Upangaji wa Safu za IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Panga safu za IMDb kwa jina, tarehe ya kutolewa, ukadiriaji na zaidi.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Panga safu za IMDb kwa mpangilio wa kupanda au kushuka.';

  @override
  String get tmdbRowsSorting => 'Upangaji wa Safu za TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Panga safu za TMDB kwa jina, tarehe ya kutolewa, ukadiriaji na zaidi.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Panga safu za TMDB kwa mpangilio wa kupanda au kushuka.';

  @override
  String get seerrRowsSorting => 'Upangaji wa Safu za Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Panga safu za Seerr kwa jina, tarehe ya kutolewa, ukadiriaji na zaidi.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Panga safu za Seerr kwa mpangilio wa kupanda au kushuka.';

  @override
  String get externalRowSortDefault => 'Chaguo-msingi (Mpangilio wa Orodha)';

  @override
  String get externalRowSortName => 'Jina';

  @override
  String get externalRowSortReleaseDate => 'Tarehe ya Kutolewa';

  @override
  String get externalRowSortRating => 'Ukadiriaji';

  @override
  String get externalRowSortPopularity => 'Umaarufu';

  @override
  String get externalRowSortShuffle => 'Changanya';

  @override
  String get audioPlaylists => 'Orodha za Kucheza za Sauti';

  @override
  String get appearance => 'Mwonekano';

  @override
  String get layout => 'Mpangilio';

  @override
  String get theme => 'Mandhari';

  @override
  String get keyboard => 'Kibodi';

  @override
  String get navButtons => 'Vitufe';

  @override
  String get rendering => 'Uonyeshaji';

  @override
  String get mpvConfiguration => 'Usanidi wa MPV';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Programu ya kicheza cha nje';

  @override
  String get externalPlayerAppDescription =>
      'Weka kicheza cha nje ili kuwezesha chaguo la kucheza kwa kubonyeza kwa muda mrefu';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Onyesha kichagua programu uchezaji unapoanza.';

  @override
  String get loadingInstalledPlayers => 'Inapakia vicheza vilivyosakinishwa...';

  @override
  String get connection => 'Muunganisho';

  @override
  String get locallyDecodedCodecs => 'Kodeki Zinazosimbuliwa kwenye Kifaa';

  @override
  String get transcodeTargetCodecs => 'Kodeki Lengwa za Ugeuzaji Umbizo';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Inatumika kwenye kifaa hiki';

  @override
  String get notSupportedOnThisDevice => 'Haitumiki kwenye kifaa hiki';

  @override
  String get mediaPlayerBehavior => 'Tabia ya Kicheza Maudhui';

  @override
  String get playbackEnhancements => 'Maboresho ya Uchezaji';

  @override
  String get alwaysOn => 'Imewashwa kila wakati.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Badilisha Ruka Hitimisho na Onyesho la Inayofuata';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Onyesha kifuniko cha Inayofuata badala ya kitufe cha Ruka Hitimisho.';

  @override
  String get playerRouting => 'Uelekezaji wa Kicheza';

  @override
  String get preferSoftwareDecoders => 'Pendelea visimbuzi vya programu';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Tumia FFmpeg (sauti) na libgav1 (AV1) kabla ya visimbuzi vya maunzi. Zima ikiwa passthrough ya sauti ya HDMI inaharibika.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Uchezaji wa Moja kwa Moja wa HEVC (Usimbuaji wa Programu)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Cheza HEVC hadi 1080p kutoka kwenye faili halisi badala ya kuiomba seva igeuze umbizo lake. Apple TV hii inaisimbua kwa kutumia programu, hivyo faili nzito za 10-bit au zenye kasi ya juu ya biti zinaweza kukwama.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Uchezaji wa Moja kwa Moja wa 4K AV1 (Usimbuaji wa Programu)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Cheza AV1 ya zaidi ya 1080p, ikiwemo HDR10, kutoka kwenye faili halisi badala ya kuiomba seva igeuze umbizo lake. Kifaa hiki kinaisimbua AV1 kwa kutumia programu, hivyo faili nzito za 4K au zenye kasi ya juu ya biti zinaweza kukwama.';

  @override
  String get cadenceSlowdown => 'Uchezaji Laini wa 24 fps kwenye TV ya 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'Linganisha Kasi ya Fremu inapozimwa, cheza video ya 24 fps polepole zaidi kwa 0.1% ili iendane na TV bila kupoteza fremu. Haitumiki wakati sauti inapitishwa kwenye kipokeaji sauti.';

  @override
  String get upscaleLowResolutionVideo =>
      'Ongeza ubora wa video chini ya 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Huongeza uwazi wa video za SD na 720p ili zilingane na skrini yako. Inahitaji iOS, tvOS au macOS 26 na hutumia nishati zaidi. HDR na Dolby Vision huchezwa kama kawaida.';

  @override
  String get upscaleFullHdVideo => 'Ongeza ubora wa video ya 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Huongeza uwazi wa video ya 1080p kwenye skrini za zaidi ya 1080p, kama TV ya 4K. Inahitaji iOS, tvOS au macOS 26 na hutumia nishati zaidi. Kwenye Apple TV, Dolby Atmos katika Dolby Digital Plus huchezwa kama sauti ya kawaida ya kuzingira.';

  @override
  String get upscaleAnimationLineArt =>
      'Ongeza ubora wa anime kwa michoro ya mistari';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Hutumia kikuza picha kilichoundwa kwa ajili ya uhuishaji wa kuchorwa kwenye vipindi vya uhuishaji na maudhui yoyote ya aina ya Anime, hadi 1080p. Inahitaji iOS, tvOS au macOS 26 na hutumia nishati zaidi.';

  @override
  String get hdrToneMapping => 'Upangaji wa toni za HDR';

  @override
  String get hdrToneMappingDescription =>
      'Weka kulingana na mwangaza wa juu zaidi wa skrini yako, na maudhui ya HDR10 yaliyotayarishwa kwa mwangaza mkali zaidi yatapangiwa toni kufikia kiwango hicho kwenye Moonfin badala ya skrini. Inahitaji tvOS au macOS 26. Dolby Vision na HDR10+ huchezwa kama kawaida. Kwenye Apple TV, Dolby Atmos katika Dolby Digital Plus huchezwa kama sauti ya kawaida ya kuzingira.';

  @override
  String get binauralHeadphones =>
      'Sauti ya binaural kwa vipokea sauti vya masikioni';

  @override
  String get binauralHeadphonesSubtitle =>
      'Hucheza sauti za 5.1 na 7.1 kama stereo ya 3D, ili sauti ya kuzingira isikike kutoka pande zote zinazokuzunguka. Hutumika tu vipokea sauti vya masikioni vikiwa vimeunganishwa.';

  @override
  String get atmosSpeakerLayout => 'Mpangilio wa spika za Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Hudumisha Dolby Atmos kwenye video ambazo Apple TV inazisimbua yenyewe, kama AV1. Chagua mpangilio wa spika wa kipokeaji chako cha sauti au pau ya sauti, au uache umezimwa ikiwa kifaa hakina Atmos.';

  @override
  String get loudnessTarget => 'Kiwango lengwa cha sauti';

  @override
  String get loudnessTargetDescription =>
      'Huongeza sauti ya filamu na vipindi vyenye sauti ya chini hadi kiwango sawa. Hakipunguzi sauti yoyote. Kikiwa kimewashwa, Atmos huchezwa kama sauti ya kawaida ya kuzingira na upitishaji wa sauti huzimwa.';

  @override
  String get loudnessTargetStandard => 'Kawaida (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Sauti Kubwa (-16 LUFS)';

  @override
  String get bufferAhead => 'Pakia Mbele';

  @override
  String get bufferAheadDescription =>
      'Kiasi cha video kinachopakiwa mbele wakati inachezwa. Kiasi kikubwa husaidia kwenye mtandao dhaifu lakini hutumia nafasi zaidi ya kuhifadhi. TV ya Moja kwa Moja na video zilizogeuzwa umbizo haziathiriwi.';

  @override
  String get bufferAheadWholeVideo => 'Video nzima';

  @override
  String get cadenceTipTitle => 'Washa Linganisha Kasi ya Fremu';

  @override
  String get cadenceTipMessage =>
      'Video hii haiwezi kucheza kwa ulaini kwenye kiwango cha sasa cha kuonyesha upya cha TV yako. Kwenye Apple TV yako, fungua Mipangilio > Video na Sauti > Linganisha Maudhui kisha uwashe Linganisha Kasi ya Fremu.';

  @override
  String get cadenceTipSlowdownHint =>
      'Au washa Uchezaji Laini wa 24 fps kwenye TV ya 60 Hz ndani ya Moonfin chini ya Uchezaji > Ubora na Usimbuaji.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Fungua uchezaji wa video katika programu ya nje uliyochagua kwenye Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'TV ya Moja kwa Moja Pekee';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Tumia kichezaji cha nje kwa TV ya Moja kwa Moja na uache vingine vyote kwenye kichezaji cha ndani.';

  @override
  String get automaticQueuing => 'Upangaji Foleni wa Kiotomatiki';

  @override
  String get preferSdhSubtitles => 'Pendelea manukuu ya SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Tanguliza mikondo ya manukuu ya SDH/CC wakati wa kuchagua kiotomatiki.';

  @override
  String get preferTextSubtitles => 'Pendelea Manukuu ya Maandishi';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Yape kipaumbele manukuu ya maandishi (SRT, VTT) badala ya yale ya picha (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Pendelea Manukuu ya Nje';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Zipe kipaumbele faili za manukuu ya nje badala ya mikondo iliyopachikwa.';

  @override
  String get rewindSubtitles => 'Manukuu Unaporudisha Nyuma Kidogo';

  @override
  String get rewindSubtitlesDescription =>
      'Manukuu yakiwa yamezimwa, kurudisha nyuma sekunde 30 au chini ya hapo kutayaonyesha hadi uchezaji ufike ulipokuwa.';

  @override
  String get quickSubtitleToggle => 'Kuwasha/Kuzima Manukuu Haraka';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Bonyeza Juu wakati vidhibiti vimefichwa au bonyeza kwa muda mfupi kitufe cha CC kwenye rimoti ili kuwasha au kuzima manukuu. Bonyeza na ushikilie CC ili kuchagua mkondo.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Gusa kitufe cha manukuu ili kuwasha au kuzima manukuu. Kiguse na ushikilie ili kuchagua mkondo.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Bonyeza C au bofya kitufe cha manukuu ili kuwasha au kuzima manukuu. Bonyeza na ushikilie kitufe hicho ili kuchagua mkondo.';

  @override
  String get quickSubtitleToggleToast => 'Arifa ya Kuwasha/Kuzima Manukuu';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Onyesha arifa fupi unapowasha au kuzima manukuu haraka.';

  @override
  String get playerSubtitlesOff => 'Manukuu: Yamezimwa';

  @override
  String playerSubtitlesOn(String track) {
    return 'Manukuu: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Hakuna manukuu yanayopatikana';

  @override
  String get webDiagnostics => 'Uchunguzi wa wavuti';

  @override
  String get webDiagnosticsTitle => 'Uchunguzi wa Wavuti wa Moonfin';

  @override
  String get webDiagnosticsIntro =>
      'Tumia ukurasa huu kuchunguza matatizo ya muunganisho wa kivinjari (CORS, maudhui mchanganyiko, na mipangilio ya ugunduzi).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Hitilafu ya Maudhui Mchanganyiko Imetambuliwa';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Hitilafu ya CORS/Preflight Imetambuliwa';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin imetambua ukurasa wa HTTPS unaojaribu kupiga simu kwa URL ya seva ya HTTP. Vivinjari huzuia ombi hili kabla halijafika kwenye seva yako.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin imetambua hitilafu ya ombi katika kiwango cha kivinjari ambayo mara nyingi husababishwa na vichwa vya CORS au preflight vinavyokosekana kwenye seva ya maudhui.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL lengwa: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Maelezo: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Muktadha wa Sasa wa Utekelezaji';

  @override
  String get webDiagnosticsOrigin => 'Asili';

  @override
  String get webDiagnosticsScheme => 'Skimu';

  @override
  String get webDiagnosticsPluginMode => 'Modi ya Programu-jalizi';

  @override
  String get webDiagnosticsWebRtcScan => 'Uchanganuzi wa WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL ya Seva Iliyolazimishwa';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL Chaguo-msingi ya Seva';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL ya Proksi ya Ugunduzi';

  @override
  String get notConfigured => 'haijasanidiwa';

  @override
  String get webDiagnosticsMixedContent => 'Maudhui Mchanganyiko';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Ukurasa huu umepakiwa kupitia HTTPS, lakini URL moja au zaidi zilizosanidiwa ni za HTTP. Vivinjari huzuia kurasa za HTTPS kupiga simu kwa API za HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Suluhisho: toa seva yako ya maudhui au ncha ya proksi kupitia HTTPS, au pakia Moonfin kupitia HTTP kwenye mitandao ya ndani inayoaminika pekee.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Hakuna usanidi dhahiri wa maudhui mchanganyiko uliotambuliwa kutoka kwa mipangilio ya sasa ya utekelezaji.';

  @override
  String get webDiagnosticsCorsChecklist => 'Orodha ya Kukagua ya CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Ruhusu asili ya kivinjari katika Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Jumuisha Authorization, X-Emby-Authorization, na X-Emby-Token katika Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Fichua Content-Range na Accept-Ranges kwa utiririshaji na tabia ya kutafuta.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Rudisha 204 kwa maombi ya preflight ya OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Mfano wa Kijisehemu cha Kichwa (mtindo wa nginx)';

  @override
  String get note => 'Kumbuka';

  @override
  String get webDiagnosticsNonWebNote =>
      'Njia hii ya uchunguzi imekusudiwa kwa ujenzi wa wavuti. Ikiwa unaiona kwenye jukwaa lingine, ukaguzi huu huenda usitumike.';

  @override
  String get backToServerSelect => 'Rudi kwa Uteuzi wa Seva';

  @override
  String get signOutAllUsers => 'Toa Watumiaji Wote';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Ruhusa ya maikrofoni imekataliwa kabisa. Iwashe katika mipangilio ya mfumo.';

  @override
  String get voiceSearchPermissionRequired =>
      'Ruhusa ya maikrofoni inahitajika kwa utafutaji wa sauti.';

  @override
  String get voiceSearchNoMatch => 'Sikuelewa. Jaribu tena.';

  @override
  String get voiceSearchNoSpeechDetected => 'Hakuna usemi uliotambuliwa.';

  @override
  String get voiceSearchMicrophoneError => 'Hitilafu ya maikrofoni.';

  @override
  String get voiceSearchNeedsInternet =>
      'Utafutaji wa sauti unahitaji intaneti.';

  @override
  String get voiceSearchServiceBusy =>
      'Huduma ya sauti ina shughuli nyingi. Jaribu tena.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Ruhusa ya maikrofoni imekataliwa kabisa.';

  @override
  String get microphonePermissionDenied => 'Ruhusa ya maikrofoni imekataliwa.';

  @override
  String get speechRecognitionUnavailable =>
      'Utambuzi wa usemi haupatikani kwenye kifaa hiki.';

  @override
  String get openIosRoutePicker => 'Fungua kichagua njia cha iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Kichagua njia cha AirPlay hakipatikani kwenye kifaa hiki.';

  @override
  String get videos => 'Video';

  @override
  String get programs => 'Vipindi';

  @override
  String get songs => 'Nyimbo';

  @override
  String get photoAlbums => 'Albamu za Picha';

  @override
  String get photos => 'Picha';

  @override
  String get people => 'Watu';

  @override
  String get recentlyReleasedEpisodes => 'Vipindi Vilivyotolewa Hivi Karibuni';

  @override
  String get watchAgain => 'Tazama Tena';

  @override
  String get guestAppearances => 'Kujitokeza kwa Wageni';

  @override
  String get appearancesSeerr => 'Kujitokeza (Seerr)';

  @override
  String get crewContributionsSeerr => 'Michango ya Wafanyakazi (Seerr)';

  @override
  String get personWebsite => 'Tovuti rasmi';

  @override
  String get watchWithGroup => 'Tazama na kikundi';

  @override
  String get watchPartyGroupSubtitles => 'Manukuu kwa kila mtu';

  @override
  String get watchPartyOwnSubtitles => 'Chaguo la kila mtu';

  @override
  String get watchPartyLobby => 'Kwenye ukumbi';

  @override
  String get watchPartyUpNextLabel => 'Inayofuata';

  @override
  String get watchPartyRoomSettings => 'Mipangilio ya chumba';

  @override
  String get watchPartyCodeOrLink => 'Msimbo wa chumba au kiungo cha mwaliko';

  @override
  String get watchPartyCopyInvite => 'Nakili kiungo cha mwaliko';

  @override
  String get watchPartyInviteCopied => 'Kiungo cha mwaliko kimenakiliwa';

  @override
  String get watchPartyLetEveryoneVote => 'Ruhusu kila mtu kupigia kura filamu';

  @override
  String get watchPartyVoteHelp =>
      'Ongeza filamu ili kila mtu azipigie kura, kisha cheza unayoitaka. Vipindi vya TV bado ni chaguo lako.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Piga kura kwa unachotaka kutazama. Mwenyeji atacheza moja.';

  @override
  String get watchPartySearchMovies => 'Tafuta filamu';

  @override
  String get watchPartyNoSuggestions => 'Bado hakuna filamu za kupigia kura.';

  @override
  String get watchPartySuggested => 'Imeongezwa kwenye kura ya Tazama Pamoja';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'kura $count',
      one: 'kura $count',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Tazama Pamoja';

  @override
  String get watchPartyUnavailable =>
      'Seva hii haitoi kipengele cha Tazama Pamoja.';

  @override
  String get watchPartyRoomCode => 'Msimbo wa chumba';

  @override
  String get watchPartyStart => 'Anzisha kikao cha kutazama pamoja';

  @override
  String get watchPartyPickTitle =>
      'Fungua filamu au mfululizo kisha chagua Tazama na kundi ili kuchagua kile kila mtu atakachotazama.';

  @override
  String get watchPartyWaitingForHost =>
      'Inasubiri mwenyeji achague cha kutazama.';

  @override
  String get watchPartyShareCode =>
      'Wengine hujiunga kwa msimbo huu kutoka kwenye skrini yao ya Tazama Pamoja.';

  @override
  String get watchPartyReconnecting => 'Inaunganisha tena...';

  @override
  String get watchPartyOffline => 'nje ya mtandao';

  @override
  String get watchPartyStartForEveryone => 'Anzisha kwa kila mtu';

  @override
  String watchPartyResumeAt(String time) {
    return 'Endelea Kuanzia $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Anza kutoka mwanzo';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Alipoishia $name, sehemu ya mapema zaidi aliyofikia mtu yeyote hapa.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Sehemu ya mwanzo kabisa ambayo yeyote hapa ameifikia.';

  @override
  String get watchPartyResumeYours =>
      'Mahali ulipoishia. Kila mtu anaanza hapo.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Watu $count hawajaanza bado.',
      one: 'Mtu 1 hajaanza bado.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Rudi kwenye ukumbi';

  @override
  String get watchPartyGuestsCanPause => 'Wageni wanaweza kucheza na kusitisha';

  @override
  String get watchPartyEnd => 'Maliza kwa wote';

  @override
  String get watchPartyEnded => 'Kikao cha Tazama Pamoja kimemalizika.';

  @override
  String get watchPartyStaged => 'Imechaguliwa kwa ajili ya Tazama Pamoja';

  @override
  String watchPartyUpNext(String title) {
    return 'Inayofuata: $title';
  }

  @override
  String get watchParties => 'SyncPlay Imewashwa';

  @override
  String get watchPartyStartWith => 'Anzisha vikao kwa kutumia';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Gumzo, miitikio na upigaji kura. Inafanya kazi kwenye Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Ya Jellyfin yenyewe. Marafiki kwenye programu nyingine za Jellyfin wanaweza kujiunga.';

  @override
  String get watchPartyServiceNote =>
      'Unaweza kujiunga na vyumba vya aina zote mbili. Hii inachagua tu unachokianzisha.';

  @override
  String get watchPartyDuringParty => 'Wakati wa kikao';

  @override
  String get watchPartyChatOverlay => 'Onyesha gumzo juu ya video';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Ujumbe mpya huonekana kwa sekunde chache';

  @override
  String get watchPartyAlerts => 'Arifa za vikao';

  @override
  String get watchPartyAlertsSubtitle =>
      'Nijulishe mtu kwenye seva hii akianzisha kikao';

  @override
  String get watchPartyJoinWithCode => 'Jiunge kwa msimbo';

  @override
  String get watchPartyOnThisServer => 'Kwenye seva hii';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count kwenye seva hii';
  }

  @override
  String get watchPartyRoomsHint =>
      'Unahitaji idhini ya kufikia kipengee ili kujiunga. Chumba hufungwa mtu wa mwisho anapoondoka.';

  @override
  String get watchPartyRoomsEmpty =>
      'Vikao unavyoweza kutazama huonekana hapa. Una msimbo kutoka kwa mtu? Chagua Jiunge kwa msimbo.';

  @override
  String get watchPartyPasteHint =>
      'Kubandika kiungo cha mwaliko hapa kunafanya kazi pia. Kwenye simu, kiungo hufungua Moonfin moja kwa moja kwenye kikao.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'watu $count wanatazama',
      one: 'mtu $count anatazama',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Kikao cha $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Wote wanadhibiti';

  @override
  String get watchPartyVotingNow => 'Wanapiga kura kuchagua cha kutazama';

  @override
  String get watchPartyNeedsMoonbase =>
      'Vikundi vya Kutazama Pamoja vinahitaji Moonbase kwenye seva hii';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Mwombe anayesimamia seva asakinishe programu-jalizi ya Moonbase. Kwenye Jellyfin, SyncPlay bado inafanya kazi bila hiyo.';

  @override
  String get watchPartyWrongPin => 'PIN hiyo haikufanya kazi. Jaribu tena.';

  @override
  String get watchPartyTooManyTries =>
      'Majaribio mengi mno. Subiri dakika moja.';

  @override
  String get watchPartyFull => 'Kikao hiki kimejaa.';

  @override
  String get watchPartyNoSuchCode => 'Hakuna chumba chenye msimbo huo.';

  @override
  String get watchPartyNoAccess => 'Huna idhini ya kufikia wanachotazama.';

  @override
  String get watchPartyRemoved => 'Mwenyeji amekuondoa kwenye kikao.';

  @override
  String get watchPartyYours => 'Kikundi chako cha kutazama pamoja';

  @override
  String get watchPartyInviteHint =>
      'Kibandike kwenye gumzo lolote. Kinafungua ukurasa kwenye seva hii wenye kitufe cha Fungua katika Moonfin.';

  @override
  String get watchPartySendInvite => 'Tuma mwaliko';

  @override
  String get watchPartyScanInvite =>
      'Changanua kwa simu yako ili kupata kiungo cha mwaliko, kisha utume kutokea hapo. Au shiriki msimbo tu.';

  @override
  String get watchPartyStartsTogether =>
      'Cheza husubiri kichezaji cha kila mtu, kwa muda usiozidi sekunde 10, kisha huhesabu kinyume 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Yuko sambamba';

  @override
  String get watchPartyStatusCatchingUp => 'Inajaribu kufikia';

  @override
  String get watchPartyStatusBuffering => 'Inapakia';

  @override
  String get watchPartyStatusNotWatching => 'Hatazami';

  @override
  String get watchPartyStatusReady => 'Tayari';

  @override
  String get watchPartyStatusJoining => 'Anajiunga';

  @override
  String get watchPartyHost => 'Mwenyeji';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Inasubiri kichezaji cha $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inasubiri vichezaji $count',
      one: 'Inasubiri kichezaji $count',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Inaanza hata hivyo baada ya sekunde $seconds';
  }

  @override
  String get watchPartyStartingTogether => 'Tunaanza pamoja';

  @override
  String watchPartyToastPaused(String name) {
    return '$name amesitisha';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name ameendelea';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name ameruka hadi $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name amejiunga';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name ameondoka';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name amebadilisha hadi $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Wewe ndiye mwenyeji sasa';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name ndiye mwenyeji sasa';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Sasa kila mtu anaweza kudhibiti uchezaji';

  @override
  String get watchPartyToastHostControls =>
      'Mwenyeji pekee ndiye anayedhibiti uchezaji sasa';

  @override
  String get watchPartyOnlyHostControls =>
      'Mwenyeji pekee ndiye anayeweza kudhibiti uchezaji.';

  @override
  String get watchPartyToastReconnecting =>
      'Inaunganisha tena kwenye chumba cha kutazama...';

  @override
  String get watchPartyToastReconnected => 'Umerudi kwenye chumba';

  @override
  String watchPartyToastEnded(String name) {
    return '$name amemaliza kikao';
  }

  @override
  String get watchPartyChat => 'Gumzo';

  @override
  String get watchPartySendToParty => 'Tuma kwenye chumba';

  @override
  String get watchPartyBackToClose => 'Nyuma ili kufunga';

  @override
  String get watchPartyType => 'Aina';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Haiwezekani';

  @override
  String get watchPartyReplyPausePlease => 'Sitisha tafadhali';

  @override
  String get watchPartyReplyBrb => 'Narudi sasa';

  @override
  String get watchPartyReplyAgain => 'Tena!';

  @override
  String get watchPartyReactionLove => 'Upendo';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Lo';

  @override
  String get watchPartyReactionSad => 'Huzuni';

  @override
  String get watchPartyReactionFire => 'Moto';

  @override
  String get watchPartyReactionPopcorn => 'Bisi';

  @override
  String get watchPartyMakeHost => 'Fanya kuwa mwenyeji';

  @override
  String get watchPartyEveryoneControls =>
      'Kila mtu anaweza kudhibiti uchezaji';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Yeyote anaweza kucheza, kusitisha na kuruka';

  @override
  String get watchPartyRoomPin => 'PIN ya Chumba';

  @override
  String get watchPartyRoomPinHint => 'Omba PIN kabla mtu yeyote hajajiunga';

  @override
  String get watchPartyPinDigits => 'Tarakimu 4 hadi 8';

  @override
  String get watchPartyLeave => 'Ondoka';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Ondoka · $name anaongoza';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name ameanzisha kikundi cha kutazama pamoja';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · watu $count wako ukumbini',
      one: '$title · mtu $count yuko ukumbini',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Ni ya kwanza katika Vikundi vya Kutazama kwenye Mwanzo';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Mwaliko huu ni wa seva ambayo bado hujaiongeza, $address. Iongeze kisha uingie ili kujiunga.';
  }

  @override
  String get disk => 'Diski';

  @override
  String get openInBrowser => 'Fungua kwenye Kivinjari';

  @override
  String get achievementBadges => 'Beji za Mafanikio';

  @override
  String get achievementBadgesSubtitle =>
      'Beji, nafasi na majukumu unayopata kutokana na unachotazama';

  @override
  String get achievementsBadges => 'Beji';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return 'Beji $unlocked kati ya $total';
  }

  @override
  String get achievementsUnlockToasts => 'Arifa za Kufungua Beji';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Onyesha arifa unapofungua beji';

  @override
  String get achievementsUnlockedNotification => 'Mafanikio yamefunguliwa';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Beji $count zimefunguliwa',
      one: 'Beji $count imefunguliwa',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count zaidi';
  }

  @override
  String get achievementsQuests => 'Majukumu';

  @override
  String achievementsQuestCount(int count) {
    return '$count yamekamilika';
  }

  @override
  String get achievementsLeaderboard => 'Ubao wa Wanaoongoza';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Jinsi unavyolinganishwa na watumiaji wengine kwenye seva hii';

  @override
  String get achievementsRecap => 'Muhtasari';

  @override
  String get achievementsRecapSubtitle => 'Ulivyotazama hivi karibuni';

  @override
  String get achievementsLibraryCompletion => 'Ukamilishaji wa maktaba';

  @override
  String achievementsLibraryCount(int count) {
    return 'maktaba $count';
  }

  @override
  String achievementsScore(int score) {
    return 'Alama $score';
  }

  @override
  String get achievementsScoreLabel => 'Alama';

  @override
  String get achievementsTopRank => 'Umefikia nafasi ya juu kabisa';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return 'Pointi $points kufikia $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Mfuatano wa siku $days';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Bora: siku $days';
  }

  @override
  String get achievementsShowcase => 'Maonyesho';

  @override
  String get achievementsUnlocked => 'Imefunguliwa';

  @override
  String get achievementsLocked => 'Iliyofungwa';

  @override
  String get achievementsNothingHere => 'Bado hakuna chochote hapa.';

  @override
  String get achievementsHiddenBadge => 'Mafanikio yaliyofichwa';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Ilifunguliwa $date';
  }

  @override
  String achievementsPoints(int points) {
    return 'Pointi $points';
  }

  @override
  String get achievementsDailyQuests => 'Kila siku';

  @override
  String get achievementsWeeklyQuests => 'Kila wiki';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Badilisha majukumu ya kila siku';

  @override
  String get achievementsRerollWeekly => 'Badilisha majukumu ya kila wiki';

  @override
  String get achievementsRerollOffer => 'Badilisha seti hii upate nyingine';

  @override
  String get achievementsRerollSpentDaily =>
      'Imetumika leo, itarudi saa sita usiku UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Imetumika wiki hii, itarudi Jumatatu UTC';

  @override
  String get achievementsRerollConfirm => 'Badilisha majukumu haya?';

  @override
  String get achievementsRerollConfirmBody =>
      'Unapata nafasi moja ya kubadilisha kwa siku na moja kwa wiki, na hii itaitumia.';

  @override
  String get achievementsRerollFailed =>
      'Imeshindwa kubadilisha majukumu hayo.';

  @override
  String get achievementsSuggested => 'Mapendekezo ya kutazama';

  @override
  String get achievementsNoSuggestions => 'Hakuna mapendekezo kwa beji hii.';

  @override
  String get achievementsProgressLabel => 'Maendeleo';

  @override
  String get achievementsLoadout => 'Zana';

  @override
  String get achievementsLoadoutSubtitle =>
      'Alama za kutumia na viboreshaji ulivyonavyo';

  @override
  String get achievementsAppearance => 'Mwonekano';

  @override
  String get achievementsAppearanceSubtitle =>
      'Picha na cheo kwenye wasifu wako';

  @override
  String get achievementsAvatars => 'Avata';

  @override
  String get achievementsTitles => 'Vichwa';

  @override
  String get achievementsEquipped => 'Inatumika';

  @override
  String get achievementsOwned => 'Unamiliki';

  @override
  String achievementsEarnedAt(int score) {
    return 'Hupatikana kwa alama $score za muda wote';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Seva hii haina picha za wasifu au vyeo vya kutumia.';

  @override
  String get achievementsAppearanceFailed =>
      'Imeshindwa kubadilisha mwonekano wa wasifu.';

  @override
  String get achievementsPowerUps => 'Viongeza Nguvu';

  @override
  String get achievementsStats => 'Takwimu';

  @override
  String get achievementsStatsSubtitle => 'Rekodi zako na hali ya seva';

  @override
  String get achievementsStatsWatched => 'Zilizotazamwa';

  @override
  String get achievementsStatsBests => 'Rekodi Bora';

  @override
  String get achievementsStatsHabits => 'Mazoea';

  @override
  String get achievementsStatsVariety => 'Utofauti';

  @override
  String get achievementsStatsServer => 'Seva hii';

  @override
  String get achievementsStatsClock => 'Wakati unapotazama';

  @override
  String get achievementsStatItems => 'Vipengee vilivyotazamwa';

  @override
  String get achievementsStatMovies => 'Filamu zilizotazamwa';

  @override
  String get achievementsStatSeries => 'Mifululizo iliyokamilika';

  @override
  String get achievementsStatHours => 'Saa zilizotazamwa';

  @override
  String get achievementsStatDays => 'Siku ulizotazama';

  @override
  String get achievementsStatRewatches => 'Mara za Kutazama Tena';

  @override
  String get achievementsStatBestWatchStreak => 'Mfuatano bora wa kutazama';

  @override
  String get achievementsStatBestLoginStreak => 'Mfuatano bora wa kuingia';

  @override
  String get achievementsStatMostEpisodes => 'Vipindi vingi zaidi kwa siku';

  @override
  String get achievementsStatMostMovies => 'Filamu nyingi zaidi kwa siku';

  @override
  String get achievementsStatLongestItem => 'Kipengee kimoja kirefu zaidi';

  @override
  String get achievementsStatBestCombo => 'Mchanganyiko bora';

  @override
  String get achievementsStatLateNight => 'Nyakati za usiku sana';

  @override
  String get achievementsStatEarlyMorning => 'Nyakati za asubuhi na mapema';

  @override
  String get achievementsStatWeekend => 'Vipindi vya wikendi';

  @override
  String get achievementsStatDaysSignedIn => 'Siku ulizoingia';

  @override
  String get achievementsStatLibraries => 'Maktaba zilizotembelewa';

  @override
  String get achievementsStatGenres => 'Aina zilizotazamwa';

  @override
  String get achievementsStatDecades => 'Miongo uliyotazama';

  @override
  String get achievementsStatCountries => 'Nchi ulizotazama';

  @override
  String get achievementsStatLanguages => 'Lugha zilizotazamwa';

  @override
  String get achievementsStatUsers => 'Watumiaji';

  @override
  String get achievementsStatBadgesUnlocked => 'Beji zilizofunguliwa';

  @override
  String get achievementsStatScoreEarned => 'Alama zilizopatikana';

  @override
  String get achievementsStatCommonBadge => 'Beji ya kawaida zaidi';

  @override
  String get achievementsActivity => 'Shughuli';

  @override
  String get achievementsActivitySubtitle =>
      'Vilivyofunguliwa na seva hivi karibuni';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user amefungua $badge';
  }

  @override
  String get achievementsShop => 'Duka';

  @override
  String get achievementsShopSubtitle =>
      'Tumia alama kununua viboreshaji zaidi';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Hakuna kinachouzwa kwa sasa.';

  @override
  String get achievementsBuyConfirm => 'Ununue hii?';

  @override
  String get achievementsBuyConfirmBody =>
      'Inatolewa moja kwa moja kutoka kwenye akiba yako ya alama.';

  @override
  String get achievementsBuyFailed => 'Imeshindwa kununua hilo.';

  @override
  String get achievementsScoreBank => 'Akiba ya alama';

  @override
  String get achievementsBoost => 'Nyongeza ya XP';

  @override
  String get achievementsBoostBody =>
      'Huongeza alama mara mbili kwa saa moja. Kuitumia tena huanzisha saa hiyo upya.';

  @override
  String get achievementsDoubleCredit => 'Hesabu Mara Mbili';

  @override
  String get achievementsDoubleCreditBody =>
      'Kipengee kijacho utakachomaliza kitahesabiwa mara mbili kwa ajili ya beji.';

  @override
  String get achievementsStreakFreeze => 'Kinga ya Mfuatano';

  @override
  String get achievementsStreakFreezeBody =>
      'Hufidia siku moja uliyoikosa. Unaweza kuhifadhi moja tu.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Unamiliki $count',
      one: 'Unamiliki 1',
      zero: 'Hakuna',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Inatumika sasa';

  @override
  String get achievementsUsePowerUp => 'Tumia kiongeza nguvu hiki?';

  @override
  String get achievementsUsePowerUpBody => 'Inatumika mara tu unapothibitisha.';

  @override
  String get achievementsPowerUpFailed =>
      'Imeshindwa kutumia nyongeza hiyo ya nguvu.';

  @override
  String get achievementsHours => 'Saa';

  @override
  String get achievementsStreak => 'Mfuatano';

  @override
  String get achievementsPeriodWeek => 'Wiki';

  @override
  String get achievementsPeriodMonth => 'Mwezi';

  @override
  String get achievementsPeriodYear => 'Mwaka';

  @override
  String achievementsDaysWatched(int count) {
    return 'siku $count ulizotazama';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'Beji $count zimepatikana';
  }

  @override
  String get achievementsTopDirectors => 'Waongozaji waliotazamwa zaidi';

  @override
  String get achievementsTopActors => 'Waigizaji waliotazamwa zaidi';

  @override
  String get achievementsLoadFailed => 'Imeshindwa kupakia mafanikio yako.';

  @override
  String get friends => 'Marafiki';

  @override
  String get friendsSubtitle =>
      'Ona nani yuko mtandaoni na zungumza na watu kwenye seva hii';

  @override
  String get friendsShowButton => 'Onyesha Kitufe cha Marafiki';

  @override
  String get friendsShowButtonSubtitle =>
      'Marafiki na gumzo kutoka kwenye programu-jalizi ya Beji za Mafanikio';

  @override
  String get friendsMessages => 'Ujumbe';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jumbe $count zisizosomwa',
      one: 'Ujumbe 1 usiosomwa',
      zero: 'Hakuna ujumbe usiosomwa',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Maombi ya urafiki';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maombi $count yanakusubiri',
      one: 'Ombi 1 linakusubiri',
      zero: 'Hakuna linalosubiri',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Ongeza marafiki';

  @override
  String get friendsAddSubtitle => 'Tafuta watu kwenye seva hii';

  @override
  String get friendsPrivacy => 'Faragha';

  @override
  String get friendsPrivacySubtitle => 'Wanachoweza kuona marafiki zako';

  @override
  String get friendsOnline => 'Mtandaoni';

  @override
  String get friendsOffline => 'Nje ya Mtandao';

  @override
  String get friendsNone =>
      'Bado huna marafiki. Ongeza watu kutoka seva hii ili kuwaona hapa.';

  @override
  String friendsWatching(String title) {
    return 'Anatazama $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Alitazama mwisho $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Alionekana mwisho $time';
  }

  @override
  String get friendsLoadFailed =>
      'Imeshindwa kupakia hii. Angalia muunganisho wako na ujaribu tena.';

  @override
  String get friendsActionFailed =>
      'Hilo halikufanikiwa. Jaribu tena baada ya muda mfupi.';

  @override
  String get friendsIncoming => 'Wanakusubiri';

  @override
  String get friendsOutgoing => 'Uliyotuma';

  @override
  String get friendsNoRequests => 'Hakuna maombi ya urafiki.';

  @override
  String get friendsAccept => 'Kubali';

  @override
  String get friendsDecline => 'Kataa';

  @override
  String get friendsCancelRequest => 'Ghairi ombi';

  @override
  String friendsRequestFrom(String name) {
    return '$name anataka kuwa rafiki yako';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Batilisha ombi ulilomtumia $name?';
  }

  @override
  String get friendsSearchHint => 'Tafuta watu';

  @override
  String get friendsNoMatches => 'Hakuna mtu anayelingana na jina hilo.';

  @override
  String friendsRequestSent(String name) {
    return 'Ombi limetumwa kwa $name';
  }

  @override
  String get friendsSendRequest => 'Ongeza kama rafiki';

  @override
  String get friendsSendMessage => 'Tuma ujumbe';

  @override
  String friendsOpenItem(String title) {
    return 'Fungua $title';
  }

  @override
  String get friendsRemove => 'Ondoa rafiki';

  @override
  String friendsRemoveBody(String name) {
    return 'Ondoa $name kwenye marafiki zako? Unaweza kumwongeza tena baadaye.';
  }

  @override
  String get friendsBlock => 'Zuia';

  @override
  String get friendsUnblock => 'Ondoa Kizuizi';

  @override
  String friendsBlockBody(String name) {
    return 'Umzuie $name? Hakuna yeyote kati yenu atakayeweza kumtumia mwenzake ujumbe moja kwa moja. Mazungumzo ya vikundi mnayoshiriki yataendelea kuwa wazi.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Ondoa kizuizi kwa $name?';
  }

  @override
  String get friendsBlocked => 'Watumiaji waliozuiwa';

  @override
  String friendsProfileHidden(String name) {
    return '$name anaweka wasifu wake kuwa wa faragha.';
  }

  @override
  String get friendsAppearOffline => 'Onekana Nje ya Mtandao';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Marafiki watakuona hauko mtandaoni wakati wote';

  @override
  String get friendsHideNowPlaying => 'Ficha Ninachokitazama';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Marafiki bado watakuona mtandaoni, lakini hawataona kinachochezwa';

  @override
  String get friendsHideLastWatched => 'Ficha Nilichokitazama Mwisho';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Marafiki hawataona ulichotazama mwisho ukiwa hauko mtandaoni';

  @override
  String get friendsMessageNotifications => 'Arifa za Ujumbe';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Onyesha bango rafiki anapokutumia ujumbe';

  @override
  String get friendsMuteDuringPlayback => 'Nyamazisha Wakati wa Uchezaji';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Hakuna arifa za ujumbe wakati video au mchezo unacheza';

  @override
  String get friendsSaveFailed => 'Imeshindwa kuhifadhi mipangilio yako.';

  @override
  String get chatNew => 'Ujumbe mpya';

  @override
  String get chatNewSubtitle => 'Anzisha gumzo na rafiki';

  @override
  String get chatNewGroup => 'Kikundi kipya';

  @override
  String get chatNewGroupSubtitle =>
      'Zungumza na marafiki kadhaa kwa wakati mmoja';

  @override
  String get chatNone => 'Hakuna ujumbe bado.';

  @override
  String get chatYou => 'Wewe';

  @override
  String chatYouSaid(String text) {
    return 'Wewe: $text';
  }

  @override
  String get chatPhoto => 'Picha';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Tafuta emoji';

  @override
  String get chatNoRecentEmoji => 'Hakuna emoji za hivi karibuni';

  @override
  String get chatViewPhoto => 'Tazama picha';

  @override
  String get chatHint => 'Andika ujumbe';

  @override
  String get chatAttach => 'Tuma picha';

  @override
  String get chatEdited => 'umehaririwa';

  @override
  String get chatSeen => 'Umeonekana';

  @override
  String get chatSent => 'Umetumwa';

  @override
  String get chatEditing => 'Unahariri ujumbe';

  @override
  String get chatMessageOptions => 'Chaguo za ujumbe';

  @override
  String get chatDeleteBody => 'Futa ujumbe huu kwa kila mtu?';

  @override
  String get chatClear => 'Futa mazungumzo';

  @override
  String get chatClearBody =>
      'Futa kila ujumbe kwenye mazungumzo haya kwa kila mtu aliyemo?';

  @override
  String get chatGroupInfo => 'Maelezo ya kikundi';

  @override
  String get chatGroupName => 'Jina la kikundi';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'wanachama $count',
      one: 'mwanachama 1',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Mmiliki';

  @override
  String get chatAdmin => 'Msimamizi';

  @override
  String get chatMakeAdmin => 'Fanya kuwa msimamizi';

  @override
  String get chatRemoveAdmin => 'Ondoa kama msimamizi';

  @override
  String get chatRemoveMember => 'Ondoa kwenye kikundi';

  @override
  String get chatAddMember => 'Ongeza watu';

  @override
  String get chatNobodyToAdd => 'Hakuna aliyebaki wa kuongeza.';

  @override
  String get chatLeave => 'Ondoka kwenye kikundi';

  @override
  String get chatLeaveBody =>
      'Ondoka kwenye kikundi hiki? Mtu mwingine atalazimika kukuongeza tena ili urudi.';

  @override
  String get chatCreate => 'Unda kikundi';

  @override
  String get chatPickMembers => 'Chagua angalau marafiki wawili';

  @override
  String chatNewMessageFrom(String name) {
    return 'Ujumbe mpya kutoka kwa $name';
  }

  @override
  String get chatImageTooLarge => 'Picha hiyo inazidi MB 8.';

  @override
  String get chatImageUnsupported =>
      'Ni picha za PNG, JPEG, GIF na WebP pekee zinazoweza kutumwa.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Kivinjari kilichopachikwa hakipatikani kwenye jukwaa hili.';

  @override
  String get adminRestartServerConfirmation =>
      'Una uhakika unataka kuanzisha upya seva?';

  @override
  String get adminShutdownServerConfirmation =>
      'Una uhakika unataka kuzima seva? Utahitaji kuianzisha upya mwenyewe.';

  @override
  String get internal => 'Ya ndani';

  @override
  String get idle => 'Haifanyi kazi';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Hakuna watumiaji waliopatikana';

  @override
  String get adminNoUsersMatchSearch =>
      'Hakuna watumiaji wanaolingana na utafutaji wako';

  @override
  String get adminNoDevicesFound => 'Hakuna vifaa vilivyopatikana';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Hakuna vifaa vinavyolingana na vichujio vya sasa';

  @override
  String get remoteAccess => 'Ufikiaji wa Mbali';

  @override
  String get localOnly => 'Ya Ndani Pekee';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Imeshindwa kupakia takwimu za maudhui';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Takwimu zilizounganishwa katika maktaba zote za maudhui.';

  @override
  String get analyticsTopArtists => 'Wasanii Bora';

  @override
  String get analyticsTopAuthors => 'Waandishi Bora';

  @override
  String get analyticsTopContributors => 'Wachangiaji Bora';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maktaba $count',
      one: 'Maktaba 1',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Hakuna jumla za maudhui yaliyoorodheshwa zinazopatikana kwa uteuzi huu bado.';

  @override
  String get analyticsLibraryDetails => 'Maelezo ya Maktaba';

  @override
  String get analyticsLibraryBreakdown => 'Mchanganuo wa Maktaba';

  @override
  String get analyticsNoLibrariesAvailable => 'Hakuna maktaba zinazopatikana.';

  @override
  String get analyticsLibraryShare => 'Mgawo wa vipengee kwa maktaba';

  @override
  String get analyticsTopRating => 'Ukadiriaji unaojitokeza zaidi';

  @override
  String get analyticsTypicalRuntime => 'Muda wa kawaida';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% ya vipengee';
  }

  @override
  String get adminServerAdministrationTitle => 'Usimamizi wa Seva';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Akiba ya Picha';

  @override
  String get adminServerPathCache => 'Akiba';

  @override
  String get adminServerPathLogs => 'Kumbukumbu';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Kubadilisha Msimbo';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Hakuna njia za seva zilizorudishwa na seva hii.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% imetumika';
  }

  @override
  String get userActivity => 'Shughuli za Mtumiaji';

  @override
  String get systemEvents => 'Matukio ya Mfumo';

  @override
  String get needsAttention => 'Inahitaji Uangalizi';

  @override
  String get homeVideos => 'Video za Nyumbani';

  @override
  String get mixedContent => 'Maudhui Mchanganyiko';

  @override
  String get homeVideosAndPhotos => 'Video na Picha za Nyumbani';

  @override
  String get mixedMoviesAndShows => 'Filamu na Vipindi Mchanganyiko';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Hakuna rekodi zilizopatikana';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Hakuna kurasa za picha zilizopatikana ndani ya kumbukumbu ya .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Kionyeshi kilichopachikwa kimeshindwa ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Kionyeshi cha EPUB kimeshindwa ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Faili la ndani la kisomaji halipo: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status wakati wa kufungua data ya kitabu kutoka $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Hakuna ncha ya kitabu inayoweza kusomwa inayopatikana';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Muundo wa kumbukumbu ya katuni hauhimiliwi: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Programu-jalizi ya kutoa CBR haipatikani kwenye jukwaa hili.';

  @override
  String get failedToExtractCbrArchive =>
      'Imeshindwa kutoa kumbukumbu ya .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Utoaji wa CB7 haupatikani kwenye jukwaa hili.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Programu-jalizi ya kutoa CB7 haipatikani kwenye jukwaa hili.';

  @override
  String get autoHdrSwitching => 'Kubadilisha HDR Kiotomatiki';

  @override
  String get autoHdrSwitchingDescription =>
      'Washa HDR kiotomatiki kwa uchezaji wa video ya HDR na urejeshe modi ya onyesho unapotoka.';

  @override
  String get whenFullscreen => 'Wakati wa skrini nzima';

  @override
  String get changeArtwork => 'Badilisha Sanaa';

  @override
  String get missing => 'Haipo';

  @override
  String get clearAllArtworkButton => 'Futa sanaa yote?';

  @override
  String get clearAllArtworkWarning =>
      'Una uhakika unataka kufuta sanaa yote iliyopakuliwa?';

  @override
  String get confirmClear => 'Thibitisha Kufuta';

  @override
  String confirmClearMessage(String itemType) {
    return 'Una uhakika ungependa kufuta $itemType?';
  }

  @override
  String get uploadButton => 'Pakia?';

  @override
  String get resolutionLabel => 'Mwonekano: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Onyesha sanaa katika lugha ya kiolesura pekee';

  @override
  String get confirmClearAll => 'Thibitisha Kufuta Yote';

  @override
  String get imageUploadSuccess => 'Picha imepakiwa kwa mafanikio!';

  @override
  String imageUploadFailed(String error) {
    return 'Imeshindwa kupakia picha: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Imeshindwa kuweka picha: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Imeshindwa kufuta picha: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Imeshindwa kufuta sanaa yote: $error';
  }

  @override
  String get yes => 'Ndiyo';

  @override
  String get posterCategory => 'Bango';

  @override
  String get backdropsCategory => 'Mandharinyuma';

  @override
  String get bannerCategory => 'Utepe';

  @override
  String get logoCategory => 'Nembo';

  @override
  String get thumbnailCategory => 'Kijipicha';

  @override
  String get artCategory => 'Sanaa';

  @override
  String get discArtCategory => 'Sanaa ya Diski';

  @override
  String get screenshotCategory => 'Picha ya Skrini';

  @override
  String get boxCoverCategory => 'Jalada la Kisanduku';

  @override
  String get boxRearCoverCategory => 'Jalada la Nyuma la Kisanduku';

  @override
  String get menuArtCategory => 'Sanaa ya Menyu';

  @override
  String get confirmItemPoster => 'bango';

  @override
  String get confirmItemBackdrop => 'mandharinyuma';

  @override
  String get confirmItemBanner => 'utepe';

  @override
  String get confirmItemLogo => 'nembo';

  @override
  String get confirmItemThumbnail => 'kijipicha';

  @override
  String get confirmItemArt => 'sanaa';

  @override
  String get confirmItemDiscArt => 'sanaa ya diski';

  @override
  String get confirmItemScreenshot => 'picha ya skrini';

  @override
  String get confirmItemBoxCover => 'jalada la kisanduku';

  @override
  String get confirmItemBoxRearCover => 'jalada la nyuma la kisanduku';

  @override
  String get confirmItemMenuArt => 'sanaa ya menyu';

  @override
  String get resolutionAll => 'Zote';

  @override
  String get resolutionHigh => 'Juu (1080p+)';

  @override
  String get resolutionMedium => 'Wastani (720p)';

  @override
  String get resolutionLow => 'Chini (<720p)';

  @override
  String get sources => 'Vyanzo';

  @override
  String get audiobookChapters => 'Sura';

  @override
  String get audiobookBookmarks => 'Alamisho';

  @override
  String get audiobookNotes => 'Vidokezo';

  @override
  String get audiobookQueue => 'Foleni';

  @override
  String get audiobookTimeline => 'Ratiba ya Muda';

  @override
  String get audiobookTimelineEmpty => 'Ratiba ya muda ni tupu';

  @override
  String get audiobookFocusedTimeline => 'Ratiba ya Muda Iliyolengwa';

  @override
  String get audiobookFullTimeline => 'Mstari Kamili wa Wakati';

  @override
  String get audiobookExportBookmarks => 'Hamisha Alamisho';

  @override
  String get audiobookExportNotes => 'Hamisha Vidokezo';

  @override
  String get audiobookExportAll => 'Hamisha Yote';

  @override
  String audiobookExportSuccess(String path) {
    return 'Imehamishiwa $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Kuhamisha kumeshindwa: $error';
  }

  @override
  String get audiobookLyrics => 'Maneno ya Wimbo';

  @override
  String get audiobookAddBookmark => 'Ongeza alamisho';

  @override
  String get audiobookAddNote => 'Ongeza kidokezo';

  @override
  String get audiobookEditNote => 'Hariri kidokezo';

  @override
  String get audiobookNoteHint => 'Andika kidokezo cha wakati huu';

  @override
  String get audiobookSleepTimer => 'Kipima muda cha kulala';

  @override
  String get audiobookSleepOff => 'Imezimwa';

  @override
  String get audiobookSleepEndOfChapter => 'Mwisho wa sura';

  @override
  String get audiobookSleepCustom => 'Maalum';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining zimesalia';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dk $count',
      one: 'dk 1',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Kasi ya uchezaji';

  @override
  String get audiobookRemainingTime => 'Zilizosalia';

  @override
  String get audiobookElapsedTime => 'Zilizopita';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Nyuma ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Mbele ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Sura iliyotangulia';

  @override
  String get audiobookNextChapter => 'Sura inayofuata';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Sura $current kati ya $total';
  }

  @override
  String get audiobookNoChapters => 'Hakuna sura';

  @override
  String get audiobookNoBookmarks => 'Hakuna alamisho bado';

  @override
  String get audiobookNoNotes => 'Hakuna vidokezo bado';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Alamisho limeongezwa kwenye $position';
  }

  @override
  String get audiobookSpeedReset => 'Weka upya hadi 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Hifadhi';

  @override
  String get audiobookCancel => 'Ghairi';

  @override
  String get audiobookDelete => 'Futa';

  @override
  String get subtitlePreferencesDescription =>
      'Badilisha modi za manukuu, lugha chaguo-msingi, muonekano, na chaguo za uonyeshaji.';

  @override
  String get subtitleRendering => 'Uonyeshaji wa Manukuu';

  @override
  String get displayOptions => 'Chaguo za Onyesho';

  @override
  String get releaseDateAscending => 'Tarehe ya Kutolewa (Kupanda)';

  @override
  String get releaseDateDescending => 'Tarehe ya Kutolewa (Kushuka)';

  @override
  String get groupContributions => 'Panga Michango';

  @override
  String get groupMultipleRoles => 'Panga majukumu mengi pamoja';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Onyo la Ufikiaji wa Kuandika kwenye Maktaba';

  @override
  String get libraryWriteAccessHowToFix => 'Jinsi ya kurekebisha hili:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Mpe mtumiaji wa huduma ya Jellyfin (k.m. jellyfin au PUID/PGID ya Docker) ruhusa za kuandika kwenye folda za maktaba yako ya maudhui kwenye seva.\n\n2. Au, nenda kwenye Dashibodi yako ya Jellyfin -> Maktaba, hariri maktaba hii, na uzime \'Hifadhi sanaa katika folda za maudhui\' ili kuhifadhi sanaa katika hifadhidata ya ndani ya Jellyfin.';

  @override
  String get dismiss => 'Ondoa';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Maktaba yako ya \"$libraryName\" imesanidiwa kuhifadhi sanaa moja kwa moja katika folda za maudhui (\'Hifadhi sanaa katika folda za maudhui\' imewashwa). Hata hivyo, Jellyfin imejaribu ufikiaji wa kuandika na haina ruhusa ya kuandika faili katika saraka hii:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Inaonekana Jellyfin imeshindwa kusasisha sanaa. Maktaba yako imesanidiwa kuhifadhi sanaa moja kwa moja katika folda za maudhui (\'Hifadhi sanaa katika folda za maudhui\' imewashwa). Hitilafu hii hutokea mara nyingi wakati mchakato wa seva ya Jellyfin hauna ruhusa ya kuandika faili katika saraka zako za maudhui.';

  @override
  String get replay => 'Cheza Tena';

  @override
  String get fileInformation => 'Maelezo ya Faili';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Ukubwa: $size  •  Muundo: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Tarehe ya Kuongezwa: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Onyesha Mikondo Yote ($count) ya Sauti';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Onyesha Mikondo Yote ($count) ya Manukuu';
  }

  @override
  String get checkingDirectPlay =>
      'Inakagua uwezo wa Uchezaji wa Moja kwa Moja...';

  @override
  String get directPlayCapabilityLabel =>
      'Uwezo wa Uchezaji wa Moja kwa Moja: ';

  @override
  String get forced => 'Yaliyolazimishwa';

  @override
  String get transcodeContainerNotSupported =>
      'Muundo wa kontena hauhimiliwi na kicheza.';

  @override
  String get transcodeVideoCodecNotSupported => 'Kodeki ya video haihimiliwi.';

  @override
  String get transcodeAudioCodecNotSupported => 'Kodeki ya sauti haihimiliwi.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Muundo wa manukuu hauhimiliwi (unahitaji kuchomwa).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Wasifu wa sauti hauhimiliwi.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Wasifu wa video hauhimiliwi.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Kiwango cha video hakihimiliwi.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Mwonekano wa video hauhimiliwi na kifaa hiki.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Kina cha biti cha video hakihimiliwi.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Kasi ya fremu ya video haihimiliwi.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Kasi ya biti ya faili inazidi kikomo cha utiririshaji cha kicheza.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Kasi ya biti ya video inazidi kikomo cha utiririshaji.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Kasi ya biti ya sauti inazidi kikomo cha utiririshaji.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Idadi ya chaneli za sauti haihimiliwi.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Kodeki ya sauti ($codec) haiauniwi moja kwa moja.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Dokezo: Ikiwa kipokeaji chako cha sauti au pau ya sauti inaauni $codec, washa Upitishaji wa Sauti kwenye mipangilio ya Sauti.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Idadi ya chaneli za sauti (${channels}ch) inazidi kikomo cha kichezaji.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Dokezo: Rekebisha \'Kiwango cha Juu cha Mikondo ya Sauti\' au upunguzaji wa mikondo mingi ya sauti kwenye mipangilio ya Sauti.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Manukuu ya ASS/SSA yanahitaji ugeuzaji umbizo kwa sababu uchezaji wa moja kwa moja umezimwa.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Dokezo: Washa \'Uchezaji wa Moja kwa Moja wa ASS/SSA\' kwenye mipangilio ya Uchezaji ili kucheza moja kwa moja bila ugeuzaji umbizo.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Manukuu ya PGS yanahitaji ugeuzaji umbizo kwa sababu uchezaji wa moja kwa moja umezimwa.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Dokezo: Washa \'Uchezaji wa Moja kwa Moja wa PGS\' kwenye mipangilio ya Uchezaji ili kucheza moja kwa moja bila ugeuzaji umbizo.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Umbizo la manukuu ($codec) halitumiki moja kwa moja na lazima liunganishwe kwenye video.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Kasi ya biti ya faili ($fileBitrate) inazidi kikomo cha utiririshaji kilichowekwa ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Kasi ya biti ya faili ($fileBitrate) inazidi kikomo cha utiririshaji kilichowekwa kwenye seva ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Dokezo: Ongeza \'Kasi ya Juu ya Biti ya Utiririshaji\' kwenye mipangilio ya Uchezaji ili kuruhusu utiririshaji wa moja kwa moja.';

  @override
  String get transcodeResolutionHint =>
      'Dokezo: Ongeza \'Azimio la Juu Zaidi\' kwenye mipangilio ya Uchezaji ili kuruhusu utiririshaji wa moja kwa moja.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Masafa yanayobadilika ya video (k.m. Dolby Vision / HDR) hayatumiki kwenye skrini hii.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Uchezaji wa moja kwa moja wa tabaka la uboreshaji la Dolby Vision Profile 7 umezimwa.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Dokezo: Washa \'Uchezaji wa Moja kwa Moja wa Dolby Vision Profile 7\' kwenye mipangilio ya Uchezaji ikiwa skrini yako inaauni kipengele hiki.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Ugeuzaji umbizo unapendelewa kama mbadala wa Dolby Vision kulingana na mipangilio ya mtumiaji.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Dokezo: Weka \'Mbadala wa Dolby Vision\' kuwa \'Cheza kama HDR10\' kwenye mipangilio ya Uchezaji ili kuepuka ugeuzaji umbizo.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Skrini iliyounganishwa hairipoti kuwa inaauni HDR au Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Skrini iliyounganishwa haina uwezo wa HDR10 unaohitajika kwa mbadala wa Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Kiwango cha sampuli ya sauti hakiauniwi.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Kina cha biti za sauti hakiauniwi.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Fremu za rejea za video zimezidi vikomo vya kichezaji.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Video ya anamorphic haiauniwi.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Video iliyoingiliana haiauniwi.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Mkondo wa pili wa sauti unahitaji ugeuzaji umbizo.';

  @override
  String get transcodeDirectPlayError =>
      'Uchezaji wa moja kwa moja hautumiki kwa umbizo hili la maudhui.';

  @override
  String get sortServerOrder => 'Mpangilio wa Seva';

  @override
  String get sortAlphabetical => 'Kialfabeti';

  @override
  String get sortReleaseAscending => 'Mpangilio wa Kutolewa (Kupanda)';

  @override
  String get sortReleaseDescending => 'Mpangilio wa Kutolewa (Kushuka)';

  @override
  String get sortCustomDragDrop => 'Maalum (Buruta-na-Dondosha)';

  @override
  String sortCurrent(String option) {
    return 'Panga: $option';
  }

  @override
  String get playlistSortOptions => 'Chaguo za Kupanga Orodha ya Kucheza';

  @override
  String playlistSortPill(String sort) {
    return 'Panga: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Chuja: $filter';
  }

  @override
  String get resetSort => 'Weka Upya Upangaji';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Tazama Tena M$season:K$episode';
  }

  @override
  String get rewatchPlaylist => 'Tazama Tena Orodha ya Kucheza';

  @override
  String get noSubtitlesFound => 'Hakuna manukuu yaliyopatikana.';

  @override
  String get adminControls => 'Vidhibiti vya Msimamizi';

  @override
  String get impellerRendering => 'Injini ya uonyeshaji (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller ni kionyeshi cha kisasa cha GPU cha Flutter kwa uhuishaji laini na mkwaruzo mdogo. Kwenye baadhi ya visanduku vya TV na GPU za zamani inaweza kusababisha hitilafu au video nyeusi; izime ikiwa unaona hayo. Kiotomatiki huchagua chaguo-msingi bora kwa kifaa chako. Anzisha upya Moonfin ili kutumia.';

  @override
  String get impellerAuto => 'Kiotomatiki';

  @override
  String get impellerOn => 'Imewashwa';

  @override
  String get impellerOff => 'Imezimwa';

  @override
  String get impellerRestartTitle => 'Kuanzisha upya kunahitajika';

  @override
  String get impellerRestartMessage =>
      'Moonfin inahitaji kuanzishwa upya ili kubadilisha injini ya uonyeshaji. Funga programu sasa, kisha uifungue tena ili kutumia.';

  @override
  String get impellerCloseNow => 'Funga programu sasa';

  @override
  String get adminRefreshLibrary => 'Onyesha Upya Maktaba';

  @override
  String get adminRefreshAllLibraries => 'Onyesha Upya Maktaba Zote';

  @override
  String get adminRepoSortDateOldest =>
      'Tarehe ya Kuongezwa (Za Zamani Kwanza)';

  @override
  String get adminRepoSortDateNewest => 'Tarehe ya Kuongezwa (Mpya Kwanza)';

  @override
  String get adminRepoSortNameAsc => 'Kialfabeti (A hadi Z)';

  @override
  String get adminRepoSortNameDesc => 'Kialfabeti (Z hadi A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Inapakia Takwimu za Seva... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource =>
      'Linganisha na chanzo';

  @override
  String get imdbTop250Movies => 'Filamu 250 Bora za IMDb';

  @override
  String get imdbTop250TvShows => 'Vipindi 250 Bora vya TV vya IMDb';

  @override
  String get imdbMostPopularMovies => 'Filamu Maarufu Zaidi za IMDb';

  @override
  String get imdbMostPopularTvShows => 'Vipindi Maarufu Zaidi vya TV vya IMDb';

  @override
  String get imdbLowestRatedMovies =>
      'Filamu Zenye Ukadiriaji wa Chini Zaidi za IMDb';

  @override
  String get imdbTopEnglishMovies => 'Filamu Bora za Kiingereza za IMDb';

  @override
  String get addToWatchlist => 'Ongeza kwenye Orodha ya Kutazama';

  @override
  String get removeFromWatchlist => 'Ondoa kwenye Orodha ya Kutazama';

  @override
  String get watchlistUpdateFailed => 'Imeshindwa kusasisha orodha ya kutazama';

  @override
  String get adminSearchParameters => 'Vigezo vya Utafutaji';

  @override
  String get adminCurrentMetadata => 'Metadata ya Sasa';

  @override
  String get adminLabelYear => 'Mwaka';

  @override
  String get adminReplaceImages => 'Badilisha picha zilizopo';

  @override
  String get adminBackToSearch => 'Rudi kwenye Vigezo vya Utafutaji';

  @override
  String get grouping => 'Uwekaji Makundi';

  @override
  String get groupByType => 'Panga Makundi kwa Aina';

  @override
  String get playlistTypes => 'Aina za Orodha za Kucheza';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Video ya Muziki';

  @override
  String get playlistTypeAudio => 'Sauti (Muziki)';

  @override
  String get playlistTypeAudiobook => 'Kitabu cha Sauti';

  @override
  String get playlistTypeBook => 'Kitabu';

  @override
  String get playlistTypePhoto => 'Picha';

  @override
  String get playlistTypeMixed => 'Kilichochanganywa';

  @override
  String get videoPlaylistsSection => 'Orodha za Kucheza za Video';

  @override
  String get musicVideoPlaylistsSection => 'Orodha za Kucheza Video za Muziki';

  @override
  String get audioPlaylistsSection => 'Orodha za Kucheza za Sauti';

  @override
  String get audiobookPlaylistsSection =>
      'Orodha za Kucheza za Vitabu vya Sauti';

  @override
  String get bookPlaylistsSection => 'Orodha za Kucheza za Vitabu';

  @override
  String get photoPlaylistsSection => 'Orodha za Kucheza za Picha';

  @override
  String get mixedPlaylistsSection => 'Orodha za Kucheza Mchanganyiko';

  @override
  String get currentTime => 'Saa ya Sasa';

  @override
  String get playbackTimeDisplay => 'Muda wa Upau wa Maendeleo';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Chagua alama za muda zinazoonekana kuzunguka upau wa maendeleo ya uchezaji.';

  @override
  String get playbackTimeTotal => 'Jumla ya muda';

  @override
  String get playbackTimeRemaining => 'Muda uliobaki';

  @override
  String get playbackTimeEndsAt => 'Inaisha saa';

  @override
  String get playbackTimeElapsed => 'Muda uliopita';

  @override
  String get playbackTimeVideoSection => 'Kicheza Video';

  @override
  String get playbackTimeMusicSection => 'Kicheza Muziki';

  @override
  String get playbackTimeSlotDescription =>
      'Chagua kinachoonyeshwa hapa, au ukifiche.';

  @override
  String get playbackTimeAboveBarLeft => 'Juu ya upau, kushoto';

  @override
  String get playbackTimeAboveBarCenter => 'Juu ya upau, katikati';

  @override
  String get playbackTimeAboveBarRight => 'Juu ya upau, kulia';

  @override
  String get playbackTimeBelowBarLeft => 'Chini ya upau, kushoto';

  @override
  String get playbackTimeBelowBarCenter => 'Chini ya upau, katikati';

  @override
  String get playbackTimeBelowBarRight => 'Chini ya upau, kulia';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Chagua kinachoonyeshwa upande wa kulia wa upau wa maendeleo ya muziki.';

  @override
  String get groupByTitle => 'Panga Makundi kwa';

  @override
  String get groupByDecade => 'Muongo (Mwaka)';

  @override
  String get groupByParentalRating => 'Ukadiriaji wa Wazazi';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Onyesha Alfabeti';

  @override
  String get libraryFolderView => 'Mwonekano wa Folda';

  @override
  String get personalRatingStyle => 'Mtindo wa Ukadiriaji wa Kibinafsi';

  @override
  String get personalRatingThumbs => 'Kupenda / kutopenda';

  @override
  String get personalRatingStars => 'nyota 5';

  @override
  String get personalRatingNumeric => 'Alama ya nambari kati ya 10';

  @override
  String get personalRatingIntervals => 'Hatua za Ukadiriaji';

  @override
  String get personalRatingIntervalWhole => 'Namba Kamili (1)';

  @override
  String get personalRatingIntervalHalf => 'Nusu (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'Robo (0.25)';

  @override
  String get rate => 'Kadiria';

  @override
  String get like => 'Penda';

  @override
  String get dislike => 'Sipendi';

  @override
  String get personalRatingClear => 'Futa ukadiriaji';

  @override
  String get personalRatingRated => 'Imekadiriwa';

  @override
  String get personalRatingMine => 'Ukadiriaji Wangu';

  @override
  String get personalRatingSaveFailed => 'Imeshindwa kuhifadhi ukadiriaji';

  @override
  String get increase => 'Ongeza';

  @override
  String get decrease => 'Punguza';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Inaendelea';

  @override
  String get filterUnreleased => 'Haujatolewa';

  @override
  String get filterTrailers => 'Trela';

  @override
  String get filterExtras => 'Nyongeza';

  @override
  String get filterThemeSongs => 'Nyimbo za Mandhari';

  @override
  String get filterThemeVideos => 'Video za Mandhari';

  @override
  String get source => 'Chanzo';

  @override
  String get years => 'Miaka';

  @override
  String get audioLanguage => 'Lugha ya Sauti';

  @override
  String get subtitleLanguage => 'Lugha ya Manukuu';

  @override
  String get clearFilters => 'Futa Vichujio';

  @override
  String get seerrShortcutsRow => 'Vinjari Seerr';

  @override
  String get seerrReleased => 'Imetolewa';

  @override
  String get seerrMinRating => 'Ukadiriaji wa Chini Zaidi';

  @override
  String get seerrMinVotes => 'Kura za Chini Zaidi';

  @override
  String get seerrOriginalLanguage => 'Lugha Asilia';

  @override
  String get seerrRuntime => 'Muda wa kukimbia';

  @override
  String get seerrStatusReturning => 'Inarejea';

  @override
  String get seerrStatusPlanned => 'Imepangwa';

  @override
  String get seerrStatusInProduction => 'Katika Utayarishaji';

  @override
  String get seerrStatusCanceled => 'Imeghairiwa';

  @override
  String get seerrStatusPilot => 'Kipindi cha Majaribio';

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
  String get subtitleHdrSeparate => 'Mtindo Tofauti wa HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Rangi nyeupe hung\'aa zaidi katika HDR kuliko katika SDR, kwa hivyo mtindo hafifu zaidi hapa huepuka mwangaza mkali';

  @override
  String get subtitleBold => 'Maandishi Mazito';

  @override
  String get subtitleStrokeWidth => 'Unene wa Mpaka wa Maandishi';

  @override
  String get subtitleFont => 'Fonti';

  @override
  String get subtitleFontDescription =>
      'Fonti hupakuliwa kutoka Google Fonts mara ya kwanza unapozichagua';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Imeshindwa kupakua $font';
  }

  @override
  String get subtitleShadow => 'Kivuli cha Maandishi';

  @override
  String get subtitleShadowIntensity => 'Ukoleaji wa Kivuli';

  @override
  String get subtitleShadowOffset => 'Umbali wa Kivuli';

  @override
  String get subtitleShadowBlur => 'Ukungu wa Kivuli';

  @override
  String get scrollSensitivity => 'Unyeti wa Kusogeza';

  @override
  String get scrollSensitivitySubtitle =>
      'Umbali unaosogezwa kwa hatua moja ya gurudumu la kipanya';

  @override
  String get mediaDetailsAndSpoilers =>
      'Maelezo ya Media na Ufichuzi wa Hadithi';

  @override
  String get openTrailersExternally => 'Fungua Vionjo katika Programu ya Nje';

  @override
  String get openTrailersExternallySubtitle =>
      'Vionjo hufunguka katika programu ya YouTube au kivinjari badala ya kichezaji cha ndani';

  @override
  String get hideDetailsMediaDescription => 'Ficha Maelezo ya Maudhui';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Ficha maelezo ya filamu au kipindi.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Badili Mwonekano wa Maelezo ya Maudhui';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Ficha maelezo ya maudhui kwenye kurasa mbalimbali za maelezo.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'Mwonekano wa Maelezo ya Maudhui';

  @override
  String get hideMediaDescriptionMovie => 'Kurasa za Filamu';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Ficha maelezo kwenye kurasa za kina za filamu';

  @override
  String get hideMediaDescriptionShow => 'Kurasa za Mifululizo';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Ficha maelezo kwenye kurasa za kina za mifululizo ya TV';

  @override
  String get hideMediaDescriptionSeason => 'Kurasa za Misimu';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Ficha maelezo kwenye kurasa za kina za misimu';

  @override
  String get hideMediaDescriptionEpisode => 'Kurasa za Vipindi';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Ficha maelezo kwenye kurasa za kina za vipindi, orodha za vipindi vya msimu na droo ya kichezaji';

  @override
  String get hideMediaDescriptionBoxSet => 'Kurasa za Mikusanyiko';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Ficha maelezo kwenye kurasa za mikusanyiko na seti kamili';

  @override
  String get detailUseSeriesThumbnails => 'Tumia Picha Ndogo za Mfululizo';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Badilisha picha ndogo zote kwenye ukurasa wa maelezo wa Classic kwa picha ndogo ya mfululizo';

  @override
  String get minimalistEpisodeDetails => 'Maelezo ya Vipindi vya Mtindo Sahili';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Onyesha maelezo, muda na maendeleo ya kila kipindi kwenye kadi za vipindi za mtindo Sahili.';

  @override
  String get hideHomeMediaDescription => 'Ficha Maelezo ya Maudhui';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Ficha maelezo ya filamu au kipindi.';

  @override
  String get hideHomeWatchProgress => 'Ficha Maendeleo ya Kutazama';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Ficha upau wa maendeleo kwenye mabango ambayo umeanza kuyatazama.';

  @override
  String get hideHomeUnwatchedCount => 'Ficha Idadi ya Visivyotazamwa';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Ficha beji inayoonyesha idadi ya vipindi vilivyosalia kutazamwa.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Endelea Kutazama na Inayofuata';

  @override
  String get setupSkip => 'Ruka usanidi';

  @override
  String get setupNavbarQuestion => 'Urambazaji uwe wapi?';

  @override
  String get setupMediaBarQuestion =>
      'Sehemu ya juu ya skrini yako ya Mwanzo inapaswa kuonekanaje?';

  @override
  String get setupHomeRowsQuestion => 'Safu zako zinapaswa kuonekanaje?';

  @override
  String get setupDetailQuestion =>
      'Filamu au mfululizo unapaswa kuonekanaje unapoufungua?';

  @override
  String get setupTourQuestion => 'Uko tayari. Hapa kuna vingine vilivyomo.';

  @override
  String get setupPlaybackLanguages => 'Lugha za uchezaji';

  @override
  String get setupOptional => 'Hiari';

  @override
  String get setupStyleClassic => 'Klasiki';

  @override
  String get setupStyleModern => 'Kisasa';

  @override
  String get setupRowsClassicHint =>
      'Finyu. Safu zaidi kwenye skrini kwa wakati mmoja.';

  @override
  String get setupRowsModernHint => 'Kadi kubwa zaidi zenye majina chini yake.';

  @override
  String get setupRowsCarouselHint =>
      'Mabango yenye paneli kubwa ya maelezo chini yake.';

  @override
  String get setupDetailClassicHint =>
      'Kila kitu kimepangwa katikati katika safu moja.';

  @override
  String get setupDetailModernHint =>
      'Ya kisinema, yenye vichupo vya waigizaji na maudhui ya ziada.';

  @override
  String get setupStyleSpotlight => 'Mwangaza';

  @override
  String get setupDetailSpotlightHint =>
      'Picha kuu mbele, na kadi ibukizi za waigizaji na maudhui ya ziada.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Skrini nzima, sehemu zikiwa zimepangwa moja chini ya nyingine badala ya vichupo.';

  @override
  String get setupStyleMinimalist => 'Sahili';

  @override
  String get setupDetailMinimalistHint =>
      'Picha, kitufe kimoja cha kucheza na vipindi.';

  @override
  String get setupStyleStage => 'Jukwaa';

  @override
  String get setupDetailStageHint =>
      'Bango mbele, kitufe cha kucheza chini yake na maelezo pembeni yake.';

  @override
  String get setupStylePremiere => 'Onyesho la kwanza';

  @override
  String get setupDetailPremiereHint =>
      'Kichwa katikati juu ya mandharinyuma ya skrini nzima, na vingine vyote chini ya ukurasa.';

  @override
  String get setupStyleQuickLook => 'Mwonekano wa Haraka';

  @override
  String get setupDetailQuickLookHint =>
      'Paneli inayofunguka juu ya skrini uliyokuwapo, ikiwa na kitufe cha kucheza na maelezo ya msingi, na ukurasa kamili unapatikana kwa bonyezo moja tu.';

  @override
  String get setupStyleFrost => 'Barafu';

  @override
  String get setupDetailFrostHint =>
      'Kichwa ndani ya dirisha la kioo juu ya picha yake iliyofifishwa, na vichupo chini ya vitufe.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Vichupo vyenye taa juu ya jina, tiketi ya kucheza, na kila sehemu ya ukurasa ndani ya kichupo chake.';

  @override
  String get marqueeNowShowing => 'Inaonyeshwa sasa';

  @override
  String get marqueeDirectorsWriters => 'Waongozaji na waandishi';

  @override
  String get marqueePartOf => 'Sehemu ya';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes =>
      'Uchezaji wa Moja kwa Moja kwenye kifaa hiki';

  @override
  String get marqueeEpisodeDetails => 'Maelezo ya kipindi';

  @override
  String get marqueeOpenSeason => 'Fungua msimu';

  @override
  String get marqueeNowReading => 'Unasoma sasa';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, kitabu cha $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Sura ya $number kati ya $count';
  }

  @override
  String get marqueePerson => 'Mtu';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Katika kazi $count',
      one: 'Katika kazi 1',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Inakuja hivi karibuni';

  @override
  String get marqueeNotInLibrary => 'Haipo kwenye maktaba yako';

  @override
  String marqueeRequestedOn(String date) {
    return 'Iliombwa $date';
  }

  @override
  String get marqueeArtist => 'Msanii';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vipengele $count',
      one: 'kipengele 1',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'filamu $count',
      one: 'filamu 1',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position kati ya $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count katika maktaba yako';
  }

  @override
  String get marqueeDirectPlayNo => 'Inageuza umbizo kwenye kifaa hiki';

  @override
  String get setupNavbarStyleQuestion => 'Upau wa chini uonekaneje?';

  @override
  String get setupTopNavbarStyleQuestion => 'Upau wa juu unapaswa kuonekanaje?';

  @override
  String get setupSidebarStyleQuestion =>
      'Upau wa pembeni unapaswa kuonekanaje?';

  @override
  String get setupNavbarStyleDockHint =>
      'Upau wa mviringo unaoelea wenye lebo chini ya kila kichupo.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Tafuta inapata kitufe chake, na upau hupungua unaposogeza.';

  @override
  String get setupNavbarStyleStripHint =>
      'Upau wenye upana kamili kando ya ukingo wa chini.';

  @override
  String get setupPickALook => 'Chagua mwonekano';

  @override
  String get setupTourMoreHeader =>
      'Mengi zaidi yanakusubiri kwenye Mipangilio';

  @override
  String get setupTourBulletRequests => 'Maombi ya Seerr';

  @override
  String get setupTourBulletThemes => 'Mandhari maalum';

  @override
  String get setupTourBulletDownloads => 'Vipakuliwa vya nje ya mtandao';

  @override
  String get setupTourBulletMore => 'Na mengine mengi';

  @override
  String setupStepOf(int current, int total) {
    return 'Hatua ya $current kati ya $total';
  }

  @override
  String get setupCurrent => 'Ya Sasa';

  @override
  String get setupMoonbaseTitle => 'Ongeza Moonbase kwenye seva yako';

  @override
  String get setupMoonbaseHint =>
      'Programu-jalizi ya bure ya seva inayofungua vipengele zaidi vya Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase ni bure na inafanya kazi kwenye seva yako. Kupitia hiyo, Moonfin inapata:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Msimamizi wa seva pekee ndiye anayeweza kuisakinisha. Mtumie kiungo hiki.';

  @override
  String get setupMoonbaseManualSteps =>
      'Inahitaji hatua chache kwenye seva yako ili kusakinisha. Zote ziko kwenye kiungo hiki.';

  @override
  String get setupMoonbaseInstalling => 'Inasakinisha Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase imesakinishwa. Itawashwa seva itakapoanzishwa upya, hatua itakayosimamisha chochote kinachocheza sasa.';

  @override
  String get setupMoonbaseRestarting =>
      'Seva inawashwa upya. Moonbase itawashwa ikirudi.';

  @override
  String get moonbaseFeatureSync =>
      'Mipangilio iliyosawazishwa kwenye vifaa vyako';

  @override
  String get moonbaseFeatureRatings => 'Ukadiriaji wa ziada na maoni ya TMDB';

  @override
  String get moonbaseFeatureRows =>
      'Safu maalum kutoka kwenye orodha zako unazozipenda';

  @override
  String get moonbaseFeatureGames =>
      'Michezo ya zamani yenye hifadhi zilizosawazishwa';

  @override
  String get moonbaseFeatureCalendar => 'Kalenda ya yanayokuja';

  @override
  String get moonbaseFeatureCollections =>
      'Mpangilio wako mwenyewe kwa kila mkusanyiko';

  @override
  String get moonbaseFeatureMessages =>
      'Ujumbe kutoka kwa msimamizi wa seva yako';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase haikuweza kusakinishwa. $error';
  }

  @override
  String get setupTvHint =>
      'Juu na chini kutazama awali · OK kuchagua · Rudi mara mbili kuruka';

  @override
  String get setupNavbarTopHint => 'Vichupo juu ya skrini.';

  @override
  String get setupNavbarLeftHint =>
      'Ukanda mwembamba wa aikoni upande wa kushoto.';

  @override
  String get setupNavbarBottomHint =>
      'Vichupo kando ya ukingo wa chini, vinavyofikiwa kwa urahisi na kidole gumba chako.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Picha kubwa yenye jina, maelezo na muhtasari juu yake.';

  @override
  String get setupMediaBarMakdHint =>
      'Picha kubwa ikiongozwa na nembo kubwa ya jina.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Maudhui yakiwa yamepangwa kama migongo ya vitabu, na yaliyoangaziwa yakitazama mbele.';

  @override
  String get setupMediaBarGalleryHint =>
      'Maudhui yaliyoangaziwa yamefunguliwa, na machache yanayofuata yakiwa yamepangwa pembeni yake.';

  @override
  String get setupMediaBarBannerHint =>
      'Bango pana fupi zaidi juu ya safu zako, ili safu zaidi zitoshee kwenye skrini.';

  @override
  String get setupMediaBarAyaHint =>
      'Picha kwanza katika paneli yenye fremu, huku safu zako zikiwa chini yake moja kwa moja.';

  @override
  String get setupMediaBarOffHint =>
      'Hakuna sehemu iliyoangaziwa. Mwanzo hufunguka moja kwa moja kwenye safu zako.';

  @override
  String get runSetupAgain => 'Endesha usanidi tena';

  @override
  String get serverMessages => 'Ujumbe';

  @override
  String get serverMessagesEmpty =>
      'Bado hakuna ujumbe kutoka kwenye seva yako';

  @override
  String get serverMessagesMarkAllRead => 'Weka ujumbe wote kama umesomwa';

  @override
  String get serverMessagesShowButton => 'Onyesha Kitufe cha Ujumbe';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Huongeza kitufe kwenye menyu kwa ajili ya ujumbe uliotumwa na msimamizi wa seva yako';

  @override
  String get showBookDiscoverTab => 'Onyesha Ugunduzi wa Maktaba ya Vitabu';

  @override
  String get showBookDiscoverTabDescription =>
      'Vinjari maudhui kutoka Open Library na LibriVox katika maktaba zako za vitabu na vitabu vya kusikiliza';

  @override
  String get bookFoldersAsSeries => 'Chukulia folda za vitabu kama mifululizo';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Chukulia folda zenye vitabu kama mifululizo badala ya kutegemea metadata ya kila kitabu';

  @override
  String get autoDownloadNewEpisodes => 'Pakua vipindi vipya kiotomatiki';

  @override
  String get autoDownloadStop => 'Simamisha upakuaji wa kiotomatiki';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Hupakua vipindi vipya, hadi $count ambavyo havijatazamwa kwa wakati mmoja',
      one: 'Hupakua vipindi vipya, hadi 1 ambacho hakijatazamwa kwa wakati mmoja',
      zero: 'Hupakua kila kipindi kipya',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Imewashwa • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Viwango vya ubora vilivyogeuzwa umbizo hupakuliwa tu wakati Moonfin imefunguliwa. Ubora halisi hupakuliwa pia chinichini.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Vipakuliwa vilivyogeuzwa umbizo haviwezi kuendelea baada ya kukatizwa na huanza upya tangu mwanzo. Ubora halisi unaweza kuendelea.';

  @override
  String get autoDownloadForegroundOnly =>
      'Hupakuliwa tu wakati Moonfin imefunguliwa';

  @override
  String get autoDownloadQualityTitle => 'Ubora wa upakuaji wa kiotomatiki';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Upakuaji wa kiotomatiki umewashwa kwa $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Upakuaji wa kiotomatiki umesimamishwa kwa $title';
  }

  @override
  String get smartDownloadsSection => 'Upakuaji mahiri';

  @override
  String get smartDownloadsEnable => 'Pakua Vipindi Vinavyofuata';

  @override
  String get smartDownloadsEnableDescription =>
      'Ukimaliza kipindi kwenye kifaa chochote, Moonfin hupakua vipindi vinavyofuata. Vipindi inavyopakua hufutwa vikishatazamwa.';

  @override
  String get smartDownloadsKeepReady => 'Vipindi vya Kubaki Vimepakuliwa';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Huhifadhi vipindi $count vinavyofuata vikiwa vimepakuliwa',
      one: 'Huhifadhi kipindi kinachofuata kikiwa kimepakuliwa',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Vipindi ambavyo tayari vimepakuliwa vinabaki kwenye kifaa chako. Idadi mpya itatumika kwa upakuaji ujao.';

  @override
  String get autoDownloadSection => 'Upakuaji wa kiotomatiki';

  @override
  String get autoDownloadEnable => 'Washa Upakuaji wa Kiotomatiki';

  @override
  String get autoDownloadEnableSubtitle =>
      'Hupakua vipindi vipya vya mifululizo unayoifuatilia. Bado unaweza kupakua vipindi vilivyopo mwenyewe.';

  @override
  String get autoDownloadKeepUnwatched =>
      'Hifadhi Vipindi Ambavyo Havijatazamwa';

  @override
  String get autoDownloadKeepAll => 'Wote';

  @override
  String get autoDownloadDelete => 'Futa Vipindi Vilivyopakuliwa';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Wakati wa kuondoa vipindi vilivyopakuliwa vya mifululizo unayoifuatilia, baada ya kuvitazama';

  @override
  String get removeWatchedDownloads => 'Ondoa Vipakuliwa Vilivyotazamwa';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Wakati wa kuondoa vipindi na filamu ulivyopakua mwenyewe. Ni vile tu utakavyotazama baada ya kuwasha kipengele hiki ndivyo vitakavyoondolewa';

  @override
  String get removeWatchedAsk => 'Niulize';

  @override
  String get deleteFinishedDownloadTitle => 'Futa kipakuliwa hiki?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Umemaliza kutazama $title. Futa kipakuliwa chake ili kupata nafasi, au kihifadhi na usiulizwe tena.';
  }

  @override
  String get notNow => 'Si Sasa';

  @override
  String get keepDownloaded => 'Endelea Kuhifadhi';

  @override
  String get keepDownloadedSubtitle => 'Usiondoe kiotomatiki baada ya kutazama';

  @override
  String get autoDownloadDeleteNever => 'Kamwe';

  @override
  String get autoDownloadDeleteImmediately => 'Mara tu baada ya kutazama';

  @override
  String get autoDownloadDeleteAfterDay => 'Siku 1 baada ya kutazama';

  @override
  String get autoDownloadDeleteAfterWeek => 'Wiki 1 baada ya kutazama';

  @override
  String get autoDownloadBackgroundRefresh => 'Kagua Chinichini';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Ruhusu mfumo ukague vipindi vipya mara kwa mara wakati Moonfin imefungwa';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Kipengele cha Onyesha Upya Programu Chinichini kimezimwa kwa Moonfin. Kiwashe katika Mipangilio ya iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Matumizi ya chinichini yamewekewa vikwazo kwa Moonfin katika Mipangilio ya Android.';

  @override
  String get autoDownloadCheckNow => 'Kagua Sasa';

  @override
  String get autoDownloadChecking => 'Inakagua...';

  @override
  String get autoDownloadNeverChecked => 'Bado haijakaguliwa';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: 'vipindi $queued vimewekwa kwenye foleni',
      one: 'kipindi 1 kimewekwa kwenye foleni',
      zero: 'hakuna jipya',
    );
    return 'Ukaguzi wa mwisho $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Ukaguzi wa mwisho $when haukufaulu: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Mifululizo inayofuatiliwa';

  @override
  String get autoDownloadNoSubscriptions =>
      'Fungua mfululizo kisha chagua \"Pakua vipindi vipya kiotomatiki\" kutoka kwenye menyu yake ya upakuaji';

  @override
  String get autoDownloadRemove => 'Acha kufuatilia';

  @override
  String get autoDownloadStorageFull => 'Hifadhi haitoshi';

  @override
  String get autoDownloadWaitingForWifi => 'Inasubiri WiFi';

  @override
  String get downloadNotificationRunning => 'Inapakua';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Inapakua ($done/$total)';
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
      other: 'Vipakuliwa vimekamilika',
      one: 'Upakuaji umekamilika',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name imehifadhiwa kwa matumizi ya nje ya mtandao';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vipengele $count vimehifadhiwa kwa matumizi ya nje ya mtandao',
      one: 'Kipengele 1 kimehifadhiwa kwa matumizi ya nje ya mtandao',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vipindi $count',
      one: 'kipindi 1',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Upakuaji umeshindikana';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Ujumbe wa mbali';

  @override
  String get serverMessagesNotificationReceived => 'Ujumbe umepokewa';

  @override
  String get downloadStorageLimitReached =>
      'Kikomo cha hifadhi kimefikiwa. Achilia nafasi au ongeza kikomo.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Hifadhi haitoshi: inahitajika $needed, iliyopo $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Hifadhi haitoshi kwa vipindi vipya';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vipindi $count vinasubiri nafasi.',
      one: 'Kipindi cha $name kinahitaji $size.',
    );
    return '$_temp0 Toa nafasi au ongeza kikomo cha upakuaji.';
  }

  @override
  String get pageTransitions => 'Mipito ya Kurasa';

  @override
  String get pageTransitionsSubtitle =>
      'Hurekebisha muda wa kufifia wakati wa kuhama kati ya kurasa';

  @override
  String get navigationSpeed => 'Kasi ya Urambazaji';

  @override
  String get navigationSpeedSubtitle =>
      'Hurekebisha kasi ya kiashiria cha uteuzi kuhama kati ya vipengee na safu mlalo';

  @override
  String get modernCardsTransitionSpeed => 'Kasi ya Mpito ya Kadi za Kisasa';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Hurekebisha kasi ya uhuishaji wakati wa kupanua kadi za kisasa zilizoangaziwa';

  @override
  String get animationSpeedExtraSlow => 'Polepole Zaidi';

  @override
  String get animationSpeedSlow => 'Polepole';

  @override
  String get animationSpeedMedium => 'Kati';

  @override
  String get animationSpeedFast => 'Haraka';

  @override
  String get animationSpeedOff => 'Imezimwa';

  @override
  String get pageTransitionFadeNone => 'Bila Kufifia';

  @override
  String get pageTransitionFadeShort => 'Kufifia Kufupi';

  @override
  String get pageTransitionFadeMedium => 'Kufifia kwa Wastani';

  @override
  String get pageTransitionFadeLong => 'Kufifia Kurefu';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Unyeti wa Kutelezesha Padi ya Kugusa';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Umbali ambao kiashiria cha uteuzi husogea kwa kila mtelezo kwenye padi ya kugusa ya Siri Remote';

  @override
  String get appleTvHomeScreen => 'Skrini ya mwanzo ya Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Kinachoonyeshwa na skrini ya mwanzo ya Apple TV juu ya aikoni ya Moonfin inapochaguliwa. Mpangilio huu hubaki kwenye kifaa hiki.';

  @override
  String get topShelfLatestMedia => 'Maudhui ya hivi karibuni';

  @override
  String get topShelfAppBanner => 'Bango pana la Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Weka Video Mbali na Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Kwenye mkao wa mlalo, eneo la kamera hufunika ukingo mmoja wa skrini. Mpangilio huu huisogeza picha mbali nalo, na huleta mabadiliko tu kwa video pana zinazofika hadi hapo.';

  @override
  String get bottomNavbarStyle => 'Mtindo wa Upau wa Chini';

  @override
  String get bottomNavbarStyleDock => 'Kuelea';

  @override
  String get bottomNavbarStyleSplit => 'Mgawanyo';

  @override
  String get bottomNavbarStyleStrip => 'Ukanda';

  @override
  String get bottomNavbarTabs => 'Vichupo vya Upau wa Chini';

  @override
  String get bottomNavbarTabsDescription =>
      'Bandika hadi vichupo 3 kati ya Mwanzo na Wewe. Vingine vyote viko kwenye kitovu cha upau wa chini.';

  @override
  String get bottomNavbarTabsAutomatic => 'Kiotomatiki';

  @override
  String get bottomNavbarTabsPinned => 'Vilivyobandikwa';

  @override
  String get bottomNavbarTabsAvailable => 'Inapatikana';

  @override
  String get bottomNavbarTabsReset => 'Rejesha kwenye Kiotomatiki';

  @override
  String get bottomNavbarTabsLimit =>
      'Unaweza kubandika hadi vichupo 3. Ondoa kimoja ili ubandike kingine.';

  @override
  String get bottomNavbarTabTurnedOff => 'Kimezimwa chini ya Vitufe';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Katika mtindo wa Mgawanyo, Tafuta huwa na kitufe chake kila wakati.';

  @override
  String get bottomNavbarButtonsNote =>
      'Hivi huamua kitakachoonyeshwa kwenye kitovu cha upau wa chini na vichupo unavyoweza kubandika kwenye upau wa chini. Vichupo ambavyo tayari viko kwenye upau havijaorodheshwa hapa.';

  @override
  String get navYou => 'Wewe';

  @override
  String get cinemaSkipPrerolls => 'Kitufe cha Kuruka cha Hali ya Sinema';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Onyesha kitufe cha Ruka wakati wa vionjo vya Hali ya Sinema, matangazo na video nyingine za awali.';

  @override
  String get detailsPage => 'Ukurasa wa Maelezo';

  @override
  String get storageAndDownloads => 'Hifadhi na Vipakuliwa';

  @override
  String get integrations => 'Ushirikiano';

  @override
  String get settingsSync => 'Usawazishaji wa Mipangilio';

  @override
  String get settingsSyncSubtitle =>
      'Usawazishaji wa programu-jalizi ya Moonbase na wasifu wa ubinafsishaji';

  @override
  String get navigationBar => 'Upau wa Urambazaji';

  @override
  String get homeRows => 'Safu';

  @override
  String get arrangeRows => 'Panga Safu Mlalo';

  @override
  String get arrangeRowsSubtitle =>
      'Washa na uzime safu mlalo na uzisogeze kwa Kushoto na Kulia';

  @override
  String get homeRowsSubtitle =>
      'Washa au zima safu mlalo na ubadilishe mpangilio wake';

  @override
  String get rowOptions => 'Machaguo ya Safu';

  @override
  String get rowOptionsSubtitle => 'Upangaji na maudhui kwa kila safu';

  @override
  String get imageTypePerRow => 'Aina ya Picha kwa Kila Safu Mlalo';

  @override
  String get externalSources => 'Vyanzo vya Nje';

  @override
  String get qualityAndDecoding => 'Ubora na Usimbuaji';

  @override
  String get qualityAndDecodingSubtitle =>
      'Kasi ya biti, ubora wa picha, usimbuaji, HDR, na Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Kuruka na Uchezaji Kiotomatiki';

  @override
  String get advancedPlayback => 'Uchezaji wa Kina';

  @override
  String get advancedPlaybackSubtitle =>
      'Uelekezaji wa kichezaji, vichezaji vya nje, na mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Fungua katika Kichezaji cha Nje';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Geuza Umbizo la Mtiririko: Ubora wa Juu (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Geuza Umbizo la Mtiririko: Ubora wa Wastani (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Geuza Umbizo la Mtiririko: Ubora wa Chini (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Kuingia, msimbo wa PIN, Hali ya Watoto, udhibiti wa wazazi, na usawazishaji wa mipangilio';

  @override
  String get settingsGeneralSubtitle => 'Lugha, saa, uingizaji na utendaji';

  @override
  String get settingsAppearanceSubtitle =>
      'Urambazaji, skrini ya Mwanzo, maktaba, ukurasa wa maelezo na mandhari';

  @override
  String get settingsHomeScreenSubtitle =>
      'Safu, upau wa maudhui, mionekano na vyanzo vya nje';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Uonekano wa maktaba, utaratibu na kurasa za maktaba';

  @override
  String get settingsDetailsPageSubtitle =>
      'Mpangilio, vitufe, sehemu, ukadiriaji na muziki wa mandhari';

  @override
  String get settingsPlaybackSubtitle =>
      'Kichezaji, ubora, sauti, manukuu, kuruka, na utazamaji wa pamoja';

  @override
  String get settingsStorageSubtitle =>
      'Vipakuliwa, mahali pa kuhifadhi, na hifadhi ya muda ya picha';

  @override
  String get settingsServicesSubtitle => 'Seerr na Beji za Mafanikio';

  @override
  String get settingsSignInSection => 'Kuingia';

  @override
  String get settingsFamilySection => 'Familia';

  @override
  String get settingsServersSection => 'Seva';

  @override
  String get settingsLanguageSection => 'Lugha';

  @override
  String get settingsInputSection => 'Uingizaji';

  @override
  String get settingsMotionSection => 'Mwendo';

  @override
  String get settingsContentsSection => 'Yaliyomo';

  @override
  String get settingsLooksSection => 'Mwonekano';

  @override
  String get settingsAudioAndSubtitlesSection => 'Sauti na Manukuu';

  @override
  String get settingsSkippingAndQueueSection => 'Kuruka na Foleni';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay Imewashwa';

  @override
  String get settingsAdvancedSection => 'Ya Kina';

  @override
  String get settingsDecodingAndRenderingSection => 'Usimbuaji na Uonyeshaji';

  @override
  String get settingsAudioStreamSection => 'Mkondo wa Sauti';

  @override
  String get settingsAudioOutputSection => 'Pato la Sauti';

  @override
  String get settingsPassthroughSettingsSection =>
      'Mipangilio ya Upitishaji wa Sauti';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Safu Mlalo za Ukurasa wa Mwanzo wa Seerr';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Safu Maalum za Mwanzo Zilizohifadhiwa';

  @override
  String get settingsRewatchSection => 'Tazama Tena';

  @override
  String get favoritesSwitchViewSection => 'Badili Mwonekano';

  @override
  String get playerSettingsSubtitle =>
      'Vidhibiti, kusogeza muda, vitufe vya kichezaji na hakikisho la kusogeza';

  @override
  String get siloPasswordChangeTitle => 'Chagua Nenosiri Jipya';

  @override
  String get siloPasswordChangeMessage =>
      'Akaunti hii ina nenosiri la muda. Chagua jipya ili kukamilisha kuingia.';

  @override
  String get siloPasswordChangeNew => 'Nenosiri jipya';

  @override
  String get siloPasswordChangeConfirm => 'Thibitisha nenosiri jipya';

  @override
  String get siloPasswordChangeSubmit => 'Badilisha Nenosiri';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tumia angalau herufi $count',
      one: 'Tumia angalau herufi 1',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Nenosiri hilo ni refu mno';

  @override
  String get siloPasswordChangeMismatch => 'Manenosiri hayalingani';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Chagua nenosiri tofauti na lile la muda';

  @override
  String get siloPasswordChangeFailed =>
      'Imeshindikana kubadilisha nenosiri. Jaribu tena.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Akaunti hii ina nenosiri la muda, na seva hii hairuhusu kulibadilisha hapa. Libadilishe kwenye programu ya wavuti ya Silo, kisha uingie tena.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Nenosiri lako limebadilishwa. Ingia kwa nenosiri jipya.';

  @override
  String get siloServerRowSubtitle => 'Kutoka kwenye seva yako';

  @override
  String get playlistSortReleaseDate => 'Tarehe ya Kutolewa';

  @override
  String get playlistSortCriticRating => 'Ukadiriaji wa Wakosoaji';

  @override
  String get playlistSortRuntime => 'Muda wa kukimbia';

  @override
  String get playlistSortLastPlayed => 'Iliyochezwa Mwisho';

  @override
  String get playlistSortPlayCount => 'Idadi ya Uchezaji';

  @override
  String get playlistSortRandom => 'Nasibu';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vinavyotumika',
      one: '1 kinachotumika',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Hakuna nyimbo zinazolingana na vichujio vinavyotumika';

  @override
  String get librarySortPlaylistOrder => 'Mpangilio wa Orodha ya Kucheza';

  @override
  String get librarySortDateAdded => 'Tarehe ya Kuongezwa';

  @override
  String get librarySortDateEpisodeAdded => 'Tarehe ya Kuongezwa kwa Kipindi';

  @override
  String get librarySortParentalRating => 'Ukadiriaji wa Wazazi';

  @override
  String get librarySortMyRating => 'Ukadiriaji Wangu';

  @override
  String get librarySortAlbumArtist => 'Msanii wa Albamu';

  @override
  String get librarySortAlbum => 'Albamu';

  @override
  String get librarySortArtist => 'Msanii';

  @override
  String get librarySortTrackNumber => 'Nambari ya Wimbo';

  @override
  String get librarySortGenre => 'Aina';

  @override
  String get librarySortFoldersFirst => 'Folda Kwanza';

  @override
  String get librarySortLength => 'Urefu';

  @override
  String get homeScreenBackdrop => 'Mandharinyuma ya Skrini ya Mwanzo';

  @override
  String get homeScreenBackdropFullScreen => 'Skrini Nzima';

  @override
  String get homeScreenBackdropCorner => 'Pembe';

  @override
  String get homeScreenBackdropTop => 'Juu';

  @override
  String get detailsScreenBackdrop => 'Mandharinyuma ya Skrini ya Maelezo';

  @override
  String get shuffleBackdrops => 'Changanya Mandharinyuma';

  @override
  String get shuffleBackdropsDescription =>
      'Onyesha mandharinyuma kwa mpangilio wa seva au kwa nasibu';

  @override
  String get backdropDuration => 'Muda wa Mandharinyuma';

  @override
  String get detailsBackdropSize => 'Ukubwa wa Mandharinyuma';

  @override
  String get detailsBackdropFullScreen => 'Skrini Nzima';

  @override
  String get detailsBackdropFit => 'Inafaa';

  @override
  String get libraryBackdrops => 'Mandharinyuma ya Maktaba';

  @override
  String get playbackInfoChannel => 'Kituo';

  @override
  String get playbackInfoProgram => 'Kipindi';

  @override
  String get playbackInfoWhy => 'Sababu';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Ukaguzi wa uoanifu wa seva';

  @override
  String get playbackInfoBitrateUnavailable => 'Kasi ya biti haipatikani';

  @override
  String get playbackInfoQualityLimit => 'Kikomo cha Ubora';

  @override
  String get playbackInfoFrameRate => 'Kiwango cha Fremu';

  @override
  String get playbackInfoDelivery => 'Uwasilishaji';

  @override
  String get playbackInfoFile => 'Faili';

  @override
  String get playbackInfoTechnical => 'Kiufundi';

  @override
  String get playbackInfoDevice => 'Kifaa';

  @override
  String get playbackInfoAudioRoute => 'Njia ya Sauti';

  @override
  String get playbackInfoSurround51 => 'sauti ya mzingo 5.1';

  @override
  String get playbackInfoSurround71 => 'sauti ya mzingo 7.1';

  @override
  String playbackInfoChannelCount(int count) {
    return 'chaneli $count';
  }

  @override
  String get playbackInfoBurnedIn => 'Yamepachikwa kwenye video na seva';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (asili $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (imegeuzwa kutoka $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, imegeuzwa kutoka $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay => 'Inacheza faili asili kama lilivyo.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Seva inafungasha upya faili bila kugeuza umbizo lake.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Seva inasambaza kituo bila kugeuza umbizo lake.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'kichwa cha mtiririko';

  @override
  String get playbackInfoRateSourceMeasured => 'iliyopimwa';

  @override
  String get playbackInfoRateSourceServer => 'seva';

  @override
  String get playbackInfoServerFrameRate => 'Kasi ya Fremu ya Seva';

  @override
  String get playbackInfoScan => 'Utambazaji';

  @override
  String get playbackInfoProgressive => 'Endelevu';

  @override
  String get playbackInfoInterlaced => 'Iliyopishana';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (sehemu zinazojirudia)';

  @override
  String get playbackInfoHdmiOutput => 'Toleo la HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Marekebisho ya Kasi';

  @override
  String get playbackInfoAudioOutput => 'Towe';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Upitishaji wa Sauti ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Imesimbuliwa ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Seva inageuza umbizo la video ili kifaa hiki kiweze kuicheza.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Seva inageuza umbizo la sauti ili kifaa hiki kiweze kuicheza.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Seva inageuza umbizo la video na sauti ili kifaa hiki kiweze kuvicheza.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Seva inageuza umbizo la faili hili ili kifaa hiki kiweze kulicheza.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Seva inageuza umbizo la video ili kubaki chini ya kikomo cha utiririshaji.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Seva inageuza umbizo la sauti ili kubaki chini ya kikomo cha utiririshaji.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Seva inageuza umbizo la video na sauti ili kubaki chini ya kikomo cha utiririshaji.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Seva inageuza umbizo la faili hili ili kubaki chini ya kikomo cha utiririshaji.';

  @override
  String get playbackInfoNoteOffline => 'Inacheza nakala iliyopakuliwa.';

  @override
  String get playbackInfoWhyForced =>
      'Ugeuzaji umbizo umelazimishwa kwenye mipangilio';

  @override
  String get playbackInfoWhyBitrate =>
      'Kasi ya biti inazidi kikomo cha utiririshaji';

  @override
  String get playbackInfoWhyContainer =>
      'Kifaa hiki hakiwezi kucheza aina hii ya faili';

  @override
  String get playbackInfoWhyVideo =>
      'Kifaa hiki hakiwezi kucheza umbizo hili la video';

  @override
  String get playbackInfoWhyHdr =>
      'Kifaa hiki hakiwezi kuonyesha umbizo hili la HDR';

  @override
  String get playbackInfoWhyAudio =>
      'Kifaa hiki hakiwezi kucheza umbizo hili la sauti';

  @override
  String get playbackInfoWhySubtitles =>
      'Manukuu yanapachikwa moja kwa moja kwenye video';

  @override
  String get playbackInfoWhyOther => 'Faili halikuweza kuchezwa moja kwa moja';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate inazidi kikomo cha utiririshaji cha $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Kifaa hiki hakiwezi kufungua mafaili ya $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Kifaa hiki hakiwezi kucheza video ya $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Seva haikuweza kuthibitisha wasifu wa $codec wa mtiririko huu.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Kifaa hiki hakiwezi kucheza video ya $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Kifaa hiki hakiwezi kucheza video ya $codec kiwango cha $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Kifaa hiki hakiwezi kucheza video ya biti $bits';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Kifaa hiki hakiwezi kucheza video ya $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Kifaa hiki hakiwezi kucheza video ya $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Kifaa hiki hakiwezi kucheza video ya interlaced';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Kifaa hiki hakiwezi kucheza video ya anamorphic';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Kifaa hiki hakiwezi kuonyesha $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Kifaa hiki hakiwezi kucheza sauti ya $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Kifaa hiki hakiwezi kucheza $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Kifaa hiki hakiwezi kucheza sauti ya $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Kifaa hiki hakiwezi kucheza sauti ya $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Kifaa hiki hakiwezi kucheza sauti ya biti $bits';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Mkondo wa sauti uko kwenye faili tofauti';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Kifaa hiki kinaweza kucheza mkondo wa kwanza wa sauti pekee';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Manukuu ya $format yanapachikwa moja kwa moja kwenye video';
  }

  @override
  String get playbackInfoDroppedFrames => 'Fremu Zilizorukwa';

  @override
  String get playFromServer => 'Cheza kutoka kwenye Seva';

  @override
  String get settingsApplePlayerUi => 'Kicheza video';

  @override
  String get settingsApplePlayerUiStandard => 'Kawaida';

  @override
  String get settingsApplePlayerUiNative => 'Mtindo asili wa Apple';

  @override
  String get playerTransportPosition => 'Vitufe vya kucheza';

  @override
  String get playerTransportPositionDescription =>
      'Onyesha vitufe vya kucheza, kuruka na kusogeza katikati ya video au kwenye upau wa chini';

  @override
  String get playerTransportOnScreen => 'Kwenye skrini';

  @override
  String get playerTransportDocked => 'Iliyopachikwa';

  @override
  String get incompleteRecording => 'Haijakamilika';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return 'dak $recorded kati ya $expected';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Onyesho kamili limeratibiwa $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Nakala kamili ilirekodiwa $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Hakuna onyesho kamili lililopatikana';

  @override
  String get keepAsComplete => 'Weka kama Imekamilika';

  @override
  String get keptAsComplete => 'Imewekwa kama imekamilika';

  @override
  String get unableToKeepAsComplete => 'Imeshindwa kuweka kama imekamilika';

  @override
  String recordPromptTitle(String name) {
    return 'Rekodi $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Kipindi hiki kilianza dakika $minutes zilizopita, hivyo rekodi itakosa mwanzo.',
      one: 'Kipindi hiki kilianza dakika 1 iliyopita, hivyo rekodi itakosa mwanzo.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Rekodi pia onyesho lijalo ili kupata rekodi kamili?';

  @override
  String get recordPromptSearchLater =>
      'Urekodi pia onyesho lijalo kiotomatiki pindi litakapopatikana, ili upate rekodi kamili?';

  @override
  String get recordPromptNow => 'Sasa';

  @override
  String get recordPromptLater => 'Onyesho lijalo';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'dakika $minutes tayari zimepita hewani',
      one: 'dakika 1 tayari imepita hewani',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Imelinganishwa kwa jina na maelezo pekee. Hakikisha ni kipindi kilekile.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Maelezo yanatofautiana, kwa hivyo huenda hiki ni kipindi tofauti.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Kipindi kilekile (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Tayari imepangwa kurekodiwa';

  @override
  String get recordPromptTomorrow => 'Kesho';

  @override
  String get recordNowOnly => 'Rekodi Sasa Pekee';

  @override
  String recordNowAnd(String when) {
    return 'Rekodi Sasa na $when';
  }

  @override
  String get recordNowAndLater => 'Rekodi Sasa na Onyesho Lijalo';

  @override
  String recordOnlyLater(String when) {
    return 'Rekodi $when Pekee';
  }

  @override
  String get recordLaterShowingOnly => 'Rekodi Onyesho Lijalo Pekee';

  @override
  String get laterShowingOnlyRequested => 'Onyesho lijalo litarekodiwa.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Imeshindwa kuomba onyesho lijalo, kwa hivyo hakuna kitakachorekodiwa.';

  @override
  String get laterShowingRequested =>
      'Kurekodi kumeanza. Onyesho lijalo litarekodiwa pia.';

  @override
  String get unableToRequestLaterShowing =>
      'Kurekodi kumeanza, lakini haikuwezekana kuomba onyesho lijalo.';

  @override
  String get siloCodeSignIn => 'Ingia kwa Msimbo';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Changanua msimbo wa QR kwa simu yako, au tembelea $address kwenye kifaa chochote ulichoingia na uweke msimbo huu:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Weka msimbo huu katika Silo kwenye kifaa ulichoingia:';

  @override
  String get siloCodeSignInOpened =>
      'Msimbo umepatikana. Idhinisha kuingia kwenye kifaa chako kingine.';

  @override
  String get siloCodeSignInDenied => 'Ombi hili la kuingia limekataliwa.';

  @override
  String get siloCodeSignInNewCode => 'Pata Msimbo Mpya';

  @override
  String get siloCodeSignInOff =>
      'Kuingia kwa msimbo kumezimwa kwenye seva hii.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Akaunti hii ina nenosiri la muda. Ingia kwa nenosiri mara moja ili kulibadilisha.';

  @override
  String get siloApproveSignIn => 'Idhinisha Kuingia';

  @override
  String get siloApproveSignInHint =>
      'Msimbo unaoonyeshwa kwenye kifaa kingine';

  @override
  String get siloApproveSignInApprove => 'Idhinisha';

  @override
  String get siloApproveSignInDone => 'Imeidhinishwa. Kifaa kingine kinaingia.';

  @override
  String get siloApproveSignInNoRequest =>
      'Hakuna ombi la kuingia linalosubiri kwa msimbo huo. Ukague, au pata msimbo mpya kwenye kifaa kingine.';

  @override
  String get siloNativeOfferTitle => 'Unganisha na Silo moja kwa moja?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Anwani hii ni huduma ya $serverName inayooana na Jellyfin. Moonfin inaweza kuunganisha na Silo moja kwa moja kwenye $address, ikiwa na vipengele vya Silo vyenyewe.';
  }

  @override
  String get siloNativeOfferUse => 'Tumia Silo';

  @override
  String get siloNativeOfferKeep => 'Baki na Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Seva hii ya Silo inahitaji toleo jipya zaidi la Moonfin. Sasisha Moonfin ili uitumie.';

  @override
  String get siloServerUpdateRequired =>
      'Seva hii ya Silo ni ya zamani sana kwa toleo hili la Moonfin. Sasisha Silo ili uitumie.';

  @override
  String get siloTooManyAttempts => 'Majaribio mengi mno. Jaribu tena baadaye.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Majaribio mengi mno. Jaribu tena baada ya $wait.';
  }

  @override
  String get siloServerBusy =>
      'Seva ina shughuli nyingi au bado inaanza. Jaribu tena baadaye.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Seva ina shughuli nyingi au bado inaanza. Jaribu tena baada ya $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sekunde $count',
      one: 'sekunde 1',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dakika $count',
      one: 'dakika 1',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Uchezaji haupatikani kwenye seva hii ya Silo.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Seva hii ya Silo inahitaji toleo jipya zaidi la Moonfin ili kucheza.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Uchezaji ulimalizwa kwenye seva ya Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Uchezaji ulisimamishwa kwenye seva ya Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN ya $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Fungua';

  @override
  String get siloPinRemember => 'Kumbuka PIN kwenye kifaa hiki';

  @override
  String get siloPinWrong => 'PIN hiyo si sahihi.';

  @override
  String get siloPinLocked =>
      'Umeweka PIN isiyo sahihi mara nyingi mno. Jaribu tena baadaye.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Umeweka PIN isiyo sahihi mara nyingi mno. Jaribu tena baada ya $wait.';
  }

  @override
  String get siloPinFailed => 'PIN haikuweza kukaguliwa. Jaribu tena.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vionjo $count',
      one: 'kionjo 1',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Kionjo $number';
  }

  @override
  String get subtitled => 'Yenye Manukuu';

  @override
  String get rommAccount => 'Akaunti ya RomM';

  @override
  String get rommAccountIntro =>
      'Unganisha akaunti yako ya RomM ili ucheze kutoka kwenye maktaba yako ya RomM na uhifadhi maendeleo yako kwenye RomM.';

  @override
  String get rommLinkAccount => 'Unganisha Akaunti ya RomM';

  @override
  String get rommLinkInstructions =>
      'Ingia kwenye RomM na uweke msimbo huu ili kuunganisha akaunti yako.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Changanua msimbo wa QR kwa simu yako, au tembelea $url';
  }

  @override
  String get rommOpen => 'Fungua RomM';

  @override
  String get rommWaitingForApproval =>
      'Inasubiri uidhinishe msimbo kwenye RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Imeunganishwa kama $username';
  }

  @override
  String get rommLinked => 'Akaunti yako ya RomM imeunganishwa.';

  @override
  String get rommUnlinkNote =>
      'Kutenganisha kunazuia Moonfin kutumia ufunguo wako wa RomM. Ufunguo huo utabaki kwenye RomM hadi utakapouondoa kwenye tokeni zako za API huko.';

  @override
  String get rommUnlink => 'Tenganisha';

  @override
  String get rommLinkExpired =>
      'Msimbo uliisha muda wake kabla haujaidhinishwa. Unganisha tena ili kupata mpya.';

  @override
  String get rommLinkDenied => 'Muunganisho ulikataliwa kwenye RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin haikuweza kuifikia RomM. Jaribu tena baada ya muda mfupi.';

  @override
  String get rommNotAvailable => 'Seva hii haina maktaba ya RomM.';

  @override
  String get rommAccountLoadFailed =>
      'Imeshindikana kupakia akaunti yako ya RomM.';

  @override
  String get reviews => 'Tathmini';

  @override
  String get detailSectionReviews => 'Tathmini';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tathmini $count',
      one: 'tathmini 1',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Soma kwenye TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Kwa anwani, au kwa akaunti ya Plex au Emby Connect';

  @override
  String get addServerChooseHow => 'Chagua jinsi ungependa kuunganisha.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby au Silo kwenye mtandao wako au mtandaoni';

  @override
  String get addServerPlexChoice =>
      'Tumia akaunti yako ya Plex kupata seva zake';

  @override
  String get addServerAddressHelp =>
      'Anwani ileile unayofungua kwenye kivinjari, ikijumuisha mlango.';

  @override
  String get addServerDetectNote =>
      'Inafanya kazi na Jellyfin, Emby na Silo. Anwani ya Plex hufungua ukurasa wa kuingia wa Plex.';

  @override
  String addServerChecking(String address) {
    return 'Inakagua $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Kagua anwani na mlango (port), na uhakikishe kuwa seva inafanya kazi.';

  @override
  String get addServerFound => 'Seva imepatikana';

  @override
  String get addServerFoundNote => 'Endelea ili kuchagua anayeingia.';

  @override
  String get addServerUseDifferentAddress => 'Tumia anwani nyingine';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'wasanii $count',
      one: 'msanii 1',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nyimbo $count',
      one: 'wimbo 1',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'orodha $count za kucheza',
      one: 'orodha 1 ya kucheza',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mara $count',
      one: 'mara 1',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Wasanii Wote';

  @override
  String get libraryZToA => 'Z hadi A';

  @override
  String get musicSortYear => 'Mwaka';

  @override
  String get musicFilter => 'Chuja';

  @override
  String get musicGenreFilterTitle => 'Chuja kwa Aina';

  @override
  String get openAlbum => 'Fungua Albamu';

  @override
  String get openPlaylist => 'Fungua Orodha ya Kucheza';

  @override
  String get allSongsAToZ => 'Nyimbo Zote A hadi Z';

  @override
  String get musicMix => 'Mchanganyiko';

  @override
  String get musicMixEverything => 'Kila Kitu';

  @override
  String get musicMixEverythingSubtitle => 'nyimbo 300 kwa nasibu';

  @override
  String get mostPlayed => 'Zilizochezwa Zaidi';

  @override
  String get musicMixMostPlayedSubtitle => 'Bora zako 100';

  @override
  String get musicMixFreshArrivals => 'Ujio Mpya';

  @override
  String get musicMixFreshArrivalsSubtitle => 'Nyimbo 100 mpya zaidi';

  @override
  String get musicMixRediscover => 'Gundua Tena';

  @override
  String get musicMixRediscoverSubtitle =>
      'Vipendwa ambavyo hujavicheza hivi karibuni';

  @override
  String get musicSortMostAlbums => 'Albamu Nyingi Zaidi';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Kitabu $index kati ya $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vipendwa $count',
      one: 'kipendwa 1',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z hadi A';

  @override
  String get bookSortMostTitles => 'Vitabu Vingi Zaidi';

  @override
  String get bookSurpriseMe => 'Nishangaze';

  @override
  String get bookShuffleAudiobooks => 'Changanya Vitabu vya Sauti';

  @override
  String get bookStartReading => 'Anza Kusoma';

  @override
  String get bookOtherBooks => 'Vitabu Vingine';

  @override
  String get bookDiscoverSearchBooks => 'Tafuta kwenye Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Tafuta kwenye LibriVox';

  @override
  String get bookDiscoverFeatured => 'Iliyoangaziwa';

  @override
  String get bookReaderControlsAutoHide => 'Vidhibiti hujificha kiotomatiki';

  @override
  String get bookReaderControlsStayVisible => 'Vidhibiti hubaki vikionekana';

  @override
  String get settingsLivePreview => 'Onyesho la Awali la Moja kwa Moja';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Huonekana kwenye onyesho la awali la $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Haionekani kwenye onyesho la awali';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Albamu, Wasanii na Orodha za Kucheza za Sauti zote zimezimwa. Ili kuonyesha moja, nenda kwenye Safu, fungua $group chini ya $disabled, kisha uiwashe.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Ili kuona Albamu, Wasanii au Orodha za Kucheza za Sauti kwenye Mwanzo, washa kwanza $setting. Kisha nenda kwenye Safu, fungua $group chini ya $disabled, na uwashe moja.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Safu ya Mikusanyiko imezimwa. Ili kuionyesha, nenda kwenye Safu, fungua $group chini ya $disabled, kisha uiwashe.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Ili kuona safu ya Mikusanyiko kwenye Mwanzo, washa $setting kwanza. Kisha nenda kwenye Safu, fungua $group chini ya $disabled, na uiwashe.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Hali ya Watoto huficha safu hizi kwenye Mwanzo, hivyo mipangilio hii haibadilishi Mwanzo.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Washa safu moja kwenye Safu, chini ya $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Washa $setting, kisha washa safu moja kwenye Safu';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Hali ya Watoto huficha hii kwenye Mwanzo';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Hakuna muziki wa kuonyesha, kwa hivyo Mwanzo haizionyeshi safu hizi.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Hakuna chochote cha kuonyesha kwenye safu hizi, kwa hivyo Mwanzo huziacha nje.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Hakuna mikusanyiko ya kuonyesha, kwa hivyo Mwanzo haiionyeshi safu hii.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Hili hubadilisha tu safu za mkusanyiko mmoja ulioongezwa kwenye Safu. Safu ya Mikusanyiko hubaki vilevile.';

  @override
  String get settingsPreviewSaved => 'Imehifadhiwa';

  @override
  String get smartSearch => 'Utafutaji Mahiri';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Utafutaji Mahiri kwenye $seerr';
  }

  @override
  String get calendar => 'Kalenda';

  @override
  String get showCalendarButton => 'Onyesha Kitufe cha Kalenda';

  @override
  String get showCalendarButtonSubtitle =>
      'Onyesha kalenda ya vipindi na filamu zijazo kwenye upau wa uelekezaji';

  @override
  String get calendarFullCalendar => 'Kalenda kamili';

  @override
  String get calendarUpcoming => 'Vinavyokuja';

  @override
  String get calendarRecentlyAired => 'Vilivyorushwa hewani hivi karibuni';

  @override
  String get calendarRemindMe => 'Nikumbushe';

  @override
  String get calendarReminderSet => 'Kikumbusho kimewekwa';

  @override
  String get calendarReminderFailed => 'Imeshindikana kuhifadhi kikumbusho';

  @override
  String get calendarReadyToWatch => 'Tayari kutazamwa';

  @override
  String get calendarComingUpThisWeek => 'Zinazokuja wiki hii';

  @override
  String get calendarNothingUpcoming => 'Hakuna kinachokuja';

  @override
  String get calendarNothingRecent => 'Hakuna kilichorushwa hivi karibuni';

  @override
  String get calendarEmptyDay => 'Hakuna chochote siku hii';

  @override
  String get calendarStartsIn => 'Inaanza baada ya';

  @override
  String get calendarUnitDays => 'siku';

  @override
  String get calendarUnitHours => 'saa';

  @override
  String get calendarUnitMinutes => 'dak';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day saa $time';
  }

  @override
  String get calendarAllDay => 'Siku nzima';

  @override
  String get calendarBadgeSeriesPremiere => 'Uzinduzi wa mfululizo';

  @override
  String get calendarBadgeSeasonPremiere => 'Msimu mpya';

  @override
  String get calendarBadgeSeasonFinale => 'Tamati';

  @override
  String get calendarBadgeMidseasonFinale => 'Tamati ya nusu msimu';

  @override
  String get calendarBadgeSeriesFinale => 'Mwisho wa mfululizo';

  @override
  String get calendarBadgeNew => 'MPYA';

  @override
  String get calendarStatusInLibrary => 'Kwenye maktaba';

  @override
  String get calendarNotMonitored => 'Haifuatiliwi';

  @override
  String get calendarMovieDetails => 'Maelezo ya filamu';

  @override
  String get calendarProblemAdminsOnly =>
      'Kalenda imetengwa kwa wasimamizi pekee kwenye seva hii.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Msimamizi anahitaji kuingia kwenye Seerr ndani ya Moonfin kabla kalenda haijapakia.';

  @override
  String get calendarProblemNotConfigured =>
      'Hakuna seva ya Sonarr au Radarr iliyounganishwa bado.';

  @override
  String get calendarProblemFailed => 'Imeshindwa kupakia kalenda.';

  @override
  String get calendarSettingsSubtitle =>
      'Mtindo, vichujio na vitendo vya kalenda';

  @override
  String get calendarSettingsView => 'Tazama';

  @override
  String get calendarSettingsStyle => 'Mtindo wa kalenda';

  @override
  String get calendarSettingsStyleDescription =>
      'Kinachofunguliwa na kitufe cha Kalenda. Mwezi mzima unapatikana kwa kitufe kimoja katika mitindo yote miwili.';

  @override
  String get calendarSettingsStyleAgenda => 'Ajenda';

  @override
  String get calendarSettingsStyleCountdown => 'Kuhesabu Muda';

  @override
  String get calendarSettingsWeekStart => 'Wiki inaanza siku ya';

  @override
  String get calendarSettingsWhatShows => 'Vinavyoonyeshwa';

  @override
  String get calendarSettingsScope => 'Onyesha';

  @override
  String get calendarSettingsScopeDescription =>
      'Mifululizo yangu hubakisha mifululizo uliyoiweka kwenye vipendwa au uliyoanza kuitazama';

  @override
  String get calendarSettingsScopeEverything => 'Kila Kitu';

  @override
  String get calendarSettingsScopeMyShows => 'Mifululizo yangu';

  @override
  String get calendarSettingsUnmonitored => 'Jumuisha zisizofuatiliwa';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Orodhesha pia vipindi na filamu ambazo Sonarr na Radarr hazijapangwa kupakua';

  @override
  String get calendarSettingsSpecials => 'Maalum';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Vipindi vya Msimu wa 0, kama vile maudhui ya ziada na vipindi maalum vya sikukuu';

  @override
  String get calendarSettingsBadges => 'Lebo za maonyesho ya kwanza na tamati';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Weka alama kwa maonyesho ya kwanza, tamati na misimu mipya';

  @override
  String get calendarSettingsColorBy => 'Rangi kulingana na';

  @override
  String get calendarSettingsColorByDescription =>
      'Aina hutofautisha vipindi na filamu. Hali huonyesha kilichopo kwenye maktaba yako, kinachokuja au kinachokosekana.';

  @override
  String get calendarSettingsColorByType => 'Aina';

  @override
  String get calendarSettingsImageType => 'Picha ya kadi';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Picha zinazoonekana kwenye safu za Siku Zilizosalia';

  @override
  String get calendarSettingsSpoilerSafe => 'Bila ufichuzi wa hadithi';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Ficha majina na picha za vipindi vya mifululizo ambayo bado hujaifikia';

  @override
  String get calendarSettingsActions => 'Vitendo';

  @override
  String get calendarSettingsSelectAction => 'Kuchagua kipengee';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Kinachofanyika ukibonyeza OK au kugusa kitu kilichopo tayari kwenye maktaba yako';

  @override
  String get calendarSettingsSelectDetails => 'Fungua maelezo';

  @override
  String get calendarSettingsSelectPlay => 'Cheza ikiwa kwenye maktaba';

  @override
  String get calendarSettingsRequestButton => 'Kitufe cha kuomba';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Onyesha kitufe cha ombi la Seerr kwenye filamu na misimu inayokosekana';

  @override
  String get calendarSettingsReminders => 'Vikumbusho';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Onyesha kitufe cha Nikumbushe, kinachotuma arifa filamu au kipindi kinapowasili kwenye maktaba yako';

  @override
  String get calendarRowSeeAll => 'Kadi ya Ona Yote';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Maliza safu zinazokuja kwa kadi inayofungua kalenda';

  @override
  String get showNextAirDate => 'Tarehe ya kurushwa kipindi kijacho mwishoni';

  @override
  String get showNextAirDateSubtitle =>
      'Kipindi kinachofuata kinapokuwa hakipo bado kwenye maktaba yako, kadi ya mwisho wa kipindi huonyesha ni lini kitarushwa';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours imefunguliwa';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bonyeza mara $count zaidi',
      one: 'Bonyeza mara 1 zaidi',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gusa mara $count zaidi',
      one: 'Gusa mara 1 zaidi',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Cheza';

  @override
  String get afterHoursLeaderboards => 'Orodha za Alama za Juu';

  @override
  String get afterHoursTop3 => '3 Bora';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Alama kutoka $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Alama kwenye kifaa hiki';

  @override
  String get afterHoursGameOver => 'Mchezo umekwisha';

  @override
  String afterHoursNewRank(int rank) {
    return 'Nafasi mpya ya #$rank kwenye orodha';
  }

  @override
  String get afterHoursPlayAgain => 'Cheza tena';

  @override
  String get afterHoursBackToArcade => 'Rudi kwenye ukumbi wa michezo';

  @override
  String get afterHoursArcade => 'Michezo';

  @override
  String get afterHoursLandscapeNote => 'Hugeuka kuwa mlalo unapocheza';

  @override
  String get afterHoursTouch => 'Mguso';

  @override
  String get afterHoursNewTag => 'MPYA';

  @override
  String get afterHoursNoScores => 'Bado hakuna alama';

  @override
  String get afterHoursPerfect => 'KAMILIFU';

  @override
  String get afterHoursBoxSet => 'SETI YA DISKI';

  @override
  String get afterHoursBufferRun => 'Mbio za Kupakia';

  @override
  String get afterHoursBufferRunGenre =>
      'Mchezo wa mbio usio na mwisho wenye kugeuza uvutano';

  @override
  String get afterHoursBufferRunPitch =>
      'Mkimbiaji wa skrini ya kupakia hatimaye anapata pa kwenda. Ruka mara mbili na mvutano wa ardhi unamgeuza hadi kwenye dari.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK huruka, tena hewani hugeuza upande. Chini huteleza. Darini Juu na Chini hubadilishana.';

  @override
  String get afterHoursBufferRunTouch =>
      'Gusa kuruka, gusa tena hewani kugeuka. Telezesha upande unaokimbia ili kuserereka.';

  @override
  String get afterHoursFastForward => 'Mbele Haraka';

  @override
  String get afterHoursFastForwardGenre => 'Mchezo wa mbio wa njia tatu';

  @override
  String get afterHoursFastForwardPitch =>
      'Mbio za kasi kwenye njia tatu za ukumbi wa sinema. Ruka vitu vya chini, na ukumbuke mikokoteni ya bisi haimpishi yeyote.';

  @override
  String get afterHoursFastForwardRemote =>
      'Juu na Chini hubadilisha njia. OK huruka.';

  @override
  String get afterHoursFastForwardTouch =>
      'Telezesha juu au chini kubadili njia. Gusa kuruka.';

  @override
  String get afterHoursCableCrawl => 'Mtambao wa Kebo';

  @override
  String get afterHoursCableCrawlGenre => 'Mchezo wa kutambaa kwenye gridi';

  @override
  String get afterHoursCableCrawlPitch =>
      'Ongoza kebo ya HDMI nyuma ya kabati la TV na uiunganishe kwenye mawimbi. Kila mstari wa mawimbi unairefusha.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Vishale hugeuza. Kebo haisimami kamwe.';

  @override
  String get afterHoursCableCrawlTouch => 'Telezesha kugeuka.';

  @override
  String get afterHoursCaseStack => 'Rundo la Makasha';

  @override
  String get afterHoursCaseStackGenre => 'Mchezo wa kurundika wa kitufe kimoja';

  @override
  String get afterHoursCaseStackPitch =>
      'Jenga mnara mrefu kama rafu wa makasha ya Blu-ray, kila moja likiwa ni filamu au kipindi kutoka maktaba yako mwenyewe. Kinachozidi ukingoni hukatwa, kwa hivyo yaweke sawa kabisa.';

  @override
  String get afterHoursCaseStackRemote => 'OK hudondosha kasha.';

  @override
  String get afterHoursCaseStackTouch => 'Gusa popote kuachia.';

  @override
  String get afterHoursPixelPurge => 'Futa Pikseli';

  @override
  String get afterHoursPixelPurgeGenre =>
      'Mchezo wa kuvunja matofali kwa kibao';

  @override
  String get afterHoursPixelPurgePitch =>
      'Usimbaji mbovu umeacha picha imejaa vipande vya miraba vinavyoshuka kidogo kila sekunde. Dundisha kitufe cha kucheza kwenye upau wa kusogeza ili kuvifuta kabla havijaufikia.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Kushoto na Kulia husogeza upau wa kusogeza. Mpira huruka wenyewe.';

  @override
  String get afterHoursPixelPurgeTouch => 'Buruta kusogeza upau.';

  @override
  String get afterHoursHowToPlay => 'Jinsi ya Kucheza';

  @override
  String get afterHoursStart => 'Mwanzo';

  @override
  String get afterHoursBackToGame => 'Rudi Mchezoni';

  @override
  String get afterHoursEnemies => 'Maadui';

  @override
  String get afterHoursObstacles => 'Vizuizi';

  @override
  String get afterHoursPowerups => 'Viongeza Nguvu';

  @override
  String get afterHoursCastShieldLine => 'Ngao inayozuia pigo moja.';

  @override
  String get afterHoursCastPointsLine => 'Pointi 25 kila moja.';

  @override
  String get afterHoursCastLagBat => 'Popo wa Kuchelewa';

  @override
  String get afterHoursCastLagBatLine =>
      'Hushuka usawa wa kichwa. Teleza chini yake.';

  @override
  String get afterHoursCastGremlin => 'Zimwi la Cheche';

  @override
  String get afterHoursCastGremlinLine =>
      'Huruka sakafuni au darini kukujia. Liruke.';

  @override
  String get afterHoursCastCable => 'Mviringo wa Kebo';

  @override
  String get afterHoursCastCableLine =>
      'Uko chini sakafuni au darini. Ruka juu yake.';

  @override
  String get afterHoursCastBanner => 'Bango la Kupakia';

  @override
  String get afterHoursCastBannerLine =>
      'Teleza chini ya kibao. Nguzo yake ni ukuta upande mwingine.';

  @override
  String get afterHoursCastSkipIntro => 'Ruka Utangulizi';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Sekunde tatu za mbio kali zinazovunja chochote.';

  @override
  String get afterHoursCastPopcorn => 'Bisi';

  @override
  String get afterHoursCastRollingReel => 'Rili Huria';

  @override
  String get afterHoursCastRollingReelLine =>
      'Inaviringika haraka kuliko unavyokimbia. Iruke.';

  @override
  String get afterHoursCastUsher => 'Mhudumu';

  @override
  String get afterHoursCastUsherLine =>
      'Anakuelekea na kubadili njia mara moja.';

  @override
  String get afterHoursCastVelvetRope => 'Kamba ya Mahameli';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Ni ya chini. Iruke au badili njia.';

  @override
  String get afterHoursCastPopcornCart => 'Mkokoteni wa Bisi';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Ni mrefu sana kuuruka. Badili njia.';

  @override
  String get afterHoursCastFrontRowPass => 'Pasi ya Safu ya Mbele';

  @override
  String get afterHoursCastMagnet => 'Sumaku';

  @override
  String get afterHoursCastMagnetLine =>
      'Inavuta tiketi kutoka kila njia kwa sekunde 8.';

  @override
  String get afterHoursCastTicket => 'Tiketi';

  @override
  String get afterHoursCastBug => 'Mdudu wa Mwingiliano';

  @override
  String get afterHoursCastBugLine => 'Anazurura bila mpangilio.';

  @override
  String get afterHoursCastTangle => 'Msokoto';

  @override
  String get afterHoursCastTangleLine => 'Unaikimbiza plagi yako polepole.';

  @override
  String get afterHoursCastStatic => 'Tuli';

  @override
  String get afterHoursCastStaticLine =>
      'Seli mfu. Moja hutokea kila ishara ya tatu.';

  @override
  String get afterHoursCastBrick => 'Tofali la Umeme';

  @override
  String get afterHoursCastBrickLine =>
      'Kizuizi cha 2 kwa 2 kila ishara ya tano.';

  @override
  String get afterHoursCastGhost => 'Mzimu';

  @override
  String get afterHoursCastGhostLine =>
      'Sekunde 5 za kupita kila kitu isipokuwa ukingo.';

  @override
  String get afterHoursCastSnip => 'Mkato';

  @override
  String get afterHoursCastSnipLine => 'Unakata kebo nusu kwa pointi za ziada.';

  @override
  String get afterHoursCastSignal => 'Ishara';

  @override
  String get afterHoursCastSignalLine => 'Pointi, na vipande viwili zaidi.';

  @override
  String get afterHoursCastShelfCat => 'Paka wa Rafu';

  @override
  String get afterHoursCastShelfCatLine =>
      'Hupiga kasha linapoingia, likateleza kwa kasi zaidi.';

  @override
  String get afterHoursCastBluCase => 'Kasha la Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'Kichwa kutoka maktaba yako. Sehemu iliyozidi hukatwa.';

  @override
  String get afterHoursCastSteelbook => 'Kasha la Chuma';

  @override
  String get afterHoursCastSteelbookLine =>
      'Kila kasha la kumi. Linateleza kwa kasi zaidi.';

  @override
  String get afterHoursCastPerfect => 'Udondoshaji Kamili';

  @override
  String get afterHoursCastPerfectLine =>
      'Liweke sawasawa na rundo litapanuka kidogo.';

  @override
  String get afterHoursCastBoxSet => 'Seti ya Makasha';

  @override
  String get afterHoursCastBoxSetLine =>
      'Udondoshaji kamili mara 3 mfululizo hulipanua sana.';

  @override
  String get afterHoursCastDeadPixel => 'Pikseli Mfu';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Hushuka kutoka bloki zilizofutwa. Kuinasa hufupisha upau.';

  @override
  String get afterHoursCastMacroblock => 'Bloki Kubwa';

  @override
  String get afterHoursCastMacroblockLine => 'Pigo moja huiondoa.';

  @override
  String get afterHoursCastKeyframe => 'Fremu Kuu';

  @override
  String get afterHoursCastKeyframeLine =>
      'Inahitaji mapigo matatu na kuachia kiongeza nguvu.';

  @override
  String get afterHoursCastHdrLine =>
      'Upau wa kusogeza mpana mara mbili kwa sekunde 8.';

  @override
  String get afterHoursCastBufferNet => 'Bafa';

  @override
  String get afterHoursCastBufferNetLine =>
      'Wavu chini ya upau wa kusogeza unaookoa kosa moja.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Gusa kuruka, tena hewani kugeuza upande. Telezesha upande wako ili kuserereka.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Kushoto na Kulia hutelezesha upau wa kusogeza.';

  @override
  String get remoteMediaNotificationTitle => 'Arifa ya uchezaji wa mbali';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Onyesha vidhibiti vya midia vya mfumo unapotazama kwenye kifaa kingine';

  @override
  String get remoteActivityWatching => 'Unatazama kwenye Moonfin';

  @override
  String get remoteActivityListening => 'Unasikiliza kwenye Moonfin';

  @override
  String get clickpadSeeking => 'Ruhusu Kusogeza kwa Clickpad';

  @override
  String get clickpadSeekingDescription =>
      'Wakati Kushoto, Kulia na kutelezesha kwenye eneo la mguso vinaweza kusogeza. Vinginevyo, kitendo cha kwanza huonyesha vidhibiti.';

  @override
  String get clickpadSeekingControlsVisible => 'Vidhibiti vinapoonekana';

  @override
  String get clickpadSeekingPausedOnly => 'Wakati imesitishwa pekee';

  @override
  String get topNavbarStyle => 'Mtindo wa Upau wa Juu';

  @override
  String get topNavbarStyleClassic => 'Klasiki';

  @override
  String get topNavbarStyleTabline => 'Mstari wa Vichupo';

  @override
  String get topNavbarStyleAtlas => 'Atlasi';

  @override
  String get topNavbarStyleClassicHint => 'Upau wa kawaida';

  @override
  String get topNavbarStyleTablineHint =>
      'Vichupo vya maandishi vyenye mstari wa chini, bila kisanduku';

  @override
  String get topNavbarStyleAtlasHint =>
      'Vichupo hufungua paneli yenye njia za mkato na picha za maudhui';

  @override
  String get sidebarStyle => 'Mtindo wa Upau wa Pembeni';

  @override
  String get sidebarStyleClassic => 'Klasiki';

  @override
  String get sidebarStyleReel => 'Mkanda';

  @override
  String get sidebarStyleMosaic => 'Mozaiki';

  @override
  String get sidebarStyleClassicHint => 'Upau wa pembeni wa kawaida';

  @override
  String get sidebarStyleReelHint =>
      'Gurudumu linalozunguka kati ya sehemu mbalimbali';

  @override
  String get sidebarStyleMosaicHint => 'Paneli ya vigae yenye picha za maktaba';

  @override
  String navContinueIn(String section) {
    return 'Endelea katika $section';
  }

  @override
  String navFeatured(String title) {
    return 'Iliyoangaziwa: $title';
  }

  @override
  String get navOpenMenu => 'Fungua menyu';

  @override
  String get navReelSwipeHint => 'Telezesha kuizungusha, gusa katikati kwenda';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Kwa sababu unapenda $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Kwa Sababu Ulitazama';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Kwa Sababu Ulitazama $title';
  }

  @override
  String get siloSectionForYou => 'Kwa Ajili Yako';

  @override
  String get siloSectionHiddenGems => 'Lulu Zilizofichika';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Zilizokadiriwa Juu katika Maktaba Yako';

  @override
  String get siloSectionNextInYourSeries => 'Inayofuata kwenye Mifululizo Yako';

  @override
  String get siloSectionPickedFromYourHistory =>
      'Zilizochaguliwa kutoka historia yako';

  @override
  String get siloSectionPopularOnServer => 'Maarufu kwenye Seva Hii';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Wenye Wasifu kama Wako Walifurahia';

  @override
  String get siloSectionRandomPicks => 'Machaguo ya Nasibu';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Vitabu vya Sauti Vilivyoongezwa Hivi Karibuni';

  @override
  String get siloSectionRecentlyAddedEbooks =>
      'Vitabu Pepe Vilivyoongezwa Hivi Karibuni';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Vilivyoongezwa Hivi Karibuni katika $library';
  }

  @override
  String get siloSectionRecentlyAddedManga =>
      'Manga Zilizoongezwa Hivi Karibuni';

  @override
  String get siloSectionRecentlyAddedMovies =>
      'Filamu Zilizoongezwa Hivi Karibuni';

  @override
  String get siloSectionRecentlyAddedTv =>
      'Vipindi vya TV Vilivyoongezwa Hivi Karibuni';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Vitabu vya Sauti Vilivyotolewa Hivi Karibuni';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'Vitabu Pepe Vilivyotolewa Hivi Karibuni';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Vipindi Vilivyotolewa Hivi Karibuni katika $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Vilivyotolewa Hivi Karibuni katika $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga =>
      'Manga Zilizotolewa Hivi Karibuni';

  @override
  String get siloSectionRecentlyReleasedMovies =>
      'Filamu Zilizotolewa Hivi Karibuni';

  @override
  String get siloSectionRecommendedForYou => 'Mapendekezo kwa Ajili Yako';

  @override
  String get siloSectionReturningShows => 'Mifululizo Inayorejea';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Klasiki za Krismasi';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Vichekesho vya Krismasi';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Krismasi ya Familia';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Vipendwa vya Krismasi';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Krismasi ya Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Vichekesho vya Mapenzi vya Krismasi';

  @override
  String get siloSectionSeasonalEasterFaith => 'Hadithi za Pasaka';

  @override
  String get siloSectionSeasonalEasterFamily => 'Filamu za Pasaka';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Vipendwa vya Familia';

  @override
  String get siloSectionSeasonalFamilyMovieNight =>
      'Usiku wa Filamu za Familia';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Halloween ya Katuni';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Halloween ya Familia';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Vipendwa vya Halloween';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Hofu ya Halloween';

  @override
  String get siloSectionSeasonalHalloweenTv => 'TV ya Halloween';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Filamu za Mwaka Mpya';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Katuni za Jumamosi Asubuhi';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Vipendwa vya Jumamosi Asubuhi';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Jumamosi Asubuhi za Miaka ya 90';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Filamu za Ireland';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'TV ya Ireland';

  @override
  String get siloSectionSeasonalSummerBlockbusters =>
      'Filamu Kubwa za Majira ya Joto';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Filamu za Kale za Kiangazi';

  @override
  String get siloSectionSeasonalSummerNostalgia =>
      'Kumbukumbu za Majira ya Joto';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Filamu za Sikukuu ya Shukrani';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Vipendwa vya Kufurahisha';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Vipendwa vya Siku ya Wapendanao';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Hadithi za Kale za Mapenzi';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'Tamthilia za Kimapenzi';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Vichekesho vya Mapenzi vya Siku ya Wapendanao';

  @override
  String get siloSectionSeasonalPicks => 'Machaguo ya Msimu';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Bora za $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Machaguo Bora ya Leo';

  @override
  String get siloSectionTopRated => 'Zenye Ukadiriaji wa Juu';

  @override
  String get siloSectionTopRatedMovies => 'Filamu Zilizokadiriwa Juu';

  @override
  String get siloSectionTopRatedTv => 'TV Iliyokadiriwa Juu';

  @override
  String get siloSectionTrendingOnServer => 'Vinavyovuma kwenye Seva';

  @override
  String get siloSectionTrendingThisWeek => 'Vinavyovuma Wiki Hii';

  @override
  String get recordingsScopeMine => 'Zangu';

  @override
  String get recordingsScopeEveryone => 'Wote';

  @override
  String get myRecordings => 'Rekodi Zangu';

  @override
  String get myRecordingsEmpty => 'Rekodi unazopangia ratiba zitaonekana hapa.';

  @override
  String get addToMyRecordings => 'Ongeza kwenye Rekodi Zangu';

  @override
  String get addedToMyRecordings => 'Imeongezwa kwenye Rekodi Zangu';

  @override
  String get addSeriesToMyRecordings => 'Ongeza Mfululizo kwenye Rekodi Zangu';

  @override
  String ownerRecordingOne(String name) {
    return '$name anarekodi hii';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first na $second wanarekodi hii';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Watumiaji wengine $count wanarekodi kipindi hiki',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name pia anasubiri rekodi hii';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first na $second pia wanasubiri rekodi hii';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Watumiaji wengine $count pia wanasubiri rekodi hii',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name pia ana rekodi hii katika Rekodi Zangu. Kughairi kunaisimamisha kwa kila mtu.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first na $second pia wana rekodi hii katika Rekodi Zangu. Kughairi kunaisimamisha kwa kila mtu.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Watumiaji wengine $count pia wana rekodi hii kwenye Rekodi Zangu. Kughairi kutaisimamisha kwa kila mtu.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name pia ana hii kwenye Rekodi Zangu. Kufuta kunaiondoa kwa wote.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first na $second pia wana hii kwenye Rekodi Zangu. Kufuta kunaiondoa kwa wote.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Watumiaji wengine $count pia wana rekodi hii kwenye Rekodi Zangu. Kufuta kutaiondoa kwa kila mtu.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Weka';

  @override
  String get sharedCancelForEveryone => 'Ghairi kwa Wote';

  @override
  String get sharedDeleteForEveryone => 'Futa kwa Wote';

  @override
  String get sharedSeriesChange =>
      'Watumiaji wengine pia wanarekodi mfululizo huu. Mabadiliko yanatumika kwa wote.';

  @override
  String get sharedKeepAsIs => 'Acha Ilivyo';

  @override
  String get sharedChangeForEveryone => 'Badilisha kwa Wote';

  @override
  String get showOriginalTitle => 'Onyesha Jina Asili';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Onyesha jina asili kwenye kurasa za maelezo linapotofautiana na jina lililotafsiriwa';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Onyesha jina asili kwenye vipengele vya maktaba linapotofautiana na jina lililotafsiriwa';

  @override
  String get originalTitleModeOff => 'Imezimwa';

  @override
  String get originalTitleModeReplace => 'Onyesha Jina Asili';

  @override
  String get originalTitleModeSubtitle => 'Onyesha kama Jina Dogo';

  @override
  String get originalTitleModeParentheses => 'Onyesha kwenye Mabano';

  @override
  String get readerLayoutSingle => 'Ukurasa Mmoja';

  @override
  String get readerLayoutTwoPage => 'Kurasa Mbili';

  @override
  String get readerLayoutVertical => 'Wima';

  @override
  String get readerRightToLeft => 'Kulia kwenda kushoto (manga)';

  @override
  String get readerLeftToRight => 'Kushoto kwenda kulia';

  @override
  String get readerThumbnails => 'Picha Ndogo';

  @override
  String get readerHighlight => 'Angazia';

  @override
  String get readerHighlightSaved => 'Angazio limehifadhiwa';

  @override
  String get readerTextSelected => 'Maandishi yamechaguliwa';

  @override
  String get readerSearchInDocument => 'Tafuta kwenye hati';

  @override
  String get readerContents => 'Yaliyomo';

  @override
  String get readerHighlights => 'Yaliyoangaziwa';

  @override
  String get readerNoHighlights => 'Hakuna maandishi yaliyoangaziwa bado';

  @override
  String get readerSettings => 'Mipangilio ya kusoma';

  @override
  String get readerThemeOriginal => 'Asili';

  @override
  String get readerThemePaper => 'Karatasi';

  @override
  String get readerThemeQuiet => 'Kimya';

  @override
  String get readerThemeCalm => 'Utulivu';

  @override
  String get readerThemeNight => 'Usiku';

  @override
  String get readerFontSystem => 'Mfumo';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Panga Pande Zote';

  @override
  String get readerBold => 'Koze';

  @override
  String get readerScroll => 'Tembeza';

  @override
  String get readerInvertColors => 'Geuza rangi';

  @override
  String get readerMarkRead => 'Weka kama Imesomwa';

  @override
  String get readerReload => 'Pakia Upya';

  @override
  String get readerFontBook => 'Kitabu';

  @override
  String get readerLinkFailed => 'Imeshindikana kufungua kiungo hiki';

  @override
  String get readerFitPage => 'Ukurasa Mzima';

  @override
  String get readerFitWidth => 'Upana wa Skrini';

  @override
  String get readerFitHeight => 'Urefu wa Skrini';

  @override
  String get readerZoom => 'Kuza';

  @override
  String get readerReadNextIssue => 'Soma Toleo Linalofuata';

  @override
  String get readerPdfWrongPassword => 'Nenosiri hilo halifungui PDF hii';

  @override
  String get shufflePickBadge => 'NISAIDIE KUCHAGUA';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Swali la $current kati ya $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current kati ya $total';
  }

  @override
  String get shufflePickYourAnswers => 'MAJIBU YAKO';

  @override
  String get shufflePickChange => 'Badilisha';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'SWALI LA $number';
  }

  @override
  String get shufflePickTypeTitle => 'Filamu au mfululizo?';

  @override
  String get shufflePickTypeSub => 'Chagua kimoja, au acha kiwe chochote.';

  @override
  String get shufflePickMovie => 'Filamu';

  @override
  String get shufflePickShow => 'Mfululizo';

  @override
  String get shufflePickEither => 'Chochote';

  @override
  String get shufflePickAnythingGoes => 'Vyovyote ni sawa';

  @override
  String get shufflePickMovieOrShow => 'Filamu au mfululizo';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'filamu $countString',
      one: 'filamu 1',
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
      other: 'mifululizo $countString',
      one: 'mfululizo 1',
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
      other: 'vipengele $countString',
      one: 'kipengele 1',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Maktaba ipi?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Maktaba zenye filamu pekee ndizo zilizoorodheshwa.';

  @override
  String get shufflePickLibrarySubShows =>
      'Maktaba zenye mifululizo pekee ndizo zilizoorodheshwa.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Maktaba zenye filamu au mifululizo pekee ndizo zilizoorodheshwa.';

  @override
  String get shufflePickAllLibraries => 'Maktaba zote';

  @override
  String get shufflePickGenreTitle => 'Una aina yoyote akilini?';

  @override
  String get shufflePickGenreSub => 'Chagua moja, au acha wazi.';

  @override
  String get shufflePickAnyGenre => 'Aina yoyote';

  @override
  String get shufflePickTimeTitle => 'Una muda kiasi gani?';

  @override
  String get shufflePickTimeSub =>
      'Tutachagua filamu zinazoendana na muda wako tu.';

  @override
  String get shufflePickTimeShort => 'Chini ya dakika 90';

  @override
  String get shufflePickTimeShortHint => 'Kitu cha haraka';

  @override
  String get shufflePickTimeNormal => 'Takriban saa 2';

  @override
  String get shufflePickTimeNormalHint => 'Usiku wa kawaida wa filamu';

  @override
  String get shufflePickTimeLong => 'Filamu ndefu';

  @override
  String get shufflePickTimeLongHint => 'Hadithi ndefu zinakaribishwa';

  @override
  String get shufflePickDoesntMatter => 'Haijalishi';

  @override
  String get shufflePickAnyLength => 'Urefu wowote';

  @override
  String get shufflePickSeenTitle => 'Umewahi kuitazama?';

  @override
  String get shufflePickSeenSub =>
      'Chagua vipya, au rudi kwenye kipendwa cha zamani.';

  @override
  String get shufflePickSomethingNew => 'Kitu kipya';

  @override
  String get shufflePickSomethingNewHint => 'Sijaitazama';

  @override
  String get shufflePickRewatch => 'Kutazama tena';

  @override
  String get shufflePickRewatchHint => 'Kipendwa cha zamani';

  @override
  String get shufflePickSeenOrNot => 'Imetazamwa au la';

  @override
  String get shufflePickProgressTitle => 'Kitu kipya au endelea kutazama?';

  @override
  String get shufflePickProgressSub =>
      'Anza mfululizo mpya au endelea na ulioanza.';

  @override
  String get shufflePickStartNew => 'Anza kitu kipya';

  @override
  String get shufflePickStartNewHint => 'Mifululizo ambayo hujaianza';

  @override
  String get shufflePickKeepWatching => 'Endelea kutazama';

  @override
  String get shufflePickKeepWatchingHint => 'Endelea ulipoishia';

  @override
  String get shufflePickNewOrStarted => 'Mpya au ulioanza';

  @override
  String get shufflePickSurprise => 'Nishangaze';

  @override
  String get shufflePickPicked => 'IMECHAGULIWA KWAKO';

  @override
  String get shufflePickClosest => 'ULINGANIFU WA KARIBU ZAIDI';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Hakuna kilicholingana na kila jibu, hivyo chaguo hili halizingatii majibu yako ya $answers.',
      one:
          'Hakuna kilicholingana na kila jibu, hivyo chaguo hili halizingatii jibu lako la $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'kutazama awali';

  @override
  String get shufflePickRelaxProgress => 'kitu kipya au kilichoanza';

  @override
  String get shufflePickRelaxTime => 'muda';

  @override
  String get shufflePickRelaxGenre => 'aina';

  @override
  String get shufflePickRelaxLibrary => 'maktaba';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first na $second';
  }

  @override
  String get shufflePickMoreInfo => 'Maelezo zaidi';

  @override
  String get shufflePickNotThisOne => 'Si hili';

  @override
  String get shufflePickShuffleAgain => 'Changanya tena';

  @override
  String get shufflePickStartOver => 'Anza upya';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Chaguo $current kati ya matokeo $totalString',
      one: 'Chaguo $current kati ya tokeo 1',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'VINAVYOFAA PIA';

  @override
  String get shufflePickInProgress => 'Inaendelea';

  @override
  String get shufflePickNothing => 'Hakuna cha kuchagua';

  @override
  String get shufflePickLoadFailed =>
      'Imeshindikana kupakia kutoka kwenye seva.';

  @override
  String get subtitleSyncTitle => 'Sawazisha na sauti';

  @override
  String get subtitleSyncAction => 'Sawazisha';

  @override
  String get subtitleSyncReset => 'Weka upya muda';

  @override
  String get subtitleSyncOriginalTiming => 'Muda wa awali';

  @override
  String get subtitleSyncHint =>
      'Seva husikiliza sauti na kusogeza manukuu ili yalingane. Kwenye video ndefu hili linaweza kuchukua dakika chache.';

  @override
  String get subtitleSyncQueued => 'Inasubiri seva';

  @override
  String get subtitleSyncAnalyzing => 'Inasikiliza sauti';

  @override
  String get subtitleSyncMatching => 'Inalinganisha manukuu';

  @override
  String get subtitleSyncAlreadySynced =>
      'Manukuu tayari yanalingana na sauti.';

  @override
  String get subtitleSyncNoMatch =>
      'Manukuu haya hayalingani na sauti. Huenda ni ya toleo lingine.';

  @override
  String get subtitleSyncNoAudio => 'Seva haiwezi kusoma sauti ya video hii.';

  @override
  String get subtitleSyncUnavailable =>
      'Seva haiwezi kusawazisha manukuu kwa sasa. Jaribu tena baadaye.';

  @override
  String get subtitleSyncChanged =>
      'Manukuu yalibadilika wakati yakisawazishwa. Jaribu tena.';

  @override
  String get subtitleSyncFailed => 'Manukuu hayakuweza kusawazishwa.';

  @override
  String get subtitleSyncResetDone => 'Muda wa awali umerejeshwa.';

  @override
  String get subtitleSyncError =>
      'Imeshindwa kufikia usawazishaji wa manukuu wa seva.';

  @override
  String get subtitleSyncForbidden =>
      'Akaunti hii haiwezi kusawazisha manukuu.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Imesawazishwa ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Seva bado inasawazisha. Muda mpya utaonekana wakati ujao manukuu yatakapopakiwa.';

  @override
  String get favoriteMoviesRow => 'Filamu Pendwa';

  @override
  String get favoriteSeriesRow => 'Mifululizo Pendwa';

  @override
  String get favoriteEpisodesRow => 'Vipindi Pendwa';

  @override
  String get favoritePeopleRow => 'Watu Pendwa';

  @override
  String get favoriteArtistsRow => 'Wasanii Pendwa';

  @override
  String get favoriteMusicVideosRow => 'Video Pendwa za Muziki';

  @override
  String get favoriteAlbumsRow => 'Albamu Pendwa';

  @override
  String get favoriteSongsRow => 'Nyimbo Pendwa';

  @override
  String get imdbListsTitle => 'Orodha za IMDb';

  @override
  String get imdbListsSubtitle => 'Panga safu za chati za IMDb.';

  @override
  String get tmdbListsTitle => 'Orodha za TMDB';

  @override
  String get tmdbListsSubtitle => 'Panga safu za chati za TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Ufunguo wa API wa TMDB lazima usanidiwe kwenye mipangilio ya Moonbase ili kutumia kipengele hiki.';

  @override
  String get seerrRowsTitle => 'Safu za Seerr';

  @override
  String get seerrRowsSubtitle => 'Sanidi Safu za Ugunduzi za Seerr.';

  @override
  String get customRowsTitle => 'Safu Maalum';

  @override
  String get customRowsSubtitle =>
      'YA KINA: Sanidi safu maalum za Mwanzo kutoka vyanzo mbalimbali.';

  @override
  String get mediaTypeBadgesTitle => 'Beji za aina ya maudhui';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Onyesha lebo za FILAMU / MFULULIZO kwenye kadi za nje za safu ya Mwanzo';

  @override
  String get refreshCustomRowsTitle => 'Onyesha Upya Safu Maalum';

  @override
  String get refreshCustomRowsSubtitle =>
      'Lazimisha usasishaji kamili wa hifadhi za muda za safu maalum.';

  @override
  String get refreshCustomRowsProgressTitle => 'Inaonyesha Upya Safu Maalum';

  @override
  String get refreshCustomRowsProgressBody =>
      'Inaonyesha upya safu zako maalum na kusasisha hifadhi zake za muda...';

  @override
  String get refreshCustomRowsDone => 'Safu zako maalum zimeonyeshwa upya.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Imeshindikana kuonyesha upya safu maalum: $detail';
  }

  @override
  String get rewatchRowTitle => 'Tazama Tena';

  @override
  String get displayRewatchRow => 'Onyesha Safu ya Tazama Tena';

  @override
  String get displayRewatchRowSubtitle =>
      'Onyesha safu ya Tazama Tena katika Sehemu za Mwanzo.';

  @override
  String get rewatchSortDescription =>
      'Chagua njia ya kupanga vipengee vilivyokamilika';

  @override
  String get rewatchSortRecentlyWatched => 'Iliyotazamwa Hivi Karibuni';

  @override
  String get rewatchSortRandom => 'Nasibu';

  @override
  String get rewatchIncludeMovies => 'Jumuisha Filamu';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Onyesha filamu zilizotazamwa katika safu ya kutazama tena';

  @override
  String get rewatchIncludeShows => 'Jumuisha Mifululizo';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Onyesha vipindi vya TV vilivyotazamwa katika safu ya kutazama tena';

  @override
  String get rewatchIncludeCollections => 'Jumuisha Mikusanyiko';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Onyesha mikusanyiko iliyotazamwa katika safu ya kutazama tena';

  @override
  String get homeRowKindCollections => 'Safu ya mikusanyiko';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Safu ya mikusanyiko kutoka $server';
  }

  @override
  String get homeRowKindGenres => 'Safu ya aina';

  @override
  String get homeRowKindPlaylists => 'Safu ya orodha za kucheza';

  @override
  String get homeRowKindAudio => 'Safu ya sauti';

  @override
  String get stillWatchingPromptDescription =>
      'Onyesha kidokezo cha Endelea Kutazama baada ya vipindi X mfululizo.';

  @override
  String get audioRedetectTitle =>
      'Tambua upya na utumie mipangilio inayopendekezwa';

  @override
  String get audioRedetectSubtitle =>
      'Endesha tena utambuzi wa sauti na urejeshe mipangilio inayopendekezwa.';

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
