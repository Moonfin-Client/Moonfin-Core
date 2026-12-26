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
  String get animeMarkerFiller => 'Filler';

  @override
  String get animeMarkerMixed => 'Mixed';

  @override
  String get animeMarkerAnimeCanon => 'Anime Canon';

  @override
  String get animeMarkerMangaCanon => 'Manga Canon';

  @override
  String get animeMarkerSubbed => 'Su subtitrais';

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
  String get animeMarkerPending => 'Laukiama';

  @override
  String get animeMarkerRecap => 'Recap';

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
      other: 'Grįšime po $minutes minučių',
      few: 'Grįšime po $minutes minučių',
      one: 'Grįšime po $minutes minutės',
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
  String get waitingForAuthorization => 'Laukiama patvirtinimo...';

  @override
  String get back => 'Atgal';

  @override
  String get serverUnavailable => 'Serveris nepasiekiamas';

  @override
  String get loginFailed => 'Prisijungti nepavyko';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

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
  String get signedInOnThisDevice => 'Signed in on this device';

  @override
  String get pinRequired => 'PIN required';

  @override
  String get passwordRequired => 'Password required';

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
  String get profilePictureFailed =>
      'Nepavyko atnaujinti profilio paveikslėlio';

  @override
  String get avatarPickerTitle => 'Pasirinkite avatarą';

  @override
  String get avatarPickerSubtitle =>
      'This becomes your profile picture on this server.';

  @override
  String get avatarPickerPeople => 'Žmonės';

  @override
  String get avatarPickerAnimals => 'Gyvūnai';

  @override
  String get avatarPickerUse => 'Naudoti šį avatarą';

  @override
  String get avatarPickerUpdated => 'Profilio paveikslėlis atnaujintas';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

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
  String get spotlightChaptersExtras => 'Chapters and Extras';

  @override
  String get spotlightFileDetails => 'Failo išsami informacija';

  @override
  String get spotlightSimilarRecommendations => 'Similar and Recommendations';

  @override
  String get spotlightSeasonsEpisodes => 'Sezonai ir epizodai';

  @override
  String get spotlightMoreEpisodes => 'Daugiau epizodų';

  @override
  String get spotlightFilmography => 'Filmografija';

  @override
  String get spotlightCollectionsCard => 'Kolekcijos';

  @override
  String get spotlightPlaylistOrder => 'Playlist Order';

  @override
  String get spotlightMoviesAndShows => 'Filmai ir serialai';

  @override
  String get spotlightSimilarSeerr => 'Similar (Seerr)';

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
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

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
  String get recommendationSystemHybrid => 'Hybrid';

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
  String get interfaceLayout => 'Interface Layout';

  @override
  String get interfaceLayoutSubtitle =>
      'Override the detected layout when this device is read wrong. Restart Moonfin for changes to take effect.';

  @override
  String get interfaceLayoutAutomatic => 'Automatinis';

  @override
  String get interfaceLayoutTv => 'televizorius';

  @override
  String get interfaceLayoutDesktop => 'Darbalaukis';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Stiklo kokybė';

  @override
  String get oledMode => 'OLED Mode';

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
  String get performanceModeStandard => 'Standard';

  @override
  String get performanceModeReduced => 'Sumažintas';

  @override
  String get rendererMode => 'Renderer';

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
      'Palaikykite, kad atsirastų raidės su diakritikais';

  @override
  String get keyboardClose => 'uždaryti';

  @override
  String get controller => 'Controller';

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
  String get theme8BitHero => '8 bitų herojus';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pikselių meno stilius su stambia palete, blokiniais rėmeliais, ryškiais šešėliais ir pikselių šriftu';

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
      'Go to plex.tv/link on any device and enter this code';

  @override
  String get plexOpenLink => 'Open plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Waiting for you to approve the code...';

  @override
  String get plexSignInWithPassword => 'Prisijungti su slaptažodžiu';

  @override
  String get plexVerificationCode => 'Verification code';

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
  String get uiScaleGreatGrandparents => 'Great-Grandparents';

  @override
  String get scrollDirection => 'Scroll Direction';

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
  String get justNow => 'Tik dabar';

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
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Šiuo metu nepavyko įkelti šio žanro.';

  @override
  String get continueReading => 'Skaityti toliau';

  @override
  String get savedHighlights => 'Išsaugoti akcentai';

  @override
  String get continueListening => 'Klausyti toliau';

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
  String get watched => 'Žiūrėta';

  @override
  String get unread => 'Neskaityta';

  @override
  String get unwatched => 'Nežiūrėta';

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
  String get latestComics => 'Latest Comics';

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
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'Knygų nerasta';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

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
  String get nextUp => 'Toliau';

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
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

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
  String get goToAlbumOrArtist => 'Go to Album or Artist';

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
    return 'Deletion operation failed with the following error: $error';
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
    return 'Ar tikrai norite ištrinti „$name“ iš serverio? Šio veiksmo anuliuoti nepavyks.';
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
  String get noOtherAudioTracks => 'No other audio tracks';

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
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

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
  String get downloadScopeTitle => 'What to download';

  @override
  String get downloadAllEpisodes => 'Visi epizodai';

  @override
  String get downloadUnwatchedEpisodes => 'Visi nežiūrėti epizodai';

  @override
  String get downloadAllMovies => 'Visi filmai';

  @override
  String get downloadUnwatchedMovies => 'Visi neperžiūrėti filmai';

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
  String get starring => 'STARRING';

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
  String get guestStar => 'Guest Star';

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
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Maišyti visą muziką';

  @override
  String get carSignInPrompt => 'Prisijunkite prie Moonfin telefone';

  @override
  String get carServerUnreachable => 'Nepavyksta pasiekti serverio';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Neseniai leista';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return 'Atsisiuntimai: $count';
  }

  @override
  String get perfectMatch => 'Tobulas atitikimas';

  @override
  String get aiTranslated => 'DI vertimas';

  @override
  String get machineTranslated => 'Machine Translated';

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
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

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
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'Atkūrimo informacija';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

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
      'Programėlės, vaizdo leistuvo ir skaitytuvo klavišai';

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
  String get keyboardShortcutsSectionReader => 'Knygų ir komiksų skaitytuvas';

  @override
  String get keyboardShortcutsSectionReaderScope => 'Skaitant knygą ar komiksą';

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
  String get keyNameDelete => 'Ištrinti';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Pagrindinis';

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
  String get shortcutMoveFocus => 'Judėti tarp elementų';

  @override
  String get shortcutActivate => 'Open the selected item';

  @override
  String get shortcutGoBack => 'Grįžti atgal';

  @override
  String get shortcutToggleFullscreen => 'Fullscreen on or off';

  @override
  String get shortcutQuit => 'Quit Moonfin';

  @override
  String get shortcutPlayPause => 'Leisti arba pristabdyti';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Show controls, or play/pause if shown';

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
  String get shortcutMute => 'Mute or unmute';

  @override
  String get shortcutToggleSubtitles => 'Subtitles on or off';

  @override
  String get shortcutSlower => 'Sulėtinti';

  @override
  String get shortcutFaster => 'Speed up';

  @override
  String get shortcutPlaybackInfo => 'Rodyti atkūrimo informaciją';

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
  String get shortcutStopPlayback => 'Stabdyti atkūrimą';

  @override
  String get shortcutNextItem => 'Kitas elementas';

  @override
  String get shortcutPreviousItem => 'Previous item';

  @override
  String get shortcutSkipSegment => 'Skip intro or credits when offered';

  @override
  String get shortcutShowShortcuts => 'Show this list';

  @override
  String get shortcutNextPage => 'Kitas puslapis';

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
  String get videoRenderer => 'Video Renderer';

  @override
  String get videoRendererDescription =>
      'Native window gives the smoothest motion and sends HDR to the display untouched. Try another option if video misbehaves.';

  @override
  String get videoRendererNativeWindow => 'Native window (recommended)';

  @override
  String get videoRendererNativeHdrOnly => 'Native window for HDR only';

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
  String get embedded => 'Įdėta';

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
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Šis formatas (.$extension) programoje kol kas nerodomas.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Įterptasis dokumentų atvaizdavimas šioje platformoje nepasiekiamas.';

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
  String get bookReader => 'Knygų skaitytuvas';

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
  String get reloadReader => 'Iš naujo įkelkite skaitytuvą';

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
  String get themeSystem => 'Tema: Sistema';

  @override
  String get themeLight => 'Tema: Šviesa';

  @override
  String get themeDark => 'Tema: Tamsus';

  @override
  String get themeSepia => 'Tema: Sepija';

  @override
  String get invertColorsFixedLayout =>
      'Invertuoti spalvas (fiksuotas išdėstymas)';

  @override
  String get invertColorsPdf => 'Invertuoti spalvas (PDF)';

  @override
  String get preparingInAppReader => 'Ruošiamas skaitytuvas programoje...';

  @override
  String get pdfDataNotAvailable => 'PDF duomenų nėra.';

  @override
  String get readerFallbackModeActive =>
      'Skaitytojo atsarginis režimas aktyvus';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ši platforma negali paleisti integruoto $extension failų dokumentų variklio.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Perjungę į palaikomą tikslinę platformą („Android“, „iOS“, „macOS“), naudokite „Reload Reader“.';

  @override
  String get openExternally => 'Atidaryti išoriškai';

  @override
  String get noEpubChaptersFound => 'EPUB skyrių nerasta.';

  @override
  String get readerNotReady => 'Skaitytojas nepasiruošęs.';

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
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'TIESIOGIAI';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'Toliau: $time  $title';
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
      'The series recording will skip this showing';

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
  String get seriesRecordingSettings => 'Series Settings';

  @override
  String get seriesRecordingUpdated => 'Series recording updated';

  @override
  String get failedToUpdateSeriesRecording =>
      'Unable to update series recording';

  @override
  String get recordCurrentEpisode => 'Įrašyti šį epizodą';

  @override
  String get recordCurrentProgram => 'Record This Program';

  @override
  String get cancelCurrentRecording => 'Cancel This Recording';

  @override
  String get cancelRecordingAction => 'Atšaukti įrašymą';

  @override
  String get programSetToRecord => 'Laida suplanuota įrašyti';

  @override
  String get recordingCancelled => 'Įrašymas atšauktas';

  @override
  String get unableToCreateRecording => 'Nepavyko sukurti įrašo';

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
  String get watch => 'Žiūrėti';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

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
  String get activeDownloads => 'Active Downloads';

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
  String get savedMediaOpenShow => 'Open show';

  @override
  String get savedMediaPlayNextUnwatched => 'Leisti kitą nežiūrėtą';

  @override
  String get savedMediaRead => 'Skaityti';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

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
      'Tai pašalins visus atsisiųstus medijos failus ir veiksmo anuliuoti nebus galima.';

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
  String get settingsSearchHint => 'Search settings';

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
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'Visada';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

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
      'Show a row of holiday movies from your library, with Seerr suggestions when available.';

  @override
  String get seasonalRowSubtitle => 'Sezoninis';

  @override
  String get seasonalRowCountry => 'Šalis';

  @override
  String get seasonalRowCountryAuto => 'Automatinis';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Kita';

  @override
  String get seasonalRowHolidays => 'Šventės';

  @override
  String get seasonalRowHolidaysHint => 'Untick a holiday to hide its row.';

  @override
  String get seasonalRowAllYear => 'Rodyti visus metus';

  @override
  String get seasonalRowAllYearDescription =>
      'Show a holiday row outside the holiday dates too, a different ticked holiday each day.';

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
  String get holidayThanksgiving => 'Thanksgiving';

  @override
  String get holidayChristmas => 'Christmas Movies';

  @override
  String get holidayLunarNewYear => 'Mėnulio Naujieji metai';

  @override
  String get holidayDiwali => 'Diwali';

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
  String get cropBlackBars => 'Crop Black Bars';

  @override
  String get settingsCropBlackBarsDescription =>
      'Aptikti užkoduotas juodas juostas (letterbox) po atkūrimo pradžios, jas apkarpyti ir užpildyti ekraną. Iš naujo apkarpyti galima leistuvo mastelio mygtuku.';

  @override
  String get cropBlackBarsRecropInterval => 'Recrop Interval';

  @override
  String get cropBlackBarsOnce => 'Once at start';

  @override
  String get cropBlackBarsEverySecond => 'Every second';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Sekti vaizdo kraštinių santykio pokyčius atkūrimo metu.';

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
  String get stretch => 'Ištempti';

  @override
  String get refreshRateSwitching => 'Atnaujinimo dažnio perjungimas';

  @override
  String get disabled => 'Išjungta';

  @override
  String get manual => 'Manual';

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
      'Drag the slider to preview scrubbing';

  @override
  String get trickplayPreviewScale => 'Preview Size';

  @override
  String get trickplayVerticalOffset => 'Atstumas nuo prasukimo juostos';

  @override
  String get trickplayFollowScrubPosition => 'Follow Scrub Position';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Peržiūros miniatiūra juda kartu su žymekliu išilgai prasukimo juostos, o ne lieka viduryje';

  @override
  String get trickplayPauseWhileScrubbing => 'Pause While Scrubbing';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Atkūrimas pristabdomas, kai prasukate, ir tęsiamas paspaudus paleidimo mygtuką. Išjunkite tai, kad atkūrimas nesustotų ir iškart peršoktų į naują vietą';

  @override
  String get showDescriptionOnPause => 'Rodyti aprašą pauzėje';

  @override
  String get dimVideoShowOverview =>
      'Pristabdydami pritemdykite vaizdo įrašą ir rodykite apžvalgos tekstą';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Pažymėti, kur prasideda kiekvienas skyrius prasukimo juostoje';

  @override
  String get osdLockButton => 'OSD užrakinimo mygtukas';

  @override
  String get osdLockButtonDescription =>
      'Rodyti užrakto mygtuką, kuris blokuoja liečiamą įvestį, kol ilgai paspaudžiamas';

  @override
  String get playerSwipeGestures => 'Volume and Brightness Swipes';

  @override
  String get playerSwipeGesturesDescription =>
      'Slide up or down on the player to change brightness on the left and volume on the right';

  @override
  String get playerSwipeSeek => 'Perbraukite, kad prasuktumėte';

  @override
  String get playerSwipeSeekDescription =>
      'Braukite kairėn ar dešinėn per leistuvą, kad prasuktumėte atgal ar pirmyn, kai valdikliai paslėpti';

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
  String get detailMetadata => 'Metadata Row';

  @override
  String get detailMetadataDescription =>
      'Choose and reorder what metadata the details screen shows';

  @override
  String get detailMetadataSectionDescription =>
      'Turn metadata items on or off, and arrange the order they appear on the details screen. Each kind of device keeps its own list.';

  @override
  String get detailMetadataYear => 'Išleidimo metai';

  @override
  String get detailMetadataParentalRating => 'Amžiaus cenzas';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Runtime & Seasons';

  @override
  String get detailMetadataStatus => 'Serialo būsena';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'Žanrai';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr Availability';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Shows request and media availability status from Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Būsimi epizodai';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Naudoja Sonarr ir TMDB būsimoms išleidimo datoms rodyti';

  @override
  String get detailSections => 'Skiltys';

  @override
  String get detailSectionsDescription =>
      'Choose which parts of the Details screen to show';

  @override
  String get detailSectionsScreenDescription =>
      'Only the sections the current Details screen style can show are listed. Hiding one hides it in every style that has it.';

  @override
  String get detailSectionGroupHeader => 'Antraštė';

  @override
  String get detailSectionGroupSections => 'Skiltys';

  @override
  String get detailSectionGroupPerson => 'Person pages';

  @override
  String get detailSectionGroupCollection => 'Collection pages';

  @override
  String get detailSectionGroupOther => 'Kita';

  @override
  String get detailSectionLogo => 'Logotipas';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'Žymės eilutė';

  @override
  String get detailSectionPoster => 'Plakatas';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'Toliau';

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
  String get detailSectionSeerrRecommendations => 'Rekomendacijos';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Vaidmenys';

  @override
  String get detailSectionSeerrPersonCrew => 'Kūrėjų sąrašas';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'Biografija';

  @override
  String get detailSectionBirthplace => 'Gimimo vieta';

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
    return 'Kitas: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Šiandien';

  @override
  String get upcomingEpisodeTomorrow => 'Rytoj';

  @override
  String get radarrCalendarRow => 'Upcoming Movies (Radarr)';

  @override
  String get sonarrCalendarRow => 'Upcoming TV Shows (Sonarr)';

  @override
  String get mergedCalendarRow => 'Artėjantys išleidimai';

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
  String get calendarShowReleaseDate =>
      'Rodyti išleidimo datą pagrindiniame ekrane';

  @override
  String get radarrCalendarHideDownloaded =>
      'Hide Movies Already on the Server';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Rodyti epizodo informaciją';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Slėpti epizodus, kurie jau yra serveryje';

  @override
  String get mergeRadarrSonarrCalendars => 'Merge Sonarr and Radarr Calendars';

  @override
  String get moveUp => 'Judėti aukštyn';

  @override
  String get moveDown => 'Judėti žemyn';

  @override
  String get buttonOrderHint =>
      'Use the arrows to change the order. On a remote, left and right move the highlighted button. Switching one off drops it below the rest.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Rodoma tik tada, kai esate bendro žiūrėjimo kambaryje';

  @override
  String get orientationLock => 'Orientation Lock';

  @override
  String get fullscreen => 'Fullscreen';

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
      'Pick the track the file marks as default before matching languages.';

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
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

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
      'Tiesioginis perdavimas (išplėstiniai)';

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
      'Auto (pagal aptikto įrenginio palaikymą)';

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
  String get advancedMpv => 'Išplėstinė mpv';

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
  String get nextUpAndQueuing => 'Toliau ir Eilėje';

  @override
  String get nextUpDisplay => '„Toliau“ rodymas';

  @override
  String get extended => 'Prailgintas';

  @override
  String get minimal => 'Minimalus';

  @override
  String get nextUpTimeout => '„Toliau“ skirtasis laikas';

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
  String get resumeRewind => 'Tęsti atsukimas';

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
      'Stiliaus nustatymai (dydis, spalva, poslinkis) taikomi tekstiniams subtitrams (SRT, VTT, TTML). ASS / SSA subtitrai naudoja savo įterptą stilių, nebent „ASS/SSA Direct Play“ išjungtas. Bitmap subtitrų (PGS, DVB, VobSub) pakeisti negalima.';

  @override
  String get defaultSubtitleLanguage => 'Numatytoji subtitrų kalba';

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
  String get defaultToNoSubtitles =>
      'Pagal numatytuosius nustatymus subtitrų nėra';

  @override
  String get turnOffSubtitlesByDefault =>
      'Išjunkite subtitrus pagal numatytuosius nustatymus';

  @override
  String get subtitleSize => 'Subtitrų dydis';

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
  String get subtitleModeFlagged => 'Pažymėta';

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
  String get black => 'Juodas';

  @override
  String get yellow => 'Geltona';

  @override
  String get green => 'Žalia';

  @override
  String get cyan => 'Žydra spalva';

  @override
  String get red => 'Raudona';

  @override
  String get transparent => 'Skaidrus';

  @override
  String get semiTransparentBlack => 'Pusiau permatomas juodas';

  @override
  String get semiTransparentWhite => 'Semi-transparent White';

  @override
  String get lightGray => 'Light Gray';

  @override
  String get darkGray => 'Dark Gray';

  @override
  String get blue => 'Mėlyna';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Pasaulinis';

  @override
  String get desktop => 'Darbalaukis';

  @override
  String get mobile => 'Mobilusis';

  @override
  String get tv => 'televizorius';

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
    return 'This deletes the $profile profile from the server and puts every synced setting on this device back to its default.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'This deletes every saved profile from the server and puts every synced setting on this device back to its default.';

  @override
  String profileReset(String profile) {
    return 'Atstatyti numatytuosius $profile profilio nustatymus.';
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
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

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
  String get defaultLabel => 'Numatytoji';

  @override
  String get sdCard => 'SD card';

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
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Įjungti';

  @override
  String get clearAllDownloadsWarning =>
      'Taip bus ištrinta visa atsisiųsta medija ir veiksmo anuliuoti negalima.';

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
  String get mergeLibrariesByType => 'Merge Movie and TV Show Libraries';

  @override
  String get mergeLibrariesByTypeDescription =>
      'With multi-server libraries on, show one Movies library and one TV Shows library for all servers. A title several servers hold is listed once.';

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
  String get recentlyAddedAndReleased => 'Recently Added and Released';

  @override
  String get hideWatchedInRecentRows => 'Slėpti žiūrėtus';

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
  String get libraryStyle => 'Vaizdo įrašų bibliotekos stilius';

  @override
  String get libraryStyleDescription =>
      'Classic is the original header with icon buttons. Modern puts search and labeled sort, group and filter buttons in one bar. Docked moves the controls and the letters into a side panel.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Classic is the original header with icon buttons. Modern adds labeled sort, group and filter chips under the search. Docked keeps the controls in a bar at the bottom of the screen.';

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
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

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
      'Classic is the original rows under a Jump Back In card. Quick Access starts with a grid of your recent albums and playlists. Immersive leads with the album you\'re listening to.';

  @override
  String get musicLibraryStyleClassic => 'Classic';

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
  String get searchBooks => 'Search books';

  @override
  String get libraryShowLabel => 'Show';

  @override
  String get libraryAToZ => 'Nuo A iki Ž';

  @override
  String get libraryJumpToLetter => 'Jump to letter';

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
  String get mediaBarNewMovieDetail => 'Show Tagline';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Under New Movie, show the movie\'s tagline. With none, the label stays on its own.';

  @override
  String get mediaBarFollowedFirst => 'Followed Series First';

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
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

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
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'Neseniai pridėta medija';

  @override
  String get recentlyReleased => 'Neseniai Išleistas';

  @override
  String get recentlyReleasedSeriesType =>
      'Neseniai išleistų serialų rikiavimas';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Rikiuoti neseniai išleistų serialų eilutes pagal serialą, naujausią sezoną arba naujausio epizodo rodymo datą';

  @override
  String get myMedia => 'Mano medija';

  @override
  String get myMediaSmall => 'Mano laikmena (maža)';

  @override
  String get continueWatching => 'Tęsti žiūrėjimą';

  @override
  String get resumeAudio => 'Tęsti garsą';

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
      'Sujungti „Tęsti žiūrėjimą“ ir „Toliau“';

  @override
  String get combineBothRows =>
      'Sujungti abi eilutes į vieną pagrindinio ekrano skiltį';

  @override
  String get continueWatchingDefaultAction => 'Numatytasis veiksmas';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Ką daro pasirinktas „Tęsti žiūrėjimą“ ar „Toliau“ elementas';

  @override
  String get goToDetailsScreen => 'Go to Details';

  @override
  String get playImmediately => 'Play immediately';

  @override
  String get nextUpMaxDays => 'Daugiausia dienų skiltyje „Toliau“';

  @override
  String get nextUpMaxDaysDescription =>
      'Kiek laiko serialas lieka skiltyje „Toliau“ po paskutinio žiūrėjimo';

  @override
  String daysValue(int days) {
    return '$days dienos';
  }

  @override
  String get fullScreenRows => 'Išplėstos pradžios ekrano eilutės';

  @override
  String get fullScreenRowsDescription =>
      'Rodyti tik po vieną pradžios ekrano eilutę';

  @override
  String get homeRowsPadding => 'Eilučių paraštės';

  @override
  String get homeRowsPaddingDescription =>
      'Tinkinkite tarpus tarp pagrindinio ekrano eilučių';

  @override
  String get homeRowsPaddingClassic => 'Classic Row Padding';

  @override
  String get homeRowsPaddingModern => 'Modern Row Padding';

  @override
  String get homeRowsGenresAndStudios => 'Žanrai ir studijos';

  @override
  String get homeRowsExternalLists => 'Išoriniai sąrašai';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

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
      'Prieš išeidami parodykite patvirtinimą';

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
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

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
  String get screensaverBackdropCalm => 'Ramus';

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
  String get mdblistWatchingNow => 'Watching on MDBList';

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
  String get moonbaseAddress => 'Moonbase Address';

  @override
  String get pluginConnected => 'Prisijungta';

  @override
  String pluginConnectedVersion(String version) {
    return 'Prisijungta, versija $version';
  }

  @override
  String get pluginSyncOn => 'Sync on';

  @override
  String get pluginSyncOff => 'Sync off';

  @override
  String get syncProfileDescription =>
      'This device syncs with the profile you pick until you pick another.';

  @override
  String get profileAppliesEverywhere => 'Taikoma visur';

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
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Seerr atradimų eilutės';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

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
      other: '$countString įrenginių',
      few: '$countString įrenginius',
      one: '$countString įrenginį',
    );
    return 'Išsiųsta į $_temp0.';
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
  String get notificationsTitle => 'Pranešimai';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'Biblioteka';

  @override
  String get notificationsNewEpisodes => 'Nauji epizodai';

  @override
  String get notificationsNewEpisodesDescription =>
      'Movies always notify. Shows you watch are ones you favorited or have started.';

  @override
  String get notificationsNewEpisodesAll => 'All shows';

  @override
  String get notificationsNewEpisodesWatching => 'Only shows I watch';

  @override
  String get notificationsRecordings => 'Įrašai';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'Kita';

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
      'In-app notification sent. No devices are registered for push.';

  @override
  String get notificationChannelGeneral => 'Bendra';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'Problemos';

  @override
  String get notificationChannelNewMedia => 'Nauja medija';

  @override
  String get notificationChannelReminders => 'Reminders';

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
    return 'Elementai: $count';
  }

  @override
  String get seerrSettings => 'Seerr nustatymai';

  @override
  String get requestMore => 'Prašyti daugiau';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Prašymas';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K užklausta';

  @override
  String get cancelRequest => 'Atšaukti užklausą';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Leisti per Moonfin';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return 'Užklausą pateikė $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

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
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Pateikti užklausą';

  @override
  String get allSeasons => 'Visi sezonai';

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
  String get adminDrawerLogs => 'Rąstai';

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
      'Rodoma kiekvienam naudotojui jo pagrindiniame ekrane';

  @override
  String get adminGeneralSectionMaintenance => 'Maintenance mode';

  @override
  String get adminGeneralMaintenanceMode =>
      'Put the server into maintenance mode';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Naudotojai mato tik techninės priežiūros pranešimą.';

  @override
  String get adminGeneralMaintenanceMessage => 'Maintenance message';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Palikite tuščią, kad būtų rodomas bendras pranešimas kiekvieno naudotojo kalba.';

  @override
  String get adminGeneralSectionUpdates => 'Automatic updates';

  @override
  String get adminGeneralAutoUpdate => 'Update the server automatically';

  @override
  String get adminGeneralAutoRestart =>
      'Restart automatically to apply updates';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Serveris paleidžiamas iš naujo tik tada, kai nėra aktyvių naudotojų.';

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
    return 'Atkurti $name? Tai pakeis šio serverio bibliotekas, nustatymus, naudotojus ir slaptažodžius, o baigus serveris bus išjungtas. Gali tekti jį paleisti patiems.';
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
      'Apriboja, kiek vaizdo įrašų šis naudotojas gali leisti vienu metu.';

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
      'Leisti dalintis grojaraščiais su kitais naudotojais';

  @override
  String get adminAllowPreferenceAccess =>
      'Allow changing their own password and profile image';

  @override
  String get adminTagMode => 'Tag mode';

  @override
  String get adminEmbyConnect => 'Emby Connect';

  @override
  String get adminEmbyConnectUser =>
      'Emby Connect naudotojo vardas arba el. paštas';

  @override
  String get adminEmbyConnectHelp =>
      'Leidžia šiam naudotojui prisijungti iš bet kurios Emby programos, nežinant serverio adreso.';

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
      'Nėra Emby Connect paskyros su tokiu naudotojo vardu ar el. paštu.';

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
  String get adminTranscodingHwaAdvanced => 'Išplėstiniai';

  @override
  String get adminTranscodingHwaHelp =>
      'Išplėstinis režimas leidžia pasirinkti aparatinius kodekus ir nustatyti jų eilės tvarką.';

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
      'Leisti šrifto išgavimą atkūrimo metu';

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
      'Domenas arba dinaminio DNS pavadinimas nuotoliniams ryšiams, be protokolo ir prievado. Pasirinktiniam sertifikatui jo reikia.';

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
      other: '$count elementų',
      few: '$count elementai',
      one: '$count elementas',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Duomenų bazė';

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
  String get adminDatabaseVacuum => 'Kitą kartą paleidus išvalyti duomenų bazę';

  @override
  String get adminDatabaseVacuumHelp =>
      'Perkuria duomenų bazės failą, kad jis užimtų kuo mažiau vietos, o tai gali pagerinti našumą. Kol tai vyksta, serverio naudoti negalima, o eiga nerodoma, todėl jo neuždarykite jėga. Po šio paleidimo ši parinktis pati vėl išsijungia.';

  @override
  String get adminDrawerCinemaIntros => 'Cinema Intros';

  @override
  String get adminPageDescCinemaIntros => 'Anonsai ir įžangos prieš atkūrimą';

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
  String get adminCinemaIntrosCustom => 'Pasirinktinės įžangos';

  @override
  String get adminCinemaIntrosCustomPath => 'Pasirinktinių įžangų aplankas';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Vaizdo įrašų aplankas. Vienas atsitiktinai pasirenkamas ir paleidžiamas po anonsų.';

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
  String get adminDlnaDefaultUser => 'Numatytasis naudotojas';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Kieno bibliotekas mato prijungti įrenginiai. Įrenginio profilis gali tai pakeisti.';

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
      'Palikite tuščią, kad būtų naudojamas numatytasis aplankas. Pasirinktinis aplankas taip pat turi būti pridėtas kaip biblioteka.';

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
  String get adminPremiereNewKey => 'Naujas raktas';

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
  String get adminImageTypeMenu => 'Meniu';

  @override
  String get adminActivityMediaDetails => 'Media details';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'e.g. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Original language';

  @override
  String get adminMetadataFieldDateAdded => 'Pridėjimo data';

  @override
  String get adminMetadataFieldArtists => 'Atlikėjai';

  @override
  String get adminMetadataFieldAlbumArtists => 'Albumo atlikėjai';

  @override
  String get adminMetadataFieldAlbum => 'Albumas';

  @override
  String get adminMetadataFieldSeriesName => 'Series name';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Epizodo numeris';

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
  String get adminMetadataFieldAirsBeforeEpisode => 'Rodoma prieš epizodą';

  @override
  String get adminMetadataNamesHelp =>
      'Separate several names with a semicolon.';

  @override
  String get adminMetadataSectionRatings => 'Įvertinimai';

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
      'Išjungus biblioteką, ji paslepiama visų naudotojų rodiniuose.';

  @override
  String get adminLibSaveLyricsWithMedia => 'Save lyrics into media folders';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Naudoti pasirinktinį žymų skyriklį';

  @override
  String get adminLibCustomTagDelimiters => 'Pasirinktinis žymų skyriklis';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Simboliai, kurie laikomi žymas skiriančiais skyrikliais.';

  @override
  String get adminLibDelimiterWhitelist => 'Delimiter whitelist';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Items to leave out of tag splitting, one per line.';

  @override
  String get adminLibDownloadLanguages => 'Download languages';

  @override
  String get adminLibraryFolderRequired =>
      'Pridėkite bent vieną aplanką į šią biblioteką.';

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
    return '$shown iš $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tuners and guide';

  @override
  String get adminLiveTvTabRecordings => 'Įrašai';

  @override
  String get adminLiveTvAddTuner => 'Pridėti imtuvo įrenginį';

  @override
  String get adminLiveTvEditTuner => 'Edit tuner device';

  @override
  String get adminLiveTvTunerType => 'Tuner type';

  @override
  String get adminLiveTvDetectDevices => 'Detect my devices';

  @override
  String get adminLiveTvNoNewDevices => 'Naujų įrenginių nerasta';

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
  String get adminLiveTvAddProvider => 'Pridėti teikėją';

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
      'Pasirinkite programų paketą. Jei nė vieno nėra sąraše, patikrinkite naudotojo vardą, slaptažodį ir pašto kodą.';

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
    return 'Paskutinė veikla: $time';
  }

  @override
  String get adminCurrentPassword => 'Current password';

  @override
  String get adminChannelAccess => 'Channel access';

  @override
  String get adminDeviceAccess => 'Device access';

  @override
  String get adminDeleteFromAllLibraries => 'Visos bibliotekos';

  @override
  String get adminUserDisabledBanner =>
      'Šis naudotojas išjungtas. Norėdami leisti jam vėl prisijungti, išjunkite parinktį „Išjungta“ skiltyje „Leidimai“.';

  @override
  String get adminNewPasswordEmpty => 'Naujas slaptažodis negali būti tuščias';

  @override
  String get adminScheduleStartBeforeEnd =>
      'The start time must be before the end time';

  @override
  String get adminDashboardAlerts => 'Perspėjimai';

  @override
  String get adminSessionGoHome => 'Eiti į pagrindinį ekraną';

  @override
  String get adminPlayMethodRemux => 'Remuxing';

  @override
  String get adminPlayMethodDirectStream => 'Tiesioginis srautinis perdavimas';

  @override
  String get adminPlayMethodDirectPlay => 'Atkuriama tiesiogiai';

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
  String get adminLogLevelNone => 'Nėra';

  @override
  String get adminActivityAllUsers => 'Visi naudotojai';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Nepavyko';

  @override
  String get adminTaskResultCancelled => 'Cancelled';

  @override
  String get adminTaskResultAborted => 'Nutraukta dėl serverio išjungimo';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '${seconds}sek.';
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
    return '$minutes min.';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours val.';
  }

  @override
  String get adminTimeLimitHours => 'Time limit (hours)';

  @override
  String get adminTranscodingDecodingFor => 'Įjungti aparatinį dekodavimą';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Didžiausias gijų skaičius, kurį gali naudoti perkodavimas. Mažiau gijų sumažina procesoriaus apkrovą, bet gali būti per lėta sklandžiam atkūrimui.';

  @override
  String get adminTranscodingThreadMax => 'Max';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg path';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'The FFmpeg the server runs. It is set on the server, not here.';

  @override
  String get adminTranscodingAudioSeek => 'Garso prasukimo būdas';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Kaip serveris tvarko garsą, kai prasukate HLS srautą.';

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
      'Pasirinktinių paveikslėlių kraštinių santykis turėtų būti 16x9, o mažiausias dydis – 1920x1080.';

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
  String get adminNetworkingCustomCertPath =>
      'Pasirinktinio SSL sertifikato kelias';

  @override
  String get adminNetworkingCertPathHelp =>
      'Kelias iki PKCS #12 failo su sertifikatu ir privačiuoju raktu, skirto TLS pasirinktiniame domene.';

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
  String get adminRestoreInProgress => 'Vyksta atkūrimas';

  @override
  String get adminRestoreWaitingForServer =>
      'Waiting for the server to come back.';

  @override
  String get adminRestoreSucceeded => 'Restore completed';

  @override
  String get adminLogWatch => 'Žiūrėti';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'Apžvalga';

  @override
  String get adminGroupLibrary => 'Biblioteka';

  @override
  String get adminGroupPlayback => 'Atkūrimas';

  @override
  String get adminGroupPeople => 'Žmonės';

  @override
  String get adminGroupSystem => 'System';

  @override
  String get adminAreasLabel => 'Administratoriaus sritys';

  @override
  String get adminPagesLabel => 'Puslapiai';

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
  String get adminPageDescDisplay => 'Kaip bibliotekos rodomos naudotojams';

  @override
  String get adminPageDescMetadata => 'Default language, country and images';

  @override
  String get adminPageDescNfo => 'Kodi NFO reading and saving';

  @override
  String get adminPageDescLiveTv => 'Tuners, guide data and recordings';

  @override
  String get adminPageDescTranscoding =>
      'Aparatinis spartinimas, koduotuvai, tonų atvaizdavimas';

  @override
  String get adminPageDescResume => 'When items count as started or played';

  @override
  String get adminPageDescStreaming => 'Remote bitrate limit';

  @override
  String get adminPageDescTrickplay => 'Prasukimo peržiūros miniatiūros';

  @override
  String get adminPageDescUsers => 'Paskyros, prieiga ir tėvų kontrolė';

  @override
  String get adminPageDescDevices => 'Signed in devices and their names';

  @override
  String get adminPageDescApiKeys => 'Keys for apps and scripts';

  @override
  String get adminPageDescSettings =>
      'Server name, language, paths, performance';

  @override
  String get adminPageDescBranding =>
      'Prisijungimo pranešimas, pasirinktinis CSS, paleisties ekranas';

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
      'Naudoti įterptą epizodo informaciją';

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
  String get adminScheduleStart => 'Pradžia';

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
  String get continueAction => 'Tęsti';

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
  String get adminEnableHardwareAcceleration => 'Įjungti aparatinės spartinimą';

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
  String get adminProcessThreads => 'Apdoroti gijas';

  @override
  String get adminResumeLoadFailed => 'Nepavyko įkelti atnaujinimo nustatymų';

  @override
  String get adminResumeDescription =>
      'Konfigūruokite, kada turinys turėtų būti pažymėtas kaip iš dalies arba visiškai paleistas.';

  @override
  String get adminMinResumePercentage => 'Minimalus atnaujinimo procentas';

  @override
  String get adminMinResumeSubtitle =>
      'Turinys turi būti paleistas ilgiau nei šis procentas, kad būtų išsaugota pažanga';

  @override
  String get adminMaxResumePercentage => 'Maksimalus atnaujinimo procentas';

  @override
  String get adminMaxResumeSubtitle =>
      'Turinys laikomas visiškai paleistas po šio procento';

  @override
  String get adminMinResumeDuration =>
      'Minimali gyvenimo aprašymo trukmė (sekundėmis)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Prekės, trumpesnės nei ši, nėra atnaujinamos';

  @override
  String get adminMinAudiobookResume =>
      'Minimalus audioknygos tęsimo procentas';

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
      'Skaityti įvestį natūraliu kadrų dažniu';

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
  String get adminLogsJustNow => 'Tik dabar';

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
  String get adminMetadataFieldDisplayOrder => 'Display order';

  @override
  String get adminMetadataDisplayOrderAired => 'Aired';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Original air date';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absoliutus';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Skaitmeninis';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Story arc';

  @override
  String get adminMetadataDisplayOrderProduction => 'Production';

  @override
  String get adminMetadataDisplayOrderTv => 'televizorius';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternate';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regional';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternate DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Date modified';

  @override
  String get adminMetadataDisplayOrderSortName => 'Rikiavimo vardas';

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
  String get adminMetadataField3DFormat => '3D formatas';

  @override
  String get adminMetadataPersonKindActor => 'Aktorius';

  @override
  String get adminMetadataPersonKindDirector => 'Režisierius';

  @override
  String get adminMetadataPersonKindComposer => 'Composer';

  @override
  String get adminMetadataPersonKindWriter => 'Scenaristas';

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
  String get adminMetadataPersonKindArtist => 'Atlikėjas';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Albumo atlikėjas';

  @override
  String get adminMetadataPersonKindAuthor => 'Autorius';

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
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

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
  String get adminMetadataImageThumb => 'Nykštys';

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
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Nėra jūsų paiešką atitinkančių papildinių';

  @override
  String get adminPluginsNoneInstalled => 'Įskiepių nėra įdiegta';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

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
  String get adminTrickplayHwAccel => 'Įjungti aparatinės spartinimą';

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
  String get adminActivityJustNow => 'Tik dabar';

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
  String get adminResumeMinPct => 'Minimalus atnaujinimo procentas';

  @override
  String get adminResumeMinPctSubtitle =>
      'Turinys turi būti paleistas ilgiau nei šis procentas, kad būtų išsaugota pažanga';

  @override
  String get adminResumeMaxPct => 'Maksimalus atnaujinimo procentas';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Turinys laikomas visiškai paleistas po šio procento';

  @override
  String get adminResumeMinDuration =>
      'Minimali gyvenimo aprašymo trukmė (sekundėmis)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Prekės, trumpesnės nei ši, nėra atnaujinamos';

  @override
  String get adminTrickplayScanBehavior => 'Nuskaitymo elgsena';

  @override
  String get adminTrickplayProcessPriority => 'Proceso prioritetas';

  @override
  String get adminTrickplayTileWidth => 'Plytelių plotis';

  @override
  String get adminTrickplayTileHeight => 'Plytelių aukštis';

  @override
  String get adminTrickplayProcessThreads => 'Apdoroti gijas';

  @override
  String get adminTrickplayWidthResolutions => 'Pločio raiškos';

  @override
  String get adminMetadataDefault => 'Numatytoji';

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
      'Tęskite vietoje, nelaukdami lėtų narių';

  @override
  String get syncPlayRepeat => 'Pakartoti';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'Vienas';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'Sumaišytas';

  @override
  String get syncPlayShuffleModeSorted => 'Išrikiuota';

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
      'Watch together with everyone who joins';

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
      'Groups other people create on this server will show up here.';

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
  String get kidsShowsTitle => 'Mano serialai';

  @override
  String get kidsShowsSayIt => 'Say it';

  @override
  String get kidsShowsSpellIt => 'Spell it';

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
      'Sends them a message to turn off Kids Mode';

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
    return 'Įveskite vaikų režimo PIN kodą, kad perjungtumėte į $name';
  }

  @override
  String get kidsPlayerWords => 'Words on screen';

  @override
  String get kidsPlayerAlmostDone => 'Almost done!';

  @override
  String get pinIncorrect => 'Neteisingas PIN kodas';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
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
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Pašalinti $item iš $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => 'Dainų žodžių nėra';

  @override
  String get upNext => 'Toliau';

  @override
  String get playNext => 'Leisti kitą';

  @override
  String get stillWatchingContent =>
      'Atkūrimas buvo pristabdytas. Ar vis dar žiūrite?';

  @override
  String get stillWatchingStop => 'Stabdyti';

  @override
  String get stillWatchingContinue => 'Tęsti';

  @override
  String skipSegment(String segment) {
    return 'Praleisti $segment';
  }

  @override
  String get liveTv => 'Tiesioginė TV';

  @override
  String get continueWatchingAndNextUp => 'Tęsti žiūrėjimą ir Toliau';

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
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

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
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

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
      'Slėpti iš „Tęsti žiūrėjimą“';

  @override
  String get contextMenuHideFromNextUp => 'Slėpti iš „Toliau“';

  @override
  String get contextMenuAddToCollection => 'Pridėti į kolekciją';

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
      'Šiame įrenginyje nėra saugios saugyklos, todėl sertifikato išsaugoti nepavyksta. Linux sistemoje įdiekite libsecret ir bandykite dar kartą.';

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
  String get clientCertAddButton => 'Pridėti kliento sertifikatą';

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
  String get clientCertAdd => 'Pridėti sertifikatą';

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
  String get useNativeEmulator => 'Native Emulation';

  @override
  String get useNativeEmulatorSubtitle =>
      'Žaidimus leisti vietiniais branduoliais vietoj EmulatorJS žiniatinklio leistuvo';

  @override
  String get emulatorCores => 'Emulator Cores';

  @override
  String get emulatorCoresSubtitle =>
      'Atsisiųskite sistemas, kad žaidimai būtų leidžiami programoje';

  @override
  String get emulatorCoresDescription =>
      'Pasirinkite, kurias sistemas įdiegti. Branduolius teikia libretro projektas, ir jie leidžia žaidimams veikti vietoje, o ne naršyklės rodinyje.';

  @override
  String get emulatorCoreDownloading => 'Atsisiunčiama';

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
  String get settingsSkipIntrosAndOutros => 'Praleisti įžangas ir pabaigas?';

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
      'Automatiškai paslėpti įžangos ir pabaigos praleidimo mygtuką po kelių sekundžių.';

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
  String get settingsHideControlsAfter => 'Hide Controls After';

  @override
  String get settingsHideControlsAfterDescription =>
      'Kiek laiko leistuvo valdikliai lieka ekrane po paskutinio mygtuko paspaudimo, palietimo ar pelės judesio.';

  @override
  String get settingsHdrControlsDimming => 'Dim Controls in HDR';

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
      'Išplėstinis rodo pilną kortelę su epizodo iliustracija ir aprašu. Minimalus rodo kompaktišką atgalinio skaičiavimo kortelę. Išjungta visiškai paslepia raginimą.';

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
    return 'Neseniai pridėta medija: $libraryName';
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
      'Išplėstinis. Nukreipia garsą ir vaizdą per susietą aparatinį kelią. Pagal numatytuosius nustatymus išjungta, nes kai kuriuose įrenginiuose sukelia garso ir vaizdo trikdžius.';

  @override
  String get mapDolbyVisionP7Title =>
      'Visada leisti Dolby Vision 7 profilį kaip HDR10';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Praleisti 8 profilio konvertavimą ir iš Dolby Vision 7 profilio srautų pašalinti duomenis, paliekant su HDR10 suderinamą HEVC. Naudokite tai, jei konvertuoti srautai atrodo neteisingai.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Naudokite įterptus subtitrų stilius';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Taikykite spalvas, šriftus ir padėtį, įterptą į subtitrų takelį. Išjunkite, kad galėtumėte naudoti antraščių stiliaus nuostatas.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Naudoti įterptus subtitrų šriftų dydžius';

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
      'Couldn\'t download this theme. Check your connection and try again.';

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
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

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
  String get themeLayoutMediaBar => 'Medijos juostos išdėstymas';

  @override
  String get themeScreenLayouts => 'Use the Theme\'s Layout';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName išdėsto medijos juostą savaip, vietoj aukščiau pasirinkto režimo';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName lays out this page its own way, in place of the style above';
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
  String get homeRowsSection => 'Pradžios eilutės';

  @override
  String get rowsType => 'Eilučių tipas';

  @override
  String get rowsTypeDescription =>
      'Classic išlaiko kiekvienos eilutės paveikslėlio tipą ir informacijos sluoksnį. Modern naudoja eilutes, kuriose portretiniai paveikslėliai keičiami fonu. Carousel prideda išsamios informacijos skydelį po kiekviena eilute.';

  @override
  String get modernCardsOnMyMediaRow => 'Modern cards on My Media row';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Rodyti tinkinamus plakatus, kurie pasirinkus išsiplečia. Išjunkite, kad visada būtų rodoma horizontali miniatiūra.';

  @override
  String get homeRowsAllRows => 'Visos eilutės';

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
  String get homeRowOptions => 'Parinktys';

  @override
  String get homeRowShowOnHome => 'Rodyti pagrindiniame ekrane';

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
  String get sortOrder => 'Rikiavimo tvarka';

  @override
  String get ascending => 'Didėjančia tvarka';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Rodyti mėgstamų eilutes';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Rodyti mėgstamus filmus, serialus ir kitas mėgstamų įrašų eilutes pagrindinio ekrano skiltyse.';

  @override
  String get favoritesRowSorting => 'Eilutės „Mėgstami“ rikiavimas';

  @override
  String get favoritesRowSortingDescription =>
      'Rikiuoti mėgstamų eilutes pagal pridėjimo datą, išleidimo datą, abėcėlę ir kt.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Rikiuokite mėgstamų eilutes didėjimo arba mažėjimo tvarka.';

  @override
  String get displayCollectionsRows => 'Rodyti kolekcijų eilutes';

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
  String get displayGenresRows => 'Rodyti žanrų eilutes';

  @override
  String get displayGenresRowsSubtitle =>
      'Rodyti „Žanrai“ eilutes pagrindinio ekrano skiltyse.';

  @override
  String get genresRowSorting => 'Žanrų eilutės rikiavimas';

  @override
  String get genresRowSortingDescription =>
      'Rikiuoti žanrų eilutes pagal pridėjimo datą, išleidimo datą, abėcėlę ir kt.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Žanrai Eilutės elementai';

  @override
  String get genresRowItemsDescription =>
      'Rodyti „Filmai“, „Serialai“, arba abu „Žanrai“ eilutėse.';

  @override
  String get displayStudiosRows => 'Display Studio Row';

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
      'Rodyti eilutes „Pagal tai, ką žiūrėjote“';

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
  String get sinceYouWatchedSourceItem => 'Source Item';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Pasirinkite šaltinio elementą, pagal kurį bus teikiamos rekomendacijos';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Neseniai žiūrėta';

  @override
  String get sinceYouWatchedNumRows => 'Number of Rows to Add';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Pasirinkite, kiek eilučių „Pagal tai, ką žiūrėjote“ rodyti (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Include Previously Watched';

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
      'Choose Ascending or Descending sort order.';

  @override
  String get selectStudiosToInclude => 'Select Studios to Include';

  @override
  String get selectStudiosToIncludeDescription =>
      'Select which studios should be included on the home row.';

  @override
  String get selectAllStudios => 'Pasirinkti viską';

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
  String get filtersHeader => 'Filtrai';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'Rodyti grojaraščių eilutes';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Rodyti „Grojaraščiai“ eilutes pagrindinio ekrano skiltyse.';

  @override
  String get playlistsRowSorting => 'Grojaraščio eilutės rikiavimas';

  @override
  String get playlistsRowSortingDescription =>
      'Rikiuoti grojaraščių eilutes pagal pridėjimo datą, išleidimo datą, abėcėlę ir kt.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Rodyti atskirus epizodus';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Išskleisti serialus, kad kiekvienas epizodas būtų rodomas atskirai.';

  @override
  String get displayAudioRows => 'Rodyti garso eilutes';

  @override
  String get displayAudioRowsSubtitle =>
      'Rodyti garso įrašų eilutes pagrindiniame ekrane.';

  @override
  String get audioRowsSorting => 'Garso eilučių rikiavimas';

  @override
  String get audioRowsSortingDescription =>
      'Rikiuoti garso įrašų eilutes pagal pridėjimo datą, išleidimo datą, abėcėlę ir kt.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get sorting => 'Sorting';

  @override
  String get imdbRowsSorting => 'IMDb Row Sorting';

  @override
  String get imdbRowsSortingDescription =>
      'Rikiuoti IMDb eilutes pagal pavadinimą, išleidimo datą, įvertinimą ir kitus kriterijus.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Sort IMDb rows in ascending or descending order.';

  @override
  String get tmdbRowsSorting => 'TMDB Row Sorting';

  @override
  String get tmdbRowsSortingDescription =>
      'Rikiuoti TMDB eilutes pagal pavadinimą, išleidimo datą, įvertinimą ir kitus kriterijus.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Sort TMDB rows in ascending or descending order.';

  @override
  String get seerrRowsSorting => 'Seerr Row Sorting';

  @override
  String get seerrRowsSortingDescription =>
      'Rikiuoti Seerr eilutes pagal pavadinimą, išleidimo datą, įvertinimą ir kitus kriterijus.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Rikiuoti Seerr eilutes didėjimo arba mažėjimo tvarka.';

  @override
  String get externalRowSortDefault => 'Default (List Order)';

  @override
  String get externalRowSortName => 'Vardas';

  @override
  String get externalRowSortReleaseDate => 'Išleidimo data';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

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
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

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
      '„Praleisti pabaigos titrus“ pakeisti „Toliau“ rodymu';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Rodyti „Toliau“ kortelę vietoj mygtuko „Praleisti pabaigos titrus“.';

  @override
  String get playerRouting => 'Leistuvo parinkimas';

  @override
  String get preferSoftwareDecoders =>
      'Teikti pirmenybę programiniams dekoderiams';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Prieš aparatūros dekoderius naudokite FFmpeg (garso) ir libgav1 (AV1). Išjungti, jei nutrūksta HDMI garso perdavimas.';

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
  String get cadenceSlowdown => 'Sklandus 24 kadr./sek. 60 Hz televizoriuje';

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
      'Kiek į priekį įkeliamas vaizdo įrašas jį atkuriant. Didesnė reikšmė padeda esant silpnam ryšiui, bet naudoja daugiau vietos. Tiesioginės TV ir perkoduojamų vaizdo įrašų tai neliečia.';

  @override
  String get bufferAheadWholeVideo => 'Whole video';

  @override
  String get cadenceTipTitle => 'Turn On Match Frame Rate';

  @override
  String get cadenceTipMessage =>
      'This video can\'t play smoothly at your TV\'s current refresh rate. On your Apple TV, open Settings > Video and Audio > Match Content and turn on Match Frame Rate.';

  @override
  String get cadenceTipSlowdownHint =>
      'Arba Moonfin skiltyje Atkūrimas > Kokybė ir dekodavimas įjunkite „Sklandus 24 kadr./sek. 60 Hz televizoriuje“.';

  @override
  String get useExternalPlayer => 'Visada naudoti išorinį leistuvą';

  @override
  String get useExternalPlayerSubtitle =>
      'Atidaryti vaizdo įrašą jūsų pasirinktoje išorinėje programėlėje Android TV įrenginiuose.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'Automatinis eilių sudarymas';

  @override
  String get preferSdhSubtitles => 'Pirmenybė teikiama SDH subtitrams';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Automatinio pasirinkimo metu pirmenybę teikti SDH/CC subtitrų takeliams.';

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
  String get quickSubtitleToggle => 'Greitas subtitrų perjungimas';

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
  String get watchAgain => 'Žiūrėti dar kartą';

  @override
  String get guestAppearances => 'Svečių pasirodymai';

  @override
  String get appearancesSeerr => 'Pasirodymai (Seerr)';

  @override
  String get crewContributionsSeerr => 'Kūrybinės grupės darbai (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'Žiūrėkite su grupe';

  @override
  String get watchPartyGroupSubtitles => 'Subtitrai visiems';

  @override
  String get watchPartyOwnSubtitles => 'Kiekvieno žmogaus pasirinkimas';

  @override
  String get watchPartyLobby => 'Laukiamajame';

  @override
  String get watchPartyUpNextLabel => 'Toliau';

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
    return 'Toliau: $title';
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
  String get watchPartyDuringParty => 'During a party';

  @override
  String get watchPartyChatOverlay => 'Rodyti pokalbį virš vaizdo';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Naujos žinutės rodomos kelias sekundes';

  @override
  String get watchPartyAlerts => 'Party alerts';

  @override
  String get watchPartyAlertsSubtitle =>
      'Tell me when someone on this server starts one';

  @override
  String get watchPartyJoinWithCode => 'Prisijungti su kodu';

  @override
  String get watchPartyOnThisServer => 'On this server';

  @override
  String watchPartyCountOnServer(int count) {
    return 'Serveryje: $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'You need access to the item to join. A room closes when its last person leaves.';

  @override
  String get watchPartyRoomsEmpty =>
      'Čia rodomi bendri žiūrėjimai, prie kurių galite prisijungti. Turite kodą? Pasirinkite „Prisijungti su kodu“.';

  @override
  String get watchPartyPasteHint =>
      'Pasting an invite link here works too. On a phone, the link opens Moonfin straight into the party.';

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
      'Paprašykite serverio administratoriaus įdiegti Moonbase papildinį. Jellyfin platformoje SyncPlay veikia ir be jo.';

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
  String get watchPartyStatusBuffering => 'Buferizavimas';

  @override
  String get watchPartyStatusNotWatching => 'Not watching';

  @override
  String get watchPartyStatusReady => 'Ready';

  @override
  String get watchPartyStatusJoining => 'Joining';

  @override
  String get watchPartyHost => 'Šeimininkas';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Waiting for $name\'s player';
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
    return 'Starting anyway in $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Starting together';

  @override
  String watchPartyToastPaused(String name) {
    return '$name pristabdė';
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
  String get watchPartyBackToClose => 'Atgal, kad uždaryti';

  @override
  String get watchPartyType => 'Tipas';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'No way';

  @override
  String get watchPartyReplyPausePlease => 'Prašau, pristabdyti';

  @override
  String get watchPartyReplyBrb => 'Brb';

  @override
  String get watchPartyReplyAgain => 'Dar kartą!';

  @override
  String get watchPartyReactionLove => 'Love';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Wow';

  @override
  String get watchPartyReactionSad => 'Liūdnas';

  @override
  String get watchPartyReactionFire => 'Ugnis';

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
  String get watchPartyPinDigits => 'nuo 4 iki 8 skaičių';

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
      other: '$title · $count laukiamajame',
      few: '$title · $count laukiamajame',
      one: '$title · $count laukiamajame',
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
  String get disk => 'Diskas';

  @override
  String get openInBrowser => 'Atidaryti naršyklėje';

  @override
  String get achievementBadges => 'Pasiekimų ženkliukai';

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
  String get achievementsQuests => 'Quests';

  @override
  String achievementsQuestCount(int count) {
    return 'Atlikta: $count';
  }

  @override
  String get achievementsLeaderboard => 'Leaderboard';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Kaip jums sekasi, palyginti su kitais šio serverio naudotojais';

  @override
  String get achievementsRecap => 'Recap';

  @override
  String get achievementsRecapSubtitle => 'What you watched recently';

  @override
  String get achievementsLibraryCompletion => 'Library completion';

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
  String get achievementsTopRank => 'Top rank reached';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points taškų iki $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days day streak';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Geriausia: $days d.';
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
  String get achievementsProgressLabel => 'Eiga';

  @override
  String get achievementsLoadout => 'Loadout';

  @override
  String get achievementsLoadoutSubtitle =>
      'Score to spend and the boosts you hold';

  @override
  String get achievementsAppearance => 'Išvaizda';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatarai';

  @override
  String get achievementsTitles => 'Pavadinimai';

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
  String get achievementsStatsWatched => 'Žiūrėta';

  @override
  String get achievementsStatsBests => 'Geriausi';

  @override
  String get achievementsStatsHabits => 'Įpročiai';

  @override
  String get achievementsStatsVariety => 'Variety';

  @override
  String get achievementsStatsServer => 'This server';

  @override
  String get achievementsStatsClock => 'When you watch';

  @override
  String get achievementsStatItems => 'Items watched';

  @override
  String get achievementsStatMovies => 'Peržiūrėti filmai';

  @override
  String get achievementsStatSeries => 'Series finished';

  @override
  String get achievementsStatHours => 'Hours watched';

  @override
  String get achievementsStatDays => 'Days watched';

  @override
  String get achievementsStatRewatches => 'Rewatches';

  @override
  String get achievementsStatBestWatchStreak => 'Geriausia žiūrėjimų serija';

  @override
  String get achievementsStatBestLoginStreak => 'Geriausia prisijungimų serija';

  @override
  String get achievementsStatMostEpisodes => 'Daugiausia epizodų per dieną';

  @override
  String get achievementsStatMostMovies => 'Daugiausia filmų per dieną';

  @override
  String get achievementsStatLongestItem => 'Longest single item';

  @override
  String get achievementsStatBestCombo => 'Geriausias derinys';

  @override
  String get achievementsStatLateNight => 'Late night sessions';

  @override
  String get achievementsStatEarlyMorning => 'Early morning sessions';

  @override
  String get achievementsStatWeekend => 'Weekend sessions';

  @override
  String get achievementsStatDaysSignedIn => 'Days signed in';

  @override
  String get achievementsStatLibraries => 'Aplankytos bibliotekos';

  @override
  String get achievementsStatGenres => 'Genres watched';

  @override
  String get achievementsStatDecades => 'Decades watched';

  @override
  String get achievementsStatCountries => 'Countries watched';

  @override
  String get achievementsStatLanguages => 'Languages watched';

  @override
  String get achievementsStatUsers => 'Naudotojai';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'Veikla';

  @override
  String get achievementsActivitySubtitle =>
      'What the server has unlocked lately';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user atrakino $badge';
  }

  @override
  String get achievementsShop => 'Parduotuvė';

  @override
  String get achievementsShopSubtitle => 'Spend score on more boosts';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Nothing for sale right now.';

  @override
  String get achievementsBuyConfirm => 'Pirkti tai?';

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
      'Kitas jūsų pabaigtas elementas ženkleliams įskaitomas dvigubai.';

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
      other: '$count sulaikytų',
      few: '$count sulaikyti',
      one: '$count sulaikytas',
      zero: 'Nėra sulaikytų',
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
  String get achievementsTopActors => 'Top actors';

  @override
  String get achievementsLoadFailed => 'Could not load your achievements.';

  @override
  String get friends => 'Draugai';

  @override
  String get friendsSubtitle =>
      'See who\'s online and chat with people on this server';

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
  String get friendsRequests => 'Friend requests';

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
  String get friendsAddSubtitle => 'Find people on this server';

  @override
  String get friendsPrivacy => 'Privacy';

  @override
  String get friendsPrivacySubtitle => 'What your friends can see';

  @override
  String get friendsOnline => 'Online';

  @override
  String get friendsOffline => 'Neprisijungęs';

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
  String get friendsAccept => 'Priimti';

  @override
  String get friendsDecline => 'Atmesti';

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
  String get friendsSendRequest => 'Pridėti kaip draugą';

  @override
  String get friendsSendMessage => 'Send message';

  @override
  String friendsOpenItem(String title) {
    return 'Atidaryti $title';
  }

  @override
  String get friendsRemove => 'Remove friend';

  @override
  String friendsRemoveBody(String name) {
    return 'Remove $name from your friends? You can add them again later.';
  }

  @override
  String get friendsBlock => 'Užblokuoti';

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
  String get friendsBlocked => 'Užblokuoti naudotojai';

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
      'Rodyti reklamjuostę, kai draugas jums parašo žinutę';

  @override
  String get friendsMuteDuringPlayback => 'Mute During Playback';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Jokių pranešimų juostų, kai rodomas vaizdo įrašas arba žaidžiamas žaidimas';

  @override
  String get friendsSaveFailed => 'Could not save your settings.';

  @override
  String get chatNew => 'Naujas pranešimas';

  @override
  String get chatNewSubtitle => 'Start a chat with a friend';

  @override
  String get chatNewGroup => 'Nauja grupė';

  @override
  String get chatNewGroupSubtitle => 'Chat with several friends at once';

  @override
  String get chatNone => 'Kol kas nėra žinučių.';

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
  String get chatOwner => 'Owner';

  @override
  String get chatAdmin => 'Administratorius';

  @override
  String get chatMakeAdmin => 'Make admin';

  @override
  String get chatRemoveAdmin => 'Remove admin';

  @override
  String get chatRemoveMember => 'Remove from group';

  @override
  String get chatAddMember => 'Pridėti žmonių';

  @override
  String get chatNobodyToAdd => 'No one left to add.';

  @override
  String get chatLeave => 'Išeiti iš grupės';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'Sukurti grupę';

  @override
  String get chatPickMembers => 'Pick at least two friends';

  @override
  String chatNewMessageFrom(String name) {
    return 'Naujas pranešimas nuo $name';
  }

  @override
  String get chatImageTooLarge => 'That image is over 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Only PNG, JPEG, GIF and WebP images can be sent.';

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
  String get adminServerAdministrationTitle => 'Serverio administravimas';

  @override
  String get adminServerPathData => 'Duomenys';

  @override
  String get adminServerPathImageCache => 'Vaizdo talpykla';

  @override
  String get adminServerPathCache => 'Talpykla';

  @override
  String get adminServerPathLogs => 'Rąstai';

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
    return 'Įterptasis atvaizdavimo įrenginys nepavyko ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Nepavyko pateikti EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Trūksta vietinio skaitytuvo failo: $uri';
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
  String get audiobookFullTimeline => 'Full Timeline';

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
    return 'Tip: If your audio receiver or soundbar supports $codec, enable Audio Passthrough in Audio settings.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Garso kanalų skaičius ($channels kan.) viršija leistuvo limitą.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Tip: Adjust \'Max Audio Channels\' or multichannel downmixing in Audio settings.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ASS/SSA subtitrams reikalingas perkodavimas, nes išjungtas tiesioginis atkūrimas.';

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
      'Pagal naudotojo nustatymus, Dolby Vision atsarginiam variantui teikiama pirmenybė perkodavimui.';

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
      'Garso diskretizavimo dažnis nepalaikomas.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Garso bitų gylis nepalaikomas.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Video reference frames exceed player limits.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfinis vaizdo įrašas nepalaikomas.';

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
  String get sortAlphabetical => 'Pagal abėcėlę';

  @override
  String get sortReleaseAscending => 'Išleidimo tvarka (didėjančiai)';

  @override
  String get sortReleaseDescending => 'Išleidimo tvarka (mažėjančiai)';

  @override
  String get sortCustomDragDrop => 'Pasirinktinis (vilkti ir paleisti)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'Grojaraščio rikiavimo parinktys';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Atstatyti rikiavimą';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Žiūrėti iš naujo S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Žiūrėti grojaraštį iš naujo';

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
  String get removeFromWatchlist => 'Remove from Watchlist';

  @override
  String get watchlistUpdateFailed => 'Couldn\'t update watchlist';

  @override
  String get adminSearchParameters => 'Search Parameters';

  @override
  String get adminCurrentMetadata => 'Current Metadata';

  @override
  String get adminLabelYear => 'Metai';

  @override
  String get adminReplaceImages => 'Replace existing images';

  @override
  String get adminBackToSearch => 'Back to Search Criteria';

  @override
  String get grouping => 'Grupavimas';

  @override
  String get groupByType => 'Grupuoti pagal tipą';

  @override
  String get playlistTypes => 'Playlist Types';

  @override
  String get playlistTypeVideo => 'Vaizdo įrašas';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Garsas (Muzika)';

  @override
  String get playlistTypeAudiobook => 'Audioknyga';

  @override
  String get playlistTypeBook => 'Knyga';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'Garso grojaraščiai';

  @override
  String get audiobookPlaylistsSection => 'Audioknygų grojaraščiai';

  @override
  String get bookPlaylistsSection => 'Knygų grojaraščiai';

  @override
  String get photoPlaylistsSection => 'Photo Playlists';

  @override
  String get mixedPlaylistsSection => 'Mišrūs grojaraščiai';

  @override
  String get currentTime => 'Current Time';

  @override
  String get playbackTimeDisplay => 'Eigos juostos laikas';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Pasirinkite, kurie laiko rodmenys rodomi aplink atkūrimo eigos juostą.';

  @override
  String get playbackTimeTotal => 'Total duration';

  @override
  String get playbackTimeRemaining => 'Time remaining';

  @override
  String get playbackTimeEndsAt => 'Ends at';

  @override
  String get playbackTimeElapsed => 'Time elapsed';

  @override
  String get playbackTimeVideoSection => 'Vaizdo leistuvas';

  @override
  String get playbackTimeMusicSection => 'Music Player';

  @override
  String get playbackTimeSlotDescription =>
      'Choose what is shown here, or hide it.';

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
  String get showAlphabeticalFilters => 'Show Alphabet';

  @override
  String get libraryFolderView => 'Folder View';

  @override
  String get personalRatingStyle => 'Personal Rating Style';

  @override
  String get personalRatingThumbs => 'Like / dislike';

  @override
  String get personalRatingStars => '5 žvaigždės';

  @override
  String get personalRatingNumeric => 'Numeric score out of 10';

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
  String get filterInProgress => 'Eigoje';

  @override
  String get filterUnreleased => 'Neišleista';

  @override
  String get filterTrailers => 'Anonsai';

  @override
  String get filterExtras => 'Priedai';

  @override
  String get filterThemeSongs => 'Theme Songs';

  @override
  String get filterThemeVideos => 'Theme Videos';

  @override
  String get source => 'Šaltinis';

  @override
  String get years => 'Years';

  @override
  String get audioLanguage => 'Garso kalba';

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
  String get seerrOriginalLanguage => 'Originalo kalba';

  @override
  String get seerrRuntime => 'Trukmė';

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
  String get subtitleFont => 'Šriftas';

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
  String get hideDetailsMediaDescription => 'Slėpti medijos aprašą';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Slėpti filmo ar epizodo aprašomąjį tekstą.';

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
  String get hideMediaDescriptionEpisode => 'Epizodų puslapiai';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Slėpti aprašus epizodų informacijos puslapiuose, sezonų epizodų sąrašuose ir leistuvo šoniniame meniu';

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
      'Rodyti kiekvieno epizodo aprašą, trukmę ir eigą Minimalist stiliaus epizodų kortelėse.';

  @override
  String get hideHomeMediaDescription => 'Slėpti medijos aprašą';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Slėpti filmo ar epizodo aprašomąjį tekstą.';

  @override
  String get hideHomeWatchProgress => 'Slėpti žiūrėjimo eigą';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Slėpti eigos juostą plakatuose, kuriuos jau pradėjote žiūrėti.';

  @override
  String get hideHomeUnwatchedCount => 'Hide Unwatched Count';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Slėpti ženklelį, rodantį, kiek epizodų liko pažiūrėti.';

  @override
  String get continueWatchingAndNextUpHeader => 'Tęsti žiūrėjimą ir Toliau';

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
  String get setupTourQuestion => 'You\'re set. Here\'s what else is in here.';

  @override
  String get setupPlaybackLanguages => 'Atkūrimo kalbos';

  @override
  String get setupOptional => 'Optional';

  @override
  String get setupStyleClassic => 'Classic';

  @override
  String get setupStyleModern => 'Modern';

  @override
  String get setupRowsClassicHint => 'Compact. More rows on screen at once.';

  @override
  String get setupRowsModernHint => 'Larger cards with titles underneath.';

  @override
  String get setupRowsCarouselHint =>
      'Plakatai su dideliu išsamios informacijos skydeliu apačioje.';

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
      'The title centered over a full screen backdrop, with everything else down the page.';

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
      'Lit tabs over the title, a ticket to play, and each part of the page behind its own tab.';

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
  String get marqueeDirectPlayYes => 'Direct Play on this device';

  @override
  String get marqueeEpisodeDetails => 'Epizodo išsami informacija';

  @override
  String get marqueeOpenSeason => 'Open season';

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
  String get marqueeDirectPlayNo => 'Transcodes on this device';

  @override
  String get setupNavbarStyleQuestion => 'Kaip turėtų atrodyti apatinė juosta?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Kaip turėtų atrodyti viršutinė juosta?';

  @override
  String get setupSidebarStyleQuestion => 'Kaip turėtų atrodyti šoninė juosta?';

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
  String get setupTourBulletThemes => 'Pasirinktinės temos';

  @override
  String get setupTourBulletDownloads => 'Offline downloads';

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
  String get moonbaseFeatureRows =>
      'Pasirinktinės eilutės iš jūsų mėgstamų sąrašų';

  @override
  String get moonbaseFeatureGames =>
      'Retro žaidimai su sinchronizuotais išsaugojimais';

  @override
  String get moonbaseFeatureCalendar => 'Kalendorius: kas pasirodys netrukus';

  @override
  String get moonbaseFeatureCollections => 'Your own order for each collection';

  @override
  String get moonbaseFeatureMessages =>
      'Žinutės iš jūsų serverio administratoriaus';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase couldn\'t be installed. $error';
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
      'Tabs along the bottom edge, in easy reach of your thumb.';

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
  String get runSetupAgain => 'Run setup again';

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
  String get autoDownloadNewEpisodes =>
      'Automatiškai atsisiųsti naujus epizodus';

  @override
  String get autoDownloadStop => 'Stop auto-download';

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
  String get autoDownloadSection => 'Automatic downloads';

  @override
  String get autoDownloadEnable => 'Enable Automatic Downloads';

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
  String get removeWatchedDownloads => 'Remove Watched Downloads';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Kada pašalinti pačių atsisiųstus epizodus ir filmus. Pašalinami tik tie, kuriuos peržiūrite įjungę šią parinktį';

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
  String get autoDownloadDeleteNever => 'Niekada';

  @override
  String get autoDownloadDeleteImmediately => 'Right after watching';

  @override
  String get autoDownloadDeleteAfterDay => '1 diena po žiūrėjimo';

  @override
  String get autoDownloadDeleteAfterWeek => '1 week after watching';

  @override
  String get autoDownloadBackgroundRefresh => 'Check in the Background';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Leisti sistemai periodiškai tikrinti, ar yra naujų epizodų, kai Moonfin uždaryta';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Background App Refresh is disabled for Moonfin. Enable it in iOS Settings.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Background usage is restricted for Moonfin in Android Settings.';

  @override
  String get autoDownloadCheckNow => 'Check Now';

  @override
  String get autoDownloadChecking => 'Tikrinama...';

  @override
  String get autoDownloadNeverChecked => 'Not checked yet';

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
    return 'Last check $when failed: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Followed series';

  @override
  String get autoDownloadNoSubscriptions =>
      'Atidarykite serialą ir atsisiuntimo meniu pasirinkite „Automatiškai atsisiųsti naujus epizodus“';

  @override
  String get autoDownloadRemove => 'Stop following';

  @override
  String get autoDownloadStorageFull => 'Nepakanka vietos saugykloje';

  @override
  String get autoDownloadWaitingForWifi => 'Waiting for WiFi';

  @override
  String get downloadNotificationRunning => 'Atsisiunčiama';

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
      other: 'Atsisiuntimų baigti',
      few: 'Atsisiuntimai baigti',
      one: 'Atsisiuntimas baigtas',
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
  String get downloadNotificationFailedTitle => 'Download failed';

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
  String get pageTransitions => 'Page Transitions';

  @override
  String get pageTransitionsSubtitle =>
      'Reguliuoja išblukimo trukmę pereinant tarp puslapių';

  @override
  String get navigationSpeed => 'Navigation Speed';

  @override
  String get navigationSpeedSubtitle =>
      'Reguliuoja, kaip greitai žymeklis juda tarp elementų ir eilučių';

  @override
  String get modernCardsTransitionSpeed => 'Modern Cards Transition Speed';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Reguliuoja animacijos greitį išplečiant pasirinktos modernaus stiliaus kortelės';

  @override
  String get animationSpeedExtraSlow => 'Extra Slow';

  @override
  String get animationSpeedSlow => 'Lėtas';

  @override
  String get animationSpeedMedium => 'Vidutinis';

  @override
  String get animationSpeedFast => 'Greitas';

  @override
  String get animationSpeedOff => 'Išjungta';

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
  String get appleTvHomeScreen => 'Apple TV pagrindinis ekranas';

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
      'Pin up to 3 tabs between Home and You. Everything else is in the bottom navbar hub.';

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
      'In the Split style, Search always has its own button.';

  @override
  String get bottomNavbarButtonsNote =>
      'Tai nulemia, kas rodoma apatinėje navigacijos juostoje centre ir kuriuos skirtukus galite prisegti prie apatinės juostos. Skirtukai, kurie jau yra juostoje, čia nerodomi.';

  @override
  String get navYou => 'You';

  @override
  String get cinemaSkipPrerolls => 'Cinema Mode Skip Button';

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
  String get settingsSync => 'Settings Sync';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase papildinio sinchronizavimas ir tinkinimo profiliai';

  @override
  String get navigationBar => 'Navigacijos juosta';

  @override
  String get homeRows => 'Eilutės';

  @override
  String get arrangeRows => 'Arrange Rows';

  @override
  String get arrangeRowsSubtitle =>
      'Turn rows on and off and move them with Left and Right';

  @override
  String get homeRowsSubtitle => 'Turn rows on or off and change their order';

  @override
  String get rowOptions => 'Eilučių parinktys';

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
  String get advancedPlayback => 'Papildomi atkūrimo nustatymai';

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
      'Atsisiuntimai, saugojimo vieta ir paveikslėlių talpykla';

  @override
  String get settingsServicesSubtitle => 'Seerr and Achievement Badges';

  @override
  String get settingsSignInSection => 'Prisijungti';

  @override
  String get settingsFamilySection => 'Šeima';

  @override
  String get settingsServersSection => 'Serveriai';

  @override
  String get settingsLanguageSection => 'Kalba';

  @override
  String get settingsInputSection => 'Input';

  @override
  String get settingsMotionSection => 'Motion';

  @override
  String get settingsContentsSection => 'Turinys';

  @override
  String get settingsLooksSection => 'Looks';

  @override
  String get settingsAudioAndSubtitlesSection => 'Garsas ir subtitrai';

  @override
  String get settingsSkippingAndQueueSection => 'Skipping & Queue';

  @override
  String get settingsWatchTogetherSection => 'Bendri žiūrėjimai';

  @override
  String get settingsAdvancedSection => 'Išplėstinė';

  @override
  String get settingsDecodingAndRenderingSection => 'Decoding & Rendering';

  @override
  String get settingsAudioStreamSection => 'Garso srautas';

  @override
  String get settingsAudioOutputSection => 'Garso išvestis';

  @override
  String get settingsPassthroughSettingsSection => 'Passthrough Settings';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr Home Page Rows';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Išsaugotos pasirinktinės pagrindinio ekrano eilutės';

  @override
  String get settingsRewatchSection => 'Žiūrėti iš naujo';

  @override
  String get favoritesSwitchViewSection => 'Perjungti rodinį';

  @override
  String get playerSettingsSubtitle =>
      'Valdikliai, prasukimas, leistuvo mygtukai ir „trickplay“';

  @override
  String get siloPasswordChangeTitle => 'Pasirinkite naują slaptažodį';

  @override
  String get siloPasswordChangeMessage =>
      'This account has a temporary password. Choose a new one to finish signing in.';

  @override
  String get siloPasswordChangeNew => 'Naujas slaptažodis';

  @override
  String get siloPasswordChangeConfirm => 'Patvirtinkite naują slaptažodį';

  @override
  String get siloPasswordChangeSubmit => 'Change password';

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
  String get playlistSortReleaseDate => 'Išleidimo data';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'Trukmė';

  @override
  String get playlistSortLastPlayed => 'Paskutiniai paleisti';

  @override
  String get playlistSortPlayCount => 'Play Count';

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
  String get playlistNoMatchingTracks => 'No tracks match the active filters';

  @override
  String get librarySortPlaylistOrder => 'Playlist Order';

  @override
  String get librarySortDateAdded => 'Pridėjimo data';

  @override
  String get librarySortDateEpisodeAdded => 'Epizodo pridėjimo data';

  @override
  String get librarySortParentalRating => 'Amžiaus cenzas';

  @override
  String get librarySortMyRating => 'My Rating';

  @override
  String get librarySortAlbumArtist => 'Albumo atlikėjas';

  @override
  String get librarySortAlbum => 'Albumas';

  @override
  String get librarySortArtist => 'Atlikėjas';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'Žanras';

  @override
  String get librarySortFoldersFirst => 'Folders First';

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
  String get detailsBackdropFullScreen => 'Visas ekranas';

  @override
  String get detailsBackdropFit => 'Talpinti';

  @override
  String get libraryBackdrops => 'Library Backdrops';

  @override
  String get playbackInfoChannel => 'Kanalas';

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
  String get playbackInfoFile => 'Failas';

  @override
  String get playbackInfoTechnical => 'Technical';

  @override
  String get playbackInfoDevice => 'Device';

  @override
  String get playbackInfoAudioRoute => 'Audio Route';

  @override
  String get playbackInfoSurround51 => '5.1 erdvinis';

  @override
  String get playbackInfoSurround71 => '7.1 erdvinis';

  @override
  String playbackInfoChannelCount(int count) {
    return 'Kanalai: $count';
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
    return '$rate kadr./sek. ($source)';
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
  String get playbackInfoProgressive => 'Progresyvus';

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
      'Šis įrenginys negali atkurti anamorfinio vaizdo įrašo';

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
  String get settingsApplePlayerUi => 'Vaizdo leistuvas';

  @override
  String get settingsApplePlayerUiStandard => 'Standard';

  @override
  String get settingsApplePlayerUiNative => 'Savitasis Apple stilius';

  @override
  String get playerTransportPosition => 'Leistuvo mygtukai';

  @override
  String get playerTransportPositionDescription =>
      'Rodyti paleidimo, praleidimo ir prasukimo mygtukus vaizdo viduryje arba apatinėje juostoje';

  @override
  String get playerTransportOnScreen => 'On screen';

  @override
  String get playerTransportDocked => 'Prikabintas';

  @override
  String get incompleteRecording => 'Incomplete';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded iš $expected min.';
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
  String get recordPromptLater => 'Future showing';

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
      'Matched by title and description only. Check it\'s the same program.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'The descriptions differ, so this may be a different program.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Tas pats epizodas (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Jau suplanuota įrašyti';

  @override
  String get recordPromptTomorrow => 'Rytoj';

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
  String get siloApproveSignInApprove => 'Patvirtinti';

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
      'Šiam Silo serveriui reikalinga naujesnė Moonfin versija. Atnaujinkite Moonfin, kad galėtumėte juo naudotis.';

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
      'Playback isn\'t available on this Silo server.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Šiam Silo serveriui leisti reikalinga naujesnė Moonfin versija.';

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
      other: '$count anonsų',
      few: '$count anonsai',
      one: '$count anonsas',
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
    return 'Susieta su $username';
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
  String get readOnTmdb => 'Read on TMDB';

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
    return 'Checking $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Check the address and port, and that the server is running.';

  @override
  String get addServerFound => 'Serveris rastas';

  @override
  String get addServerFoundNote => 'Tęskite ir pasirinkite, kas prisijungia.';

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
  String get libraryZToA => 'Z to A';

  @override
  String get musicSortYear => 'Metai';

  @override
  String get musicFilter => 'Filter';

  @override
  String get musicGenreFilterTitle => 'Filter by Genre';

  @override
  String get openAlbum => 'Open Album';

  @override
  String get openPlaylist => 'Open Playlist';

  @override
  String get allSongsAToZ => 'Visos dainos nuo A iki Ž';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Viskas';

  @override
  String get musicMixEverythingSubtitle => '300 atsitiktinių dainų';

  @override
  String get mostPlayed => 'Most Played';

  @override
  String get musicMixMostPlayedSubtitle => 'Your top 100';

  @override
  String get musicMixFreshArrivals => 'Fresh Arrivals';

  @override
  String get musicMixFreshArrivalsSubtitle => 'Naujausios 100 dainų';

  @override
  String get musicMixRediscover => 'Rediscover';

  @override
  String get musicMixRediscoverSubtitle =>
      'Mėgstami, kurių pastaruoju metu nežiūrėjote';

  @override
  String get musicSortMostAlbums => 'Most Albums';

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
  String get bookSortZToA => 'Z to A';

  @override
  String get bookSortMostTitles => 'Most Titles';

  @override
  String get bookSurpriseMe => 'Nustebink mane';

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
    return 'Rodoma „$screen“ peržiūroje';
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
      'Tai keičia tik vienos kolekcijos eilutes pridėtas eilutes. Kolekcijų eilutės atrodo taip pat.';

  @override
  String get settingsPreviewSaved => 'Išsaugota';

  @override
  String get smartSearch => 'Smart Search';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Smart Search on $seerr';
  }

  @override
  String get calendar => 'Kalendorius';

  @override
  String get showCalendarButton => 'Rodyti „Kalendorius“ mygtuką';

  @override
  String get showCalendarButtonSubtitle =>
      'Rodyti būsimų epizodų ir filmų kalendorių navigacijos juostoje';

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
  String get calendarBadgeSeriesPremiere => 'Series premiere';

  @override
  String get calendarBadgeSeasonPremiere => 'Naujas sezonas';

  @override
  String get calendarBadgeSeasonFinale => 'Finalas';

  @override
  String get calendarBadgeMidseasonFinale => 'Midseason finale';

  @override
  String get calendarBadgeSeriesFinale => 'Series finale';

  @override
  String get calendarBadgeNew => 'NAUJAS';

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
  String get calendarSettingsView => 'Žiūrėti';

  @override
  String get calendarSettingsStyle => 'Kalendoriaus stilius';

  @override
  String get calendarSettingsStyleDescription =>
      'What the Calendar button opens. The full month is one button away in both.';

  @override
  String get calendarSettingsStyleAgenda => 'Tvarkarašti';

  @override
  String get calendarSettingsStyleCountdown => 'Atgalinis skaičiavimas';

  @override
  String get calendarSettingsWeekStart => 'Week starts on';

  @override
  String get calendarSettingsWhatShows => 'What shows';

  @override
  String get calendarSettingsScope => 'Show';

  @override
  String get calendarSettingsScopeDescription =>
      '„Mano serialai“ išsaugo serialus, kuriuos pažymėjote kaip mėgstamus arba pradėjote žiūrėti';

  @override
  String get calendarSettingsScopeEverything => 'Viskas';

  @override
  String get calendarSettingsScopeMyShows => 'Mano serialai';

  @override
  String get calendarSettingsUnmonitored => 'Include unmonitored';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Taip pat rodyti epizodus ir filmus, kurių Sonarr ir Radarr nėra nustatyti atsisiųsti';

  @override
  String get calendarSettingsSpecials => 'Specialūs pasiūlymai';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      '0 sezono epizodai, pavyzdžiui, papildomi epizodai ir šventiniai specialieji epizodai';

  @override
  String get calendarSettingsBadges => 'Premiere and finale tags';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Žymėti premjeras, finalus ir naujus sezonus';

  @override
  String get calendarSettingsColorBy => 'Color by';

  @override
  String get calendarSettingsColorByDescription =>
      'Tipas atskiria epizodus nuo filmų. Būsena rodo, kas yra jūsų bibliotekoje, kas netrukus pasirodys, o ko trūksta.';

  @override
  String get calendarSettingsColorByType => 'Tipas';

  @override
  String get calendarSettingsImageType => 'Card image';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Iliustracija „Atgalinio skaičiavimo“ eilutėse';

  @override
  String get calendarSettingsSpoilerSafe => 'Spoiler safe';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Slėpti epizodų pavadinimus ir miniatiūras, kuriuos dar nežiūrėjote';

  @override
  String get calendarSettingsActions => 'Veiksmai';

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
      'Rodyti Seerr užklausos mygtuką trūkstamiems filmams ir sezonams';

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
  String get afterHoursLandscapeNote => 'Turns to landscape while you play';

  @override
  String get afterHoursTouch => 'Touch';

  @override
  String get afterHoursNewTag => 'NAUJAS';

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
      'Dėl blogo kodavimo vaizdas pilnas kvadratinių artefaktų, kurie kiekvieną sekundę šiek tiek nusileidžia žemyn. Atmuškite paleidimo mygtuką nuo prasukimo juostos, kad juos pašalintumėte, kol jie nepasiekė juostos.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Left and Right slide the scrubber. The ball launches on its own.';

  @override
  String get afterHoursPixelPurgeTouch => 'Drag to slide the scrubber.';

  @override
  String get afterHoursHowToPlay => 'Kaip žaisti';

  @override
  String get afterHoursStart => 'Pradžia';

  @override
  String get afterHoursBackToGame => 'Grįžti į žaidimą';

  @override
  String get afterHoursEnemies => 'Enemies';

  @override
  String get afterHoursObstacles => 'Obstacles';

  @override
  String get afterHoursPowerups => 'Powerups';

  @override
  String get afterHoursCastShieldLine => 'A shield that takes one hit.';

  @override
  String get afterHoursCastPointsLine => 'Po 25 taškus.';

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
  String get afterHoursCastStatic => 'Statiškas';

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
  String get siloSectionNextInYourSeries => 'Kitas jūsų serialuose';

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
    return 'Neseniai išleisti epizodai bibliotekoje „$library“';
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
  String get siloSectionSeasonalChristmasClassics => 'Kalėdinė klasika';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Kalėdinės komedijos';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Kalėdos šeimai';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Kalėdų mėgstami';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark Christmas';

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
      other: 'Šį įrašą įrašinėja dar $count naudotojų',
      few: 'Šį įrašą įrašinėja dar $count naudotojai',
      one: 'Šį įrašą įrašinėja dar $count naudotojas',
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
  String get sharedCancelForEveryone => 'Cancel for Everyone';

  @override
  String get sharedDeleteForEveryone => 'Delete for Everyone';

  @override
  String get sharedSeriesChange =>
      'Šį serialą įrašo ir kiti naudotojai. Pakeitimai taikomi visiems.';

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
  String get originalTitleModeOff => 'Išjungta';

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
  String get readerLayoutVertical => 'Vertikali';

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
  String get readerContents => 'Turinys';

  @override
  String get readerHighlights => 'Highlights';

  @override
  String get readerNoHighlights => 'No highlights yet';

  @override
  String get readerSettings => 'Reading settings';

  @override
  String get readerThemeOriginal => 'Originalus';

  @override
  String get readerThemePaper => 'Popierius';

  @override
  String get readerThemeQuiet => 'Tyla';

  @override
  String get readerThemeCalm => 'Rami';

  @override
  String get readerThemeNight => 'Naktis';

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
  String get readerBold => 'Paryškintas';

  @override
  String get readerScroll => 'Scroll';

  @override
  String get readerInvertColors => 'Invert colors';

  @override
  String get readerMarkRead => 'Mark read';

  @override
  String get readerReload => 'Reload';

  @override
  String get readerFontBook => 'Knyga';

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
    return 'Klausimas $current iš $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current iš $total';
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
  String get shufflePickTypeTitle => 'Filmas ar serialas?';

  @override
  String get shufflePickTypeSub => 'Pick one, or let it be either.';

  @override
  String get shufflePickMovie => 'Filmas';

  @override
  String get shufflePickShow => 'A show';

  @override
  String get shufflePickEither => 'Either';

  @override
  String get shufflePickAnythingGoes => 'Anything goes';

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
  String get shufflePickAllLibraries => 'Visos bibliotekos';

  @override
  String get shufflePickGenreTitle => 'Any genre in mind?';

  @override
  String get shufflePickGenreSub => 'Pick one, or leave it open.';

  @override
  String get shufflePickAnyGenre => 'Bet koks žanras';

  @override
  String get shufflePickTimeTitle => 'How much time do you have?';

  @override
  String get shufflePickTimeSub => 'We\'ll only pick movies that fit.';

  @override
  String get shufflePickTimeShort => 'Under 90 minutes';

  @override
  String get shufflePickTimeShortHint => 'Something quick';

  @override
  String get shufflePickTimeNormal => 'Apie 2 valandas';

  @override
  String get shufflePickTimeNormalHint => 'Įprasta filmų naktis';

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
      'Rinkitės naujus arba grįžkite prie seniai mėgstamo.';

  @override
  String get shufflePickSomethingNew => 'Kažkas naujo';

  @override
  String get shufflePickSomethingNewHint => 'Haven\'t watched it';

  @override
  String get shufflePickRewatch => 'A rewatch';

  @override
  String get shufflePickRewatchHint => 'Seniai mėgstamas';

  @override
  String get shufflePickSeenOrNot => 'Seen or not';

  @override
  String get shufflePickProgressTitle => 'Kažkas naujo ar žiūrėti toliau?';

  @override
  String get shufflePickProgressSub =>
      'Pradėkite žiūrėti naują serialą arba tęskite anksčiau pradėtą.';

  @override
  String get shufflePickStartNew => 'Pradėti ką nors naujo';

  @override
  String get shufflePickStartNewHint => 'Shows you haven\'t started';

  @override
  String get shufflePickKeepWatching => 'Keep watching';

  @override
  String get shufflePickKeepWatchingHint => 'Pick up where you left off';

  @override
  String get shufflePickNewOrStarted => 'Naujas arba pradėtas';

  @override
  String get shufflePickSurprise => 'Nustebink mane';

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
          'Nieko neatitiko visų atsakymų, todėl šis pasirinkimas neatsižvelgia į jūsų $answers atsakymų.',
      few:
          'Nieko neatitiko visų atsakymų, todėl šis pasirinkimas neatsižvelgia į jūsų $answers atsakymus.',
      one:
          'Nieko neatitiko visų atsakymų, todėl šis pasirinkimas neatsižvelgia į jūsų $answers atsakymą.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'seen it';

  @override
  String get shufflePickRelaxProgress => 'naujas arba pradėtas';

  @override
  String get shufflePickRelaxTime => 'time';

  @override
  String get shufflePickRelaxGenre => 'Žanras';

  @override
  String get shufflePickRelaxLibrary => 'library';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first ir $second';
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
      other: 'Pasirinkimas $current iš $totalString atitikmenų',
      few: 'Pasirinkimas $current iš $totalString atitikmenų',
      one: 'Pasirinkimas $current iš $totalString atitikmens',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ALSO FITS';

  @override
  String get shufflePickInProgress => 'Eigoje';

  @override
  String get shufflePickNothing => 'Nothing to pick from';

  @override
  String get shufflePickLoadFailed => 'Couldn\'t load from the server.';

  @override
  String get subtitleSyncTitle => 'Sync to audio';

  @override
  String get subtitleSyncAction => 'Sinchronizuoti';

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
