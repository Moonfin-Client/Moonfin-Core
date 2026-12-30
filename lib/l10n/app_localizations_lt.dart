// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class AppLocalizationsLt extends AppLocalizations {
  AppLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Užpildo serija';

  @override
  String get animeMarkerMixed => 'Mišrus';

  @override
  String get animeMarkerAnimeCanon => 'Anime istorijos dalis';

  @override
  String get animeMarkerMangaCanon => 'Manga istorijos dalis';

  @override
  String get animeMarkerSubbed => 'Su subtitrais';

  @override
  String get animeMarkerDubbed => 'Dubliuotas';

  @override
  String get animeMarkerSubbedAndDubbed => 'Su subtitrais / dubliuotas';

  @override
  String get animeMarkerSubbedShort => 'Sub.';

  @override
  String get animeMarkerDubbedShort => 'Dub.';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Sub./Dub.';

  @override
  String get animeMarkerPending => 'Laukiama';

  @override
  String get animeMarkerRecap => 'Priminimas';

  @override
  String get interfaceLanguage => 'Sąsajos kalba';

  @override
  String get systemLanguageDefault => 'Sistemos numatytoji';

  @override
  String get signIn => 'Prisijungti';

  @override
  String get signingIn => 'Prisijungiama...';

  @override
  String get empty => 'Tuščia';

  @override
  String connectingToServer(String serverName) {
    return 'Jungiamasi prie $serverName';
  }

  @override
  String get quickConnect => 'Greitasis prisijungimas';

  @override
  String get password => 'Slaptažodis';

  @override
  String get username => 'Naudotojo vardas';

  @override
  String get email => 'El. paštas';

  @override
  String get quickConnectInstruction =>
      'Įveskite šį kodą savo serverio žiniatinklio valdymo skydelyje:';

  @override
  String get quickConnectScanHint =>
      'Arba nuskaitykite tai telefonu, kuriame esate prisijungę prie savo serverio';

  @override
  String get quickConnectTapOrScanHint =>
      'Bakstelėkite naršyklėje, kad patvirtintumėte, arba nuskaitykite tai kitu įrenginiu';

  @override
  String get timesUpTitle => 'Laikas baigėsi';

  @override
  String get timesUpMessage => 'Ši paskyra šiuo metu nepasiekiama.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Naudotojo $name paskyra šiuo metu nepasiekiama.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Grįšime po $minutes minučių',
      few: 'Grįšime po $minutes minučių',
      one: 'Grįšime po $minutes minutės',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Vėl galėsite naudoti šiandien $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Vėl galėsite naudoti rytoj $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Vėl galėsite naudoti $day, $time.';
  }

  @override
  String get waitingForAuthorization => 'Laukiama patvirtinimo...';

  @override
  String get back => 'Atgal';

  @override
  String get serverUnavailable => 'Serveris nepasiekiamas';

  @override
  String get loginFailed => 'Prisijungti nepavyko';

  @override
  String get loginForbidden =>
      'Šia paskyra šiuo metu prisijungti negalima. Gali būti, kad dabar ne prieigos valandos, paskyra užrakinta arba išjungta. Bandykite dar kartą vėliau arba kreipkitės į administratorių.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Greitasis prisijungimas nepasiekiamas: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Greitasis prisijungimas nepasiekiamas ($status): $detail';
  }

  @override
  String get whosWatching => 'Kas žiūri?';

  @override
  String get signedInOnThisDevice => 'Prisijungta šiame įrenginyje';

  @override
  String get pinRequired => 'Reikalingas PIN';

  @override
  String get passwordRequired => 'Reikalingas slaptažodis';

  @override
  String continueAsUser(String name) {
    return 'Tęsti kaip $name';
  }

  @override
  String switchToUser(String name) {
    return 'Perjungti į $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Prisijungta kaip $user $server serveryje';
  }

  @override
  String get accountActive => 'Aktyvus';

  @override
  String get profilePictureChange => 'Keisti paveikslėlį';

  @override
  String get profilePictureRemove => 'Pašalinti paveikslėlį';

  @override
  String get profilePictureEditHint => 'Keisti profilio paveikslėlį';

  @override
  String profilePictureUnsupported(String server) {
    return 'Šio paveikslėlio negalima naudoti kaip profilio paveikslėlio serveryje $server';
  }

  @override
  String get profilePictureFailed =>
      'Nepavyko atnaujinti profilio paveikslėlio';

  @override
  String get avatarPickerTitle => 'Pasirinkite avatarą';

  @override
  String get avatarPickerSubtitle =>
      'Tai taps jūsų profilio paveikslėliu šiame serveryje.';

  @override
  String get avatarPickerPeople => 'Žmonės';

  @override
  String get avatarPickerAnimals => 'Gyvūnai';

  @override
  String get avatarPickerUse => 'Naudoti šį avatarą';

  @override
  String get avatarPickerUpdated => 'Profilio paveikslėlis atnaujintas';

  @override
  String get avatarPickerUploadPhoto => 'Įkelti nuotrauką';

  @override
  String get avatarPickerNow => 'Dabar';

  @override
  String get avatarPickerNew => 'Naujas';

  @override
  String get avatarPickerYourPicture => 'Jūsų paveikslėlis dabar';

  @override
  String get avatarPickerKeepCurrent => 'Palikti dabartinį paveikslėlį';

  @override
  String get addUser => 'Pridėti naudotoją';

  @override
  String get selectServer => 'Pasirinkite Serveris';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin versija $version';
  }

  @override
  String get savedServers => 'Išsaugoti serveriai';

  @override
  String get discoveredServers => 'Aptikti serveriai';

  @override
  String get noneFound => 'Nerasta';

  @override
  String get unableToConnectToServer => 'Nepavyko prisijungti prie serverio';

  @override
  String get addServer => 'Pridėti serverį';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'Pašalinti serverį';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Pašalinti „$serverName“ iš jūsų serverių?';
  }

  @override
  String get cancel => 'Atšaukti';

  @override
  String get remove => 'Pašalinti';

  @override
  String get connectToServer => 'Prisijungti prie serverio';

  @override
  String get serverAddress => 'Serverio adresas';

  @override
  String get serverAddressHint => 'https://jusu-serveris.pavizdys.lt';

  @override
  String get connect => 'Prisijungti';

  @override
  String get secureStorageUnavailable => 'Saugi saugykla nepasiekiama';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin negalėjo pasiekti jūsų sistemos raktų pakabuko. Prisijungimas gali būti tęsiamas, tačiau saugi žetonų saugykla gali būti nepasiekiama, kol nebus atrakintas raktų pakabukas.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Programėlės tema';

  @override
  String get detailScreenStyle => 'Išsamios informacijos ekrano stilius';

  @override
  String get detailScreenStyleSubtitle =>
      'Kaip filmas ar serialas atrodo, kai jį atidarote.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Naudojama muzikai, knygoms ir grojaraščiams, kol įjungtas $themeName išdėstymas';
  }

  @override
  String get detailScreenStyleMoonfin => 'Classic';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get detailScreenStyleSpotlight => 'Spotlight';

  @override
  String get spotlightMoreActions => 'Daugiau veiksmų';

  @override
  String get spotlightCastCrewStudios => 'Aktoriai, kūrybinė grupė ir studijos';

  @override
  String get spotlightChaptersExtras => 'Skyriai ir priedai';

  @override
  String get spotlightFileDetails => 'Failo išsami informacija';

  @override
  String get spotlightSimilarRecommendations => 'Panašūs ir rekomendacijos';

  @override
  String get spotlightSeasonsEpisodes => 'Sezonai ir epizodai';

  @override
  String get spotlightMoreEpisodes => 'Daugiau epizodų';

  @override
  String get spotlightFilmography => 'Filmografija';

  @override
  String get spotlightCollectionsCard => 'Kolekcijos';

  @override
  String get spotlightPlaylistOrder => 'Grojaraščio tvarka';

  @override
  String get spotlightMoviesAndShows => 'Filmai ir serialai';

  @override
  String get spotlightSimilarSeerr => 'Panašūs (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Rekomendacijos (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count asmenų',
      few: '$count asmenys',
      one: '$count asmuo',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count faktų',
      few: '$count faktai',
      one: '$count faktas',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count žymų',
      few: '$count žymos',
      one: '$count žyma',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count studijų',
      few: '$count studijos',
      one: '$count studija',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skyrių',
      few: '$count skyriai',
      one: '$count skyrius',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count papildomų priedų',
      few: '$count papildomi priedai',
      one: '$count papildomas priedas',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezonų',
      few: '$count sezonai',
      one: '$count sezonas',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizodų',
      few: '$count epizodai',
      one: '$count epizodas',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmų',
      few: '$count filmai',
      one: '$count filmas',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serialų',
      few: '$count serialai',
      one: '$count serialas',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count takelių',
      few: '$count takeliai',
      one: '$count takelis',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementų',
      few: '$count elementai',
      one: '$count elementas',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albumų',
      few: '$count albumai',
      one: '$count albumas',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolekcijų',
      few: '$count kolekcijos',
      one: '$count kolekcija',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pavadinimų',
      few: '$count pavadinimai',
      one: '$count pavadinimas',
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
  String get quickLookOpenFullPage => 'Atidaryti visą puslapį';

  @override
  String get quickLookBackToClose => 'Atgal, kad uždaryti';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played iš $total';
  }

  @override
  String get expandedTabs => 'Išskleisti skirtukai';

  @override
  String get expandedTabsSubtitle =>
      'Automatiškai rodyti skirtuko turinį naršant skirtukus. Išjunkite, kad kiekvieną skirtuką atidarytumėte ir uždarytumėte rankiniu būdu.';

  @override
  String get showTechnicalDetails => 'Rodyti išsamią techninę informaciją';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Rodyti kodeko, raiškos ir srauto informaciją antraštės santraukoje';

  @override
  String get detailShowFullDate => 'Rodyti visą datą';

  @override
  String get detailShowFullDateSubtitle =>
      'Išsamios informacijos puslapiuose rodyti visą išleidimo arba rodymo datą, o ne tik metus';

  @override
  String get recommendationSystem => 'Rekomendacijų sistema';

  @override
  String get recommendationSystemSubtitle =>
      'Naudokite „Moonfin rekomenduoja“ vietinės bibliotekos algoritmą, „Serverio rekomendacijas“ iš savo medijos serverio arba internetinius TMDb panašumo rodiklius. Pastaba: internetinėms rekomendacijoms reikalinga Seerr integracija.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin rekomenduoja';

  @override
  String get recommendationSystemJellyfin => 'Serveris rekomenduoja';

  @override
  String get recommendationSystemTmdb => 'TMDb panašumas';

  @override
  String get recommendationSystemHybrid => 'Hibridinis';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Taikyti amžiaus cenzo ribą rekomendacijose';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Riboti Moonfin Recommends pasiūlymus pagal pasirinktos medijos amžiaus cenzą';

  @override
  String get interfaceStyle => 'Sąsajos stilius';

  @override
  String get interfaceStyleSubtitle =>
      'Automatinis prisitaiko prie jūsų įrenginio. Pasirinkite Apple arba Material, kad nustatytumėte konkrečią išvaizdą.';

  @override
  String get appIcon => 'Programėlės piktograma';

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
      'Moonfin užsidarys, kad pakeistų savo piktogramą. Vėl atidarykite programėlę naudodami naująją piktogramą.';

  @override
  String get interfaceStyleAutomatic => 'Automatinis';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Sąsajos išdėstymas';

  @override
  String get interfaceLayoutSubtitle =>
      'Pakeisti aptiktą išdėstymą, jei šis įrenginys atpažįstamas neteisingai. Kad pakeitimai įsigaliotų, paleiskite Moonfin iš naujo.';

  @override
  String get interfaceLayoutAutomatic => 'Automatinis';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Darbalaukis';

  @override
  String get interfaceLayoutPhone => 'Telefonas';

  @override
  String get glassQuality => 'Stiklo kokybė';

  @override
  String get oledMode => 'OLED režimas';

  @override
  String get oledModeSubtitle =>
      'Gilina juodą spalvą ir sodrina iliustracijas. Geriausiai tinka OLED ekranams.';

  @override
  String get oledModeSubtle => 'Švelnus';

  @override
  String get oledModeVivid => 'Ryškus';

  @override
  String get glassQualitySubtitle =>
      'Automatinis parenka geriausią stiklo efektą šiam įrenginiui. Visas įjungia tikrą suliejimą; Sumažintas naudoja lengvą stiklą, taupantį GPU energiją.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'Visas';

  @override
  String get glassQualityReduced => 'Sumažintas';

  @override
  String get performanceMode => 'Našumas';

  @override
  String get performanceModeSubtitle =>
      'Automatinis režimas įvertina šį įrenginį ir apriboja tuos, kuriems trūksta atminties: atmintyje laikoma mažiau paveikslėlių, o anonsai rodomi kaip statiniai paveikslėliai. Visiškai įsigalios kitą kartą paleidus.';

  @override
  String get performanceModeAuto => 'Auto';

  @override
  String get performanceModeStandard => 'Standartinis';

  @override
  String get performanceModeReduced => 'Sumažintas';

  @override
  String get rendererMode => 'Atvaizdavimo variklis';

  @override
  String get rendererModeSubtitle =>
      'Automatinis režimas naudoja Impeller įrenginiuose, kurių grafika jį leidžia sklandžiai, o visur kitur Skia. Pasirinkite Skia, jei animacijos ar vaizdo įrašai atrodo neteisingai. Įsigalios kitą kartą paleidus.';

  @override
  String get rendererModeAuto => 'Auto';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Išjungta, nes šiam įrenginiui našumas nustatytas į „Sumažintas“';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Pritaikykite visiškai pasirinktinę temą ir perjunkite Apple arba Material įkvėptą naudotojo sąsają.';

  @override
  String get customThemeTitle => 'Pasirinktinė tema';

  @override
  String get customThemeSubtitle =>
      'Pasirinktinės temos keičia vaizdinius elementus visoje Moonfin programoje. Pasirinkite vieną iš šių parinkčių pagal savo stilių.';

  @override
  String get keyboardStyle => 'Klaviatūros stilius';

  @override
  String get keyboardStyleDescription =>
      'Native naudoja jūsų televizoriaus klaviatūrą. Classic yra originali Moonfin klaviatūra. Glass yra matinio stiklo skydelis su didesniais klavišais. Docked užpildo apatinę ekrano dalį, o tai, ką renkate, rodo virš klavišų.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'Classic';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => 'Docked';

  @override
  String get keyboardSpace => 'tarpas';

  @override
  String get keyboardHoldForAccents =>
      'palaikykite, kad atsirastų raidės su diakritikais';

  @override
  String get keyboardClose => 'uždaryti';

  @override
  String get controller => 'Valdiklis';

  @override
  String get gamepadNavigation => 'Valdymas žaidimų pulteliu';

  @override
  String get gamepadNavigationDescription =>
      'Leiskite prijungtam žaidimų valdikliui perkelti žymeklį ir pasirinkti elementus';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle => 'Originalus švarus Moonfin numatytasis.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave stilius su purpuriniu švytėjimu, žalsvai mėlynu tekstu ir stipresniu chromo kontrastu';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Liquid-glass stilius su plaukiančiu gradiento fonu, apšerkšnijusiais paviršiais ir Apple mėlynos spalvos akcentu';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pikselių stilius su stambia palete, blokiniais rėmeliais, ryškiais šešėliais ir pikselių šriftu';

  @override
  String get embyConnectSignInSubtitle =>
      'Prisijunkite naudodami savo Emby Connect paskyrą';

  @override
  String get emailOrUsername => 'El. paštas arba naudotojo vardas';

  @override
  String get selectAServer => 'Pasirinkite serverį';

  @override
  String get tryAgain => 'Bandyk dar kartą';

  @override
  String get noLinkedServers =>
      'Nėra serverių, susietų su šia Emby Connect paskyra';

  @override
  String get invalidEmbyConnectCredentials =>
      'Neteisingi Emby Connect prisijungimo duomenys';

  @override
  String get invalidEmbyConnectLogin =>
      'Neteisingas Emby Connect naudotojo vardas arba slaptažodis';

  @override
  String get embyConnectExchangeNotSupported =>
      'Serveris nepalaiko Emby Connect mainų';

  @override
  String get embyConnectNetworkError =>
      'Tinklo klaida susisiekiant su Emby Connect arba pasirinktu serveriu';

  @override
  String get signInWithPlex => 'Prisijungti su Plex';

  @override
  String get plexLinkInstructions =>
      'Bet kuriame įrenginyje atidarykite plex.tv/link ir įveskite šį kodą';

  @override
  String get plexOpenLink => 'Atidaryti plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Laukiama, kol patvirtinsite kodą...';

  @override
  String get plexSignInWithPassword => 'Prisijungti su slaptažodžiu';

  @override
  String get plexVerificationCode => 'Patvirtinimo kodas';

  @override
  String get plexNoServers => 'Šioje paskyroje nerasta jokių Plex serverių';

  @override
  String get loadingLinkedServers => 'Įkeliami susieti serveriai...';

  @override
  String get connectingToServerEllipsis => 'Prisijungiama prie serverio...';

  @override
  String get noReachableAddress => 'Nepateiktas pasiekiamas adresas';

  @override
  String get invalidServerExchangeResponse =>
      'Netinkamas atsakymas iš serverio mainų galutinio taško';

  @override
  String unableToConnectTo(String target) {
    return 'Nepavyko prisijungti prie $target';
  }

  @override
  String get exitApp => 'Išeiti iš Moonfin?';

  @override
  String get exitAppConfirmation => 'Ar tikrai norite išeiti?';

  @override
  String get exit => 'Išeiti';

  @override
  String get gameMenu => 'Meniu';

  @override
  String get gamePaused => 'Pristabdyta';

  @override
  String get gameSaveState => 'Išsaugoti būseną';

  @override
  String get games => 'Žaidimai';

  @override
  String get gameLoadState => 'Įkelti būseną';

  @override
  String get gameFastForward => 'Pagreitinti';

  @override
  String get gameOrientation => 'Žaidimo orientacija';

  @override
  String get gameOrientationSubtitle => 'Ekrano orientacija žaidžiant žaidimus';

  @override
  String get landscape => 'Gulsčias';

  @override
  String get portrait => 'Stačias';

  @override
  String get gameEmulatorSettings => 'Emuliatoriaus nustatymai';

  @override
  String get gameNoCoreOptions => 'Šis branduolys neturi keičiamų parinkčių.';

  @override
  String get gameHoldToOpenMenu => 'Palaikykite, kad atidarytumėte meniu';

  @override
  String get gameKeepPlaying => 'Tęsk žaidimą';

  @override
  String get gameSaveAndExit => 'Išsaugoti ir išeiti';

  @override
  String get gameExitGame => 'Išeiti iš žaidimo';

  @override
  String get gameSavingBeforeExit => 'Išsaugoma…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Nepavyko išsaugoti būsenos. Vis dar žaidžiama.';

  @override
  String get gamePlaybackUnsupported =>
      'Šiame įrenginyje žaidimai kol kas nepalaikomas.';

  @override
  String get noHomeRowsLoaded => 'Nepavyko įkelti pagrindinio ekrano eilučių';

  @override
  String get noHomeRowsHint =>
      'Pabandykite atnaujinti arba sumažinti aktyvių pagrindinio ekrano skilčių skaičių.';

  @override
  String get retryHomeRows => 'Bandyti vėl įkelti pagrindinio ekrano eilutes';

  @override
  String get guide => 'Vadovas';

  @override
  String get recordings => 'Įrašai';

  @override
  String get schedule => 'Tvarkaraštis';

  @override
  String get series => 'Serialai';

  @override
  String get noItemsFound => 'Elementų nerasta';

  @override
  String get home => 'Pagrindinis';

  @override
  String get browseAll => 'Naršyti viską';

  @override
  String get genres => 'Žanrai';

  @override
  String get collectionPlaceholder => 'Kolekcijos elementai bus rodomi čia';

  @override
  String get browseByLetter => 'Naršyti pagal raidę';

  @override
  String get alphabeticalBrowsePlaceholder => 'Čia bus rodomas abėcėlės tvarka';

  @override
  String get suggestions => 'Pasiūlymai';

  @override
  String get suggestionsPlaceholder => 'Siūlomi elementai bus rodomi čia';

  @override
  String get failedToLoadLibraries => 'Nepavyko įkelti bibliotekų';

  @override
  String get noLibrariesFound => 'Bibliotekų nerasta';

  @override
  String get library => 'Biblioteka';

  @override
  String get displaySettings => 'Ekrano nustatymai';

  @override
  String get allGenres => 'Visi žanrai';

  @override
  String get noGenresFound => 'Žanrų nerasta';

  @override
  String failedToLoadFolderError(String error) {
    return 'Nepavyko įkelti aplanko: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Šis aplankas tuščias';

  @override
  String itemCountLabel(int count) {
    return 'Elementai: $count';
  }

  @override
  String get failedToLoadFavorites => 'Nepavyko įkelti mėgstamų';

  @override
  String get retry => 'Bandyti dar kartą';

  @override
  String get noFavoritesYet => 'Mėgstamų dar nėra';

  @override
  String get favorites => 'Mėgstami';

  @override
  String totalCountItems(int count) {
    return 'Elementai: $count';
  }

  @override
  String get continuing => 'Tęsinys';

  @override
  String get ended => 'Baigėsi';

  @override
  String get seriesStatusUnreleased => 'Neišleista';

  @override
  String get sortAndFilter => 'Rikiavimas ir filtravimas';

  @override
  String get type => 'Tipas';

  @override
  String get sortBy => 'Rikiuoti pagal';

  @override
  String get display => 'Rodymas';

  @override
  String get imageType => 'Paveikslėlio tipas';

  @override
  String get posterSize => 'Paveikslėlio dydis';

  @override
  String get small => 'Mažas';

  @override
  String get medium => 'Vidutinis';

  @override
  String get large => 'Didelis';

  @override
  String get extraLarge => 'Itin didelis';

  @override
  String get uiScaleGrandparents => 'Seneliai';

  @override
  String get uiScaleGreatGrandparents => 'Proseneliai';

  @override
  String get scrollDirection => 'Slinkimo kryptis';

  @override
  String get scrollDirectionVertical => 'Vertikali';

  @override
  String get scrollDirectionHorizontal => 'Horizontaliai';

  @override
  String libraryGenresTitle(String name) {
    return '$name — žanrai';
  }

  @override
  String get views => 'Peržiūros';

  @override
  String get albums => 'Albumai';

  @override
  String get albumArtists => 'Albumo atlikėjai';

  @override
  String get artists => 'Atlikėjai';

  @override
  String get bookmarks => 'Žymelės';

  @override
  String get noSavedBookmarks => 'Dar nėra išsaugotų šio leidinio žymelių.';

  @override
  String get openBook => 'Atidaryti knygą';

  @override
  String get chapter => 'Skyrius';

  @override
  String get page => 'Puslapis';

  @override
  String get bookmark => 'Žymelė';

  @override
  String get justNow => 'Ką tik';

  @override
  String minutesAgo(int count) {
    return 'prieš $count min.';
  }

  @override
  String hoursAgo(int count) {
    return 'prieš $count val.';
  }

  @override
  String daysAgo(int count) {
    return 'prieš $count d.';
  }

  @override
  String get discoverySubjects => 'Atradimų dalykai';

  @override
  String get apply => 'Taikyti';

  @override
  String get openLink => 'Atidaryti nuorodą';

  @override
  String get scanWithYourPhone => 'Nuskaitykite telefonu';

  @override
  String get audiobookGenres => 'Audioknygų žanrai';

  @override
  String get scrollLeft => 'Slinkite kairėn';

  @override
  String get scrollRight => 'Slinkite dešinėn';

  @override
  String get scrollToTop => 'Slinkti į viršų';

  @override
  String get couldNotLoadGenre => 'Šiuo metu nepavyko įkelti šio žanro.';

  @override
  String get continueReading => 'Skaityti toliau';

  @override
  String get savedHighlights => 'Išsaugoti akcentai';

  @override
  String get continueListening => 'Klausytis toliau';

  @override
  String get listen => 'Klausyk';

  @override
  String get resume => 'Tęsti';

  @override
  String get failedToLoadLibrary => 'Nepavyko įkelti bibliotekos';

  @override
  String get popularNow => 'Populiaru dabar';

  @override
  String get savedForLater => 'Išsaugota Vėliau';

  @override
  String get topListens => 'Populiariausi klausymai';

  @override
  String get unreadDiscoveries => 'Neskaityti atradimai';

  @override
  String get pickUpAgain => 'Paimk dar kartą';

  @override
  String get bookHighlightsDescription =>
      'Jūsų knygos su paryškinimais, mėgstamais elementais ar skaitymo eiga.';

  @override
  String get handPickedFromLibrary => 'Pasirinkta iš jūsų bibliotekos.';

  @override
  String get handPickedFromListeningQueue =>
      'Pasirinkta iš jūsų klausymosi eilės.';

  @override
  String get booksWithHighlights =>
      'Knygos su paryškinimais, mėgstamais elementais ar skaitymo eiga.';

  @override
  String get jumpBackNarration =>
      'Grįžkite į pasakojimą neieškodami savo vietos.';

  @override
  String get unreadBooksReady =>
      'Neskaitytos knygos, paruoštos kitai ramiai valandai.';

  @override
  String get quickAccessFavorites =>
      'Greita prieiga prie knygų, prie kurių nuolat grįžtate.';

  @override
  String get searchAudiobooks => 'Ieškoti audioknygų';

  @override
  String get searchYourLibrary => 'Ieškokite savo bibliotekoje';

  @override
  String get pickUpStory => 'Tęskite istoriją ten, kur sustojote';

  @override
  String get savedPlacesChapters =>
      'Jūsų išsaugotos vietos ir nebaigti skyriai';

  @override
  String authorsCount(int count) {
    return 'Autoriai: $count';
  }

  @override
  String genresCount(int count) {
    return 'Žanrai: $count';
  }

  @override
  String percentCompleted(int percent) {
    return 'Užbaigta $percent%';
  }

  @override
  String get readyWhenYouAre => 'Pasiruošę, kai būsite';

  @override
  String get details => 'Išsami informacija';

  @override
  String get listeningRoom => 'Pasiklausymo kambarys';

  @override
  String get bookmarksAndProgress => 'Žymelės ir eiga';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count pavadinimų išdėstyta naršymui, orientuotam į skaitymą.';
  }

  @override
  String get titles => 'Pavadinimai';

  @override
  String get allTitles => 'Visi pavadinimai';

  @override
  String get authors => 'Autoriai';

  @override
  String get browseByAuthor => 'Naršyti pagal autorių';

  @override
  String get browseByGenre => 'Naršyti pagal žanrą';

  @override
  String get discover => 'Atrask';

  @override
  String get noBookmarkedItems => 'Dar nėra pažymėtų elementų';

  @override
  String get nothingMatchesSection =>
      'Kol kas niekas neatitinka šios skilties. Išbandykite kitą skirtuką arba grįžkite, kai baigsis bibliotekos sinchronizavimas.';

  @override
  String get audiobooks => 'Audioknygos';

  @override
  String noLabelFound(String label) {
    return '$label nerasta';
  }

  @override
  String get folder => 'Aplankas';

  @override
  String get filters => 'Filtrai';

  @override
  String get readingStatus => 'Skaitymo būsena';

  @override
  String get playedStatus => 'Atkūrimo būsena';

  @override
  String get readStatus => 'Skaityti';

  @override
  String get watched => 'Žiūrėtas';

  @override
  String get unread => 'Neskaityta';

  @override
  String get unwatched => 'Nežiūrėtas';

  @override
  String get seriesStatus => 'Serialo būsena';

  @override
  String get allLibraries => 'Visos bibliotekos';

  @override
  String get books => 'Knygos';

  @override
  String get latestBooks => 'Naujausios knygos';

  @override
  String get latestAudiobooks => 'Naujausios audioknygos';

  @override
  String get latestComics => 'Naujausi komiksai';

  @override
  String get comics => 'Komiksai';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knygų',
      few: '$count knygos',
      one: '$count knyga',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Knyga';

  @override
  String get bookFormatAudiobook => 'Audioknyga';

  @override
  String get bookFormatComic => 'Komiksas';

  @override
  String get noBooksFound => 'Knygų nerasta';

  @override
  String get noBooksFoundDescription =>
      'Šioje bibliotekoje dar nėra knygų, audioknygų ar komiksų.';

  @override
  String bookPercentRead(int percent) {
    return 'Perskaityta $percent%';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Liko $time';
  }

  @override
  String get bookHeroRead => 'Skaityti';

  @override
  String get bookHeroListen => 'Klausyti';

  @override
  String get author => 'Autorius';

  @override
  String get unknownAuthor => 'Nežinomas autorius';

  @override
  String get uncategorized => 'Neįtraukta į kategorijas';

  @override
  String get overview => 'Apžvalga';

  @override
  String get noLibrivoxDescription =>
      'LibriVox dar nepateikė šio pavadinimo aprašymo.';

  @override
  String get readers => 'Skaitytojai';

  @override
  String get openLinks => 'Atidaryti nuorodas';

  @override
  String get librivoxPage => '„LibriVox“ puslapis';

  @override
  String get internetArchive => 'Interneto archyvas';

  @override
  String get rssFeed => 'RSS tiekimas';

  @override
  String get downloadZip => 'Parsisiųsti Zip';

  @override
  String sectionCountLabel(int count) {
    return 'Skiltys: $count';
  }

  @override
  String firstPublished(int year) {
    return 'Pirmą kartą išleista $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Iš Open Library kol kas nėra šio pavadinimo apžvalgos.';

  @override
  String get subjects => 'Dalykai';

  @override
  String get all => 'Visi';

  @override
  String booksCount(int count) {
    return 'Knygos: $count';
  }

  @override
  String get couldNotLoadSubject => 'Šiuo metu nepavyko įkelti šios temos.';

  @override
  String get audiobookDetails => 'Audioknygos išsami informacija';

  @override
  String authorsCountTitle(int count) {
    return 'Autoriai: $count';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audioknygų',
      few: '$count audioknygos',
      one: '$count audioknyga',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Takelių sąrašas';

  @override
  String get itemListPlaceholder => 'Čia bus rodomas elementų sąrašas';

  @override
  String get failedToLoad => 'Nepavyko įkelti';

  @override
  String get delete => 'Ištrinti';

  @override
  String get save => 'Išsaugoti';

  @override
  String get moreLikeThis => 'Daugiau panašių';

  @override
  String get castAndCrew => 'Aktoriai ir kūrėjai';

  @override
  String get collection => 'Kolekcija';

  @override
  String get episodes => 'Epizodai';

  @override
  String get nextUp => 'Kitas';

  @override
  String get seasons => 'Sezonai';

  @override
  String get chapters => 'Skyriai';

  @override
  String get features => 'Savybės';

  @override
  String get movies => 'Filmai';

  @override
  String get musicVideos => 'Muzikiniai vaizdo klipai';

  @override
  String get other => 'Kita';

  @override
  String get discography => 'Diskografija';

  @override
  String get similarArtists => 'Panašūs menininkai';

  @override
  String get tableOfContents => 'Turinys';

  @override
  String get tracklist => 'Takelių sąrašas';

  @override
  String discNumber(int number) {
    return '$number diskas';
  }

  @override
  String get biography => 'Biografija';

  @override
  String get authorDetails => 'Išsami informacija apie autorių';

  @override
  String get noOverviewAvailable => 'Dar nėra šio pavadinimo apžvalgos.';

  @override
  String get noBiographyAvailable => 'Nėra šio autoriaus biografijos.';

  @override
  String get unableToLoadAuthorDetails =>
      'Šiuo metu nepavyko įkelti išsamios autoriaus informacijos.';

  @override
  String published(int year) {
    return 'Išleista $year';
  }

  @override
  String get publicationDateUnknown => 'Išleidimo data nežinoma';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezonų',
      few: '$count sezonai',
      one: '$count sezonas',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Baigsis $time';
  }

  @override
  String get items => 'Elementai';

  @override
  String get extras => 'Priedai';

  @override
  String get additionalParts => 'Papildomos dalys';

  @override
  String get behindTheScenes => 'Užkulisiai';

  @override
  String get deletedScenes => 'Iškirptos scenos';

  @override
  String get featurettes => 'Apžvalginiai filmukai';

  @override
  String get interviews => 'Interviu';

  @override
  String get scenes => 'Scenos';

  @override
  String get shorts => 'Trumpametražiai filmai';

  @override
  String get trailers => 'Anonsai';

  @override
  String timeRemaining(String time) {
    return 'Liko $time';
  }

  @override
  String endsIn(String time) {
    return 'Baigsis po $time';
  }

  @override
  String get view => 'Žiūrėti';

  @override
  String get resumeReading => 'Tęsti skaitymą';

  @override
  String get read => 'Skaityti';

  @override
  String resumeFrom(String position) {
    return 'Tęsti nuo $position';
  }

  @override
  String get play => 'Leisti';

  @override
  String get startOver => 'Pradėti iš naujo';

  @override
  String get restart => 'Paleisti iš naujo';

  @override
  String get readOffline => 'Skaitykite neprisijungę';

  @override
  String get playOffline => 'Leisti neprisijungus';

  @override
  String get audio => 'Garsas';

  @override
  String get subtitles => 'Subtitrai';

  @override
  String get version => 'Versija';

  @override
  String get cast => 'Transliuoti';

  @override
  String get castMembers => 'Aktoriai';

  @override
  String get trailer => 'Anonsas';

  @override
  String get finished => 'Baigta';

  @override
  String get favorited => 'Mėgstama';

  @override
  String get favorite => 'Mėgstamas';

  @override
  String get playlist => 'Grojaraštis';

  @override
  String get downloaded => 'Atsisiųsta';

  @override
  String get finalizingDownload => 'Baigiama…';

  @override
  String get queuedDownload => 'Eilėje';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dar $count eilėje',
      few: 'dar $count eilėje',
      one: 'dar $count eilėje',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Atsisiųsti viską';

  @override
  String get download => 'Atsisiųsti';

  @override
  String get deleteDownloaded => 'Ištrinti atsisiųstas';

  @override
  String get goToSeries => 'Eiti į serialą';

  @override
  String get goToAlbum => 'Eiti į albumą';

  @override
  String get goToArtist => 'Eiti į atlikėją';

  @override
  String get goToAlbumOrArtist => 'Atidaryti albumą arba atlikėją';

  @override
  String get editMetadata => 'Redaguoti metaduomenis';

  @override
  String get less => 'Mažiau';

  @override
  String get more => 'Daugiau';

  @override
  String get deleteItem => 'Ištrinti elementą';

  @override
  String get deletePlaylist => 'Ištrinti grojaraštį';

  @override
  String get deletePlaylistMessage => 'Ištrinti šį grojaraštį iš serverio?';

  @override
  String get deleteItemMessage => 'Ištrinti šį elementą iš serverio?';

  @override
  String get failedToDeletePlaylist => 'Nepavyko ištrinti grojaraščio';

  @override
  String get failedToDeleteItem => 'Nepavyko ištrinti elemento';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Ištrynimo operacija nepavyko dėl šios klaidos: $error';
  }

  @override
  String get renamePlaylist => 'Pervardyti grojaraštį';

  @override
  String get playlistName => 'Grojaraščio pavadinimas';

  @override
  String get deleteDownloadedAlbum => 'Ištrinti atsisiųstą albumą';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Ištrinti atsisiųstus „$title“ takelius?';
  }

  @override
  String get downloadedTracksDeleted => 'Atsisiųsti takeliai ištrinti';

  @override
  String get downloadedTracksDeleteFailed =>
      'Kai kurių atsisiųstų takelių nepavyko ištrinti';

  @override
  String get noTracksLoaded => 'Nėra įkeltų takelių';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel neįkelta';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Atsisiunčiama $title ($count elem.)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Ar tikrai norite ištrinti „$name“ iš serverio? Šio veiksmo atšaukti nepavyks.';
  }

  @override
  String get itemDeleted => 'Elementas ištrintas';

  @override
  String get noPlayableTrailerFound => 'Nerasta jokio paleidžiamo anonso.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Nepalaikomas knygos formatas: .$extension';
  }

  @override
  String get audioTrack => 'Garso takelis';

  @override
  String get noOtherAudioTracks => 'Daugiau garso takelių nėra';

  @override
  String get subtitleTrack => 'Subtitrų takelis';

  @override
  String get none => 'Nėra';

  @override
  String get downloadSubtitlesLabel => 'Parsisiųsti subtitrus...';

  @override
  String get searchOpenSubtitlesPlugin => 'Ieškoti naudojant OpenSubtitles';

  @override
  String get downloadSubtitles => 'Atsisiųsti subtitrus';

  @override
  String get searchingSubtitles => 'Ieškoma subtitrų…';

  @override
  String get fetchingSubtitles => 'Įkeliami subtitrai';

  @override
  String get downloadingSubtitle => 'Atsisiunčiami subtitrai…';

  @override
  String get selectedSubtitleInvalid => 'Pasirinkti subtitrai netinkami.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtitrai atsisiųsti ir pasirinkti: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtitrai atsisiųsta. Gali užtrukti, kol jis pasirodys, kol Jellyfin atnaujins elementą.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Nuotolinių subtitrų ($language) nerasta.';
  }

  @override
  String get selectVersion => 'Pasirinkite Versija';

  @override
  String versionNumber(int number) {
    return '$number versija';
  }

  @override
  String get downloadAllQuality => 'Atsisiųsti viską – kokybė';

  @override
  String get downloadQuality => 'Atsisiuntimo kokybė';

  @override
  String get downloadQualityHigh => 'Aukšta';

  @override
  String get downloadQualityMedium => 'Vidutinė';

  @override
  String get downloadQualityLow => 'Žema';

  @override
  String get downloadQualityMobile => 'Mobilusis';

  @override
  String get originalFileNoReencoding => 'Originalus failas, be perkodavimo';

  @override
  String get originalFilesNoReencoding => 'Originalūs failai, be perkodavimo';

  @override
  String get noEpisodesLoaded => 'Epizodų neįkelta';

  @override
  String get downloadScopeTitle => 'Ką atsisiųsti';

  @override
  String get downloadAllEpisodes => 'Visi epizodai';

  @override
  String get downloadUnwatchedEpisodes => 'Visi nežiūrėti epizodai';

  @override
  String get downloadAllMovies => 'Visi filmai';

  @override
  String get downloadUnwatchedMovies => 'Visi neperžiūrėti filmai';

  @override
  String get downloadAllItems => 'Visi elementai';

  @override
  String get downloadUnwatchedItems => 'Visi neperžiūrėti elementai';

  @override
  String get downloadScopeLoading => 'Įkeliami elementai...';

  @override
  String get downloadScopeLoadFailed =>
      'Nepavyko įkelti elementų atsisiuntimui';

  @override
  String downloadEstimateTotal(String size) {
    return 'Iš viso ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received iš $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/sek.';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'Iš viso $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return 'Nežinoma: $count';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Atsisiunčiama $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Ištrinti atsisiųstus failus';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Ištrinti vietinius failus: $typeLabel?\n\nTaip atlaisvinsite vietos saugykloje. Vėliau galėsite atsisiųsti iš naujo.';
  }

  @override
  String get downloadedFilesDeleted => 'Atsisiųsti failai ištrinti';

  @override
  String get failedToDeleteFiles => 'Nepavyko ištrinti failų';

  @override
  String get deleteFiles => 'Ištrinti failus';

  @override
  String get director => 'REŽISIERIUS';

  @override
  String get starring => 'Vaidina';

  @override
  String get directors => 'REŽISIERIAI';

  @override
  String get writer => 'SCENARISTAS';

  @override
  String get writers => 'SCENARISTAI';

  @override
  String get episodeDirector => 'Epizodo režisierius';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Epizodo režisierius)';
  }

  @override
  String get episodeWriter => 'Epizodo scenaristas';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Epizodo scenaristas)';
  }

  @override
  String get guestStar => 'Kviestinė žvaigždė';

  @override
  String guestStarWithRole(String role) {
    return '$role (Kviestinė žvaigždė)';
  }

  @override
  String get studio => 'STUDIJA';

  @override
  String studioMoreCount(int count) {
    return '+$count daugiau';
  }

  @override
  String totalEpisodes(int count) {
    return 'Epizodai: $count';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return '$number epizodas';
  }

  @override
  String chapterNumber(int number) {
    return '$number skyrius';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count takelių',
      few: '$count takeliai',
      one: '$count takelis',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skyrių',
      few: '$count skyriai',
      one: '$count skyrius',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Gimė $date';
  }

  @override
  String died(String date) {
    return 'Mirė $date';
  }

  @override
  String age(int age) {
    return 'Amžius $age';
  }

  @override
  String get showLess => 'Rodyti mažiau';

  @override
  String get readMore => 'Skaityti Daugiau';

  @override
  String get shuffle => 'Maišyti';

  @override
  String get shuffleAll => 'Maišyti viską';

  @override
  String get shuffleAllMusic => 'Maišyti visą muziką';

  @override
  String get carSignInPrompt => 'Prisijunkite prie Moonfin telefone';

  @override
  String get carServerUnreachable => 'Nepavyksta pasiekti serverio';

  @override
  String get carListenNow => 'Klausytis dabar';

  @override
  String get carRecentlyPlayed => 'Neseniai leista';

  @override
  String get carInstantMix => 'Momentinis miksas';

  @override
  String downloadsCount(int count) {
    return 'Atsisiuntimai: $count';
  }

  @override
  String get perfectMatch => 'Tobulas atitikimas';

  @override
  String get aiTranslated => 'DI vertimas';

  @override
  String get machineTranslated => 'Mašininis vertimas';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate kadr./sek.';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Stereo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Nuotolinių subtitrų veiksmui „$action“ šiam naudotojui reikalingas Jellyfin subtitrų valdymo leidimas.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Šio elemento serveryje rasti nepavyko, todėl nuotolinių subtitrų veiksmas „$action“ neįmanomas.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Nuotolinių subtitrų veiksmas „$action“ nepavyko: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Nuotolinių subtitrų veiksmas „$action“ nepavyko (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Nepavyko atlikti nuotolinių subtitrų veiksmo „$action“.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'visi atsisiųsti „$name“ epizodai';
  }

  @override
  String get deleteSeasonFiles => 'visi atsisiųsti šio sezono epizodai';

  @override
  String get stillWatching => 'Ar vis dar žiūrite?';

  @override
  String get unableToLoadTrailerStream => 'Nepavyko įkelti anonso srauto.';

  @override
  String get trailerTimedOut => 'Baigėsi anonso įkėlimo laukimo laikas.';

  @override
  String get playbackFailedForTrailer => 'Nepavyko atkurti šio anonso.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Transliavimas nepasiekiamas atkuriant neprisijungus.';

  @override
  String castActionFailed(String label, String error) {
    return '$label veiksmas nepavyko: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Nepavyko nustatyti transliavimo garsumo: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label valdikliai';
  }

  @override
  String get deviceVolume => 'Įrenginio garsumas';

  @override
  String get unavailable => 'Nepasiekiamas';

  @override
  String get pause => 'Pristabdyti';

  @override
  String get syncPosition => 'Sinchronizavimo padėtis';

  @override
  String stopCast(String label) {
    return 'Sustabdyti $label';
  }

  @override
  String get playerQueue => 'Atkūrimo eilė';

  @override
  String get playerPreviousQueueItem => 'Ankstesnis eilės elementas';

  @override
  String get playerNextQueueItem => 'Kitas eilės elementas';

  @override
  String get queueIsEmpty => 'Eilė tuščia';

  @override
  String trackNumber(int number) {
    return '$number takelis';
  }

  @override
  String get remotePlayback => 'Nuotolinis atkūrimas';

  @override
  String get castingToGoogleCast => 'Transliuoti į Google Cast';

  @override
  String get castingViaAirPlay => 'Transliuoti per AirPlay';

  @override
  String get castingViaDlna => 'Transliuoti per DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekundžių';
  }

  @override
  String get longPressToUnlock => 'Norėdami atrakinti, ilgai paspauskite';

  @override
  String get off => 'Išjungta';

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
  String get audioDelay => 'Garso uždelsimas';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Subtitrų vėlavimas';

  @override
  String get reset => 'Atstatyti';

  @override
  String get unknown => 'Nežinoma';

  @override
  String get unknownSize => 'Nežinomas dydis';

  @override
  String get unknownCodec => 'Nežinomas kodekas';

  @override
  String get playbackInformation => 'Atkūrimo informacija';

  @override
  String get showMpvStats => 'Rodyti mpv statistiką (Shift+I)';

  @override
  String get hideMpvStats => 'Slėpti mpv statistiką (Shift+I)';

  @override
  String get showPlaybackStats => 'Rodyti atkūrimo statistiką';

  @override
  String get hidePlaybackStats => 'Slėpti atkūrimo statistiką';

  @override
  String get playbackStatsNetworkActivity => 'Tinklo veikla';

  @override
  String get playbackStatsBufferHealth => 'Buferio būklė';

  @override
  String get playbackStatsBufferMemory => 'Buferio atmintis';

  @override
  String get playbackStatsRebuffers => 'Pertrūkiai dėl buferio';

  @override
  String get keyboardShortcutsTitle => 'Spartieji klavišai';

  @override
  String get keyboardShortcutsSubtitle =>
      'Programėlės, vaizdo leistuvo ir skaityklės klavišai';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Paspauskite ? arba F1 atkūrimo metu, kad pamatytumėte šį sąrašą neišėję iš leistuvo.';

  @override
  String get keyboardShortcutsSectionApp => 'Visur';

  @override
  String get keyboardShortcutsSectionAppScope => 'Bet kuriame ekrane';

  @override
  String get keyboardShortcutsSectionPlayer => 'Vaizdo leistuvas';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Kol vaizdo įrašas atidarytas, atkuriamas ar pristabdytas';

  @override
  String get keyboardShortcutsSectionReader => 'Knygų ir komiksų skaityklė';

  @override
  String get keyboardShortcutsSectionReaderScope => 'Skaitant knygą ar komiksą';

  @override
  String get keyNameArrowKeys => 'Rodyklių klavišai';

  @override
  String get keyNameSpace => 'Tarpas';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Naikinti';

  @override
  String get keyNameDelete => 'Ištrinti';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Pagrindinis';

  @override
  String get keyNameEnd => 'Pabaiga';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Slinkties ratukas';

  @override
  String get shortcutMoveFocus => 'Judėti tarp elementų';

  @override
  String get shortcutActivate => 'Atidaryti pasirinktą elementą';

  @override
  String get shortcutGoBack => 'Grįžti atgal';

  @override
  String get shortcutToggleFullscreen =>
      'Įjungti arba išjungti viso ekrano režimą';

  @override
  String get shortcutQuit => 'Išeiti iš „Moonfin“';

  @override
  String get shortcutPlayPause => 'Leisti arba pristabdyti';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Rodyti valdiklius arba paleisti / pristabdyti, jei jau rodomi';

  @override
  String get shortcutSeekBack =>
      'Prasukti atgal (laikykite paspaudę, kad peršoktumėte toliau)';

  @override
  String get shortcutSeekForward =>
      'Prasukti pirmyn (laikykite paspaudę, kad peršoktumėte toliau)';

  @override
  String get shortcutVolumeUp => 'Padidinti garsą';

  @override
  String get shortcutVolumeDown => 'Sumažinti garsą';

  @override
  String get shortcutMute => 'Nutildyti arba įjungti garsą';

  @override
  String get shortcutToggleSubtitles => 'Įjungti arba išjungti subtitrus';

  @override
  String get shortcutSlower => 'Sulėtinti';

  @override
  String get shortcutFaster => 'Padidinti greitį';

  @override
  String get shortcutPlaybackInfo => 'Rodyti atkūrimo informaciją';

  @override
  String get shortcutMpvStats => 'Įjungti arba išjungti mpv statistiką';

  @override
  String get shortcutRecropBlackBars => 'Iš naujo apkarpyti juodas juostas';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Išeiti iš viso ekrano arba sustabdyti, jei jis neįjungtas';

  @override
  String get shortcutHideControls => 'Slėpti valdiklius';

  @override
  String get shortcutStopPlayback => 'Stabdyti atkūrimą';

  @override
  String get shortcutNextItem => 'Kitas elementas';

  @override
  String get shortcutPreviousItem => 'Ankstesnis elementas';

  @override
  String get shortcutSkipSegment => 'Praleisti įžangą arba titrus, kai siūloma';

  @override
  String get shortcutShowShortcuts => 'Rodyti šį sąrašą';

  @override
  String get shortcutNextPage => 'Kitas puslapis';

  @override
  String get shortcutPreviousPage => 'Ankstesnis puslapis';

  @override
  String get shortcutScrollPage => 'Slinkti puslapį (el. knygos)';

  @override
  String get shortcutFirstPage => 'Pirmas puslapis arba skyriaus pradžia';

  @override
  String get shortcutLastPage => 'Paskutinis puslapis arba skyriaus pabaiga';

  @override
  String get shortcutZoom => 'Priartinti arba atitolinti (komiksai)';

  @override
  String get shortcutResetZoom => 'Atkurti mastelį (komiksai)';

  @override
  String get playback => 'Atkūrimas';

  @override
  String get playMethod => 'Atkūrimo būdas';

  @override
  String get directPlay => 'Tiesioginis atkūrimas';

  @override
  String get directStream => 'Tiesioginis srautas';

  @override
  String get transcoding => 'Perkodavimas';

  @override
  String get transcodeReasons => 'Perkodavimo priežastys';

  @override
  String get player => 'Leistuvas';

  @override
  String get container => 'Konteineris';

  @override
  String get bitrate => 'Bitų sparta';

  @override
  String get video => 'Vaizdo įrašas';

  @override
  String get resolution => 'Rezoliucija';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Vaizdo atvaizdavimas';

  @override
  String get videoRendererDescription =>
      'Sistemos langas užtikrina sklandžiausią judesį ir perduoda HDR į ekraną nepakeistą. Jei vaizdas veikia netinkamai, išbandykite kitą parinktį.';

  @override
  String get videoRendererNativeWindow => 'Sistemos langas (rekomenduojama)';

  @override
  String get videoRendererNativeHdrOnly => 'Sistemos langas tik HDR turiniui';

  @override
  String get videoRendererInApp => 'Programėlės viduje (senasis)';

  @override
  String get track => 'Takelis';

  @override
  String get channels => 'Kanalai';

  @override
  String get format => 'Formatas';

  @override
  String get external => 'Išorinis';

  @override
  String get embedded => 'Įterptieji';

  @override
  String castSessionError(String protocol) {
    return '$protocol seanso klaida';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Nepavyko įkelti knygos išsamios informacijos: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB pateikimas programoje šioje platformoje dar nepasiekiamas.';

  @override
  String get bookReadingUnavailableTitle => 'Apple TV nepalaiko knygų skaitymo';

  @override
  String get bookReadingUnavailableMessage =>
      'Norėdami skaityti, atidarykite programoje Moonfin telefone, planšetėje arba kompiuteryje. Audioknygos čia ir toliau atkuriamos.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Šis formatas (.$extension) programoje kol kas nerodomas.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Integruotas dokumentų atvaizdavimas šioje platformoje nepasiekiamas.';

  @override
  String get couldNotOpenExternalViewer =>
      'Nepavyko atidaryti išorinės peržiūros priemonės.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Nepavyko atidaryti programos skaityklės: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Žymelė ties $label jau išsaugota.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Žymelė pridėta: $label';
  }

  @override
  String get noBookmarksYet =>
      'Žymelių dar nėra.\nSkaitydami bakstelėkite žymelės piktogramą, kad išsaugotumėte savo poziciją.';

  @override
  String get noTableOfContentsAvailable => 'Nėra turinio';

  @override
  String pageLabel(int number) {
    return '$number psl.';
  }

  @override
  String get position => 'Padėtis';

  @override
  String get bookReader => 'Knygų skaityklė';

  @override
  String formatExtension(String extension) {
    return 'Formatas: .$extension';
  }

  @override
  String percentRead(String percent) {
    return 'Perskaityta $percent%';
  }

  @override
  String get updating => 'Atnaujinama...';

  @override
  String get markUnread => 'Pažymėti kaip neskaitytą';

  @override
  String get markAsRead => 'Pažymėti kaip skaitytą';

  @override
  String get reloadReader => 'Iš naujo įkelkite skaityklę';

  @override
  String get noPagesFound => 'Puslapių nerasta.';

  @override
  String get failedToDecodePageImage => 'Nepavyko iššifruoti puslapio vaizdo.';

  @override
  String resetZoom(String zoom) {
    return 'Atstatyti mastelį (${zoom}x)';
  }

  @override
  String get singlePage => 'Vienas puslapis';

  @override
  String get twoPageSpread => 'Dviejų puslapių sklaida';

  @override
  String get addBookmark => 'Pridėti žymelę';

  @override
  String get bookmarksEllipsis => 'Žymelės...';

  @override
  String get markedAsRead => 'Pažymėta kaip skaityta';

  @override
  String get markedAsUnread => 'Pažymėta kaip neskaityta';

  @override
  String failedToUpdateReadState(String error) {
    return 'Nepavyko atnaujinti skaitymo būsenos: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistemos';

  @override
  String get themeLight => 'Tema: Šviesi';

  @override
  String get themeDark => 'Tema: Tamsi';

  @override
  String get themeSepia => 'Tema: Sepija';

  @override
  String get invertColorsFixedLayout =>
      'Invertuoti spalvas (fiksuotas išdėstymas)';

  @override
  String get invertColorsPdf => 'Invertuoti spalvas (PDF)';

  @override
  String get preparingInAppReader => 'Ruošiama skaityklė programoje...';

  @override
  String get pdfDataNotAvailable => 'PDF duomenų nėra.';

  @override
  String get readerFallbackModeActive =>
      'Skaityklės atsarginis režimas aktyvus';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ši platforma negali paleisti integruoto $extension failų dokumentų variklio.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Perjungę į palaikomą tikslinę platformą (Android, iOS, macOS), naudokite „Iš naujo įkelkite skaityklę“.';

  @override
  String get openExternally => 'Atidaryti išoriškai';

  @override
  String get noEpubChaptersFound => 'EPUB skyrių nerasta.';

  @override
  String get readerNotReady => 'Skaityklė neparuošta.';

  @override
  String get seriesRecordings => 'Serialo įrašai';

  @override
  String get now => 'Dabar';

  @override
  String get sports => 'Sportas';

  @override
  String get news => 'Naujienos';

  @override
  String get kids => 'Vaikai';

  @override
  String get premiere => 'Premjera';

  @override
  String get guideRepeatBadge => 'Pakartoti';

  @override
  String get guideTimeline => 'Vadovo laiko juosta';

  @override
  String failedToLoadGuide(String error) {
    return 'Nepavyko įkelti programų gido: $error';
  }

  @override
  String get noChannelsFound => 'Nerasta jokių kanalų';

  @override
  String get noProgramData => 'Nėra programos duomenų';

  @override
  String get liveBadge => 'TIESIOGIAI';

  @override
  String get liveTvJumpToLive => 'Į tiesioginę transliaciją';

  @override
  String guideNextProgram(String time, String title) {
    return 'Kitas: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Liko $minutes min.';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Liko $hours val.';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Liko $hours val. $minutes min.';
  }

  @override
  String get movie => 'Filmas';

  @override
  String get removedFromFavoriteChannels => 'Pašalinta iš mėgstamų kanalų';

  @override
  String get addedToFavoriteChannels => 'Pridėta prie mėgstamų kanalų';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Nepavyko atnaujinti mėgstamo kanalo';

  @override
  String get unfavoriteChannel => 'Nemėgstamas kanalas';

  @override
  String get favoriteChannel => 'Mėgstamas kanalas';

  @override
  String get record => 'Įrašyti';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Kitas serialo įrašymas: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Serialo įrašymas suplanuotas, bet programų gide artimiausių epizodų nėra';

  @override
  String get seriesRecordingSkipsShowing =>
      'Serialo įrašymas praleis šią transliaciją';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Kuriuos epizodus reikėtų įrašyti?';

  @override
  String get seriesRecordingAllEpisodes => 'Visi epizodai';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Kiekvienas rodymas, įskaitant pakartojimus';

  @override
  String get seriesRecordingNotRecordedEpisodes => 'Dar neįrašyti epizodai';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Praleidžia epizodus, kurie jau yra jūsų bibliotekoje, ir kiekvieną epizodą įrašo tik vieną kartą';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Tik nauji epizodai';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Tik pirmieji rodymai, be pakartojimų';

  @override
  String get seriesRecordingSettings => 'Serialo nustatymai';

  @override
  String get seriesRecordingUpdated => 'Serialo įrašymas atnaujintas';

  @override
  String get failedToUpdateSeriesRecording =>
      'Nepavyko atnaujinti serialo įrašymo';

  @override
  String get recordCurrentEpisode => 'Įrašyti šį epizodą';

  @override
  String get recordCurrentProgram => 'Įrašyti šią programą';

  @override
  String get cancelCurrentRecording => 'Atšaukti šį įrašą';

  @override
  String get cancelRecordingAction => 'Atšaukti įrašymą';

  @override
  String get programSetToRecord => 'Laida suplanuota įrašyti';

  @override
  String get recordingCancelled => 'Įrašymas atšauktas';

  @override
  String get unableToCreateRecording => 'Nepavyko sukurti įrašo';

  @override
  String get recordSeries => 'Įrašyti serialą';

  @override
  String get seriesSetToRecord => 'Serialo įrašymas suplanuotas';

  @override
  String get seriesRecordingCancelled => 'Serialo įrašymas atšauktas';

  @override
  String get unableToCreateSeriesRecording =>
      'Nepavyko sukurti serialo įrašymo';

  @override
  String get watch => 'Žiūrėti';

  @override
  String get watchChannelLive => 'Žiūrėti kanalą tiesiogiai';

  @override
  String get liveTvWatchFromStart => 'Žiūrėti nuo pradžių';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Ši programa įrašoma, todėl galite ją žiūrėti nuo pradžių.';

  @override
  String get close => 'Uždaryti';

  @override
  String failedToPlayChannel(String name) {
    return 'Nepavyko paleisti $name';
  }

  @override
  String get playbackStreamLost => 'Atkūrimas sustojo ir jo nepavyko atkurti.';

  @override
  String get playbackVideoUnsupported =>
      'Šis įrenginys negali atkurti šio vaizdo įrašo formato. Pabandykite išorinį leistuvą.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Jungiamasi iš naujo… ($attempt iš $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Ekrano dažnis derinamas prie $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Įkeliamas srautas...';

  @override
  String get playerStoppingPrevious => 'Stabdomas ankstesnis atkūrimas...';

  @override
  String get playerRestoringPosition => 'Atkuriama žiūrėjimo vieta...';

  @override
  String get failedToLoadRecordings => 'Nepavyko įkelti įrašų';

  @override
  String get scheduledInNext24Hours => 'Suplanuota per kitas 24 valandas';

  @override
  String get recentRecordings => 'Naujausi įrašai';

  @override
  String get tvSeries => 'TV serialas';

  @override
  String get failedToLoadSchedule => 'Nepavyko įkelti tvarkaraščio';

  @override
  String get noScheduledRecordings => 'Nėra suplanuotų įrašų';

  @override
  String get cancelRecording => 'Atšaukti įrašymą?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Atšaukti suplanuotą „$name“ įrašymą?';
  }

  @override
  String get no => 'Ne';

  @override
  String get yesCancel => 'Taip, atšaukti';

  @override
  String get failedToCancelRecording => 'Nepavyko atšaukti įrašymo';

  @override
  String get failedToLoadSeriesRecordings => 'Nepavyko įkelti serialo įrašų';

  @override
  String get noSeriesRecordings => 'Nėra serialų įrašų';

  @override
  String get cancelSeriesRecording => 'Atšaukti serialo įrašymą';

  @override
  String get cancelSeriesRecordingQuestion => 'Atšaukti serialo įrašymą?';

  @override
  String stopRecordingName(String name) {
    return 'Nutraukti „$name“ įrašymą?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Nepavyko atšaukti serialo įrašymo';

  @override
  String get searchThisLibrary => 'Ieškoti šioje bibliotekoje...';

  @override
  String get searchEllipsis => 'Ieškoti...';

  @override
  String noResultsForQuery(String query) {
    return 'Nieko nerasta pagal „$query“';
  }

  @override
  String searchFailedError(String error) {
    return 'Paieška nepavyko: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Vis dar ieškoma $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr paskyros tipas';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Vietinis';

  @override
  String get savedMedia => 'Atsisiuntimai';

  @override
  String get tvShows => 'TV laidos';

  @override
  String get music => 'Muzika';

  @override
  String get musicAlbums => 'Muzikos albumai';

  @override
  String get noMediaInFilter => 'Šiame filtre nėra medijos';

  @override
  String get noDownloadedMediaYet => 'Dar nėra atsisiųstų medijų';

  @override
  String get browseLibrary => 'Naršyti biblioteką';

  @override
  String get deleteDownload => 'Ištrinti atsisiuntimą';

  @override
  String removeItemAndFiles(String name) {
    return 'Pašalinti „$name“ ir susijusius failus?';
  }

  @override
  String tracksCount(int count) {
    return 'Takeliai: $count';
  }

  @override
  String get album => 'Albumas';

  @override
  String get playAlbum => 'Leisti albumą';

  @override
  String failedToLoadAlbum(String error) {
    return 'Nepavyko įkelti albumo: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Atsisiųstų „$name“ takelių nerasta.';
  }

  @override
  String get season => 'Sezonas';

  @override
  String get errorLoadingEpisodes => 'Klaida įkeliant epizodus';

  @override
  String get noDownloadedEpisodes => 'Nėra atsisiųstų epizodų';

  @override
  String get deleteEpisode => 'Ištrinti epizodą';

  @override
  String removeName(String name) {
    return 'Pašalinti „$name“?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season:E$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'S$season:E$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return '$number epizodas';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Epizodas $first-$last';
  }

  @override
  String get seriesNotFound => 'Serialas nerastas';

  @override
  String get errorLoadingSeries => 'Klaida įkeliant serialus';

  @override
  String get downloadedEpisodes => 'Atsisiųsti epizodai';

  @override
  String seasonNumber(int number) {
    return '$number sezonas';
  }

  @override
  String seasonChip(int number) {
    return '$number sez.';
  }

  @override
  String get specials => 'Specialūs pasiūlymai';

  @override
  String get deleteSeason => 'Ištrinti sezoną';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Ištrinti visus atsisiųstus epizodus iš $season sezono ?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizodų',
      few: '$count epizodai',
      one: '$count epizodas',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Saugyklos valdymas';

  @override
  String get storageBreakdown => 'Saugyklos paskirstymas';

  @override
  String get downloadedItems => 'Atsisiųstos prekės';

  @override
  String get activeDownloads => 'Aktyvūs atsisiuntimai';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementų',
      few: '$count elementai',
      one: '$count elementas',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used iš $limit';
  }

  @override
  String get savedMediaSelectItems => 'Pasirinkti elementus';

  @override
  String get savedMediaNoDownloads => 'Dar nieko neišsaugota';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Čia rodomi pradėti atsisiuntimai, kuriuos galėsite leisti be ryšio.';

  @override
  String get savedMediaNoActiveDownloads => 'Šiuo metu niekas nesisiunčia';

  @override
  String get savedMediaNoResults => 'Pagal šią paiešką atsisiuntimų nerasta';

  @override
  String get savedMediaPlayFromStart => 'Paleisti nuo pradžių';

  @override
  String get savedMediaGoToDetails => 'Rodyti išsamią informaciją';

  @override
  String get savedMediaDeleteDownload => 'Ištrinti atsisiuntimą';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Ištrinti $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ištrinti $count epizodų',
      few: 'Ištrinti $count epizodus',
      one: 'Ištrinti $count epizodą',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Atidaryti serialą';

  @override
  String get savedMediaPlayNextUnwatched => 'Leisti kitą nežiūrėtą';

  @override
  String get savedMediaRead => 'Skaityti';

  @override
  String get savedMediaCancelDownload => 'Atšaukti atsisiuntimą';

  @override
  String get sortBySize => 'Dydis';

  @override
  String get sortByName => 'Pavadinimas';

  @override
  String get sortByDateAdded => 'Pridėjimo data';

  @override
  String get storageLimit => 'Saugyklos limitas';

  @override
  String get noLimit => 'Nėra limito';

  @override
  String get deleteAllDownloads => 'Ištrinti visus atsisiuntimus';

  @override
  String get deleteAllDownloadsWarning =>
      'Tai pašalins visus atsisiųstus medijos failus ir veiksmo atšaukti nebus galima.';

  @override
  String get deleteAll => 'Ištrinti viską';

  @override
  String get deleteSelected => 'Ištrinti pasirinktus';

  @override
  String deleteSelectedCount(int count) {
    return 'Ištrinti atsisiųstus elementus ($count)?';
  }

  @override
  String get musicAndAudiobooks => 'Muzika ir audioknygos';

  @override
  String get images => 'Paveikslėliai';

  @override
  String get database => 'Duomenų bazė';

  @override
  String ofStorageLimit(String limit) {
    return 'iš $limit limito';
  }

  @override
  String get settings => 'Nustatymai';

  @override
  String get settingsSearchHint => 'Ieškoti nustatymuose';

  @override
  String get authentication => 'Autentifikavimas';

  @override
  String get autoLoginServerManagement =>
      'Automatinis prisijungimas, serverio valdymas';

  @override
  String get pinCode => 'PIN kodas';

  @override
  String get setUpPinCodeProtection => 'Nustatykite PIN kodo apsaugą';

  @override
  String get parentalControls => 'Tėvų kontrolė';

  @override
  String get contentRatingRestrictions => 'Turinio įvertinimo apribojimai';

  @override
  String get bitRateResolutionBehavior =>
      'Bitų sparta, skiriamoji geba, elgsena';

  @override
  String get languageSizeAppearance => 'Kalba, dydis, išvaizda';

  @override
  String get qualityStorage => 'Kokybė, saugykla';

  @override
  String get mediaRequestIntegration => 'Medijos užklausų integravimas';

  @override
  String get switchServer => 'Perjungti serverį';

  @override
  String get signOut => 'Atsijungti';

  @override
  String get versionLicenses => 'Versija, licencijos';

  @override
  String get account => 'Paskyra';

  @override
  String get signInAndSecurity => 'Prisijungimas ir sauga';

  @override
  String get administration => 'Administravimas';

  @override
  String get serverSettingsUsersLibraries =>
      'Serverio nustatymai, naudotojai, bibliotekos';

  @override
  String get customization => 'Tinkinimas';

  @override
  String get themeAndLayout => 'Tema ir išdėstymas';

  @override
  String get videoAndSubtitles => 'Video ir subtitrai';

  @override
  String get pluginAndRequests => 'Papildinys ir užklausos';

  @override
  String get customizeAccountPlaybackInterface =>
      'Tinkinkite paskyros, atkūrimo ir sąsajos elgseną';

  @override
  String optionsCount(int count) {
    return 'Parinkčių: $count';
  }

  @override
  String get themeAndAppearance => 'Tema ir išvaizda';

  @override
  String get focusBorderColor => 'Žymeklio kraštinės spalva';

  @override
  String get focusColorThemeDefault => 'Temos numatyta';

  @override
  String get watchedIndicators => 'Žiūrėtų indikatoriai';

  @override
  String get showPosterLabels => 'Plakatų etiketės';

  @override
  String get showPosterLabelsSubtitle =>
      'Rodyti žymes ant plakatų, pavyzdžiui, 4K arba HDR.';

  @override
  String get always => 'Visada';

  @override
  String get mixedRowsOnly => 'Tik mišriose eilutėse';

  @override
  String get hideUnwatched => 'Slėpti nežiūrėtus';

  @override
  String get episodesOnly => 'Tik epizodai';

  @override
  String get never => 'Niekada';

  @override
  String get focusExpansionAnimation => 'Pasirinkimo išplėtimo animacija';

  @override
  String get desktopUiScale => 'Sąsajos mastelis';

  @override
  String get scaleFocusedCards =>
      'Padidinti pasirinkus arba užvedus pelės žymekliu kortelių ir plytelių mastelį';

  @override
  String get seriesThumbnails => 'Rodyti serialų miniatiūras';

  @override
  String get seriesThumbnailsDescription =>
      'TV serialams naudoti pagrindinę serialo iliustraciją, o ne epizodo miniatiūrą.';

  @override
  String get homeRowInfoOverlay =>
      'Pagrindinio ekrano eilutės informacijos sluoksnis';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Rodyti pavadinimą ir metaduomenis naršant pagrindinio ekrano eilutes';

  @override
  String get clockDisplay => 'Laikrodžio rodymas';

  @override
  String get inMenus => 'Meniu';

  @override
  String get inVideo => 'Vaizdo įraše';

  @override
  String get seasonalEffects => 'Sezoniniai efektai';

  @override
  String get seasonalEffectsDescription =>
      'Vizualiniai efektai ir sezoninės dekoracijos';

  @override
  String get loadingAnimation => 'Įkėlimo animacija';

  @override
  String get loadingAnimationDescription =>
      'Tinkinkite įkėlimo animacijas, naudojamas visoje Moonfin programoje';

  @override
  String get loadingAnimationConfiguration =>
      'Įkėlimo animacijos konfigūracija';

  @override
  String get loadingAnimationImage => 'Vaizdas';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin logotipas';

  @override
  String get loadingAnimationImageSpinner => 'Sukutis';

  @override
  String get loadingAnimationImageRunner => 'Bėgikas';

  @override
  String get loadingAnimationImageMoonPhases => 'Mėnulio fazės';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin fazės';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin fazės';

  @override
  String get loadingAnimationSize => 'Animacijos dydis';

  @override
  String get loadingAnimationSizeThumbnail => 'Miniatiūra';

  @override
  String get loadingAnimationSizeSmall => 'Mažas';

  @override
  String get loadingAnimationSizeMedium => 'Vidutinis';

  @override
  String get loadingAnimationSizeLarge => 'Didelis';

  @override
  String get loadingAnimationPosition => 'Animacijos vieta';

  @override
  String get loadingAnimationPositionTopLeft => 'Viršuje kairėje';

  @override
  String get loadingAnimationPositionTopCenter => 'Viršuje centre';

  @override
  String get loadingAnimationPositionTopRight => 'Viršuje dešinėje';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Per vidurį kairėje';

  @override
  String get loadingAnimationPositionMiddle => 'Per vidurį';

  @override
  String get loadingAnimationPositionMiddleRight => 'Per vidurį dešinėje';

  @override
  String get loadingAnimationPositionBottomLeft => 'Apačioje kairėje';

  @override
  String get loadingAnimationPositionBottomCenter => 'Apačioje centre';

  @override
  String get loadingAnimationPositionBottomRight => 'Apačioje dešinėje';

  @override
  String get loadingAnimationPositionBouncing => 'Šokinėjantis';

  @override
  String get loadingAnimationSpeed => 'Animacijos greitis';

  @override
  String get loadingAnimationSpeedSlow => 'Lėtas';

  @override
  String get loadingAnimationSpeedModerate => 'Vidutinis';

  @override
  String get loadingAnimationSpeedFast => 'Greitas';

  @override
  String get loadingAnimationSpeedUltra => 'Itin greitas';

  @override
  String get showLoadingAnimationText => 'Rodyti tekstą';

  @override
  String get loadingAnimationPreview => 'Peržiūra';

  @override
  String get snow => 'Sniegas';

  @override
  String get fireworks => 'Fejerverkai';

  @override
  String get confetti => 'Konfeti';

  @override
  String get fallingLeaves => 'Krintantys lapai';

  @override
  String get seasonalChristmas => 'Kalėdos';

  @override
  String get seasonalPetals => 'Pavasario žiedlapiai';

  @override
  String get seasonalFireflies => 'Jonvabaliai';

  @override
  String get seasonalHalloween => 'Helovinas';

  @override
  String get seasonalDensity => 'Intensyvumas';

  @override
  String get seasonalDensityLight => 'Silpnas';

  @override
  String get seasonalDensityNormal => 'Normalus';

  @override
  String get seasonalDensityHeavy => 'Stiprus';

  @override
  String get seasonalFollower => 'Žymeklio sekiklis';

  @override
  String get seasonalFollowerDescription =>
      'Šventinis akcentas, pavyzdžiui, Helovyno planšetė, juda paskui jūsų pasirinktą elementą pagrindiniame ekrane';

  @override
  String get seasonalFollowerPointerDescription =>
      'Šventinis akcentas, pavyzdžiui, Helovyno planšetė, pagrindiniame ekrane tampa pelės žymekliu';

  @override
  String get seasonalRow => 'Sezoninės eilutės';

  @override
  String get seasonalRowDescription =>
      'Rodyti jūsų bibliotekos šventinių filmų eilutę su Seerr pasiūlymais, kai jų yra.';

  @override
  String get seasonalRowSubtitle => 'Sezoninis';

  @override
  String get seasonalRowCountry => 'Šalis';

  @override
  String get seasonalRowCountryAuto => 'Automatinis';

  @override
  String get countryUnitedStates => 'Jungtinės Valstijos';

  @override
  String get countryCanada => 'Kanada';

  @override
  String get seasonalRowCountryOther => 'Kita';

  @override
  String get seasonalRowHolidays => 'Šventės';

  @override
  String get seasonalRowHolidaysHint =>
      'Atžymėkite šventę, kad paslėptumėte jos eilutę.';

  @override
  String get seasonalRowAllYear => 'Rodyti visus metus';

  @override
  String get seasonalRowAllYearDescription =>
      'Rodyti šventinę eilutę ir ne švenčių dienomis – kasdien vis kitos pažymėtos šventės.';

  @override
  String get holidayNewYear => 'Naujųjų metų';

  @override
  String get holidayValentines => 'Šv. Valentino diena';

  @override
  String get holidayEaster => 'Velykos';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Helovinas';

  @override
  String get holidayThanksgiving => 'Padėkos diena';

  @override
  String get holidayChristmas => 'Kalėdiniai filmai';

  @override
  String get holidayLunarNewYear => 'Mėnulio Naujieji metai';

  @override
  String get holidayDiwali => 'Divalis';

  @override
  String get themeMusic => 'Teminė muzika';

  @override
  String get playThemeMusicOnDetailPages =>
      'Groti teminę muziką išsamios informacijos puslapiuose';

  @override
  String get themeMusicVolume => 'Teminės muzikos garsumas';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows =>
      'Teminė muzika pagrindinio ekrano eilutėse';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Leisti naršant pagrindiniame ekrane';

  @override
  String get loopThemeMusic => 'Kartoti temos muziką';

  @override
  String get loopThemeMusicSubtitle =>
      'Kartoti takelį, o ne paleisti jį vieną kartą';

  @override
  String get detailsBackgroundBlur => 'Fono suliejimas';

  @override
  String get detailsBackgroundOpacity => 'Fono nepermatomumas';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Naršymo fono suliejimas';

  @override
  String get maxStreamingBitrate => 'Maksimalus srauto pralaidumas';

  @override
  String get maxResolution => 'Maksimali raiška';

  @override
  String get playerZoomMode => 'Leistuvo mastelio keitimo režimas';

  @override
  String get settingsScrollWheelAction => 'Pelės ratukas';

  @override
  String get settingsScrollWheelActionDescription =>
      'Pasirinkite, ką atlieka pelės ratuko sukimas virš vaizdo įrašo atkūrimo metu.';

  @override
  String get scrollWheelActionOff => 'Išjungta';

  @override
  String get scrollWheelActionSeek => 'Prasukti (pirmyn / atgal)';

  @override
  String get scrollWheelActionVolume => 'Garsumas';

  @override
  String get playerTooltipVolume => 'Garsumas';

  @override
  String get fit => 'Talpinti';

  @override
  String get autoCrop => 'Užpildyti ekraną';

  @override
  String get cropBlackBars => 'Apkarpyti juodas juostas';

  @override
  String get settingsCropBlackBarsDescription =>
      'Aptikti užkoduotas juodas juostas (letterbox) po atkūrimo pradžios, jas apkarpyti ir užpildyti ekraną. Iš naujo apkarpyti galima leistuvo mastelio mygtuku.';

  @override
  String get cropBlackBarsRecropInterval => 'Pakartotinio apkarpymo intervalas';

  @override
  String get cropBlackBarsOnce => 'Kartą pradžioje';

  @override
  String get cropBlackBarsEverySecond => 'Kas sekundę';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Sekti vaizdo kraštinių santykio pokyčius atkūrimo metu.';

  @override
  String get playerRecroppingBlackBars => 'Iš naujo apkarpomos juodos juostos';

  @override
  String get playerBlackBarsCropped => 'Juodos juostos apkarpytos';

  @override
  String get playerNoBlackBarsFound => 'Juodų juostų nerasta';

  @override
  String get playerBlackBarsNotDetected =>
      'Nepavyko aptikti juodų juostų. Bandykite dar kartą šviesesnėje scenoje';

  @override
  String get stretch => 'Ištempti';

  @override
  String get refreshRateSwitching => 'Atnaujinimo dažnio perjungimas';

  @override
  String get disabled => 'Išjungta';

  @override
  String get manual => 'Rankinis';

  @override
  String get autoDetect => 'Aptikti automatiškai';

  @override
  String get scaleOnTv => 'Mastelis televizoriuje';

  @override
  String get scaleOnDevice => 'Įrenginio mastelis';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Prasukant rodyti peržiūros miniatiūras';

  @override
  String get trickplayDisplayStyleSingle => 'Viena miniatiūra';

  @override
  String get trickplayDisplayStyleStrip => 'Kino juosta';

  @override
  String get trickplayModeFull => 'Visas ekranas';

  @override
  String get trickplaySettingsPreviewHint =>
      'Vilkite slankiklį, kad išbandytumėte peržiūrą prasukant';

  @override
  String get trickplayPreviewScale => 'Peržiūros dydis';

  @override
  String get trickplayVerticalOffset => 'Atstumas nuo prasukimo juostos';

  @override
  String get trickplayFollowScrubPosition => 'Sekti slankiklio padėtį';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Peržiūros miniatiūra juda kartu su žymekliu išilgai prasukimo juostos, o ne lieka viduryje';

  @override
  String get trickplayPauseWhileScrubbing =>
      'Pristabdyti slenkant laiko juosta';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Atkūrimas pristabdomas, kai prasukate, ir tęsiamas paspaudus paleidimo mygtuką. Išjunkite tai, kad atkūrimas nesustotų ir iškart peršoktų į naują vietą';

  @override
  String get showDescriptionOnPause => 'Rodyti aprašymą pristabdžius';

  @override
  String get dimVideoShowOverview =>
      'Pristabdžius pritemdomas vaizdo įrašas ir rodomas aprašymo tekstas';

  @override
  String get showChapterMarkers => 'Skyrių žymės';

  @override
  String get showChapterMarkersDescription =>
      'Pažymėti, kur prasideda kiekvienas skyrius prasukimo juostoje';

  @override
  String get osdLockButton => 'OSD užrakinimo mygtukas';

  @override
  String get osdLockButtonDescription =>
      'Rodyti užrakto mygtuką, kuris blokuoja liečiamą įvestį, kol ilgai paspaudžiamas';

  @override
  String get playerSwipeGestures => 'Garsumo ir ryškumo braukimo gestai';

  @override
  String get playerSwipeGesturesDescription =>
      'Braukite aukštyn arba žemyn leistuve: kairėje keisite ryškumą, dešinėje – garsumą';

  @override
  String get playerSwipeSeek => 'Perbraukite, kad prasuktumėte';

  @override
  String get playerSwipeSeekDescription =>
      'Braukite kairėn ar dešinėn per leistuvą, kad prasuktumėte atgal ar pirmyn, kai valdikliai paslėpti';

  @override
  String get invertGestureIndicators => 'Apkeisti gestų indikatorių puses';

  @override
  String get invertGestureIndicatorsDescription =>
      'Rodyti ryškumo ir garsumo indikatorius toje pačioje arba priešingoje ekrano pusėje nei braukiama';

  @override
  String get gestureIndicatorSame => 'Ta pati';

  @override
  String get gestureIndicatorInverted => 'Priešinga';

  @override
  String get osdButtons => 'Leistuvo mygtukai';

  @override
  String get osdButtonsDescription =>
      'Pasirinkite, kuriuos mygtukus rodo leistuvas';

  @override
  String get osdButtonsSectionDescription =>
      'Atkūrimo valdikliai rodomi visada. Viskas, kas pateikta toliau, priklauso nuo jūsų, o kiekvieno tipo įrenginys turi savo sąrašą.';

  @override
  String get detailButtons => 'Veiksmų mygtukai';

  @override
  String get detailButtonsDescription =>
      'Pasirinkite, kuriuos mygtukus rodo išsamios informacijos ekranas';

  @override
  String get detailButtonsSectionDescription =>
      'Leisti visada pirmas, o užrakinti mygtukai visada rodomi. Visa kita nustatote jūs, o kiekvieno tipo įrenginys turi savo sąrašą.';

  @override
  String get actionButtonsOnScreen => 'Veiksmų mygtukai ekrane';

  @override
  String get actionButtonsOnScreenDescription =>
      'Tinkinkite, kiek veiksmų mygtukų rodoma, kol likusieji sulankstomi į meniu „Daugiau veiksmų“.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage rodo daugiausia 5 mygtukus, Quick Look – 6, o Frost – 5 arba 6, priklausomai nuo ekrano. Likusieji yra skiltyje „Daugiau“.';

  @override
  String get actionButtonsOnScreenAuto => 'Auto (temos numatyta)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (tik paleidimas)';

  @override
  String get actionButtonsOnScreenAll => 'Visi (slinkimas horizontaliai)';

  @override
  String get detailMetadata => 'Metaduomenų eilutė';

  @override
  String get detailMetadataDescription =>
      'Pasirinkite ir pertvarkykite išsamios informacijos ekrane rodomus metaduomenis';

  @override
  String get detailMetadataSectionDescription =>
      'Įjunkite arba išjunkite metaduomenų elementus ir nustatykite jų tvarką išsamios informacijos ekrane. Kiekvienas įrenginio tipas turi atskirą sąrašą.';

  @override
  String get detailMetadataYear => 'Išleidimo metai';

  @override
  String get detailMetadataParentalRating => 'Amžiaus cenzas';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Trukmė ir sezonai';

  @override
  String get detailMetadataStatus => 'Serialo būsena';

  @override
  String get detailMetadataStatusSubtitle =>
      'Rodo, ar serialas tęsiamas, baigtas, ar sugrįš';

  @override
  String get detailMetadataGenres => 'Žanrai';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr pasiekiamumas';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Rodo užklausų ir medijos prieinamumo būseną iš Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Būsimi epizodai';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Naudoja Sonarr ir TMDB būsimoms išleidimo datoms rodyti';

  @override
  String get detailSections => 'Skiltys';

  @override
  String get detailSectionsDescription =>
      'Pasirinkite, kurias išsamios informacijos ekrano dalis rodyti';

  @override
  String get detailSectionsScreenDescription =>
      'Pateikiamos tik tos skiltys, kurias gali rodyti dabartinis išsamios informacijos ekrano stilius. Paslėpus skiltį, ji paslepiama visuose ją turinčiuose stiliuose.';

  @override
  String get detailSectionGroupHeader => 'Antraštė';

  @override
  String get detailSectionGroupSections => 'Skiltys';

  @override
  String get detailSectionGroupPerson => 'Asmens puslapiai';

  @override
  String get detailSectionGroupCollection => 'Kolekcijų puslapiai';

  @override
  String get detailSectionGroupOther => 'Kita';

  @override
  String get detailSectionLogo => 'Logotipas';

  @override
  String get detailSectionLogoSubtitle =>
      'Išjungus pavadinimas rodomas kaip tekstas';

  @override
  String get detailSectionTagline => 'Žymės eilutė';

  @override
  String get detailSectionPoster => 'Plakatas';

  @override
  String get detailSectionVersionBadge => 'Versijos žymė';

  @override
  String get detailSectionUpNext => 'Kitas';

  @override
  String get detailSectionLyrics => 'Dainų tekstai';

  @override
  String get detailSectionCast => 'Aktoriai';

  @override
  String get detailSectionCastSubtitle => 'Taip pat kolekcijų puslapiuose';

  @override
  String get detailSectionCrew => 'Režisieriai ir scenaristai';

  @override
  String get detailSectionStudios => 'Studijos';

  @override
  String get detailSectionChapters => 'Skyriai';

  @override
  String get detailSectionExtras => 'Priedai';

  @override
  String get detailSectionCollections => 'Kolekcijos';

  @override
  String get detailSectionMoreLikeThis => 'Daugiau panašių';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Taip pat panašūs albumai ir atlikėjai';

  @override
  String get detailSectionMoreEpisodes => 'Daugiau epizodų';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Epizodų puslapiuose';

  @override
  String get detailSectionMediaInfo => 'Medijos informacija';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Failas, srautai ir tiesioginio paleidimo patikra';

  @override
  String get detailSectionSeerrGenresTags => 'Žanrai ir žymės';

  @override
  String get detailSectionSeerrStats => 'Statistika';

  @override
  String get detailSectionSeerrStreaming => 'Transliavimo paslaugos';

  @override
  String get seerrStreamingOn => 'Transliuojama';

  @override
  String get detailSectionSeerrRecommendations => 'Rekomendacijos';

  @override
  String get detailSectionSeerrSimilar => 'Panašūs kūriniai';

  @override
  String get detailSectionSeerrCollection => 'Kolekcijos viršelio juosta';

  @override
  String get detailSectionSeerrPersonAppearances => 'Vaidmenys';

  @override
  String get detailSectionSeerrPersonCrew => 'Kūrėjų sąrašas';

  @override
  String get detailSectionPersonPagesSubtitle => 'Asmens puslapiuose';

  @override
  String get detailSectionBiography => 'Biografija';

  @override
  String get detailSectionBirthplace => 'Gimimo vieta';

  @override
  String get detailSectionPersonLinks => 'Nuorodos';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB ir socialiniai tinklai';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Rodoma puslapiuose, kuriuos Minimalist perduoda Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Kviestiniai pasirodymai';

  @override
  String get detailSectionMusicVideos => 'Muzikiniai vaizdo įrašai';

  @override
  String get detailSectionPlaylistOrder => 'Grojaraščio tvarka';

  @override
  String get detailSectionBookGenres => 'Knygų žanrai';

  @override
  String get detailSectionPhotoExif => 'Nuotraukos išsami informacija';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Kitas: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Šiandien';

  @override
  String get upcomingEpisodeTomorrow => 'Rytoj';

  @override
  String get radarrCalendarRow => 'Būsimi filmai (Radarr)';

  @override
  String get sonarrCalendarRow => 'Būsimi serialai (Sonarr)';

  @override
  String get mergedCalendarRow => 'Artėjantys išleidimai';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr ir Sonarr kalendoriai';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr kalendorius';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr kalendorius';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Po $days dienų',
      few: 'Po $days dienų',
      one: 'Po $days dienos',
      zero: 'Šiandien',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Kinas';

  @override
  String get calendarReleaseDigital => 'Skaitmeninis';

  @override
  String get calendarReleasePhysical => 'Fizinis leidimas';

  @override
  String get upcomingCalendars => 'Artėjančių leidimų kalendoriai';

  @override
  String get upcomingCalendarsDescription =>
      'Pasirinkite, ką rodo Radarr ir Sonarr eilutės.';

  @override
  String get radarrCalendarShowCinema =>
      'Rodyti būsimas premjeras kino teatruose';

  @override
  String get radarrCalendarShowDigital =>
      'Rodyti būsimus skaitmeninius leidimus';

  @override
  String get radarrCalendarShowPhysical => 'Rodyti būsimus fizinius leidimus';

  @override
  String get calendarShowReleaseDate =>
      'Rodyti išleidimo datą pagrindiniame ekrane';

  @override
  String get radarrCalendarHideDownloaded =>
      'Slėpti serveryje jau esančius filmus';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Rodyti epizodo informaciją';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Slėpti epizodus, kurie jau yra serveryje';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Sujungti Sonarr ir Radarr kalendorius';

  @override
  String get moveUp => 'Judėti aukštyn';

  @override
  String get moveDown => 'Judėti žemyn';

  @override
  String get buttonOrderHint =>
      'Tvarką keiskite rodyklėmis. Nuotolinio valdymo pultu pažymėtą mygtuką perkelkite kairėn arba dešinėn. Išjungtas mygtukas nukeliamas po kitais.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Rodoma tik tada, kai esate bendro žiūrėjimo kambaryje';

  @override
  String get orientationLock => 'Ekrano orientacijos užraktas';

  @override
  String get fullscreen => 'Visas ekranas';

  @override
  String get audioBehavior => 'Garso elgsena';

  @override
  String get downmixToStereo => 'Sumaišyti į stereo';

  @override
  String get defaultAudioLanguage => 'Numatytoji garso kalba';

  @override
  String get fallbackAudioLanguage => 'Atsarginė garso takelio kalba';

  @override
  String get preferDefaultAudioTrack => 'Pirmenybė numatytajam garso takeliui';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pirma rinktis faile numatytuoju pažymėtą takelį, tik tada derinti pagal kalbą.';

  @override
  String get preferAudioDescription =>
      'Pirmenybė garsinio vaizdavimo takeliams';

  @override
  String get preferAudioDescriptionDescription =>
      'Teikti pirmenybę garsinio vaizdavimo takeliams, o ne įprastiems.';

  @override
  String get autoServerDefault => 'Automatinis (numatytasis serveris)';

  @override
  String get english => 'anglų kalba';

  @override
  String get spanish => 'ispanų';

  @override
  String get french => 'prancūzų';

  @override
  String get german => 'vokiečių kalba';

  @override
  String get italian => 'italų';

  @override
  String get portuguese => 'portugalų';

  @override
  String get japanese => 'japonų';

  @override
  String get korean => 'korėjiečių';

  @override
  String get chinese => 'kinų';

  @override
  String get russian => 'rusų';

  @override
  String get arabic => 'Arabų';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'olandų';

  @override
  String get swedish => 'švedų';

  @override
  String get norwegian => 'norvegų';

  @override
  String get danish => 'danų';

  @override
  String get finnish => 'suomių';

  @override
  String get polish => 'lenkų';

  @override
  String get ac3Passthrough => 'AC3 perėjimas';

  @override
  String get dtsPassthrough => 'DTS praėjimas';

  @override
  String get trueHdSupport => 'TrueHD palaikymas';

  @override
  String get enableDtsPassthrough =>
      'DTS garso bitų srautas tik į AVR; reikalingas imtuvo palaikymas ir DTS šaltinio takelis';

  @override
  String get settingsAudioFallbackCodec => 'Atsarginis garso kodekas';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Pasirinkite formatą, į kurį bus perkoduojamas daugiakanalis garsas, kai šaltinio srauto negalima paleisti tiesiogiai ar perduoti be pakeitimų.';

  @override
  String get transcodeAudioCodecs => 'Perkodavimo garso kodekai';

  @override
  String get transcodeAudioCodecsDescription =>
      'Serveris konvertuoja šių formatų garsą, o ne siunčia jį nepakeistą.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Aptikti automatiškai\n(rekomenduojama)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(numatytasis)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(tik stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(efektyvus)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(be nuostolių)';

  @override
  String get settingsMaxAudioChannels => 'Daugiausia garso kanalų';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Nurodykite didžiausią garso sistemos kanalų skaičių. Šią ribą viršijantys daugiakanaliai srautai bus sumaišyti arba perkoduoti.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Aptikti automatiškai\n(įrangos numatytasis)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 erdvinis';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 kvadrofoninis';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Erdvinis';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Erdvinis';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 erdvinis';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 erdvinis';

  @override
  String get settingsAudioPassthroughAdvanced =>
      'Tiesioginis perdavimas (papildomi)';

  @override
  String get settingsAudioCodecPassthrough => 'Kodekų tiesioginis perdavimas';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Įjunkite tik tuos formatus, kuriuos palaiko jūsų AVR arba HDMI imtuvas.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 tiesioginis perdavimas';

  @override
  String get settingsAudioDtsCorePassthrough =>
      'DTS Core tiesioginis perdavimas';

  @override
  String get settingsAudioDtsHdPassthrough =>
      'DTS-HD MA tiesioginis perdavimas';

  @override
  String get settingsAudioPassthroughMode => 'Tiesioginis perdavimas';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Kaip suspaustas erdvinis garsas pasiekia jūsų televizorių arba imtuvą.';

  @override
  String get settingsAudioDelayDecoded => 'Garso delsa (dekoduotas garsas)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Taikoma visiems vaizdo įrašams, kai garsą dekoduoja šis įrenginys. Neigiama reikšmė garsą paleidžia anksčiau.';

  @override
  String get settingsAudioDelayPassthrough =>
      'Garso delsa (tiesioginis perdavimas)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Taikoma visiems vaizdo įrašams, kai garsas tiesiogiai perduodamas į jūsų televizorių arba imtuvą. Neigiama reikšmė garsą paleidžia anksčiau.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Išjungta (visada dekoduoti šiame įrenginyje)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Auto (pagal aptikto įrenginio palaikymą)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Rankinis (pasirinkite formatus žemiau)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Jūsų „Apple“ įrenginys pats sprendžia, kuris garsas į imtuvą perduodamas nepakeistas. DTS ir TrueHD visada pirmiausia dekoduojami įrenginyje.';

  @override
  String get settingsAudioPassthroughOutput => 'Tiesioginio perdavimo išvestis';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Kas formuoja bitų srautus HDMI jungčiai. Jei šiame įrenginyje tiesioginis perdavimas tylus arba trūkinėja, išbandykite programos paketuotoją.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automatinis, sistemos paketuotojas (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Programos paketuotojas (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Programa (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Programos paketuotojas tik TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Programa (tik TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Veikia su dauguma televizorių ir imtuvų. Pradėkite nuo šios parinkties.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Išbandykite, jei su automatiniu režimu tiesioginis perdavimas tylus arba trūkinėja.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Išbandykite, jei su automatiniu režimu TrueHD atkuriamas be Atmos, o su programos paketuotoju nepasileidžia kiti formatai.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Dekoduoti tylų tiesioginį perdavimą';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Jei išvestis negali atkurti tiesiogiai perduodamo takelio ir lieka tyla, dekoduoti jį šiame įrenginyje.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Sujungti visą dekoduotą garsą į du kanalus.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Bitų srautas E-AC-3, įskaitant Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'DTS-HD bitų srautas, įskaitant DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitų srautas TrueHD, įskaitant Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD tiesioginis perdavimas';

  @override
  String get settingsDetectedAudioCapabilities => 'Aptiktos garso galimybės';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Vykdymo aplinkos galimybių momentinė kopija dar nepasiekiama.';

  @override
  String get settingsAudioRouteLabel => 'Maršrutas';

  @override
  String get settingsAudioDecodeLabel => 'Dekodavimas';

  @override
  String get settingsAudioPassthroughLabel => 'Tiesioginis perdavimas';

  @override
  String get settingsAudioHdRoute => 'HD garso maršrutas';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Garsiakalbis';

  @override
  String get settingsAudioRouteHeadphones => 'Ausinės';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get nightMode => 'Naktinis režimas';

  @override
  String get compressDynamicRange => 'Suspausti dinaminį diapazoną';

  @override
  String get advancedMpv => 'Išplėstinės mpv parinktys';

  @override
  String get enableCustomMpvConf => 'Įjungti pasirinktinį mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Taikyti naudotojo nurodytą mpv.conf prieš prasidedant atkūrimui';

  @override
  String get unsafeAdvancedMpvOptions => 'Nesaugios išplėstinės mpv parinktys';

  @override
  String get unsafeMpvOptionsDescription =>
      'Leisti platesnį mpv parametrų rinkinį. Gali sutrikdyti atkūrimo veikimą.';

  @override
  String get hardwareDecoding => 'Aparatinis dekodavimas';

  @override
  String get hardwareDecodingSubtitle =>
      'Gali pagerinti našumą, bet kai kuriuose įrenginiuose gali sukelti atkūrimo problemų.';

  @override
  String get nextUpAndQueuing => 'Kitas ir Eilėje';

  @override
  String get nextUpDisplay => '„Kitas“ rodymas';

  @override
  String get extended => 'Prailgintas';

  @override
  String get minimal => 'Minimalus';

  @override
  String get nextUpTimeout => '„Kitas“ skirtasis laikas';

  @override
  String secondsValue(int value) {
    return '$value sek.';
  }

  @override
  String get mediaQueuing => 'Medijos eilė';

  @override
  String get autoQueueNextEpisodes =>
      'Automatiškai įtraukti kitus epizodus į eilę';

  @override
  String get stillWatchingPrompt => 'Raginimas „Ar vis dar žiūrite?“';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Po $episodes epizodų / $hours val.';
  }

  @override
  String get resumeAndSkip => 'Tęsti ir praleisti';

  @override
  String get resumeRewind => 'Atsukimas po pratęsimo';

  @override
  String get unpauseRewind => 'Atsukimas po pauzės';

  @override
  String get fiveSeconds => '5 sekundės';

  @override
  String get tenSeconds => '10 sekundžių';

  @override
  String get fifteenSeconds => '15 sekundžių';

  @override
  String get thirtySeconds => '30 sekundžių';

  @override
  String get skipBackLength => 'Peršokimo atgal trukmė';

  @override
  String get skipForwardLength => 'Peršokimo į priekį trukmė';

  @override
  String get customMpvConfPath => 'Pasirinktinio mpv.conf kelias';

  @override
  String get notSetMpvConf =>
      'Nenustatyta. „Moonfin“ išbandys numatytąjį mpv.conf failą programų / duomenų aplankuose.';

  @override
  String get selectMpvConf => 'Pasirinkite mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stiliaus nustatymai (dydis, spalva, poslinkis) taikomi tekstiniams subtitrams (SRT, VTT, TTML). ASS / SSA subtitrai naudoja savo įterptąjį stilių, nebent „ASS/SSA Direct Play“ išjungtas. Bitmap subtitrų (PGS, DVB, VobSub) pakeisti negalima.';

  @override
  String get defaultSubtitleLanguage => 'Numatytoji subtitrų kalba';

  @override
  String get subtitleDownloadLanguages => 'Subtitrų atsisiuntimo kalbos';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Kalbos, kurių ieškoma atsisiunčiant subtitrus (iki 5). Automatinis režimas parenka vieną kalbą pagal jūsų numatytąją subtitrų kalbą arba vaizdo įrašą.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Pageidaujama antrinių subtitrų kalba';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Rodyti antrą subtitrų takelį tuo pačiu metu. Subtitrų meniu tuomet pirmiausia paklaus, kurį takelį pasirinkti – pagrindinį ar antrinį';

  @override
  String get defaultToNoSubtitles =>
      'Pagal numatytuosius nustatymus subtitrų nėra';

  @override
  String get turnOffSubtitlesByDefault =>
      'Išjunkite subtitrus pagal numatytuosius nustatymus';

  @override
  String get subtitleSize => 'Subtitrų dydis';

  @override
  String get primarySubtitleSlot => 'Pagrindinis takelis';

  @override
  String get secondarySubtitleSlot => 'Antrinis takelis';

  @override
  String get secondarySubtitleTrack => 'Antriniai subtitrai';

  @override
  String get secondaryDelayAdjustment => 'Antrinės delsos reguliavimas';

  @override
  String decreaseValue(String setting) {
    return 'Sumažinti $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Padidinti $setting';
  }

  @override
  String get textFillColor => 'Teksto užpildymo spalva';

  @override
  String get backgroundColor => 'Fono spalva';

  @override
  String get textStrokeColor => 'Teksto potėpio spalva';

  @override
  String get subtitleCustomization => 'Subtitrų tinkinimas';

  @override
  String get subtitleCustomizationDescription => 'Tinkinkite subtitrų išvaizdą';

  @override
  String get subtitleMode => 'Subtitrų režimas';

  @override
  String get subtitleModeFlagged => 'Pažymėtieji';

  @override
  String get subtitleModeAlways => 'Visada';

  @override
  String get subtitleModeForeign => 'Užsienio kalba';

  @override
  String get subtitleModeForced => 'Priverstiniai';

  @override
  String get subtitleModeFlaggedDescription =>
      'Rodo takelius, kurie medijos failo metaduomenyse pažymėti kaip „default“ arba „forced“.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Automatiškai įkelia ir rodo subtitrus kiekvieną kartą paleidus vaizdo įrašą.';

  @override
  String get subtitleModeForeignDescription =>
      'Automatiškai įjungia subtitrus, jei numatytasis garso takelis yra užsienio kalba.';

  @override
  String get subtitleModeForcedDescription =>
      'Įkelia tik subtitrus, aiškiai pažymėtus „forced“ metaduomenų žyme.';

  @override
  String get subtitleModeNoneDescription =>
      'Visiškai išjungia automatinį subtitrų įkėlimą.';

  @override
  String get fallbackSubtitleLanguage => 'Atsarginė subtitrų kalba';

  @override
  String get subtitleStream => 'Subtitrų srautas';

  @override
  String get subtitlePreviewText =>
      'Greita rudoji lapė peršoka per tinginį šunį';

  @override
  String get verticalOffset => 'Vertikalus poslinkis';

  @override
  String get pgsDirectPlay => 'PGS tiesioginis atkūrimas';

  @override
  String get directPlayPgsSubtitles => 'Tiesioginis PGS subtitrų atkūrimas';

  @override
  String get assSsaDirectPlay => 'Tiesioginis ASS/SSA atkūrimas';

  @override
  String get directPlayAssSsaSubtitles =>
      'Tiesioginis ASS/SSA subtitrų atkūrimas';

  @override
  String get white => 'Baltas';

  @override
  String get black => 'Juoda';

  @override
  String get yellow => 'Geltona';

  @override
  String get green => 'Žalia';

  @override
  String get cyan => 'Žydra';

  @override
  String get red => 'Raudona';

  @override
  String get transparent => 'Skaidri';

  @override
  String get semiTransparentBlack => 'Pusiau permatoma juoda';

  @override
  String get semiTransparentWhite => 'Pusiau permatoma balta';

  @override
  String get lightGray => 'Šviesiai pilka';

  @override
  String get darkGray => 'Tamsiai pilka';

  @override
  String get blue => 'Mėlyna';

  @override
  String get magenta => 'Purpurinė';

  @override
  String get global => 'Pasaulinis';

  @override
  String get desktop => 'Darbalaukis';

  @override
  String get mobile => 'Mobilusis';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Įkelti $profile profilio nustatymai.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Nepavyko įkelti $profile profilio nustatymų.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Vietiniai nustatymai sinchronizuoti su $profile profiliu.';
  }

  @override
  String get syncing => 'Sinchronizuojama...';

  @override
  String resetProfileTitle(String profile) {
    return 'Atstatyti $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Taip iš serverio ištrinamas profilis „$profile“, o visiems šio įrenginio sinchronizuotiems nustatymams grąžinamos numatytosios reikšmės.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Taip iš serverio ištrinami visi išsaugoti profiliai, o visiems šio įrenginio sinchronizuotiems nustatymams grąžinamos numatytosios reikšmės.';

  @override
  String profileReset(String profile) {
    return 'Atstatyti numatytuosius $profile profilio nustatymus.';
  }

  @override
  String get resetRatingsTitle =>
      'Atkurti numatytuosius įvertinimų nustatymus?';

  @override
  String get resetRatingsDescription =>
      'Visiems įvertinimų nustatymams bus grąžintos numatytosios reikšmės, įskaitant rodomus šaltinius ir jų tvarką.';

  @override
  String get ratingsReset => 'Atkurti numatytieji įvertinimų nustatymai.';

  @override
  String failedToResetProfile(String profile) {
    return 'Nepavyko atstatyti $profile profilio.';
  }

  @override
  String get profileSyncHidden => 'Profilio sinchronizavimas paslėptas';

  @override
  String get enablePluginSyncDescription =>
      'Papildinio nustatymuose įjunkite serverio papildinio sinchronizavimą, kad čia būtų rodomi profilio valdikliai.';

  @override
  String get quality => 'Kokybė';

  @override
  String get defaultDownloadQuality => 'Numatytoji atsisiuntimo kokybė';

  @override
  String get network => 'Tinklas';

  @override
  String get wifiOnlyDownloads => 'Atsisiuntimai tik per WiFi';

  @override
  String get tvOfflineDownloads => 'Įjungti atsisiuntimus neprisijungus';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Rodyti atsisiuntimo veiksmus elementų puslapiuose';

  @override
  String get reportDownloadsActivity => 'Rodyti atsisiuntimus serveryje';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Leisti serverio administratoriui matyti jūsų perkoduotus atsisiuntimus valdymo skydelyje';

  @override
  String get onlyDownloadOnWifi =>
      'Atsisiųsti tik prisijungus prie Wi-Fi tinklo';

  @override
  String get storage => 'Saugykla';

  @override
  String get storageUsed => 'Panaudota saugyklos vieta';

  @override
  String get manage => 'Tvarkyti';

  @override
  String get calculating => 'Skaičiuojama...';

  @override
  String get downloadLocation => 'Atsisiuntimo vieta';

  @override
  String get defaultLabel => 'Numatytasis';

  @override
  String get sdCard => 'SD kortelė';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android leidžia Moonfin rašyti tik į jai priklausančius aplankus, o šiame įrenginyje nėra išimamos atminties. Įjunkite viršuje esančią parinktį „Išsaugoti atsisiuntimų aplanke“, kad atsisiuntimai būtų saugomi vietoje, kurią pasiekia kitos programėlės.';

  @override
  String get saveToDownloadsFolder => 'Išsaugoti atsisiuntimų aplanke';

  @override
  String get downloadsVisibleToOtherApps =>
      'Atsisiuntimai / Moonfin – matoma kitoms programoms';

  @override
  String get dangerZone => 'Pavojaus zona';

  @override
  String get clearAllDownloads => 'Išvalyti visus atsisiuntimus';

  @override
  String get original => 'Originalus';

  @override
  String get changeDownloadLocation => 'Keisti atsisiuntimo vietą';

  @override
  String get changeDownloadLocationDescription =>
      'Nauji atsisiuntimai bus išsaugoti pasirinktame aplanke. Esami atsisiuntimai liks dabartinėje vietoje ir gali būti tvarkomi iš saugyklos nustatymų.';

  @override
  String get confirm => 'Patvirtinti';

  @override
  String get cannotWriteToFolder =>
      'Neįmanoma įrašyti į pasirinktą aplanką. Pasirinkite kitą vietą arba suteikite saugyklos leidimus.';

  @override
  String get saveToDownloadsFolderQuestion => 'Išsaugoti atsisiuntimų aplanke?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Atsisiųsta medija bus išsaugota jūsų įrenginio aplanke „Atsisiuntimai/Moonfin“. Šiuos failus matys kitos programos, pvz., galerija ar muzikos leistuvas.\n\nEsami atsisiuntimai liks dabartinėje vietoje.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Perkodavimas: likęs laikas nežinomas';

  @override
  String get enable => 'Įjungti';

  @override
  String get clearAllDownloadsWarning =>
      'Taip bus ištrinta visa atsisiųsta medija ir veiksmo atšaukti negalima.';

  @override
  String get clearAll => 'Išvalyti viską';

  @override
  String get navigationStyle => 'Navigacijos stilius';

  @override
  String get topBar => 'Viršutinė juosta';

  @override
  String get leftSidebar => 'Šoninė juosta kairėje';

  @override
  String get showShuffleButton => 'Rodyti „Nustebink mane“ mygtuką';

  @override
  String get showGenresButton => 'Rodyti „Žanrai“ mygtuką';

  @override
  String get showFavoritesButton => 'Rodyti „Mėgstami“ mygtuką';

  @override
  String get showLiveTvButton => 'Rodyti „Tiesioginė TV“ mygtuką';

  @override
  String get showDownloadsButton => 'Rodyti „Atsisiuntimai“ mygtuką';

  @override
  String get showLibrariesInButton => 'Rodyti „Bibliotekos“ mygtuką';

  @override
  String get showLibrariesIndividually => 'Rodyti bibliotekas atskirai';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Rodyti kiekvieną biblioteką kaip atskirą mygtuką navigacijos juostoje, o ne meniu „Bibliotekos“';

  @override
  String get navbarAlwaysExpanded =>
      'Visada rodyti navigacijos juostos užrašus';

  @override
  String get showSeerrButton => 'Rodyti Seerr mygtuką';

  @override
  String get navbarOpacity => 'Navigacijos juostos neskaidrumas';

  @override
  String get navbarColor => 'Navigacijos juostos spalva';

  @override
  String get mediaBarOverlayColor => 'Sluoksnio spalva';

  @override
  String get mediaBarOverlayOpacity => 'Sluoksnio skaidrumas';

  @override
  String get gray => 'Pilka';

  @override
  String get darkBlue => 'Tamsiai Mėlyna';

  @override
  String get purple => 'Violetinė';

  @override
  String get teal => 'žalsvai mėlyna';

  @override
  String get navy => 'Tamsiai mėlyna';

  @override
  String get charcoal => 'Anglis';

  @override
  String get brown => 'Ruda';

  @override
  String get darkRed => 'Tamsiai Raudona';

  @override
  String get darkGreen => 'Tamsiai žalia';

  @override
  String get slate => 'Šiferis';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Bibliotekos ekranas';

  @override
  String get posterLabel => 'Plakatas';

  @override
  String get thumbnailLabel => 'Miniatiūra';

  @override
  String get bannerLabel => 'Reklamjuostė';

  @override
  String get overridePerLibrarySettings => 'Nepaisyti bibliotekos nustatymų';

  @override
  String get applyImageTypeToAllLibraries =>
      'Taikyti vaizdo tipą visoms bibliotekoms';

  @override
  String get multiServerLibraries => 'Kelių serverių bibliotekos';

  @override
  String get showLibrariesFromAllServers =>
      'Rodyti visų prijungtų serverių bibliotekas';

  @override
  String get mergeLibrariesByType => 'Sujungti filmų ir serialų bibliotekas';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Kai įjungtos kelių serverių bibliotekos, visiems serveriams rodoma viena „Filmai“ ir viena „Serialai“ biblioteka. Kelių serverių turimas kūrinys sąraše rodomas tik kartą.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serveriuose',
      few: '$count serveriuose',
      one: '$count serveryje',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Nepakeista $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Neseniai pridėta ir išleista';

  @override
  String get hideWatchedInRecentRows => 'Slėpti žiūrėtus';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Slėpti peržiūrėtą turinį pagrindinio ekrano eilutėse „Neseniai pridėta“ ir „Neseniai išleista“.';

  @override
  String get mergeRecentRowsByType => 'Sujungti naujausias eilutes pagal tipą';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Sujungti atskiras to paties tipo bibliotekas pagrindinio ekrano eilutėse „Neseniai pridėta“ ir „Neseniai išleista“.';

  @override
  String get libraryView => 'Bibliotekos rodinys';

  @override
  String get libraryStyle => 'Vaizdo įrašų bibliotekos stilius';

  @override
  String get libraryStyleDescription =>
      'Classic yra originali antraštė su piktogramų mygtukais. Modern vienoje juostoje pateikia paiešką ir rikiavimo, grupavimo bei filtravimo mygtukus su užrašais. Docked perkelia valdiklius ir raides į šoninį skydelį.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Classic yra originali antraštė su piktogramų mygtukais. Modern po paieška prideda rikiavimo, grupavimo ir filtravimo žymes su užrašais. Docked palieka valdiklius juostoje ekrano apačioje.';

  @override
  String get libraryStyleClassic => 'Classic';

  @override
  String get libraryStyleModern => 'Modern';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Knygų bibliotekos stilius';

  @override
  String get bookLibraryStyleDescription =>
      'Classic yra originalios lentynos po rekomenduojamu kūriniu. Reading Room pirmiausia didelėse kortelėse rodo, ką skaitote. Bookstore leidžia naršyti visą biblioteką tinklelyje.';

  @override
  String get bookLibraryStyleClassic => 'Classic';

  @override
  String get bookLibraryStyleReadingRoom => 'Reading Room';

  @override
  String get bookLibraryStyleBookstore => 'Bookstore';

  @override
  String get musicLibraryStyle => 'Muzikos bibliotekos stilius';

  @override
  String get musicLibraryStyleDescription =>
      'Classic yra originalios eilutės po kortele „Grįžti prie klausymo“. Quick Access prasideda jūsų neseniai klausytų albumų ir grojaraščių tinkleliu. Immersive pirmiausia rodo albumą, kurį šiuo metu klausote.';

  @override
  String get musicLibraryStyleClassic => 'Classic';

  @override
  String get musicLibraryStyleQuickAccess => 'Quick Access';

  @override
  String get musicLibraryStyleImmersive => 'Immersive';

  @override
  String get jumpBackIn => 'Grįžti prie klausymo';

  @override
  String get yourPlaylists => 'Jūsų grojaraščiai';

  @override
  String get fromThisAlbum => 'Iš šio albumo';

  @override
  String get searchMusic => 'Ieškoti muzikos';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serialų',
      few: '$count serialai',
      one: '$count serialas',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count eigoje';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Naršyti visus $count pavadinimų',
      few: 'Naršyti visus $count pavadinimus',
      one: 'Naršyti visus $count pavadinimą',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Ieškoti knygų';

  @override
  String get libraryShowLabel => 'Rodyti';

  @override
  String get libraryAToZ => 'Nuo A iki Ž';

  @override
  String get libraryJumpToLetter => 'Pereiti prie raidės';

  @override
  String get groupItemsIntoCollections => 'Grupuoti elementus į kolekcijas';

  @override
  String get hideCollectionAssociatedItems =>
      'Slėpti kolekcijoms priskirtus bibliotekos elementus naršant bibliotekas';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Pranešimas apie bibliotekos grupavimą';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Norėdami naudoti šį nustatymą, įsitikinkite, kad Jellyfin ar Emby serverio bibliotekos rodymo nustatymuose įjungti bibliotekos nustatymai Grupuoti filmus į kolekcijas ir (arba) Grupuoti serialus į kolekcijas.';

  @override
  String get libraryVisibility => 'Bibliotekos matomumas';

  @override
  String get libraryVisibilityDescription =>
      'Perjungti pagrindinio puslapio matomumą pagal biblioteką. Iš naujo paleiskite „Moonfin“, kad pakeitimai įsigaliotų.';

  @override
  String get showInNavigation => 'Rodyti navigacijoje';

  @override
  String get showInLatestMedia =>
      'Rodyti tarp neseniai pridėtų / išleistų medijos failų';

  @override
  String get libraryOrder => 'Bibliotekų tvarka';

  @override
  String get libraryOrderSubtitle => 'Pasirinkite bibliotekų tvarką';

  @override
  String get libraryOrderDescription =>
      'Jūsų bibliotekos šia tvarka rodomos skiltyje „Mano medija“, neseniai pridėtų elementų eilutėse ir naršymo juostoje. Tvarka išsaugoma jūsų serverio paskyroje, todėl ją naudos ir kitos programėlės, prie kurių prisijungsite.';

  @override
  String get libraryOrderTvHint =>
      'Paspauskite kairėn arba dešinėn, kad perkeltumėte pažymėtą biblioteką.';

  @override
  String get libraryOrderSaveFailed => 'Nepavyko išsaugoti bibliotekų tvarkos';

  @override
  String get sourceLibraries => 'Šaltinių bibliotekos';

  @override
  String get sourceCollections => 'Šaltinių kolekcijos';

  @override
  String get excludedGenres => 'Neįtraukti žanrus';

  @override
  String get selectAll => 'Pasirinkti viską';

  @override
  String itemsSelected(int count) {
    return 'Pasirinkta: $count';
  }

  @override
  String get mediaBar => 'Medijos juosta';

  @override
  String get mediaSources => 'Medijos šaltiniai';

  @override
  String get behavior => 'Elgsena';

  @override
  String get seconds => 'sekundžių';

  @override
  String get mediaBarMode => 'Medijos juostos stilius';

  @override
  String get mediaBarModeDescription =>
      'Pasirinkite iš įvairių medijos juostos stilių arba išjunkite medijos juostą';

  @override
  String get peekHomeRows => 'Pradinio ekrano eilučių užuomina';

  @override
  String get peekHomeRowsDescription =>
      'Rodyti viršutinę pirmos eilutės pusę medijos juostos apačioje';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Išjungta';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Įjungti medijos juostą';

  @override
  String get showFeaturedContentSlideshow =>
      'Rodyti siūlomo turinio skaidrių demonstraciją pagrindiniame puslapyje';

  @override
  String get contentType => 'Turinio tipas';

  @override
  String get mediaBarSourceType => 'Šaltinis';

  @override
  String get mediaBarSourceRandom => 'Atsitiktinis';

  @override
  String get mediaBarSortOrder => 'Rikiavimo tvarka';

  @override
  String get mediaBarSortOrderDescription =>
      'Pasirinktų medijos juostos skaidrių rodymo tvarka';

  @override
  String get mediaBarSortDefault => 'Šaltinio numatytasis';

  @override
  String get mediaBarSortRandom => 'Atsitiktinis';

  @override
  String get mediaBarSortDateAddedNewest => 'Pridėjimo data (nuo naujausių)';

  @override
  String get mediaBarSortDateAddedOldest => 'Pridėjimo data (nuo seniausių)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Išleidimo data (nuo naujausių)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Išleidimo data (nuo senaujausių)';

  @override
  String get mediaBarNewReleaseBanner => 'Naujo išleidimo reklaminė juosta';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Kiek laiko po epizodo rodymo jis dar laikomas nauju.';

  @override
  String get mediaBarNewSeries => 'Naujas serialas';

  @override
  String get mediaBarNewSeason => 'Naujas sezonas';

  @override
  String get mediaBarNewEpisode => 'Naujas epizodas';

  @override
  String get mediaBarNewEpisodes => 'Nauji epizodai';

  @override
  String get mediaBarNewMovie => 'Naujas filmas';

  @override
  String get mediaBarNewReleasesSection => 'Nauji išleidimai';

  @override
  String get mediaBarSourceNewReleasesAll => 'Nauji išleidimai';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Žymėti naujus serialus, sezonus, epizodus ir filmus.';

  @override
  String get mediaBarNewReleaseKinds => 'Etiketės';

  @override
  String get mediaBarNewEpisodeDays => 'Naujo epizodo laikotarpis';

  @override
  String get mediaBarNewMovieDays => 'Naujo filmo laikotarpis';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Kiek laiko filmas laikomas nauju po išleidimo. Kino teatruose rodomi filmai į serverius dažnai patenka kiek vėliau, todėl nustatykite ilgesnį laikotarpį nei epizodams.';

  @override
  String get mediaBarNewMovieDetail => 'Rodyti šūkį';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Po užrašu „Naujas filmas“ rodyti filmo šūkį. Jei jo nėra, lieka tik užrašas.';

  @override
  String get mediaBarFollowedFirst => 'Sekami serialai pirmiausia';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Pirmiausia rodomi serialai, kuriuos jau pradėjote žiūrėti arba pažymėjote kaip mėgstamus.';

  @override
  String get moviesAndTvShows => 'Filmai ir TV serialai';

  @override
  String get moviesOnly => 'Tik filmai';

  @override
  String get tvShowsOnly => 'Tik televizijos laidos';

  @override
  String get itemCount => 'Elementų skaičius';

  @override
  String get noneSelected => 'Nieko nepasirinkta';

  @override
  String get noneExcluded => 'Nėra neįtrauktų';

  @override
  String get autoAdvance => 'Automatinis perėjimas';

  @override
  String get autoAdvanceSlides => 'Automatiškai pereiti prie kitos skaidrės';

  @override
  String get autoAdvanceInterval => 'Automatinio perėjimo intervalas';

  @override
  String get trailerPreview => 'Anonso peržiūra';

  @override
  String get autoPlayTrailers =>
      'Automatiškai paleisti anonsus medijos juostoje po 3 sekundžių';

  @override
  String get trailerAudio => 'Anonsų garsas';

  @override
  String get enableTrailerAudio => 'Įjungti anonsų garsą medijos juostoje';

  @override
  String get trailerVolume => 'Anonso garsumas';

  @override
  String get trailerVolumeDescription =>
      'Kokiu garsumu leidžiami anonsai medijos juostoje';

  @override
  String get trailerCaptions => 'Anonsų subtitrai';

  @override
  String get trailerCaptionsDescription => 'Rodyti „YouTube“ anonsų subtitrus';

  @override
  String get episodePreview => 'Epizodo peržiūra';

  @override
  String get mediaPreview => 'Medijos peržiūra';

  @override
  String get episodePreviewDescription =>
      'Leisti 30 sekundžių peržiūrą tiesiai kortelėje, kai ji pasirenkama, užvedama pelės žymekliu arba ilgai paspaudžiama';

  @override
  String get mediaPreviewDescription =>
      'Leisti 30 sekundžių peržiūrą tiesiai kortelėje, kai ji pasirenkama, užvedama pelės žymekliu arba ilgai paspaudžiama';

  @override
  String get previewAudio => 'Peržiūros garsas';

  @override
  String get enablePreviewAudio => 'Įjungti garsą medijos peržiūroms';

  @override
  String get previewVolume => 'Peržiūros garsumas';

  @override
  String get previewVolumeDescription => 'Medijos peržiūrų garsumas kortelėse';

  @override
  String get latestMedia => 'Neseniai pridėta medija';

  @override
  String get recentlyReleased => 'Neseniai Išleista';

  @override
  String get recentlyReleasedSeriesType =>
      'Neseniai išleistų serialų rikiavimas';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Rikiuoti neseniai išleistų serialų eilutes pagal serialą, naujausią sezoną arba naujausio epizodo rodymo datą';

  @override
  String get myMedia => 'Mano medija';

  @override
  String get myMediaSmall => 'Mano medija (maža)';

  @override
  String get continueWatching => 'Žiūrėti toliau';

  @override
  String get resumeAudio => 'Tęsti klausymą';

  @override
  String get resumeBooks => 'Tęsti knygas';

  @override
  String get activeRecordings => 'Aktyvūs įrašai';

  @override
  String get playlists => 'Grojaraščiai';

  @override
  String get liveTV => 'Tiesioginė TV';

  @override
  String get favoriteChannels => 'Mėgstami kanalai';

  @override
  String get resetToDefaults => 'Atstatyti į numatytuosius nustatymus';

  @override
  String get homeRowPosterSize => 'Pagrindinio ekrano eilutės plakato dydis';

  @override
  String get configureImageTypeForEachRow =>
      'Konfigūruokite vaizdo tipą kiekvienai įjungtai pagrindinio ekrano eilutei';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Sujungti „Žiūrėti toliau“ ir „Kitas“';

  @override
  String get combineBothRows =>
      'Sujungti abi eilutes į vieną pagrindinio ekrano skiltį';

  @override
  String get continueWatchingDefaultAction => 'Numatytasis veiksmas';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Ką daro pasirinktas „Žiūrėti toliau“ ar „Kitas“ elementas';

  @override
  String get goToDetailsScreen => 'Rodyti išsamią informaciją';

  @override
  String get playImmediately => 'Paleisti iš karto';

  @override
  String get nextUpMaxDays => 'Daugiausia dienų skiltyje „Kitas“';

  @override
  String get nextUpMaxDaysDescription =>
      'Kiek laiko serialas lieka skiltyje „Kitas“ po paskutinio žiūrėjimo';

  @override
  String daysValue(int days) {
    return '$days dienos';
  }

  @override
  String get fullScreenRows => 'Išskleistos eilutės';

  @override
  String get fullScreenRowsDescription =>
      'Rodyti tik po vieną pagrindinio ekrano eilutę';

  @override
  String get homeRowsPadding => 'Eilučių paraštės';

  @override
  String get homeRowsPaddingDescription =>
      'Tinkinkite tarpus tarp pagrindinio ekrano eilučių';

  @override
  String get homeRowsPaddingClassic => 'Classic eilučių tarpas';

  @override
  String get homeRowsPaddingModern => 'Modern eilučių tarpas';

  @override
  String get homeRowsGenresAndStudios => 'Žanrai ir studijos';

  @override
  String get homeRowsExternalLists => 'Išoriniai sąrašai';

  @override
  String get homeRowsStreamingServices => 'Srautinio perdavimo paslaugos';

  @override
  String get perRowSettings => 'Eilučių nustatymai';

  @override
  String get autoLogin => 'Automatinis prisijungimas';

  @override
  String get lastUser => 'Paskutinis naudotojas';

  @override
  String get currentUser => 'Dabartinis naudotojas';

  @override
  String get alwaysAuthenticate => 'Visada patvirtinti tapatybę';

  @override
  String get requirePasswordWithToken =>
      'Reikalauti slaptažodžio, net jei yra išsaugotas prieigos raktas';

  @override
  String get confirmExit => 'Patvirtinti išėjimą';

  @override
  String get showConfirmationBeforeExiting =>
      'Rodyti patvirtinimą prieš išeinant';

  @override
  String get blockContentWithRatings =>
      'Blokuoti turinį su šiais įvertinimais:';

  @override
  String get noContentRatingsFound =>
      'Šiame serveryje dar nerasta jokių turinio įvertinimų.';

  @override
  String get couldNotLoadServerRatings =>
      'Nepavyko įkelti serverio įvertinimų. Rodomi tik išsaugoti įvertinimai.';

  @override
  String get couldNotRefreshRatings =>
      'Nepavyko atnaujinti įvertinimų iš serverio. Rodomi išsaugoti įvertinimai.';

  @override
  String get enablePinCode => 'Įjungti PIN kodą';

  @override
  String get pinSynced => 'PIN sinchronizuotas';

  @override
  String get pinResetFailed =>
      'Nepavyko išvalyti PIN kodo serveryje. Jei jis vis dar nustatytas, paprašykite serverio administratoriaus jį pašalinti.';

  @override
  String get requirePinToAccess =>
      'Reikalauti PIN kodo, kad galėtumėte pasiekti paskyrą';

  @override
  String get changePin => 'Pakeisti PIN kodą';

  @override
  String get setNewPinCode => 'Nustatykite naują PIN kodą';

  @override
  String get removePin => 'Pašalinti PIN kodą';

  @override
  String get removePinProtection => 'Pašalinti PIN kodo apsaugą';

  @override
  String get screensaver => 'Ekrano užsklanda';

  @override
  String get inAppScreensaver => 'Programėlės ekrano užsklanda';

  @override
  String get enableBuiltInScreensaver => 'Įjungti įtaisytąją ekrano užsklandą';

  @override
  String get mode => 'Režimas';

  @override
  String get libraryArt => 'Iliustracijos iš bibliotekos';

  @override
  String get logo => 'Logotipas';

  @override
  String get clock => 'Laikrodis';

  @override
  String get timeout => 'Neveiklumo laikas';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Pritemdymo lygis';

  @override
  String get screensaverDuringAudio =>
      'Rodyti klausantis muzikos ir audioknygų';

  @override
  String get screensaverDuringAudioDescription =>
      'Leiskite įsijungti ekrano užsklandai, kai leidžiami garso įrašai – taip albumo viršelis nebus rodomas ekrane valandų valandas.';

  @override
  String get sleepAfterIdle => 'Leisti televizoriui užmigti po';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Uždaryti Moonfin, kai tiek laiko nepaspaudžiamas joks mygtukas, kad galėtų veikti televizoriaus ekrano užsklanda ir miego laikmatis. Pristabdytas turinys pirmiausia sustabdomas, todėl išlieka vieta, kurioje baigėte žiūrėti.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Jei tiek laiko nepaspaudžiamas joks mygtukas, ekranas perduodamas paties Apple TV ekrano užsklandai ir miego nustatymui. Moonfin lieka atidaryta, todėl tęsite nuo tos pačios vietos.';

  @override
  String get maxAgeRating => 'Maksimalus amžiaus įvertinimas';

  @override
  String get any => 'Bet koks';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Reikalauti amžiaus cenzo';

  @override
  String get onlyShowRatedContent => 'Rodyti tik įvertintą turinį';

  @override
  String get displayClockDuringScreensaver =>
      'Rodyti laikrodį ekrano užsklandos metu';

  @override
  String get clockModeStatic => 'Statiškas';

  @override
  String get clockModeBouncing => 'Šokinėjantis';

  @override
  String get screensaverGeneralSettings => 'Bendrieji nustatymai';

  @override
  String get screensaverVisualComponents => 'Vizualiniai komponentai';

  @override
  String get screensaverLibraryContent => 'Bibliotekos turinys';

  @override
  String get screensaverBackdrop => 'Fonas';

  @override
  String get screensaverBackdropBlack => 'Juodas';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Papildomas komponentas';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin logotipas';

  @override
  String get screensaverComponentRunner => 'Bėgikas';

  @override
  String get screensaverComponentMovement => 'Komponento judėjimas';

  @override
  String get screensaverComponentPosition => 'Komponento padėtis';

  @override
  String get screensaverComponentSize => 'Komponento dydis';

  @override
  String get screensaverSourceLibrariesDefault => 'Visi (numatytasis)';

  @override
  String get rottenTomatoesCritics => 'Supuvę pomidorai (kritikai)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (auditorija)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritiškas';

  @override
  String get metacriticUser => 'Metacritic (naudotojai)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Pašto dėžutė';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Bendruomenės įvertinimas';

  @override
  String get ratings => 'Įvertinimai';

  @override
  String get additionalRatings => 'Papildomi įvertinimai';

  @override
  String get mdblistWatchingNow => 'Žiūrima per MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return 'Žiūri: $count';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users dabar žiūri · $movies filmai · $shows serialai';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users šiandien žiūrėjo · $movies filmai · $shows serialai';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Rodyti MDBList ir TMDB įvertinimus';

  @override
  String get ratingLabels => 'Įvertinimo etiketės';

  @override
  String get showLabelsNextToIcons =>
      'Rodyti etiketes šalia įvertinimo piktogramų';

  @override
  String get ratingBadges => 'Įvertinimo ženkleliai';

  @override
  String get showDecorativeBadges =>
      'Rodyti dekoratyvinius ženklelius už įvertinimų';

  @override
  String get episodeRatings => 'Epizodų įvertinimai';

  @override
  String get showRatingsOnEpisodes => 'Rodyti atskirų epizodų įvertinimus';

  @override
  String get ratingSources => 'Įvertinimo šaltiniai';

  @override
  String get ratingSourcesDescription =>
      'Įjunkite ir pertvarkykite įvertinimo šaltinius, rodomus visoje programėlėje';

  @override
  String get pluginDetected => 'Papildinys aptiktas';

  @override
  String get pluginNotDetected => 'Papildinys neaptiktas';

  @override
  String get pluginNotDetectedDescription =>
      'Serverio papildinys šiuo metu neaptiktas. Vietiniai nustatymai vis tiek naudoja išsaugotas vertes arba įtaisytuosius numatytuosius nustatymus.';

  @override
  String get moonbaseAddress => 'Moonbase adresas';

  @override
  String get pluginConnected => 'Prisijungta';

  @override
  String pluginConnectedVersion(String version) {
    return 'Prisijungta, versija $version';
  }

  @override
  String get pluginSyncOn => 'Sinchronizavimas įjungtas';

  @override
  String get pluginSyncOff => 'Sinchronizavimas išjungtas';

  @override
  String get syncProfileDescription =>
      'Šis įrenginys sinchronizuojamas su pasirinktu profiliu, kol nepasirinksite kito.';

  @override
  String get profileAppliesEverywhere => 'Taikoma visur';

  @override
  String get profileOverridesGlobal => 'Pakeičia visuotinius nustatymus';

  @override
  String get profileThisDevice => 'Šis įrenginys';

  @override
  String get profileLoad => 'Įkelti';

  @override
  String get profileLoadSubtitle => 'Iš serverio į šį įrenginį';

  @override
  String get profileSaveSubtitle => 'Iš šio įrenginio į serverį';

  @override
  String resetNamedProfile(String profile) {
    return 'Atstatyti profilį: $profile';
  }

  @override
  String get recentRequests => 'Naujausi prašymai';

  @override
  String get recentlyAdded => 'Neseniai pridėta';

  @override
  String get trending => 'Tendencijos';

  @override
  String get popularMovies => 'Populiarūs filmai';

  @override
  String get movieGenres => 'Filmų žanrai';

  @override
  String get upcomingMovies => 'Būsimi filmai';

  @override
  String get studios => 'Studijos';

  @override
  String get popularSeries => 'Populiarūs serialai';

  @override
  String get seriesGenres => 'Serialo žanrai';

  @override
  String get upcomingSeries => 'Būsimas serialas';

  @override
  String get networks => 'Tinklai';

  @override
  String get tags => 'Žymos';

  @override
  String get genresAndTags => 'Žanrai ir žymės';

  @override
  String get seerrDiscoveryRows => 'Seerr atradimų eilutės';

  @override
  String get seerrDiscoverSliders => 'Seerr „Atrasti“ juostos';

  @override
  String get yourWatchlist => 'Jūsų žiūrėjimo sąrašas';

  @override
  String get resetRowsToDefaults =>
      'Iš naujo nustatyti eilutes į numatytuosius nustatymus';

  @override
  String get enableSeerr => 'Įjungti Seerr';

  @override
  String get showSeerrInNavigation =>
      'Rodyti Seerr navigacijoje (reikalingas serverio papildinys)';

  @override
  String get seerrUnavailable =>
      'Nepasiekiamas, nes serverio papildinio Seerr palaikymas išjungtas.';

  @override
  String get nsfwFilter => 'NSFW filtras';

  @override
  String get hideAdultContent =>
      'Slėpti suaugusiesiems skirtą turinį rezultatuose';

  @override
  String get showMissingCollectionItems =>
      'Rodyti trūkstamus kolekcijos elementus';

  @override
  String get showMissingCollectionItemsDesc =>
      'Įtraukti trūkstamus elementus kolekcijų puslapiuose';

  @override
  String get showSeerrAvailabilityBadges => 'Rodyti Seerr pasiekiamumo žymes';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Rodyti Seerr būseną prie plakatų ir sezonų visoje programoje';

  @override
  String get seerrBadgeStyle => 'Ženkliuko stilius';

  @override
  String get seerrBadgeStyleDescription =>
      'Žymė parodo Seerr tašką kampe. Viršelio juosta pateikia būseną per visą plakato viršų.';

  @override
  String get seerrBadgeStyleBadge => 'Ženklelis';

  @override
  String get seerrNotificationsSection => 'Pranešimai';

  @override
  String get seerrNotifyNewRequestsTitle => 'Naujų užklausų pranešimai';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Pranešti, kai kas nors pateikia užklausą';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Užklausų atnaujinimai';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Patvirtinta, atmesta ir įtraukta į jūsų biblioteką';

  @override
  String get seerrNotifyIssuesTitle => 'Problemų atnaujinimai';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Naujos problemos, atsakymai ir sprendimai';

  @override
  String get seerrNotifyNewMediaTitle => 'Pridėta nauja medija';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Bet kas naujo, įtraukto į serverio biblioteką';

  @override
  String get seerrTestNotification => 'Siųsti bandomąjį pranešimą';

  @override
  String get seerrTestNotificationDesc =>
      'Patikrinti pranešimų pristatymą programoje ir fone';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString įrenginių',
      few: '$countString įrenginius',
      one: '$countString įrenginį',
    );
    return 'Išsiųsta į $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Pranešimas programėlėje išsiųstas. Serverio tiesioginiai pranešimai neįjungti.';

  @override
  String get seerrTestNotificationFailed =>
      'Nepavyko išsiųsti bandomojo pranešimo';

  @override
  String get seerrPushServerStatus => 'Tiesioginiai serverio pranešimai';

  @override
  String get seerrPushDeviceStatus => 'Tiesioginiai įrenginio pranešimai';

  @override
  String get seerrPushDeviceRegistered => 'Užregistruota';

  @override
  String get seerrPushDeviceNotRegistered => 'Neužregistruota';

  @override
  String get notificationsTitle => 'Pranešimai';

  @override
  String get notificationsSettingsSubtitle =>
      'Pranešimai iš serverio, tylos valandos ir istorija';

  @override
  String get notificationsSeerrLink =>
      'Pasirinkite, kokius užklausų, problemų ir bibliotekos pranešimus gauti';

  @override
  String get notificationsLibrarySection => 'Biblioteka';

  @override
  String get notificationsNewEpisodes => 'Nauji epizodai';

  @override
  String get notificationsNewEpisodesDescription =>
      'Apie filmus pranešama visada. Jūsų žiūrimi serialai – tai tie, kuriuos pridėjote prie mėgstamiausių arba jau pradėjote žiūrėti.';

  @override
  String get notificationsNewEpisodesAll => 'Visi serialai';

  @override
  String get notificationsNewEpisodesWatching => 'Tik mano žiūrimi serialai';

  @override
  String get notificationsRecordings => 'Įrašai';

  @override
  String get notificationsRecordingsSubtitle =>
      'Kai suplanuotas įrašymas baigiasi arba nepavyksta';

  @override
  String get notificationsOtherSection => 'Kita';

  @override
  String get quietHours => 'Tylos valandos';

  @override
  String get quietHoursSubtitle =>
      'Sulaikyti telefono pranešimus ir pasibaigus tylos valandoms atsiųsti vieną suvestinę';

  @override
  String get quietHoursStart => 'Prasideda';

  @override
  String get quietHoursEnd => 'Baigiasi';

  @override
  String get notificationHistory => 'Pranešimų istorija';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString neskaitytų',
      few: '$countString neskaityti',
      one: '$countString neskaitytas',
      zero: 'Nėra neskaitytų',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Pranešimų dar nėra';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString įrenginių',
      few: '$countString įrenginius',
      one: '$countString įrenginį',
    );
    return 'Išsiųsta į $_temp0.';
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
          '$countString įrenginių nebėra užregistruota ir jie buvo pašalinti.',
      few: '$countString įrenginiai nebėra užregistruoti ir buvo pašalinti.',
      one: '$countString įrenginys nebėra užregistruotas ir buvo pašalintas.',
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
      other: '$countString įrenginių nepavyko pasiekti.',
      few: '$countString įrenginių nepavyko pasiekti.',
      one: '$countString įrenginio nepavyko pasiekti.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Pranešimas programėlėje išsiųstas. Nėra įrenginių, užregistruotų tiesioginiams pranešimams.';

  @override
  String get notificationChannelGeneral => 'Bendra';

  @override
  String get notificationChannelRequests => 'Naujos užklausos';

  @override
  String get notificationChannelRequestUpdates => 'Užklausų atnaujinimai';

  @override
  String get notificationChannelIssues => 'Problemos';

  @override
  String get notificationChannelNewMedia => 'Nauja medija';

  @override
  String get notificationChannelReminders => 'Priminimai';

  @override
  String get notificationChannelMessages => 'Serverio žinutės';

  @override
  String get notificationChannelWatchParty => 'Bendri žiūrėjimai';

  @override
  String get notificationChannelRecordings => 'Įrašai';

  @override
  String loggedInAs(String username) {
    return 'Prisijungta kaip: $username';
  }

  @override
  String get discoverRows => 'Seerr atradimų puslapis';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Įjunkite eilutes, kurios bus rodomos Seerr pagrindiniame puslapyje. Vilkite, kad pakeistumėte tvarką. Pasirinktinė tvarka sinchronizuojama su Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Įjunkite eilutes, kurios bus rodomos Seerr pagrindiniame puslapyje. Vilkite, kad pakeistumėte tvarką. Pasirinktinė tvarka sinchronizuojama su Moonbase.';

  @override
  String get enabled => 'Įjungta';

  @override
  String get hidden => 'Paslėpta';

  @override
  String get aboutTitle => 'Apie';

  @override
  String versionValue(String version) {
    return '$version versija';
  }

  @override
  String get openSourceLicenses => 'Atvirojo kodo licencijos';

  @override
  String get sourceCode => 'Šaltinio kodas';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Patikrinti, ar nėra atnaujinimų dabar';

  @override
  String get checksLatestDesktopRelease =>
      'Tikrina naujausią šios platformos darbalaukio leidimą';

  @override
  String get youAreUpToDate => 'Jūs esate atnaujintas.';

  @override
  String get couldNotCheckForUpdates =>
      'Šiuo metu nepavyko patikrinti, ar yra naujinimų.';

  @override
  String get noCompatibleUpdate =>
      'Nerasta šiai platformai suderinamo naujinimo paketo.';

  @override
  String get updateChecksNotSupported =>
      'Atnaujinimo patikrinimai šioje platformoje nepalaikomi.';

  @override
  String get updateNotificationsDisabled =>
      'Pranešimai apie atnaujinimus išjungti.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Palaukite prieš tikrindami dar kartą.';

  @override
  String get latestUpdateAlreadyShown =>
      'Paskutinis atnaujinimas jau buvo parodytas.';

  @override
  String get updateAvailable => 'Galimas atnaujinimas.';

  @override
  String updateAvailableVersion(String version) {
    return 'Galimas naujinys: v$version';
  }

  @override
  String get updateNotifications => 'Atnaujinti pranešimus';

  @override
  String get showWhenUpdatesAvailable => 'Rodyti, kada yra naujinių';

  @override
  String updateAvailableTitle(String version) {
    return 'Galima v$version';
  }

  @override
  String get readReleaseNotes => 'Perskaitykite leidimo pastabas';

  @override
  String get downloadingUpdate => 'Atsisiunčiamas naujinys...';

  @override
  String get updateDownloadFailed =>
      'Nepavyko atsisiųsti naujinimo. Bandykite dar kartą.';

  @override
  String get openReleasesPage => 'Atidaryti leidimų puslapį';

  @override
  String get navigation => 'Navigacija';

  @override
  String get watchedIndicatorsBackdrops => 'Žiūrėtų indikatoriai, fonai';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Žymeklio spalva, žiūrėtų indikatoriai, fonai';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navigacijos juostos stilius, įrankių juostos mygtukai, išvaizda';

  @override
  String get featuredContentAppearance => 'Teminis turinys, išvaizda';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Vaizdų talpyklos riba';

  @override
  String get clearImageCache => 'Išvalyti vaizdų talpyklą';

  @override
  String get imageCacheCleared => 'Vaizdų talpykla išvalyta';

  @override
  String get clear => 'Išvalyti';

  @override
  String get browse => 'Naršyti';

  @override
  String get noResults => 'Jokių rezultatų';

  @override
  String get seerrAvailableStatus => 'Pasiekiama';

  @override
  String get seerrRequestedStatus => 'Paprašyta';

  @override
  String get seerrDownloading => 'Atsisiunčiama';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Atsisiunčiama · $done / $total';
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
    return 'Atsisiunčiama · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importuojama';

  @override
  String get seerrWaitingForImport => 'Atsisiųsta, laukiama importavimo';

  @override
  String get seerrDownloadStalled => 'Sustojęs';

  @override
  String get seerrDownloadFailed => 'Atsisiuntimas nepavyko';

  @override
  String get seerrImportBlocked => 'Importavimas užblokuotas';

  @override
  String get seerrNotFoundYet => 'Dar nerasta';

  @override
  String get seerrSearchingIndexers => 'Ieškoma indeksuotojuose';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Dar nerasta · ieškota $when';
  }

  @override
  String get seerrNotAvailableYet => 'Dar nepasiekiama';

  @override
  String seerrAvailableOn(String date) {
    return 'Pasiekiama $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Kitas epizodas $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Ieškoti kitos versijos';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service pašalins $release iš atsisiuntimų kliento, užblokuos šią versiją, kad ji nebūtų vėl paimta, ir ieškos kitos.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Pašalinta. $service ieško kitos versijos.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Nepavyko pašalinti atsisiuntimo';

  @override
  String itemsCount(int count) {
    return 'Elementai: $count';
  }

  @override
  String get seerrSettings => 'Seerr nustatymai';

  @override
  String get requestMore => 'Prašyti daugiau';

  @override
  String get requestMore4k => 'Pateikti papildomą 4K užklausą';

  @override
  String get request => 'Prašymas';

  @override
  String get request4k => 'Pateikti 4K užklausą';

  @override
  String get requested4k => '4K užklausta';

  @override
  String get cancelRequest => 'Atšaukti užklausą';

  @override
  String get cancelRequest4k => 'Atšaukti 4K užklausą';

  @override
  String get playInMoonfin => 'Leisti per Moonfin';

  @override
  String get requestedByLabel => 'Užklausą pateikė';

  @override
  String requestedByName(String name) {
    return 'Užklausą pateikė $name';
  }

  @override
  String get manageRequests => 'Tvarkyti užklausas';

  @override
  String get watchlist => 'Žiūrėjimo sąrašas';

  @override
  String get onWatchlist => 'Žiūrėjimo sąraše';

  @override
  String get approve => 'Patvirtinti';

  @override
  String get declineAction => 'Atmesti';

  @override
  String get similar => 'Panašus';

  @override
  String get recommendations => 'Rekomendacijos';

  @override
  String cancelRequestForTitle(String title) {
    return 'Atšaukti „$title“ užklausą?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Atšaukti „$title“ užklausas ($count)?';
  }

  @override
  String get keep => 'Laikyti';

  @override
  String get removeRequest => 'Pašalinti užklausą';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Jūsų nepavykusi užklausa „$title“ bus ištrinta. Vėliau galėsite pateikti ją iš naujo.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Užklausa nepašalinta. Ji buvo pakartota arba dalis jos jau gauta.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Nepavykusi naudotojo $name užklausa „$title“ bus ištrinta. Naudotojas vėliau galės pateikti ją iš naujo.';
  }

  @override
  String get removeFailedRequestError =>
      'Nepavyko pašalinti užklausos. Bandykite dar kartą.';

  @override
  String get itemNotFoundInLibrary =>
      'Elementas nerastas jūsų Moonfin bibliotekoje';

  @override
  String get errorSearchingLibrary => 'Klaida ieškant bibliotekoje';

  @override
  String budgetAmount(String amount) {
    return 'Biudžetas: $amount \$';
  }

  @override
  String revenueAmount(String amount) {
    return 'Pajamos: $amount \$';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Pateikti $type užklausą';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Pateikti 4K užklausą ($type)';
  }

  @override
  String get submitRequest => 'Pateikti užklausą';

  @override
  String get allSeasons => 'Visi sezonai';

  @override
  String get seerrSeriesContinuing =>
      'Serialas tęsiamas · Galima pateikti užklausą būsimiems sezonams';

  @override
  String get seerrSeriesMatchDescription =>
      'Šio serialo nepavyko susieti automatiškai. Žemiau pasirinkite tinkamą.';

  @override
  String get seerrSeriesNoMatch =>
      'Nepavyko rasti šio serialo atitikmens, todėl užklausos pateikti negalima.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr nerado šio serialo atitikmens arba nepavyko su juo susisiekti. Bandykite dar kartą arba patikrinkite serialą sistemoje Seerr.';

  @override
  String get advancedOptions => 'Išplėstinės parinktys';

  @override
  String get noServiceServersConfigured =>
      'Paslaugų serveriai nesukonfigūruoti';

  @override
  String get server => 'Serveris';

  @override
  String get qualityProfile => 'Kokybės profilis';

  @override
  String get rootFolder => 'Šakninis aplankas';

  @override
  String get showMore => 'Rodyti daugiau';

  @override
  String get appearances => 'Vaidmenys';

  @override
  String get crewSection => 'Kūrybinė grupė';

  @override
  String get noRequests => 'Jokių prašymų';

  @override
  String get pendingStatus => 'Laukiama';

  @override
  String get declinedStatus => 'Atmesta';

  @override
  String get partiallyAvailable => 'Iš dalies prieinamas';

  @override
  String get downloadingStatus => 'Atsisiunčiama';

  @override
  String get approvedStatus => 'Patvirtinta';

  @override
  String get notRequestedStatus => 'Neprašoma';

  @override
  String get blocklistedStatus => 'Juodajame sąraše';

  @override
  String get deletedStatus => 'Ištrinta';

  @override
  String get failedStatus => 'Nepavyko';

  @override
  String get processingStatus => 'Apdorojama';

  @override
  String modifiedByName(String name) {
    return 'Pakeitė $name';
  }

  @override
  String get completedStatus => 'Užbaigta';

  @override
  String get requestErrorDuplicate => 'Šio pavadinimo užklausa jau pateikta';

  @override
  String get requestErrorQuota => 'Pasiektas užklausų limitas';

  @override
  String get requestErrorBlocklisted =>
      'Šis pavadinimas įtrauktas į blokuojamųjų sąrašą';

  @override
  String get requestErrorNoSeasons =>
      'Nebeliko sezonų, kuriems būtų galima pateikti užklausą';

  @override
  String get requestErrorPermission =>
      'Neturite leidimo pateikti šios užklausos';

  @override
  String get seerrRequestsTitle => 'Užklausos';

  @override
  String get seerrIssuesTitle => 'Problemos';

  @override
  String get sortNewest => 'Naujausi';

  @override
  String get sortLastModified => 'Paskutinį kartą keista';

  @override
  String get noIssues => 'Problemų nėra';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Liko $remaining iš $limit filmų užklausų';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Liko $remaining iš $limit sezonų užklausų';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Dalis iš $name';
  }

  @override
  String get viewCollection => 'Peržiūrėti kolekciją';

  @override
  String get requestCollection => 'Užklausti kolekciją';

  @override
  String requestMoviesCount(int count) {
    return 'Pateikti užklausą dėl $count filmų';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Prašoma $current iš $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Pateikta užklausų dėl $count filmų';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Pateikta $ok iš $total filmų užklausų';
  }

  @override
  String get reportIssue => 'Pranešti apie problemą';

  @override
  String get issueTypeVideo => 'Vaizdo įrašas';

  @override
  String get issueTypeAudio => 'Garsas';

  @override
  String get issueTypeMetadata => 'Išsami informacija arba iliustracija';

  @override
  String get issueTypeVersion => 'Netinkama versija arba leidimas';

  @override
  String get issueDetailsOptional => 'Išsami informacija (neprivaloma)';

  @override
  String get issueDetailsRequiredHint =>
      'Aprašykite problemą, kad galėtumėte apie ją pranešti kategorijoje „Kita“.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Įveskite ne daugiau kaip $max simbolių.';
  }

  @override
  String get issueReportPrivate =>
      'Jūsų pranešimą matote tik jūs ir administratoriai.';

  @override
  String get issueReportSharedWithTracker =>
      'Jūsų pranešimą „Silo“ matote tik jūs ir administratoriai. Jis taip pat kartu su jūsų vardu siunčiamas į administratorių naudojamą problemų sekimo sistemą.';

  @override
  String get issueReported => 'Pranešta apie problemą';

  @override
  String get issueStatusDismissed => 'Atmesta';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pranešimų',
      few: '$count pranešimai',
      one: '$count pranešimas',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Pranešė $name ir dar $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Komentarai taip pat siunčiami į jūsų serverio administratorių naudojamą problemų sekimo sistemą.';

  @override
  String get withdrawIssueAction => 'Atsiimti pranešimą';

  @override
  String get withdrawIssueConfirm =>
      'Atsiimti pranešimą apie šią problemą? Jūsų pranešimas ir komentarai bus ištrinti.';

  @override
  String get deleteSiloIssueConfirm =>
      'Ištrinti šią problemą? Jos pranešimai ir laiko juosta bus ištrinti. Bet kokia kopija problemų sekimo sistemoje liks.';

  @override
  String get issueReportDisabled =>
      'Pranešimai apie problemas šiame serveryje išjungti.';

  @override
  String get issueReportUnavailable => 'Šis turinys jums nebeprieinamas.';

  @override
  String get issueReportQuota =>
      'Turite per daug neišspręstų problemų. Apie naujas galėsite pranešti, kai dalis jų bus išspręsta.';

  @override
  String get issueReportLater =>
      'Šiuo metu negalite pranešti apie daugiau problemų. Bandykite dar kartą vėliau.';

  @override
  String get issueReportFailed =>
      'Nepavyko pranešti apie šią problemą. Bandykite dar kartą.';

  @override
  String get issueActionFailed =>
      'Nepavyko atnaujinti šios problemos. Bandykite dar kartą.';

  @override
  String get whatsWrong => 'Kas negerai?';

  @override
  String get allEpisodes => 'Visi epizodai';

  @override
  String get episode => 'Epizodas';

  @override
  String get openStatus => 'Atvira';

  @override
  String get resolvedStatus => 'Išspręsta';

  @override
  String get resolveAction => 'Išspręsti';

  @override
  String get reopenAction => 'Atidaryti iš naujo';

  @override
  String reportedByName(String name) {
    return 'Pranešė $name';
  }

  @override
  String commentsCount(int count) {
    return 'Komentarų: $count';
  }

  @override
  String get addComment => 'Pridėti komentarą';

  @override
  String get deleteIssueConfirm => 'Ištrinti šią problemą?';

  @override
  String get submitReport => 'Pateikti pranešimą';

  @override
  String get tmdbScore => 'TMDB balas';

  @override
  String get releaseDateLabel => 'Išleidimo data';

  @override
  String get firstAirDateLabel => 'Pirmasis eterio pasimatymas';

  @override
  String get revenueLabel => 'Pajamos';

  @override
  String get runtimeLabel => 'Trukmė';

  @override
  String get budgetLabel => 'Biudžetas';

  @override
  String get originalLanguageLabel => 'Originalo kalba';

  @override
  String get seasonsLabel => 'Sezonai';

  @override
  String get episodesLabel => 'Epizodai';

  @override
  String get access => 'Prieiga';

  @override
  String get add => 'Pridėti';

  @override
  String get address => 'Adresas';

  @override
  String get analytics => 'Analizė';

  @override
  String get catalog => 'Katalogas';

  @override
  String get content => 'Turinys';

  @override
  String get copy => 'Kopijuoti';

  @override
  String get create => 'Sukurti';

  @override
  String get disable => 'Išjungti';

  @override
  String get done => 'Atlikta';

  @override
  String get edit => 'Redaguoti';

  @override
  String get encoding => 'Kodavimas';

  @override
  String get error => 'Klaida';

  @override
  String get forward => 'Pirmyn';

  @override
  String get general => 'Bendra';

  @override
  String get go => 'Eik';

  @override
  String get install => 'Įdiegti';

  @override
  String get installed => 'Įdiegta';

  @override
  String get interval => 'Intervalas';

  @override
  String get name => 'Vardas';

  @override
  String get networking => 'Tinklo kūrimas';

  @override
  String get next => 'Kitas';

  @override
  String get path => 'Kelias';

  @override
  String get paused => 'Pristabdyta';

  @override
  String get permissions => 'Leidimai';

  @override
  String get processing => 'Apdorojimas';

  @override
  String get profile => 'Profilis';

  @override
  String get provider => 'Teikėjas';

  @override
  String get refresh => 'Atnaujinti';

  @override
  String get remote => 'Pultelis';

  @override
  String get rename => 'Pervardyti';

  @override
  String get revoke => 'Atšaukti';

  @override
  String get role => 'Vaidmuo';

  @override
  String get root => 'Šaknis';

  @override
  String get run => 'Bėk';

  @override
  String get search => 'Ieškoti';

  @override
  String get select => 'Pasirinkti';

  @override
  String get send => 'Siųsti';

  @override
  String get sessions => 'Sesijos';

  @override
  String get set => 'Nustatyti';

  @override
  String get status => 'Būsena';

  @override
  String get stop => 'Stabdyti';

  @override
  String get streaming => 'Srautinis perdavimas';

  @override
  String get time => 'Laikas';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Pašalinti';

  @override
  String get up => 'Aukštyn';

  @override
  String get update => 'Atnaujinti';

  @override
  String get upload => 'Įkelti';

  @override
  String get unmute => 'Įjungti garsą';

  @override
  String get mute => 'Nutildyti';

  @override
  String get branding => 'Prekės ženklas';

  @override
  String get adminDrawerDashboard => 'Prietaisų skydelis';

  @override
  String get adminDrawerAnalytics => 'Analizė';

  @override
  String get adminDrawerSettings => 'Nustatymai';

  @override
  String get adminDrawerBranding => 'Prekės ženklas';

  @override
  String get adminDrawerUsers => 'Naudotojai';

  @override
  String get adminDrawerLibraries => 'Bibliotekos';

  @override
  String get adminDrawerDisplay => 'Rodymas';

  @override
  String get adminDrawerMetadata => 'Metaduomenys';

  @override
  String get adminDrawerNfo => 'NFO nustatymai';

  @override
  String get adminDrawerTranscoding => 'Perkodavimas';

  @override
  String get adminDrawerResume => 'Tęsti';

  @override
  String get adminDrawerStreaming => 'Srautinis perdavimas';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Prietaisai';

  @override
  String get adminDrawerActivity => 'Veikla';

  @override
  String get adminDrawerNetworking => 'Tinklo kūrimas';

  @override
  String get adminDrawerApiKeys => 'API raktai';

  @override
  String get adminDrawerBackups => 'Atsarginės kopijos';

  @override
  String get adminDrawerLogs => 'Žurnalai';

  @override
  String get adminDrawerScheduledTasks => 'Suplanuotos užduotys';

  @override
  String get adminDrawerPlugins => 'Papildiniai';

  @override
  String get adminDrawerRepositories => 'Saugyklos';

  @override
  String get adminDrawerLiveTv => 'Tiesioginė TV';

  @override
  String get adminExitTooltip => 'Išeiti iš administratoriaus';

  @override
  String get adminPremiereNoteLiveTv =>
      'Tiesioginei TV reikia Emby Premiere. Be šios prenumeratos serveris neimportuoja kanalų ir nieko neįrašo.';

  @override
  String get adminPremiereNoteBackups =>
      'Pasibaigus bandomajam laikotarpiui, „Backup & Restore“ funkcijai reikalinga „Emby Premiere“.';

  @override
  String get adminGeneralRunAtStartup => 'Paleisti serverį įjungiant sistemą';

  @override
  String get adminGeneralLaunchWebApp =>
      'Atidaryti žiniatinklio programą naršyklėje paleidus serverį';

  @override
  String get adminGeneralBannerText =>
      'Pagrindinio ekrano reklamjuostė tekstas';

  @override
  String get adminGeneralBannerTextHelp =>
      'Rodoma kiekvienam naudotojui jo pagrindiniame ekrane';

  @override
  String get adminGeneralSectionMaintenance => 'Priežiūros režimas';

  @override
  String get adminGeneralMaintenanceMode =>
      'Įjungti serverio priežiūros režimą';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Naudotojai mato tik techninės priežiūros pranešimą.';

  @override
  String get adminGeneralMaintenanceMessage => 'Priežiūros pranešimas';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Palikite tuščią, kad būtų rodomas bendras pranešimas kiekvieno naudotojo kalba.';

  @override
  String get adminGeneralSectionUpdates => 'Automatiniai atnaujinimai';

  @override
  String get adminGeneralAutoUpdate => 'Atnaujinti serverį automatiškai';

  @override
  String get adminGeneralAutoRestart =>
      'Automatiškai paleisti iš naujo, kad būtų pritaikyti atnaujinimai';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Serveris paleidžiamas iš naujo tik tada, kai nėra aktyvių naudotojų.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Po sistemos įvykio ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Reikia Emby Premiere pasibaigus 14 dienų nemokamam bandomajam laikotarpiui';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby atsargines kopijas kuria naudodamas įskiepį „Backup & Restore“.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Įskiepis „Backup & Restore“ neįdiegtas. Įdiekite jį iš įskiepių katalogo, kad galėtumėte kurti šio serverio atsargines kopijas.';

  @override
  String get adminEmbyBackupNow => 'Kurti atsarginę kopiją dabar';

  @override
  String get adminEmbyFullBackup => 'Visa atsarginė kopija';

  @override
  String get adminEmbyLightBackups => 'Duomenų bazės atsarginės kopijos';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Atkurti $name? Tai pakeis šio serverio bibliotekas, nustatymus, naudotojus ir slaptažodžius, o baigus serveris bus išjungtas. Gali tekti jį paleisti patiems.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Atkurti serverio ID';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Išjunkite, kai tą pačią atsarginę kopiją atkuriate daugiau nei viename serveryje.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Atkūrimas baigtas, serveris išjungiamas. Paleiskite jį iš naujo, jei pats nepasileis.';

  @override
  String get adminHiddenRemotely =>
      'Slėpti prisijungimo ekranuose jungiantis nuotoliniu būdu';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Slėpti prisijungimo ekranuose įrenginiuose, kuriuose naudotojas dar nebuvo prisijungęs';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Apriboja, kiek vaizdo įrašų šis naudotojas gali leisti vienu metu.';

  @override
  String get adminUnlimited => 'Neribota';

  @override
  String get adminAutoRemoteQuality => 'Automatinė nuotolinė kokybė (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Naudojama nuotoliniu būdu, kai leistuve nustatyta automatinė kokybė. Palikite tuščią, kad būtų aptikta automatiškai.';

  @override
  String get adminAllowCameraUpload => 'Leisti įkėlimą iš kameros';

  @override
  String get adminAllowSubtitleDownloading => 'Leisti atsisiųsti subtitrus';

  @override
  String get adminAllowMediaConversion => 'Leisti medijos konvertavimą';

  @override
  String get adminAllowSyncTranscoding =>
      'Leisti atsisiuntimus, kuriems reikia perkodavimo';

  @override
  String get adminAllowSharingPersonalItems =>
      'Leisti dalintis grojaraščiais su kitais naudotojais';

  @override
  String get adminAllowPreferenceAccess =>
      'Leisti keisti savo slaptažodį ir profilio paveikslėlį';

  @override
  String get adminTagMode => 'Žymių režimas';

  @override
  String get adminEmbyConnect => 'Emby Connect';

  @override
  String get adminEmbyConnectUser =>
      'Emby Connect naudotojo vardas arba el. paštas';

  @override
  String get adminEmbyConnectHelp =>
      'Leidžia šiam naudotojui prisijungti iš bet kurios Emby programos, nežinant serverio adreso.';

  @override
  String get adminEmbyConnectLink => 'Susieti';

  @override
  String get adminEmbyConnectUnlink => 'Atsieti';

  @override
  String get adminEmbyConnectLinked => 'Susieta su Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Kvietimas išsiųstas. Paskyra bus susieta, kai naudotojas jį priims.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect susiejimas pašalintas';

  @override
  String get adminEmbyConnectNotFound =>
      'Nėra Emby Connect paskyros su tokiu naudotojo vardu ar el. paštu.';

  @override
  String get adminLibImportPlaylists => 'Importuoti grojaraščio failus';

  @override
  String get adminLibExcludeFromSearch => 'Neįtraukti į bendrąją paiešką';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Atsisiųsti tik priverstinius subtitrus';

  @override
  String get adminLibImportCollections =>
      'Importuoti kolekcijas iš metaduomenų atsisiuntimo priemonių';

  @override
  String get adminLibThumbnailInterval => 'Peržiūros miniatiūrų intervalas';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Kas $count s';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Prie skyrių žymeklių';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Išsaugoti peržiūros miniatiūras medijos aplankuose';

  @override
  String get adminLibrarySectionMarkers => 'Įžangos žymekliai';

  @override
  String get adminLibIntroDetection => 'Aptikti įžangas';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Aptikti įžangas nuskaitant biblioteką';

  @override
  String get adminProviderEmbyGuide => 'Emby programos duomenys';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Pasirinkite kanalų sąrašą. Jei nė vienas sąrašas nerodomas, patikrinkite pašto kodą. Kanalų sąrašams reikia „Emby Premiere“.';

  @override
  String get adminLiveTvWakeServer => 'Pažadinti serverį įrašams';

  @override
  String get adminDrawerLiveTvChannels => 'Tiesioginės TV kanalai';

  @override
  String get adminPageDescLiveTvChannels =>
      'Įjungti ir išjungti kanalus bei nustatyti jų tvarką';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Kanalų dar nėra. Jie pasirodys čia, kai bus sukonfigūruotas imtuvas ir serveris importuos jo kanalus.';

  @override
  String get adminTranscodingHwaAdvanced => 'Pažengusiems';

  @override
  String get adminTranscodingHwaHelp =>
      'Išplėstinės parinktys leidžia pasirinkti aparatinius kodekus ir nustatyti jų eilės tvarką.';

  @override
  String get adminTranscodingHwDecoders =>
      'Pageidaujami aparatiniai dekoderiai';

  @override
  String get adminTranscodingHwEncoders =>
      'Pageidaujami aparatiniai koduotuvai';

  @override
  String get adminTranscodingTempPathHelp =>
      'Vieta, kur perkoduotojas laiko darbinius failus. Palikite tuščią, kad būtų naudojamas serverio duomenų aplankas.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Sulėtina perkodavimą sukrovus pakankamai duomenų, kad sumažėtų CPU apkrova.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Padidina garsumą, kai garsas suvedamas į mažiau kanalų. 1 išlaiko pradinį garsumą.';

  @override
  String get adminTranscodingFontExtraction =>
      'Leisti šrifto išgavimą atkūrimo metu';

  @override
  String get adminTranscodingMaxResolution => 'Maksimali perkodavimo raiška';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Apribojimas kiekvienam perkodavimui, nesvarbu, kokios kokybės prašo programa.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Tonų susiejimas programiniame perkodavime';

  @override
  String get adminTranscodingToneMapHardware =>
      'Tonų susiejimas aparatiniame perkodavime';

  @override
  String get adminTranscodingToneMapHelp =>
      'Neleidžia HDR vaizdui perkoduojant atrodyti tamsiam ir išblukusiam.';

  @override
  String get adminNetworkingLocalAddress => 'Vietinis IP adresas';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Vietinis adresas, kurį serveris pateikia programoms. Palikite tuščią, kad būtų aptiktas automatiškai.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS tvarko atvirkštinis tarpinis serveris';

  @override
  String get adminNetworkingExternalDomain => 'Išorinis domenas';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Domenas arba dinaminio DNS pavadinimas nuotoliniams ryšiams, be protokolo ir prievado. Pasirinktiniam sertifikatui jo reikia.';

  @override
  String get adminNetworkingUpnp => 'Įjungti automatinį prievadų susiejimą';

  @override
  String get adminNetworkingUpnpHelp =>
      'Bando susieti viešąjį prievadą su vietiniu prievadu per UPnP. Kai kurie maršrutizatoriai to nepalaiko.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Skaityti klientų adresus iš tarpinio serverio antraščių';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Naudoja tokias antraštes kaip X-Forwarded-For kiekvieno kliento adresui nustatyti. Įjunkite tik tada, kai serveris veikia už atvirkštinio tarpinio serverio.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Tik kai jose yra nuotoliniai adresai';

  @override
  String get adminNetworkingIpv4Only => 'Siunčiamoms užklausoms naudoti IPv4';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Kai metaduomenų teikėjai ir kitos paslaugos nepasiekiamos per IPv6.';

  @override
  String get adminOnePerLine => 'Po vieną eilutėje';

  @override
  String get adminStreamingStreamLimit =>
      'Maksimalus vienalaikių vaizdo srautų skaičius';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Kiek vaizdo įrašų serveryje gali būti paleista vienu metu. 0 reiškia be apribojimų.';

  @override
  String get adminSyncJobsConversions => 'Konvertavimo užduotys';

  @override
  String get adminSyncJobsDownloads => 'Atsisiuntimo užduotys';

  @override
  String get adminSyncJobsEmpty => 'Užduočių nėra';

  @override
  String get adminSyncJobCancel => 'Atšaukti užduotį';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Atšaukti „$name“ ir pašalinti iš sąrašo?';
  }

  @override
  String get adminSyncJobConverting => 'Konvertuojama';

  @override
  String get adminSyncJobReady => 'Paruošta perkelti';

  @override
  String get adminSyncJobTransferring => 'Perkeliama';

  @override
  String get adminSyncJobCompletedWithError => 'Baigta su klaidomis';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementų',
      few: '$count elementai',
      one: '$count elementas',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Duomenų bazė';

  @override
  String get adminPageDescDatabase => 'Podėlio dydis ir priežiūra';

  @override
  String get adminDatabaseWarning =>
      'Tai išplėstinės parinktys. Palikite numatytąsias reikšmes, nebent turite priežastį jas keisti.';

  @override
  String get adminDatabaseCacheSize => 'Duomenų bazės podėlio dydis (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Kiek kiekvieno duomenų bazės failo serveris laiko atmintyje. Didesnė reikšmė gali pagreitinti serverį. Įsigalioja paleidus iš naujo.';

  @override
  String get adminDatabaseOptimize =>
      'Optimizuoti duomenų bazę išjungiant serverį';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Paprastai tai nieko nedaro, tačiau retkarčiais atliekama analizė, padedanti serverio užklausoms. Išjungimas gali užtrukti ilgiau.';

  @override
  String get adminDatabaseAnalysisLimit => 'Analizės eilučių riba';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Maždaug kiek kiekvieno indekso eilučių nuskaitoma optimizuojant. Daugiau eilučių duoda geresnį rezultatą, bet gali sulėtinti išjungimą.';

  @override
  String get adminDatabaseVacuum => 'Kitą kartą paleidus išvalyti duomenų bazę';

  @override
  String get adminDatabaseVacuumHelp =>
      'Perkuria duomenų bazės failą, kad jis užimtų kuo mažiau vietos, o tai gali pagerinti našumą. Kol tai vyksta, serverio naudoti negalima, o eiga nerodoma, todėl jo neuždarykite jėga. Po šio paleidimo ši parinktis pati vėl išsijungia.';

  @override
  String get adminDrawerCinemaIntros => 'Kino įžangos';

  @override
  String get adminPageDescCinemaIntros => 'Anonsai ir įžangos prieš atkūrimą';

  @override
  String get adminCinemaIntrosPlayBefore => 'Paleisti įžangas prieš';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Įtraukti naujų ir būsimų filmų anonsus';

  @override
  String get adminCinemaIntrosOlder => 'Įtraukti senesnių filmų anonsus';

  @override
  String get adminCinemaIntrosLibrary =>
      'Įtraukti mano bibliotekose esančių filmų anonsus';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Reikia sukonfigūruoti vietinius anonsus.';

  @override
  String get adminCinemaIntrosCount => 'Paleidžiamų anonsų skaičius';

  @override
  String get adminCinemaIntrosParental => 'Išmanioji tėvų kontrolė';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Parenka tik anonsus, kurių amžiaus cenzas yra toks pats arba žemesnis nei žiūrimo turinio.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Paleisti įžangas tik prieš neperžiūrėtą turinį';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Paleisti tik anonsus, panašius į žiūrimą turinį';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Pagal bendrus žanrus, žymes, studijas ir pan.';

  @override
  String get adminCinemaIntrosCustom => 'Pasirinktinės įžangos';

  @override
  String get adminCinemaIntrosCustomPath => 'Pasirinktinių įžangų aplankas';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Vaizdo įrašų aplankas. Vienas atsitiktinai pasirenkamas ir paleidžiamas po anonsų.';

  @override
  String get adminCinemaIntrosCodecPath => 'Kodekų įžangų aplankas';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Vaizdo failų aplankas. Failas, kurio pavadinimas atitinka vaizdo kodeką, garso kodeką, garso profilį arba žymę, paleidžiamas prieš pagrindinį filmą.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => '„Play To“ ir DLNA serveris';

  @override
  String get adminDlnaPlayTo => 'Įjungti DLNA „Play To“';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby gali rasti įrenginius jūsų tinkle ir valdyti juos nuotoliniu būdu.';

  @override
  String get adminDlnaServer => 'Įjungti DLNA serverį';

  @override
  String get adminDlnaServerHelp =>
      'Leidžia serveriui transliuoti medijos turinį į DLNA įrenginius.';

  @override
  String get adminDlnaDefaultUser => 'Numatytasis naudotojas';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Kieno bibliotekas mato prijungti įrenginiai. Įrenginio profilis gali tai pakeisti.';

  @override
  String get adminDlnaDebugLog => 'Įjungti DLNA derinimo žurnalą';

  @override
  String get adminDlnaDebugLogHelp =>
      'Kuriami dideli žurnalų failai. Įjunkite tik šalinant triktis.';

  @override
  String get adminDrawerCameraUpload => 'Įkėlimas iš kameros';

  @override
  String get adminPageDescCameraUpload =>
      'Kur išsaugomos nuotraukos iš telefonų';

  @override
  String get adminCameraUploadPath => 'Įkėlimo iš kameros aplankas';

  @override
  String get adminCameraUploadPathHelp =>
      'Palikite tuščią, kad būtų naudojamas numatytasis aplankas. Pasirinktinis aplankas taip pat turi būti pridėtas kaip biblioteka.';

  @override
  String get adminCameraUploadSubfolders =>
      'Sukurti poaplankį kiekvienam įrenginiui';

  @override
  String get adminDrawerConversions => 'Konvertavimai';

  @override
  String get adminPageDescConversions => 'Konvertuota medija ir atsisiuntimai';

  @override
  String get adminConversionsTempPath => 'Laikinųjų failų aplankas';

  @override
  String get adminConversionsTempPathHelp =>
      'Vieta, kurioje laikoma medija, kol ji konvertuojama.';

  @override
  String get adminConversionsFullSpeed => 'Konvertuoti visu greičiu';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Pagal numatytuosius nustatymus konvertavimai vykdomi lėtai, kad būtų mažesnė apkrova.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Licencijos būsena ir raktas';

  @override
  String get adminPremiereActive => 'Šiame serveryje Premiere yra aktyvi.';

  @override
  String get adminPremiereInactive => 'Šiame serveryje nėra Premiere rakto.';

  @override
  String get adminPremiereKeyInvalid =>
      'Raktas nustatytas, bet neaktyvus. Jis gali būti įvestas klaidingai arba nebegalioti.';

  @override
  String get adminPremiereCurrentKey => 'Dabartinis raktas';

  @override
  String get adminPremiereNewKey => 'Naujas raktas';

  @override
  String get adminPremiereNewKeyHint =>
      'Įklijuokite raktą iš savo Emby Premiere el. laiško.';

  @override
  String get adminPremiereSaveKey => 'Išsaugoti raktą';

  @override
  String get adminPremiereRemoveKey => 'Pašalinti raktą';

  @override
  String get adminPremiereKeyRejected =>
      'Emby išsaugojo raktą, bet jo nepriėmė.';

  @override
  String get adminPremiereLoadFailed => 'Nepavyko įkelti Premiere būsenos';

  @override
  String get embyPremiereRequiredTitle => 'Reikalinga Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Tam serveryje reikalinga aktyvi Emby Premiere prenumerata.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Tam reikalinga aktyvi Emby Premiere prenumerata. Emby išsaugo nustatymą, bet jo nenaudos, kol Premiere nebus aktyvi.';

  @override
  String get embyPremiereLearnMore => 'Sužinoti daugiau';

  @override
  String get embyPremiereSaveAnyway => 'Vis tiek išsaugoti';

  @override
  String get embyPremiereEnterKey => 'Įvesti raktą';

  @override
  String get adminPremiereNote =>
      'Reikalinga Emby Premiere. Serveris išsaugo šį nustatymą, bet jo nenaudos, kol Premiere nebus aktyvi.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name ID';
  }

  @override
  String get adminExternalIdTypePerson => 'Asmuo';

  @override
  String get adminExternalIdTypeArtist => 'Atlikėjas';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Albumo atlikėjas';

  @override
  String get adminExternalIdTypeOtherArtist => 'Kitas atlikėjas';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Išleidimo grupė';

  @override
  String get adminExternalIdTypeBook => 'Knyga';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Aparatinis spartinimas kai kuriose sistemose gali veikti nestabiliai. Atnaujinkite operacinę sistemą ir vaizdo plokštės tvarkykles, o jei vaizdo įrašas nebeatkuriamas, pakeiskite šią parinktį atgal į „Nėra“.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Metaduomenų nustatymų pakeitimai taikomi naujam turiniui. Norėdami atnaujinti esamą turinį, atnaujinkite jį informacijos puslapyje arba atnaujinkite biblioteką.';

  @override
  String get adminLibFetcherSettings => 'Gavimo nustatymai';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Vaizdų parinktys: $type';
  }

  @override
  String get adminLibFetchImages => 'Gauti vaizdus';

  @override
  String get adminLibMaxBackdrops =>
      'Maksimalus fono paveikslėlių skaičius elementui';

  @override
  String get adminLibMinBackdropWidth =>
      'Minimalus atsisiunčiamo fono paveikslėlio plotis';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Dėžutė';

  @override
  String get adminImageTypeBoxRear => 'Dėžutė (galinė pusė)';

  @override
  String get adminImageTypeDisc => 'Diskas';

  @override
  String get adminImageTypeMenu => 'Meniu';

  @override
  String get adminActivityMediaDetails => 'Medijos išsami informacija';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'pvz. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Originalo kalba';

  @override
  String get adminMetadataFieldDateAdded => 'Pridėjimo data';

  @override
  String get adminMetadataFieldArtists => 'Atlikėjai';

  @override
  String get adminMetadataFieldAlbumArtists => 'Albumo atlikėjai';

  @override
  String get adminMetadataFieldAlbum => 'Albumas';

  @override
  String get adminMetadataFieldSeriesName => 'Serialo pavadinimas';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Epizodo numeris';

  @override
  String get adminMetadataFieldSeasonNumber => 'Sezono numeris';

  @override
  String get adminMetadataFieldTrackNumber => 'Takelio numeris';

  @override
  String get adminMetadataFieldDiscNumber => 'Disko numeris';

  @override
  String get adminMetadataFieldAirTime => 'Rodymo laikas';

  @override
  String get adminMetadataFieldRuntime => 'Trukmė minutėmis';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Gimimo vieta';

  @override
  String get adminMetadataFieldBirthDate => 'Gimimo data';

  @override
  String get adminMetadataFieldBirthYear => 'Gimimo metai';

  @override
  String get adminMetadataFieldDeathDate => 'Mirties data';

  @override
  String get adminMetadataFieldAspectRatio => 'Originalus kraštinių santykis';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Rodoma prieš sezoną';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Rodoma po sezono';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Rodoma prieš epizodą';

  @override
  String get adminMetadataNamesHelp =>
      'Kelis pavadinimus atskirkite kabliataškiu.';

  @override
  String get adminMetadataSectionRatings => 'Įvertinimai';

  @override
  String get adminMetadataItemLocked =>
      'Šio elemento metaduomenys užrakinti. Atrakinkite juos prieš identifikuodami.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Įveskite pavadinimą arba išorinį ID.';

  @override
  String get adminLibMetadataReaders => 'Metaduomenų skaitytuvai';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Panašių elementų teikėjai: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Medijos segmentų teikėjai';

  @override
  String get adminLibEnableLibrary => 'Įjungti biblioteką';

  @override
  String get adminLibEnableLibraryHelp =>
      'Išjungus biblioteką, ji paslepiama visų naudotojų rodiniuose.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Išsaugoti dainų žodžius medijos aplankuose';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Naudoti pasirinktinį žymų skyriklį';

  @override
  String get adminLibCustomTagDelimiters => 'Pasirinktinis žymų skyriklis';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Simboliai, kurie laikomi žymas skiriančiais skyrikliais.';

  @override
  String get adminLibDelimiterWhitelist => 'Leidžiamų skyriklių sąrašas';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Elementai, kurių neskaidyti dalijant žymas, po vieną eilutėje.';

  @override
  String get adminLibDownloadLanguages => 'Atsisiuntimo kalbos';

  @override
  String get adminLibraryFolderRequired =>
      'Pridėkite bent vieną aplanką į šią biblioteką.';

  @override
  String get adminRenameLibraryWarning =>
      'Pervadinus biblioteką, prarandami visi jos metaduomenys. Tęskite atsargiai.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Pašalinti biblioteką „$name“? Failai diske nebus ištrinti.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Šios medijos vietos bus pašalintos iš bibliotekos:';

  @override
  String get adminRefreshMode => 'Atnaujinimo režimas';

  @override
  String get adminRefreshModeScan => 'Ieškoti naujų ir atnaujintų failų';

  @override
  String get adminRefreshModeMissing => 'Ieškoti trūkstamų metaduomenų';

  @override
  String get adminReplaceTrickplayImages =>
      'Pakeisti esamus „trickplay“ vaizdus';

  @override
  String get adminRefreshDialogHelp =>
      'Metaduomenys atnaujinami pagal valdymo skydelyje įjungtus nustatymus ir interneto paslaugas.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown iš $total';
  }

  @override
  String get adminLiveTvTabSources => 'Imtuvai ir programa';

  @override
  String get adminLiveTvTabRecordings => 'Įrašai';

  @override
  String get adminLiveTvAddTuner => 'Pridėti imtuvo įrenginį';

  @override
  String get adminLiveTvEditTuner => 'Redaguoti imtuvo įrenginį';

  @override
  String get adminLiveTvTunerType => 'Imtuvo tipas';

  @override
  String get adminLiveTvDetectDevices => 'Aptikti mano įrenginius';

  @override
  String get adminLiveTvNoNewDevices => 'Naujų įrenginių nerasta';

  @override
  String get adminLiveTvDrmNote => 'Kanalai su DRM nebus importuojami.';

  @override
  String get adminLiveTvTunerSaved => 'Imtuvas išsaugotas';

  @override
  String get adminLiveTvDeleteTuner => 'Ištrinti imtuvo įrenginį';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Ar tikrai norite ištrinti šį imtuvo įrenginį?';

  @override
  String get adminLiveTvDeleteProvider => 'Ištrinti programos teikėją';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Ar tikrai norite ištrinti šį programos teikėją?';

  @override
  String get adminLiveTvProviderSaved => 'Programos teikėjas išsaugotas';

  @override
  String get adminLiveTvAddProvider => 'Pridėti teikėją';

  @override
  String get adminLiveTvRefreshGuide => 'Atnaujinti programos duomenis';

  @override
  String get adminLiveTvMapChannels => 'Susieti kanalus';

  @override
  String get adminLiveTvNoTunerChannels => 'Imtuvo kanalų nerasta';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Kelias arba URL iki XMLTV failo. Serveris jį nuskaito ir tikrina, ar yra atnaujinimų. Už failo kūrimą ir atnaujinimą atsakote jūs.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Sukurti paskyrą adresu $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Prisijungti';

  @override
  String get adminLiveTvSdLineup => 'Kanalų sąrašas';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Pasirinkite programų paketą. Jei nė vieno nėra sąraše, patikrinkite naudotojo vardą, slaptažodį ir pašto kodą.';

  @override
  String get adminLiveTvGuideDays => 'Kiek dienų programos duomenų atsisiųsti';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Pasirinkus daugiau dienų, galima planuoti toliau į priekį ir matyti daugiau laidų, tačiau atsisiuntimas užtrunka ilgiau. Automatinis režimas parenka reikšmę pagal kanalų skaičių.';

  @override
  String get adminLiveTvRecordingPath => 'Numatytasis įrašymo kelias';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Vieta, kurioje išsaugomi įrašai. Jei paliksite tuščią, bus naudojamas serverio programinių duomenų aplankas.';

  @override
  String get adminLiveTvStartWhenPossible => 'Pradėti, kai įmanoma';

  @override
  String get adminLiveTvStopWhenPossible => 'Baigti, kai įmanoma';

  @override
  String get adminLiveTvMinutesBefore => 'min. prieš';

  @override
  String get adminLiveTvMinutesAfter => 'min. po';

  @override
  String get adminLiveTvSectionGuide => 'Programos duomenys';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Numatytieji įrašymo nustatymai';

  @override
  String get adminLiveTvSectionMetadata => 'Įrašų metaduomenys';

  @override
  String adminUserLastActivity(String time) {
    return 'Paskutinė veikla: $time';
  }

  @override
  String get adminCurrentPassword => 'Dabartinis slaptažodis';

  @override
  String get adminChannelAccess => 'Prieiga prie kanalų';

  @override
  String get adminDeviceAccess => 'Prieiga prie įrenginių';

  @override
  String get adminDeleteFromAllLibraries => 'Visos bibliotekos';

  @override
  String get adminUserDisabledBanner =>
      'Šis naudotojas išjungtas. Norėdami leisti jam vėl prisijungti, išjunkite parinktį „Išjungta“ skiltyje „Leidimai“.';

  @override
  String get adminNewPasswordEmpty => 'Naujas slaptažodis negali būti tuščias';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Pradžios laikas turi būti ankstesnis nei pabaigos laikas';

  @override
  String get adminDashboardAlerts => 'Perspėjimai';

  @override
  String get adminSessionGoHome => 'Eiti į pagrindinį ekraną';

  @override
  String get adminPlayMethodRemux => 'Perkapsuliavimas';

  @override
  String get adminPlayMethodDirectStream => 'Tiesioginis srautinis perdavimas';

  @override
  String get adminPlayMethodDirectPlay => 'Atkuriama tiesiogiai';

  @override
  String get adminLogLevelTrace => 'Sekimas';

  @override
  String get adminLogLevelDebug => 'Derinimas';

  @override
  String get adminLogLevelInformation => 'Informacija';

  @override
  String get adminLogLevelWarning => 'Įspėjimas';

  @override
  String get adminLogLevelError => 'Klaida';

  @override
  String get adminLogLevelCritical => 'Kritinis';

  @override
  String get adminLogLevelNone => 'Nėra';

  @override
  String get adminActivityAllUsers => 'Visi naudotojai';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Paskutinį kartą vykdyta $time, trukmė: $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Nepavyko';

  @override
  String get adminTaskResultCancelled => 'Atšaukta';

  @override
  String get adminTaskResultAborted => 'Nutraukta dėl serverio išjungimo';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '${seconds}sek.';
  }

  @override
  String get adminDeleteTaskTrigger => 'Ištrinti užduoties paleidiklį';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Ar tikrai norite ištrinti šį užduoties paleidiklį?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Kartojama (kas $minutes min.)';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Kartojama (kas $hours val.)';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes min.';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours val.';
  }

  @override
  String get adminTimeLimitHours => 'Laiko limitas (val.)';

  @override
  String get adminTranscodingDecodingFor => 'Įjungti aparatinį dekodavimą';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Didžiausias gijų skaičius, kurį gali naudoti perkodavimas. Mažiau gijų sumažina procesoriaus apkrovą, bet gali būti per lėta sklandžiam atkūrimui.';

  @override
  String get adminTranscodingThreadMax => 'Maksimumas';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg kelias';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Serverio naudojama FFmpeg programa. Ji nustatoma serveryje, ne čia.';

  @override
  String get adminTranscodingAudioSeek => 'Garso prasukimo būdas';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Kaip serveris tvarko garsą, kai prasukate HLS srautą.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Apkarpyti kopijuojamą garsą';

  @override
  String get adminTranscodingTranscodeAudio => 'Perkoduoti garsą';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Mažiausias audioknygos tęsimas (minutės)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Audioknygos, sustabdytos iki šio laiko, laikomos neperklausytomis.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Likęs audioknygos laikas tęsimui (min.)';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Audioknygos, kurias sustabdžius liko mažiau nei tiek minučių, laikomos perklausytomis.';

  @override
  String get adminBrandingSplashSection => 'Paleidimo ekranas';

  @override
  String get adminBrandingSectionWebClient => 'Žiniatinklio klientas';

  @override
  String get adminBrandingSplashSizeHint =>
      'Pasirinktinių paveikslėlių kraštinių santykis turėtų būti 16x9, o mažiausias dydis – 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Serverio adreso nustatymai';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS nustatymai';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Nuotolinės prieigos nustatymai';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP protokolai';

  @override
  String get adminNetworkingSectionDiscovery => 'Tinklo aptikimas';

  @override
  String get adminNetworkingSectionFirewall =>
      'Užkardos ir tarpinio serverio nustatymai';

  @override
  String get adminNetworkingLocalHttpPort => 'Vietinio HTTP prievado numeris';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'HTTP serverio TCP prievado numeris.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Klausytis HTTPS prievado. Kad tai įsigaliotų, taip pat turi būti nustatytas galiojantis sertifikatas.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Vietinio HTTPS prievado numeris';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS serverio TCP prievado numeris.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Prideda pakatalogį prie serverio URL, pavyzdžiui, https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Susieti su vietiniu tinklo adresu';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Pakeičia vietinį HTTP serverio IP adresą. Palikite tuščią, kad būtų susieta su visais adresais. Norint pritaikyti pakeitimą, reikia paleisti serverį iš naujo.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Tinklų IP adresai arba IP/tinklo kaukės įrašai, laikomi vietiniais taikant pralaidumo ir nuotolinės prieigos ribojimus. Palikite tuščią, kad visi RFC1918 adresai būtų laikomi vietiniais.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Tarpinių serverių, esančių prieš šį serverį, IP adresai arba mazgų vardai. Reikalinga „X-Forwarded-For“ antraštėms nuskaityti. Norint pritaikyti pakeitimą, reikia paleisti serverį iš naujo.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Pasirinktinio SSL sertifikato kelias';

  @override
  String get adminNetworkingCertPathHelp =>
      'Kelias iki PKCS #12 failo su sertifikatu ir privačiuoju raktu, skirto TLS pasirinktiniame domene.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Įveskite slaptažodį, jei jūsų sertifikatui jo reikia.';

  @override
  String get adminNetworkingAllowRemote =>
      'Leisti nuotolinius prisijungimus prie šio serverio';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Išjungus visi nuotoliniai prisijungimai užblokuojami.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Nuotolinių tinklų IP adresai arba IP/tinklo kaukės įrašai. Palikite tuščią, kad būtų leidžiami visi nuotoliniai adresai.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Nuotolinių IP adresų filtravimo režimas';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Viešasis prievadas, susietas su vietiniu HTTP prievadu.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Viešasis prievadas, susietas su vietiniu HTTPS prievadu.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'Įjungti automatinį aptikimą';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Leidžia programoms rasti šį serverį per UDP prievadą 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Naudoti tą patį skelbiamą serverio URI vidinei ir išorinei prieigai';

  @override
  String get adminNetworkingPublishedUri => 'Skelbiamas serverio URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Pakeičia serverio pateikiamą URI pagal sąsają arba kliento IP adresą.';

  @override
  String get adminNetworkingInternalUri => 'Vidinis URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Skelbiamas serverio URI vidinei prieigai.';

  @override
  String get adminNetworkingExternalUri => 'Išorinis URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Skelbiamas serverio URI išorinei prieigai.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Kiti skelbiami URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'Vieno potinklio arba sąsajos URI, įrašyti formatu potinklis=URI.';

  @override
  String get adminBackupsHelp =>
      'Kurkite ir atkurkite serverio momentines kopijas. Jose gali būti duomenų bazė, metaduomenys, subtitrai ir prasukimo miniatiūros.';

  @override
  String get adminBackupDisclaimer =>
      'Atsižvelgiant į jūsų bibliotekos dydį, atsarginės kopijos kūrimas gali užtrukti.';

  @override
  String get adminBackupTasksWarningTitle => 'Vykdomos suplanuotos užduotys';

  @override
  String get adminBackupTasksWarning =>
      'Prieš kurdami atsarginę kopiją, sustabdykite šias užduotis arba palaukite, kol jos baigsis.';

  @override
  String get adminBackupArchiveNotFound =>
      'Serveriui nepavyko rasti šio atsarginės kopijos archyvo.';

  @override
  String get adminRestoreInProgress => 'Vyksta atkūrimas';

  @override
  String get adminRestoreWaitingForServer =>
      'Laukiama, kol serveris vėl bus pasiekiamas.';

  @override
  String get adminRestoreSucceeded => 'Atkūrimas baigtas';

  @override
  String get adminLogWatch => 'Žiūrėti';

  @override
  String get adminLogStopWatching => 'Nustoti stebėti';

  @override
  String get adminPluginInstallConfirmTitle => 'Patvirtinti įskiepio diegimą';

  @override
  String get adminPluginInstallDisclaimer =>
      'Trečiosios šalies įskiepio diegimas yra rizikingas. Jame gali būti nestabilaus ar kenkėjiško kodo, o pats įskiepis gali bet kada pasikeisti. Diekite tik tų autorių įskiepius, kuriais pasitikite, ir žinokite, ką jie gali daryti, pavyzdžiui, siųsti užklausas į išorines paslaugas, sulėtinti bibliotekos nuskaitymą ar pridėti foninių užduočių.';

  @override
  String get adminGroupOverview => 'Apžvalga';

  @override
  String get adminGroupLibrary => 'Biblioteka';

  @override
  String get adminGroupPlayback => 'Atkūrimas';

  @override
  String get adminGroupPeople => 'Žmonės';

  @override
  String get adminGroupSystem => 'Sistemos';

  @override
  String get adminAreasLabel => 'Administratoriaus sritys';

  @override
  String get adminPagesLabel => 'Puslapiai';

  @override
  String get adminPageDescDashboard =>
      'Serverio būklė, sesijos ir naujausia veikla';

  @override
  String get adminPageDescAnalytics =>
      'Bibliotekų dydžiai, kodekai ir formatai';

  @override
  String get adminPageDescActivity => 'Viskas, kas vyko serveryje';

  @override
  String get adminPageDescTasks => 'Nuskaitymai, valymai ir jų paleidikliai';

  @override
  String get adminPageDescLibraries =>
      'Aplankai, nuskaitymo įrankiai ir metaduomenų gavikliai';

  @override
  String get adminPageDescDisplay => 'Kaip bibliotekos rodomos naudotojams';

  @override
  String get adminPageDescMetadata => 'Numatytoji kalba, šalis ir vaizdai';

  @override
  String get adminPageDescNfo => 'Kodi NFO failų skaitymas ir išsaugojimas';

  @override
  String get adminPageDescLiveTv => 'Imtuvai, programos duomenys ir įrašai';

  @override
  String get adminPageDescTranscoding =>
      'Aparatinis spartinimas, koduotuvai, tonų atvaizdavimas';

  @override
  String get adminPageDescResume =>
      'Kada elementai laikomi pradėtais arba pabaigtais';

  @override
  String get adminPageDescStreaming => 'Nuotolinės bitų spartos limitas';

  @override
  String get adminPageDescTrickplay => 'Prasukimo peržiūros miniatiūros';

  @override
  String get adminPageDescUsers => 'Paskyros, prieiga ir tėvų kontrolė';

  @override
  String get adminPageDescDevices => 'Prisijungę įrenginiai ir jų pavadinimai';

  @override
  String get adminPageDescApiKeys => 'Raktai programoms ir scenarijams';

  @override
  String get adminPageDescSettings =>
      'Serverio pavadinimas, kalba, keliai, našumas';

  @override
  String get adminPageDescBranding =>
      'Prisijungimo pranešimas, pasirinktinis CSS, paleisties ekranas';

  @override
  String get adminPageDescNetworking =>
      'Prievadai, HTTPS, LAN ir nuotolinė prieiga';

  @override
  String get adminPageDescPlugins => 'Įdiegti įskiepiai ir katalogas';

  @override
  String get adminPageDescRepositories => 'Iš kur gaunami įskiepiai';

  @override
  String get adminPageDescBackups =>
      'Kurti ir atkurti serverio atsargines kopijas';

  @override
  String get adminPageDescLogs => 'Serverio žurnalo failai';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Ieškoti nustatymuose ($count)';
  }

  @override
  String get adminSearchNoResults => 'Atitinkančių nustatymų nerasta';

  @override
  String get adminSearchClear => 'Išvalyti paiešką';

  @override
  String get adminUnsavedChanges => 'Neišsaugoti pakeitimai';

  @override
  String get adminDiscard => 'Atmesti';

  @override
  String get adminLeaveTitle => 'Atmesti neišsaugotus pakeitimus?';

  @override
  String get adminLeaveMessage => 'Šio puslapio pakeitimai dar neišsaugoti.';

  @override
  String get adminKeepEditing => 'Tęsti redagavimą';

  @override
  String get adminDashboardLoadFailed => 'Nepavyko įkelti prietaisų skydelio';

  @override
  String get adminMediaOverview => 'Medijos apžvalga';

  @override
  String get adminMediaTotalsError => 'Nepavyko įkelti serverio medijos sumų.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Greitai perskaitykite, kiek turinio yra šiame serveryje.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Galimi papildinio atnaujinimai: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Papildiniai, kuriuos reikia paleisti iš naujo: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Nepavyko suplanuotos užduotys: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Medijos platinimas';

  @override
  String get analyticsVideoCodecs => 'Vaizdo kodekai';

  @override
  String get analyticsAudioCodecs => 'Garso kodekai';

  @override
  String get analyticsContainers => 'Konteineriai';

  @override
  String get analyticsTopGenres => 'Populiariausi žanrai';

  @override
  String get analyticsReleaseYears => 'Išleidimo metai';

  @override
  String get analyticsContentRatings => 'Turinio įvertinimai';

  @override
  String get analyticsRuntimeBuckets => 'Vykdymo laiko segmentai';

  @override
  String get analyticsFileFormats => 'Failų formatai';

  @override
  String get analyticsNoData => 'Duomenų nėra.';

  @override
  String get adminServerInfo => 'Serverio informacija';

  @override
  String get adminRestartPending => 'Laukiama iš naujo';

  @override
  String get adminServerPaths => 'Serverio keliai';

  @override
  String get adminServerActions => 'Serverio veiksmai';

  @override
  String get adminRestartServer => 'Paleisti serverį iš naujo';

  @override
  String get adminShutdownServer => 'Serverio išjungimas';

  @override
  String get adminLibraryScanStarted => 'Pradėtas bibliotekos skenavimas';

  @override
  String errorGeneric(String error) {
    return 'Klaida: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Vyksta serverio perkrovimas';

  @override
  String get adminServerRebootMessage =>
      'Serveris perkraunamas, paleiskite Moonfin iš naujo';

  @override
  String get adminActiveSessions => 'Aktyvios sesijos';

  @override
  String get adminSessionsLoadFailed => 'Nepavyko įkelti seansų';

  @override
  String get adminNoActiveSessions => 'Nėra aktyvių seansų';

  @override
  String get adminRecentActivity => 'Naujausia veikla';

  @override
  String get adminNoRecentActivity => 'Nėra pastarojo meto veiklos';

  @override
  String adminCommandFailed(String error) {
    return 'Komanda nepavyko: $error';
  }

  @override
  String get adminSendMessage => 'Siųsti žinutę';

  @override
  String get adminMessageTextHint => 'Pranešimo tekstas';

  @override
  String get adminSetVolume => 'Nustatyti garsumą';

  @override
  String get sessionPrev => 'Ankst';

  @override
  String get sessionRewind => 'Atsukti atgal';

  @override
  String get sessionForward => 'Pirmyn';

  @override
  String get sessionNext => 'Kitas';

  @override
  String get sessionVolumeDown => 'Gars. –';

  @override
  String get sessionVolumeUp => 'Gars. +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Dabar leidžiama';

  @override
  String get volume => 'Garsumas';

  @override
  String get actions => 'Veiksmai';

  @override
  String get videoCodec => 'Vaizdo įrašų kodekas';

  @override
  String get audioCodec => 'Garso kodekas';

  @override
  String get hwAccel => 'Aparat. spartinimas';

  @override
  String get completion => 'Užbaigimas';

  @override
  String get adminClearDates => 'Aiškios datos';

  @override
  String get adminActivitySeverityAll => 'Visi svarbumo lygiai';

  @override
  String get adminActivityDateRange => 'Datų intervalas';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Nepavyko įkelti veiklos žurnalo: $error';
  }

  @override
  String get adminNoActivityEntries => 'Nėra veiklos įrašų';

  @override
  String get adminEditDeviceName => 'Redaguoti įrenginio pavadinimą';

  @override
  String get adminCustomName => 'Pasirinktinis pavadinimas';

  @override
  String get adminDeviceNameUpdated => 'Įrenginio pavadinimas atnaujintas';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Nepavyko atnaujinti įrenginio: $error';
  }

  @override
  String get adminDeleteDevice => 'Ištrinti įrenginį';

  @override
  String get adminDeviceDeleted => 'Įrenginys ištrintas';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Nepavyko ištrinti įrenginio: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Pašalinti įrenginį „$name“? Naudotojui reikės iš naujo prisijungti šiame įrenginyje.';
  }

  @override
  String get adminDeleteAllDevices => 'Ištrinti visus įrenginius';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Pašalinti įrenginius ($count)? Paveiktiems naudotojams reikės prisijungti iš naujo. Jūsų dabartinis įrenginys nebus paveiktas.';
  }

  @override
  String get adminDevicesDeletedAll => 'Įrenginiai pašalinti';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Kai kurie įrenginiai pašalinti; $count pašalinti nepavyko.';
  }

  @override
  String get adminDevicesLoadFailed => 'Nepavyko įkelti įrenginių';

  @override
  String get adminSearchDevices => 'Ieškoti įrenginių';

  @override
  String get adminThisDevice => 'Šis Įrenginys';

  @override
  String get adminEditName => 'Redaguoti vardą';

  @override
  String get adminLibrariesLoadFailed => 'Nepavyko įkelti bibliotekų';

  @override
  String get adminNoLibraries => 'Nėra sukonfigūruotų bibliotekų';

  @override
  String get adminScanAllLibraries => 'Nuskaityti visas bibliotekas';

  @override
  String get adminAddLibrary => 'Pridėti biblioteką';

  @override
  String adminScanFailed(String error) {
    return 'Nepavyko pradėti nuskaitymo: $error';
  }

  @override
  String get adminRenameLibrary => 'Pervardyti biblioteką';

  @override
  String get adminNewName => 'Naujas vardas';

  @override
  String adminLibraryRenamed(String name) {
    return 'Biblioteka pervadinta į „$name“';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Nepavyko pervardyti: $error';
  }

  @override
  String get adminDeleteLibrary => 'Ištrinti biblioteką';

  @override
  String adminLibraryDeleted(String name) {
    return 'Biblioteka „$name“ ištrinta';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Nepavyko ištrinti bibliotekos: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Nepavyko pridėti kelio: $error';
  }

  @override
  String get adminRemovePath => 'Pašalinti kelią';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Pašalinti „$path“ iš šios bibliotekos?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Nepavyko pašalinti kelio: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Nepavyko įkelti bibliotekos';

  @override
  String get adminNoMediaPaths => 'Nesukonfigūruota medijos kelių';

  @override
  String get adminAddPath => 'Pridėti kelią';

  @override
  String get adminBrowseFilesystem => 'Naršyti serverio failų sistemą:';

  @override
  String get adminPreferredMetadataLanguage => 'Pageidautina metaduomenų kalba';

  @override
  String get adminMetadataLanguageHint => 'pvz. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metaduomenų šalies kodas';

  @override
  String get adminMetadataCountryHint => 'pvz. JAV, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Keliai';

  @override
  String get adminLibraryTabOptions => 'Parinktys';

  @override
  String get adminLibraryTabDownloaders => 'Atsisiuntimo šaltiniai';

  @override
  String get adminLibMetadataSavers => 'Metaduomenų saugotojai';

  @override
  String get adminLibSubtitleDownloaders => 'Subtitrų atsisiuntimo šaltiniai';

  @override
  String get adminLibLyricDownloaders => 'Dainų tekstų atsisiuntimo šaltiniai';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metaduomenų atsisiuntimo šaltiniai: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Vaizdų šaltiniai: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Šis serveris nesiūlo atsisiuntimo šaltinių šio tipo bibliotekai.';

  @override
  String get adminLibrarySectionGeneral => 'Bendra';

  @override
  String get adminLibrarySectionMetadata => 'Metaduomenys';

  @override
  String get adminLibrarySectionEmbedded => 'Įterptoji informacija';

  @override
  String get adminLibrarySectionSubtitles => 'Subtitrai';

  @override
  String get adminLibrarySectionImages => 'Paveikslėliai';

  @override
  String get adminLibrarySectionSeries => 'Serialai';

  @override
  String get adminLibrarySectionMusic => 'Muzika';

  @override
  String get adminLibrarySectionMovies => 'Filmai';

  @override
  String get adminLibRealtimeMonitor => 'Įjungti stebėjimą realiuoju laiku';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Aptikti failų pakeitimus ir apdoroti juos automatiškai.';

  @override
  String get adminLibEnablePhotos => 'Rodyti nuotraukas';

  @override
  String get adminLibSaveLocalMetadata =>
      'Saugoti iliustracijas medijos aplankuose';

  @override
  String get adminLibRefreshInterval => 'Automatinis metaduomenų atnaujinimas';

  @override
  String get adminLibRefreshNever => 'Niekada';

  @override
  String get adminLibDefault => 'Numatytasis';

  @override
  String get adminLibDisplayTitle => 'Rodymas';

  @override
  String get adminLibDisplaySection => 'Bibliotekos rodymas';

  @override
  String get adminLibFolderView =>
      'Rodyti aplankų rodinį su paprastais medijos aplankais';

  @override
  String get adminLibSpecialsInSeasons =>
      'Rodyti specialius epizodus tuose sezonuose, kuriuose jie buvo rodomos';

  @override
  String get adminLibGroupMovies => 'Grupuoti filmus į kolekcijas';

  @override
  String get adminLibGroupShows => 'Grupuoti serialus į kolekcijas';

  @override
  String get adminLibExternalSuggestions =>
      'Rodyti išorinį turinį pasiūlymuose';

  @override
  String get adminLibDateAddedSection => 'Pridėjimo datos elgsena';

  @override
  String get adminLibDateAddedLabel => 'Pridėjimo datą imti iš';

  @override
  String get adminLibDateAddedImport => 'Nuskaitymo į biblioteką data';

  @override
  String get adminLibDateAddedFile => 'Failo sukūrimo data';

  @override
  String get adminLibMetadataTitle => 'Metaduomenys ir paveikslėliai';

  @override
  String get adminLibMetadataLangSection => 'Pageidaujama metaduomenų kalba';

  @override
  String get adminLibChaptersSection => 'Skyriai';

  @override
  String get adminLibDummyChapterDuration =>
      'Fiktyvių skyrių trukmė (sekundėmis)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Skyrių, sugeneruotų medijai, kuri jų neturi, trukmė. Nustatykite 0, kad išjungtumėte.';

  @override
  String get adminLibChapterImageResolution => 'Skyrių vaizdų raiška';

  @override
  String get adminLibNfoTitle => 'NFO nustatymai';

  @override
  String get adminLibNfoHelp =>
      'NFO metaduomenys suderinami su Kodi ir panašiomis programomis. Nustatymai taikomi visoms bibliotekoms, kurios įrašo NFO metaduomenis.';

  @override
  String get adminLibKodiUser =>
      'Naudotojas, kurio žiūrėjimo duomenys bus įrašomi į NFO failus';

  @override
  String get adminLibSaveImagePaths => 'Įrašyti vaizdų kelius į NFO failus';

  @override
  String get adminLibPathSubstitution => 'Įjungti NFO vaizdų kelių pakeitimą';

  @override
  String get adminLibExtraThumbs =>
      'Kopijuoti extrafanart vaizdus į extrathumbs aplanką';

  @override
  String get adminLibNone => 'Nėra';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dienos';
  }

  @override
  String get adminLibEmbeddedTitles => 'Naudoti įterptuosius pavadinimus';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Naudoti įterptuosius priedų pavadinimus';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Naudoti įterptąją epizodo informaciją';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Leisti įterptuosius subtitrus';

  @override
  String get adminLibEmbeddedAllowAll => 'Leisti visus';

  @override
  String get adminLibEmbeddedAllowText => 'Tik tekstinius';

  @override
  String get adminLibEmbeddedAllowImage => 'Tik vaizdinius';

  @override
  String get adminLibEmbeddedAllowNone => 'Nėra';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Praleisti atsisiuntimą, jei yra įterptųjų subtitrų';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Praleisti atsisiuntimą, jei garso takelio kalba sutampa su atsisiuntimo kalba';

  @override
  String get adminLibRequirePerfectMatch =>
      'Reikalauti tikslaus subtitrų atitikmens';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Įrašyti subtitrus į medijos aplankus';

  @override
  String get adminLibChapterImageExtraction => 'Išgauti skyrių vaizdus';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Išgauti skyrių vaizdus nuskaitant biblioteką';

  @override
  String get adminLibTrickplayExtraction => 'Įjungti Trickplay vaizdų išgavimą';

  @override
  String get adminLibTrickplayDuringScan =>
      'Išgauti Trickplay vaizdus nuskaitant biblioteką';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Įrašyti Trickplay vaizdus į medijos aplankus';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Automatiškai sujungti serialus, išsklaidytus keliuose aplankuose';

  @override
  String get adminLibSeasonZeroName => 'Nulinio sezono rodomas pavadinimas';

  @override
  String get adminLibLufsScan => 'Įjungti LUFS nuskaitymą garsui normalizuoti';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Teikti pirmenybę nestandartinei atlikėjų žymai';

  @override
  String get adminLibAutoAddToCollection =>
      'Automatiškai pridėti filmus į kolekcijas';

  @override
  String get adminLibraryNameRequired => 'Būtinas bibliotekos pavadinimas';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Nepavyko sukurti bibliotekos: $error';
  }

  @override
  String get adminLibraryName => 'Bibliotekos pavadinimas';

  @override
  String get adminSelectedPaths => 'Pasirinkti keliai:';

  @override
  String get adminCreateLibrary => 'Sukurti biblioteką';

  @override
  String get paths => 'Keliai:';

  @override
  String get adminDisableUser => 'Išjungti naudotoją';

  @override
  String get adminEnableUser => 'Įjungti naudotoją';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Išjungti $name? Jie negalės prisijungti.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Įjungti $name? Jie vėl galės prisijungti.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Naudotojas „$name“ išjungtas';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Naudotojas $name įjungtas';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Nepavyko atnaujinti naudotojo politikos: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Nepavyko įkelti naudotojų';

  @override
  String get adminSearchUsers => 'Ieškoti naudotojų';

  @override
  String get adminEditUser => 'Redaguoti naudotoją';

  @override
  String get adminAddUser => 'Pridėti naudotoją';

  @override
  String adminUserCreateFailed(String error) {
    return 'Nepavyko sukurti naudotojo: $error';
  }

  @override
  String get adminCreateUser => 'Sukurti naudotoją';

  @override
  String get adminPasswordOptional => 'Slaptažodis (neprivaloma)';

  @override
  String get adminUsernameRequired => 'Naudotojo vardas negali būti tuščias';

  @override
  String adminSaveFailed(String error) {
    return 'Nepavyko išsaugoti: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Slaptažodžiai nesutampa';

  @override
  String adminFailed(String error) {
    return 'Nepavyko: $error';
  }

  @override
  String get adminUserLoadFailed => 'Nepavyko įkelti naudotojo';

  @override
  String get adminDeleteUser => 'Ištrinti naudotoją';

  @override
  String get admin => 'Administratorius';

  @override
  String get adminFullAccessWarning =>
      'Administratoriai turi visišką prieigą prie serverio. Suteikite ją atsargiai.';

  @override
  String get administrator => 'Administratorius';

  @override
  String get adminHiddenUser => 'Paslėptas naudotojas';

  @override
  String get adminAllowMediaPlayback => 'Leisti medijos atkūrimą';

  @override
  String get adminAllowAudioTranscoding => 'Leisti garso perkodavimą';

  @override
  String get adminAllowVideoTranscoding => 'Leisti vaizdo įrašo perkodavimą';

  @override
  String get adminAllowRemuxing => 'Leisti perpakavimą';

  @override
  String get adminForceRemoteTranscoding =>
      'Priverstinis nuotolinio šaltinio perkodavimas';

  @override
  String get adminAllowContentDownloading => 'Leisti atsisiųsti turinį';

  @override
  String get adminAllowPublicSharing => 'Leisti viešai bendrinti';

  @override
  String get adminAllowRemoteControl =>
      'Leisti nuotoliniu būdu valdyti kitus naudotojus';

  @override
  String get adminAllowSharedDeviceControl =>
      'Leisti bendrinamą įrenginio valdymą';

  @override
  String get adminAllowRemoteAccess => 'Leisti nuotolinę prieigą';

  @override
  String get adminLeaveEmptyNoLimit => 'Palikite tuščią be jokių apribojimų';

  @override
  String get adminMaxActiveSessions => 'Maksimalus aktyvių seansų skaičius';

  @override
  String get adminAllowLiveTvAccess => 'Leisti tiesioginę TV prieigą';

  @override
  String get adminAllowLiveTvManagement =>
      'Leisti tiesioginės televizijos tvarkymą';

  @override
  String get adminAllowCollectionManagement => 'Leisti valdyti kolekcijas';

  @override
  String get adminAllowSubtitleManagement => 'Leisti tvarkyti subtitrus';

  @override
  String get adminAllowLyricManagement => 'Leisti tvarkyti dainų tekstą';

  @override
  String get adminEnableAllLibraryAccess =>
      'Įjungti prieigą prie visų bibliotekų';

  @override
  String get adminChangePassword => 'Keisti slaptažodį';

  @override
  String get adminNewPassword => 'Naujas slaptažodis';

  @override
  String get adminConfirmPassword => 'Patvirtinkite slaptažodį';

  @override
  String get adminSetPassword => 'Nustatyti slaptažodį';

  @override
  String get adminResetPassword => 'Iš naujo nustatyti slaptažodį';

  @override
  String get adminPasswordReset => 'Slaptažodžio nustatymas iš naujo';

  @override
  String get adminPasswordUpdated => 'Slaptažodis atnaujintas';

  @override
  String get adminUserSettings => 'Naudotojo nustatymai';

  @override
  String get adminLibraryAccess => 'Prieiga prie bibliotekos';

  @override
  String get adminEnableAllDevices => 'Įjungti prieigą prie visų įrenginių';

  @override
  String get adminEnableAllChannels => 'Įjungti prieigą prie visų kanalų';

  @override
  String get adminParentalControl => 'Tėvų kontrolė';

  @override
  String get adminMaxParentalRating => 'Didžiausias leidžiamas amžiaus cenzas';

  @override
  String get adminMaxParentalRatingHint =>
      'Aukštesnio cenzo turinys šiam naudotojui bus paslėptas.';

  @override
  String get adminParentalRatingNone => 'Nėra';

  @override
  String get adminBlockUnratedItems =>
      'Blokuoti elementus be cenzo informacijos arba su neatpažinta informacija';

  @override
  String get adminUnratedBook => 'Knygos';

  @override
  String get adminUnratedChannelContent => 'Kanalai';

  @override
  String get adminUnratedLiveTvChannel => 'Tiesioginė TV';

  @override
  String get adminUnratedMovie => 'Filmai';

  @override
  String get adminUnratedMusic => 'Muzika';

  @override
  String get adminUnratedTrailer => 'Anonsai';

  @override
  String get adminUnratedSeries => 'Serialai';

  @override
  String get adminAccessSchedules => 'Prieigos tvarkaraščiai';

  @override
  String get adminAccessSchedulesHint =>
      'Leisti prieigą tik toliau nurodytu tvarkaraščio laiku. Kai tvarkaraštis nenustatytas, prieiga leidžiama visą parą.';

  @override
  String get adminAddSchedule => 'Pridėti tvarkaraštį';

  @override
  String get adminScheduleDay => 'Diena';

  @override
  String get adminScheduleStart => 'Pradėti';

  @override
  String get adminScheduleEnd => 'Pabaiga';

  @override
  String get adminDayEveryday => 'Kasdien';

  @override
  String get adminDayWeekday => 'Darbo diena';

  @override
  String get adminDayWeekend => 'Savaitgalis';

  @override
  String get adminDaySunday => 'Sekmadienis';

  @override
  String get adminDayMonday => 'Pirmadienis';

  @override
  String get adminDayTuesday => 'Antradienis';

  @override
  String get adminDayWednesday => 'Trečiadienis';

  @override
  String get adminDayThursday => 'Ketvirtadienis';

  @override
  String get adminDayFriday => 'Penktadienis';

  @override
  String get adminDaySaturday => 'Šeštadienis';

  @override
  String get adminAllowedTags => 'Leidžiamos žymos';

  @override
  String get adminAllowedTagsHint =>
      'Rodomas tik turinys su šiomis žymomis. Palikite tuščią, kad būtų leidžiama viskas.';

  @override
  String get adminBlockedTags => 'Blokuojamos žymos';

  @override
  String get adminBlockedTagsHint =>
      'Turinys su šiomis žymomis šiam naudotojui bus paslėptas.';

  @override
  String get adminAddTag => 'Pridėti žymą';

  @override
  String get adminAuthProvider => 'Tapatybės nustatymo tiekėjas';

  @override
  String get adminPasswordResetProvider => 'Slaptažodžio atkūrimo tiekėjas';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Didžiausias nepavykusių prisijungimų skaičius iki užrakinimo';

  @override
  String get adminLoginAttemptsHint =>
      'Nustatykite 0 numatytajai reikšmei arba -1, kad išjungtumėte užrakinimą.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay prieiga';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Leisti kurti grupes ir prie jų prisijungti';

  @override
  String get adminSyncPlayJoin => 'Leisti prisijungti prie grupių';

  @override
  String get adminSyncPlayNone => 'Prieigos nėra';

  @override
  String get adminContentDeletionFolders => 'Leisti trinti turinį iš';

  @override
  String get adminResetPasswordWarning =>
      'Tai pašalins slaptažodį. Naudotojas galės prisijungti be slaptažodžio.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Serveris grąžino HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Ar tikrai norite ištrinti $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Naudotojas „$name“ ištrintas';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Nepavyko ištrinti naudotojo: $error';
  }

  @override
  String get adminCreateApiKey => 'Sukurti API raktą';

  @override
  String get adminAppName => 'Programos pavadinimas';

  @override
  String get adminApiKeyCreated => 'API raktas sukurtas';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Raktas sėkmingai sukurtas. Serveris žetono negrąžino. Patikrinkite serverio API raktus.';

  @override
  String get adminKeyCopied => 'Raktas nukopijuotas į mainų sritį';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Nepavyko sukurti rakto: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Serverio atsakyme trūksta rakto prieigos rakto';

  @override
  String get adminRevokeApiKey => 'Atšaukti API raktą';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Atšaukti $name raktą?';
  }

  @override
  String get adminApiKeyRevoked => 'API raktas atšauktas';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Nepavyko atšaukti rakto: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Nepavyko įkelti API raktų';

  @override
  String get adminApiKeysTitle => 'API raktai';

  @override
  String get adminCreateKey => 'Sukurti raktą';

  @override
  String get adminNoApiKeys => 'API raktų nerasta';

  @override
  String get adminUnknownApp => 'Nežinoma programa';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Žetonas: $token\\nSukurta: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Kurti atsarginę kopiją';

  @override
  String get adminBackupDatabase => 'Duomenų bazė';

  @override
  String get adminBackupDatabaseAlways => 'Įtraukiama visada';

  @override
  String get adminBackupMetadata => 'Metaduomenys';

  @override
  String get adminBackupSubtitles => 'Subtitrai';

  @override
  String get adminBackupTrickplay => 'Trickplay paveikslėliai';

  @override
  String get adminCreatingBackup => 'Kuriama atsarginė kopija...';

  @override
  String get adminBackupCreated => 'Atsarginė kopija sukurta sėkmingai';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Nepavyko sukurti atsarginės kopijos: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Serverio atsakyme trūksta atsarginio kelio';

  @override
  String adminBackupManifest(String name) {
    return 'Manifestas: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Nepavyko įkelti aprašo: $error';
  }

  @override
  String get adminConfirmRestore => 'Patvirtinkite atkūrimą';

  @override
  String get adminRestoringBackup => 'Atkuriama atsarginė kopija...';

  @override
  String adminRestoreFailed(String error) {
    return 'Nepavyko atkurti atsarginės kopijos: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Nepavyko įkelti atsarginių kopijų';

  @override
  String get adminCreateBackup => 'Sukurti atsarginę kopiją';

  @override
  String get adminNoBackups => 'Atsarginių kopijų nerasta';

  @override
  String get adminViewDetails => 'Peržiūrėti išsamią informaciją';

  @override
  String get restore => 'Atkurti';

  @override
  String get adminLogsLoadFailed => 'Nepavyko įkelti serverio žurnalų';

  @override
  String get adminNoLogFiles => 'Žurnalo failų nerasta';

  @override
  String get adminLogCopied => 'Žurnalas nukopijuotas į mainų sritį';

  @override
  String get adminSaveLogFile => 'Išsaugoti žurnalo failą';

  @override
  String adminSavedTo(String path) {
    return 'Išsaugota $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Nepavyko išsaugoti failo: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Nepavyko įkelti $fileName';
  }

  @override
  String get adminSearchInLog => 'Ieškoti žurnale';

  @override
  String get adminNoMatchingLines => 'Nėra atitinkančių eilučių';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Nepavyko įkelti užduočių: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Suplanuotų užduočių nerasta';

  @override
  String get adminNoTasksMatchFilter =>
      'Nėra užduočių, atitinkančių dabartinį filtrą';

  @override
  String adminTaskStartFailed(String error) {
    return 'Nepavyko pradėti užduoties: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Nepavyko sustabdyti užduoties: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Nepavyko įkelti užduoties: $error';
  }

  @override
  String get adminRunNow => 'Paleisti dabar';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Nepavyko pašalinti aktyviklio: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Nepavyko pridėti aktyviklio: $error';
  }

  @override
  String get adminLastExecution => 'Paskutinis vykdymas';

  @override
  String get adminTriggers => 'Trigeriai';

  @override
  String get adminAddTrigger => 'Pridėti trigerį';

  @override
  String get adminNoTriggers => 'Nėra sukonfigūruotų aktyviklių';

  @override
  String get adminTriggerType => 'Trigerio tipas';

  @override
  String get adminNoLimit => 'Nėra limito';

  @override
  String adminHours(String hours) {
    return '$hours valanda(s)';
  }

  @override
  String get adminDayOfWeek => 'Savaitės diena';

  @override
  String get adminSearchPlugins => 'Ieškoti papildinių...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Nepavyko perjungti papildinio: $error';
  }

  @override
  String get adminUninstallPlugin => 'Pašalinti papildinį';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Ar tikrai norite pašalinti „$name“?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Nepavyko pašalinti papildinio: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Nepavyko įdiegti paketo: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Nepavyko įdiegti naujinimo: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Nepavyko įkelti papildinių: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Nėra jūsų paiešką atitinkančių papildinių';

  @override
  String get adminNoPluginsInstalled => 'Įskiepių nėra įdiegta';

  @override
  String adminInstallUpdate(String version) {
    return 'Įdiegti naujinimą (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Nepavyko įkelti katalogo: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Nėra jūsų paiešką atitinkančių paketų';

  @override
  String get adminNoPackagesAvailable => 'Nėra jokių paketų';

  @override
  String get adminExperimentalIntegration => 'Eksperimentinė integracija';

  @override
  String get adminExperimentalWarning =>
      'Papildinių nustatymų integravimas vis dar yra eksperimentinis. Kai kurie nustatymų puslapiai gali būti rodomi netinkamai.';

  @override
  String get continueAction => 'Toliau';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '„$name“ bus pašalintas paleidus serverį iš naujo';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Nepavyko pašalinti: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '„$name“ atnaujinama į v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Nepavyko įkelti papildinio: $error';
  }

  @override
  String get adminPluginNotFound => 'Papildinys nerastas';

  @override
  String adminPluginVersion(String version) {
    return 'Versija $version';
  }

  @override
  String get adminEnablePlugin => 'Įjungti papildinį';

  @override
  String get adminPluginSettingsPage => 'Papildinio nustatymų puslapis';

  @override
  String get adminRevisionHistory => 'Revizijos istorija';

  @override
  String get adminNoChangelog => 'Nėra pakeitimų žurnalo.';

  @override
  String get adminRemoveRepository => 'Pašalinti saugyklą';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Ar tikrai norite pašalinti „$name“?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Nepavyko išsaugoti saugyklų: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Nepavyko įkelti saugyklų: $error';
  }

  @override
  String get adminRepositoryNameHint => 'pvz. Jellyfin stabilus';

  @override
  String get adminRepositoryUrl => 'Saugyklos URL';

  @override
  String get adminAddEntry => 'Pridėti įrašą';

  @override
  String get adminInvalidUrl => 'Netinkamas URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Nepavyko įkelti papildinio nustatymų: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Nepavyko atidaryti $uri';
  }

  @override
  String get adminOpenInBrowser => 'Atidaryti naršyklėje';

  @override
  String get adminOpenExternally => 'Atidaryti išoriškai';

  @override
  String get adminGeneralSettings => 'Bendrieji nustatymai';

  @override
  String get adminServerName => 'Serverio pavadinimas';

  @override
  String get adminPreferredMetadataCountry => 'Pageidaujama metaduomenų šalis';

  @override
  String get adminCachePath => 'Talpyklos kelias';

  @override
  String get adminMetadataPath => 'Metaduomenų kelias';

  @override
  String get adminLibraryScanConcurrency =>
      'Bibliotekos nuskaitymas vienu metu';

  @override
  String get adminParallelImageEncodingLimit =>
      'Lygiagrečios vaizdo kodavimo riba';

  @override
  String get adminSlowResponseThreshold => 'Lėto atsako slenkstis (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Nepavyko įkelti prekės ženklo nustatymų';

  @override
  String get adminLoginDisclaimer => 'Prisijungimo atsisakymas';

  @override
  String get adminLoginDisclaimerHint => 'HTML rodomas po prisijungimo forma';

  @override
  String get adminCustomCss => 'Pasirinktinis CSS';

  @override
  String get adminCustomCssHint =>
      'Pasirinktinis CSS, taikomas žiniatinklio sąsajai';

  @override
  String get adminEnableSplashScreen => 'Įjungti paleisties ekraną';

  @override
  String get adminStreamingLoadFailed =>
      'Nepavyko įkelti srautinio perdavimo nustatymų';

  @override
  String get adminStreamingDescription =>
      'Nustatykite visuotinius nuotolinio ryšio srautinio perdavimo pralaidumo apribojimus.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Nuotolinio kliento pralaidumo riba (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Palikite tuščią arba 0 neribotam';

  @override
  String get adminPlaybackLoadFailed => 'Nepavyko įkelti atkūrimo nustatymų';

  @override
  String get adminHardwareAcceleration => 'Aparatinis spartinimas';

  @override
  String get adminVaapiDevice => 'VA-API įrenginys';

  @override
  String get adminEnableHardwareEncoding => 'Įjungti aparatinį kodavimą';

  @override
  String get adminEnableHardwareDecoding => 'Įjungti aparatinį dekodavimą:';

  @override
  String get adminEncodingThreads => 'Kodavimo gijos';

  @override
  String get adminAutomatic => '0 = automatinis';

  @override
  String get adminTranscodingTempPath => 'Perkodavimo temp kelias';

  @override
  String get adminEnableFallbackFont => 'Įjungti atsarginį šriftą';

  @override
  String get adminFallbackFontPath => 'Atsarginis šrifto kelias';

  @override
  String get adminAllowSegmentDeletion => 'Leisti ištrinti segmentą';

  @override
  String get adminSegmentKeepSeconds => 'Segmento išlaikymas (sekundėmis)';

  @override
  String get adminThrottleBuffering => 'Droselio buferis';

  @override
  String get adminTrickplayLoadFailed => 'Nepavyko įkelti Trickplay nustatymų';

  @override
  String get adminEnableHardwareAcceleration => 'Įjungti aparatinį spartinimą';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Įjungti tik pagrindinių kadrų išgavimą';

  @override
  String get adminKeyFrameSubtitle => 'Greitesnis, bet mažesnis tikslumas';

  @override
  String get adminScanBehavior => 'Nuskaitymo elgsena';

  @override
  String get adminProcessPriority => 'Proceso prioritetas';

  @override
  String get adminImageSettings => 'Vaizdo nustatymai';

  @override
  String get adminIntervalMs => 'Intervalas (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Kaip dažnai fiksuoti kadrus';

  @override
  String get adminWidthResolutions => 'Pločio raiškos';

  @override
  String get adminTileWidth => 'Plytelių plotis';

  @override
  String get adminTileHeight => 'Plytelių aukštis';

  @override
  String get adminQualitySubtitle =>
      'Mažesnės reikšmės = geresnė kokybė, didesni failai';

  @override
  String get adminProcessThreads => 'Proceso gijos';

  @override
  String get adminResumeLoadFailed => 'Nepavyko įkelti tęsimo nuostatų';

  @override
  String get adminResumeDescription =>
      'Konfigūruokite, kada turinys turėtų būti pažymėtas kaip iš dalies arba visiškai paleistas.';

  @override
  String get adminMinResumePercentage => 'Mažiausia tęsimo procentinė dalis';

  @override
  String get adminMinResumeSubtitle =>
      'Turinys turi būti paleistas daugiau nei šis procentas, kad būtų išsaugotas progresas';

  @override
  String get adminMaxResumePercentage => 'Didžiausia tęsimo procentinė dalis';

  @override
  String get adminMaxResumeSubtitle =>
      'Turinys laikomas visiškai paleistas po šio procento';

  @override
  String get adminMinResumeDuration => 'Mažiausia tęsimo trukmė (sekundėmis)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Trumpesnių nei ši riba elementų negalima tęsti';

  @override
  String get adminMinAudiobookResume =>
      'Mažiausias audioknygos tęsimo procentas';

  @override
  String get adminMaxAudiobookResume =>
      'Didžiausias audioknygos tęsimo procentas';

  @override
  String get adminNetworkingLoadFailed => 'Nepavyko įkelti tinklo nustatymų';

  @override
  String get adminNetworkingWarning =>
      'Dėl tinklo nustatymų pakeitimų gali tekti iš naujo paleisti serverį.';

  @override
  String get adminEnableRemoteAccess => 'Įjungti nuotolinę prieigą';

  @override
  String get ports => 'Uostai';

  @override
  String get adminHttpPort => 'HTTP prievadas';

  @override
  String get adminHttpsPort => 'HTTPS prievadas';

  @override
  String get adminPublicHttpsPort => 'Viešas HTTPS prievadas';

  @override
  String get adminBaseUrl => 'Bazinis URL';

  @override
  String get adminBaseUrlHint => 'pvz. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Įjungti HTTPS';

  @override
  String get adminLocalNetwork => 'Vietinis tinklas';

  @override
  String get adminLocalNetworkAddresses => 'Vietinio tinklo adresai';

  @override
  String get adminKnownProxies => 'Žinomi tarpiniai serveriai';

  @override
  String get adminRemoteIpFilter => 'Nuotolinis IP filtras';

  @override
  String get adminRemoteIpFilterEntries => 'Nuotolinis IP filtras';

  @override
  String get adminCertificatePath => 'Sertifikato kelias';

  @override
  String get whitelist => 'Baltasis sąrašas';

  @override
  String get blacklist => 'Juodasis sąrašas';

  @override
  String get notSet => 'Nenustatyta';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Nepavyko įkelti metaduomenų: $error';
  }

  @override
  String get adminRefreshMetadata => 'Atnaujinti metaduomenis';

  @override
  String get recursive => 'Rekursyvus';

  @override
  String get adminReplaceAllMetadata => 'Pakeisti visus metaduomenis';

  @override
  String get adminMetadataRefreshRequested =>
      'Pateikta metaduomenų atnaujinimo užklausa';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Nepavyko atnaujinti metaduomenų: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Nuotolinių atitikmenų nerasta';

  @override
  String get adminRemoteResults => 'Nuotoliniai rezultatai';

  @override
  String get adminRemoteMetadataApplied => 'Taikyti nuotoliniai metaduomenys';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Nuotolinė paieška nepavyko: $error';
  }

  @override
  String get adminUpdateContentType => 'Atnaujinti turinio tipą';

  @override
  String get adminContentType => 'Turinio tipas';

  @override
  String get adminContentTypeUpdated => 'Turinio tipas atnaujintas';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Nepavyko atnaujinti turinio tipo: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Nepavyko įkelti metaduomenų rengyklės';

  @override
  String get adminNoPeopleEntries => 'Nėra žmonių įrašų';

  @override
  String get adminNoExternalIds => 'Nėra išorinių ID';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType paveikslėlis atnaujintas';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Nepavyko atsisiųsti paveikslėlio: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Nepalaikomas vaizdo formatas';

  @override
  String get adminImageReadFailed =>
      'Nepavyko nuskaityti pasirinkto paveikslėlio';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType paveikslėlis įkeltas';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Nepavyko įkelti paveikslėlio: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Ištrinti $imageType paveikslėlį';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType paveikslėlis ištrintas';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Nepavyko ištrinti paveikslėlio: $error';
  }

  @override
  String get adminAllProviders => 'Visi tiekėjai';

  @override
  String get adminNoRemoteImages => 'Nuotolinių vaizdų nerasta';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Derintuvo aptikimas nepavyko: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U imtuvas';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Failas arba URL';

  @override
  String get adminTunerIpAddress => 'Imtuvo IP adresas';

  @override
  String get adminTunerFriendlyName => 'Patogus pavadinimas';

  @override
  String get adminTunerUserAgent => 'Naudotojo agentas';

  @override
  String get adminTunerCount => 'Vienalaikių ryšių limitas';

  @override
  String get adminTunerCountHelp =>
      'Didžiausias srautų skaičius, kurį imtuvas leidžia vienu metu. Nustatykite 0, kad būtų neribota.';

  @override
  String get adminTunerFallbackBitrate =>
      'Atsarginė didžiausia transliavimo bitų sparta';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Importuoti tik mėgstamus kanalus';

  @override
  String get adminTunerAllowHwTranscoding => 'Leisti aparatinį perkodavimą';

  @override
  String get adminTunerAllowFmp4 => 'Leisti fMP4 perkodavimo konteinerį';

  @override
  String get adminTunerAllowStreamSharing => 'Leisti bendrinti srautą';

  @override
  String get adminTunerEnableStreamLooping => 'Įjungti srauto kartojimą';

  @override
  String get adminTunerIgnoreDts => 'Nepaisyti DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Nuskaityti įvestį naudojant pradinį kadrų dažnį';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Failas arba URL';

  @override
  String get adminXmltvMoviePrefix => 'Filmų prefiksas';

  @override
  String get adminXmltvMovieCategories => 'Filmų kategorijos';

  @override
  String get adminXmltvCategoriesHelp =>
      'Kelias kategorijas atskirkite vertikaliu brūkšniu.';

  @override
  String get adminXmltvKidsCategories => 'Vaikų kategorijos';

  @override
  String get adminXmltvNewsCategories => 'Naujienų kategorijos';

  @override
  String get adminXmltvSportsCategories => 'Sporto kategorijos';

  @override
  String get adminSdUsername => 'Naudotojo vardas';

  @override
  String get adminSdPassword => 'Slaptažodis';

  @override
  String get adminSdCountry => 'Šalis';

  @override
  String get adminSdCountrySelect => 'Pasirinkite šalį';

  @override
  String get adminSdPostalCode => 'Pašto kodas';

  @override
  String get adminEnableAllTuners => 'Įjungti visus imtuvus';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Nepavyko pašalinti imtuvo: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Nepavyko pašalinti teikėjo: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Serialo įrašymo kelias';

  @override
  String get adminMovieRecordingPath => 'Filmų įrašymo kelias';

  @override
  String get adminGuideDaysAuto => 'Automatinis';

  @override
  String get adminRecordingPostProcessor =>
      'Papildomo apdorojimo programos kelias';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Papildomo apdorojimo argumentai';

  @override
  String get adminSaveRecordingNfo => 'Įrašyti įrašų NFO metaduomenis';

  @override
  String get adminSaveRecordingImages => 'Įrašyti įrašų vaizdus';

  @override
  String get adminLiveTvSectionPaths => 'Įrašymo keliai';

  @override
  String get adminLiveTvSectionPostProcessing => 'Papildomas apdorojimas';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Nepavyko išsaugoti nustatymų: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Nepavyko įkelti tiesioginės TV administravimo';

  @override
  String get adminTunerDevices => 'Tuner įrenginiai';

  @override
  String get adminNoTunerHosts =>
      'Nesukonfigūruota imtuvų pagrindinių įrenginių';

  @override
  String get adminGuideProviders => 'Vadovų teikėjai';

  @override
  String get adminGuideRefreshStarted => 'Pradėtas gido duomenų atnaujinimas';

  @override
  String get adminGuideRefreshUnavailable =>
      'Gido atnaujinimo užduotis šiame serveryje nepasiekiama.';

  @override
  String get adminNoListingProviders => 'Nėra sukonfigūruotų sąrašų teikėjų';

  @override
  String get adminSettingsSaved => 'Nustatymai išsaugoti';

  @override
  String get adminBackupsNotAvailable =>
      'Šioje serverio versijoje atsarginės kopijos nepasiekiamos.';

  @override
  String get adminRestoreWarning1 =>
      'Atkūrus VISUS esamus serverio duomenis pakeis atsarginės kopijos duomenys.';

  @override
  String get adminRestoreWarning2 =>
      'Dabartiniai serverio nustatymai, naudotojai ir bibliotekos duomenys bus perrašyti.';

  @override
  String get adminRestoreWarning3 =>
      'Po atkūrimo serveris bus paleistas iš naujo.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Atkurti atsarginę kopiją $name dabar?';
  }

  @override
  String get adminBackupsTitle => 'Atsarginės kopijos';

  @override
  String get adminUnknownDate => 'Nežinoma data';

  @override
  String get adminUnnamedBackup => 'Nepavadinta atsarginė kopija';

  @override
  String get adminApply => 'Taikyti';

  @override
  String get adminLogsTitle => 'Serverio žurnalai';

  @override
  String get adminLogsNewestFirst => 'Naujausi pirmiausia';

  @override
  String get adminLogsOldestFirst => 'Seniausi Pirma';

  @override
  String get adminLogsJustNow => 'Ką tik';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'prieš $minutes min.';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'prieš $hours val.';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'prieš $days d.';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Nepavyko įkelti $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return 'Atitinka: $count';
  }

  @override
  String get adminLogViewerNoMatches => 'Nėra atitinkančių eilučių';

  @override
  String get adminMetadataEditorTitle => 'Metaduomenų redaktorius';

  @override
  String get adminMetadataIdentify => 'Identifikuoti';

  @override
  String get adminMetadataType => 'Tipas';

  @override
  String get adminMetadataDetails => 'Išsami informacija';

  @override
  String get adminMetadataExternalIds => 'Išoriniai ID';

  @override
  String get adminMetadataImages => 'Paveikslėliai';

  @override
  String get adminMetadataFieldTitle => 'Pavadinimas';

  @override
  String get adminMetadataFieldSortTitle => 'Rikiavimo pavadinimas';

  @override
  String get adminMetadataFieldOriginalTitle => 'Originalus pavadinimas';

  @override
  String get adminMetadataFieldPremiereDate => 'Premjeros data (MMMM-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Pabaigos data (MMMM-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Gamybos metai';

  @override
  String get adminMetadataFieldOfficialRating => 'Oficialus įvertinimas';

  @override
  String get adminMetadataFieldCommunityRating => 'Bendruomenės įvertinimas';

  @override
  String get adminMetadataFieldCriticRating => 'Kritikų įvertinimas';

  @override
  String get adminMetadataFieldCustomRating => 'Pasirinktinis įvertinimas';

  @override
  String get adminMetadataFieldTagline => 'Žymės eilutė';

  @override
  String get adminMetadataFieldOverview => 'Apžvalga';

  @override
  String get adminMetadataFieldDisplayOrder => 'Rodymo tvarka';

  @override
  String get adminMetadataDisplayOrderAired => 'Transliavimo';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Pradinė transliacijos data';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absoliutus';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Skaitmeninis';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Siužeto linija';

  @override
  String get adminMetadataDisplayOrderProduction => 'Gamybos';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternatyvi';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regioninė';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternatyvi DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Keitimo data';

  @override
  String get adminMetadataDisplayOrderSortName => 'Rikiavimo vardas';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Išleidimo data';

  @override
  String get adminMetadataSettings => 'Metaduomenų nustatymai';

  @override
  String get adminMetadataDownloadLanguage => 'Pageidaujama atsisiuntimo kalba';

  @override
  String get adminMetadataCountryRegion => 'Šalis/regionas';

  @override
  String get adminMetadataInheritHelp =>
      'Palikite nustatymą „Numatytasis“, kad jis būtų paveldimas iš aukštesnio lygmens elemento arba serverio numatytųjų nustatymų.';

  @override
  String get adminMetadataField3DFormat => '3D formatas';

  @override
  String get adminMetadataPersonKindActor => 'Aktorius';

  @override
  String get adminMetadataPersonKindDirector => 'Režisierius';

  @override
  String get adminMetadataPersonKindComposer => 'Kompozitorius';

  @override
  String get adminMetadataPersonKindWriter => 'Scenaristas';

  @override
  String get adminMetadataPersonKindGuestStar => 'Kviestinė žvaigždė';

  @override
  String get adminMetadataPersonKindProducer => 'Prodiuseris';

  @override
  String get adminMetadataPersonKindConductor => 'Dirigentas';

  @override
  String get adminMetadataPersonKindLyricist => 'Tekstų autorius';

  @override
  String get adminMetadataPersonKindArranger => 'Aranžuotojas';

  @override
  String get adminMetadataPersonKindEngineer => 'Inžinierius';

  @override
  String get adminMetadataPersonKindMixer => 'Garso suvedimo inžinierius';

  @override
  String get adminMetadataPersonKindRemixer => 'Remiksuotojas';

  @override
  String get adminMetadataPersonKindCreator => 'Kūrėjas';

  @override
  String get adminMetadataPersonKindArtist => 'Atlikėjas';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Albumo atlikėjas';

  @override
  String get adminMetadataPersonKindAuthor => 'Autorius';

  @override
  String get adminMetadataPersonKindIllustrator => 'Iliustratorius';

  @override
  String get adminMetadataPersonKindPenciller => 'Eskizų dailininkas';

  @override
  String get adminMetadataPersonKindInker => 'Tušo dailininkas';

  @override
  String get adminMetadataPersonKindColorist => 'Spalvintojas';

  @override
  String get adminMetadataPersonKindLetterer => 'Raidžių dailininkas';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Viršelio dailininkas';

  @override
  String get adminMetadataPersonKindEditor => 'Redaktorius';

  @override
  String get adminMetadataPersonKindTranslator => 'Vertėjas';

  @override
  String get adminMetadataPersonKindNarrator => 'Skaitovas';

  @override
  String get adminMetadataAirDays => 'Transliavimo dienos';

  @override
  String get adminMetadataLockItem =>
      'Užrakinti šį elementą, kad ateityje nebūtų keičiami metaduomenys';

  @override
  String get adminMetadataEnabledFields => 'Įgalinti laukai';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Nužymėkite lauką, kad jį užrakintumėte ir jo duomenys nebūtų keičiami.';

  @override
  String get adminMetadataLockFieldName => 'Pavadinimas';

  @override
  String get adminMetadataLockFieldOverview => 'Apžvalga';

  @override
  String get adminMetadataLockFieldGenres => 'Žanrai';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Amžiaus cenzas';

  @override
  String get adminMetadataLockFieldCast => 'Žmonės';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Filmavimo vietos';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Gimimo vieta';

  @override
  String get adminMetadataLockFieldRuntime => 'Trukmė';

  @override
  String get adminMetadataLockFieldStudios => 'Studijos';

  @override
  String get adminMetadataLockFieldTags => 'Žymos';

  @override
  String get adminMetadataGenres => 'Žanrai';

  @override
  String get adminMetadataTags => 'Žymos';

  @override
  String get adminMetadataStudios => 'Studijos';

  @override
  String get adminMetadataPeople => 'Žmonės';

  @override
  String get adminMetadataAddGenre => 'Pridėti žanrą';

  @override
  String get adminMetadataAddTag => 'Pridėti žymą';

  @override
  String get adminMetadataAddStudio => 'Pridėti studiją';

  @override
  String get adminMetadataAddPerson => 'Pridėti asmenį';

  @override
  String get adminMetadataEditPerson => 'Redaguoti asmenį';

  @override
  String get adminMetadataRole => 'Vaidmuo';

  @override
  String get adminMetadataImagePrimary => 'Pirminis';

  @override
  String get adminMetadataImageBackdrop => 'Fonas';

  @override
  String get adminMetadataImageLogo => 'Logotipas';

  @override
  String get adminMetadataImageBanner => 'Reklamjuostė';

  @override
  String get adminMetadataImageThumb => 'Miniatiūra';

  @override
  String get adminMetadataProvider => 'Teikėjas';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType paveikslėlis atnaujintas';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType paveikslėlis įkeltas';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType paveikslėlis ištrintas';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Nepavyko atsisiųsti paveikslėlio: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Nepavyko nuskaityti pasirinkto paveikslėlio';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Nepavyko įkelti paveikslėlio: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Ištrinti $imageType paveikslėlį';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Tai pašalina esamą paveikslėlį iš elemento.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Nepavyko ištrinti paveikslėlio: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Pasirinkti $imageType vaizdą';
  }

  @override
  String get adminMetadataUpload => 'Įkelti';

  @override
  String get adminMetadataUpdate => 'Atnaujinti';

  @override
  String get adminMetadataRemoteImage => 'Nuotolinis paveikslėlis';

  @override
  String get adminPluginsInstalled => 'Įdiegta';

  @override
  String get adminPluginsCatalog => 'Katalogas';

  @override
  String get adminPluginsActive => 'Aktyvus';

  @override
  String get adminPluginsRestart => 'Paleisti iš naujo';

  @override
  String get adminPluginsRestartRequired => 'Reikia paleisti iš naujo';

  @override
  String get adminPluginsNoSearchResults =>
      'Nėra jūsų paiešką atitinkančių papildinių';

  @override
  String get adminPluginsNoneInstalled => 'Įskiepių nėra įdiegta';

  @override
  String get adminPluginsNoneActive => 'Nėra aktyvių papildinių';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Nėra papildinių, kuriems reikia paleisti serverį iš naujo';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Galimas atnaujinimas: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Galimas atnaujinimas';

  @override
  String get adminPluginsPendingRemoval =>
      'Laukiama pašalinimo po paleidimo iš naujo';

  @override
  String get adminPluginsChangesPending => 'Pakeitimai laukia iš naujo';

  @override
  String get adminPluginsEnable => 'Įjungti';

  @override
  String get adminPluginsDisable => 'Išjungti';

  @override
  String get adminPluginsInstallUpdate => 'Įdiegti naujinimą';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Įdiegti naujinimą (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Nėra jūsų paiešką atitinkančių paketų';

  @override
  String get adminPluginsCatalogEmpty => 'Nėra jokių paketų';

  @override
  String adminPluginsInstalling(String name) {
    return '„$name“ diegiamas...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimentinė integracija';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Papildinių nustatymų integravimas vis dar yra eksperimentinis. Kai kurie laukai arba maketai dar gali būti netinkamai pateikti.';

  @override
  String get adminPluginDetailToggle404 =>
      'Nepavyko perjungti papildinio. Serveriui nepavyko rasti šios papildinio versijos. Pabandykite atnaujinti papildinius, tada bandykite dar kartą.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Nepavyko perjungti papildinio. Norėdami gauti išsamią informaciją, patikrinkite serverio žurnalus.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Nustatymai';
  }

  @override
  String get adminPluginDetailDetails => 'Išsami informacija';

  @override
  String get adminPluginDetailDeveloper => 'Kūrėjas';

  @override
  String get adminPluginDetailRepository => 'Saugykla';

  @override
  String get adminPluginDetailBundled => 'Supakuota';

  @override
  String get adminPluginDetailEnablePlugin => 'Įjungti papildinį';

  @override
  String get adminPluginDetailRestartRequired =>
      'Kad pakeitimai įsigaliotų, reikia iš naujo paleisti serverį.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Šis papildinys bus pašalintas iš naujo paleidus serverį.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Šis papildinys sugedo ir gali neveikti tinkamai.';

  @override
  String get adminPluginDetailNotSupported =>
      'Dabartinė serverio versija šio papildinio nepalaiko.';

  @override
  String get adminPluginDetailSuperseded =>
      'Šis papildinys buvo pakeistas naujesne versija.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Nepavyko įkelti saugyklų: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Pašalinti saugyklą';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Ar tikrai norite pašalinti „$name“?';
  }

  @override
  String get adminReposRemove => 'Pašalinti';

  @override
  String adminReposSaveFailed(String error) {
    return 'Nepavyko išsaugoti saugyklų: $error';
  }

  @override
  String get adminReposEmpty => 'Nėra sukonfigūruotų saugyklų';

  @override
  String get adminReposEmptySubtitle =>
      'Pridėkite saugyklą, kad galėtumėte naršyti galimus papildinius';

  @override
  String get adminReposUnnamed => '(be pavadinimo)';

  @override
  String get adminReposEditTitle => 'Redaguoti saugyklą';

  @override
  String get adminReposAddTitle => 'Pridėti saugyklą';

  @override
  String get adminReposUrl => 'Saugyklos URL';

  @override
  String get adminReposNameHint => 'pvz. Jellyfin stabilus';

  @override
  String get adminPluginSettingsInvalidUrl => 'Netinkamas URL';

  @override
  String get adminGeneralSettingsTitle => 'Bendrieji nustatymai';

  @override
  String get adminGeneralMetadataLanguage => 'Pageidautina metaduomenų kalba';

  @override
  String get adminGeneralMetadataLanguageHint => 'pvz. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Pageidaujama metaduomenų šalis';

  @override
  String get adminGeneralMetadataCountryHint => 'pvz. JAV, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Bibliotekos nuskaitymas vienu metu';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Lygiagrečios vaizdo kodavimo riba';

  @override
  String get adminUnknownError => 'Nežinoma klaida';

  @override
  String get adminBrowse => 'Naršyti';

  @override
  String get adminCloseBrowser => 'Uždaryti naršyklę';

  @override
  String get adminNetworkingTitle => 'Tinklo kūrimas';

  @override
  String get adminNetworkingRestartWarning =>
      'Dėl tinklo nustatymų pakeitimų gali tekti iš naujo paleisti serverį.';

  @override
  String get adminNetworkingEnableHttps => 'Įjungti HTTPS';

  @override
  String get adminNetworkingAddressHint => 'pvz. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Žinomi tarpiniai serveriai';

  @override
  String get adminNetworkingProxyHint => 'pvz. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Baltasis sąrašas';

  @override
  String get adminNetworkingBlacklist => 'Juodasis sąrašas';

  @override
  String get adminNetworkingAddEntry => 'Pridėti įrašą';

  @override
  String get adminBrandingTitle => 'Prekės ženklas';

  @override
  String get adminBrandingLoginDisclaimer => 'Prisijungimo atsisakymas';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML rodomas po prisijungimo forma';

  @override
  String get adminBrandingCustomCss => 'Pasirinktinis CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Pasirinktinis CSS, taikomas žiniatinklio sąsajai';

  @override
  String get adminBrandingEnableSplash => 'Įjungti paleisties ekraną';

  @override
  String get adminBrandingSplashUpload => 'Įkelti paveikslėlį';

  @override
  String get adminBrandingSplashUploaded => 'Paleisties ekranas atnaujintas';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Nepavyko įkelti paleisties ekrano';

  @override
  String get adminBrandingSplashDeleted => 'Paleisties ekranas pašalintas';

  @override
  String get adminBrandingNoSplash => 'Nėra pasirinktinio paleisties ekrano';

  @override
  String get adminPlaybackHwAccel => 'Aparatinis spartinimas';

  @override
  String get adminPlaybackHwAccelLabel => 'Aparatinis spartinimas';

  @override
  String get adminPlaybackEnableHwEncoding => 'Įjungti aparatinį kodavimą';

  @override
  String get adminPlaybackQsvDevice => 'QSV įrenginys';

  @override
  String get adminPlaybackEnhancedNvdec => 'Įjungti patobulintą NVDEC dekoderį';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Teikti pirmenybę sistemos aparatiniam dekoderiui';

  @override
  String get adminPlaybackColorDepth10Hevc => '10 bitų HEVC dekodavimas';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10 bitų VP9 dekodavimas';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10 bitų dekodavimas';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12 bitų dekodavimas';

  @override
  String get adminPlaybackHwEncodingSection => 'Aparatinis kodavimas';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Leisti HEVC kodavimą';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Leisti AV1 kodavimą';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Įjungti Intel mažos galios H.264 koduotuvą';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Įjungti Intel mažos galios HEVC koduotuvą';

  @override
  String get adminPlaybackToneMapping => 'Tonų atvaizdavimas';

  @override
  String get adminPlaybackEnableTonemapping => 'Įjungti tonų atvaizdavimą';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Įjungti VPP tonų atvaizdavimą';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Įjungti VideoToolbox tonų atvaizdavimą';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Tonų atvaizdavimo algoritmas';

  @override
  String get adminPlaybackTonemappingMode => 'Tonų atvaizdavimo režimas';

  @override
  String get adminPlaybackTonemappingRange => 'Tonų atvaizdavimo diapazonas';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Tonų atvaizdavimo sodrumo mažinimas';

  @override
  String get adminPlaybackTonemappingPeak => 'Tonų atvaizdavimo pikas';

  @override
  String get adminPlaybackTonemappingParam => 'Tonų atvaizdavimo parametras';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP tonų atvaizdavimo ryškumas';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP tonų atvaizdavimo kontrastas';

  @override
  String get adminPlaybackEncoderPreset => 'Kodavimo išankstinė nuostata';

  @override
  String get adminPlaybackH264Crf => 'H.264 kodavimo CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) kodavimo CRF';

  @override
  String get adminPlaybackDeinterlaceMethod =>
      'Perpintos skleistinės pašalinimo metodas';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Perpynimo šalinimo metu padvigubinti kadrų dažnį';

  @override
  String get adminPlaybackAudioSection => 'Garsas';

  @override
  String get adminPlaybackEnableAudioVbr => 'Įjungti garso VBR kodavimą';

  @override
  String get adminPlaybackDownmixBoost => 'Garso sumaišymo stiprinimas';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Stereo sumaišymo algoritmas';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Didžiausias multipleksavimo eilės dydis';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Kodavimas';

  @override
  String get adminPlaybackEncodingThreads => 'Kodavimo gijos';

  @override
  String get adminPlaybackFallbackFont => 'Įjungti atsarginį šriftą';

  @override
  String get adminPlaybackFallbackFontPath => 'Atsarginis šrifto kelias';

  @override
  String get adminPlaybackStreaming => 'Srautinis perdavimas';

  @override
  String get adminResumeVideo => 'Vaizdo įrašas';

  @override
  String get adminResumeAudiobooks => 'Audioknygos';

  @override
  String get adminStreamingBitrateLimit =>
      'Nuotolinio kliento pralaidumo riba (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Palikite tuščią arba 0 neribotam';

  @override
  String get adminTrickplayHwAccel => 'Įjungti aparatinį spartinimą';

  @override
  String get adminTrickplayHwEncoding => 'Įjungti aparatinį kodavimą';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Įjungti tik pagrindinių kadrų išgavimą';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Greitesnis, bet mažesnis tikslumas';

  @override
  String get adminTrickplayNonBlocking => 'Neblokuojantis';

  @override
  String get adminTrickplayBlocking => 'Blokavimas';

  @override
  String get adminTrickplayPriorityHigh => 'Aukštas';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Virš normalaus';

  @override
  String get adminTrickplayPriorityNormal => 'Normalus';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Žemiau įprastos';

  @override
  String get adminTrickplayPriorityIdle => 'Tuščia eiga';

  @override
  String get adminTrickplayImageSettings => 'Vaizdo nustatymai';

  @override
  String get adminTrickplayInterval => 'Intervalas (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Kaip dažnai fiksuoti kadrus';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Kableliais atskirtų taškų plotis (pvz., 320)';

  @override
  String get adminTrickplayQuality => 'Kokybė';

  @override
  String get adminTrickplayQScale => 'Kokybės skalė';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Mažesnės reikšmės = geresnė kokybė, didesni failai';

  @override
  String get adminTrickplayJpegQuality => 'JPEG kokybė';

  @override
  String get adminTrickplayProcessing => 'Apdorojimas';

  @override
  String get adminTasksEmpty => 'Suplanuotų užduočių nerasta';

  @override
  String get adminTasksNoFilterMatch =>
      'Nėra užduočių, atitinkančių dabartinį filtrą';

  @override
  String get adminTaskCancelling => 'Atšaukiama...';

  @override
  String get adminTaskRunning => 'Bėga...';

  @override
  String get adminTaskNeverRun => 'Niekada nebėgioti';

  @override
  String get adminTaskStop => 'Stabdyti';

  @override
  String get adminRunningTasks => 'Vykdomos užduotys';

  @override
  String get adminTaskRun => 'Bėk';

  @override
  String get adminTaskDetailLastExecution => 'Paskutinis vykdymas';

  @override
  String get adminTaskDetailStarted => 'Prasidėjo';

  @override
  String get adminTaskDetailEnded => 'Baigėsi';

  @override
  String get adminTaskDetailDuration => 'Trukmė';

  @override
  String get adminTaskDetailErrorLabel => 'Klaida:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Kasdien $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Kiekvieną $day $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Paleidus programą';

  @override
  String get adminTaskTriggerTypeDaily => 'Kasdien';

  @override
  String get adminTaskTriggerTypeWeekly => 'Kas savaitę';

  @override
  String get adminTaskTriggerTypeInterval => 'Per intervalą';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervalas';

  @override
  String get adminTaskTriggerEveryHour => 'Kas valandą';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count valandų',
      few: '$count valandos',
      one: '$count valanda',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Laikas';

  @override
  String get adminActivityJustNow => 'Ką tik';

  @override
  String get adminActivityLastHour => 'Paskutinė valanda';

  @override
  String get adminActivityToday => 'Šiandien';

  @override
  String get adminActivityYesterday => 'vakar';

  @override
  String get adminActivityOlder => 'Vyresni';

  @override
  String adminActivityDaysAgo(int days) {
    return 'prieš $days d.';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'prieš $hours val.';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'prieš $minutes min.';
  }

  @override
  String get adminActivityNow => 'dabar';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes min.';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours val.';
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
      'Sukonfigūruoti „trickplay“ vaizdų generavimą prasukimo peržiūros miniatiūroms.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Viešas HTTPS prievadas';

  @override
  String get adminNetworkingBaseUrl => 'Bazinis URL';

  @override
  String get adminNetworkingBaseUrlHint => 'pvz. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Viešasis HTTP prievadas';

  @override
  String get adminNetworkingRequireHttps => 'Reikalauti HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Nukreipti visas nuotolines užklausas į HTTPS. Neveikia, jei serveris neturi galiojančio sertifikato.';

  @override
  String get adminNetworkingCertPassword => 'Sertifikato slaptažodis';

  @override
  String get adminNetworkingEnableIpv4 => 'Įjungti IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Įjungti IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'LAN tinklai';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Nuotolinis IP filtras';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API įrenginys';

  @override
  String get adminPlaybackAutomatic => '0 = automatinis';

  @override
  String get adminPlaybackTranscodeTempPath => 'Perkodavimo temp kelias';

  @override
  String get adminPlaybackSegmentDeletion => 'Leisti ištrinti segmentą';

  @override
  String get adminPlaybackSegmentKeep => 'Segmentų laikymas (sekundėmis)';

  @override
  String get adminPlaybackThrottleBuffering => 'Buferio ribojimas';

  @override
  String get adminPlaybackThrottleDelay => 'Ribojimo delsa (sekundėmis)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Leisti subtitrų išgavimą atkūrimo metu';

  @override
  String get adminResumeMinPct => 'Mažiausia tęsimo procentinė dalis';

  @override
  String get adminResumeMinPctSubtitle =>
      'Turinys turi būti paleistas daugiau nei šis procentas, kad būtų išsaugotas progresas';

  @override
  String get adminResumeMaxPct => 'Didžiausia tęsimo procentinė dalis';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Turinys laikomas visiškai paleistas po šio procento';

  @override
  String get adminResumeMinDuration => 'Mažiausia tęsimo trukmė (sekundėmis)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Trumpesnių nei ši riba elementų negalima tęsti';

  @override
  String get adminTrickplayScanBehavior => 'Nuskaitymo elgsena';

  @override
  String get adminTrickplayProcessPriority => 'Proceso prioritetas';

  @override
  String get adminTrickplayTileWidth => 'Plytelių plotis';

  @override
  String get adminTrickplayTileHeight => 'Plytelių aukštis';

  @override
  String get adminTrickplayProcessThreads => 'Proceso gijos';

  @override
  String get adminTrickplayWidthResolutions => 'Pločio raiškos';

  @override
  String get adminMetadataDefault => 'Numatytasis';

  @override
  String get adminMetadataContentTypeUpdated => 'Turinio tipas atnaujintas';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Nepavyko atnaujinti turinio tipo: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Lėto atsako slenkstis (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Įjungti įspėjimus apie lėtą atsaką';

  @override
  String get adminGeneralQuickConnect => 'Įjungti greitąjį prisijungimą';

  @override
  String get adminGeneralSectionServer => 'Serveris';

  @override
  String get adminGeneralSectionMetadata => 'Metaduomenys';

  @override
  String get adminGeneralSectionPaths => 'Keliai';

  @override
  String get adminGeneralSectionPerformance => 'Našumas';

  @override
  String get adminGeneralCachePath => 'Talpyklos kelias';

  @override
  String get adminGeneralMetadataPath => 'Metaduomenų kelias';

  @override
  String get adminGeneralServerName => 'Serverio pavadinimas';

  @override
  String get adminGeneralDisplayLanguage => 'Pageidaujama rodymo kalba';

  @override
  String get adminSettingsLoadFailed => 'Nepavyko įkelti nustatymų';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Nepavyko atnaujinti susiejimų: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Laiko limitas: $duration';
  }

  @override
  String get folders => 'Aplankai';

  @override
  String get libraries => 'Bibliotekos';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay išjungtas';

  @override
  String get syncPlayDisabledMessage =>
      'Nustatymuose įjunkite SyncPlay, kad galėtumėte naudoti sinchronizuotą atkūrimą.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Serveris nepalaikomas';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay reikalingas Jellyfin serveris. Dabartinis serveris jo nepalaiko.';

  @override
  String get syncPlayGroupFallbackName => '„SyncPlay“ grupė';

  @override
  String get syncPlayGroupTooltip => '„SyncPlay“ grupė';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dalyvių',
      few: '$count dalyviai',
      one: '$count dalyvis',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignoruoti laukimą';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Nelaikykite grupės iškeltos, kol šis įrenginys veikia buferyje';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Tęsti lokaliai, nelaukiant lėtų narių';

  @override
  String get syncPlayRepeat => 'Pakartoti';

  @override
  String get syncPlayRepeatSubtitle => 'Kartoti vieną elementą arba visą eilę';

  @override
  String get syncPlayRepeatOne => 'Vienas';

  @override
  String get syncPlayShuffleSubtitle =>
      'Leisti eilę nuosekliai arba atsitiktine tvarka';

  @override
  String get syncPlayShuffleModeShuffled => 'Sumaišytas';

  @override
  String get syncPlayShuffleModeSorted => 'Išrikiuota';

  @override
  String get syncPlayParticipantYou => 'Jūs';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'eilėje dar nieko nėra';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Kiti gali prisijungti iš savo SyncPlay ekrano, kol ši grupė veikia.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sinchronizuoti dabartinę atkūrimo eilę';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Pakeiskite grupės eilę tuo, kas leidžiama vietoje';

  @override
  String get syncPlayLeaveGroup => 'Išeiti iš grupės';

  @override
  String get syncPlayGroupQueue => 'Grupės eilė';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Elementas $index';
  }

  @override
  String get syncPlayPlayNow => 'Leisti dabar';

  @override
  String get syncPlayCreateNewGroup => 'Sukurti naują grupę';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Žiūrėkite kartu su visais prisijungusiais';

  @override
  String get syncPlayGroupName => 'Grupės pavadinimas';

  @override
  String get syncPlayDefaultGroupName => 'Mano „SyncPlay“ grupė';

  @override
  String get syncPlayCreateGroup => 'Sukurti grupę';

  @override
  String get syncPlayAvailableGroups => 'Galimos grupės';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Pasiekiamos grupės · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Nėra pasiekiamų grupių';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Čia bus rodomos grupės, kurias šiame serveryje sukurs kiti naudotojai.';

  @override
  String get syncPlayJoinGroupQuestion => 'Prisijungti prie SyncPlay grupės?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Prisijungimas prie SyncPlay grupės gali pakeisti dabartinę atkūrimo eilę. Tęsti?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Prisijungus prie grupės, dabartinė atkūrimo eilė gali būti pakeista.';

  @override
  String get syncPlayJoin => 'Prisijunk';

  @override
  String get syncPlayStateIdle => 'Tuščia eiga';

  @override
  String get syncPlayStateWaiting => 'Laukia';

  @override
  String get syncPlayStatePaused => 'Pristabdyta';

  @override
  String get syncPlayStatePlaying => 'Leidžiama';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName prisijungė prie SyncPlay grupės';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName paliko SyncPlay grupę';
  }

  @override
  String get syncPlayAccessDeniedTitle => '„SyncPlay“ prieiga uždrausta';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Neturite prieigos prie vieno ar daugiau elementų šioje „SyncPlay“ grupėje. Paprašykite grupės savininko patvirtinti bibliotekos leidimus arba pasirinkti kitą eilę.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Sinchronizuojamas atkūrimas su $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Paieška balsu nepasiekiama.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      '„Dolby Vision Direct Play“ nepavyko';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Nepavyko pradėti tiesioginio šio „Dolby Vision“ srauto atkūrimo. Bandyti dar kartą naudoti serverio perkodavimą?';

  @override
  String get retryWithTranscode => 'Bandyti dar kartą naudojant perkodavimą';

  @override
  String get dolbyVisionNotSupportedTitle => '„Dolby Vision“ nepalaikoma';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Šis įrenginys negali tiesiogiai iššifruoti „Dolby Vision“ turinio. Naudokite atsarginį HDR10 arba paprašykite serverio perkodavimo.';

  @override
  String get rememberMyChoice => 'Prisimink mano pasirinkimą';

  @override
  String get playHdr10Fallback => 'Atkurti HDR10 atsarginį variantą';

  @override
  String get requestTranscode => 'Prašyti perkoduoti';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'rasta # eilučių',
      few: 'rastos # eilutės',
      one: 'rasta # eilutė',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Žiūrėti viską';

  @override
  String get noItems => 'Nėra elementų';

  @override
  String get switchUser => 'Pakeisti naudotoją';

  @override
  String get remoteControl => 'Nuotolinio valdymo pultas';

  @override
  String get mediaBarLoading => 'Įkeliama medijos juosta...';

  @override
  String get mediaBarError => 'Medijos juostos nepavyko įkelti';

  @override
  String get offlineServerUnavailable =>
      'Prisijungta prie interneto, bet dabartinis serveris nepasiekiamas.';

  @override
  String get offlineNoInternet =>
      'Esate neprisijungęs. Galimas tik atsisiųstas turinys.';

  @override
  String get offlineFileNotAvailable => 'Failas nepasiekiamas';

  @override
  String get offlineSwitchServer => 'Perjungti serverį';

  @override
  String get offlineSavedMedia => 'Atsisiuntimai';

  @override
  String get offlineBannerTitle => 'Esate neprisijungę';

  @override
  String get offlineBannerSubtitle => 'Rodomi jūsų atsisiuntimai';

  @override
  String get serverUnreachableBannerTitle => 'Nepavyksta pasiekti serverio';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Kol serveris neveikia, leidžiama iš atsisiuntimų';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Nuotolinis atkūrimas';

  @override
  String castControlFailed(String error) {
    return 'Transliavimo valdymo klaida: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind valdikliai';
  }

  @override
  String get castDeviceVolume => 'Įrenginio garsumas';

  @override
  String get castVolumeUnavailable => 'Nepasiekiamas';

  @override
  String castStopKind(String kind) {
    return 'Sustabdyti $kind';
  }

  @override
  String get audioLabel => 'Garsas';

  @override
  String get subtitlesLabel => 'Subtitrai';

  @override
  String get pinConfirmTitle => 'Patvirtinkite PIN kodą';

  @override
  String get pinSetTitle => 'Nustatyti PIN kodą';

  @override
  String get pinEnterTitle => 'Įveskite PIN kodą';

  @override
  String get pinReenterToConfirm =>
      'Dar kartą įveskite PIN kodą, kad patvirtintumėte';

  @override
  String pinEnterNDigit(int length) {
    return 'Įveskite $length skaitmenų PIN kodą';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Įveskite $length skaitmenų PIN kodą';
  }

  @override
  String get kidsMode => 'Vaikų režimas';

  @override
  String get kidsModeSubtitle =>
      'Supaprastinti programėlę ir užrakinti išėjimą PIN kodu';

  @override
  String get kidsModeExit => 'Išeiti iš vaikų režimo';

  @override
  String get kidsModeExitSubtitle =>
      'Įveskite PIN kodą, kad atkurtumėte visą programėlę';

  @override
  String get kidsModeNoPin =>
      'Šiame įrenginyje nėra vaikų režimo PIN kodo, todėl vaikų režimas lieka įjungtas. Išvalius programėlės duomenis, jis išjungiamas.';

  @override
  String get kidsShowsTitle => 'Mano serialai';

  @override
  String get kidsShowsSayIt => 'Pasakyti';

  @override
  String get kidsShowsSpellIt => 'Rašyti raidėmis';

  @override
  String get kidsShowsEmpty => 'Čia dar nėra serialų';

  @override
  String get kidsSpellPickLetter => 'Pasirinkite raidę';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Nieko nerasta pagal „$letters“';
  }

  @override
  String get kidsSpellTryAnother =>
      'Pabandykite kitą raidę arba pasirinkite vieną iš šių';

  @override
  String get kidsMoviesTitle => 'Mano filmai';

  @override
  String get kidsMoviesEmpty => 'Čia dar nėra filmų';

  @override
  String get kidsGamesTitle => 'Mano žaidimai';

  @override
  String get kidsGamesEmpty => 'Čia dar nėra žaidimų';

  @override
  String kidsHomeGreeting(String name) {
    return 'Labas, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Paklausti $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Išsiunčia jiems žinutę, kad išjungtų vaikų režimą';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first arba $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Laukiama, kol $names atsakys';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title pasakė: Taip';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title pasakė: Ne dabar';
  }

  @override
  String get kidsModeAskEnded =>
      'Niekas neatsakė. Galite paprašyti dar kartą vėliau.';

  @override
  String get kidsModeAskFailed =>
      'Žinutės nepavyko išsiųsti. Bandykite dar kartą.';

  @override
  String kidsAskTitle(String name) {
    return '$name nori išeiti iš vaikų režimo';
  }

  @override
  String kidsAskBody(String name) {
    return 'Patvirtinus vaikų režimas bus išjungtas įrenginyje, kurį naudoja $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Vaikų režimas išjungiamas naudotojui $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Vaikų režimas lieka įjungtas naudotojui $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title jau atsakė';
  }

  @override
  String get kidsAskGone => 'Šis prašymas nebegalioja';

  @override
  String get kidsAskInKidsMode =>
      'Šiame įrenginyje įjungtas vaikų režimas, todėl suaugusysis turi atsakyti savo įrenginyje.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Įveskite vaikų režimo PIN kodą, kad perjungtumėte į $name';
  }

  @override
  String get kidsPlayerWords => 'Žodžiai ekrane';

  @override
  String get kidsPlayerAlmostDone => 'Beveik baigta!';

  @override
  String get pinIncorrect => 'Neteisingas PIN kodas';

  @override
  String pinTryAgainIn(String wait) {
    return 'Per daug bandymų. Bandykite dar kartą po $wait.';
  }

  @override
  String get pinMismatch => 'PIN kodai nesutampa';

  @override
  String get pinForgot => 'Pamiršote PIN kodą?';

  @override
  String get pinClear => 'Išvalyti';

  @override
  String get pinBackspace => 'Naikinti';

  @override
  String get quickConnectAuthorized =>
      'Greitojo prisijungimo užklausa patvirtinta.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Greitojo prisijungimo kodas neteisingas arba nebegalioja.';

  @override
  String get quickConnectNotSupported =>
      'Šis serveris nepalaiko greitojo prisijungimo.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Nepavyko patvirtinti greitojo prisijungimo kodo.';

  @override
  String get quickConnectDisabled =>
      'Greitasis prisijungimas šiame serveryje išjungtas.';

  @override
  String get quickConnectForbidden =>
      'Jūsų paskyra negali patvirtinti šios greitojo prisijungimo užklausos.';

  @override
  String get quickConnectNotFound =>
      'Greitojo prisijungimo kodas nerastas. Pabandykite naują kodą.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Greitasis prisijungimas nepavyko: $message';
  }

  @override
  String get quickConnectEnterCode => 'Įveskite kodą';

  @override
  String get quickConnectAuthorize => 'Patvirtinti';

  @override
  String remoteCommandFailed(String error) {
    return 'Komanda nepavyko: $error';
  }

  @override
  String get remoteControlTitle => 'Nuotolinio valdymo pultas';

  @override
  String get remoteFailedToLoadSessions => 'Nepavyko įkelti seansų';

  @override
  String get remoteNoSessions => 'Jokių kontroliuojamų seansų';

  @override
  String get remoteStartPlayback => 'Pradėti atkūrimą kitame įrenginyje';

  @override
  String get unknownUser => 'Nežinoma';

  @override
  String get unknownItem => 'Nežinoma';

  @override
  String get remoteNothingPlaying => 'Šioje sesijoje nieko negroja';

  @override
  String get castingStarted => 'Transliavimas pradėtas pasirinktame įrenginyje';

  @override
  String castingFailed(String error) {
    return 'Nepavyko pradėti transliavimo: $error';
  }

  @override
  String get noRemoteDevices =>
      'Nėra pasiekiamų nuotolinio atkūrimo įrenginių.';

  @override
  String get noRemoteDevicesIos =>
      'Nėra pasiekiamų nuotolinio atkūrimo įrenginių.\n\nJei naudojate iOS, AirPlay taikiniai simuliatoriuje gali būti nepasiekiami.';

  @override
  String get trackActionPlayNext => 'Leisti kitą';

  @override
  String get trackActionViewDetails => 'Peržiūrėti išsamią informaciją';

  @override
  String get trackActionAddToQueue => 'Pridėti į eilę';

  @override
  String get trackActionAddToPlaylist => 'Pridėti į grojaraštį';

  @override
  String get trackActionCancelDownload => 'Atšaukti atsisiuntimą';

  @override
  String get trackActionDeleteFromPlaylist => 'Ištrinti iš grojaraščio';

  @override
  String get trackActionMoveUp => 'Judėti aukštyn';

  @override
  String get trackActionMoveDown => 'Judėti žemyn';

  @override
  String get trackActionRemoveFromFavorites => 'Pašalinti iš mėgstamų';

  @override
  String get trackActionAddToFavorites => 'Pridėti prie mėgstamų';

  @override
  String get trackActionGoToAlbum => 'Eiti į albumą';

  @override
  String get trackActionGoToArtist => 'Eiti į atlikėją';

  @override
  String trackActionDownloading(String name) {
    return 'Atsisiunčiama $name...';
  }

  @override
  String get trackActionDeletedFile => 'Ištrintas atsisiųstas failas';

  @override
  String get trackActionDeleteFileFailed =>
      'Nepavyko ištrinti atsisiųsto failo';

  @override
  String get shuffleBy => 'Maišyti pagal';

  @override
  String get shuffleLibrary => 'Biblioteka';

  @override
  String get shuffleGenre => 'Žanras';

  @override
  String get posterDisplayTitle => 'Rodymas';

  @override
  String get posterImageType => 'Paveikslėlio tipas';

  @override
  String get imageTypePoster => 'Plakatas';

  @override
  String get imageTypeThumbnail => 'Miniatiūra';

  @override
  String get imageTypeBanner => 'Reklamjuostė';

  @override
  String get playlistAddFailed => 'Nepavyko pridėti prie grojaraščio';

  @override
  String get playlistCreateFailed => 'Nepavyko sukurti grojaraščio';

  @override
  String get playlistNew => 'Naujas grojaraštis';

  @override
  String get playlistCreate => 'Sukurti';

  @override
  String get playlistCreateNew => 'Sukurti naują grojaraštį';

  @override
  String get playlistNoneFound => 'Nerasta jokių grojaraščių';

  @override
  String get addToPlaylist => 'Pridėti į grojaraštį';

  @override
  String get removeFromPlaylist => 'Pašalinti iš grojaraščio';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Pašalinti $item iš $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Nepavyko pašalinti iš grojaraščio';

  @override
  String get lyricsNotAvailable => 'Dainų žodžių nėra';

  @override
  String get upNext => 'Kitas';

  @override
  String get playNext => 'Leisti kitą';

  @override
  String get stillWatchingContent =>
      'Atkūrimas buvo pristabdytas. Ar vis dar žiūrite?';

  @override
  String get stillWatchingStop => 'Stabdyti';

  @override
  String get stillWatchingContinue => 'Toliau';

  @override
  String skipSegment(String segment) {
    return 'Praleisti $segment';
  }

  @override
  String get liveTv => 'Tiesioginė TV';

  @override
  String get continueWatchingAndNextUp => 'Žiūrėti toliau ir „Kitas“';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Atsisiunčiama $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Atsisiunčiama $fileName';
  }

  @override
  String get nextEpisode => 'Kitas Epizodas';

  @override
  String get moreFromThisSeason => 'Daugiau iš šio sezono';

  @override
  String get playerTooltipPlaybackSpeed => 'Atkūrimo greitis';

  @override
  String get playerTooltipCastControls => 'Cast valdikliai';

  @override
  String get playerTooltipPlaybackQuality => 'Bitų sparta';

  @override
  String get playerTooltipEnterFullscreen => 'Rodyti per visą ekraną';

  @override
  String get playerTooltipExitFullscreen => 'Išeiti iš viso ekrano režimo';

  @override
  String get playerTooltipFloatOnTop => 'Plūduriuoti ant viršaus';

  @override
  String get playerTooltipExitFloatOnTop => 'Išjungti plūdę viršuje';

  @override
  String get playerTooltipPictureInPicture => 'Vaizdas vaizde';

  @override
  String get playerTooltipExitPictureInPicture =>
      'Išeiti iš vaizdo vaizde režimo';

  @override
  String get playerPlayingInPictureInPicture =>
      'Atkuriama vaizdo vaizde režime';

  @override
  String get playerTooltipLockLandscape => 'Užrakinti kraštovaizdį';

  @override
  String get playerTooltipUnlockOrientation => 'Leisti suktis';

  @override
  String get playerTooltipPrevious => 'Ankstesnis';

  @override
  String get playerTooltipSeekBack => 'Prasukti atgal';

  @override
  String get playerTooltipSeekForward => 'Prasukti pirmyn';

  @override
  String get playerTooltipMinimize => 'Sumažinti leistuvą';

  @override
  String get miniPlayerOpenPlayer => 'Atidaryti leistuvą';

  @override
  String get contextMenuMarkWatched => 'Pažymėti kaip žiūrėtą';

  @override
  String get contextMenuMarkUnwatched => 'Pažymėti kaip nežiūrėtą';

  @override
  String get contextMenuAddToFavorites => 'Pridėti prie mėgstamų';

  @override
  String get contextMenuRemoveFromFavorites => 'Pašalinti iš mėgstamų';

  @override
  String get contextMenuGoToSeason => 'Eiti į sezoną';

  @override
  String get contextMenuGoToSeries => 'Eiti į serialą';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Slėpti iš „Žiūrėti toliau“';

  @override
  String get contextMenuHideFromNextUp => 'Slėpti iš „Kitas“';

  @override
  String get contextMenuAddToCollection => 'Pridėti į kolekciją';

  @override
  String get contextMenuRemoveFromCollection => 'Pašalinti iš kolekcijos';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Pašalinti „$item“ iš kolekcijos „$collection“? Elementas liks jūsų bibliotekoje.';
  }

  @override
  String get removeFromCollectionFailed => 'Nepavyko pašalinti iš kolekcijos';

  @override
  String get settingsAdministrationSubtitle =>
      'Atidaryti serverio administravimo skydelį';

  @override
  String get settingsDynamicContent => 'Dinaminis turinys';

  @override
  String get settingsDynamicContentSubtitle =>
      'Medijos juosta ir vaizdiniai sluoksniai';

  @override
  String get settingsAboutSubtitle =>
      'Programos versija, teisinė informacija ir kreditai';

  @override
  String get settingsSortServersBy => 'Rikiuoti serverius pagal';

  @override
  String get settingsLastUsed => 'Paskutinį kartą naudotas';

  @override
  String get settingsAlphabetical => 'Pagal abėcėlę';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Leisti savarankiškai pasirašytus sertifikatus';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Pasitikėti serveriais, naudojančiais savarankiškai pasirašytus arba privačios CA TLS sertifikatus. Įjunkite tik savo valdomiems serveriams. Tai išjungia sertifikatų tikrinimą visiems ryšiams.';

  @override
  String get untrustedServerCertificate =>
      'Šio serverio sertifikatas nėra patikimas. Jei tai jūsų serveris ir jame naudojamas savarankiškai pasirašytas arba privatus sertifikatas, galite jį leisti čia.';

  @override
  String get clientCertTitle => 'Kliento sertifikatas';

  @override
  String clientCertHost(String host) {
    return 'Sertifikatas serveriui $host';
  }

  @override
  String get clientCertChooseFile => 'Pasirinkti failą';

  @override
  String get clientCertPassword => 'Sertifikato slaptažodis';

  @override
  String get clientCertStartUpload => 'Siųsti iš telefono';

  @override
  String get clientCertUploadHint =>
      'Nuskaitykite šį kodą telefonu arba atidarykite adresą jo naršyklėje, tada pasirinkite failą ir įveskite jo slaptažodį.';

  @override
  String get clientCertStopUpload => 'Nebelaukti';

  @override
  String get clientCertNoFileData =>
      'Nepavyko perskaityti failo. Bandykite dar kartą.';

  @override
  String get clientCertPickFailed => 'Nepavyko atidaryti failų parinkiklio.';

  @override
  String get clientCertUploadFailed =>
      'Nepavyko paleisti įkėlimo puslapio. Bandykite dar kartą.';

  @override
  String get clientCertNoSecureStorage =>
      'Šiame įrenginyje nėra saugios saugyklos, todėl sertifikato išsaugoti nepavyksta. Linux sistemoje įdiekite libsecret ir bandykite dar kartą.';

  @override
  String get clientCertDecodeFailed =>
      'Nepavyko perskaityti šio failo kaip sertifikato. Įsitikinkite, kad tai .p12 arba .pfx failas.';

  @override
  String get clientCertWrongPassword =>
      'Šis slaptažodis neatrakina sertifikato.';

  @override
  String get clientCertRequired =>
      'Šiam serveriui reikalingas kliento sertifikatas (mTLS). Norėdami tęsti, pridėkite sertifikatą šiam serveriui (hostui).';

  @override
  String clientCertExpired(String date) {
    return 'Šio serverio sertifikato galiojimas baigėsi $date. Norėdami tęsti, pakeiskite jį.';
  }

  @override
  String get clientCertAddButton => 'Pridėti kliento sertifikatą';

  @override
  String get settingsClientCertificates => 'Kliento sertifikatai';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Sertifikatai, kuriuos ši programėlė pateikia serveriams, reikalaujantiems sertifikato (mTLS)';

  @override
  String get clientCertSubject => 'Subjektas';

  @override
  String clientCertExpires(String date) {
    return 'Galioja iki $date';
  }

  @override
  String get clientCertReplace => 'Pakeisti';

  @override
  String get clientCertAdd => 'Pridėti sertifikatą';

  @override
  String get clientCertAddHostPrompt => 'Kuriam serveriui reikia sertifikato?';

  @override
  String get itemBlockedByParentalControls => 'Tai nepasiekiama';

  @override
  String get blockedRatingsCeilingHint =>
      'Užblokavus amžiaus kategoriją, užblokuojama ir viskas, kas už ją griežtesnė.';

  @override
  String get blockedRatingsUnrankedSection => 'Blokuoja tik save';

  @override
  String get settingsHomePage => 'Pagrindinis puslapis';

  @override
  String get settingsTwentyFourHourClock => '24 valandų formatas';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Naudoti 24 valandų laiko formatą visur, kur rodomas laikrodis';

  @override
  String get settingsDateFormat => 'Datos formatas';

  @override
  String get settingsDateFormatDescription =>
      'Pasirinkite kalendoriaus ir išleidimo datų formatą: mėnuo–diena, diena–mėnuo arba numatytasis pagal lokalę';

  @override
  String get dateFormatSystem => 'Numatytoji lokalė';

  @override
  String get dateFormatMonthDay => 'Mėnuo / Diena (Lapkr. 10)';

  @override
  String get dateFormatDayMonth => 'Diena / Mėnuo (10 lapkr.)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Rodyti „Nustebink mane“ mygtuką navigacijos juostoje';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Rodyti žanrų mygtuką navigacijos juostoje';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Rodyti mėgstamų mygtuką navigacijos juostoje';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Rodyti tiesioginės TV mygtuką navigacijos juostoje, kai serveryje yra tiesioginės TV biblioteka';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Rodyti bibliotekų mygtuką navigacijos juostoje';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Rodyti Seerr mygtuką navigacijos juostoje';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Visada rodyti tekstinius pavadinimus viršutinėje navigacijos juostoje';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Perjungti pagrindinio puslapio matomumą pagal biblioteką. Iš naujo paleiskite „Moonfin“, kad pakeitimai įsigaliotų.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Medijos juosta ir vietinės peržiūros';

  @override
  String get settingsVisualOverlays => 'Vaizdiniai sluoksniai';

  @override
  String get settingsSeasonalSurprise => 'Sezoninė staigmena';

  @override
  String get useNativeEmulator => 'Vidinė emuliacija';

  @override
  String get useNativeEmulatorSubtitle =>
      'Žaidimus leisti vietiniais branduoliais vietoj EmulatorJS žiniatinklio leistuvo';

  @override
  String get emulatorCores => 'Emuliatoriaus branduoliai';

  @override
  String get emulatorCoresSubtitle =>
      'Atsisiųskite sistemas, kad žaidimai būtų leidžiami programoje';

  @override
  String get emulatorCoresDescription =>
      'Pasirinkite, kurias sistemas įdiegti. Branduolius teikia libretro projektas, ir jie leidžia žaidimams veikti vietoje, o ne naršyklės rodinyje.';

  @override
  String get emulatorCoreDownloading => 'Atsisiunčiama';

  @override
  String get emulatorCoreUnavailable => 'Nepasiekiama šiame įrenginyje';

  @override
  String get emulatorCoreDownloadFailed =>
      'Nepavyko atsisiųsti branduolio. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Atkurti numatytuosius $system nustatymus';
  }

  @override
  String get emulatorCoreSettingsReset => 'Atkurti numatytieji nustatymai.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Nepavyko atkurti nustatymų. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get downloadedGames => 'Atsisiųsti žaidimai';

  @override
  String get downloadedGamesSubtitle =>
      'Atlaisvinti vietą, kurią užima žaidimų failai';

  @override
  String get downloadedGamesDescription =>
      'Žaidimai nukopijuojami į šį įrenginį prieš paleidžiant. Pašalinkite baigtus žaidimus, kad atlaisvintumėte vietos. Išsaugojimai laikomi serveryje ir neištrinami.';

  @override
  String get downloadedGamesEmpty =>
      'Į šį įrenginį dar neatsisiųsta jokių žaidimų.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count žaidimų, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Pašalinti viską';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Pašalinti „$title“ iš šio įrenginio? Kitą kartą jį paleidus, jis bus atsisiųstas iš naujo.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Pašalinti visus atsisiųstus žaidimus iš šio įrenginio? Kitą kartą juos paleidus, jie bus atsisiųsti iš naujo.';

  @override
  String get settingsHigh => 'Aukštas';

  @override
  String get settingsLow => 'Žemas';

  @override
  String get settingsCustomPath => 'Pasirinktinis kelias';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Įveskite atsisiuntimo aplanko kelią';

  @override
  String get settingsConcurrentDownloads =>
      'Vienu metu vykstantys atsisiuntimai';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Didžiausias vienu metu atsisiunčiamų elementų skaičius.';

  @override
  String get settingsAppInfo => 'PROGRAMĖLĖS INFORMACIJA';

  @override
  String get settingsReportAnIssue => 'Pranešti apie problemą';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Atidaryti klaidų sekiklį GitHub platformoje';

  @override
  String get settingsJoinDiscord => 'Prisijunkite prie Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Kalbėkitės su bendruomene';

  @override
  String get settingsJoinTheDiscord => 'Prisijunkite prie Discord';

  @override
  String get settingsSupportMoonfin => 'Palaikykite Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Pavaišinkite kūrėją kava';

  @override
  String get settingsLegal => 'TEISINĖ';

  @override
  String get settingsLicenses => 'Licencijos';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Atvirojo kodo licencijos pranešimai';

  @override
  String get settingsPrivacyPolicy => 'Privatumo politika';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Kaip Moonfin tvarko jūsų duomenis';

  @override
  String get settingsCheckForUpdates => 'Patikrinti, ar nėra atnaujinimų';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Patikrinti naujausią Moonfin leidimą';

  @override
  String get settingsBoth => 'Abu';

  @override
  String get settingsShuffleContentTypeFilter => 'Maišomo turinio tipo filtras';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Garso takelių, apdorojimo ir tiesioginio perdavimo parinktys';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatinis atkūrimas ir eiliškumas';

  @override
  String get settingsSyncplaySubtitle =>
      'Žiūrėkite su draugais šiame serveryje, visi vienu metu';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Praleisti įžangas ir pabaigos titrus?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment segmentai';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Medijos segmento atgalinis skaičiavimas';

  @override
  String get settingsProgressBar => 'Eigos juosta';

  @override
  String get settingsTimer => 'Laikmatis';

  @override
  String get settingsNone => 'Nėra';

  @override
  String get settingsSkipButtonAutoHide =>
      'Automatiškai slėpti praleidimo mygtuką';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatiškai paslėpti įžangos ir pabaigos titrų praleidimo mygtuką po kelių sekundžių.';

  @override
  String get settingsPromptUser => 'Klausti naudotojo';

  @override
  String get settingsSkip => 'Praleisti';

  @override
  String get settingsDoNothing => 'Nieko nedaryti';

  @override
  String get settingsMaxBitrateDescription =>
      'Apribokite srautinio perdavimo pralaidumą. Turinys, viršijantis šį slenkstį, bus perkoduotas, kad tilptų.';

  @override
  String get settingsMaxResolutionDescription =>
      'Apribokite didžiausią raišką, kurios prašys leistuvas. Didesnės raiškos turinys bus perkoduotas į mažesnę raišką.';

  @override
  String get settingsPlayerZoomDescription =>
      'Kaip vaizdo įrašas pritaikomas ekranui. „Užpildyti ekraną“ padidina vaizdą, kol jis užpildo visą ekraną, ir nukerpa kraštus. Juodų juostų neaptinka.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Atkūrimo variklis (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Pasirinkite numatytąjį atkūrimo variklį Android TV įrenginiuose. Pakeitimai bus pritaikyti kitos atkūrimo sesijos metu.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (rekomenduojama)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (senasis)';

  @override
  String get settingsRedetectDisplay => 'Aptikti ekraną iš naujo';

  @override
  String get settingsRedetectDisplayDescription =>
      'Dar kartą patikrinti, kokius HDR formatus palaiko televizorius. Naudokite šią parinktį, jei Dolby Vision arba HDR10 turinys perkoduojamas, kai televizorius ar imtuvas įjungiamas vėliau.';

  @override
  String get settingsDisplayIsSdr => 'Mano televizorius nepalaiko HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Nebepranešti, kad šis ekranas palaiko HDR. Naudokite tik tada, jei aptikimas vis nurodo HDR, kurio jūsų televizorius iš tikrųjų negali rodyti.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Ekranas aptiktas iš naujo: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'HDR formatų neaptikta';

  @override
  String get settingsDisplayMarkedSdr => 'Ekranas išsaugotas kaip SDR';

  @override
  String get settingsDolbyVisionFallback =>
      '„Dolby Vision“ atsarginis variantas';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision pavadinimų elgsena įrenginiuose be Dolby Vision dekodavimo.';

  @override
  String get settingsAskEachTime => 'Klauskite kiekvieną kartą';

  @override
  String get settingsPreferHdr10Fallback =>
      'Pirmenybę teikite atsarginiam HDR10';

  @override
  String get settingsPreferServerTranscode =>
      'Pirmenybė teikiama serverio perkodavimui';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      '„Dolby Vision Profile 7“ tiesioginis paleidimas';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Valdo, ar „Dolby Vision“ profilio 7 patobulinimo sluoksnio srautai turi nukreipti grojimą.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automatinis';

  @override
  String get settingsEnabledOnThisDevice => 'Įjungta';

  @override
  String get settingsDisabledPreferTranscode => 'Išjungta';

  @override
  String get settingsResumeRewindDescription =>
      'Kai atkūrimas tęsiamas (iš „Žiūrėti toliau“ arba medijos elemento puslapio), kiek sekundžių turėtų būti atsukta atgal?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Kai atkūrimas tęsiamas po pauzės mygtuko paspaudimo, kiek sekundžių turėtų būti atsukta atgal?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Kiek sekundžių peršokti atgal paspaudus „Atsukti atgal“ mygtuką.';

  @override
  String get settingsOneSecond => '1 sekundė';

  @override
  String get settingsThreeSeconds => '3 sekundės';

  @override
  String get settingsFortyFiveSeconds => '45 sekundės';

  @override
  String get settingsSixtySeconds => '60 sekundžių';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Kiek sekundžių peršokti pirmyn paspaudus „Prasukti pirmyn“ mygtuką.';

  @override
  String get settingsHideControlsAfter => 'Slėpti valdiklius po';

  @override
  String get settingsHideControlsAfterDescription =>
      'Kiek laiko leistuvo valdikliai lieka ekrane po paskutinio mygtuko paspaudimo, palietimo ar pelės judesio.';

  @override
  String get settingsHdrControlsDimming => 'Pritemdyti valdiklius HDR režime';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Šalia HDR vaizdo įrašų balta atrodo daug ryškesnė, todėl atkūrimo metu leistuvo valdikliai pritemdomi šiuo dydžiu.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitų srautas AC3 į išorinį dekoderį';

  @override
  String get settingsCinemaMode => 'Kino režimas';

  @override
  String get settingsCinemaModeSubtitle =>
      'Prieš pagrindinį turinį paleisti anonsus/reklaminius įrašus';

  @override
  String get settingsCinemaModeEpisodes => 'Kino teatro režimas epizodams';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Taip pat leisti įžangas prieš TV epizodus';

  @override
  String get settingsNextUpDisplayDescription =>
      'Išplėstinis rodo pilną kortelę su epizodo iliustracija ir aprašymu. Minimalus rodo kompaktišką atgalinio skaičiavimo kortelę. Išjungta visiškai paslepia raginimą.';

  @override
  String get settingsShort => 'Trumpas';

  @override
  String get settingsLong => 'Ilgas';

  @override
  String get settingsVeryLong => 'Labai Ilgas';

  @override
  String get settingsVideoStartDelay => 'Vaizdo įrašo pradžios delsa';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Tiesioginės TV atkūrimas be perkodavimo';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Įjungti betarpišką atkūrimą tiesioginei TV';

  @override
  String get settingsOpenGroups => 'Atidaryti bendrą žiūrėjimą';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Pradėkite naują arba prisijunkite prie jau vykstančio';

  @override
  String get settingsSyncplayEnabled => 'Bendri žiūrėjimai';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Žiūrėkite su draugais šiame serveryje, visi vienu metu';

  @override
  String get settingsSyncplayButton => 'Rodyti „Bendri žiūrėjimai“ mygtuką';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Rodyti bendro žiūrėjimo mygtuką navigacijos juostoje';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Išplėstinis koregavimas';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Vėlinimai ir papildomas poslinkis';

  @override
  String get settingsSyncplaySyncCorrection => 'Sinchronizavimo korekcija';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Laikykite šį įrenginį sinchronizuotą su kambariu';

  @override
  String get settingsSyncplaySpeedToSync => 'Sinchronizavimo greitis';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Leiskite šiek tiek greičiau arba lėčiau, kad pasivytumėte';

  @override
  String get settingsSyncplaySkipToSync => 'Peršokti, kad sutaptų';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Peršokti į priekį, kai atsilikimas per didelis';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Minimalus greičio delsimas';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Maksimalaus greičio delsa';

  @override
  String get settingsSyncplaySpeedDuration => 'Greičio trukmė';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimali praleidimo delsa';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Papildomas poslinkis';

  @override
  String get onNow => 'Dabar';

  @override
  String get collections => 'Kolekcijos';

  @override
  String get lastPlayed => 'Paskutinį kartą leista';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Neseniai pridėta: $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Neseniai išleista: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Automatiškai paleisti kitą epizodą';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Automatiškai paleisti kitą epizodą, kai jis pasiekiamas.';

  @override
  String get skipSilenceTitle => 'Praleisti tylą';

  @override
  String get skipSilenceSubtitle =>
      'Automatiškai praleiskite tylius garso segmentus, kai juos palaiko srautas.';

  @override
  String get allowExternalAudioEffectsTitle => 'Leisti išorinius garso efektus';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Leisti ekvalaizerio ir efektų programoms (pvz., Wavelet) prisijungti prie Media3 atkūrimo sesijų.';

  @override
  String get disableTunnelingTitle => 'Išjungti tuneliavimą';

  @override
  String get disableTunnelingSubtitle =>
      'Priverstinai naudoti atkūrimą be tuneliavimo. Naudinga įrenginiuose, kuriuose dėl tuneliavimo atsiranda garso ir vaizdo neatitikimų.';

  @override
  String get enableTunnelingTitle => 'Įjungti tuneliavimą';

  @override
  String get enableTunnelingSubtitle =>
      'Pažengusiems. Nukreipia garsą ir vaizdą per susietą aparatinį kelią. Pagal numatytuosius nustatymus išjungta, nes kai kuriuose įrenginiuose sukelia garso ir vaizdo trikdžius.';

  @override
  String get mapDolbyVisionP7Title =>
      'Visada leisti Dolby Vision 7 profilį kaip HDR10';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Praleisti 8 profilio konvertavimą ir iš Dolby Vision 7 profilio srautų pašalinti duomenis, paliekant su HDR10 suderinamą HEVC. Naudokite tai, jei konvertuoti srautai atrodo neteisingai.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Leisti Dolby Vision su HDR10+ kaip HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Pašalinti Dolby Vision sluoksnį iš vaizdo įrašų, kurie taip pat turi HDR10+. Įjunkite šią parinktį, jei tokie vaizdo įrašai leidžiami su garsu, bet juodu ekranu.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Naudoti įterptuosius subtitrų stilius';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Taikykite spalvas, šriftus ir padėtį, įterptą į subtitrų takelį. Išjunkite, kad galėtumėte naudoti antraščių stiliaus nuostatas.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Naudoti įterptuosius subtitrų šriftų dydžius';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Taikykite šrifto dydžio užuominas, įterptas į subtitrų takelį. Neleiskite naudoti subtitrų dydžio pagal savo stiliaus nuostatas.';

  @override
  String get showMediaDetailsOnLibraryPage =>
      'Rodyti medijos išsamią informaciją';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Rodyti pasirinkto elemento išsamią informaciją bibliotekos puslapių viršuje.';

  @override
  String get libraryCardTitles => 'Pavadinimai po plakatais';

  @override
  String get libraryCardTitlesDescription =>
      'Bibliotekų tinkleliuose rodyti kiekvieno elemento pavadinimą ir išsamią informaciją po jo iliustracijos.';

  @override
  String get useDetailedSubHeadings => 'Naudoti išsamias paantraštes';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Bibliotekos puslapiuose rodyti išsamią arba minimalią eilutę.';

  @override
  String get savedThemesDeleteDialogTitle => 'Ištrinti išsaugotą temą?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Pašalinti „$themeName“ iš šio įrenginio talpyklos?';
  }

  @override
  String get themeStore => 'Temų parduotuvė';

  @override
  String get themeStoreSubtitle =>
      'Naršykite ir išsaugokite bendruomenės temas';

  @override
  String get themeStoreDescription =>
      'Išsaugokite temą, kad galėtumėte ją naudoti kaip ir kitas išsaugotas temas.';

  @override
  String get themeStoreEmpty => 'Šiuo metu temų nėra.';

  @override
  String get themeStoreLoadFailed =>
      'Nepavyko įkelti temų parduotuvės. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get themeStoreSave => 'Išsaugoti';

  @override
  String get themeStoreSaveAndApply => 'Išsaugoti ir taikyti';

  @override
  String get themeStoreSaved => 'Išsaugota';

  @override
  String get themeStoreInvalidMessage => 'Šios temos įkelti nepavyko.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Nepavyko atsisiųsti šios temos. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Išsaugota „$themeName“.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Ištrinta „$themeName“ iš šio įrenginio.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Nepavyko ištrinti „$themeName“.';
  }

  @override
  String get savedThemesTitle => 'Išsaugotos temos';

  @override
  String get savedThemesEmpty => 'Šiam serveriui išsaugotų temų nerasta.';

  @override
  String get savedThemesListDescription =>
      'Temos iš jūsų serverio ir tos, kurias išsaugojote iš temų parduotuvės. Čia galima ištrinti tik temų parduotuvės temas.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Šiuo metu aktyvi';
  }

  @override
  String get savedThemesDeleteTooltip => 'Ištrinti išsaugotą temą';

  @override
  String get savedThemesManageSubtitle =>
      'Tvarkykite atsisiųstų papildinių temas šiame įrenginyje';

  @override
  String get themePreview => 'Peržiūra';

  @override
  String get themePreviewKeep => 'Laikyti';

  @override
  String get themePreviewRevert => 'Grąžinti';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'Tema „$themeName“ turi savo išdėstymą';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Taikyti jos išdėstymą ir šiame įrenginyje? Bus pakeista: $settings.';
  }

  @override
  String get themeLayoutUse => 'Naudoti jos išdėstymą';

  @override
  String get themeLayoutKeepMine => 'Palikti mano';

  @override
  String get themeLayoutRestore => 'Atkurti ankstesnį išdėstymą';

  @override
  String get themeLayoutScreens => 'Išsamios informacijos puslapio išdėstymas';

  @override
  String get themeLayoutMediaBar => 'Medijos juostos išdėstymas';

  @override
  String get themeScreenLayouts => 'Naudoti temos išdėstymą';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName išdėsto medijos juostą savaip, vietoj aukščiau pasirinkto režimo';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'Tema „$themeName“ išdėsto šį puslapį savaip, vietoj aukščiau nurodyto stiliaus';
  }

  @override
  String get themeEditor => 'Temos redaktorius';

  @override
  String get themeEditorSubtitle =>
      'Naršyklėje atidarykite Moonfin temų rengyklę';

  @override
  String get homeScreen => 'Pagrindinis ekranas';

  @override
  String get bottomBar => 'Apatinė juosta';

  @override
  String get homeRowsStyleClassic => 'Classic';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'Pagrindinio ekrano eilutės';

  @override
  String get rowsType => 'Eilučių tipas';

  @override
  String get rowsTypeDescription =>
      'Classic išlaiko kiekvienos eilutės paveikslėlio tipą ir informacijos sluoksnį. Modern naudoja eilutes, kuriose portretiniai paveikslėliai keičiami fonu. Carousel prideda išsamios informacijos skydelį po kiekviena eilute.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Modern kortelės eilutėje „Mano medija“';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Rodyti tinkinamus plakatus, kurie pasirinkus išsiplečia. Išjunkite, kad visada būtų rodoma horizontali miniatiūra.';

  @override
  String get homeRowsAllRows => 'Visos eilutės';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Tai naudoja eilutės, kurioms nustatyta „Pagal visas eilutes“';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Kortelės paveikslėlis eilutėms, kurioms nustatyta „Pagal visas eilutes“';

  @override
  String get homeRowTypeCarouselDescription =>
      'Išsamios informacijos skydelis po eilute';

  @override
  String get homeRowTypeModernDescription =>
      'Trumpa informacijos eilutė po kortele';

  @override
  String get homeRowTypeClassicDescription =>
      'Pasirinkite paveikslėlio tipą, išsamią informaciją pagrindinio ekrano viršuje';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Kortelės išlaiko savo formą, be išsamios informacijos';

  @override
  String get homeRowFollowAllRows => 'Atkartoti visas eilutes';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Dabar: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Atkartoti visas eilutes ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Išsami informacija įjungta';

  @override
  String get homeRowDetailsOff => 'Išsami informacija išjungta';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Rodyti pasirinkto elemento išsamią informaciją skydelyje po eilute';

  @override
  String get homeRowDetailsModernDescription =>
      'Rodyti pasirinkto elemento įvertinimus ir aprašymą po kortele';

  @override
  String get homeRowDetailsClassicDescription =>
      'Rodyti pasirinkto elemento išsamią informaciją pagrindinio ekrano viršuje';

  @override
  String get homeRowImageTypeDescription =>
      'Šios eilutės kortelės paveikslėlis';

  @override
  String get homeRowOptions => 'Parinktys';

  @override
  String get homeRowShowOnHome => 'Rodyti pagrindiniame ekrane';

  @override
  String get homeRowMusicNote =>
      'Muzikos eilutės išlaiko kvadratinius viršelius ir niekada nerodo išsamios informacijos, todėl nustatymai Carousel, „Paveikslėlio tipas“ ir „Išsami informacija“ čia nesiūlomi.';

  @override
  String get homeRowMyMediaNote =>
      '„Mano medija“ išlaiko bibliotekos plyteles ir niekada nerodo išsamios informacijos, todėl nustatymai Carousel, „Paveikslėlio tipas“ ir „Išsami informacija“ čia nesiūlomi.';

  @override
  String get homeRowMergedNextUpNote =>
      'Sujungta su „Žiūrėti toliau“ – tai nulemia šios eilutės išvaizdą.';

  @override
  String get sortOrder => 'Rikiavimo tvarka';

  @override
  String get ascending => 'Didėjančia tvarka';

  @override
  String get descending => 'Mažėjančia tvarka';

  @override
  String get displayFavoritesRows => 'Rodyti „Mėgstami“ eilutes';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Rodyti mėgstamus filmus, serialus ir kitas mėgstamas eilutes pagrindinio ekrano skiltyse.';

  @override
  String get favoritesRowSorting => 'Eilutės „Mėgstami“ rikiavimas';

  @override
  String get favoritesRowSortingDescription =>
      'Rikiuoti mėgstamų eilutes pagal pridėjimo datą, išleidimo datą, abėcėlę ir kt.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Rikiuokite mėgstamų eilutes didėjimo arba mažėjimo tvarka.';

  @override
  String get displayCollectionsRows => 'Rodyti „Kolekcijos“ eilutes';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Rodyti kolekcijų eilutes pagrindinio ekrano skiltyse.';

  @override
  String get collectionsRowSorting => 'Kolekcijų eilutės rikiavimas';

  @override
  String get collectionsRowSortingDescription =>
      'Rikiuoti kolekcijų eilutes pagal pridėjimo datą, išleidimo datą, abėcėlę ir kt.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Rikiuoti „Kolekcijos“ eilutes didėjimo arba mažėjimo tvarka.';

  @override
  String get collectionsRowShowEpisodes => 'Rodyti atskirus epizodus';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Išskleisti TV serialus, kad kiekvienas epizodas būtų rodomas atskirai.';

  @override
  String get displayGenresRows => 'Rodyti „Žanrai“ eilutes';

  @override
  String get displayGenresRowsSubtitle =>
      'Rodyti žanrų eilutes pagrindinio ekrano skiltyse.';

  @override
  String get genresRowSorting => 'Žanrų eilutės rikiavimas';

  @override
  String get genresRowSortingDescription =>
      'Rikiuoti žanrų eilutes pagal pridėjimo datą, išleidimo datą, abėcėlę ir kt.';

  @override
  String get genresRowSortOrderDescription =>
      'Rikiuoti žanrų eilutes didėjimo arba mažėjimo tvarka.';

  @override
  String get genresRowItems => 'Žanrai Eilutės elementai';

  @override
  String get genresRowItemsDescription =>
      'Rodyti „Filmai“, „Serialai“, arba abu „Žanrai“ eilutėse.';

  @override
  String get displayStudiosRows => 'Rodyti „Studija“ eilutę';

  @override
  String get displayStudiosRowsSubtitle =>
      'Rodyti studijų eilutę pagrindinio ekrano skiltyse.';

  @override
  String get sinceYouWatched => 'Pagal tai, ką žiūrėjote';

  @override
  String get sinceYouWatchedRowTitle => 'Pagal tai, ką žiūrėjote';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Pagal tai, ką žiūrėjote „$title“';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Eilutė „Pagal tai, ką žiūrėjote“ $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Rodyti „Pagal tai, ką žiūrėjote“ eilutes';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Rodyti ir tinkinti eilutes „Pagal tai, ką žiūrėjote“ pagrindinio ekrano skiltyse.';

  @override
  String get sinceYouWatchedSource => 'Rekomendacijų šaltinis';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Pasirinkite rekomendacijų šaltinį (Moonfin rekomenduoja – pasirinktinis vietinis algoritmas, Serverio rekomendacijos iš jūsų medijos serverio arba TMDb panašumo rodikliai). Pastaba: internetinėms rekomendacijoms reikalinga Seerr integracija.';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin rekomenduoja';

  @override
  String get sinceYouWatchedSourceServer => 'Serveris rekomenduoja';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb panašumas';

  @override
  String get sinceYouWatchedSourceType => 'Šaltino tipas';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Pasirinkite rekomenduojamų elementų tipą';

  @override
  String get sinceYouWatchedSourceItem => 'Šaltinio elementas';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Pasirinkite šaltinio elementą, pagal kurį bus teikiamos rekomendacijos';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Neseniai žiūrėtas';

  @override
  String get sinceYouWatchedNumRows => 'Pridedamų eilučių skaičius';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Pasirinkite, kiek eilučių „Pagal tai, ką žiūrėjote“ rodyti (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Įtraukti anksčiau peržiūrėtus';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Įtraukti peržiūrėtus elementus į rekomendacijas';

  @override
  String get studiosRowSorting => 'Studijų eilutės rikiavimas';

  @override
  String get studiosRowSortingDescription =>
      'Studijų eilutė pagal pavadinimą, neseniai pridėta ir kt.';

  @override
  String get studiosRowSortOrderDescription =>
      'Pasirinkite didėjantį arba mažėjantį rikiavimą.';

  @override
  String get selectStudiosToInclude => 'Pasirinkite įtrauktinas studijas';

  @override
  String get selectStudiosToIncludeDescription =>
      'Pasirinkite, kurios studijos turi būti rodomos pagrindinio ekrano eilutėje.';

  @override
  String get selectAllStudios => 'Pasirinkti viską';

  @override
  String get deselectAllStudios => 'Atžymėti viską';

  @override
  String get tvStudiosFilter => 'TV studijos';

  @override
  String get movieStudiosFilter => 'Filmų studijos';

  @override
  String get selectedStudiosFilter => 'Pasirinktos studijos';

  @override
  String get unselectedStudiosFilter => 'Nepasirinktos studijos';

  @override
  String get filtersHeader => 'Filtrai';

  @override
  String get showHeader => 'Rodyti';

  @override
  String get displayPlaylistsRows => 'Rodyti „Grojaraščiai“ eilutes';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Rodyti grojaraščių eilutes pagrindinio ekrano skiltyse.';

  @override
  String get playlistsRowSorting => 'Grojaraščio eilutės rikiavimas';

  @override
  String get playlistsRowSortingDescription =>
      'Rikiuoti grojaraščių eilutes pagal pridėjimo datą, išleidimo datą, abėcėlę ir kt.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Rikiuoti grojaraščių eilutes didėjimo arba mažėjimo tvarka.';

  @override
  String get playlistsRowShowEpisodes => 'Rodyti atskirus epizodus';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Išskleisti serialus, kad kiekvienas epizodas būtų rodomas atskirai.';

  @override
  String get displayAudioRows => 'Rodyti „Garsas“ eilutes';

  @override
  String get displayAudioRowsSubtitle =>
      'Rodyti garso įrašų eilutes pagrindinio ekrano skiltyse.';

  @override
  String get audioRowsSorting => 'Garso eilučių rikiavimas';

  @override
  String get audioRowsSortingDescription =>
      'Rikiuoti garso įrašų eilutes pagal pridėjimo datą, išleidimo datą, abėcėlę ir kt.';

  @override
  String get audioRowsSortOrderDescription =>
      'Rikiuoti garso eilutes didėjimo arba mažėjimo tvarka.';

  @override
  String get sorting => 'Rikiavimas';

  @override
  String get imdbRowsSorting => 'IMDb eilučių rikiavimas';

  @override
  String get imdbRowsSortingDescription =>
      'Rikiuoti IMDb eilutes pagal pavadinimą, išleidimo datą, įvertinimą ir kitus kriterijus.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Rikiuoti IMDb eilutes didėjimo arba mažėjimo tvarka.';

  @override
  String get tmdbRowsSorting => 'TMDB eilučių rikiavimas';

  @override
  String get tmdbRowsSortingDescription =>
      'Rikiuoti TMDB eilutes pagal pavadinimą, išleidimo datą, įvertinimą ir kitus kriterijus.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Rikiuoti TMDB eilutes didėjimo arba mažėjimo tvarka.';

  @override
  String get seerrRowsSorting => 'Seerr eilučių rikiavimas';

  @override
  String get seerrRowsSortingDescription =>
      'Rikiuoti Seerr eilutes pagal pavadinimą, išleidimo datą, įvertinimą ir kitus kriterijus.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Rikiuoti Seerr eilutes didėjimo arba mažėjimo tvarka.';

  @override
  String get externalRowSortDefault => 'Numatytasis (sąrašo tvarka)';

  @override
  String get externalRowSortName => 'Vardas';

  @override
  String get externalRowSortReleaseDate => 'Išleidimo data';

  @override
  String get externalRowSortRating => 'Įvertinimas';

  @override
  String get externalRowSortPopularity => 'Populiarumas';

  @override
  String get externalRowSortShuffle => 'Maišyti';

  @override
  String get audioPlaylists => 'Garso grojaraščiai';

  @override
  String get appearance => 'Išvaizda';

  @override
  String get layout => 'Išdėstymas';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Klaviatūra';

  @override
  String get navButtons => 'Mygtukai';

  @override
  String get rendering => 'Atvaizdavimas';

  @override
  String get mpvConfiguration => 'MPV konfigūracija';

  @override
  String get cardSize => 'Kortelės dydis';

  @override
  String get externalPlayerApp => 'Išorinio leistuvo programėlė';

  @override
  String get externalPlayerAppDescription =>
      'Nustatykite išorinę leistuvę, kad įjungtumėte paleidimą ilgai spaudžiant';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Pradedant atkūrimą rodyti programėlių pasirinkimo langą.';

  @override
  String get loadingInstalledPlayers => 'Įkeliami įdiegti leistuvai...';

  @override
  String get connection => 'Ryšys';

  @override
  String get locallyDecodedCodecs => 'Vietoje dekoduojami kodekai';

  @override
  String get transcodeTargetCodecs => 'Perkodavimo tiksliniai kodekai';

  @override
  String get passthrough => 'Praėjimas';

  @override
  String get supportedOnThisDevice => 'Palaikomas šiame įrenginyje';

  @override
  String get notSupportedOnThisDevice => 'Nepalaikomas šiame įrenginyje';

  @override
  String get mediaPlayerBehavior => 'Medija leistuvo elgsena';

  @override
  String get playbackEnhancements => 'Atkūrimo patobulinimai';

  @override
  String get alwaysOn => 'Visada įjungta.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      '„Praleisti pabaigos titrus“ pakeisti „Kitas“ rodymu';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Rodyti „Kitas“ kortelę vietoj mygtuko „Praleisti pabaigos titrus“.';

  @override
  String get playerRouting => 'Leistuvo parinkimas';

  @override
  String get preferSoftwareDecoders =>
      'Teikti pirmenybę programiniams dekoderiams';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Prieš aparatūros dekoderius naudokite FFmpeg (garso) ir libgav1 (AV1). Išjungti, jei nutrūksta HDMI garso perdavimas.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Tiesioginis HEVC paleidimas (programinis dekodavimas)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Leisti HEVC iki 1080p iš originalaus failo, neprašant serverio jo perkoduoti. Šis Apple TV jį dekoduoja programiškai, todėl dideli 10 bitų arba didelės bitų spartos failai gali strigti.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Tiesioginis 4K AV1 paleidimas (programinis dekodavimas)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Leisti didesnės nei 1080p raiškos AV1, įskaitant HDR10, iš originalaus failo, neprašant serverio jo perkoduoti. Šis įrenginys AV1 dekoduoja programiškai, todėl dideli 4K arba didelės bitų spartos failai gali strigti.';

  @override
  String get cadenceSlowdown => 'Sklandus 24 kadr./sek. 60 Hz televizoriuje';

  @override
  String get cadenceSlowdownSubtitle =>
      'Kai kadrų dažnio derinimas išjungtas, 24 FPS vaizdo įrašas leidžiamas 0,1 % lėčiau, kad prisitaikytų prie televizoriaus be praleistų kadrų. Nenaudojama, kai garsas tiesiogiai perduodamas į imtuvą.';

  @override
  String get upscaleLowResolutionVideo =>
      'Padidinti mažesnės nei 1080p raiškos vaizdą';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Paryškina SD ir 720p vaizdo įrašus, kad jie atitiktų jūsų ekraną. Reikia iOS, tvOS arba macOS 26; naudoja daugiau energijos. HDR ir Dolby Vision leidžiami kaip įprasta.';

  @override
  String get upscaleFullHdVideo => 'Padidinti 1080p vaizdo įrašo raišką';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Paryškina 1080p vaizdą didesnės nei 1080p raiškos ekranuose, pavyzdžiui, 4K televizoriuje. Reikia iOS, tvOS arba macOS 26; naudoja daugiau energijos. Apple TV įrenginyje Dolby Atmos per Dolby Digital Plus leidžiamas kaip įprastas erdvinis garsas.';

  @override
  String get upscaleAnimationLineArt =>
      'Didinti anime raišką linijinės grafikos algoritmu';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Naudoja pieštai animacijai skirtą raiškos didinimo algoritmą animaciniams serialams ir viskam, kas priskirta „Anime“ žanrui, iki 1080p. Reikia iOS, tvOS arba macOS 26; naudoja daugiau energijos.';

  @override
  String get hdrToneMapping => 'HDR tonų atvaizdavimas';

  @override
  String get hdrToneMappingDescription =>
      'Nustatykite pagal didžiausią ekrano ryškumą: šviesesniam HDR10 turiniui tonų atvaizdavimą atliks Moonfin, o ne ekranas. Reikia tvOS arba macOS 26. Dolby Vision ir HDR10+ leidžiami kaip įprasta. Apple TV įrenginyje Dolby Atmos per Dolby Digital Plus leidžiamas kaip įprastas erdvinis garsas.';

  @override
  String get binauralHeadphones => 'Binauralinis garsas ausinėms';

  @override
  String get binauralHeadphonesSubtitle =>
      'Atkuria 5.1 ir 7.1 garsą kaip 3D stereogarsą, todėl erdvinis garsas sklinda iš visų pusių. Naudojama tik prijungus ausines.';

  @override
  String get atmosSpeakerLayout => 'Atmos garsiakalbių išdėstymas';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Išsaugo Dolby Atmos vaizdo įrašuose, kuriuos pats dekoduoja Apple TV, pavyzdžiui, AV1. Pasirinkite savo imtuvo ar garso juostos garsiakalbių išdėstymą arba palikite išjungtą, jei jie nepalaiko Atmos.';

  @override
  String get loudnessTarget => 'Tikslinis garsumas';

  @override
  String get loudnessTargetDescription =>
      'Pakelia tylius filmus ir serialus iki tolygaus garsumo. Garsas niekada nemažinamas. Kol ši funkcija įjungta, Atmos leidžiamas kaip įprastas erdvinis garsas, o tiesioginis perdavimas išjungtas.';

  @override
  String get loudnessTargetStandard => 'Standartinis (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Garsus (-16 LUFS)';

  @override
  String get bufferAhead => 'Išankstinis įkėlimas';

  @override
  String get bufferAheadDescription =>
      'Kiek į priekį įkeliamas vaizdo įrašas jį atkuriant. Didesnė reikšmė padeda esant silpnam ryšiui, bet naudoja daugiau vietos. Tiesioginės TV ir perkoduojamų vaizdo įrašų tai neliečia.';

  @override
  String get bufferAheadWholeVideo => 'Visas vaizdo įrašas';

  @override
  String get cadenceTipTitle => 'Įjungti kadrų dažnio derinimą';

  @override
  String get cadenceTipMessage =>
      'Šio vaizdo įrašo nepavyksta sklandžiai atkurti esamu jūsų televizoriaus atnaujinimo dažniu. Apple TV įrenginyje atidarykite „Nustatymai“ > „Vaizdas ir garsas“ > „Turinio derinimas“ ir įjunkite „Kadrų dažnio derinimas“.';

  @override
  String get cadenceTipSlowdownHint =>
      'Arba Moonfin skiltyje Atkūrimas > Kokybė ir dekodavimas įjunkite „Sklandus 24 kadr./sek. 60 Hz televizoriuje“.';

  @override
  String get useExternalPlayer => 'Visada naudoti išorinį leistuvą';

  @override
  String get useExternalPlayerSubtitle =>
      'Atidaryti vaizdo įrašą jūsų pasirinktoje išorinėje programėlėje Android TV įrenginiuose.';

  @override
  String get externalPlayerLiveTvOnly => 'Tik tiesioginė TV';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Naudoti išorinį leistuvą tiesioginei TV, o visa kita atkurti vidiniame leistuve.';

  @override
  String get automaticQueuing => 'Automatinis eilių sudarymas';

  @override
  String get preferSdhSubtitles => 'Pirmenybė teikiama SDH subtitrams';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Automatinio pasirinkimo metu pirmenybę teikti SDH/CC subtitrų takeliams.';

  @override
  String get preferTextSubtitles => 'Teikti pirmenybę tekstiniams subtitrams';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Teikti pirmenybę tekstiniams subtitrams (SRT, VTT), o ne grafinio formato subtitrams (PGS, VobSub).';

  @override
  String get preferExternalSubtitles =>
      'Teikti pirmenybę išoriniams subtitrams';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Teikti pirmenybę išoriniams subtitrų failams, o ne įterptiesiems takeliams.';

  @override
  String get rewindSubtitles => 'Subtitrai trumpai atsukus';

  @override
  String get rewindSubtitlesDescription =>
      'Kai subtitrai išjungti, atsukus 30 sekundžių ar mažiau jie rodomi, kol atkūrimas pasiekia ankstesnę vietą.';

  @override
  String get quickSubtitleToggle => 'Greitas subtitrų perjungimas';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Paspauskite rodyklę aukštyn, kai valdikliai paslėpti, arba trumpai paspauskite pulto mygtuką CC, kad įjungtumėte arba išjungtumėte subtitrus. Palaikykite paspaudę CC, kad pasirinktumėte takelį.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Bakstelėkite subtitrų mygtuką, kad įjungtumėte arba išjungtumėte subtitrus. Palaikykite jį paspaudę, kad pasirinktumėte takelį.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Paspauskite C arba spustelėkite subtitrų mygtuką, kad įjungtumėte arba išjungtumėte subtitrus. Palaikykite mygtuką paspaudę, kad pasirinktumėte takelį.';

  @override
  String get quickSubtitleToggleToast => 'Pranešimas apie subtitrų perjungimą';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Rodyti trumpą pranešimą greitai perjungiant subtitrus.';

  @override
  String get playerSubtitlesOff => 'Subtitrai: Išjungti';

  @override
  String playerSubtitlesOn(String track) {
    return 'Subtitrai: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Subtitrų nėra';

  @override
  String get webDiagnostics => 'Žiniatinklio diagnostika';

  @override
  String get webDiagnosticsTitle => 'Moonfin žiniatinklio diagnostika';

  @override
  String get webDiagnosticsIntro =>
      'Naudokite šį puslapį norėdami diagnozuoti naršyklės ryšio problemas (CORS, mišraus turinio ir aptikimo nustatymus).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Aptiktas mišraus turinio gedimas';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Aptiktas CORS / išankstinio skrydžio gedimas';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin aptiko HTTPS puslapį, bandantį iškviesti HTTP serverio URL. Naršyklės blokuoja šią užklausą, kol ji pasiekia jūsų serverį.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin aptiko naršyklės lygio užklausos gedimą, kurį dažniausiai sukelia trūkstamos CORS arba išankstinio patikrinimo antraštės medijos serveryje.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Tikslinis URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Išsami informacija: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Dabartinis vykdymo kontekstas';

  @override
  String get webDiagnosticsOrigin => 'Kilmė';

  @override
  String get webDiagnosticsScheme => 'Schema';

  @override
  String get webDiagnosticsPluginMode => 'Papildinio režimas';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC nuskaitymas';

  @override
  String get webDiagnosticsForcedServerUrl => 'Priverstinis serverio URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Numatytasis serverio URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'Atradimo tarpinio serverio URL';

  @override
  String get notConfigured => 'nesukonfigūruotas';

  @override
  String get webDiagnosticsMixedContent => 'Mišrus turinys';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Šis puslapis įkeltas per HTTPS, bet vienas ar daugiau sukonfigūruotų URL yra HTTP. Naršyklės blokuoja HTTPS puslapius, kad jie negalėtų iškviesti HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Pataisymas: aptarnaukite medijos serverį arba tarpinį serverį per HTTPS arba įkelkite Moonfin per HTTP tik patikimuose vietiniuose tinkluose.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Iš dabartinių vykdymo laiko nustatymų neaptikta jokios akivaizdžios mišraus turinio konfigūracijos.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS kontrolinis sąrašas';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Leisti naršyklės kilmę Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Įtraukite Authorization, X-Emby-Authorization ir X-Emby-Token į Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Atskleisti Content-Range ir Accept-Ranges antraštes srautiniam perdavimui ir prasukimui.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Grąžinkite 204 į OPTIONS išankstinio patikrinimo užklausas.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Antraštės fragmento pavyzdys (nginx stiliaus)';

  @override
  String get note => 'Pastaba';

  @override
  String get webDiagnosticsNonWebNote =>
      'Šis diagnostikos maršrutas skirtas žiniatinklio kūrimui. Jei tai matote kitoje platformoje, šie patikrinimai gali būti netaikomi.';

  @override
  String get backToServerSelect => 'Atgal į serverio pasirinkimą';

  @override
  String get signOutAllUsers => 'Atjungti visus naudotojus';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Mikrofono leidimas visam laikui atmestas. Įjunkite jį sistemos nustatymuose.';

  @override
  String get voiceSearchPermissionRequired =>
      'Norint atlikti paiešką balsu, reikalingas mikrofono leidimas.';

  @override
  String get voiceSearchNoMatch => 'Nepagavo to. Bandykite dar kartą.';

  @override
  String get voiceSearchNoSpeechDetected => 'Kalbos neaptikta.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofono klaida.';

  @override
  String get voiceSearchNeedsInternet => 'Balso paieškai reikia interneto.';

  @override
  String get voiceSearchServiceBusy =>
      'Balso paslauga užimta. Bandykite dar kartą.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Mikrofono leidimas visam laikui atmestas.';

  @override
  String get microphonePermissionDenied => 'Mikrofono leidimas atmestas.';

  @override
  String get speechRecognitionUnavailable =>
      'Kalbos atpažinimo funkcija šiame įrenginyje nepasiekiama.';

  @override
  String get openIosRoutePicker => 'Atidaryti iOS maršruto parinkiklį';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay maršruto parinkiklis nepasiekiamas šiame įrenginyje.';

  @override
  String get videos => 'Vaizdo įrašai';

  @override
  String get programs => 'Programos';

  @override
  String get songs => 'Dainos';

  @override
  String get photoAlbums => 'Nuotraukų albumai';

  @override
  String get photos => 'Nuotraukos';

  @override
  String get people => 'Žmonės';

  @override
  String get recentlyReleasedEpisodes => 'Neseniai išleisti epizodai';

  @override
  String get watchAgain => 'Peržiūrėti iš naujo';

  @override
  String get guestAppearances => 'Svečių pasirodymai';

  @override
  String get appearancesSeerr => 'Pasirodymai (Seerr)';

  @override
  String get crewContributionsSeerr => 'Kūrybinės grupės darbai (Seerr)';

  @override
  String get personWebsite => 'Oficiali svetainė';

  @override
  String get watchWithGroup => 'Žiūrėkite su grupe';

  @override
  String get watchPartyGroupSubtitles => 'Subtitrai visiems';

  @override
  String get watchPartyOwnSubtitles => 'Kiekvieno žmogaus pasirinkimas';

  @override
  String get watchPartyLobby => 'Laukiamajame';

  @override
  String get watchPartyUpNextLabel => 'Kitas';

  @override
  String get watchPartyRoomSettings => 'Kambario nustatymai';

  @override
  String get watchPartyCodeOrLink => 'Kambario kodas arba pakvietimo nuoroda';

  @override
  String get watchPartyCopyInvite => 'Kopijuoti pakvietimo nuorodą';

  @override
  String get watchPartyInviteCopied => 'Pakvietimo nuoroda nukopijuota';

  @override
  String get watchPartyLetEveryoneVote => 'Leiskite visiems balsuoti už filmus';

  @override
  String get watchPartyVoteHelp =>
      'Pridėkite filmų, už kuriuos visi galės balsuoti, tada paleiskite pasirinktą. Serialų epizodus ir toliau pasirenkate jūs.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Balsuokite už tai, ką norite žiūrėti. Vedėjas paleidžia vieną iš jų.';

  @override
  String get watchPartySearchMovies => 'Ieškoti filmų';

  @override
  String get watchPartyNoSuggestions =>
      'Dar nėra filmų, už kuriuos būtų galima balsuoti.';

  @override
  String get watchPartySuggested => 'Pridėta prie bendro žiūrėjimo balsavimo';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count balsų',
      few: '$count balsai',
      one: '$count balsas',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Bendras žiūrėjimas';

  @override
  String get watchPartyUnavailable =>
      'Šis serveris nesiūlo „Bendras žiūrėjimas“ funkcijos.';

  @override
  String get watchPartyRoomCode => 'Kambario kodas';

  @override
  String get watchPartyStart => 'Pradėti bendrą žiūrėjimą';

  @override
  String get watchPartyPickTitle =>
      'Atidarykite pavadinimą ir pasirinkite „Žiūrėti su grupe“, kad nuspręstumėte, ką žiūrės visi.';

  @override
  String get watchPartyWaitingForHost =>
      'Laukiama, kol šeimininkas ką nors pasirinks.';

  @override
  String get watchPartyShareCode =>
      'Kiti prisijungia su šiuo kodu savo bendro žiūrėjimo ekrane.';

  @override
  String get watchPartyReconnecting => 'Jungiamasi iš naujo...';

  @override
  String get watchPartyOffline => 'neprisijungęs';

  @override
  String get watchPartyStartForEveryone => 'Pradėti visiems';

  @override
  String watchPartyResumeAt(String time) {
    return 'Tęsti nuo $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Pradėti nuo pradžių';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Ten, kur $name sustojo, anksčiausias taškas, kurį čia kas nors pasiekė.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Anksčiausias taškas, kurį čia kas nors pasiekė.';

  @override
  String get watchPartyResumeYours =>
      'Ten, kur sustojote. Visi pradės nuo tos vietos.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count asmenų dar nepradėjo.',
      few: '$count asmenys dar nepradėjo.',
      one: '$count asmuo dar nepradėjo.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Atgali į laukiamąjį';

  @override
  String get watchPartyGuestsCanPause => 'Svečiai gali paleisti ir sustabdyti';

  @override
  String get watchPartyEnd => 'Baigti visiems';

  @override
  String get watchPartyEnded => 'Bendras žiūrėjimas baigtas.';

  @override
  String get watchPartyStaged => 'Pasirinkta bendram žiūrėjimui';

  @override
  String watchPartyUpNext(String title) {
    return 'Kitas: $title';
  }

  @override
  String get watchParties => 'Bendri žiūrėjimai';

  @override
  String get watchPartyStartWith => 'Pradėti bendrą žiūrėjimą su';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Pokalbiai, reakcijos ir balsavimas. Veikia Moonbase platformoje.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin. Prisijungti gali draugai, naudojantys kitas Jellyfin programas.';

  @override
  String get watchPartyServiceNote =>
      'Galite prisijungti prie abiejų tipų kambarių. Tai lemia tik tai, nuo ko pradedate.';

  @override
  String get watchPartyDuringParty => 'Vakarėlio metu';

  @override
  String get watchPartyChatOverlay => 'Rodyti pokalbį virš vaizdo';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Naujos žinutės rodomos kelias sekundes';

  @override
  String get watchPartyAlerts => 'Bendro žiūrėjimo pranešimai';

  @override
  String get watchPartyAlertsSubtitle =>
      'Pranešti, kai kas nors šiame serveryje jį pradeda';

  @override
  String get watchPartyJoinWithCode => 'Prisijungti su kodu';

  @override
  String get watchPartyOnThisServer => 'Šiame serveryje';

  @override
  String watchPartyCountOnServer(int count) {
    return 'Serveryje: $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'Norint prisijungti, reikia prieigos prie šio elemento. Kambarys uždaromas, kai iš jo išeina paskutinis dalyvis.';

  @override
  String get watchPartyRoomsEmpty =>
      'Čia rodomi bendri žiūrėjimai, prie kurių galite prisijungti. Turite kodą? Pasirinkite „Prisijungti su kodu“.';

  @override
  String get watchPartyPasteHint =>
      'Čia galima įklijuoti ir kvietimo nuorodą. Telefone ši nuoroda tiesiai atveria vakarėlį per Moonfin.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'žiūri $count',
      few: 'žiūri $count',
      one: 'žiūri $count',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Vakarėlis: $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Valdo visi';

  @override
  String get watchPartyVotingNow => 'Balsuojama, ką žiūrėti';

  @override
  String get watchPartyNeedsMoonbase =>
      'Žiūrėjimo vakarėliams šiame serveryje reikia Moonbase';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Paprašykite serverio administratoriaus įdiegti Moonbase papildinį. Jellyfin platformoje SyncPlay veikia ir be jo.';

  @override
  String get watchPartyWrongPin => 'Šis PIN kodas netiko. Bandykite dar kartą.';

  @override
  String get watchPartyTooManyTries => 'Per daug bandymų. Palaukite minutę.';

  @override
  String get watchPartyFull => 'Vakarėlyje nebėra vietų.';

  @override
  String get watchPartyNoSuchCode => 'Nėra kambario su tokiu kodu.';

  @override
  String get watchPartyNoAccess =>
      'Neturite prieigos prie šiuo metu žiūrimo turinio.';

  @override
  String get watchPartyRemoved => 'Organizatorius pašalino jus iš vakarėlio.';

  @override
  String get watchPartyYours => 'Jūsų žiūrėjimo vakarėlis';

  @override
  String get watchPartyInviteHint =>
      'Įklijuokite ją bet kokiame pokalbyje. Ji atveria puslapį šiame serveryje su mygtuku „Atidaryti per Moonfin“.';

  @override
  String get watchPartySendInvite => 'Išsiųsti pakvietimą';

  @override
  String get watchPartyScanInvite =>
      'Nuskaitykite telefonu, kad gautumėte pakvietimo nuorodą, ir ją išsiųskite. Arba tiesiog pasidalykite kodu.';

  @override
  String get watchPartyStartsTogether =>
      'Paleidimas palaukia visų leistuvų, ne ilgiau kaip 10 sekundžių, tada skaičiuoja atgal 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Sinchronizuota';

  @override
  String get watchPartyStatusCatchingUp => 'Vejasi';

  @override
  String get watchPartyStatusBuffering => 'Buferizavimas';

  @override
  String get watchPartyStatusNotWatching => 'Nežiūri';

  @override
  String get watchPartyStatusReady => 'Pasiruošęs';

  @override
  String get watchPartyStatusJoining => 'Jungiasi';

  @override
  String get watchPartyHost => 'Šeimininkas';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Laukiama leistuvo ($name)';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Laukiama $count leistuvų',
      few: 'Laukiama $count leistuvų',
      one: 'Laukiama $count leistuvo',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Vis tiek pradedama po $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Pradedama kartu';

  @override
  String watchPartyToastPaused(String name) {
    return '$name pristabdė';
  }

  @override
  String watchPartyToastResumed(String name) {
    return 'Pratęsė $name';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name prasuko iki $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name prisijungė';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name išėjo';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name perjungė į $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Dabar esate vedėjas';

  @override
  String watchPartyToastNewHost(String name) {
    return 'Dabar vedėjas yra $name';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Dabar visi gali valdyti atkūrimą';

  @override
  String get watchPartyToastHostControls =>
      'Dabar atkūrimą valdo tik organizatorius';

  @override
  String get watchPartyOnlyHostControls =>
      'Atkūrimą gali valdyti tik organizatorius.';

  @override
  String get watchPartyToastReconnecting =>
      'Iš naujo jungiamasi prie bendro žiūrėjimo...';

  @override
  String get watchPartyToastReconnected => 'Vėl esate kambaryje';

  @override
  String watchPartyToastEnded(String name) {
    return '$name baigė vakarėlį';
  }

  @override
  String get watchPartyChat => 'Pokalbis';

  @override
  String get watchPartySendToParty => 'Siųsti vakarėliui';

  @override
  String get watchPartyBackToClose => 'Atgal, kad uždaryti';

  @override
  String get watchPartyType => 'Tipas';

  @override
  String get watchPartyReplyHaha => 'Cha-Cha';

  @override
  String get watchPartyReplyNoWay => 'Negali būti';

  @override
  String get watchPartyReplyPausePlease => 'Prašau, pristabdyti';

  @override
  String get watchPartyReplyBrb => 'Tuoj grįšiu';

  @override
  String get watchPartyReplyAgain => 'Dar kartą!';

  @override
  String get watchPartyReactionLove => 'Labai patinka';

  @override
  String get watchPartyReactionHaha => 'Cha-Cha';

  @override
  String get watchPartyReactionWow => 'Oho';

  @override
  String get watchPartyReactionSad => 'Liūdnas';

  @override
  String get watchPartyReactionFire => 'Ugnis';

  @override
  String get watchPartyReactionPopcorn => 'Spragėsiai';

  @override
  String get watchPartyMakeHost => 'Suteikti organizatoriaus teises';

  @override
  String get watchPartyEveryoneControls => 'Visi gali valdyti atkūrimą';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Bet kas gali leisti, pristabdyti ir praleisti';

  @override
  String get watchPartyRoomPin => 'Kambario PIN';

  @override
  String get watchPartyRoomPinHint => 'Prašyti PIN kodo prieš prisijungiant';

  @override
  String get watchPartyPinDigits => 'nuo 4 iki 8 skaičių';

  @override
  String get watchPartyLeave => 'Išeiti';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Išeiti · veda $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name pradėjo žiūrėjimo vakarėlį';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count laukiamajame',
      few: '$title · $count laukiamajame',
      one: '$title · $count laukiamajame',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Jis rodomas pirmas pagrindinio ekrano eilutėje „Bendri žiūrėjimai“';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Šis kvietimas skirtas dar nepridėtam serveriui ($address). Pridėkite jį ir prisijunkite, kad galėtumėte dalyvauti.';
  }

  @override
  String get disk => 'Diskas';

  @override
  String get openInBrowser => 'Atidaryti naršyklėje';

  @override
  String get achievementBadges => 'Pasiekimų ženkliukai';

  @override
  String get achievementBadgesSubtitle =>
      'Ženkliukai, rangai ir užduotys už žiūrimą turinį';

  @override
  String get achievementsBadges => 'Ženkliukai';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return 'Atrakinta ženkliukų: $unlocked iš $total';
  }

  @override
  String get achievementsUnlockToasts => 'Pranešimai apie atrakinimą';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Rodyti pranešimą atrakinus ženkliuką';

  @override
  String get achievementsUnlockedNotification => 'Pasiekimas atrakintas';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Atrakinta $count pasiekimų',
      few: 'Atrakinti $count pasiekimai',
      one: 'Atrakintas $count pasiekimas',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count daugiau';
  }

  @override
  String get achievementsQuests => 'Užduotys';

  @override
  String achievementsQuestCount(int count) {
    return 'Atlikta: $count';
  }

  @override
  String get achievementsLeaderboard => 'Lyderių lentelė';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Kaip jums sekasi, palyginti su kitais šio serverio naudotojais';

  @override
  String get achievementsRecap => 'Priminimas';

  @override
  String get achievementsRecapSubtitle => 'Ką žiūrėjote pastaruoju metu';

  @override
  String get achievementsLibraryCompletion => 'Bibliotekos užbaigtumas';

  @override
  String achievementsLibraryCount(int count) {
    return 'Bibliotekos: $count';
  }

  @override
  String achievementsScore(int score) {
    return '$score taškai';
  }

  @override
  String get achievementsScoreLabel => 'Rezultatas';

  @override
  String get achievementsTopRank => 'Pasiektas aukščiausias rangas';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points taškų iki $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days d. žiūrėjimo serija';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Geriausia: $days d.';
  }

  @override
  String get achievementsShowcase => 'Vitrina';

  @override
  String get achievementsUnlocked => 'Atrakinti';

  @override
  String get achievementsLocked => 'Užrakinta';

  @override
  String get achievementsNothingHere => 'Čia kol kas nieko nėra.';

  @override
  String get achievementsHiddenBadge => 'Paslėptas pasiekimas';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Atrakinta $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points tašk.';
  }

  @override
  String get achievementsDailyQuests => 'Kasdien';

  @override
  String get achievementsWeeklyQuests => 'Kas savaitę';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Pakeisti dienos užduotis';

  @override
  String get achievementsRerollWeekly => 'Pakeisti savaitės užduotis';

  @override
  String get achievementsRerollOffer => 'Pakeiskite šį rinkinį kitu';

  @override
  String get achievementsRerollSpentDaily =>
      'Išnaudota šiandien, atsinaujins vidurnaktį UTC laiku';

  @override
  String get achievementsRerollSpentWeekly =>
      'Išnaudota šią savaitę, atsinaujins pirmadienį UTC laiku';

  @override
  String get achievementsRerollConfirm => 'Pakeisti šias užduotis?';

  @override
  String get achievementsRerollConfirmBody =>
      'Gaunate vieną dienos ir vieną savaitės pakeitimą – šiuo veiksmu jį išnaudosite.';

  @override
  String get achievementsRerollFailed =>
      'Nepavyko iš naujo parinkti šių užduočių.';

  @override
  String get achievementsSuggested => 'Siūloma pažiūrėti';

  @override
  String get achievementsNoSuggestions => 'Šiam ženkliukui nėra ko pasiūlyti.';

  @override
  String get achievementsProgressLabel => 'Eiga';

  @override
  String get achievementsLoadout => 'Ištekliai';

  @override
  String get achievementsLoadoutSubtitle =>
      'Taškai, kuriuos galite išleisti, ir turimi stiprikliai';

  @override
  String get achievementsAppearance => 'Išvaizda';

  @override
  String get achievementsAppearanceSubtitle =>
      'Jūsų profilio avataras ir titulas';

  @override
  String get achievementsAvatars => 'Avatarai';

  @override
  String get achievementsTitles => 'Pavadinimai';

  @override
  String get achievementsEquipped => 'Naudojama';

  @override
  String get achievementsOwned => 'Turima';

  @override
  String achievementsEarnedAt(int score) {
    return 'Gaunama pasiekus bendrą rezultatą: $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Šiame serveryje nėra avatarų ar titulų, kuriuos būtų galima naudoti.';

  @override
  String get achievementsAppearanceFailed =>
      'Nepavyko pakeisti profilio išvaizdos.';

  @override
  String get achievementsPowerUps => 'Sustiprinimai';

  @override
  String get achievementsStats => 'Statistika';

  @override
  String get achievementsStatsSubtitle => 'Jūsų rekordai ir serverio rodikliai';

  @override
  String get achievementsStatsWatched => 'Žiūrėtas';

  @override
  String get achievementsStatsBests => 'Geriausi';

  @override
  String get achievementsStatsHabits => 'Įpročiai';

  @override
  String get achievementsStatsVariety => 'Įvairovė';

  @override
  String get achievementsStatsServer => 'Šis serveris';

  @override
  String get achievementsStatsClock => 'Kada žiūrite';

  @override
  String get achievementsStatItems => 'Peržiūrėta elementų';

  @override
  String get achievementsStatMovies => 'Peržiūrėti filmai';

  @override
  String get achievementsStatSeries => 'Užbaigta serialų';

  @override
  String get achievementsStatHours => 'Peržiūrėta valandų';

  @override
  String get achievementsStatDays => 'Žiūrėjimo dienos';

  @override
  String get achievementsStatRewatches => 'Pakartotinai žiūrėti';

  @override
  String get achievementsStatBestWatchStreak => 'Geriausia žiūrėjimų serija';

  @override
  String get achievementsStatBestLoginStreak => 'Geriausia prisijungimų serija';

  @override
  String get achievementsStatMostEpisodes => 'Daugiausia epizodų per dieną';

  @override
  String get achievementsStatMostMovies => 'Daugiausia filmų per dieną';

  @override
  String get achievementsStatLongestItem => 'Ilgiausias pavienis elementas';

  @override
  String get achievementsStatBestCombo => 'Geriausias derinys';

  @override
  String get achievementsStatLateNight => 'Vėlyvos nakties seansai';

  @override
  String get achievementsStatEarlyMorning => 'Ankstyvo ryto peržiūros';

  @override
  String get achievementsStatWeekend => 'Savaitgalio seansai';

  @override
  String get achievementsStatDaysSignedIn => 'Prisijungimo dienos';

  @override
  String get achievementsStatLibraries => 'Aplankytos bibliotekos';

  @override
  String get achievementsStatGenres => 'Peržiūrėta žanrų';

  @override
  String get achievementsStatDecades => 'Peržiūrų dešimtmečiai';

  @override
  String get achievementsStatCountries => 'Peržiūrų šalys';

  @override
  String get achievementsStatLanguages => 'Peržiūrėta kalbų';

  @override
  String get achievementsStatUsers => 'Naudotojai';

  @override
  String get achievementsStatBadgesUnlocked => 'Atrakinti ženkliukai';

  @override
  String get achievementsStatScoreEarned => 'Surinkti taškai';

  @override
  String get achievementsStatCommonBadge => 'Dažniausias ženkliukas';

  @override
  String get achievementsActivity => 'Veikla';

  @override
  String get achievementsActivitySubtitle =>
      'Ką serveris atrakino pastaruoju metu';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user atrakino $badge';
  }

  @override
  String get achievementsShop => 'Parduotuvė';

  @override
  String get achievementsShopSubtitle =>
      'Išleiskite taškus papildomiems pastiprinimams';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Šiuo metu nieko neparduodama.';

  @override
  String get achievementsBuyConfirm => 'Pirkti tai?';

  @override
  String get achievementsBuyConfirmBody =>
      'Taškai bus nuskaičiuoti tiesiai iš jūsų taškų banko.';

  @override
  String get achievementsBuyFailed => 'Nepavyko to įsigyti.';

  @override
  String get achievementsScoreBank => 'Taškų bankas';

  @override
  String get achievementsBoost => 'XP stiprintuvas';

  @override
  String get achievementsBoostBody =>
      'Valandai padvigubina taškus. Panaudojus dar kartą, valanda pradedama skaičiuoti iš naujo.';

  @override
  String get achievementsDoubleCredit => 'Dviguba įskaita';

  @override
  String get achievementsDoubleCreditBody =>
      'Kitas jūsų pabaigtas elementas ženkleliams įskaitomas dvigubai.';

  @override
  String get achievementsStreakFreeze => 'Serijos užšaldymas';

  @override
  String get achievementsStreakFreezeBody =>
      'Padengia vieną praleistą dieną. Išsaugoti galima tik vieną.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sulaikytų',
      few: '$count sulaikyti',
      one: '$count sulaikytas',
      zero: 'Nėra sulaikytų',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Veikia dabar';

  @override
  String get achievementsUsePowerUp => 'Panaudoti šį sustiprinimą?';

  @override
  String get achievementsUsePowerUpBody =>
      'Tai bus panaudota iškart, kai patvirtinsite.';

  @override
  String get achievementsPowerUpFailed =>
      'Nepavyko panaudoti šio sustiprinimo.';

  @override
  String get achievementsHours => 'Valandos';

  @override
  String get achievementsStreak => 'Žiūrėjimo serija';

  @override
  String get achievementsPeriodWeek => 'Savaitė';

  @override
  String get achievementsPeriodMonth => 'Mėnuo';

  @override
  String get achievementsPeriodYear => 'Metai';

  @override
  String achievementsDaysWatched(int count) {
    return 'Žiūrėta $count d.';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'Gauta $count ženklelių';
  }

  @override
  String get achievementsTopDirectors => 'Populiariausi režisieriai';

  @override
  String get achievementsTopActors => 'Žiūrimiausi aktoriai';

  @override
  String get achievementsLoadFailed => 'Nepavyko įkelti jūsų pasiekimų.';

  @override
  String get friends => 'Draugai';

  @override
  String get friendsSubtitle =>
      'Matykite, kas prisijungę, ir susirašinėkite su šio serverio naudotojais';

  @override
  String get friendsShowButton => 'Rodyti „Draugai“ mygtuką';

  @override
  String get friendsShowButtonSubtitle =>
      'Draugai ir pokalbiai iš „Achievement Badges“ papildinio';

  @override
  String get friendsMessages => 'Žinutės';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neskaitytų žinučių',
      few: '$count neskaitytos žinutės',
      one: '$count neskaityta žinutė',
      zero: 'Neskaitytų žinučių nėra',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Draugų užklausos';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laukia jūsų',
      few: '$count laukia jūsų',
      one: '$count laukia jūsų',
      zero: 'Nieko nelaukia',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Pridėti draugą';

  @override
  String get friendsAddSubtitle => 'Rasti žmonių šiame serveryje';

  @override
  String get friendsPrivacy => 'Privatumas';

  @override
  String get friendsPrivacySubtitle => 'Ką gali matyti jūsų draugai';

  @override
  String get friendsOnline => 'Tinkle';

  @override
  String get friendsOffline => 'Neprisijungęs';

  @override
  String get friendsNone =>
      'Draugų dar nėra. Pridėkite žmonių iš šio serverio, kad matytumėte juos čia.';

  @override
  String friendsWatching(String title) {
    return 'Žiūri: $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Paskutinį kartą žiūrėjo: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Paskutinį kartą prisijungė $time';
  }

  @override
  String get friendsLoadFailed =>
      'Nepavyko to įkelti. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get friendsActionFailed =>
      'Nepavyko. Po akimirkos bandykite dar kartą.';

  @override
  String get friendsIncoming => 'Laukia jūsų';

  @override
  String get friendsOutgoing => 'Jūsų išsiųstos';

  @override
  String get friendsNoRequests => 'Draugų užklausų nėra.';

  @override
  String get friendsAccept => 'Priimti';

  @override
  String get friendsDecline => 'Atmesti';

  @override
  String get friendsCancelRequest => 'Atšaukti užklausą';

  @override
  String friendsRequestFrom(String name) {
    return '$name nori draugauti';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Atšaukti naudotojui $name išsiųstą užklausą?';
  }

  @override
  String get friendsSearchHint => 'Ieškoti žmonių';

  @override
  String get friendsNoMatches => 'Pagal šį vardą nieko nerasta.';

  @override
  String friendsRequestSent(String name) {
    return 'Užklausa išsiųsta naudotojui $name';
  }

  @override
  String get friendsSendRequest => 'Pridėti kaip draugą';

  @override
  String get friendsSendMessage => 'Siųsti žinutę';

  @override
  String friendsOpenItem(String title) {
    return 'Atidaryti $title';
  }

  @override
  String get friendsRemove => 'Pašalinti draugą';

  @override
  String friendsRemoveBody(String name) {
    return 'Pašalinti naudotoją $name iš draugų sąrašo? Vėliau galėsite pridėti iš naujo.';
  }

  @override
  String get friendsBlock => 'Užblokuoti';

  @override
  String get friendsUnblock => 'Atblokuoti';

  @override
  String friendsBlockBody(String name) {
    return 'Užblokuoti naudotoją $name? Nė vienas iš jūsų negalės kitam siųsti tiesioginių žinučių. Bendri grupiniai pokalbiai liks atviri.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Atblokuoti naudotoją $name?';
  }

  @override
  String get friendsBlocked => 'Užblokuoti naudotojai';

  @override
  String friendsProfileHidden(String name) {
    return 'Naudotojo $name profilis yra privatus.';
  }

  @override
  String get friendsAppearOffline => 'Atrodyti neprisijungus';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Draugai visada mato, kad nesate prisijungę';

  @override
  String get friendsHideNowPlaying => 'Slėpti, ką žiūriu';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Draugai vis tiek mato, kad esate prisijungę, bet nemato, ką žiūrite';

  @override
  String get friendsHideLastWatched => 'Slėpti paskutinį žiūrėtą turinį';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Kol nesate prisijungę, draugai nematys, ką žiūrėjote paskutinį kartą';

  @override
  String get friendsMessageNotifications => 'Pranešimai apie žinutes';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Rodyti reklamjuostę, kai draugas jums parašo žinutę';

  @override
  String get friendsMuteDuringPlayback => 'Nutildyti atkūrimo metu';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Jokių pranešimų juostų, kai rodomas vaizdo įrašas arba žaidžiamas žaidimas';

  @override
  String get friendsSaveFailed => 'Nepavyko išsaugoti jūsų nustatymų.';

  @override
  String get chatNew => 'Naujas pranešimas';

  @override
  String get chatNewSubtitle => 'Pradėti susirašinėjimą su draugu';

  @override
  String get chatNewGroup => 'Nauja grupė';

  @override
  String get chatNewGroupSubtitle =>
      'Kalbėkitės su keliais draugais vienu metu';

  @override
  String get chatNone => 'Kol kas nėra žinučių.';

  @override
  String get chatYou => 'Jūs';

  @override
  String chatYouSaid(String text) {
    return 'Jūs: $text';
  }

  @override
  String get chatPhoto => 'Nuotrauka';

  @override
  String get chatEmoji => 'Jaustukai';

  @override
  String get chatEmojiSearch => 'Ieškoti jaustukų';

  @override
  String get chatNoRecentEmoji => 'Nėra neseniai naudotų jaustukų';

  @override
  String get chatViewPhoto => 'Peržiūrėti nuotrauką';

  @override
  String get chatHint => 'Rašyti žinutę';

  @override
  String get chatAttach => 'Siųsti nuotrauką';

  @override
  String get chatEdited => 'redaguota';

  @override
  String get chatSeen => 'Perskaityta';

  @override
  String get chatSent => 'Išsiųsta';

  @override
  String get chatEditing => 'Redaguojama žinutė';

  @override
  String get chatMessageOptions => 'Žinutės parinktys';

  @override
  String get chatDeleteBody => 'Ištrinti šią žinutę visiems?';

  @override
  String get chatClear => 'Išvalyti pokalbį';

  @override
  String get chatClearBody =>
      'Ištrinti visas šio pokalbio žinutes visiems dalyviams?';

  @override
  String get chatGroupInfo => 'Grupės informacija';

  @override
  String get chatGroupName => 'Grupės pavadinimas';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count narių',
      few: '$count nariai',
      one: '$count narys',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Savininkas';

  @override
  String get chatAdmin => 'Administratorius';

  @override
  String get chatMakeAdmin => 'Suteikti administratoriaus teises';

  @override
  String get chatRemoveAdmin => 'Pašalinti administratoriaus teises';

  @override
  String get chatRemoveMember => 'Pašalinti iš grupės';

  @override
  String get chatAddMember => 'Pridėti žmonių';

  @override
  String get chatNobodyToAdd => 'Nebeliko ką pridėti.';

  @override
  String get chatLeave => 'Išeiti iš grupės';

  @override
  String get chatLeaveBody =>
      'Išeiti iš šios grupės? Norint sugrįžti, kas nors turės jus pridėti iš naujo.';

  @override
  String get chatCreate => 'Sukurti grupę';

  @override
  String get chatPickMembers => 'Pasirinkite bent du draugus';

  @override
  String chatNewMessageFrom(String name) {
    return 'Naujas pranešimas nuo $name';
  }

  @override
  String get chatImageTooLarge => 'Šis paveikslėlis didesnis nei 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Galima siųsti tik PNG, JPEG, GIF ir WebP paveikslėlius.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Įterptoji naršyklė šioje platformoje nepasiekiama.';

  @override
  String get adminRestartServerConfirmation =>
      'Ar tikrai norite iš naujo paleisti serverį?';

  @override
  String get adminShutdownServerConfirmation =>
      'Ar tikrai norite išjungti serverį? Turėsite jį iš naujo paleisti rankiniu būdu.';

  @override
  String get internal => 'Vidinis';

  @override
  String get idle => 'Tuščia eiga';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Naudotojų nerasta';

  @override
  String get adminNoUsersMatchSearch =>
      'Jūsų paiešką atitinkančių naudotojų nėra';

  @override
  String get adminNoDevicesFound => 'Nerasta jokių įrenginių';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Nė vienas įrenginys neatitinka dabartinių filtrų';

  @override
  String get remoteAccess => 'Nuotolinė prieiga';

  @override
  String get localOnly => 'Tik vietinis';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Nepavyko įkelti medijos analizės';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Kombinuota analizė visose medijos bibliotekose.';

  @override
  String get analyticsTopArtists => 'Geriausi atlikėjai';

  @override
  String get analyticsTopAuthors => 'Geriausi autoriai';

  @override
  String get analyticsTopContributors => 'Geriausi bendradarbiai';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bibliotekų',
      few: '$count bibliotekos',
      one: '$count biblioteka',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Šiam pasirinkimui dar nėra jokių indeksuotų medijos sumų.';

  @override
  String get analyticsLibraryDetails => 'Bibliotekos išsami informacija';

  @override
  String get analyticsLibraryBreakdown => 'Bibliotekos suskirstymas';

  @override
  String get analyticsNoLibrariesAvailable => 'Bibliotekų nėra.';

  @override
  String get analyticsLibraryShare => 'Elementų dalis pagal biblioteką';

  @override
  String get analyticsTopRating => 'Dažniausias įvertinimas';

  @override
  String get analyticsTypicalRuntime => 'Įprasta trukmė';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent % elementų';
  }

  @override
  String get adminServerAdministrationTitle => 'Serverio administravimas';

  @override
  String get adminServerPathData => 'Duomenys';

  @override
  String get adminServerPathImageCache => 'Vaizdo talpykla';

  @override
  String get adminServerPathCache => 'Talpykla';

  @override
  String get adminServerPathLogs => 'Žurnalai';

  @override
  String get adminServerPathMetadata => 'Metaduomenys';

  @override
  String get adminServerPathTranscode => 'Perkoduoti';

  @override
  String get adminServerPathWeb => 'Žiniatinklis';

  @override
  String get adminNoServerPathsReturned =>
      'Šis serveris nepateikė jokių serverio kelių.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% panaudota';
  }

  @override
  String get userActivity => 'Naudotojo veikla';

  @override
  String get systemEvents => 'Sistemos įvykiai';

  @override
  String get needsAttention => 'Reikia dėmesio';

  @override
  String get homeVideos => 'Namų vaizdo įrašai';

  @override
  String get mixedContent => 'Mišrus turinys';

  @override
  String get homeVideosAndPhotos => 'Namų vaizdo įrašai ir nuotraukos';

  @override
  String get mixedMoviesAndShows => 'Mišrūs filmai ir laidos';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Įrašų nerasta';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension archyve vaizdų puslapių nerasta.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Įterptosios atvaizdavimo priemonės klaida ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Nepavyko pateikti EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Trūksta vietinio skaityklės failo: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status atidarant knygos duomenis iš $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Nėra skaitomos knygos galutinio taško';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Nepalaikomas komiksų archyvo formatas: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR išgavimo papildinio šioje platformoje nėra.';

  @override
  String get failedToExtractCbrArchive => 'Nepavyko išskleisti .cbr archyvo.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7 išgavimas šioje platformoje negalimas.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7 ištraukimo įskiepis nepasiekiamas šioje platformoje.';

  @override
  String get autoHdrSwitching => 'Automatinis HDR perjungimas';

  @override
  String get autoHdrSwitchingDescription =>
      'Automatiškai įjungti HDR leidžiant HDR vaizdo įrašus ir išėjus atkurti ankstesnį vaizdo režimą.';

  @override
  String get whenFullscreen => 'Kai per visą ekraną';

  @override
  String get changeArtwork => 'Keisti iliustraciją';

  @override
  String get missing => 'Trūksta';

  @override
  String get clearAllArtworkButton => 'Išvalyti visas iliustracijas?';

  @override
  String get clearAllArtworkWarning =>
      'Ar tikrai norite išvalyti visas atsisiųstas iliustracijas?';

  @override
  String get confirmClear => 'Patvirtinti išvalymą';

  @override
  String confirmClearMessage(String itemType) {
    return 'Ar tikrai norite išvalyti šį elementą: $itemType?';
  }

  @override
  String get uploadButton => 'Įkelti?';

  @override
  String get resolutionLabel => 'Raiška: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Rodyti tik sąsajos kalba pateiktas iliustracijas';

  @override
  String get confirmClearAll => 'Patvirtinti visų išvalymą';

  @override
  String get imageUploadSuccess => 'Paveikslėlis sėkmingai įkeltas!';

  @override
  String imageUploadFailed(String error) {
    return 'Nepavyko įkelti paveikslėlio: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Nepavyko nustatyti vaizdo: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Nepavyko ištrinti paveikslėlio: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Nepavyko išvalyti visas iliustracijas: $error';
  }

  @override
  String get yes => 'Taip';

  @override
  String get posterCategory => 'Plakatas';

  @override
  String get backdropsCategory => 'Fonai';

  @override
  String get bannerCategory => 'Reklamjuostė';

  @override
  String get logoCategory => 'Logotipas';

  @override
  String get thumbnailCategory => 'Miniatiūra';

  @override
  String get artCategory => 'Iliustracija';

  @override
  String get discArtCategory => 'Disko grafika';

  @override
  String get screenshotCategory => 'Ekrano kopija';

  @override
  String get boxCoverCategory => 'Dėžutės viršelis';

  @override
  String get boxRearCoverCategory => 'Dėžutės galinis viršelis';

  @override
  String get menuArtCategory => 'Meniu grafika';

  @override
  String get confirmItemPoster => 'plakatas';

  @override
  String get confirmItemBackdrop => 'fonas';

  @override
  String get confirmItemBanner => 'reklamjuostė';

  @override
  String get confirmItemLogo => 'logotipas';

  @override
  String get confirmItemThumbnail => 'miniatiūra';

  @override
  String get confirmItemArt => 'grafika';

  @override
  String get confirmItemDiscArt => 'disko grafika';

  @override
  String get confirmItemScreenshot => 'ekrano kopija';

  @override
  String get confirmItemBoxCover => 'dėžutės viršelis';

  @override
  String get confirmItemBoxRearCover => 'dėžutės galinis viršelis';

  @override
  String get confirmItemMenuArt => 'meniu grafika';

  @override
  String get resolutionAll => 'Visi';

  @override
  String get resolutionHigh => 'Aukšta (1080p+)';

  @override
  String get resolutionMedium => 'Vidutinė (720p)';

  @override
  String get resolutionLow => 'Žema (<720p)';

  @override
  String get sources => 'Šaltiniai';

  @override
  String get audiobookChapters => 'Skyriai';

  @override
  String get audiobookBookmarks => 'Žymelės';

  @override
  String get audiobookNotes => 'Pastabos';

  @override
  String get audiobookQueue => 'Eilė';

  @override
  String get audiobookTimeline => 'Laiko juosta';

  @override
  String get audiobookTimelineEmpty => 'Laiko juosta tuščia';

  @override
  String get audiobookFocusedTimeline => 'Sutelkta laiko juosta';

  @override
  String get audiobookFullTimeline => 'Visa laiko juosta';

  @override
  String get audiobookExportBookmarks => 'Eksportuoti žymeles';

  @override
  String get audiobookExportNotes => 'Eksportuoti pastabas';

  @override
  String get audiobookExportAll => 'Eksportuoti viską';

  @override
  String audiobookExportSuccess(String path) {
    return 'Eksportuota į $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Eksportuoti nepavyko: $error';
  }

  @override
  String get audiobookLyrics => 'Dainų tekstai';

  @override
  String get audiobookAddBookmark => 'Pridėti žymelę';

  @override
  String get audiobookAddNote => 'Pridėti pastabą';

  @override
  String get audiobookEditNote => 'Redaguoti pastabą';

  @override
  String get audiobookNoteHint => 'Parašykite pastabą šiai akimirkai';

  @override
  String get audiobookSleepTimer => 'Miego laikmatis';

  @override
  String get audiobookSleepOff => 'Išjungta';

  @override
  String get audiobookSleepEndOfChapter => 'Skyriaus pabaigoje';

  @override
  String get audiobookSleepCustom => 'Pasirinktinis';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Liko $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min.',
      few: '$count min.',
      one: '$count min.',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Atkūrimo greitis';

  @override
  String get audiobookRemainingTime => 'Liko';

  @override
  String get audiobookElapsedTime => 'Praėjo';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Atgal $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Pirmyn $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Ankstesnis skyrius';

  @override
  String get audiobookNextChapter => 'Kitas skyrius';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return '$current skyrius iš $total';
  }

  @override
  String get audiobookNoChapters => 'Skyrių nėra';

  @override
  String get audiobookNoBookmarks => 'Žymelių dar nėra';

  @override
  String get audiobookNoNotes => 'Pastabų dar nėra';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Žymelė pridėta ties $position';
  }

  @override
  String get audiobookSpeedReset => 'Atstatyti į 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Išsaugoti';

  @override
  String get audiobookCancel => 'Atšaukti';

  @override
  String get audiobookDelete => 'Ištrinti';

  @override
  String get subtitlePreferencesDescription =>
      'Keiskite subtitrų režimus, numatytąsias kalbas, išvaizdą ir atvaizdavimo parinktis.';

  @override
  String get subtitleRendering => 'Subtitrų atvaizdavimas';

  @override
  String get displayOptions => 'Rodymo parinktys';

  @override
  String get releaseDateAscending => 'Išleidimo data (didėjančiai)';

  @override
  String get releaseDateDescending => 'Išleidimo data (mažėjančiai)';

  @override
  String get groupContributions => 'Grupuoti darbus';

  @override
  String get groupMultipleRoles => 'Grupuoti kelis vaidmenis';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Įspėjimas apie bibliotekos rašymo teises';

  @override
  String get libraryWriteAccessHowToFix => 'Kaip tai ištaisyti:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Suteikite Jellyfin paslaugos naudotojui (pvz., jellyfin arba Docker PUID/PGID) rašymo leidimą į savo medijos bibliotekos aplankus serveryje.\n\n2. Arba eikite į Jellyfin valdymo skydelį → Bibliotekos, redaguokite šią biblioteką ir išjunkite parinktį „Saugoti iliustracijas medijos aplankuose“, kad iliustracijos būtų saugomos Jellyfin vidinėje duomenų bazėje.';

  @override
  String get dismiss => 'Atmesti';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Jūsų bibliotekoje „$libraryName“ nustatyta saugoti iliustracijas tiesiai medijos aplankuose (įjungta parinktis „Saugoti iliustracijas medijos aplankuose“). Tačiau Jellyfin patikrino rašymo prieigą ir neturi leidimo rašyti failų į šį aplanką:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Atrodo, kad Jellyfin nepavyko atnaujinti iliustracijų. Jūsų bibliotekoje nustatyta saugoti iliustracijas tiesiai medijos aplankuose (įjungta parinktis „Saugoti iliustracijas medijos aplankuose“). Ši klaida dažniausiai kyla, kai Jellyfin serverio procesas neturi leidimo rašyti failų į jūsų medijos aplankus.';

  @override
  String get replay => 'Paleisti iš naujo';

  @override
  String get fileInformation => 'Failo informacija';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Dydis: $size  •  Formatas: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Pridėjimo data:$date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Rodyti visus garso takelius ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Rodyti visus subtitrų takelius ($count)';
  }

  @override
  String get checkingDirectPlay => 'Tikrinama tiesioginio atkūrimo galimybė...';

  @override
  String get directPlayCapabilityLabel => 'Tiesioginio atkūrimo galimybė: ';

  @override
  String get forced => 'Priverstiniai';

  @override
  String get transcodeContainerNotSupported =>
      'Leistuvė nepalaiko konteinerio formato.';

  @override
  String get transcodeVideoCodecNotSupported => 'Vaizdo kodekas nepalaikomas.';

  @override
  String get transcodeAudioCodecNotSupported => 'Garso kodekas nepalaikomas.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Subtitrų formatas nepalaikomas (reikia įdeginti).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Garso profilis nepalaikomas.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Vaizdo profilis nepalaikomas.';

  @override
  String get transcodeVideoLevelNotSupported => 'Vaizdo lygis nepalaikomas.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Šis įrenginys nepalaiko vaizdo raiškos.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Vaizdo bitų gylis nepalaikomas.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Vaizdo kadrų dažnis nepalaikomas.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Failo bitų sparta viršija srautinio perdavimo ribą.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Vaizdo bitų sparta viršija transliavimo limitą.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Garso bitų sparta viršija transliavimo limitą.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Garso kanalų skaičius nepalaikomas.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Garso kodekas ($codec) nepalaikomas tiesiogiai.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Patarimas: jei jūsų garso imtuvas arba garso juosta palaiko $codec, garso nustatymuose įjunkite parinktį „Tiesioginis garso perdavimas“.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Garso kanalų skaičius ($channels kan.) viršija leistuvo limitą.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Patarimas: garso nustatymuose pakoreguokite parinktį „Maks. garso kanalų skaičius“ arba daugiakanalio garso suliejimą.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ASS/SSA subtitrams reikalingas perkodavimas, nes išjungtas tiesioginis atkūrimas.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Patarimas: atkūrimo nustatymuose įjunkite parinktį „Tiesioginis ASS/SSA paleidimas“, kad būtų paleidžiama tiesiogiai be perkodavimo.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS subtitrams reikia perkodavimo, nes tiesioginis paleidimas išjungtas.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Patarimas: atkūrimo nustatymuose įjunkite parinktį „Tiesioginis PGS paleidimas“, kad būtų paleidžiama tiesiogiai be perkodavimo.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Subtitrų formatas ($codec) tiesiogiai nepalaikomas, todėl subtitrus reikia įrašyti į vaizdą.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Failo bitų sparta ($fileBitrate) viršija nustatytą srautinio perdavimo ribą ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Failo bitų sparta ($fileBitrate) viršija serveryje nustatytą transliavimo limitą ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Patarimas: atkūrimo nustatymuose padidinkite parinktį „Maks. srauto bitų sparta“, kad būtų leidžiamas tiesioginis srautas.';

  @override
  String get transcodeResolutionHint =>
      'Patarimas: atkūrimo nustatymuose padidinkite parinktį „Maksimali raiška“, kad būtų leidžiamas tiesioginis srautas.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Šis ekranas nepalaiko vaizdo dinaminio diapazono (pvz., Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision 7 profilio patobulinimo sluoksnio tiesioginis paleidimas išjungtas.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Patarimas: jei jūsų ekranas tai palaiko, atkūrimo nustatymuose įjunkite parinktį „Tiesioginis Dolby Vision 7 profilio paleidimas“.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Pagal naudotojo nustatymus, Dolby Vision atsarginiam variantui teikiama pirmenybė perkodavimui.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Patarimas: atkūrimo nustatymuose nustatykite parinktį „Atsarginis Dolby Vision režimas“ į „Paleisti kaip HDR10“, kad išvengtumėte perkodavimo.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Prijungtas ekranas nepraneša, kad palaiko HDR arba Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Prijungtas ekranas nepalaiko HDR10, reikalingo atsarginiam Dolby Vision režimui.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Garso diskretizavimo dažnis nepalaikomas.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Garso bitų gylis nepalaikomas.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Vaizdo atskaitos kadrų skaičius viršija leistuvo ribas.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfinis vaizdo įrašas nepalaikomas.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Perpintos skleistinės vaizdo įrašas nepalaikomas.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Antrinį garso srautą reikia perkoduoti.';

  @override
  String get transcodeDirectPlayError =>
      'Tiesioginis paleidimas šiam medijos formatui nepalaikomas.';

  @override
  String get sortServerOrder => 'Serverio tvarka';

  @override
  String get sortAlphabetical => 'Pagal abėcėlę';

  @override
  String get sortReleaseAscending => 'Išleidimo tvarka (didėjančiai)';

  @override
  String get sortReleaseDescending => 'Išleidimo tvarka (mažėjančiai)';

  @override
  String get sortCustomDragDrop => 'Pasirinktinis (vilkti ir paleisti)';

  @override
  String sortCurrent(String option) {
    return 'Rikiavimas: $option';
  }

  @override
  String get playlistSortOptions => 'Grojaraščio rikiavimo parinktys';

  @override
  String playlistSortPill(String sort) {
    return 'Rikiavimas: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filtras: $filter';
  }

  @override
  String get resetSort => 'Atstatyti rikiavimą';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Žiūrėti dar kartą S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Žiūrėti grojaraštį dar kartą';

  @override
  String get noSubtitlesFound => 'Subtitrų nerasta.';

  @override
  String get adminControls => 'Administratoriaus valdikliai';

  @override
  String get impellerRendering => 'Atvaizdavimo variklis (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller – modernus Flutter GPU atvaizdavimo variklis, užtikrinantis sklandesnes animacijas ir mažiau trūkčiojimų. Kai kuriuose TV priedėliuose ir senesniuose GPU jis gali sukelti trikdžius ar juodą vaizdą; tokiu atveju jį išjunkite. „Automatinis“ parenka geriausią numatytąjį variantą jūsų įrenginiui. Kad pakeitimai įsigaliotų, paleiskite Moonfin iš naujo.';

  @override
  String get impellerAuto => 'Automatinis';

  @override
  String get impellerOn => 'Įjungta';

  @override
  String get impellerOff => 'Išjungta';

  @override
  String get impellerRestartTitle => 'Reikia paleisti iš naujo';

  @override
  String get impellerRestartMessage =>
      'Kad būtų pakeistas atvaizdavimo variklis, Moonfin reikia paleisti iš naujo. Uždarykite programą dabar ir vėl ją atidarykite.';

  @override
  String get impellerCloseNow => 'Uždaryti programą dabar';

  @override
  String get adminRefreshLibrary => 'Atnaujinti biblioteką';

  @override
  String get adminRefreshAllLibraries => 'Atnaujinti visas bibliotekas';

  @override
  String get adminRepoSortDateOldest => 'Pridėjimo data (nuo seniausių)';

  @override
  String get adminRepoSortDateNewest => 'Pridėjimo data (nuo naujausių)';

  @override
  String get adminRepoSortNameAsc => 'Pagal abėcėlę (A–Z)';

  @override
  String get adminRepoSortNameDesc => 'Pagal abėcėlę (Z–A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Įkeliama serverio analitika... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Kaip šaltinio';

  @override
  String get imdbTop250Movies => 'IMDb 250 geriausių filmų';

  @override
  String get imdbTop250TvShows => 'IMDb 250 geriausių serialų';

  @override
  String get imdbMostPopularMovies => 'IMDb populiariausi filmai';

  @override
  String get imdbMostPopularTvShows => 'IMDb populiariausi serialai';

  @override
  String get imdbLowestRatedMovies => 'IMDb prasčiausiai vertinami filmai';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb geriausiai vertinami filmai anglų kalba';

  @override
  String get addToWatchlist => 'Pridėti į peržiūrų sąrašą';

  @override
  String get removeFromWatchlist => 'Pašalinti iš žiūrėjimo sąrašo';

  @override
  String get watchlistUpdateFailed => 'Nepavyko atnaujinti žiūrėjimo sąrašo';

  @override
  String get adminSearchParameters => 'Paieškos parametrai';

  @override
  String get adminCurrentMetadata => 'Dabartiniai metaduomenys';

  @override
  String get adminLabelYear => 'Metai';

  @override
  String get adminReplaceImages => 'Pakeisti esamus paveikslėlius';

  @override
  String get adminBackToSearch => 'Grįžti į paieškos kriterijus';

  @override
  String get grouping => 'Grupavimas';

  @override
  String get groupByType => 'Grupuoti pagal tipą';

  @override
  String get playlistTypes => 'Grojaraščių tipai';

  @override
  String get playlistTypeVideo => 'Vaizdo įrašas';

  @override
  String get playlistTypeMusicVideo => 'Muzikinis vaizdo įrašas';

  @override
  String get playlistTypeAudio => 'Garsas (Muzika)';

  @override
  String get playlistTypeAudiobook => 'Audioknyga';

  @override
  String get playlistTypeBook => 'Knyga';

  @override
  String get playlistTypePhoto => 'Nuotrauka';

  @override
  String get playlistTypeMixed => 'Mišrus';

  @override
  String get videoPlaylistsSection => 'Vaizdo grojaraščiai';

  @override
  String get musicVideoPlaylistsSection =>
      'Muzikinių vaizdo klipų grojaraščiai';

  @override
  String get audioPlaylistsSection => 'Garso grojaraščiai';

  @override
  String get audiobookPlaylistsSection => 'Audioknygų grojaraščiai';

  @override
  String get bookPlaylistsSection => 'Knygų grojaraščiai';

  @override
  String get photoPlaylistsSection => 'Nuotraukų grojaraščiai';

  @override
  String get mixedPlaylistsSection => 'Mišrūs grojaraščiai';

  @override
  String get currentTime => 'Dabartinis laikas';

  @override
  String get playbackTimeDisplay => 'Eigos juostos laikas';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Pasirinkite, kurie laiko rodmenys rodomi aplink atkūrimo eigos juostą.';

  @override
  String get playbackTimeTotal => 'Visa trukmė';

  @override
  String get playbackTimeRemaining => 'Likęs laikas';

  @override
  String get playbackTimeEndsAt => 'Baigsis';

  @override
  String get playbackTimeElapsed => 'Praėjęs laikas';

  @override
  String get playbackTimeVideoSection => 'Vaizdo leistuvas';

  @override
  String get playbackTimeMusicSection => 'Muzikos leistuvas';

  @override
  String get playbackTimeSlotDescription =>
      'Pasirinkite, kas čia rodoma, arba paslėpkite.';

  @override
  String get playbackTimeAboveBarLeft => 'Virš juostos, kairėje';

  @override
  String get playbackTimeAboveBarCenter => 'Virš juostos, centre';

  @override
  String get playbackTimeAboveBarRight => 'Virš juostos, dešinėje';

  @override
  String get playbackTimeBelowBarLeft => 'Po juosta, kairėje';

  @override
  String get playbackTimeBelowBarCenter => 'Po juosta, centre';

  @override
  String get playbackTimeBelowBarRight => 'Po juosta, dešinėje';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Pasirinkite, kas rodoma dešinėje muzikos eigos juostos pusėje.';

  @override
  String get groupByTitle => 'Grupuoti pagal';

  @override
  String get groupByDecade => 'Dešimtmetis (metai)';

  @override
  String get groupByParentalRating => 'Amžiaus cenzas';

  @override
  String get groupByStudio => 'Studija';

  @override
  String get showAlphabeticalFilters => 'Rodyti abėcėlę';

  @override
  String get libraryFolderView => 'Aplankų rodinys';

  @override
  String get personalRatingStyle => 'Asmeninių įvertinimų stilius';

  @override
  String get personalRatingThumbs => 'Patinka / nepatinka';

  @override
  String get personalRatingStars => '5 žvaigždės';

  @override
  String get personalRatingNumeric => 'Skaitinis įvertinimas iš 10';

  @override
  String get personalRatingIntervals => 'Įvertinimų intervalai';

  @override
  String get personalRatingIntervalWhole => 'Visas (1)';

  @override
  String get personalRatingIntervalHalf => 'Pusė (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Ketvirtis (0,25)';

  @override
  String get rate => 'Įvertinti';

  @override
  String get like => 'Patinka';

  @override
  String get dislike => 'Nepatinka';

  @override
  String get personalRatingClear => 'Pašalinti įvertinimą';

  @override
  String get personalRatingRated => 'Įvertinta';

  @override
  String get personalRatingMine => 'Mano įvertinimas';

  @override
  String get personalRatingSaveFailed => 'Nepavyko išsaugoti įvertinimo';

  @override
  String get increase => 'Padidinti';

  @override
  String get decrease => 'Sumažinti';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Eigoje';

  @override
  String get filterUnreleased => 'Neišleista';

  @override
  String get filterTrailers => 'Anonsai';

  @override
  String get filterExtras => 'Priedai';

  @override
  String get filterThemeSongs => 'Teminės dainos';

  @override
  String get filterThemeVideos => 'Teminiai vaizdo įrašai';

  @override
  String get source => 'Šaltinis';

  @override
  String get years => 'Metai';

  @override
  String get audioLanguage => 'Garso kalba';

  @override
  String get subtitleLanguage => 'Subtitrų kalba';

  @override
  String get clearFilters => 'Išvalyti filtrus';

  @override
  String get seerrShortcutsRow => 'Seerr naršymas';

  @override
  String get seerrReleased => 'Išleista';

  @override
  String get seerrMinRating => 'Minimalus įvertinimas';

  @override
  String get seerrMinVotes => 'Minimalus balsų skaičius';

  @override
  String get seerrOriginalLanguage => 'Originalo kalba';

  @override
  String get seerrRuntime => 'Trukmė';

  @override
  String get seerrStatusReturning => 'Tęsiamas';

  @override
  String get seerrStatusPlanned => 'Suplanuota';

  @override
  String get seerrStatusInProduction => 'Kuriama';

  @override
  String get seerrStatusCanceled => 'Atšauktas';

  @override
  String get seerrStatusPilot => 'Pilotinis epizodas';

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
  String get subtitleHdrSeparate => 'Atskiras HDR stilius';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Balta spalva HDR režime yra daug ryškesnė nei SDR, todėl blausesnis stilius padeda išvengti akinimo';

  @override
  String get subtitleBold => 'Paryškintas tekstas';

  @override
  String get subtitleStrokeWidth => 'Teksto kontūro storis';

  @override
  String get subtitleFont => 'Šriftas';

  @override
  String get subtitleFontDescription =>
      'Šriftai atsisiunčiami iš „Google Fonts“ pirmą kartą juos pasirinkus';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Nepavyko atsisiųsti šrifto $font';
  }

  @override
  String get subtitleShadow => 'Teksto šešėlis';

  @override
  String get subtitleShadowIntensity => 'Šešėlio intensyvumas';

  @override
  String get subtitleShadowOffset => 'Šešėlio poslinkis';

  @override
  String get subtitleShadowBlur => 'Šešėlio suliejimas';

  @override
  String get scrollSensitivity => 'Slinkimo jautrumas';

  @override
  String get scrollSensitivitySubtitle =>
      'Kiek pasislenka turinys per vieną pelės ratuko spragtelėjimą';

  @override
  String get mediaDetailsAndSpoilers =>
      'Medijos išsami informacija ir siužeto atskleidimai';

  @override
  String get openTrailersExternally =>
      'Atidaryti anonsus išorinėje programėlėje';

  @override
  String get openTrailersExternallySubtitle =>
      'Anonsai atidaromi YouTube programėlėje arba naršyklėje vietoj integruoto leistuvo';

  @override
  String get hideDetailsMediaDescription => 'Slėpti medijos aprašymą';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Slėpti filmo ar epizodo aprašomąjį tekstą.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Perjungti medijos aprašymo matomumą';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Slėpti medijos aprašymus įvairiuose informacijos puslapiuose.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Medijos aprašymo matomumas';

  @override
  String get hideMediaDescriptionMovie => 'Filmų puslapiai';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Slėpti aprašymus filmų informacijos puslapiuose';

  @override
  String get hideMediaDescriptionShow => 'Serialų puslapiai';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Slėpti aprašymus serialų informacijos puslapiuose';

  @override
  String get hideMediaDescriptionSeason => 'Sezonų puslapiai';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Slėpti aprašymus sezonų informacijos puslapiuose';

  @override
  String get hideMediaDescriptionEpisode => 'Epizodų puslapiai';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Slėpti aprašymus epizodų informacijos puslapiuose, sezonų epizodų sąrašuose ir leistuvo šoniniame meniu';

  @override
  String get hideMediaDescriptionBoxSet => 'Kolekcijų puslapiai';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Slėpti aprašymus kolekcijų ir rinkinių puslapiuose';

  @override
  String get detailUseSeriesThumbnails => 'Naudoti serialo miniatiūras';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Classic išsamios informacijos puslapyje visas miniatiūras pakeisti serialo miniatiūra';

  @override
  String get minimalistEpisodeDetails =>
      'Minimalist epizodo išsami informacija';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Rodyti kiekvieno epizodo aprašymą, trukmę ir eigą Minimalist stiliaus epizodų kortelėse.';

  @override
  String get hideHomeMediaDescription => 'Slėpti medijos aprašymą';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Slėpti filmo ar epizodo aprašomąjį tekstą.';

  @override
  String get hideHomeWatchProgress => 'Slėpti žiūrėjimo eigą';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Slėpti eigos juostą plakatuose, kuriuos jau pradėjote žiūrėti.';

  @override
  String get hideHomeUnwatchedCount => 'Slėpti neperžiūrėtų epizodų skaičių';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Slėpti ženklelį, rodantį, kiek epizodų liko pažiūrėti.';

  @override
  String get continueWatchingAndNextUpHeader => 'Žiūrėti toliau ir „Kitas“';

  @override
  String get setupSkip => 'Praleisti sąranką';

  @override
  String get setupNavbarQuestion => 'Kur turėtų būti navigacijos juosta?';

  @override
  String get setupMediaBarQuestion =>
      'Kaip turėtų atrodyti jūsų pagrindinio ekrano viršus?';

  @override
  String get setupHomeRowsQuestion => 'Kaip turėtų atrodyti jūsų eilutės?';

  @override
  String get setupDetailQuestion =>
      'Kaip turėtų atrodyti filmas ar serialas, kai jį atidarote?';

  @override
  String get setupTourQuestion => 'Viskas paruošta. Štai kas dar čia yra.';

  @override
  String get setupPlaybackLanguages => 'Atkūrimo kalbos';

  @override
  String get setupOptional => 'Neprivaloma';

  @override
  String get setupStyleClassic => 'Classic';

  @override
  String get setupStyleModern => 'Modern';

  @override
  String get setupRowsClassicHint =>
      'Kompaktiškas. Daugiau eilučių ekrane vienu metu.';

  @override
  String get setupRowsModernHint =>
      'Didesnės kortelės su pavadinimais po jomis.';

  @override
  String get setupRowsCarouselHint =>
      'Plakatai su dideliu išsamios informacijos skydeliu apačioje.';

  @override
  String get setupDetailClassicHint => 'Viskas centruota vienoje krūvoje.';

  @override
  String get setupDetailModernHint =>
      'Kinematografiškas, su skirtukais aktoriams ir priedams.';

  @override
  String get setupStyleSpotlight => 'Spotlight';

  @override
  String get setupDetailSpotlightHint =>
      'Pirmiausia – pagrindinis vaizdas, o aktoriai ir priedai – iškylančiose kortelėse.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Viso ekrano vaizdas su skiltimis viena po kitos vietoj skirtukų.';

  @override
  String get setupStyleMinimalist => 'Minimalist';

  @override
  String get setupDetailMinimalistHint =>
      'Iliustracija, vienas atkūrimo mygtukas ir epizodai.';

  @override
  String get setupStyleStage => 'Stage';

  @override
  String get setupDetailStageHint =>
      'Plakatas priekyje, po juo paleidimo mygtukas, o šalia jo išsami informacija.';

  @override
  String get setupStylePremiere => 'Premiere';

  @override
  String get setupDetailPremiereHint =>
      'Pavadinimas per vidurį virš viso ekrano fono, o visa kita – žemiau puslapyje.';

  @override
  String get setupStyleQuickLook => 'Quick Look';

  @override
  String get setupDetailQuickLookHint =>
      'Šoninis skydelis virš ekrano, kuriame buvote, su atkūrimo mygtuku ir svarbiausiais veiksmais; pilnas puslapis yra vienu paspaudimu toliau.';

  @override
  String get setupStyleFrost => 'Frost';

  @override
  String get setupDetailFrostHint =>
      'Pavadinimas stikliniame lange virš neryškaus paveikslėlio, o po mygtukais skirtukai.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Šviečiantys skirtukai virš pavadinimo, bilieto formos paleidimo mygtukas ir atskiri skirtukai kiekvienai puslapio daliai.';

  @override
  String get marqueeNowShowing => 'Dabar rodoma';

  @override
  String get marqueeDirectorsWriters => 'Režisieriai ir scenaristai';

  @override
  String get marqueePartOf => 'Dalis';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Tiesioginis paleidimas šiame įrenginyje';

  @override
  String get marqueeEpisodeDetails => 'Epizodo išsami informacija';

  @override
  String get marqueeOpenSeason => 'Atidaryti sezoną';

  @override
  String get marqueeNowReading => 'Dabar skaitoma';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, knyga $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return '$number skyrius iš $count';
  }

  @override
  String get marqueePerson => 'Asmuo';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pavadinimų',
      few: '$count pavadinimuose',
      one: '$count pavadinime',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Greitai pasirodys';

  @override
  String get marqueeNotInLibrary => 'Nėra jūsų bibliotekoje';

  @override
  String marqueeRequestedOn(String date) {
    return 'Pateikta užklausa $date';
  }

  @override
  String get marqueeArtist => 'Atlikėjas';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementų',
      few: '$count elementai',
      one: '$count elementas',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmų',
      few: '$count filmai',
      one: '$count filmas',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position iš $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count jūsų bibliotekoje';
  }

  @override
  String get marqueeDirectPlayNo => 'Perkoduojama šiame įrenginyje';

  @override
  String get setupNavbarStyleQuestion => 'Kaip turėtų atrodyti apatinė juosta?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Kaip turėtų atrodyti viršutinė juosta?';

  @override
  String get setupSidebarStyleQuestion => 'Kaip turėtų atrodyti šoninė juosta?';

  @override
  String get setupNavbarStyleDockHint =>
      'Plaukiojanti kapsulė su užrašais po kiekvienu skirtuku.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Paieška gauna savo mygtuką, o juosta slenkant sumažėja.';

  @override
  String get setupNavbarStyleStripHint =>
      'Viso pločio juosta palei apatinį kraštą.';

  @override
  String get setupPickALook => 'Pasirinkite išvaizdą';

  @override
  String get setupTourMoreHeader => 'Daugiau parinkčių rasite nustatymuose';

  @override
  String get setupTourBulletRequests => 'Seerr užklausos';

  @override
  String get setupTourBulletThemes => 'Pasirinktinės temos';

  @override
  String get setupTourBulletDownloads => 'Atsisiuntimai neprisijungus';

  @override
  String get setupTourBulletMore => 'Ir dar daugiau';

  @override
  String setupStepOf(int current, int total) {
    return 'Žingsnis $current iš $total';
  }

  @override
  String get setupCurrent => 'Dabartinis';

  @override
  String get setupMoonbaseTitle => 'Pridėti Moonbase prie jūsų serverį';

  @override
  String get setupMoonbaseHint =>
      'Nemokamas serverio papildinys, atrakinantis daugiau Moonfin galimybių';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase yra nemokamas ir veikia jūsų serveryje. Su juo Moonfin gauna:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Įdiegti gali tik serverio administratorius. Nusiųskite jam šią nuorodą.';

  @override
  String get setupMoonbaseManualSteps =>
      'Norint įdiegti, serveryje reikės atlikti kelis veiksmus. Visi jie pateikti šioje nuorodoje.';

  @override
  String get setupMoonbaseInstalling => 'Diegiamas Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase įdiegtas. Jis įsijungs perkrovus serverį, todėl šiuo metu vykstantis atkūrimas bus sustabdytas.';

  @override
  String get setupMoonbaseRestarting =>
      'Serveris paleidžiamas iš naujo. Moonbase įsijungs, kai tik jis vėl veiks.';

  @override
  String get moonbaseFeatureSync =>
      'Nustatymai sinchronizuojami visuose jūsų įrenginiuose';

  @override
  String get moonbaseFeatureRatings =>
      'Papildomi įvertinimai ir TMDB apžvalgos';

  @override
  String get moonbaseFeatureRows =>
      'Pasirinktinės eilutės iš jūsų mėgstamų sąrašų';

  @override
  String get moonbaseFeatureGames =>
      'Retro žaidimai su sinchronizuotais išsaugojimais';

  @override
  String get moonbaseFeatureCalendar => 'Kalendorius: kas pasirodys netrukus';

  @override
  String get moonbaseFeatureCollections =>
      'Jūsų pasirinkta kiekvienos kolekcijos tvarka';

  @override
  String get moonbaseFeatureMessages =>
      'Žinutės iš jūsų serverio administratoriaus';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Nepavyko įdiegti Moonbase. $error';
  }

  @override
  String get setupTvHint =>
      'Aukštyn ir žemyn – peržiūrėti · OK – pasirinkti · Du kartus atgal – praleisti';

  @override
  String get setupNavbarTopHint => 'Skirtukai ekrano viršuje.';

  @override
  String get setupNavbarLeftHint => 'Siaura piktogramų juosta kairėje pusėje.';

  @override
  String get setupNavbarBottomHint =>
      'Skirtukai palei apatinį kraštą, lengvai pasiekiami nykščiu.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Didelė iliustracija, ant kurios uždėtas pavadinimas, išsami informacija ir aprašas.';

  @override
  String get setupMediaBarMakdHint =>
      'Didelė iliustracija, kurioje pagrindinę vietą užima didelis pavadinimo logotipas.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Elementai sudėti kaip knygos lentynoje – nugarėlėmis į išorę, o pasirinktas atsuktas viršeliu į priekį.';

  @override
  String get setupMediaBarGalleryHint =>
      'Išskleistas pristatomas turinys, o šalia jo išsirikiuoti kiti.';

  @override
  String get setupMediaBarBannerHint =>
      'Žemesnė reklaminė juosta virš eilučių, kad ekrane tilptų daugiau eilučių.';

  @override
  String get setupMediaBarAyaHint =>
      'Iliustracija įrėmintame skydelyje, o tiesiai po ja – jūsų medijos eilutės.';

  @override
  String get setupMediaBarOffHint =>
      'Nėra išskirtos srities. Įėjus patenkama tiesiai į jūsų medijos eilutes.';

  @override
  String get runSetupAgain => 'Paleisti sąranką iš naujo';

  @override
  String get serverMessages => 'Žinutės';

  @override
  String get serverMessagesEmpty => 'Iš jūsų serverio dar nėra jokių žinučių';

  @override
  String get serverMessagesMarkAllRead => 'Pažymėti visas kaip perskaitytas';

  @override
  String get serverMessagesShowButton => 'Rodyti „Žinutės“ mygtuką';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Prideda mygtuką į meniu serverio administratoriaus siunčiamoms žinutėms';

  @override
  String get showBookDiscoverTab =>
      'Rodyti knygų bibliotekos skirtuką „Atrasti“';

  @override
  String get showBookDiscoverTabDescription =>
      'Naršykite Open Library ir LibriVox kūrinius savo knygų ir audioknygų bibliotekose';

  @override
  String get bookFoldersAsSeries => 'Laikyti knygų aplankus serijomis';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Aplankus su knygomis laikyti knygų serijomis, o ne remtis atskirų knygų metaduomenimis';

  @override
  String get autoDownloadNewEpisodes =>
      'Automatiškai atsisiųsti naujus epizodus';

  @override
  String get autoDownloadStop => 'Sustabdyti automatinį atsisiuntimą';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Atsisiunčia naujus epizodus, ne daugiau kaip $count nežiūrėtų',
      few: 'Atsisiunčia naujus epizodus, ne daugiau kaip $count nežiūrėtus',
      one: 'Atsisiunčia naujus epizodus, ne daugiau kaip $count nežiūrėtą',
      zero: 'Atsisiunčia kiekvieną naują epizodą',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Įjungta • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Perkoduotos kokybės failai atsisiunčiami tik tada, kai Moonfin atidaryta. Originalios kokybės failai atsisiunčiami ir fone.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Perkoduotų atsisiuntimų negalima tęsti po pertraukimo – jie pradedami iš naujo. Originalios kokybės atsisiuntimus galima tęsti.';

  @override
  String get autoDownloadForegroundOnly =>
      'Atsisiunčiama tik tada, kai Moonfin atidaryta';

  @override
  String get autoDownloadQualityTitle => 'Automatinio atsisiuntimo kokybė';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Automatinis atsisiuntimas įjungtas: $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Automatinis atsisiuntimas sustabdytas: $title';
  }

  @override
  String get smartDownloadsSection => 'Išmanieji atsisiuntimai';

  @override
  String get smartDownloadsEnable => 'Atsisiųsti kitus epizodus';

  @override
  String get smartDownloadsEnableDescription =>
      'Kai baigiate žiūrėti epizodą bet kuriame įrenginyje, Moonfin atsisiunčia kitus epizodus. Atsisiųsti epizodai ištrinami, kai juos peržiūrite.';

  @override
  String get smartDownloadsKeepReady =>
      'Epizodai, kuriuos reikia laikyti atsisiųstus';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Palieka atsisiųstus kitus $count epizodų',
      few: 'Palieka atsisiųstus kitus $count epizodus',
      one: 'Palieka atsisiųstą kitą $count epizodą',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Jau atsisiųsti epizodai lieka jūsų įrenginyje. Naujas skaičius taikomas būsimiems atsisiuntimams.';

  @override
  String get autoDownloadSection => 'Automatiniai atsisiuntimai';

  @override
  String get autoDownloadEnable => 'Įjungti automatinius atsisiuntimus';

  @override
  String get autoDownloadEnableSubtitle =>
      'Atsisiunčia naujus jūsų sekamų serialų epizodus. Jau esamus epizodus vis tiek galima atsisiųsti rankiniu būdu.';

  @override
  String get autoDownloadKeepUnwatched => 'Palikti nežiūrėtus epizodus';

  @override
  String get autoDownloadKeepAll => 'Visi';

  @override
  String get autoDownloadDelete => 'Ištrinti atsisiųstus epizodus';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Kada pašalinti jūsų sekamų serialų atsisiųstus epizodus, kai juos peržiūrite';

  @override
  String get removeWatchedDownloads => 'Pašalinti peržiūrėtus atsisiuntimus';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Kada pašalinti pačių atsisiųstus epizodus ir filmus. Pašalinami tik tie, kuriuos peržiūrite įjungę šią parinktį';

  @override
  String get removeWatchedAsk => 'Klausti';

  @override
  String get deleteFinishedDownloadTitle => 'Ištrinti šį atsisiuntimą?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Baigėte žiūrėti „$title“. Ištrinkite atsisiuntimą, kad atlaisvintumėte vietos, arba palikite jį – daugiau neklausime.';
  }

  @override
  String get notNow => 'Ne dabar';

  @override
  String get keepDownloaded => 'Palikti atsisiųstą';

  @override
  String get keepDownloadedSubtitle =>
      'Niekada nepašalinti automatiškai po peržiūros';

  @override
  String get autoDownloadDeleteNever => 'Niekada';

  @override
  String get autoDownloadDeleteImmediately => 'Iš karto po peržiūros';

  @override
  String get autoDownloadDeleteAfterDay => '1 diena po žiūrėjimo';

  @override
  String get autoDownloadDeleteAfterWeek => 'Praėjus 1 savaitei po peržiūros';

  @override
  String get autoDownloadBackgroundRefresh => 'Tikrinti fone';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Leisti sistemai periodiškai tikrinti, ar yra naujų epizodų, kai Moonfin uždaryta';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Programėlei Moonfin išjungtas foninis programų atnaujinimas. Įjunkite jį iOS nustatymuose.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Android nustatymuose programėlei Moonfin apribotas naudojimas fone.';

  @override
  String get autoDownloadCheckNow => 'Tikrinti dabar';

  @override
  String get autoDownloadChecking => 'Tikrinama...';

  @override
  String get autoDownloadNeverChecked => 'Dar netikrinta';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued epizodų įtraukta į eilę',
      few: '$queued epizodai įtraukti į eilę',
      one: '$queued epizodas įtrauktas į eilę',
      zero: 'nieko naujo',
    );
    return 'Paskutinis patikrinimas $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Paskutinis patikrinimas ($when) nepavyko: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Sekami serialai';

  @override
  String get autoDownloadNoSubscriptions =>
      'Atidarykite serialą ir atsisiuntimo meniu pasirinkite „Automatiškai atsisiųsti naujus epizodus“';

  @override
  String get autoDownloadRemove => 'Nebesekti';

  @override
  String get autoDownloadStorageFull => 'Nepakanka vietos saugykloje';

  @override
  String get autoDownloadWaitingForWifi => 'Laukiama Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Atsisiunčiama';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Atsisiunčiama ($done/$total)';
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
      other: 'Atsisiuntimų baigti',
      few: 'Atsisiuntimai baigti',
      one: 'Atsisiuntimas baigtas',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '„$name“ išsaugota žiūrėjimui neprisijungus';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementų išsaugota neprisijungus',
      few: '$count elementai išsaugoti neprisijungus',
      one: '$count elementas išsaugotas neprisijungus',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizodų',
      few: '$count epizodai',
      one: '$count epizodas',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Atsisiuntimas nepavyko';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Serverio žinutė';

  @override
  String get serverMessagesNotificationReceived => 'Žinutė gauta';

  @override
  String get downloadStorageLimitReached =>
      'Pasiektas saugyklos limitas. Atlaisvinkite vietos arba padidinkite limitą.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Nepakanka vietos: reikia $needed, laisva – $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Nepakanka vietos naujiems epizodams';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizodų laukia vietos.',
      few: '$count epizodai laukia vietos.',
      one: '$count epizodas laukia vietos.',
    );
    return '$_temp0 Atlaisvinkite vietos arba padidinkite atsisiuntimo limitą.';
  }

  @override
  String get pageTransitions => 'Puslapių perėjimai';

  @override
  String get pageTransitionsSubtitle =>
      'Koreguoja išblukimo trukmę pereinant tarp puslapių';

  @override
  String get navigationSpeed => 'Naršymo greitis';

  @override
  String get navigationSpeedSubtitle =>
      'Koreguoja, kaip greitai žymeklis juda tarp elementų ir eilučių';

  @override
  String get modernCardsTransitionSpeed => 'Modern kortelių perėjimo greitis';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Koreguoja animacijos greitį, kai išplečiamos pasirinktos Modern stiliaus kortelės';

  @override
  String get animationSpeedExtraSlow => 'Ypač lėtas';

  @override
  String get animationSpeedSlow => 'Lėtas';

  @override
  String get animationSpeedMedium => 'Vidutinis';

  @override
  String get animationSpeedFast => 'Greitas';

  @override
  String get animationSpeedOff => 'Išjungta';

  @override
  String get pageTransitionFadeNone => 'Be išblukimo';

  @override
  String get pageTransitionFadeShort => 'Trumpas išblukimas';

  @override
  String get pageTransitionFadeMedium => 'Vidutinis išblukimas';

  @override
  String get pageTransitionFadeLong => 'Ilgas išblukimas';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Jutiklinio paviršiaus braukimo jautrumas';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Kiek pasislenka pasirinkimo žymėjimas po kiekvieno braukimo Siri Remote jutikliniu paviršiumi';

  @override
  String get appleTvHomeScreen => 'Apple TV pagrindinis ekranas';

  @override
  String get topShelf => 'Viršutinė lentyna';

  @override
  String get topShelfDescription =>
      'Ką Apple TV pagrindinis ekranas rodo virš Moonfin piktogramos, kai ji pasirinkta. Šis nustatymas taikomas tik šiame įrenginyje.';

  @override
  String get topShelfLatestMedia => 'Naujausias turinys';

  @override
  String get topShelfAppBanner => 'Moonfin viršelio juosta';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Atitraukti vaizdą nuo Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Horizontalioje padėtyje kameros išpjova dengia vieną ekrano kraštą. Ši parinktis atitraukia vaizdą nuo jos – tai pastebima tik žiūrint pakankamai platų vaizdo įrašą.';

  @override
  String get bottomNavbarStyle => 'Apatinės juostos stilius';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Split';

  @override
  String get bottomNavbarStyleStrip => 'Strip';

  @override
  String get bottomNavbarTabs => 'Apatinės juostos skirtukai';

  @override
  String get bottomNavbarTabsDescription =>
      'Prisekite iki 3 skirtukų tarp „Pagrindinis“ ir „Jūs“. Visa kita rasite apatinės naršymo juostos centre.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automatinis';

  @override
  String get bottomNavbarTabsPinned => 'Prisegta';

  @override
  String get bottomNavbarTabsAvailable => 'Pasiekiama';

  @override
  String get bottomNavbarTabsReset => 'Atstatyti į automatinį';

  @override
  String get bottomNavbarTabsLimit =>
      'Galite prisegti iki 3 skirtukų. Pašalinkite vieną, kad prisegtumėte kitą.';

  @override
  String get bottomNavbarTabTurnedOff => 'Išjungta skiltyje „Mygtukai“';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Naudojant Split stilių, mygtukas „Paieška“ visada rodomas atskirai.';

  @override
  String get bottomNavbarButtonsNote =>
      'Tai nulemia, kas rodoma apatinėje navigacijos juostoje centre ir kuriuos skirtukus galite prisegti prie apatinės juostos. Skirtukai, kurie jau yra juostoje, čia nerodomi.';

  @override
  String get navYou => 'Jūs';

  @override
  String get cinemaSkipPrerolls => 'Kino režimo praleidimo mygtukas';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Rodyti mygtuką „Praleisti“ kino teatro režimo anonsų, reklamų ir kitų įžangų metu.';

  @override
  String get detailsPage => 'Išsamios informacijos puslapis';

  @override
  String get storageAndDownloads => 'Saugykla ir atsisiuntimai';

  @override
  String get integrations => 'Integracijos';

  @override
  String get settingsSync => 'Nustatymų sinchronizavimas';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase papildinio sinchronizavimas ir tinkinimo profiliai';

  @override
  String get navigationBar => 'Navigacijos juosta';

  @override
  String get homeRows => 'Eilutės';

  @override
  String get arrangeRows => 'Tvarkyti eilutes';

  @override
  String get arrangeRowsSubtitle =>
      'Įjunkite arba išjunkite eilutes ir perkelkite jas mygtukais „Kairėn“ ir „Dešinėn“';

  @override
  String get homeRowsSubtitle =>
      'Įjunkite arba išjunkite eilutes ir keiskite jų tvarką';

  @override
  String get rowOptions => 'Eilučių parinktys';

  @override
  String get rowOptionsSubtitle => 'Kiekvienos eilutės rikiavimas ir turinys';

  @override
  String get imageTypePerRow => 'Paveikslėlio tipas pagal eilutę';

  @override
  String get externalSources => 'Išoriniai šaltiniai';

  @override
  String get qualityAndDecoding => 'Kokybė ir dekodavimas';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bitų sparta, raiška, dekodavimas, HDR ir Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Praleidimas ir automatinis paleidimas';

  @override
  String get advancedPlayback => 'Išplėstinės atkūrimo parinktys';

  @override
  String get advancedPlaybackSubtitle =>
      'Leistuvo nukreipimas, išoriniai leistuvai ir mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Atidaryti išoriniame leistuve';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Perkoduotas srautas: aukšta kokybė (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Perkoduotas srautas: vidutinė kokybė (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Perkoduotas srautas: žema kokybė (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Prisijungimas, PIN kodas, vaikų režimas, tėvų kontrolė ir nustatymų sinchronizavimas';

  @override
  String get settingsGeneralSubtitle => 'Kalba, laikrodis, įvestis ir našumas';

  @override
  String get settingsAppearanceSubtitle =>
      'Naršymas, pagrindinis ekranas, bibliotekos, išsamios informacijos puslapis ir temos';

  @override
  String get settingsHomeScreenSubtitle =>
      'Eilutės, medijos juosta, išvaizda ir išoriniai šaltiniai';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Bibliotekų matomumas, tvarka ir puslapiai';

  @override
  String get settingsDetailsPageSubtitle =>
      'Išdėstymas, mygtukai, skiltys, įvertinimai ir teminė muzika';

  @override
  String get settingsPlaybackSubtitle =>
      'Leistuvas, kokybė, garsas, subtitrai, praleidimas ir bendros peržiūros';

  @override
  String get settingsStorageSubtitle =>
      'Atsisiuntimai, saugojimo vieta ir paveikslėlių talpykla';

  @override
  String get settingsServicesSubtitle => 'Seerr ir pasiekimų ženkliukai';

  @override
  String get settingsSignInSection => 'Prisijungti';

  @override
  String get settingsFamilySection => 'Šeima';

  @override
  String get settingsServersSection => 'Serveriai';

  @override
  String get settingsLanguageSection => 'Kalba';

  @override
  String get settingsInputSection => 'Įvestis';

  @override
  String get settingsMotionSection => 'Judėjimas';

  @override
  String get settingsContentsSection => 'Turinys';

  @override
  String get settingsLooksSection => 'Išvaizda';

  @override
  String get settingsAudioAndSubtitlesSection => 'Garsas ir subtitrai';

  @override
  String get settingsSkippingAndQueueSection => 'Praleidimas ir eilė';

  @override
  String get settingsWatchTogetherSection => 'Bendri žiūrėjimai';

  @override
  String get settingsAdvancedSection => 'Pažengusiems';

  @override
  String get settingsDecodingAndRenderingSection =>
      'Dekodavimas ir atvaizdavimas';

  @override
  String get settingsAudioStreamSection => 'Garso srautas';

  @override
  String get settingsAudioOutputSection => 'Garso išvestis';

  @override
  String get settingsPassthroughSettingsSection =>
      'Tiesioginio perdavimo nustatymai';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Seerr pagrindinio puslapio eilutės';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Išsaugotos pasirinktinės pagrindinio ekrano eilutės';

  @override
  String get settingsRewatchSection => 'Žiūrėti dar kartą';

  @override
  String get favoritesSwitchViewSection => 'Perjungti rodinį';

  @override
  String get playerSettingsSubtitle =>
      'Valdikliai, prasukimas, leistuvo mygtukai ir „trickplay“';

  @override
  String get siloPasswordChangeTitle => 'Pasirinkite naują slaptažodį';

  @override
  String get siloPasswordChangeMessage =>
      'Šiai paskyrai nustatytas laikinas slaptažodis. Norėdami baigti prisijungimą, pasirinkite naują.';

  @override
  String get siloPasswordChangeNew => 'Naujas slaptažodis';

  @override
  String get siloPasswordChangeConfirm => 'Patvirtinkite naują slaptažodį';

  @override
  String get siloPasswordChangeSubmit => 'Pakeisti slaptažodį';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Naudokite bent $count simbolių',
      few: 'Naudokite bent $count simbolius',
      one: 'Naudokite bent $count simbolį',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Šis slaptažodis per ilgas';

  @override
  String get siloPasswordChangeMismatch => 'Slaptažodžiai nesutampa';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Pasirinkite kitokį slaptažodį nei laikinasis';

  @override
  String get siloPasswordChangeFailed =>
      'Nepavyko pakeisti slaptažodžio. Bandykite dar kartą.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Šiai paskyrai nustatytas laikinas slaptažodis, tačiau šis serveris neleidžia jo pakeisti čia. Pakeiskite jį Silo žiniatinklio programėlėje ir prisijunkite iš naujo.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Jūsų slaptažodis pakeistas. Prisijunkite naudodami naują slaptažodį.';

  @override
  String get siloServerRowSubtitle => 'Iš jūsų serverio';

  @override
  String get playlistSortReleaseDate => 'Išleidimo data';

  @override
  String get playlistSortCriticRating => 'Kritikų įvertinimas';

  @override
  String get playlistSortRuntime => 'Trukmė';

  @override
  String get playlistSortLastPlayed => 'Paskutiniai paleisti';

  @override
  String get playlistSortPlayCount => 'Paleidimų skaičius';

  @override
  String get playlistSortRandom => 'Atsitiktinis';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktyvių',
      few: '$count aktyvūs',
      one: '$count aktyvus',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Nėra takelių, atitinkančių aktyvius filtrus';

  @override
  String get librarySortPlaylistOrder => 'Grojaraščio tvarka';

  @override
  String get librarySortDateAdded => 'Pridėjimo data';

  @override
  String get librarySortDateEpisodeAdded => 'Epizodo pridėjimo data';

  @override
  String get librarySortParentalRating => 'Amžiaus cenzas';

  @override
  String get librarySortMyRating => 'Mano įvertinimas';

  @override
  String get librarySortAlbumArtist => 'Albumo atlikėjas';

  @override
  String get librarySortAlbum => 'Albumas';

  @override
  String get librarySortArtist => 'Atlikėjas';

  @override
  String get librarySortTrackNumber => 'Takelio numeris';

  @override
  String get librarySortGenre => 'Žanras';

  @override
  String get librarySortFoldersFirst => 'Pirmiausia aplankai';

  @override
  String get librarySortLength => 'Trukmė';

  @override
  String get homeScreenBackdrop => 'Pagrindinio ekrano fonas';

  @override
  String get homeScreenBackdropFullScreen => 'Visas ekranas';

  @override
  String get homeScreenBackdropCorner => 'Kampe';

  @override
  String get homeScreenBackdropTop => 'Viršuje';

  @override
  String get detailsScreenBackdrop => 'Išsamios informacijos ekrano fonas';

  @override
  String get shuffleBackdrops => 'Maišyti fono paveikslėlius';

  @override
  String get shuffleBackdropsDescription =>
      'Rodyti fono paveikslėlius serverio arba atsitiktine tvarka';

  @override
  String get backdropDuration => 'Fono paveikslėlio trukmė';

  @override
  String get detailsBackdropSize => 'Fono paveikslėlio dydis';

  @override
  String get detailsBackdropFullScreen => 'Visas ekranas';

  @override
  String get detailsBackdropFit => 'Talpinti';

  @override
  String get libraryBackdrops => 'Bibliotekos fono paveikslėliai';

  @override
  String get playbackInfoChannel => 'Kanalas';

  @override
  String get playbackInfoProgram => 'Programa';

  @override
  String get playbackInfoWhy => 'Priežastis';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Serverio suderinamumo patikra';

  @override
  String get playbackInfoBitrateUnavailable => 'Bitų sparta nepasiekiama';

  @override
  String get playbackInfoQualityLimit => 'Kokybės riba';

  @override
  String get playbackInfoFrameRate => 'Kadrų dažnis';

  @override
  String get playbackInfoDelivery => 'Pateikimas';

  @override
  String get playbackInfoFile => 'Failas';

  @override
  String get playbackInfoTechnical => 'Techninė informacija';

  @override
  String get playbackInfoDevice => 'Įrenginys';

  @override
  String get playbackInfoAudioRoute => 'Garso išvestis';

  @override
  String get playbackInfoSurround51 => '5.1 erdvinis';

  @override
  String get playbackInfoSurround71 => '7.1 erdvinis';

  @override
  String playbackInfoChannelCount(int count) {
    return 'Kanalai: $count';
  }

  @override
  String get playbackInfoBurnedIn => 'Įlieta į vaizdą serveryje';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (originalas $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (konvertuota iš $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, konvertuota iš $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Originalus failas paleidžiamas toks, koks yra.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Serveris perpakuoja failą jo nekonvertuodamas.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Serveris perduoda kanalą jo nekonvertuodamas.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate kadr./sek. ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'srauto antraštė';

  @override
  String get playbackInfoRateSourceMeasured => 'išmatuota';

  @override
  String get playbackInfoRateSourceServer => 'serveris';

  @override
  String get playbackInfoServerFrameRate => 'Serverio kadrų dažnis';

  @override
  String get playbackInfoScan => 'Skleistinė';

  @override
  String get playbackInfoProgressive => 'Progresyvus';

  @override
  String get playbackInfoInterlaced => 'Pakaitinė';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (pasikartojantys laukai)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI išvestis';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Dažnio korekcijos';

  @override
  String get playbackInfoAudioOutput => 'Išvestis';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Tiesioginis perdavimas ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Dekoduota ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Serveris konvertuoja vaizdą, kad šis įrenginys galėtų jį atkurti.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Serveris konvertuoja garsą, kad šis įrenginys galėtų jį atkurti.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Serveris konvertuoja vaizdą ir garsą, kad šis įrenginys galėtų juos atkurti.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Serveris konvertuoja šį failą, kad įrenginys galėtų jį atkurti.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Serveris konvertuoja vaizdą, kad neviršytų transliavimo limito.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Serveris konvertuoja garsą, kad neviršytų transliavimo limito.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Serveris konvertuoja vaizdą ir garsą, kad neviršytų transliavimo limito.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Serveris konvertuoja šį failą, kad neviršytų transliavimo limito.';

  @override
  String get playbackInfoNoteOffline => 'Paleidžiama atsisiųsta kopija.';

  @override
  String get playbackInfoWhyForced =>
      'Perkodavimas priverstinai įjungtas nustatymuose';

  @override
  String get playbackInfoWhyBitrate => 'Bitų sparta viršija transliacijos ribą';

  @override
  String get playbackInfoWhyContainer =>
      'Šis įrenginys negali atkurti šio failo tipo';

  @override
  String get playbackInfoWhyVideo =>
      'Šis įrenginys negali atkurti šio vaizdo formato';

  @override
  String get playbackInfoWhyHdr =>
      'Šis įrenginys negali rodyti šio HDR formato';

  @override
  String get playbackInfoWhyAudio =>
      'Šis įrenginys negali atkurti šio garso formato';

  @override
  String get playbackInfoWhySubtitles => 'Subtitrai įkoduojami į vaizdą';

  @override
  String get playbackInfoWhyOther => 'Failo nepavyko paleisti tiesiogiai';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate viršija $limit srautinio perdavimo ribą';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Šis įrenginys negali atidaryti $container failų';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Šis įrenginys negali atkurti $codec vaizdo';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Serveris negalėjo patvirtinti šio srauto $codec profilio.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Šis įrenginys negali atkurti $codec $profile vaizdo';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Šis įrenginys negali atkurti $codec $level lygio vaizdo';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Šis įrenginys negali atkurti $bits bitų vaizdo';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Šis įrenginys negali atkurti $resolution vaizdo';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Šis įrenginys negali atkurti $fps FPS vaizdo';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Šis įrenginys negali atkurti pakaitinės skleistinės vaizdo';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Šis įrenginys negali atkurti anamorfinio vaizdo įrašo';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Šis įrenginys negali rodyti $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Šis įrenginys negali atkurti $format garso';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Šis įrenginys negali atkurti $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Šis įrenginys negali atkurti $channels garso';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Šis įrenginys negali atkurti $rate kHz garso';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Šis įrenginys negali atkurti $bits bitų garso';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Garso takelis yra atskirame faile';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Šis įrenginys gali atkurti tik pirmąjį garso takelį';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format subtitrai įkoduojami į vaizdą';
  }

  @override
  String get playbackInfoDroppedFrames => 'Praleisti kadrai';

  @override
  String get playFromServer => 'Paleisti iš serverio';

  @override
  String get settingsApplePlayerUi => 'Vaizdo leistuvas';

  @override
  String get settingsApplePlayerUiStandard => 'Standartinis';

  @override
  String get settingsApplePlayerUiNative => 'Savitasis Apple stilius';

  @override
  String get playerTransportPosition => 'Leistuvo mygtukai';

  @override
  String get playerTransportPositionDescription =>
      'Rodyti paleidimo, praleidimo ir prasukimo mygtukus vaizdo viduryje arba apatinėje juostoje';

  @override
  String get playerTransportOnScreen => 'Ekrane';

  @override
  String get playerTransportDocked => 'Prikabintas';

  @override
  String get incompleteRecording => 'Nebaigta';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded iš $expected min.';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Pilna transliacija suplanuota $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Pilna kopija įrašyta $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Pilnos trukmės parodymo nerasta';

  @override
  String get keepAsComplete => 'Palikti kaip baigtą';

  @override
  String get keptAsComplete => 'Pažymėta kaip užbaigta';

  @override
  String get unableToKeepAsComplete => 'Nepavyko pažymėti kaip užbaigtą';

  @override
  String recordPromptTitle(String name) {
    return 'Įrašyti „$name“';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Ši transliacija prasidėjo prieš $minutes minučių, todėl įrašas praleis pradžią.',
      few:
          'Ši transliacija prasidėjo prieš $minutes minutes, todėl įrašas praleis pradžią.',
      one:
          'Ši transliacija prasidėjo prieš $minutes minutę, todėl įrašas praleis pradžią.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Taip pat įrašyti būsimą rodymą, kad būtų gautas pilnas įrašas?';

  @override
  String get recordPromptSearchLater =>
      'Taip pat automatiškai įrašyti būsimą rodymą, kai tik toks bus rastas, kad įrašas būtų pilnas?';

  @override
  String get recordPromptNow => 'Dabar';

  @override
  String get recordPromptLater => 'Būsimas rodymas';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Jau parodyta $minutes min.',
      few: 'Jau parodyta $minutes min.',
      one: 'Jau parodyta $minutes min.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Susieta tik pagal pavadinimą ir aprašymą. Patikrinkite, ar tai ta pati laida.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Aprašymai skiriasi, todėl tai gali būti kita programa.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Tas pats epizodas (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Jau suplanuota įrašyti';

  @override
  String get recordPromptTomorrow => 'Rytoj';

  @override
  String get recordNowOnly => 'Įrašyti tik dabar';

  @override
  String recordNowAnd(String when) {
    return 'Įrašyti dabar ir $when';
  }

  @override
  String get recordNowAndLater => 'Įrašyti dabar ir būsimą transliaciją';

  @override
  String recordOnlyLater(String when) {
    return 'Įrašyti tik $when';
  }

  @override
  String get recordLaterShowingOnly => 'Įrašyti tik būsimą transliaciją';

  @override
  String get laterShowingOnlyRequested => 'Bus įrašoma būsima transliacija.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Nepavyko pateikti būsimo rodymo užklausos, todėl niekas nebus įrašyta.';

  @override
  String get laterShowingRequested =>
      'Įrašymas pradėtas. Būsima transliacija taip pat bus įrašyta.';

  @override
  String get unableToRequestLaterShowing =>
      'Įrašymas pradėtas, bet nepavyko suplanuoti būsimos transliacijos.';

  @override
  String get siloCodeSignIn => 'Prisijungti kodu';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Nuskaitykite QR kodą telefonu arba bet kuriame įrenginyje, kuriame esate prisijungę, eikite adresu $address ir įveskite šį kodą:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Įrenginyje, kuriame esate prisijungę, įveskite šį kodą į „Silo“:';

  @override
  String get siloCodeSignInOpened =>
      'Kodas rastas. Patvirtinkite prisijungimą kitame savo įrenginyje.';

  @override
  String get siloCodeSignInDenied => 'Šis prisijungimas atmestas.';

  @override
  String get siloCodeSignInNewCode => 'Gauti naują kodą';

  @override
  String get siloCodeSignInOff =>
      'Prisijungimas kodu šiame serveryje išjungtas.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Šiai paskyrai nustatytas laikinas slaptažodis. Norėdami jį pakeisti, vieną kartą prisijunkite slaptažodžiu.';

  @override
  String get siloApproveSignIn => 'Patvirtinti prisijungimą';

  @override
  String get siloApproveSignInHint => 'Kitame įrenginyje rodomas kodas';

  @override
  String get siloApproveSignInApprove => 'Patvirtinti';

  @override
  String get siloApproveSignInDone => 'Patvirtinta. Kitas įrenginys jungiasi.';

  @override
  String get siloApproveSignInNoRequest =>
      'Nėra laukiančio prisijungimo su šiuo kodu. Patikrinkite kodą arba gaukite naują kitame įrenginyje.';

  @override
  String get siloNativeOfferTitle => 'Prisijungti prie „Silo“ tiesiogiai?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Šis adresas yra su „Jellyfin“ suderinama $serverName paslauga. „Moonfin“ gali prisijungti prie „Silo“ tiesiogiai adresu $address ir naudoti „Silo“ funkcijas.';
  }

  @override
  String get siloNativeOfferUse => 'Naudoti „Silo“';

  @override
  String get siloNativeOfferKeep => 'Palikti „Jellyfin“';

  @override
  String get siloAppUpdateRequired =>
      'Šiam Silo serveriui reikalinga naujesnė Moonfin versija. Atnaujinkite Moonfin, kad galėtumėte juo naudotis.';

  @override
  String get siloServerUpdateRequired =>
      'Šis Silo serveris per senas šiai Moonfin versijai. Atnaujinkite Silo, kad galėtumėte juo naudotis.';

  @override
  String get siloTooManyAttempts =>
      'Per daug bandymų. Bandykite dar kartą vėliau.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Per daug bandymų. Bandykite dar kartą po $wait.';
  }

  @override
  String get siloServerBusy =>
      'Serveris užimtas arba dar paleidžiamas. Bandykite dar kartą vėliau.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Serveris užimtas arba dar paleidžiamas. Bandykite dar kartą po $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundžių',
      few: '$count sekundės',
      one: '$count sekundė',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minučių',
      few: '$count minutės',
      one: '$count minutė',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Šiame Silo serveryje atkūrimas nepasiekiamas.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Šiam Silo serveriui leisti reikalinga naujesnė Moonfin versija.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Atkūrimas nutrauktas Silo serveryje.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Atkūrimas buvo sustabdytas Silo serveryje.';

  @override
  String siloPinTitle(String name) {
    return 'PIN kodas: $name';
  }

  @override
  String get siloPinHint => 'PIN kodas';

  @override
  String get siloPinUnlock => 'Atrakinti';

  @override
  String get siloPinRemember => 'Prisiminti PIN šiame įrenginyje';

  @override
  String get siloPinWrong => 'Neteisingas PIN kodas.';

  @override
  String get siloPinLocked =>
      'Per daug neteisingai įvestų PIN kodų. Bandykite dar kartą vėliau.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Per daug neteisingai įvestų PIN kodų. Bandykite dar kartą po $wait.';
  }

  @override
  String get siloPinFailed =>
      'Nepavyko patikrinti PIN kodo. Bandykite dar kartą.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anonsų',
      few: '$count anonsai',
      one: '$count anonsas',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Anonsas $number';
  }

  @override
  String get subtitled => 'Su subtitrais';

  @override
  String get rommAccount => '„RomM“ paskyra';

  @override
  String get rommAccountIntro =>
      'Susiekite savo „RomM“ paskyrą, kad galėtumėte žaisti iš savo „RomM“ bibliotekos ir saugoti žaidimų pažangą „RomM“ sistemoje.';

  @override
  String get rommLinkAccount => 'Susieti „RomM“ paskyrą';

  @override
  String get rommLinkInstructions =>
      'Prisijunkite prie „RomM“ ir įveskite šį kodą, kad susietumėte savo paskyrą.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Nuskaitykite QR kodą telefonu arba eikite adresu $url';
  }

  @override
  String get rommOpen => 'Atidaryti „RomM“';

  @override
  String get rommWaitingForApproval =>
      'Laukiama, kol patvirtinsite kodą „RomM“ sistemoje...';

  @override
  String rommLinkedAs(String username) {
    return 'Susieta su $username';
  }

  @override
  String get rommLinked => 'Jūsų „RomM“ paskyra susieta.';

  @override
  String get rommUnlinkNote =>
      'Atsiejus „Moonfin“ nustos naudoti jūsų „RomM“ raktą. Raktas liks „RomM“ sistemoje, kol jį ten pašalinsite iš API prieigos raktų.';

  @override
  String get rommUnlink => 'Atsieti';

  @override
  String get rommLinkExpired =>
      'Kodas nustojo galioti prieš patvirtinimą. Susiekite paskyrą iš naujo, kad gautumėte naują.';

  @override
  String get rommLinkDenied => 'Susiejimas atmestas programoje RomM.';

  @override
  String get rommUnreachable =>
      '„Moonfin“ nepavyko pasiekti „RomM“. Netrukus bandykite dar kartą.';

  @override
  String get rommNotAvailable => 'Šiame serveryje nėra „RomM“ bibliotekos.';

  @override
  String get rommAccountLoadFailed => 'Nepavyko įkelti jūsų „RomM“ paskyros.';

  @override
  String get reviews => 'Apžvalgos';

  @override
  String get detailSectionReviews => 'Apžvalgos';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apžvalgų',
      few: '$count apžvalgos',
      one: '$count apžvalga',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Skaityti TMDB svetainėje';

  @override
  String get addServerButtonSubtitle =>
      'Pagal adresą arba naudojant Plex ar Emby Connect paskyrą';

  @override
  String get addServerChooseHow => 'Pasirinkite, kaip norite prisijungti.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby ar Silo jūsų tinkle arba internete';

  @override
  String get addServerPlexChoice =>
      'Raskite savo Plex serverius prisijungę prie paskyros';

  @override
  String get addServerAddressHelp =>
      'Tas pats adresas, kurį atvertumėte naršyklėje, kartu su prievadu.';

  @override
  String get addServerDetectNote =>
      'Veikia su Jellyfin, Emby ir Silo. Įvedus Plex adresą, atsidarys Plex prisijungimas.';

  @override
  String addServerChecking(String address) {
    return 'Tikrinamas adresas $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Patikrinkite adresą bei prievadą ir įsitikinkite, kad serveris veikia.';

  @override
  String get addServerFound => 'Serveris rastas';

  @override
  String get addServerFoundNote =>
      'Tęskite, kad pasirinktumėte, kas prisijungia.';

  @override
  String get addServerUseDifferentAddress => 'Naudoti kitą adresą';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count atlikėjų',
      few: '$count atlikėjai',
      one: '$count atlikėjas',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dainų',
      few: '$count dainos',
      one: '$count daina',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grojaraščių',
      few: '$count grojaraščiai',
      one: '$count grojaraštis',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paleidimų',
      few: '$count paleidimai',
      one: '$count paleidimas',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Visi atlikėjai';

  @override
  String get libraryZToA => 'Nuo Z iki A';

  @override
  String get musicSortYear => 'Metai';

  @override
  String get musicFilter => 'Filtruoti';

  @override
  String get musicGenreFilterTitle => 'Filtruoti pagal žanrą';

  @override
  String get openAlbum => 'Atidaryti albumą';

  @override
  String get openPlaylist => 'Atidaryti grojaraštį';

  @override
  String get allSongsAToZ => 'Visos dainos nuo A iki Ž';

  @override
  String get musicMix => 'Rinkinys';

  @override
  String get musicMixEverything => 'Viskas';

  @override
  String get musicMixEverythingSubtitle => '300 atsitiktinių dainų';

  @override
  String get mostPlayed => 'Dažniausiai klausomos';

  @override
  String get musicMixMostPlayedSubtitle => 'Jūsų 100 populiariausių';

  @override
  String get musicMixFreshArrivals => 'Naujausi kūriniai';

  @override
  String get musicMixFreshArrivalsSubtitle => 'Naujausios 100 dainų';

  @override
  String get musicMixRediscover => 'Atrasti iš naujo';

  @override
  String get musicMixRediscoverSubtitle =>
      'Mėgstami, kurių pastaruoju metu nežiūrėjote';

  @override
  String get musicSortMostAlbums => 'Daugiausia albumų';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Knyga $index iš $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mėgstamų',
      few: '$count mėgstami',
      one: '$count mėgstamas',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Nuo Z iki A';

  @override
  String get bookSortMostTitles => 'Daugiausia leidinių';

  @override
  String get bookSurpriseMe => 'Nustebink mane';

  @override
  String get bookShuffleAudiobooks => 'Maišyti audioknygas';

  @override
  String get bookStartReading => 'Pradėti skaityti';

  @override
  String get bookOtherBooks => 'Kitos knygos';

  @override
  String get bookDiscoverSearchBooks => 'Ieškoti Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Ieškoti LibriVox';

  @override
  String get bookDiscoverFeatured => 'Rekomenduojama';

  @override
  String get bookReaderControlsAutoHide => 'Valdikliai slepiasi automatiškai';

  @override
  String get bookReaderControlsStayVisible => 'Valdikliai lieka matomi';

  @override
  String get settingsLivePreview => 'Tiesioginė peržiūra';

  @override
  String get settingsHide => 'Slėpti nustatymus';

  @override
  String get settingsShow => 'Rodyti nustatymus';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Rodoma „$screen“ peržiūroje';
  }

  @override
  String get settingsPreviewNotShown => 'Nerodoma tiesioginėje peržiūroje';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Albumai, atlikėjai ir garso grojaraščiai yra išjungti. Norėdami rodyti kurį nors iš jų, eikite į „Eilutės“, skiltyje „$disabled“ atverkite „$group“ ir jį įjunkite.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Norėdami pagrindiniame ekrane matyti albumus, atlikėjus ar garso grojaraščius, pirmiausia įjunkite „$setting“. Tada eikite į „Eilutės“, skiltyje „$disabled“ atverkite „$group“ ir vieną įjunkite.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Eilutė „Kolekcijos“ išjungta. Norėdami ją rodyti, eikite į „Eilutės“, skiltyje „$disabled“ atverkite „$group“ ir įjunkite.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Norėdami pagrindiniame ekrane matyti eilutę „Kolekcijos“, pirmiausia įjunkite „$setting“. Tada eikite į „Eilutės“, skiltyje „$disabled“ atverkite „$group“ ir įjunkite.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Vaikų režimas slepia šias eilutes pagrindiniame ekrane, todėl šie nustatymai jo nekeičia.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Įjunkite eilutę skiltyje „Eilutės“ (poskyryje „$disabled“)';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Įjunkite „$setting“, tada įjunkite eilutę skiltyje „Eilutės“';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Vaikų režimas neleidžia to rodyti pagrindiniame ekrane';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Nėra muzikos, kurią būtų galima rodyti, todėl pagrindiniame ekrane šios eilutės nerodomos.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Šiose eilutėse nėra ką rodyti, todėl pagrindinis ekranas jų nerodo.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Nėra kolekcijų, kurias būtų galima rodyti, todėl pagrindiniame ekrane ši eilutė nerodoma.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Tai keičia tik vienos kolekcijos eilutes pridėtas eilutes. Kolekcijų eilutės atrodo taip pat.';

  @override
  String get settingsPreviewSaved => 'Išsaugota';

  @override
  String get smartSearch => 'Išmanioji paieška';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Išmanioji paieška per „$seerr“';
  }

  @override
  String get calendar => 'Kalendorius';

  @override
  String get showCalendarButton => 'Rodyti „Kalendorius“ mygtuką';

  @override
  String get showCalendarButtonSubtitle =>
      'Rodyti būsimų epizodų ir filmų kalendorių navigacijos juostoje';

  @override
  String get calendarFullCalendar => 'Visas kalendorius';

  @override
  String get calendarUpcoming => 'Būsimi';

  @override
  String get calendarRecentlyAired => 'Neseniai parodyta';

  @override
  String get calendarRemindMe => 'Priminti';

  @override
  String get calendarReminderSet => 'Priminimas nustatytas';

  @override
  String get calendarReminderFailed => 'Nepavyko išsaugoti priminimo';

  @override
  String get calendarReadyToWatch => 'Paruošta žiūrėti';

  @override
  String get calendarComingUpThisWeek => 'Artėja šią savaitę';

  @override
  String get calendarNothingUpcoming => 'Nieko nenumatyta';

  @override
  String get calendarNothingRecent => 'Pastaruoju metu nieko nerodyta';

  @override
  String get calendarEmptyDay => 'Šią dieną nieko nėra';

  @override
  String get calendarStartsIn => 'Prasidės po';

  @override
  String get calendarUnitDays => 'dienos';

  @override
  String get calendarUnitHours => 'val.';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day $time';
  }

  @override
  String get calendarAllDay => 'Visą dieną';

  @override
  String get calendarBadgeSeriesPremiere => 'Serialo premjera';

  @override
  String get calendarBadgeSeasonPremiere => 'Naujas sezonas';

  @override
  String get calendarBadgeSeasonFinale => 'Finalas';

  @override
  String get calendarBadgeMidseasonFinale => 'Sezono vidurio finalas';

  @override
  String get calendarBadgeSeriesFinale => 'Serialo finalas';

  @override
  String get calendarBadgeNew => 'NAUJAS';

  @override
  String get calendarStatusInLibrary => 'Bibliotekoje';

  @override
  String get calendarNotMonitored => 'Nestebima';

  @override
  String get calendarMovieDetails => 'Filmo išsami informacija';

  @override
  String get calendarProblemAdminsOnly =>
      'Šiame serveryje kalendorius pasiekiamas tik administratoriams.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Administratorius turi prisijungti prie Seerr per Moonfin, kad būtų galima įkelti kalendorių.';

  @override
  String get calendarProblemNotConfigured =>
      'Dar nesusietas joks Sonarr arba Radarr serveris.';

  @override
  String get calendarProblemFailed => 'Nepavyko įkelti kalendoriaus.';

  @override
  String get calendarSettingsSubtitle =>
      'Kalendoriaus stilius, filtrai ir veiksmai';

  @override
  String get calendarSettingsView => 'Žiūrėti';

  @override
  String get calendarSettingsStyle => 'Kalendoriaus stilius';

  @override
  String get calendarSettingsStyleDescription =>
      'Ką atveria mygtukas „Kalendorius“. Abiem atvejais visą mėnesį galima pasiekti vienu paspaudimu.';

  @override
  String get calendarSettingsStyleAgenda => 'Tvarkarašti';

  @override
  String get calendarSettingsStyleCountdown => 'Atgalinis skaičiavimas';

  @override
  String get calendarSettingsWeekStart => 'Savaitės pradžia';

  @override
  String get calendarSettingsWhatShows => 'Kas rodoma';

  @override
  String get calendarSettingsScope => 'Rodyti';

  @override
  String get calendarSettingsScopeDescription =>
      '„Mano serialai“ išsaugo serialus, kuriuos pažymėjote kaip mėgstamus arba pradėjote žiūrėti';

  @override
  String get calendarSettingsScopeEverything => 'Viskas';

  @override
  String get calendarSettingsScopeMyShows => 'Mano serialai';

  @override
  String get calendarSettingsUnmonitored => 'Įtraukti nestebimus';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Taip pat rodyti epizodus ir filmus, kurių Sonarr ir Radarr nėra nustatyti atsisiųsti';

  @override
  String get calendarSettingsSpecials => 'Specialūs pasiūlymai';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      '0 sezono epizodai, pavyzdžiui, papildomi epizodai ir šventiniai specialieji epizodai';

  @override
  String get calendarSettingsBadges => 'Premjerų ir finalų žymės';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Žymėti premjeras, finalus ir naujus sezonus';

  @override
  String get calendarSettingsColorBy => 'Spalvinti pagal';

  @override
  String get calendarSettingsColorByDescription =>
      'Tipas atskiria epizodus nuo filmų. Būsena rodo, kas yra jūsų bibliotekoje, kas netrukus pasirodys, o ko trūksta.';

  @override
  String get calendarSettingsColorByType => 'Tipas';

  @override
  String get calendarSettingsImageType => 'Kortelės paveikslėlis';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Iliustracija „Atgalinis skaičiavimas“ eilutėse';

  @override
  String get calendarSettingsSpoilerSafe => 'Be siužeto atskleidimo';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Slėpti epizodų pavadinimus ir miniatiūras, kuriuos dar nežiūrėjote';

  @override
  String get calendarSettingsActions => 'Veiksmai';

  @override
  String get calendarSettingsSelectAction => 'Elemento pasirinkimas';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Ką atlieka OK arba palietimas pasirinkus elementą, kuris jau yra jūsų bibliotekoje';

  @override
  String get calendarSettingsSelectDetails => 'Atidaryti išsamią informaciją';

  @override
  String get calendarSettingsSelectPlay => 'Paleisti, jei yra bibliotekoje';

  @override
  String get calendarSettingsRequestButton => 'Užklausos mygtukas';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Rodyti Seerr užklausos mygtuką trūkstamiems filmams ir sezonams';

  @override
  String get calendarSettingsReminders => 'Priminimai';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Rodyti mygtuką „Priminti“, kuris siunčia pranešimą, kai kūrinys pasirodo jūsų bibliotekoje';

  @override
  String get calendarRowSeeAll => 'Kortelė „Žiūrėti viską“';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Užbaigti artėjančių leidimų eilutes kortele, atidarančia kalendorių';

  @override
  String get showNextAirDate => 'Kito epizodo transliacijos data – pabaigoje';

  @override
  String get showNextAirDateSubtitle =>
      'Kai kito epizodo jūsų bibliotekoje dar nėra, epizodo pabaigos kortelėje nurodoma, kada jis bus rodomas';

  @override
  String get afterHoursTitle => 'Po darbo valandų';

  @override
  String get afterHoursUnlocked => 'Atrakinta „Po darbo valandų“';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dar $count paspaudimų',
      few: 'Dar $count paspaudimai',
      one: 'Dar $count paspaudimas',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dar $count palietimų',
      few: 'Dar $count palietimai',
      one: 'Dar $count palietimas',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Žaisti';

  @override
  String get afterHoursLeaderboards => 'Lyderių lentelės';

  @override
  String get afterHoursTop3 => '3 geriausi';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Rezultatai iš $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Rezultatai šiame įrenginyje';

  @override
  String get afterHoursGameOver => 'Žaidimas baigtas';

  @override
  String afterHoursNewRank(int rank) {
    return 'Naujas #$rank lentelėje';
  }

  @override
  String get afterHoursPlayAgain => 'Žaisti dar kartą';

  @override
  String get afterHoursBackToArcade => 'Atgal į žaidimų automatų salę';

  @override
  String get afterHoursArcade => 'Žaidimų automatų salė';

  @override
  String get afterHoursLandscapeNote => 'Žaidžiant pasukama horizontaliai';

  @override
  String get afterHoursTouch => 'Lietimas';

  @override
  String get afterHoursNewTag => 'NAUJAS';

  @override
  String get afterHoursNoScores => 'Rezultatų dar nėra';

  @override
  String get afterHoursPerfect => 'TOBULA';

  @override
  String get afterHoursBoxSet => 'RINKINYS';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre =>
      'Begalinis bėgimas keičiant gravitaciją';

  @override
  String get afterHoursBufferRunPitch =>
      'Bėgikas iš įkėlimo ekrano pagaliau turi kur bėgti. Dvigubas šuolis ir gravitacija apverčia jį ant lubų.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK – šuolis, ore – apsivertimas. Žemyn – slydimas. Ant lubų aukštyn ir žemyn apsikeičia.';

  @override
  String get afterHoursBufferRunTouch =>
      'Bakstelėkite šokti, dar kartą ore – apsiversti. Braukite į savo pusę – čiuožti.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'Trijų juostų bėgimas';

  @override
  String get afterHoursFastForwardPitch =>
      'Sprintas trimis fojė takais. Peršokite žemas kliūtis ir nepamirškite: spragėsių vežimėliai niekam nesitraukia iš kelio.';

  @override
  String get afterHoursFastForwardRemote =>
      'Aukštyn ir žemyn keičia juostas. OK – šuolis.';

  @override
  String get afterHoursFastForwardTouch =>
      'Braukite aukštyn arba žemyn, kad pakeistumėte taką. Bakstelėkite šuoliui.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Tinklelio šliaužikas';

  @override
  String get afterHoursCableCrawlPitch =>
      'Vairuokite HDMI laidą už TV spintelės ir prijunkite prie signalo. Kiekviena padala jį pailgina.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Rodyklės suka. Kabelis niekada nesustoja.';

  @override
  String get afterHoursCableCrawlTouch => 'Braukite, kad pasuktumėte.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'Vieno mygtuko bokštas';

  @override
  String get afterHoursCaseStackPitch =>
      'Statykite lentynos aukščio Blu-ray dėžučių bokštą – kiekviena iš jūsų bibliotekos. Viskas, kas kyšo už krašto, nupjaunama, tad dėkite jas tiksliai.';

  @override
  String get afterHoursCaseStackRemote => 'OK numeta dėklą.';

  @override
  String get afterHoursCaseStackTouch =>
      'Bakstelėkite bet kur, kad numestumėte.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'Blokų daužiklis';

  @override
  String get afterHoursPixelPurgePitch =>
      'Dėl blogo kodavimo vaizdas pilnas kvadratinių artefaktų, kurie kiekvieną sekundę šiek tiek nusileidžia žemyn. Atmuškite paleidimo mygtuką nuo prasukimo juostos, kad juos pašalintumėte, kol jie nepasiekė juostos.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Kairės ir dešinės rodyklėmis stumdykite slankiklį. Kamuoliukas paleidžiamas pats.';

  @override
  String get afterHoursPixelPurgeTouch =>
      'Vilkite, kad stumdytumėte slankiklį.';

  @override
  String get afterHoursHowToPlay => 'Kaip žaisti';

  @override
  String get afterHoursStart => 'Pradėti';

  @override
  String get afterHoursBackToGame => 'Grįžti į žaidimą';

  @override
  String get afterHoursEnemies => 'Priešai';

  @override
  String get afterHoursObstacles => 'Kliūtys';

  @override
  String get afterHoursPowerups => 'Sustiprinimai';

  @override
  String get afterHoursCastShieldLine => 'Skydas, atlaikantis vieną smūgį.';

  @override
  String get afterHoursCastPointsLine => 'Po 25 taškus.';

  @override
  String get afterHoursCastLagBat => 'Strigimo šikšnosparnis';

  @override
  String get afterHoursCastLagBatLine =>
      'Neria galvos lygyje. Praslyskite po juo.';

  @override
  String get afterHoursCastGremlin => 'Trukdžių gremlinas';

  @override
  String get afterHoursCastGremlinLine =>
      'Šokinėja grindimis ar lubomis link jūsų. Peršokite.';

  @override
  String get afterHoursCastCable => 'Susuktas kabelis';

  @override
  String get afterHoursCastCableLine => 'Žemai ant grindų ar lubų. Peršokite.';

  @override
  String get afterHoursCastBanner => 'Krovimosi ženklas';

  @override
  String get afterHoursCastBannerLine =>
      'Praslyskite po ženklu. Jo stulpas – siena kitoje pusėje.';

  @override
  String get afterHoursCastSkipIntro => 'Praleisti įžangą';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Trys sekundės spurto, griaunančio viską.';

  @override
  String get afterHoursCastPopcorn => 'Spragėsiai';

  @override
  String get afterHoursCastRollingReel => 'Palaida ritė';

  @override
  String get afterHoursCastRollingReelLine =>
      'Rieda jūsų juosta greičiau už jus. Peršokite.';

  @override
  String get afterHoursCastUsher => 'Bilietininkas';

  @override
  String get afterHoursCastUsherLine =>
      'Eina link jūsų ir kartą pakeičia juostą.';

  @override
  String get afterHoursCastVelvetRope => 'Aksominė virvė';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Žema. Peršokite arba keiskite juostą.';

  @override
  String get afterHoursCastPopcornCart => 'Spragėsių vežimėlis';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Per aukštas peršokti. Keiskite juostą.';

  @override
  String get afterHoursCastFrontRowPass => 'Pirmos eilės leidimas';

  @override
  String get afterHoursCastMagnet => 'Magnetas';

  @override
  String get afterHoursCastMagnetLine =>
      'Aštuonias sekundes traukia bilietus iš visų juostų.';

  @override
  String get afterHoursCastTicket => 'Bilietas';

  @override
  String get afterHoursCastBug => 'Trukdžių vabalas';

  @override
  String get afterHoursCastBugLine => 'Klajoja atsitiktinai.';

  @override
  String get afterHoursCastTangle => 'Rezginys';

  @override
  String get afterHoursCastTangleLine => 'Lėtai vejasi jūsų kištuką.';

  @override
  String get afterHoursCastStatic => 'Statiškas';

  @override
  String get afterHoursCastStaticLine =>
      'Miręs langelis. Po vieną kas trečią signalą.';

  @override
  String get afterHoursCastBrick => 'Maitinimo blokas';

  @override
  String get afterHoursCastBrickLine => '2 × 2 blokas kas penktą signalą.';

  @override
  String get afterHoursCastGhost => 'Vaiduoklis';

  @override
  String get afterHoursCastGhostLine =>
      'Penkias sekundes praeinate pro viską, išskyrus kraštą.';

  @override
  String get afterHoursCastSnip => 'Kirpimas';

  @override
  String get afterHoursCastSnipLine =>
      'Perkerpa kabelį pusiau už papildomus taškus.';

  @override
  String get afterHoursCastSignal => 'Signalas';

  @override
  String get afterHoursCastSignalLine => 'Taškai ir dar du segmentai.';

  @override
  String get afterHoursCastShelfCat => 'Lentynos katinas';

  @override
  String get afterHoursCastShelfCatLine =>
      'Pamuša atslenkantį dėklą, tad tas slysta greičiau.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray dėklas';

  @override
  String get afterHoursCastBluCaseLine =>
      'Jūsų bibliotekos kūrinys. Išsikišęs kraštas nukerpamas.';

  @override
  String get afterHoursCastSteelbook => 'Metalinis dėklas';

  @override
  String get afterHoursCastSteelbookLine =>
      'Kas dešimtas dėklas. Slysta daug greičiau.';

  @override
  String get afterHoursCastPerfect => 'Tobulas numetimas';

  @override
  String get afterHoursCastPerfectLine =>
      'Padėkite tiksliai, ir bokštas šiek tiek paplatės.';

  @override
  String get afterHoursCastBoxSet => 'Diskų rinkinys';

  @override
  String get afterHoursCastBoxSetLine =>
      'Trys tobuli numetimai iš eilės smarkiai jį paplatina.';

  @override
  String get afterHoursCastDeadPixel => 'Miręs pikselis';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Krenta iš išvalytų blokų. Pagavus susiaurina laiko juostą.';

  @override
  String get afterHoursCastMacroblock => 'Makroblokas';

  @override
  String get afterHoursCastMacroblockLine => 'Išvalo vienas smūgis.';

  @override
  String get afterHoursCastKeyframe => 'Raktinis kadras';

  @override
  String get afterHoursCastKeyframeLine =>
      'Atlaiko tris smūgius ir numeta sustiprinimą.';

  @override
  String get afterHoursCastHdrLine =>
      'Dvigubai platesnė laiko juosta 8 sekundėms.';

  @override
  String get afterHoursCastBufferNet => 'Buferis';

  @override
  String get afterHoursCastBufferNetLine =>
      'Tinklas po laiko juosta išgelbėja vieną kartą.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Bakstelėkite šokti, ore – apsiversti. Braukite į savo pusę – čiuožti.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Kairė ir dešinė stumdo laiko juostą.';

  @override
  String get remoteMediaNotificationTitle => 'Nuotolinio atkūrimo pranešimas';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Rodyti sistemos medijos valdiklius žiūrint kitame įrenginyje';

  @override
  String get remoteActivityWatching => 'Žiūrima per „Moonfin“';

  @override
  String get remoteActivityListening => 'Klausomasi per „Moonfin“';

  @override
  String get clickpadSeeking => 'Leisti prasukimą spaudžiant jutiklinį skydelį';

  @override
  String get clickpadSeekingDescription =>
      'Kada kairysis ir dešinysis jutiklinio skydelio braukimai prasuka vaizdą. Kitu atveju pirmasis paspaudimas atveria valdiklius.';

  @override
  String get clickpadSeekingControlsVisible => 'Kai valdikliai rodomi';

  @override
  String get clickpadSeekingPausedOnly => 'Tik kai pristabdyta';

  @override
  String get topNavbarStyle => 'Viršutinės juostos stilius';

  @override
  String get topNavbarStyleClassic => 'Classic';

  @override
  String get topNavbarStyleTabline => 'Tabline';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Standartinė juosta';

  @override
  String get topNavbarStyleTablineHint =>
      'Teksto skirtukai su pabraukimu, be kapsulės formos paryškinimo';

  @override
  String get topNavbarStyleAtlasHint =>
      'Skirtukai atidaro skydelį su nuorodomis ir paveikslėliais';

  @override
  String get sidebarStyle => 'Šoninės juostos stilius';

  @override
  String get sidebarStyleClassic => 'Classic';

  @override
  String get sidebarStyleReel => 'Reel';

  @override
  String get sidebarStyleMosaic => 'Mosaic';

  @override
  String get sidebarStyleClassicHint => 'Standartinė šoninė juosta';

  @override
  String get sidebarStyleReelHint => 'Ratas, besisukantis per meniu';

  @override
  String get sidebarStyleMosaicHint =>
      'Skydelis iš plytelių su bibliotekų paveikslėliais';

  @override
  String navContinueIn(String section) {
    return 'Tęsti skiltyje „$section“';
  }

  @override
  String navFeatured(String title) {
    return 'Rekomenduojama: $title';
  }

  @override
  String get navOpenMenu => 'Atidaryti meniu';

  @override
  String get navReelSwipeHint =>
      'Sukite braukdami, pasirinkite bakstelėdami vidurį';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Nes jums patinka $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Nes žiūrėjote';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Nes žiūrėjote „$title“';
  }

  @override
  String get siloSectionForYou => 'Jums';

  @override
  String get siloSectionHiddenGems => 'Neatrasti perlai';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Gerai įvertinti jūsų bibliotekoje';

  @override
  String get siloSectionNextInYourSeries => 'Kitas jūsų serialuose';

  @override
  String get siloSectionPickedFromYourHistory => 'Parinkta pagal jūsų istoriją';

  @override
  String get siloSectionPopularOnServer => 'Populiaru šiame serveryje';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'Patiko panašiems profiliams';

  @override
  String get siloSectionRandomPicks => 'Atsitiktiniai pasirinkimai';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Neseniai pridėtos audioknygos';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Neseniai pridėtos el. knygos';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Neseniai pridėta: $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Neseniai pridėta Manga';

  @override
  String get siloSectionRecentlyAddedMovies => 'Neseniai pridėti filmai';

  @override
  String get siloSectionRecentlyAddedTv => 'Neseniai pridėti serialai';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Neseniai išleistos audioknygos';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'Neseniai išleistos el. knygos';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Neseniai išleisti epizodai bibliotekoje „$library“';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Neseniai išleista: $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Neseniai išleista Manga';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Neseniai išleisti filmai';

  @override
  String get siloSectionRecommendedForYou => 'Rekomenduojama jums';

  @override
  String get siloSectionReturningShows => 'Sugrįžtantys serialai';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Kalėdinė klasika';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Kalėdinės komedijos';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Kalėdos šeimai';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Kalėdų mėgstami';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark Kalėdos';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Kalėdinės romantinės komedijos';

  @override
  String get siloSectionSeasonalEasterFaith => 'Velykų istorijos';

  @override
  String get siloSectionSeasonalEasterFamily => 'Velykiniai filmai';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites => 'Šeimos mėgstami';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Šeimos filmų vakaras';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animuotas Helovinas';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Helovinas šeimai';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Helovyno mėgstami';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Helovino siaubas';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Helovino TV';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Naujųjų metų filmai';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Šeštadienio ryto animaciniai filmukai';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Šeštadienio rytą mėgstami';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90-ųjų šeštadienio rytai';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Airijos kinas';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Airijos TV';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Vasaros kino hitai';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Klasikiniai vasaros filmai';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Vasaros nostalgija';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Padėkos dienos filmai';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Geros nuotaikos mėgstami';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Šv. Valentino dienos mėgstami';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klasikinės meilės istorijos';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Romantinės dramos';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Valentino dienos romantinės komedijos';

  @override
  String get siloSectionSeasonalPicks => 'Sezono pasirinkimai';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Geriausi: $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Geriausi šios dienos pasirinkimai';

  @override
  String get siloSectionTopRated => 'Geriausiai įvertinti';

  @override
  String get siloSectionTopRatedMovies => 'Geriausiai įvertinti filmai';

  @override
  String get siloSectionTopRatedTv => 'Geriausiai įvertinti serialai';

  @override
  String get siloSectionTrendingOnServer => 'Populiariausi serveryje';

  @override
  String get siloSectionTrendingThisWeek => 'Populiariausi šią savaitę';

  @override
  String get recordingsScopeMine => 'Mano';

  @override
  String get recordingsScopeEveryone => 'Visų';

  @override
  String get myRecordings => 'Mano įrašai';

  @override
  String get myRecordingsEmpty => 'Čia bus rodomi jūsų suplanuoti įrašai.';

  @override
  String get addToMyRecordings => 'Pridėti prie „Mano įrašai“';

  @override
  String get addedToMyRecordings => 'Pridėta prie „Mano įrašai“';

  @override
  String get addSeriesToMyRecordings => 'Pridėti serialą prie „Mano įrašai“';

  @override
  String ownerRecordingOne(String name) {
    return '$name tai įrašo';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first ir $second tai įrašo';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Šį įrašą įrašinėja dar $count naudotojų',
      few: 'Šį įrašą įrašinėja dar $count naudotojai',
      one: 'Šį įrašą įrašinėja dar $count naudotojas',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name taip pat to laukia';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first ir $second taip pat to laukia';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Šito taip pat laukia dar $count naudotojų',
      few: 'Šito taip pat laukia dar $count naudotojai',
      one: 'Šito taip pat laukia dar $count naudotojas',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'Dar $name taip pat turi tai skiltyje „Mano įrašai“. Atšaukus, įrašymas bus sustabdytas visiems.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'Dar $first ir $second taip pat turi tai skiltyje „Mano įrašai“. Atšaukus, įrašymas bus sustabdytas visiems.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Dar $count naudotojų taip pat turi tai skiltyje „Mano įrašai“. Atšaukus, įrašymas bus sustabdytas visiems.',
      few:
          'Dar $count naudotojai taip pat turi tai skiltyje „Mano įrašai“. Atšaukus, įrašymas bus sustabdytas visiems.',
      one:
          'Dar $count naudotojas taip pat turi tai skiltyje „Mano įrašai“. Atšaukus, įrašymas bus sustabdytas visiems.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return 'Dar $name taip pat turi tai skiltyje „Mano įrašai“. Ištrynus, įrašas bus pašalinta visiems.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return 'Dar $first ir $second taip pat turi tai skiltyje „Mano įrašai“. Ištrynus, įrašas bus pašalintas visiems.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Dar $count naudotojų taip pat turi tai skiltyje „Mano įrašai“. Ištrynus, įrašas bus pašalintas visiems.',
      few:
          'Dar $count naudotojai taip pat turi tai skiltyje „Mano įrašai“. Ištrynus, įrašas bus pašalintas visiems.',
      one:
          'Dar $count naudotojas taip pat turi tai skiltyje „Mano įrašai“. Ištrynus, įrašas bus pašalintas visiems.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Laikyti';

  @override
  String get sharedCancelForEveryone => 'Atšaukti visiems';

  @override
  String get sharedDeleteForEveryone => 'Ištrinti visiems';

  @override
  String get sharedSeriesChange =>
      'Šį serialą įrašo ir kiti naudotojai. Pakeitimai taikomi visiems.';

  @override
  String get sharedKeepAsIs => 'Palikti kaip yra';

  @override
  String get sharedChangeForEveryone => 'Pakeisti visiems';

  @override
  String get showOriginalTitle => 'Rodyti originalo pavadinimą';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Rodyti originalo pavadinimą išsamios informacijos puslapiuose, kai jis skiriasi nuo lokalizuoto pavadinimo';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Rodyti originalo pavadinimą bibliotekos elementuose, kai jis skiriasi nuo lokalizuoto pavadinimo';

  @override
  String get originalTitleModeOff => 'Išjungta';

  @override
  String get originalTitleModeReplace => 'Rodyti originalo pavadinimą';

  @override
  String get originalTitleModeSubtitle => 'Rodyti kaip paantraštę';

  @override
  String get originalTitleModeParentheses => 'Rodyti skliausteliuose';

  @override
  String get readerLayoutSingle => 'Vienas puslapis';

  @override
  String get readerLayoutTwoPage => 'Du puslapiai';

  @override
  String get readerLayoutVertical => 'Vertikali';

  @override
  String get readerRightToLeft => 'Iš dešinės į kairę (manga)';

  @override
  String get readerLeftToRight => 'Iš kairės į dešinę';

  @override
  String get readerThumbnails => 'Miniatiūros';

  @override
  String get readerHighlight => 'Paryškinti';

  @override
  String get readerHighlightSaved => 'Paryškinimas išsaugotas';

  @override
  String get readerTextSelected => 'Tekstas pažymėtas';

  @override
  String get readerSearchInDocument => 'Ieškoti dokumente';

  @override
  String get readerContents => 'Turinys';

  @override
  String get readerHighlights => 'Paryškinimai';

  @override
  String get readerNoHighlights => 'Paryškinimų dar nėra';

  @override
  String get readerSettings => 'Skaitymo nustatymai';

  @override
  String get readerThemeOriginal => 'Originalus';

  @override
  String get readerThemePaper => 'Popierius';

  @override
  String get readerThemeQuiet => 'Tyla';

  @override
  String get readerThemeCalm => 'Calm';

  @override
  String get readerThemeNight => 'Naktis';

  @override
  String get readerFontSystem => 'Sistemos';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Abipusė lygiuotė';

  @override
  String get readerBold => 'Paryškintas';

  @override
  String get readerScroll => 'Slinkti';

  @override
  String get readerInvertColors => 'Invertuoti spalvas';

  @override
  String get readerMarkRead => 'Pažymėti kaip perskaitytą';

  @override
  String get readerReload => 'Įkelti iš naujo';

  @override
  String get readerFontBook => 'Knyga';

  @override
  String get readerLinkFailed => 'Nepavyko atidaryti šios nuorodos';

  @override
  String get readerFitPage => 'Visas puslapis';

  @override
  String get readerFitWidth => 'Pagal plotį';

  @override
  String get readerFitHeight => 'Pagal aukštį';

  @override
  String get readerZoom => 'Priartinti';

  @override
  String get readerReadNextIssue => 'Skaityti kitą numerį';

  @override
  String get readerPdfWrongPassword =>
      'Šis slaptažodis netinka šiam PDF failui';

  @override
  String get shufflePickBadge => 'PADĖKITE IŠSIRINKTI';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Klausimas $current iš $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current iš $total';
  }

  @override
  String get shufflePickYourAnswers => 'JŪSŲ ATSAKYMAI';

  @override
  String get shufflePickChange => 'Keisti';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'KLAUSIMAS $number';
  }

  @override
  String get shufflePickTypeTitle => 'Filmas ar serialas?';

  @override
  String get shufflePickTypeSub =>
      'Pasirinkite vieną arba palikite abu variantus.';

  @override
  String get shufflePickMovie => 'Filmas';

  @override
  String get shufflePickShow => 'Serialas';

  @override
  String get shufflePickEither => 'Bet kuris';

  @override
  String get shufflePickAnythingGoes => 'Tinka viskas';

  @override
  String get shufflePickMovieOrShow => 'Filmas ar serialas';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filmų',
      few: '$countString filmai',
      one: '$countString filmas',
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
      other: '$countString serialų',
      few: '$countString serialai',
      one: '$countString serialas',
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
      other: '$countString pavadinimų',
      few: '$countString pavadinimai',
      one: '$countString pavadinimas',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Kuri biblioteka?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Rodomos tik bibliotekos su filmais.';

  @override
  String get shufflePickLibrarySubShows =>
      'Rodomos tik bibliotekos su serialais.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Rodomos tik bibliotekos su filmais arba serialais.';

  @override
  String get shufflePickAllLibraries => 'Visos bibliotekos';

  @override
  String get shufflePickGenreTitle => 'Koks žanras domina?';

  @override
  String get shufflePickGenreSub => 'Pasirinkite vieną arba palikite bet kurį.';

  @override
  String get shufflePickAnyGenre => 'Bet koks žanras';

  @override
  String get shufflePickTimeTitle => 'Kiek turite laiko?';

  @override
  String get shufflePickTimeSub =>
      'Parinksime tik šiam laikui tinkančius filmus.';

  @override
  String get shufflePickTimeShort => 'Iki 90 minučių';

  @override
  String get shufflePickTimeShortHint => 'Kažkas trumpo';

  @override
  String get shufflePickTimeNormal => 'Apie 2 valandas';

  @override
  String get shufflePickTimeNormalHint => 'Įprasta filmų naktis';

  @override
  String get shufflePickTimeLong => 'Tikras epas';

  @override
  String get shufflePickTimeLongHint => 'Tinka ir ilgi';

  @override
  String get shufflePickDoesntMatter => 'Nesvarbu';

  @override
  String get shufflePickAnyLength => 'Bet kokios trukmės';

  @override
  String get shufflePickSeenTitle => 'Ar jau matėte?';

  @override
  String get shufflePickSeenSub =>
      'Rinkitės naujus arba grįžkite prie seniai mėgstamo.';

  @override
  String get shufflePickSomethingNew => 'Kažkas naujo';

  @override
  String get shufflePickSomethingNewHint => 'Dar nematėte';

  @override
  String get shufflePickRewatch => 'Žiūrėti dar kartą';

  @override
  String get shufflePickRewatchHint => 'Seniai mėgstamas';

  @override
  String get shufflePickSeenOrNot => 'Matyta ar ne';

  @override
  String get shufflePickProgressTitle => 'Kažkas naujo ar žiūrėti toliau?';

  @override
  String get shufflePickProgressSub =>
      'Pradėkite žiūrėti naują serialą arba tęskite anksčiau pradėtą.';

  @override
  String get shufflePickStartNew => 'Pradėti ką nors naujo';

  @override
  String get shufflePickStartNewHint => 'Serialai, kurių dar nepradėjote';

  @override
  String get shufflePickKeepWatching => 'Tęsti žiūrėjimą';

  @override
  String get shufflePickKeepWatchingHint => 'Tęskite ten, kur baigėte';

  @override
  String get shufflePickNewOrStarted => 'Naujas arba pradėtas';

  @override
  String get shufflePickSurprise => 'Nustebink mane';

  @override
  String get shufflePickPicked => 'PARINKTA JUMS';

  @override
  String get shufflePickClosest => 'ARTIMIAUSIAS ATITIKMUO';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nieko neatitiko visų atsakymų, todėl šis pasirinkimas neatsižvelgia į jūsų $answers atsakymų.',
      few:
          'Nieko neatitiko visų atsakymų, todėl šis pasirinkimas neatsižvelgia į jūsų $answers atsakymus.',
      one:
          'Nieko neatitiko visų atsakymų, todėl šis pasirinkimas neatsižvelgia į jūsų $answers atsakymą.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'peržiūros būsena';

  @override
  String get shufflePickRelaxProgress => 'naujas arba pradėtas';

  @override
  String get shufflePickRelaxTime => 'laikas';

  @override
  String get shufflePickRelaxGenre => 'Žanras';

  @override
  String get shufflePickRelaxLibrary => 'biblioteka';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first ir $second';
  }

  @override
  String get shufflePickMoreInfo => 'Plačiau';

  @override
  String get shufflePickNotThisOne => 'Ne šis';

  @override
  String get shufflePickShuffleAgain => 'Maišyti dar kartą';

  @override
  String get shufflePickStartOver => 'Pradėti iš naujo';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Pasirinkimas $current iš $totalString atitikmenų',
      few: 'Pasirinkimas $current iš $totalString atitikmenų',
      one: 'Pasirinkimas $current iš $totalString atitikmens',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'TAIP PAT TINKA';

  @override
  String get shufflePickInProgress => 'Eigoje';

  @override
  String get shufflePickNothing => 'Nėra iš ko rinktis';

  @override
  String get shufflePickLoadFailed => 'Nepavyko įkelti iš serverio.';

  @override
  String get subtitleSyncTitle => 'Sinchronizuoti su garsu';

  @override
  String get subtitleSyncAction => 'Sinchronizuoti';

  @override
  String get subtitleSyncReset => 'Atkurti originalų laiką';

  @override
  String get subtitleSyncOriginalTiming => 'Originalus laikas';

  @override
  String get subtitleSyncHint =>
      'Serveris išklauso garsą ir atitinkamai pastumia subtitrus. Jei vaizdo įrašas ilgas, tai gali užtrukti kelias minutes.';

  @override
  String get subtitleSyncQueued => 'Laukiama serverio';

  @override
  String get subtitleSyncAnalyzing => 'Klausomasi garso';

  @override
  String get subtitleSyncMatching => 'Suderinami subtitrai';

  @override
  String get subtitleSyncAlreadySynced => 'Subtitrai jau sutampa su garsu.';

  @override
  String get subtitleSyncNoMatch =>
      'Šie subtitrai neatitinka garso. Tikriausiai jie skirti kitam leidimui.';

  @override
  String get subtitleSyncNoAudio =>
      'Serveris negali nuskaityti šio vaizdo įrašo garso.';

  @override
  String get subtitleSyncUnavailable =>
      'Serveris šiuo metu negali sinchronizuoti subtitrų. Bandykite vėliau.';

  @override
  String get subtitleSyncChanged =>
      'Sinchronizuojant subtitrai pasikeitė. Bandykite dar kartą.';

  @override
  String get subtitleSyncFailed => 'Nepavyko sinchronizuoti subtitrų.';

  @override
  String get subtitleSyncResetDone => 'Originalus laikas atkurtas.';

  @override
  String get subtitleSyncError =>
      'Nepavyko pasiekti serverio subtitrų sinchronizavimo.';

  @override
  String get subtitleSyncForbidden =>
      'Ši paskyra negali sinchronizuoti subtitrų.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Sinchronizuota ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Serveris vis dar sinchronizuojamas. Naujas sinchronizavimas pasimatys, kai subtitrai bus įkelti kitą kartą.';

  @override
  String get favoriteMoviesRow => 'Mėgstami filmai';

  @override
  String get favoriteSeriesRow => 'Mėgstami serialai';

  @override
  String get favoriteEpisodesRow => 'Mėgstami epizodai';

  @override
  String get favoritePeopleRow => 'Mėgstami asmenys';

  @override
  String get favoriteArtistsRow => 'Mėgstami atlikėjai';

  @override
  String get favoriteMusicVideosRow => 'Mėgstami muzikos vaizdo klipai';

  @override
  String get favoriteAlbumsRow => 'Mėgstami albumai';

  @override
  String get favoriteSongsRow => 'Mėgstamos dainos';

  @override
  String get imdbListsTitle => 'IMDb sąrašai';

  @override
  String get imdbListsSubtitle => 'Rikiuokite IMDb sąrašų eilutes.';

  @override
  String get tmdbListsTitle => 'TMDB sąrašai';

  @override
  String get tmdbListsSubtitle => 'Rikiuokite TMDB sąrašų eilutes.';

  @override
  String get tmdbListsNeedsKey =>
      'Norint naudoti šią funkciją, „Moonbase“ nustatymuose turi būti sukonfigūruotas TMDB API raktas.';

  @override
  String get seerrRowsTitle => '„Seerr“ eilutės';

  @override
  String get seerrRowsSubtitle => 'Konfigūruoti Seerr atradimų eilutes.';

  @override
  String get customRowsTitle => 'Pasirinktinės eilutės';

  @override
  String get customRowsSubtitle =>
      'PAŽENGUSIEMS: Konfigūruokite pasirinktines pagrindinio ekrano eilutes iš įvairių šaltinių.';

  @override
  String get mediaTypeBadgesTitle => 'Medijos tipo žymės';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Rodyti „FILMAS“ / „SERIALAS“ žymes išorinėse pagrindinio ekrano eilučių kortelėse';

  @override
  String get refreshCustomRowsTitle => 'Atnaujinti pasirinktines eilutes';

  @override
  String get refreshCustomRowsSubtitle =>
      'Priverstinai atnaujinti visus pasirinktinių eilučių podėlius.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'Atnaujinamos pasirinktinės eilutės';

  @override
  String get refreshCustomRowsProgressBody =>
      'Atnaujinamos jūsų pasirinktinės eilutės ir jų podėliai...';

  @override
  String get refreshCustomRowsDone => 'Jūsų pasirinktinės eilutės atnaujintos.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Nepavyko atnaujinti pasirinktinių eilučių: $detail';
  }

  @override
  String get rewatchRowTitle => 'Žiūrėti dar kartą';

  @override
  String get displayRewatchRow => 'Rodyti „Žiūrėti dar kartą“ eilutę';

  @override
  String get displayRewatchRowSubtitle =>
      'Rodyti „Žiūrėti dar kartą“ eilutę pagrindinio ekrano skiltyse.';

  @override
  String get rewatchSortDescription =>
      'Pasirinkite užbaigtų kūrinių rikiavimo būdą';

  @override
  String get rewatchSortRecentlyWatched => 'Neseniai žiūrėtas';

  @override
  String get rewatchSortRandom => 'Atsitiktinis';

  @override
  String get rewatchIncludeMovies => 'Įtraukti filmus';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Rodyti peržiūrėtus filmus pakartotinio žiūrėjimo juostoje';

  @override
  String get rewatchIncludeShows => 'Įtraukti serialus';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Rodyti peržiūrėtus serialus pakartotinio žiūrėjimo juostoje';

  @override
  String get rewatchIncludeCollections => 'Įtraukti kolekcijas';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Rodyti peržiūrėtas kolekcijas pakartotinio žiūrėjimo juostoje';

  @override
  String get homeRowKindCollections => 'Kolekcijų eilutė';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Kolekcijų eilutė iš serverio $server';
  }

  @override
  String get homeRowKindGenres => 'Žanrų eilutė';

  @override
  String get homeRowKindPlaylists => 'Grojaraščių eilutė';

  @override
  String get homeRowKindAudio => 'Garso eilutė';

  @override
  String get stillWatchingPromptDescription =>
      'Raginimas „Žiūrėti toliau“ po X epizodų iš eilės.';

  @override
  String get audioRedetectTitle =>
      'Aptikti iš naujo ir pritaikyti rekomenduojamus';

  @override
  String get audioRedetectSubtitle =>
      'Iš naujo atlikti garso aptikimą ir atkurti rekomenduojamus nustatymus.';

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
