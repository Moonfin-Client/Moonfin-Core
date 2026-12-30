// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Welsh (`cy`).
class AppLocalizationsCy extends AppLocalizations {
  AppLocalizationsCy([String locale = 'cy']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Llenwad';

  @override
  String get animeMarkerMixed => 'Cymysg';

  @override
  String get animeMarkerAnimeCanon => 'Canon Anime';

  @override
  String get animeMarkerMangaCanon => 'Canon Manga';

  @override
  String get animeMarkerSubbed => 'Isdeitledig';

  @override
  String get animeMarkerDubbed => 'Trosleisiedig';

  @override
  String get animeMarkerSubbedAndDubbed => 'Isdeitledig/Trosleisiedig';

  @override
  String get animeMarkerSubbedShort => 'Isd';

  @override
  String get animeMarkerDubbedShort => 'Tros';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Isd/Tros';

  @override
  String get animeMarkerPending => 'Arfaeth';

  @override
  String get animeMarkerRecap => 'Crynodeb';

  @override
  String get interfaceLanguage => 'Iaith y Rhyngwyneb';

  @override
  String get systemLanguageDefault => 'Rhagosodiad y System';

  @override
  String get signIn => 'Mewngofnodwch';

  @override
  String get signingIn => 'Yn mewngofnodi…';

  @override
  String get empty => 'Gwag';

  @override
  String connectingToServer(String serverName) {
    return 'Yn cysylltu â $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Cyfrinair';

  @override
  String get username => 'Enw defnyddiwr';

  @override
  String get email => 'Ebost';

  @override
  String get quickConnectInstruction =>
      'Rhowch y cod hwn ar ddangosfwrdd gwe eich gweinydd:';

  @override
  String get quickConnectScanHint =>
      'Neu sganiwch hwn gyda ffôn sydd wedi mewngofnodi i\'ch gweinydd';

  @override
  String get quickConnectTapOrScanHint =>
      'Tapiwch i gymeradwyo yn eich porwr, neu sganiwch hwn gyda dyfais arall';

  @override
  String get timesUpTitle => 'Mae\'r amser ar ben';

  @override
  String get timesUpMessage => 'Nid yw\'r cyfrif hwn ar gael ar hyn o bryd.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Nid yw cyfrif $name ar gael ar hyn o bryd.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Yn ôl mewn $minutes munud',
      many: 'Yn ôl mewn $minutes munud',
      few: 'Yn ôl mewn $minutes munud',
      two: 'Yn ôl mewn $minutes funud',
      one: 'Yn ôl mewn $minutes munud',
      zero: 'Yn ôl mewn $minutes o funudau',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Gallwch ei ddefnyddio eto heddiw am $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Gallwch ei ddefnyddio eto yfory am $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Gallwch ei ddefnyddio eto ar $day am $time.';
  }

  @override
  String get waitingForAuthorization => 'Aros am awdurdodiad…';

  @override
  String get back => 'Yn ôl';

  @override
  String get serverUnavailable => 'Nid yw\'r gweinydd ar gael';

  @override
  String get loginFailed => 'Methodd mewngofnodi';

  @override
  String get loginForbidden =>
      'Ni all y cyfrif hwn fewngofnodi ar hyn o bryd. Efallai ei fod y tu allan i\'w oriau a ganiateir, wedi\'i gloi neu wedi\'i anablu. Rhowch gynnig arall arni nes ymlaen neu gofynnwch i weinyddwr.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Nid yw QuickConnect ar gael: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Nid yw QuickConnect ar gael ($status): $detail';
  }

  @override
  String get whosWatching => 'Pwy sy\'n gwylio?';

  @override
  String get signedInOnThisDevice => 'Wedi mewngofnodi ar y ddyfais hon';

  @override
  String get pinRequired => 'Angen PIN';

  @override
  String get passwordRequired => 'Angen cyfrinair';

  @override
  String continueAsUser(String name) {
    return 'Parhau fel $name';
  }

  @override
  String switchToUser(String name) {
    return 'Newid i $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Wedi mewngofnodi fel $user ar $server';
  }

  @override
  String get accountActive => 'Actif';

  @override
  String get profilePictureChange => 'Newid llun';

  @override
  String get profilePictureRemove => 'Dileu llun';

  @override
  String get profilePictureEditHint => 'Newid llun proffil';

  @override
  String profilePictureUnsupported(String server) {
    return 'Ni ellir defnyddio\'r ddelwedd hon fel lun proffil ar $server';
  }

  @override
  String get profilePictureFailed => 'Methwyd â diweddaru\'r llun proffil';

  @override
  String get avatarPickerTitle => 'Dewis afatar';

  @override
  String get avatarPickerSubtitle =>
      'Hwn fydd eich llun proffil ar y gweinydd hwn.';

  @override
  String get avatarPickerPeople => 'Pobl';

  @override
  String get avatarPickerAnimals => 'Anifeiliaid';

  @override
  String get avatarPickerUse => 'Defnyddio\'r afatar hwn';

  @override
  String get avatarPickerUpdated => 'Diweddarwyd y llun proffil';

  @override
  String get avatarPickerUploadPhoto => 'Uwchlwytho ffoto';

  @override
  String get avatarPickerNow => 'Yn awr';

  @override
  String get avatarPickerNew => 'Newydd';

  @override
  String get avatarPickerYourPicture => 'Eich llun nawr';

  @override
  String get avatarPickerKeepCurrent => 'Cadw eich llun presennol';

  @override
  String get addUser => 'Ychwanegu Defnyddiwr';

  @override
  String get selectServer => 'Dewiswch Gweinydd';

  @override
  String appVersionFooter(String version) {
    return 'fersiwn Moonfin $version';
  }

  @override
  String get savedServers => 'Gweinyddion Cadwedig';

  @override
  String get discoveredServers => 'Gweinyddion a Ddarganfyddwyd';

  @override
  String get noneFound => 'Dim wedi\'i ganfod';

  @override
  String get unableToConnectToServer => 'Methu cysylltu â\'r gweinydd';

  @override
  String get addServer => 'Ychwanegu Gweinydd';

  @override
  String get embyConnect => 'Cyswllt Emby';

  @override
  String get removeServer => 'Dileu Gweinydd';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Tynnu \"$serverName\" o\'ch gweinyddwyr?';
  }

  @override
  String get cancel => 'Canslo';

  @override
  String get remove => 'Tynnu';

  @override
  String get connectToServer => 'Cysylltwch â\'r Gweinydd';

  @override
  String get serverAddress => 'Cyfeiriad y Gweinydd';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Cyswllt';

  @override
  String get secureStorageUnavailable => 'Storfa Ddiogel Ddim ar gael';

  @override
  String get secureStorageUnavailableMessage =>
      'Ni allai Moonfin gyrchu cylch allweddi eich system. Gall mewngofnodi barhau, ond mae\'n bosibl na fydd storfa docynnau ddiogel ar gael nes bod y cylch allweddi wedi\'i ddatgloi.';

  @override
  String get ok => 'iawn';

  @override
  String get settingsAppearanceTheme => 'Thema Ap';

  @override
  String get detailScreenStyle => 'Arddull y sgrin fanylion';

  @override
  String get detailScreenStyleSubtitle =>
      'Clasurol yw cynllun canolog gwreiddiol Moonfin. Modern yw cynllun sinematig ymatebol.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Defnyddir ar gyfer cerddoriaeth, llyfrau a rhestrau chwarae tra bod cynllun $themeName ymlaen';
  }

  @override
  String get detailScreenStyleMoonfin => 'Clasurol';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get detailScreenStyleSpotlight => 'Sbotolau';

  @override
  String get spotlightMoreActions => 'Mwy o Weithredoedd';

  @override
  String get spotlightCastCrewStudios => 'Cast, Criw a Stiwdios';

  @override
  String get spotlightChaptersExtras => 'Penodau ac Ychwanegion';

  @override
  String get spotlightFileDetails => 'Manylion y Ffeil';

  @override
  String get spotlightSimilarRecommendations => 'Tebyg ac Argymhellion';

  @override
  String get spotlightSeasonsEpisodes => 'Tymhorau a Phenodau';

  @override
  String get spotlightMoreEpisodes => 'Mwy o Benodau';

  @override
  String get spotlightFilmography => 'Ffilmograffeg';

  @override
  String get spotlightCollectionsCard => 'Casgliadau';

  @override
  String get spotlightPlaylistOrder => 'Trefn y Rhestr Chwarae';

  @override
  String get spotlightMoviesAndShows => 'Ffilmiau a Chyfresi';

  @override
  String get spotlightSimilarSeerr => 'Tebyg (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Argymhellion (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count person',
      many: '$count pherson',
      few: '$count pherson',
      two: '$count berson',
      one: '$count person',
      zero: '$count o bobl',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ffaith',
      many: '$count ffaith',
      few: '$count ffaith',
      two: '$count ffaith',
      one: '$count ffaith',
      zero: '$count o ffeithiau',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tag',
      many: '$count thag',
      few: '$count thag',
      two: '$count dag',
      one: '$count tag',
      zero: '$count o dagiau',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stiwdio',
      many: '$count stiwdio',
      few: '$count stiwdio',
      two: '$count stiwdio',
      one: '$count stiwdio',
      zero: '$count o stiwdios',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pennod',
      many: '$count phennod',
      few: '$count pennod',
      two: '$count bennod',
      one: '$count bennod',
      zero: '$count o benodau',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ychwanegiad',
      many: '$count ychwanegiad',
      few: '$count ychwanegiad',
      two: '$count ychwanegiad',
      one: '$count ychwanegiad',
      zero: '$count o ychwanegiadau',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tymor',
      many: '$count thymor',
      few: '$count thymor',
      two: '$count dymor',
      one: '$count tymor',
      zero: '$count o dymhorau',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pennod',
      many: '$count phennod',
      few: '$count pennod',
      two: '$count bennod',
      one: '$count bennod',
      zero: '$count o benodau',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ffilm',
      many: '$count ffilm',
      few: '$count ffilm',
      two: '$count ffilm',
      one: '$count ffilm',
      zero: '$count o ffilmiau',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cyfres',
      many: '$count chyfres',
      few: '$count cyfres',
      two: '$count gyfres',
      one: '$count gyfres',
      zero: '$count o gyfresi',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trac',
      many: '$count thrac',
      few: '$count thrac',
      two: '$count drac',
      one: '$count trac',
      zero: '$count o draciau',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eitem',
      many: '$count eitem',
      few: '$count eitem',
      two: '$count eitem',
      one: '$count eitem',
      zero: '$count o eitemau',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albwm',
      many: '$count albwm',
      few: '$count albwm',
      two: '$count albwm',
      one: '$count albwm',
      zero: '$count o albymau',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count casgliad',
      many: '$count chasgliad',
      few: '$count chasgliad',
      two: '$count gasgliad',
      one: '$count casgliad',
      zero: '$count o gasgliadau',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teitl',
      many: '$count theitl',
      few: '$count theitl',
      two: '$count deitl',
      one: '$count teitl',
      zero: '$count o deitlau',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalaidd';

  @override
  String get detailScreenStyleStage => 'Llwyfan';

  @override
  String get detailScreenStylePremiere => 'Première';

  @override
  String get detailScreenStyleQuickLook => 'Cipolwg Cyflym';

  @override
  String get detailScreenStyleFrost => 'Barug';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Agor tudalen lawn';

  @override
  String get quickLookBackToClose => 'Yn ôl i gau';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played o $total';
  }

  @override
  String get expandedTabs => 'Tabiau Estynedig';

  @override
  String get expandedTabsSubtitle =>
      'Dangos cynnwys tab yn awtomatig wrth bori drwy\'r tabiau. Diffoddwch hyn i agor a chau pob tab â llaw.';

  @override
  String get showTechnicalDetails => 'Dangos Manylion Technegol?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Dangos gwybodaeth am y codec, y cydraniad a\'r ffrwd yng nghrynodeb y faner';

  @override
  String get detailShowFullDate => 'Dangos y Dyddiad Llawn';

  @override
  String get detailShowFullDateSubtitle =>
      'Dangos y dyddiad rhyddhau neu ddarlledu llawn yn lle dim ond y flwyddyn ar dudalennau manylion';

  @override
  String get recommendationSystem => 'System Argymell';

  @override
  String get recommendationSystemSubtitle =>
      'Defnyddiwch algorithm llyfrgell leol Moonfin Recommends neu Fetrigau Tebygrwydd ar-lein TMDb. Sylwer: mae angen integreiddio Seerr ar gyfer argymhellion ar-lein.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Argymhellion y Gweinydd';

  @override
  String get recommendationSystemTmdb => 'Tebygrwydd TMDb';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Cyfyngu yn ôl y dosbarthiad oedran?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Cyfyngu awgrymiadau Moonfin Recommends yn ôl dosbarthiad oedran y cyfrwng targed';

  @override
  String get interfaceStyle => 'Arddull y Rhyngwyneb';

  @override
  String get interfaceStyleSubtitle =>
      'Mae Awtomatig yn cydweddu â\'ch dyfais. Dewiswch Apple neu Material i orfodi golwg benodol.';

  @override
  String get appIcon => 'Eicon yr Ap';

  @override
  String get appIconClassic => 'Clasurol';

  @override
  String get appIconDeepSea => 'Môr Dwfn';

  @override
  String get appIconPearl => 'Perl';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'Cyfnos';

  @override
  String get appIconEmber => 'Marwor';

  @override
  String get appIconLagoon => 'Lagŵn';

  @override
  String get appIconGilded => 'Euredig';

  @override
  String get appIconNeon => 'Neon';

  @override
  String get appIconGraphite => 'Graffit';

  @override
  String get appIconBlossom => 'Blagur';

  @override
  String get appIconStarlight => 'Golau Sêr';

  @override
  String get appIconAndroidCloses =>
      'Bydd Moonfin yn cau i newid ei eicon. Agorwch ef eto o\'r eicon newydd.';

  @override
  String get interfaceStyleAutomatic => 'Awtomatig';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Cynllun y Rhyngwyneb';

  @override
  String get interfaceLayoutSubtitle =>
      'Diystyru\'r cynllun a ganfuwyd os darllenwyd y ddyfais hon yn anghywir. Ailgychwynnwch Moonfin er mwyn i\'r newidiadau ddod i rym.';

  @override
  String get interfaceLayoutAutomatic => 'Awtomatig';

  @override
  String get interfaceLayoutTv => 'teledu';

  @override
  String get interfaceLayoutDesktop => 'Penbwrdd';

  @override
  String get interfaceLayoutPhone => 'Ffôn';

  @override
  String get glassQuality => 'Ansawdd y Gwydr';

  @override
  String get oledMode => 'Modd OLED';

  @override
  String get oledModeSubtitle =>
      'Dyfnhau\'r duon a chyfoethogi gwaith celf. Gorau ar sgriniau OLED.';

  @override
  String get oledModeSubtle => 'Cynnil';

  @override
  String get oledModeVivid => 'Bywiog';

  @override
  String get glassQualitySubtitle =>
      'Mae Awto yn dewis yr effaith wydr orau ar gyfer y ddyfais hon. Mae Llawn yn gorfodi pylu go iawn; mae Gostyngedig yn defnyddio gwydr ysgafn sy\'n arbed pŵer y GPU.';

  @override
  String get glassQualityAuto => 'Awto';

  @override
  String get glassQualityFull => 'Llawn';

  @override
  String get glassQualityReduced => 'Gostyngedig';

  @override
  String get performanceMode => 'Perfformiad';

  @override
  String get performanceModeSubtitle =>
      'Mae Awtomatig yn mesur y ddyfais hon ac yn cyfyngu ar ddyfeisiau sy\'n brin o gof, gan gadw llai o ddelweddau yn y cof a gadael trelars fel luniau llonydd. Daw i rym yn llawn y tro nesaf i chi agor yr ap.';

  @override
  String get performanceModeAuto => 'Awto';

  @override
  String get performanceModeStandard => 'Safonol';

  @override
  String get performanceModeReduced => 'Gostyngedig';

  @override
  String get rendererMode => 'Rendrwr';

  @override
  String get rendererModeSubtitle =>
      'Mae Awtomatig yn defnyddio Impeller ar ddyfeisiau lle mae\'r graffeg yn ei redeg yn llyfn, a Skia ym mhobman arall. Dewiswch Skia os yw animeiddiadau neu fideo yn edrych yn anghywir. Daw i rym y tro nesaf i chi agor yr ap.';

  @override
  String get rendererModeAuto => 'Awto';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'I ffwrdd am fod Perfformiad wedi\'i osod i Gostyngedig ar gyfer y ddyfais hon';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Newid rhwng Moonfin a Neon Pulse heb ailgychwyn yr app';

  @override
  String get customThemeTitle => 'Thema Bersonol';

  @override
  String get customThemeSubtitle =>
      'Mae themâu personol yn newid elfennau gweledol ar draws Moonfin. Dewiswch un o\'r opsiynau hyn i weddu i\'ch arddull.';

  @override
  String get keyboardStyle => 'Arddull y Bysellfwrdd';

  @override
  String get keyboardStyleDescription =>
      'Mae Brodorol yn defnyddio bysellfwrdd eich teledu ei hun. Clasurol yw bysellfwrdd gwreiddiol Moonfin. Mae Gwydr yn banel barugog gyda bysellau mwy. Mae Wedi\'i docio yn llenwi gwaelod y sgrin ac yn dangos beth rydych yn ei deipio uwchben y bysellau.';

  @override
  String get keyboardStyleNative => 'Brodorol';

  @override
  String get keyboardStyleClassic => 'Clasurol';

  @override
  String get keyboardStyleGlass => 'Gwydr';

  @override
  String get keyboardStyleDocked => 'Wedi\'i ddocio';

  @override
  String get keyboardSpace => 'bwlch';

  @override
  String get keyboardHoldForAccents => 'dal am acenion';

  @override
  String get keyboardClose => 'cau';

  @override
  String get controller => 'Rheolydd';

  @override
  String get gamepadNavigation => 'Llywio â Rheolydd Gêm';

  @override
  String get gamepadNavigationDescription =>
      'Caniatáu i reolydd gêm cysylltiedig symud ffocws a dewis eitemau';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Golwg gyfredol Moonfin rydych chi i gyd wedi dod i garu';

  @override
  String get themeNeonPulse => 'Pwls Neon';

  @override
  String get themeNeonPulseSubtitle =>
      'Arddull tonnau synth gyda llewyrch magenta, testun cyan, a chyferbyniad crôm cryfach';

  @override
  String get themeGlass => 'Gwydr';

  @override
  String get themeGlassSubtitle =>
      'Arddull gwydr hylifol gyda chefndir graddliw symudol, arwynebau barugog, ac acen glas Apple';

  @override
  String get theme8BitHero => 'Arwr 8-did';

  @override
  String get theme8BitHeroSubtitle =>
      'Arddull celf picsel retro gyda phalet trwchus, borderi bloclyd, cysgodion caled, a ffont picsel';

  @override
  String get embyConnectSignInSubtitle =>
      'Mewngofnodwch gyda\'ch cyfrif Emby Connect';

  @override
  String get emailOrUsername => 'E-bost neu Enw Defnyddiwr';

  @override
  String get selectAServer => 'Dewiswch Weinydd';

  @override
  String get tryAgain => 'Ceisiwch Eto';

  @override
  String get noLinkedServers =>
      'Dim gweinyddwyr sy\'n gysylltiedig â\'r cyfrif Emby Connect hwn';

  @override
  String get invalidEmbyConnectCredentials => 'Manylion annilys Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Enw defnyddiwr neu gyfrinair Emby Connect annilys';

  @override
  String get embyConnectExchangeNotSupported =>
      'Nid yw\'r gweinydd yn cefnogi cyfnewidfa Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Gwall rhwydwaith wrth gysylltu ag Emby Connect neu\'r gweinydd a ddewiswyd';

  @override
  String get signInWithPlex => 'Mewngofnodi gyda Plex';

  @override
  String get plexLinkInstructions =>
      'Ewch i plex.tv/link ar unrhyw ddyfais a rhowch y cod hwn i mewn';

  @override
  String get plexOpenLink => 'Agor plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Yn aros i chi gymeradwyo\'r cod…';

  @override
  String get plexSignInWithPassword => 'Mewngofnodi gyda chyfrinair';

  @override
  String get plexVerificationCode => 'Cod dilysu';

  @override
  String get plexNoServers =>
      'Dim gweinyddion Plex wedi\'u canfod ar y cyfrif hwn';

  @override
  String get loadingLinkedServers =>
      'Wrthi\'n llwytho gweinyddion cysylltiedig…';

  @override
  String get connectingToServerEllipsis => 'Wrthi\'n cysylltu â\'r gweinydd…';

  @override
  String get noReachableAddress => 'Ni ddarparwyd cyfeiriad cyraeddadwy';

  @override
  String get invalidServerExchangeResponse =>
      'Ymateb annilys o bwynt terfyn cyfnewid gweinydd';

  @override
  String unableToConnectTo(String target) {
    return 'Methu cysylltu â $target';
  }

  @override
  String get exitApp => 'Gadael Moonfin?';

  @override
  String get exitAppConfirmation => 'Ydych chi\'n siŵr eich bod am adael?';

  @override
  String get exit => 'Ymadael';

  @override
  String get gameMenu => 'Dewislen';

  @override
  String get gamePaused => 'Wedi oedi';

  @override
  String get gameSaveState => 'Arbed cyflwr';

  @override
  String get games => 'Gemau';

  @override
  String get gameLoadState => 'Llwytho cyflwr';

  @override
  String get gameFastForward => 'Chwarae ymlaen';

  @override
  String get gameOrientation => 'Cyfeiriadedd gêm';

  @override
  String get gameOrientationSubtitle =>
      'Cyfeiriadedd y sgrin wrth chwarae gemau';

  @override
  String get landscape => 'Tirlun';

  @override
  String get portrait => 'Portread';

  @override
  String get gameEmulatorSettings => 'Gosodiadau\'r efelychydd';

  @override
  String get gameNoCoreOptions =>
      'Nid oes gan y craidd hwn unrhyw opsiynau addasadwy.';

  @override
  String get gameHoldToOpenMenu => 'Daliwch i agor y ddewislen';

  @override
  String get gameKeepPlaying => 'Parhau i chwarae';

  @override
  String get gameSaveAndExit => 'Cadw a gadael';

  @override
  String get gameExitGame => 'Gadael y gêm';

  @override
  String get gameSavingBeforeExit => 'Yn cadw…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Ni ellid cadw\'r cyflwr. Yn dal i chwarae.';

  @override
  String get gamePlaybackUnsupported =>
      'Nid yw chwarae gemau\'n cael ei gefnogi ar y ddyfais hon eto.';

  @override
  String get noHomeRowsLoaded => 'Nid oedd modd llwytho unrhyw resi cartref';

  @override
  String get noHomeRowsHint =>
      'Ceisiwch adnewyddu neu leihau adrannau cartref gweithredol.';

  @override
  String get retryHomeRows => 'Ailgynnig Rhesi Cartref';

  @override
  String get guide => 'Tywysydd';

  @override
  String get recordings => 'Recordiadau';

  @override
  String get schedule => 'Atodlen';

  @override
  String get series => 'Cyfresi';

  @override
  String get noItemsFound => 'Ni chanfuwyd unrhyw eitemau';

  @override
  String get home => 'Hafan';

  @override
  String get browseAll => 'Pori Pawb';

  @override
  String get genres => 'Genres';

  @override
  String get collectionPlaceholder => 'Bydd eitemau casglu yn ymddangos yma';

  @override
  String get browseByLetter => 'Pori trwy Lythyr';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Bydd pori yn nhrefn yr wyddor yn ymddangos yma';

  @override
  String get suggestions => 'Awgrymiadau';

  @override
  String get suggestionsPlaceholder =>
      'Bydd eitemau a awgrymir yn ymddangos yma';

  @override
  String get failedToLoadLibraries => 'Wedi methu llwytho llyfrgelloedd';

  @override
  String get noLibrariesFound => 'Ni ddaethpwyd o hyd i lyfrgelloedd';

  @override
  String get library => 'Llyfrgell';

  @override
  String get displaySettings => 'Gosodiadau Arddangos';

  @override
  String get allGenres => 'Pob Genres';

  @override
  String get noGenresFound => 'Heb ganfod genres';

  @override
  String failedToLoadFolderError(String error) {
    return 'Wedi methu llwytho ffolder: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Mae\'r ffolder hon yn wag';

  @override
  String itemCountLabel(int count) {
    return '$count eitem';
  }

  @override
  String get failedToLoadFavorites => 'Wedi methu llwytho ffefrynnau';

  @override
  String get retry => 'Ceisiwch eto';

  @override
  String get noFavoritesYet => 'Dim ffefrynnau eto';

  @override
  String get favorites => 'Ffefrynnau';

  @override
  String totalCountItems(int count) {
    return '$count Eitemau';
  }

  @override
  String get continuing => 'Yn parhau';

  @override
  String get ended => 'Wedi dod i ben';

  @override
  String get seriesStatusUnreleased => 'Heb ei rhyddhau';

  @override
  String get sortAndFilter => 'Trefnu a Hidlo';

  @override
  String get type => 'Math';

  @override
  String get sortBy => 'Trefnu Yn ôl';

  @override
  String get display => 'Arddangos';

  @override
  String get imageType => 'Math o Ddelwedd';

  @override
  String get posterSize => 'Maint Poster';

  @override
  String get small => 'Bach';

  @override
  String get medium => 'Canolig';

  @override
  String get large => 'Mawr';

  @override
  String get extraLarge => 'Mawr Ychwanegol';

  @override
  String get uiScaleGrandparents => 'Nain a Thaid';

  @override
  String get uiScaleGreatGrandparents => 'Hen Neiniau a Theidiau';

  @override
  String get scrollDirection => 'Cyfeiriad Sgrolio';

  @override
  String get scrollDirectionVertical => 'Fertigol';

  @override
  String get scrollDirectionHorizontal => 'Llorweddol';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Genres';
  }

  @override
  String get views => 'Golygfeydd';

  @override
  String get albums => 'Albymau';

  @override
  String get albumArtists => 'Artistiaid Albwm';

  @override
  String get artists => 'Artistiaid';

  @override
  String get bookmarks => 'Llyfrnodau';

  @override
  String get noSavedBookmarks =>
      'Dim nodau tudalen ar gyfer y teitl hwn wedi\'u cadw eto.';

  @override
  String get openBook => 'Llyfr Agored';

  @override
  String get chapter => 'Pennod';

  @override
  String get page => 'Tudalen';

  @override
  String get bookmark => 'Llyfrnod';

  @override
  String get justNow => 'Dim ond nawr';

  @override
  String minutesAgo(int count) {
    return '${count}m yn ôl';
  }

  @override
  String hoursAgo(int count) {
    return '${count}awr yn ôl';
  }

  @override
  String daysAgo(int count) {
    return '${count}d yn ôl';
  }

  @override
  String get discoverySubjects => 'Pynciau Darganfod';

  @override
  String get apply => 'Gweithredu';

  @override
  String get openLink => 'Agor Dolen';

  @override
  String get scanWithYourPhone => 'Sganiwch gyda\'ch ffôn';

  @override
  String get audiobookGenres => 'Genres Llyfrau Llafar';

  @override
  String get scrollLeft => 'Sgroliwch i\'r chwith';

  @override
  String get scrollRight => 'Sgroliwch i\'r dde';

  @override
  String get scrollToTop => 'Sgrolio i\'r brig';

  @override
  String get couldNotLoadGenre => 'Methu llwytho\'r genre hwn ar hyn o bryd.';

  @override
  String get continueReading => 'Parhau i Ddarllen';

  @override
  String get savedHighlights => 'Uchafbwyntiau wedi\'u Cadw';

  @override
  String get continueListening => 'Parhewch i Wrando';

  @override
  String get listen => 'Gwrandewch';

  @override
  String get resume => 'Parhau';

  @override
  String get failedToLoadLibrary => 'Wedi methu llwytho\'r llyfrgell';

  @override
  String get popularNow => 'Poblogaidd Nawr';

  @override
  String get savedForLater => 'Wedi\'i Gadw Ar Gyfer Yn Ddiweddarach';

  @override
  String get topListens => 'Top Yn gwrando';

  @override
  String get unreadDiscoveries => 'Darganfyddiadau Heb eu Darllen';

  @override
  String get pickUpAgain => 'Codwch Eto';

  @override
  String get bookHighlightsDescription =>
      'Eich llyfrau gydag uchafbwyntiau, ffefrynnau, neu gynnydd darllen.';

  @override
  String get handPickedFromLibrary => 'Wedi\'i ddewis â llaw o\'ch llyfrgell.';

  @override
  String get handPickedFromListeningQueue =>
      'Wedi\'i ddewis â llaw o\'ch ciw gwrando.';

  @override
  String get booksWithHighlights =>
      'Llyfrau gydag uchafbwyntiau, ffefrynnau, neu gynnydd darllen.';

  @override
  String get jumpBackNarration =>
      'Neidiwch yn ôl i\'r naratif heb hela am eich lle.';

  @override
  String get unreadBooksReady =>
      'Llyfrau heb eu darllen yn barod ar gyfer yr awr dawel nesaf.';

  @override
  String get quickAccessFavorites =>
      'Mynediad cyflym i\'r llyfrau rydych chi\'n dod yn ôl atynt o hyd.';

  @override
  String get searchAudiobooks => 'Chwilio llyfrau sain';

  @override
  String get searchYourLibrary => 'Chwiliwch eich llyfrgell';

  @override
  String get pickUpStory => 'Codwch y stori lle gwnaethoch chi adael';

  @override
  String get savedPlacesChapters =>
      'Eich lleoedd sydd wedi\'u cadw a\'ch penodau anorffenedig';

  @override
  String authorsCount(int count) {
    return '$count awduron';
  }

  @override
  String genresCount(int count) {
    return '$count genre';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% wedi\'i gwblhau';
  }

  @override
  String get readyWhenYouAre => 'Yn barod pan fyddwch chi';

  @override
  String get details => 'Manylion';

  @override
  String get listeningRoom => 'Ystafell Wrando';

  @override
  String get bookmarksAndProgress => 'Llyfrnodau a Chynnydd';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'Teitlau $count wedi\'u trefnu i\'w darllen - pori yn gyntaf.';
  }

  @override
  String get titles => 'Teitlau';

  @override
  String get allTitles => 'Pob Teitl';

  @override
  String get authors => 'Awduron';

  @override
  String get browseByAuthor => 'Pori Yn ôl Awdur';

  @override
  String get browseByGenre => 'Pori Yn ôl Genre';

  @override
  String get discover => 'Darganfod';

  @override
  String get noBookmarkedItems => 'Dim eitemau wedi\'u nod tudalen eto';

  @override
  String get nothingMatchesSection =>
      'Nid oes dim yn cyfateb i\'r adran hon eto. Rhowch gynnig ar dab arall neu dewch yn ôl ar ôl i gysoni\'r llyfrgell ddod i ben.';

  @override
  String get audiobooks => 'Llyfrau llafar';

  @override
  String noLabelFound(String label) {
    return 'Ni chanfuwyd $label';
  }

  @override
  String get folder => 'Ffolder';

  @override
  String get filters => 'Hidlau';

  @override
  String get readingStatus => 'Statws Darllen';

  @override
  String get playedStatus => 'Statws chwarae';

  @override
  String get readStatus => 'Darllen';

  @override
  String get watched => 'Gwyliwyd';

  @override
  String get unread => 'Heb ei ddarllen';

  @override
  String get unwatched => 'Heb ei wylio';

  @override
  String get seriesStatus => 'Statws y Gyfres';

  @override
  String get allLibraries => 'Pob Llyfrgell';

  @override
  String get books => 'Llyfrau';

  @override
  String get latestBooks => 'Llyfrau Diweddaraf';

  @override
  String get latestAudiobooks => 'Llyfrau Sain Diweddaraf';

  @override
  String get latestComics => 'Comigau Diweddaraf';

  @override
  String get comics => 'Comigau';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count llyfr',
      two: '$count lyfr',
      zero: '$count o lyfrau',
      one: '1 llyfr',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Llyfr';

  @override
  String get bookFormatAudiobook => 'Llyfr sain';

  @override
  String get bookFormatComic => 'Comig';

  @override
  String get noBooksFound => 'Ni chafwyd hyd i lyfrau ar gyfer yr awdur hwn.';

  @override
  String get noBooksFoundDescription =>
      'Nid yw\'r llyfrgell hon yn cynnwys unrhyw lyfrau, llyfrau sain na chomics eto.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% wedi\'i ddarllen';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time ar ôl';
  }

  @override
  String get bookHeroRead => 'Darllen';

  @override
  String get bookHeroListen => 'Gwrando';

  @override
  String get author => 'Awdur';

  @override
  String get unknownAuthor => 'Awdur Anhysbys';

  @override
  String get uncategorized => 'Heb gategori';

  @override
  String get overview => 'Trosolwg';

  @override
  String get noLibrivoxDescription =>
      'Ni ddarparwyd disgrifiad gan LibriVox ar gyfer y teitl hwn eto.';

  @override
  String get readers => 'Darllenwyr';

  @override
  String get openLinks => 'Agor Dolenni';

  @override
  String get librivoxPage => 'Tudalen LibriVox';

  @override
  String get internetArchive => 'Archif Rhyngrwyd';

  @override
  String get rssFeed => 'Porthiant RSS';

  @override
  String get downloadZip => 'Lawrlwythwch Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count adrannau';
  }

  @override
  String firstPublished(int year) {
    return 'Cyhoeddwyd gyntaf $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Dim trosolwg ar gael gan Open Library ar gyfer y teitl hwn eto.';

  @override
  String get subjects => 'Pynciau';

  @override
  String get all => 'Pawb';

  @override
  String booksCount(int count) {
    return '$count llyfrau';
  }

  @override
  String get couldNotLoadSubject => 'Methu llwytho\'r pwnc hwn ar hyn o bryd.';

  @override
  String get audiobookDetails => 'Manylion Llyfrau Llafar';

  @override
  String authorsCountTitle(int count) {
    return '$count Awduron';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count llyfr sain',
      two: '$count lyfr sain',
      zero: '$count o lyfrau sain',
      one: '1 llyfr sain',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Rhestr Traciau';

  @override
  String get itemListPlaceholder => 'Bydd rhestr o eitemau yn ymddangos yma';

  @override
  String get failedToLoad => 'Wedi methu llwytho';

  @override
  String get delete => 'Dileu';

  @override
  String get save => 'Cadw';

  @override
  String get moreLikeThis => 'Mwy Fel Hyn';

  @override
  String get castAndCrew => 'Cast a Chriw';

  @override
  String get collection => 'Casgliad';

  @override
  String get episodes => 'Penodau';

  @override
  String get nextUp => 'Nesaf Up';

  @override
  String get seasons => 'Tymhorau';

  @override
  String get chapters => 'Penodau';

  @override
  String get features => 'Nodweddion';

  @override
  String get movies => 'Ffilmiau';

  @override
  String get musicVideos => 'Fideos Cerddoriaeth';

  @override
  String get other => 'Arall';

  @override
  String get discography => 'Disgograffi';

  @override
  String get similarArtists => 'Artistiaid tebyg';

  @override
  String get tableOfContents => 'Tabl Cynnwys';

  @override
  String get tracklist => 'Rhestr traciau';

  @override
  String discNumber(int number) {
    return 'Disg $number';
  }

  @override
  String get biography => 'Bywgraffiad Biography I thank Mr';

  @override
  String get authorDetails => 'Manylion Awdur';

  @override
  String get noOverviewAvailable =>
      'Nid oes trosolwg ar gael ar gyfer y teitl hwn eto.';

  @override
  String get noBiographyAvailable =>
      'Nid oes bywgraffiad ar gael i\'r awdur hwn.';

  @override
  String get unableToLoadAuthorDetails =>
      'Methu llwytho manylion yr awdur ar hyn o bryd.';

  @override
  String published(int year) {
    return 'Wedi cyhoeddi $year';
  }

  @override
  String get publicationDateUnknown => 'Dyddiad cyhoeddi yn anhysbys';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tymhorau',
      one: '1 Tymor',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Yn gorffen yn $time';
  }

  @override
  String get items => 'Eitemau';

  @override
  String get extras => 'Ychwanegion';

  @override
  String get additionalParts => 'Rhannau Ychwanegol';

  @override
  String get behindTheScenes => 'Y Tu Ôl i\'r Llenni';

  @override
  String get deletedScenes => 'Golygfeydd wedi\'u Dileu';

  @override
  String get featurettes => 'Featurettes';

  @override
  String get interviews => 'Cyfweliadau';

  @override
  String get scenes => 'Golygfeydd';

  @override
  String get shorts => 'Ffilmiau Byrion';

  @override
  String get trailers => 'Rhaghysbysebion';

  @override
  String timeRemaining(String time) {
    return '$time ar ôl';
  }

  @override
  String endsIn(String time) {
    return 'Yn gorffen ymhen $time';
  }

  @override
  String get view => 'Golwg';

  @override
  String get resumeReading => 'Ail-ddechrau Darllen';

  @override
  String get read => 'Darllen';

  @override
  String resumeFrom(String position) {
    return 'Ail-ddechrau o $position';
  }

  @override
  String get play => 'Chwarae';

  @override
  String get startOver => 'Cychwyn Drosodd';

  @override
  String get restart => 'Ailgychwyn';

  @override
  String get readOffline => 'Darllenwch All-lein';

  @override
  String get playOffline => 'Chwarae All-lein';

  @override
  String get audio => 'Sain';

  @override
  String get subtitles => 'Isdeitlau';

  @override
  String get version => 'Fersiwn';

  @override
  String get cast => 'Castio';

  @override
  String get castMembers => 'Castio';

  @override
  String get trailer => 'Rhaghysbyseb';

  @override
  String get finished => 'Wedi gorffen';

  @override
  String get favorited => 'Ffafrio';

  @override
  String get favorite => 'Hoff';

  @override
  String get playlist => 'Rhestr chwarae';

  @override
  String get downloaded => 'Wedi\'i lawrlwytho';

  @override
  String get finalizingDownload => 'Yn cwblhau…';

  @override
  String get queuedDownload => 'Yn y ciw';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arall yn y ciw',
      many: '$count arall yn y ciw',
      few: '$count arall yn y ciw',
      two: '$count arall yn y ciw',
      one: '$count arall yn y ciw',
      zero: '$count o rai eraill yn y ciw',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Lawrlwythwch Pawb';

  @override
  String get download => 'Lawrlwythwch';

  @override
  String get deleteDownloaded => 'Dileu Wedi\'i Lawrlwytho';

  @override
  String get goToSeries => 'Ewch i Gyfres';

  @override
  String get goToAlbum => 'Ewch i Albwm';

  @override
  String get goToArtist => 'Ewch i Artist';

  @override
  String get goToAlbumOrArtist => 'Mynd i\'r Albwm neu\'r Artist';

  @override
  String get editMetadata => 'Golygu Metadata';

  @override
  String get less => 'Llai';

  @override
  String get more => 'Mwy';

  @override
  String get deleteItem => 'Dileu Eitem';

  @override
  String get deletePlaylist => 'Dileu Rhestr Chwarae';

  @override
  String get deletePlaylistMessage =>
      'Dileu\'r rhestr chwarae hon o\'r gweinydd?';

  @override
  String get deleteItemMessage => 'Dileu\'r eitem hon o\'r gweinydd?';

  @override
  String get failedToDeletePlaylist => 'Wedi methu dileu rhestr chwarae';

  @override
  String get failedToDeleteItem => 'Wedi methu dileu\'r eitem';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Methodd y broses ddileu gyda\'r gwall canlynol: $error';
  }

  @override
  String get renamePlaylist => 'Ailenwi Rhestr Chwarae';

  @override
  String get playlistName => 'Enw rhestr chwarae';

  @override
  String get deleteDownloadedAlbum => 'Dileu Albwm Wedi\'i Lawrlwytho';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Dileu traciau wedi\'u llwytho i lawr ar gyfer \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted =>
      'Traciau wedi\'u llwytho i lawr wedi\'u dileu';

  @override
  String get downloadedTracksDeleteFailed =>
      'Nid oedd modd dileu rhai traciau a lawrlwythwyd';

  @override
  String get noTracksLoaded => 'Dim traciau wedi\'u llwytho';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Na $itemLabel wedi\'i lwytho';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Wrthi\'n llwytho i lawr $title ($count items)…';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Ydych chi\'n siŵr eich bod am ddileu \"$name\" o\'r gweinydd? Ni ellir dadwneud y weithred hon.';
  }

  @override
  String get itemDeleted => 'Eitem wedi\'i dileu';

  @override
  String get noPlayableTrailerFound => 'Ni chanfuwyd trelar chwaraeadwy.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Fformat llyfr heb ei gefnogi: .$extension';
  }

  @override
  String get audioTrack => 'Trac Sain';

  @override
  String get noOtherAudioTracks => 'Dim traciau sain eraill';

  @override
  String get subtitleTrack => 'Trac Isdeitl';

  @override
  String get none => 'Dim';

  @override
  String get downloadSubtitlesLabel => 'Lawrlwythwch isdeitlau…';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Chwiliwch gan ddefnyddio\'r ategyn OpenSubtitles';

  @override
  String get downloadSubtitles => 'Lawrlwythwch Isdeitlau';

  @override
  String get searchingSubtitles => 'Yn chwilio am isdeitlau…';

  @override
  String get fetchingSubtitles => 'Yn nôl isdeitlau';

  @override
  String get downloadingSubtitle => 'Yn llawrlwytho isdeitl…';

  @override
  String get selectedSubtitleInvalid =>
      'Mae\'r is-deitl a ddewiswyd yn annilys.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Isdeitl wedi\'i lawrlwytho a\'i ddewis: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Isdeitl wedi\'i lawrlwytho. Gall gymryd eiliad i ymddangos tra bod Jellyfin yn adnewyddu\'r eitem.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Ni chanfuwyd unrhyw is-deitlau o bell ar gyfer $language.';
  }

  @override
  String get selectVersion => 'Dewiswch Fersiwn';

  @override
  String versionNumber(int number) {
    return 'Fersiwn $number';
  }

  @override
  String get downloadAllQuality => 'Lawrlwythwch Pawb - Ansawdd';

  @override
  String get downloadQuality => 'Ansawdd Lawrlwytho';

  @override
  String get downloadQualityHigh => 'Uchel';

  @override
  String get downloadQualityMedium => 'Canolig';

  @override
  String get downloadQualityLow => 'Isel';

  @override
  String get downloadQualityMobile => 'Symudol';

  @override
  String get originalFileNoReencoding => 'Ffeil wreiddiol, dim ail-godio';

  @override
  String get originalFilesNoReencoding => 'Ffeiliau gwreiddiol, dim ail-godio';

  @override
  String get noEpisodesLoaded => 'Dim penodau wedi\'u llwytho';

  @override
  String get downloadScopeTitle => 'Beth i\'w lawrlwytho';

  @override
  String get downloadAllEpisodes => 'Pob pennod';

  @override
  String get downloadUnwatchedEpisodes => 'Pob pennod heb wylio';

  @override
  String get downloadAllMovies => 'Pob ffilm';

  @override
  String get downloadUnwatchedMovies => 'Pob ffilm heb wylio';

  @override
  String get downloadAllItems => 'Pob eitem';

  @override
  String get downloadUnwatchedItems => 'Pob eitem heb wylio';

  @override
  String get downloadScopeLoading => 'Yn llwytho eitemau...';

  @override
  String get downloadScopeLoadFailed =>
      'Ni ellid llwytho eitemau i\'w llawrlwytho';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size i gyd';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received o $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size i gyd';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count anhysbys';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Wrthi\'n lawrlwytho $name ($quality)…';
  }

  @override
  String get deleteDownloadedFiles => 'Dileu Ffeiliau Wedi\'u Lawrlwytho';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Dileu ffeiliau lleol ar gyfer $typeLabel?\n\nBydd hyn yn rhyddhau lle storio. Gallwch ail-lwytho i lawr yn ddiweddarach.';
  }

  @override
  String get downloadedFilesDeleted =>
      'Ffeiliau wedi\'u llwytho i lawr wedi\'u dileu';

  @override
  String get failedToDeleteFiles => 'Wedi methu dileu ffeiliau';

  @override
  String get deleteFiles => 'Dileu Ffeiliau';

  @override
  String get director => 'CYFARWYDDWR';

  @override
  String get starring => 'YN SERENNU';

  @override
  String get directors => 'CYFARWYDDWYR';

  @override
  String get writer => 'AWDUR';

  @override
  String get writers => 'SGRIPTWYR';

  @override
  String get episodeDirector => 'Cyfarwyddwr Pennod';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Cyfarwyddwr Pennod)';
  }

  @override
  String get episodeWriter => 'Ysgrifennwr Pennod';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Ysgrifennwr Pennod)';
  }

  @override
  String get guestStar => 'Seren Wadd';

  @override
  String guestStarWithRole(String role) {
    return '$role (Seren Wadd)';
  }

  @override
  String get studio => 'STIWDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count mwy';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Penodau';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Pennod $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Pennod $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trac',
      many: '$count thrac',
      few: '$count thrac',
      two: '$count drac',
      zero: '$count o draciau',
      one: '1 trac',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pennod',
      many: '$count phennod',
      few: '$count pennod',
      two: '$count bennod',
      zero: '$count o benodau',
      one: '1 bennod',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Ganwyd $date';
  }

  @override
  String died(String date) {
    return 'Bu farw $date';
  }

  @override
  String age(int age) {
    return 'Oedran $age';
  }

  @override
  String get showLess => 'Dangos Llai';

  @override
  String get readMore => 'Darllen Mwy';

  @override
  String get shuffle => 'Cymysgu';

  @override
  String get shuffleAll => 'Cymysgu Popeth';

  @override
  String get shuffleAllMusic => 'Hapchwarae\'r holl gerddoriaeth';

  @override
  String get carSignInPrompt => 'Mewngofnodwch i Moonfin ar eich ffôn';

  @override
  String get carServerUnreachable => 'Methu cyrraedd eich gweinydd';

  @override
  String get carListenNow => 'Gwrando Nawr';

  @override
  String get carRecentlyPlayed => 'Chwaraewyd yn Ddiweddar';

  @override
  String get carInstantMix => 'Cymysgedd Sydyn';

  @override
  String downloadsCount(int count) {
    return '$count lawrlwythiadau';
  }

  @override
  String get perfectMatch => 'Cydweddiad perffaith';

  @override
  String get aiTranslated => 'Cyfieithiad AI';

  @override
  String get machineTranslated => 'Cyfieithiad Peirianyddol';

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
    return 'Mae angen caniatâd rheoli isdeitl Jellyfin ar gyfer y defnyddiwr hwn ar gyfer is-deitl o bell $action.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Nid oedd modd dod o hyd i\'r eitem hon ar y gweinydd ar gyfer is-deitl o bell $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Is-deitl o bell $action methu: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Methodd yr is-deitl o bell $action (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Wedi methu $action isdeitlau o bell.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'pob pennod wedi\'i lawrlwytho ar gyfer \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'pob pennod wedi\'i lawrlwytho yn y tymor hwn';

  @override
  String get stillWatching => 'Dal i Wylio?';

  @override
  String get unableToLoadTrailerStream => 'Methu llwytho ffrwd trelar.';

  @override
  String get trailerTimedOut => 'Trelar wedi dod i ben wrth lwytho.';

  @override
  String get playbackFailedForTrailer =>
      'Methodd chwarae ar gyfer y trelar hwn.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Nid yw castio ar gael yn ystod chwarae all-lein.';

  @override
  String castActionFailed(String label, String error) {
    return '$label methodd y weithred: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Wedi methu gosod cyfaint y cast: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Rheolaethau';
  }

  @override
  String get deviceVolume => 'Cyfrol Dyfais';

  @override
  String get unavailable => 'Ddim ar gael';

  @override
  String get pause => 'Oedi';

  @override
  String get syncPosition => 'Safle Cysoni';

  @override
  String stopCast(String label) {
    return 'Stopiwch $label';
  }

  @override
  String get playerQueue => 'Ciw chwarae';

  @override
  String get playerPreviousQueueItem => 'Eitem flaenorol yn y ciw';

  @override
  String get playerNextQueueItem => 'Eitem nesaf yn y ciw';

  @override
  String get queueIsEmpty => 'Mae\'r ciw yn wag';

  @override
  String trackNumber(int number) {
    return 'Traciwch $number';
  }

  @override
  String get remotePlayback => 'Chwarae o Bell';

  @override
  String get castingToGoogleCast => 'Castio i Google Cast';

  @override
  String get castingViaAirPlay => 'Castio trwy AirPlay';

  @override
  String get castingViaDlna => 'Castio trwy DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds eiliadau';
  }

  @override
  String get longPressToUnlock => 'Pwyswch hir i ddatgloi';

  @override
  String get off => 'I ffwrdd';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Awto';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Oedi Sain';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Oedi Isdeitl';

  @override
  String get reset => 'Ailosod';

  @override
  String get unknown => 'Anhysbys';

  @override
  String get unknownSize => 'Maint Anhysbys';

  @override
  String get unknownCodec => 'Codec Anhysbys';

  @override
  String get playbackInformation => 'Gwybodaeth Chwarae';

  @override
  String get showMpvStats => 'Dangos Ystadegau mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Cuddio Ystadegau mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Dangos Ystadegau Chwarae';

  @override
  String get hidePlaybackStats => 'Cuddio Ystadegau Chwarae';

  @override
  String get playbackStatsNetworkActivity => 'Gweithgarwch y Rhwydwaith';

  @override
  String get playbackStatsBufferHealth => 'Iechyd y Byffer';

  @override
  String get playbackStatsBufferMemory => 'Cof Byffer';

  @override
  String get playbackStatsRebuffers => 'Ail-fyffriadau';

  @override
  String get keyboardShortcutsTitle => 'Llwybrau byr bysellfwrdd';

  @override
  String get keyboardShortcutsSubtitle =>
      'Bysellau ar gyfer yr ap, y chwaraewr fideo a\'r darllenydd';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Pwyswch ? neu F1 tra bo fideo yn chwarae i weld y rhestr hon heb adael y chwaraewr.';

  @override
  String get keyboardShortcutsSectionApp => 'Ym mhobman';

  @override
  String get keyboardShortcutsSectionAppScope => 'Ar unrhyw sgrin';

  @override
  String get keyboardShortcutsSectionPlayer => 'Chwaraewr fideo';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Tra bo fideo ar agor, yn chwarae neu ar saib';

  @override
  String get keyboardShortcutsSectionReader => 'Darllenydd llyfrau a chomics';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Wrth ddarllen llyfr neu gomig';

  @override
  String get keyNameArrowKeys => 'Bysellau saeth';

  @override
  String get keyNameSpace => 'Bwlch';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Gofod cefn';

  @override
  String get keyNameDelete => 'Dileu';

  @override
  String get keyNamePageUp => 'Tudalen i Fyny';

  @override
  String get keyNamePageDown => 'Tudalen i Lawr';

  @override
  String get keyNameHome => 'Hafan';

  @override
  String get keyNameEnd => 'Diwedd';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Olwyn sgrolio';

  @override
  String get shortcutMoveFocus => 'Symud rhwng eitemau';

  @override
  String get shortcutActivate => 'Agor yr eitem a ddewiswyd';

  @override
  String get shortcutGoBack => 'Mynd yn ôl';

  @override
  String get shortcutToggleFullscreen => 'Sgrin lawn ymlaen neu i ffwrdd';

  @override
  String get shortcutQuit => 'Gadael Moonfin';

  @override
  String get shortcutPlayPause => 'Chwarae neu oedi';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Dangos y rheolyddion, neu chwarae/oedi os ydynt i\'w gweld';

  @override
  String get shortcutSeekBack => 'Symud yn ôl (dal am neidiau mwy)';

  @override
  String get shortcutSeekForward => 'Symud ymlaen (dal am neidiau mwy)';

  @override
  String get shortcutVolumeUp => 'Cynyddu\'r sain';

  @override
  String get shortcutVolumeDown => 'Gostwng y sain';

  @override
  String get shortcutMute => 'Tewi neu ddad-dewi';

  @override
  String get shortcutToggleSubtitles => 'Isdeitlau ymlaen neu i ffwrdd';

  @override
  String get shortcutSlower => 'Arafu';

  @override
  String get shortcutFaster => 'Cyflymu';

  @override
  String get shortcutPlaybackInfo => 'Dangos gwybodaeth chwarae';

  @override
  String get shortcutMpvStats => 'Ystadegau mpv ymlaen neu i ffwrdd';

  @override
  String get shortcutRecropBlackBars => 'Aildocio bariau duon';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Gadael sgrin lawn, neu stopio os nad yw mewn sgrin lawn';

  @override
  String get shortcutHideControls => 'Cuddio\'r rheolyddion';

  @override
  String get shortcutStopPlayback => 'Stopio chwarae';

  @override
  String get shortcutNextItem => 'Eitem nesaf';

  @override
  String get shortcutPreviousItem => 'Eitem flaenorol';

  @override
  String get shortcutSkipSegment =>
      'Hepgor rhagarweiniad neu gredydau pan fydd ar gael';

  @override
  String get shortcutShowShortcuts => 'Dangos y rhestr hon';

  @override
  String get shortcutNextPage => 'Tudalen nesaf';

  @override
  String get shortcutPreviousPage => 'Tudalen flaenorol';

  @override
  String get shortcutScrollPage => 'Sgrolio\'r dudalen (e-lyfrau)';

  @override
  String get shortcutFirstPage => 'Tudalen gyntaf, neu ddechrau pennod';

  @override
  String get shortcutLastPage => 'Tudalen olaf, neu ddiwedd pennod';

  @override
  String get shortcutZoom => 'Chwyddo i mewn neu allan (comics)';

  @override
  String get shortcutResetZoom => 'Ailosod chwyddo (comics)';

  @override
  String get playback => 'Chwarae yn ôl';

  @override
  String get playMethod => 'Dull Chwarae';

  @override
  String get directPlay => 'Chwarae Uniongyrchol';

  @override
  String get directStream => 'Ffrwd Uniongyrchol';

  @override
  String get transcoding => 'Trawsgodio';

  @override
  String get transcodeReasons => 'Rhesymau Trawsgodio';

  @override
  String get player => 'Chwaraewr';

  @override
  String get container => 'Cynhwysydd';

  @override
  String get bitrate => 'Cyfradd didau';

  @override
  String get video => 'Fideo';

  @override
  String get resolution => 'Datrysiad';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Rendrwr Fideo';

  @override
  String get videoRendererDescription =>
      'Mae ffenestr frodorol yn rhoi\'r symudiad llyfnaf ac yn anfon HDR i\'r sgrin heb ei newid. Rhowch gynnig ar opsiwn arall os nad yw\'r fideo yn gweithio\'n iawn.';

  @override
  String get videoRendererNativeWindow => 'Ffenestr frodorol (argymhellir)';

  @override
  String get videoRendererNativeHdrOnly =>
      'Ffenestr frodorol ar gyfer HDR yn unig';

  @override
  String get videoRendererInApp => 'Yn yr ap (etifeddol)';

  @override
  String get track => 'Trac';

  @override
  String get channels => 'Sianeli';

  @override
  String get format => 'Fformat';

  @override
  String get external => 'Allanol';

  @override
  String get embedded => 'Gwreiddio';

  @override
  String castSessionError(String protocol) {
    return '$protocol gwall sesiwn';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Wedi methu llwytho manylion y llyfr: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Nid yw mewn-app rendro EPUB ar gael ar y platfform hwn eto.';

  @override
  String get bookReadingUnavailableTitle =>
      'Ni ellir darllen llyfrau ar Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Agorwch ef yn Moonfin ar ffôn, tabled neu gyfrifiadur i\'w ddarllen. Mae llyfrau sain yn dal i chwarae yma.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Ni all y fformat hwn (.$extension) gael ei rendro yn yr ap eto.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Nid yw rendrad dogfen wedi\'i fewnosod ar gael ar y platfform hwn.';

  @override
  String get couldNotOpenExternalViewer => 'Methu agor gwyliwr allanol.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Wedi methu ag agor darllenydd mewn-app: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Mae nod tudalen eisoes wedi\'i gadw yn $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Ychwanegwyd nod tudalen: $label';
  }

  @override
  String get noBookmarksYet =>
      'Dim nodau tudalen eto.\nTapiwch yr eicon nod tudalen wrth ddarllen i arbed eich safle.';

  @override
  String get noTableOfContentsAvailable => 'Dim tabl cynnwys ar gael';

  @override
  String pageLabel(int number) {
    return 'Tudalen $number';
  }

  @override
  String get position => 'Swydd';

  @override
  String get bookReader => 'Darllenydd Llyfrau';

  @override
  String formatExtension(String extension) {
    return 'Fformat: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent % darllen';
  }

  @override
  String get updating => 'Wrthi\'n diweddaru…';

  @override
  String get markUnread => 'Marcio Heb ei Ddarllen';

  @override
  String get markAsRead => 'Marciwch fel Darllen';

  @override
  String get reloadReader => 'Ail-lwytho Darllenydd';

  @override
  String get noPagesFound => 'Heb ganfod tudalennau.';

  @override
  String get failedToDecodePageImage =>
      'Wedi methu â dadgodio delwedd tudalen.';

  @override
  String resetZoom(String zoom) {
    return 'Ailosod Chwyddo (${zoom}x)';
  }

  @override
  String get singlePage => 'Tudalen Sengl';

  @override
  String get twoPageSpread => 'Lledaeniad Dwy Dudalen';

  @override
  String get addBookmark => 'Ychwanegu Nod tudalen';

  @override
  String get bookmarksEllipsis => 'Llyfrnodau…';

  @override
  String get markedAsRead => 'Wedi ei nodi fel wedi ei ddarllen';

  @override
  String get markedAsUnread => 'Wedi\'i farcio fel heb ei ddarllen';

  @override
  String failedToUpdateReadState(String error) {
    return 'Wedi methu â diweddaru cyflwr darllen: $error';
  }

  @override
  String get themeSystem => 'Thema: System';

  @override
  String get themeLight => 'Thema: Golau';

  @override
  String get themeDark => 'Thema: Tywyll';

  @override
  String get themeSepia => 'Thema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Lliwiau Gwrthdro (cynllun sefydlog)';

  @override
  String get invertColorsPdf => 'Lliwiau Gwrthdro (PDF)';

  @override
  String get preparingInAppReader => 'Wrthi\'n paratoi darllenydd mewn-app…';

  @override
  String get pdfDataNotAvailable => 'Data PDF ddim ar gael.';

  @override
  String get readerFallbackModeActive =>
      'Modd wrth gefn darllenydd yn weithredol';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ni all y platfform hwn gynnal y peiriant dogfennau wedi\'i fewnosod ar gyfer ffeiliau $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Defnyddiwch Reload Reader ar ôl newid i darged platfform â chymorth (Android, iOS, macOS).';

  @override
  String get openExternally => 'Agor yn Allanol';

  @override
  String get noEpubChaptersFound => 'Ni chafwyd hyd i benodau EPUB.';

  @override
  String get readerNotReady => 'Darllenydd ddim yn barod.';

  @override
  String get seriesRecordings => 'Recordiadau Cyfres';

  @override
  String get now => 'Yn awr';

  @override
  String get sports => 'Chwaraeon';

  @override
  String get news => 'Newyddion';

  @override
  String get kids => 'Plant';

  @override
  String get premiere => 'Première';

  @override
  String get guideRepeatBadge => 'Ailadrodd';

  @override
  String get guideTimeline => 'Llinell Amser Canllaw';

  @override
  String failedToLoadGuide(String error) {
    return 'Wedi methu llwytho\'r canllaw: $error';
  }

  @override
  String get noChannelsFound => 'Heb ganfod sianeli';

  @override
  String get noProgramData => 'Dim data rhaglenni';

  @override
  String get liveBadge => 'BYW';

  @override
  String get liveTvJumpToLive => 'Neidio i\'r Darllediad Byw';

  @override
  String guideNextProgram(String time, String title) {
    return 'Nesaf: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '${minutes}m ar ôl';
  }

  @override
  String guideHoursLeft(int hours) {
    return '${hours}h ar ôl';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '${hours}h ${minutes}m ar ôl';
  }

  @override
  String get movie => 'Ffilm';

  @override
  String get removedFromFavoriteChannels => 'Wedi\'i dynnu o hoff sianeli';

  @override
  String get addedToFavoriteChannels => 'Ychwanegwyd at hoff sianeli';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Wedi methu diweddaru hoff sianel';

  @override
  String get unfavoriteChannel => 'Sianel anffafriol';

  @override
  String get favoriteChannel => 'Hoff Sianel';

  @override
  String get record => 'Recordio';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Recordiad cyfres nesaf: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Mae recordiad y gyfres wedi\'i drefnu, ond nid oes gan y canllaw unrhyw benodau i ddod';

  @override
  String get seriesRecordingSkipsShowing =>
      'Bydd y recordiad cyfres yn hepgor y dangosiad hwn';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Pa benodau ddylid eu recordio?';

  @override
  String get seriesRecordingAllEpisodes => 'Pob Pennod';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Pob dangosiad, gan gynnwys ailddarllediadau';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Penodau Heb eu Recordio Eto';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Hepgor penodau sydd eisoes yn eich llyfrgell a recordio pob pennod unwaith';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Penodau Newydd yn Unig';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Darllediadau cyntaf yn unig, dim ailddarllediadau';

  @override
  String get seriesRecordingSettings => 'Gosodiadau\'r Gyfres';

  @override
  String get seriesRecordingUpdated => 'Diweddarwyd recordiad y gyfres';

  @override
  String get failedToUpdateSeriesRecording =>
      'Methu â diweddaru recordiad cyfres';

  @override
  String get recordCurrentEpisode => 'Recordio\'r Bennod Hon';

  @override
  String get recordCurrentProgram => 'Recordio\'r Rhaglen Hon';

  @override
  String get cancelCurrentRecording => 'Canslo\'r Recordiad Hwn';

  @override
  String get cancelRecordingAction => 'Canslo Recordio';

  @override
  String get programSetToRecord => 'Rhaglen wedi\'i gosod i gofnodi';

  @override
  String get recordingCancelled => 'Canslo\'r recordiad';

  @override
  String get unableToCreateRecording => 'Methu creu recordiad';

  @override
  String get recordSeries => 'Recordio\'r Gyfres';

  @override
  String get seriesSetToRecord => 'Gosodwyd y gyfres i recordio';

  @override
  String get seriesRecordingCancelled => 'Canslwyd recordiad y gyfres';

  @override
  String get unableToCreateSeriesRecording => 'Methu â chreu recordiad cyfres';

  @override
  String get watch => 'Gwylio';

  @override
  String get watchChannelLive => 'Gwylio\'r sianel yn fyw';

  @override
  String get liveTvWatchFromStart => 'Gwylio o\'r dechrau';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Mae\'r rhaglen hon yn cael ei recordio, felly gallwch ei gwylio o\'r dechrau.';

  @override
  String get close => 'Cau';

  @override
  String failedToPlayChannel(String name) {
    return 'Wedi methu chwarae $name';
  }

  @override
  String get playbackStreamLost => 'Stopiodd y chwarae ac ni ellid ei adfer.';

  @override
  String get playbackVideoUnsupported =>
      'Ni all y ddyfais hon chwarae fformat y fideo hwn. Rhowch gynnig ar chwaraewr allanol.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Yn ailgysylltu… ($attempt o $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Yn cyfateb y sgrin i $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Yn Llwytho\'r Ffrwd…';

  @override
  String get playerStoppingPrevious => 'Yn stopio\'r chwarae blaenorol...';

  @override
  String get playerRestoringPosition => 'Yn adfer y safle...';

  @override
  String get failedToLoadRecordings => 'Wedi methu llwytho recordiadau';

  @override
  String get scheduledInNext24Hours => 'Wedi\'i amserlennu yn y 24 awr nesaf';

  @override
  String get recentRecordings => 'Recordiadau Diweddar';

  @override
  String get tvSeries => 'Cyfres Deledu';

  @override
  String get failedToLoadSchedule => 'Wedi methu llwytho\'r amserlen';

  @override
  String get noScheduledRecordings => 'Dim recordiadau wedi\'u hamserlennu';

  @override
  String get cancelRecording => 'Canslo Recordio?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Canslo recordiad wedi\'i amserlennu o \"$name\"?';
  }

  @override
  String get no => 'Na';

  @override
  String get yesCancel => 'Ydw, Diddymu';

  @override
  String get failedToCancelRecording => 'Wedi methu canslo recordiad';

  @override
  String get failedToLoadSeriesRecordings =>
      'Wedi methu llwytho recordiadau cyfres';

  @override
  String get noSeriesRecordings => 'Dim recordiadau cyfres';

  @override
  String get cancelSeriesRecording => 'Canslo Recordio Cyfres';

  @override
  String get cancelSeriesRecordingQuestion => 'Canslo Recordio Cyfres?';

  @override
  String stopRecordingName(String name) {
    return 'Stopio recordio \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Wedi methu canslo recordiad cyfres';

  @override
  String get searchThisLibrary => 'Chwiliwch y llyfrgell hon…';

  @override
  String get searchEllipsis => 'Chwilio…';

  @override
  String noResultsForQuery(String query) {
    return 'Dim canlyniadau ar gyfer \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Methodd y chwiliad: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Yn dal i chwilio $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Math o Gyfrif Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Lleol';

  @override
  String get savedMedia => 'Cyfryngau wedi\'u Cadw';

  @override
  String get tvShows => 'Sioeau Teledu';

  @override
  String get music => 'Cerddoriaeth';

  @override
  String get musicAlbums => 'Albymau Cerddoriaeth';

  @override
  String get noMediaInFilter => 'Dim cyfrwng yn yr hidlydd hwn';

  @override
  String get noDownloadedMediaYet => 'Dim cyfryngau wedi\'u llwytho i lawr eto';

  @override
  String get browseLibrary => 'Pori\'r Llyfrgell';

  @override
  String get deleteDownload => 'Dileu Dadlwythiad';

  @override
  String removeItemAndFiles(String name) {
    return 'Tynnu \"$name\" a\'i ffeiliau?';
  }

  @override
  String tracksCount(int count) {
    return '$count traciau';
  }

  @override
  String get album => 'Albwm';

  @override
  String get playAlbum => 'Chwarae Albwm';

  @override
  String failedToLoadAlbum(String error) {
    return 'Wedi methu llwytho albwm: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Ni chanfuwyd unrhyw draciau wedi\'u lawrlwytho ar gyfer $name.';
  }

  @override
  String get season => 'Tymor';

  @override
  String get errorLoadingEpisodes => 'Gwall wrth lwytho penodau';

  @override
  String get noDownloadedEpisodes => 'Dim penodau wedi\'u llwytho i lawr';

  @override
  String get deleteEpisode => 'Dileu Pennod';

  @override
  String removeName(String name) {
    return 'Tynnu \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes mun';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'T$season P$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'S$season:E$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Pennod $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Pennod $first-$last';
  }

  @override
  String get seriesNotFound => 'Cyfres heb ei chanfod';

  @override
  String get errorLoadingSeries => 'Gwall wrth lwytho\'r gyfres';

  @override
  String get downloadedEpisodes => 'Penodau wedi\'u Lawrlwytho';

  @override
  String seasonNumber(int number) {
    return 'Tymor $number';
  }

  @override
  String seasonChip(int number) {
    return 'T$number';
  }

  @override
  String get specials => 'Cwnstabliaid arbennig';

  @override
  String get deleteSeason => 'Dileu Tymor';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Dileu pob pennod sydd wedi\'i lawrlwytho yn $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pennod',
      many: '$count phennod',
      few: '$count pennod',
      two: '$count bennod',
      zero: '$count o benodau',
      one: '1 bennod',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Rheoli Storio';

  @override
  String get storageBreakdown => 'Chwalfa Storio';

  @override
  String get downloadedItems => 'Eitemau wedi\'u Lawrlwytho';

  @override
  String get activeDownloads => 'Lawrlwythiadau Actif';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eitem',
      many: '$count eitem',
      few: '$count eitem',
      two: '$count eitem',
      one: '$count eitem',
      zero: '$count o eitemau',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used o $limit';
  }

  @override
  String get savedMediaSelectItems => 'Dewis eitemau';

  @override
  String get savedMediaNoDownloads => 'Dim byd wedi\'i gadw eto';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Mae lawrlwythiadau rydych yn eu dechrau yn ymddangos yma ac yn chwarae heb gysylltiad.';

  @override
  String get savedMediaNoActiveDownloads =>
      'Dim byd yn lawrlwytho ar hyn o bryd';

  @override
  String get savedMediaNoResults =>
      'Nid oes lawrlwythiadau yn cyfateb i\'r chwiliad hwnnw';

  @override
  String get savedMediaPlayFromStart => 'Chwarae o\'r dechrau';

  @override
  String get savedMediaGoToDetails => 'Mynd i\'r manylion';

  @override
  String get savedMediaDeleteDownload => 'Dileu lawrlwythiad';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Dileu $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dileu $count pennod',
      many: 'Dileu $count phennod',
      few: 'Dileu $count pennod',
      two: 'Dileu $count bennod',
      one: 'Dileu $count bennod',
      zero: 'Dileu $count o benodau',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Agor y gyfres';

  @override
  String get savedMediaPlayNextUnwatched => 'Chwarae\'r bennod nesaf heb wylio';

  @override
  String get savedMediaRead => 'Darllen';

  @override
  String get savedMediaCancelDownload => 'Canslo lawrlwythiad';

  @override
  String get sortBySize => 'Maint';

  @override
  String get sortByName => 'Enw';

  @override
  String get sortByDateAdded => 'Dyddiad ychwanegu';

  @override
  String get storageLimit => 'Terfyn Storio';

  @override
  String get noLimit => 'Dim terfyn';

  @override
  String get deleteAllDownloads => 'Dileu Pob Lawrlwythiad';

  @override
  String get deleteAllDownloadsWarning =>
      'Bydd hyn yn cael gwared ar yr holl ffeiliau cyfryngau wedi\'u llwytho i lawr ac ni ellir eu dadwneud.';

  @override
  String get deleteAll => 'Dileu Pawb';

  @override
  String get deleteSelected => 'Dileu Wedi\'i Ddewis';

  @override
  String deleteSelectedCount(int count) {
    return 'Dileu eitemau wedi\'u llwytho i lawr $count?';
  }

  @override
  String get musicAndAudiobooks => 'Cerddoriaeth a Llyfrau Llafar';

  @override
  String get images => 'Delweddau';

  @override
  String get database => 'Cronfa Ddata';

  @override
  String ofStorageLimit(String limit) {
    return 'o derfyn $limit';
  }

  @override
  String get settings => 'Gosodiadau';

  @override
  String get settingsSearchHint => 'Chwilio gosodiadau';

  @override
  String get authentication => 'Dilysu';

  @override
  String get autoLoginServerManagement =>
      'Mewngofnodi awtomatig, rheoli gweinydd';

  @override
  String get pinCode => 'Cod PIN';

  @override
  String get setUpPinCodeProtection => 'Sefydlu amddiffyniad cod PIN';

  @override
  String get parentalControls => 'Rheolaethau Rhieni';

  @override
  String get contentRatingRestrictions => 'Cyfyngiadau graddio cynnwys';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, datrys, ymddygiad';

  @override
  String get languageSizeAppearance => 'Iaith, maint, ymddangosiad';

  @override
  String get qualityStorage => 'Ansawdd, storio';

  @override
  String get mediaRequestIntegration => 'Integreiddio ceisiadau cyfryngau';

  @override
  String get switchServer => 'Newid Gweinydd';

  @override
  String get signOut => 'Arwyddo Allan';

  @override
  String get versionLicenses => 'Fersiwn, trwyddedau';

  @override
  String get account => 'Cyfrif';

  @override
  String get signInAndSecurity => 'Mewngofnodi a diogelwch';

  @override
  String get administration => 'Gweinyddiaeth';

  @override
  String get serverSettingsUsersLibraries =>
      'Gosodiadau gweinydd, defnyddwyr, llyfrgelloedd';

  @override
  String get customization => 'Addasu';

  @override
  String get themeAndLayout => 'Thema a gosodiad';

  @override
  String get videoAndSubtitles => 'Fideo ac isdeitlau';

  @override
  String get pluginAndRequests => 'Ategyn a cheisiadau';

  @override
  String get customizeAccountPlaybackInterface =>
      'Addasu cyfrif, chwarae, ac ymddygiad rhyngwyneb';

  @override
  String optionsCount(int count) {
    return 'opsiynau $count';
  }

  @override
  String get themeAndAppearance => 'Thema ac Ymddangosiad';

  @override
  String get focusBorderColor => 'Lliw Ffin Ffocws';

  @override
  String get focusColorThemeDefault => 'Rhagosodiad y Thema';

  @override
  String get watchedIndicators => 'Dangosyddion Gwylio';

  @override
  String get showPosterLabels => 'Labeli Posterau';

  @override
  String get showPosterLabelsSubtitle =>
      'Dangos y labeli ar bosterau, fel 4K neu HDR.';

  @override
  String get always => 'Bob amser';

  @override
  String get mixedRowsOnly => 'Rhesi cymysg yn unig';

  @override
  String get hideUnwatched => 'Cuddio Heb ei wylio';

  @override
  String get episodesOnly => 'Penodau yn Unig';

  @override
  String get never => 'Byth';

  @override
  String get focusExpansionAnimation => 'Animeiddiad Ehangu Ffocws';

  @override
  String get desktopUiScale => 'Graddfa UI bwrdd gwaith';

  @override
  String get scaleFocusedCards =>
      'Cardiau a theils â ffocws ar raddfa neu hofran';

  @override
  String get seriesThumbnails => 'Mân-luniau Cyfres';

  @override
  String get seriesThumbnailsDescription =>
      'Penodau yn unig: defnyddiwch waith celf cyfres sy\'n cyfateb i bob math o ddelwedd rhes';

  @override
  String get homeRowInfoOverlay => 'Troshaen Gwybodaeth Rhes Gartref';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Dangos teitl a metadata wrth bori rhesi cartref';

  @override
  String get clockDisplay => 'Arddangosfa Cloc';

  @override
  String get inMenus => 'Mewn Bwydlenni';

  @override
  String get inVideo => 'Mewn Fideo';

  @override
  String get seasonalEffects => 'Effeithiau Tymhorol';

  @override
  String get seasonalEffectsDescription =>
      'Effeithiau gweledol ac addurniadau tymhorol';

  @override
  String get loadingAnimation => 'Animeiddiad Llwytho';

  @override
  String get loadingAnimationDescription =>
      'Addasu\'r animeiddiadau llwytho a ddefnyddir ar draws Moonfin';

  @override
  String get loadingAnimationConfiguration =>
      'Ffurfweddiad Animeiddiad Llwytho';

  @override
  String get loadingAnimationImage => 'Delwedd';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Logo Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Troellwr';

  @override
  String get loadingAnimationImageRunner => 'Rhedwr';

  @override
  String get loadingAnimationImageMoonPhases => 'Gweddau\'r Lleuad';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Gweddau Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Gweddau Neonfin';

  @override
  String get loadingAnimationSize => 'Maint yr Animeiddiad';

  @override
  String get loadingAnimationSizeThumbnail => 'Mân-lun';

  @override
  String get loadingAnimationSizeSmall => 'Bach';

  @override
  String get loadingAnimationSizeMedium => 'Canolig';

  @override
  String get loadingAnimationSizeLarge => 'Mawr';

  @override
  String get loadingAnimationPosition => 'Lleoliad yr Animeiddiad';

  @override
  String get loadingAnimationPositionTopLeft => 'Chwith Uchaf';

  @override
  String get loadingAnimationPositionTopCenter => 'Canol Uchaf';

  @override
  String get loadingAnimationPositionTopRight => 'De Uchaf';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Canol-Chwith';

  @override
  String get loadingAnimationPositionMiddle => 'Canol';

  @override
  String get loadingAnimationPositionMiddleRight => 'Canol-Dde';

  @override
  String get loadingAnimationPositionBottomLeft => 'Gwaelod-Chwith';

  @override
  String get loadingAnimationPositionBottomCenter => 'Gwaelod-Canol';

  @override
  String get loadingAnimationPositionBottomRight => 'Gwaelod-De';

  @override
  String get loadingAnimationPositionBouncing => 'Yn bownsio';

  @override
  String get loadingAnimationSpeed => 'Cyflymder yr Animeiddiad';

  @override
  String get loadingAnimationSpeedSlow => 'Araf';

  @override
  String get loadingAnimationSpeedModerate => 'Cymedrol';

  @override
  String get loadingAnimationSpeedFast => 'Cyflym';

  @override
  String get loadingAnimationSpeedUltra => 'Uwch-gyflym';

  @override
  String get showLoadingAnimationText => 'Dangos Testun';

  @override
  String get loadingAnimationPreview => 'Rhagolwg';

  @override
  String get snow => 'Eira';

  @override
  String get fireworks => 'Tân gwyllt';

  @override
  String get confetti => 'Conffeti';

  @override
  String get fallingLeaves => 'Dail yn Cwympo';

  @override
  String get seasonalChristmas => 'Nadolig';

  @override
  String get seasonalPetals => 'Petalau\'r Gwanwyn';

  @override
  String get seasonalFireflies => 'Pryfed Tân';

  @override
  String get seasonalHalloween => 'Calan Gaeaf';

  @override
  String get seasonalDensity => 'Dwysedd';

  @override
  String get seasonalDensityLight => 'Ysgafn';

  @override
  String get seasonalDensityNormal => 'Arferol';

  @override
  String get seasonalDensityHeavy => 'Trwm';

  @override
  String get seasonalFollower => 'Dilynwr Ffocws';

  @override
  String get seasonalFollowerDescription =>
      'Mae elfen wyliau, fel planchette Calan Gaeaf, yn dilyn yr hyn rydych yn ei ddewis ar yr Hafan';

  @override
  String get seasonalFollowerPointerDescription =>
      'Mae eitem wyliau, fel planchette Calan Gaeaf, yn disodli pwyntydd y llygoden ar yr Hafan';

  @override
  String get seasonalRow => 'Rhes Dymhorol';

  @override
  String get seasonalRowDescription =>
      'Dangos rhes o ffilmiau gwyliau o\'ch llyfrgell, gydag awgrymiadau Seerr pan fyddant ar gael.';

  @override
  String get seasonalRowSubtitle => 'Tymhorol';

  @override
  String get seasonalRowCountry => 'Gwlad';

  @override
  String get seasonalRowCountryAuto => 'Awtomatig';

  @override
  String get countryUnitedStates => 'Yr Unol Daleithiau';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Arall';

  @override
  String get seasonalRowHolidays => 'Gwyliau';

  @override
  String get seasonalRowHolidaysHint =>
      'Tynnwch y tic oddi ar ŵyl i guddio ei rhes.';

  @override
  String get seasonalRowAllYear => 'Dangos Gydol y Flwyddyn';

  @override
  String get seasonalRowAllYearDescription =>
      'Dangos rhes gŵyl y tu allan i ddyddiadau\'r gwyliau hefyd, gŵyl wahanol wedi\'i thicio bob dydd.';

  @override
  String get holidayNewYear => 'Blwyddyn Newydd';

  @override
  String get holidayValentines => 'Dydd San Ffolant';

  @override
  String get holidayEaster => 'Y Pasg';

  @override
  String get holidayPride => 'Balchder';

  @override
  String get holidayHalloween => 'Calan Gaeaf';

  @override
  String get holidayThanksgiving => 'Gŵyl Ddiolchgarwch';

  @override
  String get holidayChristmas => 'Ffilmiau Nadolig';

  @override
  String get holidayLunarNewYear => 'Blwyddyn Newydd y Lleuad';

  @override
  String get holidayDiwali => 'Diwali';

  @override
  String get themeMusic => 'Cerddoriaeth Thema';

  @override
  String get playThemeMusicOnDetailPages =>
      'Chwarae cerddoriaeth thema ar dudalennau manylion';

  @override
  String get themeMusicVolume => 'Cyfrol Cerddoriaeth Thema';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Cerddoriaeth Thema ar Rhesi Cartref';

  @override
  String get playWhenBrowsingHomeScreen => 'Chwarae wrth bori\'r sgrin gartref';

  @override
  String get loopThemeMusic => 'Dolennu\'r Gerddoriaeth Thema';

  @override
  String get loopThemeMusicSubtitle =>
      'Ailadrodd y trac yn hytrach na\'i chwarae unwaith';

  @override
  String get detailsBackgroundBlur => 'Manylion Blur Cefndir';

  @override
  String get detailsBackgroundOpacity => 'Anhryloywder y Cefndir';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Blur Cefndir Pori';

  @override
  String get maxStreamingBitrate => 'Bitrate Ffrydio Uchaf';

  @override
  String get maxResolution => 'Cydraniad Uchaf';

  @override
  String get playerZoomMode => 'Modd Chwyddo Chwaraewr';

  @override
  String get settingsScrollWheelAction => 'Olwyn sgrolio\'r llygoden';

  @override
  String get settingsScrollWheelActionDescription =>
      'Dewiswch beth mae sgrolio olwyn y llygoden dros y fideo yn ei wneud wrth chwarae.';

  @override
  String get scrollWheelActionOff => 'I ffwrdd';

  @override
  String get scrollWheelActionSeek => 'Symud (ymlaen / yn ôl)';

  @override
  String get scrollWheelActionVolume => 'Lefel sain';

  @override
  String get playerTooltipVolume => 'Lefel sain';

  @override
  String get fit => 'Ffit';

  @override
  String get autoCrop => 'Cnwd Auto';

  @override
  String get cropBlackBars => 'Tocio Bariau Duon';

  @override
  String get settingsCropBlackBarsDescription =>
      'Canfod bariau letterbox sydd wedi\'u hamgodio ar ôl i\'r chwarae ddechrau, eu tocio, ac yna llenwi\'r sgrin. Aildociwch o fotwm chwyddo\'r chwaraewr.';

  @override
  String get cropBlackBarsRecropInterval => 'Cyfwng Aildocio';

  @override
  String get cropBlackBarsOnce => 'Unwaith ar y dechrau';

  @override
  String get cropBlackBarsEverySecond => 'Bob eiliad';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Dilyn newidiadau cymhareb agwedd yn ystod chwarae.';

  @override
  String get playerRecroppingBlackBars => 'Yn aildocio bariau duon';

  @override
  String get playerBlackBarsCropped => 'Bariau duon wedi\'u tocio';

  @override
  String get playerNoBlackBarsFound => 'Ni chanfuwyd bariau duon';

  @override
  String get playerBlackBarsNotDetected =>
      'Ni ellid canfod bariau duon. Rhowch gynnig arall arni mewn golygfa lacharach';

  @override
  String get stretch => 'Ymestyn';

  @override
  String get refreshRateSwitching => 'Newid Cyfradd Adnewyddu';

  @override
  String get disabled => 'Wedi\'i analluogi';

  @override
  String get manual => 'Â Llaw';

  @override
  String get autoDetect => 'Canfod yn Awtomatig';

  @override
  String get scaleOnTv => 'Graddfa ar y teledu';

  @override
  String get scaleOnDevice => 'Graddfa ar Ddychymyg';

  @override
  String get trickPlay => 'Chwarae Trick';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Dangos mân-luniau rhagolwg wrth geisio';

  @override
  String get trickplayDisplayStyleSingle => 'Mân-lun Unigol';

  @override
  String get trickplayDisplayStyleStrip => 'Llain Ffilm';

  @override
  String get trickplayModeFull => 'Sgrin Lawn';

  @override
  String get trickplaySettingsPreviewHint =>
      'Llusgwch y llithrydd i gael rhagolwg o symud drwy\'r fideo';

  @override
  String get trickplayPreviewScale => 'Maint y Rhagolwg';

  @override
  String get trickplayVerticalOffset => 'Pellter o\'r Bar Chwarae';

  @override
  String get trickplayFollowScrubPosition => 'Dilyn Safle\'r Llithrydd';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Mae\'r rhagolwg yn llithro ar hyd y bar chwarae wrth i chi symud, yn lle aros wedi\'i ganoli';

  @override
  String get trickplayPauseWhileScrubbing => 'Oedi wrth Lywio';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Mae chwarae yn oedi wrth i chi lywio drwy\'r fideo ac yn ailddechrau pan fyddwch yn pwyso chwarae. Diffoddwch hwn i barhau i chwarae a neidio\'n syth i\'r man newydd';

  @override
  String get showDescriptionOnPause => 'Dangos Disgrifiad ar Saib';

  @override
  String get dimVideoShowOverview =>
      'Pylu\'r fideo a dangos testun trosolwg wrth oedi';

  @override
  String get showChapterMarkers => 'Marciau Penodau';

  @override
  String get showChapterMarkersDescription =>
      'Marcio lle mae pob pennod yn dechrau ar y bar chwarae';

  @override
  String get osdLockButton => 'Botwm Clo OSD';

  @override
  String get osdLockButtonDescription =>
      'Dangoswch fotwm clo sy\'n rhwystro mewnbwn cyffwrdd nes ei fod wedi\'i wasgu\'n hir';

  @override
  String get playerSwipeGestures => 'Llithriadau Sain a Disgleirdeb';

  @override
  String get playerSwipeGesturesDescription =>
      'Llithrwch i fyny neu i lawr ar y chwaraewr i newid disgleirdeb ar y chwith a sain ar y dde';

  @override
  String get playerSwipeSeek => 'Llithro i Symud yn y Fideo';

  @override
  String get playerSwipeSeekDescription =>
      'Llithrwch i\'r chwith neu i\'r dde ar y chwaraewr i fynd yn ôl neu ymlaen tra bod y rheolyddion wedi\'u cuddio';

  @override
  String get invertGestureIndicators => 'Gwrthdroi Dangosyddion Ystumiau';

  @override
  String get invertGestureIndicatorsDescription =>
      'Rhoi dangosyddion gweledol disgleirdeb a sain ar yr un ochr o\'r sgrin â\'r llithriad neu ar yr ochr gyferbyniol';

  @override
  String get gestureIndicatorSame => 'Yr un ochr';

  @override
  String get gestureIndicatorInverted => 'Wedi\'i wrthdroi';

  @override
  String get osdButtons => 'Botymau\'r Chwaraewr';

  @override
  String get osdButtonsDescription =>
      'Dewiswch pa fotymau mae\'r chwaraewr yn eu dangos';

  @override
  String get osdButtonsSectionDescription =>
      'Mae\'r rheolyddion chwarae yn cael eu dangos bob amser. Chi sy\'n dewis popeth isod, ac mae gan bob math o ddyfais ei restr ei hun.';

  @override
  String get detailButtons => 'Botymau Gweithredu';

  @override
  String get detailButtonsDescription =>
      'Dewiswch pa fotymau mae sgrin y manylion yn eu dangos';

  @override
  String get detailButtonsSectionDescription =>
      'Mae Chwarae bob amser yn gyntaf ac mae\'r botymau sydd wedi\'u cloi yn cael eu dangos bob amser. Chi sy\'n dewis popeth arall, ac mae gan bob math o ddyfais ei restr ei hun.';

  @override
  String get actionButtonsOnScreen => 'Botymau Gweithredu ar y Sgrin';

  @override
  String get actionButtonsOnScreenDescription =>
      'Addasu faint o fotymau gweithredu sy\'n ymddangos cyn mynd i\'r ddewislen Mwy o Weithredoedd.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Mae Stage yn dangos hyd at 5 botwm, Quick Look 6, a Frost 5 neu 6 yn dibynnu ar y sgrin. Mae\'r gweddill o dan Mwy.';

  @override
  String get actionButtonsOnScreenAuto => 'Awtomatig (Rhagosodiad y Thema)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (Chwarae yn unig)';

  @override
  String get actionButtonsOnScreenAll => 'Pob un (Sgrolio Llorweddol)';

  @override
  String get detailMetadata => 'Rhes Metadata';

  @override
  String get detailMetadataDescription =>
      'Dewiswch ac aildrefnwch pa fetadata mae sgrin y manylion yn ei ddangos';

  @override
  String get detailMetadataSectionDescription =>
      'Trowch eitemau metadata ymlaen neu i ffwrdd, a threfnwch y drefn y maent yn ymddangos ynddi ar sgrin y manylion. Mae gan bob math o ddyfais ei restr ei hun.';

  @override
  String get detailMetadataYear => 'Blwyddyn Rhyddhau';

  @override
  String get detailMetadataParentalRating => 'Graddfa Oedran';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Hyd a Thymhorau';

  @override
  String get detailMetadataStatus => 'Statws y Gyfres';

  @override
  String get detailMetadataStatusSubtitle =>
      'Dangos a yw\'r gyfres yn parhau, wedi dod i ben, neu\'n dychwelyd';

  @override
  String get detailMetadataGenres => 'Genres';

  @override
  String get detailMetadataSeerrAvailability => 'Argaeledd Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Yn dangos statws ceisiadau ac argaeledd cyfryngau o Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Penodau ar Ddod';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Yn defnyddio Sonarr a TMDB i ddangos dyddiadau rhyddhau sydd ar ddod';

  @override
  String get detailSections => 'Adrannau';

  @override
  String get detailSectionsDescription =>
      'Dewiswch pa rannau o sgrin y manylion i\'w dangos';

  @override
  String get detailSectionsScreenDescription =>
      'Dim ond yr adrannau y gall arddull bresennol y sgrin Manylion eu dangos sy\'n cael eu rhestru. Mae cuddio un yn ei chuddio ym mhob arddull sy\'n ei chynnwys.';

  @override
  String get detailSectionGroupHeader => 'Pennyn';

  @override
  String get detailSectionGroupSections => 'Adrannau';

  @override
  String get detailSectionGroupPerson => 'Tudalennau pobl';

  @override
  String get detailSectionGroupCollection => 'Tudalennau casgliad';

  @override
  String get detailSectionGroupOther => 'Arall';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle =>
      'Yn dangos y teitl fel testun pan fydd i ffwrdd';

  @override
  String get detailSectionTagline => 'Slogan';

  @override
  String get detailSectionPoster => 'Poster';

  @override
  String get detailSectionVersionBadge => 'Bathodyn fersiwn';

  @override
  String get detailSectionUpNext => 'Nesaf Up';

  @override
  String get detailSectionLyrics => 'Geiriau';

  @override
  String get detailSectionCast => 'Castio';

  @override
  String get detailSectionCastSubtitle => 'Ar dudalennau casgliad hefyd';

  @override
  String get detailSectionCrew => 'Cyfarwyddwyr ac ysgrifenwyr';

  @override
  String get detailSectionStudios => 'Stiwdios';

  @override
  String get detailSectionChapters => 'Penodau';

  @override
  String get detailSectionExtras => 'Ychwanegion';

  @override
  String get detailSectionCollections => 'Casgliadau';

  @override
  String get detailSectionMoreLikeThis => 'Mwy Fel Hyn';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Albwmau ac artistiaid tebyg hefyd';

  @override
  String get detailSectionMoreEpisodes => 'Rhagor o benodau';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Ar dudalennau penodau';

  @override
  String get detailSectionMediaInfo => 'Gwybodaeth cyfryngau';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Ffeil, ffrydiau a gwiriad Chwarae Uniongyrchol';

  @override
  String get detailSectionSeerrGenresTags => 'Genreau a thagiau';

  @override
  String get detailSectionSeerrStats => 'Ystadegau';

  @override
  String get detailSectionSeerrStreaming => 'Gwasanaethau ffrydio';

  @override
  String get seerrStreamingOn => 'Yn ffrydio ar';

  @override
  String get detailSectionSeerrRecommendations => 'Argymhellion';

  @override
  String get detailSectionSeerrSimilar => 'Teitlau tebyg';

  @override
  String get detailSectionSeerrCollection => 'Baner y casgliad';

  @override
  String get detailSectionSeerrPersonAppearances => 'Ymddangosiadau';

  @override
  String get detailSectionSeerrPersonCrew => 'Credydau criw';

  @override
  String get detailSectionPersonPagesSubtitle => 'Ar dudalennau pobl';

  @override
  String get detailSectionBiography => 'Bywgraffiad Biography I thank Mr';

  @override
  String get detailSectionBirthplace => 'Man Geni';

  @override
  String get detailSectionPersonLinks => 'Dolenni';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB a chyfryngau cymdeithasol';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Yn cael ei ddangos ar dudalennau y mae Minimalist yn eu trosglwyddo i Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Ymddangosiadau gwadd';

  @override
  String get detailSectionMusicVideos => 'Fideos cerddoriaeth';

  @override
  String get detailSectionPlaylistOrder => 'Trefn y rhestr chwarae';

  @override
  String get detailSectionBookGenres => 'Genres llyfrau';

  @override
  String get detailSectionPhotoExif => 'Manylion y llun';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Nesaf: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Heddiw';

  @override
  String get upcomingEpisodeTomorrow => 'Yfory';

  @override
  String get radarrCalendarRow => 'Ffilmiau ar Ddod (Radarr)';

  @override
  String get sonarrCalendarRow => 'Cyfresi Teledu ar Ddod (Sonarr)';

  @override
  String get mergedCalendarRow => 'Rhyddhadau ar Ddod';

  @override
  String get arrCalendarsRowSubtitle => 'Calendrau Radarr a Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Calendr Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Calendr Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mewn $days diwrnod',
      many: 'Mewn $days diwrnod',
      few: 'Mewn $days diwrnod',
      two: 'Mewn $days ddiwrnod',
      one: 'Yfory',
      zero: 'Heddiw',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Sinema';

  @override
  String get calendarReleaseDigital => 'Digidol';

  @override
  String get calendarReleasePhysical => 'Ffisegol';

  @override
  String get upcomingCalendars => 'Calendrau ar Ddod';

  @override
  String get upcomingCalendarsDescription =>
      'Dewiswch beth mae\'r rhesi Radarr a Sonarr yn ei ddangos.';

  @override
  String get radarrCalendarShowCinema => 'Dangos Rhyddhadau Sinema ar Ddod';

  @override
  String get radarrCalendarShowDigital => 'Dangos Rhyddhadau Digidol ar Ddod';

  @override
  String get radarrCalendarShowPhysical => 'Dangos Rhyddhadau Ffisegol ar Ddod';

  @override
  String get calendarShowReleaseDate =>
      'Dangos Dyddiad Rhyddhau ar Sgrin yr Hafan';

  @override
  String get radarrCalendarHideDownloaded =>
      'Cuddio Ffilmiau Sydd Eisoes ar y Gweinydd';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Dangos Gwybodaeth am y Bennod';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Cuddio Penodau Sydd Eisoes ar y Gweinydd';

  @override
  String get mergeRadarrSonarrCalendars => 'Cyfuno Calendrau Sonarr a Radarr';

  @override
  String get moveUp => 'Symud i Fyny';

  @override
  String get moveDown => 'Symud i Lawr';

  @override
  String get buttonOrderHint =>
      'Defnyddiwch y saethau i newid y drefn. Ar reolydd pell, mae chwith a de yn symud y botwm sydd wedi\'i amlygu. Mae diffodd un yn ei roi o dan y gweddill.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Dim ond i\'w weld pan fyddwch mewn parti gwylio';

  @override
  String get orientationLock => 'Clo Cyfeiriadedd';

  @override
  String get fullscreen => 'Sgrin Lawn';

  @override
  String get audioBehavior => 'Ymddygiad Clywedol';

  @override
  String get downmixToStereo => 'Downmix i Stereo';

  @override
  String get defaultAudioLanguage => 'Iaith Sain Ragosodedig';

  @override
  String get fallbackAudioLanguage => 'Iaith Sain Wrth Gefn';

  @override
  String get preferDefaultAudioTrack => 'Ffafrio\'r Trac Sain Rhagosodedig';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Dewis y trac y mae\'r ffeil yn ei farcio fel rhagosodedig cyn cyfateb ieithoedd.';

  @override
  String get preferAudioDescription => 'Ffafrio Traciau Disgrifiad Sain';

  @override
  String get preferAudioDescriptionDescription =>
      'Ffafrio traciau disgrifiad sain yn hytrach na thraciau arferol.';

  @override
  String get autoServerDefault => 'Awto (Diofyn Gweinydd)';

  @override
  String get english => 'Saesneg';

  @override
  String get spanish => 'Sbaeneg';

  @override
  String get french => 'Ffrangeg';

  @override
  String get german => 'Almaeneg';

  @override
  String get italian => 'Eidaleg';

  @override
  String get portuguese => 'Portiwgaleg';

  @override
  String get japanese => 'Japaneaidd';

  @override
  String get korean => 'Corëeg';

  @override
  String get chinese => 'Tsieineaidd';

  @override
  String get russian => 'Rwsiaidd';

  @override
  String get arabic => 'Arabeg';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'Iseldireg';

  @override
  String get swedish => 'Swedeg';

  @override
  String get norwegian => 'Norwyaidd';

  @override
  String get danish => 'Daneg';

  @override
  String get finnish => 'Ffinneg';

  @override
  String get polish => 'Pwyleg';

  @override
  String get ac3Passthrough => 'Llwybr trwodd AC3';

  @override
  String get dtsPassthrough => 'Llwybr DTS';

  @override
  String get trueHdSupport => 'Cefnogaeth TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Sain Bitstream DTS i AVR yn unig; angen cefnogaeth derbynnydd a thrac ffynhonnell DTS';

  @override
  String get settingsAudioFallbackCodec => 'Codec Sain Wrth Gefn';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Dewiswch y fformat targed ar gyfer trawsgodio sain aml-sianel pan na ellir chwarae\'r ffrwd ffynhonnell yn uniongyrchol na\'i throsglwyddo.';

  @override
  String get transcodeAudioCodecs => 'Codecau Sain i\'w Trawsgodio';

  @override
  String get transcodeAudioCodecsDescription =>
      'Mae\'r gweinydd yn trosi sain yn y fformatau hyn yn lle ei hanfon fel y mae.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Canfod yn Awtomatig\n(Argymhellir)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Rhagosodedig)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Stereo yn Unig)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Effeithlon)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Di-golled)';

  @override
  String get settingsMaxAudioChannels => 'Uchafswm Sianeli Sain';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Ffurfweddwch uchafswm sianeli eich gosodiad sain. Bydd ffrydiau aml-sianel sy\'n uwch na\'r terfyn hwn yn cael eu cymysgu i lawr neu eu trawsgodio.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Canfod yn Awtomatig\n(Rhagosodiad Caledwedd)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Amgylchynol';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Cwadroffonig';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Amgylchynol';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Amgylchynol';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Amgylchynol';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Amgylchynol';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (Uwch)';

  @override
  String get settingsAudioCodecPassthrough => 'Trosglwyddo Codec';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Galluogi dim ond fformatau y mae eich sinc AVR neu HDMI yn eu cefnogi.';

  @override
  String get settingsAudioEac3Passthrough => 'Llwybr EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Llwybr Craidd DTS';

  @override
  String get settingsAudioDtsHdPassthrough => 'Llwybr drwodd MA DTS-HD';

  @override
  String get settingsAudioPassthroughMode => 'Trosglwyddo';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Sut mae sain amgylchynol wedi\'i chywasgu yn cyrraedd eich teledu neu dderbynnydd.';

  @override
  String get settingsAudioDelayDecoded => 'Oediad Sain (Wedi\'i Dadgodio)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Yn cael ei gymhwyso i bob fideo pan fydd y ddyfais hon yn dadgodio\'r sain. Mae gwerth negyddol yn chwarae\'r sain yn gynharach.';

  @override
  String get settingsAudioDelayPassthrough =>
      'Oediad Sain (Trosglwyddo Uniongyrchol)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Yn cael ei gymhwyso i bob fideo pan gaiff y sain ei throsglwyddo\'n uniongyrchol i\'ch teledu neu dderbynnydd. Mae gwerth negyddol yn chwarae\'r sain yn gynharach.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Wedi\'i analluogi (dadgodio bob amser ar y ddyfais hon)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Awtomatig (cyfateb â\'r gefnogaeth a ganfuwyd ar y ddyfais)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Â llaw (dewiswch fformatau isod)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Mae eich dyfais Apple yn penderfynu ar ei phen ei hun pa sain sy\'n cyrraedd eich derbynnydd heb ei newid. Mae DTS a TrueHD bob amser yn cael eu dadgodio ar y ddyfais yn gyntaf.';

  @override
  String get settingsAudioPassthroughOutput =>
      'Allbwn Trosglwyddo Uniongyrchol';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Beth sy\'n pacio ffrydiau didau ar gyfer y cysylltiad HDMI. Rhowch gynnig ar baciwr yr ap os yw trosglwyddo uniongyrchol yn dawel neu â namau ar y ddyfais hon.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Awtomatig, paciwr y system (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Paciwr yr ap (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Ap (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Paciwr yr ap ar gyfer TrueHD yn unig';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Ap (TrueHD yn unig)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Yn gweithio gyda\'r rhan fwyaf o setiau teledu a derbynyddion. Dechreuwch yma.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Rhowch gynnig ar hwn os yw trosglwyddo uniongyrchol yn dawel neu â namau gydag Awtomatig.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Rhowch gynnig ar hwn os yw TrueHD yn chwarae heb Atmos ar Awtomatig, ond nad yw fformatau eraill yn cychwyn gyda phaciwr yr ap.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Dadgodio Trosglwyddo Uniongyrchol Tawel';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Os nad yw\'r allbwn yn gallu chwarae trac trosglwyddo uniongyrchol a\'i fod yn aros yn dawel, dadgodiwch ef ar y ddyfais hon yn lle hynny.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Cymysgu\'r holl sain sydd wedi\'i datgodio i lawr i ddwy sianel.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Trosglwyddo llif didau E-AC-3, gan gynnwys Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Trosglwyddo llif didau DTS-HD, gan gynnwys DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Trosglwyddo llif didau TrueHD, gan gynnwys Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'Trosglwyddo TrueHD';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Galluoedd Sain Wedi\'u Canfod';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Dim ciplun gallu runtime ar gael eto.';

  @override
  String get settingsAudioRouteLabel => 'Llwybr';

  @override
  String get settingsAudioDecodeLabel => 'Dadgodio';

  @override
  String get settingsAudioPassthroughLabel => 'Trosglwyddo';

  @override
  String get settingsAudioHdRoute => 'Llwybr sain HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Llefarydd';

  @override
  String get settingsAudioRouteHeadphones => 'Clustffonau';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'Modd Nos';

  @override
  String get compressDynamicRange => 'Cywasgu ystod ddeinamig';

  @override
  String get advancedMpv => 'mpv uwch';

  @override
  String get enableCustomMpvConf => 'Galluogi Custom mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Defnyddiwch mpv.conf a bennir gan y defnyddiwr cyn dechrau chwarae';

  @override
  String get unsafeAdvancedMpvOptions => 'Opsiynau mpv Uwch Anniogel';

  @override
  String get unsafeMpvOptionsDescription =>
      'Caniatáu set ehangach o opsiynau mpv. Gall dorri ymddygiad chwarae yn ôl.';

  @override
  String get hardwareDecoding => 'Datgodio caledwedd';

  @override
  String get hardwareDecodingSubtitle =>
      'Gall wella perfformiad ond gall achosi problemau chwarae ar rai dyfeisiau.';

  @override
  String get nextUpAndQueuing => 'Nesaf Up & Ciwio';

  @override
  String get nextUpDisplay => 'Arddangosfa Nesaf Up';

  @override
  String get extended => 'Estynedig';

  @override
  String get minimal => 'Lleiaf';

  @override
  String get nextUpTimeout => 'Goramser Nesaf Up';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Ciwio Cyfryngau';

  @override
  String get autoQueueNextEpisodes => 'Awto-ciwio penodau nesaf';

  @override
  String get stillWatchingPrompt => 'Dal i Gwylio\'n Brydlon';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Ar ôl episodau $episodes / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Ail-ddechrau a Sgipio';

  @override
  String get resumeRewind => 'Ail-ddechrau Ailddirwyn';

  @override
  String get unpauseRewind => 'Unpause Ailddirwyn';

  @override
  String get fiveSeconds => '5 eiliad';

  @override
  String get tenSeconds => '10 eiliad';

  @override
  String get fifteenSeconds => '15 eiliad';

  @override
  String get thirtySeconds => '30 eiliad';

  @override
  String get skipBackLength => 'Nôl Hyd';

  @override
  String get skipForwardLength => 'Hepgor Hyd Ymlaen';

  @override
  String get customMpvConfPath => 'Llwybr mpv.conf Custom';

  @override
  String get notSetMpvConf =>
      'Heb ei osod. Bydd Moonfin yn ceisio mpv.conf rhagosodedig mewn ffolderi app/data.';

  @override
  String get selectMpvConf => 'Dewiswch mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Mae gosodiadau arddull (maint, lliw, gwrthbwyso) yn berthnasol i is-deitlau testun (SRT, VTT, TTML). Mae is-deitlau ASS/SSA yn defnyddio eu steilio wedi\'i fewnosod eu hunain oni bai bod \"ASS/SSA Direct Play\" wedi\'i ddiffodd. Ni ellir ail-steilio is-deitlau didfap (PGS, DVB, VobSub).';

  @override
  String get defaultSubtitleLanguage => 'Iaith Isdeitl Diofyn';

  @override
  String get subtitleDownloadLanguages => 'Ieithoedd Lawrlwytho Isdeitlau';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Ieithoedd i\'w chwilio wrth lawrlwytho isdeitlau, hyd at 5. Mae Awtomatig yn chwilio am un iaith a ddewisir o\'ch iaith isdeitlau ragosodedig neu o\'r fideo.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Iaith Isdeitlau Eilaidd a Ffafrir';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Dangos ail drac isdeitlau ar yr un pryd. Yna mae\'r ddewislen isdeitlau yn gofyn am y prif drac neu\'r trac eilaidd yn gyntaf';

  @override
  String get defaultToNoSubtitles => 'Rhagosodedig i Dim Is-deitlau';

  @override
  String get turnOffSubtitlesByDefault => 'Diffoddwch isdeitlau yn ddiofyn';

  @override
  String get subtitleSize => 'Maint Isdeitl';

  @override
  String get primarySubtitleSlot => 'Prif Drac';

  @override
  String get secondarySubtitleSlot => 'Trac Eilaidd';

  @override
  String get secondarySubtitleTrack => 'Isdeitlau Eilaidd';

  @override
  String get secondaryDelayAdjustment => 'Addasiad Oedi Eilaidd';

  @override
  String decreaseValue(String setting) {
    return 'Lleihau $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Cynyddu $setting';
  }

  @override
  String get textFillColor => 'Lliw Llenwch Testun';

  @override
  String get backgroundColor => 'Lliw Cefndir';

  @override
  String get textStrokeColor => 'Lliw Strôc Testun';

  @override
  String get subtitleCustomization => 'Addasu Is-deitl';

  @override
  String get subtitleCustomizationDescription => 'Addasu ymddangosiad is-deitl';

  @override
  String get subtitleMode => 'Modd Isdeitlau';

  @override
  String get subtitleModeFlagged => 'Wedi\'u Fflagio';

  @override
  String get subtitleModeAlways => 'Bob amser';

  @override
  String get subtitleModeForeign => 'Tramor';

  @override
  String get subtitleModeForced => 'Gorfodol';

  @override
  String get subtitleModeFlaggedDescription =>
      'Yn chwarae traciau sydd wedi\'u fflagio\'n fewnol ym metadata\'r ffeil gyfrwng fel \"default\" neu \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Yn llwytho ac yn dangos isdeitlau\'n awtomatig bob tro y bydd fideo\'n dechrau.';

  @override
  String get subtitleModeForeignDescription =>
      'Yn troi isdeitlau ymlaen yn awtomatig os yw\'r trac sain rhagosodedig mewn iaith dramor.';

  @override
  String get subtitleModeForcedDescription =>
      'Yn llwytho isdeitlau sydd wedi\'u tagio\'n benodol â\'r fflag metadata \"forced\" yn unig.';

  @override
  String get subtitleModeNoneDescription =>
      'Yn analluogi llwytho isdeitlau\'n awtomatig yn llwyr.';

  @override
  String get fallbackSubtitleLanguage => 'Iaith Isdeitlau Wrth Gefn';

  @override
  String get subtitleStream => 'Ffrwd Isdeitlau';

  @override
  String get subtitlePreviewText =>
      'Mae\'r llwynog brown cyflym yn neidio dros y ci diog';

  @override
  String get verticalOffset => 'Gwrthbwyso Fertigol';

  @override
  String get pgsDirectPlay => 'Chwarae Uniongyrchol PGS';

  @override
  String get directPlayPgsSubtitles => 'Isdeitlau PGS chwarae uniongyrchol';

  @override
  String get assSsaDirectPlay => 'Chwarae Uniongyrchol ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Chwarae uniongyrchol Isdeitlau ASS/SSA';

  @override
  String get white => 'Gwyn';

  @override
  String get black => 'Du';

  @override
  String get yellow => 'Melyn';

  @override
  String get green => 'Gwyrdd';

  @override
  String get cyan => 'Gwyrddlas';

  @override
  String get red => 'Coch';

  @override
  String get transparent => 'Tryloyw';

  @override
  String get semiTransparentBlack => 'Du lled-dryloyw';

  @override
  String get semiTransparentWhite => 'Gwyn Lled-dryloyw';

  @override
  String get lightGray => 'Llwyd Golau';

  @override
  String get darkGray => 'Llwyd Tywyll';

  @override
  String get blue => 'Glas';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Byd-eang';

  @override
  String get desktop => 'Penbwrdd';

  @override
  String get mobile => 'Symudol';

  @override
  String get tv => 'teledu';

  @override
  String loadedProfileSettings(String profile) {
    return 'Wedi llwytho gosodiadau proffil $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Wedi methu llwytho gosodiadau proffil $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Wedi cysoni gosodiadau lleol i broffil $profile.';
  }

  @override
  String get syncing => 'Wrthi\'n cysoni…';

  @override
  String resetProfileTitle(String profile) {
    return 'Ailosod $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Mae hyn yn dileu\'r proffil $profile o\'r gweinydd ac yn ailosod pob gosodiad wedi\'i gysoni ar y ddyfais hon i\'w ragosodiad.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Mae hyn yn dileu pob proffil a gadwyd o\'r gweinydd ac yn ailosod pob gosodiad wedi\'i gysoni ar y ddyfais hon i\'w ragosodiad.';

  @override
  String profileReset(String profile) {
    return 'Ailosodwyd y proffil $profile i\'r rhagosodiadau.';
  }

  @override
  String get resetRatingsTitle => 'Ailosod graddfeydd?';

  @override
  String get resetRatingsDescription =>
      'Mae hyn yn ailosod pob gosodiad graddfeydd i\'w ragosodiad, gan gynnwys pa ffynonellau a ddangosir a\'r drefn y maent yn ymddangos ynddi.';

  @override
  String get ratingsReset => 'Ailosodwyd y graddfeydd i\'r rhagosodiadau.';

  @override
  String failedToResetProfile(String profile) {
    return 'Methwyd ag ailosod y proffil $profile.';
  }

  @override
  String get profileSyncHidden => 'Proffil Cysoni Cudd';

  @override
  String get enablePluginSyncDescription =>
      'Galluogi Cysoni Ategion Gweinydd mewn gosodiadau Ategyn i ddangos rheolyddion proffil yma.';

  @override
  String get quality => 'Ansawdd';

  @override
  String get defaultDownloadQuality => 'Ansawdd Llwytho i Lawr Rhagosodedig';

  @override
  String get network => 'Rhwydwaith';

  @override
  String get wifiOnlyDownloads => 'Dadlwythiadau WiFi yn Unig';

  @override
  String get tvOfflineDownloads => 'Galluogi Lawrlwythiadau All-lein';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Dangos gweithredoedd lawrlwytho ar dudalennau eitemau';

  @override
  String get reportDownloadsActivity => 'Dangos lawrlwythiadau ar y gweinydd';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Gadael i weinyddwr y gweinydd weld eich lawrlwythiadau wedi\'u trawsgodio yn y dangosfwrdd';

  @override
  String get onlyDownloadOnWifi =>
      'Dim ond pan fyddwch wedi cysylltu â WiFi y gallwch chi lawrlwytho';

  @override
  String get storage => 'Storio';

  @override
  String get storageUsed => 'Storio a Ddefnyddir';

  @override
  String get manage => 'Rheoli';

  @override
  String get calculating => 'Wrthi\'n cyfrifo…';

  @override
  String get downloadLocation => 'Lleoliad Lawrlwytho';

  @override
  String get defaultLabel => 'Diofyn';

  @override
  String get sdCard => 'Cerdyn SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Mae Android yn gadael i Moonfin ysgrifennu i\'r ffolderi sy\'n perthyn iddo yn unig, ac nid oes gan y ddyfais hon storfa symudol. Trowch Cadw i\'r ffolder Lawrlwythiadau ymlaen uchod i gadw lawrlwythiadau mewn lle y gall apiau eraill ei gyrraedd.';

  @override
  String get saveToDownloadsFolder => 'Cadw i ffolder Lawrlwythiadau';

  @override
  String get downloadsVisibleToOtherApps =>
      'Lawrlwythiadau / Moonfin - yn weladwy i apiau eraill';

  @override
  String get dangerZone => 'Parth Perygl';

  @override
  String get clearAllDownloads => 'Clirio Pob Lawrlwythiad';

  @override
  String get original => 'Gwreiddiol';

  @override
  String get changeDownloadLocation => 'Newid Lleoliad Lawrlwytho';

  @override
  String get changeDownloadLocationDescription =>
      'Bydd lawrlwythiadau newydd yn cael eu cadw i\'r ffolder a ddewiswyd. Bydd lawrlwythiadau presennol yn aros yn eu lleoliad presennol a gellir eu rheoli o osodiadau Storio.';

  @override
  String get confirm => 'Cadarnhau';

  @override
  String get cannotWriteToFolder =>
      'Methu ysgrifennu i\'r ffolder a ddewiswyd. Dewiswch leoliad gwahanol neu rhowch ganiatâd storio.';

  @override
  String get saveToDownloadsFolderQuestion => 'Cadw i ffolder Lawrlwythiadau?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Bydd cyfryngau wedi\'u lawrlwytho yn cael eu cadw i Lawrlwythiadau / Moonfin ar eich dyfais. Bydd y ffeiliau hyn yn weladwy i apiau eraill fel eich oriel neu chwaraewr cerddoriaeth.\n\nBydd lawrlwythiadau presennol yn aros yn eu lleoliad presennol.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Trawsgodio: Amser ar Ôl Ddim ar Gael';

  @override
  String get enable => 'Galluogi';

  @override
  String get clearAllDownloadsWarning =>
      'Bydd hyn yn dileu\'r holl gyfryngau sydd wedi\'u llwytho i lawr ac ni ellir eu dadwneud.';

  @override
  String get clearAll => 'Clirio Pawb';

  @override
  String get navigationStyle => 'Arddull Llywio';

  @override
  String get topBar => 'Bar Uchaf';

  @override
  String get leftSidebar => 'Bar Ochr Chwith';

  @override
  String get showShuffleButton => 'Dangos y Botwm Shuffle';

  @override
  String get showGenresButton => 'Botwm Dangos Genres';

  @override
  String get showFavoritesButton => 'Dangos y Botwm Ffefrynnau';

  @override
  String get showLiveTvButton => 'Dangos Botwm Teledu Byw';

  @override
  String get showDownloadsButton => 'Dangos Botwm Lawrlwythiadau';

  @override
  String get showLibrariesInButton => 'Dangos Llyfrgelloedd yn y Bar Offer';

  @override
  String get showLibrariesIndividually => 'Dangos Llyfrgelloedd yn Unigol';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Dangos pob llyfrgell fel ei botwm ei hun yn y bar llywio yn hytrach nag yn y ddewislen Llyfrgelloedd';

  @override
  String get navbarAlwaysExpanded => 'Dangos Labeli\'r Bar Llywio Bob Amser';

  @override
  String get showSeerrButton => 'Dangos Botwm Seerr';

  @override
  String get navbarOpacity => 'Anhryloywder Navbar';

  @override
  String get navbarColor => 'Lliw Navbar';

  @override
  String get mediaBarOverlayColor => 'Lliw Troshaen';

  @override
  String get mediaBarOverlayOpacity => 'Anhryloywder Troshaen';

  @override
  String get gray => 'Llwyd';

  @override
  String get darkBlue => 'Glas Tywyll';

  @override
  String get purple => 'Porffor';

  @override
  String get teal => 'Corhwyaid';

  @override
  String get navy => 'Llynges';

  @override
  String get charcoal => 'Golosg';

  @override
  String get brown => 'Brown';

  @override
  String get darkRed => 'Coch Tywyll';

  @override
  String get darkGreen => 'Gwyrdd Tywyll';

  @override
  String get slate => 'Llechen';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Arddangosfa Llyfrgell';

  @override
  String get posterLabel => 'Poster';

  @override
  String get thumbnailLabel => 'Mân-lun';

  @override
  String get bannerLabel => 'Baner';

  @override
  String get overridePerLibrarySettings =>
      'Diystyru Gosodiadau Fesul Llyfrgell';

  @override
  String get applyImageTypeToAllLibraries =>
      'Cymhwyso math o ddelwedd i bob llyfrgell';

  @override
  String get multiServerLibraries => 'Llyfrgelloedd Aml-Gweinydd';

  @override
  String get showLibrariesFromAllServers =>
      'Dangos llyfrgelloedd o bob gweinydd cysylltiedig';

  @override
  String get mergeLibrariesByType =>
      'Cyfuno Llyfrgelloedd Ffilmiau a Rhaglenni Teledu';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Gyda llyfrgelloedd aml-weinydd ymlaen, dangosir un llyfrgell Ffilmiau ac un llyfrgell Rhaglenni Teledu ar gyfer pob gweinydd. Rhestrir teitl sydd ar sawl gweinydd unwaith.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ar $count gweinydd',
      many: 'Ar $count gweinydd',
      few: 'Ar $count gweinydd',
      two: 'Ar $count weinydd',
      one: 'Ar $count gweinydd',
      zero: 'Ar $count o weinyddion',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Heb ei newid ar $servers';
  }

  @override
  String get recentlyAddedAndReleased =>
      'Wedi\'u Hychwanegu a\'u Rhyddhau\'n Ddiweddar';

  @override
  String get hideWatchedInRecentRows => 'Cuddio Eitemau Wedi Gwylio';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Cuddio cynnwys wedi\'i wylio o\'r rhesi Ychwanegwyd yn Ddiweddar a Rhyddhawyd yn Ddiweddar ar yr Hafan.';

  @override
  String get mergeRecentRowsByType => 'Cyfuno Rhesi Diweddar yn ôl Math';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Cyfuno llyfrgelloedd gwahanol o\'r un math ar gyfer y rhesi Ychwanegwyd yn Ddiweddar a Rhyddhawyd yn Ddiweddar ar yr Hafan.';

  @override
  String get libraryView => 'Golwg Llyfrgell';

  @override
  String get libraryStyle => 'Arddull Llyfrgell Fideo';

  @override
  String get libraryStyleDescription =>
      'Clasurol yw\'r pennawd gwreiddiol gyda botymau eicon. Mae Modern yn rhoi chwilio a botymau trefnu, grwpio a hidlo â label mewn un bar. Mae Dociedig yn symud y rheolaethau a\'r llythrennau i banel ochr.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Clasurol yw\'r pennawd gwreiddiol gyda botymau eicon. Mae Modern yn ychwanegu tagiau trefnu, grwpio a hidlo â label o dan y bar chwilio. Mae Dociedig yn cadw\'r rheolaethau mewn bar ar waelod y sgrin.';

  @override
  String get libraryStyleClassic => 'Clasurol';

  @override
  String get libraryStyleModern => 'Modern';

  @override
  String get libraryStyleDocked => 'Wedi\'i ddocio';

  @override
  String get bookLibraryStyle => 'Arddull y Llyfrgell Lyfrau';

  @override
  String get bookLibraryStyleDescription =>
      'Clasurol yw\'r silffoedd gwreiddiol o dan deitl dan sylw. Mae Ystafell Ddarllen yn arwain gyda\'r hyn rydych yn ei ddarllen ar gardiau mawr. Mae Siop Lyfrau yn pori\'r llyfrgell gyfan mewn grid.';

  @override
  String get bookLibraryStyleClassic => 'Clasurol';

  @override
  String get bookLibraryStyleReadingRoom => 'Ystafell Ddarllen';

  @override
  String get bookLibraryStyleBookstore => 'Siop Lyfrau';

  @override
  String get musicLibraryStyle => 'Arddull Llyfrgell Gerddoriaeth';

  @override
  String get musicLibraryStyleDescription =>
      'Clasurol yw\'r rhesi gwreiddiol o dan gerdyn Neidio yn Ôl. Mae Mynediad Cyflym yn dechrau gyda grid o\'ch albymau a\'ch rhestrau chwarae diweddar. Mae Trochol yn arwain gyda\'r albwm rydych yn gwrando arno.';

  @override
  String get musicLibraryStyleClassic => 'Clasurol';

  @override
  String get musicLibraryStyleQuickAccess => 'Mynediad Cyflym';

  @override
  String get musicLibraryStyleImmersive => 'Trochol';

  @override
  String get jumpBackIn => 'Ailddechrau Gwrando';

  @override
  String get yourPlaylists => 'Eich Rhestrau Chwarae';

  @override
  String get fromThisAlbum => 'O\'r Albwm Hwn';

  @override
  String get searchMusic => 'Chwilio Cerddoriaeth';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cyfres',
      many: '$count chyfres',
      few: '$count cyfres',
      two: '$count gyfres',
      one: '$count gyfres',
      zero: '$count o gyfresi',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count ar y gweill';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pori\'r $count teitl i gyd',
      many: 'Pori\'r $count theitl i gyd',
      few: 'Pori\'r $count theitl i gyd',
      two: 'Pori\'r $count deitl i gyd',
      one: 'Pori $count teitl',
      zero: 'Pori $count o deitlau',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Chwilio llyfrau';

  @override
  String get libraryShowLabel => 'Dangos';

  @override
  String get libraryAToZ => 'A i Z';

  @override
  String get libraryJumpToLetter => 'Neidio i lythyren';

  @override
  String get groupItemsIntoCollections => 'Grwpio Eitemau\'n Gasgliadau';

  @override
  String get hideCollectionAssociatedItems =>
      'Cuddio eitemau llyfrgell sy\'n perthyn i gasgliad wrth bori drwy lyfrgelloedd';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Hysbysiad Grwpio Llyfrgell';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'I ddefnyddio\'r gosodiad hwn, gwnewch yn siŵr bod gosodiadau Llyfrgell \"Grwpio ffilmiau\'n gasgliadau\" a/neu \"Grwpio sioeau\'n gasgliadau\" wedi\'u galluogi o dan osodiadau Dangos eich llyfrgell ar eich gweinydd Jellyfin neu Emby.';

  @override
  String get libraryVisibility => 'Gwelededd Llyfrgell';

  @override
  String get libraryVisibilityDescription =>
      'Toglo gwelededd tudalen gartref fesul llyfrgell. Ailgychwyn Moonfin i newidiadau ddod i rym.';

  @override
  String get showInNavigation => 'Dangos yn llywio';

  @override
  String get showInLatestMedia => 'Dangoswch yn y cyfryngau diweddaraf';

  @override
  String get libraryOrder => 'Trefn y Llyfrgelloedd';

  @override
  String get libraryOrderSubtitle => 'Dewiswch drefn eich llyfrgelloedd';

  @override
  String get libraryOrderDescription =>
      'Mae eich llyfrgelloedd yn ymddangos yn y drefn hon ar Fy Nghyfryngau, y rhesi a ychwanegwyd yn ddiweddar a\'r bar llywio. Mae\'r drefn yn cael ei chadw i\'ch cyfrif gweinydd, felly mae apiau eraill rydych yn mewngofnodi iddynt yn ei defnyddio hefyd.';

  @override
  String get libraryOrderTvHint =>
      'Pwyswch chwith neu dde i symud y llyfrgell sydd wedi\'i hamlygu.';

  @override
  String get libraryOrderSaveFailed => 'Ni ellid cadw trefn y llyfrgelloedd';

  @override
  String get sourceLibraries => 'Llyfrgelloedd Ffynhonnell';

  @override
  String get sourceCollections => 'Casgliadau Ffynonellau';

  @override
  String get excludedGenres => 'Genres Eithriedig';

  @override
  String get selectAll => 'Dewiswch Pawb';

  @override
  String itemsSelected(int count) {
    return '$count wedi\'i ddewis';
  }

  @override
  String get mediaBar => 'Bar Cyfryngau';

  @override
  String get mediaSources => 'Ffynonellau Cyfryngau';

  @override
  String get behavior => 'Ymddygiad';

  @override
  String get seconds => 'eiliadau';

  @override
  String get mediaBarMode => 'Arddull Bar Cyfryngau';

  @override
  String get mediaBarModeDescription =>
      'Dewiswch rhwng gwahanol arddulliau bar cyfryngau, neu diffoddwch y bar cyfryngau';

  @override
  String get peekHomeRows => 'Cipolwg ar Resi\'r Hafan';

  @override
  String get peekHomeRowsDescription =>
      'Dangos hanner uchaf y rhes gyntaf ar hyd gwaelod y bar cyfryngau';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'I ffwrdd';

  @override
  String get mediaBarModeBookshelf => 'Silff Lyfrau';

  @override
  String get mediaBarModeGallery => 'Oriel';

  @override
  String get mediaBarModeBanner => 'Baner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Galluogi Media Bar';

  @override
  String get showFeaturedContentSlideshow =>
      'Dangos sioe sleidiau cynnwys dan sylw ar y cartref';

  @override
  String get contentType => 'Math o Gynnwys';

  @override
  String get mediaBarSourceType => 'Ffynhonnell';

  @override
  String get mediaBarSourceRandom => 'Ar Hap';

  @override
  String get mediaBarSortOrder => 'Trefn Sortio';

  @override
  String get mediaBarSortOrderDescription =>
      'Y drefn y dangosir sleidiau\'r bar cyfryngau a ddewiswyd';

  @override
  String get mediaBarSortDefault => 'Rhagosodiad y Ffynhonnell';

  @override
  String get mediaBarSortRandom => 'Ar Hap';

  @override
  String get mediaBarSortDateAddedNewest =>
      'Dyddiad Ychwanegu (Diweddaraf yn Gyntaf)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Dyddiad Ychwanegu (Hynaf yn Gyntaf)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Dyddiad Rhyddhau (Newyddaf yn Gyntaf)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Dyddiad Rhyddhau (Hynaf yn Gyntaf)';

  @override
  String get mediaBarNewReleaseBanner => 'Baner Ryddhad Newydd';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Pa mor hir ar ôl darlledu pennod y mae\'n dal i gyfrif fel un newydd.';

  @override
  String get mediaBarNewSeries => 'Cyfres Newydd';

  @override
  String get mediaBarNewSeason => 'Tymor Newydd';

  @override
  String get mediaBarNewEpisode => 'Pennod Newydd';

  @override
  String get mediaBarNewEpisodes => 'Penodau Newydd';

  @override
  String get mediaBarNewMovie => 'Ffilm Newydd';

  @override
  String get mediaBarNewReleasesSection => 'Newydd eu Rhyddhau';

  @override
  String get mediaBarSourceNewReleasesAll => 'Newydd eu Rhyddhau';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Nodi cyfresi, tymhorau, penodau a ffilmiau newydd.';

  @override
  String get mediaBarNewReleaseKinds => 'Labeli';

  @override
  String get mediaBarNewEpisodeDays => 'Cyfnod Pennod Newydd';

  @override
  String get mediaBarNewMovieDays => 'Cyfnod Ffilm Newydd';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Pa mor hir y mae ffilm yn aros yn newydd ar ôl iddi gael ei rhyddhau. Mae ffilmiau sinema yn aml yn cyrraedd gweinyddion beth amser ar ôl eu rhyddhau, felly rhowch gyfnod hirach nag ar gyfer penodau.';

  @override
  String get mediaBarNewMovieDetail => 'Dangos Arwyddair';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'O dan Ffilm Newydd, dangosir arwyddair y ffilm. Os nad oes un, mae\'r label yn aros ar ei ben ei hun.';

  @override
  String get mediaBarFollowedFirst => 'Cyfresi a Ddilynir yn Gyntaf';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Daw cyfresi rydych wedi\'u dechrau neu eu marcio fel ffefryn yn gyntaf.';

  @override
  String get moviesAndTvShows => 'Ffilmiau a Sioeau Teledu';

  @override
  String get moviesOnly => 'Ffilmiau yn Unig';

  @override
  String get tvShowsOnly => 'Sioeau Teledu yn Unig';

  @override
  String get itemCount => 'Cyfrif Eitem';

  @override
  String get noneSelected => 'Dim wedi\'i ddewis';

  @override
  String get noneExcluded => 'Dim wedi\'u heithrio';

  @override
  String get autoAdvance => 'Auto Ymlaen';

  @override
  String get autoAdvanceSlides => 'Symud ymlaen yn awtomatig i\'r sleid nesaf';

  @override
  String get autoAdvanceInterval => 'Cyfwng Ymlaen Llaw';

  @override
  String get trailerPreview => 'Rhagolwg Trelar';

  @override
  String get autoPlayTrailers =>
      'Trelars chwarae\'n awtomatig yn y bar cyfryngau ar ôl 3 eiliad';

  @override
  String get trailerAudio => 'Sain Rhaghysbysebion';

  @override
  String get enableTrailerAudio =>
      'Galluogi sain ar gyfer rhaghysbysebion yn y bar cyfryngau';

  @override
  String get trailerVolume => 'Cyfaint Trelars';

  @override
  String get trailerVolumeDescription =>
      'Pa mor uchel y mae trelars y bar cyfryngau yn chwarae';

  @override
  String get trailerCaptions => 'Capsiynau Trelar';

  @override
  String get trailerCaptionsDescription =>
      'Dangos isdeitlau ar drelars YouTube';

  @override
  String get episodePreview => 'Rhagolwg o Bennod';

  @override
  String get mediaPreview => 'Rhagolwg Cyfryngau';

  @override
  String get episodePreviewDescription =>
      'Chwaraewch ragolwg mewn-lein 30 eiliad ar gardiau â ffocws, hofran neu bwysau hir';

  @override
  String get mediaPreviewDescription =>
      'Chwaraewch ragolwg mewn-lein 30 eiliad ar gardiau â ffocws, hofran neu bwysau hir';

  @override
  String get previewAudio => 'Rhagolwg Sain';

  @override
  String get enablePreviewAudio =>
      'Galluogi sain ar gyfer rhagolygiadau rhaghysbysebion a rhaghysbysebion';

  @override
  String get previewVolume => 'Uchder Sain Rhagolwg';

  @override
  String get previewVolumeDescription =>
      'Pa mor uchel y mae rhagolygon cyfryngau ar gardiau yn chwarae';

  @override
  String get latestMedia => 'Cyfryngau Diweddaraf';

  @override
  String get recentlyReleased => 'Rhyddhawyd yn Ddiweddar';

  @override
  String get recentlyReleasedSeriesType =>
      'Trefn Cyfresi a Ryddhawyd yn Ddiweddar';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Trefnu rhesi\'r Hafan ar gyfer Cyfresi a Ryddhawyd yn Ddiweddar yn ôl dyddiad darlledu\'r gyfres, y tymor diweddaraf, neu\'r bennod ddiweddaraf';

  @override
  String get myMedia => 'Fy Cyfryngau';

  @override
  String get myMediaSmall => 'Fy Nghyfryngau (Bach)';

  @override
  String get continueWatching => 'Parhewch i Wylio';

  @override
  String get resumeAudio => 'Ail-ddechrau Sain';

  @override
  String get resumeBooks => 'Ail-ddechrau Llyfrau';

  @override
  String get activeRecordings => 'Recordiadau Gweithredol';

  @override
  String get playlists => 'Rhestrau chwarae';

  @override
  String get liveTV => 'Teledu byw';

  @override
  String get favoriteChannels => 'Hoff Sianeli';

  @override
  String get resetToDefaults => 'Ailosod i ragosodiadau';

  @override
  String get homeRowPosterSize => 'Maint Poster Rhes Gartref';

  @override
  String get configureImageTypeForEachRow =>
      'Ffurfweddu math o ddelwedd ar gyfer pob rhes gartref sydd wedi\'i galluogi';

  @override
  String get mergeContinueWatchingAndNextUp => 'Uno Parhau i Gwylio a Nesaf Up';

  @override
  String get combineBothRows => 'Cyfunwch y ddwy res yn un adran gartref';

  @override
  String get continueWatchingDefaultAction => 'Gweithred Ragosodedig';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Beth sy\'n digwydd wrth ddewis eitem Parhau i Wylio neu Nesaf';

  @override
  String get goToDetailsScreen => 'Mynd i\'r Manylion';

  @override
  String get playImmediately => 'Chwarae ar unwaith';

  @override
  String get nextUpMaxDays => 'Uchafswm diwrnodau yn Nesaf';

  @override
  String get nextUpMaxDaysDescription =>
      'Pa mor hir mae cyfres yn aros yn Nesaf ar ôl i chi ei gwylio ddiwethaf';

  @override
  String daysValue(int days) {
    return '$days diwrnod';
  }

  @override
  String get fullScreenRows => 'Rhesi Cartref Estynedig';

  @override
  String get fullScreenRowsDescription =>
      'Cyfyngu rhesi cartref i 1 rhes fesul sgrin';

  @override
  String get homeRowsPadding => 'Padio Rhesi';

  @override
  String get homeRowsPaddingDescription =>
      'Addasu\'r gofod rhwng rhesi\'r Hafan';

  @override
  String get homeRowsPaddingClassic => 'Padio Rhesi Clasurol';

  @override
  String get homeRowsPaddingModern => 'Padio Rhesi Modern';

  @override
  String get homeRowsGenresAndStudios => 'Genres a Stiwdios';

  @override
  String get homeRowsExternalLists => 'Rhestrau Allanol';

  @override
  String get homeRowsStreamingServices => 'Gwasanaethau Ffrydio';

  @override
  String get perRowSettings => 'Gosodiadau Fesul Rhes';

  @override
  String get autoLogin => 'Mewngofnodi Awtomatig';

  @override
  String get lastUser => 'Defnyddiwr Diwethaf';

  @override
  String get currentUser => 'Defnyddiwr Cyfredol';

  @override
  String get alwaysAuthenticate => 'Dilysu bob amser';

  @override
  String get requirePasswordWithToken =>
      'Angen cyfrinair hyd yn oed gyda tocyn storio';

  @override
  String get confirmExit => 'Cadarnhau Ymadael';

  @override
  String get showConfirmationBeforeExiting => 'Dangos cadarnhad cyn gadael';

  @override
  String get blockContentWithRatings =>
      'Rhwystro cynnwys gyda\'r graddfeydd canlynol:';

  @override
  String get noContentRatingsFound =>
      'Ni chanfuwyd graddfeydd cynnwys ar y gweinydd hwn eto.';

  @override
  String get couldNotLoadServerRatings =>
      'Methu llwytho graddfeydd gweinydd. Yn dangos graddfeydd sydd wedi\'u cadw yn unig.';

  @override
  String get couldNotRefreshRatings =>
      'Methu ag adnewyddu graddfeydd o\'r gweinydd. Yn dangos graddfeydd sydd wedi\'u cadw.';

  @override
  String get enablePinCode => 'Galluogi Cod PIN';

  @override
  String get pinSynced => 'PIN wedi\'i gysoni';

  @override
  String get pinResetFailed =>
      'Ni ellid clirio\'r PIN ar y gweinydd. Os yw wedi\'i osod o hyd, gofynnwch i weinyddwr y gweinydd ei dynnu.';

  @override
  String get requirePinToAccess => 'Mae angen PIN i gael mynediad i\'ch cyfrif';

  @override
  String get changePin => 'Newid PIN';

  @override
  String get setNewPinCode => 'Gosod cod PIN newydd';

  @override
  String get removePin => 'Dileu PIN';

  @override
  String get removePinProtection => 'Dileu amddiffyniad cod PIN';

  @override
  String get screensaver => 'Arbedwr sgrin';

  @override
  String get inAppScreensaver => 'Arbedwr Sgrin Mewn-App';

  @override
  String get enableBuiltInScreensaver => 'Galluogi\'r arbedwr sgrin adeiledig';

  @override
  String get mode => 'Modd';

  @override
  String get libraryArt => 'Celf Llyfrgell';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Cloc';

  @override
  String get timeout => 'Goramser';

  @override
  String minutesShort(int minutes) {
    return '$minutes mun';
  }

  @override
  String get dimmingLevel => 'Lefel pylu';

  @override
  String get screensaverDuringAudio =>
      'Dangos yn Ystod Cerddoriaeth a Llyfrau Sain';

  @override
  String get screensaverDuringAudioDescription =>
      'Caniatáu i\'r arbedwr sgrin ddechrau tra bod sain yn chwarae, fel nad yw celf y clawr yn aros ar y sgrin am oriau.';

  @override
  String get sleepAfterIdle => 'Gadael i\'r Teledu Gysgu ar Ôl';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Cau Moonfin ar ôl y cyfnod hwn heb bwyso botwm fel y gall arbedwr sgrin ac amserydd cysgu eich teledu gymryd drosodd. Caiff unrhyw beth sydd ar saib ei stopio yn gyntaf, fel ei fod yn cadw ei bwynt ailddechrau.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Ar ôl cymaint â hyn o amser heb wasgu botwm, rhowch y sgrin yn ôl i arbedwr sgrin a gosodiad cysgu eich Apple TV ei hun. Mae Moonfin yn aros ar agor, felly gallwch barhau yn union lle gwnaethoch orffen.';

  @override
  String get maxAgeRating => 'Sgôr Oed Uchaf';

  @override
  String get any => 'Unrhyw';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Angen Sgôr Oedran';

  @override
  String get onlyShowRatedContent => 'Dangos cynnwys sydd â sgôr yn unig';

  @override
  String get displayClockDuringScreensaver =>
      'Arddangos cloc yn ystod arbedwr sgrin';

  @override
  String get clockModeStatic => 'Statig';

  @override
  String get clockModeBouncing => 'Yn bownsio';

  @override
  String get screensaverGeneralSettings => 'Gosodiadau Cyffredinol';

  @override
  String get screensaverVisualComponents => 'Cydrannau Gweledol';

  @override
  String get screensaverLibraryContent => 'Cynnwys Llyfrgell';

  @override
  String get screensaverBackdrop => 'Cefndir';

  @override
  String get screensaverBackdropBlack => 'Du';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Tawel';

  @override
  String get screensaverBackdropNeonPulse => 'Pwls Neon';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Cydran Ychwanegol';

  @override
  String get screensaverComponentMoonfinLogo => 'Logo Moonfin';

  @override
  String get screensaverComponentRunner => 'Rhedwr';

  @override
  String get screensaverComponentMovement => 'Symudiad Cydran';

  @override
  String get screensaverComponentPosition => 'Lleoliad Cydran';

  @override
  String get screensaverComponentSize => 'Maint Cydran';

  @override
  String get screensaverSourceLibrariesDefault => 'Pob un (Rhagosodedig)';

  @override
  String get rottenTomatoesCritics => 'Tomatos pwdr (beirniaid)';

  @override
  String get rottenTomatoesAudience => 'Tomatos pwdr (Cynulleidfa)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritig';

  @override
  String get metacriticUser => 'Metacritig (Defnyddiwr)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Blwch llythyrau';

  @override
  String get myAnimeList => 'FyRhestr Anime';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Ardrethu Cymunedol';

  @override
  String get ratings => 'Graddfeydd';

  @override
  String get additionalRatings => 'Graddfeydd Ychwanegol';

  @override
  String get mdblistWatchingNow => 'Yn Gwylio ar MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count yn gwylio';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users yn gwylio nawr · $movies ffilm · $shows cyfres';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users wedi gwylio heddiw · $movies ffilm · $shows cyfres';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Dangos graddfeydd MDBList a TMDB';

  @override
  String get ratingLabels => 'Labeli Graddio';

  @override
  String get showLabelsNextToIcons => 'Dangos labeli wrth ymyl eiconau graddio';

  @override
  String get ratingBadges => 'Bathodynnau Graddio';

  @override
  String get showDecorativeBadges =>
      'Dangos bathodynnau addurniadol y tu ôl i\'r sgôr';

  @override
  String get episodeRatings => 'Graddau Pennod';

  @override
  String get showRatingsOnEpisodes => 'Dangos graddfeydd ar benodau unigol';

  @override
  String get ratingSources => 'Ffynonellau Graddio';

  @override
  String get ratingSourcesDescription =>
      'Galluogi ac aildrefnu\'r ffynonellau graddio a ddangosir trwy\'r ap';

  @override
  String get pluginDetected => 'Ategyn Wedi\'i Ganfod';

  @override
  String get pluginNotDetected => 'Ategyn Heb ei Ganfod';

  @override
  String get pluginNotDetectedDescription =>
      'Nid yw ategyn gweinydd wedi\'i ganfod ar hyn o bryd. Mae gosodiadau lleol yn dal i ddefnyddio eu gwerthoedd sydd wedi\'u cadw neu eu rhagosodiadau adeiledig.';

  @override
  String get moonbaseAddress => 'Cyfeiriad Moonbase';

  @override
  String get pluginConnected => 'Wedi cysylltu';

  @override
  String pluginConnectedVersion(String version) {
    return 'Wedi cysylltu, fersiwn $version';
  }

  @override
  String get pluginSyncOn => 'Cysoni ymlaen';

  @override
  String get pluginSyncOff => 'Cysoni i ffwrdd';

  @override
  String get syncProfileDescription =>
      'Mae\'r ddyfais hon yn cysoni â\'r proffil a ddewiswch nes i chi ddewis un arall.';

  @override
  String get profileAppliesEverywhere => 'Yn berthnasol ym mhobman';

  @override
  String get profileOverridesGlobal => 'Yn Disodli Cyffredinol';

  @override
  String get profileThisDevice => 'Y ddyfais hon';

  @override
  String get profileLoad => 'Llwytho';

  @override
  String get profileLoadSubtitle => 'O\'r gweinydd i\'r ddyfais hon';

  @override
  String get profileSaveSubtitle => 'Y ddyfais hon i\'r gweinydd';

  @override
  String resetNamedProfile(String profile) {
    return 'Ailosod Proffil $profile';
  }

  @override
  String get recentRequests => 'Ceisiadau Diweddar';

  @override
  String get recentlyAdded => 'Ychwanegwyd yn Ddiweddar';

  @override
  String get trending => 'Tueddu';

  @override
  String get popularMovies => 'Ffilmiau Poblogaidd';

  @override
  String get movieGenres => 'Genres Ffilm';

  @override
  String get upcomingMovies => 'Ffilmiau i ddod';

  @override
  String get studios => 'Stiwdios';

  @override
  String get popularSeries => 'Cyfres Boblogaidd';

  @override
  String get seriesGenres => 'Genres Cyfres';

  @override
  String get upcomingSeries => 'Cyfres i ddod';

  @override
  String get networks => 'Rhwydweithiau';

  @override
  String get tags => 'Tagiau';

  @override
  String get genresAndTags => 'Genres a Thagiau';

  @override
  String get seerrDiscoveryRows => 'Rhesi Darganfod Seerr';

  @override
  String get seerrDiscoverSliders => 'Llithryddion Darganfod Seerr';

  @override
  String get yourWatchlist => 'Eich Rhestr Wylio';

  @override
  String get resetRowsToDefaults => 'Ailosod rhesi i ragosodiadau';

  @override
  String get enableSeerr => 'Galluogi Seerr';

  @override
  String get showSeerrInNavigation =>
      'Dangos Seerr wrth lywio (angen ategyn gweinydd)';

  @override
  String get seerrUnavailable =>
      'Ddim ar gael oherwydd bod cefnogaeth ategyn gweinydd Seerr wedi\'i analluogi.';

  @override
  String get nsfwFilter => 'Hidlydd NSFW';

  @override
  String get hideAdultContent => 'Cuddio cynnwys oedolion yn y canlyniadau';

  @override
  String get showMissingCollectionItems => 'Dangos Eitemau Casgliad ar Goll';

  @override
  String get showMissingCollectionItemsDesc =>
      'Cynnwys eitemau coll ar dudalennau Casgliad';

  @override
  String get showSeerrAvailabilityBadges =>
      'Dangos Bathodynnau Argaeledd Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Dangos statws Seerr ar bosterau a thymhorau ledled yr ap';

  @override
  String get seerrBadgeStyle => 'Arddull y Bathodyn';

  @override
  String get seerrBadgeStyleDescription =>
      'Mae Bathodyn yn rhoi dot Seerr mewn cornel. Mae Baner yn dangos y statws ar draws pen y poster.';

  @override
  String get seerrBadgeStyleBadge => 'Bathodyn';

  @override
  String get seerrNotificationsSection => 'Hysbysiadau';

  @override
  String get seerrNotifyNewRequestsTitle => 'Hysbysiadau cais newydd';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Rhoi gwybod i mi pan fydd rhywun yn cyflwyno cais';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Diweddariadau ceisiadau';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Wedi\'i gymeradwyo, ei wrthod, a\'i ychwanegu at eich llyfrgell';

  @override
  String get seerrNotifyIssuesTitle => 'Diweddariadau materion';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Materion newydd, atebion a datrysiadau';

  @override
  String get seerrNotifyNewMediaTitle => 'Cyfryngau Newydd wedi\'u hychwanegu';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Unrhyw beth newydd a ychwanegir at lyfrgell y gweinydd';

  @override
  String get seerrTestNotification => 'Anfon Hysbysiad Prawf';

  @override
  String get seerrTestNotificationDesc =>
      'Gwirio danfon hysbysiadau gwthio yn yr ap ac yn y cefndir';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dyfais',
      many: '$countString dyfais',
      few: '$countString dyfais',
      two: '$countString ddyfais',
      one: '$countString ddyfais',
      zero: '$countString o ddyfeisiau',
    );
    return 'Dosbarthwyd i $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Anfonwyd yr hysbysiad yn yr ap. Nid yw hysbysiadau gwthio\'r gweinydd wedi\'u galluogi.';

  @override
  String get seerrTestNotificationFailed => 'Methwyd anfon hysbysiad prawf';

  @override
  String get seerrPushServerStatus => 'Gwthio o\'r Gweinydd';

  @override
  String get seerrPushDeviceStatus => 'Gwthio ar y Ddyfais';

  @override
  String get seerrPushDeviceRegistered => 'Wedi cofrestru';

  @override
  String get seerrPushDeviceNotRegistered => 'Heb gofrestru';

  @override
  String get notificationsTitle => 'Hysbysiadau';

  @override
  String get notificationsSettingsSubtitle =>
      'Rhybuddion o\'ch gweinydd, oriau tawel a hanes';

  @override
  String get notificationsSeerrLink =>
      'Dewiswch pa rybuddion cais, problem a llyfrgell a gewch';

  @override
  String get notificationsLibrarySection => 'Llyfrgell';

  @override
  String get notificationsNewEpisodes => 'Penodau Newydd';

  @override
  String get notificationsNewEpisodesDescription =>
      'Mae ffilmiau bob amser yn anfon hysbysiad. Y cyfresi rydych yn eu gwylio yw\'r rhai rydych wedi\'u hychwanegu at ffefrynnau neu wedi\'u dechrau.';

  @override
  String get notificationsNewEpisodesAll => 'Pob cyfres';

  @override
  String get notificationsNewEpisodesWatching =>
      'Dim ond cyfresi rydw i\'n eu gwylio';

  @override
  String get notificationsRecordings => 'Recordiadau';

  @override
  String get notificationsRecordingsSubtitle =>
      'Pan fydd recordiad rydych wedi\'i drefnu yn gorffen neu\'n methu';

  @override
  String get notificationsOtherSection => 'Arall';

  @override
  String get quietHours => 'Oriau Tawel';

  @override
  String get quietHoursSubtitle =>
      'Dal hysbysiadau ffôn ac anfon un crynodeb pan fyddant yn dod i ben';

  @override
  String get quietHoursStart => 'Dechrau';

  @override
  String get quietHoursEnd => 'Diwedd';

  @override
  String get notificationHistory => 'Hanes Hysbysiadau';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString heb eu darllen',
      many: '$countString heb eu darllen',
      few: '$countString heb eu darllen',
      two: '$countString heb eu darllen',
      one: '$countString heb ei ddarllen',
      zero: 'Dim byd heb ei ddarllen',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Dim hysbysiadau eto';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dyfais',
      many: '$countString dyfais',
      few: '$countString dyfais',
      two: '$countString ddyfais',
      one: '$countString ddyfais',
      zero: '$countString o ddyfeisiau',
    );
    return 'Anfonwyd i $_temp0.';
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
          'Nid yw $countString dyfais wedi\'u cofrestru mwyach ac fe\'u tynnwyd.',
      many:
          'Nid yw $countString dyfais wedi\'u cofrestru mwyach ac fe\'u tynnwyd.',
      few:
          'Nid yw $countString dyfais wedi\'u cofrestru mwyach ac fe\'u tynnwyd.',
      two:
          'Nid yw $countString ddyfais wedi\'u cofrestru mwyach ac fe\'u tynnwyd.',
      one:
          'Nid yw $countString ddyfais wedi\'i chofrestru mwyach ac fe\'i tynnwyd.',
      zero:
          'Nid yw $countString o ddyfeisiau wedi\'u cofrestru mwyach ac fe\'u tynnwyd.',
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
      other: 'Ni ellid cyrraedd $countString dyfais.',
      many: 'Ni ellid cyrraedd $countString dyfais.',
      few: 'Ni ellid cyrraedd $countString dyfais.',
      two: 'Ni ellid cyrraedd $countString ddyfais.',
      one: 'Ni ellid cyrraedd $countString ddyfais.',
      zero: 'Ni ellid cyrraedd $countString o ddyfeisiau.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Anfonwyd yr hysbysiad yn yr ap. Nid oes unrhyw ddyfais wedi\'i chofrestru ar gyfer hysbysiadau gwthio.';

  @override
  String get notificationChannelGeneral => 'Cyffredinol';

  @override
  String get notificationChannelRequests => 'Ceisiadau newydd';

  @override
  String get notificationChannelRequestUpdates => 'Diweddariadau ceisiadau';

  @override
  String get notificationChannelIssues => 'Materion';

  @override
  String get notificationChannelNewMedia => 'Cyfryngau newydd';

  @override
  String get notificationChannelReminders => 'Nodiadau atgoffa';

  @override
  String get notificationChannelMessages => 'Negeseuon y gweinydd';

  @override
  String get notificationChannelWatchParty => 'Partïon gwylio';

  @override
  String get notificationChannelRecordings => 'Recordiadau';

  @override
  String loggedInAs(String username) {
    return 'Wedi mewngofnodi fel: $username';
  }

  @override
  String get discoverRows => 'Tudalen Ddarganfod Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Galluogwch resi i\'w gweld ar brif dudalen Seerr. Llusgwch i aildrefnu. Mae\'r drefn bersonol yn cydweddu â Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Galluogwch resi i\'w gweld ar brif dudalen Seerr. Llusgwch i aildrefnu. Mae\'r drefn bersonol yn cydweddu â Moonbase.';

  @override
  String get enabled => 'Wedi\'i alluogi';

  @override
  String get hidden => 'Cudd';

  @override
  String get aboutTitle => 'Ynghylch';

  @override
  String versionValue(String version) {
    return 'Fersiwn $version';
  }

  @override
  String get openSourceLicenses => 'Trwyddedau Ffynhonnell Agored';

  @override
  String get sourceCode => 'Cod Ffynhonnell';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Gwiriwch am Ddiweddariadau Nawr';

  @override
  String get checksLatestDesktopRelease =>
      'Yn gwirio\'r datganiad bwrdd gwaith diweddaraf ar gyfer y platfform hwn';

  @override
  String get youAreUpToDate => 'Rydych chi\'n gyfoes.';

  @override
  String get couldNotCheckForUpdates =>
      'Methu gwirio am ddiweddariadau ar hyn o bryd.';

  @override
  String get noCompatibleUpdate =>
      'Ni chanfuwyd pecyn diweddaru cydnaws ar gyfer y platfform hwn.';

  @override
  String get updateChecksNotSupported =>
      'Ni chefnogir gwiriadau diweddaru ar y platfform hwn.';

  @override
  String get updateNotificationsDisabled =>
      'Mae hysbysiadau diweddaru wedi\'u hanalluogi.';

  @override
  String get pleaseWaitBeforeChecking => 'Arhoswch cyn gwirio eto.';

  @override
  String get latestUpdateAlreadyShown =>
      'Mae\'r diweddariad diweddaraf eisoes wedi\'i ddangos.';

  @override
  String get updateAvailable => 'Diweddariad ar gael.';

  @override
  String updateAvailableVersion(String version) {
    return 'Diweddariad ar gael: v$version';
  }

  @override
  String get updateNotifications => 'Diweddaru Hysbysiadau';

  @override
  String get showWhenUpdatesAvailable =>
      'Dangos pryd mae diweddariadau ar gael';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Ar gael';
  }

  @override
  String get readReleaseNotes => 'Darllenwch Nodiadau Rhyddhau';

  @override
  String get downloadingUpdate => 'Wrthi\'n lawrlwytho diweddariad…';

  @override
  String get updateDownloadFailed =>
      'Wedi methu lawrlwytho\'r diweddariad. Ceisiwch eto.';

  @override
  String get openReleasesPage => 'Tudalen Rhyddhau Agored';

  @override
  String get navigation => 'Mordwyo';

  @override
  String get watchedIndicatorsBackdrops => 'Dangosyddion gwylio, cefndiroedd';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Lliw ffocws, dangosyddion gwylio, cefndiroedd';

  @override
  String get navbarStyleToolbarAppearance =>
      'Arddull bar llywio, botymau bar offer, ymddangosiad';

  @override
  String get featuredContentAppearance => 'Cynnwys dan sylw, ymddangosiad';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Terfyn storfa ddelweddau';

  @override
  String get clearImageCache => 'Clirio\'r storfa ddelweddau';

  @override
  String get imageCacheCleared => 'Storfa ddelweddau wedi\'i chlirio';

  @override
  String get clear => 'Clirio';

  @override
  String get browse => 'Pori';

  @override
  String get noResults => 'Dim canlyniadau';

  @override
  String get seerrAvailableStatus => 'Ar gael';

  @override
  String get seerrRequestedStatus => 'Gofynwyd';

  @override
  String get seerrDownloading => 'Wrthi\'n llwytho i lawr';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Yn lawrlwytho · $done / $total';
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
    return 'Wrthi\'n lawrlwytho · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Wrthi\'n mewnforio';

  @override
  String get seerrWaitingForImport => 'Wedi lawrlwytho, yn aros am fewnforio';

  @override
  String get seerrDownloadStalled => 'Wedi sefyll';

  @override
  String get seerrDownloadFailed => 'Methodd y llawrlwythiad';

  @override
  String get seerrImportBlocked => 'Mewnforio wedi\'i rwystro';

  @override
  String get seerrNotFoundYet => 'Heb ei ganfod eto';

  @override
  String get seerrSearchingIndexers => 'Yn chwilio\'r mynegeiwyr';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Heb ei chanfod eto · chwiliwyd $when';
  }

  @override
  String get seerrNotAvailableYet => 'Ddim ar gael eto';

  @override
  String seerrAvailableOn(String date) {
    return 'Ar gael $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Pennod nesaf $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Cael rhyddhad arall';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return 'Bydd $service yn tynnu $release o\'r cleient lawrlwytho, yn ei rwystro fel na chaiff ei gipio eto, ac yn chwilio am ryddhad arall.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Wedi\'i dynnu. Mae $service yn chwilio am ryddhad arall.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Methwyd â thynnu\'r lawrlwythiad';

  @override
  String itemsCount(int count) {
    return '$count Eitemau';
  }

  @override
  String get seerrSettings => 'Gosodiadau Seerr';

  @override
  String get requestMore => 'Cais Mwy';

  @override
  String get requestMore4k => 'Gwneud Cais am Fwy mewn 4K';

  @override
  String get request => 'Cais';

  @override
  String get request4k => 'Gwneud Cais am 4K';

  @override
  String get requested4k => 'Gwnaed Cais am 4K';

  @override
  String get cancelRequest => 'Canslo Cais';

  @override
  String get cancelRequest4k => 'Canslo Cais 4K';

  @override
  String get playInMoonfin => 'Chwarae yn Moonfin';

  @override
  String get requestedByLabel => 'Cais gan';

  @override
  String requestedByName(String name) {
    return 'Cais gan $name';
  }

  @override
  String get manageRequests => 'Rheoli Ceisiadau';

  @override
  String get watchlist => 'Rhestr Wylio';

  @override
  String get onWatchlist => 'Ar y Rhestr Wylio';

  @override
  String get approve => 'Cymeradwyo';

  @override
  String get declineAction => 'Dirywiad';

  @override
  String get similar => 'Tebyg';

  @override
  String get recommendations => 'Argymhellion';

  @override
  String cancelRequestForTitle(String title) {
    return 'Canslo cais am \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Canslo ceisiadau $count am \"$title\"?';
  }

  @override
  String get keep => 'Cadw';

  @override
  String get removeRequest => 'Tynnu Cais';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Bydd eich cais a fethodd am \"$title\" yn cael ei ddileu. Gallwch wneud cais amdano eto yn ddiweddarach.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Ni chafodd y cais ei dynnu. Cafodd ei ailgeisio, neu mae rhan ohono wedi cyrraedd.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Bydd y cais a fethodd am \"$title\" gan $name yn cael ei ddileu. Gallan nhw wneud cais amdano eto yn ddiweddarach.';
  }

  @override
  String get removeFailedRequestError =>
      'Ni ellid tynnu\'r cais. Rhowch gynnig arall arni.';

  @override
  String get itemNotFoundInLibrary =>
      'Ni chanfuwyd yr eitem yn eich llyfrgell Moonfin';

  @override
  String get errorSearchingLibrary => 'Gwall wrth chwilio\'r llyfrgell';

  @override
  String budgetAmount(String amount) {
    return 'Cyllideb: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Refeniw: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Cais $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Gwneud Cais am $type 4K';
  }

  @override
  String get submitRequest => 'Cyflwyno Cais';

  @override
  String get allSeasons => 'Pob Tymhorau';

  @override
  String get seerrSeriesContinuing =>
      'Cyfres yn Parhau · Gellir Gwneud Cais am Dymhorau i Ddod';

  @override
  String get seerrSeriesMatchDescription =>
      'Ni allem gydweddu\'r gyfres hon yn awtomatig. Dewiswch yr un gywir isod.';

  @override
  String get seerrSeriesNoMatch =>
      'Ni allem ddod o hyd i gydweddiad ar gyfer y gyfres hon, felly ni ellir gwneud cais amdani.';

  @override
  String get seerrSeriesMatchFailed =>
      'Ni allodd Sonarr ddod o hyd i gydweddiad ar gyfer y gyfres hon, neu ni ellid ei gyrraedd. Rhowch gynnig arall, neu wiriwch y gyfres ar Seerr.';

  @override
  String get advancedOptions => 'Dewisiadau Uwch';

  @override
  String get noServiceServersConfigured =>
      'Dim gweinyddion gwasanaeth wedi\'u ffurfweddu';

  @override
  String get server => 'Gweinydd';

  @override
  String get qualityProfile => 'Proffil Ansawdd';

  @override
  String get rootFolder => 'Ffolder Gwraidd';

  @override
  String get showMore => 'Dangos Mwy';

  @override
  String get appearances => 'Ymddangosiadau';

  @override
  String get crewSection => 'Criw';

  @override
  String get noRequests => 'Dim ceisiadau';

  @override
  String get pendingStatus => 'Arfaeth';

  @override
  String get declinedStatus => 'Gwrthod';

  @override
  String get partiallyAvailable => 'Ar Gael yn Rhannol';

  @override
  String get downloadingStatus => 'Wrthi\'n llwytho i lawr';

  @override
  String get approvedStatus => 'Cymeradwy';

  @override
  String get notRequestedStatus => 'Heb ei Ofyn';

  @override
  String get blocklistedStatus => 'Wedi\'i rwystro';

  @override
  String get deletedStatus => 'Wedi\'i ddileu';

  @override
  String get failedStatus => 'Wedi methu';

  @override
  String get processingStatus => 'Wrthi\'n prosesu';

  @override
  String modifiedByName(String name) {
    return 'Wedi\'i addasu gan $name';
  }

  @override
  String get completedStatus => 'Wedi\'i gwblhau';

  @override
  String get requestErrorDuplicate => 'Gwnaethpwyd cais am y teitl hwn eisoes';

  @override
  String get requestErrorQuota => 'Wedi cyrraedd y terfyn ceisiadau';

  @override
  String get requestErrorBlocklisted => 'Mae\'r teitl hwn ar y rhestr rwystro';

  @override
  String get requestErrorNoSeasons =>
      'Does dim tymhorau ar ôl i wneud cais amdanynt';

  @override
  String get requestErrorPermission =>
      'Does gennych chi ddim caniatâd i wneud y cais hwn';

  @override
  String get seerrRequestsTitle => 'Ceisiadau';

  @override
  String get seerrIssuesTitle => 'Materion';

  @override
  String get sortNewest => 'Diweddaraf';

  @override
  String get sortLastModified => 'Wedi\'i Addasu Ddiwethaf';

  @override
  String get noIssues => 'Dim materion';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining o $limit cais am ffilm ar ôl';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining o $limit cais am dymor ar ôl';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Rhan o $name';
  }

  @override
  String get viewCollection => 'Gweld y Casgliad';

  @override
  String get requestCollection => 'Gwneud Cais am y Casgliad';

  @override
  String requestMoviesCount(int count) {
    return 'Gwneud cais am $count ffilm';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Wrthi\'n gwneud cais am $current o $total…';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Wedi gwneud cais am $count ffilm';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Wedi gwneud cais am $ok o $total ffilm';
  }

  @override
  String get reportIssue => 'Adrodd Mater';

  @override
  String get issueTypeVideo => 'Fideo';

  @override
  String get issueTypeAudio => 'Sain';

  @override
  String get issueTypeMetadata => 'Manylion neu waith celf';

  @override
  String get issueTypeVersion => 'Fersiwn neu argraffiad anghywir';

  @override
  String get issueDetailsOptional => 'Manylion (dewisol)';

  @override
  String get issueDetailsRequiredHint =>
      'Disgrifiwch y broblem er mwyn adrodd amdani o dan Arall.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Defnyddiwch $max nod neu lai.';
  }

  @override
  String get issueReportPrivate =>
      'Dim ond chi a\'r gweinyddwyr all weld eich adroddiad.';

  @override
  String get issueReportSharedWithTracker =>
      'Dim ond chi a\'r gweinyddwyr all weld eich adroddiad yn Silo. Caiff ei anfon hefyd, gyda\'ch enw, at y system olrhain problemau y mae\'r gweinyddwyr yn ei defnyddio.';

  @override
  String get issueReported => 'Adroddwyd am y broblem';

  @override
  String get issueStatusDismissed => 'Diystyrwyd';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count adroddiad',
      many: '$count adroddiad',
      few: '$count adroddiad',
      two: '$count adroddiad',
      one: '$count adroddiad',
      zero: '$count o adroddiadau',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Adroddwyd gan $name a $count arall';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Mae sylwadau hefyd yn mynd at y system olrhain problemau y mae gweinyddwyr eich gweinydd yn ei defnyddio.';

  @override
  String get withdrawIssueAction => 'Tynnu problem yn ôl';

  @override
  String get withdrawIssueConfirm =>
      'Tynnu\'r broblem hon yn ôl? Caiff eich adroddiad a\'ch sylwadau eu dileu.';

  @override
  String get deleteSiloIssueConfirm =>
      'Dileu\'r broblem hon? Caiff ei hadroddiadau a\'i llinell amser eu dileu. Mae unrhyw gopi yn y traciwr problemau yn aros.';

  @override
  String get issueReportDisabled =>
      'Mae adrodd am broblemau wedi\'i ddiffodd ar y gweinydd hwn.';

  @override
  String get issueReportUnavailable =>
      'Nid yw\'r teitl hwn ar gael i chi mwyach.';

  @override
  String get issueReportQuota =>
      'Mae gennych ormod o broblemau agored. Gallwch adrodd am ragor unwaith y bydd rhai wedi\'u datrys.';

  @override
  String get issueReportLater =>
      'Ni allwch adrodd am ragor o broblemau ar hyn o bryd. Rhowch gynnig arall arni yn nes ymlaen.';

  @override
  String get issueReportFailed =>
      'Methwyd adrodd am y broblem hon. Rhowch gynnig arall arni.';

  @override
  String get issueActionFailed =>
      'Methwyd diweddaru\'r broblem hon. Rhowch gynnig arall arni.';

  @override
  String get whatsWrong => 'Beth sy\'n bod?';

  @override
  String get allEpisodes => 'Pob Pennod';

  @override
  String get episode => 'Pennod';

  @override
  String get openStatus => 'Ar agor';

  @override
  String get resolvedStatus => 'Wedi\'i ddatrys';

  @override
  String get resolveAction => 'Datrys';

  @override
  String get reopenAction => 'Ailagor';

  @override
  String reportedByName(String name) {
    return 'Wedi\'i adrodd gan $name';
  }

  @override
  String commentsCount(int count) {
    return '$count sylw';
  }

  @override
  String get addComment => 'Ychwanegu sylw';

  @override
  String get deleteIssueConfirm => 'Dileu\'r mater hwn?';

  @override
  String get submitReport => 'Cyflwyno\'r Adroddiad';

  @override
  String get tmdbScore => 'Sgôr TMDB';

  @override
  String get releaseDateLabel => 'Dyddiad Rhyddhau';

  @override
  String get firstAirDateLabel => 'Dyddiad Awyr Cyntaf';

  @override
  String get revenueLabel => 'Refeniw';

  @override
  String get runtimeLabel => 'Amser rhedeg';

  @override
  String get budgetLabel => 'Cyllideb';

  @override
  String get originalLanguageLabel => 'Iaith Wreiddiol';

  @override
  String get seasonsLabel => 'Tymhorau';

  @override
  String get episodesLabel => 'Penodau';

  @override
  String get access => 'Mynediad';

  @override
  String get add => 'Ychwanegu';

  @override
  String get address => 'Cyfeiriad';

  @override
  String get analytics => 'Dadansoddeg';

  @override
  String get catalog => 'Catalog';

  @override
  String get content => 'Cynnwys';

  @override
  String get copy => 'Copi';

  @override
  String get create => 'Creu';

  @override
  String get disable => 'Analluogi';

  @override
  String get done => 'Gorffen';

  @override
  String get edit => 'Golygu';

  @override
  String get encoding => 'Amgodio';

  @override
  String get error => 'Gwall';

  @override
  String get forward => 'Ymlaen';

  @override
  String get general => 'Cyffredinol';

  @override
  String get go => 'Ewch';

  @override
  String get install => 'Gosod';

  @override
  String get installed => 'Wedi\'i osod';

  @override
  String get interval => 'Cyfwng';

  @override
  String get name => 'Enw';

  @override
  String get networking => 'Rhwydweithio';

  @override
  String get next => 'Nesaf';

  @override
  String get path => 'Llwybr';

  @override
  String get paused => 'Wedi seibio';

  @override
  String get permissions => 'Caniatadau';

  @override
  String get processing => 'Prosesu';

  @override
  String get profile => 'Proffil';

  @override
  String get provider => 'Darparwr';

  @override
  String get refresh => 'Adnewyddu';

  @override
  String get remote => 'Rheolydd pell';

  @override
  String get rename => 'Ailenwi';

  @override
  String get revoke => 'Dirymu';

  @override
  String get role => 'Rôl';

  @override
  String get root => 'Gwraidd';

  @override
  String get run => 'Rhedeg';

  @override
  String get search => 'Chwilio';

  @override
  String get select => 'Dewiswch';

  @override
  String get send => 'Anfon';

  @override
  String get sessions => 'Sesiynau';

  @override
  String get set => 'Gosod';

  @override
  String get status => 'Statws';

  @override
  String get stop => 'Stopio';

  @override
  String get streaming => 'Ffrydio';

  @override
  String get time => 'Amser';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Dadosod';

  @override
  String get up => 'I fyny';

  @override
  String get update => 'Diweddariad';

  @override
  String get upload => 'Llwytho i fyny';

  @override
  String get unmute => 'Dad-dewi';

  @override
  String get mute => 'Distewi';

  @override
  String get branding => 'Brandio';

  @override
  String get adminDrawerDashboard => 'Dangosfwrdd';

  @override
  String get adminDrawerAnalytics => 'Dadansoddeg';

  @override
  String get adminDrawerSettings => 'Gosodiadau';

  @override
  String get adminDrawerBranding => 'Brandio';

  @override
  String get adminDrawerUsers => 'Defnyddwyr';

  @override
  String get adminDrawerLibraries => 'Llyfrgelloedd';

  @override
  String get adminDrawerDisplay => 'Dangos';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'Gosodiadau NFO';

  @override
  String get adminDrawerTranscoding => 'Trawsgodio';

  @override
  String get adminDrawerResume => 'Parhau';

  @override
  String get adminDrawerStreaming => 'Ffrydio';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Dyfeisiau';

  @override
  String get adminDrawerActivity => 'Gweithgaredd';

  @override
  String get adminDrawerNetworking => 'Rhwydweithio';

  @override
  String get adminDrawerApiKeys => 'Allweddi API';

  @override
  String get adminDrawerBackups => 'Copïau wrth gefn';

  @override
  String get adminDrawerLogs => 'Logiau';

  @override
  String get adminDrawerScheduledTasks => 'Tasgau wedi\'u Trefnu';

  @override
  String get adminDrawerPlugins => 'Ategion';

  @override
  String get adminDrawerRepositories => 'Storfeydd';

  @override
  String get adminDrawerLiveTv => 'Teledu byw';

  @override
  String get adminExitTooltip => 'Gadael Gweinyddol';

  @override
  String get adminPremiereNoteLiveTv =>
      'Mae angen Emby Premiere ar gyfer Teledu Byw. Hebddo nid yw\'r gweinydd yn mewnforio sianeli nac yn recordio dim byd.';

  @override
  String get adminPremiereNoteBackups =>
      'Mae angen Emby Premiere ar gyfer Copi Wrth Gefn ac Adfer unwaith y daw ei gyfnod prawf i ben.';

  @override
  String get adminGeneralRunAtStartup => 'Rhedeg y gweinydd wrth gychwyn';

  @override
  String get adminGeneralLaunchWebApp =>
      'Agor yr ap gwe mewn porwr pan fydd y gweinydd yn cychwyn';

  @override
  String get adminGeneralBannerText => 'Testun baner y sgrin hafan';

  @override
  String get adminGeneralBannerTextHelp =>
      'Dangosir i bob defnyddiwr ar ei sgrin hafan';

  @override
  String get adminGeneralSectionMaintenance => 'Modd cynnal a chadw';

  @override
  String get adminGeneralMaintenanceMode =>
      'Rhoi\'r gweinydd yn y modd cynnal a chadw';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Dim ond y neges cynnal a chadw y mae defnyddwyr yn ei gweld.';

  @override
  String get adminGeneralMaintenanceMessage => 'Neges cynnal a chadw';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Gadewch hi\'n wag ar gyfer neges gyffredinol yn iaith pob defnyddiwr.';

  @override
  String get adminGeneralSectionUpdates => 'Diweddariadau awtomatig';

  @override
  String get adminGeneralAutoUpdate => 'Diweddaru\'r gweinydd yn awtomatig';

  @override
  String get adminGeneralAutoRestart =>
      'Ailgychwyn yn awtomatig i gymhwyso diweddariadau';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Dim ond pan nad oes defnyddwyr yn actif y mae\'r gweinydd yn ailgychwyn.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Ar ôl digwyddiad system ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Mae angen Emby Premiere ar ôl treial am ddim o 14 diwrnod';

  @override
  String get adminEmbyBackupsHelp =>
      'Mae Emby yn gwneud copi wrth gefn drwy ei ategyn Copi Wrth Gefn ac Adfer.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Nid yw\'r ategyn Copi Wrth Gefn ac Adfer wedi\'i osod. Gosodwch ef o\'r catalog ategion i wneud copi wrth gefn o\'r gweinydd hwn.';

  @override
  String get adminEmbyBackupNow => 'Gwneud copi wrth gefn nawr';

  @override
  String get adminEmbyFullBackup => 'Copi wrth gefn llawn';

  @override
  String get adminEmbyLightBackups => 'Copïau wrth gefn o\'r gronfa ddata';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Adfer $name? Mae\'n disodli llyfrgelloedd, gosodiadau, defnyddwyr a chyfrineiriau\'r gweinydd hwn, ac mae\'r gweinydd yn cau pan fydd wedi gorffen. Efallai y bydd angen i chi ei gychwyn eto eich hun.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Adfer ID y gweinydd';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Trowch hwn i ffwrdd pan fyddwch yn adfer yr un copi wrth gefn ar fwy nag un gweinydd.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Mae\'r adferiad wedi gorffen ac mae\'r gweinydd yn cau. Cychwynnwch ef eto os nad yw\'n ailgychwyn ar ei ben ei hun.';

  @override
  String get adminHiddenRemotely =>
      'Cuddio o sgriniau mewngofnodi wrth gysylltu o bell';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Cuddio o sgriniau mewngofnodi ar ddyfeisiau nad ydynt erioed wedi mewngofnodi arnynt';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Yn cyfyngu ar sawl fideo y gall y defnyddiwr hwn ei chwarae ar yr un pryd.';

  @override
  String get adminUnlimited => 'Diderfyn';

  @override
  String get adminAutoRemoteQuality => 'Ansawdd awtomatig o bell (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Defnyddir o bell pan fydd y chwaraewr wedi\'i osod i ansawdd awtomatig. Gadewch yn wag i\'w ganfod.';

  @override
  String get adminAllowCameraUpload => 'Caniatáu uwchlwytho o\'r camera';

  @override
  String get adminAllowSubtitleDownloading => 'Caniatáu lawrlwytho isdeitlau';

  @override
  String get adminAllowMediaConversion => 'Caniatáu trosi cyfryngau';

  @override
  String get adminAllowSyncTranscoding =>
      'Caniatáu lawrlwythiadau sydd angen trawsgodio';

  @override
  String get adminAllowSharingPersonalItems =>
      'Caniatáu rhannu rhestrau chwarae â defnyddwyr eraill';

  @override
  String get adminAllowPreferenceAccess =>
      'Caniatáu newid eu cyfrinair a\'u llun proffil eu hunain';

  @override
  String get adminTagMode => 'Modd tagiau';

  @override
  String get adminEmbyConnect => 'Cyswllt Emby';

  @override
  String get adminEmbyConnectUser => 'Enw defnyddiwr neu e-bost Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Yn caniatáu i\'r defnyddiwr hwn fewngofnodi o unrhyw ap Emby heb wybod cyfeiriad y gweinydd.';

  @override
  String get adminEmbyConnectLink => 'Cysylltu';

  @override
  String get adminEmbyConnectUnlink => 'Datgysylltu';

  @override
  String get adminEmbyConnectLinked => 'Wedi\'i gysylltu ag Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Anfonwyd gwahoddiad. Bydd y cysylltiad yn cael ei greu unwaith y byddan nhw\'n ei dderbyn.';

  @override
  String get adminEmbyConnectUnlinked => 'Tynnwyd y cysylltiad ag Emby Connect';

  @override
  String get adminEmbyConnectNotFound =>
      'Nid oes gan unrhyw gyfrif Emby Connect yr enw defnyddiwr na\'r e-bost hwnnw.';

  @override
  String get adminLibImportPlaylists => 'Mewnforio ffeiliau rhestr chwarae';

  @override
  String get adminLibExcludeFromSearch => 'Eithrio o\'r chwiliad cyffredinol';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Lawrlwytho isdeitlau gorfodol yn unig';

  @override
  String get adminLibImportCollections =>
      'Mewnforio casgliadau o lawrlwythwyr metadata';

  @override
  String get adminLibThumbnailInterval => 'Cyfwng mân-luniau rhagolwg';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Bob $count eiliad';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Wrth farcwyr penodau';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Cadw mân-luniau rhagolwg mewn ffolderi cyfryngau';

  @override
  String get adminLibrarySectionMarkers => 'Marcwyr rhagarweiniad';

  @override
  String get adminLibIntroDetection => 'Canfod rhagarweiniadau';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Canfod rhagarweiniadau wrth sganio\'r llyfrgell';

  @override
  String get adminProviderEmbyGuide => 'Data Canllaw Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Dewiswch restr sianeli. Os nad oes yr un wedi\'i rhestru, gwiriwch y cod post. Mae angen Emby Premiere ar gyfer rhestri sianeli.';

  @override
  String get adminLiveTvWakeServer => 'Deffro\'r gweinydd ar gyfer recordiadau';

  @override
  String get adminDrawerLiveTvChannels => 'Sianeli Teledu Byw';

  @override
  String get adminPageDescLiveTvChannels =>
      'Troi sianeli ymlaen ac i ffwrdd a gosod eu trefn';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Dim sianeli eto. Byddan nhw\'n ymddangos yma unwaith y bydd tiwniwr wedi\'i sefydlu a\'r gweinydd wedi mewnforio ei sianeli.';

  @override
  String get adminTranscodingHwaAdvanced => 'Uwch';

  @override
  String get adminTranscodingHwaHelp =>
      'Mae Uwch yn gadael i chi ddewis a threfnu\'r codecau caledwedd.';

  @override
  String get adminTranscodingHwDecoders => 'Datgodwyr caledwedd a ffefrir';

  @override
  String get adminTranscodingHwEncoders => 'Amgodwyr caledwedd a ffefrir';

  @override
  String get adminTranscodingTempPathHelp =>
      'Ble mae\'r trawsgodiwr yn cadw ei ffeiliau gwaith. Gadewch hwn yn wag i ddefnyddio ffolder data\'r gweinydd.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Yn arafu trawsgodio unwaith y bydd digon wedi\'i fyffro, er mwyn lleihau defnydd CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Yn codi lefel y sain wrth gymysgu sain i lawr. Mae 1 yn cadw\'r lefel wreiddiol.';

  @override
  String get adminTranscodingFontExtraction =>
      'Caniatáu echdynnu ffontiau wrth fynd';

  @override
  String get adminTranscodingMaxResolution => 'Cydraniad trawsgodio mwyaf';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Terfyn ar bob trawsgodiad, waeth pa ansawdd mae\'r ap yn gofyn amdano.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Mapio tôn mewn trawsgodiadau meddalwedd';

  @override
  String get adminTranscodingToneMapHardware =>
      'Mapio tôn mewn trawsgodiadau caledwedd';

  @override
  String get adminTranscodingToneMapHelp =>
      'Yn atal fideo HDR rhag edrych yn dywyll ac yn welw pan gaiff ei drawsgodio.';

  @override
  String get adminNetworkingLocalAddress => 'Cyfeiriad IP lleol';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Y cyfeiriad lleol mae\'r gweinydd yn ei roi i apiau. Gadewch hwn yn wag i\'w ganfod yn awtomatig.';

  @override
  String get adminNetworkingBehindProxy =>
      'Mae HTTPS yn cael ei drin gan ddirprwy gwrthdro';

  @override
  String get adminNetworkingExternalDomain => 'Parth allanol';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Parth neu enw DNS deinamig ar gyfer cysylltiadau o bell, heb y protocol na\'r porth. Mae angen hwn ar dystysgrif addasedig.';

  @override
  String get adminNetworkingUpnp => 'Galluogi mapio pyrth yn awtomatig';

  @override
  String get adminNetworkingUpnpHelp =>
      'Yn ceisio mapio\'r porth cyhoeddus i\'r porth lleol gan ddefnyddio UPnP. Nid yw rhai llwybryddion yn ei gefnogi.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Darllen penynnau dirprwy ar gyfer cyfeiriadau cleientiaid';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Yn defnyddio penynnau fel X-Forwarded-For i ganfod cyfeiriad pob cleient. Trowch hwn ymlaen y tu ôl i ddirprwy gwrthdro yn unig.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Dim ond pan fyddan nhw\'n cynnwys cyfeiriadau o bell';

  @override
  String get adminNetworkingIpv4Only =>
      'Defnyddio IPv4 ar gyfer ceisiadau sy\'n mynd allan';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Ar gyfer achosion lle nad oes modd cyrraedd darparwyr metadata a gwasanaethau eraill dros IPv6.';

  @override
  String get adminOnePerLine => 'Un fesul llinell';

  @override
  String get adminStreamingStreamLimit =>
      'Uchafswm ffrydiau fideo ar yr un pryd';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Sawl fideo sy\'n gallu chwarae ar yr un pryd ar draws y gweinydd. Mae 0 yn golygu dim terfyn.';

  @override
  String get adminSyncJobsConversions => 'Tasgau trosi';

  @override
  String get adminSyncJobsDownloads => 'Tasgau lawrlwytho';

  @override
  String get adminSyncJobsEmpty => 'Dim tasgau';

  @override
  String get adminSyncJobCancel => 'Canslo\'r dasg';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Canslo $name a\'i thynnu o\'r rhestr?';
  }

  @override
  String get adminSyncJobConverting => 'Yn trosi';

  @override
  String get adminSyncJobReady => 'Yn barod i\'w drosglwyddo';

  @override
  String get adminSyncJobTransferring => 'Yn trosglwyddo';

  @override
  String get adminSyncJobCompletedWithError => 'Wedi cwblhau gyda gwallau';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eitem',
      many: '$count eitem',
      few: '$count eitem',
      two: '$count eitem',
      one: '$count eitem',
      zero: '$count o eitemau',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Cronfa Ddata';

  @override
  String get adminPageDescDatabase =>
      'Maint y storfa dros dro a\'i chynnal a chadw';

  @override
  String get adminDatabaseWarning =>
      'Opsiynau uwch yw\'r rhain. Gadewch nhw ar eu gosodiadau rhagosodedig oni bai bod gennych reswm i\'w newid.';

  @override
  String get adminDatabaseCacheSize =>
      'Maint storfa dros dro\'r gronfa ddata (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Faint o bob ffeil gronfa ddata mae\'r gweinydd yn ei chadw yn y cof. Gall mwy wneud y gweinydd yn gyflymach. Daw i rym ar ôl ailgychwyn.';

  @override
  String get adminDatabaseOptimize =>
      'Optimeiddio\'r gronfa ddata pan fydd y gweinydd yn cau';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Fel arfer nid yw hyn yn gwneud dim, ond o bryd i\'w gilydd mae\'n rhedeg dadansoddiad sy\'n helpu ymholiadau\'r gweinydd. Gall cau gymryd yn hirach.';

  @override
  String get adminDatabaseAnalysisLimit => 'Terfyn rhesi dadansoddiad';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Tua faint o resi o bob mynegai mae\'r cam optimeiddio yn eu darllen. Mae mwy o resi\'n gweithio\'n well ond gallan nhw arafu cau\'r gweinydd.';

  @override
  String get adminDatabaseVacuum =>
      'Cywasgu\'r gronfa ddata ar y cychwyn nesaf';

  @override
  String get adminDatabaseVacuumHelp =>
      'Yn ailadeiladu ffeil y gronfa ddata fel ei bod yn cymryd y lleiaf o le, sy\'n gallu helpu perfformiad. Nid oes modd defnyddio\'r gweinydd tra bydd yn rhedeg ac nid yw\'n dangos unrhyw gynnydd, felly peidiwch â\'i orfodi i gau. Mae\'n diffodd ei hun yn ôl ar ôl y cychwyn hwnnw.';

  @override
  String get adminDrawerCinemaIntros => 'Rhagarweiniadau Sinema';

  @override
  String get adminPageDescCinemaIntros =>
      'Trelars a rhagarweiniadau cyn chwarae';

  @override
  String get adminCinemaIntrosPlayBefore => 'Chwarae rhagarweiniadau cyn';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Cynnwys trelars o ffilmiau newydd a rhai sydd ar ddod';

  @override
  String get adminCinemaIntrosOlder => 'Cynnwys trelars o ffilmiau hŷn';

  @override
  String get adminCinemaIntrosLibrary =>
      'Cynnwys trelars o ffilmiau yn fy llyfrgelloedd';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Mae angen bod trelars lleol wedi\'u sefydlu.';

  @override
  String get adminCinemaIntrosCount => 'Nifer y trelars i\'w chwarae';

  @override
  String get adminCinemaIntrosParental => 'Rheolaeth rhieni glyfar';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Dim ond yn dewis trelars sydd â\'r un raddfa â\'r hyn sy\'n cael ei wylio, neu\'n is.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Chwarae rhagarweiniadau cyn cynnwys heb wylio yn unig';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Chwarae trelars tebyg i\'r hyn sy\'n cael ei wylio yn unig';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Yn seiliedig ar genres, tagiau, stiwdios cyffredin, ac ati.';

  @override
  String get adminCinemaIntrosCustom => 'Rhagarweiniadau addasedig';

  @override
  String get adminCinemaIntrosCustomPath => 'Ffolder rhagarweiniadau addasedig';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Ffolder o fideos. Caiff un ei ddewis ar hap a\'i chwarae ar ôl y trelars.';

  @override
  String get adminCinemaIntrosCodecPath => 'Ffolder rhagarweiniadau codec';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Ffolder o fideos. Mae un y mae enw ei ffeil yn cyfateb i\'r codec fideo, y codec sain, y proffil sain neu dag yn chwarae cyn y brif ffilm.';

  @override
  String get adminDrawerDlna => '_ARB_TERM_0__';

  @override
  String get adminPageDescDlna => 'Play To a\'r gweinydd DLNA';

  @override
  String get adminDlnaPlayTo => 'Galluogi DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Gall Emby ganfod dyfeisiau ar eich rhwydwaith a\'u rheoli o bell.';

  @override
  String get adminDlnaServer => 'Galluogi\'r gweinydd DLNA';

  @override
  String get adminDlnaServerHelp =>
      'Yn gadael i\'r gweinydd ffrydio cyfryngau i ddyfeisiau DLNA.';

  @override
  String get adminDlnaDefaultUser => 'Defnyddiwr rhagosodedig';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Llyfrgelloedd pwy mae dyfeisiau cysylltiedig yn eu gweld. Gall proffil dyfais ddisodli hyn.';

  @override
  String get adminDlnaDebugLog => 'Galluogi cofnodi dadfygio DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Yn creu ffeiliau log mawr. Trowch hwn ymlaen wrth ddatrys problemau yn unig.';

  @override
  String get adminDrawerCameraUpload => 'Uwchlwytho o\'r Camera';

  @override
  String get adminPageDescCameraUpload =>
      'Ble mae lluniau o ffonau yn cael eu cadw';

  @override
  String get adminCameraUploadPath => 'Ffolder uwchlwytho o\'r camera';

  @override
  String get adminCameraUploadPathHelp =>
      'Gadewch hwn yn wag i ddefnyddio\'r ffolder rhagosodedig. Rhaid ychwanegu ffolder addasedig fel llyfrgell hefyd.';

  @override
  String get adminCameraUploadSubfolders =>
      'Creu is-ffolder ar gyfer pob dyfais';

  @override
  String get adminDrawerConversions => 'Trosiadau';

  @override
  String get adminPageDescConversions =>
      'Cyfryngau wedi\'u trosi a lawrlwythiadau';

  @override
  String get adminConversionsTempPath => 'Ffolder ffeiliau dros dro';

  @override
  String get adminConversionsTempPathHelp =>
      'Ble mae cyfryngau\'n cael eu cadw tra maen nhw\'n cael eu trosi.';

  @override
  String get adminConversionsFullSpeed => 'Trosi ar gyflymder llawn';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Mae trosiadau\'n rhedeg yn araf yn rhagosodedig i gadw\'r llwyth yn isel.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Statws ac allwedd y drwydded';

  @override
  String get adminPremiereActive => 'Mae Premiere yn actif ar y gweinydd hwn.';

  @override
  String get adminPremiereInactive =>
      'Nid oes gan y gweinydd hwn allwedd Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Mae allwedd wedi\'i gosod ond nid yw\'n actif. Efallai ei bod wedi\'i theipio\'n anghywir neu wedi dod i ben.';

  @override
  String get adminPremiereCurrentKey => 'Allwedd gyfredol';

  @override
  String get adminPremiereNewKey => 'Allwedd newydd';

  @override
  String get adminPremiereNewKeyHint =>
      'Gludwch yr allwedd o\'ch e-bost Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Cadw Allwedd';

  @override
  String get adminPremiereRemoveKey => 'Tynnu Allwedd';

  @override
  String get adminPremiereKeyRejected =>
      'Cadwodd Emby yr allwedd ond ni wnaeth ei derbyn.';

  @override
  String get adminPremiereLoadFailed => 'Methwyd â llwytho statws Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Mae angen Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Mae hyn yn gofyn am danysgrifiad Emby Premiere actif ar y gweinydd.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Mae hyn yn gofyn am danysgrifiad Emby Premiere actif. Mae Emby yn cadw\'r gosodiad ond ni fydd yn ei ddefnyddio nes bod Premiere yn actif.';

  @override
  String get embyPremiereLearnMore => 'Dysgu Mwy';

  @override
  String get embyPremiereSaveAnyway => 'Cadw Beth Bynnag';

  @override
  String get embyPremiereEnterKey => 'Mewnosod Allwedd';

  @override
  String get adminPremiereNote =>
      'Mae angen Emby Premiere. Mae\'r gweinydd yn cadw\'r gosodiad hwn ond ni fydd yn ei ddefnyddio nes bod Premiere yn actif.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Person';

  @override
  String get adminExternalIdTypeArtist => 'Artist';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Artist yr Albwm';

  @override
  String get adminExternalIdTypeOtherArtist => 'Artist Arall';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Grŵp Rhyddhau';

  @override
  String get adminExternalIdTypeBook => 'Llyfr';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Gall cyflymu caledwedd fod yn ansefydlog ar rai systemau. Cadwch y system weithredu a\'r gyrwyr fideo yn gyfredol, a gosodwch hwn yn ôl i Dim os bydd fideo\'n stopio chwarae.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Mae newidiadau i osodiadau metadata yn berthnasol i gynnwys newydd. I ddiweddaru cynnwys presennol, adnewyddwch ef o\'i dudalen fanylion neu adnewyddwch y llyfrgell.';

  @override
  String get adminLibFetcherSettings => 'Gosodiadau Nôl';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Opsiynau Delweddau ar gyfer $type';
  }

  @override
  String get adminLibFetchImages => 'Nôl delweddau';

  @override
  String get adminLibMaxBackdrops => 'Nifer uchaf o gefndiroedd fesul eitem';

  @override
  String get adminLibMinBackdropWidth => 'Isafswm lled llawrlwytho cefndir';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Blwch';

  @override
  String get adminImageTypeBoxRear => 'Blwch (cefn)';

  @override
  String get adminImageTypeDisc => 'Disg';

  @override
  String get adminImageTypeMenu => 'Dewislen';

  @override
  String get adminActivityMediaDetails => 'Manylion Cyfryngau';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'e.e. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Iaith wreiddiol';

  @override
  String get adminMetadataFieldDateAdded => 'Dyddiad ychwanegu';

  @override
  String get adminMetadataFieldArtists => 'Artistiaid';

  @override
  String get adminMetadataFieldAlbumArtists => 'Artistiaid albwm';

  @override
  String get adminMetadataFieldAlbum => 'Albwm';

  @override
  String get adminMetadataFieldSeriesName => 'Enw\'r gyfres';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Rhif y bennod';

  @override
  String get adminMetadataFieldSeasonNumber => 'Rhif y tymor';

  @override
  String get adminMetadataFieldTrackNumber => 'Rhif y trac';

  @override
  String get adminMetadataFieldDiscNumber => 'Rhif y ddisg';

  @override
  String get adminMetadataFieldAirTime => 'Amser darlledu';

  @override
  String get adminMetadataFieldRuntime => 'Hyd mewn munudau';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Man geni';

  @override
  String get adminMetadataFieldBirthDate => 'Dyddiad geni';

  @override
  String get adminMetadataFieldBirthYear => 'Blwyddyn eni';

  @override
  String get adminMetadataFieldDeathDate => 'Dyddiad marwolaeth';

  @override
  String get adminMetadataFieldAspectRatio => 'Cymhareb agwedd wreiddiol';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Darlledir cyn tymor';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Darlledir ar ôl tymor';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Darlledir cyn pennod';

  @override
  String get adminMetadataNamesHelp => 'Gwahanwch sawl enw gyda hanner colon.';

  @override
  String get adminMetadataSectionRatings => 'Graddfeydd';

  @override
  String get adminMetadataItemLocked =>
      'Mae metadata\'r eitem hon wedi\'i gloi. Datglowch ef cyn i chi adnabod yr eitem.';

  @override
  String get adminMetadataNameOrIdRequired => 'Rhowch enw neu ID allanol.';

  @override
  String get adminLibMetadataReaders => 'Darllenwyr Metadata';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Darparwyr eitemau tebyg: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Darparwyr Segmentau Cyfryngau';

  @override
  String get adminLibEnableLibrary => 'Galluogi\'r llyfrgell';

  @override
  String get adminLibEnableLibraryHelp =>
      'Mae analluogi\'r llyfrgell yn ei chuddio o holl olygon defnyddwyr.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Cadw geiriau caneuon i ffolderi cyfryngau';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Defnyddio gwahanydd tagiau cyfaddas';

  @override
  String get adminLibCustomTagDelimiters => 'Gwahanydd tagiau cyfaddas';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Nodau i\'w trin fel wahanyddion sy\'n gwahanu tagiau.';

  @override
  String get adminLibDelimiterWhitelist => 'Rhestr ganiataol gwahanyddion';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Eitemau i\'w gadael allan wrth rannu tagiau, un fesul llinell.';

  @override
  String get adminLibDownloadLanguages => 'Ieithoedd i\'w llawrlwytho';

  @override
  String get adminLibraryFolderRequired =>
      'Ychwanegwch o leiaf un ffolder i\'r llyfrgell hon.';

  @override
  String get adminRenameLibraryWarning =>
      'Mae ailenwi llyfrgell yn colli ei holl fetadata. Ewch ymlaen yn ofalus.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Tynnu\'r llyfrgell \"$name\"? Nid yw ffeiliau ar y disg yn cael eu dileu.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Bydd y lleoliadau cyfryngau hyn yn cael eu tynnu o\'r llyfrgell:';

  @override
  String get adminRefreshMode => 'Modd adnewyddu';

  @override
  String get adminRefreshModeScan =>
      'Sganio am ffeiliau newydd a rhai wedi\'u diweddaru';

  @override
  String get adminRefreshModeMissing => 'Chwilio am fetadata coll';

  @override
  String get adminReplaceTrickplayImages =>
      'Disodli delweddau trickplay presennol';

  @override
  String get adminRefreshDialogHelp =>
      'Adnewyddir metadata yn seiliedig ar y gosodiadau a\'r gwasanaethau rhyngrwyd sydd wedi\'u galluogi yn y dangosfwrdd.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown o $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tiwnwyr a Chanllaw';

  @override
  String get adminLiveTvTabRecordings => 'Recordiadau';

  @override
  String get adminLiveTvAddTuner => 'Ychwanegu Dyfais Diwniwr';

  @override
  String get adminLiveTvEditTuner => 'Golygu Dyfais Diwniwr';

  @override
  String get adminLiveTvTunerType => 'Math o diwniwr';

  @override
  String get adminLiveTvDetectDevices => 'Canfod fy Nyfeisiau';

  @override
  String get adminLiveTvNoNewDevices => 'Ni chanfuwyd dyfeisiau newydd';

  @override
  String get adminLiveTvDrmNote =>
      'Ni fydd sianeli â DRM yn cael eu mewnforio.';

  @override
  String get adminLiveTvTunerSaved => 'Tiwniwr wedi\'i gadw';

  @override
  String get adminLiveTvDeleteTuner => 'Dileu Dyfais Diwniwr';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Ydych chi\'n siŵr eich bod am ddileu\'r ddyfais diwniwr hon?';

  @override
  String get adminLiveTvDeleteProvider => 'Dileu Darparwr Canllaw';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Ydych chi\'n siŵr eich bod am ddileu\'r darparwr canllaw hwn?';

  @override
  String get adminLiveTvProviderSaved => 'Darparwr canllaw wedi\'i gadw';

  @override
  String get adminLiveTvAddProvider => 'Ychwanegu Darparwr';

  @override
  String get adminLiveTvRefreshGuide => 'Adnewyddu Data\'r Canllaw';

  @override
  String get adminLiveTvMapChannels => 'Mapio Sianeli';

  @override
  String get adminLiveTvNoTunerChannels => 'Ni chanfuwyd sianeli tiwniwr';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Llwybr neu URL i ffeil XMLTV. Mae\'r gweinydd yn ei darllen ac yn ei gwirio am ddiweddariadau. Chi sy\'n gyfrifol am greu a diweddaru\'r ffeil.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Crëwch gyfrif yn $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Mewngofnodwch';

  @override
  String get adminLiveTvSdLineup => 'Rhestr sianeli';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Dewiswch restr sianeli. Os nad oes yr un wedi\'i rhestru, gwiriwch eich enw defnyddiwr, eich cyfrinair a\'ch cod post.';

  @override
  String get adminLiveTvGuideDays =>
      'Nifer y diwrnodau o ddata canllaw i\'w llawrlwytho';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Mae mwy o ddiwrnodau yn caniatáu i chi amserlennu ymhellach ymlaen a gweld mwy o restrau, ond mae\'r llawrlwythiad yn cymryd mwy o amser. Mae Awtomatig yn dewis gwerth yn ôl nifer y sianeli.';

  @override
  String get adminLiveTvRecordingPath => 'Llwybr recordio rhagosodedig';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Lle caiff recordiadau eu cadw. Os yw\'n wag, defnyddir ffolder data rhaglen y gweinydd.';

  @override
  String get adminLiveTvStartWhenPossible => 'Dechrau pan fydd modd';

  @override
  String get adminLiveTvStopWhenPossible => 'Stopio pan fydd modd';

  @override
  String get adminLiveTvMinutesBefore => 'munud cyn';

  @override
  String get adminLiveTvMinutesAfter => 'munud ar ôl';

  @override
  String get adminLiveTvSectionGuide => 'Data\'r Canllaw';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Gosodiadau Recordio Rhagosodedig';

  @override
  String get adminLiveTvSectionMetadata => 'Metadata Recordio';

  @override
  String adminUserLastActivity(String time) {
    return 'Gweithgaredd diwethaf $time';
  }

  @override
  String get adminCurrentPassword => 'Cyfrinair cyfredol';

  @override
  String get adminChannelAccess => 'Mynediad at sianeli';

  @override
  String get adminDeviceAccess => 'Mynediad at ddyfeisiau';

  @override
  String get adminDeleteFromAllLibraries => 'Pob llyfrgell';

  @override
  String get adminUserDisabledBanner =>
      'Mae\'r defnyddiwr hwn wedi\'i analluogi. Diffoddwch Wedi\'i analluogi o dan Ganiatadau i adael iddynt fewngofnodi eto.';

  @override
  String get adminNewPasswordEmpty => 'Ni all y cyfrinair newydd fod yn wag';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Rhaid i\'r amser dechrau fod cyn yr amser gorffen';

  @override
  String get adminDashboardAlerts => 'Rhybuddion';

  @override
  String get adminSessionGoHome => 'Mynd i\'r Hafan';

  @override
  String get adminPlayMethodRemux => 'Yn ail-bacio';

  @override
  String get adminPlayMethodDirectStream => 'Yn ffrydio\'n uniongyrchol';

  @override
  String get adminPlayMethodDirectPlay => 'Yn chwarae\'n uniongyrchol';

  @override
  String get adminLogLevelTrace => 'Olrhain';

  @override
  String get adminLogLevelDebug => 'Dadfygio';

  @override
  String get adminLogLevelInformation => 'Gwybodaeth';

  @override
  String get adminLogLevelWarning => 'Rhybudd';

  @override
  String get adminLogLevelError => 'Gwall';

  @override
  String get adminLogLevelCritical => 'Critigol';

  @override
  String get adminLogLevelNone => 'Dim';

  @override
  String get adminActivityAllUsers => 'Pob defnyddiwr';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Rhedodd ddiwethaf $time, gan gymryd $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Wedi methu';

  @override
  String get adminTaskResultCancelled => 'Canslwyd';

  @override
  String get adminTaskResultAborted =>
      'Terfynwyd wrth i\'r gweinydd gau i lawr';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '${seconds}s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Dileu sbardun tasg';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Ydych chi\'n siŵr eich bod am ddileu\'r sbardun tasg hwn?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Bob $minutes munud';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Bob $hours awr';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes munud';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours awr';
  }

  @override
  String get adminTimeLimitHours => 'Terfyn amser (oriau)';

  @override
  String get adminTranscodingDecodingFor =>
      'Galluogi datgodio caledwedd ar gyfer';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Y nifer fwyaf o edafedd y gall trawsgodiad eu defnyddio. Mae llai o edafedd yn lleihau defnydd CPU ond gall fod yn rhy araf ar gyfer chwarae esmwyth.';

  @override
  String get adminTranscodingThreadMax => 'Uchafswm';

  @override
  String get adminTranscodingFfmpegPath => 'Llwybr FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Yr FFmpeg y mae\'r gweinydd yn ei redeg. Mae\'n cael ei osod ar y gweinydd, nid yma.';

  @override
  String get adminTranscodingAudioSeek => 'Strategaeth neidio mewn sain';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Sut mae\'r gweinydd yn trin sain pan fyddwch chi\'n neidio i bwynt mewn ffrwd HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Tocio sain a gopïwyd';

  @override
  String get adminTranscodingTranscodeAudio => 'Trawsgodio sain';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Isafswm amser i ailddechrau llyfr sain (munudau)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Mae llyfrau sain a ataliwyd cyn yr amser hwn yn cyfrif fel rhai heb eu chwarae.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Munudau sy\'n weddill i ailddechrau llyfr sain';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Mae llyfrau sain a ataliwyd gyda llai na\'r nifer hwn o funudau yn weddill yn cyfrif fel rhai wedi\'u chwarae.';

  @override
  String get adminBrandingSplashSection => 'Sgrin groeso';

  @override
  String get adminBrandingSectionWebClient => 'Cleient gwe';

  @override
  String get adminBrandingSplashSizeHint =>
      'Dylai delweddau cyfaddas fod â chymhareb agwedd 16x9 ac o leiaf 1920x1080 o faint.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Gosodiadau cyfeiriad y gweinydd';

  @override
  String get adminNetworkingSectionHttps => 'Gosodiadau HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess => 'Gosodiadau mynediad o bell';

  @override
  String get adminNetworkingSectionIpProtocols => 'Protocolau IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Darganfod rhwydwaith';

  @override
  String get adminNetworkingSectionFirewall => 'Gosodiadau wal dân a dirprwy';

  @override
  String get adminNetworkingLocalHttpPort => 'Rhif porth HTTP lleol';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Rhif porth TCP ar gyfer y gweinydd HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Gwrando ar y porth HTTPS. Rhaid gosod tystysgrif ddilys hefyd er mwyn i hyn ddod i rym.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Rhif porth HTTPS lleol';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Rhif porth TCP ar gyfer y gweinydd HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Yn ychwanegu is-gyfeiriadur at URL y gweinydd, er enghraifft https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress =>
      'Rhwymo i gyfeiriad rhwydwaith lleol';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Yn disodli cyfeiriad IP lleol y gweinydd HTTP. Gadewch ef yn wag i rwymo i bob cyfeiriad. Mae angen ailgychwyn ar ôl gwneud newid.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Cyfeiriadau IP neu gofnodion IP/masg rhwydwaith ar gyfer rhwydweithiau sy\'n cael eu trin fel rhai lleol o ran terfynau lled band a mynediad o bell. Gadewch ef yn wag i drin pob cyfeiriad RFC1918 fel cyfeiriad lleol.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Cyfeiriadau IP neu enwau gwesteiwr y dirprwyon o flaen y gweinydd hwn. Mae eu hangen i ddarllen penawdau X-Forwarded-For. Mae angen ailgychwyn ar ôl gwneud newid.';

  @override
  String get adminNetworkingCustomCertPath => 'Llwybr tystysgrif SSL gyfaddas';

  @override
  String get adminNetworkingCertPathHelp =>
      'Llwybr i ffeil PKCS #12 â thystysgrif ac allwedd breifat, ar gyfer TLS ar barth cyfaddas.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Rhowch y cyfrinair os oes angen un ar eich tystysgrif.';

  @override
  String get adminNetworkingAllowRemote =>
      'Caniatáu cysylltiadau o bell i\'r gweinydd hwn';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Pan fydd i ffwrdd, mae pob cysylltiad o bell yn cael ei rwystro.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Cyfeiriadau IP neu gofnodion IP/masg rhwydwaith ar gyfer rhwydweithiau o bell. Gadewch ef yn wag i ganiatáu pob cyfeiriad o bell.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Modd hidlo cyfeiriadau IP o bell';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Y porth cyhoeddus a fapiwyd i\'r porth HTTP lleol.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Y porth cyhoeddus a fapiwyd i\'r porth HTTPS lleol.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Galluogi darganfod awtomatig';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Yn gadael i apiau ddod o hyd i\'r gweinydd hwn ar borth UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Defnyddio\'r un URI gweinydd cyhoeddedig ar gyfer mynediad mewnol ac allanol';

  @override
  String get adminNetworkingPublishedUri => 'URI gweinydd cyhoeddedig';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Yn disodli\'r URI mae\'r gweinydd yn ei roi allan, yn seiliedig ar y rhyngwyneb neu gyfeiriad IP y cleient.';

  @override
  String get adminNetworkingInternalUri => 'URI mewnol';

  @override
  String get adminNetworkingInternalUriHelp =>
      'URI gweinydd cyhoeddedig ar gyfer mynediad mewnol.';

  @override
  String get adminNetworkingExternalUri => 'URI allanol';

  @override
  String get adminNetworkingExternalUriHelp =>
      'URI gweinydd cyhoeddedig ar gyfer mynediad allanol.';

  @override
  String get adminNetworkingOtherPublishedUris => 'URIs cyhoeddedig eraill';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URIs ar gyfer un is-rwydwaith neu ryngwyneb, wedi\'u hysgrifennu fel is-rwydwaith=URI.';

  @override
  String get adminBackupsHelp =>
      'Creu ac adfer cipluniau o\'ch gweinydd. Gallan nhw gynnwys y gronfa ddata, metadata, isdeitlau a delweddau trickplay.';

  @override
  String get adminBackupDisclaimer =>
      'Yn dibynnu ar faint eich llyfrgell, gall y copi wrth gefn gymryd dipyn o amser.';

  @override
  String get adminBackupTasksWarningTitle =>
      'Mae tasgau wedi\'u hamserlennu yn rhedeg';

  @override
  String get adminBackupTasksWarning =>
      'Ataliwch y tasgau hyn neu arhoswch iddyn nhw orffen cyn i chi greu copi wrth gefn.';

  @override
  String get adminBackupArchiveNotFound =>
      'Nid oedd y gweinydd yn gallu dod o hyd i\'r archif gopi wrth gefn hon.';

  @override
  String get adminRestoreInProgress => 'Wrthi\'n adfer';

  @override
  String get adminRestoreWaitingForServer =>
      'Yn aros i\'r gweinydd ddod yn ôl.';

  @override
  String get adminRestoreSucceeded => 'Cwblhawyd yr adferiad';

  @override
  String get adminLogWatch => 'Gwylio';

  @override
  String get adminLogStopWatching => 'Rhoi\'r gorau i fonitro';

  @override
  String get adminPluginInstallConfirmTitle => 'Cadarnhau gosod ategyn';

  @override
  String get adminPluginInstallDisclaimer =>
      'Mae gosod ategyn trydydd parti yn dod â risgiau. Gall gynnwys cod ansefydlog neu faleisus, a gall newid ar unrhyw adeg. Gosodwch ategion gan awduron rydych chi\'n ymddiried ynddyn nhw yn unig, a gwnewch yn siŵr eich bod yn gwybod beth allan nhw ei wneud, fel holi gwasanaethau allanol, arafu sganiau llyfrgell neu ychwanegu gwaith cefndir.';

  @override
  String get adminGroupOverview => 'Trosolwg';

  @override
  String get adminGroupLibrary => 'Llyfrgell';

  @override
  String get adminGroupPlayback => 'Chwarae yn ôl';

  @override
  String get adminGroupPeople => 'Pobl';

  @override
  String get adminGroupSystem => 'System';

  @override
  String get adminAreasLabel => 'Ardaloedd gweinyddol';

  @override
  String get adminPagesLabel => 'Tudalennau';

  @override
  String get adminPageDescDashboard =>
      'Iechyd y gweinydd, sesiynau a gweithgaredd diweddar';

  @override
  String get adminPageDescAnalytics =>
      'Meintiau llyfrgell, codeciau a fformatau';

  @override
  String get adminPageDescActivity => 'Popeth a ddigwyddodd ar y gweinydd';

  @override
  String get adminPageDescTasks => 'Sganiau, gwaith glanhau a\'u sbardunau';

  @override
  String get adminPageDescLibraries => 'Ffolderi, sganwyr a chyrchwyr metadata';

  @override
  String get adminPageDescDisplay =>
      'Sut mae llyfrgelloedd yn ymddangos i ddefnyddwyr';

  @override
  String get adminPageDescMetadata => 'Iaith, gwlad a delweddau rhagosodedig';

  @override
  String get adminPageDescNfo => 'Darllen a chadw ffeiliau NFO Kodi';

  @override
  String get adminPageDescLiveTv => 'Tiwnwyr, data canllaw a recordiadau';

  @override
  String get adminPageDescTranscoding =>
      'Cyflymu caledwedd, amgodwyr, mapio tôn';

  @override
  String get adminPageDescResume =>
      'Pryd mae eitemau\'n cyfrif fel rhai wedi\'u dechrau neu eu chwarae';

  @override
  String get adminPageDescStreaming => 'Terfyn cyfradd ddidau o bell';

  @override
  String get adminPageDescTrickplay => 'Mân-luniau rhagolwg wrth neidio';

  @override
  String get adminPageDescUsers => 'Cyfrifon, mynediad a rheolaethau rhieni';

  @override
  String get adminPageDescDevices =>
      'Dyfeisiau sydd wedi mewngofnodi a\'u henwau';

  @override
  String get adminPageDescApiKeys => 'Allweddi ar gyfer apiau a sgriptiau';

  @override
  String get adminPageDescSettings =>
      'Enw\'r gweinydd, iaith, llwybrau, perfformiad';

  @override
  String get adminPageDescBranding =>
      'Neges mewngofnodi, CSS cyfaddas, sgrin groeso';

  @override
  String get adminPageDescNetworking => 'Pyrth, HTTPS, LAN a mynediad o bell';

  @override
  String get adminPageDescPlugins => 'Ategion wedi\'u gosod a\'r catalog';

  @override
  String get adminPageDescRepositories => 'O ble mae ategion yn dod';

  @override
  String get adminPageDescBackups =>
      'Creu ac adfer copïau wrth gefn o\'r gweinydd';

  @override
  String get adminPageDescLogs => 'Ffeiliau log y gweinydd';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Chwilio $count gosodiad';
  }

  @override
  String get adminSearchNoResults => 'Dim gosodiadau yn cyfateb';

  @override
  String get adminSearchClear => 'Clirio\'r chwiliad';

  @override
  String get adminUnsavedChanges => 'Newidiadau heb eu cadw';

  @override
  String get adminDiscard => 'Gwaredu';

  @override
  String get adminLeaveTitle => 'Gwaredu\'r newidiadau heb eu cadw?';

  @override
  String get adminLeaveMessage =>
      'Nid yw\'r newidiadau ar y dudalen hon wedi\'u cadw eto.';

  @override
  String get adminKeepEditing => 'Parhau i olygu';

  @override
  String get adminDashboardLoadFailed => 'Wedi methu llwytho dangosfwrdd';

  @override
  String get adminMediaOverview => 'Trosolwg o\'r Cyfryngau';

  @override
  String get adminMediaTotalsError =>
      'Methu llwytho cyfansymiau cyfryngau gweinydd.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Darlleniad cyflym ar faint o gynnwys sydd ar y gweinydd hwn.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Diweddariadau ategyn ar gael: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Ategion sydd angen ailgychwyn: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Tasgau a drefnwyd wedi methu: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Dosbarthu Cyfryngau';

  @override
  String get analyticsVideoCodecs => 'Codecs Fideo';

  @override
  String get analyticsAudioCodecs => 'Codecs Sain';

  @override
  String get analyticsContainers => 'Cynwysyddion';

  @override
  String get analyticsTopGenres => 'Genres Uchaf';

  @override
  String get analyticsReleaseYears => 'Blynyddoedd Rhyddhau';

  @override
  String get analyticsContentRatings => 'Sgôr Cynnwys';

  @override
  String get analyticsRuntimeBuckets => 'Bwcedi Amser Rhedeg';

  @override
  String get analyticsFileFormats => 'Fformatau Ffeil';

  @override
  String get analyticsNoData => 'Dim Data ar Gael.';

  @override
  String get adminServerInfo => 'Gwybodaeth Gweinydd';

  @override
  String get adminRestartPending => 'Ailgychwyn Arfaeth';

  @override
  String get adminServerPaths => 'Llwybrau Gweinydd';

  @override
  String get adminServerActions => 'Gweithredoedd Gweinydd';

  @override
  String get adminRestartServer => 'Ailgychwyn Gweinydd';

  @override
  String get adminShutdownServer => 'Gweinydd Diffodd';

  @override
  String get adminLibraryScanStarted => 'Sgan llyfrgell wedi dechrau';

  @override
  String errorGeneric(String error) {
    return 'Gwall: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Mae ailgychwyn gweinydd ar y gweill';

  @override
  String get adminServerRebootMessage =>
      'Ailgychwyn gweinydd ar y gweill, ailgychwynwch Moonfin';

  @override
  String get adminActiveSessions => 'Sesiynau Gweithredol';

  @override
  String get adminSessionsLoadFailed => 'Wedi methu llwytho sesiynau';

  @override
  String get adminNoActiveSessions => 'Dim sesiynau gweithredol';

  @override
  String get adminRecentActivity => 'Gweithgarwch Diweddar';

  @override
  String get adminNoRecentActivity => 'Dim gweithgaredd diweddar';

  @override
  String adminCommandFailed(String error) {
    return 'Methodd y gorchymyn: $error';
  }

  @override
  String get adminSendMessage => 'Anfon Neges';

  @override
  String get adminMessageTextHint => 'Neges testun';

  @override
  String get adminSetVolume => 'Gosod Cyfrol';

  @override
  String get sessionPrev => 'Cynt';

  @override
  String get sessionRewind => 'Ailddirwyn';

  @override
  String get sessionForward => 'Ymlaen';

  @override
  String get sessionNext => 'Nesaf';

  @override
  String get sessionVolumeDown => 'Vol -';

  @override
  String get sessionVolumeUp => 'Sain +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Yn Chwarae Nawr';

  @override
  String get volume => 'Lefel sain';

  @override
  String get actions => 'Gweithredoedd';

  @override
  String get videoCodec => 'Codec Fideo';

  @override
  String get audioCodec => 'Codec Sain';

  @override
  String get hwAccel => 'Cyflymu Caledwedd';

  @override
  String get completion => 'Cwblhau';

  @override
  String get adminClearDates => 'Dyddiadau clir';

  @override
  String get adminActivitySeverityAll => 'Pob difrifoldeb';

  @override
  String get adminActivityDateRange => 'Ystod dyddiadau';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Wedi methu llwytho\'r log gweithgarwch: $error';
  }

  @override
  String get adminNoActivityEntries => 'Dim cofnodion gweithgaredd';

  @override
  String get adminEditDeviceName => 'Golygu Enw\'r Dyfais';

  @override
  String get adminCustomName => 'Enw Personol';

  @override
  String get adminDeviceNameUpdated => 'Enw dyfais wedi\'i ddiweddaru';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Wedi methu diweddaru dyfais: $error';
  }

  @override
  String get adminDeleteDevice => 'Dileu Dyfais';

  @override
  String get adminDeviceDeleted => 'Dyfais wedi\'i dileu';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Wedi methu dileu dyfais: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Tynnu\'r ddyfais \"$name\"? Bydd angen i\'r defnyddiwr fewngofnodi eto ar y ddyfais hon.';
  }

  @override
  String get adminDeleteAllDevices => 'Dileu pob dyfais';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Tynnu $count dyfais? Bydd angen i\'r defnyddwyr yr effeithir arnynt fewngofnodi eto. Nid effeithir ar eich dyfais bresennol.';
  }

  @override
  String get adminDevicesDeletedAll => 'Dyfeisiau wedi\'u tynnu';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Tynnwyd rhai dyfeisiau; nid oedd modd tynnu $count.';
  }

  @override
  String get adminDevicesLoadFailed => 'Wedi methu llwytho dyfeisiau';

  @override
  String get adminSearchDevices => 'Chwilio dyfeisiau';

  @override
  String get adminThisDevice => 'Mae\'r Dyfais hon';

  @override
  String get adminEditName => 'Golygu Enw';

  @override
  String get adminLibrariesLoadFailed => 'Wedi methu llwytho llyfrgelloedd';

  @override
  String get adminNoLibraries => 'Dim llyfrgelloedd wedi\'u ffurfweddu';

  @override
  String get adminScanAllLibraries => 'Sganio Pob Llyfrgell';

  @override
  String get adminAddLibrary => 'Ychwanegu Llyfrgell';

  @override
  String adminScanFailed(String error) {
    return 'Wedi methu cychwyn y sgan: $error';
  }

  @override
  String get adminRenameLibrary => 'Ailenwi Llyfrgell';

  @override
  String get adminNewName => 'Enw newydd';

  @override
  String adminLibraryRenamed(String name) {
    return 'Ailenwyd y llyfrgell yn \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Wedi methu ag ailenwi: $error';
  }

  @override
  String get adminDeleteLibrary => 'Dileu Llyfrgell';

  @override
  String adminLibraryDeleted(String name) {
    return 'Llyfrgell \"$name\" wedi\'i dileu';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Wedi methu dileu\'r llyfrgell: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Wedi methu ag ychwanegu llwybr: $error';
  }

  @override
  String get adminRemovePath => 'Dileu Llwybr';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Tynnu \"$path\" o\'r llyfrgell hon?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Wedi methu tynnu\'r llwybr: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Wedi methu llwytho\'r llyfrgell';

  @override
  String get adminNoMediaPaths => 'Dim llwybrau cyfryngau wedi\'u ffurfweddu';

  @override
  String get adminAddPath => 'Ychwanegu Llwybr';

  @override
  String get adminBrowseFilesystem => 'Pori system ffeiliau gweinydd:';

  @override
  String get adminPreferredMetadataLanguage => 'Dewis iaith metadata';

  @override
  String get adminMetadataLanguageHint => 'e.e. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metadata cod gwlad';

  @override
  String get adminMetadataCountryHint => 'e.e. Unol Daleithiau, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Llwybrau';

  @override
  String get adminLibraryTabOptions => 'Opsiynau';

  @override
  String get adminLibraryTabDownloaders => 'Lawrlwythwyr';

  @override
  String get adminLibMetadataSavers => 'Cadwyr metadata';

  @override
  String get adminLibSubtitleDownloaders => 'Lawrlwythwyr isdeitlau';

  @override
  String get adminLibLyricDownloaders => 'Lawrlwythwyr geiriau caneuon';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Lawrlwythwyr metadata: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Estynwyr delweddau: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Nid yw\'r gweinydd hwn yn cynnig lawrlwythwyr ar gyfer y math hwn o lyfrgell.';

  @override
  String get adminLibrarySectionGeneral => 'Cyffredinol';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Gwybodaeth Fewnblanedig';

  @override
  String get adminLibrarySectionSubtitles => 'Isdeitlau';

  @override
  String get adminLibrarySectionImages => 'Delweddau';

  @override
  String get adminLibrarySectionSeries => 'Cyfresi';

  @override
  String get adminLibrarySectionMusic => 'Cerddoriaeth';

  @override
  String get adminLibrarySectionMovies => 'Ffilmiau';

  @override
  String get adminLibRealtimeMonitor => 'Galluogi monitro amser real';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Canfod newidiadau i ffeiliau a\'u prosesu\'n awtomatig.';

  @override
  String get adminLibEnablePhotos => 'Dangos lluniau';

  @override
  String get adminLibSaveLocalMetadata =>
      'Cadw gwaith celf yn y ffolderi cyfryngau';

  @override
  String get adminLibRefreshInterval => 'Adnewyddu metadata\'n awtomatig';

  @override
  String get adminLibRefreshNever => 'Byth';

  @override
  String get adminLibDefault => 'Rhagosodedig';

  @override
  String get adminLibDisplayTitle => 'Dangos';

  @override
  String get adminLibDisplaySection => 'Dangos y llyfrgell';

  @override
  String get adminLibFolderView =>
      'Dangos golwg ffolder i ddangos ffolderi cyfryngau plaen';

  @override
  String get adminLibSpecialsInSeasons =>
      'Dangos penodau arbennig o fewn y tymhorau y cawsant eu darlledu ynddynt';

  @override
  String get adminLibGroupMovies => 'Grwpio ffilmiau\'n gasgliadau';

  @override
  String get adminLibGroupShows => 'Grwpio sioeau\'n gasgliadau';

  @override
  String get adminLibExternalSuggestions =>
      'Dangos cynnwys allanol mewn awgrymiadau';

  @override
  String get adminLibDateAddedSection => 'Ymddygiad y dyddiad ychwanegu';

  @override
  String get adminLibDateAddedLabel => 'Defnyddio\'r dyddiad ychwanegu o';

  @override
  String get adminLibDateAddedImport =>
      'Y dyddiad y\'i sganiwyd i\'r llyfrgell';

  @override
  String get adminLibDateAddedFile => 'Y dyddiad y crëwyd y ffeil';

  @override
  String get adminLibMetadataTitle => 'Metadata a Delweddau';

  @override
  String get adminLibMetadataLangSection => 'Iaith fetadata ddewisol';

  @override
  String get adminLibChaptersSection => 'Penodau';

  @override
  String get adminLibDummyChapterDuration => 'Hyd penodau ffug (eiliadau)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Hyd y penodau a gynhyrchir ar gyfer cyfryngau heb rai. Gosodwch i 0 i\'w analluogi.';

  @override
  String get adminLibChapterImageResolution => 'Cydraniad delweddau penodau';

  @override
  String get adminLibNfoTitle => 'Gosodiadau NFO';

  @override
  String get adminLibNfoHelp =>
      'Mae metadata NFO yn gydnaws â Kodi a chleientiaid tebyg. Mae\'r gosodiadau\'n berthnasol i bob llyfrgell sy\'n cadw metadata NFO.';

  @override
  String get adminLibKodiUser =>
      'Y defnyddiwr y cedwir data gwylio ar ei gyfer mewn ffeiliau NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Cadw llwybrau delweddau o fewn ffeiliau NFO';

  @override
  String get adminLibPathSubstitution =>
      'Galluogi amnewid llwybrau ar gyfer llwybrau delweddau NFO';

  @override
  String get adminLibExtraThumbs =>
      'Copïo delweddau extrafanart i ffolder extrathumbs';

  @override
  String get adminLibNone => 'Dim';

  @override
  String adminLibRefreshDays(int days) {
    return '$days diwrnod';
  }

  @override
  String get adminLibEmbeddedTitles => 'Defnyddio teitlau mewnblanedig';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Defnyddio teitlau mewnblanedig ar gyfer ychwanegion';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Defnyddio gwybodaeth fewnblanedig am benodau';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Caniatáu isdeitlau mewnblanedig';

  @override
  String get adminLibEmbeddedAllowAll => 'Caniatáu pob un';

  @override
  String get adminLibEmbeddedAllowText => 'Testun yn unig';

  @override
  String get adminLibEmbeddedAllowImage => 'Delwedd yn unig';

  @override
  String get adminLibEmbeddedAllowNone => 'Dim';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Hepgor y lawrlwythiad os oes isdeitlau mewnblanedig yn bresennol';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Hepgor y lawrlwythiad os yw\'r trac sain yn cyfateb i iaith y lawrlwythiad';

  @override
  String get adminLibRequirePerfectMatch =>
      'Mynnu bod yr isdeitlau\'n cyfateb yn berffaith';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Cadw isdeitlau yn y ffolderi cyfryngau';

  @override
  String get adminLibChapterImageExtraction => 'Echdynnu delweddau penodau';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Echdynnu delweddau penodau yn ystod sgan y llyfrgell';

  @override
  String get adminLibTrickplayExtraction =>
      'Galluogi echdynnu delweddau Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Echdynnu delweddau Trickplay yn ystod sgan y llyfrgell';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Cadw delweddau Trickplay yn y ffolderi cyfryngau';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Uno cyfresi sydd wedi\'u gwasgaru ar draws sawl ffolder yn awtomatig';

  @override
  String get adminLibSeasonZeroName => 'Enw dangos tymor sero';

  @override
  String get adminLibLufsScan =>
      'Galluogi sgan LUFS ar gyfer normaleiddio sain';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Ffafrio\'r tag artistiaid ansafonol';

  @override
  String get adminLibAutoAddToCollection =>
      'Ychwanegu ffilmiau at gasgliadau\'n awtomatig';

  @override
  String get adminLibraryNameRequired => 'Mae angen enw\'r llyfrgell';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Wedi methu creu llyfrgell: $error';
  }

  @override
  String get adminLibraryName => 'Enw\'r Llyfrgell';

  @override
  String get adminSelectedPaths => 'Llwybrau a Ddewiswyd:';

  @override
  String get adminCreateLibrary => 'Creu Llyfrgell';

  @override
  String get paths => 'Llwybrau:';

  @override
  String get adminDisableUser => 'Analluogi Defnyddiwr';

  @override
  String get adminEnableUser => 'Galluogi Defnyddiwr';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Analluogi $name? Ni fyddant yn gallu mewngofnodi.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Galluogi $name? Byddant yn gallu mewngofnodi eto.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Defnyddiwr \"$name\" wedi\'i analluogi';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Defnyddiwr \"$name\" wedi\'i alluogi';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Wedi methu diweddaru polisi defnyddwyr: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Wedi methu llwytho defnyddwyr';

  @override
  String get adminSearchUsers => 'Chwilio defnyddwyr';

  @override
  String get adminEditUser => 'Golygu Defnyddiwr';

  @override
  String get adminAddUser => 'Ychwanegu Defnyddiwr';

  @override
  String adminUserCreateFailed(String error) {
    return 'Wedi methu â chreu defnyddiwr: $error';
  }

  @override
  String get adminCreateUser => 'Creu Defnyddiwr';

  @override
  String get adminPasswordOptional => 'Cyfrinair (dewisol)';

  @override
  String get adminUsernameRequired => 'Ni all enw defnyddiwr fod yn wag';

  @override
  String adminSaveFailed(String error) {
    return 'Wedi methu cadw: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Nid yw cyfrineiriau yn cyfateb';

  @override
  String adminFailed(String error) {
    return 'Wedi methu: $error';
  }

  @override
  String get adminUserLoadFailed => 'Wedi methu llwytho defnyddiwr';

  @override
  String get adminDeleteUser => 'Dileu Defnyddiwr';

  @override
  String get admin => 'Gweinyddol';

  @override
  String get adminFullAccessWarning =>
      'Mae gan weinyddwyr fynediad cyflawn i\'r gweinydd. Caniatâ gyda gofal.';

  @override
  String get administrator => 'Gweinyddwr';

  @override
  String get adminHiddenUser => 'Defnyddiwr cudd';

  @override
  String get adminAllowMediaPlayback => 'Caniatáu chwarae cyfryngau yn ôl';

  @override
  String get adminAllowAudioTranscoding => 'Caniatáu trawsgodio sain';

  @override
  String get adminAllowVideoTranscoding => 'Caniatáu trawsgodio fideo';

  @override
  String get adminAllowRemuxing => 'Caniatáu remuxing';

  @override
  String get adminForceRemoteTranscoding =>
      'Gorfodi trawsgodio ffynhonnell bell';

  @override
  String get adminAllowContentDownloading => 'Caniatáu lawrlwytho cynnwys';

  @override
  String get adminAllowPublicSharing => 'Caniatáu rhannu cyhoeddus';

  @override
  String get adminAllowRemoteControl =>
      'Caniatáu rheoli o bell o ddefnyddwyr eraill';

  @override
  String get adminAllowSharedDeviceControl => 'Caniatáu rheoli dyfais a rennir';

  @override
  String get adminAllowRemoteAccess => 'Caniatáu mynediad o bell';

  @override
  String get adminLeaveEmptyNoLimit => 'Gadael yn wag am ddim terfyn';

  @override
  String get adminMaxActiveSessions => 'Uchafswm sesiynau gweithredol';

  @override
  String get adminAllowLiveTvAccess => 'Caniatáu mynediad Live TV';

  @override
  String get adminAllowLiveTvManagement => 'Caniatáu rheoli Teledu Byw';

  @override
  String get adminAllowCollectionManagement => 'Caniatáu rheoli casgliadau';

  @override
  String get adminAllowSubtitleManagement => 'Caniatáu rheoli is-deitlau';

  @override
  String get adminAllowLyricManagement => 'Caniatáu rheoli telynegion';

  @override
  String get adminEnableAllLibraryAccess => 'Galluogi mynediad i bob llyfrgell';

  @override
  String get adminChangePassword => 'Newid Cyfrinair';

  @override
  String get adminNewPassword => 'Cyfrinair Newydd';

  @override
  String get adminConfirmPassword => 'Cadarnhau Cyfrinair';

  @override
  String get adminSetPassword => 'Gosod Cyfrinair';

  @override
  String get adminResetPassword => 'Ailosod Cyfrinair';

  @override
  String get adminPasswordReset => 'Ailosod cyfrinair';

  @override
  String get adminPasswordUpdated => 'Cyfrinair wedi\'i ddiweddaru';

  @override
  String get adminUserSettings => 'Gosodiadau Defnyddiwr';

  @override
  String get adminLibraryAccess => 'Mynediad Llyfrgell';

  @override
  String get adminEnableAllDevices => 'Galluogi mynediad i bob dyfais';

  @override
  String get adminEnableAllChannels => 'Galluogi mynediad i bob sianel';

  @override
  String get adminParentalControl => 'Rheolaeth Rieni';

  @override
  String get adminMaxParentalRating =>
      'Uchafswm y dosbarthiad oedran a ganiateir';

  @override
  String get adminMaxParentalRatingHint =>
      'Bydd cynnwys â dosbarthiad uwch yn cael ei guddio rhag y defnyddiwr hwn.';

  @override
  String get adminParentalRatingNone => 'Dim';

  @override
  String get adminBlockUnratedItems =>
      'Rhwystro eitemau heb wybodaeth ddosbarthu, neu â gwybodaeth annealladwy';

  @override
  String get adminUnratedBook => 'Llyfrau';

  @override
  String get adminUnratedChannelContent => 'Sianeli';

  @override
  String get adminUnratedLiveTvChannel => 'Teledu byw';

  @override
  String get adminUnratedMovie => 'Ffilmiau';

  @override
  String get adminUnratedMusic => 'Cerddoriaeth';

  @override
  String get adminUnratedTrailer => 'Rhaghysbysebion';

  @override
  String get adminUnratedSeries => 'Sioeau';

  @override
  String get adminAccessSchedules => 'Amserlenni Mynediad';

  @override
  String get adminAccessSchedulesHint =>
      'Caniatáu mynediad yn ystod yr amserau a drefnwyd isod yn unig. Caniateir mynediad drwy\'r dydd pan na fydd amserlen wedi\'i gosod.';

  @override
  String get adminAddSchedule => 'Ychwanegu Amserlen';

  @override
  String get adminScheduleDay => 'Diwrnod';

  @override
  String get adminScheduleStart => 'Dechrau';

  @override
  String get adminScheduleEnd => 'Diwedd';

  @override
  String get adminDayEveryday => 'Bob dydd';

  @override
  String get adminDayWeekday => 'Diwrnod gwaith';

  @override
  String get adminDayWeekend => 'Penwythnos';

  @override
  String get adminDaySunday => 'Dydd Sul';

  @override
  String get adminDayMonday => 'Dydd Llun';

  @override
  String get adminDayTuesday => 'Dydd Mawrth';

  @override
  String get adminDayWednesday => 'Dydd Mercher';

  @override
  String get adminDayThursday => 'Dydd Iau';

  @override
  String get adminDayFriday => 'Dydd Gwener';

  @override
  String get adminDaySaturday => 'Dydd Sadwrn';

  @override
  String get adminAllowedTags => 'Tagiau a ganiateir';

  @override
  String get adminAllowedTagsHint =>
      'Dim ond cynnwys â\'r tagiau hyn a ddangosir. Gadewch yn wag i ganiatáu pob un.';

  @override
  String get adminBlockedTags => 'Tagiau wedi\'u rhwystro';

  @override
  String get adminBlockedTagsHint =>
      'Mae cynnwys â\'r tagiau hyn yn cael ei guddio rhag y defnyddiwr hwn.';

  @override
  String get adminAddTag => 'Ychwanegu tag';

  @override
  String get adminAuthProvider => 'Darparwr dilysu';

  @override
  String get adminPasswordResetProvider => 'Darparwr ailosod cyfrinair';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Uchafswm y ceisiadau mewngofnodi aflwyddiannus cyn cloi allan';

  @override
  String get adminLoginAttemptsHint =>
      'Gosodwch i 0 ar gyfer y rhagosodiad, neu -1 i analluogi cloi allan.';

  @override
  String get adminSyncPlayAccess => 'Mynediad SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Caniatáu creu grwpiau ac ymuno â nhw';

  @override
  String get adminSyncPlayJoin => 'Caniatáu ymuno â grwpiau';

  @override
  String get adminSyncPlayNone => 'Dim mynediad';

  @override
  String get adminContentDeletionFolders => 'Caniatáu dileu cynnwys o';

  @override
  String get adminResetPasswordWarning =>
      'Bydd hyn yn dileu\'r cyfrinair. Bydd y defnyddiwr yn gallu mewngofnodi heb gyfrinair.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Dychwelodd y gweinydd HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Ydych chi\'n siŵr eich bod am ddileu $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Defnyddiwr \"$name\" wedi\'i ddileu';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Wedi methu dileu defnyddiwr: $error';
  }

  @override
  String get adminCreateApiKey => 'Creu Allwedd API';

  @override
  String get adminAppName => 'Enw ap';

  @override
  String get adminApiKeyCreated => 'Allwedd API wedi\'i chreu';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Allwedd wedi\'i chreu\'n llwyddiannus. Ni ddychwelodd y gweinydd y tocyn. Gwiriwch allweddi API gweinydd.';

  @override
  String get adminKeyCopied => 'Copïwyd yr allwedd i\'r clipfwrdd';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Wedi methu creu allwedd: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Tocyn allwedd ar goll o ymateb y gweinydd';

  @override
  String get adminRevokeApiKey => 'Diddymu Allwedd API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Diddymu allwedd ar gyfer $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Allwedd API wedi\'i dirymu';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Wedi methu â dirymu\'r allwedd: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Wedi methu llwytho allweddi API';

  @override
  String get adminApiKeysTitle => 'Allweddi API';

  @override
  String get adminCreateKey => 'Creu Allwedd';

  @override
  String get adminNoApiKeys => 'Ni chanfuwyd allweddi API';

  @override
  String get adminUnknownApp => 'Ap Anhysbys';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Tocyn: $token\\nCrëwyd: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Creu Copi Wrth Gefn';

  @override
  String get adminBackupDatabase => 'Cronfa ddata';

  @override
  String get adminBackupDatabaseAlways => 'Wedi\'i gynnwys bob amser';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Isdeitlau';

  @override
  String get adminBackupTrickplay => 'Delweddau Trickplay';

  @override
  String get adminCreatingBackup => 'Wrthi\'n creu copi wrth gefn…';

  @override
  String get adminBackupCreated => 'Crëwyd copi wrth gefn yn llwyddiannus';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Wedi methu creu copi wrth gefn: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Llwybr wrth gefn ar goll yn ymateb y gweinydd';

  @override
  String adminBackupManifest(String name) {
    return 'Maniffest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Wedi methu llwytho maniffest: $error';
  }

  @override
  String get adminConfirmRestore => 'Cadarnhau Adfer';

  @override
  String get adminRestoringBackup => 'Wrthi\'n adfer copi wrth gefn…';

  @override
  String adminRestoreFailed(String error) {
    return 'Wedi methu ag adfer copi wrth gefn: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Wedi methu llwytho copïau wrth gefn';

  @override
  String get adminCreateBackup => 'Creu copi wrth gefn';

  @override
  String get adminNoBackups => 'Heb ganfod copïau wrth gefn';

  @override
  String get adminViewDetails => 'Gweld Manylion';

  @override
  String get restore => 'Adfer';

  @override
  String get adminLogsLoadFailed => 'Wedi methu llwytho logiau gweinydd';

  @override
  String get adminNoLogFiles => 'Heb ganfod ffeiliau log';

  @override
  String get adminLogCopied => 'Copïwyd y log i\'r clipfwrdd';

  @override
  String get adminSaveLogFile => 'Cadw ffeil log';

  @override
  String adminSavedTo(String path) {
    return 'Wedi\'i gadw i $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Wedi methu cadw\'r ffeil: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Wedi methu llwytho $fileName';
  }

  @override
  String get adminSearchInLog => 'Chwilio mewn log';

  @override
  String get adminNoMatchingLines => 'Dim llinellau cyfatebol';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Wedi methu llwytho tasgau: $error';
  }

  @override
  String get adminNoScheduledTasks =>
      'Ni chanfuwyd unrhyw dasgau wedi\'u hamserlennu';

  @override
  String get adminNoTasksMatchFilter =>
      'Nid oes unrhyw dasgau yn cyfateb i\'r hidlydd cyfredol';

  @override
  String adminTaskStartFailed(String error) {
    return 'Wedi methu cychwyn tasg: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Wedi methu ag atal y dasg: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Wedi methu llwytho tasg: $error';
  }

  @override
  String get adminRunNow => 'Rhedwch Nawr';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Wedi methu cael gwared ar y sbardun: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Wedi methu ag ychwanegu sbardun: $error';
  }

  @override
  String get adminLastExecution => 'Dienyddiad Diweddaf';

  @override
  String get adminTriggers => 'Sbardunau';

  @override
  String get adminAddTrigger => 'Ychwanegu Sbardun';

  @override
  String get adminNoTriggers => 'Dim sbardunau wedi\'u ffurfweddu';

  @override
  String get adminTriggerType => 'Math Sbardun';

  @override
  String get adminNoLimit => 'Dim terfyn';

  @override
  String adminHours(String hours) {
    return '$hours awr(au)';
  }

  @override
  String get adminDayOfWeek => 'Diwrnod yr wythnos';

  @override
  String get adminSearchPlugins => 'Chwilio ategion…';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Wedi methu toglo ategyn: $error';
  }

  @override
  String get adminUninstallPlugin => 'Dadosod Ategyn';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Ydych chi\'n siŵr eich bod am ddadosod \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Wedi methu dadosod yr ategyn: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Wedi methu gosod pecyn: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Wedi methu gosod diweddariad: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Wedi methu llwytho ategion: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Nid oes unrhyw ategion yn cyfateb i\'ch chwiliad';

  @override
  String get adminNoPluginsInstalled => 'Dim ategion wedi\'u gosod';

  @override
  String adminInstallUpdate(String version) {
    return 'Gosod diweddariad (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Wedi methu llwytho\'r catalog: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Nid oes unrhyw becynnau yn cyfateb i\'ch chwiliad';

  @override
  String get adminNoPackagesAvailable => 'Dim pecynnau ar gael';

  @override
  String get adminExperimentalIntegration => 'Integreiddio Arbrofol';

  @override
  String get adminExperimentalWarning =>
      'Mae integreiddio gosodiadau ategyn yn dal i fod yn arbrofol. Mae\'n bosibl na fydd rhai tudalennau gosodiadau yn gywir.';

  @override
  String get continueAction => 'Parhewch';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'Bydd \"$name\" yn cael ei ddileu ar ôl ailgychwyn y gweinydd';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Wedi methu â dadosod: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Wrthi\'n diweddaru \"$name\" i v$version…';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Wedi methu llwytho ategyn: $error';
  }

  @override
  String get adminPluginNotFound => 'Heb ganfod yr ategyn';

  @override
  String adminPluginVersion(String version) {
    return 'Fersiwn $version';
  }

  @override
  String get adminEnablePlugin => 'Galluogi Ategyn';

  @override
  String get adminPluginSettingsPage => 'Tudalen gosodiadau ategyn';

  @override
  String get adminRevisionHistory => 'Hanes Adolygu';

  @override
  String get adminNoChangelog => 'Dim changelog ar gael.';

  @override
  String get adminRemoveRepository => 'Dileu Cadwrfa';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Ydych chi\'n siŵr eich bod am ddileu \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Wedi methu cadw ystorfeydd: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Wedi methu llwytho storfeydd: $error';
  }

  @override
  String get adminRepositoryNameHint => 'e.e. Stabl Jellyfin';

  @override
  String get adminRepositoryUrl => 'URL y storfa';

  @override
  String get adminAddEntry => 'Ychwanegu cofnod';

  @override
  String get adminInvalidUrl => 'URL annilys';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Methu llwytho gosodiadau\'r ategyn: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Methu agor $uri';
  }

  @override
  String get adminOpenInBrowser => 'Agor yn Porwr';

  @override
  String get adminOpenExternally => 'Agor yn allanol';

  @override
  String get adminGeneralSettings => 'Gosodiadau Cyffredinol';

  @override
  String get adminServerName => 'Enw gweinydd';

  @override
  String get adminPreferredMetadataCountry => 'Y wlad metadata a ffefrir';

  @override
  String get adminCachePath => 'Llwybr storfa';

  @override
  String get adminMetadataPath => 'Llwybr metadata';

  @override
  String get adminLibraryScanConcurrency => 'Llyfrgell sgan arian cyfred';

  @override
  String get adminParallelImageEncodingLimit =>
      'Terfyn amgodio delwedd gyfochrog';

  @override
  String get adminSlowResponseThreshold => 'Trothwy ymateb araf (ms)';

  @override
  String get adminBrandingLoadFailed => 'Wedi methu llwytho gosodiadau brandio';

  @override
  String get adminLoginDisclaimer => 'Ymwadiad mewngofnodi';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML wedi\'i arddangos o dan y ffurflen mewngofnodi';

  @override
  String get adminCustomCss => 'CSS personol';

  @override
  String get adminCustomCssHint =>
      'Cymhwyswyd CSS personol i\'r rhyngwyneb gwe';

  @override
  String get adminEnableSplashScreen => 'Galluogi sgrin sblash';

  @override
  String get adminStreamingLoadFailed =>
      'Wedi methu llwytho gosodiadau ffrydio';

  @override
  String get adminStreamingDescription =>
      'Gosod terfynau cyfradd didau ffrydio byd-eang ar gyfer cysylltiadau o bell.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Terfyn cyfradd didau cleient o bell (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Gadael yn wag neu 0 am anghyfyngedig';

  @override
  String get adminPlaybackLoadFailed =>
      'Wedi methu llwytho gosodiadau chwarae yn ôl';

  @override
  String get adminHardwareAcceleration => 'Cyflymiad caledwedd';

  @override
  String get adminVaapiDevice => 'dyfais VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Galluogi amgodio caledwedd';

  @override
  String get adminEnableHardwareDecoding =>
      'Galluogi dadgodio caledwedd ar gyfer:';

  @override
  String get adminEncodingThreads => 'Edau amgodio';

  @override
  String get adminAutomatic => '0 = awtomatig';

  @override
  String get adminTranscodingTempPath => 'Trawsgodio llwybr dros dro';

  @override
  String get adminEnableFallbackFont => 'Galluogi ffont wrth gefn';

  @override
  String get adminFallbackFontPath => 'Llwybr ffont wrth gefn';

  @override
  String get adminAllowSegmentDeletion => 'Caniatáu dileu segment';

  @override
  String get adminSegmentKeepSeconds => 'Cadw segment (eiliadau)';

  @override
  String get adminThrottleBuffering => 'Byffro throttle';

  @override
  String get adminTrickplayLoadFailed =>
      'Wedi methu llwytho gosodiadau trickplay';

  @override
  String get adminEnableHardwareAcceleration => 'Galluogi cyflymiad caledwedd';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Galluogi echdynnu ffrâm allweddol yn unig';

  @override
  String get adminKeyFrameSubtitle => 'Cywirdeb cyflymach ond is';

  @override
  String get adminScanBehavior => 'Sganio ymddygiad';

  @override
  String get adminProcessPriority => 'Blaenoriaeth proses';

  @override
  String get adminImageSettings => 'Gosodiadau Delwedd';

  @override
  String get adminIntervalMs => 'cyfwng (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Pa mor aml i ddal fframiau';

  @override
  String get adminWidthResolutions => 'Datrysiadau lled';

  @override
  String get adminTileWidth => 'Lled teils';

  @override
  String get adminTileHeight => 'Uchder teils';

  @override
  String get adminQualitySubtitle =>
      'Gwerthoedd is = ansawdd gwell, ffeiliau mwy';

  @override
  String get adminProcessThreads => 'edafedd proses';

  @override
  String get adminResumeLoadFailed =>
      'Wedi methu llwytho gosodiadau ailddechrau';

  @override
  String get adminResumeDescription =>
      'Ffurfweddu pryd y dylid marcio cynnwys wedi\'i chwarae\'n rhannol neu wedi\'i chwarae\'n llawn.';

  @override
  String get adminMinResumePercentage => 'Isafswm canran ailddechrau';

  @override
  String get adminMinResumeSubtitle =>
      'Rhaid chwarae cynnwys y tu hwnt i\'r ganran hon i arbed cynnydd';

  @override
  String get adminMaxResumePercentage => 'Canran ailddechrau uchaf';

  @override
  String get adminMaxResumeSubtitle =>
      'Ystyrir bod y cynnwys wedi\'i chwarae\'n llawn ar ôl y ganran hon';

  @override
  String get adminMinResumeDuration => 'Hyd ailddechrau lleiaf (eiliadau)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Ni ellir ailgodi eitemau sy\'n fyrrach na hyn';

  @override
  String get adminMinAudiobookResume =>
      'Isafswm canran ailddechrau llyfrau sain';

  @override
  String get adminMaxAudiobookResume =>
      'Uchafswm canran ailddechrau llyfrau sain';

  @override
  String get adminNetworkingLoadFailed =>
      'Wedi methu llwytho gosodiadau rhwydweithio';

  @override
  String get adminNetworkingWarning =>
      'Mae\'n bosibl y bydd angen ailgychwyn gweinydd ar gyfer newidiadau i osodiadau rhwydweithio.';

  @override
  String get adminEnableRemoteAccess => 'Galluogi mynediad o bell';

  @override
  String get ports => 'Porthladdoedd';

  @override
  String get adminHttpPort => 'Porth HTTP';

  @override
  String get adminHttpsPort => 'Porth HTTPS';

  @override
  String get adminPublicHttpsPort => 'Porthladd HTTPS cyhoeddus';

  @override
  String get adminBaseUrl => 'URL sylfaen';

  @override
  String get adminBaseUrlHint => 'e.e. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Galluogi HTTPS';

  @override
  String get adminLocalNetwork => 'Rhwydwaith Lleol';

  @override
  String get adminLocalNetworkAddresses => 'Cyfeiriadau rhwydwaith lleol';

  @override
  String get adminKnownProxies => 'Dirprwyon hysbys';

  @override
  String get adminRemoteIpFilter => 'Hidlo IP o Bell';

  @override
  String get adminRemoteIpFilterEntries => 'Hidlydd IP o bell';

  @override
  String get adminCertificatePath => 'Llwybr tystysgrif';

  @override
  String get whitelist => 'Rhestr wen';

  @override
  String get blacklist => 'Rhestr ddu';

  @override
  String get notSet => 'Heb ei osod';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Wedi methu llwytho metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'Adnewyddu Metadata';

  @override
  String get recursive => 'Atgyrchol';

  @override
  String get adminReplaceAllMetadata => 'Disodli\'r holl fetadata';

  @override
  String get adminMetadataRefreshRequested => 'Gofynnwyd am adnewyddu metadata';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Wedi methu ag adnewyddu metadata: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Ni chanfuwyd unrhyw barau o bell';

  @override
  String get adminRemoteResults => 'Canlyniadau o Bell';

  @override
  String get adminRemoteMetadataApplied => 'Cymhwyswyd metadata o bell';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Methodd chwiliad o bell: $error';
  }

  @override
  String get adminUpdateContentType => 'Diweddaru Math o Gynnwys';

  @override
  String get adminContentType => 'Math o gynnwys';

  @override
  String get adminContentTypeUpdated => 'Math o gynnwys wedi\'i ddiweddaru';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Wedi methu diweddaru\'r math o gynnwys: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Wedi methu llwytho golygydd metadata';

  @override
  String get adminNoPeopleEntries => 'Dim cofnodion pobl';

  @override
  String get adminNoExternalIds => 'Dim IDau allanol ar gael';

  @override
  String adminImageUpdated(String imageType) {
    return 'delwedd $imageType wedi\'i diweddaru';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Wedi methu llwytho delwedd: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Fformat delwedd heb ei gefnogi';

  @override
  String get adminImageReadFailed =>
      'Wedi methu darllen y ddelwedd a ddewiswyd';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType delwedd wedi\'i huwchlwytho';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Wedi methu uwchlwytho delwedd: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Dileu delwedd $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'delwedd $imageType wedi\'i dileu';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Wedi methu dileu delwedd: $error';
  }

  @override
  String get adminAllProviders => 'Pob darparwr';

  @override
  String get adminNoRemoteImages => 'Heb ganfod delweddau o bell';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Methwyd darganfod tiwniwr: $error';
  }

  @override
  String get adminTunerTypeM3u => 'Tiwniwr M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Ffeil neu URL';

  @override
  String get adminTunerIpAddress => 'Cyfeiriad IP y tiwniwr';

  @override
  String get adminTunerFriendlyName => 'Enw cyfeillgar';

  @override
  String get adminTunerUserAgent => 'Asiant defnyddiwr';

  @override
  String get adminTunerCount => 'Terfyn cysylltiadau ar yr un pryd';

  @override
  String get adminTunerCountHelp =>
      'Yr uchafswm o ffrydiau y mae\'r tiwniwr yn eu caniatáu ar yr un pryd. Gosodwch i 0 ar gyfer diderfyn.';

  @override
  String get adminTunerFallbackBitrate =>
      'Uchafswm cyfradd didau ffrydio wrth gefn';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Mewnforio sianeli ffefryn yn unig';

  @override
  String get adminTunerAllowHwTranscoding => 'Caniatáu trawsgodio caledwedd';

  @override
  String get adminTunerAllowFmp4 => 'Caniatáu\'r cynhwysydd trawsgodio fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Caniatáu rhannu ffrydiau';

  @override
  String get adminTunerEnableStreamLooping => 'Galluogi dolennu ffrydiau';

  @override
  String get adminTunerIgnoreDts => 'Anwybyddu DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Darllen y mewnbwn ar y gyfradd fframiau frodorol';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Ffeil neu URL';

  @override
  String get adminXmltvMoviePrefix => 'Rhagddodiad ffilmiau';

  @override
  String get adminXmltvMovieCategories => 'Categorïau ffilmiau';

  @override
  String get adminXmltvCategoriesHelp =>
      'Gwahanwch sawl categori â bar fertigol.';

  @override
  String get adminXmltvKidsCategories => 'Categorïau plant';

  @override
  String get adminXmltvNewsCategories => 'Categorïau newyddion';

  @override
  String get adminXmltvSportsCategories => 'Categorïau chwaraeon';

  @override
  String get adminSdUsername => 'Enw defnyddiwr';

  @override
  String get adminSdPassword => 'Cyfrinair';

  @override
  String get adminSdCountry => 'Gwlad';

  @override
  String get adminSdCountrySelect => 'Dewiswch wlad';

  @override
  String get adminSdPostalCode => 'Cod post';

  @override
  String get adminEnableAllTuners => 'Galluogi pob tiwniwr';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Wedi methu tynnu\'r tiwniwr: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Wedi methu dileu darparwr: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Llwybr recordio cyfres';

  @override
  String get adminMovieRecordingPath => 'Llwybr recordio ffilmiau';

  @override
  String get adminGuideDaysAuto => 'Awtomatig';

  @override
  String get adminRecordingPostProcessor => 'Llwybr y rhaglen ôl-brosesu';

  @override
  String get adminRecordingPostProcessorArgs => 'Ymresymiadau\'r ôl-broseswr';

  @override
  String get adminSaveRecordingNfo => 'Cadw metadata NFO recordiadau';

  @override
  String get adminSaveRecordingImages => 'Cadw delweddau recordiadau';

  @override
  String get adminLiveTvSectionPaths => 'Llwybrau recordio';

  @override
  String get adminLiveTvSectionPostProcessing => 'Ôl-brosesu';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Wedi methu cadw gosodiadau: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Wedi methu llwytho gweinyddiaeth Live TV';

  @override
  String get adminTunerDevices => 'Dyfeisiau Tiwniwr';

  @override
  String get adminNoTunerHosts => 'Dim gwesteiwr tiwniwr wedi\'i ffurfweddu';

  @override
  String get adminGuideProviders => 'Darparwyr Arweinwyr';

  @override
  String get adminGuideRefreshStarted => 'Dechreuwyd adnewyddu data\'r canllaw';

  @override
  String get adminGuideRefreshUnavailable =>
      'Nid yw\'r dasg adnewyddu\'r canllaw ar gael ar y gweinydd hwn.';

  @override
  String get adminNoListingProviders =>
      'Dim darparwyr rhestru wedi\'u ffurfweddu';

  @override
  String get adminSettingsSaved => 'Gosodiadau wedi\'u cadw';

  @override
  String get adminBackupsNotAvailable =>
      'Nid oes copïau wrth gefn ar gael ar y gosodiad gweinydd hwn.';

  @override
  String get adminRestoreWarning1 =>
      'Bydd adfer yn disodli POB data gweinydd presennol gyda\'r data wrth gefn.';

  @override
  String get adminRestoreWarning2 =>
      'Bydd gosodiadau gweinydd presennol, defnyddwyr, a data llyfrgell yn cael eu trosysgrifo.';

  @override
  String get adminRestoreWarning3 =>
      'Bydd y gweinydd yn ailgychwyn ar ôl ei adfer.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Adfer copi wrth gefn $name nawr?';
  }

  @override
  String get adminBackupsTitle => 'Copïau wrth gefn';

  @override
  String get adminUnknownDate => 'Dyddiad anhysbys';

  @override
  String get adminUnnamedBackup => 'Copi Wrth Gefn Dienw';

  @override
  String get adminApply => 'Gweithredu';

  @override
  String get adminLogsTitle => 'Logiau Gweinydd';

  @override
  String get adminLogsNewestFirst => 'Diweddaraf yn Gyntaf';

  @override
  String get adminLogsOldestFirst => 'Hynaf yn Gyntaf';

  @override
  String get adminLogsJustNow => 'Dim ond nawr';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m yn ôl';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h yn ôl';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d yn ôl';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Wedi methu llwytho $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count yn cyfateb';
  }

  @override
  String get adminLogViewerNoMatches => 'Dim llinellau cyfatebol';

  @override
  String get adminMetadataEditorTitle => 'Golygydd Metadata';

  @override
  String get adminMetadataIdentify => 'Adnabod';

  @override
  String get adminMetadataType => 'Math';

  @override
  String get adminMetadataDetails => 'Manylion';

  @override
  String get adminMetadataExternalIds => 'IDau allanol';

  @override
  String get adminMetadataImages => 'Delweddau';

  @override
  String get adminMetadataFieldTitle => 'Teitl';

  @override
  String get adminMetadataFieldSortTitle => 'Teitl didoli';

  @override
  String get adminMetadataFieldOriginalTitle => 'Teitl gwreiddiol';

  @override
  String get adminMetadataFieldPremiereDate => 'Dyddiad premiere (BBBB-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Dyddiad gorffen (BBBB-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Blwyddyn gynhyrchu';

  @override
  String get adminMetadataFieldOfficialRating => 'Sgôr swyddogol';

  @override
  String get adminMetadataFieldCommunityRating => 'Sgôr gymunedol';

  @override
  String get adminMetadataFieldCriticRating => 'Gradd feirniadol';

  @override
  String get adminMetadataFieldCustomRating => 'Graddfa gyfaddas';

  @override
  String get adminMetadataFieldTagline => 'Slogan';

  @override
  String get adminMetadataFieldOverview => 'Trosolwg';

  @override
  String get adminMetadataFieldDisplayOrder => 'Trefn arddangos';

  @override
  String get adminMetadataDisplayOrderAired => 'Darlledwyd';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Dyddiad darlledu gwreiddiol';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absoliwt';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digidol';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Arc stori';

  @override
  String get adminMetadataDisplayOrderProduction => 'Cynhyrchiad';

  @override
  String get adminMetadataDisplayOrderTv => 'teledu';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Amgen';

  @override
  String get adminMetadataDisplayOrderRegional => 'Rhanbarthol';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'DVD amgen';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Dyddiad addasu';

  @override
  String get adminMetadataDisplayOrderSortName => 'Enw trefnu';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Dyddiad rhyddhau';

  @override
  String get adminMetadataSettings => 'Gosodiadau Metadata';

  @override
  String get adminMetadataDownloadLanguage => 'Iaith lawrlwytho a ffefrir';

  @override
  String get adminMetadataCountryRegion => 'Gwlad/Rhanbarth';

  @override
  String get adminMetadataInheritHelp =>
      'Gadewch hwn ar Rhagosodedig i etifeddu\'r gosodiad o eitem riant, neu o ragosodiad y gweinydd.';

  @override
  String get adminMetadataField3DFormat => 'Fformat 3D';

  @override
  String get adminMetadataPersonKindActor => 'Actor';

  @override
  String get adminMetadataPersonKindDirector => 'Cyfarwyddwr';

  @override
  String get adminMetadataPersonKindComposer => 'Cyfansoddwr';

  @override
  String get adminMetadataPersonKindWriter => 'Awdur';

  @override
  String get adminMetadataPersonKindGuestStar => 'Seren wadd';

  @override
  String get adminMetadataPersonKindProducer => 'Cynhyrchydd';

  @override
  String get adminMetadataPersonKindConductor => 'Arweinydd';

  @override
  String get adminMetadataPersonKindLyricist => 'Awdur geiriau';

  @override
  String get adminMetadataPersonKindArranger => 'Trefnydd';

  @override
  String get adminMetadataPersonKindEngineer => 'Peiriannydd';

  @override
  String get adminMetadataPersonKindMixer => 'Cymysgwr';

  @override
  String get adminMetadataPersonKindRemixer => 'Ailgymysgwr';

  @override
  String get adminMetadataPersonKindCreator => 'Creawdwr';

  @override
  String get adminMetadataPersonKindArtist => 'Artist';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Artist albwm';

  @override
  String get adminMetadataPersonKindAuthor => 'Awdur';

  @override
  String get adminMetadataPersonKindIllustrator => 'Darlunydd';

  @override
  String get adminMetadataPersonKindPenciller => 'Arlunydd pensil';

  @override
  String get adminMetadataPersonKindInker => 'Arlunydd inc';

  @override
  String get adminMetadataPersonKindColorist => 'Lliwiwr';

  @override
  String get adminMetadataPersonKindLetterer => 'Llythrennydd';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Arlunydd clawr';

  @override
  String get adminMetadataPersonKindEditor => 'Golygydd';

  @override
  String get adminMetadataPersonKindTranslator => 'Cyfieithydd';

  @override
  String get adminMetadataPersonKindNarrator => 'Adroddwr';

  @override
  String get adminMetadataAirDays => 'Diwrnodau darlledu';

  @override
  String get adminMetadataLockItem =>
      'Cloi\'r eitem hon i atal newidiadau metadata yn y dyfodol';

  @override
  String get adminMetadataEnabledFields => 'Meysydd wedi\'u Galluogi';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Tynnwch y tic o faes i\'w gloi ac atal ei ddata rhag cael ei newid.';

  @override
  String get adminMetadataLockFieldName => 'Enw';

  @override
  String get adminMetadataLockFieldOverview => 'Trosolwg';

  @override
  String get adminMetadataLockFieldGenres => 'Genres';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Graddfa oedran';

  @override
  String get adminMetadataLockFieldCast => 'Pobl';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Lleoliadau cynhyrchu';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Man geni';

  @override
  String get adminMetadataLockFieldRuntime => 'Amser rhedeg';

  @override
  String get adminMetadataLockFieldStudios => 'Stiwdios';

  @override
  String get adminMetadataLockFieldTags => 'Tagiau';

  @override
  String get adminMetadataGenres => 'Genres';

  @override
  String get adminMetadataTags => 'Tagiau';

  @override
  String get adminMetadataStudios => 'Stiwdios';

  @override
  String get adminMetadataPeople => 'Pobl';

  @override
  String get adminMetadataAddGenre => 'Ychwanegu genre';

  @override
  String get adminMetadataAddTag => 'Ychwanegu tag';

  @override
  String get adminMetadataAddStudio => 'Ychwanegu stiwdio';

  @override
  String get adminMetadataAddPerson => 'Ychwanegu Person';

  @override
  String get adminMetadataEditPerson => 'Golygu Person';

  @override
  String get adminMetadataRole => 'Rôl';

  @override
  String get adminMetadataImagePrimary => 'Cynradd';

  @override
  String get adminMetadataImageBackdrop => 'Cefndir';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Baner';

  @override
  String get adminMetadataImageThumb => 'Bawd';

  @override
  String get adminMetadataProvider => 'Darparwr';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'delwedd $imageType wedi\'i diweddaru';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType delwedd wedi\'i huwchlwytho';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'delwedd $imageType wedi\'i dileu';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Wedi methu llwytho delwedd: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Wedi methu darllen y ddelwedd a ddewiswyd';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Wedi methu uwchlwytho delwedd: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Dileu delwedd $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Mae hyn yn tynnu\'r ddelwedd gyfredol o\'r eitem.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Wedi methu dileu delwedd: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Dewiswch ddelwedd $imageType';
  }

  @override
  String get adminMetadataUpload => 'Llwytho i fyny';

  @override
  String get adminMetadataUpdate => 'Diweddariad';

  @override
  String get adminMetadataRemoteImage => 'Delwedd o bell';

  @override
  String get adminPluginsInstalled => 'Wedi\'i osod';

  @override
  String get adminPluginsCatalog => 'Catalog';

  @override
  String get adminPluginsActive => 'Actif';

  @override
  String get adminPluginsRestart => 'Ailgychwyn';

  @override
  String get adminPluginsRestartRequired => 'Mae angen ailgychwyn';

  @override
  String get adminPluginsNoSearchResults =>
      'Nid oes unrhyw ategion yn cyfateb i\'ch chwiliad';

  @override
  String get adminPluginsNoneInstalled => 'Dim ategion wedi\'u gosod';

  @override
  String get adminPluginsNoneActive => 'Dim ategion actif';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Dim ategion sydd angen ailgychwyn y gweinydd';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Diweddariad ar gael: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Diweddariad ar gael';

  @override
  String get adminPluginsPendingRemoval =>
      'Yn aros i gael ei dynnu ar ôl ailgychwyn';

  @override
  String get adminPluginsChangesPending => 'Newidiadau wrth aros am ailgychwyn';

  @override
  String get adminPluginsEnable => 'Galluogi';

  @override
  String get adminPluginsDisable => 'Analluogi';

  @override
  String get adminPluginsInstallUpdate => 'Gosod diweddariad';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Gosod diweddariad (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Nid oes unrhyw becynnau yn cyfateb i\'ch chwiliad';

  @override
  String get adminPluginsCatalogEmpty => 'Dim pecynnau ar gael';

  @override
  String adminPluginsInstalling(String name) {
    return 'Mae \"$name\" yn cael ei osod…';
  }

  @override
  String get adminPluginDetailExperimental => 'Integreiddio Arbrofol';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Mae integreiddio gosodiadau ategyn yn dal i fod yn arbrofol. Mae\'n bosibl na fydd rhai meysydd neu gynlluniau yn gywir eto.';

  @override
  String get adminPluginDetailToggle404 =>
      'Wedi methu toglo ategyn. Ni allai\'r gweinydd ddod o hyd i\'r fersiwn ategyn hwn. Ceisiwch adnewyddu ategion, yna ceisiwch eto.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Wedi methu toglo ategyn. Gwiriwch logiau gweinyddwyr am fanylion.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Gosodiadau';
  }

  @override
  String get adminPluginDetailDetails => 'Manylion';

  @override
  String get adminPluginDetailDeveloper => 'Datblygwr';

  @override
  String get adminPluginDetailRepository => 'Ystorfa';

  @override
  String get adminPluginDetailBundled => 'Wedi\'i bwndelu';

  @override
  String get adminPluginDetailEnablePlugin => 'Galluogi Ategyn';

  @override
  String get adminPluginDetailRestartRequired =>
      'Mae angen ailgychwyn gweinydd er mwyn i\'r newidiadau ddod i rym.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Bydd yr ategyn hwn yn cael ei dynnu ar ôl ailgychwyn y gweinydd.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Mae\'r ategyn hwn wedi camweithio ac efallai na fydd yn gweithio\'n gywir.';

  @override
  String get adminPluginDetailNotSupported =>
      'Nid yw fersiwn cyfredol y gweinydd yn cefnogi\'r ategyn hwn.';

  @override
  String get adminPluginDetailSuperseded =>
      'Mae\'r ategyn hwn wedi\'i ddisodli gan fersiwn mwy diweddar.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Wedi methu llwytho storfeydd: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Dileu Cadwrfa';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Ydych chi\'n siŵr eich bod am ddileu \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Tynnu';

  @override
  String adminReposSaveFailed(String error) {
    return 'Wedi methu cadw ystorfeydd: $error';
  }

  @override
  String get adminReposEmpty => 'Dim cadwrfeydd wedi\'u ffurfweddu';

  @override
  String get adminReposEmptySubtitle =>
      'Ychwanegu ystorfa i bori\'r ategion sydd ar gael';

  @override
  String get adminReposUnnamed => '(dienw)';

  @override
  String get adminReposEditTitle => 'Golygu Cadwrfa';

  @override
  String get adminReposAddTitle => 'Ychwanegu Cadwrfa';

  @override
  String get adminReposUrl => 'URL y storfa';

  @override
  String get adminReposNameHint => 'e.e. Stabl Jellyfin';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL annilys';

  @override
  String get adminGeneralSettingsTitle => 'Gosodiadau Cyffredinol';

  @override
  String get adminGeneralMetadataLanguage => 'Dewis iaith metadata';

  @override
  String get adminGeneralMetadataLanguageHint => 'e.e. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Y wlad metadata a ffefrir';

  @override
  String get adminGeneralMetadataCountryHint => 'e.e. Unol Daleithiau, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Llyfrgell sgan arian cyfred';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Terfyn amgodio delwedd gyfochrog';

  @override
  String get adminUnknownError => 'Gwall anhysbys';

  @override
  String get adminBrowse => 'Pori';

  @override
  String get adminCloseBrowser => 'Cau porwr';

  @override
  String get adminNetworkingTitle => 'Rhwydweithio';

  @override
  String get adminNetworkingRestartWarning =>
      'Mae\'n bosibl y bydd angen ailgychwyn gweinydd ar gyfer newidiadau i osodiadau rhwydweithio.';

  @override
  String get adminNetworkingEnableHttps => 'Galluogi HTTPS';

  @override
  String get adminNetworkingAddressHint => 'e.e. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Dirprwyon hysbys';

  @override
  String get adminNetworkingProxyHint => 'e.e. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Rhestr wen';

  @override
  String get adminNetworkingBlacklist => 'Rhestr ddu';

  @override
  String get adminNetworkingAddEntry => 'Ychwanegu cofnod';

  @override
  String get adminBrandingTitle => 'Brandio';

  @override
  String get adminBrandingLoginDisclaimer => 'Ymwadiad mewngofnodi';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML wedi\'i arddangos o dan y ffurflen mewngofnodi';

  @override
  String get adminBrandingCustomCss => 'CSS personol';

  @override
  String get adminBrandingCustomCssHint =>
      'Cymhwyswyd CSS personol i\'r rhyngwyneb gwe';

  @override
  String get adminBrandingEnableSplash => 'Galluogi sgrin sblash';

  @override
  String get adminBrandingSplashUpload => 'Uwchlwytho delwedd';

  @override
  String get adminBrandingSplashUploaded => 'Sgrin gychwyn wedi\'i diweddaru';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Wedi methu uwchlwytho\'r sgrin gychwyn';

  @override
  String get adminBrandingSplashDeleted => 'Sgrin gychwyn wedi\'i thynnu';

  @override
  String get adminBrandingNoSplash => 'Dim sgrin gychwyn bersonol';

  @override
  String get adminPlaybackHwAccel => 'Cyflymiad Caledwedd';

  @override
  String get adminPlaybackHwAccelLabel => 'Cyflymiad caledwedd';

  @override
  String get adminPlaybackEnableHwEncoding => 'Galluogi amgodio caledwedd';

  @override
  String get adminPlaybackQsvDevice => 'Dyfais QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Galluogi\'r dadgodiwr NVDEC gwell';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Ffafrio dadgodiwr caledwedd brodorol y system';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Dadgodio HEVC 10-did';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Dadgodio VP9 10-did';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'Dadgodio HEVC RExt 8/10-did';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'Dadgodio HEVC RExt 12-did';

  @override
  String get adminPlaybackHwEncodingSection => 'Amgodio caledwedd';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Caniatáu amgodio HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Caniatáu amgodio AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Galluogi amgodiwr H.264 pŵer isel Intel';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Galluogi amgodiwr HEVC pŵer isel Intel';

  @override
  String get adminPlaybackToneMapping => 'Mapio Tôn';

  @override
  String get adminPlaybackEnableTonemapping => 'Galluogi mapio tôn';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Galluogi mapio tôn VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Galluogi mapio tôn VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algorithm mapio tôn';

  @override
  String get adminPlaybackTonemappingMode => 'Modd mapio tôn';

  @override
  String get adminPlaybackTonemappingRange => 'Ystod mapio tôn';

  @override
  String get adminPlaybackTonemappingDesat => 'Dadddirlawnder mapio tôn';

  @override
  String get adminPlaybackTonemappingPeak => 'Brig mapio tôn';

  @override
  String get adminPlaybackTonemappingParam => 'Paramedr mapio tôn';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Disgleirdeb mapio tôn VPP';

  @override
  String get adminPlaybackVppTonemappingContrast => 'Cyferbyniad mapio tôn VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Rhagosodiad yr amgodiwr';

  @override
  String get adminPlaybackH264Crf => 'CRF amgodio H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF amgodio H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Dull dadgydblethu';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Dyblu\'r gyfradd fframiau wrth ddadgydblethu';

  @override
  String get adminPlaybackAudioSection => 'Sain';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'Galluogi amgodio VBR ar gyfer sain';

  @override
  String get adminPlaybackDownmixBoost => 'Hwb cymysgu sain i lawr';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algorithm cymysgu stereo i lawr';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Uchafswm maint y ciw muxio';

  @override
  String get adminPlaybackAutoOption => 'Awto';

  @override
  String get adminPlaybackEncoding => 'Amgodio';

  @override
  String get adminPlaybackEncodingThreads => 'Edau amgodio';

  @override
  String get adminPlaybackFallbackFont => 'Galluogi ffont wrth gefn';

  @override
  String get adminPlaybackFallbackFontPath => 'Llwybr ffont wrth gefn';

  @override
  String get adminPlaybackStreaming => 'Ffrydio';

  @override
  String get adminResumeVideo => 'Fideo';

  @override
  String get adminResumeAudiobooks => 'Llyfrau llafar';

  @override
  String get adminStreamingBitrateLimit =>
      'Terfyn cyfradd didau cleient o bell (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Gadael yn wag neu 0 am anghyfyngedig';

  @override
  String get adminTrickplayHwAccel => 'Galluogi cyflymiad caledwedd';

  @override
  String get adminTrickplayHwEncoding => 'Galluogi amgodio caledwedd';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Galluogi echdynnu ffrâm allweddol yn unig';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'Cywirdeb cyflymach ond is';

  @override
  String get adminTrickplayNonBlocking => 'Di-rwystro';

  @override
  String get adminTrickplayBlocking => 'Blocio';

  @override
  String get adminTrickplayPriorityHigh => 'Uchel';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Uwchben Normal';

  @override
  String get adminTrickplayPriorityNormal => 'Arferol';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Islaw Normal';

  @override
  String get adminTrickplayPriorityIdle => 'Segur';

  @override
  String get adminTrickplayImageSettings => 'Gosodiadau Delwedd';

  @override
  String get adminTrickplayInterval => 'cyfwng (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Pa mor aml i ddal fframiau';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Lled picsel wedi\'u gwahanu gan goma (e.e. 320)';

  @override
  String get adminTrickplayQuality => 'Ansawdd';

  @override
  String get adminTrickplayQScale => 'Graddfa ansawdd';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Gwerthoedd is = ansawdd gwell, ffeiliau mwy';

  @override
  String get adminTrickplayJpegQuality => 'Ansawdd JPEG';

  @override
  String get adminTrickplayProcessing => 'Prosesu';

  @override
  String get adminTasksEmpty =>
      'Ni chanfuwyd unrhyw dasgau wedi\'u hamserlennu';

  @override
  String get adminTasksNoFilterMatch =>
      'Nid oes unrhyw dasgau yn cyfateb i\'r hidlydd cyfredol';

  @override
  String get adminTaskCancelling => 'Wrthi\'n canslo…';

  @override
  String get adminTaskRunning => 'Yn rhedeg…';

  @override
  String get adminTaskNeverRun => 'Peidiwch byth â rhedeg';

  @override
  String get adminTaskStop => 'Stopio';

  @override
  String get adminRunningTasks => 'Tasgau\'n Rhedeg';

  @override
  String get adminTaskRun => 'Rhedeg';

  @override
  String get adminTaskDetailLastExecution => 'Dienyddiad Diweddaf';

  @override
  String get adminTaskDetailStarted => 'Dechreuwyd';

  @override
  String get adminTaskDetailEnded => 'Wedi dod i ben';

  @override
  String get adminTaskDetailDuration => 'Hyd';

  @override
  String get adminTaskDetailErrorLabel => 'Gwall:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Bob dydd yn $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Pob $day yn $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Wrth gychwyn cais';

  @override
  String get adminTaskTriggerTypeDaily => 'Dyddiol';

  @override
  String get adminTaskTriggerTypeWeekly => 'Wythnosol';

  @override
  String get adminTaskTriggerTypeInterval => 'Ar egwyl';

  @override
  String get adminTaskTriggerIntervalLabel => 'Cyfwng';

  @override
  String get adminTaskTriggerEveryHour => 'Bob awr';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count awr',
      zero: '$count o oriau',
      one: '1 awr',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Amser';

  @override
  String get adminActivityJustNow => 'Dim ond nawr';

  @override
  String get adminActivityLastHour => 'Awr olaf';

  @override
  String get adminActivityToday => 'Heddiw';

  @override
  String get adminActivityYesterday => 'Ddoe';

  @override
  String get adminActivityOlder => 'Hynach';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d yn ôl';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h yn ôl';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m yn ôl';
  }

  @override
  String get adminActivityNow => 'yn awr';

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
    return '${days}d';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Ffurfweddu cynhyrchu delwedd trickplay ar gyfer ceisio rhagolwg mân-luniau.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Porthladd HTTPS cyhoeddus';

  @override
  String get adminNetworkingBaseUrl => 'URL sylfaen';

  @override
  String get adminNetworkingBaseUrlHint => 'e.e. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Porth HTTP cyhoeddus';

  @override
  String get adminNetworkingRequireHttps => 'Mynnu HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Ailgyfeirio pob cais o bell i HTTPS. Nid yw\'n cael unrhyw effaith os nad oes gan y gweinydd dystysgrif ddilys.';

  @override
  String get adminNetworkingCertPassword => 'Cyfrinair y dystysgrif';

  @override
  String get adminNetworkingEnableIpv4 => 'Galluogi IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Galluogi IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Rhwydweithiau LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Hidlydd IP o bell';

  @override
  String get adminPlaybackVaapiDevice => 'dyfais VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = awtomatig';

  @override
  String get adminPlaybackTranscodeTempPath => 'Trawsgodio llwybr dros dro';

  @override
  String get adminPlaybackSegmentDeletion => 'Caniatáu dileu segment';

  @override
  String get adminPlaybackSegmentKeep => 'Cadw segment (eiliadau)';

  @override
  String get adminPlaybackThrottleBuffering => 'Byffro throttle';

  @override
  String get adminPlaybackThrottleDelay => 'Oedi cyn cyfyngu (eiliadau)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Caniatáu echdynnu isdeitlau ar y pryd';

  @override
  String get adminResumeMinPct => 'Isafswm canran ailddechrau';

  @override
  String get adminResumeMinPctSubtitle =>
      'Rhaid chwarae cynnwys y tu hwnt i\'r ganran hon i arbed cynnydd';

  @override
  String get adminResumeMaxPct => 'Canran ailddechrau uchaf';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Ystyrir bod y cynnwys wedi\'i chwarae\'n llawn ar ôl y ganran hon';

  @override
  String get adminResumeMinDuration => 'Hyd ailddechrau lleiaf (eiliadau)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Ni ellir ailgodi eitemau sy\'n fyrrach na hyn';

  @override
  String get adminTrickplayScanBehavior => 'Sganio ymddygiad';

  @override
  String get adminTrickplayProcessPriority => 'Blaenoriaeth proses';

  @override
  String get adminTrickplayTileWidth => 'Lled teils';

  @override
  String get adminTrickplayTileHeight => 'Uchder teils';

  @override
  String get adminTrickplayProcessThreads => 'edafedd proses';

  @override
  String get adminTrickplayWidthResolutions => 'Datrysiadau lled';

  @override
  String get adminMetadataDefault => 'Diofyn';

  @override
  String get adminMetadataContentTypeUpdated =>
      'Math o gynnwys wedi\'i ddiweddaru';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Wedi methu diweddaru\'r math o gynnwys: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Trothwy ymateb araf (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Galluogi rhybuddion ymateb araf';

  @override
  String get adminGeneralQuickConnect => 'Galluogi Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Gweinydd';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Llwybrau';

  @override
  String get adminGeneralSectionPerformance => 'Perfformiad';

  @override
  String get adminGeneralCachePath => 'Llwybr storfa';

  @override
  String get adminGeneralMetadataPath => 'Llwybr metadata';

  @override
  String get adminGeneralServerName => 'Enw gweinydd';

  @override
  String get adminGeneralDisplayLanguage => 'Iaith ddangos ddewisol';

  @override
  String get adminSettingsLoadFailed => 'Wedi methu llwytho gosodiadau';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Wedi methu diweddaru mapiau: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Terfyn amser: $duration';
  }

  @override
  String get folders => 'Ffolderi';

  @override
  String get libraries => 'Llyfrgelloedd';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'Analluogwyd SyncPlay';

  @override
  String get syncPlayDisabledMessage =>
      'Galluogi SyncPlay mewn Gosodiadau i ddefnyddio chwarae cydamserol.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Gweinydd heb ei gefnogi';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'Mae angen gweinydd Jellyfin ar SyncPlay. Nid yw\'r gweinydd presennol yn ei gefnogi.';

  @override
  String get syncPlayGroupFallbackName => 'Grŵp SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Grŵp SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# cyfranogwr',
      many: '# chyfranogwr',
      few: '# chyfranogwr',
      two: '# gyfranogwr',
      zero: '# o gyfranogwyr',
      one: '# cyfranogwr',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Anwybyddu aros';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Peidiwch â dal y grŵp i fyny tra bod y ddyfais hon yn clustogi';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Parhau yn lleol heb aros am aelodau araf';

  @override
  String get syncPlayRepeat => 'Ailadrodd';

  @override
  String get syncPlayRepeatSubtitle => 'Ailchwarae un eitem neu\'r ciw cyfan';

  @override
  String get syncPlayRepeatOne => 'Un';

  @override
  String get syncPlayShuffleSubtitle => 'Chwarae\'r ciw mewn trefn neu ar hap';

  @override
  String get syncPlayShuffleModeShuffled => 'Wedi\'i gymysgu';

  @override
  String get syncPlayShuffleModeSorted => 'Wedi\'i drefnu';

  @override
  String get syncPlayParticipantYou => 'Chi';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'dim yn y ciw eto';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Gall eraill ymuno o\'u sgrin SyncPlay tra bod y grŵp hwn yn bodoli.';

  @override
  String get syncPlaySyncCurrentQueue => 'Cysoni ciw chwarae cyfredol';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Gosodwch yr hyn sy\'n chwarae\'n lleol yn lle\'r ciw grŵp';

  @override
  String get syncPlayLeaveGroup => 'Gadael y grŵp';

  @override
  String get syncPlayGroupQueue => 'Ciw grŵp';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Eitem $index';
  }

  @override
  String get syncPlayPlayNow => 'Chwarae nawr';

  @override
  String get syncPlayCreateNewGroup => 'Creu grŵp newydd';

  @override
  String get syncPlayCreateGroupSubtitle => 'Gwyliwch gyda phawb sy\'n ymuno';

  @override
  String get syncPlayGroupName => 'Enw grŵp';

  @override
  String get syncPlayDefaultGroupName => 'Fy Ngrŵp SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Creu grŵp';

  @override
  String get syncPlayAvailableGroups => 'Grwpiau sydd ar gael';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Grwpiau ar gael · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Dim grwpiau ar gael';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Bydd grwpiau y mae pobl eraill yn eu creu ar y gweinydd hwn yn ymddangos yma.';

  @override
  String get syncPlayJoinGroupQuestion => 'Ymuno â grŵp SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Mae\'n bosibl y bydd ymuno â grŵp SyncPlay yn disodli eich ciw chwarae presennol. Parhau?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Gall ymuno â grŵp ddisodli eich ciw chwarae presennol.';

  @override
  String get syncPlayJoin => 'Ymuno';

  @override
  String get syncPlayStateIdle => 'Segur';

  @override
  String get syncPlayStateWaiting => 'Aros';

  @override
  String get syncPlayStatePaused => 'Wedi seibio';

  @override
  String get syncPlayStatePlaying => 'Chwarae';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return 'Ymunodd $userName â grŵp SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return 'Gadawodd $userName grŵp SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Gwrthodwyd mynediad SyncPlay';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Nid oes gennych fynediad i un neu fwy o eitemau yn y grŵp SyncPlay hwn. Gofynnwch i berchennog y grŵp wirio caniatadau llyfrgell neu ddewis ciw gwahanol.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Wrthi\'n cysoni chwarae yn ôl i $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Nid yw chwiliad llais ar gael.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Methiant Chwarae Uniongyrchol Dolby Vision';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Methodd chwarae uniongyrchol â dechrau ar gyfer y ffrwd Dolby Vision hon. Ailgeisio defnyddio trawsgôd gweinydd?';

  @override
  String get retryWithTranscode => 'Rhowch gynnig arall arni gyda thrawsgod';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Heb ei Gefnogi';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Ni all y ddyfais hon ddadgodio cynnwys Dolby Vision yn uniongyrchol. Defnyddiwch HDR10 wrth gefn neu gofynnwch am drawsgodio gweinydd.';

  @override
  String get rememberMyChoice => 'Cofiwch fy newis';

  @override
  String get playHdr10Fallback => 'Chwarae HDR10 wrth gefn';

  @override
  String get requestTranscode => 'Gofyn am drawsgod';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# rhes wedi\'u darganfod',
      two: '# res wedi\'u darganfod',
      zero: '# o resi wedi\'u darganfod',
      one: '# rhes wedi\'i darganfod',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Gwel Pawb';

  @override
  String get noItems => 'Dim eitemau';

  @override
  String get switchUser => 'Newid Defnyddiwr';

  @override
  String get remoteControl => 'Rheolaeth Anghysbell';

  @override
  String get mediaBarLoading => 'Wrthi\'n llwytho bar cyfryngau…';

  @override
  String get mediaBarError => 'Methodd bar cyfryngau llwytho';

  @override
  String get offlineServerUnavailable =>
      'Wedi\'i gysylltu â\'r rhyngrwyd, ond nid yw\'r gweinydd presennol ar gael.';

  @override
  String get offlineNoInternet =>
      'Rydych chi all-lein. Dim ond cynnwys wedi\'i lawrlwytho sydd ar gael.';

  @override
  String get offlineFileNotAvailable => 'Ffeil ddim ar gael';

  @override
  String get offlineSwitchServer => 'Newid Gweinydd';

  @override
  String get offlineSavedMedia => 'Cyfryngau wedi\'u Cadw';

  @override
  String get offlineBannerTitle => 'Rydych chi all-lein';

  @override
  String get offlineBannerSubtitle => 'Yn dangos eich lawrlwythiadau';

  @override
  String get serverUnreachableBannerTitle => 'Methu cyrraedd eich gweinydd';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Yn chwarae o\'ch lawrlwythiadau nes iddo ddod yn ôl';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => '_ARB_TERM_0__';

  @override
  String get castRemotePlayback => 'Chwarae o Bell';

  @override
  String castControlFailed(String error) {
    return 'Methodd rheolaeth cast: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Rheolaethau';
  }

  @override
  String get castDeviceVolume => 'Cyfrol Dyfais';

  @override
  String get castVolumeUnavailable => 'Ddim ar gael';

  @override
  String castStopKind(String kind) {
    return 'Stopiwch $kind';
  }

  @override
  String get audioLabel => 'Sain';

  @override
  String get subtitlesLabel => 'Isdeitlau';

  @override
  String get pinConfirmTitle => 'Cadarnhau PIN';

  @override
  String get pinSetTitle => 'Gosod PIN';

  @override
  String get pinEnterTitle => 'Rhowch PIN';

  @override
  String get pinReenterToConfirm => 'Rhowch eich PIN eto i gadarnhau';

  @override
  String pinEnterNDigit(int length) {
    return 'Rhowch PIN $length-digid';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Rhowch eich PIN $length-digid';
  }

  @override
  String get kidsMode => 'Modd Plant';

  @override
  String get kidsModeSubtitle =>
      'Symleiddio\'r ap a chloi\'r ffordd allan â chod PIN';

  @override
  String get kidsModeExit => 'Gadael Modd Plant';

  @override
  String get kidsModeExitSubtitle => 'Rhowch eich PIN i adfer yr ap llawn';

  @override
  String get kidsModeNoPin =>
      'Nid oes PIN Modd Plant ar y ddyfais hon, felly mae Modd Plant yn aros ymlaen. Bydd clirio data\'r ap yn ei ddiffodd.';

  @override
  String get kidsShowsTitle => 'Fy Sioeau';

  @override
  String get kidsShowsSayIt => 'Dweud';

  @override
  String get kidsShowsSpellIt => 'Sillafu';

  @override
  String get kidsShowsEmpty => 'Dim sioeau yma eto';

  @override
  String get kidsSpellPickLetter => 'Dewiswch lythyren';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Dim byd o\'r enw “$letters”';
  }

  @override
  String get kidsSpellTryAnother =>
      'Rhowch gynnig ar lythyren arall, neu dewiswch un o\'r rhain';

  @override
  String get kidsMoviesTitle => 'Fy Ffilmiau';

  @override
  String get kidsMoviesEmpty => 'Dim ffilmiau yma eto';

  @override
  String get kidsGamesTitle => 'Fy Ngemau';

  @override
  String get kidsGamesEmpty => 'Dim gemau yma eto';

  @override
  String kidsHomeGreeting(String name) {
    return 'Helo, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Gofyn i $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Yn anfon neges atynt i ddiffodd Modd Plant';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first neu $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Yn aros i $names ateb';
  }

  @override
  String kidsModeAskYes(String title) {
    return 'Dywedodd $title ie';
  }

  @override
  String kidsModeAskNo(String title) {
    return 'Dywedodd $title ddim nawr';
  }

  @override
  String get kidsModeAskEnded => 'Ni atebodd neb. Gallwch ofyn eto nes ymlaen.';

  @override
  String get kidsModeAskFailed => 'Ni aeth y neges drwodd. Ceisiwch eto.';

  @override
  String kidsAskTitle(String name) {
    return 'Mae $name eisiau gadael Modd Plant';
  }

  @override
  String kidsAskBody(String name) {
    return 'Bydd cymeradwyo\'n diffodd Modd Plant ar y ddyfais y mae $name yn ei defnyddio.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Mae Modd Plant yn diffodd ar gyfer $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Mae Modd Plant yn aros ymlaen ar gyfer $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return 'Mae $title eisoes wedi ateb';
  }

  @override
  String get kidsAskGone => 'Mae\'r cais hwn wedi dod i ben';

  @override
  String get kidsAskInKidsMode =>
      'Mae\'r ddyfais hon ym Modd Plant, felly mae\'n rhaid i oedolyn ateb ar ei ddyfais ei hun.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Rhowch PIN Modd Plant i newid i $name';
  }

  @override
  String get kidsPlayerWords => 'Geiriau ar y sgrin';

  @override
  String get kidsPlayerAlmostDone => 'Bron wedi gorffen!';

  @override
  String get pinIncorrect => 'PIN anghywir';

  @override
  String pinTryAgainIn(String wait) {
    return 'Gormod o ymgeisiau. Rhowch gynnig arall arni ymhen $wait.';
  }

  @override
  String get pinMismatch => 'Nid yw PINs yn cyfateb';

  @override
  String get pinForgot => 'Wedi anghofio PIN?';

  @override
  String get pinClear => 'Clirio';

  @override
  String get pinBackspace => 'Gofod cefn';

  @override
  String get quickConnectAuthorized => 'Awdurdodwyd y cais Quick Connect.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Mae cod Quick Connect yn annilys neu wedi dod i ben.';

  @override
  String get quickConnectNotSupported =>
      'Nid yw Quick Connect yn cael ei gefnogi ar y gweinydd hwn.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Wedi methu ag awdurdodi cod Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Mae Quick Connect wedi\'i analluogi ar y gweinydd hwn.';

  @override
  String get quickConnectForbidden =>
      'Ni all eich cyfrif awdurdodi\'r cais Quick Connect hwn.';

  @override
  String get quickConnectNotFound =>
      'Ni chanfuwyd cod Quick Connect. Rhowch gynnig ar god newydd.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Methodd Quick Connect: $message';
  }

  @override
  String get quickConnectEnterCode => 'Rhowch god';

  @override
  String get quickConnectAuthorize => 'Awdurdodi';

  @override
  String remoteCommandFailed(String error) {
    return 'Methodd y gorchymyn: $error';
  }

  @override
  String get remoteControlTitle => 'Rheolaeth Anghysbell';

  @override
  String get remoteFailedToLoadSessions => 'Wedi methu llwytho sesiynau';

  @override
  String get remoteNoSessions => 'Dim sesiynau y gellir eu rheoli';

  @override
  String get remoteStartPlayback => 'Dechreuwch chwarae ar ddyfais arall';

  @override
  String get unknownUser => 'Anhysbys';

  @override
  String get unknownItem => 'Anhysbys';

  @override
  String get remoteNothingPlaying => 'Dim byd yn chwarae ar y sesiwn yma';

  @override
  String get castingStarted => 'Dechreuodd y castio ar ddyfais a ddewiswyd';

  @override
  String castingFailed(String error) {
    return 'Wedi methu dechrau castio: $error';
  }

  @override
  String get noRemoteDevices => 'Dim dyfeisiau chwarae o bell ar gael.';

  @override
  String get noRemoteDevicesIos =>
      'Dim dyfeisiau chwarae o bell ar gael.\n\nAr iOS, efallai na fydd targedau AirPlay ar gael yn yr efelychydd.';

  @override
  String get trackActionPlayNext => 'Chwarae Nesaf';

  @override
  String get trackActionViewDetails => 'Gweld Manylion';

  @override
  String get trackActionAddToQueue => 'Ychwanegu at Ciw';

  @override
  String get trackActionAddToPlaylist => 'Ychwanegu at y Rhestr Chwarae';

  @override
  String get trackActionCancelDownload => 'Canslo Lawrlwytho';

  @override
  String get trackActionDeleteFromPlaylist => 'Dileu o\'r Rhestr Chwarae';

  @override
  String get trackActionMoveUp => 'Symud i Fyny';

  @override
  String get trackActionMoveDown => 'Symud i Lawr';

  @override
  String get trackActionRemoveFromFavorites => 'Tynnu o Ffefrynnau';

  @override
  String get trackActionAddToFavorites => 'Ychwanegu at Ffefrynnau';

  @override
  String get trackActionGoToAlbum => 'Ewch i Albwm';

  @override
  String get trackActionGoToArtist => 'Ewch i Artist';

  @override
  String trackActionDownloading(String name) {
    return 'Wrthi\'n llwytho i lawr $name…';
  }

  @override
  String get trackActionDeletedFile => 'Ffeil wedi\'i lawrlwytho wedi\'i dileu';

  @override
  String get trackActionDeleteFileFailed =>
      'Methu dileu ffeil wedi\'i lawrlwytho';

  @override
  String get shuffleBy => 'Shuffle Erbyn';

  @override
  String get shuffleLibrary => 'Llyfrgell';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get posterDisplayTitle => 'Arddangos';

  @override
  String get posterImageType => 'Math o Ddelwedd';

  @override
  String get imageTypePoster => 'Poster';

  @override
  String get imageTypeThumbnail => 'Mân-lun';

  @override
  String get imageTypeBanner => 'Baner';

  @override
  String get playlistAddFailed => 'Wedi methu ag ychwanegu at y rhestr chwarae';

  @override
  String get playlistCreateFailed => 'Wedi methu creu rhestr chwarae';

  @override
  String get playlistNew => 'Rhestr Chwarae Newydd';

  @override
  String get playlistCreate => 'Creu';

  @override
  String get playlistCreateNew => 'Creu Rhestr Chwarae Newydd';

  @override
  String get playlistNoneFound => 'Heb ganfod rhestri chwarae';

  @override
  String get addToPlaylist => 'Ychwanegu at y Rhestr Chwarae';

  @override
  String get removeFromPlaylist => 'Tynnu o\'r Rhestr Chwarae';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Tynnu $item o $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Methwyd tynnu o\'r rhestr chwarae';

  @override
  String get lyricsNotAvailable => 'Dim geiriau ar gael';

  @override
  String get upNext => 'Up Nesaf';

  @override
  String get playNext => 'Chwarae Nesaf';

  @override
  String get stillWatchingContent =>
      'Mae chwarae wedi\'i oedi. Ydych chi\'n dal i wylio?';

  @override
  String get stillWatchingStop => 'Stopio';

  @override
  String get stillWatchingContinue => 'Parhewch';

  @override
  String skipSegment(String segment) {
    return 'Hepiwch $segment';
  }

  @override
  String get liveTv => 'Teledu byw';

  @override
  String get continueWatchingAndNextUp => 'Parhewch i Gwylio a Nesaf';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Lawrlwytho $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Lawrlwytho $fileName';
  }

  @override
  String get nextEpisode => 'Pennod nesaf';

  @override
  String get moreFromThisSeason => 'Mwy o\'r Tymor Hwn';

  @override
  String get playerTooltipPlaybackSpeed => 'Cyflymder chwarae';

  @override
  String get playerTooltipCastControls => 'Rheolaethau cast';

  @override
  String get playerTooltipPlaybackQuality => 'Cyfradd didau';

  @override
  String get playerTooltipEnterFullscreen => 'Rhowch sgrin lawn';

  @override
  String get playerTooltipExitFullscreen => 'Gadael sgrin lawn';

  @override
  String get playerTooltipFloatOnTop => 'Arnofio ar ei ben';

  @override
  String get playerTooltipExitFloatOnTop => 'Analluogi fflôt ar ei ben';

  @override
  String get playerTooltipPictureInPicture => 'Llun mewn llun';

  @override
  String get playerTooltipExitPictureInPicture => 'Gadael llun mewn llun';

  @override
  String get playerPlayingInPictureInPicture =>
      'Yn chwarae yn y modd llun mewn llun';

  @override
  String get playerTooltipLockLandscape => 'Tirwedd clo';

  @override
  String get playerTooltipUnlockOrientation => 'Caniatáu cylchdroi';

  @override
  String get playerTooltipPrevious => 'Blaenorol';

  @override
  String get playerTooltipSeekBack => 'Ceisio yn ôl';

  @override
  String get playerTooltipSeekForward => 'Ceisio ymlaen';

  @override
  String get playerTooltipMinimize => 'Lleihau\'r chwaraewr';

  @override
  String get miniPlayerOpenPlayer => 'Agor y chwaraewr';

  @override
  String get contextMenuMarkWatched => 'Marciwch fel y\'i Gwyliwyd';

  @override
  String get contextMenuMarkUnwatched => 'Marciwch fel Heb ei wylio';

  @override
  String get contextMenuAddToFavorites => 'Ychwanegu at Ffefrynnau';

  @override
  String get contextMenuRemoveFromFavorites => 'Tynnu o Ffefrynnau';

  @override
  String get contextMenuGoToSeason => 'Mynd i\'r Tymor';

  @override
  String get contextMenuGoToSeries => 'Ewch i Gyfres';

  @override
  String get contextMenuHideFromContinueWatching => 'Cuddio o Parhewch i Wylio';

  @override
  String get contextMenuHideFromNextUp => 'Cuddio o Nesaf';

  @override
  String get contextMenuAddToCollection => 'Ychwanegu at Gasgliad';

  @override
  String get contextMenuRemoveFromCollection => 'Tynnu o\'r Casgliad';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Tynnu $item o $collection? Bydd yr eitem yn aros yn eich llyfrgell.';
  }

  @override
  String get removeFromCollectionFailed => 'Methwyd tynnu o\'r casgliad';

  @override
  String get settingsAdministrationSubtitle =>
      'Cyrchwch banel gweinyddu\'r gweinydd';

  @override
  String get settingsDynamicContent => 'Cynnwys Dynamig';

  @override
  String get settingsDynamicContentSubtitle =>
      'Bar Cyfryngau a throshaenau gweledol';

  @override
  String get settingsAboutSubtitle =>
      'Fersiwn ap, gwybodaeth gyfreithiol, a chredydau';

  @override
  String get settingsSortServersBy => 'Trefnu Gweinyddwyr Yn ôl';

  @override
  String get settingsLastUsed => 'Defnyddiwyd ddiwethaf';

  @override
  String get settingsAlphabetical => 'Yn nhrefn yr wyddor';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Caniatáu tystysgrifau hunanlofnodedig';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Ymddiried mewn gweinyddion sy\'n defnyddio tystysgrifau TLS hunanlofnodedig neu rai o CA preifat. Galluogwch hyn ar gyfer gweinyddion rydych chi\'n eu rheoli yn unig. Mae hyn yn analluogi dilysu tystysgrifau ar gyfer pob cysylltiad.';

  @override
  String get untrustedServerCertificate =>
      'Ni ellir ymddiried yn nhystysgrif y gweinydd hwn. Os mai eich gweinydd chi yw hwn a\'i fod yn defnyddio tystysgrif hunan-lofnodedig neu breifat, gallwch ei chaniatáu yma.';

  @override
  String get clientCertTitle => 'Tystysgrif gleient';

  @override
  String clientCertHost(String host) {
    return 'Tystysgrif ar gyfer $host';
  }

  @override
  String get clientCertChooseFile => 'Dewis ffeil';

  @override
  String get clientCertPassword => 'Cyfrinair y dystysgrif';

  @override
  String get clientCertStartUpload => 'Anfon o ffôn';

  @override
  String get clientCertUploadHint =>
      'Sganiwch y cod hwn â\'ch ffôn, neu agorwch y cyfeiriad yn ei borwr, yna dewiswch y ffeil a rhowch ei chyfrinair.';

  @override
  String get clientCertStopUpload => 'Rhoi\'r gorau i aros';

  @override
  String get clientCertNoFileData =>
      'Nid oedd modd darllen y ffeil. Rhowch gynnig arall arni.';

  @override
  String get clientCertPickFailed => 'Nid oedd modd agor y dewiswr ffeiliau.';

  @override
  String get clientCertUploadFailed =>
      'Nid oedd modd cychwyn y dudalen uwchlwytho. Rhowch gynnig arall arni.';

  @override
  String get clientCertNoSecureStorage =>
      'Nid oes storfa ddiogel gan y ddyfais hon, felly nid oes modd cadw\'r dystysgrif. Ar Linux, gosodwch libsecret a rhowch gynnig arall arni.';

  @override
  String get clientCertDecodeFailed =>
      'Nid oedd modd darllen y ffeil honno fel dystysgrif. Gwnewch yn siŵr ei bod yn ffeil .p12 neu .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Nid yw\'r cyfrinair hwnnw yn datgloi\'r dystysgrif hon.';

  @override
  String get clientCertRequired =>
      'Mae angen tystysgrif gleient (mTLS) ar y gweinydd hwn. Ychwanegwch un ar gyfer y gwesteiwr hwn i barhau.';

  @override
  String clientCertExpired(String date) {
    return 'Daeth y dystysgrif ar gyfer y gweinydd hwn i ben ar $date. Amnewidiwch hi i barhau.';
  }

  @override
  String get clientCertAddButton => 'Ychwanegu tystysgrif gleient';

  @override
  String get settingsClientCertificates => 'Tystysgrifau cleient';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Tystysgrifau y mae\'r ap hwn yn eu cyflwyno i weinyddion sydd angen un (mTLS)';

  @override
  String get clientCertSubject => 'Pwnc';

  @override
  String clientCertExpires(String date) {
    return 'Yn dod i ben ar $date';
  }

  @override
  String get clientCertReplace => 'Amnewid';

  @override
  String get clientCertAdd => 'Ychwanegu tystysgrif';

  @override
  String get clientCertAddHostPrompt =>
      'Pa westeiwr gweinydd sydd angen tystysgrif?';

  @override
  String get itemBlockedByParentalControls => 'Nid yw hyn ar gael';

  @override
  String get blockedRatingsCeilingHint =>
      'Mae blocio graddfa hefyd yn blocio popeth sy\'n gryfach na hi.';

  @override
  String get blockedRatingsUnrankedSection => 'Yn rhwystro ei hun yn unig';

  @override
  String get settingsHomePage => 'Tudalen Gartref';

  @override
  String get settingsTwentyFourHourClock => 'Cloc 24-Awr';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Defnyddiwch fformatio amser 24 awr lle bynnag y dangosir y cloc';

  @override
  String get settingsDateFormat => 'Fformat Dyddiad';

  @override
  String get settingsDateFormatDescription =>
      'Dewiswch rhwng mis-diwrnod, diwrnod-mis, neu ragosodiad lleoliad ar gyfer dyddiadau calendr a rhyddhau';

  @override
  String get dateFormatSystem => 'Rhagosodiad y Lleoliad';

  @override
  String get dateFormatMonthDay => 'Mis / Diwrnod (Tach 10)';

  @override
  String get dateFormatDayMonth => 'Diwrnod / Mis (10 Tach)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Dangoswch y botwm siffrwd yn y bar llywio';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Dangoswch y botwm genres yn y bar llywio';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Dangoswch y botwm ffefrynnau yn y bar llywio';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Dangos y botwm Teledu Byw yn y bar llywio pan fydd gan y gweinydd lyfrgell Teledu Byw';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Dangoswch y botwm llyfrgelloedd yn y bar llywio';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Dangos botwm Seerr yn y bar llywio';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Dangos labeli testun yn y bar llywio uchaf bob amser';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Toglo gwelededd tudalen gartref fesul llyfrgell. Ailgychwyn Moonfin i newidiadau ddod i rym.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Bar Cyfryngau a Rhagolygon Lleol';

  @override
  String get settingsVisualOverlays => 'Troshaenau Gweledol';

  @override
  String get settingsSeasonalSurprise => 'Syndod Tymhorol';

  @override
  String get useNativeEmulator => 'Efelychu Brodorol';

  @override
  String get useNativeEmulatorSubtitle =>
      'Chwarae gemau gyda chreiddiau brodorol yn lle chwaraewr gwe EmulatorJS';

  @override
  String get emulatorCores => 'Creiddiau Efelychydd';

  @override
  String get emulatorCoresSubtitle =>
      'Llawrlwytho systemau i chwarae gemau\'n frodorol';

  @override
  String get emulatorCoresDescription =>
      'Dewiswch pa systemau i\'w gosod. Darperir creiddiau gan brosiect libretro ac maent yn caniatáu i gemau redeg yn frodorol yn lle mewn golwg porwr.';

  @override
  String get emulatorCoreDownloading => 'Wrthi\'n llwytho i lawr';

  @override
  String get emulatorCoreUnavailable => 'Ddim ar gael ar gyfer y ddyfais hon';

  @override
  String get emulatorCoreDownloadFailed =>
      'Nid oedd modd llawrlwytho\'r craidd. Gwiriwch eich cysylltiad a rhowch gynnig arall arni.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Ailosod gosodiadau $system i\'r rhagosodiadau';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Ailosodwyd y gosodiadau i\'r gwerthoedd rhagosodedig.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Nid oedd modd ailosod y gosodiadau. Gwiriwch eich cysylltiad a rhowch gynnig arall arni.';

  @override
  String get downloadedGames => 'Gemau wedi\'u Llawrlwytho';

  @override
  String get downloadedGamesSubtitle =>
      'Rhyddhau lle a ddefnyddir gan ffeiliau gemau';

  @override
  String get downloadedGamesDescription =>
      'Caiff gemau eu copïo i\'r ddyfais hon cyn iddynt chwarae. Tynnwch y rhai rydych wedi\'u gorffen i ryddhau lle. Cedwir ffeiliau cadw ar y gweinydd ac nid ydynt yn cael eu dileu.';

  @override
  String get downloadedGamesEmpty =>
      'Nid oes gemau wedi\'u llawrlwytho i\'r ddyfais hon eto.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count gêm, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Tynnu Popeth';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Tynnu $title o\'r ddyfais hon? Bydd yn llawrlwytho eto\'r tro nesaf y byddwch yn ei chwarae.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Tynnu\'r gemau i gyd sydd wedi\'u llawrlwytho o\'r ddyfais hon? Byddant yn llawrlwytho eto\'r tro nesaf y byddwch yn eu chwarae.';

  @override
  String get settingsHigh => 'Uchel';

  @override
  String get settingsLow => 'Isel';

  @override
  String get settingsCustomPath => 'Llwybr Personol';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Rhowch lwybr ffolder lawrlwytho';

  @override
  String get settingsConcurrentDownloads => 'Lawrlwythiadau Cydamserol';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Uchafswm nifer yr eitemau i\'w llwytho i lawr ar unwaith.';

  @override
  String get settingsAppInfo => 'GWYBODAETH APP';

  @override
  String get settingsReportAnIssue => 'Rhoi gwybod am Fater';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Agorwch y traciwr materion ar GitHub';

  @override
  String get settingsJoinDiscord => 'Ymunwch â Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Sgwrsio gyda\'r gymuned';

  @override
  String get settingsJoinTheDiscord => 'Ymunwch â\'r Discord';

  @override
  String get settingsSupportMoonfin => 'Cefnogwch Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Rhowch goffi i\'r datblygwr';

  @override
  String get settingsLegal => 'CYFREITHIOL';

  @override
  String get settingsLicenses => 'Trwyddedau';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Hysbysiadau trwydded ffynhonnell agored';

  @override
  String get settingsPrivacyPolicy => 'Polisi Preifatrwydd';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Sut mae Moonfin yn trin eich data';

  @override
  String get settingsCheckForUpdates => 'Gwiriwch am Ddiweddariadau';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Gwiriwch am y datganiad Moonfin diweddaraf';

  @override
  String get settingsBoth => 'Y ddau';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Cymysgwch Hidlydd Math Cynnwys';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Traciau sain, prosesu, ac opsiynau pasio drwodd';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Chwarae a dilyniannu awtomataidd';

  @override
  String get settingsSyncplaySubtitle =>
      'Rhesymeg cydamseru ar gyfer sesiynau grŵp';

  @override
  String get settingsSkipIntrosAndOutros => 'Hepgor Intros a Outros?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Segmentau $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Cyfrif i Lawr Segment Cyfryngau';

  @override
  String get settingsProgressBar => 'Bar Cynnydd';

  @override
  String get settingsTimer => 'Amserydd';

  @override
  String get settingsNone => 'Dim';

  @override
  String get settingsSkipButtonAutoHide =>
      'Cuddio\'r Botwm Hepgor yn Awtomatig';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Cau\'r botwm hepgor rhagarweiniad a diweddglo yn awtomatig ar ôl ychydig eiliadau.';

  @override
  String get settingsPromptUser => 'Defnyddiwr Prydlon';

  @override
  String get settingsSkip => 'Sgipio';

  @override
  String get settingsDoNothing => 'Gwneud Dim';

  @override
  String get settingsMaxBitrateDescription =>
      'Capio\'r gyfradd didau ffrydio. Bydd cynnwys uwchlaw\'r trothwy hwn yn cael ei drawsgodio i ffitio.';

  @override
  String get settingsMaxResolutionDescription =>
      'Cyfyngu ar y datrysiad mwyaf y bydd y chwaraewr yn gofyn amdano. Bydd cynnwys cydraniad uwch yn cael ei drawsgodio i lawr.';

  @override
  String get settingsPlayerZoomDescription =>
      'Sut y dylid graddio fideo i ffitio\'r sgrin.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Peiriant Chwarae (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Dewiswch yr injan chwarae ddiofyn ar ddyfeisiau Android TV. Mae newidiadau yn berthnasol i\'r sesiwn chwarae nesaf.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (argymhellir)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (etifeddiaeth)';

  @override
  String get settingsRedetectDisplay => 'Ailganfod y sgrin';

  @override
  String get settingsRedetectDisplayDescription =>
      'Gofynwch i\'r teledu eto pa fformatau HDR y mae\'n eu cefnogi. Defnyddiwch hwn os yw teitlau Dolby Vision neu HDR10 yn cael eu trawsgodio ar ôl troi\'r teledu neu\'r derbynnydd ymlaen yn hwyr.';

  @override
  String get settingsDisplayIsSdr => 'Nid yw fy nheledu yn HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Rhoi\'r gorau i hysbysebu cefnogaeth HDR ar gyfer y sgrin hon. Defnyddiwch hyn dim ond os yw\'r broses ganfod yn parhau i nodi HDR na all eich teledu ei ddangos mewn gwirionedd.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Ailganfuwyd y sgrin: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected =>
      'Ni chanfuwyd unrhyw fformatau HDR';

  @override
  String get settingsDisplayMarkedSdr => 'Cadwyd y sgrin fel SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision wrth gefn';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Ymddygiad ar gyfer teitlau Dolby Vision ar ddyfeisiau heb ddatgodio Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Gofynnwch bob tro';

  @override
  String get settingsPreferHdr10Fallback =>
      'Mae\'n well gennyf HDR10 wrth gefn';

  @override
  String get settingsPreferServerTranscode =>
      'Mae\'n well gennyf drawsgod gweinydd';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Proffil Dolby Vision 7 Chwarae Uniongyrchol';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Yn rheoli a ddylai ffrydiau haen gwella proffil Dolby Vision 7 gyfeirio chwarae.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Wedi\'i alluogi';

  @override
  String get settingsDisabledPreferTranscode => 'I ffwrdd';

  @override
  String get settingsResumeRewindDescription =>
      'Wrth ailddechrau chwarae (o Parhau i Gwylio neu dudalen eitem cyfryngau), sawl eiliad y dylid ei hailddirwyn?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Wrth ailddechrau chwarae ar ôl pwyso\'r botwm saib, sawl eiliad y dylid ei ail-ddirwyn?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Sawl eiliad i neidio yn ôl ar ôl pwyso\'r botwm ailddirwyn.';

  @override
  String get settingsOneSecond => '1 eiliad';

  @override
  String get settingsThreeSeconds => '3 eiliad';

  @override
  String get settingsFortyFiveSeconds => '45 eiliad';

  @override
  String get settingsSixtySeconds => '60 eiliad';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Sawl eiliad i neidio ymlaen ar ôl pwyso\'r botwm cyflym ymlaen.';

  @override
  String get settingsHideControlsAfter => 'Cuddio Rheolyddion ar Ôl';

  @override
  String get settingsHideControlsAfterDescription =>
      'Pa mor hir y mae rheolyddion y chwaraewr yn aros ar y sgrin ar ôl y tro diwethaf i chi wasgu botwm, tapio neu symud y llygoden.';

  @override
  String get settingsHdrControlsDimming => 'Pylu Rheolyddion mewn HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Mae gwyn yn edrych yn llawer disgleiriach wrth ochr fideo HDR, felly mae rheolyddion y chwaraewr yn pylu cymaint â hyn tra\'i fod yn chwarae.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 i ddatgodiwr allanol';

  @override
  String get settingsCinemaMode => 'Modd Sinema';

  @override
  String get settingsCinemaModeSubtitle =>
      'Chwarae trelars/rhaglenni cyn prif nodwedd';

  @override
  String get settingsCinemaModeEpisodes => 'Modd Sinema ar gyfer penodau';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Chwarae clipiau rhagarweiniol hefyd cyn benodau teledu';

  @override
  String get settingsNextUpDisplayDescription =>
      'Mae Estynedig yn dangos cerdyn llawn gyda gwaith celf pennod a disgrifiad. Mae lleiafswm yn dangos troshaen cyfrif i lawr cryno. Mae\'r anabl yn cuddio\'r anogwr yn gyfan gwbl.';

  @override
  String get settingsShort => 'Byr';

  @override
  String get settingsLong => 'Hir';

  @override
  String get settingsVeryLong => 'Hir iawn';

  @override
  String get settingsVideoStartDelay => 'Oedi Cychwyn Fideo';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Teledu Uniongyrchol byw';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Galluogi chwarae uniongyrchol ar gyfer Teledu Byw';

  @override
  String get settingsOpenGroups => 'Grwpiau Agored';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Creu, ymuno, neu reoli grwpiau SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'Wedi galluogi SyncPlay';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Galluogi nodweddion gwylio grŵp';

  @override
  String get settingsSyncplayButton => 'Botwm SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Dangoswch y botwm SyncPlay ar y bar llywio';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Cywiriad Uwch';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Galluogi rhesymeg cysoni manwl';

  @override
  String get settingsSyncplaySyncCorrection => 'Cywiriad Cysoni';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Addasu chwarae yn awtomatig i aros mewn cydamseriad';

  @override
  String get settingsSyncplaySpeedToSync => 'Cyflymder Cysoni';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Defnyddiwch addasiad cyflymder chwarae i gysoni';

  @override
  String get settingsSyncplaySkipToSync => 'Neidio i Sync';

  @override
  String get settingsSyncplaySkipToSyncSubtitle => 'Defnyddio ceisio cysoni';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Isafswm Oedi Cyflymder';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Oedi Cyflymder Uchaf';

  @override
  String get settingsSyncplaySpeedDuration => 'Cyflymder Hyd';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Oedi Sgipio Lleiaf';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Gwrthbwyso Ychwanegol';

  @override
  String get onNow => 'Ar Nawr';

  @override
  String get collections => 'Casgliadau';

  @override
  String get lastPlayed => 'Chwaraewyd ddiwethaf';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Diweddaraf $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return '$libraryName a Ryddhawyd yn Ddiweddar';
  }

  @override
  String get autoplayNextEpisode => 'Awtochwarae\'r bennod nesaf';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Chwaraewch y bennod nesaf yn awtomatig pan fydd ar gael.';

  @override
  String get skipSilenceTitle => 'Hepgor distawrwydd';

  @override
  String get skipSilenceSubtitle =>
      'Sgipiwch segmentau sain tawel yn awtomatig pan fydd y ffrwd yn eu cefnogi.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Caniatáu effeithiau sain allanol';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Caniatáu i apiau cyfartalwr ac effeithiau (e.e. Wavelet) atodi i sesiynau chwarae Media3.';

  @override
  String get disableTunnelingTitle => 'Analluogi twnelu';

  @override
  String get disableTunnelingSubtitle =>
      'Gorfodi chwarae di-dwnnel. Defnyddiol ar ddyfeisiadau gyda diffyg parhad sain/fideo twnelu.';

  @override
  String get enableTunnelingTitle => 'Galluogi twnelu';

  @override
  String get enableTunnelingSubtitle =>
      'Uwch. Yn llwybro sain a fideo drwy lwybr caledwedd cyplysedig. I ffwrdd yn ddiofyn am ei fod yn achosi i sain/fideo dorri ar rai dyfeisiau.';

  @override
  String get mapDolbyVisionP7Title => 'Mapiwch Dolby Vision proffil 7 i HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Chwarae Dolby Vision proffil 7 ffrwd fel HDR10-compatible HEVC ar ddyfeisiau nad ydynt yn DV.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Chwarae Dolby Vision gyda HDR10+ fel HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Hepgor yr haen Dolby Vision o fideos sydd hefyd â HDR10+. Trowch hyn ymlaen os yw\'r fideos hynny\'n chwarae gyda sain ond sgrin ddu.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Defnyddiwch arddulliau is-deitl wedi\'u mewnosod';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Cymhwyso lliwiau, ffontiau a lleoliad sydd wedi\'u hymgorffori yn y trac is-deitl. Analluoga i ddefnyddio eich dewisiadau arddull capsiwn yn lle hynny.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Defnyddiwch feintiau ffontiau is-deitl wedi\'u mewnosod';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Cymhwyso awgrymiadau maint ffont sydd wedi\'u hymgorffori yn y trac is-deitl. Analluogi defnyddio maint yr is-deitl o\'ch dewisiadau arddull.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Dangos Manylion y Cyfrwng';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Dangos manylion yr eitem a ddewiswyd ar frig tudalennau\'r Llyfrgell.';

  @override
  String get libraryCardTitles => 'Teitlau o dan Bosterau';

  @override
  String get libraryCardTitlesDescription =>
      'Dangos teitl a manylion pob eitem o dan ei gwaith celf mewn gridiau llyfrgell.';

  @override
  String get useDetailedSubHeadings => 'Defnyddiwch Is-benawdau Manwl';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Dangos subrow manwl neu fach iawn ar dudalennau\'r Llyfrgell.';

  @override
  String get savedThemesDeleteDialogTitle => 'Dileu thema sydd wedi\'i chadw?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Tynnu \"$themeName\" o storfa\'r ddyfais hon?';
  }

  @override
  String get themeStore => 'Siop Themâu';

  @override
  String get themeStoreSubtitle => 'Pori a chadw themâu\'r gymuned';

  @override
  String get themeStoreDescription =>
      'Arbedwch thema i\'w defnyddio fel eich themâu eraill sydd wedi\'u harbed.';

  @override
  String get themeStoreEmpty => 'Does dim themâu ar gael ar hyn o bryd.';

  @override
  String get themeStoreLoadFailed =>
      'Methwyd â llwytho\'r Siop Themâu. Gwiriwch eich cysylltiad a rhowch gynnig arall arni.';

  @override
  String get themeStoreSave => 'Cadw';

  @override
  String get themeStoreSaveAndApply => 'Arbed a gosod';

  @override
  String get themeStoreSaved => 'Wedi\'i arbed';

  @override
  String get themeStoreInvalidMessage => 'Methwyd â llwytho\'r thema hon.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Methwyd â llawrlwytho\'r thema hon. Gwiriwch eich cysylltiad a rhowch gynnig arall arni.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Wedi arbed \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Wedi dileu \"$themeName\" o\'r ddyfais hon.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Methu dileu \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Themâu wedi\'u cadw';

  @override
  String get savedThemesEmpty =>
      'Ni chanfuwyd unrhyw themâu sydd wedi\'u cadw ar gyfer y gweinydd hwn.';

  @override
  String get savedThemesListDescription =>
      'Themâu o\'ch gweinydd a\'r rhai rydych wedi\'u cadw o\'r Siop Themâu. Dim ond themâu o\'r Siop Themâu y gellir eu dileu yma.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Yn weithredol ar hyn o bryd';
  }

  @override
  String get savedThemesDeleteTooltip => 'Dileu thema sydd wedi\'i chadw';

  @override
  String get savedThemesManageSubtitle =>
      'Rheoli themâu ategyn wedi\'u lawrlwytho ar y ddyfais hon';

  @override
  String get themePreview => 'Rhagolwg';

  @override
  String get themePreviewKeep => 'Cadw';

  @override
  String get themePreviewRevert => 'Adfer';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'Mae gan $themeName ei chynllun ei hun';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Defnyddio ei chynllun ar y ddyfais hon hefyd? Mae\'n newid: $settings.';
  }

  @override
  String get themeLayoutUse => 'Defnyddio ei chynllun';

  @override
  String get themeLayoutKeepMine => 'Cadw fy rhai i';

  @override
  String get themeLayoutRestore => 'Adfer fy nghynllun blaenorol';

  @override
  String get themeLayoutScreens => 'Cynllun Tudalen Manylion';

  @override
  String get themeLayoutMediaBar => 'Cynllun Bar Cyfryngau';

  @override
  String get themeScreenLayouts => 'Defnyddio Cynllun y Thema';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'Mae $themeName yn trefnu\'r bar cyfryngau yn ei ffordd ei hun, yn lle\'r modd uchod';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'Mae $themeName yn trefnu\'r dudalen hon yn ei ffordd ei hun, yn lle\'r arddull uchod';
  }

  @override
  String get themeEditor => 'Golygydd Thema';

  @override
  String get themeEditorSubtitle =>
      'Agorwch y Golygydd Thema Moonfin yn eich porwr';

  @override
  String get homeScreen => 'Sgrin Cartref';

  @override
  String get bottomBar => 'Bar Gwaelod';

  @override
  String get homeRowsStyleClassic => 'Clasurol';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsStyleCarousel => 'Carwsél';

  @override
  String get homeRowsSection => 'Rhesi Cartref';

  @override
  String get rowsType => 'Math Rhesi';

  @override
  String get rowsTypeDescription =>
      'Mae Classic yn cadw\'r math o ddelwedd fesul rhes a throshaen gwybodaeth. Mae Modern yn defnyddio rhesi portread-i-gefndir.';

  @override
  String get modernCardsOnMyMediaRow => 'Cardiau modern ar res Fy Nghyfryngau';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Dangos posterau y gellir eu haddasu sy\'n ehangu pan gânt eu hamlygu. Analluogwch hwn i ddangos mân-lun tirlun bob amser.';

  @override
  String get homeRowsAllRows => 'Pob Rhes';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Mae rhesi sydd â\'r gosodiad Dilyn Pob Rhes yn defnyddio hyn';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Delwedd y cerdyn ar gyfer rhesi sydd â\'r gosodiad Dilyn Pob Rhes';

  @override
  String get homeRowTypeCarouselDescription => 'Panel manylion o dan y rhes';

  @override
  String get homeRowTypeModernDescription =>
      'Llinell wybodaeth fer o dan y cerdyn';

  @override
  String get homeRowTypeClassicDescription =>
      'Dewiswch fath o ddelwedd, manylion ar frig yr Hafan';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Mae cardiau\'n cadw eu siâp, dim manylion';

  @override
  String get homeRowFollowAllRows => 'Dilyn Pob Rhes';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '$type ar hyn o bryd';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Dilyn Pob Rhes ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Manylion ymlaen';

  @override
  String get homeRowDetailsOff => 'Manylion i ffwrdd';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Dangos manylion yr eitem dan ffocws yn y panel o dan y rhes';

  @override
  String get homeRowDetailsModernDescription =>
      'Dangos graddfeydd a chrynodeb yr eitem dan ffocws o dan ei cherdyn';

  @override
  String get homeRowDetailsClassicDescription =>
      'Dangos manylion yr eitem dan ffocws ar frig yr Hafan';

  @override
  String get homeRowImageTypeDescription =>
      'Delwedd y cerdyn ar gyfer y rhes hon';

  @override
  String get homeRowOptions => 'Opsiynau';

  @override
  String get homeRowShowOnHome => 'Dangos ar yr Hafan';

  @override
  String get homeRowMusicNote =>
      'Mae rhesi cerddoriaeth yn cadw cloriau sgwâr ac nid ydynt byth yn dangos manylion, felly nid yw Carwsél, Math o Ddelwedd na Manylion ar gael yma.';

  @override
  String get homeRowMyMediaNote =>
      'Mae Fy Nghyfryngau yn cadw ei deils llyfrgell ac nid yw byth yn dangos manylion, felly nid yw Carwsél, Math o Ddelwedd na Manylion ar gael yma.';

  @override
  String get homeRowMergedNextUpNote =>
      'Wedi\'i huno â\'r rhes Parhau i Wylio, sy\'n pennu golwg y rhes hon.';

  @override
  String get sortOrder => 'Trefn Sortio';

  @override
  String get ascending => 'Esgynnol';

  @override
  String get descending => 'Disgynnol';

  @override
  String get displayFavoritesRows => 'Dangos Rhesi Ffefrynnau';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Dangoswch Hoff Ffilmiau, Cyfres, a hoff resi eraill yn yr Adrannau Cartref.';

  @override
  String get favoritesRowSorting => 'Ffefrynnau Didoli Rhes';

  @override
  String get favoritesRowSortingDescription =>
      'Trefnu rhesi Ffefrynnau yn ôl dyddiad a ychwanegwyd, dyddiad rhyddhau, yn nhrefn yr wyddor, a mwy.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Trefnu rhesi Ffefrynnau mewn trefn esgynnol neu ddisgynnol.';

  @override
  String get displayCollectionsRows => 'Rhesi Casgliadau Arddangos';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Dangos rhesi Casgliadau yn yr Adrannau Cartref.';

  @override
  String get collectionsRowSorting => 'Didoli Rhes Casgliadau';

  @override
  String get collectionsRowSortingDescription =>
      'Trefnu rhesi Casgliadau yn ôl dyddiad a ychwanegwyd, dyddiad rhyddhau, yn nhrefn yr wyddor, a mwy.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Trefnu rhesi Casgliadau mewn trefn esgynnol neu ddisgynnol.';

  @override
  String get collectionsRowShowEpisodes => 'Dangos Penodau Unigol';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Ehangu sioeau teledu i ddangos pob pennod ar wahân.';

  @override
  String get displayGenresRows => 'Rhesi Genres Arddangos';

  @override
  String get displayGenresRowsSubtitle =>
      'Dangos rhesi Genres yn Adrannau Cartref.';

  @override
  String get genresRowSorting => 'Didoli Rhes Genres';

  @override
  String get genresRowSortingDescription =>
      'Trefnu rhesi Genres yn ôl dyddiad a ychwanegwyd, dyddiad rhyddhau, yn nhrefn yr wyddor, a mwy.';

  @override
  String get genresRowSortOrderDescription =>
      'Trefnu rhesi Genres mewn trefn esgynnol neu ddisgynnol.';

  @override
  String get genresRowItems => 'Eitemau Rhes Genres';

  @override
  String get genresRowItemsDescription =>
      'Dangos Ffilmiau, Cyfresi, neu\'r ddau yn rhesi Genres.';

  @override
  String get displayStudiosRows => 'Dangos Rhes Stiwdio';

  @override
  String get displayStudiosRowsSubtitle =>
      'Dangos y rhes Stiwdio yn Adrannau\'r Hafan.';

  @override
  String get sinceYouWatched => 'Ers i Chi Wylio';

  @override
  String get sinceYouWatchedRowTitle => 'Gan eich bod wedi gwylio';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Gan eich bod wedi gwylio \"$title\"';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Rhes Gan eich Bod Wedi Gwylio $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Dangos Rhesi Gan eich Bod Wedi Gwylio';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Dangos ac addasu rhesi Gan eich Bod Wedi Gwylio yn Adrannau\'r Hafan.';

  @override
  String get sinceYouWatchedSource => 'Ffynhonnell Argymhellion';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Dewiswch ffynhonnell argymhellion (algorithm lleol personol Argymhellion Moonfin, Argymhellion y Gweinydd o\'ch gweinydd cyfryngau, neu fetrigau tebygrwydd TMDb. Noder: Mae angen integreiddio Seerr ar gyfer argymhellion ar-lein).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Argymhellion y Gweinydd';

  @override
  String get sinceYouWatchedSourceOnline => 'Tebygrwydd TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Math o Ffynhonnell';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Dewiswch y math o eitemau i\'w hargymell';

  @override
  String get sinceYouWatchedSourceItem => 'Eitem Ffynhonnell';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Dewiswch pa eitem ffynhonnell i seilio argymhellion arni';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Gwyliwyd yn Ddiweddar';

  @override
  String get sinceYouWatchedNumRows => 'Nifer y Rhesi i\'w Hychwanegu';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Dewiswch faint o resi Gan eich Bod Wedi Gwylio i\'w dangos (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched =>
      'Cynnwys Rhai a Wyliwyd o\'r Blaen';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Cynnwys eitemau wedi\'u gwylio mewn argymhellion';

  @override
  String get studiosRowSorting => 'Trefnu Rhesi Stiwdio';

  @override
  String get studiosRowSortingDescription =>
      'Rhes stiwdios yn ôl enw, wedi\'u hychwanegu\'n ddiweddar, a mwy.';

  @override
  String get studiosRowSortOrderDescription =>
      'Dewiswch drefn esgynnol neu ddisgynnol.';

  @override
  String get selectStudiosToInclude => 'Dewis Stiwdios i\'w Cynnwys';

  @override
  String get selectStudiosToIncludeDescription =>
      'Dewiswch pa stiwdios y dylid eu cynnwys ar res yr hafan.';

  @override
  String get selectAllStudios => 'Dewiswch Pawb';

  @override
  String get deselectAllStudios => 'Dad-ddewis y Cyfan';

  @override
  String get tvStudiosFilter => 'Stiwdios Teledu';

  @override
  String get movieStudiosFilter => 'Stiwdios Ffilm';

  @override
  String get selectedStudiosFilter => 'Stiwdios a Ddewiswyd';

  @override
  String get unselectedStudiosFilter => 'Stiwdios na Ddewiswyd';

  @override
  String get filtersHeader => 'Hidlau';

  @override
  String get showHeader => 'Dangos';

  @override
  String get displayPlaylistsRows => 'Dangos Rhesi Rhestrau Chwarae';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Dangos rhesi Rhestrau Chwarae yn yr Adrannau Cartref.';

  @override
  String get playlistsRowSorting => 'Trefnu Rhesi\'r Rhestrau Chwarae';

  @override
  String get playlistsRowSortingDescription =>
      'Trefnu rhesi\'r Rhestrau Chwarae yn ôl y dyddiad ychwanegu, y dyddiad rhyddhau, yn nhrefn yr wyddor, a mwy.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Trefnu rhesi Rhestr Chwarae mewn trefn esgynnol neu ddisgynnol.';

  @override
  String get playlistsRowShowEpisodes => 'Dangos Penodau Unigol';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Ehangu sioeau teledu i ddangos pob pennod ar wahân.';

  @override
  String get displayAudioRows => 'Dangos Rhesi Sain';

  @override
  String get displayAudioRowsSubtitle =>
      'Dangos rhesi Sain yn yr Adrannau Cartref.';

  @override
  String get audioRowsSorting => 'Trefnu\'r Rhesi Sain';

  @override
  String get audioRowsSortingDescription =>
      'Trefnu rhesi Sain yn ôl y dyddiad ychwanegu, y dyddiad rhyddhau, yn nhrefn yr wyddor, a mwy.';

  @override
  String get audioRowsSortOrderDescription =>
      'Trefnu rhesi Sain mewn trefn esgynnol neu ddisgynnol.';

  @override
  String get sorting => 'Trefnu';

  @override
  String get imdbRowsSorting => 'Trefnu Rhesi IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Trefnwch resi IMDb yn ôl enw, dyddiad rhyddhau, graddfa, a mwy.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Trefnwch resi IMDb mewn trefn esgynnol neu ddisgynnol.';

  @override
  String get tmdbRowsSorting => 'Trefnu Rhesi TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Trefnwch resi TMDB yn ôl enw, dyddiad rhyddhau, graddfa a mwy.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Trefnwch resi TMDB mewn trefn esgynnol neu ddisgynnol.';

  @override
  String get seerrRowsSorting => 'Trefnu Rhesi Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Trefnwch resi Seerr yn ôl enw, dyddiad rhyddhau, graddfa, a mwy.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Trefnwch resi Seerr mewn trefn esgynnol neu ddisgynnol.';

  @override
  String get externalRowSortDefault => 'Rhagosodedig (Trefn y Rhestr)';

  @override
  String get externalRowSortName => 'Enw';

  @override
  String get externalRowSortReleaseDate => 'Dyddiad Rhyddhau';

  @override
  String get externalRowSortRating => 'Graddfa';

  @override
  String get externalRowSortPopularity => 'Poblogrwydd';

  @override
  String get externalRowSortShuffle => 'Cymysgu';

  @override
  String get audioPlaylists => 'Rhestrau Chwarae Sain';

  @override
  String get appearance => 'Gwedd';

  @override
  String get layout => 'Cynllun';

  @override
  String get theme => 'Thema';

  @override
  String get keyboard => 'Bysellfwrdd';

  @override
  String get navButtons => 'Botymau';

  @override
  String get rendering => 'Rendro';

  @override
  String get mpvConfiguration => 'Ffurfweddiad MPV';

  @override
  String get cardSize => 'Maint Cerdyn';

  @override
  String get externalPlayerApp => 'Ap chwaraewr allanol';

  @override
  String get externalPlayerAppDescription =>
      'Gosodwch chwaraewr allanol i alluogi\'r opsiwn chwarae gwasg-hir';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Dangos dewisydd ap pan fydd chwarae yn dechrau.';

  @override
  String get loadingInstalledPlayers =>
      'Wrthi\'n llwytho chwaraewyr sydd wedi\'u gosod…';

  @override
  String get connection => 'Cysylltiad';

  @override
  String get locallyDecodedCodecs => 'Codecau a Ddadgodir yn Lleol';

  @override
  String get transcodeTargetCodecs => 'Codecau Targed Trawsgodio';

  @override
  String get passthrough => 'Trosglwyddo';

  @override
  String get supportedOnThisDevice => 'Cefnogir ar y ddyfais hon';

  @override
  String get notSupportedOnThisDevice => 'Heb ei gefnogi ar y ddyfais hon';

  @override
  String get mediaPlayerBehavior => 'Ymddygiad Chwaraewr Cyfryngau';

  @override
  String get playbackEnhancements => 'Gwelliannau Chwarae';

  @override
  String get alwaysOn => 'Bob amser ymlaen.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Disodli Skip Outro gyda Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Dangoswch y troshaen Next Up yn lle\'r botwm Skip Outro.';

  @override
  String get playerRouting => 'Llwybro Chwaraewr';

  @override
  String get preferSoftwareDecoders => 'Gwell datgodyddion meddalwedd';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Defnyddiwch FFmpeg (sain) a libgav1 (AV1) cyn datgodyddion caledwedd. Analluoga os yw passthrough sain HDMI yn torri.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Chwarae Uniongyrchol HEVC (Dadgodio Meddalwedd)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Chwarae HEVC hyd at 1080p o\'r ffeil wreiddiol yn lle gofyn i\'r gweinydd ei thrawsgodio. Mae\'r Apple TV hwn yn ei dadgodio mewn meddalwedd, felly gall ffeiliau 10-did trwm neu rhai â chyfradd ddidau uchel chwarae\'n ysbeidiol.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Chwarae Uniongyrchol 4K AV1 (Dadgodio Meddalwedd)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Chwarae AV1 uwchlaw 1080p, gan gynnwys HDR10, o\'r ffeil wreiddiol yn lle gofyn i\'r gweinydd ei thrawsgodio. Mae\'r ddyfais hon yn dadgodio AV1 mewn meddalwedd, felly gall ffeiliau 4K trwm neu rhai â chyfradd ddidau uchel chwarae\'n ysbeidiol.';

  @override
  String get cadenceSlowdown => '24 fps llyfn ar deledu 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'Pan fydd Cydweddu Cyfradd Fframiau wedi\'i ddiffodd, chwaraewch fideo 24 fps 0.1% yn arafach fel ei fod yn cyd-fynd â\'r teledu heb golli fframiau. Nid yw\'n cael ei ddefnyddio pan gaiff sain ei throsglwyddo\'n uniongyrchol i dderbynnydd.';

  @override
  String get upscaleLowResolutionVideo => 'Uwchraddio fideo is na 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Yn hogi fideo SD a 720p i gyd-fynd â\'ch sgrin. Mae angen iOS, tvOS neu macOS 26 ac mae\'n defnyddio mwy o bŵer. Mae HDR a Dolby Vision yn chwarae fel arfer.';

  @override
  String get upscaleFullHdVideo => 'Uwchraddio fideo 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Yn hogi fideo 1080p ar sgriniau uwch na 1080p, fel teledu 4K. Mae angen iOS, tvOS neu macOS 26 ac mae\'n defnyddio mwy o bŵer. Ar Apple TV, mae Dolby Atmos mewn Dolby Digital Plus yn chwarae fel sain amgylchynol arferol.';

  @override
  String get upscaleAnimationLineArt => 'Uwchraddio anime gyda chelf llinell';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Yn defnyddio graddiwr ar gyfer animeiddio wedi\'i luniadu ar raglenni animeiddiedig ac unrhyw beth yn y genre Anime, hyd at 1080p. Mae angen iOS, tvOS neu macOS 26 ac mae\'n defnyddio mwy o bŵer.';

  @override
  String get hdrToneMapping => 'Mapio tôn HDR';

  @override
  String get hdrToneMappingDescription =>
      'Gosodwch hwn i ddisgleirdeb uchaf eich sgrin, a chaiff teitlau HDR10 a feistrolwyd yn fwy llachar eu mapio iddo yn Moonfin yn lle gan y sgrin. Mae angen tvOS neu macOS 26. Mae Dolby Vision a HDR10+ yn chwarae fel arfer. Ar Apple TV, mae Dolby Atmos mewn Dolby Digital Plus yn chwarae fel sain amgylchynol arferol.';

  @override
  String get binauralHeadphones => 'Sain ddeuclustiog ar gyfer clustffonau';

  @override
  String get binauralHeadphonesSubtitle =>
      'Yn chwarae sain 5.1 a 7.1 fel stereo 3D, fel bod sain amgylchynol yn dod o\'ch cwmpas. Defnyddir dim ond tra bod clustffonau wedi\'u cysylltu.';

  @override
  String get atmosSpeakerLayout => 'Cynllun seinyddion Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Yn cadw Dolby Atmos ar fideos y mae\'r Apple TV yn eu dadgodio ei hun, fel AV1. Dewiswch gynllun seinyddion eich derbynnydd neu far sain, neu gadewch ef wedi\'i ddiffodd os nad oes Atmos ganddo.';

  @override
  String get loudnessTarget => 'Targed cryfder sain';

  @override
  String get loudnessTargetDescription =>
      'Yn codi ffilmiau a rhaglenni a gymysgwyd yn dawel i gryfder sain cyfartal. Nid yw byth yn troi dim byd i lawr. Tra bo hwn ymlaen, mae Atmos yn chwarae fel sain amgylchynol arferol ac mae trosglwyddo sain yn uniongyrchol wedi\'i ddiffodd.';

  @override
  String get loudnessTargetStandard => 'Safonol (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Uchel (-16 LUFS)';

  @override
  String get bufferAhead => 'Byffro Ymlaen Llaw';

  @override
  String get bufferAheadDescription =>
      'Pa mor bell ymlaen y mae fideo yn llwytho wrth chwarae. Mae mwy yn helpu ar gysylltiad gwan ond yn defnyddio mwy o storfa. Nid yw hyn yn effeithio ar Deledu Byw na fideos wedi\'u trawsgodio.';

  @override
  String get bufferAheadWholeVideo => 'Y fideo cyfan';

  @override
  String get cadenceTipTitle => 'Troi Cydweddu Cyfradd Fframiau Ymlaen';

  @override
  String get cadenceTipMessage =>
      'Ni all y fideo hwn chwarae\'n llyfn ar gyfradd adnewyddu bresennol eich teledu. Ar eich Apple TV, agorwch Gosodiadau > Fideo a Sain > Cydweddu Cynnwys a throwch Cydweddu Cyfradd Fframiau ymlaen.';

  @override
  String get cadenceTipSlowdownHint =>
      'Neu drowch 24 fps llyfn ar deledu 60 Hz ymlaen yn Moonfin o dan Chwarae > Ansawdd a Dadgodio.';

  @override
  String get useExternalPlayer => 'Defnyddiwch chwaraewr allanol';

  @override
  String get useExternalPlayerSubtitle =>
      'Agorwch chwarae fideo yn eich ap allanol dethol ar Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Teledu Byw yn Unig';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Defnyddiwch y chwaraewr allanol ar gyfer Teledu Byw a chadwch bopeth arall yn y chwaraewr mewnol.';

  @override
  String get automaticQueuing => 'Ciwio Awtomatig';

  @override
  String get preferSdhSubtitles => 'Gwell isdeitlau SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Blaenoriaethu traciau is-deitl SDH/CC wrth ddewis yn awtomatig.';

  @override
  String get preferTextSubtitles => 'Ffafrio Isdeitlau Testun';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Rhoi blaenoriaeth i isdeitlau testun (SRT, VTT) dros fformatau delwedd (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Ffafrio Isdeitlau Allanol';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Rhoi blaenoriaeth i ffeiliau isdeitlau allanol dros draciau wedi\'u hymgorffori.';

  @override
  String get rewindSubtitles => 'Isdeitlau wrth Ailddirwyn Byr';

  @override
  String get rewindSubtitlesDescription =>
      'Gyda\'r isdeitlau wedi\'u diffodd, mae mynd yn ôl 30 eiliad neu lai yn eu dangos nes bod y chwarae yn dal i fyny.';

  @override
  String get quickSubtitleToggle => 'Newid Isdeitlau\'n Gyflym';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Pwyswch I Fyny tra bo\'r rheolyddion wedi\'u cuddio neu bwyswch yn fyr ar fotwm CC y teclyn rheoli i droi isdeitlau ymlaen ac i ffwrdd. Pwyswch yn hir ar CC i ddewis trac.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Tapiwch y botwm isdeitlau i droi isdeitlau ymlaen ac i ffwrdd. Pwyswch yn hir arno i ddewis trac.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Pwyswch C neu gliciwch y botwm isdeitlau i droi isdeitlau ymlaen ac i ffwrdd. Pwyswch yn hir ar y botwm i ddewis trac.';

  @override
  String get quickSubtitleToggleToast => 'Hysbysiad Newid Isdeitlau';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Dangos hysbysiad byr wrth droi isdeitlau ymlaen neu i ffwrdd yn gyflym.';

  @override
  String get playerSubtitlesOff => 'Isdeitlau: I ffwrdd';

  @override
  String playerSubtitlesOn(String track) {
    return 'Isdeitlau: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Dim isdeitlau ar gael';

  @override
  String get webDiagnostics => 'Diagnosteg gwe';

  @override
  String get webDiagnosticsTitle => 'Moonfin Diagnosteg Gwe';

  @override
  String get webDiagnosticsIntro =>
      'Defnyddiwch y dudalen hon i wneud diagnosis o broblemau cysylltedd porwr (CORS, cynnwys cymysg, a gosodiadau darganfod).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Canfod Methiant Cynnwys Cymysg';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Wedi canfod CORS/Methiant Rhag Hedfan';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Canfu Moonfin dudalen HTTPS yn ceisio galw URL gweinydd HTTP. Mae porwyr yn rhwystro\'r cais hwn cyn iddo gyrraedd eich gweinydd.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Canfu Moonfin fethiant cais ar lefel porwr a achosir yn aml gan fod penawdau CORS neu rag-hedfan ar goll ar y gweinydd cyfryngau.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL targed: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Manylion: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Cyd-destun Amser Rhedeg Presennol';

  @override
  String get webDiagnosticsOrigin => 'Tarddiad';

  @override
  String get webDiagnosticsScheme => 'Cynllun';

  @override
  String get webDiagnosticsPluginMode => 'Modd Ategyn';

  @override
  String get webDiagnosticsWebRtcScan => 'Sgan WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL Gweinydd dan Orfod';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL Gweinydd Diofyn';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL Dirprwy Darganfod';

  @override
  String get notConfigured => 'heb ei ffurfweddu';

  @override
  String get webDiagnosticsMixedContent => 'Cynnwys Cymysg';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Mae\'r dudalen hon wedi\'i llwytho dros HTTPS, ond mae un neu fwy o URLau wedi\'u ffurfweddu yn HTTP. Mae porwyr yn rhwystro tudalennau HTTPS rhag galw APIs HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Trwsio: gwasanaethwch eich gweinydd cyfryngau neu bwynt terfyn dirprwy trwy HTTPS, neu llwythwch Moonfin dros HTTP ar rwydweithiau lleol dibynadwy yn unig.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Dim ffurfweddiad cynnwys cymysg amlwg wedi\'i ganfod o\'r gosodiadau amser rhedeg cyfredol.';

  @override
  String get webDiagnosticsCorsChecklist => 'Rhestr Wirio CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Caniatáu tarddiad y porwr yn Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Cynnwys Awdurdodi, X-Emby-Authorization, a X-Emby-Token yn Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Amrediad Cynnwys-Ystod a Derbyn-Ystod ar gyfer ffrydio a cheisio ymddygiad.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Dychwelwch 204 i geisiadau rhag-hedfan OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Darn Pennawd Enghreifftiol (arddull nginx)';

  @override
  String get note => 'Nodyn';

  @override
  String get webDiagnosticsNonWebNote =>
      'Mae\'r llwybr diagnosteg hwn wedi\'i fwriadu ar gyfer adeiladu gwe. Os ydych chi\'n gweld hwn ar lwyfan arall, efallai na fydd y gwiriadau hyn yn berthnasol.';

  @override
  String get backToServerSelect => 'Yn ôl i Dewis Gweinydd';

  @override
  String get signOutAllUsers => 'Allgofnodi Pob Defnyddiwr';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Gwrthodir caniatâd meicroffon yn barhaol. Ei alluogi mewn gosodiadau system.';

  @override
  String get voiceSearchPermissionRequired =>
      'Mae angen caniatâd meicroffon ar gyfer chwiliad llais.';

  @override
  String get voiceSearchNoMatch => 'Heb ddal hynny. Ceisiwch eto.';

  @override
  String get voiceSearchNoSpeechDetected => 'Dim lleferydd wedi\'i ganfod.';

  @override
  String get voiceSearchMicrophoneError => 'Gwall meicroffon.';

  @override
  String get voiceSearchNeedsInternet =>
      'Mae angen rhyngrwyd ar gyfer chwiliad llais.';

  @override
  String get voiceSearchServiceBusy =>
      'Mae gwasanaeth llais yn brysur. Ceisiwch eto.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Gwrthodir caniatâd meicroffon yn barhaol.';

  @override
  String get microphonePermissionDenied => 'Gwrthodir caniatâd meicroffon.';

  @override
  String get speechRecognitionUnavailable =>
      'Nid yw system adnabod llais ar gael ar y ddyfais hon.';

  @override
  String get openIosRoutePicker => 'Agor codwr llwybr iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Nid yw dewiswr llwybr AirPlay ar gael ar y ddyfais hon.';

  @override
  String get videos => 'Fideos';

  @override
  String get programs => 'Rhaglenni';

  @override
  String get songs => 'Caneuon';

  @override
  String get photoAlbums => 'Albymau Lluniau';

  @override
  String get photos => 'Lluniau';

  @override
  String get people => 'Pobl';

  @override
  String get recentlyReleasedEpisodes => 'Pennodau a Ryddhawyd yn Ddiweddar';

  @override
  String get watchAgain => 'Gwyliwch Eto';

  @override
  String get guestAppearances => 'Ymddangosiadau Gwesteion';

  @override
  String get appearancesSeerr => 'Ymddangosiadau (Seerr)';

  @override
  String get crewContributionsSeerr => 'Cyfraniadau\'r Criw (Seerr)';

  @override
  String get personWebsite => 'Gwefan swyddogol';

  @override
  String get watchWithGroup => 'Gwyliwch gyda\'r grŵp';

  @override
  String get watchPartyGroupSubtitles => 'Isdeitlau i bawb';

  @override
  String get watchPartyOwnSubtitles => 'Dewis pob person';

  @override
  String get watchPartyLobby => 'Yn y lobi';

  @override
  String get watchPartyUpNextLabel => 'Nesaf';

  @override
  String get watchPartyRoomSettings => 'Gosodiadau\'r ystafell';

  @override
  String get watchPartyCodeOrLink => 'Cod ystafell neu ddolen wahodd';

  @override
  String get watchPartyCopyInvite => 'Copïo dolen wahodd';

  @override
  String get watchPartyInviteCopied => 'Copïwyd y ddolen wahodd';

  @override
  String get watchPartyLetEveryoneVote =>
      'Gadael i bawb bleidleisio ar ffilmiau';

  @override
  String get watchPartyVoteHelp =>
      'Ychwanegwch ffilmiau i bawb bleidleisio arnynt, yna chwaraewch yr un rydych chi am ei gwylio. Chi sy\'n dewis penodau teledu o hyd.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Pleidleisiwch dros yr hyn rydych chi am ei wylio. Bydd y gwesteiwr yn chwarae un.';

  @override
  String get watchPartySearchMovies => 'Chwilio am ffilmiau';

  @override
  String get watchPartyNoSuggestions =>
      'Dim ffilmiau i bleidleisio arnynt eto.';

  @override
  String get watchPartySuggested => 'Ychwanegwyd at bleidlais y Parti Gwylio';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pleidlais',
      many: '$count phleidlais',
      few: '$count pleidlais',
      two: '$count bleidlais',
      one: '$count bleidlais',
      zero: '$count o bleidleisiau',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Parti Gwylio';

  @override
  String get watchPartyUnavailable =>
      'Nid yw\'r gweinydd hwn yn cynnig Parti Gwylio.';

  @override
  String get watchPartyRoomCode => 'Cod ystafell';

  @override
  String get watchPartyStart => 'Dechrau parti gwylio';

  @override
  String get watchPartyPickTitle =>
      'Agorwch deitl a dewiswch Gwylio gyda grŵp i ddewis beth mae pawb yn ei wylio.';

  @override
  String get watchPartyWaitingForHost =>
      'Yn aros i\'r gwesteiwr ddewis rhywbeth.';

  @override
  String get watchPartyShareCode =>
      'Mae eraill yn ymuno gyda\'r cod hwn o\'u sgrin Parti Gwylio.';

  @override
  String get watchPartyReconnecting => 'Yn ailgysylltu…';

  @override
  String get watchPartyOffline => 'all-lein';

  @override
  String get watchPartyStartForEveryone => 'Dechrau i bawb';

  @override
  String watchPartyResumeAt(String time) {
    return 'Ailddechrau o $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Cychwyn o\'r dechrau';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Lle stopiodd $name, y pwynt cynharaf y mae unrhyw un yma wedi\'i gyrraedd.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Y pwynt cynharaf y mae unrhyw un yma wedi\'i gyrraedd.';

  @override
  String get watchPartyResumeYours =>
      'Lle y gwnaethoch stopio. Mae pawb yn dechrau o\'r fan honno.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nid yw $count person wedi dechrau eto.',
      many: 'Nid yw $count pherson wedi dechrau eto.',
      few: 'Nid yw $count pherson wedi dechrau eto.',
      two: 'Nid yw $count berson wedi dechrau eto.',
      one: 'Nid yw $count person wedi dechrau eto.',
      zero: 'Nid yw $count o bobl wedi dechrau eto.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Yn ôl i\'r lobi';

  @override
  String get watchPartyGuestsCanPause => 'Gall gwesteion chwarae ac oedi';

  @override
  String get watchPartyEnd => 'Gorffen i bawb';

  @override
  String get watchPartyEnded => 'Mae\'r Parti Gwylio wedi dod i ben.';

  @override
  String get watchPartyStaged => 'Dewiswyd ar gyfer y Parti Gwylio';

  @override
  String watchPartyUpNext(String title) {
    return 'Nesaf: $title';
  }

  @override
  String get watchParties => 'Wedi galluogi SyncPlay';

  @override
  String get watchPartyStartWith => 'Dechrau partïon gyda';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Sgwrsio, ymatebion a phleidleisio. Yn rhedeg ar Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Nodwedd Jellyfin ei hun. Gall ffrindiau ar apiau Jellyfin eraill ymuno.';

  @override
  String get watchPartyServiceNote =>
      'Gallwch ymuno ag ystafelloedd o\'r ddau fath. Mae hyn dim ond yn dewis beth rydych yn ei ddechrau.';

  @override
  String get watchPartyDuringParty => 'Yn ystod parti';

  @override
  String get watchPartyChatOverlay => 'Dangos sgwrs dros y fideo';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Mae negeseuon newydd yn ymddangos am ychydig eiliadau';

  @override
  String get watchPartyAlerts => 'Rhybuddion parti';

  @override
  String get watchPartyAlertsSubtitle =>
      'Rhowch wybod i mi pan fydd rhywun ar y gweinydd hwn yn dechrau un';

  @override
  String get watchPartyJoinWithCode => 'Ymuno â chod';

  @override
  String get watchPartyOnThisServer => 'Ar y gweinydd hwn';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count ar y gweinydd hwn';
  }

  @override
  String get watchPartyRoomsHint =>
      'Mae angen mynediad at yr eitem arnoch i ymuno. Mae ystafell yn cau pan fydd y person olaf yn gadael.';

  @override
  String get watchPartyRoomsEmpty =>
      'Mae partïon y gallwch eu gwylio yn ymddangos yma. Oes gennych chi god gan rywun? Dewiswch Ymuno â chod.';

  @override
  String get watchPartyPasteHint =>
      'Mae gludo dolen wahodd yma\'n gweithio hefyd. Ar ffôn, mae\'r ddolen yn agor Moonfin yn syth i mewn i\'r parti.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yn gwylio',
      many: '$count yn gwylio',
      few: '$count yn gwylio',
      two: '$count yn gwylio',
      one: '$count yn gwylio',
      zero: '$count yn gwylio',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Parti $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Pawb yn rheoli';

  @override
  String get watchPartyVotingNow => 'Yn pleidleisio ar beth i\'w wylio';

  @override
  String get watchPartyNeedsMoonbase =>
      'Mae angen Moonbase ar y gweinydd hwn ar gyfer Partïon Gwylio';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Gofynnwch i bwy bynnag sy\'n rhedeg y gweinydd osod ategyn Moonbase. Ar Jellyfin, mae SyncPlay yn dal i weithio hebddo.';

  @override
  String get watchPartyWrongPin => 'Ni weithiodd y PIN hwnnw. Ceisiwch eto.';

  @override
  String get watchPartyTooManyTries => 'Gormod o ymgeisiau. Arhoswch funud.';

  @override
  String get watchPartyFull => 'Mae\'r parti hwn yn llawn.';

  @override
  String get watchPartyNoSuchCode => 'Does dim ystafell gyda\'r cod hwnnw.';

  @override
  String get watchPartyNoAccess =>
      'Nid oes gennych fynediad at yr hyn maen nhw\'n ei wylio.';

  @override
  String get watchPartyRemoved => 'Mae\'r gwesteiwr wedi\'ch tynnu o\'r parti.';

  @override
  String get watchPartyYours => 'Eich parti gwylio';

  @override
  String get watchPartyInviteHint =>
      'Gludwch hi mewn unrhyw sgwrs. Mae\'n agor tudalen ar y gweinydd hwn gyda botwm Agor yn Moonfin.';

  @override
  String get watchPartySendInvite => 'Anfonwch y gwahoddiad';

  @override
  String get watchPartyScanInvite =>
      'Sganiwch gyda\'ch ffôn i gael y ddolen wahoddiad, yna anfonwch hi oddi yno. Neu rhannwch y cod yn unig.';

  @override
  String get watchPartyStartsTogether =>
      'Mae Chwarae yn aros am chwaraewr pawb, 10 eiliad ar y mwyaf, yna\'n cyfrif i lawr 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Wedi cysoni';

  @override
  String get watchPartyStatusCatchingUp => 'Yn dal i fyny';

  @override
  String get watchPartyStatusBuffering => 'Yn byffro';

  @override
  String get watchPartyStatusNotWatching => 'Ddim yn gwylio';

  @override
  String get watchPartyStatusReady => 'Parod';

  @override
  String get watchPartyStatusJoining => 'Yn ymuno';

  @override
  String get watchPartyHost => 'Gwesteiwr';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Yn aros am chwaraewr $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aros am $count chwaraewr',
      many: 'Aros am $count chwaraewr',
      few: 'Aros am $count chwaraewr',
      two: 'Aros am $count chwaraewr',
      one: 'Aros am $count chwaraewr',
      zero: 'Aros am $count o chwaraewyr',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Yn dechrau beth bynnag ymhen $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Yn dechrau gyda\'n gilydd';

  @override
  String watchPartyToastPaused(String name) {
    return 'Rhoddodd $name ar saib';
  }

  @override
  String watchPartyToastResumed(String name) {
    return 'Ailddechreuodd $name';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return 'Neidiodd $name i $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return 'Ymunodd $name';
  }

  @override
  String watchPartyToastLeft(String name) {
    return 'Gadawodd $name';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return 'Newidiodd $name i $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Chi yw\'r gwesteiwr nawr';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name yw\'r gwesteiwr nawr';
  }

  @override
  String get watchPartyToastEveryoneControls => 'Gall pawb reoli chwarae nawr';

  @override
  String get watchPartyToastHostControls =>
      'Dim ond y gwesteiwr sy\'n rheoli chwarae nawr';

  @override
  String get watchPartyOnlyHostControls =>
      'Dim ond y gwesteiwr all reoli chwarae.';

  @override
  String get watchPartyToastReconnecting => 'Yn ailgysylltu â\'r parti…';

  @override
  String get watchPartyToastReconnected => 'Yn ôl yn y parti';

  @override
  String watchPartyToastEnded(String name) {
    return 'Daeth $name â\'r parti i ben';
  }

  @override
  String get watchPartyChat => 'Sgwrs';

  @override
  String get watchPartySendToParty => 'Anfon i\'r parti';

  @override
  String get watchPartyBackToClose => 'Yn ôl i gau';

  @override
  String get watchPartyType => 'Math';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Dim siawns';

  @override
  String get watchPartyReplyPausePlease => 'Oedwch os gwelwch yn dda';

  @override
  String get watchPartyReplyBrb => 'Yn ôl yn fuan';

  @override
  String get watchPartyReplyAgain => 'Eto!';

  @override
  String get watchPartyReactionLove => 'Caru';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Waw';

  @override
  String get watchPartyReactionSad => 'Trist';

  @override
  String get watchPartyReactionFire => 'Tân';

  @override
  String get watchPartyReactionPopcorn => 'Popcorn';

  @override
  String get watchPartyMakeHost => 'Gwneud yn westeiwr';

  @override
  String get watchPartyEveryoneControls => 'Gall pawb reoli chwarae';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Gall unrhyw un chwarae, oedi ac hepgor';

  @override
  String get watchPartyRoomPin => 'PIN yr Ystafell';

  @override
  String get watchPartyRoomPinHint => 'Gofyn am PIN cyn i unrhyw un ymuno';

  @override
  String get watchPartyPinDigits => '4 i 8 digid';

  @override
  String get watchPartyLeave => 'Gadael';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Gadael · $name sy\'n cynnal';
  }

  @override
  String watchPartyStartedBy(String name) {
    return 'Dechreuodd $name barti gwylio';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count yn y lobi',
      many: '$title · $count yn y lobi',
      few: '$title · $count yn y lobi',
      two: '$title · $count yn y lobi',
      one: '$title · $count yn y lobi',
      zero: '$title · $count yn y lobi',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Mae\'n gyntaf yn Partïon Gwylio ar yr Hafan';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Mae\'r gwahoddiad hwn ar gyfer gweinydd nad ydych chi wedi\'i ychwanegu eto, $address. Ychwanegwch ef a mewngofnodwch i ymuno.';
  }

  @override
  String get disk => 'Disg';

  @override
  String get openInBrowser => 'Agor yn Porwr';

  @override
  String get achievementBadges => 'Bathodynnau Cyflawniad';

  @override
  String get achievementBadgesSubtitle =>
      'Bathodynnau, safleoedd a chwestiau a enillir o\'r hyn rydych chi\'n ei wylio';

  @override
  String get achievementsBadges => 'Bathodynnau';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked o\'r $total bathodyn';
  }

  @override
  String get achievementsUnlockToasts => 'Hysbysiadau Datgloi';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Dangos hysbysiad pan fyddwch yn datgloi bathodyn';

  @override
  String get achievementsUnlockedNotification => 'Cyflawniad wedi\'i ddatgloi';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cyflawniad wedi\'u datgloi',
      many: '$count chyflawniad wedi\'u datgloi',
      few: '$count chyflawniad wedi\'u datgloi',
      two: '$count gyflawniad wedi\'u datgloi',
      one: '$count cyflawniad wedi\'i ddatgloi',
      zero: '$count o gyflawniadau wedi\'u datgloi',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count mwy';
  }

  @override
  String get achievementsQuests => 'Cwestiau';

  @override
  String achievementsQuestCount(int count) {
    return '$count wedi\'u cwblhau';
  }

  @override
  String get achievementsLeaderboard => 'Bwrdd Arweinwyr';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Sut rydych chi\'n cymharu â defnyddwyr eraill ar y gweinydd hwn';

  @override
  String get achievementsRecap => 'Crynodeb';

  @override
  String get achievementsRecapSubtitle =>
      'Beth rydych wedi\'i wylio yn ddiweddar';

  @override
  String get achievementsLibraryCompletion => 'Cwblhau\'r llyfrgell';

  @override
  String achievementsLibraryCount(int count) {
    return '$count llyfrgell';
  }

  @override
  String achievementsScore(int score) {
    return '$score pwynt';
  }

  @override
  String get achievementsScoreLabel => 'Sgôr';

  @override
  String get achievementsTopRank => 'Wedi cyrraedd y safle uchaf';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points pwynt i gyrraedd $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Rhediad $days diwrnod';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Gorau: $days diwrnod';
  }

  @override
  String get achievementsShowcase => 'Arddangosfa';

  @override
  String get achievementsUnlocked => 'Wedi datgloi';

  @override
  String get achievementsLocked => 'Ar glo';

  @override
  String get achievementsNothingHere => 'Dim byd yma eto.';

  @override
  String get achievementsHiddenBadge => 'Cyflawniad cudd';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Datglowyd $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points pwynt';
  }

  @override
  String get achievementsDailyQuests => 'Dyddiol';

  @override
  String get achievementsWeeklyQuests => 'Wythnosol';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Cyfnewid cwestiau dyddiol';

  @override
  String get achievementsRerollWeekly => 'Cyfnewid cwestiau wythnosol';

  @override
  String get achievementsRerollOffer => 'Cyfnewid y set hon am un wahanol';

  @override
  String get achievementsRerollSpentDaily =>
      'Defnyddiwyd heddiw, bydd yn ôl am hanner nos UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Defnyddiwyd yr wythnos hon, bydd yn ôl ddydd Llun UTC';

  @override
  String get achievementsRerollConfirm => 'Cyfnewid y cwestiau hyn?';

  @override
  String get achievementsRerollConfirmBody =>
      'Cewch un ail-ddewis dyddiol ac un wythnosol, ac mae hyn yn ei ddefnyddio.';

  @override
  String get achievementsRerollFailed =>
      'Ni ellid ail-rolio\'r cwestiau hynny.';

  @override
  String get achievementsSuggested => 'Eitemau a awgrymir i\'w gwylio';

  @override
  String get achievementsNoSuggestions =>
      'Dim byd i\'w awgrymu ar gyfer y bathodyn hwn.';

  @override
  String get achievementsProgressLabel => 'Cynnydd';

  @override
  String get achievementsLoadout => 'Cyfarpar';

  @override
  String get achievementsLoadoutSubtitle =>
      'Sgôr i\'w wario a\'r hwbiau sydd gennych';

  @override
  String get achievementsAppearance => 'Gwedd';

  @override
  String get achievementsAppearanceSubtitle =>
      'Yr afatar a\'r teitl ar eich proffil';

  @override
  String get achievementsAvatars => 'Afatarau';

  @override
  String get achievementsTitles => 'Teitlau';

  @override
  String get achievementsEquipped => 'Wedi\'i Wisgo';

  @override
  String get achievementsOwned => 'Yn eich meddiant';

  @override
  String achievementsEarnedAt(int score) {
    return 'Enillir ar sgôr oes o $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Nid oes gan y gweinydd hwn unrhyw afatarau na theitlau i\'w gwisgo.';

  @override
  String get achievementsAppearanceFailed => 'Ni ellid newid golwg y proffil.';

  @override
  String get achievementsPowerUps => 'Eitemau Hwb';

  @override
  String get achievementsStats => 'Ystadegau';

  @override
  String get achievementsStatsSubtitle =>
      'Eich recordiau a sut mae\'r gweinydd yn dod ymlaen';

  @override
  String get achievementsStatsWatched => 'Gwyliwyd';

  @override
  String get achievementsStatsBests => 'Y gorau';

  @override
  String get achievementsStatsHabits => 'Arferion';

  @override
  String get achievementsStatsVariety => 'Amrywiaeth';

  @override
  String get achievementsStatsServer => 'Y gweinydd hwn';

  @override
  String get achievementsStatsClock => 'Pryd rydych yn gwylio';

  @override
  String get achievementsStatItems => 'Eitemau wedi\'u gwylio';

  @override
  String get achievementsStatMovies => 'Ffilmiau a wyliwyd';

  @override
  String get achievementsStatSeries => 'Cyfresi wedi\'u gorffen';

  @override
  String get achievementsStatHours => 'Oriau o wylio';

  @override
  String get achievementsStatDays => 'Diwrnodau o wylio';

  @override
  String get achievementsStatRewatches => 'Ail-wyliadau';

  @override
  String get achievementsStatBestWatchStreak => 'Rhediad gwylio gorau';

  @override
  String get achievementsStatBestLoginStreak => 'Rhediad mewngofnodi gorau';

  @override
  String get achievementsStatMostEpisodes =>
      'Nifer mwyaf o benodau mewn diwrnod';

  @override
  String get achievementsStatMostMovies =>
      'Nifer mwyaf o ffilmiau mewn diwrnod';

  @override
  String get achievementsStatLongestItem => 'Eitem unigol hiraf';

  @override
  String get achievementsStatBestCombo => 'Cyfuniad gorau';

  @override
  String get achievementsStatLateNight => 'Sesiynau hwyr y nos';

  @override
  String get achievementsStatEarlyMorning => 'Sesiynau bore cynnar';

  @override
  String get achievementsStatWeekend => 'Sesiynau penwythnos';

  @override
  String get achievementsStatDaysSignedIn => 'Diwrnodau wedi mewngofnodi';

  @override
  String get achievementsStatLibraries => 'Llyfrgelloedd yr ymwelwyd â nhw';

  @override
  String get achievementsStatGenres => 'Genres wedi\'u gwylio';

  @override
  String get achievementsStatDecades => 'Degawdau a wyliwyd';

  @override
  String get achievementsStatCountries => 'Gwledydd a wyliwyd';

  @override
  String get achievementsStatLanguages => 'Ieithoedd wedi\'u gwylio';

  @override
  String get achievementsStatUsers => 'Defnyddwyr';

  @override
  String get achievementsStatBadgesUnlocked => 'Bathodynnau wedi\'u datgloi';

  @override
  String get achievementsStatScoreEarned => 'Sgôr a enillwyd';

  @override
  String get achievementsStatCommonBadge => 'Bathodyn mwyaf cyffredin';

  @override
  String get achievementsActivity => 'Gweithgaredd';

  @override
  String get achievementsActivitySubtitle =>
      'Beth mae\'r gweinydd wedi\'i ddatgloi yn ddiweddar';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user wedi datgloi $badge';
  }

  @override
  String get achievementsShop => 'Siop';

  @override
  String get achievementsShopSubtitle => 'Gwario sgôr ar ragor o hybiau';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Dim byd ar werth ar hyn o bryd.';

  @override
  String get achievementsBuyConfirm => 'Prynu hwn?';

  @override
  String get achievementsBuyConfirmBody => 'Daw hyn yn syth o\'ch banc sgôr.';

  @override
  String get achievementsBuyFailed => 'Ni ellid prynu hynny.';

  @override
  String get achievementsScoreBank => 'Cronfa sgôr';

  @override
  String get achievementsBoost => 'Hwb XP';

  @override
  String get achievementsBoostBody =>
      'Yn dyblu\'r sgôr am awr. Mae ei ddefnyddio eto yn ailddechrau\'r awr.';

  @override
  String get achievementsDoubleCredit => 'Credyd Dwbl';

  @override
  String get achievementsDoubleCreditBody =>
      'Mae\'r peth nesaf y byddwch yn ei orffen yn cyfrif ddwywaith tuag at fathodynnau.';

  @override
  String get achievementsStreakFreeze => 'Rhewi Rhediad';

  @override
  String get achievementsStreakFreezeBody =>
      'Yn cwmpasu un diwrnod a gollwyd. Dim ond un y gellir ei gadw.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gennych',
      many: '$count gennych',
      few: '$count gennych',
      two: '$count gennych',
      one: '$count gennych',
      zero: 'Dim un gennych',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Ar waith nawr';

  @override
  String get achievementsUsePowerUp => 'Defnyddio\'r hwb hwn?';

  @override
  String get achievementsUsePowerUpBody =>
      'Bydd yn cael ei wario cyn gynted ag y byddwch chi\'n cadarnhau.';

  @override
  String get achievementsPowerUpFailed => 'Ni ellid defnyddio\'r hwb hwnnw.';

  @override
  String get achievementsHours => 'Oriau';

  @override
  String get achievementsStreak => 'Rhediad';

  @override
  String get achievementsPeriodWeek => 'Wythnos';

  @override
  String get achievementsPeriodMonth => 'Mis';

  @override
  String get achievementsPeriodYear => 'Blwyddyn';

  @override
  String achievementsDaysWatched(int count) {
    return '$count diwrnod o wylio';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count bathodyn a enillwyd';
  }

  @override
  String get achievementsTopDirectors => 'Prif gyfarwyddwyr';

  @override
  String get achievementsTopActors => 'Prif actorion';

  @override
  String get achievementsLoadFailed => 'Ni ellid llwytho eich cyflawniadau.';

  @override
  String get friends => 'Ffrindiau';

  @override
  String get friendsSubtitle =>
      'Gweld pwy sydd ar-lein a sgwrsio gyda phobl ar y gweinydd hwn';

  @override
  String get friendsShowButton => 'Dangos Botwm Ffrindiau';

  @override
  String get friendsShowButtonSubtitle =>
      'Ffrindiau a sgwrs o ategyn Achievement Badges';

  @override
  String get friendsMessages => 'Negeseuon';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neges heb eu darllen',
      many: '$count neges heb eu darllen',
      few: '$count neges heb eu darllen',
      two: '$count neges heb eu darllen',
      one: '$count neges heb ei darllen',
      zero: 'Dim negeseuon heb eu darllen',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Ceisiadau cyfeillgarwch';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yn aros amdanoch',
      many: '$count yn aros amdanoch',
      few: '$count yn aros amdanoch',
      two: '$count yn aros amdanoch',
      one: '$count yn aros amdanoch',
      zero: 'Dim byd yn aros',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Ychwanegu ffrindiau';

  @override
  String get friendsAddSubtitle => 'Dod o hyd i bobl ar y gweinydd hwn';

  @override
  String get friendsPrivacy => 'Preifatrwydd';

  @override
  String get friendsPrivacySubtitle => 'Beth gall eich ffrindiau ei weld';

  @override
  String get friendsOnline => 'Ar-lein';

  @override
  String get friendsOffline => 'All-lein';

  @override
  String get friendsNone =>
      'Dim ffrindiau eto. Ychwanegwch bobl o\'r gweinydd hwn i\'w gweld yma.';

  @override
  String friendsWatching(String title) {
    return 'Yn gwylio $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Gwyliwyd $title ddiwethaf';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Gwelwyd ddiwethaf $time';
  }

  @override
  String get friendsLoadFailed =>
      'Ni ellid llwytho hwn. Gwiriwch eich cysylltiad a cheisiwch eto.';

  @override
  String get friendsActionFailed =>
      'Ni weithiodd hynny. Ceisiwch eto ymhen ychydig.';

  @override
  String get friendsIncoming => 'Yn aros amdanoch';

  @override
  String get friendsOutgoing => 'Anfonwyd gennych chi';

  @override
  String get friendsNoRequests => 'Dim ceisiadau ffrind.';

  @override
  String get friendsAccept => 'Derbyn';

  @override
  String get friendsDecline => 'Dirywiad';

  @override
  String get friendsCancelRequest => 'Canslo cais';

  @override
  String friendsRequestFrom(String name) {
    return 'Mae $name eisiau bod yn ffrindiau';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Tynnu\'r cais rydych wedi\'i anfon at $name yn ôl?';
  }

  @override
  String get friendsSearchHint => 'Chwilio pobl';

  @override
  String get friendsNoMatches => 'Does neb yn cyfateb i\'r enw hwnnw.';

  @override
  String friendsRequestSent(String name) {
    return 'Anfonwyd cais at $name';
  }

  @override
  String get friendsSendRequest => 'Ychwanegu fel ffrind';

  @override
  String get friendsSendMessage => 'Anfon neges';

  @override
  String friendsOpenItem(String title) {
    return 'Agor $title';
  }

  @override
  String get friendsRemove => 'Tynnu ffrind';

  @override
  String friendsRemoveBody(String name) {
    return 'Tynnu $name o\'ch ffrindiau? Gallwch eu hychwanegu eto yn ddiweddarach.';
  }

  @override
  String get friendsBlock => 'Blocio';

  @override
  String get friendsUnblock => 'Datflocio';

  @override
  String friendsBlockBody(String name) {
    return 'Blocio $name? Ni fydd yr un ohonoch yn gallu anfon neges uniongyrchol at eich gilydd. Bydd sgyrsiau grŵp rydych chi\'n eu rhannu yn parhau ar agor.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Datflocio $name?';
  }

  @override
  String get friendsBlocked => 'Defnyddwyr wedi\'u blocio';

  @override
  String friendsProfileHidden(String name) {
    return 'Mae proffil $name yn breifat.';
  }

  @override
  String get friendsAppearOffline => 'Ymddangos yn All-lein';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Mae ffrindiau bob amser yn eich gweld all-lein';

  @override
  String get friendsHideNowPlaying => 'Cuddio\'r Hyn Rwy\'n ei Wylio';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Mae ffrindiau\'n dal i\'ch gweld ar-lein, ond nid beth sy\'n chwarae';

  @override
  String get friendsHideLastWatched => 'Cuddio\'r Hyn a Wyliais yn Ddiwethaf';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Ni fydd ffrindiau\'n gweld beth a wylioch ddiwethaf tra byddwch all-lein';

  @override
  String get friendsMessageNotifications => 'Hysbysiadau Negeseuon';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Dangos baner pan fydd ffrind yn anfon neges atoch chi';

  @override
  String get friendsMuteDuringPlayback => 'Distewi wrth Chwarae';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Dim baneri negeseuon tra bod fideo neu gêm yn chwarae';

  @override
  String get friendsSaveFailed => 'Ni ellid cadw eich gosodiadau.';

  @override
  String get chatNew => 'Neges newydd';

  @override
  String get chatNewSubtitle => 'Dechrau sgwrs gyda ffrind';

  @override
  String get chatNewGroup => 'Grŵp newydd';

  @override
  String get chatNewGroupSubtitle => 'Sgwrsio â sawl ffrind ar unwaith';

  @override
  String get chatNone => 'Dim negeseuon eto.';

  @override
  String get chatYou => 'Chi';

  @override
  String chatYouSaid(String text) {
    return 'Chi: $text';
  }

  @override
  String get chatPhoto => 'Llun';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Chwilio emoji';

  @override
  String get chatNoRecentEmoji => 'Dim emoji diweddar';

  @override
  String get chatViewPhoto => 'Gweld llun';

  @override
  String get chatHint => 'Ysgrifennwch neges';

  @override
  String get chatAttach => 'Anfon llun';

  @override
  String get chatEdited => 'golygwyd';

  @override
  String get chatSeen => 'Gwelwyd';

  @override
  String get chatSent => 'Anfonwyd';

  @override
  String get chatEditing => 'Yn golygu neges';

  @override
  String get chatMessageOptions => 'Opsiynau neges';

  @override
  String get chatDeleteBody => 'Dileu\'r neges hon i bawb?';

  @override
  String get chatClear => 'Clirio\'r sgwrs';

  @override
  String get chatClearBody =>
      'Dileu pob neges yn y sgwrs hon i bawb sydd ynddi?';

  @override
  String get chatGroupInfo => 'Gwybodaeth am y grŵp';

  @override
  String get chatGroupName => 'Enw grŵp';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aelod',
      many: '$count aelod',
      few: '$count aelod',
      two: '$count aelod',
      one: '$count aelod',
      zero: '$count o aelodau',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Perchennog';

  @override
  String get chatAdmin => 'Gweinyddol';

  @override
  String get chatMakeAdmin => 'Gwneud yn weinyddwr';

  @override
  String get chatRemoveAdmin => 'Tynnu statws gweinyddwr';

  @override
  String get chatRemoveMember => 'Tynnu o\'r grŵp';

  @override
  String get chatAddMember => 'Ychwanegu pobl';

  @override
  String get chatNobodyToAdd => 'Does neb ar ôl i\'w ychwanegu.';

  @override
  String get chatLeave => 'Gadael y grŵp';

  @override
  String get chatLeaveBody =>
      'Gadael y grŵp hwn? Bydd angen i rywun eich ychwanegu\'n ôl er mwyn ailymuno.';

  @override
  String get chatCreate => 'Creu grŵp';

  @override
  String get chatPickMembers => 'Dewiswch ddau ffrind o leiaf';

  @override
  String chatNewMessageFrom(String name) {
    return 'Neges newydd gan $name';
  }

  @override
  String get chatImageTooLarge => 'Mae\'r ddelwedd honno dros 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Dim ond delweddau PNG, JPEG, GIF a WebP y gellir eu hanfon.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Nid yw porwr wedi\'i fewnosod ar gael ar y platfform hwn.';

  @override
  String get adminRestartServerConfirmation =>
      'Ydych chi\'n siŵr eich bod am ailgychwyn y gweinydd?';

  @override
  String get adminShutdownServerConfirmation =>
      'Ydych chi\'n siŵr eich bod am gau\'r gweinydd? Bydd angen i chi ei ailgychwyn â llaw.';

  @override
  String get internal => 'Mewnol';

  @override
  String get idle => 'Segur';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Ni chanfuwyd unrhyw ddefnyddwyr';

  @override
  String get adminNoUsersMatchSearch =>
      'Nid oes unrhyw ddefnyddwyr yn cyfateb i\'ch chwiliad';

  @override
  String get adminNoDevicesFound => 'Heb ganfod dyfeisiau';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Nid oes unrhyw ddyfeisiau yn cyfateb i\'r hidlyddion cyfredol';

  @override
  String get remoteAccess => 'Mynediad o Bell';

  @override
  String get localOnly => 'Lleol yn Unig';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Wedi methu llwytho dadansoddeg cyfryngau';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Dadansoddeg gyfunol ar draws holl lyfrgelloedd y cyfryngau.';

  @override
  String get analyticsTopArtists => 'Artistiaid Gorau';

  @override
  String get analyticsTopAuthors => 'Prif Awduron';

  @override
  String get analyticsTopContributors => 'Cyfranwyr Gorau';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Llyfrgell',
      two: '$count Lyfrgell',
      zero: '$count o Lyfrgelloedd',
      one: '1 Llyfrgell',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Nid oes cyfansymiau cyfryngau mynegedig ar gael ar gyfer y detholiad hwn eto.';

  @override
  String get analyticsLibraryDetails => 'Manylion y Llyfrgell';

  @override
  String get analyticsLibraryBreakdown => 'Chwalfa Llyfrgell';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Nid oes unrhyw lyfrgelloedd ar gael.';

  @override
  String get analyticsLibraryShare => 'Cyfran yr eitemau yn ôl llyfrgell';

  @override
  String get analyticsTopRating => 'Graddfa fwyaf cyffredin';

  @override
  String get analyticsTypicalRuntime => 'Amser rhedeg arferol';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% o eitemau';
  }

  @override
  String get adminServerAdministrationTitle => 'Gweinyddu Gweinydd';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Cache Delwedd';

  @override
  String get adminServerPathCache => 'Storfa';

  @override
  String get adminServerPathLogs => 'Logiau';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Trawsgod';

  @override
  String get adminServerPathWeb => 'Gwe';

  @override
  String get adminNoServerPathsReturned =>
      'Ni ddychwelwyd unrhyw lwybrau gweinydd gan y gweinydd hwn.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% wedi\'i ddefnyddio';
  }

  @override
  String get userActivity => 'Gweithgaredd Defnyddiwr';

  @override
  String get systemEvents => 'Digwyddiadau System';

  @override
  String get needsAttention => 'Angen Sylw';

  @override
  String get homeVideos => 'Fideos Cartref';

  @override
  String get mixedContent => 'Cynnwys Cymysg';

  @override
  String get homeVideosAndPhotos => 'Fideos Cartref a Lluniau';

  @override
  String get mixedMoviesAndShows => 'Ffilmiau a Sioeau Cymysg';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Ni chanfuwyd unrhyw recordiadau';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Dim tudalennau delwedd wedi\'u canfod y tu mewn i .$extension archive.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Methodd rendr wedi\'i fewnosod ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Methodd rendr EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Ffeil leol ar goll ar gyfer darllenydd: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status wrth agor data llyfrau o $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Dim pwynt gorffen llyfr darllenadwy ar gael';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Fformat archif comic heb ei gefnogi: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Nid yw ategyn echdynnu CBR ar gael ar y platfform hwn.';

  @override
  String get failedToExtractCbrArchive => 'Wedi methu ag echdynnu archif .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Nid yw echdynnu CB7 ar gael ar y platfform hwn.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Nid yw ategyn echdynnu CB7 ar gael ar y platfform hwn.';

  @override
  String get autoHdrSwitching => 'Newid HDR Auto';

  @override
  String get autoHdrSwitchingDescription =>
      'Galluogi HDR yn awtomatig ar gyfer chwarae fideo HDR ac adfer modd arddangos wrth ymadael.';

  @override
  String get whenFullscreen => 'Pan fydd sgrin lawn';

  @override
  String get changeArtwork => 'Newid y Gwaith Celf';

  @override
  String get missing => 'Ar goll';

  @override
  String get clearAllArtworkButton => 'Clirio\'r holl waith celf?';

  @override
  String get clearAllArtworkWarning =>
      'Ydych chi\'n siŵr eich bod am glirio\'r holl waith celf a lawrlwythwyd?';

  @override
  String get confirmClear => 'Cadarnhau\'r Clirio';

  @override
  String confirmClearMessage(String itemType) {
    return 'Ydych chi\'n siŵr eich bod am glirio\'r $itemType hwn?';
  }

  @override
  String get uploadButton => 'Uwchlwytho?';

  @override
  String get resolutionLabel => 'Cydraniad: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Dangos gwaith celf yn iaith y rhyngwyneb yn unig';

  @override
  String get confirmClearAll => 'Cadarnhau Clirio\'r Cyfan';

  @override
  String get imageUploadSuccess => 'Uwchlwythwyd y ddelwedd yn llwyddiannus!';

  @override
  String imageUploadFailed(String error) {
    return 'Wedi methu uwchlwytho\'r ddelwedd: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Wedi methu gosod y ddelwedd: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Wedi methu dileu\'r ddelwedd: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Wedi methu clirio\'r holl waith celf: $error';
  }

  @override
  String get yes => 'Ie';

  @override
  String get posterCategory => 'Poster';

  @override
  String get backdropsCategory => 'Cefndiroedd';

  @override
  String get bannerCategory => 'Baner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Mân-lun';

  @override
  String get artCategory => 'Celf';

  @override
  String get discArtCategory => 'Celf y Ddisg';

  @override
  String get screenshotCategory => 'Sgrinlun';

  @override
  String get boxCoverCategory => 'Clawr y Blwch';

  @override
  String get boxRearCoverCategory => 'Clawr Cefn y Blwch';

  @override
  String get menuArtCategory => 'Celf y Ddewislen';

  @override
  String get confirmItemPoster => 'poster';

  @override
  String get confirmItemBackdrop => 'cefndir';

  @override
  String get confirmItemBanner => 'baner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'mân-lun';

  @override
  String get confirmItemArt => 'celf';

  @override
  String get confirmItemDiscArt => 'celf disg';

  @override
  String get confirmItemScreenshot => 'sgrinlun';

  @override
  String get confirmItemBoxCover => 'clawr blwch';

  @override
  String get confirmItemBoxRearCover => 'clawr cefn blwch';

  @override
  String get confirmItemMenuArt => 'celf dewislen';

  @override
  String get resolutionAll => 'Pob un';

  @override
  String get resolutionHigh => 'Uchel (1080p+)';

  @override
  String get resolutionMedium => 'Canolig (720p)';

  @override
  String get resolutionLow => 'Isel (<720p)';

  @override
  String get sources => 'Ffynonellau';

  @override
  String get audiobookChapters => 'Penodau';

  @override
  String get audiobookBookmarks => 'Nodau tudalen';

  @override
  String get audiobookNotes => 'Nodiadau';

  @override
  String get audiobookQueue => 'Ciw';

  @override
  String get audiobookTimeline => 'Llinell amser';

  @override
  String get audiobookTimelineEmpty => 'Mae\'r llinell amser yn wag';

  @override
  String get audiobookFocusedTimeline => 'Llinell Amser â Ffocws';

  @override
  String get audiobookFullTimeline => 'Llinell Amser Lawn';

  @override
  String get audiobookExportBookmarks => 'Allforio\'r Nodau Tudalen';

  @override
  String get audiobookExportNotes => 'Allforio\'r Nodiadau';

  @override
  String get audiobookExportAll => 'Allforio\'r Cyfan';

  @override
  String audiobookExportSuccess(String path) {
    return 'Wedi\'i allforio i $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Methodd yr allforio: $error';
  }

  @override
  String get audiobookLyrics => 'Geiriau';

  @override
  String get audiobookAddBookmark => 'Ychwanegu nod tudalen';

  @override
  String get audiobookAddNote => 'Ychwanegu nodiad';

  @override
  String get audiobookEditNote => 'Golygu\'r nodiad';

  @override
  String get audiobookNoteHint => 'Ysgrifennwch nodiad ar gyfer y foment hon';

  @override
  String get audiobookSleepTimer => 'Amserydd cysgu';

  @override
  String get audiobookSleepOff => 'I ffwrdd';

  @override
  String get audiobookSleepEndOfChapter => 'Diwedd y bennod';

  @override
  String get audiobookSleepCustom => 'Personol';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining ar ôl';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mun',
      one: '1 mun',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Cyflymder chwarae';

  @override
  String get audiobookRemainingTime => 'Ar ôl';

  @override
  String get audiobookElapsedTime => 'Wedi mynd heibio';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Yn ôl ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Ymlaen ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Y bennod flaenorol';

  @override
  String get audiobookNextChapter => 'Y bennod nesaf';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Pennod $current o $total';
  }

  @override
  String get audiobookNoChapters => 'Dim penodau';

  @override
  String get audiobookNoBookmarks => 'Dim nodau tudalen eto';

  @override
  String get audiobookNoNotes => 'Dim nodiadau eto';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Ychwanegwyd nod tudalen ar $position';
  }

  @override
  String get audiobookSpeedReset => 'Ailosod i 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Cadw';

  @override
  String get audiobookCancel => 'Canslo';

  @override
  String get audiobookDelete => 'Dileu';

  @override
  String get subtitlePreferencesDescription =>
      'Newid moddau isdeitlau, ieithoedd rhagosodedig, golwg, ac opsiynau rendro.';

  @override
  String get subtitleRendering => 'Rendro Isdeitlau';

  @override
  String get displayOptions => 'Opsiynau Dangos';

  @override
  String get releaseDateAscending => 'Dyddiad Rhyddhau (Esgyn)';

  @override
  String get releaseDateDescending => 'Dyddiad Rhyddhau (Disgyn)';

  @override
  String get groupContributions => 'Grwpio Cyfraniadau';

  @override
  String get groupMultipleRoles => 'Grwpio sawl rôl';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Rhybudd Mynediad Ysgrifennu i\'r Llyfrgell';

  @override
  String get libraryWriteAccessHowToFix => 'Sut i drwsio hyn:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Rhowch ganiatâd ysgrifennu i ddefnyddiwr gwasanaeth Jellyfin (e.e. jellyfin neu PUID/PGID Docker) ar gyfer ffolderi eich llyfrgell gyfryngau ar y gweinydd.\n\n2. Neu, ewch i\'ch Dangosfwrdd Jellyfin -> Llyfrgelloedd, golygwch y llyfrgell hon, ac analluogwch \'Cadw gwaith celf yn y ffolderi cyfryngau\' i storio gwaith celf yng nghronfa ddata fewnol Jellyfin.';

  @override
  String get dismiss => 'Diystyru';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Mae eich llyfrgell \"$libraryName\" wedi\'i ffurfweddu i gadw gwaith celf yn uniongyrchol yn y ffolderi cyfryngau (mae \'Cadw gwaith celf yn y ffolderi cyfryngau\' wedi\'i alluogi). Fodd bynnag, mae Jellyfin wedi profi mynediad ysgrifennu ac nid oes ganddo ganiatâd i ysgrifennu ffeiliau i\'r cyfeiriadur hwn:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Mae\'n ymddangos bod Jellyfin wedi methu â diweddaru\'r gwaith celf. Mae eich llyfrgell wedi\'i ffurfweddu i gadw gwaith celf yn uniongyrchol yn y ffolderi cyfryngau (mae \'Cadw gwaith celf yn y ffolderi cyfryngau\' wedi\'i alluogi). Mae\'r gwall hwn fel arfer yn digwydd pan nad oes gan broses gweinydd Jellyfin ganiatâd i ysgrifennu ffeiliau i\'ch cyfeiriaduron cyfryngau.';

  @override
  String get replay => 'Ailchwarae';

  @override
  String get fileInformation => 'Gwybodaeth am y Ffeil';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Maint: $size  •  Fformat: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Dyddiad Ychwanegu: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Dangos Pob Trac Sain ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Dangos Pob Trac Isdeitlau ($count)';
  }

  @override
  String get checkingDirectPlay => 'Yn gwirio\'r gallu Direct Play…';

  @override
  String get directPlayCapabilityLabel => 'Gallu Direct Play: ';

  @override
  String get forced => 'Gorfodol';

  @override
  String get transcodeContainerNotSupported =>
      'Nid yw\'r chwaraewr yn cefnogi fformat y cynhwysydd.';

  @override
  String get transcodeVideoCodecNotSupported => 'Ni chefnogir y codec fideo.';

  @override
  String get transcodeAudioCodecNotSupported => 'Ni chefnogir y codec sain.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Ni chefnogir fformat yr isdeitlau (mae angen eu llosgi i mewn).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Ni chefnogir y proffil sain.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Ni chefnogir y proffil fideo.';

  @override
  String get transcodeVideoLevelNotSupported => 'Ni chefnogir lefel y fideo.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Nid yw\'r ddyfais hon yn cefnogi cydraniad y fideo.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Ni chefnogir dyfnder didau\'r fideo.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Ni chefnogir cyfradd fframiau\'r fideo.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Mae cyfradd didau\'r ffeil yn uwch na therfyn ffrydio\'r chwaraewr.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Mae cyfradd didau\'r fideo yn uwch na\'r terfyn ffrydio.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Mae cyfradd didau\'r sain yn uwch na\'r terfyn ffrydio.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Ni chefnogir nifer y sianeli sain.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Nid yw\'r codec sain ($codec) yn cael ei gefnogi\'n uniongyrchol.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Awgrym: Os yw eich derbynnydd sain neu far sain yn cefnogi $codec, galluogwch Trosglwyddo Sain yn Uniongyrchol yn y gosodiadau Sain.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Mae nifer y sianeli sain ($channels sianel) yn fwy na therfyn y chwaraewr.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Awgrym: Addaswch \'Uchafswm Sianeli Sain\' neu gymysgu amlsianel i lawr yn y gosodiadau Sain.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Mae angen trawsgodio isdeitlau ASS/SSA gan fod chwarae uniongyrchol wedi\'i ddiffodd.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Awgrym: Galluogwch \'Chwarae Uniongyrchol ASS/SSA\' yn y gosodiadau Chwarae i chwarae\'n uniongyrchol heb drawsgodio.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Mae isdeitlau PGS yn gofyn am drawsgodio oherwydd bod chwarae uniongyrchol wedi\'i ddiffodd.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Awgrym: Galluogwch \'Chwarae Uniongyrchol PGS\' yn y gosodiadau Chwarae i chwarae\'n uniongyrchol heb drawsgodio.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Nid yw fformat isdeitlau ($codec) yn cael ei gefnogi\'n uniongyrchol a rhaid ei losgi i mewn.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Mae cyfradd ddidau\'r ffeil ($fileBitrate) yn fwy na\'r terfyn ffrydio sydd wedi\'i ffurfweddu ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Mae cyfradd ddidau\'r ffeil ($fileBitrate) yn uwch na\'r terfyn ffrydio a osodwyd ar y gweinydd ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Awgrym: Cynyddwch \'Uchafswm Cyfradd Ddidau Ffrydio\' yn y gosodiadau Chwarae i ganiatáu ffrydio uniongyrchol.';

  @override
  String get transcodeResolutionHint =>
      'Awgrym: Cynyddwch \'Uchafswm Cydraniad\' yn y gosodiadau Chwarae i ganiatáu ffrydio uniongyrchol.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Nid yw\'r sgrin hon yn cefnogi ystod ddeinamig y fideo (e.e. Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Mae chwarae uniongyrchol haen wella Proffil 7 Dolby Vision wedi\'i anablu.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Awgrym: Galluogwch \'Chwarae Uniongyrchol Proffil 7 Dolby Vision\' yn y gosodiadau Chwarae os yw eich sgrin yn ei gefnogi.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Mae trawsgodio yn cael ei ffafrio ar gyfer modd wrth gefn Dolby Vision yn ôl gosodiadau\'r defnyddiwr.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Awgrym: Gosodwch \'Modd wrth Gefn Dolby Vision\' i \'Chwarae fel HDR10\' yn y gosodiadau Chwarae i osgoi trawsgodio.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Nid yw\'r sgrin gysylltiedig yn nodi cefnogaeth ar gyfer HDR na Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Nid oes gan y sgrin gysylltiedig y gefnogaeth HDR10 sydd ei hangen ar gyfer modd wrth gefn Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Nid yw cyfradd samplu\'r sain yn cael ei chefnogi.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Nid yw dyfnder didau\'r sain yn cael ei gefnogi.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Mae fframiau cyfeirio\'r fideo yn fwy na therfynau\'r chwaraewr.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Nid yw fideo anamorffig yn cael ei gefnogi.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Ni chefnogir fideo wedi\'i ryngblethu.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Mae angen trawsgodio ar y ffrwd sain eilaidd.';

  @override
  String get transcodeDirectPlayError =>
      'Ni chefnogir chwarae uniongyrchol ar gyfer y fformat cyfryngau hwn.';

  @override
  String get sortServerOrder => 'Trefn y Gweinydd';

  @override
  String get sortAlphabetical => 'Yn nhrefn yr wyddor';

  @override
  String get sortReleaseAscending => 'Trefn Rhyddhau (Esgyn)';

  @override
  String get sortReleaseDescending => 'Trefn Rhyddhau (Disgyn)';

  @override
  String get sortCustomDragDrop => 'Personol (Llusgo a Gollwng)';

  @override
  String sortCurrent(String option) {
    return 'Trefnu: $option';
  }

  @override
  String get playlistSortOptions => 'Opsiynau Trefnu\'r Rhestr Chwarae';

  @override
  String playlistSortPill(String sort) {
    return 'Trefnu: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Hidlo: $filter';
  }

  @override
  String get resetSort => 'Ailosod y Drefn';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Ailwylio T$season:P$episode';
  }

  @override
  String get rewatchPlaylist => 'Ailwylio\'r Rhestr Chwarae';

  @override
  String get noSubtitlesFound => 'Ni chanfuwyd unrhyw isdeitlau.';

  @override
  String get adminControls => 'Rheolyddion Gweinyddu';

  @override
  String get impellerRendering => 'Injan rendro (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller yw rendrwr GPU modern Flutter, ar gyfer animeiddiadau llyfnach a llai o hercian. Ar rai bocsys teledu a GPUau hŷn gall achosi namau neu fideo du; diffoddwch ef os gwelwch chi\'r rheini. Mae Awtomatig yn dewis y rhagosodiad gorau ar gyfer eich dyfais. Ailgychwynnwch Moonfin i\'w osod.';

  @override
  String get impellerAuto => 'Awtomatig';

  @override
  String get impellerOn => 'Ymlaen';

  @override
  String get impellerOff => 'I ffwrdd';

  @override
  String get impellerRestartTitle => 'Mae angen ailgychwyn';

  @override
  String get impellerRestartMessage =>
      'Mae angen i Moonfin ailgychwyn i newid yr injan rendro. Caewch yr ap nawr, yna ei ailagor i osod y newid.';

  @override
  String get impellerCloseNow => 'Cau\'r ap nawr';

  @override
  String get adminRefreshLibrary => 'Adnewyddu\'r Llyfrgell';

  @override
  String get adminRefreshAllLibraries => 'Adnewyddu Pob Llyfrgell';

  @override
  String get adminRepoSortDateOldest => 'Dyddiad Ychwanegu (Hynaf yn Gyntaf)';

  @override
  String get adminRepoSortDateNewest =>
      'Dyddiad Ychwanegu (Diweddaraf yn Gyntaf)';

  @override
  String get adminRepoSortNameAsc => 'Yn nhrefn yr wyddor (A i Z)';

  @override
  String get adminRepoSortNameDesc => 'Yn nhrefn yr wyddor (Z i A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Yn llwytho Dadansoddeg y Gweinydd... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource =>
      'Cydweddu â\'r ffynhonnell';

  @override
  String get imdbTop250Movies => '250 Ffilm Orau IMDb';

  @override
  String get imdbTop250TvShows => '250 Cyfres Deledu Orau IMDb';

  @override
  String get imdbMostPopularMovies => 'Ffilmiau Mwyaf Poblogaidd IMDb';

  @override
  String get imdbMostPopularTvShows => 'Cyfresi Teledu Mwyaf Poblogaidd IMDb';

  @override
  String get imdbLowestRatedMovies => 'Ffilmiau â\'r Sgôr Isaf ar IMDb';

  @override
  String get imdbTopEnglishMovies => 'Ffilmiau Saesneg â\'r Sgôr Uchaf ar IMDb';

  @override
  String get addToWatchlist => 'Ychwanegu at y Rhestr Wylio';

  @override
  String get removeFromWatchlist => 'Tynnu o\'r Rhestr Wylio';

  @override
  String get watchlistUpdateFailed => 'Methu â diweddaru\'r rhestr wylio';

  @override
  String get adminSearchParameters => 'Paramedrau Chwilio';

  @override
  String get adminCurrentMetadata => 'Metadata Cyfredol';

  @override
  String get adminLabelYear => 'Blwyddyn';

  @override
  String get adminReplaceImages => 'Disodli delweddau presennol';

  @override
  String get adminBackToSearch => 'Yn ôl at y Meini Prawf Chwilio';

  @override
  String get grouping => 'Grwpio';

  @override
  String get groupByType => 'Grwpio yn ôl Math';

  @override
  String get playlistTypes => 'Mathau o Restrau Chwarae';

  @override
  String get playlistTypeVideo => 'Fideo';

  @override
  String get playlistTypeMusicVideo => 'Fideo Cerddoriaeth';

  @override
  String get playlistTypeAudio => 'Sain (Cerddoriaeth)';

  @override
  String get playlistTypeAudiobook => 'Llyfr sain';

  @override
  String get playlistTypeBook => 'Llyfr';

  @override
  String get playlistTypePhoto => 'Llun';

  @override
  String get playlistTypeMixed => 'Cymysg';

  @override
  String get videoPlaylistsSection => 'Rhestrau Chwarae Fideo';

  @override
  String get musicVideoPlaylistsSection =>
      'Rhestrau Chwarae Fideos Cerddoriaeth';

  @override
  String get audioPlaylistsSection => 'Rhestrau Chwarae Sain';

  @override
  String get audiobookPlaylistsSection => 'Rhestrau Chwarae Llyfrau Sain';

  @override
  String get bookPlaylistsSection => 'Rhestrau Chwarae Llyfrau';

  @override
  String get photoPlaylistsSection => 'Rhestrau Chwarae Lluniau';

  @override
  String get mixedPlaylistsSection => 'Rhestrau Chwarae Cymysg';

  @override
  String get currentTime => 'Amser Cyfredol';

  @override
  String get playbackTimeDisplay => 'Amser y Bar Cynnydd';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Dewiswch pa labeli amser sy\'n ymddangos o amgylch y bar cynnydd chwarae.';

  @override
  String get playbackTimeTotal => 'Cyfanswm hyd';

  @override
  String get playbackTimeRemaining => 'Amser ar ôl';

  @override
  String get playbackTimeEndsAt => 'Yn gorffen am';

  @override
  String get playbackTimeElapsed => 'Amser a aeth heibio';

  @override
  String get playbackTimeVideoSection => 'Chwaraewr Fideo';

  @override
  String get playbackTimeMusicSection => 'Chwaraewr Cerddoriaeth';

  @override
  String get playbackTimeSlotDescription =>
      'Dewiswch beth sy\'n cael ei ddangos yma, neu ei guddio.';

  @override
  String get playbackTimeAboveBarLeft => 'Uwchben y bar, ar y chwith';

  @override
  String get playbackTimeAboveBarCenter => 'Uwchben y bar, yn y canol';

  @override
  String get playbackTimeAboveBarRight => 'Uwchben y bar, ar y dde';

  @override
  String get playbackTimeBelowBarLeft => 'O dan y bar, ar y chwith';

  @override
  String get playbackTimeBelowBarCenter => 'O dan y bar, yn y canol';

  @override
  String get playbackTimeBelowBarRight => 'O dan y bar, ar y dde';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Dewiswch beth sy\'n cael ei ddangos ar ochr dde\'r bar cynnydd cerddoriaeth.';

  @override
  String get groupByTitle => 'Grwpio yn ôl';

  @override
  String get groupByDecade => 'Degawd (Blwyddyn)';

  @override
  String get groupByParentalRating => 'Graddfa Oedran';

  @override
  String get groupByStudio => 'Stiwdio';

  @override
  String get showAlphabeticalFilters => 'Dangos yr Wyddor';

  @override
  String get libraryFolderView => 'Golwg Ffolderi';

  @override
  String get personalRatingStyle => 'Arddull Graddfa Bersonol';

  @override
  String get personalRatingThumbs => 'Hoffi / anhoffi';

  @override
  String get personalRatingStars => '5 seren';

  @override
  String get personalRatingNumeric => 'Sgôr rhifol allan o 10';

  @override
  String get personalRatingIntervals => 'Camau Graddfa';

  @override
  String get personalRatingIntervalWhole => 'Cyfan (1)';

  @override
  String get personalRatingIntervalHalf => 'Hanner (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'Chwarter (0.25)';

  @override
  String get rate => 'Graddio';

  @override
  String get like => 'Hoffi';

  @override
  String get dislike => 'Amhoffi';

  @override
  String get personalRatingClear => 'Clirio\'r raddfa';

  @override
  String get personalRatingRated => 'Wedi graddio';

  @override
  String get personalRatingMine => 'Fy Ngraddfa';

  @override
  String get personalRatingSaveFailed => 'Ni ellid cadw\'r raddfa';

  @override
  String get increase => 'Cynyddu';

  @override
  String get decrease => 'Lleihau';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Ar y Gweill';

  @override
  String get filterUnreleased => 'Heb ei rhyddhau';

  @override
  String get filterTrailers => 'Rhaghysbysebion';

  @override
  String get filterExtras => 'Ychwanegion';

  @override
  String get filterThemeSongs => 'Caneuon Thema';

  @override
  String get filterThemeVideos => 'Fideos Thema';

  @override
  String get source => 'Ffynhonnell';

  @override
  String get years => 'Blynyddoedd';

  @override
  String get audioLanguage => 'Iaith y Sain';

  @override
  String get subtitleLanguage => 'Iaith Isdeitlau';

  @override
  String get clearFilters => 'Clirio Hidlau';

  @override
  String get seerrShortcutsRow => 'Pori Seerr';

  @override
  String get seerrReleased => 'Rhyddhawyd';

  @override
  String get seerrMinRating => 'Isafswm Sgôr';

  @override
  String get seerrMinVotes => 'Isafswm Pleidleisiau';

  @override
  String get seerrOriginalLanguage => 'Iaith Wreiddiol';

  @override
  String get seerrRuntime => 'Amser rhedeg';

  @override
  String get seerrStatusReturning => 'Yn dychwelyd';

  @override
  String get seerrStatusPlanned => 'Cynlluniedig';

  @override
  String get seerrStatusInProduction => 'Mewn Cynhyrchiad';

  @override
  String get seerrStatusCanceled => 'Canslwyd';

  @override
  String get seerrStatusPilot => 'Peilot';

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
  String get subtitleHdrSeparate => 'Arddull HDR ar Wahân';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Mae gwyn yn llawer mwy disglair yn HDR nag yn SDR, felly mae arddull lai llachar yma yn osgoi\'r llacharedd';

  @override
  String get subtitleBold => 'Testun Trwm';

  @override
  String get subtitleStrokeWidth => 'Lled Amlinell Testun';

  @override
  String get subtitleFont => 'Ffont';

  @override
  String get subtitleFontDescription =>
      'Caiff ffontiau eu lawrlwytho o Google Fonts y tro cyntaf i chi eu dewis';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Methwyd â lawrlwytho $font';
  }

  @override
  String get subtitleShadow => 'Cysgod Testun';

  @override
  String get subtitleShadowIntensity => 'Dwyster y Cysgod';

  @override
  String get subtitleShadowOffset => 'Pellter y Cysgod';

  @override
  String get subtitleShadowBlur => 'Pyliad y Cysgod';

  @override
  String get scrollSensitivity => 'Sensitifrwydd Sgrolio';

  @override
  String get scrollSensitivitySubtitle =>
      'Pa mor bell mae un rhicyn ar olwyn y llygoden yn sgrolio';

  @override
  String get mediaDetailsAndSpoilers => 'Manylion Cyfryngau a Sbwylers';

  @override
  String get openTrailersExternally => 'Agor Trelars mewn Ap Allanol';

  @override
  String get openTrailersExternallySubtitle =>
      'Mae trelars yn agor yn ap YouTube neu yn y porwr yn lle\'r chwaraewr mewnol';

  @override
  String get hideDetailsMediaDescription => 'Cuddio Disgrifiad Cyfryngau';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Cuddio testun disgrifiadol y ffilm neu\'r bennod.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Newid Gwelededd Disgrifiadau Cyfryngau';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Cuddio disgrifiadau cyfryngau o dudalennau manylion amrywiol.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'Gwelededd Disgrifiadau Cyfryngau';

  @override
  String get hideMediaDescriptionMovie => 'Tudalennau Ffilmiau';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Cuddio disgrifiadau ar dudalennau manylion ffilmiau';

  @override
  String get hideMediaDescriptionShow => 'Tudalennau Cyfresi';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Cuddio disgrifiadau ar dudalennau manylion cyfresi teledu';

  @override
  String get hideMediaDescriptionSeason => 'Tudalennau Tymhorau';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Cuddio disgrifiadau ar dudalennau manylion tymhorau';

  @override
  String get hideMediaDescriptionEpisode => 'Tudalennau Penodau';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Cuddio disgrifiadau ar dudalennau manylion penodau, rhestri penodau tymor, a drôr y chwaraewr';

  @override
  String get hideMediaDescriptionBoxSet => 'Tudalennau Casgliadau';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Cuddio disgrifiadau ar dudalennau casgliadau a setiau bocs';

  @override
  String get detailUseSeriesThumbnails => 'Defnyddio Mân-luniau Cyfres';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Disodli pob mân-lun ar y dudalen fanylion Clasurol â mân-lun y gyfres';

  @override
  String get minimalistEpisodeDetails => 'Manylion Penodau Minimalaidd';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Dangos disgrifiad, hyd a chynnydd pob pennod ar gardiau penodau\'r arddull Minimalaidd.';

  @override
  String get hideHomeMediaDescription => 'Cuddio Disgrifiad Cyfryngau';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Cuddio testun disgrifiadol y ffilm neu\'r bennod.';

  @override
  String get hideHomeWatchProgress => 'Cuddio Cynnydd Gwylio';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Cuddio\'r bar cynnydd ar bosterau rydych wedi dechrau eu gwylio.';

  @override
  String get hideHomeUnwatchedCount => 'Cuddio\'r Nifer heb Wylio';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Cuddio\'r bathodyn sy\'n dangos sawl pennod sydd ar ôl i\'w gwylio.';

  @override
  String get continueWatchingAndNextUpHeader => 'Parhau i Wylio a Nesaf';

  @override
  String get setupSkip => 'Hepgor y gosod';

  @override
  String get setupNavbarQuestion => 'Ble ddylai\'r llywio fynd?';

  @override
  String get setupMediaBarQuestion => 'Sut dylai rhan uchaf eich Hafan edrych?';

  @override
  String get setupHomeRowsQuestion => 'Sut dylai eich rhesi edrych?';

  @override
  String get setupDetailQuestion =>
      'Sut dylai ffilm neu gyfres edrych pan fyddwch chi\'n ei hagor?';

  @override
  String get setupTourQuestion => 'Rydych yn barod. Dyma beth arall sydd yma.';

  @override
  String get setupPlaybackLanguages => 'Ieithoedd chwarae';

  @override
  String get setupOptional => 'Dewisol';

  @override
  String get setupStyleClassic => 'Clasurol';

  @override
  String get setupStyleModern => 'Modern';

  @override
  String get setupRowsClassicHint => 'Cryno. Mwy o resi ar y sgrin ar unwaith.';

  @override
  String get setupRowsModernHint => 'Cardiau mwy gyda theitlau oddi tanynt.';

  @override
  String get setupRowsCarouselHint =>
      'Posterau gyda phanel manylion mawr oddi tanynt.';

  @override
  String get setupDetailClassicHint => 'Popeth wedi\'i ganoli mewn un pentwr.';

  @override
  String get setupDetailModernHint =>
      'Sinematig, gyda thabiau ar gyfer cast ac ychwanegion.';

  @override
  String get setupStyleSpotlight => 'Sbotolau';

  @override
  String get setupDetailSpotlightHint =>
      'Prif ddelwedd yn gyntaf, gyda chardiau naid ar gyfer y cast a deunydd ychwanegol.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Sgrin lawn, gydag adrannau wedi\'u pentyrru yn lle tabiau.';

  @override
  String get setupStyleMinimalist => 'Minimalaidd';

  @override
  String get setupDetailMinimalistHint =>
      'Gwaith celf, un botwm chwarae a\'r penodau.';

  @override
  String get setupStyleStage => 'Llwyfan';

  @override
  String get setupDetailStageHint =>
      'Y poster ar y blaen, gyda\'r botwm chwarae oddi tano a\'r manylion wrth ei ochr.';

  @override
  String get setupStylePremiere => 'Première';

  @override
  String get setupDetailPremiereHint =>
      'Y teitl wedi\'i ganoli dros gefndir sgrin lawn, a phopeth arall i lawr y dudalen.';

  @override
  String get setupStyleQuickLook => 'Cipolwg Cyflym';

  @override
  String get setupDetailQuickLookHint =>
      'Drôr dros y sgrin yr oeddech arni, gyda\'r botwm chwarae a\'r hanfodion, a\'r dudalen lawn un gwasgiad i ffwrdd.';

  @override
  String get setupStyleFrost => 'Barug';

  @override
  String get setupDetailFrostHint =>
      'Y teitl mewn ffenestr wydr dros ei waith celf niwlog, gyda thabiau o dan y botymau.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Tabiau wedi\'u goleuo uwchben y teitl, tocyn i chwarae, a phob rhan o\'r dudalen y tu ôl i\'w thab ei hun.';

  @override
  String get marqueeNowShowing => 'Yn dangos nawr';

  @override
  String get marqueeDirectorsWriters => 'Cyfarwyddwyr ac ysgrifenwyr';

  @override
  String get marqueePartOf => 'Rhan o';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'P$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'P$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Chwarae Uniongyrchol ar y ddyfais hon';

  @override
  String get marqueeEpisodeDetails => 'Manylion y bennod';

  @override
  String get marqueeOpenSeason => 'Agor y tymor';

  @override
  String get marqueeNowReading => 'Yn darllen nawr';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, llyfr $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Pennod $number o $count';
  }

  @override
  String get marqueePerson => 'Person';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mewn $count teitl',
      many: 'Mewn $count theitl',
      few: 'Mewn $count theitl',
      two: 'Mewn $count deitl',
      one: 'Mewn $count teitl',
      zero: 'Mewn $count o deitlau',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Yn dod yn fuan';

  @override
  String get marqueeNotInLibrary => 'Ddim yn eich llyfrgell';

  @override
  String marqueeRequestedOn(String date) {
    return 'Cais ar $date';
  }

  @override
  String get marqueeArtist => 'Artist';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eitem',
      many: '$count eitem',
      few: '$count eitem',
      two: '$count eitem',
      one: '$count eitem',
      zero: '$count o eitemau',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ffilm',
      many: '$count ffilm',
      few: '$count ffilm',
      two: '$count ffilm',
      one: '$count ffilm',
      zero: '$count o ffilmiau',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position o $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count yn eich llyfrgell';
  }

  @override
  String get marqueeDirectPlayNo => 'Yn trawsgodio ar y ddyfais hon';

  @override
  String get setupNavbarStyleQuestion => 'Sut ddylai\'r bar gwaelod edrych?';

  @override
  String get setupTopNavbarStyleQuestion => 'Sut dylai\'r bar uchaf edrych?';

  @override
  String get setupSidebarStyleQuestion => 'Sut dylai\'r bar ochr edrych?';

  @override
  String get setupNavbarStyleDockHint =>
      'Capsiwl arnofiol gyda labeli o dan bob tab.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Mae gan Chwilio ei fotwm ei hun, ac mae\'r bar yn lleihau wrth i chi sgrolio.';

  @override
  String get setupNavbarStyleStripHint =>
      'Bar lled llawn ar hyd yr ymyl gwaelod.';

  @override
  String get setupPickALook => 'Dewiswch Olwg';

  @override
  String get setupTourMoreHeader => 'Mae mwy yn aros yn y Gosodiadau';

  @override
  String get setupTourBulletRequests => 'Ceisiadau Seerr';

  @override
  String get setupTourBulletThemes => 'Themâu cyfaddas';

  @override
  String get setupTourBulletDownloads => 'Llawrlwythiadau all-lein';

  @override
  String get setupTourBulletMore => 'A llawer iawn mwy';

  @override
  String setupStepOf(int current, int total) {
    return 'Cam $current o $total';
  }

  @override
  String get setupCurrent => 'Cyfredol';

  @override
  String get setupMoonbaseTitle => 'Ychwanegu Moonbase at eich gweinydd';

  @override
  String get setupMoonbaseHint =>
      'Ategyn gweinydd am ddim sy\'n datgloi rhagor o Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Mae Moonbase yn rhad ac am ddim ac yn rhedeg ar eich gweinydd. Gydag ef, mae Moonfin yn cael:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Dim ond gweinyddwr y gweinydd all ei osod. Anfonwch y ddolen hon atynt.';

  @override
  String get setupMoonbaseManualSteps =>
      'Mae\'n cymryd ychydig o gamau ar eich gweinydd i\'w osod. Maen nhw i gyd wrth y ddolen hon.';

  @override
  String get setupMoonbaseInstalling => 'Yn gosod Moonbase…';

  @override
  String get setupMoonbaseInstalled =>
      'Mae Moonbase wedi\'i osod. Bydd yn troi ymlaen pan fydd y gweinydd yn ailgychwyn, a bydd hynny\'n atal unrhyw beth sy\'n chwarae ar hyn o bryd.';

  @override
  String get setupMoonbaseRestarting =>
      'Mae\'r gweinydd yn ailgychwyn. Bydd Moonbase yn troi ymlaen unwaith y bydd yn ôl.';

  @override
  String get moonbaseFeatureSync =>
      'Gosodiadau wedi\'u cysoni ar draws eich dyfeisiau';

  @override
  String get moonbaseFeatureRatings =>
      'Graddfeydd ychwanegol ac adolygiadau TMDB';

  @override
  String get moonbaseFeatureRows => 'Rhesi personol o\'ch hoff restrau';

  @override
  String get moonbaseFeatureGames =>
      'Gemau retro gyda ffeiliau cadw wedi\'u cysoni';

  @override
  String get moonbaseFeatureCalendar => 'Calendr o\'r hyn sydd ar ddod';

  @override
  String get moonbaseFeatureCollections =>
      'Eich trefn eich hun ar gyfer pob casgliad';

  @override
  String get moonbaseFeatureMessages => 'Negeseuon gan weinyddwr eich gweinydd';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Ni allwyd gosod Moonbase. $error';
  }

  @override
  String get setupTvHint =>
      'I fyny ac i lawr i weld rhagolwg · OK i ddewis · Yn ôl ddwywaith i hepgor';

  @override
  String get setupNavbarTopHint => 'Tabiau ar draws brig y sgrin.';

  @override
  String get setupNavbarLeftHint =>
      'Colofn fain o eiconau i lawr yr ochr chwith.';

  @override
  String get setupNavbarBottomHint =>
      'Tabiau ar hyd yr ymyl gwaelod, yn hawdd eu cyrraedd â\'ch bawd.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Gwaith celf mawr gyda\'r teitl, manylion a throsolwg wedi\'u gosod drosto.';

  @override
  String get setupMediaBarMakdHint =>
      'Gwaith celf mawr gyda logo teitl amlwg yn ganolbwynt.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Teitlau ar silff fel cefnau llyfrau, a\'r un dan sylw yn wynebu ymlaen.';

  @override
  String get setupMediaBarGalleryHint =>
      'Y teitl dan sylw yn agored, a\'r rhai nesaf mewn rhes wrth ei ochr.';

  @override
  String get setupMediaBarBannerHint =>
      'Baner fyrrach uwchben eich rhesi, fel bod mwy ohonynt yn ffitio ar y sgrin.';

  @override
  String get setupMediaBarAyaHint =>
      'Gwaith celf yn gyntaf mewn panel â ffrâm, a\'ch rhesi\'n syth oddi tano.';

  @override
  String get setupMediaBarOffHint =>
      'Dim ardal dan sylw. Mae\'r Hafan yn agor yn syth ar eich rhesi.';

  @override
  String get runSetupAgain => 'Rhedeg y broses osod eto';

  @override
  String get serverMessages => 'Negeseuon';

  @override
  String get serverMessagesEmpty => 'Dim negeseuon o\'ch gweinydd eto';

  @override
  String get serverMessagesMarkAllRead => 'Marcio pob un fel wedi\'i ddarllen';

  @override
  String get serverMessagesShowButton => 'Dangos Botwm Negeseuon';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Yn ychwanegu botwm at y ddewislen ar gyfer negeseuon a anfonwyd gan weinyddwr eich gweinydd';

  @override
  String get showBookDiscoverTab => 'Dangos Darganfod y Llyfrgell Lyfrau';

  @override
  String get showBookDiscoverTabDescription =>
      'Porwch deitlau o Open Library a LibriVox yn eich llyfrgelloedd llyfrau a llyfrau sain';

  @override
  String get bookFoldersAsSeries => 'Trin ffolderi llyfrau fel gyfresi';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Trin ffolderi sy\'n cynnwys llyfrau fel gyfresi yn lle dibynnu ar fetadata\'r llyfrau unigol';

  @override
  String get autoDownloadNewEpisodes =>
      'Llawrlwytho penodau newydd yn awtomatig';

  @override
  String get autoDownloadStop => 'Stopio llawrlwytho awtomatig';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Yn llawrlwytho penodau newydd, hyd at $count heb eu gwylio ar y tro',
      many:
          'Yn llawrlwytho penodau newydd, hyd at $count heb eu gwylio ar y tro',
      few:
          'Yn llawrlwytho penodau newydd, hyd at $count heb eu gwylio ar y tro',
      two:
          'Yn llawrlwytho penodau newydd, hyd at $count heb eu gwylio ar y tro',
      one:
          'Yn llawrlwytho penodau newydd, hyd at $count heb ei gwylio ar y tro',
      zero: 'Yn llawrlwytho pob pennod newydd',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Ymlaen • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Dim ond tra bo Moonfin ar agor mae opsiynau ansawdd wedi\'u trawsgodio yn llawrlwytho. Mae\'r ansawdd gwreiddiol yn llawrlwytho yn y cefndir hefyd.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Ni all llawrlwythiadau wedi\'u trawsgodio ailddechrau ar ôl ymyrraeth ac maent yn ailgychwyn o\'r dechrau. Gall yr ansawdd gwreiddiol ailddechrau.';

  @override
  String get autoDownloadForegroundOnly =>
      'Yn llawrlwytho dim ond tra bo Moonfin ar agor';

  @override
  String get autoDownloadQualityTitle => 'Ansawdd Llawrlwytho Awtomatig';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Llawrlwytho awtomatig wedi\'i alluogi ar gyfer $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Llawrlwytho awtomatig wedi\'i stopio ar gyfer $title';
  }

  @override
  String get smartDownloadsSection => 'Llawrlwythiadau Clyfar';

  @override
  String get smartDownloadsEnable => 'Llawrlwytho\'r Penodau Nesaf';

  @override
  String get smartDownloadsEnableDescription =>
      'Pan fyddwch yn gorffen pennod ar unrhyw ddyfais, mae Moonfin yn llawrlwytho\'r rhai nesaf. Caiff penodau y mae\'n eu llawrlwytho eu dileu unwaith y byddwch wedi\'u gwylio.';

  @override
  String get smartDownloadsKeepReady => 'Penodau i\'w Cadw wedi\'u Llawrlwytho';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Yn cadw\'r $count pennod nesaf wedi\'u llawrlwytho',
      many: 'Yn cadw\'r $count phennod nesaf wedi\'u llawrlwytho',
      few: 'Yn cadw\'r $count pennod nesaf wedi\'u llawrlwytho',
      two: 'Yn cadw\'r $count bennod nesaf wedi\'u llawrlwytho',
      one: 'Yn cadw\'r $count bennod nesaf wedi\'i llawrlwytho',
      zero: 'Yn cadw\'r $count o benodau nesaf wedi\'u llawrlwytho',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Mae penodau sydd eisoes wedi\'u llawrlwytho yn aros ar eich dyfais. Mae\'r nifer newydd yn berthnasol i lawrlwythiadau yn y dyfodol.';

  @override
  String get autoDownloadSection => 'Llawrlwythiadau Awtomatig';

  @override
  String get autoDownloadEnable => 'Galluogi Llawrlwythiadau Awtomatig';

  @override
  String get autoDownloadEnableSubtitle =>
      'Yn llawrlwytho penodau newydd o\'r cyfresi rydych yn eu dilyn. Gellir dal i lawrlwytho penodau presennol â llaw.';

  @override
  String get autoDownloadKeepUnwatched => 'Cadw Penodau Heb Wylio';

  @override
  String get autoDownloadKeepAll => 'Pawb';

  @override
  String get autoDownloadDelete => 'Dileu Penodau wedi\'u Llawrlwytho';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Pryd i dynnu penodau a lawrlwythwyd ar gyfer cyfresi rydych yn eu dilyn, ar ôl eu gwylio';

  @override
  String get removeWatchedDownloads => 'Tynnu Llawrlwythiadau wedi\'u Gwylio';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Pryd i dynnu penodau a ffilmiau rydych wedi\'u llawrlwytho eich hun. Dim ond y rhai rydych yn eu gwylio ar ôl troi hyn ymlaen sy\'n cael eu tynnu';

  @override
  String get removeWatchedAsk => 'Gofyn i mi';

  @override
  String get deleteFinishedDownloadTitle => 'Dileu\'r llawrlwythiad hwn?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Rydych wedi gorffen $title. Dilewch y llawrlwythiad i ryddhau gofod, neu gadwch ef a stopiwch ofyn.';
  }

  @override
  String get notNow => 'Nid Nawr';

  @override
  String get keepDownloaded => 'Cadw wedi\'i Lawrlwytho';

  @override
  String get keepDownloadedSubtitle =>
      'Peidio byth â thynnu hwn yn awtomatig ar ôl gwylio';

  @override
  String get autoDownloadDeleteNever => 'Byth';

  @override
  String get autoDownloadDeleteImmediately => 'Yn syth ar ôl gwylio';

  @override
  String get autoDownloadDeleteAfterDay => '1 diwrnod ar ôl gwylio';

  @override
  String get autoDownloadDeleteAfterWeek => '1 wythnos ar ôl gwylio';

  @override
  String get autoDownloadBackgroundRefresh => 'Gwirio yn y Cefndir';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Caniatáu i\'r system wirio am benodau newydd o bryd i\'w gilydd tra bo Moonfin ar gau';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Mae Adnewyddu Apiau yn y Cefndir wedi\'i analluogi ar gyfer Moonfin. Galluogwch ef yng Ngosodiadau iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Mae defnydd yn y cefndir wedi\'i gyfyngu ar gyfer Moonfin yng Ngosodiadau Android.';

  @override
  String get autoDownloadCheckNow => 'Gwirio Nawr';

  @override
  String get autoDownloadChecking => 'Yn gwirio…';

  @override
  String get autoDownloadNeverChecked => 'Heb wirio eto';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued pennod yn y ciw',
      many: '$queued phennod yn y ciw',
      few: '$queued pennod yn y ciw',
      two: '$queued bennod yn y ciw',
      one: '$queued bennod yn y ciw',
      zero: 'dim byd newydd',
    );
    return 'Gwiriad diwethaf $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Methodd y gwiriad diwethaf $when: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Cyfresi a Ddilynir';

  @override
  String get autoDownloadNoSubscriptions =>
      'Agorwch gyfres a dewiswch \"Llawrlwytho penodau newydd yn awtomatig\" o\'i dewislen llawrlwytho';

  @override
  String get autoDownloadRemove => 'Stopio dilyn';

  @override
  String get autoDownloadStorageFull => 'Dim digon o le storio';

  @override
  String get autoDownloadWaitingForWifi => 'Aros am Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Wrthi\'n llwytho i lawr';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Yn llawrlwytho ($done/$total)';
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
    return '$name…';
  }

  @override
  String downloadNotificationCompleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Llawrlwythiadau wedi\'u cwblhau',
      many: 'Llawrlwythiadau wedi\'u cwblhau',
      few: 'Llawrlwythiadau wedi\'u cwblhau',
      two: 'Llawrlwythiadau wedi\'u cwblhau',
      one: 'Llawrlwythiad wedi\'i gwblhau',
      zero: 'Llawrlwythiadau wedi\'u cwblhau',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name wedi\'i gadw all-lein';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eitem wedi\'u cadw i\'w defnyddio all-lein',
      many: '$count eitem wedi\'u cadw i\'w defnyddio all-lein',
      few: '$count eitem wedi\'u cadw i\'w defnyddio all-lein',
      two: '$count eitem wedi\'u cadw i\'w defnyddio all-lein',
      one: '$count eitem wedi\'i chadw i\'w defnyddio all-lein',
      zero: '$count o eitemau wedi\'u cadw i\'w defnyddio all-lein',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pennod',
      many: '$count phennod',
      few: '$count pennod',
      two: '$count bennod',
      one: '$count bennod',
      zero: '$count o benodau',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Methodd y llawrlwythiad';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Neges o bell';

  @override
  String get serverMessagesNotificationReceived => 'Derbyniwyd neges';

  @override
  String get downloadStorageLimitReached =>
      'Wedi cyrraedd y terfyn storio. Rhyddhewch ofod neu gynyddwch y terfyn.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Dim digon o le storio: mae angen $needed, $free ar gael';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Dim digon o le storio ar gyfer penodau newydd';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mae $count pennod yn aros am le.',
      many: 'Mae $count phennod yn aros am le.',
      few: 'Mae $count pennod yn aros am le.',
      two: 'Mae $count bennod yn aros am le.',
      one: 'Mae angen $size ar $name.',
      zero: 'Mae $count o benodau yn aros am le.',
    );
    return '$_temp0 Rhyddhewch le neu godwch y terfyn llawrlwytho.';
  }

  @override
  String get pageTransitions => 'Trawsnewidiadau Tudalen';

  @override
  String get pageTransitionsSubtitle =>
      'Yn addasu\'r amser pylu wrth lywio rhwng tudalennau';

  @override
  String get navigationSpeed => 'Cyflymder Llywio';

  @override
  String get navigationSpeedSubtitle =>
      'Yn addasu pa mor gyflym mae\'r dangosydd ffocws yn symud rhwng eitemau a rhesi';

  @override
  String get modernCardsTransitionSpeed => 'Cyflymder Pontio Cardiau Modern';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Yn addasu cyflymder yr animeiddio wrth ehangu cardiau modern sydd â ffocws';

  @override
  String get animationSpeedExtraSlow => 'Araf Iawn';

  @override
  String get animationSpeedSlow => 'Araf';

  @override
  String get animationSpeedMedium => 'Canolig';

  @override
  String get animationSpeedFast => 'Cyflym';

  @override
  String get animationSpeedOff => 'I ffwrdd';

  @override
  String get pageTransitionFadeNone => 'Dim Pylu';

  @override
  String get pageTransitionFadeShort => 'Pylu Byr';

  @override
  String get pageTransitionFadeMedium => 'Pylu Canolig';

  @override
  String get pageTransitionFadeLong => 'Pylu Hir';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Sensitifrwydd Llithro\'r Pad Cyffwrdd';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Pa mor bell mae\'r ffocws yn symud ar gyfer pob llithriad ar bad cyffwrdd y Siri Remote';

  @override
  String get appleTvHomeScreen => 'Sgrin hafan Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Yr hyn mae sgrin hafan Apple TV yn ei ddangos uwchben eicon Moonfin pan fydd wedi\'i ddewis. Mae\'r gosodiad hwn yn aros ar y ddyfais hon.';

  @override
  String get topShelfLatestMedia => 'Cyfryngau diweddaraf';

  @override
  String get topShelfAppBanner => 'Baner Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Cadw Fideo yn Glir o\'r Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Yn y modd tirlun, mae adran y camera yn gorchuddio un ymyl o\'r sgrin. Mae hyn yn cadw\'r llun yn glir ohoni, sy\'n gwneud gwahaniaeth dim ond ar gyfer fideo sy\'n ddigon llydan i gyrraedd cyn belled â hynny.';

  @override
  String get bottomNavbarStyle => 'Arddull y Bar Gwaelod';

  @override
  String get bottomNavbarStyleDock => 'Doc';

  @override
  String get bottomNavbarStyleSplit => 'Hollt';

  @override
  String get bottomNavbarStyleStrip => 'Llain';

  @override
  String get bottomNavbarTabs => 'Tabiau\'r Bar Gwaelod';

  @override
  String get bottomNavbarTabsDescription =>
      'Piniwch hyd at 3 thab rhwng Hafan a Chi. Mae popeth arall yng nghanolfan y bar llywio gwaelod.';

  @override
  String get bottomNavbarTabsAutomatic => 'Awtomatig';

  @override
  String get bottomNavbarTabsPinned => 'Wedi\'u Pinio';

  @override
  String get bottomNavbarTabsAvailable => 'Ar gael';

  @override
  String get bottomNavbarTabsReset => 'Ailosod i Awtomatig';

  @override
  String get bottomNavbarTabsLimit =>
      'Gallwch binio hyd at 3 thab. Tynnwch un i binio un arall.';

  @override
  String get bottomNavbarTabTurnedOff => 'Wedi\'i ddiffodd o dan Fotymau';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Yn yr arddull Hollt, mae gan Chwilio ei fotwm ei hun bob amser.';

  @override
  String get bottomNavbarButtonsNote =>
      'Mae\'r rhain yn penderfynu beth sy\'n ymddangos yng nghanolfan y bar llywio gwaelod a pha dabiau y gallwch eu pinio i\'r bar gwaelod. Nid yw tabiau sydd eisoes ar y bar wedi\'u rhestru yma.';

  @override
  String get navYou => 'Chi';

  @override
  String get cinemaSkipPrerolls => 'Botwm Hepgor Modd Sinema';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Dangos botwm Hepgor yn ystod trelars Modd Sinema, hysbysebion a rhag-gynnwys arall.';

  @override
  String get detailsPage => 'Tudalen y Manylion';

  @override
  String get storageAndDownloads => 'Storfa a Llawrlwythiadau';

  @override
  String get integrations => 'Integreiddiadau';

  @override
  String get settingsSync => 'Cysoni Gosodiadau';

  @override
  String get settingsSyncSubtitle =>
      'Cysoni ategyn Moonbase a phroffiliau addasu';

  @override
  String get navigationBar => 'Bar Llywio';

  @override
  String get homeRows => 'Rhesi';

  @override
  String get arrangeRows => 'Trefnu Rhesi';

  @override
  String get arrangeRowsSubtitle =>
      'Troi rhesi ymlaen ac i ffwrdd a\'u symud â Chwith a De';

  @override
  String get homeRowsSubtitle =>
      'Troi rhesi ymlaen neu i ffwrdd a newid eu trefn';

  @override
  String get rowOptions => 'Opsiynau Rhesi';

  @override
  String get rowOptionsSubtitle => 'Trefn a chynnwys ar gyfer pob rhes';

  @override
  String get imageTypePerRow => 'Math o Ddelwedd fesul Rhes';

  @override
  String get externalSources => 'Ffynonellau Allanol';

  @override
  String get qualityAndDecoding => 'Ansawdd a Datgodio';

  @override
  String get qualityAndDecodingSubtitle =>
      'Cyfradd ddidau, cydraniad, datgodio, HDR a Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Hepgor a Chwarae Awtomatig';

  @override
  String get advancedPlayback => 'Chwarae Uwch';

  @override
  String get advancedPlaybackSubtitle =>
      'Cyfeirio chwaraewr, chwaraewyr allanol ac mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Agor mewn Chwaraewr Allanol';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Trawsgodio Ffrwd: Ansawdd Uchel (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Trawsgodio Ffrwd: Ansawdd Canolig (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Trawsgodio Ffrwd: Ansawdd Isel (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Mewngofnodi, cod PIN, Modd Plant, rheolaethau rhieni, a chysoni gosodiadau';

  @override
  String get settingsGeneralSubtitle => 'Iaith, cloc, mewnbwn a pherfformiad';

  @override
  String get settingsAppearanceSubtitle =>
      'Llywio, sgrin hafan, llyfrgelloedd, tudalen manylion a themâu';

  @override
  String get settingsHomeScreenSubtitle =>
      'Rhesi, bar cyfryngau, gwedd a ffynonellau allanol';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Gwelededd llyfrgelloedd, trefn a thudalennau llyfrgell';

  @override
  String get settingsDetailsPageSubtitle =>
      'Cynllun, botymau, adrannau, graddfeydd a cherddoriaeth thema';

  @override
  String get settingsPlaybackSubtitle =>
      'Chwaraewr, ansawdd, sain, isdeitlau, hepgor a phartïon gwylio';

  @override
  String get settingsStorageSubtitle =>
      'Llawrlwythiadau, lleoliad storio a storfa dros dro\'r delweddau';

  @override
  String get settingsServicesSubtitle => 'Seerr a Bathodynnau Cyflawniad';

  @override
  String get settingsSignInSection => 'Mewngofnodi';

  @override
  String get settingsFamilySection => 'Teulu';

  @override
  String get settingsServersSection => 'Gweinyddion';

  @override
  String get settingsLanguageSection => 'Iaith';

  @override
  String get settingsInputSection => 'Mewnbwn';

  @override
  String get settingsMotionSection => 'Symudiad';

  @override
  String get settingsContentsSection => 'Cynnwys';

  @override
  String get settingsLooksSection => 'Golwg';

  @override
  String get settingsAudioAndSubtitlesSection => 'Sain ac Isdeitlau';

  @override
  String get settingsSkippingAndQueueSection => 'Hepgor a Chiw';

  @override
  String get settingsWatchTogetherSection => 'Wedi galluogi SyncPlay';

  @override
  String get settingsAdvancedSection => 'Uwch';

  @override
  String get settingsDecodingAndRenderingSection => 'Dadgodio a Rendro';

  @override
  String get settingsAudioStreamSection => 'Ffrwd Sain';

  @override
  String get settingsAudioOutputSection => 'Allbwn Sain';

  @override
  String get settingsPassthroughSettingsSection =>
      'Gosodiadau Trosglwyddo Uniongyrchol';

  @override
  String get settingsSeerrHomePageRowsSection => 'Rhesi Tudalen Hafan Seerr';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Rhesi Hafan Cyfaddas wedi\'u Cadw';

  @override
  String get settingsRewatchSection => 'Ail-wylio';

  @override
  String get favoritesSwitchViewSection => 'Newid Golwg';

  @override
  String get playerSettingsSubtitle =>
      'Rheolyddion, neidio, botymau\'r chwaraewr a rhagolwg llinell amser';

  @override
  String get siloPasswordChangeTitle => 'Dewiswch gyfrinair newydd';

  @override
  String get siloPasswordChangeMessage =>
      'Mae gan y cyfrif hwn gyfrinair dros dro. Dewiswch un newydd i orffen mewngofnodi.';

  @override
  String get siloPasswordChangeNew => 'Cyfrinair newydd';

  @override
  String get siloPasswordChangeConfirm => 'Cadarnhau cyfrinair newydd';

  @override
  String get siloPasswordChangeSubmit => 'Newid cyfrinair';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Defnyddiwch o leiaf $count nod',
      many: 'Defnyddiwch o leiaf $count nod',
      few: 'Defnyddiwch o leiaf $count nod',
      two: 'Defnyddiwch o leiaf $count nod',
      one: 'Defnyddiwch o leiaf $count nod',
      zero: 'Defnyddiwch o leiaf $count o nodau',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Mae\'r cyfrinair hwnnw\'n rhy hir';

  @override
  String get siloPasswordChangeMismatch => 'Nid yw\'r cyfrineiriau\'n cyd-fynd';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Dewiswch gyfrinair sy\'n wahanol i\'r un dros dro';

  @override
  String get siloPasswordChangeFailed =>
      'Ni fu modd newid y cyfrinair. Ceisiwch eto.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Mae gan y cyfrif hwn gyfrinair dros dro, ac nid yw\'r gweinydd hwn yn caniatáu ei newid yma. Newidiwch ef yn ap gwe Silo, ac yna mewngofnodwch eto.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Newidiwyd eich cyfrinair. Mewngofnodwch gyda\'r cyfrinair newydd.';

  @override
  String get siloServerRowSubtitle => 'O\'ch gweinydd';

  @override
  String get playlistSortReleaseDate => 'Dyddiad Rhyddhau';

  @override
  String get playlistSortCriticRating => 'Graddfa\'r Beirniaid';

  @override
  String get playlistSortRuntime => 'Amser rhedeg';

  @override
  String get playlistSortLastPlayed => 'Chwaraewyd ddiwethaf';

  @override
  String get playlistSortPlayCount => 'Nifer y Troeon Chwarae';

  @override
  String get playlistSortRandom => 'Ar Hap';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actif',
      many: '$count actif',
      few: '$count actif',
      two: '$count actif',
      one: '$count actif',
      zero: '$count actif',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Nid oes unrhyw draciau\'n cyd-fynd â\'r hidlau actif';

  @override
  String get librarySortPlaylistOrder => 'Trefn y Rhestr Chwarae';

  @override
  String get librarySortDateAdded => 'Dyddiad Ychwanegu';

  @override
  String get librarySortDateEpisodeAdded => 'Dyddiad Ychwanegu Pennod';

  @override
  String get librarySortParentalRating => 'Graddfa Oedran';

  @override
  String get librarySortMyRating => 'Fy Ngraddfa';

  @override
  String get librarySortAlbumArtist => 'Artist yr Albwm';

  @override
  String get librarySortAlbum => 'Albwm';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Rhif Trac';

  @override
  String get librarySortGenre => 'Genre';

  @override
  String get librarySortFoldersFirst => 'Ffolderi yn Gyntaf';

  @override
  String get librarySortLength => 'Hyd';

  @override
  String get homeScreenBackdrop => 'Cefndir Sgrin yr Hafan';

  @override
  String get homeScreenBackdropFullScreen => 'Sgrin Lawn';

  @override
  String get homeScreenBackdropCorner => 'Cornel';

  @override
  String get homeScreenBackdropTop => 'Brig';

  @override
  String get detailsScreenBackdrop => 'Cefndir y Sgrin Manylion';

  @override
  String get shuffleBackdrops => 'Cymysgu Cefndiroedd';

  @override
  String get shuffleBackdropsDescription =>
      'Dangos cefndiroedd yn nhrefn y gweinydd neu ar hap';

  @override
  String get backdropDuration => 'Hyd y Cefndir';

  @override
  String get detailsBackdropSize => 'Maint y Cefndir';

  @override
  String get detailsBackdropFullScreen => 'Sgrin Lawn';

  @override
  String get detailsBackdropFit => 'Ffit';

  @override
  String get libraryBackdrops => 'Cefndiroedd Llyfrgell';

  @override
  String get playbackInfoChannel => 'Sianel';

  @override
  String get playbackInfoProgram => 'Rhaglen';

  @override
  String get playbackInfoWhy => 'Pam';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Gwiriad cydnawsedd y gweinydd';

  @override
  String get playbackInfoBitrateUnavailable => 'Cyfradd ddidau ddim ar gael';

  @override
  String get playbackInfoQualityLimit => 'Cyfyngiad Ansawdd';

  @override
  String get playbackInfoFrameRate => 'Cyfradd Fframiau';

  @override
  String get playbackInfoDelivery => 'Cyflwyno';

  @override
  String get playbackInfoFile => 'Ffeil';

  @override
  String get playbackInfoTechnical => 'Technegol';

  @override
  String get playbackInfoDevice => 'Dyfais';

  @override
  String get playbackInfoAudioRoute => 'Llwybr Sain';

  @override
  String get playbackInfoSurround51 => '5.1 amgylchynol';

  @override
  String get playbackInfoSurround71 => '7.1 amgylchynol';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count sianel';
  }

  @override
  String get playbackInfoBurnedIn => 'Wedi\'u llosgi i mewn gan y gweinydd';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (gwreiddiol $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (wedi\'i drosi o $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, wedi\'i drosi o $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Yn chwarae\'r ffeil wreiddiol fel y mae.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Mae\'r gweinydd yn ailbecynnu\'r ffeil heb ei throsi.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Mae\'r gweinydd yn trosglwyddo\'r sianel heb ei throsi.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'pennawd y ffrwd';

  @override
  String get playbackInfoRateSourceMeasured => 'mesuredig';

  @override
  String get playbackInfoRateSourceServer => 'gweinydd';

  @override
  String get playbackInfoServerFrameRate => 'Cyfradd Fframiau\'r Gweinydd';

  @override
  String get playbackInfoScan => 'Sgan';

  @override
  String get playbackInfoProgressive => 'Blaengar';

  @override
  String get playbackInfoInterlaced => 'Cydblethedig';

  @override
  String get playbackInfoRepeatedFields =>
      'Telecine (meysydd wedi\'u hailadrodd)';

  @override
  String get playbackInfoHdmiOutput => 'Allbwn HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Cywiriadau Cyfradd';

  @override
  String get playbackInfoAudioOutput => 'Allbwn';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Trosglwyddo Uniongyrchol ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Wedi datgodio ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Mae\'r gweinydd yn trosi\'r fideo fel y gall y ddyfais hon ei chwarae.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Mae\'r gweinydd yn trosi\'r sain fel y gall y ddyfais hon ei chwarae.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Mae\'r gweinydd yn trosi\'r fideo a\'r sain fel y gall y ddyfais hon eu chwarae.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Mae\'r gweinydd yn trosi\'r ffeil hon fel y gall y ddyfais hon ei chwarae.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Mae\'r gweinydd yn trosi\'r fideo er mwyn aros o dan y terfyn ffrydio.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Mae\'r gweinydd yn trosi\'r sain er mwyn aros o dan y terfyn ffrydio.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Mae\'r gweinydd yn trosi\'r fideo a\'r sain er mwyn aros o dan y terfyn ffrydio.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Mae\'r gweinydd yn trosi\'r ffeil hon er mwyn aros o dan y terfyn ffrydio.';

  @override
  String get playbackInfoNoteOffline => 'Yn chwarae copi wedi\'i lawrlwytho.';

  @override
  String get playbackInfoWhyForced =>
      'Mae trawsgodio wedi\'i orfodi yn y gosodiadau';

  @override
  String get playbackInfoWhyBitrate =>
      'Mae\'r gyfradd ddidau yn uwch na\'r cyfyngiad ffrydio';

  @override
  String get playbackInfoWhyContainer =>
      'Ni all y ddyfais hon chwarae\'r math hwn o ffeil';

  @override
  String get playbackInfoWhyVideo =>
      'Ni all y ddyfais hon chwarae\'r fformat fideo hwn';

  @override
  String get playbackInfoWhyHdr =>
      'Ni all y ddyfais hon ddangos y fformat HDR hwn';

  @override
  String get playbackInfoWhyAudio =>
      'Ni all y ddyfais hon chwarae\'r fformat sain hwn';

  @override
  String get playbackInfoWhySubtitles =>
      'Mae\'r isdeitlau\'n cael eu llosgi i mewn i\'r fideo';

  @override
  String get playbackInfoWhyOther =>
      'Ni ellid chwarae\'r ffeil yn uniongyrchol';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return 'Mae $bitrate uwchlaw\'r terfyn ffrydio o $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Ni all y ddyfais hon agor ffeiliau $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Ni all y ddyfais hon chwarae fideo $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Ni allodd y gweinydd wirio proffil $codec y ffrwd hon.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Ni all y ddyfais hon chwarae fideo $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Ni all y ddyfais hon chwarae fideo $codec lefel $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Ni all y ddyfais hon chwarae fideo $bits-did';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Ni all y ddyfais hon chwarae fideo $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Ni all y ddyfais hon chwarae fideo $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Ni all y ddyfais hon chwarae fideo cydbleth';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Ni all y ddyfais hon chwarae fideo anamorffig';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Ni all y ddyfais hon ddangos $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Ni all y ddyfais hon chwarae sain $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Ni all y ddyfais hon chwarae $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Ni all y ddyfais hon chwarae sain $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Ni all y ddyfais hon chwarae sain $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Ni all y ddyfais hon chwarae sain $bits-did';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Mae\'r trac sain mewn ffeil ar wahân';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Gall y ddyfais hon chwarae\'r trac sain cyntaf yn unig';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Mae isdeitlau $format yn cael eu llosgi i\'r fideo';
  }

  @override
  String get playbackInfoDroppedFrames => 'Fframiau a Gollwyd';

  @override
  String get playFromServer => 'Chwarae o\'r Gweinydd';

  @override
  String get settingsApplePlayerUi => 'Chwaraewr fideo';

  @override
  String get settingsApplePlayerUiStandard => 'Safonol';

  @override
  String get settingsApplePlayerUiNative => 'Arddull frodorol Apple';

  @override
  String get playerTransportPosition => 'Botymau chwarae';

  @override
  String get playerTransportPositionDescription =>
      'Dangos y botymau chwarae, hepgor a symud yng nghanol y fideo neu wedi\'u docio yn y bar gwaelod';

  @override
  String get playerTransportOnScreen => 'Ar y sgrin';

  @override
  String get playerTransportDocked => 'Wedi\'i ddocio';

  @override
  String get incompleteRecording => 'Anorffenedig';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded o\'r $expected mun';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Dangosiad cyflawn wedi\'i amserlennu $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Copi cyflawn wedi\'i recordio $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Heb ganfod darllediad cyflawn';

  @override
  String get keepAsComplete => 'Cadw fel Cyflawn';

  @override
  String get keptAsComplete => 'Wedi marcio fel cyflawn';

  @override
  String get unableToKeepAsComplete => 'Methu â marcio fel cyflawn';

  @override
  String recordPromptTitle(String name) {
    return 'Recordio $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Dechreuodd y darllediad hwn $minutes munud yn ôl, felly bydd y recordiad yn colli\'r dechrau.',
      many:
          'Dechreuodd y darllediad hwn $minutes munud yn ôl, felly bydd y recordiad yn colli\'r dechrau.',
      few:
          'Dechreuodd y darllediad hwn $minutes munud yn ôl, felly bydd y recordiad yn colli\'r dechrau.',
      two:
          'Dechreuodd y darllediad hwn $minutes funud yn ôl, felly bydd y recordiad yn colli\'r dechrau.',
      one:
          'Dechreuodd y darllediad hwn $minutes munud yn ôl, felly bydd y recordiad yn colli\'r dechrau.',
      zero:
          'Dechreuodd y darllediad hwn $minutes o funudau yn ôl, felly bydd y recordiad yn colli\'r dechrau.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Recordio\'r dangosiad i ddod hefyd i gael recordiad llawn?';

  @override
  String get recordPromptSearchLater =>
      'Hefyd, recordio darllediad yn y dyfodol yn awtomatig unwaith y caiff un ei ganfod, er mwyn cael recordiad cyflawn?';

  @override
  String get recordPromptNow => 'Yn awr';

  @override
  String get recordPromptLater => 'Darllediad yn y dyfodol';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Wedi darlledu $minutes mun eisoes',
      many: 'Wedi darlledu $minutes mun eisoes',
      few: 'Wedi darlledu $minutes mun eisoes',
      two: 'Wedi darlledu $minutes mun eisoes',
      one: 'Wedi darlledu $minutes mun eisoes',
      zero: 'Wedi darlledu $minutes mun eisoes',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Wedi\'i baru yn ôl teitl a disgrifiad yn unig. Gwiriwch mai\'r un rhaglen yw hi.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Mae\'r disgrifiadau\'n wahanol, felly gall hon fod yn rhaglen wahanol.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Yr un bennod (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Recordiad eisoes wedi\'i drefnu';

  @override
  String get recordPromptTomorrow => 'Yfory';

  @override
  String get recordNowOnly => 'Recordio Nawr yn Unig';

  @override
  String recordNowAnd(String when) {
    return 'Recordio Nawr a $when';
  }

  @override
  String get recordNowAndLater => 'Recordio Nawr a Darllediad i Ddod';

  @override
  String recordOnlyLater(String when) {
    return 'Recordio $when yn Unig';
  }

  @override
  String get recordLaterShowingOnly => 'Recordio Darllediad i Ddod yn Unig';

  @override
  String get laterShowingOnlyRequested =>
      'Bydd y darllediad yn y dyfodol yn cael ei recordio.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Ni ellid gwneud cais am y darllediad yn y dyfodol, felly ni fydd dim yn cael ei recordio.';

  @override
  String get laterShowingRequested =>
      'Dechreuodd y recordiad. Bydd darllediad i ddod yn cael ei recordio hefyd.';

  @override
  String get unableToRequestLaterShowing =>
      'Dechreuodd y recordiad, ond nid oedd modd gwneud cais am ddarllediad i ddod.';

  @override
  String get siloCodeSignIn => 'Mewngofnodi â chod';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Sganiwch y cod QR gyda\'ch ffôn, neu ewch i $address ar unrhyw ddyfais sydd wedi mewngofnodi a rhowch y cod hwn:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Rhowch y cod hwn yn Silo ar ddyfais lle rydych chi wedi mewngofnodi:';

  @override
  String get siloCodeSignInOpened =>
      'Daethpwyd o hyd i\'r cod. Cymeradwywch y mewngofnodiad ar eich dyfais arall.';

  @override
  String get siloCodeSignInDenied => 'Gwrthodwyd y mewngofnodiad hwn.';

  @override
  String get siloCodeSignInNewCode => 'Cael cod newydd';

  @override
  String get siloCodeSignInOff =>
      'Mae mewngofnodi â chod wedi\'i ddiffodd ar y gweinydd hwn.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Mae gan y cyfrif hwn gyfrinair dros dro. Mewngofnodwch gyda\'r cyfrinair unwaith i\'w ddisodli.';

  @override
  String get siloApproveSignIn => 'Cymeradwyo mewngofnodiad';

  @override
  String get siloApproveSignInHint => 'Y cod a ddangosir ar y ddyfais arall';

  @override
  String get siloApproveSignInApprove => 'Cymeradwyo';

  @override
  String get siloApproveSignInDone =>
      'Cymeradwywyd. Mae\'r ddyfais arall yn mewngofnodi.';

  @override
  String get siloApproveSignInNoRequest =>
      'Nid oes mewngofnodiad yn aros gyda\'r cod hwnnw. Gwiriwch ef, neu ewch i gael cod newydd ar y ddyfais arall.';

  @override
  String get siloNativeOfferTitle => 'Cysylltu â Silo yn uniongyrchol?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Y cyfeiriad hwn yw gwasanaeth $serverName sy\'n gydnaws â Jellyfin. Gall Moonfin gysylltu â Silo yn uniongyrchol yn $address, gyda nodweddion Silo ei hun.';
  }

  @override
  String get siloNativeOfferUse => 'Defnyddio Silo';

  @override
  String get siloNativeOfferKeep => 'Cadw Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Mae angen fersiwn diweddarach o Moonfin ar y gweinydd Silo hwn. Diweddarwch Moonfin i\'w ddefnyddio.';

  @override
  String get siloServerUpdateRequired =>
      'Mae\'r gweinydd Silo hwn yn rhy hen ar gyfer y fersiwn hwn o Moonfin. Diweddarwch Silo i\'w ddefnyddio.';

  @override
  String get siloTooManyAttempts =>
      'Gormod o geisiadau. Ceisiwch eto yn nes ymlaen.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Gormod o ymgeisiau. Rhowch gynnig arall arni ymhen $wait.';
  }

  @override
  String get siloServerBusy =>
      'Mae\'r gweinydd yn brysur neu\'n dal i ddechrau. Rhowch gynnig arall arni\'n ddiweddarach.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Mae\'r gweinydd yn brysur neu\'n dal i ddechrau. Rhowch gynnig arall arni ymhen $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eiliad',
      many: '$count eiliad',
      few: '$count eiliad',
      two: '$count eiliad',
      one: '$count eiliad',
      zero: '$count o eiliadau',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count munud',
      many: '$count munud',
      few: '$count munud',
      two: '$count funud',
      one: '$count munud',
      zero: '$count o funudau',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Nid yw chwarae ar gael ar y gweinydd Silo hwn.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Mae angen fersiwn diweddarach o Moonfin ar y gweinydd Silo hwn i chwarae.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Diweddwyd y chwarae ar y gweinydd Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Cafodd y chwarae ei atal ar weinydd Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN ar gyfer $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Datgloi';

  @override
  String get siloPinRemember => 'Cofio\'r PIN ar y ddyfais hon';

  @override
  String get siloPinWrong => 'Nid yw\'r PIN hwnnw\'n gywir.';

  @override
  String get siloPinLocked =>
      'Gormod o godau PIN anghywir. Ceisiwch eto yn nes ymlaen.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Gormod o godau PIN anghywir. Ceisiwch eto ymhen $wait.';
  }

  @override
  String get siloPinFailed => 'Ni fu modd gwirio\'r PIN. Ceisiwch eto.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trelar',
      many: '$count threlar',
      few: '$count threlar',
      two: '$count drelar',
      one: '$count trelar',
      zero: '$count o drelars',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Trelar $number';
  }

  @override
  String get subtitled => 'Gydag Isdeitlau';

  @override
  String get rommAccount => 'Cyfrif RomM';

  @override
  String get rommAccountIntro =>
      'Cysylltwch eich cyfrif RomM i chwarae o\'ch llyfrgell RomM eich hun a chadw eich ffeiliau cadw yn RomM.';

  @override
  String get rommLinkAccount => 'Cysylltu cyfrif RomM';

  @override
  String get rommLinkInstructions =>
      'Mewngofnodwch i RomM a rhowch y cod hwn i gysylltu eich cyfrif.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Sganiwch y cod QR gyda\'ch ffôn, neu ewch i $url';
  }

  @override
  String get rommOpen => 'Agor RomM';

  @override
  String get rommWaitingForApproval =>
      'Yn aros i chi gymeradwyo\'r cod yn RomM…';

  @override
  String rommLinkedAs(String username) {
    return 'Wedi cysylltu fel $username';
  }

  @override
  String get rommLinked => 'Mae eich cyfrif RomM wedi\'i gysylltu.';

  @override
  String get rommUnlinkNote =>
      'Mae datgysylltu\'n atal Moonfin rhag defnyddio eich allwedd RomM. Mae\'r allwedd yn aros yn RomM nes i chi ei thynnu o\'ch tocynnau API yno.';

  @override
  String get rommUnlink => 'Datgysylltu';

  @override
  String get rommLinkExpired =>
      'Daeth y cod i ben cyn iddo gael ei gymeradwyo. Cysylltwch eto i gael un newydd.';

  @override
  String get rommLinkDenied => 'Cafodd y cyswllt ei wrthod yn RomM.';

  @override
  String get rommUnreachable =>
      'Ni allodd Moonfin gysylltu â RomM. Ceisiwch eto ymhen ychydig.';

  @override
  String get rommNotAvailable => 'Nid oes gan y gweinydd hwn lyfrgell RomM.';

  @override
  String get rommAccountLoadFailed => 'Ni fu modd llwytho eich cyfrif RomM.';

  @override
  String get reviews => 'Adolygiadau';

  @override
  String get detailSectionReviews => 'Adolygiadau';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count adolygiad',
      many: '$count adolygiad',
      few: '$count adolygiad',
      two: '$count adolygiad',
      one: '$count adolygiad',
      zero: '$count o adolygiadau',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Darllen ar TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Drwy gyfeiriad, neu gyda chyfrif Plex neu Emby Connect';

  @override
  String get addServerChooseHow => 'Dewiswch sut hoffech chi gysylltu.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby neu Silo ar eich rhwydwaith neu ar-lein';

  @override
  String get addServerPlexChoice =>
      'Defnyddio eich cyfrif Plex i ddod o hyd i\'w weinyddion';

  @override
  String get addServerAddressHelp =>
      'Yr un cyfeiriad y byddech yn ei agor mewn porwr, gan gynnwys y porth.';

  @override
  String get addServerDetectNote =>
      'Yn gweithio gyda Jellyfin, Emby a Silo. Mae cyfeiriad Plex yn agor tudalen mewngofnodi Plex.';

  @override
  String addServerChecking(String address) {
    return 'Yn gwirio $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Gwiriwch y cyfeiriad a\'r porth, a bod y gweinydd yn rhedeg.';

  @override
  String get addServerFound => 'Daethpwyd o hyd i weinydd';

  @override
  String get addServerFoundNote => 'Parhewch i ddewis pwy sy\'n mewngofnodi.';

  @override
  String get addServerUseDifferentAddress => 'Defnyddio cyfeiriad gwahanol';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artist',
      many: '$count artist',
      few: '$count artist',
      two: '$count artist',
      one: '$count artist',
      zero: '$count o artistiaid',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cân',
      many: '$count chân',
      few: '$count cân',
      two: '$count gân',
      one: '$count gân',
      zero: '$count o ganeuon',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rhestr chwarae',
      many: '$count rhestr chwarae',
      few: '$count rhestr chwarae',
      two: '$count restr chwarae',
      one: '$count rhestr chwarae',
      zero: '$count o restrau chwarae',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chwaraewyd $count gwaith',
      many: 'Chwaraewyd $count gwaith',
      few: 'Chwaraewyd $count gwaith',
      two: 'Chwaraewyd $count waith',
      one: 'Chwaraewyd $count waith',
      zero: 'Chwaraewyd $count o weithiau',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Pob Artist';

  @override
  String get libraryZToA => 'Z i A';

  @override
  String get musicSortYear => 'Blwyddyn';

  @override
  String get musicFilter => 'Hidlo';

  @override
  String get musicGenreFilterTitle => 'Hidlo yn ôl Genre';

  @override
  String get openAlbum => 'Agor Albwm';

  @override
  String get openPlaylist => 'Agor Rhestr Chwarae';

  @override
  String get allSongsAToZ => 'Pob Cân A i Z';

  @override
  String get musicMix => 'Cymysgedd';

  @override
  String get musicMixEverything => 'Popeth';

  @override
  String get musicMixEverythingSubtitle => '300 cân ar hap';

  @override
  String get mostPlayed => 'A Chwaraewyd Fwyaf';

  @override
  String get musicMixMostPlayedSubtitle => 'Eich 100 uchaf';

  @override
  String get musicMixFreshArrivals => 'Caneuon Ffres';

  @override
  String get musicMixFreshArrivalsSubtitle => 'Y 100 cân ddiweddaraf';

  @override
  String get musicMixRediscover => 'Ailddarganfod';

  @override
  String get musicMixRediscoverSubtitle =>
      'Ffefrynnau nad ydych wedi\'u chwarae\'n ddiweddar';

  @override
  String get musicSortMostAlbums => 'Mwyaf o Albymau';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Llyfr $index o $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ffefryn',
      many: '$count ffefryn',
      few: '$count ffefryn',
      two: '$count ffefryn',
      one: '$count ffefryn',
      zero: '$count o ffefrynnau',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z i A';

  @override
  String get bookSortMostTitles => 'Mwyaf o Deitlau';

  @override
  String get bookSurpriseMe => 'Synnwch Fi';

  @override
  String get bookShuffleAudiobooks => 'Cymysgu Llyfrau Sain';

  @override
  String get bookStartReading => 'Dechrau Darllen';

  @override
  String get bookOtherBooks => 'Llyfrau Eraill';

  @override
  String get bookDiscoverSearchBooks => 'Chwilio yn Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Chwilio yn LibriVox';

  @override
  String get bookDiscoverFeatured => 'Dan Sylw';

  @override
  String get bookReaderControlsAutoHide => 'Rheolyddion yn cuddio\'n awtomatig';

  @override
  String get bookReaderControlsStayVisible => 'Rheolyddion yn aros yn weladwy';

  @override
  String get settingsLivePreview => 'Rhagolwg byw';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Yn ymddangos ar ragolwg $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Ddim yn ymddangos yn y rhagolwg';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Mae Albymau, Artistiaid a Rhestri Chwarae Sain i gyd wedi\'u diffodd. I ddangos un, ewch i Rhesi, agorwch $group o dan $disabled i\'w droi ymlaen.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'I weld Albymau, Artistiaid neu Rhestri Chwarae Sain ar Hafan, trowch $setting ymlaen yn gyntaf. Yna ewch i Rhesi, agorwch $group o dan $disabled i droi un ymlaen.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Mae\'r rhes Casgliadau wedi\'i diffodd. I\'w dangos, ewch i Rhesi, agorwch $group o dan $disabled, a throwch hi ymlaen.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'I weld y rhes Casgliadau ar yr Hafan, trowch $setting ymlaen yn gyntaf. Yna ewch i Rhesi, agorwch $group o dan $disabled, a throwch hi ymlaen.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Mae Modd Plant yn cadw\'r rhesi hyn oddi ar yr Hafan, felly nid yw\'r gosodiadau hyn yn ei newid.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Trowch res ymlaen yn Rhesi, o dan $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Trowch $setting ymlaen, yna trowch res ymlaen yn Rhesi';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Mae Modd Plant yn cadw hyn oddi ar yr Hafan';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Nid oes cerddoriaeth i\'w dangos, felly mae\'r Hafan yn gadael y rhesi hyn allan.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Nid oes dim i\'w ddangos yn y rhesi hyn, felly mae Hafan yn eu hepgor.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Nid oes casgliadau i\'w dangos, felly mae\'r Hafan yn gadael y rhes hon allan.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Dim ond rhesi ar gyfer casgliad unigol a ychwanegwyd yn Rhesi mae hyn yn eu newid. Mae\'r rhes Casgliadau yn edrych yr un peth.';

  @override
  String get settingsPreviewSaved => 'Wedi\'i arbed';

  @override
  String get smartSearch => 'Chwilio Clyfar';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Chwilio Clyfar ar $seerr';
  }

  @override
  String get calendar => 'Calendr';

  @override
  String get showCalendarButton => 'Dangos Botwm y Calendr';

  @override
  String get showCalendarButtonSubtitle =>
      'Dangos calendr y penodau a\'r ffilmiau sydd ar ddod yn y bar llywio';

  @override
  String get calendarFullCalendar => 'Calendr llawn';

  @override
  String get calendarUpcoming => 'Ar Ddod';

  @override
  String get calendarRecentlyAired => 'Darlledwyd yn ddiweddar';

  @override
  String get calendarRemindMe => 'Atgoffwch fi';

  @override
  String get calendarReminderSet => 'Nodyn atgoffa wedi\'i osod';

  @override
  String get calendarReminderFailed => 'Ni fu modd cadw\'r nodyn atgoffa';

  @override
  String get calendarReadyToWatch => 'Parod i wylio';

  @override
  String get calendarComingUpThisWeek => 'Ar ddod yr wythnos hon';

  @override
  String get calendarNothingUpcoming => 'Dim byd ar ddod';

  @override
  String get calendarNothingRecent => 'Dim byd wedi\'i ddarlledu\'n ddiweddar';

  @override
  String get calendarEmptyDay => 'Dim byd ar y diwrnod hwn';

  @override
  String get calendarStartsIn => 'Yn dechrau ymhen';

  @override
  String get calendarUnitDays => 'diwrnod';

  @override
  String get calendarUnitHours => 'awr';

  @override
  String get calendarUnitMinutes => 'mun';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day am $time';
  }

  @override
  String get calendarAllDay => 'Drwy\'r dydd';

  @override
  String get calendarBadgeSeriesPremiere => 'Pennod gyntaf y gyfres';

  @override
  String get calendarBadgeSeasonPremiere => 'Tymor newydd';

  @override
  String get calendarBadgeSeasonFinale => 'Diweddglo';

  @override
  String get calendarBadgeMidseasonFinale => 'Diweddglo canol tymor';

  @override
  String get calendarBadgeSeriesFinale => 'Diweddglo\'r gyfres';

  @override
  String get calendarBadgeNew => 'NEWYDD';

  @override
  String get calendarStatusInLibrary => 'Yn y llyfrgell';

  @override
  String get calendarNotMonitored => 'Heb fonitro';

  @override
  String get calendarMovieDetails => 'Manylion y ffilm';

  @override
  String get calendarProblemAdminsOnly =>
      'Mae\'r calendr wedi\'i gyfyngu i weinyddwyr ar y gweinydd hwn.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Mae angen i weinyddwr fewngofnodi i Seerr yn Moonfin cyn y gall y calendr lwytho.';

  @override
  String get calendarProblemNotConfigured =>
      'Does dim gweinydd Sonarr na Radarr wedi\'i gysylltu eto.';

  @override
  String get calendarProblemFailed => 'Ni ellid llwytho\'r calendr.';

  @override
  String get calendarSettingsSubtitle =>
      'Arddull, hidlau a gweithredoedd ar gyfer y calendr';

  @override
  String get calendarSettingsView => 'Golwg';

  @override
  String get calendarSettingsStyle => 'Arddull y calendr';

  @override
  String get calendarSettingsStyleDescription =>
      'Beth mae\'r botwm Calendr yn ei agor. Mae\'r mis llawn un botwm i ffwrdd yn y ddau.';

  @override
  String get calendarSettingsStyleAgenda => 'Amserlen';

  @override
  String get calendarSettingsStyleCountdown => 'Cyfrif i Lawr';

  @override
  String get calendarSettingsWeekStart => 'Mae\'r wythnos yn dechrau ar';

  @override
  String get calendarSettingsWhatShows => 'Beth sy\'n ymddangos';

  @override
  String get calendarSettingsScope => 'Dangos';

  @override
  String get calendarSettingsScopeDescription =>
      'Mae Fy nghyfresi yn cadw\'r cyfresi rydych wedi\'u rhoi yn eich ffefrynnau neu wedi dechrau eu gwylio';

  @override
  String get calendarSettingsScopeEverything => 'Popeth';

  @override
  String get calendarSettingsScopeMyShows => 'Fy nghyfresi';

  @override
  String get calendarSettingsUnmonitored => 'Cynnwys rhai heb eu monitro';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Hefyd, rhestru penodau a ffilmiau nad yw Sonarr a Radarr wedi\'u gosod i\'w lawrlwytho';

  @override
  String get calendarSettingsSpecials => 'Cwnstabliaid arbennig';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Penodau Tymor 0, fel cynnwys ychwanegol a rhaglenni arbennig gwyliau';

  @override
  String get calendarSettingsBadges => 'Tagiau dangosiad cyntaf a diweddglo';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Marcio penodau cyntaf, penodau olaf a thymhorau newydd';

  @override
  String get calendarSettingsColorBy => 'Lliwio yn ôl';

  @override
  String get calendarSettingsColorByDescription =>
      'Mae Math yn gwahaniaethu rhwng penodau a ffilmiau. Mae Statws yn dangos beth sydd yn eich llyfrgell, ar ddod neu ar goll.';

  @override
  String get calendarSettingsColorByType => 'Math';

  @override
  String get calendarSettingsImageType => 'Delwedd gerdyn';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Y gwaith celf ar y rhesi Cyfri i Lawr';

  @override
  String get calendarSettingsSpoilerSafe => 'Diogel rhag datgeliadau';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Cuddio teitlau a lluniau penodau ar gyfer cyfresi nad ydych wedi dal i fyny â nhw';

  @override
  String get calendarSettingsActions => 'Gweithredoedd';

  @override
  String get calendarSettingsSelectAction => 'Dewis eitem';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Beth mae OK neu dap yn ei wneud ar rywbeth sydd eisoes yn eich llyfrgell';

  @override
  String get calendarSettingsSelectDetails => 'Agor manylion';

  @override
  String get calendarSettingsSelectPlay => 'Chwarae os yw yn y llyfrgell';

  @override
  String get calendarSettingsRequestButton => 'Botwm gwneud cais';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Dangos y botwm cais Seerr ar ffilmiau a thymhorau ar goll';

  @override
  String get calendarSettingsReminders => 'Nodiadau atgoffa';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Dangos Atgoffwch fi, sy\'n anfon hysbysiad pan fydd teitl yn cyrraedd eich llyfrgell';

  @override
  String get calendarRowSeeAll => 'Cerdyn Gweld y Cyfan';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Gorffen y rhesi sydd ar ddod gyda cherdyn sy\'n agor y calendr';

  @override
  String get showNextAirDate => 'Dyddiad darlledu nesaf ar y diwedd';

  @override
  String get showNextAirDateSubtitle =>
      'Pan nad yw\'r bennod nesaf yn eich llyfrgell eto, mae\'r cerdyn diwedd pennod yn dweud pryd mae\'n cael ei darlledu';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'Datglowyd After Hours';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gwasgiad arall',
      many: '$count gwasgiad arall',
      few: '$count gwasgiad arall',
      two: '$count wasgiad arall',
      one: '$count gwasgiad arall',
      zero: '$count o wasgiadau eraill',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tap arall',
      many: '$count thap arall',
      few: '$count thap arall',
      two: '$count dap arall',
      one: '$count tap arall',
      zero: '$count o dapiau eraill',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Chwarae';

  @override
  String get afterHoursLeaderboards => 'Byrddau Arweinwyr';

  @override
  String get afterHoursTop3 => '3 Uchaf';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Sgorau o $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Sgorau ar y ddyfais hon';

  @override
  String get afterHoursGameOver => 'Diwedd y gêm';

  @override
  String afterHoursNewRank(int rank) {
    return 'Safle #$rank newydd ar y bwrdd';
  }

  @override
  String get afterHoursPlayAgain => 'Chwarae eto';

  @override
  String get afterHoursBackToArcade => 'Yn ôl i\'r arcêd';

  @override
  String get afterHoursArcade => 'Arcêd';

  @override
  String get afterHoursLandscapeNote =>
      'Yn troi i\'r modd tirlun tra byddwch chi\'n chwarae';

  @override
  String get afterHoursTouch => 'Cyffwrdd';

  @override
  String get afterHoursNewTag => 'NEWYDD';

  @override
  String get afterHoursNoScores => 'Dim sgorau eto';

  @override
  String get afterHoursPerfect => 'PERFFAITH';

  @override
  String get afterHoursBoxSet => 'SET BLWCH';

  @override
  String get afterHoursBufferRun => 'Rhediad Byffro';

  @override
  String get afterHoursBufferRunGenre =>
      'Gêm redeg ddiddiwedd lle mae disgyrchiant yn troi';

  @override
  String get afterHoursBufferRunPitch =>
      'Mae\'r rhedwr o\'r sgrin lwytho o\'r diwedd yn cael rhywle i fynd. Neidiwch ddwywaith ac mae disgyrchiant yn ei droi i\'r nenfwd.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK: neidio, eto yn yr awyr i droi. I lawr: llithro. Ar y nenfwd: cyfnewid I fyny/I lawr.';

  @override
  String get afterHoursBufferRunTouch =>
      'Tapiwch i neidio, ac eto yn yr awyr i droi. Llithrwch tua\'r ochr rydych arni i sleidio.';

  @override
  String get afterHoursFastForward => 'Ymlaen yn Gyflym';

  @override
  String get afterHoursFastForwardGenre => 'Gêm redeg â thair lôn';

  @override
  String get afterHoursFastForwardPitch =>
      'Sbrint i lawr tair lôn yn y cyntedd. Neidiwch dros y pethau isel, a chofiwch nad yw\'r trolïau popcorn yn symud i neb.';

  @override
  String get afterHoursFastForwardRemote =>
      'I fyny ac i lawr i newid lôn. OK i neidio.';

  @override
  String get afterHoursFastForwardTouch =>
      'Llithrwch i fyny neu i lawr i newid lôn. Tapiwch i neidio.';

  @override
  String get afterHoursCableCrawl => 'Cropian Cebl';

  @override
  String get afterHoursCableCrawlGenre => 'Cropiwr grid';

  @override
  String get afterHoursCableCrawlPitch =>
      'Llywiwch gebl HDMI o amgylch cefn y cabinet teledu a\'i blygio i\'r signal. Mae pob bar yn ei wneud yn hirach.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Saethau i droi. Nid yw\'r cebl byth yn stopio.';

  @override
  String get afterHoursCableCrawlTouch => 'Llithrwch i droi.';

  @override
  String get afterHoursCaseStack => 'Pentwr Casys';

  @override
  String get afterHoursCaseStackGenre => 'Gêm bentyrru un botwm';

  @override
  String get afterHoursCaseStackPitch =>
      'Adeiladwch dŵr mor uchel â silff o gasys Blu-ray, pob un yn deitl o\'ch llyfrgell eich hun. Mae beth bynnag sy\'n hongian dros yr ymyl yn cael ei docio, felly glaniwch nhw yn union yn eu lle.';

  @override
  String get afterHoursCaseStackRemote => 'Mae OK yn gollwng y cas.';

  @override
  String get afterHoursCaseStackTouch => 'Tapiwch unrhyw le i ollwng.';

  @override
  String get afterHoursPixelPurge => 'Carthu Picseli';

  @override
  String get afterHoursPixelPurgeGenre => 'Gêm dorri blociau â phadl';

  @override
  String get afterHoursPixelPurgePitch =>
      'Mae amgodio gwael wedi gadael y llun yn llawn arteffactau bloc, ac maen nhw\'n llusgo i lawr ychydig bob eiliad. Adlamwch y botwm chwarae oddi ar y bar symud i\'w clirio cyn iddyn nhw ei gyrraedd.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Chwith a De sy\'n llithro\'r bar symud. Mae\'r bêl yn lansio ar ei phen ei hun.';

  @override
  String get afterHoursPixelPurgeTouch => 'Llusgwch i lithro\'r bar symud.';

  @override
  String get afterHoursHowToPlay => 'Sut i chwarae';

  @override
  String get afterHoursStart => 'Dechrau';

  @override
  String get afterHoursBackToGame => 'Yn ôl i\'r gêm';

  @override
  String get afterHoursEnemies => 'Gelynion';

  @override
  String get afterHoursObstacles => 'Rhwystrau';

  @override
  String get afterHoursPowerups => 'Hybiau Pŵer';

  @override
  String get afterHoursCastShieldLine => 'Tarian sy\'n derbyn un ergyd.';

  @override
  String get afterHoursCastPointsLine => '25 pwynt yr un.';

  @override
  String get afterHoursCastLagBat => 'Ystlum Oedi';

  @override
  String get afterHoursCastLagBatLine =>
      'Yn plymio at daldra pen. Llithrwch oddi tano.';

  @override
  String get afterHoursCastGremlin => 'Gremlin Statig';

  @override
  String get afterHoursCastGremlinLine =>
      'Yn sboncio atoch ar y llawr neu\'r nenfwd. Neidiwch drosto.';

  @override
  String get afterHoursCastCable => 'Cebl Torchog';

  @override
  String get afterHoursCastCableLine =>
      'Yn isel ar y llawr neu\'r nenfwd. Neidiwch drosto.';

  @override
  String get afterHoursCastBanner => 'Baner Fyffro';

  @override
  String get afterHoursCastBannerLine =>
      'Llithrwch o dan yr arwydd. Mae ei bolyn yn wal ochr draw.';

  @override
  String get afterHoursCastSkipIntro => 'Hepgor Rhagarweiniad';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Tair eiliad o wib sy\'n chwalu popeth.';

  @override
  String get afterHoursCastPopcorn => 'Popcorn';

  @override
  String get afterHoursCastRollingReel => 'Rîl ar Grwydr';

  @override
  String get afterHoursCastRollingReelLine =>
      'Yn rholio i lawr eich lôn yn gyflymach na chi. Neidiwch.';

  @override
  String get afterHoursCastUsher => 'Tywysydd';

  @override
  String get afterHoursCastUsherLine =>
      'Yn cerdded tuag atoch ac yn newid lôn unwaith.';

  @override
  String get afterHoursCastVelvetRope => 'Rhaff Felfed';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Isel. Neidiwch drosti neu newidiwch lôn.';

  @override
  String get afterHoursCastPopcornCart => 'Cart Popcorn';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Rhy dal i neidio drosto. Newidiwch lôn.';

  @override
  String get afterHoursCastFrontRowPass => 'Pas Rhes Flaen';

  @override
  String get afterHoursCastMagnet => 'Magned';

  @override
  String get afterHoursCastMagnetLine =>
      'Yn tynnu tocynnau o bob lôn am wyth eiliad.';

  @override
  String get afterHoursCastTicket => 'Tocyn';

  @override
  String get afterHoursCastBug => 'Chwilen Ymyrraeth';

  @override
  String get afterHoursCastBugLine => 'Yn crwydro ar hap.';

  @override
  String get afterHoursCastTangle => 'Cwlwm';

  @override
  String get afterHoursCastTangleLine => 'Yn erlid eich plwg yn araf.';

  @override
  String get afterHoursCastStatic => 'Statig';

  @override
  String get afterHoursCastStaticLine =>
      'Cell farw. Mae un yn ymddangos bob trydydd signal.';

  @override
  String get afterHoursCastBrick => 'Bric Pŵer';

  @override
  String get afterHoursCastBrickLine => 'Bloc 2 wrth 2 bob pumed signal.';

  @override
  String get afterHoursCastGhost => 'Ysbryd';

  @override
  String get afterHoursCastGhostLine =>
      'Pum eiliad o fynd trwy bopeth ond yr ymyl.';

  @override
  String get afterHoursCastSnip => 'Toriad';

  @override
  String get afterHoursCastSnipLine =>
      'Yn torri\'r cebl yn hanner am bwyntiau bonws.';

  @override
  String get afterHoursCastSignal => 'Signal';

  @override
  String get afterHoursCastSignalLine => 'Pwyntiau, a dau segment arall.';

  @override
  String get afterHoursCastShelfCat => 'Cath y Silff';

  @override
  String get afterHoursCastShelfCatLine =>
      'Yn taro cas sy\'n dod; bydd hwnnw\'n llithro\'n gyflymach.';

  @override
  String get afterHoursCastBluCase => 'Cas Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'Teitl o\'ch llyfrgell. Caiff yr ymyl sy\'n hongian ei docio.';

  @override
  String get afterHoursCastSteelbook => 'Cas Dur';

  @override
  String get afterHoursCastSteelbookLine =>
      'Bob degfed cas. Yn llithro\'n llawer cyflymach.';

  @override
  String get afterHoursCastPerfect => 'Glaniad Perffaith';

  @override
  String get afterHoursCastPerfectLine =>
      'Glaniwch yn union a bydd y pentwr yn lledu ychydig.';

  @override
  String get afterHoursCastBoxSet => 'Set mewn Bocs';

  @override
  String get afterHoursCastBoxSetLine =>
      'Mae tri glaniad perffaith yn olynol yn ei ledu\'n fawr.';

  @override
  String get afterHoursCastDeadPixel => 'Picsel Marw';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Yn syrthio o flociau. Mae\'i ddal yn crebachu\'r bar chwilio.';

  @override
  String get afterHoursCastMacroblock => 'Macrobloc';

  @override
  String get afterHoursCastMacroblockLine => 'Mae un trawiad yn ei glirio.';

  @override
  String get afterHoursCastKeyframe => 'Ffrâm Allweddol';

  @override
  String get afterHoursCastKeyframeLine =>
      'Yn cymryd tri thrawiad ac yn gollwng hwb pŵer.';

  @override
  String get afterHoursCastHdrLine =>
      'Bar chwilio ddwywaith mor llydan am wyth eiliad.';

  @override
  String get afterHoursCastBufferNet => 'Byffer';

  @override
  String get afterHoursCastBufferNetLine =>
      'Rhwyd o dan y bar chwilio sy\'n achub un methiant.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Tapiwch i neidio, eto yn yr awyr i droi. Llithrwch tua\'ch ochr i sleidio.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Mae Chwith a De yn llithro\'r bar chwilio.';

  @override
  String get remoteMediaNotificationTitle => 'Hysbysiad chwarae o bell';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Dangos rheolaethau cyfryngau\'r system wrth wylio ar ddyfais arall';

  @override
  String get remoteActivityWatching => 'Yn gwylio ar Moonfin';

  @override
  String get remoteActivityListening => 'Yn gwrando ar Moonfin';

  @override
  String get clickpadSeeking => 'Caniatáu Symud â\'r Clickpad';

  @override
  String get clickpadSeekingDescription =>
      'Pryd y gall Chwith, De a llithriadau\'r pad cyffwrdd symud drwy\'r fideo. Fel arall, mae\'r cyntaf yn dangos y rheolaethau.';

  @override
  String get clickpadSeekingControlsVisible =>
      'Pan fydd y rheolaethau i\'w gweld';

  @override
  String get clickpadSeekingPausedOnly => 'Dim ond pan fydd ar saib';

  @override
  String get topNavbarStyle => 'Arddull y Bar Uchaf';

  @override
  String get topNavbarStyleClassic => 'Clasurol';

  @override
  String get topNavbarStyleTabline => 'Llinell Dabiau';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Y bar safonol';

  @override
  String get topNavbarStyleTablineHint =>
      'Tabiau testun gyda thanlinell, heb gefndir capsiwl';

  @override
  String get topNavbarStyleAtlasHint =>
      'Tabiau\'n agor panel gyda llwybrau byr a gwaith celf';

  @override
  String get sidebarStyle => 'Arddull y Bar Ochr';

  @override
  String get sidebarStyleClassic => 'Clasurol';

  @override
  String get sidebarStyleReel => 'Rîl';

  @override
  String get sidebarStyleMosaic => 'Mosaig';

  @override
  String get sidebarStyleClassicHint => 'Y bar ochr safonol';

  @override
  String get sidebarStyleReelHint => 'Olwyn sy\'n troi drwy\'r cyrchfannau';

  @override
  String get sidebarStyleMosaicHint =>
      'Panel o deils gyda gwaith celf llyfrgelloedd';

  @override
  String navContinueIn(String section) {
    return 'Parhau yn $section';
  }

  @override
  String navFeatured(String title) {
    return 'Dan sylw: $title';
  }

  @override
  String get navOpenMenu => 'Agor y ddewislen';

  @override
  String get navReelSwipeHint => 'Llithrwch i\'w droi, tapiwch y canol i fynd';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Oherwydd eich bod yn mwynhau $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Oherwydd eich bod wedi Gwylio';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Oherwydd eich bod wedi Gwylio $title';
  }

  @override
  String get siloSectionForYou => 'I Chi';

  @override
  String get siloSectionHiddenGems => 'Trysorau Cudd';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Uchel eu Graddfa yn Eich Llyfrgell';

  @override
  String get siloSectionNextInYourSeries => 'Nesaf yn Eich Cyfresi';

  @override
  String get siloSectionPickedFromYourHistory => 'Wedi\'i ddewis o\'ch hanes';

  @override
  String get siloSectionPopularOnServer => 'Poblogaidd ar y Gweinydd Hwn';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Mwynhawyd gan Broffiliau Tebyg i Chi';

  @override
  String get siloSectionRandomPicks => 'Dewisiadau ar Hap';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Llyfrau Sain a Ychwanegwyd yn Ddiweddar';

  @override
  String get siloSectionRecentlyAddedEbooks =>
      'E-lyfrau a Ychwanegwyd yn Ddiweddar';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Ychwanegwyd yn Ddiweddar yn $library';
  }

  @override
  String get siloSectionRecentlyAddedManga =>
      'Manga a Ychwanegwyd yn Ddiweddar';

  @override
  String get siloSectionRecentlyAddedMovies =>
      'Ffilmiau a Ychwanegwyd yn Ddiweddar';

  @override
  String get siloSectionRecentlyAddedTv =>
      'Rhaglenni Teledu a Ychwanegwyd yn Ddiweddar';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Llyfrau Sain a Ryddhawyd yn Ddiweddar';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'E-lyfrau a Ryddhawyd yn Ddiweddar';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Penodau a Ryddhawyd yn Ddiweddar yn $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Rhyddhawyd yn Ddiweddar yn $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga =>
      'Manga a Ryddhawyd yn Ddiweddar';

  @override
  String get siloSectionRecentlyReleasedMovies =>
      'Ffilmiau a Ryddhawyd yn Ddiweddar';

  @override
  String get siloSectionRecommendedForYou => 'Argymhellir i Chi';

  @override
  String get siloSectionReturningShows => 'Cyfresi sy\'n Dychwelyd';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Clasuron y Nadolig';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Comedïau\'r Nadolig';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Nadolig i\'r Teulu';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Ffefrynnau\'r Nadolig';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Nadolig Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Comedïau Rhamantus y Nadolig';

  @override
  String get siloSectionSeasonalEasterFaith => 'Straeon Pasg';

  @override
  String get siloSectionSeasonalEasterFamily => 'Ffilmiau Pasg';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Ffefrynnau\'r Teulu';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Noson Ffilm i\'r Teulu';

  @override
  String get siloSectionSeasonalHalloweenAnimated =>
      'Calan Gaeaf Animeiddiedig';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Calan Gaeaf i\'r Teulu';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Ffefrynnau Calan Gaeaf';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Arswyd Calan Gaeaf';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Teledu Calan Gaeaf';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Ffilmiau Blwyddyn Newydd';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Cartwnau Bore Sadwrn';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Ffefrynnau Bore Sadwrn';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Boreau Sadwrn y 90au';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Ffilmiau Gwyddelig';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Teledu Gwyddelig';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Ffilmiau Mawr yr Haf';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Ffilmiau Haf Clasurol';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Nostalgia\'r Haf';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Ffilmiau Gŵyl Ddiolchgarwch';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Ffefrynnau sy\'n Codi\'r Galon';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'Ffefrynnau San Ffolant';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Straeon Serch Clasurol';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Dramâu Rhamantus';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Comedïau Rhamantus San Ffolant';

  @override
  String get siloSectionSeasonalPicks => 'Dewisiadau Tymhorol';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Goreuon $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Dewisiadau Gorau Heddiw';

  @override
  String get siloSectionTopRated => 'Graddfa Uchaf';

  @override
  String get siloSectionTopRatedMovies => 'Ffilmiau â\'r Sgôr Uchaf';

  @override
  String get siloSectionTopRatedTv => 'Teledu â\'r Sgôr Uchaf';

  @override
  String get siloSectionTrendingOnServer => 'Yn Trendio ar y Gweinydd';

  @override
  String get siloSectionTrendingThisWeek => 'Yn Trendio yr Wythnos Hon';

  @override
  String get recordingsScopeMine => 'Fy rhai i';

  @override
  String get recordingsScopeEveryone => 'Pawb';

  @override
  String get myRecordings => 'Fy Recordiadau';

  @override
  String get myRecordingsEmpty =>
      'Bydd recordiadau rydych yn eu trefnu yn ymddangos yma.';

  @override
  String get addToMyRecordings => 'Ychwanegu at Fy Recordiadau';

  @override
  String get addedToMyRecordings => 'Ychwanegwyd at Fy Recordiadau';

  @override
  String get addSeriesToMyRecordings => 'Ychwanegu\'r Gyfres at Fy Recordiadau';

  @override
  String ownerRecordingOne(String name) {
    return 'Mae $name yn recordio hyn';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return 'Mae $first a $second yn recordio hyn';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mae $count defnyddiwr arall yn recordio hwn',
      many: 'Mae $count defnyddiwr arall yn recordio hwn',
      few: 'Mae $count defnyddiwr arall yn recordio hwn',
      two: 'Mae $count ddefnyddiwr arall yn recordio hwn',
      one: 'Mae $count defnyddiwr arall yn recordio hwn',
      zero: 'Mae $count o ddefnyddwyr eraill yn recordio hwn',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return 'Mae $name hefyd yn aros am hyn';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return 'Mae $first a $second hefyd yn aros am hyn';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mae $count defnyddiwr arall hefyd yn aros am hwn',
      many: 'Mae $count defnyddiwr arall hefyd yn aros am hwn',
      few: 'Mae $count defnyddiwr arall hefyd yn aros am hwn',
      two: 'Mae $count ddefnyddiwr arall hefyd yn aros am hwn',
      one: 'Mae $count defnyddiwr arall hefyd yn aros am hwn',
      zero: 'Mae $count o ddefnyddwyr eraill hefyd yn aros am hwn',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'Mae gan $name hyn yn Fy Recordiadau hefyd. Bydd canslo yn ei atal i bawb.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'Mae gan $first a $second hyn yn Fy Recordiadau hefyd. Bydd canslo yn ei atal i bawb.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Mae gan $count defnyddiwr arall hwn hefyd yn Fy Recordiadau. Bydd canslo\'n ei atal i bawb.',
      many:
          'Mae gan $count defnyddiwr arall hwn hefyd yn Fy Recordiadau. Bydd canslo\'n ei atal i bawb.',
      few:
          'Mae gan $count defnyddiwr arall hwn hefyd yn Fy Recordiadau. Bydd canslo\'n ei atal i bawb.',
      two:
          'Mae gan $count ddefnyddiwr arall hwn hefyd yn Fy Recordiadau. Bydd canslo\'n ei atal i bawb.',
      one:
          'Mae gan $count defnyddiwr arall hwn hefyd yn Fy Recordiadau. Bydd canslo\'n ei atal i bawb.',
      zero:
          'Mae gan $count o ddefnyddwyr eraill hwn hefyd yn Fy Recordiadau. Bydd canslo\'n ei atal i bawb.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return 'Mae gan $name hyn yn Fy Recordiadau hefyd. Bydd dileu yn cael gwared ar hyn i bawb.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return 'Mae gan $first a $second hyn yn Fy Recordiadau hefyd. Bydd dileu yn cael gwared ar hyn i bawb.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Mae gan $count defnyddiwr arall hwn hefyd yn Fy Recordiadau. Bydd dileu\'n ei dynnu i bawb.',
      many:
          'Mae gan $count defnyddiwr arall hwn hefyd yn Fy Recordiadau. Bydd dileu\'n ei dynnu i bawb.',
      few:
          'Mae gan $count defnyddiwr arall hwn hefyd yn Fy Recordiadau. Bydd dileu\'n ei dynnu i bawb.',
      two:
          'Mae gan $count ddefnyddiwr arall hwn hefyd yn Fy Recordiadau. Bydd dileu\'n ei dynnu i bawb.',
      one:
          'Mae gan $count defnyddiwr arall hwn hefyd yn Fy Recordiadau. Bydd dileu\'n ei dynnu i bawb.',
      zero:
          'Mae gan $count o ddefnyddwyr eraill hwn hefyd yn Fy Recordiadau. Bydd dileu\'n ei dynnu i bawb.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Cadw';

  @override
  String get sharedCancelForEveryone => 'Canslo i Bawb';

  @override
  String get sharedDeleteForEveryone => 'Dileu i Bawb';

  @override
  String get sharedSeriesChange =>
      'Mae defnyddwyr eraill hefyd yn recordio\'r gyfres hon. Mae newidiadau\'n berthnasol i bawb.';

  @override
  String get sharedKeepAsIs => 'Cadw fel y Mae';

  @override
  String get sharedChangeForEveryone => 'Newid i Bawb';

  @override
  String get showOriginalTitle => 'Dangos y Teitl Gwreiddiol';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Dangos y teitl gwreiddiol ar dudalennau manylion pan fydd yn wahanol i\'r teitl lleoledig';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Dangos y teitl gwreiddiol ar eitemau llyfrgell pan fydd yn wahanol i\'r teitl lleoledig';

  @override
  String get originalTitleModeOff => 'I ffwrdd';

  @override
  String get originalTitleModeReplace => 'Dangos y Teitl Gwreiddiol';

  @override
  String get originalTitleModeSubtitle => 'Dangos fel Is-deitl';

  @override
  String get originalTitleModeParentheses => 'Dangos mewn Cromfachau';

  @override
  String get readerLayoutSingle => 'Un dudalen';

  @override
  String get readerLayoutTwoPage => 'Dwy dudalen';

  @override
  String get readerLayoutVertical => 'Fertigol';

  @override
  String get readerRightToLeft => 'O\'r dde i\'r chwith (manga)';

  @override
  String get readerLeftToRight => 'Chwith i\'r dde';

  @override
  String get readerThumbnails => 'Mân-luniau';

  @override
  String get readerHighlight => 'Amlygu';

  @override
  String get readerHighlightSaved => 'Amlygiad wedi\'i gadw';

  @override
  String get readerTextSelected => 'Testun wedi\'i ddewis';

  @override
  String get readerSearchInDocument => 'Chwilio yn y ddogfen';

  @override
  String get readerContents => 'Cynnwys';

  @override
  String get readerHighlights => 'Amlygiadau';

  @override
  String get readerNoHighlights => 'Dim amlygiadau eto';

  @override
  String get readerSettings => 'Gosodiadau darllen';

  @override
  String get readerThemeOriginal => 'Gwreiddiol';

  @override
  String get readerThemePaper => 'Papur';

  @override
  String get readerThemeQuiet => 'Tawel';

  @override
  String get readerThemeCalm => 'Tawel';

  @override
  String get readerThemeNight => 'Nos';

  @override
  String get readerFontSystem => 'System';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Unioni';

  @override
  String get readerBold => 'Trwm';

  @override
  String get readerScroll => 'Sgrolio';

  @override
  String get readerInvertColors => 'Gwrthdroi lliwiau';

  @override
  String get readerMarkRead => 'Marcio fel wedi darllen';

  @override
  String get readerReload => 'Ail-lwytho';

  @override
  String get readerFontBook => 'Llyfr';

  @override
  String get readerLinkFailed => 'Nid oedd modd agor y ddolen hon';

  @override
  String get readerFitPage => 'Ffitio tudalen';

  @override
  String get readerFitWidth => 'Ffitio lled';

  @override
  String get readerFitHeight => 'Ffitio uchder';

  @override
  String get readerZoom => 'Chwyddo';

  @override
  String get readerReadNextIssue => 'Darllen y rhifyn nesaf';

  @override
  String get readerPdfWrongPassword =>
      'Nid yw\'r cyfrinair hwnnw\'n agor y PDF hwn';

  @override
  String get shufflePickBadge => 'HELPWCH FI I DDEWIS';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Cwestiwn $current o $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current o $total';
  }

  @override
  String get shufflePickYourAnswers => 'EICH ATEBION';

  @override
  String get shufflePickChange => 'Newid';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'CWESTIWN $number';
  }

  @override
  String get shufflePickTypeTitle => 'Ffilm neu gyfres?';

  @override
  String get shufflePickTypeSub => 'Dewiswch un, neu dim ots pa un.';

  @override
  String get shufflePickMovie => 'Ffilm';

  @override
  String get shufflePickShow => 'Cyfres';

  @override
  String get shufflePickEither => 'Y naill neu\'r llall';

  @override
  String get shufflePickAnythingGoes => 'Unrhyw beth yn iawn';

  @override
  String get shufflePickMovieOrShow => 'Ffilm neu gyfres';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ffilm',
      many: '$countString ffilm',
      few: '$countString ffilm',
      two: '$countString ffilm',
      one: '$countString ffilm',
      zero: '$countString o ffilmiau',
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
      other: '$countString cyfres',
      many: '$countString chyfres',
      few: '$countString cyfres',
      two: '$countString gyfres',
      one: '$countString gyfres',
      zero: '$countString o gyfresi',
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
      other: '$countString teitl',
      many: '$countString theitl',
      few: '$countString theitl',
      two: '$countString deitl',
      one: '$countString teitl',
      zero: '$countString o deitlau',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Pa lyfrgell?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Dim ond llyfrgelloedd sydd â ffilmiau sy\'n cael eu rhestru.';

  @override
  String get shufflePickLibrarySubShows =>
      'Dim ond llyfrgelloedd sydd â chyfresi sy\'n cael eu rhestru.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Dim ond llyfrgelloedd sydd â ffilmiau neu gyfresi sy\'n cael eu rhestru.';

  @override
  String get shufflePickAllLibraries => 'Pob llyfrgell';

  @override
  String get shufflePickGenreTitle => 'Unrhyw genre mewn golwg?';

  @override
  String get shufflePickGenreSub =>
      'Dewiswch un, neu gadewch y dewis yn agored.';

  @override
  String get shufflePickAnyGenre => 'Unrhyw genre';

  @override
  String get shufflePickTimeTitle => 'Faint o amser sydd gennych chi?';

  @override
  String get shufflePickTimeSub =>
      'Byddwn ni dim ond yn dewis ffilmiau sy\'n cyd-fynd.';

  @override
  String get shufflePickTimeShort => 'O dan 90 munud';

  @override
  String get shufflePickTimeShortHint => 'Rhywbeth sydyn';

  @override
  String get shufflePickTimeNormal => 'Tua 2 awr';

  @override
  String get shufflePickTimeNormalHint => 'Noson ffilm arferol';

  @override
  String get shufflePickTimeLong => 'Epig';

  @override
  String get shufflePickTimeLongHint => 'Croeso i rai hir';

  @override
  String get shufflePickDoesntMatter => 'Dim ots';

  @override
  String get shufflePickAnyLength => 'Unrhyw hyd';

  @override
  String get shufflePickSeenTitle => 'Wedi\'i gwylio o\'r blaen?';

  @override
  String get shufflePickSeenSub =>
      'Cadwch at rai newydd, neu ewch yn ôl at hen ffefryn.';

  @override
  String get shufflePickSomethingNew => 'Rhywbeth newydd';

  @override
  String get shufflePickSomethingNewHint => 'Heb ei gwylio';

  @override
  String get shufflePickRewatch => 'Ail-wylio';

  @override
  String get shufflePickRewatchHint => 'Hen ffefryn';

  @override
  String get shufflePickSeenOrNot => 'Wedi gwylio ai peidio';

  @override
  String get shufflePickProgressTitle => 'Rhywbeth newydd neu barhau i wylio?';

  @override
  String get shufflePickProgressSub =>
      'Dechreuwch gyfres newydd neu ailddechreuwch un.';

  @override
  String get shufflePickStartNew => 'Dechrau rhywbeth newydd';

  @override
  String get shufflePickStartNewHint => 'Cyfresi nad ydych chi wedi\'u dechrau';

  @override
  String get shufflePickKeepWatching => 'Parhau i wylio';

  @override
  String get shufflePickKeepWatchingHint =>
      'Parhau o\'r fan y gwnaethoch chi stopio';

  @override
  String get shufflePickNewOrStarted => 'Newydd neu wedi dechrau';

  @override
  String get shufflePickSurprise => 'Synnwch fi';

  @override
  String get shufflePickPicked => 'WEDI\'I DDEWIS I CHI';

  @override
  String get shufflePickClosest => 'Y DEWIS AGOSAF';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nid oedd dim byd yn cyfateb i bob ateb, felly mae\'r dewis hwn yn anwybyddu eich atebion $answers.',
      many:
          'Nid oedd dim byd yn cyfateb i bob ateb, felly mae\'r dewis hwn yn anwybyddu eich atebion $answers.',
      few:
          'Nid oedd dim byd yn cyfateb i bob ateb, felly mae\'r dewis hwn yn anwybyddu eich atebion $answers.',
      two:
          'Nid oedd dim byd yn cyfateb i bob ateb, felly mae\'r dewis hwn yn anwybyddu eich atebion $answers.',
      one:
          'Nid oedd dim byd yn cyfateb i bob ateb, felly mae\'r dewis hwn yn anwybyddu eich ateb $answers.',
      zero:
          'Nid oedd dim byd yn cyfateb i bob ateb, felly mae\'r dewis hwn yn anwybyddu eich atebion $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'wedi gwylio';

  @override
  String get shufflePickRelaxProgress => 'newydd neu wedi dechrau';

  @override
  String get shufflePickRelaxTime => 'amser';

  @override
  String get shufflePickRelaxGenre => 'genre';

  @override
  String get shufflePickRelaxLibrary => 'llyfrgell';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first a $second';
  }

  @override
  String get shufflePickMoreInfo => 'Mwy o wybodaeth';

  @override
  String get shufflePickNotThisOne => 'Nid yr un yma';

  @override
  String get shufflePickShuffleAgain => 'Cymysgu eto';

  @override
  String get shufflePickStartOver => 'Dechrau o\'r newydd';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Dewis $current o $totalString cydweddiad',
      many: 'Dewis $current o $totalString chydweddiad',
      few: 'Dewis $current o $totalString chydweddiad',
      two: 'Dewis $current o $totalString gydweddiad',
      one: 'Dewis $current o $totalString cydweddiad',
      zero: 'Dewis $current o $totalString o gydweddiadau',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'HEFYD YN CYD-FYND';

  @override
  String get shufflePickInProgress => 'Wedi Dechrau';

  @override
  String get shufflePickNothing => 'Dim byd i ddewis ohono';

  @override
  String get shufflePickLoadFailed => 'Nid oedd modd llwytho o\'r gweinydd.';

  @override
  String get subtitleSyncTitle => 'Cysoni â\'r sain';

  @override
  String get subtitleSyncAction => 'Cysoni';

  @override
  String get subtitleSyncReset => 'Ailosod amseriad';

  @override
  String get subtitleSyncOriginalTiming => 'Amseriad gwreiddiol';

  @override
  String get subtitleSyncHint =>
      'Mae\'r gweinydd yn gwrando ar y sain ac yn symud yr isdeitlau i gyd-fynd. Ar fideo hir gall hyn gymryd ychydig funudau.';

  @override
  String get subtitleSyncQueued => 'Yn aros am y gweinydd';

  @override
  String get subtitleSyncAnalyzing => 'Yn gwrando ar y sain';

  @override
  String get subtitleSyncMatching => 'Yn paru\'r isdeitlau';

  @override
  String get subtitleSyncAlreadySynced =>
      'Mae\'r isdeitlau eisoes yn cyd-fynd â\'r sain.';

  @override
  String get subtitleSyncNoMatch =>
      'Nid yw\'r isdeitlau hyn yn cyd-fynd â\'r sain. Mae\'n debyg eu bod ar gyfer rhyddhad arall.';

  @override
  String get subtitleSyncNoAudio =>
      'Ni all y gweinydd ddarllen sain y fideo hwn.';

  @override
  String get subtitleSyncUnavailable =>
      'Ni all y gweinydd gysoni isdeitlau ar hyn o bryd. Ceisiwch eto yn nes ymlaen.';

  @override
  String get subtitleSyncChanged =>
      'Newidiodd yr isdeitlau tra roeddent yn cael eu cysoni. Ceisiwch eto.';

  @override
  String get subtitleSyncFailed => 'Nid oedd modd cysoni\'r isdeitlau.';

  @override
  String get subtitleSyncResetDone => 'Adferwyd yr amseriad gwreiddiol.';

  @override
  String get subtitleSyncError =>
      'Methwyd â chyrraedd cysoniad isdeitlau\'r gweinydd.';

  @override
  String get subtitleSyncForbidden => 'Ni all y cyfrif hwn gysoni isdeitlau.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Wedi cysoni ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Mae\'r gweinydd yn dal i gysoni. Bydd yr amseriad newydd yn ymddangos y tro nesaf y bydd yr isdeitlau\'n llwytho.';

  @override
  String get favoriteMoviesRow => 'Hoff Ffilmiau';

  @override
  String get favoriteSeriesRow => 'Hoff Gyfresi';

  @override
  String get favoriteEpisodesRow => 'Hoff Benodau';

  @override
  String get favoritePeopleRow => 'Hoff Bobl';

  @override
  String get favoriteArtistsRow => 'Hoff Artistiaid';

  @override
  String get favoriteMusicVideosRow => 'Hoff Fideos Cerddoriaeth';

  @override
  String get favoriteAlbumsRow => 'Hoff Albymau';

  @override
  String get favoriteSongsRow => 'Hoff Ganeuon';

  @override
  String get imdbListsTitle => 'Rhestrau IMDb';

  @override
  String get imdbListsSubtitle => 'Trefnu rhesi siartiau IMDb.';

  @override
  String get tmdbListsTitle => 'Rhestri TMDB';

  @override
  String get tmdbListsSubtitle => 'Trefnu rhesi siartiau TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Rhaid ffurfweddu allwedd API TMDB yng ngosodiadau Moonbase i ddefnyddio\'r nodwedd hon.';

  @override
  String get seerrRowsTitle => 'Rhesi Seerr';

  @override
  String get seerrRowsSubtitle => 'Ffurfweddu Rhesi Darganfod Seerr.';

  @override
  String get customRowsTitle => 'Rhesi Personol';

  @override
  String get customRowsSubtitle =>
      'UWCH: Ffurfweddu rhesi hafan wedi\'u haddasu o amrywiaeth o ffynonellau.';

  @override
  String get mediaTypeBadgesTitle => 'Bathodynnau math o gyfrwng';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Dangos labeli FFILM / CYFRES ar gardiau rhesi allanol yr hafan';

  @override
  String get refreshCustomRowsTitle => 'Adnewyddu Rhesi Cyfaddas';

  @override
  String get refreshCustomRowsSubtitle =>
      'Gorfodi diweddariad llawn o storfeydd dros dro\'r rhesi cyfaddas.';

  @override
  String get refreshCustomRowsProgressTitle => 'Yn Adnewyddu Rhesi Cyfaddas';

  @override
  String get refreshCustomRowsProgressBody =>
      'Yn adnewyddu eich rhesi cyfaddas ac yn diweddaru eu storfeydd dros dro…';

  @override
  String get refreshCustomRowsDone => 'Adnewyddwyd eich rhesi cyfaddas.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Methwyd ag adnewyddu\'r rhesi cyfaddas: $detail';
  }

  @override
  String get rewatchRowTitle => 'Ail-wylio';

  @override
  String get displayRewatchRow => 'Dangos Rhes Ailwylio';

  @override
  String get displayRewatchRowSubtitle =>
      'Dangos y rhes Ailwylio yn Adrannau\'r Hafan.';

  @override
  String get rewatchSortDescription =>
      'Dewiswch ddull trefnu ar gyfer eitemau wedi\'u cwblhau';

  @override
  String get rewatchSortRecentlyWatched => 'Gwyliwyd yn Ddiweddar';

  @override
  String get rewatchSortRandom => 'Ar Hap';

  @override
  String get rewatchIncludeMovies => 'Cynnwys Ffilmiau';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Dangos ffilmiau wedi\'u gwylio yn y rhes ailwylio';

  @override
  String get rewatchIncludeShows => 'Cynnwys Cyfresi';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Dangos cyfresi teledu wedi\'u gwylio yn y rhes ailwylio';

  @override
  String get rewatchIncludeCollections => 'Cynnwys Casgliadau';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Dangos casgliadau wedi\'u gwylio yn y rhes ailwylio';

  @override
  String get homeRowKindCollections => 'Rhes gasgliadau';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Rhes gasgliadau o $server';
  }

  @override
  String get homeRowKindGenres => 'Rhes genres';

  @override
  String get homeRowKindPlaylists => 'Rhes o restrau chwarae';

  @override
  String get homeRowKindAudio => 'Rhes sain';

  @override
  String get stillWatchingPromptDescription =>
      'Gofyn a ydych am barhau i wylio ar ôl X pennod yn olynol.';

  @override
  String get audioRedetectTitle => 'Ailganfod a chymhwyso\'r argymhellion';

  @override
  String get audioRedetectSubtitle =>
      'Canfod sain eto ac ailosod i\'r gosodiadau a argymhellir.';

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
