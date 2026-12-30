// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Albanian (`sq`).
class AppLocalizationsSq extends AppLocalizations {
  AppLocalizationsSq([String locale = 'sq']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Mbushës';

  @override
  String get animeMarkerMixed => 'I përzier';

  @override
  String get animeMarkerAnimeCanon => 'Kanon anime';

  @override
  String get animeMarkerMangaCanon => 'Kanon manga';

  @override
  String get animeMarkerSubbed => 'Me titra';

  @override
  String get animeMarkerDubbed => 'Me dublim';

  @override
  String get animeMarkerSubbedAndDubbed => 'Me titra/dublim';

  @override
  String get animeMarkerSubbedShort => 'Titra';

  @override
  String get animeMarkerDubbedShort => 'Dublim';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Titra/Dublim';

  @override
  String get animeMarkerPending => 'Në pritje';

  @override
  String get animeMarkerRecap => 'Përmbledhje';

  @override
  String get interfaceLanguage => 'Gjuha e ndërfaqes';

  @override
  String get systemLanguageDefault => 'Parazgjedhja e sistemit';

  @override
  String get signIn => 'Hyni';

  @override
  String get signingIn => 'Po kryhet hyrja...';

  @override
  String get empty => 'Bosh';

  @override
  String connectingToServer(String serverName) {
    return 'Po lidhet me $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Fjalëkalimi';

  @override
  String get username => 'Emri i përdoruesit';

  @override
  String get email => 'Email';

  @override
  String get quickConnectInstruction =>
      'Fusni këtë kod në pultin e uebit të serverit tuaj:';

  @override
  String get quickConnectScanHint =>
      'Ose skanojeni këtë me një telefon që ka hyrë në serverin tuaj';

  @override
  String get quickConnectTapOrScanHint =>
      'Prekni për ta miratuar në shfletues ose skanojeni këtë me një pajisje tjetër';

  @override
  String get timesUpTitle => 'Koha mbaroi';

  @override
  String get timesUpMessage => 'Kjo llogari nuk është e disponueshme tani.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Llogaria e $name nuk është e disponueshme tani.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Rikthehet pas $minutes minutash',
      one: 'Rikthehet pas 1 minute',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Mund ta përdorni sërish sot në orën $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Mund ta përdorni sërish nesër në orën $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Mund ta përdorni sërish $day, në orën $time.';
  }

  @override
  String get waitingForAuthorization => 'Në pritje të autorizimit...';

  @override
  String get back => 'Prapa';

  @override
  String get serverUnavailable => 'Serveri është i padisponueshëm';

  @override
  String get loginFailed => 'Identifikimi dështoi';

  @override
  String get loginForbidden =>
      'Kjo llogari nuk mund të hyjë tani. Mund të jetë jashtë orarit të lejuar, e bllokuar ose e çaktivizuar. Provoni përsëri më vonë ose pyesni një administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect nuk ofrohet: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect nuk ofrohet ($status): $detail';
  }

  @override
  String get whosWatching => 'Kush po shikon?';

  @override
  String get signedInOnThisDevice => 'Ka hyrë në këtë pajisje';

  @override
  String get pinRequired => 'Kërkohet PIN';

  @override
  String get passwordRequired => 'Kërkohet fjalëkalim';

  @override
  String continueAsUser(String name) {
    return 'Vazhdoni si $name';
  }

  @override
  String switchToUser(String name) {
    return 'Kaloni te $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Keni hyrë si $user në $server';
  }

  @override
  String get accountActive => 'Aktiv';

  @override
  String get profilePictureChange => 'Ndrysho foton';

  @override
  String get profilePictureRemove => 'Hiq foton';

  @override
  String get profilePictureEditHint => 'Ndrysho foton e profilit';

  @override
  String profilePictureUnsupported(String server) {
    return 'Ky imazh nuk mund të përdoret si foto profili në $server';
  }

  @override
  String get profilePictureFailed =>
      'Fotoja e profilit nuk mund të përditësohej';

  @override
  String get avatarPickerTitle => 'Zgjidhni një avatar';

  @override
  String get avatarPickerSubtitle =>
      'Kjo do të jetë fotoja juaj e profilit në këtë server.';

  @override
  String get avatarPickerPeople => 'Personat';

  @override
  String get avatarPickerAnimals => 'Kafshët';

  @override
  String get avatarPickerUse => 'Përdorni këtë avatar';

  @override
  String get avatarPickerUpdated => 'Fotoja e profilit u përditësua';

  @override
  String get avatarPickerUploadPhoto => 'Ngarkoni një foto';

  @override
  String get avatarPickerNow => 'Tani';

  @override
  String get avatarPickerNew => 'E re';

  @override
  String get avatarPickerYourPicture => 'Fotoja juaj aktuale';

  @override
  String get avatarPickerKeepCurrent => 'Mbani foton tuaj aktuale';

  @override
  String get addUser => 'Shto përdorues';

  @override
  String get selectServer => 'Zgjidhni Server';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin versioni $version';
  }

  @override
  String get savedServers => 'Serverët e ruajtur';

  @override
  String get discoveredServers => 'Serverët e zbuluar';

  @override
  String get noneFound => 'Nuk u gjet asnjë';

  @override
  String get unableToConnectToServer => 'Nuk mund të lidhet me serverin';

  @override
  String get addServer => 'Shto Server';

  @override
  String get embyConnect => 'Emby Lidhu';

  @override
  String get removeServer => 'Hiq serverin';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Të hiqet \"$serverName\" nga serverët tuaj?';
  }

  @override
  String get cancel => 'Anulo';

  @override
  String get remove => 'Hiq';

  @override
  String get connectToServer => 'Lidhu me serverin';

  @override
  String get serverAddress => 'Adresa e serverit';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Lidheni';

  @override
  String get secureStorageUnavailable =>
      'Hapësira ruajtëse e sigurt e padisponueshme';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin nuk mund të hynte në çelësin e sistemit tuaj. Identifikimi mund të vazhdojë, por ruajtja e sigurt e shenjave mund të mos jetë e disponueshme derisa tastiera të shkyçet.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Tema e aplikacionit';

  @override
  String get detailScreenStyle => 'Stili i ekranit të detajeve';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasik është paraqitja origjinale e centruar e Moonfin. Moderne është një paraqitje kinematike përshtatëse.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Përdoret për muzikën, librat dhe listat e luajtjes kur paraqitja e $themeName është aktive';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasik';

  @override
  String get detailScreenStyleModern => 'Moderne';

  @override
  String get detailScreenStyleSpotlight => 'Në fokus';

  @override
  String get spotlightMoreActions => 'Më shumë veprime';

  @override
  String get spotlightCastCrewStudios => 'Aktorët, ekipi dhe studiot';

  @override
  String get spotlightChaptersExtras => 'Kapitujt dhe shtesat';

  @override
  String get spotlightFileDetails => 'Detajet e skedarit';

  @override
  String get spotlightSimilarRecommendations => 'Të ngjashme dhe rekomandime';

  @override
  String get spotlightSeasonsEpisodes => 'Sezonet dhe episodet';

  @override
  String get spotlightMoreEpisodes => 'Më shumë episode';

  @override
  String get spotlightFilmography => 'Filmografia';

  @override
  String get spotlightCollectionsCard => 'Koleksionet';

  @override
  String get spotlightPlaylistOrder => 'Renditja e listës së luajtjes';

  @override
  String get spotlightMoviesAndShows => 'Filma dhe seriale';

  @override
  String get spotlightSimilarSeerr => 'Të ngjashme (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Rekomandimet (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persona',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fakte',
      one: '1 fakt',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etiketa',
      one: '1 etiketë',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count studio',
      one: '1 studio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapituj',
      one: '1 kapitull',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shtesa',
      one: '1 shtesë',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezone',
      one: '1 sezon',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episode',
      one: '1 episod',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filma',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seriale',
      one: '1 serial',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pista',
      one: '1 pistë',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artikuj',
      one: '1 artikull',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albume',
      one: '1 album',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count koleksione',
      one: '1 koleksion',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tituj',
      one: '1 titull',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalist';

  @override
  String get detailScreenStyleStage => 'Skena';

  @override
  String get detailScreenStylePremiere => 'Premiera';

  @override
  String get detailScreenStyleQuickLook => 'Pamje e shpejtë';

  @override
  String get detailScreenStyleFrost => 'Bryma';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Hap faqen e plotë';

  @override
  String get quickLookBackToClose => 'Prapa për ta mbyllur';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played nga $total';
  }

  @override
  String get expandedTabs => 'Skedat e zgjeruara';

  @override
  String get expandedTabsSubtitle =>
      'Shfaq automatikisht përmbajtjen e skedës gjatë shfletimit të skedave. Çaktivizoje për të hapur dhe mbyllur secilën skedë manualisht.';

  @override
  String get showTechnicalDetails => 'Të shfaqen detajet teknike?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Shfaq kodekun, rezolucionin dhe informacionin e transmetimit në përmbledhjen e banerit';

  @override
  String get detailShowFullDate => 'Shfaq datën e plotë';

  @override
  String get detailShowFullDateSubtitle =>
      'Shfaq datën e plotë të publikimit ose transmetimit në faqet e detajeve, jo vetëm vitin';

  @override
  String get recommendationSystem => 'Sistemi i rekomandimeve';

  @override
  String get recommendationSystemSubtitle =>
      'Përdor algoritmin e bibliotekës lokale Moonfin Recommends ose Metrikat e Ngjashmërisë online të TMDb. Shënim: rekomandimet online kërkojnë integrimin me Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Rekomandimet e serverit';

  @override
  String get recommendationSystemTmdb => 'Ngjashmëria TMDb';

  @override
  String get recommendationSystemHybrid => 'Hibrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Të zbatohet kufiri i klasifikimit prindëror?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Kufizo sugjerimet e Moonfin Recommends sipas klasifikimit prindëror të medias së synuar';

  @override
  String get interfaceStyle => 'Stili i ndërfaqes';

  @override
  String get interfaceStyleSubtitle =>
      'Automatik përshtatet me pajisjen tuaj. Zgjidh Apple ose Material për të imponuar një pamje.';

  @override
  String get appIcon => 'Ikona e aplikacionit';

  @override
  String get appIconClassic => 'Klasik';

  @override
  String get appIconDeepSea => 'Deti i thellë';

  @override
  String get appIconPearl => 'Perla';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'Muzgu';

  @override
  String get appIconEmber => 'Prushi';

  @override
  String get appIconLagoon => 'Laguna';

  @override
  String get appIconGilded => 'E praruar';

  @override
  String get appIconNeon => 'Neoni';

  @override
  String get appIconGraphite => 'Grafiti';

  @override
  String get appIconBlossom => 'Lulëzimi';

  @override
  String get appIconStarlight => 'Drita e yjeve';

  @override
  String get appIconAndroidCloses =>
      'Moonfin do të mbyllet për të ndryshuar ikonën. Hapeni përsëri nga ikona e re.';

  @override
  String get interfaceStyleAutomatic => 'Automatik';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Paraqitja e ndërfaqes';

  @override
  String get interfaceLayoutSubtitle =>
      'Zëvendësoni paraqitjen e zbuluar kur kjo pajisje identifikohet gabim. Rinisni Moonfin që ndryshimet të hyjnë në fuqi.';

  @override
  String get interfaceLayoutAutomatic => 'Automatik';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Desktop';

  @override
  String get interfaceLayoutPhone => 'Telefon';

  @override
  String get glassQuality => 'Cilësia e xhamit';

  @override
  String get oledMode => 'Modaliteti OLED';

  @override
  String get oledModeSubtitle =>
      'Thellon të zezat dhe pasuron imazhet. Ideal për ekranet OLED.';

  @override
  String get oledModeSubtle => 'I lehtë';

  @override
  String get oledModeVivid => 'I gjallë';

  @override
  String get glassQualitySubtitle =>
      'Auto zgjedh efektin më të mirë të xhamit për këtë pajisje. I plotë imponon turbullim real; I reduktuar përdor një xham të lehtë që kursen energjinë e GPU-së.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'I plotë';

  @override
  String get glassQualityReduced => 'I reduktuar';

  @override
  String get performanceMode => 'Performanca';

  @override
  String get performanceModeSubtitle =>
      'Auto vlerëson këtë pajisje dhe kursen burimet në ato me pak memorie, duke mbajtur më pak imazhe në memorie dhe duke i lënë trajlerët si imazhe statike. Hyn plotësisht në fuqi në nisjen e ardhshme.';

  @override
  String get performanceModeAuto => 'Auto';

  @override
  String get performanceModeStandard => 'Standard';

  @override
  String get performanceModeReduced => 'I reduktuar';

  @override
  String get rendererMode => 'Renderuesi';

  @override
  String get rendererModeSubtitle =>
      'Auto përdor Impeller në pajisjet ku grafika e ekzekuton rrjedhshëm dhe Skia kudo tjetër. Zgjidhni Skia nëse animacionet ose videoja nuk shfaqen siç duhet. Hyn në fuqi në nisjen e ardhshme.';

  @override
  String get rendererModeAuto => 'Auto';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Çaktivizuar sepse Performanca është vendosur në E reduktuar për këtë pajisje';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Kalo midis Moonfin dhe Neon Pulse pa e rifilluar aplikacionin';

  @override
  String get customThemeTitle => 'Temë e personalizuar';

  @override
  String get customThemeSubtitle =>
      'Temat e personalizuara ndryshojnë elementet vizuale në të gjithë Moonfin. Zgjidh një nga këto opsione që t\'i përshtatet stilit tuaj.';

  @override
  String get keyboardStyle => 'Stili i tastierës';

  @override
  String get keyboardStyleDescription =>
      'E sistemit përdor tastierën e televizorit tuaj. Klasike është tastiera origjinale e Moonfin. Xham është një panel i mjegulluar me taste më të mëdha. E fiksuar mbush pjesën e poshtme të ekranit dhe shfaq atë që shkruani mbi taste.';

  @override
  String get keyboardStyleNative => 'E sistemit';

  @override
  String get keyboardStyleClassic => 'Klasik';

  @override
  String get keyboardStyleGlass => 'Xham';

  @override
  String get keyboardStyleDocked => 'E fiksuar';

  @override
  String get keyboardSpace => 'hapësirë';

  @override
  String get keyboardHoldForAccents => 'mbani shtypur për theksa';

  @override
  String get keyboardClose => 'mbyll';

  @override
  String get controller => 'Kontrolluesi';

  @override
  String get gamepadNavigation => 'Navigimi me kontrollues';

  @override
  String get gamepadNavigationDescription =>
      'Lejon që një kontrollues lojërash i lidhur të lëvizë fokusin dhe të zgjedhë artikujt';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Pamja aktuale Moonfin që të gjithë e keni dashuruar';

  @override
  String get themeNeonPulse => 'Pulsi neoni';

  @override
  String get themeNeonPulseSubtitle =>
      'Stilim Synthwave me shkëlqim magenta, tekst cian dhe kontrast më të fortë kromi';

  @override
  String get themeGlass => 'Xham';

  @override
  String get themeGlassSubtitle =>
      'Stilim me xham të lëngshëm, sfond me gradient lëvizës, sipërfaqe të ngrira dhe theks blu Apple';

  @override
  String get theme8BitHero => 'Heroi 8-bit';

  @override
  String get theme8BitHeroSubtitle =>
      'Stilim retro me pixel-art, paletë të trashë, korniza blloqesh, hije të forta dhe font pikselësh';

  @override
  String get embyConnectSignInSubtitle => 'Hyni me llogarinë tuaj Emby Connect';

  @override
  String get emailOrUsername => 'Email ose Emri i Përdoruesit';

  @override
  String get selectAServer => 'Zgjidhni një Server';

  @override
  String get tryAgain => 'Provo sërish';

  @override
  String get noLinkedServers =>
      'Asnjë server i lidhur me këtë llogari Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'Kredencialet e pavlefshme Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Emri i përdoruesit ose fjalëkalimi i Emby Connect është i pavlefshëm';

  @override
  String get embyConnectExchangeNotSupported =>
      'Serveri nuk e mbështet shkëmbimin Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Gabim rrjeti gjatë kontaktit me Emby Connect ose serverin e zgjedhur';

  @override
  String get signInWithPlex => 'Hyni me Plex';

  @override
  String get plexLinkInstructions =>
      'Shkoni te plex.tv/link në çdo pajisje dhe shkruani këtë kod';

  @override
  String get plexOpenLink => 'Hap plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Po pritet që ta miratoni kodin...';

  @override
  String get plexSignInWithPassword => 'Hyni me fjalëkalim';

  @override
  String get plexVerificationCode => 'Kodi i verifikimit';

  @override
  String get plexNoServers => 'Nuk u gjetën serverë Plex në këtë llogari';

  @override
  String get loadingLinkedServers => 'Po ngarkon serverët e lidhur...';

  @override
  String get connectingToServerEllipsis => 'Po lidhet me serverin...';

  @override
  String get noReachableAddress => 'Nuk është dhënë asnjë adresë e arritshme';

  @override
  String get invalidServerExchangeResponse =>
      'Përgjigje e pavlefshme nga pika përfundimtare e shkëmbimit të serverit';

  @override
  String unableToConnectTo(String target) {
    return 'Nuk mund të lidhet me $target';
  }

  @override
  String get exitApp => 'Dilni nga Moonfin?';

  @override
  String get exitAppConfirmation => 'Je i sigurt që dëshiron të dalësh?';

  @override
  String get exit => 'Dilni';

  @override
  String get gameMenu => 'Menyja';

  @override
  String get gamePaused => 'Në pauzë';

  @override
  String get gameSaveState => 'Ruaj gjendjen';

  @override
  String get games => 'Lojëra';

  @override
  String get gameLoadState => 'Ngarko gjendjen';

  @override
  String get gameFastForward => 'Përshpejto';

  @override
  String get gameOrientation => 'Orientimi i lojës';

  @override
  String get gameOrientationSubtitle => 'Orientimi i ekranit gjatë lojërave';

  @override
  String get landscape => 'Horizontal';

  @override
  String get portrait => 'Vertikal';

  @override
  String get gameEmulatorSettings => 'Cilësimet e emulatorit';

  @override
  String get gameNoCoreOptions =>
      'Kjo bërthamë nuk ka opsione të rregullueshme.';

  @override
  String get gameHoldToOpenMenu => 'Mbaj shtypur për të hapur menynë';

  @override
  String get gameKeepPlaying => 'Vazhdo lojën';

  @override
  String get gameSaveAndExit => 'Ruaj dhe dil';

  @override
  String get gameExitGame => 'Dil nga loja';

  @override
  String get gameSavingBeforeExit => 'Po ruhet…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Gjendja nuk u ruajt dot. Loja po vazhdon.';

  @override
  String get gamePlaybackUnsupported =>
      'Luajtja e lojërave nuk mbështetet ende në këtë pajisje.';

  @override
  String get noHomeRowsLoaded =>
      'Asnjë rresht i shtëpisë nuk mund të ngarkohej';

  @override
  String get noHomeRowsHint =>
      'Provoni të rifreskoni ose zvogëloni seksionet aktive të shtëpisë.';

  @override
  String get retryHomeRows => 'Provo sërish rreshtat e bazës';

  @override
  String get guide => 'Udhëzues';

  @override
  String get recordings => 'Regjistrimet';

  @override
  String get schedule => 'Orari';

  @override
  String get series => 'Serialet';

  @override
  String get noItemsFound => 'Nuk u gjet asnjë artikull';

  @override
  String get home => 'Kreu';

  @override
  String get browseAll => 'Shfleto të gjitha';

  @override
  String get genres => 'Zhanret';

  @override
  String get collectionPlaceholder =>
      'Artikujt e koleksionit do të shfaqen këtu';

  @override
  String get browseByLetter => 'Shfletoni sipas Letër';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Shfletimi alfabetik do të shfaqet këtu';

  @override
  String get suggestions => 'Sugjerime';

  @override
  String get suggestionsPlaceholder =>
      'Artikujt e sugjeruar do të shfaqen këtu';

  @override
  String get failedToLoadLibraries => 'Ngarkimi i bibliotekave dështoi';

  @override
  String get noLibrariesFound => 'Nuk u gjetën biblioteka';

  @override
  String get library => 'Biblioteka';

  @override
  String get displaySettings => 'Cilësimet e ekranit';

  @override
  String get allGenres => 'Të gjitha zhanret';

  @override
  String get noGenresFound => 'Nuk u gjetën zhanre';

  @override
  String failedToLoadFolderError(String error) {
    return 'Ngarkimi i dosjes dështoi: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Kjo dosje është bosh';

  @override
  String itemCountLabel(int count) {
    return '$count artikuj';
  }

  @override
  String get failedToLoadFavorites => 'Ngarkimi i të preferuarave dështoi';

  @override
  String get retry => 'Provo sërish';

  @override
  String get noFavoritesYet => 'Ende nuk ka të preferuar';

  @override
  String get favorites => 'Të preferuarat';

  @override
  String totalCountItems(int count) {
    return '$count Artikuj';
  }

  @override
  String get continuing => 'Duke vazhduar';

  @override
  String get ended => 'Përfundoi';

  @override
  String get seriesStatusUnreleased => 'I patransmetuar';

  @override
  String get sortAndFilter => 'Rendit & Filtro';

  @override
  String get type => 'Lloji';

  @override
  String get sortBy => 'Rendit sipas';

  @override
  String get display => 'Ekrani';

  @override
  String get imageType => 'Lloji i imazhit';

  @override
  String get posterSize => 'Madhësia e posterit';

  @override
  String get small => 'I vogël';

  @override
  String get medium => 'E mesme';

  @override
  String get large => 'I madh';

  @override
  String get extraLarge => 'Shumë i madh';

  @override
  String get uiScaleGrandparents => 'Gjyshërit';

  @override
  String get uiScaleGreatGrandparents => 'Stërgjyshërit';

  @override
  String get scrollDirection => 'Drejtimi i lëvizjes';

  @override
  String get scrollDirectionVertical => 'Vertikal';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Zhanret';
  }

  @override
  String get views => 'Pamje';

  @override
  String get albums => 'Albumet';

  @override
  String get albumArtists => 'Artistët e albumeve';

  @override
  String get artists => 'Artistët';

  @override
  String get bookmarks => 'Faqerojtësit';

  @override
  String get noSavedBookmarks =>
      'Nuk ka ende faqeshënues të ruajtur për këtë titull.';

  @override
  String get openBook => 'Libri i hapur';

  @override
  String get chapter => 'Kapitulli';

  @override
  String get page => 'Faqe';

  @override
  String get bookmark => 'Shënoni faqeshënues';

  @override
  String get justNow => 'Vetëm tani';

  @override
  String minutesAgo(int count) {
    return '$count min më parë';
  }

  @override
  String hoursAgo(int count) {
    return '$count orë më parë';
  }

  @override
  String daysAgo(int count) {
    return '$count ditë më parë';
  }

  @override
  String get discoverySubjects => 'Temat e zbulimit';

  @override
  String get apply => 'Zbato';

  @override
  String get openLink => 'Hap lidhjen';

  @override
  String get scanWithYourPhone => 'Skanoni me telefonin tuaj';

  @override
  String get audiobookGenres => 'Zhanret e librave audio';

  @override
  String get scrollLeft => 'Lëviz majtas';

  @override
  String get scrollRight => 'Lëviz djathtas';

  @override
  String get scrollToTop => 'Shko në krye';

  @override
  String get couldNotLoadGenre =>
      'Ky zhanër nuk mund të ngarkohej për momentin.';

  @override
  String get continueReading => 'Vazhdo Leximi';

  @override
  String get savedHighlights => 'Pikat kryesore të ruajtura';

  @override
  String get continueListening => 'Vazhdoni të dëgjoni';

  @override
  String get listen => 'Dëgjo';

  @override
  String get resume => 'Vazhdo';

  @override
  String get failedToLoadLibrary => 'Ngarkimi i bibliotekës dështoi';

  @override
  String get popularNow => 'Popullore Tani';

  @override
  String get savedForLater => 'Ruajtur për më vonë';

  @override
  String get topListens => 'Top Dëgjimet';

  @override
  String get unreadDiscoveries => 'Zbulime të palexuara';

  @override
  String get pickUpAgain => 'Merr Përsëri';

  @override
  String get bookHighlightsDescription =>
      'Librat tuaj me pikat kryesore, të preferuarat ose përparimin e leximit.';

  @override
  String get handPickedFromLibrary => 'Zgjedhur me dorë nga biblioteka juaj.';

  @override
  String get handPickedFromListeningQueue =>
      'E zgjedhur me dorë nga radha juaj e dëgjimit.';

  @override
  String get booksWithHighlights =>
      'Libra me pikat kryesore, të preferuarat ose përparimin e leximit.';

  @override
  String get jumpBackNarration =>
      'Kthehuni përsëri në tregim pa kërkuar vendin tuaj.';

  @override
  String get unreadBooksReady =>
      'Libra të palexuar gati për orën tjetër të qetë.';

  @override
  String get quickAccessFavorites =>
      'Qasje e shpejtë te librat ku riktheheni vazhdimisht.';

  @override
  String get searchAudiobooks => 'Kërkoni libra audio';

  @override
  String get searchYourLibrary => 'Kërkoni bibliotekën tuaj';

  @override
  String get pickUpStory => 'Filloni historinë aty ku e keni lënë';

  @override
  String get savedPlacesChapters =>
      'Vendet tuaja të ruajtura dhe kapitujt e papërfunduar';

  @override
  String authorsCount(int count) {
    return '$count autorë';
  }

  @override
  String genresCount(int count) {
    return '$count zhanre';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% e përfunduar';
  }

  @override
  String get readyWhenYouAre => 'Gati kur të jeni';

  @override
  String get details => 'Detajet';

  @override
  String get listeningRoom => 'Dhoma e Dëgjimit';

  @override
  String get bookmarksAndProgress => 'Faqeshënuesit dhe përparimi';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count tituj të renditur për shfletim me leximin në plan të parë.';
  }

  @override
  String get titles => 'Titujt';

  @override
  String get allTitles => 'Të gjithë titujt';

  @override
  String get authors => 'Autorët';

  @override
  String get browseByAuthor => 'Shfletoni sipas autorit';

  @override
  String get browseByGenre => 'Shfletoni sipas zhanrit';

  @override
  String get discover => 'Zbuloni';

  @override
  String get noBookmarkedItems => 'Nuk ka ende artikuj të shënuar';

  @override
  String get nothingMatchesSection =>
      'Asgjë nuk përputhet ende me këtë seksion. Provo një skedë tjetër ose kthehu pasi të përfundojë sinkronizimi i bibliotekës.';

  @override
  String get audiobooks => 'Audiolibra';

  @override
  String noLabelFound(String label) {
    return 'Nuk u gjet asnjë $label';
  }

  @override
  String get folder => 'Dosja';

  @override
  String get filters => 'Filtrat';

  @override
  String get readingStatus => 'Statusi i Leximit';

  @override
  String get playedStatus => 'Statusi i luajtur';

  @override
  String get readStatus => 'Lexoni';

  @override
  String get watched => 'Të shikuara';

  @override
  String get unread => 'Të palexuara';

  @override
  String get unwatched => 'Të pashikuara';

  @override
  String get seriesStatus => 'Statusi i Serisë';

  @override
  String get allLibraries => 'Të gjitha Bibliotekat';

  @override
  String get books => 'libra';

  @override
  String get latestBooks => 'Librat më të fundit';

  @override
  String get latestAudiobooks => 'Audiolibrat më të fundit';

  @override
  String get latestComics => 'Komiket e fundit';

  @override
  String get comics => 'Komikse';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libra',
      one: '1 libër',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Libër';

  @override
  String get bookFormatAudiobook => 'Audiolibër';

  @override
  String get bookFormatComic => 'Komiks';

  @override
  String get noBooksFound => 'Nuk u gjetën libra për këtë autor.';

  @override
  String get noBooksFoundDescription =>
      'Kjo bibliotekë nuk përmban ende asnjë libër, audiolibër ose libër komik.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% i lexuar';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time të mbetura';
  }

  @override
  String get bookHeroRead => 'Lexo';

  @override
  String get bookHeroListen => 'Dëgjo';

  @override
  String get author => 'Autori';

  @override
  String get unknownAuthor => 'Autor i panjohur';

  @override
  String get uncategorized => 'E pakategorizuar';

  @override
  String get overview => 'Vështrim i përgjithshëm';

  @override
  String get noLibrivoxDescription =>
      'Nuk ka ende përshkrim nga LibriVox për këtë titull.';

  @override
  String get readers => 'Lexuesit';

  @override
  String get openLinks => 'Hap Lidhjet';

  @override
  String get librivoxPage => 'Faqe LibriVox';

  @override
  String get internetArchive => 'Arkivi i Internetit';

  @override
  String get rssFeed => 'Burim RSS';

  @override
  String get downloadZip => 'Shkarko Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count seksione';
  }

  @override
  String firstPublished(int year) {
    return 'Botuar për herë të parë më $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Nuk disponohet ende përmbledhje nga Open Library për këtë titull.';

  @override
  String get subjects => 'Subjektet';

  @override
  String get all => 'Të gjitha';

  @override
  String booksCount(int count) {
    return '$count libra';
  }

  @override
  String get couldNotLoadSubject =>
      'Kjo temë nuk mund të ngarkohej për momentin.';

  @override
  String get audiobookDetails => 'Detajet e librit audio';

  @override
  String authorsCountTitle(int count) {
    return '$count Autorë';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiolibra',
      one: '1 audiolibër',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Lista e këngëve';

  @override
  String get itemListPlaceholder => 'Lista e artikujve do të shfaqet këtu';

  @override
  String get failedToLoad => 'Ngarkimi dështoi';

  @override
  String get delete => 'Fshi';

  @override
  String get save => 'Ruaj';

  @override
  String get moreLikeThis => 'Më shumë si kjo';

  @override
  String get castAndCrew => 'Aktorët dhe ekipi';

  @override
  String get collection => 'Mbledhja';

  @override
  String get episodes => 'Episodet';

  @override
  String get nextUp => 'Në vijim';

  @override
  String get seasons => 'Sezonet';

  @override
  String get chapters => 'Kapitujt';

  @override
  String get features => 'Veçoritë';

  @override
  String get movies => 'Filmat';

  @override
  String get musicVideos => 'Videoklipe muzikore';

  @override
  String get other => 'Të tjera';

  @override
  String get discography => 'Diskografia';

  @override
  String get similarArtists => 'Artistë të ngjashëm';

  @override
  String get tableOfContents => 'Tabela e Përmbajtjes';

  @override
  String get tracklist => 'Lista e këngëve';

  @override
  String discNumber(int number) {
    return 'Disku $number';
  }

  @override
  String get biography => 'Biografia';

  @override
  String get authorDetails => 'Detajet e autorit';

  @override
  String get noOverviewAvailable =>
      'Nuk disponohet ende përmbledhje për këtë titull.';

  @override
  String get noBiographyAvailable => 'Nuk ka biografi për këtë autor.';

  @override
  String get unableToLoadAuthorDetails =>
      'Nuk mund të ngarkohen detajet e autorit për momentin.';

  @override
  String published(int year) {
    return 'Botuar më $year';
  }

  @override
  String get publicationDateUnknown => 'Data e publikimit nuk dihet';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sezone',
      one: '1 Sezon',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Përfundon në $time';
  }

  @override
  String get items => 'Artikuj';

  @override
  String get extras => 'Ekstra';

  @override
  String get additionalParts => 'Pjesët shtesë';

  @override
  String get behindTheScenes => 'Prapa skenave';

  @override
  String get deletedScenes => 'Skena të fshira';

  @override
  String get featurettes => 'Dokumentarë të shkurtër';

  @override
  String get interviews => 'Intervista';

  @override
  String get scenes => 'Skena';

  @override
  String get shorts => 'Filma të shkurtër';

  @override
  String get trailers => 'Trailerat';

  @override
  String timeRemaining(String time) {
    return '$time të mbetura';
  }

  @override
  String endsIn(String time) {
    return 'Përfundon pas $time';
  }

  @override
  String get view => 'Shiko';

  @override
  String get resumeReading => 'Rifilloni leximin';

  @override
  String get read => 'Lexoni';

  @override
  String resumeFrom(String position) {
    return 'Vazhdo nga $position';
  }

  @override
  String get play => 'Luaj';

  @override
  String get startOver => 'Filloni përsëri';

  @override
  String get restart => 'Rinis';

  @override
  String get readOffline => 'Lexo Offline';

  @override
  String get playOffline => 'Luaj Offline';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Titra';

  @override
  String get version => 'Versioni';

  @override
  String get cast => 'Transmeto';

  @override
  String get castMembers => 'Transmeto';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Përfunduar';

  @override
  String get favorited => 'I preferuar';

  @override
  String get favorite => 'E preferuara';

  @override
  String get playlist => 'Lista e luajtjes';

  @override
  String get downloaded => 'U shkarkua';

  @override
  String get finalizingDownload => 'Po përfundon…';

  @override
  String get queuedDownload => 'Në radhë';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count të tjera në radhë',
      one: '1 tjetër në radhë',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Shkarkoni të gjitha';

  @override
  String get download => 'Shkarkoni';

  @override
  String get deleteDownloaded => 'Fshi i shkarkuar';

  @override
  String get goToSeries => 'Shkoni te Seria';

  @override
  String get goToAlbum => 'Shkoni te Albumi';

  @override
  String get goToArtist => 'Shkoni te Artisti';

  @override
  String get goToAlbumOrArtist => 'Shko te albumi ose artisti';

  @override
  String get editMetadata => 'Redakto të dhënat meta';

  @override
  String get less => 'Më pak';

  @override
  String get more => 'Më shumë';

  @override
  String get deleteItem => 'Fshi artikullin';

  @override
  String get deletePlaylist => 'Fshi listën e luajtjes';

  @override
  String get deletePlaylistMessage =>
      'Të fshihet kjo listë për luajtje nga serveri?';

  @override
  String get deleteItemMessage => 'Të fshihet ky artikull nga serveri?';

  @override
  String get failedToDeletePlaylist => 'Fshirja e listës së luajtjes dështoi';

  @override
  String get failedToDeleteItem => 'Fshirja e artikullit dështoi';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Fshirja dështoi me gabimin e mëposhtëm: $error';
  }

  @override
  String get renamePlaylist => 'Riemërto listën e luajtjes';

  @override
  String get playlistName => 'Emri i listës së luajtjes';

  @override
  String get deleteDownloadedAlbum => 'Fshi albumin e shkarkuar';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Të fshihen pistat e shkarkuara për \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Këngët e shkarkuara u fshinë';

  @override
  String get downloadedTracksDeleteFailed =>
      'Disa këngë të shkarkuara nuk mund të fshiheshin';

  @override
  String get noTracksLoaded => 'Nuk është ngarkuar asnjë këngë';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Asnjë $itemLabel nuk u ngarkua';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Po shkarkohet $title ($count artikuj)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Jeni i sigurt që doni të fshini \"$name\" nga serveri? Ky veprim nuk mund të zhbëhet.';
  }

  @override
  String get itemDeleted => 'Artikulli u fshi';

  @override
  String get noPlayableTrailerFound =>
      'Nuk u gjet asnjë rimorkio që mund të luhet.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Format libri i pambështetur: .$extension';
  }

  @override
  String get audioTrack => 'Pjesë audio';

  @override
  String get noOtherAudioTracks => 'Nuk ka pista të tjera audio';

  @override
  String get subtitleTrack => 'Pjesa e titrave';

  @override
  String get none => 'Asnjë';

  @override
  String get downloadSubtitlesLabel => 'Shkarko titrat...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Kërkoni duke përdorur shtojcën OpenSubtitles';

  @override
  String get downloadSubtitles => 'Shkarko titrat';

  @override
  String get searchingSubtitles => 'Po kërkohen titra…';

  @override
  String get fetchingSubtitles => 'Po merren titrat';

  @override
  String get downloadingSubtitle => 'Po shkarkohet titri…';

  @override
  String get selectedSubtitleInvalid => 'Titra e zgjedhur është e pavlefshme.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Titra u shkarkua dhe u zgjodh: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Titrat u shkarkuan. Mund të duhet një moment për t\'u shfaqur ndërsa Jellyfin rifreskon artikullin.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Nuk u gjetën titra online për $language.';
  }

  @override
  String get selectVersion => 'Zgjidhni Version';

  @override
  String versionNumber(int number) {
    return 'Versioni $number';
  }

  @override
  String get downloadAllQuality => 'Shkarkoni të gjitha - Cilësi';

  @override
  String get downloadQuality => 'Cilësia e shkarkimit';

  @override
  String get downloadQualityHigh => 'Lartë';

  @override
  String get downloadQualityMedium => 'E mesme';

  @override
  String get downloadQualityLow => 'E ulët';

  @override
  String get downloadQualityMobile => 'Celular';

  @override
  String get originalFileNoReencoding => 'Skedar origjinal, pa ri-kodim';

  @override
  String get originalFilesNoReencoding => 'Skedarët origjinalë, pa ri-kodim';

  @override
  String get noEpisodesLoaded => 'Nuk është ngarkuar asnjë episode';

  @override
  String get downloadScopeTitle => 'Çfarë të shkarkohet';

  @override
  String get downloadAllEpisodes => 'Të gjitha episodet';

  @override
  String get downloadUnwatchedEpisodes => 'Të gjitha episodet e pashikuara';

  @override
  String get downloadAllMovies => 'Të gjithë filmat';

  @override
  String get downloadUnwatchedMovies => 'Të gjithë filmat e pashikuar';

  @override
  String get downloadAllItems => 'Të gjithë artikujt';

  @override
  String get downloadUnwatchedItems => 'Të gjithë artikujt e pashikuar';

  @override
  String get downloadScopeLoading => 'Po ngarkohen artikujt...';

  @override
  String get downloadScopeLoadFailed =>
      'Artikujt për shkarkim nuk u ngarkuan dot';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size gjithsej';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received nga $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size gjithsej';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count të panjohur';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Po shkarkohet $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Fshi skedarët e shkarkuar';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Të fshihen skedarët lokalë për $typeLabel?\n\nKjo do të lirojë hapësirë ruajtjeje. Mund t\'i rishkarkoni më vonë.';
  }

  @override
  String get downloadedFilesDeleted => 'Skedarët e shkarkuar u fshinë';

  @override
  String get failedToDeleteFiles => 'Fshirja e skedarëve dështoi';

  @override
  String get deleteFiles => 'Fshi skedarët';

  @override
  String get director => 'DREJTOR';

  @override
  String get starring => 'ME AKTORËT';

  @override
  String get directors => 'REGJISORËT';

  @override
  String get writer => 'SKENARISTI';

  @override
  String get writers => 'SKENARISTËT';

  @override
  String get episodeDirector => 'Regjisori i episodit';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Regjisori i episodit)';
  }

  @override
  String get episodeWriter => 'Skenaristi i episodit';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Skenaristi i episodit)';
  }

  @override
  String get guestStar => 'I ftuar special';

  @override
  String guestStarWithRole(String role) {
    return '$role (I ftuar special)';
  }

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count të tjera';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Episode';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Episodi $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Kapitulli $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pista',
      one: '1 pistë',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapituj',
      one: '1 kapitull',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Lindur më $date';
  }

  @override
  String died(String date) {
    return 'Vdiq më $date';
  }

  @override
  String age(int age) {
    return 'Mosha $age';
  }

  @override
  String get showLess => 'Trego më pak';

  @override
  String get readMore => 'Lexo më shumë';

  @override
  String get shuffle => 'Përziej';

  @override
  String get shuffleAll => 'Përziej të gjitha';

  @override
  String get shuffleAllMusic => 'Luaj rastësisht të gjithë muzikën';

  @override
  String get carSignInPrompt => 'Hyni në Moonfin në telefonin tuaj';

  @override
  String get carServerUnreachable => 'Serveri juaj nuk arrihet';

  @override
  String get carListenNow => 'Dëgjo tani';

  @override
  String get carRecentlyPlayed => 'Të luajtura së fundmi';

  @override
  String get carInstantMix => 'Përzierje e menjëhershme';

  @override
  String downloadsCount(int count) {
    return '$count shkarkime';
  }

  @override
  String get perfectMatch => 'Ndeshje perfekte';

  @override
  String get aiTranslated => 'Përkthyer me AI';

  @override
  String get machineTranslated => 'Përkthim automatik';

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
    return '$action i titrave online kërkon lejen e menaxhimit të titrave në Jellyfin për këtë përdorues.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Ky artikull nuk u gjet në server për $action e titrave online.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return '$action i titrave online dështoi: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return '$action i titrave online dështoi (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Nuk u arrit të $action titrat online.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'të gjitha episodet e shkarkuara për \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'të gjitha episodet e shkarkuara në këtë sezon';

  @override
  String get stillWatching => 'Ende duke parë?';

  @override
  String get unableToLoadTrailerStream =>
      'Nuk mund të ngarkohet transmetimi i rimorkios.';

  @override
  String get trailerTimedOut => 'Koha e rimorkios mbaroi gjatë ngarkimit.';

  @override
  String get playbackFailedForTrailer =>
      'Riprodhimi dështoi për këtë rimorkio.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Transmetimi nuk ofrohet gjatë luajtjes jashtë linje.';

  @override
  String castActionFailed(String label, String error) {
    return 'Veprimi $label dështoi: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Vendosja e volumit të transmetimit dështoi: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Kontrollet e $label';
  }

  @override
  String get deviceVolume => 'Volumi i pajisjes';

  @override
  String get unavailable => 'I padisponueshëm';

  @override
  String get pause => 'Pauzë';

  @override
  String get syncPosition => 'Pozicioni i sinkronizimit';

  @override
  String stopCast(String label) {
    return 'Ndalo $label';
  }

  @override
  String get playerQueue => 'Radha e luajtjes';

  @override
  String get playerPreviousQueueItem => 'Artikulli i mëparshëm në radhë';

  @override
  String get playerNextQueueItem => 'Artikulli tjetër në radhë';

  @override
  String get queueIsEmpty => 'Radha është bosh';

  @override
  String trackNumber(int number) {
    return 'Pista $number';
  }

  @override
  String get remotePlayback => 'Riprodhimi në distancë';

  @override
  String get castingToGoogleCast => 'Transmetimi në Google Cast';

  @override
  String get castingViaAirPlay => 'Transmetimi përmes AirPlay';

  @override
  String get castingViaDlna => 'Transmetimi përmes DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekonda';
  }

  @override
  String get longPressToUnlock => 'Shtypni gjatë për ta zhbllokuar';

  @override
  String get off => 'Fikur';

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
  String get audioDelay => 'Vonesa e audios';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Vonesa e titrave';

  @override
  String get reset => 'Rivendos';

  @override
  String get unknown => 'E panjohur';

  @override
  String get unknownSize => 'Madhësi e panjohur';

  @override
  String get unknownCodec => 'Kodek i panjohur';

  @override
  String get playbackInformation => 'Informacioni i riprodhimit';

  @override
  String get showMpvStats => 'Shfaq statistikat e mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Fshih statistikat e mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Shfaq statistikat e luajtjes';

  @override
  String get hidePlaybackStats => 'Fshih statistikat e luajtjes';

  @override
  String get playbackStatsNetworkActivity => 'Aktiviteti i rrjetit';

  @override
  String get playbackStatsBufferHealth => 'Gjendja e buferit';

  @override
  String get playbackStatsBufferMemory => 'Memoria e buferit';

  @override
  String get playbackStatsRebuffers => 'Ribuferimet';

  @override
  String get keyboardShortcutsTitle => 'Shkurtoret e tastierës';

  @override
  String get keyboardShortcutsSubtitle =>
      'Tastet për aplikacionin, luajtësin e videove dhe lexuesin';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Shtypni ? ose F1 ndërsa luhet një video për të parë këtë listë pa dalë nga luajtësi.';

  @override
  String get keyboardShortcutsSectionApp => 'Kudo';

  @override
  String get keyboardShortcutsSectionAppScope => 'Në çdo ekran';

  @override
  String get keyboardShortcutsSectionPlayer => 'Luajtësi i videove';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Ndërsa një video është e hapur, duke u luajtur ose në pauzë';

  @override
  String get keyboardShortcutsSectionReader =>
      'Lexuesi i librave dhe komikseve';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Ndërsa lexoni një libër ose komiks';

  @override
  String get keyNameArrowKeys => 'Tastet e shigjetave';

  @override
  String get keyNameSpace => 'Hapësira';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Kthim prapa';

  @override
  String get keyNameDelete => 'Fshi';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Kreu';

  @override
  String get keyNameEnd => 'Fundi';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Rrota e mausit';

  @override
  String get shortcutMoveFocus => 'Lëviz mes elementeve';

  @override
  String get shortcutActivate => 'Hap elementin e zgjedhur';

  @override
  String get shortcutGoBack => 'Kthehu prapa';

  @override
  String get shortcutToggleFullscreen =>
      'Aktivizo ose çaktivizo ekranin e plotë';

  @override
  String get shortcutQuit => 'Mbyll Moonfin';

  @override
  String get shortcutPlayPause => 'Luaj ose pauzo';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Shfaq kontrollet, ose luaj/pauzo nëse janë të shfaqura';

  @override
  String get shortcutSeekBack =>
      'Kapërce prapa (mbaje shtypur për hapa më të mëdhenj)';

  @override
  String get shortcutSeekForward =>
      'Kapërce përpara (mbaje shtypur për hapa më të mëdhenj)';

  @override
  String get shortcutVolumeUp => 'Rrit volumin';

  @override
  String get shortcutVolumeDown => 'Ul volumin';

  @override
  String get shortcutMute => 'Hiq ose rikthe zërin';

  @override
  String get shortcutToggleSubtitles => 'Aktivizo ose çaktivizo titrat';

  @override
  String get shortcutSlower => 'Ngadalëso';

  @override
  String get shortcutFaster => 'Shpejto';

  @override
  String get shortcutPlaybackInfo => 'Shfaq informacionin e luajtjes';

  @override
  String get shortcutMpvStats => 'Aktivizo ose çaktivizo statistikat e mpv';

  @override
  String get shortcutRecropBlackBars => 'Prit sërish shiritat e zinj';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Dil nga ekrani i plotë, ose ndalo nëse nuk është aktiv';

  @override
  String get shortcutHideControls => 'Fshih kontrollet';

  @override
  String get shortcutStopPlayback => 'Ndalo luajtjen';

  @override
  String get shortcutNextItem => 'Elementi tjetër';

  @override
  String get shortcutPreviousItem => 'Elementi i mëparshëm';

  @override
  String get shortcutSkipSegment =>
      'Anashkalo hyrjen ose titrat e fundit kur shfaqet';

  @override
  String get shortcutShowShortcuts => 'Shfaq këtë listë';

  @override
  String get shortcutNextPage => 'Faqja tjetër';

  @override
  String get shortcutPreviousPage => 'Faqja e mëparshme';

  @override
  String get shortcutScrollPage => 'Lëviz faqen (libra elektronikë)';

  @override
  String get shortcutFirstPage => 'Faqja e parë, ose fillimi i kapitullit';

  @override
  String get shortcutLastPage => 'Faqja e fundit, ose fundi i kapitullit';

  @override
  String get shortcutZoom => 'Zmadho ose zvogëlo (komikse)';

  @override
  String get shortcutResetZoom => 'Rivendos zmadhimin (komikse)';

  @override
  String get playback => 'Riprodhimi';

  @override
  String get playMethod => 'Metoda e lojës';

  @override
  String get directPlay => 'Luaj direkt';

  @override
  String get directStream => 'Transmetim i drejtpërdrejtë';

  @override
  String get transcoding => 'Transkodimi';

  @override
  String get transcodeReasons => 'Arsyet e transkodimit';

  @override
  String get player => 'Luajtësi';

  @override
  String get container => 'Enë';

  @override
  String get bitrate => 'Shpejtësia e biteve';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Rezolucioni';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Renderuesi i videos';

  @override
  String get videoRendererDescription =>
      'Dritarja e sistemit ofron lëvizjen më të rrjedhshme dhe e dërgon sinjalin HDR në ekran pa ndryshime. Provoni një opsion tjetër nëse videoja ka probleme.';

  @override
  String get videoRendererNativeWindow => 'Dritarja e sistemit (rekomandohet)';

  @override
  String get videoRendererNativeHdrOnly => 'Dritarja e sistemit vetëm për HDR';

  @override
  String get videoRendererInApp => 'Brenda aplikacionit (i vjetër)';

  @override
  String get track => 'Pista';

  @override
  String get channels => 'Kanalet';

  @override
  String get format => 'Formati';

  @override
  String get external => 'E jashtme';

  @override
  String get embedded => 'Të ngulitura';

  @override
  String castSessionError(String protocol) {
    return 'Gabim në sesionin $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Ngarkimi i detajeve të librit dështoi: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Paraqitja e EPUB brenda aplikacionit nuk ofrohet ende në këtë platformë.';

  @override
  String get bookReadingUnavailableTitle =>
      'Librat nuk mund të lexohen në Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Hapeni në Moonfin në telefon, tablet ose kompjuter për ta lexuar. Librat audio luhen ende këtu.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Ky format (.$extension) nuk mund të paraqitet ende brenda aplikacionit.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Paraqitja e dokumentit të integruar nuk ofrohet në këtë platformë.';

  @override
  String get couldNotOpenExternalViewer =>
      'Nuk mund të hapej shikuesi i jashtëm.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Hapja e lexuesit brenda aplikacionit dështoi: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Faqeshënuesi është ruajtur tashmë te $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Faqeshënuesi u shtua: $label';
  }

  @override
  String get noBookmarksYet =>
      'Nuk ka ende faqeshënues.\nPrekni ikonën e faqeshënuesit gjatë leximit për të ruajtur pozicionin tuaj.';

  @override
  String get noTableOfContentsAvailable => 'Nuk ka tabelë të përmbajtjes';

  @override
  String pageLabel(int number) {
    return 'Faqja $number';
  }

  @override
  String get position => 'Pozicioni';

  @override
  String get bookReader => 'Lexues libri';

  @override
  String formatExtension(String extension) {
    return 'Formati: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% i lexuar';
  }

  @override
  String get updating => 'Po përditësohet...';

  @override
  String get markUnread => 'Shënoni të palexuar';

  @override
  String get markAsRead => 'Shënoni si të lexuar';

  @override
  String get reloadReader => 'Rifresko lexuesin';

  @override
  String get noPagesFound => 'Nuk u gjet asnjë faqe.';

  @override
  String get failedToDecodePageImage =>
      'Deshifrimi i imazhit të faqes dështoi.';

  @override
  String resetZoom(String zoom) {
    return 'Rivendos zmadhimin (${zoom}x)';
  }

  @override
  String get singlePage => 'Faqe e vetme';

  @override
  String get twoPageSpread => 'Përhapja me dy faqe';

  @override
  String get addBookmark => 'Shto faqeshënues';

  @override
  String get bookmarksEllipsis => 'Faqeshënuesit...';

  @override
  String get markedAsRead => 'Shënuar si të lexuar';

  @override
  String get markedAsUnread => 'Shënuar si të palexuar';

  @override
  String failedToUpdateReadState(String error) {
    return 'Përditësimi i gjendjes së leximit dështoi: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistemi';

  @override
  String get themeLight => 'Tema: Drita';

  @override
  String get themeDark => 'Tema: E errët';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Inverto ngjyrat (planifikim fiks)';

  @override
  String get invertColorsPdf => 'Inverto ngjyrat (PDF)';

  @override
  String get preparingInAppReader =>
      'Po përgatit lexuesin brenda aplikacionit...';

  @override
  String get pdfDataNotAvailable => 'Të dhënat PDF nuk janë të disponueshme.';

  @override
  String get readerFallbackModeActive =>
      'Modaliteti mbështetës i lexuesit është aktiv';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Kjo platformë nuk mund të presë motorin e integruar të dokumenteve për skedarët $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Përdorni \"Reload Reader\" pasi të kaloni në një objektiv të platformës së mbështetur (Android, iOS, macOS).';

  @override
  String get openExternally => 'Hapni nga jashtë';

  @override
  String get noEpubChaptersFound => 'Nuk u gjetën kapituj EPUB.';

  @override
  String get readerNotReady => 'Lexuesi nuk është gati.';

  @override
  String get seriesRecordings => 'Regjistrimet e Serive';

  @override
  String get now => 'Tani';

  @override
  String get sports => 'Sportive';

  @override
  String get news => 'Lajme';

  @override
  String get kids => 'Fëmijët';

  @override
  String get premiere => 'Premiera';

  @override
  String get guideRepeatBadge => 'Përsëriteni';

  @override
  String get guideTimeline => 'Afati kohor i udhëzuesit';

  @override
  String failedToLoadGuide(String error) {
    return 'Ngarkimi i udhëzuesit dështoi: $error';
  }

  @override
  String get noChannelsFound => 'Nuk u gjet asnjë kanal';

  @override
  String get noProgramData => 'Nuk ka të dhëna programi';

  @override
  String get liveBadge => 'LIVE';

  @override
  String get liveTvJumpToLive => 'Kalo drejtpërdrejt';

  @override
  String guideNextProgram(String time, String title) {
    return 'Tjetra: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes min të mbetura';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours orë të mbetura';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours orë e $minutes min të mbetura';
  }

  @override
  String get movie => 'Filmi';

  @override
  String get removedFromFavoriteChannels => 'U hoq nga kanalet e preferuara';

  @override
  String get addedToFavoriteChannels => 'Shtuar në kanalet e preferuara';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Përditësimi i kanalit të preferuar dështoi';

  @override
  String get unfavoriteChannel => 'Kanali jo i preferuar';

  @override
  String get favoriteChannel => 'Kanali i preferuar';

  @override
  String get record => 'Regjistro';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Regjistrimi i radhës i serialit: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Regjistrimi i serialit është programuar, por udhëzuesi nuk ka episode të ardhshme';

  @override
  String get seriesRecordingSkipsShowing =>
      'Regjistrimi i serialit do ta anashkalojë këtë transmetim';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Cilat episode duhet të regjistrohen?';

  @override
  String get seriesRecordingAllEpisodes => 'Të gjitha episodet';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Çdo transmetim, përfshirë përsëritjet';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Episodet që nuk janë regjistruar ende';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Anashkalon episodet që janë tashmë në bibliotekën tuaj dhe regjistron çdo episod vetëm një herë';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Vetëm episodet e reja';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Vetëm transmetimet e para, pa përsëritje';

  @override
  String get seriesRecordingSettings => 'Cilësimet e serialit';

  @override
  String get seriesRecordingUpdated => 'Regjistrimi i serialit u përditësua';

  @override
  String get failedToUpdateSeriesRecording =>
      'Nuk mund të përditësohet regjistrimi i serialit';

  @override
  String get recordCurrentEpisode => 'Regjistro këtë episod';

  @override
  String get recordCurrentProgram => 'Regjistro këtë program';

  @override
  String get cancelCurrentRecording => 'Anulo këtë regjistrim';

  @override
  String get cancelRecordingAction => 'Anulo regjistrimin';

  @override
  String get programSetToRecord => 'Programi u caktua për regjistrim';

  @override
  String get recordingCancelled => 'Regjistrimi u anulua';

  @override
  String get unableToCreateRecording => 'Regjistrimi nuk mund të krijohet';

  @override
  String get recordSeries => 'Regjistro serialin';

  @override
  String get seriesSetToRecord => 'Seriali u caktua për regjistrim';

  @override
  String get seriesRecordingCancelled => 'Regjistrimi i serialit u anulua';

  @override
  String get unableToCreateSeriesRecording =>
      'Nuk mund të krijohet regjistrimi i serialit';

  @override
  String get watch => 'Shiko';

  @override
  String get watchChannelLive => 'Shiko kanalin drejtpërdrejt';

  @override
  String get liveTvWatchFromStart => 'Shiko nga fillimi';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Ky program po regjistrohet, ndaj mund ta shikoni nga fillimi.';

  @override
  String get close => 'Mbyll';

  @override
  String failedToPlayChannel(String name) {
    return 'Luajtja e $name dështoi';
  }

  @override
  String get playbackStreamLost => 'Luajtja u ndal dhe nuk mundi të rikthehej.';

  @override
  String get playbackVideoUnsupported =>
      'Kjo pajisje nuk mund ta luajë formatin e kësaj videoje. Provoni një luajtës të jashtëm.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Po rilidhet… ($attempt nga $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Po përshtatet ekrani me $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Po ngarkohet transmetimi...';

  @override
  String get playerStoppingPrevious => 'Po ndalet luajtja e mëparshme...';

  @override
  String get playerRestoringPosition => 'Po rikthehet pozicioni...';

  @override
  String get failedToLoadRecordings => 'Ngarkimi i regjistrimeve dështoi';

  @override
  String get scheduledInNext24Hours => 'Planifikuar në 24 orët e ardhshme';

  @override
  String get recentRecordings => 'Regjistrimet e fundit';

  @override
  String get tvSeries => 'Seriale televizive';

  @override
  String get failedToLoadSchedule => 'Ngarkimi i planit dështoi';

  @override
  String get noScheduledRecordings => 'Nuk ka regjistrime të planifikuara';

  @override
  String get cancelRecording => 'Të anulohet regjistrimi?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Të anulohet regjistrimi i planifikuar i \"$name\"?';
  }

  @override
  String get no => 'Jo';

  @override
  String get yesCancel => 'Po, Anulo';

  @override
  String get failedToCancelRecording => 'Anulimi i regjistrimit dështoi';

  @override
  String get failedToLoadSeriesRecordings =>
      'Ngarkimi i regjistrimeve të serisë dështoi';

  @override
  String get noSeriesRecordings => 'Nuk ka regjistrime në seri';

  @override
  String get cancelSeriesRecording => 'Anulo regjistrimin e serisë';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Të anulohet regjistrimi i serisë?';

  @override
  String stopRecordingName(String name) {
    return 'Të ndalohet regjistrimi i \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Anulimi i regjistrimit të serisë dështoi';

  @override
  String get searchThisLibrary => 'Kërko në këtë bibliotekë...';

  @override
  String get searchEllipsis => 'Kërko...';

  @override
  String noResultsForQuery(String query) {
    return 'Asnjë rezultat për \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Kërkimi dështoi: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Po kërkohet ende në $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Lloji i llogarisë Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Lokale';

  @override
  String get savedMedia => 'Media e ruajtur';

  @override
  String get tvShows => 'Shfaqje televizive';

  @override
  String get music => 'Muzikë';

  @override
  String get musicAlbums => 'Albume muzikore';

  @override
  String get noMediaInFilter => 'Nuk ka media në këtë filtër';

  @override
  String get noDownloadedMediaYet => 'Nuk ka ende media të shkarkuar';

  @override
  String get browseLibrary => 'Shfletoni Bibliotekën';

  @override
  String get deleteDownload => 'Fshi shkarkimin';

  @override
  String removeItemAndFiles(String name) {
    return 'Të hiqet \"$name\" dhe skedarët e tij?';
  }

  @override
  String tracksCount(int count) {
    return '$count pista';
  }

  @override
  String get album => 'Albumi';

  @override
  String get playAlbum => 'Luaj albumin';

  @override
  String failedToLoadAlbum(String error) {
    return 'Ngarkimi i albumit dështoi: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Nuk u gjetën pista të shkarkuara për $name.';
  }

  @override
  String get season => 'Sezoni';

  @override
  String get errorLoadingEpisodes => 'Gabim gjatë ngarkimit të episodeve';

  @override
  String get noDownloadedEpisodes => 'Nuk ka episode të shkarkuara';

  @override
  String get deleteEpisode => 'Fshi episodin';

  @override
  String removeName(String name) {
    return 'Të hiqet \"$name\"?';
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
    return 'Episodi $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episodi $first-$last';
  }

  @override
  String get seriesNotFound => 'Seria nuk u gjet';

  @override
  String get errorLoadingSeries => 'Gabim gjatë ngarkimit të serisë';

  @override
  String get downloadedEpisodes => 'Episodet e shkarkuara';

  @override
  String seasonNumber(int number) {
    return 'Sezoni $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Speciale';

  @override
  String get deleteSeason => 'Fshi sezonin';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Të fshihen të gjitha episodet e shkarkuara në $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episode',
      one: '1 episod',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Menaxhimi i ruajtjes';

  @override
  String get storageBreakdown => 'Ndarja e ruajtjes';

  @override
  String get downloadedItems => 'Artikujt e shkarkuar';

  @override
  String get activeDownloads => 'Shkarkimet aktive';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artikuj',
      one: '1 artikull',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used nga $limit';
  }

  @override
  String get savedMediaSelectItems => 'Zgjidh elementet';

  @override
  String get savedMediaNoDownloads => 'Asgjë e ruajtur ende';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Shkarkimet që nisni shfaqen këtu dhe luhen pa lidhje.';

  @override
  String get savedMediaNoActiveDownloads => 'Asgjë nuk po shkarkohet tani';

  @override
  String get savedMediaNoResults =>
      'Asnjë shkarkim nuk përputhet me këtë kërkim';

  @override
  String get savedMediaPlayFromStart => 'Luaj nga fillimi';

  @override
  String get savedMediaGoToDetails => 'Shko te detajet';

  @override
  String get savedMediaDeleteDownload => 'Fshi shkarkimin';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Fshi $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fshi $count episode',
      one: 'Fshi 1 episod',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Hap serialin';

  @override
  String get savedMediaPlayNextUnwatched => 'Luaj episodin tjetër të pashikuar';

  @override
  String get savedMediaRead => 'Lexoni';

  @override
  String get savedMediaCancelDownload => 'Anulo shkarkimin';

  @override
  String get sortBySize => 'Madhësia';

  @override
  String get sortByName => 'Emri';

  @override
  String get sortByDateAdded => 'Data e shtimit';

  @override
  String get storageLimit => 'Kufiri i ruajtjes';

  @override
  String get noLimit => 'Nuk ka kufi';

  @override
  String get deleteAllDownloads => 'Fshi të gjitha shkarkimet';

  @override
  String get deleteAllDownloadsWarning =>
      'Kjo do të heqë të gjithë skedarët e shkarkuar të mediave dhe nuk mund të zhbëhet.';

  @override
  String get deleteAll => 'Fshi të gjitha';

  @override
  String get deleteSelected => 'Fshi të zgjedhurit';

  @override
  String deleteSelectedCount(int count) {
    return 'Të fshihen $count artikuj të shkarkuar?';
  }

  @override
  String get musicAndAudiobooks => 'Muzikë dhe Audiolibra';

  @override
  String get images => 'Imazhet';

  @override
  String get database => 'Baza e të dhënave';

  @override
  String ofStorageLimit(String limit) {
    return 'nga kufiri $limit';
  }

  @override
  String get settings => 'Cilësimet';

  @override
  String get settingsSearchHint => 'Kërko cilësimet';

  @override
  String get authentication => 'Autentifikimi';

  @override
  String get autoLoginServerManagement =>
      'Hyrja automatike, menaxhimi i serverit';

  @override
  String get pinCode => 'Kodi PIN';

  @override
  String get setUpPinCodeProtection => 'Konfiguro mbrojtjen e kodit PIN';

  @override
  String get parentalControls => 'Kontrollet prindërore';

  @override
  String get contentRatingRestrictions =>
      'Kufizimet e vlerësimit të përmbajtjes';

  @override
  String get bitRateResolutionBehavior =>
      'Shpejtësia e biteve, rezolucioni, sjellja';

  @override
  String get languageSizeAppearance => 'Gjuha, madhësia, pamja';

  @override
  String get qualityStorage => 'Cilësia, ruajtja';

  @override
  String get mediaRequestIntegration => 'Integrimi i kërkesës për media';

  @override
  String get switchServer => 'Ndërroni serverin';

  @override
  String get signOut => 'Dilni';

  @override
  String get versionLicenses => 'Versioni, licencat';

  @override
  String get account => 'Llogaria';

  @override
  String get signInAndSecurity => 'Hyrja dhe siguria';

  @override
  String get administration => 'Administrata';

  @override
  String get serverSettingsUsersLibraries =>
      'Cilësimet e serverit, përdoruesit, bibliotekat';

  @override
  String get customization => 'Përshtatje';

  @override
  String get themeAndLayout => 'Tema dhe faqosja';

  @override
  String get videoAndSubtitles => 'Video dhe titra';

  @override
  String get pluginAndRequests => 'Shtojca dhe kërkesat';

  @override
  String get customizeAccountPlaybackInterface =>
      'Personalizo sjelljen e llogarisë, riprodhimit dhe ndërfaqes';

  @override
  String optionsCount(int count) {
    return '$count opsione';
  }

  @override
  String get themeAndAppearance => 'Tema & Pamja';

  @override
  String get focusBorderColor => 'Fokusimi i ngjyrës së kufirit';

  @override
  String get focusColorThemeDefault => 'Parazgjedhja e temës';

  @override
  String get watchedIndicators => 'Treguesit e shikuar';

  @override
  String get showPosterLabels => 'Etiketat e posterave';

  @override
  String get showPosterLabelsSubtitle =>
      'Shfaq etiketat në postera, si 4K ose HDR.';

  @override
  String get always => 'Gjithmonë';

  @override
  String get mixedRowsOnly => 'Vetëm rreshtat e përzier';

  @override
  String get hideUnwatched => 'Fshihe të pashikuara';

  @override
  String get episodesOnly => 'Vetëm episodet';

  @override
  String get never => 'kurrë';

  @override
  String get focusExpansionAnimation => 'Animacioni i zgjerimit të fokusit';

  @override
  String get desktopUiScale => 'Shkalla e ndërfaqes së desktopit';

  @override
  String get scaleFocusedCards =>
      'Zmadhoni kartat dhe pllakat e fokusuara ose të varura';

  @override
  String get seriesThumbnails => 'Miniaturat e serive';

  @override
  String get seriesThumbnailsDescription =>
      'Vetëm episodet: përdorni vepra arti të serive që përputhen me çdo lloj imazhi rreshti';

  @override
  String get homeRowInfoOverlay =>
      'Mbivendosja e informacionit të rreshtit bazë';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Shfaq titullin dhe të dhënat meta kur shfletoni rreshtat kryesore';

  @override
  String get clockDisplay => 'Ekrani i orës';

  @override
  String get inMenus => 'Në menutë';

  @override
  String get inVideo => 'Në Video';

  @override
  String get seasonalEffects => 'Efektet sezonale';

  @override
  String get seasonalEffectsDescription =>
      'Efekte vizuale dhe dekorime sezonale';

  @override
  String get loadingAnimation => 'Animacioni i ngarkimit';

  @override
  String get loadingAnimationDescription =>
      'Personalizoni animacionet e ngarkimit që përdoren në gjithë Moonfin';

  @override
  String get loadingAnimationConfiguration =>
      'Konfigurimi i animacionit të ngarkimit';

  @override
  String get loadingAnimationImage => 'Imazhi';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Logoja e Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Rrotulluesi';

  @override
  String get loadingAnimationImageRunner => 'Vrapuesi';

  @override
  String get loadingAnimationImageMoonPhases => 'Fazat e hënës';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Fazat e Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Fazat e Neonfin';

  @override
  String get loadingAnimationSize => 'Madhësia e animacionit';

  @override
  String get loadingAnimationSizeThumbnail => 'Miniatura';

  @override
  String get loadingAnimationSizeSmall => 'I vogël';

  @override
  String get loadingAnimationSizeMedium => 'E mesme';

  @override
  String get loadingAnimationSizeLarge => 'I madh';

  @override
  String get loadingAnimationPosition => 'Pozicioni i animacionit';

  @override
  String get loadingAnimationPositionTopLeft => 'Lart majtas';

  @override
  String get loadingAnimationPositionTopCenter => 'Lart në qendër';

  @override
  String get loadingAnimationPositionTopRight => 'Lart djathtas';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Në mes majtas';

  @override
  String get loadingAnimationPositionMiddle => 'Në mes';

  @override
  String get loadingAnimationPositionMiddleRight => 'Në mes djathtas';

  @override
  String get loadingAnimationPositionBottomLeft => 'Poshtë majtas';

  @override
  String get loadingAnimationPositionBottomCenter => 'Poshtë në qendër';

  @override
  String get loadingAnimationPositionBottomRight => 'Poshtë djathtas';

  @override
  String get loadingAnimationPositionBouncing => 'Kërcyes';

  @override
  String get loadingAnimationSpeed => 'Shpejtësia e animacionit';

  @override
  String get loadingAnimationSpeedSlow => 'Ngadalë';

  @override
  String get loadingAnimationSpeedModerate => 'E moderuar';

  @override
  String get loadingAnimationSpeedFast => 'E shpejtë';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Shfaq tekstin';

  @override
  String get loadingAnimationPreview => 'Parapamja';

  @override
  String get snow => 'borë';

  @override
  String get fireworks => 'fishekzjarre';

  @override
  String get confetti => 'Konfeti';

  @override
  String get fallingLeaves => 'Gjethet që bien';

  @override
  String get seasonalChristmas => 'Krishtlindjet';

  @override
  String get seasonalPetals => 'Petale pranverore';

  @override
  String get seasonalFireflies => 'Xixëllonjat';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Dendësia';

  @override
  String get seasonalDensityLight => 'E lehtë';

  @override
  String get seasonalDensityNormal => 'Normale';

  @override
  String get seasonalDensityHeavy => 'E dendur';

  @override
  String get seasonalFollower => 'Ndjekësi i fokusit';

  @override
  String get seasonalFollowerDescription =>
      'Një element festiv, si plansheta e Halloween-it, ndjek atë që zgjidhni në Kreu';

  @override
  String get seasonalFollowerPointerDescription =>
      'Një element festiv, si treguesi i Halloween, zëvendëson kursorin e mausit në ekranin Kreu';

  @override
  String get seasonalRow => 'Rreshti sezonal';

  @override
  String get seasonalRowDescription =>
      'Shfaq një rresht me filma festash nga biblioteka juaj, me sugjerime nga Seerr kur janë të disponueshme.';

  @override
  String get seasonalRowSubtitle => 'Sezonal';

  @override
  String get seasonalRowCountry => 'Shteti';

  @override
  String get seasonalRowCountryAuto => 'Automatik';

  @override
  String get countryUnitedStates => 'Shtetet e Bashkuara';

  @override
  String get countryCanada => 'Kanada';

  @override
  String get seasonalRowCountryOther => 'Të tjera';

  @override
  String get seasonalRowHolidays => 'Festat';

  @override
  String get seasonalRowHolidaysHint =>
      'Hiqni shenjën nga një festë për të fshehur rreshtin e saj.';

  @override
  String get seasonalRowAllYear => 'Shfaq gjatë gjithë vitit';

  @override
  String get seasonalRowAllYearDescription =>
      'Shfaq një rresht festash edhe jashtë datave të festave, çdo ditë një festë tjetër nga ato të shënuarat.';

  @override
  String get holidayNewYear => 'Viti i Ri';

  @override
  String get holidayValentines => 'Dita e Shën Valentinit';

  @override
  String get holidayEaster => 'Pashkët';

  @override
  String get holidayPride => 'Krenaria';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Dita e Falënderimeve';

  @override
  String get holidayChristmas => 'Filmat e Krishtlindjeve';

  @override
  String get holidayLunarNewYear => 'Viti i Ri Hënor';

  @override
  String get holidayDiwali => 'Diwali';

  @override
  String get themeMusic => 'Muzikë me temë';

  @override
  String get playThemeMusicOnDetailPages =>
      'Luaj muzikë me temë në faqet e detajeve';

  @override
  String get themeMusicVolume => 'Vëllimi i muzikës me temë';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Muzika me temë në rreshtat kryesore';

  @override
  String get playWhenBrowsingHomeScreen => 'Luaj kur shfleton ekranin bazë';

  @override
  String get loopThemeMusic => 'Përsërit muzikën e temës';

  @override
  String get loopThemeMusicSubtitle =>
      'Përsërit pistën në vend që ta luash vetëm një herë';

  @override
  String get detailsBackgroundBlur => 'Detajet turbullimi i sfondit';

  @override
  String get detailsBackgroundOpacity => 'Patejdukshmëria e sfondit';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Shfletimi i turbullimit të sfondit';

  @override
  String get maxStreamingBitrate => 'Shpejtësia maksimale e transmetimit';

  @override
  String get maxResolution => 'Rezolucioni maksimal';

  @override
  String get playerZoomMode => 'Modaliteti i zmadhimit të lojtarit';

  @override
  String get settingsScrollWheelAction => 'Rrota e miut';

  @override
  String get settingsScrollWheelActionDescription =>
      'Zgjidh çfarë bën rrotullimi i rrotës së miut mbi video gjatë luajtjes.';

  @override
  String get scrollWheelActionOff => 'Fikur';

  @override
  String get scrollWheelActionSeek => 'Lëviz (përpara / prapa)';

  @override
  String get scrollWheelActionVolume => 'Volumi';

  @override
  String get playerTooltipVolume => 'Volumi';

  @override
  String get fit => 'Përshtatet';

  @override
  String get autoCrop => 'Prirje automatike';

  @override
  String get cropBlackBars => 'Prit shiritat e zinj';

  @override
  String get settingsCropBlackBarsDescription =>
      'Zbulon shiritat e zinj të koduar pas fillimit të luajtjes, i pret dhe mbush ekranin. Prisni sërish nga butoni i zmadhimit në luajtës.';

  @override
  String get cropBlackBarsRecropInterval => 'Intervali i riprerjes';

  @override
  String get cropBlackBarsOnce => 'Një herë në fillim';

  @override
  String get cropBlackBarsEverySecond => 'Çdo sekondë';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Ndjek ndryshimet e raportit të pamjes gjatë luajtjes.';

  @override
  String get playerRecroppingBlackBars => 'Po priten sërish shiritat e zinj';

  @override
  String get playerBlackBarsCropped => 'Shiritat e zinj u prenë';

  @override
  String get playerNoBlackBarsFound => 'Nuk u gjetën shirita të zinj';

  @override
  String get playerBlackBarsNotDetected =>
      'Shiritat e zinj nuk u zbuluan. Provoni sërish në një skenë më të ndritshme';

  @override
  String get stretch => 'Shtrihu';

  @override
  String get refreshRateSwitching => 'Ndërrimi i shpejtësisë së rifreskimit';

  @override
  String get disabled => 'Çaktivizuar';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Zbulim automatik';

  @override
  String get scaleOnTv => 'Shkallë në TV';

  @override
  String get scaleOnDevice => 'Shkalla në pajisje';

  @override
  String get trickPlay => 'Luaj me mashtrim';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Shfaq miniaturën e pamjes paraprake kur kërkon';

  @override
  String get trickplayDisplayStyleSingle => 'Një miniaturë';

  @override
  String get trickplayDisplayStyleStrip => 'Shirit filmik';

  @override
  String get trickplayModeFull => 'Ekran i plotë';

  @override
  String get trickplaySettingsPreviewHint =>
      'Zvarritni rrëshqitësin për të parë parapamjen gjatë lëvizjes në shirit';

  @override
  String get trickplayPreviewScale => 'Madhësia e parapamjes';

  @override
  String get trickplayVerticalOffset => 'Distanca nga shiriti i kohës';

  @override
  String get trickplayFollowScrubPosition => 'Ndiq pozicionin në shirit';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Parapamja rrëshqet përgjatë shiritit të kohës ndërsa lëvizni, në vend që të qëndrojë në qendër';

  @override
  String get trickplayPauseWhileScrubbing =>
      'Pauzo gjatë zhvendosjes në shirit';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Luajtja pauzon ndërsa zhvendoseni dhe vazhdon kur shtypni Luaj. Çaktivizojeni këtë që të vazhdojë luajtja dhe të kaloni direkt në vendin e ri';

  @override
  String get showDescriptionOnPause => 'Shfaq përshkrimin në pauzë';

  @override
  String get dimVideoShowOverview =>
      'Zbehni videon dhe shfaqni tekstin e përmbledhjes ndërsa është në pauzë';

  @override
  String get showChapterMarkers => 'Shenjat e kapitujve';

  @override
  String get showChapterMarkersDescription =>
      'Shëno ku fillon çdo kapitull në shiritin e kohës';

  @override
  String get osdLockButton => 'Butoni i kyçjes së OSD';

  @override
  String get osdLockButtonDescription =>
      'Shfaq një buton kyçjeje që bllokon hyrjen me prekje derisa të shtypet gjatë';

  @override
  String get playerSwipeGestures => 'Rrëshqitjet për volumin dhe ndriçimin';

  @override
  String get playerSwipeGesturesDescription =>
      'Rrëshqitni lart ose poshtë në luajtës për të ndryshuar ndriçimin në të majtë dhe volumin në të djathtë';

  @override
  String get playerSwipeSeek => 'Rrëshqitje për kapërcim';

  @override
  String get playerSwipeSeekDescription =>
      'Rrëshqitni majtas ose djathtas në luajtës për të shkuar prapa ose përpara kur kontrollet janë të fshehura';

  @override
  String get invertGestureIndicators => 'Përmbys treguesit e gjesteve';

  @override
  String get invertGestureIndicatorsDescription =>
      'Vendosni treguesit pamorë të ndriçimit dhe volumit në të njëjtën anë ose në anën e kundërt të ekranit nga rrëshqitja';

  @override
  String get gestureIndicatorSame => 'E njëjta';

  @override
  String get gestureIndicatorInverted => 'E përmbysur';

  @override
  String get osdButtons => 'Butonat e luajtësit';

  @override
  String get osdButtonsDescription =>
      'Zgjidhni cilët butona shfaqen në luajtës';

  @override
  String get osdButtonsSectionDescription =>
      'Kontrollet e luajtjes shfaqen gjithmonë. Gjithçka më poshtë varet nga ju, dhe çdo lloj pajisjeje ruan listën e vet.';

  @override
  String get detailButtons => 'Butonat e veprimit';

  @override
  String get detailButtonsDescription =>
      'Zgjidhni cilët butona shfaqen në ekranin e detajeve';

  @override
  String get detailButtonsSectionDescription =>
      'Butoni Luaj është gjithmonë i pari dhe butonat e kyçur shfaqen gjithmonë. Gjithçka tjetër varet nga ju, dhe çdo lloj pajisjeje ruan listën e vet.';

  @override
  String get actionButtonsOnScreen => 'Butonat e veprimit në ekran';

  @override
  String get actionButtonsOnScreenDescription =>
      'Personalizoni sa butona veprimi shfaqen para se të mblidhen te menuja \"Më shumë veprime\".';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage shfaq më së shumti 5 butona, Quick Look 6, dhe Frost 5 ose 6 në varësi të ekranit. Të tjerët ndodhen te Më shumë.';

  @override
  String get actionButtonsOnScreenAuto => 'Automatik (parazgjedhja e temës)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (vetëm Luaj)';

  @override
  String get actionButtonsOnScreenAll => 'Të gjitha (lëvizje horizontale)';

  @override
  String get detailMetadata => 'Rreshti i metadatave';

  @override
  String get detailMetadataDescription =>
      'Zgjidhni dhe renditni cilat metatëdhëna shfaqen në ekranin e detajeve';

  @override
  String get detailMetadataSectionDescription =>
      'Aktivizoni ose çaktivizoni elementet e metadatave dhe caktoni renditjen e shfaqjes së tyre në ekranin e detajeve. Çdo lloj pajisjeje ruan listën e vet.';

  @override
  String get detailMetadataYear => 'Viti i publikimit';

  @override
  String get detailMetadataParentalRating => 'Vlerësimi prindëror';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Kohëzgjatja dhe sezonet';

  @override
  String get detailMetadataStatus => 'Statusi i Serisë';

  @override
  String get detailMetadataStatusSubtitle =>
      'Tregon nëse seriali po vazhdon, ka përfunduar apo rikthehet';

  @override
  String get detailMetadataGenres => 'Zhanret';

  @override
  String get detailMetadataSeerrAvailability => 'Disponueshmëria në Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Shfaq statusin e kërkesave dhe disponueshmërisë së medias nga Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Episodet në ardhje';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Përdor Sonarr dhe TMDB për të shfaqur datat e publikimeve në ardhje';

  @override
  String get detailSections => 'Seksionet';

  @override
  String get detailSectionsDescription =>
      'Zgjidhni cilat pjesë të ekranit të detajeve të shfaqen';

  @override
  String get detailSectionsScreenDescription =>
      'Listohen vetëm seksionet që mund të shfaqë stili aktual i ekranit të detajeve. Fshehja e njërit e fsheh atë në çdo stil që e përmban.';

  @override
  String get detailSectionGroupHeader => 'Pjesa e sipërme';

  @override
  String get detailSectionGroupSections => 'Seksionet';

  @override
  String get detailSectionGroupPerson => 'Faqet e personave';

  @override
  String get detailSectionGroupCollection => 'Faqet e koleksionit';

  @override
  String get detailSectionGroupOther => 'Të tjera';

  @override
  String get detailSectionLogo => 'Logoja';

  @override
  String get detailSectionLogoSubtitle =>
      'Shfaq titullin si tekst kur është çaktivizuar';

  @override
  String get detailSectionTagline => 'Slogani';

  @override
  String get detailSectionPoster => 'Poster';

  @override
  String get detailSectionVersionBadge => 'Distinktivi i versionit';

  @override
  String get detailSectionUpNext => 'Në vijim';

  @override
  String get detailSectionLyrics => 'Tekstet';

  @override
  String get detailSectionCast => 'Transmeto';

  @override
  String get detailSectionCastSubtitle => 'Edhe në faqet e koleksioneve';

  @override
  String get detailSectionCrew => 'Regjisorët dhe skenaristët';

  @override
  String get detailSectionStudios => 'Studiot';

  @override
  String get detailSectionChapters => 'Kapitujt';

  @override
  String get detailSectionExtras => 'Ekstra';

  @override
  String get detailSectionCollections => 'Koleksionet';

  @override
  String get detailSectionMoreLikeThis => 'Më shumë si kjo';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Edhe albume dhe artistë të ngjashëm';

  @override
  String get detailSectionMoreEpisodes => 'Më shumë episode';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Në faqet e episodeve';

  @override
  String get detailSectionMediaInfo => 'Të dhënat e medias';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Skedari, rrjedhat dhe kontrolli i luajtjes së drejtpërdrejtë';

  @override
  String get detailSectionSeerrGenresTags => 'Zhanret dhe etiketat';

  @override
  String get detailSectionSeerrStats => 'Statistikat';

  @override
  String get detailSectionSeerrStreaming => 'Shërbimet e transmetimit';

  @override
  String get seerrStreamingOn => 'Disponohet në';

  @override
  String get detailSectionSeerrRecommendations => 'Rekomandime';

  @override
  String get detailSectionSeerrSimilar => 'Tituj të ngjashëm';

  @override
  String get detailSectionSeerrCollection => 'Baneri i koleksionit';

  @override
  String get detailSectionSeerrPersonAppearances => 'Paraqitjet';

  @override
  String get detailSectionSeerrPersonCrew => 'Kreditet e ekipit';

  @override
  String get detailSectionPersonPagesSubtitle => 'Në faqet e personave';

  @override
  String get detailSectionBiography => 'Biografia';

  @override
  String get detailSectionBirthplace => 'Vendlindja';

  @override
  String get detailSectionPersonLinks => 'Lidhjet';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB dhe rrjetet sociale';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Shfaqet në faqet që Minimalist ia kalon stilit Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Paraqitje si i ftuar';

  @override
  String get detailSectionMusicVideos => 'Video muzikore';

  @override
  String get detailSectionPlaylistOrder => 'Renditja e listës së luajtjes';

  @override
  String get detailSectionBookGenres => 'Zhanret e librit';

  @override
  String get detailSectionPhotoExif => 'Detajet e fotos';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Në vijim: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Sot';

  @override
  String get upcomingEpisodeTomorrow => 'Nesër';

  @override
  String get radarrCalendarRow => 'Filmat e ardhshëm (Radarr)';

  @override
  String get sonarrCalendarRow => 'Serialet e ardhshme (Sonarr)';

  @override
  String get mergedCalendarRow => 'Publikimet në ardhje';

  @override
  String get arrCalendarsRowSubtitle => 'Kalendarët Radarr dhe Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Kalendari Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Kalendari i Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Pas $days ditësh',
      one: 'Nesër',
      zero: 'Sot',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Kinema';

  @override
  String get calendarReleaseDigital => 'Digjital';

  @override
  String get calendarReleasePhysical => 'Fizik';

  @override
  String get upcomingCalendars => 'Kalendarët në ardhje';

  @override
  String get upcomingCalendarsDescription =>
      'Zgjidhni se çfarë shfaqin rreshtat e Radarr dhe Sonarr.';

  @override
  String get radarrCalendarShowCinema =>
      'Shfaq publikimet e ardhshme në kinema';

  @override
  String get radarrCalendarShowDigital =>
      'Shfaq publikimet e ardhshme digjitale';

  @override
  String get radarrCalendarShowPhysical => 'Shfaq publikimet e ardhshme fizike';

  @override
  String get calendarShowReleaseDate =>
      'Shfaq datën e publikimit në ekranin Kreu';

  @override
  String get radarrCalendarHideDownloaded =>
      'Fshih filmat që janë tashmë në server';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Shfaq informacionin e episodit';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Fshih episodet që janë tashmë në server';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Bashko kalendarët e Sonarr dhe Radarr';

  @override
  String get moveUp => 'Lëviz lart';

  @override
  String get moveDown => 'Lëvizni Poshtë';

  @override
  String get buttonOrderHint =>
      'Përdorni shigjetat për të ndryshuar renditjen. Me telekomandë, majtas dhe djathtas lëvizin butonin e theksuar. Nëse çaktivizoni një buton, ai zhvendoset poshtë të tjerëve.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Shfaqet vetëm kur jeni në një grup shikimi';

  @override
  String get orientationLock => 'Kyçja e orientimit';

  @override
  String get fullscreen => 'Ekrani i plotë';

  @override
  String get audioBehavior => 'Sjellja audio';

  @override
  String get downmixToStereo => 'Përzierje në stereo';

  @override
  String get defaultAudioLanguage => 'Gjuha e parazgjedhur e audios';

  @override
  String get fallbackAudioLanguage => 'Gjuha rezervë e audios';

  @override
  String get preferDefaultAudioTrack =>
      'Parapëlqe pistën audio të parazgjedhur';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Zgjedh pistën që skedari e shënon si të parazgjedhur përpara përputhjes së gjuhëve.';

  @override
  String get preferAudioDescription => 'Parapëlqe pistat me përshkrim audio';

  @override
  String get preferAudioDescriptionDescription =>
      'Parapëlqe pistat me përshkrim audio para pistave normale.';

  @override
  String get autoServerDefault => 'Auto (Serveri i parazgjedhur)';

  @override
  String get english => 'anglisht';

  @override
  String get spanish => 'spanjisht';

  @override
  String get french => 'frëngjisht';

  @override
  String get german => 'gjermanisht';

  @override
  String get italian => 'italisht';

  @override
  String get portuguese => 'portugeze';

  @override
  String get japanese => 'japoneze';

  @override
  String get korean => 'koreane';

  @override
  String get chinese => 'kineze';

  @override
  String get russian => 'ruse';

  @override
  String get arabic => 'arabisht';

  @override
  String get hindi => 'Hindisht';

  @override
  String get dutch => 'holandeze';

  @override
  String get swedish => 'suedeze';

  @override
  String get norwegian => 'norvegjeze';

  @override
  String get danish => 'daneze';

  @override
  String get finnish => 'finlandez';

  @override
  String get polish => 'polonisht';

  @override
  String get ac3Passthrough => 'Kalim i drejtpërdrejtë AC3';

  @override
  String get dtsPassthrough => 'Kalimi DTS';

  @override
  String get trueHdSupport => 'Mbështetje TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream audio DTS vetëm në AVR; kërkon mbështetjen e marrësit dhe gjurmën e burimit DTS';

  @override
  String get settingsAudioFallbackCodec => 'Kodeku rezervë i audios';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Zgjidh formatin e synuar për të transkoduar audion shumëkanalëshe kur transmetimi burimor nuk mund të luhet drejtpërdrejt ose të kalojë i papërpunuar.';

  @override
  String get transcodeAudioCodecs => 'Kodekët e audios për transkodim';

  @override
  String get transcodeAudioCodecsDescription =>
      'Serveri konverton audion në këto formate në vend që ta dërgojë ashtu siç është.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Zbulim automatik\n(Rekomandohet)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Parazgjedhur)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Vetëm stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Efikas)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Pa humbje)';

  @override
  String get settingsMaxAudioChannels => 'Kanalet maksimale audio';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Konfiguro kanalet maksimale të sistemit tuaj audio. Transmetimet shumëkanalëshe që e tejkalojnë këtë kufi do të përzihen poshtë ose do të transkodohen.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Zbulim automatik\n(Parazgjedhja e harduerit)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Rrethues';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kuadrafonik';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Rrethues';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Rrethues';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Rrethues';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Rrethues';

  @override
  String get settingsAudioPassthroughAdvanced =>
      'Kalim i drejtpërdrejtë (I avancuar)';

  @override
  String get settingsAudioCodecPassthrough =>
      'Kalim i drejtpërdrejtë i kodekut';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Aktivizo vetëm formatet që mbështet AVR-ja ose pajisja juaj HDMI.';

  @override
  String get settingsAudioEac3Passthrough => 'Kalim i drejtpërdrejtë EAC3';

  @override
  String get settingsAudioDtsCorePassthrough =>
      'Kalim i drejtpërdrejtë DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough =>
      'Kalim i drejtpërdrejtë DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'Kalim i drejtpërdrejtë';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Si arrin tingulli rrethues i kompresuar në televizorin ose marrësin tuaj.';

  @override
  String get settingsAudioDelayDecoded => 'Vonesa e audios (e dekoduar)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Zbatohet për çdo video kur kjo pajisje dekodon audion. Vlera negative e luan zërin më herët.';

  @override
  String get settingsAudioDelayPassthrough =>
      'Vonesa e audios (kalim i drejtpërdrejtë)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Zbatohet për çdo video kur audioja kalon drejtpërdrejt te televizori ose marrësi juaj. Vlera negative e luan zërin më herët.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Çaktivizuar (dekodohet gjithmonë në këtë pajisje)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automatik (sipas mbështetjes së zbuluar të pajisjes)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manual (zgjidhni formatet më poshtë)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Pajisja juaj Apple vendos vetë se cili sinjal audio arrin pa ndryshime te marrësi juaj. DTS dhe TrueHD dekodohen gjithmonë fillimisht në pajisje.';

  @override
  String get settingsAudioPassthroughOutput =>
      'Dalja e kalimit të drejtpërdrejtë';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Paketuesi i rrjedhës së biteve për lidhjen HDMI. Provoni paketuesin e aplikacionit nëse kalimi i drejtpërdrejtë është pa zë ose me ndërprerje në këtë pajisje.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automatik, paketuesi i sistemit (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Paketuesi i aplikacionit (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Aplikacioni (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Paketuesi i aplikacionit vetëm për TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Aplikacioni (vetëm TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Funksionon me shumicën e televizorëve dhe marrësve. Filloni këtu.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Provoni këtë nëse kalimi i drejtpërdrejtë është pa zë ose me ndërprerje me opsionin Automatik.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Provoni këtë nëse TrueHD luhet pa Atmos me opsionin Automatik, por formatet e tjera nuk nisin me paketuesin e aplikacionit.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Dekodo kalimin e drejtpërdrejtë pa zë';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Nëse dalja nuk mund ta luajë një pistë me kalim të drejtpërdrejtë dhe mbetet pa zë, dekodojeni në këtë pajisje.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Përzien të gjithë audion e dekoduar në dy kanale.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Kalim i drejtpërdrejtë E-AC-3, përfshirë Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Kalim i drejtpërdrejtë DTS-HD, përfshirë DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Kalim i drejtpërdrejtë TrueHD, përfshirë Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'Kalim i drejtpërdrejtë TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'Aftësitë audio të zbuluara';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Ende nuk ofrohet asnjë fotografi e aftësive në kohë ekzekutimi.';

  @override
  String get settingsAudioRouteLabel => 'Rruga';

  @override
  String get settingsAudioDecodeLabel => 'Dekodimi';

  @override
  String get settingsAudioPassthroughLabel => 'Kalim i drejtpërdrejtë';

  @override
  String get settingsAudioHdRoute => 'Rrugë audio HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Altoparlant';

  @override
  String get settingsAudioRouteHeadphones => 'Kufje';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kanale PCM';
  }

  @override
  String get nightMode => 'Modaliteti i natës';

  @override
  String get compressDynamicRange => 'Kompresoni diapazonin dinamik';

  @override
  String get advancedMpv => 'mpv i avancuar';

  @override
  String get enableCustomMpvConf => 'Aktivizo mpv.conf të personalizuar';

  @override
  String get applyMpvConfBeforePlayback =>
      'Aplikoni një mpv.conf të specifikuar nga përdoruesi përpara se të fillojë riprodhimi';

  @override
  String get unsafeAdvancedMpvOptions =>
      'Opsione të pasigurta të avancuara mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Lejo një grup më të gjerë opsionesh mpv. Mund të prishë sjelljen e riprodhimit.';

  @override
  String get hardwareDecoding => 'Dekodimi i harduerit';

  @override
  String get hardwareDecodingSubtitle =>
      'Mund të përmirësojë performancën, por mund të shkaktojë probleme me riprodhimin në disa pajisje.';

  @override
  String get nextUpAndQueuing => 'Next Up & Quueing';

  @override
  String get nextUpDisplay => 'Shfaqja e radhës';

  @override
  String get extended => 'Zgjeruar';

  @override
  String get minimal => 'Minimale';

  @override
  String get nextUpTimeout => 'Kohëzgjatja e radhës';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Radha e mediave';

  @override
  String get autoQueueNextEpisodes => 'Radhë automatikisht episodet e ardhshme';

  @override
  String get stillWatchingPrompt => 'Ende duke parë Promptin';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Pas $episodes episodesh / $hours orësh';
  }

  @override
  String get resumeAndSkip => 'Rifillo & Kapërce';

  @override
  String get resumeRewind => 'Rifillo Rewind';

  @override
  String get unpauseRewind => 'Hiq pauzën e kthimit prapa';

  @override
  String get fiveSeconds => '5 sekonda';

  @override
  String get tenSeconds => '10 sekonda';

  @override
  String get fifteenSeconds => '15 sekonda';

  @override
  String get thirtySeconds => '30 sekonda';

  @override
  String get skipBackLength => 'Kapërceni gjatësinë e pasme';

  @override
  String get skipForwardLength => 'Kapërceni gjatësinë përpara';

  @override
  String get customMpvConfPath => 'Shtegu i personalizuar mpv.conf';

  @override
  String get notSetMpvConf =>
      'Nuk është vendosur. Moonfin do të provojë një mpv.conf të paracaktuar në dosjet e aplikacioneve/të dhënave.';

  @override
  String get selectMpvConf => 'Zgjidhni mpv.conf';

  @override
  String get pathToMpvConf => '/rruga/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Cilësimet e stilit (madhësia, ngjyra, zhvendosja) zbatohen për titrat e bazuara në tekst (SRT, VTT, TTML). Titrat ASS/SSA përdorin stilin e tyre të integruar, përveç nëse \"ASS/SSA Direct Play\" është i çaktivizuar. Titrat bitmap (PGS, DVB, VobSub) nuk mund të ristimulohen.';

  @override
  String get defaultSubtitleLanguage => 'Gjuha e parazgjedhur e titrave';

  @override
  String get subtitleDownloadLanguages => 'Gjuhët e shkarkimit të titrave';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Gjuhët për të kërkuar gjatë shkarkimit të titrave, deri në 5. Opsioni Automatik kërkon një gjuhë të zgjedhur nga gjuha juaj e parazgjedhur e titrave ose nga videoja.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Gjuha e preferuar dytësore e titrave';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Shfaq një pistë të dytë titrash njëkohësisht. Menuja e titrave do të kërkojë më pas fillimisht pistën parësore ose dytësore';

  @override
  String get defaultToNoSubtitles => 'Parazgjedhja është pa titra';

  @override
  String get turnOffSubtitlesByDefault => 'Çaktivizo titrat si parazgjedhje';

  @override
  String get subtitleSize => 'Madhësia e titrave';

  @override
  String get primarySubtitleSlot => 'Pista kryesore';

  @override
  String get secondarySubtitleSlot => 'Pista dytësore';

  @override
  String get secondarySubtitleTrack => 'Titrat dytësorë';

  @override
  String get secondaryDelayAdjustment => 'Rregullimi i vonesës dytësore';

  @override
  String decreaseValue(String setting) {
    return 'Zvogëlo $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Rrit $setting';
  }

  @override
  String get textFillColor => 'Ngjyra e mbushjes së tekstit';

  @override
  String get backgroundColor => 'Ngjyra e sfondit';

  @override
  String get textStrokeColor => 'Ngjyra e goditjes së tekstit';

  @override
  String get subtitleCustomization => 'Përshtatja e titrave';

  @override
  String get subtitleCustomizationDescription => 'Personalizo pamjen e titrave';

  @override
  String get subtitleMode => 'Modaliteti i titrave';

  @override
  String get subtitleModeFlagged => 'Të shënuara';

  @override
  String get subtitleModeAlways => 'Gjithmonë';

  @override
  String get subtitleModeForeign => 'Të huaja';

  @override
  String get subtitleModeForced => 'Të detyruara';

  @override
  String get subtitleModeFlaggedDescription =>
      'Luan pistat që janë shënuar brenda metadatave të skedarit media si \"të parazgjedhura\" ose \"të detyruara\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Ngarkon dhe shfaq automatikisht titrat sa herë që fillon një video.';

  @override
  String get subtitleModeForeignDescription =>
      'Aktivizon automatikisht titrat nëse pista audio e parazgjedhur është në një gjuhë të huaj.';

  @override
  String get subtitleModeForcedDescription =>
      'Ngarkon vetëm titrat e etiketuara shprehimisht me shenjën e metadatave \"të detyruara\".';

  @override
  String get subtitleModeNoneDescription =>
      'Çaktivizon plotësisht ngarkimin automatik të titrave.';

  @override
  String get fallbackSubtitleLanguage => 'Gjuha rezervë e titrave';

  @override
  String get subtitleStream => 'Transmetimi i titrave';

  @override
  String get subtitlePreviewText =>
      'Dhelpra e shpejtë kafe kërcen mbi qenin dembel';

  @override
  String get verticalOffset => 'Kompensimi vertikal';

  @override
  String get pgsDirectPlay => 'PGS Play Direct';

  @override
  String get directPlayPgsSubtitles => 'Luaj direkt titra PGS';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Play Direct';

  @override
  String get directPlayAssSsaSubtitles => 'Luaj direkt titrat ASS/SSA';

  @override
  String get white => 'E bardha';

  @override
  String get black => 'E zezë';

  @override
  String get yellow => 'E verdha';

  @override
  String get green => 'E gjelbër';

  @override
  String get cyan => 'Cian';

  @override
  String get red => 'E kuqe';

  @override
  String get transparent => 'Transparente';

  @override
  String get semiTransparentBlack => 'E zezë gjysmë transparente';

  @override
  String get semiTransparentWhite => 'E bardhë gjysmë e tejdukshme';

  @override
  String get lightGray => 'Gri e çelët';

  @override
  String get darkGray => 'Gri e errët';

  @override
  String get blue => 'Blu';

  @override
  String get magenta => 'Magjentë';

  @override
  String get global => 'globale';

  @override
  String get desktop => 'Desktop';

  @override
  String get mobile => 'Celular';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'U ngarkuan cilësimet e profilit $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Ngarkimi i cilësimeve të profilit $profile dështoi.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Cilësimet lokale u sinkronizuan me profilin $profile.';
  }

  @override
  String get syncing => 'Po sinkronizohet...';

  @override
  String resetProfileTitle(String profile) {
    return 'Të rivendoset $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Kjo fshin profilin $profile nga serveri dhe rikthen çdo cilësim të sinkronizuar në këtë pajisje në vlerën e parazgjedhur.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Kjo fshin çdo profil të ruajtur nga serveri dhe rikthen çdo cilësim të sinkronizuar në këtë pajisje në vlerën e parazgjedhur.';

  @override
  String profileReset(String profile) {
    return 'Profili $profile u rivendos në vlerat e parazgjedhura.';
  }

  @override
  String get resetRatingsTitle => 'Të rivendosen vlerësimet?';

  @override
  String get resetRatingsDescription =>
      'Kjo rikthen çdo cilësim të vlerësimeve në vlerën e parazgjedhur, përfshirë burimet që shfaqen dhe renditjen e tyre.';

  @override
  String get ratingsReset =>
      'Vlerësimet u rivendosën në vlerat e parazgjedhura.';

  @override
  String failedToResetProfile(String profile) {
    return 'Rivendosja e profilit $profile dështoi.';
  }

  @override
  String get profileSyncHidden => 'Sinkronizimi i profilit është i fshehur';

  @override
  String get enablePluginSyncDescription =>
      'Aktivizo Sinkronizimin e Shtojcave të Serverit në cilësimet e shtojcave për të shfaqur kontrollet e profilit këtu.';

  @override
  String get quality => 'Cilësia';

  @override
  String get defaultDownloadQuality => 'Cilësia e parazgjedhur e shkarkimit';

  @override
  String get network => 'Rrjeti';

  @override
  String get wifiOnlyDownloads => 'Shkarkime vetëm me WiFi';

  @override
  String get tvOfflineDownloads => 'Aktivizo shkarkimet jashtë linje';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Shfaq veprimet e shkarkimit në faqet e titujve';

  @override
  String get reportDownloadsActivity => 'Shfaq shkarkimet në server';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Lejo administratorin e serverit të shohë shkarkimet tuaja të transkoduara në panel';

  @override
  String get onlyDownloadOnWifi => 'Shkarkoni vetëm kur lidheni me WiFi';

  @override
  String get storage => 'Magazinimi';

  @override
  String get storageUsed => 'Magazinimi i përdorur';

  @override
  String get manage => 'Menaxhoni';

  @override
  String get calculating => 'Po llogaritet...';

  @override
  String get downloadLocation => 'Vendndodhja e shkarkimit';

  @override
  String get defaultLabel => 'E paracaktuar';

  @override
  String get sdCard => 'Karta SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android e lejon Moonfin të shkruajë vetëm në dosjet e veta dhe kjo pajisje nuk ka hapësirë ruajtjeje të lëvizshme. Aktivizoni “Ruaj në dosjen e shkarkimeve” më sipër për t\'i ruajtur shkarkimet në një vend ku mund të kenë qasje edhe aplikacionet e tjera.';

  @override
  String get saveToDownloadsFolder => 'Ruaje në dosjen Shkarkime';

  @override
  String get downloadsVisibleToOtherApps =>
      'Shkarkime/Moonfin — i dukshëm për aplikacionet e tjera';

  @override
  String get dangerZone => 'Zona e rrezikut';

  @override
  String get clearAllDownloads => 'Pastro të gjitha shkarkimet';

  @override
  String get original => 'Origjinale';

  @override
  String get changeDownloadLocation => 'Ndrysho vendndodhjen e shkarkimit';

  @override
  String get changeDownloadLocationDescription =>
      'Shkarkimet e reja do të ruhen në dosjen e zgjedhur. Shkarkimet ekzistuese do të mbeten në vendndodhjen e tyre aktuale dhe mund të menaxhohen nga cilësimet e hapësirës ruajtëse.';

  @override
  String get confirm => 'Konfirmo';

  @override
  String get cannotWriteToFolder =>
      'Nuk mund të shkruhet në dosjen e zgjedhur. Ju lutemi zgjidhni një vendndodhje tjetër ose jepni lejet e ruajtjes.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Të ruhet në dosjen \"Shkarkime\"?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Media e shkarkuar do të ruhet te Shkarkimet/Moonfin në pajisjen tuaj. Këta skedarë do të jenë të dukshëm për aplikacionet e tjera, si p.sh. galeria ose luajtësi muzikor.\n\nShkarkimet ekzistuese do të mbeten në vendndodhjen e tyre aktuale.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transkodim: koha e mbetur e padisponueshme';

  @override
  String get enable => 'Aktivizo';

  @override
  String get clearAllDownloadsWarning =>
      'Kjo do të fshijë të gjitha mediat e shkarkuara dhe nuk mund të zhbëhet.';

  @override
  String get clearAll => 'Pastro të gjitha';

  @override
  String get navigationStyle => 'Stili i lundrimit';

  @override
  String get topBar => 'Shiriti i sipërm';

  @override
  String get leftSidebar => 'Shiriti anësor i majtë';

  @override
  String get showShuffleButton => 'Shfaq butonin e përzierjes';

  @override
  String get showGenresButton => 'Butoni i shfaqjes së zhanreve';

  @override
  String get showFavoritesButton => 'Shfaq butonin e të preferuarave';

  @override
  String get showLiveTvButton => 'Shfaq butonin TV drejtpërdrejt';

  @override
  String get showDownloadsButton => 'Shfaq butonin e shkarkimeve';

  @override
  String get showLibrariesInButton => 'Shfaq bibliotekat në shiritin e veglave';

  @override
  String get showLibrariesIndividually => 'Shfaq bibliotekat veçmas';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Shfaq çdo bibliotekë si buton të veçantë në shiritin e navigimit në vend të menysë Bibliotekat';

  @override
  String get navbarAlwaysExpanded =>
      'Shfaq gjithmonë etiketat e shiritit të navigimit';

  @override
  String get showSeerrButton => 'Shfaq butonin Seerr';

  @override
  String get navbarOpacity => 'Opaciteti i Navbarit';

  @override
  String get navbarColor => 'Ngjyra e shiritit të navigimit';

  @override
  String get mediaBarOverlayColor => 'Ngjyra e mbivendosjes';

  @override
  String get mediaBarOverlayOpacity => 'Opaciteti i mbivendosjes';

  @override
  String get gray => 'Gri';

  @override
  String get darkBlue => 'Blu e errët';

  @override
  String get purple => 'Vjollcë';

  @override
  String get teal => 'Gurkali';

  @override
  String get navy => 'Marina';

  @override
  String get charcoal => 'qymyr druri';

  @override
  String get brown => 'Kafe';

  @override
  String get darkRed => 'E kuqe e errët';

  @override
  String get darkGreen => 'Jeshile e errët';

  @override
  String get slate => 'Rrasë';

  @override
  String get indigo => 'Lejla';

  @override
  String get libraryDisplay => 'Ekrani i bibliotekës';

  @override
  String get posterLabel => 'Poster';

  @override
  String get thumbnailLabel => 'Miniatura';

  @override
  String get bannerLabel => 'Baner';

  @override
  String get overridePerLibrarySettings => 'Anuloni cilësimet për bibliotekë';

  @override
  String get applyImageTypeToAllLibraries =>
      'Aplikoni llojin e imazhit në të gjitha bibliotekat';

  @override
  String get multiServerLibraries => 'Bibliotekat me shumë serverë';

  @override
  String get showLibrariesFromAllServers =>
      'Shfaq bibliotekat nga të gjithë serverët e lidhur';

  @override
  String get mergeLibrariesByType =>
      'Bashko bibliotekat e filmave dhe serialeve';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Kur bibliotekat me shumë serverë janë aktivizuar, shfaq një bibliotekë Filmat dhe një bibliotekë Serialet për të gjithë serverët. Një titull që ndodhet në disa serverë renditet një herë.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Në $count serverë',
      one: 'Në $count server',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Nuk u ndryshua në $servers';
  }

  @override
  String get recentlyAddedAndReleased =>
      'Të shtuara dhe të publikuara së fundmi';

  @override
  String get hideWatchedInRecentRows => 'Fshih të shikuarat';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Fsheh përmbajtjen e shikuar nga rreshtat Të shtuara së fundmi dhe Të publikuara së fundmi të Kreut.';

  @override
  String get mergeRecentRowsByType => 'Bashko rreshtat e fundit sipas llojit';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Bashkon bibliotekat e veçanta të të njëjtit lloj për rreshtat e Kreut \"Të shtuara së fundmi\" dhe \"Të publikuara së fundmi\".';

  @override
  String get libraryView => 'Pamja e bibliotekës';

  @override
  String get libraryStyle => 'Stili i bibliotekës së videove';

  @override
  String get libraryStyleDescription =>
      'Klasik është pjesa e sipërme origjinale me butona me ikona. Modern vendos kërkimin dhe butonat me etiketë për renditje, grupim dhe filtrim në një shirit të vetëm. I ankoruar i zhvendos kontrollet dhe shkronjat në një panel anësor.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Klasik është pjesa e sipërme origjinale me butona me ikona. Modern shton etiketa me emërtim për renditje, grupim dhe filtrim nën fushën e kërkimit. I ankoruar i mban kontrollet në një shirit në fund të ekranit.';

  @override
  String get libraryStyleClassic => 'Klasik';

  @override
  String get libraryStyleModern => 'Moderne';

  @override
  String get libraryStyleDocked => 'E fiksuar';

  @override
  String get bookLibraryStyle => 'Stili i bibliotekës së librave';

  @override
  String get bookLibraryStyleDescription =>
      'Klasik shfaq raftet origjinale nën një titull të veçuar. Salla e leximit hapet me atë që po lexoni në karta të mëdha. Libraria shfleton të gjithë bibliotekën në një rrjetë.';

  @override
  String get bookLibraryStyleClassic => 'Klasik';

  @override
  String get bookLibraryStyleReadingRoom => 'Salla e leximit';

  @override
  String get bookLibraryStyleBookstore => 'Libraria';

  @override
  String get musicLibraryStyle => 'Stili i bibliotekës muzikore';

  @override
  String get musicLibraryStyleDescription =>
      'Klasik shfaq rreshtat origjinalë nën kartën \"Vazhdoni dëgjimin\". Qasje e shpejtë nis me një rrjetë të albumeve dhe listave tuaja të fundit të luajtjes. Gjithëpërfshirës hapet me albumin që po dëgjoni.';

  @override
  String get musicLibraryStyleClassic => 'Klasik';

  @override
  String get musicLibraryStyleQuickAccess => 'Qasje e shpejtë';

  @override
  String get musicLibraryStyleImmersive => 'Përfshirës';

  @override
  String get jumpBackIn => 'Vazhdo dëgjimin';

  @override
  String get yourPlaylists => 'Listat tuaja të luajtjes';

  @override
  String get fromThisAlbum => 'Nga ky album';

  @override
  String get searchMusic => 'Kërko muzikë';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seri',
      one: '1 seri',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count në vazhdim';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Shfleto të gjithë $count titujt',
      one: 'Shfleto 1 titull',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Kërko libra';

  @override
  String get libraryShowLabel => 'Shfaq';

  @override
  String get libraryAToZ => 'Nga A në Z';

  @override
  String get libraryJumpToLetter => 'Kalo te shkronja';

  @override
  String get groupItemsIntoCollections => 'Grupo artikujt në koleksione';

  @override
  String get hideCollectionAssociatedItems =>
      'Fshih artikujt e bibliotekës të lidhur me koleksionin gjatë shfletimit të bibliotekave';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Njoftim për grupimin e bibliotekës';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Për të përdorur këtë cilësim, sigurohuni që cilësimet e bibliotekës \"Grupo filmat në koleksione\" dhe/ose \"Grupo serialet në koleksione\" të jenë aktivizuar te cilësimet e Shfaqjes së bibliotekës tuaj në serverin tuaj Jellyfin ose Emby.';

  @override
  String get libraryVisibility => 'Dukshmëria e Bibliotekës';

  @override
  String get libraryVisibilityDescription =>
      'Ndrysho dukshmërinë e faqes kryesore për bibliotekë. Rinisni Moonfin që ndryshimet të hyjnë në fuqi.';

  @override
  String get showInNavigation => 'Shfaq në navigacion';

  @override
  String get showInLatestMedia => 'Shfaq në mediat e fundit';

  @override
  String get libraryOrder => 'Renditja e bibliotekave';

  @override
  String get libraryOrderSubtitle => 'Zgjidhni renditjen e bibliotekave tuaja';

  @override
  String get libraryOrderDescription =>
      'Bibliotekat tuaja shfaqen në këtë rend te Mediat e mia, rreshtat e shtuar së fundmi dhe shiriti i navigimit. Renditja ruhet në llogarinë tuaj të serverit, kështu që e përdorin edhe aplikacionet e tjera ku hyni.';

  @override
  String get libraryOrderTvHint =>
      'Shtypni majtas ose djathtas për të lëvizur bibliotekën e theksuar.';

  @override
  String get libraryOrderSaveFailed =>
      'Renditja e bibliotekave nuk u ruajt dot';

  @override
  String get sourceLibraries => 'Bibliotekat burimore';

  @override
  String get sourceCollections => 'Koleksionet e Burimeve';

  @override
  String get excludedGenres => 'Zhanret e përjashtuara';

  @override
  String get selectAll => 'Zgjidhni Të gjitha';

  @override
  String itemsSelected(int count) {
    return '$count të zgjedhur';
  }

  @override
  String get mediaBar => 'Bar Media';

  @override
  String get mediaSources => 'Burimet e Medias';

  @override
  String get behavior => 'Sjellja';

  @override
  String get seconds => 'sekonda';

  @override
  String get mediaBarMode => 'Stili i shiritit mediatik';

  @override
  String get mediaBarModeDescription =>
      'Zgjidhni midis stileve të ndryshme të shiritit të medias ose çaktivizoni shiritin e medias';

  @override
  String get peekHomeRows => 'Shfaq pjesërisht rreshtat e Kreut';

  @override
  String get peekHomeRowsDescription =>
      'Shfaq gjysmën e sipërme të rreshtit të parë përgjatë skajit të poshtëm të shiritit të medias';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Fikur';

  @override
  String get mediaBarModeBookshelf => 'Raft librash';

  @override
  String get mediaBarModeGallery => 'Galeria';

  @override
  String get mediaBarModeBanner => 'Baner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Aktivizo shiritin e medias';

  @override
  String get showFeaturedContentSlideshow =>
      'Shfaq paraqitjen e përmbajtjes së veçuar në shtëpi';

  @override
  String get contentType => 'Lloji i përmbajtjes';

  @override
  String get mediaBarSourceType => 'Burimi';

  @override
  String get mediaBarSourceRandom => 'Të rastësishme';

  @override
  String get mediaBarSortOrder => 'Radha e renditjes';

  @override
  String get mediaBarSortOrderDescription =>
      'Renditja sipas së cilës shfaqen pamjet e zgjedhura të shiritit të medias';

  @override
  String get mediaBarSortDefault => 'Parazgjedhja e burimit';

  @override
  String get mediaBarSortRandom => 'Të rastësishme';

  @override
  String get mediaBarSortDateAddedNewest =>
      'Data e shtimit (Më të rejat në fillim)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Data e shtimit (Më të vjetrat në fillim)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Data e publikimit (më të rejat në krye)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Data e publikimit (më të vjetrat në krye)';

  @override
  String get mediaBarNewReleaseBanner => 'Baneri i publikimeve të reja';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Sa kohë pas transmetimit një episod konsiderohet ende i ri.';

  @override
  String get mediaBarNewSeries => 'Serial i ri';

  @override
  String get mediaBarNewSeason => 'Sezon i ri';

  @override
  String get mediaBarNewEpisode => 'Episod i ri';

  @override
  String get mediaBarNewEpisodes => 'Episode të reja';

  @override
  String get mediaBarNewMovie => 'Film i ri';

  @override
  String get mediaBarNewReleasesSection => 'Publikime të reja';

  @override
  String get mediaBarSourceNewReleasesAll => 'Publikime të reja';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Shëno serialet, sezonet, episodet dhe filmat e rinj.';

  @override
  String get mediaBarNewReleaseKinds => 'Etiketat';

  @override
  String get mediaBarNewEpisodeDays => 'Periudha për episodet e reja';

  @override
  String get mediaBarNewMovieDays => 'Periudha për filmat e rinj';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Sa gjatë qëndron i ri një film pas publikimit. Filmat e kinemasë shpesh arrijnë në serverë pak kohë pas daljes së tyre, ndaj jepini një periudhë më të gjatë se për episodet.';

  @override
  String get mediaBarNewMovieDetail => 'Shfaq sloganin';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Nën etiketën “Film i ri”, shfaq sloganin e filmit. Nëse nuk ka, etiketa mbetet e vetme.';

  @override
  String get mediaBarFollowedFirst => 'Serialet e ndjekura të parat';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Serialet që keni nisur ose shënuar si të preferuara dalin të parat.';

  @override
  String get moviesAndTvShows => 'Filma dhe shfaqje televizive';

  @override
  String get moviesOnly => 'Vetëm filma';

  @override
  String get tvShowsOnly => 'Vetëm shfaqje televizive';

  @override
  String get itemCount => 'Numri i artikujve';

  @override
  String get noneSelected => 'Asnjë i zgjedhur';

  @override
  String get noneExcluded => 'Asnjë i përjashtuar';

  @override
  String get autoAdvance => 'Përparimi automatik';

  @override
  String get autoAdvanceSlides => 'Kaloni automatikisht te rrëshqitja tjetër';

  @override
  String get autoAdvanceInterval => 'Intervali i avancimit automatik';

  @override
  String get trailerPreview => 'Pamja paraprake e trailerit';

  @override
  String get autoPlayTrailers =>
      'Luaj automatikisht rimorkio në shiritin e medias pas 3 sekondash';

  @override
  String get trailerAudio => 'Audioja e trailerit';

  @override
  String get enableTrailerAudio =>
      'Aktivizo audion për trailerët në shiritin e medias';

  @override
  String get trailerVolume => 'Volumi i trajlerëve';

  @override
  String get trailerVolumeDescription =>
      'Volumi me të cilin luhen trajlerët në shiritin e mediave';

  @override
  String get trailerCaptions => 'Titrat e trajlerit';

  @override
  String get trailerCaptionsDescription =>
      'Shfaq titrat në trajlerët e YouTube';

  @override
  String get episodePreview => 'Pamja paraprake e episodit';

  @override
  String get mediaPreview => 'Paraafishimi i medias';

  @override
  String get episodePreviewDescription =>
      'Luaj një pamje paraprake prej 30 sekondash në kartat e fokusuara, të pezulluara ose të shtypura gjatë';

  @override
  String get mediaPreviewDescription =>
      'Luaj një pamje paraprake prej 30 sekondash në kartat e fokusuara, të pezulluara ose të shtypura gjatë';

  @override
  String get previewAudio => 'Parashikimi i audios';

  @override
  String get enablePreviewAudio =>
      'Aktivizo audion për pamjet paraprake të trailerit dhe episodit';

  @override
  String get previewVolume => 'Volumi i parapamjes';

  @override
  String get previewVolumeDescription =>
      'Niveli i zërit të parapamjeve të medias në kartela';

  @override
  String get latestMedia => 'Mediat e fundit';

  @override
  String get recentlyReleased => 'Lëshuar së fundi';

  @override
  String get recentlyReleasedSeriesType =>
      'Renditja e serialeve të publikuara së fundmi';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Renditni rreshtat e serialeve të publikuara së fundmi në ekranin Kreu sipas datës së transmetimit të serialit, sezonit të fundit ose episodit të fundit';

  @override
  String get myMedia => 'Media ime';

  @override
  String get myMediaSmall => 'Media ime (e vogël)';

  @override
  String get continueWatching => 'Vazhdo Shikimi';

  @override
  String get resumeAudio => 'Rifillo Audio';

  @override
  String get resumeBooks => 'Librat e rinisë';

  @override
  String get activeRecordings => 'Regjistrimet aktive';

  @override
  String get playlists => 'Listat e luajtjes';

  @override
  String get liveTV => 'TV drejtpërdrejt';

  @override
  String get favoriteChannels => 'Kanalet e preferuara';

  @override
  String get resetToDefaults => 'Rivendos në standardet';

  @override
  String get homeRowPosterSize => 'Madhësia e posterit të rreshtit të shtëpisë';

  @override
  String get configureImageTypeForEachRow =>
      'Konfiguro llojin e imazhit për çdo rresht bazë të aktivizuar';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Bashkoni Vazhdo shikimin dhe Më pas';

  @override
  String get combineBothRows =>
      'Kombinoni të dy rreshtat në një seksion të vetëm shtëpiak';

  @override
  String get continueWatchingDefaultAction => 'Veprimi i parazgjedhur';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Çfarë ndodh kur zgjidhni një element nga «Vazhdo shikimin» ose «Në vijim»';

  @override
  String get goToDetailsScreen => 'Shko te detajet';

  @override
  String get playImmediately => 'Luaj menjëherë';

  @override
  String get nextUpMaxDays => 'Maksimumi i ditëve te \"Në vijim\"';

  @override
  String get nextUpMaxDaysDescription =>
      'Sa kohë qëndron një serial te «Në vijim» pasi e keni shikuar për herë të fundit';

  @override
  String daysValue(int days) {
    return '$days ditë';
  }

  @override
  String get fullScreenRows => 'Rreshtat e zgjeruar të kreut';

  @override
  String get fullScreenRowsDescription =>
      'Kufizo rreshtat e kreut në 1 rresht për ekran';

  @override
  String get homeRowsPadding => 'Hapësira e rreshtave';

  @override
  String get homeRowsPaddingDescription =>
      'Personalizoni hapësirën mes rreshtave të Kreut';

  @override
  String get homeRowsPaddingClassic => 'Hapësira e rreshtave klasikë';

  @override
  String get homeRowsPaddingModern => 'Hapësira e rreshtave modernë';

  @override
  String get homeRowsGenresAndStudios => 'Zhanret dhe studiot';

  @override
  String get homeRowsExternalLists => 'Lista të jashtme';

  @override
  String get homeRowsStreamingServices => 'Shërbimet e transmetimit';

  @override
  String get perRowSettings => 'Cilësimet për rresht';

  @override
  String get autoLogin => 'Hyrja automatike';

  @override
  String get lastUser => 'Përdoruesi i fundit';

  @override
  String get currentUser => 'Përdoruesi aktual';

  @override
  String get alwaysAuthenticate => 'Autentifiko gjithmonë';

  @override
  String get requirePasswordWithToken =>
      'Kërkoni fjalëkalim edhe me token të ruajtur';

  @override
  String get confirmExit => 'Konfirmo Daljen';

  @override
  String get showConfirmationBeforeExiting =>
      'Shfaq konfirmimin përpara se të dalësh';

  @override
  String get blockContentWithRatings =>
      'Blloko përmbajtjen me vlerësimet e mëposhtme:';

  @override
  String get noContentRatingsFound =>
      'Ende nuk u gjet asnjë vlerësim i përmbajtjes në këtë server.';

  @override
  String get couldNotLoadServerRatings =>
      'Vlerësimet e serverit nuk mund të ngarkoheshin. Po shfaqen vetëm vlerësimet e ruajtura.';

  @override
  String get couldNotRefreshRatings =>
      'Vlerësimet nuk mund të rifreskoheshin nga serveri. Po shfaqen vlerësimet e ruajtura.';

  @override
  String get enablePinCode => 'Aktivizo kodin PIN';

  @override
  String get pinSynced => 'PIN i sinkronizuar';

  @override
  String get pinResetFailed =>
      'PIN-i në server nuk mund të fshihej. Nëse është ende i vendosur, kërkojini administratorit të serverit ta heqë.';

  @override
  String get requirePinToAccess =>
      'Kërkoni një PIN për të hyrë në llogarinë tuaj';

  @override
  String get changePin => 'Ndrysho PIN-in';

  @override
  String get setNewPinCode => 'Vendosni një kod të ri PIN';

  @override
  String get removePin => 'Hiq kodin PIN';

  @override
  String get removePinProtection => 'Hiq mbrojtjen e kodit PIN';

  @override
  String get screensaver => 'Mbrojtësi i ekranit';

  @override
  String get inAppScreensaver => 'Mbrojtësi i ekranit brenda aplikacionit';

  @override
  String get enableBuiltInScreensaver =>
      'Aktivizo mbrojtësin e integruar të ekranit';

  @override
  String get mode => 'Modaliteti';

  @override
  String get libraryArt => 'Arti i Bibliotekës';

  @override
  String get logo => 'Logoja';

  @override
  String get clock => 'Ora';

  @override
  String get timeout => 'Kohëzgjatja';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Niveli i zbehjes';

  @override
  String get screensaverDuringAudio => 'Shfaq gjatë muzikës dhe librave audio';

  @override
  String get screensaverDuringAudioDescription =>
      'Lejoni që mbrojtësi i ekranit të nisë gjatë luajtjes së audios, që kopertina të mos mbetet në ekran për orë të tëra.';

  @override
  String get sleepAfterIdle => 'Lejo që TV-ja të kalojë në gjumë pas';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Mbyllni Moonfin pas kësaj kohe pa shtypur asnjë buton, që mbrojtësi i ekranit dhe kohëmatësi i gjumit të TV-së suaj të marrin kontrollin. Çdo gjë në pauzë ndalohet fillimisht, që të ruajë pikën e vazhdimit.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Pas kaq kohe pa shtypur asnjë buton, ekrani i kthehet mbrojtësit të ekranit dhe cilësimit të gjumit të pajisjes suaj Apple TV. Moonfin mbetet i hapur, kështu që vazhdoni pikërisht aty ku e latë.';

  @override
  String get maxAgeRating => 'Vlerësimi maksimal i moshës';

  @override
  String get any => 'Çdo';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Kërkoni vlerësim të moshës';

  @override
  String get onlyShowRatedContent => 'Shfaq vetëm përmbajtje të vlerësuara';

  @override
  String get displayClockDuringScreensaver =>
      'Shfaq orën gjatë ruajtjes së ekranit';

  @override
  String get clockModeStatic => 'Statik';

  @override
  String get clockModeBouncing => 'Kërcyes';

  @override
  String get screensaverGeneralSettings => 'Cilësimet e përgjithshme';

  @override
  String get screensaverVisualComponents => 'Komponentët vizualë';

  @override
  String get screensaverLibraryContent => 'Përmbajtja e bibliotekës';

  @override
  String get screensaverBackdrop => 'Sfondi';

  @override
  String get screensaverBackdropBlack => 'E zezë';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'I qetë';

  @override
  String get screensaverBackdropNeonPulse => 'Pulsi neoni';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Komponenti shtesë';

  @override
  String get screensaverComponentMoonfinLogo => 'Logoja e Moonfin';

  @override
  String get screensaverComponentRunner => 'Vrapuesi';

  @override
  String get screensaverComponentMovement => 'Lëvizja e komponentit';

  @override
  String get screensaverComponentPosition => 'Pozicioni i komponentit';

  @override
  String get screensaverComponentSize => 'Madhësia e komponentit';

  @override
  String get screensaverSourceLibrariesDefault => 'Të gjitha (parazgjedhje)';

  @override
  String get rottenTomatoesCritics => 'Domate të kalbura (Kritikë)';

  @override
  String get rottenTomatoesAudience => 'Domate të kalbura (Audiencë)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritike';

  @override
  String get metacriticUser => 'Metacritic (Përdorues)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Kuti letrash';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Vlerësimi i Komunitetit';

  @override
  String get ratings => 'Vlerësimet';

  @override
  String get additionalRatings => 'Vlerësime Shtesë';

  @override
  String get mdblistWatchingNow => 'Po shikohet në MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count po shikojnë';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users po shikojnë tani · $movies filma · $shows seriale';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users shikuan sot · $movies filma · $shows seriale';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Shfaq vlerësimet MDBList dhe TMDB';

  @override
  String get ratingLabels => 'Etiketat e vlerësimit';

  @override
  String get showLabelsNextToIcons =>
      'Shfaq etiketat pranë ikonave të vlerësimit';

  @override
  String get ratingBadges => 'Distinktivët e vlerësimit';

  @override
  String get showDecorativeBadges =>
      'Shfaq distinktivët dekorativë pas vlerësimeve';

  @override
  String get episodeRatings => 'Vlerësimet e Episodit';

  @override
  String get showRatingsOnEpisodes =>
      'Shfaq vlerësimet për episodet individuale';

  @override
  String get ratingSources => 'Burimet e vlerësimit';

  @override
  String get ratingSourcesDescription =>
      'Aktivizo dhe rirendit burimet e vlerësimit të shfaqura në të gjithë aplikacionin';

  @override
  String get pluginDetected => 'U zbulua shtojca';

  @override
  String get pluginNotDetected => 'Shtojca nuk u zbulua';

  @override
  String get pluginNotDetectedDescription =>
      'Shtojca e serverit nuk është zbuluar aktualisht. Cilësimet lokale përdorin ende vlerat e tyre të ruajtura ose parazgjedhjet e integruara.';

  @override
  String get moonbaseAddress => 'Adresa e Moonbase';

  @override
  String get pluginConnected => 'Lidhur';

  @override
  String pluginConnectedVersion(String version) {
    return 'Lidhur, versioni $version';
  }

  @override
  String get pluginSyncOn => 'Sinkronizimi aktiv';

  @override
  String get pluginSyncOff => 'Sinkronizimi joaktiv';

  @override
  String get syncProfileDescription =>
      'Kjo pajisje sinkronizohet me profilin që zgjidhni derisa të zgjidhni një tjetër.';

  @override
  String get profileAppliesEverywhere => 'Zbatohet kudo';

  @override
  String get profileOverridesGlobal => 'Zëvendëson cilësimet globale';

  @override
  String get profileThisDevice => 'Kjo pajisje';

  @override
  String get profileLoad => 'Ngarko';

  @override
  String get profileLoadSubtitle => 'Nga serveri në këtë pajisje';

  @override
  String get profileSaveSubtitle => 'Nga kjo pajisje te serveri';

  @override
  String resetNamedProfile(String profile) {
    return 'Rivendos profilin $profile';
  }

  @override
  String get recentRequests => 'Kërkesat e fundit';

  @override
  String get recentlyAdded => 'Shtuar së fundi';

  @override
  String get trending => 'Në trend';

  @override
  String get popularMovies => 'Filma të njohur';

  @override
  String get movieGenres => 'Zhanret e filmit';

  @override
  String get upcomingMovies => 'Filmat e ardhshëm';

  @override
  String get studios => 'Studiot';

  @override
  String get popularSeries => 'Seri e njohur';

  @override
  String get seriesGenres => 'Zhanret e serialeve';

  @override
  String get upcomingSeries => 'Seria e ardhshme';

  @override
  String get networks => 'Rrjetet';

  @override
  String get tags => 'Etiketat';

  @override
  String get genresAndTags => 'Zhanret dhe etiketat';

  @override
  String get seerrDiscoveryRows => 'Rreshtat e zbulimit Seerr';

  @override
  String get seerrDiscoverSliders => 'Rreshtat e zbulimit në Seerr';

  @override
  String get yourWatchlist => 'Lista juaj e shikimit';

  @override
  String get resetRowsToDefaults => 'Rivendosni rreshtat në parazgjedhje';

  @override
  String get enableSeerr => 'Aktivizo Seerr';

  @override
  String get showSeerrInNavigation =>
      'Shfaq Seerr në navigim (kërkon shtojcën e serverit)';

  @override
  String get seerrUnavailable =>
      'Nuk ofrohet sepse mbështetja për Seerr në shtojcën e serverit është e çaktivizuar.';

  @override
  String get nsfwFilter => 'Filtri NSFW';

  @override
  String get hideAdultContent => 'Fshih përmbajtjen për të rritur në rezultate';

  @override
  String get showMissingCollectionItems =>
      'Shfaq titujt që mungojnë në koleksion';

  @override
  String get showMissingCollectionItemsDesc =>
      'Përfshi elementet që mungojnë në faqet e koleksioneve';

  @override
  String get showSeerrAvailabilityBadges =>
      'Shfaq distinktivët e disponueshmërisë në Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Shfaq statusin e Seerr në posterët dhe sezonet në të gjithë aplikacionin';

  @override
  String get seerrBadgeStyle => 'Stili i distinktivit';

  @override
  String get seerrBadgeStyleDescription =>
      'Distinktivi vendos pikën e Seerr në një cep. Baneri e shfaq statusin përgjatë pjesës së sipërme të posterit.';

  @override
  String get seerrBadgeStyleBadge => 'Distinktivi';

  @override
  String get seerrNotificationsSection => 'Njoftimet';

  @override
  String get seerrNotifyNewRequestsTitle => 'Njoftime për kërkesa të reja';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Njoftomë kur dikush dërgon një kërkesë';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Përditësime të kërkesave';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Të miratuara, të refuzuara dhe të shtuara në bibliotekën tuaj';

  @override
  String get seerrNotifyIssuesTitle => 'Përditësime të problemeve';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Probleme të reja, përgjigje dhe zgjidhje';

  @override
  String get seerrNotifyNewMediaTitle => 'Media e re e shtuar';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Çdo gjë e re e shtuar në bibliotekën e serverit';

  @override
  String get seerrTestNotification => 'Dërgo njoftim prove';

  @override
  String get seerrTestNotificationDesc =>
      'Verifikoni dorëzimin e njoftimeve push brenda aplikacionit dhe në sfond';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pajisje',
      one: '1 pajisje',
    );
    return 'U dërgua në $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Njoftimi brenda aplikacionit u dërgua. Njoftimet push të serverit nuk janë aktivizuar.';

  @override
  String get seerrTestNotificationFailed =>
      'Njoftimi i provës nuk u dërgua dot';

  @override
  String get seerrPushServerStatus => 'Njoftimet push të serverit';

  @override
  String get seerrPushDeviceStatus => 'Njoftimet push të pajisjes';

  @override
  String get seerrPushDeviceRegistered => 'I regjistruar';

  @override
  String get seerrPushDeviceNotRegistered => 'I paregjistruar';

  @override
  String get notificationsTitle => 'Njoftimet';

  @override
  String get notificationsSettingsSubtitle =>
      'Sinjalizimet nga serveri juaj, orët e qeta dhe historiku';

  @override
  String get notificationsSeerrLink =>
      'Zgjidhni cilat sinjalizime për kërkesat, problemet dhe bibliotekën merrni';

  @override
  String get notificationsLibrarySection => 'Biblioteka';

  @override
  String get notificationsNewEpisodes => 'Episode të reja';

  @override
  String get notificationsNewEpisodesDescription =>
      'Filmat njoftojnë gjithmonë. Serialet që shikoni janë ato që i keni shtuar te të preferuarat ose që i keni nisur.';

  @override
  String get notificationsNewEpisodesAll => 'Të gjitha serialet';

  @override
  String get notificationsNewEpisodesWatching => 'Vetëm serialet që shikoj';

  @override
  String get notificationsRecordings => 'Regjistrimet';

  @override
  String get notificationsRecordingsSubtitle =>
      'Kur një regjistrim që keni planifikuar përfundon ose dështon';

  @override
  String get notificationsOtherSection => 'Të tjera';

  @override
  String get quietHours => 'Orët e qeta';

  @override
  String get quietHoursSubtitle =>
      'Mbajini pezull njoftimet e telefonit dhe dërgoni një përmbledhje të vetme kur ato të përfundojnë';

  @override
  String get quietHoursStart => 'Fillon';

  @override
  String get quietHoursEnd => 'Përfundon';

  @override
  String get notificationHistory => 'Historiku i njoftimeve';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString të palexuara',
      one: '1 i palexuar',
      zero: 'Asgjë e palexuar',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Ende nuk ka njoftime';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pajisje',
      one: '1 pajisje',
    );
    return 'U dërgua në $_temp0.';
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
      other: '$countString pajisje nuk janë më të regjistruara dhe u hoqën.',
      one: '1 pajisje nuk është më e regjistruar dhe u hoq.',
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
      other: 'Nuk u arrit lidhja me $countString pajisje.',
      one: 'Nuk u arrit lidhja me 1 pajisje.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Njoftimi brenda aplikacionit u dërgua. Asnjë pajisje nuk është regjistruar për njoftime push.';

  @override
  String get notificationChannelGeneral => 'Të përgjithshme';

  @override
  String get notificationChannelRequests => 'Kërkesa të reja';

  @override
  String get notificationChannelRequestUpdates => 'Përditësime të kërkesave';

  @override
  String get notificationChannelIssues => 'Problemet';

  @override
  String get notificationChannelNewMedia => 'Media të reja';

  @override
  String get notificationChannelReminders => 'Kujtues';

  @override
  String get notificationChannelMessages => 'Mesazhe nga serveri';

  @override
  String get notificationChannelWatchParty => 'Shikime në grup';

  @override
  String get notificationChannelRecordings => 'Regjistrimet';

  @override
  String loggedInAs(String username) {
    return 'I identifikuar si: $username';
  }

  @override
  String get discoverRows => 'Faqja e zbulimit Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Aktivizo rreshtat që dëshiron të shohësh në faqen kryesore të Seerr. Tërhiq për t\'i rirenditur. Renditja e personalizuar sinkronizohet me Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Aktivizo rreshtat që dëshiron të shohësh në faqen kryesore të Seerr. Tërhiq për t\'i rirenditur. Renditja e personalizuar sinkronizohet me Moonbase.';

  @override
  String get enabled => 'Aktivizuar';

  @override
  String get hidden => 'I fshehur';

  @override
  String get aboutTitle => 'Rreth';

  @override
  String versionValue(String version) {
    return 'Versioni $version';
  }

  @override
  String get openSourceLicenses => 'Licencat me burim të hapur';

  @override
  String get sourceCode => 'Kodi burimor';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Kontrolloni për përditësime tani';

  @override
  String get checksLatestDesktopRelease =>
      'Kontrollon versionin më të fundit të desktopit për këtë platformë';

  @override
  String get youAreUpToDate => 'Ju jeni të përditësuar.';

  @override
  String get couldNotCheckForUpdates =>
      'Nuk mund të kontrollohej për përditësime për momentin.';

  @override
  String get noCompatibleUpdate =>
      'Nuk u gjet asnjë paketë përditësuese e përputhshme për këtë platformë.';

  @override
  String get updateChecksNotSupported =>
      'Kontrollet e përditësimit nuk mbështeten në këtë platformë.';

  @override
  String get updateNotificationsDisabled =>
      'Njoftimet e përditësimit janë çaktivizuar.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Ju lutemi prisni përpara se të kontrolloni përsëri.';

  @override
  String get latestUpdateAlreadyShown => 'Përditësimi i fundit u shfaq tashmë.';

  @override
  String get updateAvailable => 'Ofrohet përditësim.';

  @override
  String updateAvailableVersion(String version) {
    return 'Përditësim i disponueshëm: v$version';
  }

  @override
  String get updateNotifications => 'Përditëso Njoftimet';

  @override
  String get showWhenUpdatesAvailable =>
      'Trego kur përditësimet janë të disponueshme';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version është i disponueshëm';
  }

  @override
  String get readReleaseNotes => 'Lexoni shënimet e publikimit';

  @override
  String get downloadingUpdate => 'Po shkarkon përditësimin...';

  @override
  String get updateDownloadFailed =>
      'Shkarkimi i përditësimit dështoi. Ju lutemi provoni përsëri.';

  @override
  String get openReleasesPage => 'Hapni faqen e publikimeve';

  @override
  String get navigation => 'Navigimi';

  @override
  String get watchedIndicatorsBackdrops => 'Treguesit e shikuar, sfondet';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Ngjyra e fokusit, treguesit e shikuar, sfondet';

  @override
  String get navbarStyleToolbarAppearance =>
      'Stili i shiritit navigues, butonat e shiritit të veglave, pamja';

  @override
  String get featuredContentAppearance => 'Përmbajtja e veçuar, pamja';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Kufiri i memories së fshehtë të imazheve';

  @override
  String get clearImageCache => 'Pastro memorien e fshehtë të imazheve';

  @override
  String get imageCacheCleared => 'Memoria e fshehtë e imazheve u pastrua';

  @override
  String get clear => 'Pastro';

  @override
  String get browse => 'Shfletoni';

  @override
  String get noResults => 'Nuk ka rezultate';

  @override
  String get seerrAvailableStatus => 'Në dispozicion';

  @override
  String get seerrRequestedStatus => 'Kërkuar';

  @override
  String get seerrDownloading => 'Po shkarkohet';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Po shkarkohet · $done / $total';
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
    return 'Po shkarkohet · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Po importohet';

  @override
  String get seerrWaitingForImport => 'I shkarkuar, në pritje të importimit';

  @override
  String get seerrDownloadStalled => 'I ngecur';

  @override
  String get seerrDownloadFailed => 'Shkarkimi dështoi';

  @override
  String get seerrImportBlocked => 'Importimi u bllokua';

  @override
  String get seerrNotFoundYet => 'Nuk u gjet ende';

  @override
  String get seerrSearchingIndexers => 'Po kërkohet në indekserë';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Ende nuk u gjet · u kërkua $when';
  }

  @override
  String get seerrNotAvailableYet => 'Ende i padisponueshëm';

  @override
  String seerrAvailableOn(String date) {
    return 'I disponueshëm më $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Episodi i ardhshëm më $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Merr një version tjetër';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service do ta heqë $release nga klienti i shkarkimit, do ta bllokojë që të mos merret sërish dhe do të kërkojë një version tjetër.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'U hoq. $service po kërkon një version tjetër.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Shkarkimi nuk u hoq dot';

  @override
  String itemsCount(int count) {
    return '$count Artikuj';
  }

  @override
  String get seerrSettings => 'Cilësimet e Seerr';

  @override
  String get requestMore => 'Kërkoni më shumë';

  @override
  String get requestMore4k => 'Kërkesë për më shumë në 4K';

  @override
  String get request => 'Kërkesa';

  @override
  String get request4k => 'Kërkesë 4K';

  @override
  String get requested4k => 'Kërkuar në 4K';

  @override
  String get cancelRequest => 'Anulo Kërkesën';

  @override
  String get cancelRequest4k => 'Anulo kërkesën 4K';

  @override
  String get playInMoonfin => 'Luaj në Moonfin';

  @override
  String get requestedByLabel => 'Kërkuar nga';

  @override
  String requestedByName(String name) {
    return 'Kërkuar nga $name';
  }

  @override
  String get manageRequests => 'Menaxho kërkesat';

  @override
  String get watchlist => 'Lista e shikimit';

  @override
  String get onWatchlist => 'Në listën e shikimit';

  @override
  String get approve => 'Mirato';

  @override
  String get declineAction => 'Rënia';

  @override
  String get similar => 'Të ngjashme';

  @override
  String get recommendations => 'Rekomandime';

  @override
  String cancelRequestForTitle(String title) {
    return 'Të anulohet kërkesa për \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Të anulohen $count kërkesa për \"$title\"?';
  }

  @override
  String get keep => 'Mbaj';

  @override
  String get removeRequest => 'Hiq kërkesën';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Kërkesa juaj e dështuar për \"$title\" do të fshihet. Mund ta kërkoni sërish më vonë.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Kërkesa nuk u hoq. U riprovua, ose një pjesë e saj mbërriti.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Kërkesa e dështuar për \"$title\" nga $name do të fshihet. Mund ta kërkojë sërish më vonë.';
  }

  @override
  String get removeFailedRequestError =>
      'Kërkesa nuk mund të hiqej. Provoni përsëri.';

  @override
  String get itemNotFoundInLibrary =>
      'Artikulli nuk u gjet në bibliotekën tuaj Moonfin';

  @override
  String get errorSearchingLibrary => 'Gabim gjatë kërkimit të bibliotekës';

  @override
  String budgetAmount(String amount) {
    return 'Buxheti: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Të ardhurat: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Kërko $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Kërkesë për $type 4K';
  }

  @override
  String get submitRequest => 'Paraqisni Kërkesën';

  @override
  String get allSeasons => 'Të gjitha stinët';

  @override
  String get seerrSeriesContinuing =>
      'Seriali vazhdon · Sezonet e ardhshme mund të kërkohen';

  @override
  String get seerrSeriesMatchDescription =>
      'Nuk e përputhëm dot automatikisht këtë serial. Zgjidhni të duhurin më poshtë.';

  @override
  String get seerrSeriesNoMatch =>
      'Nuk gjetëm një përputhje për këtë serial, ndaj nuk mund të bëhet kërkesë për të.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr nuk gjeti një përputhje për këtë serial ose nuk mund të kontaktohej. Provoni përsëri ose kontrolloni serialin në Seerr.';

  @override
  String get advancedOptions => 'Opsione të avancuara';

  @override
  String get noServiceServersConfigured =>
      'Asnjë server shërbimi nuk është konfiguruar';

  @override
  String get server => 'Serveri';

  @override
  String get qualityProfile => 'Profili i cilësisë';

  @override
  String get rootFolder => 'Dosja rrënjësore';

  @override
  String get showMore => 'Shfaq më shumë';

  @override
  String get appearances => 'Paraqitjet';

  @override
  String get crewSection => 'Ekuipazhi';

  @override
  String get noRequests => 'Asnjë kërkesë';

  @override
  String get pendingStatus => 'Në pritje';

  @override
  String get declinedStatus => 'Refuzuar';

  @override
  String get partiallyAvailable => 'Pjesërisht e disponueshme';

  @override
  String get downloadingStatus => 'Po shkarkohet';

  @override
  String get approvedStatus => 'Miratuar';

  @override
  String get notRequestedStatus => 'Nuk kërkohet';

  @override
  String get blocklistedStatus => 'Në listën e bllokuar';

  @override
  String get deletedStatus => 'Fshirë';

  @override
  String get failedStatus => 'Dështoi';

  @override
  String get processingStatus => 'Në përpunim';

  @override
  String modifiedByName(String name) {
    return 'Modifikuar nga $name';
  }

  @override
  String get completedStatus => 'Përfunduar';

  @override
  String get requestErrorDuplicate => 'Ky titull është kërkuar tashmë';

  @override
  String get requestErrorQuota => 'U arrit kufiri i kërkesave';

  @override
  String get requestErrorBlocklisted => 'Ky titull është në listën e bllokuar';

  @override
  String get requestErrorNoSeasons =>
      'Nuk ka mbetur asnjë sezon për të kërkuar';

  @override
  String get requestErrorPermission => 'Nuk keni leje për ta bërë këtë kërkesë';

  @override
  String get seerrRequestsTitle => 'Kërkesat';

  @override
  String get seerrIssuesTitle => 'Problemet';

  @override
  String get sortNewest => 'Më të rejat';

  @override
  String get sortLastModified => 'Modifikuar së fundmi';

  @override
  String get noIssues => 'Asnjë problem';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Kanë mbetur $remaining nga $limit kërkesa filmash';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Kanë mbetur $remaining nga $limit kërkesa sezonesh';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Pjesë e $name';
  }

  @override
  String get viewCollection => 'Shiko koleksionin';

  @override
  String get requestCollection => 'Kërko koleksionin';

  @override
  String requestMoviesCount(int count) {
    return 'Kërko $count filma';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Po kërkohet $current nga $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'U kërkuan $count filma';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'U kërkuan $ok nga $total filma';
  }

  @override
  String get reportIssue => 'Raporto problem';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Audio';

  @override
  String get issueTypeMetadata => 'Detaje ose imazhe';

  @override
  String get issueTypeVersion => 'Version ose botim i gabuar';

  @override
  String get issueDetailsOptional => 'Detaje (opsionale)';

  @override
  String get issueDetailsRequiredHint =>
      'Përshkruani problemin për ta raportuar te «Tjetër».';

  @override
  String issueDetailsTooLong(int max) {
    return 'Përdorni $max karaktere ose më pak.';
  }

  @override
  String get issueReportPrivate =>
      'Vetëm ju dhe administratorët mund ta shihni raportin tuaj.';

  @override
  String get issueReportSharedWithTracker =>
      'Vetëm ju dhe administratorët mund ta shihni raportin tuaj në Silo. Ai dërgohet gjithashtu, me emrin tuaj, te sistemi i gjurmimit të problemeve që përdorin administratorët.';

  @override
  String get issueReported => 'Problemi u raportua';

  @override
  String get issueStatusDismissed => 'I hedhur poshtë';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count raportime',
      one: '1 raportim',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Raportuar nga $name dhe $count të tjerë';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Komentet dërgohen gjithashtu te sistemi i gjurmimit të problemeve që përdorin administratorët e serverit tuaj.';

  @override
  String get withdrawIssueAction => 'Tërhiq problemin';

  @override
  String get withdrawIssueConfirm =>
      'Të tërhiqet ky problem? Raporti dhe komentet tuaja do të fshihen.';

  @override
  String get deleteSiloIssueConfirm =>
      'Të fshihet ky problem? Raportet dhe kronologjia e tij do të fshihen. Çdo kopje në gjurmuesin e problemeve mbetet.';

  @override
  String get issueReportDisabled =>
      'Raportimi i problemeve është i çaktivizuar në këtë server.';

  @override
  String get issueReportUnavailable =>
      'Ky titull nuk është më i disponueshëm për ju.';

  @override
  String get issueReportQuota =>
      'Keni shumë probleme të hapura. Mund të raportoni të tjera pasi disa të zgjidhen.';

  @override
  String get issueReportLater =>
      'Nuk mund të raportoni më shumë probleme tani. Provoni përsëri më vonë.';

  @override
  String get issueReportFailed =>
      'Ky problem nuk u raportua dot. Provoni përsëri.';

  @override
  String get issueActionFailed =>
      'Ky problem nuk u përditësua dot. Provoni përsëri.';

  @override
  String get whatsWrong => 'Cili është problemi?';

  @override
  String get allEpisodes => 'Të gjitha episodet';

  @override
  String get episode => 'Episodi';

  @override
  String get openStatus => 'E hapur';

  @override
  String get resolvedStatus => 'I zgjidhur';

  @override
  String get resolveAction => 'Zgjidh';

  @override
  String get reopenAction => 'Rihap';

  @override
  String reportedByName(String name) {
    return 'Raportuar nga $name';
  }

  @override
  String commentsCount(int count) {
    return '$count komente';
  }

  @override
  String get addComment => 'Shto një koment';

  @override
  String get deleteIssueConfirm => 'Të fshihet ky problem?';

  @override
  String get submitReport => 'Dërgo raportin';

  @override
  String get tmdbScore => 'Rezultati i TMDB';

  @override
  String get releaseDateLabel => 'Data e publikimit';

  @override
  String get firstAirDateLabel => 'Data e parë e transmetimit';

  @override
  String get revenueLabel => 'Të ardhurat';

  @override
  String get runtimeLabel => 'Koha e ekzekutimit';

  @override
  String get budgetLabel => 'Buxheti';

  @override
  String get originalLanguageLabel => 'Gjuha origjinale';

  @override
  String get seasonsLabel => 'Sezonet';

  @override
  String get episodesLabel => 'Episodet';

  @override
  String get access => 'Qasja';

  @override
  String get add => 'Shto';

  @override
  String get address => 'Adresa';

  @override
  String get analytics => 'Analiza';

  @override
  String get catalog => 'Katalogu';

  @override
  String get content => 'përmbajtja';

  @override
  String get copy => 'Kopjo';

  @override
  String get create => 'Krijo';

  @override
  String get disable => 'Çaktivizo';

  @override
  String get done => 'U krye';

  @override
  String get edit => 'Redakto';

  @override
  String get encoding => 'Kodimi';

  @override
  String get error => 'Gabim';

  @override
  String get forward => 'Përpara';

  @override
  String get general => 'Të përgjithshme';

  @override
  String get go => 'Shkoni';

  @override
  String get install => 'Instaloni';

  @override
  String get installed => 'Instaluar';

  @override
  String get interval => 'Intervali';

  @override
  String get name => 'Emri';

  @override
  String get networking => 'Rrjetëzimi';

  @override
  String get next => 'Tjetra';

  @override
  String get path => 'Rruga';

  @override
  String get paused => 'Në pauzë';

  @override
  String get permissions => 'Lejet';

  @override
  String get processing => 'Përpunimi';

  @override
  String get profile => 'Profili';

  @override
  String get provider => 'Ofruesi';

  @override
  String get refresh => 'Rifresko';

  @override
  String get remote => 'Telekomanda';

  @override
  String get rename => 'Riemërto';

  @override
  String get revoke => 'Revoko';

  @override
  String get role => 'Roli';

  @override
  String get root => 'Rrënja';

  @override
  String get run => 'Vraponi';

  @override
  String get search => 'Kërko';

  @override
  String get select => 'Zgjidhni';

  @override
  String get send => 'Dërgo';

  @override
  String get sessions => 'Sesionet';

  @override
  String get set => 'Set';

  @override
  String get status => 'Statusi';

  @override
  String get stop => 'Ndalo';

  @override
  String get streaming => 'Transmetim';

  @override
  String get time => 'Koha';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Çinstaloni';

  @override
  String get up => 'Lart';

  @override
  String get update => 'Përditëso';

  @override
  String get upload => 'Ngarko';

  @override
  String get unmute => 'Hiq zërin';

  @override
  String get mute => 'Pa zë';

  @override
  String get branding => 'Markimi';

  @override
  String get adminDrawerDashboard => 'Paneli';

  @override
  String get adminDrawerAnalytics => 'Analiza';

  @override
  String get adminDrawerSettings => 'Cilësimet';

  @override
  String get adminDrawerBranding => 'Markimi';

  @override
  String get adminDrawerUsers => 'Përdoruesit';

  @override
  String get adminDrawerLibraries => 'Bibliotekat';

  @override
  String get adminDrawerDisplay => 'Shfaqja';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'Cilësimet NFO';

  @override
  String get adminDrawerTranscoding => 'Transkodimi';

  @override
  String get adminDrawerResume => 'Vazhdo';

  @override
  String get adminDrawerStreaming => 'Transmetim';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Pajisjet';

  @override
  String get adminDrawerActivity => 'Aktiviteti';

  @override
  String get adminDrawerNetworking => 'Rrjetëzimi';

  @override
  String get adminDrawerApiKeys => 'Çelësat API';

  @override
  String get adminDrawerBackups => 'Rezervimet';

  @override
  String get adminDrawerLogs => 'Regjistrat';

  @override
  String get adminDrawerScheduledTasks => 'Detyrat e planifikuara';

  @override
  String get adminDrawerPlugins => 'Shtojcat';

  @override
  String get adminDrawerRepositories => 'Depot';

  @override
  String get adminDrawerLiveTv => 'TV drejtpërdrejt';

  @override
  String get adminExitTooltip => 'Dil nga administratori';

  @override
  String get adminPremiereNoteLiveTv =>
      'TV drejtpërdrejt kërkon Emby Premiere. Pa të, serveri nuk importon kanale dhe nuk regjistron asgjë.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore kërkon Emby Premiere pasi të përfundojë periudha e provës.';

  @override
  String get adminGeneralRunAtStartup => 'Ekzekuto serverin në nisje';

  @override
  String get adminGeneralLaunchWebApp =>
      'Hap aplikacionin ueb në shfletues kur niset serveri';

  @override
  String get adminGeneralBannerText => 'Teksti i banerit në ekranin kryesor';

  @override
  String get adminGeneralBannerTextHelp =>
      'U shfaqet të gjithë përdoruesve në ekranin e tyre kryesor';

  @override
  String get adminGeneralSectionMaintenance => 'Modaliteti i mirëmbajtjes';

  @override
  String get adminGeneralMaintenanceMode =>
      'Kalo serverin në modalitetin e mirëmbajtjes';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Përdoruesit shohin vetëm mesazhin e mirëmbajtjes.';

  @override
  String get adminGeneralMaintenanceMessage => 'Mesazhi i mirëmbajtjes';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Lëreni bosh për një mesazh të përgjithshëm në gjuhën e secilit përdorues.';

  @override
  String get adminGeneralSectionUpdates => 'Përditësimet automatike';

  @override
  String get adminGeneralAutoUpdate => 'Përditëso serverin automatikisht';

  @override
  String get adminGeneralAutoRestart =>
      'Rinis automatikisht për të zbatuar përditësimet';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Serveri riniset vetëm kur asnjë përdorues nuk është aktiv.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Pas një ngjarjeje të sistemit ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Kërkon Emby Premiere pas një prove falas 14-ditore';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby krijon kopje rezervë përmes shtojcës së tij Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Shtojca Backup & Restore nuk është e instaluar. Instalojeni nga katalogu i shtojcave për të krijuar kopje rezervë të këtij serveri.';

  @override
  String get adminEmbyBackupNow => 'Krijo kopje rezervë tani';

  @override
  String get adminEmbyFullBackup => 'Kopje rezervë e plotë';

  @override
  String get adminEmbyLightBackups => 'Kopjet rezervë të bazës së të dhënave';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Të rikthehet $name? Kjo zëvendëson bibliotekat, cilësimet, përdoruesit dhe fjalëkalimet e këtij serveri, dhe serveri fiket kur të përfundojë. Mund t\'ju duhet ta rinisni vetë.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Rikthe ID-në e serverit';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Çaktivizojeni këtë kur riktheni të njëjtën kopje rezervë në më shumë se një server.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Rikthimi përfundoi dhe serveri po fiket. Niseni përsëri nëse nuk riniset vetë.';

  @override
  String get adminHiddenRemotely =>
      'Fshih nga ekranet e hyrjes kur lidhet nga distanca';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Fshih nga ekranet e hyrjes në pajisjet ku nuk ka hyrë kurrë';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Kufizon sa video mund të luajë njëkohësisht ky përdorues.';

  @override
  String get adminUnlimited => 'Pa limit';

  @override
  String get adminAutoRemoteQuality => 'Cilësia automatike nga distanca (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Përdoret në distancë kur luajtësi është vendosur në cilësi automatike. Lëreni bosh që të zbulohet.';

  @override
  String get adminAllowCameraUpload => 'Lejo ngarkimin nga kamera';

  @override
  String get adminAllowSubtitleDownloading => 'Lejo shkarkimin e titrave';

  @override
  String get adminAllowMediaConversion => 'Lejo konvertimin e medias';

  @override
  String get adminAllowSyncTranscoding =>
      'Lejo shkarkimet që kërkojnë transkodim';

  @override
  String get adminAllowSharingPersonalItems =>
      'Lejo ndarjen e listave të luajtjes me përdorues të tjerë';

  @override
  String get adminAllowPreferenceAccess =>
      'Lejo ndryshimin e fjalëkalimit dhe imazhit të profilit të tyre';

  @override
  String get adminTagMode => 'Mënyra e etiketave';

  @override
  String get adminEmbyConnect => 'Emby Lidhu';

  @override
  String get adminEmbyConnectUser =>
      'Emri i përdoruesit ose emaili në Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'I mundëson këtij përdoruesi të hyjë nga çdo aplikacion Emby pa e ditur adresën e serverit.';

  @override
  String get adminEmbyConnectLink => 'Lidh';

  @override
  String get adminEmbyConnectUnlink => 'Shkëput';

  @override
  String get adminEmbyConnectLinked => 'I lidhur me Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Ftesa u dërgua. Lidhja kryhet sapo ta pranojnë.';

  @override
  String get adminEmbyConnectUnlinked => 'Lidhja me Emby Connect u hoq';

  @override
  String get adminEmbyConnectNotFound =>
      'Asnjë llogari Emby Connect nuk ka atë emër përdoruesi ose email.';

  @override
  String get adminLibImportPlaylists =>
      'Importo skedarët e listave të luajtjes';

  @override
  String get adminLibExcludeFromSearch => 'Përjashto nga kërkimi global';

  @override
  String get adminLibForcedSubtitlesOnly => 'Shkarko vetëm titrat e detyruar';

  @override
  String get adminLibImportCollections =>
      'Importo koleksionet nga shkarkuesit e metadatave';

  @override
  String get adminLibThumbnailInterval =>
      'Intervali i miniaturave të parapamjes';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Çdo $count sekonda';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Në shënuesit e kapitujve';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Ruaj miniaturat e parapamjes në dosjet e medias';

  @override
  String get adminLibrarySectionMarkers => 'Shënuesit e hyrjes';

  @override
  String get adminLibIntroDetection => 'Zbulo hyrjet';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Zbulo hyrjet gjatë skanimit të bibliotekës';

  @override
  String get adminProviderEmbyGuide => 'Të dhënat e udhëzuesit Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Zgjidhni një listë kanalesh. Nëse nuk shfaqet asnjë, kontrolloni kodin postar. Listat e kanaleve kërkojnë Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Zgjo serverin për regjistrimet';

  @override
  String get adminDrawerLiveTvChannels => 'Kanalet e TV drejtpërdrejt';

  @override
  String get adminPageDescLiveTvChannels =>
      'Aktivizoni dhe çaktivizoni kanalet dhe caktoni renditjen e tyre';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Ende nuk ka kanale. Ato shfaqen këtu sapo të konfigurohet një tuner dhe serveri të ketë importuar kanalet e tij.';

  @override
  String get adminTranscodingHwaAdvanced => 'Të avancuara';

  @override
  String get adminTranscodingHwaHelp =>
      'Opsionet e avancuara ju lejojnë të zgjidhni dhe renditni kodekët harduerikë.';

  @override
  String get adminTranscodingHwDecoders => 'Dekoderët harduerikë të preferuar';

  @override
  String get adminTranscodingHwEncoders => 'Enkoderët harduerikë të preferuar';

  @override
  String get adminTranscodingTempPathHelp =>
      'Vendi ku transkoduesi ruan skedarët e punës. Lëreni bosh për të përdorur dosjen e të dhënave të serverit.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Ngadalëson transkodimin sapo të jetë ngarkuar mjaftueshëm në bufer, për të ulur përdorimin e CPU-së.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Rrit volumin kur audioja konvertohet në më pak kanale. 1 ruan volumin origjinal.';

  @override
  String get adminTranscodingFontExtraction =>
      'Lejo nxjerrjen e fonteve gjatë luajtjes';

  @override
  String get adminTranscodingMaxResolution =>
      'Rezolucioni maksimal i transkodimit';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Një kufi për çdo transkodim, pavarësisht nga cilësia që kërkon aplikacioni.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Përshtatja e toneve në transkodimet softuerike';

  @override
  String get adminTranscodingToneMapHardware =>
      'Përshtatja e toneve në transkodimet harduerike';

  @override
  String get adminTranscodingToneMapHelp =>
      'Parandalon që videoja HDR të duket e errët dhe e zbehtë kur transkodohet.';

  @override
  String get adminNetworkingLocalAddress => 'Adresa IP lokale';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Adresa lokale që serveri u jep aplikacioneve. Lëreni bosh që të zbulohet automatikisht.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS menaxhohet nga një proxy i kundërt';

  @override
  String get adminNetworkingExternalDomain => 'Domeni i jashtëm';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Një domen ose emër DNS dinamik për lidhjet në distancë, pa protokollin ose portën. Kërkohet për një certifikatë të personalizuar.';

  @override
  String get adminNetworkingUpnp => 'Aktivizo hartëzimin automatik të portave';

  @override
  String get adminNetworkingUpnpHelp =>
      'Përpiqet të hartëzojë portën publike me portën lokale përmes UPnP. Disa ruterë nuk e mbështesin.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Lexo kokat e proxy-t për adresat e klientëve';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Përdor koka si X-Forwarded-For për të gjetur adresën e secilit klient. Aktivizojeni vetëm pas një proxy të kundërt.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Vetëm kur përmbajnë adresa në distancë';

  @override
  String get adminNetworkingIpv4Only => 'Përdor IPv4 për kërkesat dalëse';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Për rastet kur ofruesit e metadatave dhe shërbimet e tjera nuk arrihen përmes IPv6.';

  @override
  String get adminOnePerLine => 'Një për rresht';

  @override
  String get adminStreamingStreamLimit =>
      'Numri maksimal i transmetimeve të njëkohshme të videos';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Sa video mund të luhen njëkohësisht në të gjithë serverin. 0 do të thotë pa kufi.';

  @override
  String get adminSyncJobsConversions => 'Detyrat e konvertimit';

  @override
  String get adminSyncJobsDownloads => 'Detyrat e shkarkimit';

  @override
  String get adminSyncJobsEmpty => 'Nuk ka detyra';

  @override
  String get adminSyncJobCancel => 'Anulo detyrën';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Të anulohet $name dhe të hiqet nga lista?';
  }

  @override
  String get adminSyncJobConverting => 'Po konvertohet';

  @override
  String get adminSyncJobReady => 'Gati për transferim';

  @override
  String get adminSyncJobTransferring => 'Po transferohet';

  @override
  String get adminSyncJobCompletedWithError => 'Përfundoi me gabime';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artikuj',
      one: '1 artikull',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Baza e të dhënave';

  @override
  String get adminPageDescDatabase =>
      'Madhësia dhe mirëmbajtja e memories së përkohshme';

  @override
  String get adminDatabaseWarning =>
      'Këto janë opsione të avancuara. Lërini në vlerat e parazgjedhura nëse nuk keni arsye t\'i ndryshoni.';

  @override
  String get adminDatabaseCacheSize =>
      'Madhësia e memories së përkohshme të bazës së të dhënave (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Sa nga çdo skedar i bazës së të dhënave mban serveri në memorie. Më shumë mund ta bëjë serverin më të shpejtë. Hyn në fuqi pas rinisjes.';

  @override
  String get adminDatabaseOptimize =>
      'Optimizo bazën e të dhënave kur serveri mbyllet';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Zakonisht nuk bën asgjë, por herë pas here kryen një analizë që ndihmon kërkesat e serverit. Mbylljet mund të zgjasin më shumë.';

  @override
  String get adminDatabaseAnalysisLimit => 'Kufiri i rreshtave të analizës';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Përafërsisht sa rreshta të çdo indeksi lexon hapi i optimizimit. Më shumë rreshta japin rezultate më të mira, por mund të ngadalësojnë mbylljet.';

  @override
  String get adminDatabaseVacuum =>
      'Kompakto bazën e të dhënave në nisjen e ardhshme';

  @override
  String get adminDatabaseVacuumHelp =>
      'Rindërton skedarin e bazës së të dhënave që të zërë sa më pak hapësirë, gjë që mund të përmirësojë performancën. Serveri nuk mund të përdoret gjatë këtij procesi dhe nuk shfaq ecuri, ndaj mos e mbyllni me forcë. Çaktivizohet vetë pas asaj nisjeje.';

  @override
  String get adminDrawerCinemaIntros => 'Hyrjet e kinemasë';

  @override
  String get adminPageDescCinemaIntros => 'Trajlerë dhe hyrje para luajtjes';

  @override
  String get adminCinemaIntrosPlayBefore => 'Luaj hyrjet para';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Përfshi trajlerë nga filma të rinj dhe të ardhshëm';

  @override
  String get adminCinemaIntrosOlder => 'Përfshi trajlerë nga filma të vjetër';

  @override
  String get adminCinemaIntrosLibrary =>
      'Përfshi trajlerë nga filmat në bibliotekat e mia';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Kërkon që të jenë konfiguruar trajlerë lokalë.';

  @override
  String get adminCinemaIntrosCount => 'Numri i trajlerëve për t\'u luajtur';

  @override
  String get adminCinemaIntrosParental => 'Kontrolli prindëror inteligjent';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Zgjedh vetëm trajlerë me të njëjtin vlerësim ose më të ulët se ajo që po shikohet.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Luaj hyrjet vetëm para përmbajtjes së pashikuar';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Luaj vetëm trajlerë të ngjashëm me atë që po shikohet';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Bazuar në zhanre, etiketa, studio të përbashkëta e kështu me radhë.';

  @override
  String get adminCinemaIntrosCustom => 'Hyrje të personalizuara';

  @override
  String get adminCinemaIntrosCustomPath => 'Dosja e hyrjeve të personalizuara';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Një dosje me video. Njëra zgjidhet rastësisht dhe luhet pas trajlerëve.';

  @override
  String get adminCinemaIntrosCodecPath => 'Dosja e hyrjeve sipas kodekut';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Një dosje me video. Para filmit kryesor luhet një video me emër skedari që përputhet me kodekun e videos, kodekun audio, profilin audio ose një etiketë.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To dhe serveri DLNA';

  @override
  String get adminDlnaPlayTo => 'Aktivizo DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby mund të gjejë pajisje në rrjetin tuaj dhe t\'i kontrollojë në distancë.';

  @override
  String get adminDlnaServer => 'Aktivizo serverin DLNA';

  @override
  String get adminDlnaServerHelp =>
      'I mundëson serverit të transmetojë media në pajisjet DLNA.';

  @override
  String get adminDlnaDefaultUser => 'Përdoruesi i parazgjedhur';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Përcakton bibliotekat e kujt i shohin pajisjet e lidhura. Profili i pajisjes mund ta mbishkruajë.';

  @override
  String get adminDlnaDebugLog => 'Aktivizo regjistrimin debug për DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Krijon skedarë të mëdhenj regjistri. Aktivizojeni vetëm gjatë zgjidhjes së problemeve.';

  @override
  String get adminDrawerCameraUpload => 'Ngarkimi nga kamera';

  @override
  String get adminPageDescCameraUpload => 'Ku ruhen fotot nga telefonat';

  @override
  String get adminCameraUploadPath => 'Dosja e ngarkimit nga kamera';

  @override
  String get adminCameraUploadPathHelp =>
      'Lëreni bosh për të përdorur dosjen e parazgjedhur. Një dosje e personalizuar duhet të shtohet gjithashtu si bibliotekë.';

  @override
  String get adminCameraUploadSubfolders =>
      'Krijo një nëndosje për çdo pajisje';

  @override
  String get adminDrawerConversions => 'Konvertimet';

  @override
  String get adminPageDescConversions => 'Media e konvertuar dhe shkarkimet';

  @override
  String get adminConversionsTempPath => 'Dosja e skedarëve të përkohshëm';

  @override
  String get adminConversionsTempPathHelp =>
      'Ku ruhet media gjatë konvertimit.';

  @override
  String get adminConversionsFullSpeed => 'Konverto me shpejtësi të plotë';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Konvertimet kryhen ngadalë si parazgjedhje për të mbajtur ngarkesën të ulët.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Statusi dhe çelësi i licencës';

  @override
  String get adminPremiereActive => 'Premiere është aktiv në këtë server.';

  @override
  String get adminPremiereInactive => 'Ky server nuk ka çelës Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Është vendosur një çelës, por nuk është aktiv. Mund të jetë shkruar gabim ose të ketë skaduar.';

  @override
  String get adminPremiereCurrentKey => 'Çelësi aktual';

  @override
  String get adminPremiereNewKey => 'Çelësi i ri';

  @override
  String get adminPremiereNewKeyHint =>
      'Ngjisni çelësin nga emaili juaj i Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Ruaj çelësin';

  @override
  String get adminPremiereRemoveKey => 'Hiq çelësin';

  @override
  String get adminPremiereKeyRejected =>
      'Emby e ruajti çelësin, por nuk e pranoi.';

  @override
  String get adminPremiereLoadFailed => 'Nuk u ngarkua dot statusi i Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Kërkohet Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Kjo kërkon një abonim aktiv të Emby Premiere në server.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Kjo kërkon një abonim aktiv të Emby Premiere. Emby e ruan cilësimin, por nuk do ta përdorë derisa Premiere të jetë aktiv.';

  @override
  String get embyPremiereLearnMore => 'Mëso më shumë';

  @override
  String get embyPremiereSaveAnyway => 'Ruaj gjithsesi';

  @override
  String get embyPremiereEnterKey => 'Vendos çelësin';

  @override
  String get adminPremiereNote =>
      'Kërkon Emby Premiere. Serveri e ruan këtë cilësim, por nuk do ta përdorë derisa Premiere të jetë aktiv.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID-ja e $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Personi';

  @override
  String get adminExternalIdTypeArtist => 'Artisti';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Artisti i albumit';

  @override
  String get adminExternalIdTypeOtherArtist => 'Artist tjetër';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Grupi i publikimit';

  @override
  String get adminExternalIdTypeBook => 'Libër';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Përshpejtimi harduerik mund të jetë i paqëndrueshëm në disa sisteme. Mbani të përditësuar sistemin operativ dhe drajverët e videos, dhe rikthejeni këtë te Asnjë nëse videoja ndalon së luajturi.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Ndryshimet në cilësimet e metadatave zbatohen për përmbajtjen e re. Për të përditësuar përmbajtjen ekzistuese, rifreskojeni atë nga faqja e detajeve ose rifreskoni bibliotekën.';

  @override
  String get adminLibFetcherSettings => 'Cilësimet e marrjes';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Opsionet e imazheve për $type';
  }

  @override
  String get adminLibFetchImages => 'Merr imazhet';

  @override
  String get adminLibMaxBackdrops => 'Numri maksimal i sfondeve për element';

  @override
  String get adminLibMinBackdropWidth =>
      'Gjerësia minimale e shkarkimit të sfondit';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Kutia';

  @override
  String get adminImageTypeBoxRear => 'Kutia (mbrapa)';

  @override
  String get adminImageTypeDisc => 'Disku';

  @override
  String get adminImageTypeMenu => 'Menyja';

  @override
  String get adminActivityMediaDetails => 'Detajet e medias';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'p.sh. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Gjuha origjinale';

  @override
  String get adminMetadataFieldDateAdded => 'Data e shtimit';

  @override
  String get adminMetadataFieldArtists => 'Artistët';

  @override
  String get adminMetadataFieldAlbumArtists => 'Artistët e albumit';

  @override
  String get adminMetadataFieldAlbum => 'Albumi';

  @override
  String get adminMetadataFieldSeriesName => 'Emri i serialit';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Numri i episodit';

  @override
  String get adminMetadataFieldSeasonNumber => 'Numri i sezonit';

  @override
  String get adminMetadataFieldTrackNumber => 'Numri i pjesës';

  @override
  String get adminMetadataFieldDiscNumber => 'Numri i diskut';

  @override
  String get adminMetadataFieldAirTime => 'Ora e transmetimit';

  @override
  String get adminMetadataFieldRuntime => 'Kohëzgjatja në minuta';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Vendlindja';

  @override
  String get adminMetadataFieldBirthDate => 'Data e lindjes';

  @override
  String get adminMetadataFieldBirthYear => 'Viti i lindjes';

  @override
  String get adminMetadataFieldDeathDate => 'Data e vdekjes';

  @override
  String get adminMetadataFieldAspectRatio => 'Raporti origjinal i pamjes';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Transmetohet para sezonit';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Transmetohet pas sezonit';

  @override
  String get adminMetadataFieldAirsBeforeEpisode =>
      'Transmetohet para episodit';

  @override
  String get adminMetadataNamesHelp => 'Ndani disa emra me pikëpresje.';

  @override
  String get adminMetadataSectionRatings => 'Vlerësimet';

  @override
  String get adminMetadataItemLocked =>
      'Metadatat e këtij elementi janë të kyçura. Shkyçini para se ta identifikoni.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Vendosni një emër ose një ID të jashtme.';

  @override
  String get adminLibMetadataReaders => 'Lexuesit e metadatave';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Ofruesit e elementeve të ngjashme: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Ofruesit e segmenteve të medias';

  @override
  String get adminLibEnableLibrary => 'Aktivizo bibliotekën';

  @override
  String get adminLibEnableLibraryHelp =>
      'Çaktivizimi i bibliotekës e fsheh atë nga të gjitha pamjet e përdoruesve.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Ruaj tekstet e këngëve në dosjet e medias';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Përdor ndarës të personalizuar të etiketave';

  @override
  String get adminLibCustomTagDelimiters =>
      'Ndarësi i personalizuar i etiketave';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Karakteret që trajtohen si ndarës për të veçuar etiketat.';

  @override
  String get adminLibDelimiterWhitelist => 'Lista e lejuar e ndarësve';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Elementet që përjashtohen nga ndarja e etiketave, nga një për rresht.';

  @override
  String get adminLibDownloadLanguages => 'Gjuhët e shkarkimit';

  @override
  String get adminLibraryFolderRequired =>
      'Shtoni të paktën një dosje në këtë bibliotekë.';

  @override
  String get adminRenameLibraryWarning =>
      'Me riemërtimin e një biblioteke humbasin të gjitha metadatat e saj. Vazhdoni me kujdes.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Të hiqet biblioteka \"$name\"? Skedarët në disk nuk fshihen.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Këto vendndodhje mediash do të hiqen nga biblioteka:';

  @override
  String get adminRefreshMode => 'Mënyra e rifreskimit';

  @override
  String get adminRefreshModeScan =>
      'Skano për skedarë të rinj dhe të përditësuar';

  @override
  String get adminRefreshModeMissing => 'Kërko metadata që mungojnë';

  @override
  String get adminReplaceTrickplayImages =>
      'Zëvendëso imazhet ekzistuese trickplay';

  @override
  String get adminRefreshDialogHelp =>
      'Metadatat rifreskohen bazuar në cilësimet dhe shërbimet e internetit të aktivizuara në panelin e kontrollit.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown nga $total';
  }

  @override
  String get adminLiveTvTabSources => 'Sintonizuesit dhe udhëzuesi';

  @override
  String get adminLiveTvTabRecordings => 'Regjistrimet';

  @override
  String get adminLiveTvAddTuner => 'Shto pajisje sintonizuese';

  @override
  String get adminLiveTvEditTuner => 'Modifiko pajisjen sintonizuese';

  @override
  String get adminLiveTvTunerType => 'Lloji i sintonizuesit';

  @override
  String get adminLiveTvDetectDevices => 'Zbulo pajisjet e mia';

  @override
  String get adminLiveTvNoNewDevices => 'Nuk u gjetën pajisje të reja';

  @override
  String get adminLiveTvDrmNote => 'Kanalet me DRM nuk do të importohen.';

  @override
  String get adminLiveTvTunerSaved => 'Sintonizuesi u ruajt';

  @override
  String get adminLiveTvDeleteTuner => 'Fshi pajisjen sintonizuese';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'A jeni të sigurt që doni ta fshini këtë pajisje sintonizuese?';

  @override
  String get adminLiveTvDeleteProvider => 'Fshi ofruesin e udhëzuesit';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'A jeni të sigurt që doni ta fshini këtë ofrues të udhëzuesit?';

  @override
  String get adminLiveTvProviderSaved => 'Ofruesi i udhëzuesit u ruajt';

  @override
  String get adminLiveTvAddProvider => 'Shto ofrues';

  @override
  String get adminLiveTvRefreshGuide => 'Rifresko të dhënat e udhëzuesit';

  @override
  String get adminLiveTvMapChannels => 'Përputh kanalet';

  @override
  String get adminLiveTvNoTunerChannels => 'Nuk u gjetën kanale sintonizuesi';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Shteg ose URL drejt një skedari XMLTV. Serveri e lexon dhe e kontrollon për përditësime. Ju jeni përgjegjës për krijimin dhe përditësimin e skedarit.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Krijoni një llogari në $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Hyni';

  @override
  String get adminLiveTvSdLineup => 'Lista e kanaleve';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Zgjidhni një listë kanalesh. Nëse nuk shfaqet asnjë, kontrolloni emrin e përdoruesit, fjalëkalimin dhe kodin postar.';

  @override
  String get adminLiveTvGuideDays =>
      'Numri i ditëve për shkarkimin e të dhënave të udhëzuesit';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Më shumë ditë ju lejojnë të programoni më përpara dhe të shihni më shumë programe, por shkarkimi zgjat më shumë. Opsioni automatik zgjedh një vlerë sipas numrit të kanaleve.';

  @override
  String get adminLiveTvRecordingPath => 'Shtegu i parazgjedhur i regjistrimit';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Ku ruhen regjistrimet. Nëse lihet bosh, përdoret dosja e të dhënave të programit në server.';

  @override
  String get adminLiveTvStartWhenPossible => 'Fillo kur të jetë e mundur';

  @override
  String get adminLiveTvStopWhenPossible => 'Ndalo kur të jetë e mundur';

  @override
  String get adminLiveTvMinutesBefore => 'minuta para';

  @override
  String get adminLiveTvMinutesAfter => 'minuta pas';

  @override
  String get adminLiveTvSectionGuide => 'Të dhënat e udhëzuesit';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Cilësimet e parazgjedhura të regjistrimit';

  @override
  String get adminLiveTvSectionMetadata => 'Metadatat e regjistrimit';

  @override
  String adminUserLastActivity(String time) {
    return 'Aktiviteti i fundit $time';
  }

  @override
  String get adminCurrentPassword => 'Fjalëkalimi aktual';

  @override
  String get adminChannelAccess => 'Qasja në kanale';

  @override
  String get adminDeviceAccess => 'Qasja në pajisje';

  @override
  String get adminDeleteFromAllLibraries => 'Të gjitha bibliotekat';

  @override
  String get adminUserDisabledBanner =>
      'Ky përdorues është i çaktivizuar. Hiqni opsionin I çaktivizuar te Lejet për ta lejuar të hyjë sërish.';

  @override
  String get adminNewPasswordEmpty => 'Fjalëkalimi i ri nuk mund të jetë bosh';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Ora e fillimit duhet të jetë para orës së mbarimit';

  @override
  String get adminDashboardAlerts => 'Sinjalizimet';

  @override
  String get adminSessionGoHome => 'Shko te ekrani kryesor';

  @override
  String get adminPlayMethodRemux => 'Remuksim';

  @override
  String get adminPlayMethodDirectStream => 'Transmetim i drejtpërdrejtë';

  @override
  String get adminPlayMethodDirectPlay => 'Luajtje e drejtpërdrejtë';

  @override
  String get adminLogLevelTrace => 'Gjurmim';

  @override
  String get adminLogLevelDebug => 'Korrigjim';

  @override
  String get adminLogLevelInformation => 'Informacion';

  @override
  String get adminLogLevelWarning => 'Paralajmërim';

  @override
  String get adminLogLevelError => 'Gabim';

  @override
  String get adminLogLevelCritical => 'Kritik';

  @override
  String get adminLogLevelNone => 'Asnjë';

  @override
  String get adminActivityAllUsers => 'Të gjithë përdoruesit';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'U ekzekutua së fundmi $time, me kohëzgjatje $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Dështoi';

  @override
  String get adminTaskResultCancelled => 'Anuluar';

  @override
  String get adminTaskResultAborted => 'U ndërpre nga fikja e serverit';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '${seconds}s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Fshi aktivizuesin e detyrës';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Jeni të sigurt që doni ta fshini këtë aktivizues detyre?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Çdo $minutes minuta';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Çdo $hours orë';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minuta';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours orë';
  }

  @override
  String get adminTimeLimitHours => 'Kufiri kohor (orë)';

  @override
  String get adminTranscodingDecodingFor => 'Aktivizo dekodimin harduerik për';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Numri maksimal i fijeve të ekzekutimit që mund të përdorë një transkodim. Më pak fije ulin përdorimin e CPU-së, por mund të jenë shumë të ngadalta për luajtje të rrjedhshme.';

  @override
  String get adminTranscodingThreadMax => 'Maks';

  @override
  String get adminTranscodingFfmpegPath => 'Shtegu i FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Versioni i FFmpeg që ekzekuton serveri. Caktohet në server, jo këtu.';

  @override
  String get adminTranscodingAudioSeek => 'Strategjia e zhvendosjes në audio';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Si e trajton serveri audion kur zhvendoseni në një transmetim HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Shkurto audion e kopjuar';

  @override
  String get adminTranscodingTranscodeAudio => 'Transkodo audion';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Minimumi për vazhdimin e librit audio (minuta)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Librat audio të ndaluar para kësaj kohe llogariten si të padëgjuar.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Minutat e mbetura të librit audio për vazhdim';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Librat audio të ndaluar me më pak se kaq minuta të mbetura llogariten si të dëgjuar.';

  @override
  String get adminBrandingSplashSection => 'Ekrani i nisjes';

  @override
  String get adminBrandingSectionWebClient => 'Klienti ueb';

  @override
  String get adminBrandingSplashSizeHint =>
      'Imazhet e personalizuara duhet të kenë raportin 16x9 dhe madhësi minimale 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Cilësimet e adresës së serverit';

  @override
  String get adminNetworkingSectionHttps => 'Cilësimet e HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Cilësimet e qasjes në distancë';

  @override
  String get adminNetworkingSectionIpProtocols => 'Protokollet IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Zbulimi në rrjet';

  @override
  String get adminNetworkingSectionFirewall =>
      'Cilësimet e murit mbrojtës dhe proxy-t';

  @override
  String get adminNetworkingLocalHttpPort => 'Numri i portës lokale HTTP';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Numri i portës TCP për serverin HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Dëgjo në portën HTTPS. Që kjo të ketë efekt, duhet të caktohet edhe një certifikatë e vlefshme.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Numri i portës lokale HTTPS';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Numri i portës TCP për serverin HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Shton një nëndirektori te URL-ja e serverit, për shembull https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Lidh me adresën e rrjetit lokal';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Mbishkruan adresën IP lokale të serverit HTTP. Lëreni bosh për t\'u lidhur me të gjitha adresat. Ndryshimi kërkon rinisje.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Adresat IP ose hyrjet IP/maskë rrjeti të rrjeteve që trajtohen si lokale për kufizimet e gjerësisë së brezit dhe qasjes në distancë. Lëreni bosh për t\'i trajtuar të gjitha adresat RFC1918 si lokale.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Adresat IP ose emrat e hostit të serverëve proxy përpara këtij serveri. Nevojiten për të lexuar kokat X-Forwarded-For. Ndryshimi kërkon rinisje.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Shtegu i certifikatës së personalizuar SSL';

  @override
  String get adminNetworkingCertPathHelp =>
      'Shtegu drejt një skedari PKCS #12 me certifikatë dhe çelës privat, për TLS në një domen të personalizuar.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Vendosni fjalëkalimin nëse certifikata juaj kërkon një të tillë.';

  @override
  String get adminNetworkingAllowRemote =>
      'Lejo lidhjet në distancë me këtë server';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Kur çaktivizohet, të gjitha lidhjet në distancë bllokohen.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Adresat IP ose hyrjet IP/maskë rrjeti të rrjeteve në distancë. Lëreni bosh për të lejuar çdo adresë në distancë.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Modaliteti i filtrit të adresave IP në distancë';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Porta publike e hartëzuar me portën lokale HTTP.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Porta publike e hartëzuar me portën lokale HTTPS.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'Aktivizo zbulimin automatik';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'U lejon aplikacioneve ta gjejnë këtë server në portën UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Përdor të njëjtën URI të publikuar të serverit për qasje të brendshme dhe të jashtme';

  @override
  String get adminNetworkingPublishedUri => 'URI e publikuar e serverit';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Mbishkruan URI-në që jep serveri, bazuar në ndërfaqen ose adresën IP të klientit.';

  @override
  String get adminNetworkingInternalUri => 'URI e brendshme';

  @override
  String get adminNetworkingInternalUriHelp =>
      'URI e publikuar e serverit për qasje të brendshme.';

  @override
  String get adminNetworkingExternalUri => 'URI e jashtme';

  @override
  String get adminNetworkingExternalUriHelp =>
      'URI e publikuar e serverit për qasje të jashtme.';

  @override
  String get adminNetworkingOtherPublishedUris => 'URI të tjera të publikuara';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI për një nënrrjet ose ndërfaqe, të shkruara në formatin nënrrjet=URI.';

  @override
  String get adminBackupsHelp =>
      'Krijoni dhe riktheni kopje të gjendjes së serverit tuaj. Ato mund të përfshijnë bazën e të dhënave, metadatat, titrat dhe imazhet trickplay.';

  @override
  String get adminBackupDisclaimer =>
      'Në varësi të madhësisë së bibliotekës suaj, kopja rezervë mund të kërkojë kohë.';

  @override
  String get adminBackupTasksWarningTitle =>
      'Detyrat e planifikuara po ekzekutohen';

  @override
  String get adminBackupTasksWarning =>
      'Ndaloni këto detyra ose prisni të përfundojnë para se të krijoni një kopje rezervë.';

  @override
  String get adminBackupArchiveNotFound =>
      'Serveri nuk mundi ta gjente këtë arkiv kopjeje rezervë.';

  @override
  String get adminRestoreInProgress => 'Rikthimi në proces';

  @override
  String get adminRestoreWaitingForServer =>
      'Po pritet që serveri të rikthehet.';

  @override
  String get adminRestoreSucceeded => 'Rikthimi përfundoi';

  @override
  String get adminLogWatch => 'Shiko';

  @override
  String get adminLogStopWatching => 'Ndalo shikimin';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Konfirmoni instalimin e shtojcës';

  @override
  String get adminPluginInstallDisclaimer =>
      'Instalimi i një shtojce të palës së tretë mbart rreziqe. Mund të përmbajë kod të paqëndrueshëm ose keqdashës dhe mund të ndryshojë në çdo kohë. Instaloni shtojca vetëm nga autorë që u besoni dhe keni parasysh çfarë mund të bëjnë, si për shembull të kontaktojnë shërbime të jashtme, të ngadalësojnë skanimet e bibliotekës ose të shtojnë procese në sfond.';

  @override
  String get adminGroupOverview => 'Vështrim i përgjithshëm';

  @override
  String get adminGroupLibrary => 'Biblioteka';

  @override
  String get adminGroupPlayback => 'Riprodhimi';

  @override
  String get adminGroupPeople => 'Personat';

  @override
  String get adminGroupSystem => 'Sistemi';

  @override
  String get adminAreasLabel => 'Seksionet e administrimit';

  @override
  String get adminPagesLabel => 'Faqet';

  @override
  String get adminPageDescDashboard =>
      'Gjendja e serverit, sesionet dhe aktiviteti i fundit';

  @override
  String get adminPageDescAnalytics =>
      'Madhësitë e bibliotekave, kodekët dhe formatet';

  @override
  String get adminPageDescActivity => 'Gjithçka që ka ndodhur në server';

  @override
  String get adminPageDescTasks =>
      'Skanimet, pastrimet dhe aktivizuesit e tyre';

  @override
  String get adminPageDescLibraries =>
      'Dosjet, skanerët dhe shkarkuesit e metadatave';

  @override
  String get adminPageDescDisplay => 'Si u shfaqen bibliotekat përdoruesve';

  @override
  String get adminPageDescMetadata => 'Gjuha e parazgjedhur, vendi dhe imazhet';

  @override
  String get adminPageDescNfo => 'Leximi dhe ruajtja e skedarëve Kodi NFO';

  @override
  String get adminPageDescLiveTv =>
      'Sintonizuesit, të dhënat e udhëzuesit dhe regjistrimet';

  @override
  String get adminPageDescTranscoding =>
      'Përshpejtimi harduerik, koduesit, përshtatja e toneve';

  @override
  String get adminPageDescResume =>
      'Kur artikujt llogariten si të nisur ose të luajtur';

  @override
  String get adminPageDescStreaming =>
      'Kufiri i shpejtësisë së biteve në distancë';

  @override
  String get adminPageDescTrickplay =>
      'Miniaturat e parapamjes gjatë zhvendosjes';

  @override
  String get adminPageDescUsers => 'Llogaritë, qasja dhe kontrolli prindëror';

  @override
  String get adminPageDescDevices => 'Pajisjet e kyçura dhe emrat e tyre';

  @override
  String get adminPageDescApiKeys => 'Çelësat për aplikacione dhe skripte';

  @override
  String get adminPageDescSettings =>
      'Emri i serverit, gjuha, shtigjet, performanca';

  @override
  String get adminPageDescBranding =>
      'Mesazhi i hyrjes, CSS i personalizuar, ekrani i nisjes';

  @override
  String get adminPageDescNetworking =>
      'Portat, HTTPS, LAN dhe qasja në distancë';

  @override
  String get adminPageDescPlugins => 'Shtojcat e instaluara dhe katalogu';

  @override
  String get adminPageDescRepositories => 'Nga vijnë shtojcat';

  @override
  String get adminPageDescBackups =>
      'Krijoni dhe riktheni kopje rezervë të serverit';

  @override
  String get adminPageDescLogs => 'Skedarët e regjistrit të serverit';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Kërko në $count cilësime';
  }

  @override
  String get adminSearchNoResults => 'Nuk përputhet asnjë cilësim';

  @override
  String get adminSearchClear => 'Pastro kërkimin';

  @override
  String get adminUnsavedChanges => 'Ndryshime të paruajtura';

  @override
  String get adminDiscard => 'Hidh poshtë';

  @override
  String get adminLeaveTitle => 'Të hidhen poshtë ndryshimet e paruajtura?';

  @override
  String get adminLeaveMessage =>
      'Ndryshimet në këtë faqe nuk janë ruajtur ende.';

  @override
  String get adminKeepEditing => 'Vazhdo redaktimin';

  @override
  String get adminDashboardLoadFailed =>
      'Ngarkimi i panelit të kontrollit dështoi';

  @override
  String get adminMediaOverview => 'Përmbledhje e mediave';

  @override
  String get adminMediaTotalsError =>
      'Totalet e mediave të serverit nuk mund të ngarkoheshin.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Një lexim i shpejtë se sa përmbajtje ka në këtë server.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Përditësime shtojcash të disponueshme: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Shtojca që kërkojnë rinisje: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Detyra të planifikuara që dështuan: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Shpërndarja mediatike';

  @override
  String get analyticsVideoCodecs => 'Kodekët e videove';

  @override
  String get analyticsAudioCodecs => 'Kodekët audio';

  @override
  String get analyticsContainers => 'Kontejnerët';

  @override
  String get analyticsTopGenres => 'Zhanret kryesore';

  @override
  String get analyticsReleaseYears => 'Vitet e lëshimit';

  @override
  String get analyticsContentRatings => 'Vlerësimet e përmbajtjes';

  @override
  String get analyticsRuntimeBuckets => 'Kova për kohëzgjatje';

  @override
  String get analyticsFileFormats => 'Formatet e skedarëve';

  @override
  String get analyticsNoData => 'Nuk ka të dhëna të disponueshme.';

  @override
  String get adminServerInfo => 'Informacioni i Serverit';

  @override
  String get adminRestartPending => 'Rinis në pritje';

  @override
  String get adminServerPaths => 'Shtigjet e serverit';

  @override
  String get adminServerActions => 'Veprimet e serverit';

  @override
  String get adminRestartServer => 'Rinisni serverin';

  @override
  String get adminShutdownServer => 'Mbyllja e serverit';

  @override
  String get adminLibraryScanStarted => 'Skanimi i bibliotekës filloi';

  @override
  String errorGeneric(String error) {
    return 'Gabim: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Rinisja e serverit në vazhdim e sipër';

  @override
  String get adminServerRebootMessage =>
      'Rinisja e serverit është në progres, ju lutemi rinisni Moonfin';

  @override
  String get adminActiveSessions => 'Seancat aktive';

  @override
  String get adminSessionsLoadFailed => 'Ngarkimi i seancave dështoi';

  @override
  String get adminNoActiveSessions => 'Nuk ka seanca aktive';

  @override
  String get adminRecentActivity => 'Aktiviteti i fundit';

  @override
  String get adminNoRecentActivity => 'Asnjë aktivitet i fundit';

  @override
  String adminCommandFailed(String error) {
    return 'Komanda dështoi: $error';
  }

  @override
  String get adminSendMessage => 'Dërgo Mesazh';

  @override
  String get adminMessageTextHint => 'Teksti i mesazhit';

  @override
  String get adminSetVolume => 'Vendos volumin';

  @override
  String get sessionPrev => 'Mëparshme';

  @override
  String get sessionRewind => 'Ktheje prapa';

  @override
  String get sessionForward => 'Përpara';

  @override
  String get sessionNext => 'Tjetra';

  @override
  String get sessionVolumeDown => 'Vëllimi -';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Tani po luhet';

  @override
  String get volume => 'Volumi';

  @override
  String get actions => 'Veprimet';

  @override
  String get videoCodec => 'Kodiku i videos';

  @override
  String get audioCodec => 'Kodiku i audios';

  @override
  String get hwAccel => 'Përshpejtim HW';

  @override
  String get completion => 'Përfundimi';

  @override
  String get adminClearDates => 'Datat e qarta';

  @override
  String get adminActivitySeverityAll => 'Të gjitha nivelet';

  @override
  String get adminActivityDateRange => 'Intervali i datave';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Ngarkimi i regjistrit të aktivitetit dështoi: $error';
  }

  @override
  String get adminNoActivityEntries => 'Nuk ka hyrje në aktivitet';

  @override
  String get adminEditDeviceName => 'Redakto emrin e pajisjes';

  @override
  String get adminCustomName => 'Emri i personalizuar';

  @override
  String get adminDeviceNameUpdated => 'Emri i pajisjes u përditësua';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Përditësimi i pajisjes dështoi: $error';
  }

  @override
  String get adminDeleteDevice => 'Fshi pajisjen';

  @override
  String get adminDeviceDeleted => 'Pajisja u fshi';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Fshirja e pajisjes dështoi: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Të hiqet pajisja \"$name\"? Përdoruesi do të duhet të hyjë sërish në këtë pajisje.';
  }

  @override
  String get adminDeleteAllDevices => 'Fshi të gjitha pajisjet';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Të hiqen $count pajisje? Përdoruesit e prekur do të duhet të hyjnë sërish. Pajisja juaj aktuale nuk preket.';
  }

  @override
  String get adminDevicesDeletedAll => 'Pajisjet u hoqën';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'U hoqën disa pajisje; $count nuk u hoqën dot.';
  }

  @override
  String get adminDevicesLoadFailed => 'Ngarkimi i pajisjeve dështoi';

  @override
  String get adminSearchDevices => 'Kërko pajisje';

  @override
  String get adminThisDevice => 'Kjo pajisje';

  @override
  String get adminEditName => 'Redakto emrin';

  @override
  String get adminLibrariesLoadFailed => 'Ngarkimi i bibliotekave dështoi';

  @override
  String get adminNoLibraries => 'Asnjë bibliotekë nuk është konfiguruar';

  @override
  String get adminScanAllLibraries => 'Skanoni të gjitha bibliotekat';

  @override
  String get adminAddLibrary => 'Shto bibliotekë';

  @override
  String adminScanFailed(String error) {
    return 'Nisja e skanimit dështoi: $error';
  }

  @override
  String get adminRenameLibrary => 'Riemërtoni Bibliotekën';

  @override
  String get adminNewName => 'Emri i ri';

  @override
  String adminLibraryRenamed(String name) {
    return 'Biblioteka u riemërtua në \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Riemërtimi dështoi: $error';
  }

  @override
  String get adminDeleteLibrary => 'Fshi Bibliotekën';

  @override
  String adminLibraryDeleted(String name) {
    return 'Biblioteka \"$name\" u fshi';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Fshirja e bibliotekës dështoi: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Shtimi i shtegut dështoi: $error';
  }

  @override
  String get adminRemovePath => 'Hiq shtegun';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Të hiqet \"$path\" nga kjo bibliotekë?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Heqja e shtegut dështoi: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Ngarkimi i bibliotekës dështoi';

  @override
  String get adminNoMediaPaths => 'Nuk janë konfiguruar shtigje mediatike';

  @override
  String get adminAddPath => 'Shto shtegun';

  @override
  String get adminBrowseFilesystem =>
      'Shfletoni sistemin e skedarëve të serverit:';

  @override
  String get adminPreferredMetadataLanguage =>
      'Gjuha e preferuar e meta të dhënave';

  @override
  String get adminMetadataLanguageHint => 'p.sh. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Kodi i shtetit të meta të dhënave';

  @override
  String get adminMetadataCountryHint => 'p.sh. SHBA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Shtigjet';

  @override
  String get adminLibraryTabOptions => 'Opsionet';

  @override
  String get adminLibraryTabDownloaders => 'Shkarkuesit';

  @override
  String get adminLibMetadataSavers => 'Ruajtësit e metadatave';

  @override
  String get adminLibSubtitleDownloaders => 'Shkarkuesit e titrave';

  @override
  String get adminLibLyricDownloaders => 'Shkarkuesit e teksteve';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Shkarkuesit e metadatave: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Marrësit e imazheve: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Ky server nuk ofron asnjë shkarkues për këtë lloj biblioteke.';

  @override
  String get adminLibrarySectionGeneral => 'Të përgjithshme';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Informacion i integruar';

  @override
  String get adminLibrarySectionSubtitles => 'Titrat';

  @override
  String get adminLibrarySectionImages => 'Imazhet';

  @override
  String get adminLibrarySectionSeries => 'Serialet';

  @override
  String get adminLibrarySectionMusic => 'Muzika';

  @override
  String get adminLibrarySectionMovies => 'Filmat';

  @override
  String get adminLibRealtimeMonitor => 'Aktivizo monitorimin në kohë reale';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Zbulo ndryshimet e skedarëve dhe përpunoji automatikisht.';

  @override
  String get adminLibEnablePhotos => 'Shfaq fotot';

  @override
  String get adminLibSaveLocalMetadata => 'Ruaj grafikat në dosjet e medias';

  @override
  String get adminLibRefreshInterval => 'Rifreskim automatik i metadatave';

  @override
  String get adminLibRefreshNever => 'Asnjëherë';

  @override
  String get adminLibDefault => 'E parazgjedhur';

  @override
  String get adminLibDisplayTitle => 'Shfaqja';

  @override
  String get adminLibDisplaySection => 'Shfaqja e bibliotekës';

  @override
  String get adminLibFolderView =>
      'Shfaq një pamje dosjesh për të treguar dosjet e thjeshta të medias';

  @override
  String get adminLibSpecialsInSeasons =>
      'Shfaq specialet brenda sezoneve në të cilat u transmetuan';

  @override
  String get adminLibGroupMovies => 'Grupo filmat në koleksione';

  @override
  String get adminLibGroupShows => 'Grupo serialet në koleksione';

  @override
  String get adminLibExternalSuggestions =>
      'Shfaq përmbajtje të jashtme në sugjerime';

  @override
  String get adminLibDateAddedSection => 'Sjellja e datës së shtimit';

  @override
  String get adminLibDateAddedLabel => 'Përdor datën e shtimit nga';

  @override
  String get adminLibDateAddedImport => 'Data e skanimit në bibliotekë';

  @override
  String get adminLibDateAddedFile => 'Data e krijimit të skedarit';

  @override
  String get adminLibMetadataTitle => 'Metadata dhe imazhe';

  @override
  String get adminLibMetadataLangSection => 'Gjuha e parapëlqyer e metadatave';

  @override
  String get adminLibChaptersSection => 'Kapitujt';

  @override
  String get adminLibDummyChapterDuration =>
      'Kohëzgjatja e kapitujve fiktivë (sekonda)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Gjatësia e kapitujve që gjenerohen për media që nuk ka. Vendos 0 për ta çaktivizuar.';

  @override
  String get adminLibChapterImageResolution =>
      'Rezolucioni i imazhit të kapitullit';

  @override
  String get adminLibNfoTitle => 'Cilësimet NFO';

  @override
  String get adminLibNfoHelp =>
      'Metadata NFO është e pajtueshme me Kodi dhe klientë të ngjashëm. Cilësimet zbatohen për të gjitha bibliotekat që ruajnë metadata NFO.';

  @override
  String get adminLibKodiUser =>
      'Përdoruesi për të cilin ruhen të dhënat e shikimit në skedarët NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Ruaj shtigjet e imazheve brenda skedarëve NFO';

  @override
  String get adminLibPathSubstitution =>
      'Aktivizo zëvendësimin e shtegut për shtigjet e imazheve NFO';

  @override
  String get adminLibExtraThumbs =>
      'Kopjo imazhet extrafanart në një dosje extrathumbs';

  @override
  String get adminLibNone => 'Asnjë';

  @override
  String adminLibRefreshDays(int days) {
    return '$days ditë';
  }

  @override
  String get adminLibEmbeddedTitles => 'Përdor titujt e integruar';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Përdor titujt e integruar për ekstrat';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Përdor informacionin e integruar të episodeve';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Lejo titrat e integruara';

  @override
  String get adminLibEmbeddedAllowAll => 'Lejo të gjitha';

  @override
  String get adminLibEmbeddedAllowText => 'Vetëm tekst';

  @override
  String get adminLibEmbeddedAllowImage => 'Vetëm imazh';

  @override
  String get adminLibEmbeddedAllowNone => 'Asnjë';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Anashkalo shkarkimin nëse ka titra të integruara';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Anashkalo shkarkimin nëse pista audio përputhet me gjuhën e shkarkimit';

  @override
  String get adminLibRequirePerfectMatch =>
      'Kërko një përputhje të përsosur të titrave';

  @override
  String get adminLibSaveSubtitlesWithMedia => 'Ruaj titrat në dosjet e medias';

  @override
  String get adminLibChapterImageExtraction => 'Nxirr imazhet e kapitujve';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Nxirr imazhet e kapitujve gjatë skanimit të bibliotekës';

  @override
  String get adminLibTrickplayExtraction =>
      'Aktivizo nxjerrjen e imazheve Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Nxirr imazhet Trickplay gjatë skanimit të bibliotekës';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Ruaj imazhet Trickplay në dosjet e medias';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Bashko automatikisht serialet që janë shpërndarë nëpër disa dosje';

  @override
  String get adminLibSeasonZeroName => 'Emri i shfaqjes së sezonit zero';

  @override
  String get adminLibLufsScan =>
      'Aktivizo skanimin LUFS për normalizimin e audios';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Parapëlqe etiketën jostandarde të artistëve';

  @override
  String get adminLibAutoAddToCollection =>
      'Shto automatikisht filmat në koleksione';

  @override
  String get adminLibraryNameRequired => 'Kërkohet emri i bibliotekës';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Krijimi i bibliotekës dështoi: $error';
  }

  @override
  String get adminLibraryName => 'Emri i bibliotekës';

  @override
  String get adminSelectedPaths => 'Shtigjet e zgjedhura:';

  @override
  String get adminCreateLibrary => 'Krijo Bibliotekë';

  @override
  String get paths => 'Shtigjet:';

  @override
  String get adminDisableUser => 'Çaktivizo Përdoruesin';

  @override
  String get adminEnableUser => 'Aktivizo Përdoruesin';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Të çaktivizohet $name? Nuk do të mund të hyjë.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Të aktivizohet $name? Do të mund të hyjë sërish.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Përdoruesi \"$name\" u çaktivizua';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Përdoruesi \"$name\" u aktivizua';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Përditësimi i politikës së përdoruesit dështoi: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Ngarkimi i përdoruesve dështoi';

  @override
  String get adminSearchUsers => 'Kërkoni përdoruesit';

  @override
  String get adminEditUser => 'Redakto përdoruesin';

  @override
  String get adminAddUser => 'Shto përdorues';

  @override
  String adminUserCreateFailed(String error) {
    return 'Krijimi i përdoruesit dështoi: $error';
  }

  @override
  String get adminCreateUser => 'Krijo përdorues';

  @override
  String get adminPasswordOptional => 'Fjalëkalimi (opsionale)';

  @override
  String get adminUsernameRequired =>
      'Emri i përdoruesit nuk mund të jetë bosh';

  @override
  String adminSaveFailed(String error) {
    return 'Ruajtja dështoi: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Fjalëkalimet nuk përputhen';

  @override
  String adminFailed(String error) {
    return 'Dështoi: $error';
  }

  @override
  String get adminUserLoadFailed => 'Ngarkimi i përdoruesit dështoi';

  @override
  String get adminDeleteUser => 'Fshi përdoruesin';

  @override
  String get admin => 'Administrator';

  @override
  String get adminFullAccessWarning =>
      'Administratorët kanë akses të plotë në server. Jepni me kujdes.';

  @override
  String get administrator => 'Administratori';

  @override
  String get adminHiddenUser => 'Përdorues i fshehur';

  @override
  String get adminAllowMediaPlayback => 'Lejo riprodhimin e medias';

  @override
  String get adminAllowAudioTranscoding => 'Lejo transkodimin e audios';

  @override
  String get adminAllowVideoTranscoding => 'Lejo transkodimin e videos';

  @override
  String get adminAllowRemuxing => 'Lejo ripërtëritjen';

  @override
  String get adminForceRemoteTranscoding =>
      'Forco transkodimin e burimit në distancë';

  @override
  String get adminAllowContentDownloading => 'Lejo shkarkimin e përmbajtjes';

  @override
  String get adminAllowPublicSharing => 'Lejo ndarjen publike';

  @override
  String get adminAllowRemoteControl =>
      'Lejo kontrollin në distancë të përdoruesve të tjerë';

  @override
  String get adminAllowSharedDeviceControl =>
      'Lejo kontrollin e pajisjes së përbashkët';

  @override
  String get adminAllowRemoteAccess => 'Lejo qasje në distancë';

  @override
  String get adminLeaveEmptyNoLimit => 'Lëreni bosh pa kufi';

  @override
  String get adminMaxActiveSessions => 'Maksimumi i seancave aktive';

  @override
  String get adminAllowLiveTvAccess => 'Lejo qasjen në TV drejtpërdrejt';

  @override
  String get adminAllowLiveTvManagement => 'Lejo menaxhimin e TV drejtpërdrejt';

  @override
  String get adminAllowCollectionManagement => 'Lejo menaxhimin e grumbullimit';

  @override
  String get adminAllowSubtitleManagement => 'Lejo menaxhimin e titrave';

  @override
  String get adminAllowLyricManagement => 'Lejo menaxhimin e lirikës';

  @override
  String get adminEnableAllLibraryAccess =>
      'Aktivizo qasjen në të gjitha bibliotekat';

  @override
  String get adminChangePassword => 'Ndrysho fjalëkalimin';

  @override
  String get adminNewPassword => 'Fjalëkalim i ri';

  @override
  String get adminConfirmPassword => 'Konfirmo fjalëkalimin';

  @override
  String get adminSetPassword => 'Vendosni fjalëkalimin';

  @override
  String get adminResetPassword => 'Rivendos fjalëkalimin';

  @override
  String get adminPasswordReset => 'Rivendosja e fjalëkalimit';

  @override
  String get adminPasswordUpdated => 'Fjalëkalimi u përditësua';

  @override
  String get adminUserSettings => 'Cilësimet e përdoruesit';

  @override
  String get adminLibraryAccess => 'Qasja në bibliotekë';

  @override
  String get adminEnableAllDevices => 'Aktivizo qasjen në të gjitha pajisjet';

  @override
  String get adminEnableAllChannels => 'Aktivizo qasjen në të gjitha kanalet';

  @override
  String get adminParentalControl => 'Kontrolli prindëror';

  @override
  String get adminMaxParentalRating =>
      'Klasifikimi maksimal prindëror i lejuar';

  @override
  String get adminMaxParentalRatingHint =>
      'Përmbajtja me klasifikim më të lartë do t\'i fshihet këtij përdoruesi.';

  @override
  String get adminParentalRatingNone => 'Asnjë';

  @override
  String get adminBlockUnratedItems =>
      'Blloko artikujt pa informacion klasifikimi ose me klasifikim të panjohur';

  @override
  String get adminUnratedBook => 'Libra';

  @override
  String get adminUnratedChannelContent => 'Kanale';

  @override
  String get adminUnratedLiveTvChannel => 'TV drejtpërdrejt';

  @override
  String get adminUnratedMovie => 'Filma';

  @override
  String get adminUnratedMusic => 'Muzikë';

  @override
  String get adminUnratedTrailer => 'Trailerat';

  @override
  String get adminUnratedSeries => 'Seriale';

  @override
  String get adminAccessSchedules => 'Oraret e aksesit';

  @override
  String get adminAccessSchedulesHint =>
      'Lejo aksesin vetëm gjatë orareve të planifikuara më poshtë. Aksesi lejohet gjatë gjithë ditës kur nuk është caktuar asnjë orar.';

  @override
  String get adminAddSchedule => 'Shto orar';

  @override
  String get adminScheduleDay => 'Dita';

  @override
  String get adminScheduleStart => 'Fillimi';

  @override
  String get adminScheduleEnd => 'Fundi';

  @override
  String get adminDayEveryday => 'Çdo ditë';

  @override
  String get adminDayWeekday => 'Ditë jave';

  @override
  String get adminDayWeekend => 'Fundjavë';

  @override
  String get adminDaySunday => 'E diel';

  @override
  String get adminDayMonday => 'E hënë';

  @override
  String get adminDayTuesday => 'E martë';

  @override
  String get adminDayWednesday => 'E mërkurë';

  @override
  String get adminDayThursday => 'E enjte';

  @override
  String get adminDayFriday => 'E premte';

  @override
  String get adminDaySaturday => 'E shtunë';

  @override
  String get adminAllowedTags => 'Etiketat e lejuara';

  @override
  String get adminAllowedTagsHint =>
      'Shfaqet vetëm përmbajtja me këto etiketa. Lëre bosh për të lejuar të gjitha.';

  @override
  String get adminBlockedTags => 'Etiketat e bllokuara';

  @override
  String get adminBlockedTagsHint =>
      'Përmbajtja me këto etiketa i fshihet këtij përdoruesi.';

  @override
  String get adminAddTag => 'Shto etiketë';

  @override
  String get adminAuthProvider => 'Ofruesi i vërtetimit';

  @override
  String get adminPasswordResetProvider =>
      'Ofruesi i rivendosjes së fjalëkalimit';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Numri maksimal i tentativave të dështuara para bllokimit';

  @override
  String get adminLoginAttemptsHint =>
      'Vendos 0 për parazgjedhjen, ose -1 për të çaktivizuar bllokimin.';

  @override
  String get adminSyncPlayAccess => 'Aksesi në SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Lejo krijimin e grupeve dhe bashkimin me to';

  @override
  String get adminSyncPlayJoin => 'Lejo bashkimin me grupe';

  @override
  String get adminSyncPlayNone => 'Pa akses';

  @override
  String get adminContentDeletionFolders => 'Lejo fshirjen e përmbajtjes nga';

  @override
  String get adminResetPasswordWarning =>
      'Kjo do të heqë fjalëkalimin. Përdoruesi do të jetë në gjendje të identifikohet pa një fjalëkalim.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Serveri ktheu HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Jeni i sigurt që doni të fshini $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Përdoruesi \"$name\" u fshi';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Fshirja e përdoruesit dështoi: $error';
  }

  @override
  String get adminCreateApiKey => 'Krijo çelësin API';

  @override
  String get adminAppName => 'Emri i aplikacionit';

  @override
  String get adminApiKeyCreated => 'U krijua çelësi API';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Çelësi u krijua me sukses. Serveri nuk e ktheu tokenin. Kontrolloni çelësat API të serverit.';

  @override
  String get adminKeyCopied => 'Tasti u kopjua në kujtesën e fragmenteve';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Krijimi i çelësit dështoi: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Shenja kyçe mungon nga përgjigja e serverit';

  @override
  String get adminRevokeApiKey => 'Revoko çelësin e API-së';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Të revokohet çelësi për $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Çelësi API u anulua';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Revokimi i çelësit dështoi: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Ngarkimi i çelësave API dështoi';

  @override
  String get adminApiKeysTitle => 'Çelësat API';

  @override
  String get adminCreateKey => 'Krijo çelës';

  @override
  String get adminNoApiKeys => 'Nuk u gjetën çelësa API';

  @override
  String get adminUnknownApp => 'Aplikacion i panjohur';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nKrijuar: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Krijo kopje rezervë';

  @override
  String get adminBackupDatabase => 'Baza e të dhënave';

  @override
  String get adminBackupDatabaseAlways => 'Përfshihet gjithmonë';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Titrat';

  @override
  String get adminBackupTrickplay => 'Imazhet Trickplay';

  @override
  String get adminCreatingBackup => 'Po krijon kopje rezervë...';

  @override
  String get adminBackupCreated => 'Rezervimi u krijua me sukses';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Krijimi i kopjes rezervë dështoi: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Mungon rruga rezervë në përgjigjen e serverit';

  @override
  String adminBackupManifest(String name) {
    return 'Manifesti: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Ngarkimi i manifestit dështoi: $error';
  }

  @override
  String get adminConfirmRestore => 'Konfirmo Restore';

  @override
  String get adminRestoringBackup => 'Po restaurohet rezervimi...';

  @override
  String adminRestoreFailed(String error) {
    return 'Rikthimi i kopjes rezervë dështoi: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Ngarkimi i kopjeve rezervë dështoi';

  @override
  String get adminCreateBackup => 'Krijo kopje rezervë';

  @override
  String get adminNoBackups => 'Nuk u gjet asnjë kopje rezervë';

  @override
  String get adminViewDetails => 'Shiko Detajet';

  @override
  String get restore => 'Rivendos';

  @override
  String get adminLogsLoadFailed =>
      'Ngarkimi i regjistrave të serverit dështoi';

  @override
  String get adminNoLogFiles => 'Nuk u gjet asnjë skedar log';

  @override
  String get adminLogCopied => 'Regjistri u kopjua në kujtesën e fragmenteve';

  @override
  String get adminSaveLogFile => 'Ruaj skedarin e regjistrit';

  @override
  String adminSavedTo(String path) {
    return 'U ruajt te $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Ruajtja e skedarit dështoi: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Ngarkimi i $fileName dështoi';
  }

  @override
  String get adminSearchInLog => 'Kërko në log';

  @override
  String get adminNoMatchingLines => 'Nuk ka rreshta që përputhen';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Ngarkimi i detyrave dështoi: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Nuk u gjetën detyra të planifikuara';

  @override
  String get adminNoTasksMatchFilter =>
      'Asnjë detyrë nuk përputhet me filtrin aktual';

  @override
  String adminTaskStartFailed(String error) {
    return 'Nisja e detyrës dështoi: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Ndalimi i detyrës dështoi: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Ngarkimi i detyrës dështoi: $error';
  }

  @override
  String get adminRunNow => 'Vraponi tani';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Heqja e nxitësit dështoi: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Shtimi i nxitësit dështoi: $error';
  }

  @override
  String get adminLastExecution => 'Ekzekutimi i fundit';

  @override
  String get adminTriggers => 'Shkaqet';

  @override
  String get adminAddTrigger => 'Shto këmbëzën';

  @override
  String get adminNoTriggers => 'Asnjë shkaktar nuk është konfiguruar';

  @override
  String get adminTriggerType => 'Lloji i këmbëzës';

  @override
  String get adminNoLimit => 'Nuk ka kufi';

  @override
  String adminHours(String hours) {
    return '$hours orë';
  }

  @override
  String get adminDayOfWeek => 'Dita e javës';

  @override
  String get adminSearchPlugins => 'Kërko shtojcat...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Ndryshimi i gjendjes së shtojcës dështoi: $error';
  }

  @override
  String get adminUninstallPlugin => 'Çinstaloni shtesën';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Jeni i sigurt që doni të çinstaloni \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Çinstalimi i shtojcës dështoi: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Instalimi i paketës dështoi: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Instalimi i përditësimit dështoi: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Ngarkimi i shtojcave dështoi: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Asnjë shtojcë nuk përputhet me kërkimin tuaj';

  @override
  String get adminNoPluginsInstalled => 'Asnjë shtojcë e instaluar';

  @override
  String adminInstallUpdate(String version) {
    return 'Instalo përditësimin (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Ngarkimi i katalogut dështoi: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Asnjë paketë nuk përputhet me kërkimin tuaj';

  @override
  String get adminNoPackagesAvailable => 'Nuk ka paketa në dispozicion';

  @override
  String get adminExperimentalIntegration => 'Integrimi Eksperimental';

  @override
  String get adminExperimentalWarning =>
      'Integrimi i cilësimeve të shtojcave është ende eksperimental. Disa nga faqet e cilësimeve mund të mos paraqiten siç duhet.';

  @override
  String get continueAction => 'Vazhdoni';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" do të hiqet pas rinisjes së serverit';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Çinstalimi dështoi: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Po përditësohet \"$name\" në v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Ngarkimi i shtojcës dështoi: $error';
  }

  @override
  String get adminPluginNotFound => 'Shtojca nuk u gjet';

  @override
  String adminPluginVersion(String version) {
    return 'Versioni $version';
  }

  @override
  String get adminEnablePlugin => 'Aktivizo Plugin';

  @override
  String get adminPluginSettingsPage => 'Faqja e cilësimeve të shtojcave';

  @override
  String get adminRevisionHistory => 'Historia e rishikimit';

  @override
  String get adminNoChangelog => 'Nuk disponohet regjistër i ndryshimeve.';

  @override
  String get adminRemoveRepository => 'Hiq depo';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Jeni i sigurt që doni të hiqni \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Ruajtja e depove dështoi: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Ngarkimi i depove dështoi: $error';
  }

  @override
  String get adminRepositoryNameHint => 'p.sh. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'URL e depove';

  @override
  String get adminAddEntry => 'Shto hyrje';

  @override
  String get adminInvalidUrl => 'URL e pavlefshme';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Cilësimet e shtojcës nuk mund të ngarkohen: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Nuk u hap dot $uri';
  }

  @override
  String get adminOpenInBrowser => 'Hapni në Browser';

  @override
  String get adminOpenExternally => 'Hapni nga jashtë';

  @override
  String get adminGeneralSettings => 'Cilësimet e përgjithshme';

  @override
  String get adminServerName => 'Emri i serverit';

  @override
  String get adminPreferredMetadataCountry =>
      'Vendi i preferuar i meta të dhënave';

  @override
  String get adminCachePath => 'Rruga e cache-it';

  @override
  String get adminMetadataPath => 'Rruga e meta të dhënave';

  @override
  String get adminLibraryScanConcurrency =>
      'Konkurrenca e skanimit të bibliotekës';

  @override
  String get adminParallelImageEncodingLimit =>
      'Kufiri i kodimit paralel të imazhit';

  @override
  String get adminSlowResponseThreshold => 'Pragu i ngadaltë i përgjigjes (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Ngarkimi i cilësimeve të markës dështoi';

  @override
  String get adminLoginDisclaimer => 'Mohim identifikimi';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML shfaqet poshtë formularit të hyrjes';

  @override
  String get adminCustomCss => 'CSS e personalizuar';

  @override
  String get adminCustomCssHint =>
      'CSS e personalizuar e aplikuar në ndërfaqen e uebit';

  @override
  String get adminEnableSplashScreen => 'Aktivizo spërkatjen e ekranit';

  @override
  String get adminStreamingLoadFailed =>
      'Ngarkimi i cilësimeve të transmetimit dështoi';

  @override
  String get adminStreamingDescription =>
      'Vendosni kufijtë globalë të shpejtësisë së transmetimit për lidhjet në distancë.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Kufiri i shpejtësisë së biteve të klientit në distancë (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Lëreni bosh ose 0 për të pakufizuar';

  @override
  String get adminPlaybackLoadFailed =>
      'Ngarkimi i cilësimeve të luajtjes dështoi';

  @override
  String get adminHardwareAcceleration => 'Përshpejtimi i harduerit';

  @override
  String get adminVaapiDevice => 'Pajisja VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Aktivizo kodimin e harduerit';

  @override
  String get adminEnableHardwareDecoding =>
      'Aktivizo dekodimin e harduerit për:';

  @override
  String get adminEncodingThreads => 'Temat e kodimit';

  @override
  String get adminAutomatic => '0 = automatik';

  @override
  String get adminTranscodingTempPath => 'Rruga e transkodimit të temperaturës';

  @override
  String get adminEnableFallbackFont => 'Aktivizo fontin e dytë';

  @override
  String get adminFallbackFontPath => 'Rruga e kthimit të shkronjave';

  @override
  String get adminAllowSegmentDeletion => 'Lejo fshirjen e segmentit';

  @override
  String get adminSegmentKeepSeconds => 'Ruajtja e segmentit (sekonda)';

  @override
  String get adminThrottleBuffering => 'Mbyllja e mbytjes';

  @override
  String get adminTrickplayLoadFailed =>
      'Ngarkimi i cilësimeve të Trickplay dështoi';

  @override
  String get adminEnableHardwareAcceleration =>
      'Aktivizo përshpejtimin e harduerit';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Aktivizo nxjerrjen vetëm të kornizës së çelësit';

  @override
  String get adminKeyFrameSubtitle => 'Saktësi më e shpejtë por më e ulët';

  @override
  String get adminScanBehavior => 'Skanoni sjelljen';

  @override
  String get adminProcessPriority => 'Prioriteti i procesit';

  @override
  String get adminImageSettings => 'Cilësimet e imazhit';

  @override
  String get adminIntervalMs => 'Intervali (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Sa shpesh për të kapur korniza';

  @override
  String get adminWidthResolutions => 'Rezolucionet e gjerësisë';

  @override
  String get adminTileWidth => 'Gjerësia e pllakës';

  @override
  String get adminTileHeight => 'Lartësia e pllakave';

  @override
  String get adminQualitySubtitle =>
      'Vlerat më të ulëta = cilësi më të mirë, skedarë më të mëdhenj';

  @override
  String get adminProcessThreads => 'Përpunoni fijet';

  @override
  String get adminResumeLoadFailed => 'Ngarkimi i cilësimeve të rinisë dështoi';

  @override
  String get adminResumeDescription =>
      'Konfiguro kur përmbajtja duhet të shënohet si pjesërisht e luajtur ose e luajtur plotësisht.';

  @override
  String get adminMinResumePercentage => 'Përqindja minimale e rinisë';

  @override
  String get adminMinResumeSubtitle =>
      'Përmbajtja duhet të luhet përtej kësaj përqindje për të kursyer përparimin';

  @override
  String get adminMaxResumePercentage => 'Përqindja maksimale e rinisë';

  @override
  String get adminMaxResumeSubtitle =>
      'Përmbajtja konsiderohet e luajtur plotësisht pas kësaj përqindje';

  @override
  String get adminMinResumeDuration =>
      'Kohëzgjatja minimale e rifillimit (sekonda)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Artikujt më të shkurtër se kjo nuk mund të rifillohen';

  @override
  String get adminMinAudiobookResume =>
      'Përqindja minimale e rifillimit të librit audio';

  @override
  String get adminMaxAudiobookResume =>
      'Përqindja maksimale e rifillimit të librit audio';

  @override
  String get adminNetworkingLoadFailed =>
      'Ngarkimi i cilësimeve të rrjetit dështoi';

  @override
  String get adminNetworkingWarning =>
      'Ndryshimet në cilësimet e rrjetit mund të kërkojnë rinisjen e serverit.';

  @override
  String get adminEnableRemoteAccess => 'Aktivizo qasjen në distancë';

  @override
  String get ports => 'Portet';

  @override
  String get adminHttpPort => 'Porta HTTP';

  @override
  String get adminHttpsPort => 'Porta HTTPS';

  @override
  String get adminPublicHttpsPort => 'Porta publike HTTPS';

  @override
  String get adminBaseUrl => 'URL-ja bazë';

  @override
  String get adminBaseUrlHint => 'p.sh. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Aktivizo HTTPS';

  @override
  String get adminLocalNetwork => 'Rrjeti lokal';

  @override
  String get adminLocalNetworkAddresses => 'Adresat e rrjetit lokal';

  @override
  String get adminKnownProxies => 'përfaqësues të njohur';

  @override
  String get adminRemoteIpFilter => 'Filtri IP në distancë';

  @override
  String get adminRemoteIpFilterEntries => 'Filtri IP në distancë';

  @override
  String get adminCertificatePath => 'Rruga e certifikatës';

  @override
  String get whitelist => 'Lista e bardhë';

  @override
  String get blacklist => 'Lista e zezë';

  @override
  String get notSet => 'Nuk është vendosur';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Ngarkimi i metadatave dështoi: $error';
  }

  @override
  String get adminRefreshMetadata => 'Rifresko të dhënat meta';

  @override
  String get recursive => 'Rekursive';

  @override
  String get adminReplaceAllMetadata => 'Zëvendësoni të gjitha meta të dhënat';

  @override
  String get adminMetadataRefreshRequested =>
      'Kërkohet rifreskim i meta të dhënave';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Rifreskimi i metadatave dështoi: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Nuk u gjet asnjë përputhje në distancë';

  @override
  String get adminRemoteResults => 'Rezultatet në distancë';

  @override
  String get adminRemoteMetadataApplied =>
      'U aplikuan të dhënat meta në distancë';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Kërkimi në largësi dështoi: $error';
  }

  @override
  String get adminUpdateContentType => 'Përditëso llojin e përmbajtjes';

  @override
  String get adminContentType => 'Lloji i përmbajtjes';

  @override
  String get adminContentTypeUpdated => 'Lloji i përmbajtjes u përditësua';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Përditësimi i llojit të përmbajtjes dështoi: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Ngarkimi i redaktuesit të meta të dhënave dështoi';

  @override
  String get adminNoPeopleEntries => 'Nuk ka hyrje të njerëzve';

  @override
  String get adminNoExternalIds => 'Nuk disponohen ID të jashtme';

  @override
  String adminImageUpdated(String imageType) {
    return 'Imazhi $imageType u përditësua';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Shkarkimi i imazhit dështoi: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Format i pambështetur i imazhit';

  @override
  String get adminImageReadFailed => 'Leximi i imazhit të zgjedhur dështoi';

  @override
  String adminImageUploaded(String imageType) {
    return 'Imazhi $imageType u ngarkua';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Ngarkimi i imazhit dështoi: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Fshi imazhin $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Imazhi $imageType u fshi';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Fshirja e imazhit dështoi: $error';
  }

  @override
  String get adminAllProviders => 'Të gjithë ofruesit';

  @override
  String get adminNoRemoteImages => 'Nuk u gjetën imazhe në distancë';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Zbulimi i tunerit dështoi: $error';
  }

  @override
  String get adminTunerTypeM3u => 'Tuner M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Skedar ose URL';

  @override
  String get adminTunerIpAddress => 'Adresa IP e tunerit';

  @override
  String get adminTunerFriendlyName => 'Emri miqësor';

  @override
  String get adminTunerUserAgent => 'Agjenti i përdoruesit';

  @override
  String get adminTunerCount => 'Kufiri i lidhjeve të njëkohshme';

  @override
  String get adminTunerCountHelp =>
      'Numri maksimal i transmetimeve që lejon tuneri njëkohësisht. Vendos 0 për të pakufizuar.';

  @override
  String get adminTunerFallbackBitrate =>
      'Bitrate-i maksimal rezervë i transmetimit';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Importo vetëm kanalet e preferuara';

  @override
  String get adminTunerAllowHwTranscoding => 'Lejo transkodimin harduerik';

  @override
  String get adminTunerAllowFmp4 => 'Lejo kontejnerin e transkodimit fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Lejo ndarjen e transmetimit';

  @override
  String get adminTunerEnableStreamLooping =>
      'Aktivizo përsëritjen e transmetimit';

  @override
  String get adminTunerIgnoreDts => 'Shpërfill DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Lexo hyrjen me shpejtësinë origjinale të kuadrove';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Skedar ose URL';

  @override
  String get adminXmltvMoviePrefix => 'Parashtesa e filmit';

  @override
  String get adminXmltvMovieCategories => 'Kategoritë e filmave';

  @override
  String get adminXmltvCategoriesHelp =>
      'Ndaji kategoritë e shumta me një vijë vertikale.';

  @override
  String get adminXmltvKidsCategories => 'Kategoritë për fëmijë';

  @override
  String get adminXmltvNewsCategories => 'Kategoritë e lajmeve';

  @override
  String get adminXmltvSportsCategories => 'Kategoritë sportive';

  @override
  String get adminSdUsername => 'Emri i përdoruesit';

  @override
  String get adminSdPassword => 'Fjalëkalimi';

  @override
  String get adminSdCountry => 'Shteti';

  @override
  String get adminSdCountrySelect => 'Zgjidh një shtet';

  @override
  String get adminSdPostalCode => 'Kodi postar';

  @override
  String get adminEnableAllTuners => 'Aktivizo të gjithë tunerët';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Heqja e tunerit dështoi: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Heqja e ofruesit dështoi: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Rruga e regjistrimit të serisë';

  @override
  String get adminMovieRecordingPath => 'Shtegu i regjistrimit të filmave';

  @override
  String get adminGuideDaysAuto => 'Automatik';

  @override
  String get adminRecordingPostProcessor =>
      'Shtegu i aplikacionit të pas-përpunimit';

  @override
  String get adminRecordingPostProcessorArgs => 'Argumentet e pas-përpunuesit';

  @override
  String get adminSaveRecordingNfo => 'Ruaj metadatat NFO të regjistrimit';

  @override
  String get adminSaveRecordingImages => 'Ruaj imazhet e regjistrimit';

  @override
  String get adminLiveTvSectionPaths => 'Shtigjet e regjistrimit';

  @override
  String get adminLiveTvSectionPostProcessing => 'Pas-përpunimi';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Ruajtja e cilësimeve dështoi: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Ngarkimi i administrimit të TV drejtpërdrejt dështoi';

  @override
  String get adminTunerDevices => 'Pajisjet sintonizuese';

  @override
  String get adminNoTunerHosts =>
      'Asnjë pritës sintonizues nuk është konfiguruar';

  @override
  String get adminGuideProviders => 'Ofruesit e udhëzuesve';

  @override
  String get adminGuideRefreshStarted =>
      'Rifreskimi i të dhënave të udhëzuesit filloi';

  @override
  String get adminGuideRefreshUnavailable =>
      'Detyra e rifreskimit të udhëzuesit nuk ofrohet në këtë server.';

  @override
  String get adminNoListingProviders =>
      'Asnjë ofrues listimi nuk është konfiguruar';

  @override
  String get adminSettingsSaved => 'Cilësimet u ruajtën';

  @override
  String get adminBackupsNotAvailable =>
      'Rezervimet nuk disponohen në këtë version të serverit.';

  @override
  String get adminRestoreWarning1 =>
      'Rivendosja do të zëvendësojë TË GJITHA të dhënat aktuale të serverit me të dhënat rezervë.';

  @override
  String get adminRestoreWarning2 =>
      'Cilësimet aktuale të serverit, përdoruesit dhe të dhënat e bibliotekës do të mbishkruhen.';

  @override
  String get adminRestoreWarning3 => 'Serveri do të riniset pas restaurimit.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Të rikthehet tani kopja rezervë $name?';
  }

  @override
  String get adminBackupsTitle => 'Rezervimet';

  @override
  String get adminUnknownDate => 'Data e panjohur';

  @override
  String get adminUnnamedBackup => 'Rezervimi pa emër';

  @override
  String get adminApply => 'Zbato';

  @override
  String get adminLogsTitle => 'Regjistrat e Serverit';

  @override
  String get adminLogsNewestFirst => 'Më të rejat e para';

  @override
  String get adminLogsOldestFirst => 'I pari më i vjetër';

  @override
  String get adminLogsJustNow => 'Vetëm tani';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes min më parë';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours orë më parë';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days ditë më parë';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Ngarkimi i $fileName dështoi';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count përputhje';
  }

  @override
  String get adminLogViewerNoMatches => 'Nuk ka rreshta që përputhen';

  @override
  String get adminMetadataEditorTitle => 'Redaktori i meta të dhënave';

  @override
  String get adminMetadataIdentify => 'Identifiko';

  @override
  String get adminMetadataType => 'Lloji';

  @override
  String get adminMetadataDetails => 'Detajet';

  @override
  String get adminMetadataExternalIds => 'ID e jashtme';

  @override
  String get adminMetadataImages => 'Imazhet';

  @override
  String get adminMetadataFieldTitle => 'Titulli';

  @override
  String get adminMetadataFieldSortTitle => 'Rendit titullin';

  @override
  String get adminMetadataFieldOriginalTitle => 'Titulli origjinal';

  @override
  String get adminMetadataFieldPremiereDate => 'Data e premierës (VVVV-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Data e përfundimit (VVVV-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Viti i prodhimit';

  @override
  String get adminMetadataFieldOfficialRating => 'Vlerësimi zyrtar';

  @override
  String get adminMetadataFieldCommunityRating => 'Vlerësimi i komunitetit';

  @override
  String get adminMetadataFieldCriticRating => 'Vlerësimi kritik';

  @override
  String get adminMetadataFieldCustomRating => 'Vlerësimi i personalizuar';

  @override
  String get adminMetadataFieldTagline => 'Slogani';

  @override
  String get adminMetadataFieldOverview => 'Vështrim i përgjithshëm';

  @override
  String get adminMetadataFieldDisplayOrder => 'Renditja e shfaqjes';

  @override
  String get adminMetadataDisplayOrderAired => 'Transmetimi';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Data origjinale e transmetimit';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolut';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digjital';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Harku narrativ';

  @override
  String get adminMetadataDisplayOrderProduction => 'Prodhimi';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternative';

  @override
  String get adminMetadataDisplayOrderRegional => 'Rajonale';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'DVD alternative';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Data e ndryshimit';

  @override
  String get adminMetadataDisplayOrderSortName => 'Emri për renditje';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Data e publikimit';

  @override
  String get adminMetadataSettings => 'Cilësimet e metadatave';

  @override
  String get adminMetadataDownloadLanguage => 'Gjuha e preferuar e shkarkimit';

  @override
  String get adminMetadataCountryRegion => 'Shteti/Rajoni';

  @override
  String get adminMetadataInheritHelp =>
      'Lëreni këtë në Parazgjedhje që ta trashëgojë cilësimin nga elementi prind ose nga parazgjedhja e serverit.';

  @override
  String get adminMetadataField3DFormat => 'Formati 3D';

  @override
  String get adminMetadataPersonKindActor => 'Aktori';

  @override
  String get adminMetadataPersonKindDirector => 'Regjisori';

  @override
  String get adminMetadataPersonKindComposer => 'Kompozitori';

  @override
  String get adminMetadataPersonKindWriter => 'Skenaristi';

  @override
  String get adminMetadataPersonKindGuestStar => 'Ylli i ftuar';

  @override
  String get adminMetadataPersonKindProducer => 'Producenti';

  @override
  String get adminMetadataPersonKindConductor => 'Dirigjenti';

  @override
  String get adminMetadataPersonKindLyricist => 'Tekstshkruesi';

  @override
  String get adminMetadataPersonKindArranger => 'Aranzhuesi';

  @override
  String get adminMetadataPersonKindEngineer => 'Inxhinieri';

  @override
  String get adminMetadataPersonKindMixer => 'Miksuesi';

  @override
  String get adminMetadataPersonKindRemixer => 'Remiksuesi';

  @override
  String get adminMetadataPersonKindCreator => 'Krijuesi';

  @override
  String get adminMetadataPersonKindArtist => 'Artisti';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Artisti i albumit';

  @override
  String get adminMetadataPersonKindAuthor => 'Autori';

  @override
  String get adminMetadataPersonKindIllustrator => 'Ilustruesi';

  @override
  String get adminMetadataPersonKindPenciller => 'Skicuesi';

  @override
  String get adminMetadataPersonKindInker => 'Konturuesi';

  @override
  String get adminMetadataPersonKindColorist => 'Ngjyrosësi';

  @override
  String get adminMetadataPersonKindLetterer => 'Kaligrafi';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Artisti i kopertinës';

  @override
  String get adminMetadataPersonKindEditor => 'Redaktori';

  @override
  String get adminMetadataPersonKindTranslator => 'Përkthyesi';

  @override
  String get adminMetadataPersonKindNarrator => 'Rrëfyesi';

  @override
  String get adminMetadataAirDays => 'Ditët e transmetimit';

  @override
  String get adminMetadataLockItem =>
      'Kyçeni këtë element për të parandaluar ndryshimet e ardhshme të metadatave';

  @override
  String get adminMetadataEnabledFields => 'Fushat e aktivizuara';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Hiqni shenjën nga një fushë për ta kyçur dhe për të parandaluar ndryshimin e të dhënave të saj.';

  @override
  String get adminMetadataLockFieldName => 'Emri';

  @override
  String get adminMetadataLockFieldOverview => 'Vështrim i përgjithshëm';

  @override
  String get adminMetadataLockFieldGenres => 'Zhanret';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Vlerësimi prindëror';

  @override
  String get adminMetadataLockFieldCast => 'Personat';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Vendndodhjet e prodhimit';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Vendlindja';

  @override
  String get adminMetadataLockFieldRuntime => 'Koha e ekzekutimit';

  @override
  String get adminMetadataLockFieldStudios => 'Studiot';

  @override
  String get adminMetadataLockFieldTags => 'Etiketat';

  @override
  String get adminMetadataGenres => 'Zhanret';

  @override
  String get adminMetadataTags => 'Etiketat';

  @override
  String get adminMetadataStudios => 'Studiot';

  @override
  String get adminMetadataPeople => 'Njerëzit';

  @override
  String get adminMetadataAddGenre => 'Shto zhanër';

  @override
  String get adminMetadataAddTag => 'Shto etiketë';

  @override
  String get adminMetadataAddStudio => 'Shto studio';

  @override
  String get adminMetadataAddPerson => 'Shto person';

  @override
  String get adminMetadataEditPerson => 'Redakto personin';

  @override
  String get adminMetadataRole => 'Roli';

  @override
  String get adminMetadataImagePrimary => 'fillore';

  @override
  String get adminMetadataImageBackdrop => 'Sfondi';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Baner';

  @override
  String get adminMetadataImageThumb => 'Gishti i madh';

  @override
  String get adminMetadataProvider => 'Ofruesi';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Imazhi $imageType u përditësua';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Imazhi $imageType u ngarkua';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Imazhi $imageType u fshi';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Shkarkimi i imazhit dështoi: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Leximi i imazhit të zgjedhur dështoi';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Ngarkimi i imazhit dështoi: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Fshi imazhin $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Kjo heq imazhin aktual nga artikulli.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Fshirja e imazhit dështoi: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Zgjidh imazhin $imageType';
  }

  @override
  String get adminMetadataUpload => 'Ngarko';

  @override
  String get adminMetadataUpdate => 'Përditëso';

  @override
  String get adminMetadataRemoteImage => 'Imazhi në distancë';

  @override
  String get adminPluginsInstalled => 'Instaluar';

  @override
  String get adminPluginsCatalog => 'Katalogu';

  @override
  String get adminPluginsActive => 'Aktiv';

  @override
  String get adminPluginsRestart => 'Rinis';

  @override
  String get adminPluginsRestartRequired => 'Kërkohet rinisje';

  @override
  String get adminPluginsNoSearchResults =>
      'Asnjë shtojcë nuk përputhet me kërkimin tuaj';

  @override
  String get adminPluginsNoneInstalled => 'Asnjë shtojcë e instaluar';

  @override
  String get adminPluginsNoneActive => 'Nuk ka shtojca aktive';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Asnjë shtojcë nuk kërkon rinisjen e serverit';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Përditësim i disponueshëm: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Ofrohet përditësim';

  @override
  String get adminPluginsPendingRemoval => 'Në pritje të heqjes pas rinisjes';

  @override
  String get adminPluginsChangesPending => 'Ndryshimet në pritje të rinisjes';

  @override
  String get adminPluginsEnable => 'Aktivizo';

  @override
  String get adminPluginsDisable => 'Çaktivizo';

  @override
  String get adminPluginsInstallUpdate => 'Instalo përditësimin';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Instalo përditësimin (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Asnjë paketë nuk përputhet me kërkimin tuaj';

  @override
  String get adminPluginsCatalogEmpty => 'Nuk ka paketa në dispozicion';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" po instalohet...';
  }

  @override
  String get adminPluginDetailExperimental => 'Integrimi Eksperimental';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integrimi i cilësimeve të shtojcave është ende eksperimental. Disa fusha ose paraqitje mund të mos paraqiten ende si duhet.';

  @override
  String get adminPluginDetailToggle404 =>
      'Ndërrimi i pjesës shtesë dështoi. Serveri nuk mund ta gjente këtë version të shtojcës. Provoni të rifreskoni shtojcat, më pas riprovoni.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Ndërrimi i pjesës shtesë dështoi. Ju lutemi kontrolloni regjistrat e serverit për detaje.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Cilësimet e $name';
  }

  @override
  String get adminPluginDetailDetails => 'Detajet';

  @override
  String get adminPluginDetailDeveloper => 'Zhvilluesi';

  @override
  String get adminPluginDetailRepository => 'Depoja';

  @override
  String get adminPluginDetailBundled => 'Të paketuara';

  @override
  String get adminPluginDetailEnablePlugin => 'Aktivizo Plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'Kërkohet një rinisje e serverit që ndryshimet të hyjnë në fuqi.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Kjo shtojcë do të hiqet pas rinisjes së serverit.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Kjo shtojcë ka mosfunksionuar dhe mund të mos funksionojë siç duhet.';

  @override
  String get adminPluginDetailNotSupported =>
      'Kjo shtojcë nuk mbështetet nga versioni aktual i serverit.';

  @override
  String get adminPluginDetailSuperseded =>
      'Kjo shtojcë është zëvendësuar nga një version më i ri.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Ngarkimi i depove dështoi: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Hiq depo';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Jeni i sigurt që doni të hiqni \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Hiq';

  @override
  String adminReposSaveFailed(String error) {
    return 'Ruajtja e depove dështoi: $error';
  }

  @override
  String get adminReposEmpty => 'Asnjë depo nuk është konfiguruar';

  @override
  String get adminReposEmptySubtitle =>
      'Shto një depo për të shfletuar shtojcat e disponueshme';

  @override
  String get adminReposUnnamed => '(pa emër)';

  @override
  String get adminReposEditTitle => 'Redakto depo';

  @override
  String get adminReposAddTitle => 'Shto depo';

  @override
  String get adminReposUrl => 'URL e depove';

  @override
  String get adminReposNameHint => 'p.sh. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL e pavlefshme';

  @override
  String get adminGeneralSettingsTitle => 'Cilësimet e përgjithshme';

  @override
  String get adminGeneralMetadataLanguage =>
      'Gjuha e preferuar e meta të dhënave';

  @override
  String get adminGeneralMetadataLanguageHint => 'p.sh. en, de, fr';

  @override
  String get adminGeneralMetadataCountry =>
      'Vendi i preferuar i meta të dhënave';

  @override
  String get adminGeneralMetadataCountryHint => 'p.sh. SHBA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Konkurrenca e skanimit të bibliotekës';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Kufiri i kodimit paralel të imazhit';

  @override
  String get adminUnknownError => 'Gabim i panjohur';

  @override
  String get adminBrowse => 'Shfletoni';

  @override
  String get adminCloseBrowser => 'Mbyll shfletuesin';

  @override
  String get adminNetworkingTitle => 'Rrjetëzimi';

  @override
  String get adminNetworkingRestartWarning =>
      'Ndryshimet në cilësimet e rrjetit mund të kërkojnë rinisjen e serverit.';

  @override
  String get adminNetworkingEnableHttps => 'Aktivizo HTTPS';

  @override
  String get adminNetworkingAddressHint => 'p.sh. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'përfaqësues të njohur';

  @override
  String get adminNetworkingProxyHint => 'p.sh. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Lista e bardhë';

  @override
  String get adminNetworkingBlacklist => 'Lista e zezë';

  @override
  String get adminNetworkingAddEntry => 'Shto hyrje';

  @override
  String get adminBrandingTitle => 'Markimi';

  @override
  String get adminBrandingLoginDisclaimer => 'Mohim identifikimi';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML shfaqet poshtë formularit të hyrjes';

  @override
  String get adminBrandingCustomCss => 'CSS e personalizuar';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS e personalizuar e aplikuar në ndërfaqen e uebit';

  @override
  String get adminBrandingEnableSplash => 'Aktivizo spërkatjen e ekranit';

  @override
  String get adminBrandingSplashUpload => 'Ngarko imazh';

  @override
  String get adminBrandingSplashUploaded => 'Ekrani i nisjes u përditësua';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Ngarkimi i ekranit të nisjes dështoi';

  @override
  String get adminBrandingSplashDeleted => 'Ekrani i nisjes u hoq';

  @override
  String get adminBrandingNoSplash => 'Pa ekran nisjeje të personalizuar';

  @override
  String get adminPlaybackHwAccel => 'Përshpejtimi i harduerit';

  @override
  String get adminPlaybackHwAccelLabel => 'Përshpejtimi i harduerit';

  @override
  String get adminPlaybackEnableHwEncoding => 'Aktivizo kodimin e harduerit';

  @override
  String get adminPlaybackQsvDevice => 'Pajisja QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Aktivizo dekoduesin e përmirësuar NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Parapëlqe dekoduesin harduerik origjinal të sistemit';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Dekodim HEVC 10-bit';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Dekodim VP9 10-bit';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'Dekodim HEVC RExt 8/10-bit';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'Dekodim HEVC RExt 12-bit';

  @override
  String get adminPlaybackHwEncodingSection => 'Kodimi harduerik';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Lejo kodimin HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Lejo kodimin AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Aktivizo koduesin Intel H.264 me konsum të ulët';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Aktivizo koduesin Intel HEVC me konsum të ulët';

  @override
  String get adminPlaybackToneMapping => 'Hartëzimi i toneve';

  @override
  String get adminPlaybackEnableTonemapping => 'Aktivizo hartëzimin e toneve';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Aktivizo hartëzimin e toneve VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Aktivizo hartëzimin e toneve VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Algoritmi i hartëzimit të toneve';

  @override
  String get adminPlaybackTonemappingMode =>
      'Modaliteti i hartëzimit të toneve';

  @override
  String get adminPlaybackTonemappingRange => 'Gama e hartëzimit të toneve';

  @override
  String get adminPlaybackTonemappingDesat => 'Çngopja e hartëzimit të toneve';

  @override
  String get adminPlaybackTonemappingPeak => 'Kulmi i hartëzimit të toneve';

  @override
  String get adminPlaybackTonemappingParam =>
      'Parametri i hartëzimit të toneve';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Ndriçimi i hartëzimit të toneve VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrasti i hartëzimit të toneve VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Paracaktimi i koduesit';

  @override
  String get adminPlaybackH264Crf => 'CRF i kodimit H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF i kodimit H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Metoda e çndërthurjes';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Dyfisho shpejtësinë e kuadrove gjatë çndërthurjes';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'Aktivizo kodimin audio VBR';

  @override
  String get adminPlaybackDownmixBoost =>
      'Forcimi i përzierjes poshtë të audios';

  @override
  String get adminPlaybackDownmixAlgorithm =>
      'Algoritmi i përzierjes poshtë në stereo';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Madhësia maksimale e radhës së multipleksimit';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Kodimi';

  @override
  String get adminPlaybackEncodingThreads => 'Temat e kodimit';

  @override
  String get adminPlaybackFallbackFont => 'Aktivizo fontin e dytë';

  @override
  String get adminPlaybackFallbackFontPath => 'Rruga e kthimit të shkronjave';

  @override
  String get adminPlaybackStreaming => 'Transmetim';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audiolibra';

  @override
  String get adminStreamingBitrateLimit =>
      'Kufiri i shpejtësisë së biteve të klientit në distancë (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Lëreni bosh ose 0 për të pakufizuar';

  @override
  String get adminTrickplayHwAccel => 'Aktivizo përshpejtimin e harduerit';

  @override
  String get adminTrickplayHwEncoding => 'Aktivizo kodimin e harduerit';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Aktivizo nxjerrjen vetëm të kornizës së çelësit';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Saktësi më e shpejtë por më e ulët';

  @override
  String get adminTrickplayNonBlocking => 'Jo bllokues';

  @override
  String get adminTrickplayBlocking => 'Bllokimi';

  @override
  String get adminTrickplayPriorityHigh => 'Lartë';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Mbi normalen';

  @override
  String get adminTrickplayPriorityNormal => 'Normale';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Nën normale';

  @override
  String get adminTrickplayPriorityIdle => 'I papunë';

  @override
  String get adminTrickplayImageSettings => 'Cilësimet e imazhit';

  @override
  String get adminTrickplayInterval => 'Intervali (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Sa shpesh për të kapur korniza';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Gjerësia e pikselëve të ndara me presje (p.sh. 320)';

  @override
  String get adminTrickplayQuality => 'Cilësia';

  @override
  String get adminTrickplayQScale => 'Shkalla e cilësisë';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Vlerat më të ulëta = cilësi më të mirë, skedarë më të mëdhenj';

  @override
  String get adminTrickplayJpegQuality => 'Cilësi JPEG';

  @override
  String get adminTrickplayProcessing => 'Përpunimi';

  @override
  String get adminTasksEmpty => 'Nuk u gjetën detyra të planifikuara';

  @override
  String get adminTasksNoFilterMatch =>
      'Asnjë detyrë nuk përputhet me filtrin aktual';

  @override
  String get adminTaskCancelling => 'Po anulohet...';

  @override
  String get adminTaskRunning => 'Duke vrapuar...';

  @override
  String get adminTaskNeverRun => 'Mos vraponi kurrë';

  @override
  String get adminTaskStop => 'Ndalo';

  @override
  String get adminRunningTasks => 'Detyrat në ekzekutim';

  @override
  String get adminTaskRun => 'Vraponi';

  @override
  String get adminTaskDetailLastExecution => 'Ekzekutimi i fundit';

  @override
  String get adminTaskDetailStarted => 'Filloi';

  @override
  String get adminTaskDetailEnded => 'Përfundoi';

  @override
  String get adminTaskDetailDuration => 'Kohëzgjatja';

  @override
  String get adminTaskDetailErrorLabel => 'Gabim:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Çdo ditë në $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Çdo $day në $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Në fillimin e aplikacionit';

  @override
  String get adminTaskTriggerTypeDaily => 'Ditore';

  @override
  String get adminTaskTriggerTypeWeekly => 'Javore';

  @override
  String get adminTaskTriggerTypeInterval => 'Në një interval';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervali';

  @override
  String get adminTaskTriggerEveryHour => 'Çdo orë';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orë',
      one: '1 orë',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Koha';

  @override
  String get adminActivityJustNow => 'Vetëm tani';

  @override
  String get adminActivityLastHour => 'Ora e fundit';

  @override
  String get adminActivityToday => 'Sot';

  @override
  String get adminActivityYesterday => 'Dje';

  @override
  String get adminActivityOlder => 'Më të vjetër';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days ditë më parë';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours orë më parë';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes min më parë';
  }

  @override
  String get adminActivityNow => 'tani';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours orë';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days ditë';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'Konfiguro gjenerimin e imazheve Trickplay për miniaturat e paraparjes gjatë lëvizjes.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Porta publike HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'URL-ja bazë';

  @override
  String get adminNetworkingBaseUrlHint => 'p.sh. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Porta publike HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Kërko HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Ridrejto të gjitha kërkesat në largësi drejt HTTPS. Nuk ka efekt nëse serveri nuk ka certifikatë të vlefshme.';

  @override
  String get adminNetworkingCertPassword => 'Fjalëkalimi i certifikatës';

  @override
  String get adminNetworkingEnableIpv4 => 'Aktivizo IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Aktivizo IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Rrjetet LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Filtri IP në distancë';

  @override
  String get adminPlaybackVaapiDevice => 'Pajisja VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = automatik';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Rruga e transkodimit të temperaturës';

  @override
  String get adminPlaybackSegmentDeletion => 'Lejo fshirjen e segmentit';

  @override
  String get adminPlaybackSegmentKeep => 'Ruajtja e segmentit (sekonda)';

  @override
  String get adminPlaybackThrottleBuffering => 'Mbyllja e mbytjes';

  @override
  String get adminPlaybackThrottleDelay => 'Vonesa e kufizimit (sekonda)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Lejo nxjerrjen e titrave në çast';

  @override
  String get adminResumeMinPct => 'Përqindja minimale e rinisë';

  @override
  String get adminResumeMinPctSubtitle =>
      'Përmbajtja duhet të luhet përtej kësaj përqindje për të kursyer përparimin';

  @override
  String get adminResumeMaxPct => 'Përqindja maksimale e rinisë';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Përmbajtja konsiderohet e luajtur plotësisht pas kësaj përqindje';

  @override
  String get adminResumeMinDuration =>
      'Kohëzgjatja minimale e rifillimit (sekonda)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Artikujt më të shkurtër se kjo nuk mund të rifillohen';

  @override
  String get adminTrickplayScanBehavior => 'Skanoni sjelljen';

  @override
  String get adminTrickplayProcessPriority => 'Prioriteti i procesit';

  @override
  String get adminTrickplayTileWidth => 'Gjerësia e pllakës';

  @override
  String get adminTrickplayTileHeight => 'Lartësia e pllakave';

  @override
  String get adminTrickplayProcessThreads => 'Përpunoni fijet';

  @override
  String get adminTrickplayWidthResolutions => 'Rezolucionet e gjerësisë';

  @override
  String get adminMetadataDefault => 'E paracaktuar';

  @override
  String get adminMetadataContentTypeUpdated =>
      'Lloji i përmbajtjes u përditësua';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Përditësimi i llojit të përmbajtjes dështoi: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Pragu i ngadaltë i përgjigjes (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Aktivizo paralajmërimet për përgjigje të ngadalta';

  @override
  String get adminGeneralQuickConnect => 'Aktivizo Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Serveri';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Shtigjet';

  @override
  String get adminGeneralSectionPerformance => 'Performanca';

  @override
  String get adminGeneralCachePath => 'Rruga e cache-it';

  @override
  String get adminGeneralMetadataPath => 'Rruga e meta të dhënave';

  @override
  String get adminGeneralServerName => 'Emri i serverit';

  @override
  String get adminGeneralDisplayLanguage => 'Gjuha e parapëlqyer e shfaqjes';

  @override
  String get adminSettingsLoadFailed => 'Ngarkimi i cilësimeve dështoi';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Përditësimi i hartëzimeve dështoi: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Kufiri kohor: $duration';
  }

  @override
  String get folders => 'Dosjet';

  @override
  String get libraries => 'Bibliotekat';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay është çaktivizuar';

  @override
  String get syncPlayDisabledMessage =>
      'Aktivizo SyncPlay te Cilësimet për të përdorur riprodhimin e sinkronizuar.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Serveri nuk mbështetet';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay kërkon një server Jellyfin. Serveri aktual nuk e mbështet atë.';

  @override
  String get syncPlayGroupFallbackName => 'Grupi SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Grupi SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# pjesëmarrës',
      one: '# pjesëmarrës',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Injoro pritjen';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Mos e mbani grupin lart ndërsa kjo pajisje është në bufer';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Vazhdoni në nivel lokal pa pritur anëtarë të ngadaltë';

  @override
  String get syncPlayRepeat => 'Përsëriteni';

  @override
  String get syncPlayRepeatSubtitle =>
      'Përsëritni një element ose të gjithë radhën';

  @override
  String get syncPlayRepeatOne => 'Një';

  @override
  String get syncPlayShuffleSubtitle =>
      'Luani radhën sipas rendit ose të përzier';

  @override
  String get syncPlayShuffleModeShuffled => 'Përzihet';

  @override
  String get syncPlayShuffleModeSorted => 'Të renditura';

  @override
  String get syncPlayParticipantYou => 'Ju';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'asgjë në radhë ende';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Të tjerët mund të bashkohen nga ekrani i tyre SyncPlay për sa kohë ekziston ky grup.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sinkronizoni radhën aktuale të riprodhimit';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Zëvendësoni radhën e grupit me atë që po luhet në nivel lokal';

  @override
  String get syncPlayLeaveGroup => 'Largohu nga grupi';

  @override
  String get syncPlayGroupQueue => 'Radha e grupit';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Artikulli $index';
  }

  @override
  String get syncPlayPlayNow => 'Luaj tani';

  @override
  String get syncPlayCreateNewGroup => 'Krijo një grup të ri';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Shikoni së bashku me të gjithë ata që bashkohen';

  @override
  String get syncPlayGroupName => 'Emri i grupit';

  @override
  String get syncPlayDefaultGroupName => 'Grupi im SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Krijo grup';

  @override
  String get syncPlayAvailableGroups => 'Grupet e disponueshme';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Grupet e disponueshme · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Nuk ka grupe të disponueshme';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Grupet që krijojnë të tjerët në këtë server do të shfaqen këtu.';

  @override
  String get syncPlayJoinGroupQuestion => 'Bashkohu me grupin SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Bashkimi në një grup SyncPlay mund të zëvendësojë radhën tuaj aktuale të riprodhimit. Të vazhdohet?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Bashkimi në një grup mund të zëvendësojë radhën tuaj aktuale të luajtjes.';

  @override
  String get syncPlayJoin => 'Bashkohu';

  @override
  String get syncPlayStateIdle => 'I papunë';

  @override
  String get syncPlayStateWaiting => 'Në pritje';

  @override
  String get syncPlayStatePaused => 'Në pauzë';

  @override
  String get syncPlayStatePlaying => 'Duke luajtur';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName u bashkua me grupin SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName u largua nga grupi SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Qasja në SyncPlay u refuzua';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Ju nuk keni akses në një ose më shumë artikuj në këtë grup SyncPlay. Kërkojini pronarit të grupit të verifikojë lejet e bibliotekës ose të zgjedhë një radhë tjetër.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Po sinkronizohet luajtja me $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Kërkimi zanor nuk ofrohet.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Luajtja e drejtpërdrejtë e Dolby Vision dështoi';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Luajtja direkte dështoi në fillimin e këtij transmetimi Dolby Vision. Riprovoni të përdorni transkodin e serverit?';

  @override
  String get retryWithTranscode => 'Provo sërish me transkod';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision nuk mbështetet';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Kjo pajisje nuk mund të dekodojë drejtpërdrejt përmbajtjen e Dolby Vision. Përdorni HDR10 rezervë ose kërkoni transkodimin e serverit.';

  @override
  String get rememberMyChoice => 'Mbani mend zgjedhjen time';

  @override
  String get playHdr10Fallback => 'Luaj HDR10 rikthim';

  @override
  String get requestTranscode => 'Kërko transkod';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# rreshta të zbuluar',
      one: '# rresht i zbuluar',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Shih të gjitha';

  @override
  String get noItems => 'Nuk ka artikuj';

  @override
  String get switchUser => 'Ndërro përdorues';

  @override
  String get remoteControl => 'Telekomandë';

  @override
  String get mediaBarLoading => 'Shiriti i medias po ngarkohet...';

  @override
  String get mediaBarError => 'Shiriti i medias nuk u ngarkua';

  @override
  String get offlineServerUnavailable =>
      'Lidhur me internetin, por serveri aktual nuk është i disponueshëm.';

  @override
  String get offlineNoInternet =>
      'Ju jeni jashtë linje. Vetëm përmbajtja e shkarkuar është e disponueshme.';

  @override
  String get offlineFileNotAvailable => 'Skedari nuk disponohet';

  @override
  String get offlineSwitchServer => 'Ndërroni serverin';

  @override
  String get offlineSavedMedia => 'Media e ruajtur';

  @override
  String get offlineBannerTitle => 'Jeni jashtë linje';

  @override
  String get offlineBannerSubtitle => 'Po shfaqen shkarkimet tuaja';

  @override
  String get serverUnreachableBannerTitle => 'Serveri juaj nuk arrihet';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Po luhet nga shkarkimet derisa të rikthehet';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Riprodhimi në distancë';

  @override
  String castControlFailed(String error) {
    return 'Kontrolli i transmetimit dështoi: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Kontrollet e $kind';
  }

  @override
  String get castDeviceVolume => 'Volumi i pajisjes';

  @override
  String get castVolumeUnavailable => 'I padisponueshëm';

  @override
  String castStopKind(String kind) {
    return 'Ndalo $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Titra';

  @override
  String get pinConfirmTitle => 'Konfirmo PIN-in';

  @override
  String get pinSetTitle => 'Cakto PIN';

  @override
  String get pinEnterTitle => 'Fut kodin PIN';

  @override
  String get pinReenterToConfirm => 'Rifusni kodin PIN për ta konfirmuar';

  @override
  String pinEnterNDigit(int length) {
    return 'Vendosni një PIN me $length shifra';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Vendosni PIN-in tuaj me $length shifra';
  }

  @override
  String get kidsMode => 'Modaliteti për fëmijë';

  @override
  String get kidsModeSubtitle =>
      'Thjeshtoni aplikacionin dhe kyçni daljen me një PIN';

  @override
  String get kidsModeExit => 'Dilni nga modaliteti për fëmijë';

  @override
  String get kidsModeExitSubtitle =>
      'Vendosni PIN-in tuaj për të rikthyer aplikacionin e plotë';

  @override
  String get kidsModeNoPin =>
      'Nuk ka PIN për Modalitetin për fëmijë në këtë pajisje, ndaj Modaliteti për fëmijë mbetet aktiv. Pastrimi i të dhënave të aplikacionit e çaktivizon.';

  @override
  String get kidsShowsTitle => 'Serialet e mia';

  @override
  String get kidsShowsSayIt => 'Thuaje';

  @override
  String get kidsShowsSpellIt => 'Gërmëzoje';

  @override
  String get kidsShowsEmpty => 'Ende nuk ka seriale këtu';

  @override
  String get kidsSpellPickLetter => 'Zgjidh një shkronjë';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Asgjë me emrin “$letters”';
  }

  @override
  String get kidsSpellTryAnother =>
      'Provo një shkronjë tjetër ose zgjidh njërën prej këtyre';

  @override
  String get kidsMoviesTitle => 'Filmat e mi';

  @override
  String get kidsMoviesEmpty => 'Ende nuk ka filma këtu';

  @override
  String get kidsGamesTitle => 'Lojërat e mia';

  @override
  String get kidsGamesEmpty => 'Ende nuk ka lojëra këtu';

  @override
  String kidsHomeGreeting(String name) {
    return 'Përshëndetje, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Pyet $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'U dërgon një mesazh për të çaktivizuar Modalitetin për fëmijë';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first ose $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Po pritet përgjigje nga $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title tha po';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title tha jo tani';
  }

  @override
  String get kidsModeAskEnded =>
      'Askush nuk u përgjigj. Mund të pyesësh përsëri më vonë.';

  @override
  String get kidsModeAskFailed => 'Mesazhi nuk u dërgua. Provo përsëri.';

  @override
  String kidsAskTitle(String name) {
    return '$name dëshiron të dalë nga modaliteti për fëmijë';
  }

  @override
  String kidsAskBody(String name) {
    return 'Miratimi çaktivizon modalitetin për fëmijë në pajisjen që po përdor $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Modaliteti për fëmijë po çaktivizohet për $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Modaliteti për fëmijë mbetet aktiv për $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title është përgjigjur tashmë';
  }

  @override
  String get kidsAskGone => 'Kjo kërkesë ka përfunduar';

  @override
  String get kidsAskInKidsMode =>
      'Kjo pajisje është në modalitetin për fëmijë, ndaj një i rritur duhet të përgjigjet nga pajisja e tij.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Shkruani kodin PIN të modalitetit për fëmijë për të kaluar te $name';
  }

  @override
  String get kidsPlayerWords => 'Fjalët në ekran';

  @override
  String get kidsPlayerAlmostDone => 'Pothuajse mbaroi!';

  @override
  String get pinIncorrect => 'PIN i pasaktë';

  @override
  String pinTryAgainIn(String wait) {
    return 'Shumë përpjekje. Provoni përsëri pas $wait.';
  }

  @override
  String get pinMismatch => 'PIN-et nuk përputhen';

  @override
  String get pinForgot => 'Keni harruar kodin PIN?';

  @override
  String get pinClear => 'Pastro';

  @override
  String get pinBackspace => 'Kthim prapa';

  @override
  String get quickConnectAuthorized => 'Kërkesa Quick Connect u autorizua.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Kodi Quick Connect është i pavlefshëm ose ka skaduar.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect nuk mbështetet në këtë server.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Autorizimi i kodit Quick Connect dështoi.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect është i çaktivizuar në këtë server.';

  @override
  String get quickConnectForbidden =>
      'Llogaria juaj nuk mund ta autorizojë këtë kërkesë Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Kodi Quick Connect nuk u gjet. Provo një kod të ri.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect dështoi: $message';
  }

  @override
  String get quickConnectEnterCode => 'Fut kodin';

  @override
  String get quickConnectAuthorize => 'Autorizoni';

  @override
  String remoteCommandFailed(String error) {
    return 'Komanda dështoi: $error';
  }

  @override
  String get remoteControlTitle => 'Telekomandë';

  @override
  String get remoteFailedToLoadSessions => 'Ngarkimi i seancave dështoi';

  @override
  String get remoteNoSessions => 'Nuk ka seanca të kontrollueshme';

  @override
  String get remoteStartPlayback => 'Filloni riprodhimin në një pajisje tjetër';

  @override
  String get unknownUser => 'E panjohur';

  @override
  String get unknownItem => 'E panjohur';

  @override
  String get remoteNothingPlaying => 'Asgjë nuk luhet në këtë seancë';

  @override
  String get castingStarted => 'Transmetimi filloi në pajisjen e zgjedhur';

  @override
  String castingFailed(String error) {
    return 'Nisja e transmetimit dështoi: $error';
  }

  @override
  String get noRemoteDevices =>
      'Nuk disponohen pajisje riprodhimi në distancë.';

  @override
  String get noRemoteDevicesIos =>
      'Nuk disponohen pajisje riprodhimi në distancë.\n\nNë iOS, objektivat e AirPlay mund të mos jenë të disponueshëm në simulator.';

  @override
  String get trackActionPlayNext => 'Luaj Tjetra';

  @override
  String get trackActionViewDetails => 'Shiko Detajet';

  @override
  String get trackActionAddToQueue => 'Shto në radhë';

  @override
  String get trackActionAddToPlaylist => 'Shto në listën e luajtjes';

  @override
  String get trackActionCancelDownload => 'Anulo shkarkimin';

  @override
  String get trackActionDeleteFromPlaylist => 'Fshi nga lista e luajtjes';

  @override
  String get trackActionMoveUp => 'Lëviz lart';

  @override
  String get trackActionMoveDown => 'Lëvizni Poshtë';

  @override
  String get trackActionRemoveFromFavorites => 'Hiq nga të preferuarat';

  @override
  String get trackActionAddToFavorites => 'Shto në të preferuarat';

  @override
  String get trackActionGoToAlbum => 'Shkoni te Albumi';

  @override
  String get trackActionGoToArtist => 'Shkoni te Artisti';

  @override
  String trackActionDownloading(String name) {
    return 'Po shkarkohet $name...';
  }

  @override
  String get trackActionDeletedFile => 'Skedari i shkarkuar u fshi';

  @override
  String get trackActionDeleteFileFailed =>
      'Skedari i shkarkuar nuk mund të fshihej';

  @override
  String get shuffleBy => 'Përzierje By';

  @override
  String get shuffleLibrary => 'Biblioteka';

  @override
  String get shuffleGenre => 'Zhanri';

  @override
  String get posterDisplayTitle => 'Ekrani';

  @override
  String get posterImageType => 'Lloji i imazhit';

  @override
  String get imageTypePoster => 'Poster';

  @override
  String get imageTypeThumbnail => 'Miniatura';

  @override
  String get imageTypeBanner => 'Baner';

  @override
  String get playlistAddFailed => 'Shtimi në listën e luajtjes dështoi';

  @override
  String get playlistCreateFailed => 'Krijimi i listës për luajtje dështoi';

  @override
  String get playlistNew => 'Lista e re e luajtjes';

  @override
  String get playlistCreate => 'Krijo';

  @override
  String get playlistCreateNew => 'Krijo listë të re dëgjimi';

  @override
  String get playlistNoneFound => 'Nuk u gjet asnjë listë për luajtje';

  @override
  String get addToPlaylist => 'Shto në listën e luajtjes';

  @override
  String get removeFromPlaylist => 'Hiq nga lista e luajtjes';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Të hiqet $item nga $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Nuk u hoq dot nga lista e luajtjes';

  @override
  String get lyricsNotAvailable => 'Nuk ka tekste të disponueshme';

  @override
  String get upNext => 'Në vazhdim';

  @override
  String get playNext => 'Luaj Tjetra';

  @override
  String get stillWatchingContent =>
      'Riprodhimi është ndërprerë. A jeni ende duke parë?';

  @override
  String get stillWatchingStop => 'Ndalo';

  @override
  String get stillWatchingContinue => 'Vazhdoni';

  @override
  String skipSegment(String segment) {
    return 'Kapërce $segment';
  }

  @override
  String get liveTv => 'TV drejtpërdrejt';

  @override
  String get continueWatchingAndNextUp => 'Vazhdo të shikosh dhe më pas';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Po shkarkohet $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Po shkarkohet $fileName';
  }

  @override
  String get nextEpisode => 'Episodi i radhës';

  @override
  String get moreFromThisSeason => 'Më shumë nga ky sezon';

  @override
  String get playerTooltipPlaybackSpeed => 'Shpejtësia e riprodhimit';

  @override
  String get playerTooltipCastControls => 'Kontrollet e Cast';

  @override
  String get playerTooltipPlaybackQuality => 'Shpejtësia e biteve';

  @override
  String get playerTooltipEnterFullscreen => 'Hyni në ekran të plotë';

  @override
  String get playerTooltipExitFullscreen => 'Dilni nga ekrani i plotë';

  @override
  String get playerTooltipFloatOnTop => 'Notoni në krye';

  @override
  String get playerTooltipExitFloatOnTop => 'Çaktivizoni notimin në krye';

  @override
  String get playerTooltipPictureInPicture => 'Figura në figurë';

  @override
  String get playerTooltipExitPictureInPicture => 'Dil nga figura në figurë';

  @override
  String get playerPlayingInPictureInPicture =>
      'Po luhet në modalitetin figurë në figurë';

  @override
  String get playerTooltipLockLandscape => 'Peizazhi i bllokimit';

  @override
  String get playerTooltipUnlockOrientation => 'Lejo rrotullimin';

  @override
  String get playerTooltipPrevious => 'E mëparshmja';

  @override
  String get playerTooltipSeekBack => 'Kërkoni prapa';

  @override
  String get playerTooltipSeekForward => 'Kërkoni përpara';

  @override
  String get playerTooltipMinimize => 'Minimizo luajtësin';

  @override
  String get miniPlayerOpenPlayer => 'Hap luajtësin';

  @override
  String get contextMenuMarkWatched => 'Shënoni si të shikuar';

  @override
  String get contextMenuMarkUnwatched => 'Shëno si të pashikuar';

  @override
  String get contextMenuAddToFavorites => 'Shto në të preferuarat';

  @override
  String get contextMenuRemoveFromFavorites => 'Hiq nga të preferuarat';

  @override
  String get contextMenuGoToSeason => 'Shko te sezoni';

  @override
  String get contextMenuGoToSeries => 'Shkoni te Seria';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Fshih nga \"Vazhdo shikimin\"';

  @override
  String get contextMenuHideFromNextUp => 'Fshih nga \"Në vijim\"';

  @override
  String get contextMenuAddToCollection => 'Shto në koleksion';

  @override
  String get contextMenuRemoveFromCollection => 'Hiq nga koleksioni';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Të hiqet $item nga $collection? Artikulli mbetet në bibliotekën tuaj.';
  }

  @override
  String get removeFromCollectionFailed => 'Nuk u hoq dot nga koleksioni';

  @override
  String get settingsAdministrationSubtitle =>
      'Hyni në panelin e administrimit të serverit';

  @override
  String get settingsDynamicContent => 'Përmbajtja dinamike';

  @override
  String get settingsDynamicContentSubtitle =>
      'Shiriti i medias dhe mbivendosja vizuale';

  @override
  String get settingsAboutSubtitle =>
      'Versioni i aplikacionit, informacioni ligjor dhe kreditet';

  @override
  String get settingsSortServersBy => 'Rendit serverët sipas';

  @override
  String get settingsLastUsed => 'Përdorimi i fundit';

  @override
  String get settingsAlphabetical => 'Alfabetike';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Lejo certifikatat e vetënënshkruara';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Beso serverët që përdorin certifikata TLS të vetënënshkruara ose me CA private. Aktivizoje vetëm për serverët që kontrollon vetë. Kjo çaktivizon vlerësimin e certifikatave për të gjitha lidhjet.';

  @override
  String get untrustedServerCertificate =>
      'Certifikata e këtij serveri nuk është e besuar. Nëse është serveri juaj dhe përdor një certifikatë të vetënënshkruar ose private, mund ta lejoni këtu.';

  @override
  String get clientCertTitle => 'Certifikata e klientit';

  @override
  String clientCertHost(String host) {
    return 'Certifikatë për $host';
  }

  @override
  String get clientCertChooseFile => 'Zgjidh skedarin';

  @override
  String get clientCertPassword => 'Fjalëkalimi i certifikatës';

  @override
  String get clientCertStartUpload => 'Dërgo nga telefoni';

  @override
  String get clientCertUploadHint =>
      'Skanoni këtë kod me telefonin tuaj ose hapni adresën në shfletuesin e tij, pastaj zgjidhni skedarin dhe shkruani fjalëkalimin e tij.';

  @override
  String get clientCertStopUpload => 'Ndalo pritjen';

  @override
  String get clientCertNoFileData =>
      'Skedari nuk mund të lexohej. Provoni përsëri.';

  @override
  String get clientCertPickFailed => 'Zgjedhësi i skedarëve nuk mund të hapej.';

  @override
  String get clientCertUploadFailed =>
      'Faqja e ngarkimit nuk mund të nisej. Provoni përsëri.';

  @override
  String get clientCertNoSecureStorage =>
      'Kjo pajisje nuk ka hapësirë të sigurt ruajtjeje, ndaj certifikata nuk mund të ruhet. Në Linux, instaloni libsecret dhe provoni përsëri.';

  @override
  String get clientCertDecodeFailed =>
      'Ky skedar nuk mund të lexohej si certifikatë. Sigurohuni që të jetë skedar .p12 ose .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Ky fjalëkalim nuk e zhbllokon këtë certifikatë.';

  @override
  String get clientCertRequired =>
      'Ky server kërkon një certifikatë klienti (mTLS). Shtoni një të tillë për këtë host për të vazhduar.';

  @override
  String clientCertExpired(String date) {
    return 'Certifikata për këtë server ka skaduar më $date. Zëvendësojeni për të vazhduar.';
  }

  @override
  String get clientCertAddButton => 'Shto certifikatë klienti';

  @override
  String get settingsClientCertificates => 'Certifikatat e klientit';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Certifikatat që aplikacioni u paraqet serverëve që kërkojnë një të tillë (mTLS)';

  @override
  String get clientCertSubject => 'Subjekti';

  @override
  String clientCertExpires(String date) {
    return 'Skadon më $date';
  }

  @override
  String get clientCertReplace => 'Zëvendëso';

  @override
  String get clientCertAdd => 'Shto certifikatë';

  @override
  String get clientCertAddHostPrompt =>
      'Cili host i serverit ka nevojë për certifikatë?';

  @override
  String get itemBlockedByParentalControls => 'Kjo nuk është e disponueshme';

  @override
  String get blockedRatingsCeilingHint =>
      'Bllokimi i një vlerësimi bllokon gjithashtu çdo vlerësim më të lartë se ai.';

  @override
  String get blockedRatingsUnrankedSection => 'Bllokon vetëm veten';

  @override
  String get settingsHomePage => 'Faqja kryesore';

  @override
  String get settingsTwentyFourHourClock => 'Ora 24-orëshe';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Përdorni formatimin e orës 24-orëshe kudo që të shfaqet ora';

  @override
  String get settingsDateFormat => 'Formati i datës';

  @override
  String get settingsDateFormatDescription =>
      'Zgjidhni midis muaj-ditë, ditë-muaj ose parazgjedhjes së rajonit për datat e kalendarit dhe të publikimit';

  @override
  String get dateFormatSystem => 'Parazgjedhja e rajonit';

  @override
  String get dateFormatMonthDay => 'Muaji / Dita (Nën 10)';

  @override
  String get dateFormatDayMonth => 'Dita / Muaji (10 Nën)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Shfaq butonin e përzierjes në shiritin e navigimit';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Shfaq butonin e zhanreve në shiritin e navigimit';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Shfaq butonin e të preferuarave në shiritin e navigimit';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Shfaq butonin TV drejtpërdrejt në shiritin e navigimit kur serveri ka një bibliotekë TV drejtpërdrejt';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Shfaq butonin e bibliotekave në shiritin e navigimit';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Shfaq butonin Seerr në shiritin e navigimit';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Shfaq gjithmonë etiketat e tekstit në shiritin e sipërm të navigimit';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Ndrysho dukshmërinë e faqes kryesore për bibliotekë. Rinisni Moonfin që ndryshimet të hyjnë në fuqi.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Shiriti i medias dhe pamjet paraprake lokale';

  @override
  String get settingsVisualOverlays => 'Mbivendosjet vizuale';

  @override
  String get settingsSeasonalSurprise => 'Surpriza sezonale';

  @override
  String get useNativeEmulator => 'Emulimi nativ';

  @override
  String get useNativeEmulatorSubtitle =>
      'Luani lojëra me bërthama native në vend të luajtësit në ueb EmulatorJS';

  @override
  String get emulatorCores => 'Bërthamat e emulatorit';

  @override
  String get emulatorCoresSubtitle =>
      'Shkarkoni sistemet për të luajtur lojëra në mënyrë native';

  @override
  String get emulatorCoresDescription =>
      'Zgjidhni cilat sisteme të instaloni. Bërthamat ofrohen nga projekti libretro dhe u lejojnë lojërave të ekzekutohen në mënyrë native në vend të pamjes në shfletues.';

  @override
  String get emulatorCoreDownloading => 'Po shkarkohet';

  @override
  String get emulatorCoreUnavailable => 'I padisponueshëm për këtë pajisje';

  @override
  String get emulatorCoreDownloadFailed =>
      'Bërthama nuk mund të shkarkohej. Kontrolloni lidhjen dhe provoni përsëri.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Rikthe cilësimet e $system në parazgjedhje';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Cilësimet u rikthyen në parazgjedhje.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Cilësimet nuk mund të riktheheshin. Kontrolloni lidhjen dhe provoni përsëri.';

  @override
  String get downloadedGames => 'Lojërat e shkarkuara';

  @override
  String get downloadedGamesSubtitle =>
      'Lironi hapësirën e zënë nga skedarët e lojërave';

  @override
  String get downloadedGamesDescription =>
      'Lojërat kopjohen në këtë pajisje para se të luhen. Hiqni ato që keni përfunduar për të liruar hapësirë. Ruajtjet mbahen në server dhe nuk fshihen.';

  @override
  String get downloadedGamesEmpty =>
      'Ende nuk është shkarkuar asnjë lojë në këtë pajisje.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count lojëra, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Hiq të gjitha';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Të hiqet $title nga kjo pajisje? Do të shkarkohet sërish herën tjetër që ta luani.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Të hiqen të gjitha lojërat e shkarkuara nga kjo pajisje? Do të shkarkohen sërish herën tjetër që t\'i luani.';

  @override
  String get settingsHigh => 'Lartë';

  @override
  String get settingsLow => 'E ulët';

  @override
  String get settingsCustomPath => 'Shtegu i personalizuar';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Futni rrugën e dosjes së shkarkimit';

  @override
  String get settingsConcurrentDownloads => 'Shkarkime të njëkohshme';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Numri maksimal i artikujve për t\'u shkarkuar menjëherë.';

  @override
  String get settingsAppInfo => 'INFO APP';

  @override
  String get settingsReportAnIssue => 'Raportoni një problem';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Hapni gjurmuesin e problemeve në GitHub';

  @override
  String get settingsJoinDiscord => 'Bashkohuni me Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Bisedoni me komunitetin';

  @override
  String get settingsJoinTheDiscord => 'Bashkohuni me Discord';

  @override
  String get settingsSupportMoonfin => 'Mbështet Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Dhuro një kafe për zhvilluesin';

  @override
  String get settingsLegal => 'LIGJORE';

  @override
  String get settingsLicenses => 'Licencat';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Njoftimet e licencës me burim të hapur';

  @override
  String get settingsPrivacyPolicy => 'Politika e privatësisë';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Si i trajton Moonfin të dhënat tuaja';

  @override
  String get settingsCheckForUpdates => 'Kontrolloni për përditësime';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Kontrolloni për versionin më të fundit të Moonfin';

  @override
  String get settingsBoth => 'te dyja';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Përzierja e filtrit të llojit të përmbajtjes';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Gjurmët audio, përpunimin dhe opsionet e kalimit';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Riprodhimi dhe renditja e automatizuar';

  @override
  String get settingsSyncplaySubtitle =>
      'Logjika e sinkronizimit për seancat në grup';

  @override
  String get settingsSkipIntrosAndOutros => 'Të kapërcehen hyrjet dhe daljet?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Segmentet: $segment';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Numërimi mbrapsht i segmentit të medias';

  @override
  String get settingsProgressBar => 'Shiriti i progresit';

  @override
  String get settingsTimer => 'Kohëmatësi';

  @override
  String get settingsNone => 'Asnjë';

  @override
  String get settingsSkipButtonAutoHide =>
      'Fshehje automatike e butonit të anashkalimit';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Fsheh automatikisht butonin për anashkalimin e hyrjes dhe mbylljes pas disa sekondash.';

  @override
  String get settingsPromptUser => 'Përdoruesi i shpejtë';

  @override
  String get settingsSkip => 'Kapërce';

  @override
  String get settingsDoNothing => 'Mos bëni asgjë';

  @override
  String get settingsMaxBitrateDescription =>
      'Mbulo shpejtësinë e transmetimit. Përmbajtja mbi këtë prag do të transkodohet për t\'u përshtatur.';

  @override
  String get settingsMaxResolutionDescription =>
      'Kufizoni rezolucionin maksimal që do të kërkojë lojtari. Përmbajtja me rezolucion më të lartë do të transkodohet.';

  @override
  String get settingsPlayerZoomDescription =>
      'Si duhet të shkallëzohet video për t\'iu përshtatur ekranit.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Motorri i luajtjes (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Zgjidhni motorin e parazgjedhur të riprodhimit në pajisjet Android TV. Ndryshimet zbatohen në seancën tjetër të riprodhimit.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (rekomandohet)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (trashëgimia)';

  @override
  String get settingsRedetectDisplay => 'Zbulo sërish ekranin';

  @override
  String get settingsRedetectDisplayDescription =>
      'Kontrolloni sërish se cilat formate HDR mbështet televizori. Përdoreni këtë nëse titujt Dolby Vision ose HDR10 po transkodohen pasi televizori ose marrësi është ndezur me vonesë.';

  @override
  String get settingsDisplayIsSdr => 'Televizori im nuk është HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Ndaloni deklarimin e mbështetjes HDR për këtë ekran. Përdoreni këtë vetëm nëse zbulimi vazhdon të raportojë HDR që televizori juaj nuk mund ta shfaqë realisht.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Ekrani u zbulua sërish: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Nuk u zbulua asnjë format HDR';

  @override
  String get settingsDisplayMarkedSdr => 'Ekrani u ruajt si SDR';

  @override
  String get settingsDolbyVisionFallback => 'Rikthim i Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Sjellja për titujt Dolby Vision në pajisjet pa dekodim Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Pyetni çdo herë';

  @override
  String get settingsPreferHdr10Fallback => 'Preferoni kthimin HDR10';

  @override
  String get settingsPreferServerTranscode => 'Preferoni transkodin e serverit';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 Luaj direkt';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Kontrollon nëse transmetimet e nivelit të përmirësimit të profilit Dolby Vision 7 duhet të drejtojnë luajtjen.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Aktivizuar';

  @override
  String get settingsDisabledPreferTranscode => 'Fikur';

  @override
  String get settingsResumeRewindDescription =>
      'Kur rifilloni riprodhimin (nga Vazhdo shikimin ose një faqe e artikullit mediatik), sa sekonda duhet të rikthehen?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Kur rifilloni riprodhimin pas shtypjes së butonit të pauzës, sa sekonda duhet të kthehen?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Sa sekonda për të kërcyer mbrapa pasi të keni shtypur butonin e kthimit prapa.';

  @override
  String get settingsOneSecond => '1 sekondë';

  @override
  String get settingsThreeSeconds => '3 sekonda';

  @override
  String get settingsFortyFiveSeconds => '45 sekonda';

  @override
  String get settingsSixtySeconds => '60 sekonda';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Sa sekonda për të kërcyer përpara pasi të keni shtypur butonin e shpejtë përpara.';

  @override
  String get settingsHideControlsAfter => 'Fshih kontrollet pas';

  @override
  String get settingsHideControlsAfterDescription =>
      'Sa kohë qëndrojnë kontrollet e luajtësit në ekran pas shtypjes së fundit të një butoni, prekjes ose lëvizjes së mausit.';

  @override
  String get settingsHdrControlsDimming => 'Errëso kontrollet në HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'E bardha duket shumë më e ndritshme pranë videos HDR, ndaj kontrollet e luajtësit errësohen me kaq gjatë luajtjes.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 në dekoder të jashtëm';

  @override
  String get settingsCinemaMode => 'Modaliteti i kinemasë';

  @override
  String get settingsCinemaModeSubtitle =>
      'Luaj trailers/prorolla para një veçorie kryesore';

  @override
  String get settingsCinemaModeEpisodes => 'Modaliteti kinema për episodet';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Luaj edhe videot hyrëse para episodeve të serialeve';

  @override
  String get settingsNextUpDisplayDescription =>
      'Extended tregon një kartë të plotë me vepra arti dhe përshkrim të episodit. Minimali tregon një mbivendosje kompakte të numërimit mbrapsht. Çaktivizuar fsheh plotësisht kërkesën.';

  @override
  String get settingsShort => 'E shkurtër';

  @override
  String get settingsLong => 'E gjatë';

  @override
  String get settingsVeryLong => 'Shumë e gjatë';

  @override
  String get settingsVideoStartDelay => 'Vonesa e fillimit të videos';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Direkt TV drejtpërdrejt';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Aktivizo luajtjen e drejtpërdrejtë për TV drejtpërdrejt';

  @override
  String get settingsOpenGroups => 'Hap Grupet';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Krijoni, bashkohuni ose menaxhoni grupet e SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay u aktivizua';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Aktivizo veçoritë e shikimit në grup';

  @override
  String get settingsSyncplayButton => 'Butoni SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Shfaq butonin SyncPlay në shiritin e navigimit';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Korrigjim i avancuar';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Aktivizo logjikën e sinkronizimit të imët';

  @override
  String get settingsSyncplaySyncCorrection => 'Korrigjimi i sinkronizimit';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Rregullo automatikisht riprodhimin për të qëndruar në sinkron';

  @override
  String get settingsSyncplaySpeedToSync => 'Shpejtësia për të sinkronizuar';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Përdorni rregullimin e shpejtësisë së luajtjes për të sinkronizuar';

  @override
  String get settingsSyncplaySkipToSync => 'Kalo te \"Sinkronizimi\".';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Përdorni kërkimin për të sinkronizuar';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Vonesa minimale e shpejtësisë';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Vonesa e shpejtësisë maksimale';

  @override
  String get settingsSyncplaySpeedDuration => 'Kohëzgjatja e shpejtësisë';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Vonesa minimale e kapërcimit';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Kompensim shtesë';

  @override
  String get onNow => 'Në Tani';

  @override
  String get collections => 'Koleksionet';

  @override
  String get lastPlayed => 'Luajtur së fundi';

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
    return '$libraryName të publikuara së fundmi';
  }

  @override
  String get autoplayNextEpisode => 'Luaj automatikisht episodin tjetër';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Luaj automatikisht episodin tjetër kur është i disponueshëm.';

  @override
  String get skipSilenceTitle => 'Kapërce heshtjen';

  @override
  String get skipSilenceSubtitle =>
      'Kapërce automatikisht segmentet e heshtura audio kur mbështeten nga transmetimi.';

  @override
  String get allowExternalAudioEffectsTitle => 'Lejo efektet e jashtme audio';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Lejo aplikacionet e ekualizuesit dhe efekteve (p.sh. Wavelet) të lidhen me sesionet e luajtjes Media3.';

  @override
  String get disableTunnelingTitle => 'Çaktivizo tunelizimin';

  @override
  String get disableTunnelingSubtitle =>
      'Detyro luajtjen pa tunelizim. E dobishme në pajisje me shkëputje audio/video gjatë tunelizimit.';

  @override
  String get enableTunnelingTitle => 'Aktivizo tunelizimin';

  @override
  String get enableTunnelingSubtitle =>
      'I avancuar. Kalon audion dhe videon përmes një shtegu harduerik të bashkuar. I çaktivizuar si parazgjedhje sepse shkakton ndërprerje audio/video në disa pajisje.';

  @override
  String get mapDolbyVisionP7Title =>
      'Harto profilin 7 të Dolby Vision në HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Luaj transmetimet e profilit 7 të Dolby Vision si HEVC të pajtueshëm me HDR10 në pajisjet jo-DV.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Luaj Dolby Vision me HDR10+ si HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Hiqni shtresën Dolby Vision nga videot që kanë edhe HDR10+. Aktivizojeni këtë nëse ato video luhen me zë, por me ekran të zi.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Përdor stilet e integruara të titrave';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Zbato ngjyrat, fontet dhe pozicionimin e integruar në pistën e titrave. Çaktivizoje për të përdorur preferencat e tua të stilit të titrave.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Përdor madhësitë e integruara të fontit të titrave';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Zbato sugjerimet e madhësisë së fontit të integruara në pistën e titrave. Çaktivizoje për të përdorur madhësinë e titrave nga preferencat e tua të stilit.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Shfaq detajet e medias';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Shfaq detajet e artikullit të zgjedhur në krye të faqeve të Bibliotekës.';

  @override
  String get libraryCardTitles => 'Titujt poshtë posterëve';

  @override
  String get libraryCardTitlesDescription =>
      'Shfaq titullin dhe detajet e secilit element poshtë imazhit të tij në rrjetat e bibliotekës.';

  @override
  String get useDetailedSubHeadings => 'Përdor nëntituj të detajuar';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Shfaq nënrresht të detajuar ose minimal në faqet e Bibliotekës.';

  @override
  String get savedThemesDeleteDialogTitle => 'Të fshihet tema e ruajtur?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Të hiqet \"$themeName\" nga memoria e fshehtë e kësaj pajisjeje?';
  }

  @override
  String get themeStore => 'Dyqani i temave';

  @override
  String get themeStoreSubtitle => 'Shfleto dhe ruaj temat e komunitetit';

  @override
  String get themeStoreDescription =>
      'Ruaj një temë për ta përdorur si temat e tua të tjera të ruajtura.';

  @override
  String get themeStoreEmpty => 'Për momentin nuk ofrohet asnjë temë.';

  @override
  String get themeStoreLoadFailed =>
      'Dyqani i temave nuk u ngarkua dot. Kontrollo lidhjen dhe provo sërish.';

  @override
  String get themeStoreSave => 'Ruaj';

  @override
  String get themeStoreSaveAndApply => 'Ruaj dhe zbato';

  @override
  String get themeStoreSaved => 'U ruajt';

  @override
  String get themeStoreInvalidMessage => 'Kjo temë nuk u ngarkua dot.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Kjo temë nuk u shkarkua dot. Kontrolloni lidhjen dhe provoni përsëri.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" u ruajt.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" u fshi nga kjo pajisje.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" nuk u fshi dot.';
  }

  @override
  String get savedThemesTitle => 'Temat e ruajtura';

  @override
  String get savedThemesEmpty =>
      'Nuk u gjet asnjë temë e ruajtur për këtë server.';

  @override
  String get savedThemesListDescription =>
      'Temat nga serveri juaj dhe ato që keni ruajtur nga Dyqani i temave. Këtu mund të fshihen vetëm temat nga Dyqani i temave.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Aktualisht aktive';
  }

  @override
  String get savedThemesDeleteTooltip => 'Fshi temën e ruajtur';

  @override
  String get savedThemesManageSubtitle =>
      'Menaxho temat e shkarkuara të shtojcës në këtë pajisje';

  @override
  String get themePreview => 'Parapamja';

  @override
  String get themePreviewKeep => 'Mbaj';

  @override
  String get themePreviewRevert => 'Rikthe';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName ka paraqitjen e vet';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Dëshironi ta përdorni paraqitjen e saj edhe në këtë pajisje? Ndryshon: $settings.';
  }

  @override
  String get themeLayoutUse => 'Përdor paraqitjen e saj';

  @override
  String get themeLayoutKeepMine => 'Mbaj të miat';

  @override
  String get themeLayoutRestore => 'Rikthe paraqitjen time të mëparshme';

  @override
  String get themeLayoutScreens => 'Paraqitja e faqes së detajeve';

  @override
  String get themeLayoutMediaBar => 'Paraqitja e shiritit të medias';

  @override
  String get themeScreenLayouts => 'Përdor paraqitjen e temës';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName e organizon shiritin e mediave në mënyrën e vet, në vend të modalitetit më sipër';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName e organizon këtë faqe në mënyrën e vet, në vend të stilit më sipër';
  }

  @override
  String get themeEditor => 'Redaktuesi i temave';

  @override
  String get themeEditorSubtitle =>
      'Hap Redaktuesin e temave të Moonfin në shfletuesin tuaj';

  @override
  String get homeScreen => 'Ekrani kryesor';

  @override
  String get bottomBar => 'Shiriti i poshtëm';

  @override
  String get homeRowsStyleClassic => 'Klasik';

  @override
  String get homeRowsStyleModern => 'Moderne';

  @override
  String get homeRowsStyleCarousel => 'Karusel';

  @override
  String get homeRowsSection => 'Rreshtat e kreut';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Klasik ruan llojin e imazhit për çdo rresht dhe mbishtresën e informacionit. Moderne përdor rreshta nga portreti te sfondi.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Karta moderne në rreshtin Mediat e mia';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Shfaqni postera të personalizueshëm që zmadhohen kur fokusohen. Çaktivizojeni për të shfaqur gjithmonë miniaturën horizontale.';

  @override
  String get homeRowsAllRows => 'Të gjitha rreshtat';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Rreshtat e vendosur në «Ndiq të gjitha rreshtat» përdorin këtë';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Imazhi i kartës për rreshtat në «Ndiq të gjitha rreshtat»';

  @override
  String get homeRowTypeCarouselDescription =>
      'Paneli i detajeve poshtë rreshtit';

  @override
  String get homeRowTypeModernDescription =>
      'Rresht i shkurtër informacioni poshtë kartës';

  @override
  String get homeRowTypeClassicDescription =>
      'Zgjidhni një lloj imazhi, detajet në krye të Kreut';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Kartat ruajnë formën e tyre, pa detaje';

  @override
  String get homeRowFollowAllRows => 'Ndiq të gjitha rreshtat';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Aktualisht $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Ndiq të gjitha rreshtat ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Me detaje';

  @override
  String get homeRowDetailsOff => 'Pa detaje';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Shfaq detajet e artikullit të fokusuar në panelin poshtë rreshtit';

  @override
  String get homeRowDetailsModernDescription =>
      'Shfaq vlerësimet dhe përmbledhjen e artikullit të fokusuar poshtë kartës së tij';

  @override
  String get homeRowDetailsClassicDescription =>
      'Shfaq detajet e artikullit të fokusuar në krye të Kreut';

  @override
  String get homeRowImageTypeDescription => 'Imazhi i kartës për këtë rresht';

  @override
  String get homeRowOptions => 'Opsionet';

  @override
  String get homeRowShowOnHome => 'Shfaq në Kreu';

  @override
  String get homeRowMusicNote =>
      'Rreshtat e muzikës mbajnë kopertina katrore dhe nuk shfaqin kurrë detaje, ndaj «Karusel», «Lloji i imazhit» dhe «Detajet» nuk ofrohen këtu.';

  @override
  String get homeRowMyMediaNote =>
      '«Mediat e mia» ruan kartat e bibliotekës dhe nuk shfaq kurrë detaje, ndaj «Karusel», «Lloji i imazhit» dhe «Detajet» nuk ofrohen këtu.';

  @override
  String get homeRowMergedNextUpNote =>
      'Bashkuar me «Vazhdo shikimin», që përcakton pamjen e këtij rreshti.';

  @override
  String get sortOrder => 'Radha e renditjes';

  @override
  String get ascending => 'Në rritje';

  @override
  String get descending => 'Zbritëse';

  @override
  String get displayFavoritesRows => 'Shfaq rreshtat e të preferuarave';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Shfaq Filmat e preferuar, Serialet dhe rreshta të tjerë të preferuar në Seksionet e kreut.';

  @override
  String get favoritesRowSorting => 'Renditja e rreshtit të të preferuarave';

  @override
  String get favoritesRowSortingDescription =>
      'Rendit rreshtat e të preferuarave sipas datës së shtimit, datës së publikimit, alfabetit dhe më shumë.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Rendit rreshtat e të preferuarave në rend rritës ose zbritës.';

  @override
  String get displayCollectionsRows => 'Shfaq rreshtat e koleksioneve';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Shfaq rreshtat e Koleksioneve në Seksionet e kreut.';

  @override
  String get collectionsRowSorting => 'Renditja e rreshtit të koleksioneve';

  @override
  String get collectionsRowSortingDescription =>
      'Rendit rreshtat e Koleksioneve sipas datës së shtimit, datës së publikimit, alfabetit dhe më shumë.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Rendit rreshtat e koleksioneve në rend rritës ose zbritës.';

  @override
  String get collectionsRowShowEpisodes => 'Shfaq episodet e veçanta';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Zgjeron serialet për të shfaqur çdo episod veçmas.';

  @override
  String get displayGenresRows => 'Shfaq rreshtat e zhanreve';

  @override
  String get displayGenresRowsSubtitle =>
      'Shfaq rreshtat e Zhanreve në Seksionet e kreut.';

  @override
  String get genresRowSorting => 'Renditja e rreshtit të zhanreve';

  @override
  String get genresRowSortingDescription =>
      'Rendit rreshtat e Zhanreve sipas datës së shtimit, datës së publikimit, alfabetit dhe më shumë.';

  @override
  String get genresRowSortOrderDescription =>
      'Rendit rreshtat e zhanreve në rend rritës ose zbritës.';

  @override
  String get genresRowItems => 'Artikujt e rreshtit të zhanreve';

  @override
  String get genresRowItemsDescription =>
      'Shfaq Filma, Seriale ose të dyja në rreshtat e Zhanreve.';

  @override
  String get displayStudiosRows => 'Shfaq rreshtin e studiove';

  @override
  String get displayStudiosRowsSubtitle =>
      'Shfaq rreshtin e studiove në seksionet e Kreut.';

  @override
  String get sinceYouWatched => 'Meqë shikuat';

  @override
  String get sinceYouWatchedRowTitle => 'Meqë shikuat';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Meqë shikuat \"$title\"';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Rreshti \"Meqë shikuat\" $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Shfaq rreshtat \"Meqë shikuat\"';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Shfaqni dhe personalizoni rreshtat \"Meqë shikuat\" në seksionet e Kreut.';

  @override
  String get sinceYouWatchedSource => 'Burimi i rekomandimeve';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Zgjidhni burimin e rekomandimeve (algoritmin lokal të personalizuar \"Moonfin rekomandon\", \"Serveri rekomandon\" nga serveri juaj i medias ose kriteret e ngjashmërisë nga TMDb. Shënim: Rekomandimet në linjë kërkojnë integrimin me Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Rekomandimet e serverit';

  @override
  String get sinceYouWatchedSourceOnline => 'Ngjashmëria TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Lloji i burimit';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Zgjidhni llojin e artikujve që do të rekomandohen';

  @override
  String get sinceYouWatchedSourceItem => 'Elementi burimor';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Zgjidhni artikullin burimor në të cilin do të bazohen rekomandimet';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Të shikuara së fundmi';

  @override
  String get sinceYouWatchedNumRows => 'Numri i rreshtave për t\'u shtuar';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Zgjidhni sa rreshta \"Meqë shikuat\" të shfaqen (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Përfshi të shikuarat më parë';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Përfshi elementet e shikuara në rekomandime';

  @override
  String get studiosRowSorting => 'Renditja e rreshtit të studiove';

  @override
  String get studiosRowSortingDescription =>
      'Rreshti i studiove sipas emrit, shtimet e fundit dhe më shumë.';

  @override
  String get studiosRowSortOrderDescription =>
      'Zgjidhni renditjen në rritje ose në zbritje.';

  @override
  String get selectStudiosToInclude => 'Zgjidhni studiot për t\'u përfshirë';

  @override
  String get selectStudiosToIncludeDescription =>
      'Zgjidhni cilat studio duhet të përfshihen në rreshtin e Kreut.';

  @override
  String get selectAllStudios => 'Zgjidhni Të gjitha';

  @override
  String get deselectAllStudios => 'Çzgjidh të gjitha';

  @override
  String get tvStudiosFilter => 'Studiot televizive';

  @override
  String get movieStudiosFilter => 'Studiot e filmave';

  @override
  String get selectedStudiosFilter => 'Studiot e zgjedhura';

  @override
  String get unselectedStudiosFilter => 'Studiot e pazgjedhura';

  @override
  String get filtersHeader => 'Filtrat';

  @override
  String get showHeader => 'Shfaq';

  @override
  String get displayPlaylistsRows => 'Shfaq rreshtat e listave të luajtjes';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Shfaq rreshtat e Listave të luajtjes në Seksionet e kreut.';

  @override
  String get playlistsRowSorting =>
      'Renditja e rreshtit të listave të luajtjes';

  @override
  String get playlistsRowSortingDescription =>
      'Rendit rreshtat e Listave të luajtjes sipas datës së shtimit, datës së publikimit, alfabetit dhe më shumë.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Rendit rreshtat e listave të luajtjes në rend rritës ose zbritës.';

  @override
  String get playlistsRowShowEpisodes => 'Shfaq episodet e veçanta';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Zgjeron serialet për të shfaqur çdo episod veçmas.';

  @override
  String get displayAudioRows => 'Shfaq rreshtat audio';

  @override
  String get displayAudioRowsSubtitle =>
      'Shfaq rreshtat Audio në Seksionet e kreut.';

  @override
  String get audioRowsSorting => 'Renditja e rreshtave audio';

  @override
  String get audioRowsSortingDescription =>
      'Rendit rreshtat audio sipas datës së shtimit, datës së publikimit, alfabetit dhe më shumë.';

  @override
  String get audioRowsSortOrderDescription =>
      'Rendit rreshtat e audios në rend rritës ose zbritës.';

  @override
  String get sorting => 'Renditja';

  @override
  String get imdbRowsSorting => 'Renditja e rreshtave të IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Rendit rreshtat e IMDb sipas emrit, datës së publikimit, vlerësimit e të tjera.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Rendit rreshtat e IMDb në rend rritës ose zbritës.';

  @override
  String get tmdbRowsSorting => 'Renditja e rreshtave të TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Renditni rreshtat e TMDB sipas emrit, datës së publikimit, vlerësimit e të tjera.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Renditni rreshtat e TMDB në rend rritës ose zbritës.';

  @override
  String get seerrRowsSorting => 'Renditja e rreshtave të Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Rendit rreshtat e Seerr sipas emrit, datës së publikimit, vlerësimit e të tjera.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Renditni rreshtat e Seerr në rend rritës ose zbritës.';

  @override
  String get externalRowSortDefault => 'Parazgjedhja (renditja e listës)';

  @override
  String get externalRowSortName => 'Emri';

  @override
  String get externalRowSortReleaseDate => 'Data e publikimit';

  @override
  String get externalRowSortRating => 'Vlerësimi';

  @override
  String get externalRowSortPopularity => 'Popullariteti';

  @override
  String get externalRowSortShuffle => 'Përziej';

  @override
  String get audioPlaylists => 'Listat e luajtjes audio';

  @override
  String get appearance => 'Pamja';

  @override
  String get layout => 'Paraqitja';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Tastiera';

  @override
  String get navButtons => 'Butonat';

  @override
  String get rendering => 'Renderimi';

  @override
  String get mpvConfiguration => 'Konfigurimi i MPV';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Aplikacioni i luajtësit të jashtëm';

  @override
  String get externalPlayerAppDescription =>
      'Cakto luajtësin e jashtëm për të aktivizuar opsionin e luajtjes me shtypje të gjatë';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Shfaq zgjedhësin e aplikacioneve kur fillon luajtja.';

  @override
  String get loadingInstalledPlayers => 'Po ngarkohen luajtësit e instaluar...';

  @override
  String get connection => 'Lidhja';

  @override
  String get locallyDecodedCodecs => 'Kodekët e dekoduar lokalisht';

  @override
  String get transcodeTargetCodecs => 'Kodekët e synuar të transkodimit';

  @override
  String get passthrough => 'Kalim i drejtpërdrejtë';

  @override
  String get supportedOnThisDevice => 'Mbështetet në këtë pajisje';

  @override
  String get notSupportedOnThisDevice => 'Nuk mbështetet në këtë pajisje';

  @override
  String get mediaPlayerBehavior => 'Sjellja e luajtësit të medias';

  @override
  String get playbackEnhancements => 'Përmirësimet e luajtjes';

  @override
  String get alwaysOn => 'Gjithmonë aktiv.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Zëvendëso \"Kapërce fundin\" me shfaqjen \"Në vijim\"';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Shfaq mbishtresën \"Në vijim\" në vend të butonit \"Kapërce fundin\".';

  @override
  String get playerRouting => 'Drejtimi i luajtësit';

  @override
  String get preferSoftwareDecoders => 'Parapëlqe dekoduesit softuerikë';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Përdor FFmpeg (audio) dhe libgav1 (AV1) para dekoduesve harduerikë. Çaktivizoje nëse kalimi i drejtpërdrejtë i audios HDMI prishet.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Luajtje e drejtpërdrejtë HEVC (dekodim me softuer)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Luani HEVC deri në 1080p nga skedari origjinal në vend që t\'i kërkoni serverit ta transkodojë. Ky Apple TV e dekodon me softuer, ndaj skedarët e rëndë 10-bit ose me shpejtësi të lartë të biteve mund të ngecin.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Luajtje e drejtpërdrejtë 4K AV1 (dekodim me softuer)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Luani AV1 mbi 1080p, përfshirë HDR10, nga skedari origjinal në vend që t\'i kërkoni serverit ta transkodojë. Kjo pajisje e dekodon AV1 me softuer, ndaj skedarët e rëndë 4K ose me shpejtësi të lartë të biteve mund të ngecin.';

  @override
  String get cadenceSlowdown => 'Luajtje e rrjedhshme 24 fps në TV 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'Kur Përputhja e shpejtësisë së kuadrove është e çaktivizuar, videoja 24 fps luhet 0,1% më ngadalë që t\'i përshtatet televizorit pa kuadro të humbura. Nuk përdoret kur audioja kalon drejtpërdrejt te një marrës.';

  @override
  String get upscaleLowResolutionVideo =>
      'Rrit rezolucionin e videos nën 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'E bën videon SD dhe 720p më të mprehtë që t\'i përshtatet ekranit tuaj. Kërkon iOS, tvOS ose macOS 26 dhe konsumon më shumë energji. HDR dhe Dolby Vision luhen si zakonisht.';

  @override
  String get upscaleFullHdVideo => 'Rrit rezolucionin e videos 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'E bën videon 1080p më të mprehtë në ekranet mbi 1080p, si p.sh. një TV 4K. Kërkon iOS, tvOS ose macOS 26 dhe konsumon më shumë energji. Në Apple TV, Dolby Atmos në Dolby Digital Plus luhet si tingull rrethues i thjeshtë.';

  @override
  String get upscaleAnimationLineArt =>
      'Rrit rezolucionin e animeve me konture';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Përdor një rritës rezolucioni të krijuar për animacion të vizatuar në serialet e animuara dhe çdo gjë në zhanrin Anime, deri në 1080p. Kërkon iOS, tvOS ose macOS 26 dhe konsumon më shumë energji.';

  @override
  String get hdrToneMapping => 'Përshtatja e toneve HDR';

  @override
  String get hdrToneMappingDescription =>
      'Caktojeni në ndriçimin maksimal të ekranit tuaj dhe titujt HDR10 të masterizuar me ndriçim më të lartë përshtaten me të në Moonfin, jo nga ekrani. Kërkon tvOS ose macOS 26. Dolby Vision dhe HDR10+ luhen si zakonisht. Në Apple TV, Dolby Atmos në Dolby Digital Plus luhet si tingull rrethues i thjeshtë.';

  @override
  String get binauralHeadphones => 'Audio binaurale për kufje';

  @override
  String get binauralHeadphonesSubtitle =>
      'Luan audion 5.1 dhe 7.1 si stereo 3D, në mënyrë që tingulli rrethues të vijë përreth jush. Përdoret vetëm kur kufjet janë të lidhura.';

  @override
  String get atmosSpeakerLayout => 'Vendosja e altoparlantëve Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Ruan Dolby Atmos në videot që Apple TV i dekodon vetë, si AV1. Zgjidhni vendosjen e altoparlantëve të marrësit ose soundbar-it tuaj, ose lëreni të çaktivizuar nëse nuk ka Atmos.';

  @override
  String get loudnessTarget => 'Niveli i synuar i zërit';

  @override
  String get loudnessTargetDescription =>
      'E ngre nivelin e filmave dhe serialeve me zë të ulët në një fortësi të njëtrajtshme. Nuk e ul kurrë zërin. Ndërsa është aktiv, Atmos luhet si tingull rrethues i thjeshtë dhe kalimi i drejtpërdrejtë është i çaktivizuar.';

  @override
  String get loudnessTargetStandard => 'Standard (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'I lartë (-16 LUFS)';

  @override
  String get bufferAhead => 'Ngarkimi paraprak';

  @override
  String get bufferAheadDescription =>
      'Sa shumë ngarkohet paraprakisht një video gjatë luajtjes. Më shumë ndihmon në lidhje të dobët, por përdor më shumë hapësirë ruajtjeje. TV drejtpërdrejt dhe videot e transkoduara nuk preken.';

  @override
  String get bufferAheadWholeVideo => 'E gjithë videoja';

  @override
  String get cadenceTipTitle => 'Aktivizo përputhjen e shpejtësisë së kuadrove';

  @override
  String get cadenceTipMessage =>
      'Kjo video nuk mund të luhet rrjedhshëm me shpejtësinë aktuale të rifreskimit të televizorit tuaj. Në Apple TV, hapni Cilësimet > Video dhe audio > Përputh përmbajtjen dhe aktivizoni Përputh shpejtësinë e kuadrove.';

  @override
  String get cadenceTipSlowdownHint =>
      'Ose aktivizoni Luajtje e rrjedhshme 24 fps në TV 60 Hz në Moonfin te Luajtja > Cilësia dhe dekodimi.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Hap luajtjen e videos në aplikacionin e jashtëm të zgjedhur në Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Vetëm TV drejtpërdrejt';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Përdorni luajtësin e jashtëm për TV drejtpërdrejt dhe mbajeni gjithçka tjetër në luajtësin e integruar.';

  @override
  String get automaticQueuing => 'Radhitja automatike';

  @override
  String get preferSdhSubtitles => 'Parapëlqe titrat SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Jepu përparësi pistave të titrave SDH/CC gjatë zgjedhjes automatike.';

  @override
  String get preferTextSubtitles => 'Prefero titrat me tekst';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Jepuni përparësi titrave me tekst (SRT, VTT) ndaj formateve me imazh (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Prefero titrat e jashtëm';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Jepuni përparësi skedarëve të jashtëm të titrave ndaj pistave të integruara.';

  @override
  String get rewindSubtitles => 'Titrat gjatë kthimit të shkurtër prapa';

  @override
  String get rewindSubtitlesDescription =>
      'Kur titrat janë të çaktivizuar, kthimi prapa për 30 sekonda ose më pak i shfaq derisa luajtja të arrijë pikën ku ishit.';

  @override
  String get quickSubtitleToggle => 'Aktivizimi i shpejtë i titrave';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Shtypni Lart kur kontrollet janë të fshehura ose shtypni shkurt butonin CC në telekomandë për të aktivizuar ose çaktivizuar titrat. Shtypni gjatë CC për të zgjedhur një pistë.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Prekni butonin e titrave për t\'i aktivizuar ose çaktivizuar titrat. Mbajeni të shtypur për të zgjedhur një pistë.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Shtypni C ose klikoni butonin e titrave për t\'i aktivizuar ose çaktivizuar titrat. Mbajeni të shtypur butonin për të zgjedhur një pistë.';

  @override
  String get quickSubtitleToggleToast => 'Njoftimi i gjendjes së titrave';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Shfaq një njoftim të shkurtër kur aktivizoni ose çaktivizoni shpejt titrat.';

  @override
  String get playerSubtitlesOff => 'Titrat: Të çaktivizuara';

  @override
  String playerSubtitlesOn(String track) {
    return 'Titrat: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Nuk ka titra të disponueshme';

  @override
  String get webDiagnostics => 'Diagnostikimi i uebit';

  @override
  String get webDiagnosticsTitle => 'Diagnostikimi i uebit të Moonfin';

  @override
  String get webDiagnosticsIntro =>
      'Përdore këtë faqe për të diagnostikuar problemet e lidhjes së shfletuesit (CORS, përmbajtje e përzier dhe cilësimet e zbulimit).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'U zbulua dështim për shkak të përmbajtjes së përzier';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'U zbulua dështim CORS/Preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin zbuloi një faqe HTTPS që po përpiqet të thërrasë një URL serveri HTTP. Shfletuesit e bllokojnë këtë kërkesë para se të arrijë te serveri juaj.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin zbuloi një dështim kërkese në nivel shfletuesi, që zakonisht shkaktohet nga mungesa e kokave CORS ose preflight në serverin e medias.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL-ja e synuar: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detaji: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Konteksti aktual i ekzekutimit';

  @override
  String get webDiagnosticsOrigin => 'Origjina';

  @override
  String get webDiagnosticsScheme => 'Skema';

  @override
  String get webDiagnosticsPluginMode => 'Modaliteti i shtojcës';

  @override
  String get webDiagnosticsWebRtcScan => 'Skanimi WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL-ja e detyruar e serverit';

  @override
  String get webDiagnosticsDefaultServerUrl =>
      'URL-ja e parazgjedhur e serverit';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL-ja e proxy-t të zbulimit';

  @override
  String get notConfigured => 'nuk është konfiguruar';

  @override
  String get webDiagnosticsMixedContent => 'Përmbajtje e përzier';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Kjo faqe është ngarkuar përmes HTTPS, por një ose më shumë URL të konfiguruara janë HTTP. Shfletuesit i bllokojnë faqet HTTPS që thërrasin API HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Zgjidhja: shërbeje serverin e medias ose pikëmbarimin e proxy-t përmes HTTPS, ose ngarkoje Moonfin përmes HTTP vetëm në rrjete lokale të besuara.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Nuk u zbulua asnjë konfigurim i dukshëm me përmbajtje të përzier nga cilësimet aktuale të ekzekutimit.';

  @override
  String get webDiagnosticsCorsChecklist => 'Lista e kontrollit CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Lejo origjinën e shfletuesit në Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Përfshi Authorization, X-Emby-Authorization dhe X-Emby-Token në Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Ekspozo Content-Range dhe Accept-Ranges për transmetimin dhe sjelljen e lëvizjes.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Kthe 204 për kërkesat preflight OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Shembull fragmenti kokash (stil nginx)';

  @override
  String get note => 'Shënim';

  @override
  String get webDiagnosticsNonWebNote =>
      'Kjo rrugë diagnostikimi është menduar për ndërtimet e uebit. Nëse po e shihni në një platformë tjetër, këto kontrolle mund të mos zbatohen.';

  @override
  String get backToServerSelect => 'Kthehu te zgjedhja e serverit';

  @override
  String get signOutAllUsers => 'Dil nga të gjithë përdoruesit';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Leja e mikrofonit është refuzuar përgjithmonë. Aktivizoje te cilësimet e sistemit.';

  @override
  String get voiceSearchPermissionRequired =>
      'Leja e mikrofonit kërkohet për kërkimin me zë.';

  @override
  String get voiceSearchNoMatch => 'Nuk u kuptua. Provo sërish.';

  @override
  String get voiceSearchNoSpeechDetected => 'Nuk u zbulua asnjë e folur.';

  @override
  String get voiceSearchMicrophoneError => 'Gabim i mikrofonit.';

  @override
  String get voiceSearchNeedsInternet =>
      'Kërkimi me zë ka nevojë për internet.';

  @override
  String get voiceSearchServiceBusy =>
      'Shërbimi i zërit është i zënë. Provo sërish.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Leja e mikrofonit është refuzuar përgjithmonë.';

  @override
  String get microphonePermissionDenied => 'Leja e mikrofonit është refuzuar.';

  @override
  String get speechRecognitionUnavailable =>
      'Njohja e të folurit nuk ofrohet në këtë pajisje.';

  @override
  String get openIosRoutePicker => 'Hap zgjedhësin e rrugëve të iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Zgjedhësi i rrugëve AirPlay nuk ofrohet në këtë pajisje.';

  @override
  String get videos => 'Video';

  @override
  String get programs => 'Programet';

  @override
  String get songs => 'Këngët';

  @override
  String get photoAlbums => 'Albumet e fotove';

  @override
  String get photos => 'Fotot';

  @override
  String get people => 'Personat';

  @override
  String get recentlyReleasedEpisodes => 'Episodet e publikuara së fundmi';

  @override
  String get watchAgain => 'Shiko sërish';

  @override
  String get guestAppearances => 'Paraqitje si i ftuar';

  @override
  String get appearancesSeerr => 'Paraqitjet (Seerr)';

  @override
  String get crewContributionsSeerr => 'Kontributet e ekipit (Seerr)';

  @override
  String get personWebsite => 'Faqja zyrtare';

  @override
  String get watchWithGroup => 'Shiko me grupin';

  @override
  String get watchPartyGroupSubtitles => 'Titrat për të gjithë';

  @override
  String get watchPartyOwnSubtitles => 'Zgjedhja e secilit';

  @override
  String get watchPartyLobby => 'Në sallën e pritjes';

  @override
  String get watchPartyUpNextLabel => 'Në vijim';

  @override
  String get watchPartyRoomSettings => 'Cilësimet e dhomës';

  @override
  String get watchPartyCodeOrLink => 'Kodi i dhomës ose lidhja e ftesës';

  @override
  String get watchPartyCopyInvite => 'Kopjo lidhjen e ftesës';

  @override
  String get watchPartyInviteCopied => 'Lidhja e ftesës u kopjua';

  @override
  String get watchPartyLetEveryoneVote =>
      'Lejo të gjithë të votojnë për filmat';

  @override
  String get watchPartyVoteHelp =>
      'Shtoni filma që të votojnë të gjithë, pastaj luani atë që dëshironi. Episodet e serialeve mbeten zgjedhja juaj.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Votoni për atë që dëshironi të shikoni. Organizatori luan një prej tyre.';

  @override
  String get watchPartySearchMovies => 'Kërko filma';

  @override
  String get watchPartyNoSuggestions => 'Ende nuk ka filma për të votuar.';

  @override
  String get watchPartySuggested => 'U shtua në votimin e shikimit në grup';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vota',
      one: '$count votë',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Shikim në grup';

  @override
  String get watchPartyUnavailable => 'Ky server nuk ofron shikim në grup.';

  @override
  String get watchPartyRoomCode => 'Kodi i dhomës';

  @override
  String get watchPartyStart => 'Nis një seancë shikimi';

  @override
  String get watchPartyPickTitle =>
      'Hapni një titull dhe zgjidhni Shiko me grupin për të vendosur se çfarë do të shohin të gjithë.';

  @override
  String get watchPartyWaitingForHost =>
      'Po pritet që organizatori të zgjedhë diçka.';

  @override
  String get watchPartyShareCode =>
      'Të tjerët bashkohen me këtë kod nga ekrani i tyre i shikimit në grup.';

  @override
  String get watchPartyReconnecting => 'Po rilidhet...';

  @override
  String get watchPartyOffline => 'jashtë linje';

  @override
  String get watchPartyStartForEveryone => 'Fillo për të gjithë';

  @override
  String watchPartyResumeAt(String time) {
    return 'Vazhdo nga $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Nis nga fillimi';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Aty ku mbeti $name, pika më e hershme që ka arritur dikush këtu.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Pika më e hershme që ka arritur dikush këtu.';

  @override
  String get watchPartyResumeYours => 'Aty ku e latë. Të gjithë nisin nga aty.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persona nuk e kanë nisur ende.',
      one: '1 person nuk e ka nisur ende.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Kthehu në sallën e pritjes';

  @override
  String get watchPartyGuestsCanPause =>
      'Të ftuarit mund të luajnë dhe të pauzojnë';

  @override
  String get watchPartyEnd => 'Përfundo për të gjithë';

  @override
  String get watchPartyEnded => 'Shikimi në grup ka përfunduar.';

  @override
  String get watchPartyStaged => 'U zgjodh për shikimin në grup';

  @override
  String watchPartyUpNext(String title) {
    return 'Në vijim: $title';
  }

  @override
  String get watchParties => 'SyncPlay u aktivizua';

  @override
  String get watchPartyStartWith => 'Nis seancat e shikimit me';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Bisedë, reagime dhe votim. Funksionon në Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Veçoria e vetë Jellyfin. Miqtë në aplikacione të tjera Jellyfin mund të bashkohen.';

  @override
  String get watchPartyServiceNote =>
      'Mund të bashkoheni në dhoma të të dyja llojeve. Kjo zgjedh vetëm atë që nisni ju.';

  @override
  String get watchPartyDuringParty => 'Gjatë një feste shikimi';

  @override
  String get watchPartyChatOverlay => 'Shfaq bisedën mbi video';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Mesazhet e reja shfaqen për disa sekonda';

  @override
  String get watchPartyAlerts => 'Njoftimet për shikimet në grup';

  @override
  String get watchPartyAlertsSubtitle =>
      'Më njofto kur dikush në këtë server nis një të tillë';

  @override
  String get watchPartyJoinWithCode => 'Bashkohu me kod';

  @override
  String get watchPartyOnThisServer => 'Në këtë server';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count në këtë server';
  }

  @override
  String get watchPartyRoomsHint =>
      'Duhet të keni qasje te artikulli për t\'u bashkuar. Dhoma mbyllet kur largohet personi i fundit.';

  @override
  String get watchPartyRoomsEmpty =>
      'Shikimet në grup që mund të ndiqni shfaqen këtu. Keni një kod nga dikush? Zgjidhni Bashkohu me kod.';

  @override
  String get watchPartyPasteHint =>
      'Këtu funksionon edhe ngjitja e një lidhjeje ftese. Në telefon, lidhja hap Moonfin drejtpërdrejt në festë.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count po shikojnë',
      one: '$count po shikon',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Festa e $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Të gjithë kontrollojnë';

  @override
  String get watchPartyVotingNow => 'Po votohet se çfarë të shikohet';

  @override
  String get watchPartyNeedsMoonbase =>
      'Grupet e shikimit kërkojnë Moonbase në këtë server';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Kërkojini kujtdo që administron serverin të instalojë shtojcën Moonbase. Në Jellyfin, SyncPlay funksionon edhe pa të.';

  @override
  String get watchPartyWrongPin => 'Ky PIN nuk funksionoi. Provoni përsëri.';

  @override
  String get watchPartyTooManyTries => 'Shumë tentativa. Prisni një minutë.';

  @override
  String get watchPartyFull => 'Kjo seancë është plot.';

  @override
  String get watchPartyNoSuchCode => 'Asnjë dhomë nuk e ka atë kod.';

  @override
  String get watchPartyNoAccess => 'Nuk keni qasje në atë që po shikojnë.';

  @override
  String get watchPartyRemoved => 'Organizuesi ju hoqi nga seanca.';

  @override
  String get watchPartyYours => 'Grupi juaj i shikimit';

  @override
  String get watchPartyInviteHint =>
      'Ngjiteni në çdo bisedë. Ajo hap një faqe në këtë server me butonin Hap në Moonfin.';

  @override
  String get watchPartySendInvite => 'Dërgoni ftesën';

  @override
  String get watchPartyScanInvite =>
      'Skanoni me telefonin tuaj për të marrë lidhjen e ftesës, pastaj dërgojeni prej andej. Ose thjesht ndani kodin.';

  @override
  String get watchPartyStartsTogether =>
      '«Luaj» pret luajtësin e të gjithëve, më së shumti 10 sekonda, pastaj numëron mbrapsht 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'I sinkronizuar';

  @override
  String get watchPartyStatusCatchingUp => 'Po arrin të tjerët';

  @override
  String get watchPartyStatusBuffering => 'Po ngarkohet';

  @override
  String get watchPartyStatusNotWatching => 'Nuk po shikon';

  @override
  String get watchPartyStatusReady => 'Gati';

  @override
  String get watchPartyStatusJoining => 'Po bashkohet';

  @override
  String get watchPartyHost => 'Organizatori';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Në pritje të luajtësit të $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Në pritje të $count luajtësve',
      one: 'Në pritje të $count luajtësi',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Po nis gjithsesi pas $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Po nisim së bashku';

  @override
  String watchPartyToastPaused(String name) {
    return '$name pauzoi';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name vazhdoi';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name kaloi te $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name u bashkua';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name u largua';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name kaloi te $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Tani jeni drejtuesi';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name është drejtuesi tani';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Tani të gjithë mund të kontrollojnë luajtjen';

  @override
  String get watchPartyToastHostControls =>
      'Tani vetëm organizatori e kontrollon luajtjen';

  @override
  String get watchPartyOnlyHostControls =>
      'Vetëm organizatori mund ta kontrollojë luajtjen.';

  @override
  String get watchPartyToastReconnecting => 'Po rilidhet me grupin...';

  @override
  String get watchPartyToastReconnected => 'U rikthyet në grupin e shikimit';

  @override
  String watchPartyToastEnded(String name) {
    return '$name e mbylli festën';
  }

  @override
  String get watchPartyChat => 'Biseda';

  @override
  String get watchPartySendToParty => 'Dërgo në grup';

  @override
  String get watchPartyBackToClose => 'Prapa për ta mbyllur';

  @override
  String get watchPartyType => 'Lloji';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'S\'ka mundësi';

  @override
  String get watchPartyReplyPausePlease => 'Pauzo, të lutem';

  @override
  String get watchPartyReplyBrb => 'Kthehem shpejt';

  @override
  String get watchPartyReplyAgain => 'Edhe një herë!';

  @override
  String get watchPartyReactionLove => 'Dashuri';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Uau';

  @override
  String get watchPartyReactionSad => 'Trishtim';

  @override
  String get watchPartyReactionFire => 'Zjarr';

  @override
  String get watchPartyReactionPopcorn => 'Kokoshka';

  @override
  String get watchPartyMakeHost => 'Cakto si drejtues';

  @override
  String get watchPartyEveryoneControls =>
      'Të gjithë mund të kontrollojnë luajtjen';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Çdokush mund të luajë, të pauzojë dhe të anashkalojë';

  @override
  String get watchPartyRoomPin => 'Kodi PIN i dhomës';

  @override
  String get watchPartyRoomPinHint =>
      'Kërko një PIN para se të bashkohet dikush';

  @override
  String get watchPartyPinDigits => '4 deri në 8 shifra';

  @override
  String get watchPartyLeave => 'Largohu';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Largohu · Drejton $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name nisi një grup shikimi';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count në sallën e pritjes',
      one: '$title · $count në sallën e pritjes',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Është e para në Festat e shikimit te Kreu';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Kjo ftesë është për një server që nuk e keni shtuar ende, $address. Shtojeni dhe hyni për t\'u bashkuar.';
  }

  @override
  String get disk => 'Disku';

  @override
  String get openInBrowser => 'Hap në shfletues';

  @override
  String get achievementBadges => 'Distinktivët e arritjeve';

  @override
  String get achievementBadgesSubtitle =>
      'Distinktivë, rangje dhe misione të fituara nga ato që shikoni';

  @override
  String get achievementsBadges => 'Distinktivët';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked nga $total distinktivë';
  }

  @override
  String get achievementsUnlockToasts => 'Njoftimet e zhbllokimit';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Shfaq një njoftim kur zhbllokoni një distinktiv';

  @override
  String get achievementsUnlockedNotification => 'Arritje e zhbllokuar';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arritje të zhbllokuara',
      one: '$count arritje e zhbllokuar',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count të tjera';
  }

  @override
  String get achievementsQuests => 'Misionet';

  @override
  String achievementsQuestCount(int count) {
    return '$count të përfunduara';
  }

  @override
  String get achievementsLeaderboard => 'Renditja';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Si krahasoheni me përdoruesit e tjerë në këtë server';

  @override
  String get achievementsRecap => 'Përmbledhje';

  @override
  String get achievementsRecapSubtitle => 'Çfarë keni parë së fundmi';

  @override
  String get achievementsLibraryCompletion => 'Përfundimi i bibliotekës';

  @override
  String achievementsLibraryCount(int count) {
    return '$count biblioteka';
  }

  @override
  String achievementsScore(int score) {
    return '$score pikë';
  }

  @override
  String get achievementsScoreLabel => 'Pikët';

  @override
  String get achievementsTopRank => 'U arrit rangu më i lartë';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points pikë deri te $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Seri $days-ditore';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Më e mira: $days ditë';
  }

  @override
  String get achievementsShowcase => 'Vitrina';

  @override
  String get achievementsUnlocked => 'Të zhbllokuar';

  @override
  String get achievementsLocked => 'Të kyçur';

  @override
  String get achievementsNothingHere => 'Ende asgjë këtu.';

  @override
  String get achievementsHiddenBadge => 'Arritje e fshehur';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Zhbllokuar më $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points pikë';
  }

  @override
  String get achievementsDailyQuests => 'Ditore';

  @override
  String get achievementsWeeklyQuests => 'Javore';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Ndërro misionet ditore';

  @override
  String get achievementsRerollWeekly => 'Ndërro misionet javore';

  @override
  String get achievementsRerollOffer => 'Ndërroni këtë grup me një tjetër';

  @override
  String get achievementsRerollSpentDaily =>
      'U përdor sot, rikthehet në mesnatë UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'U përdor këtë javë, rikthehet të hënën në UTC';

  @override
  String get achievementsRerollConfirm => 'Të ndërrohen këto misione?';

  @override
  String get achievementsRerollConfirmBody =>
      'Keni një ndërrim ditor dhe një javor, dhe ky veprim do ta shpenzojë.';

  @override
  String get achievementsRerollFailed => 'Ato misione nuk u zëvendësuan dot.';

  @override
  String get achievementsSuggested => 'Elemente të sugjeruara për shikim';

  @override
  String get achievementsNoSuggestions =>
      'Asgjë për të sugjeruar për këtë distinktiv.';

  @override
  String get achievementsProgressLabel => 'Progresi';

  @override
  String get achievementsLoadout => 'Pajisjet';

  @override
  String get achievementsLoadoutSubtitle =>
      'Pikët për shpenzim dhe fuqizimet që keni';

  @override
  String get achievementsAppearance => 'Pamja';

  @override
  String get achievementsAppearanceSubtitle =>
      'Avatari dhe titulli në profilin tuaj';

  @override
  String get achievementsAvatars => 'Avatarët';

  @override
  String get achievementsTitles => 'Titujt';

  @override
  String get achievementsEquipped => 'Në përdorim';

  @override
  String get achievementsOwned => 'Në zotërim';

  @override
  String achievementsEarnedAt(int score) {
    return 'Fitohet me $score pikë gjithsej';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Ky server nuk ka avatarë ose tituj për t\'u përdorur.';

  @override
  String get achievementsAppearanceFailed =>
      'Nuk u ndryshua dot pamja e profilit.';

  @override
  String get achievementsPowerUps => 'Përforcimet';

  @override
  String get achievementsStats => 'Statistikat';

  @override
  String get achievementsStatsSubtitle =>
      'Rekordet tuaja dhe si po ecën serveri';

  @override
  String get achievementsStatsWatched => 'Të shikuara';

  @override
  String get achievementsStatsBests => 'Rekordet';

  @override
  String get achievementsStatsHabits => 'Zakonet';

  @override
  String get achievementsStatsVariety => 'Larmia';

  @override
  String get achievementsStatsServer => 'Ky server';

  @override
  String get achievementsStatsClock => 'Kur shikoni';

  @override
  String get achievementsStatItems => 'Elemente të shikuara';

  @override
  String get achievementsStatMovies => 'Filma të shikuar';

  @override
  String get achievementsStatSeries => 'Seriale të përfunduara';

  @override
  String get achievementsStatHours => 'Orë të shikuara';

  @override
  String get achievementsStatDays => 'Ditë shikimi';

  @override
  String get achievementsStatRewatches => 'Rishikime';

  @override
  String get achievementsStatBestWatchStreak => 'Seria më e mirë e shikimit';

  @override
  String get achievementsStatBestLoginStreak => 'Seria më e mirë e hyrjeve';

  @override
  String get achievementsStatMostEpisodes => 'Më së shumti episode në një ditë';

  @override
  String get achievementsStatMostMovies => 'Më së shumti filma në një ditë';

  @override
  String get achievementsStatLongestItem => 'Titulli më i gjatë';

  @override
  String get achievementsStatBestCombo => 'Kombinimi më i mirë';

  @override
  String get achievementsStatLateNight => 'Seanca të vona nate';

  @override
  String get achievementsStatEarlyMorning => 'Sesione të mëngjesit të hershëm';

  @override
  String get achievementsStatWeekend => 'Sesionet e fundjavës';

  @override
  String get achievementsStatDaysSignedIn => 'Ditë me hyrje';

  @override
  String get achievementsStatLibraries => 'Biblioteka të vizituara';

  @override
  String get achievementsStatGenres => 'Zhanre të shikuara';

  @override
  String get achievementsStatDecades => 'Dekada të shikuara';

  @override
  String get achievementsStatCountries => 'Shtete të shikuara';

  @override
  String get achievementsStatLanguages => 'Gjuhë të shikuara';

  @override
  String get achievementsStatUsers => 'Përdoruesit';

  @override
  String get achievementsStatBadgesUnlocked => 'Distinktivë të zhbllokuar';

  @override
  String get achievementsStatScoreEarned => 'Pikët e fituara';

  @override
  String get achievementsStatCommonBadge => 'Distinktivi më i zakonshëm';

  @override
  String get achievementsActivity => 'Aktiviteti';

  @override
  String get achievementsActivitySubtitle =>
      'Çfarë ka zhbllokuar serveri së fundmi';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user zhbllokoi $badge';
  }

  @override
  String get achievementsShop => 'Dyqani';

  @override
  String get achievementsShopSubtitle =>
      'Shpenzoni pikët për më shumë përforcues';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Asgjë në shitje për momentin.';

  @override
  String get achievementsBuyConfirm => 'Dëshironi ta blini?';

  @override
  String get achievementsBuyConfirmBody =>
      'Zbritet drejtpërdrejt nga banka juaj e pikëve.';

  @override
  String get achievementsBuyFailed => 'Blerja nuk u krye dot.';

  @override
  String get achievementsScoreBank => 'Banka e pikëve';

  @override
  String get achievementsBoost => 'Përforcues XP';

  @override
  String get achievementsBoostBody =>
      'Dyfishon pikët për një orë. Përdorimi i sërishëm e rinis orën.';

  @override
  String get achievementsDoubleCredit => 'Kredit i dyfishtë';

  @override
  String get achievementsDoubleCreditBody =>
      'Përmbajtja e radhës që përfundoni numërohet dyfish për distinktivët.';

  @override
  String get achievementsStreakFreeze => 'Ngrirje e serisë';

  @override
  String get achievementsStreakFreezeBody =>
      'Mbulon një ditë të humbur. Mund të ruhet vetëm një.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count në zotërim',
      one: '1 në zotërim',
      zero: 'Asnjë në zotërim',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Aktiv tani';

  @override
  String get achievementsUsePowerUp => 'Ta përdorni këtë fuqizues?';

  @override
  String get achievementsUsePowerUpBody => 'Shpenzohet sapo ta konfirmoni.';

  @override
  String get achievementsPowerUpFailed => 'Ai përforcues nuk u përdor dot.';

  @override
  String get achievementsHours => 'Orët';

  @override
  String get achievementsStreak => 'Seria';

  @override
  String get achievementsPeriodWeek => 'Java';

  @override
  String get achievementsPeriodMonth => 'Muaji';

  @override
  String get achievementsPeriodYear => 'Viti';

  @override
  String achievementsDaysWatched(int count) {
    return '$count ditë shikimi';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count distinktivë të fituar';
  }

  @override
  String get achievementsTopDirectors => 'Regjisorët më të shikuar';

  @override
  String get achievementsTopActors => 'Aktorët më të shikuar';

  @override
  String get achievementsLoadFailed => 'Arritjet tuaja nuk u ngarkuan dot.';

  @override
  String get friends => 'Miqtë';

  @override
  String get friendsSubtitle =>
      'Shihni kush është në linjë dhe bisedoni me personat në këtë server';

  @override
  String get friendsShowButton => 'Shfaq butonin e miqve';

  @override
  String get friendsShowButtonSubtitle =>
      'Miqtë dhe bisedat nga shtojca Achievement Badges';

  @override
  String get friendsMessages => 'Mesazhet';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesazhe të palexuara',
      one: '1 mesazh i palexuar',
      zero: 'Asnjë mesazh i palexuar',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Kërkesa për miqësi';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ju presin',
      one: '1 ju pret',
      zero: 'Asgjë në pritje',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Shto miq';

  @override
  String get friendsAddSubtitle => 'Gjeni persona në këtë server';

  @override
  String get friendsPrivacy => 'Privatësia';

  @override
  String get friendsPrivacySubtitle => 'Çfarë mund të shohin miqtë tuaj';

  @override
  String get friendsOnline => 'Në linjë';

  @override
  String get friendsOffline => 'Jashtë linje';

  @override
  String get friendsNone =>
      'Nuk keni ende miq. Shtoni persona nga ky server për t\'i parë këtu.';

  @override
  String friendsWatching(String title) {
    return 'Po shikon $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Shikoi së fundmi $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'U pa së fundmi $time';
  }

  @override
  String get friendsLoadFailed =>
      'Kjo nuk u ngarkua dot. Kontrolloni lidhjen dhe provoni përsëri.';

  @override
  String get friendsActionFailed => 'Nuk funksionoi. Provoni përsëri pas pak.';

  @override
  String get friendsIncoming => 'Në pritje të përgjigjes suaj';

  @override
  String get friendsOutgoing => 'Dërguar nga ju';

  @override
  String get friendsNoRequests => 'Nuk ka kërkesa për miqësi.';

  @override
  String get friendsAccept => 'Prano';

  @override
  String get friendsDecline => 'Rënia';

  @override
  String get friendsCancelRequest => 'Anulo kërkesën';

  @override
  String friendsRequestFrom(String name) {
    return '$name dëshiron të bëheni miq';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Ta tërhiqni kërkesën e dërguar për $name?';
  }

  @override
  String get friendsSearchHint => 'Kërko persona';

  @override
  String get friendsNoMatches => 'Askush nuk përputhet me atë emër.';

  @override
  String friendsRequestSent(String name) {
    return 'Kërkesa u dërgua te $name';
  }

  @override
  String get friendsSendRequest => 'Shto si mik';

  @override
  String get friendsSendMessage => 'Dërgo mesazh';

  @override
  String friendsOpenItem(String title) {
    return 'Hap $title';
  }

  @override
  String get friendsRemove => 'Hiq mikun';

  @override
  String friendsRemoveBody(String name) {
    return 'Të hiqet $name nga miqtë tuaj? Mund ta shtoni sërish më vonë.';
  }

  @override
  String get friendsBlock => 'Blloko';

  @override
  String get friendsUnblock => 'Zhblloko';

  @override
  String friendsBlockBody(String name) {
    return 'Të bllokohet $name? Asnjëri prej jush nuk do të mund t\'i dërgojë mesazhe të drejtpërdrejta tjetrit. Bisedat e përbashkëta në grup mbeten të hapura.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Të zhbllokohet $name?';
  }

  @override
  String get friendsBlocked => 'Përdoruesit e bllokuar';

  @override
  String friendsProfileHidden(String name) {
    return '$name e mban profilin privat.';
  }

  @override
  String get friendsAppearOffline => 'Shfaqu jashtë linje';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Miqtë ju shohin gjithmonë jashtë linje';

  @override
  String get friendsHideNowPlaying => 'Fshih çfarë po shikoj';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Miqtë ju shohin ende në linjë, por jo çfarë po luhet';

  @override
  String get friendsHideLastWatched => 'Fshih shikimin tim të fundit';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Miqtë nuk do të shohin çfarë shikuat së fundmi kur jeni jashtë linje';

  @override
  String get friendsMessageNotifications => 'Njoftimet e mesazheve';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Shfaq një baner kur një mik ju shkruan';

  @override
  String get friendsMuteDuringPlayback => 'Hesht njoftimet gjatë luajtjes';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Pa banerë mesazhesh ndërsa po luhet një video ose lojë';

  @override
  String get friendsSaveFailed => 'Cilësimet tuaja nuk u ruajtën dot.';

  @override
  String get chatNew => 'Mesazh i ri';

  @override
  String get chatNewSubtitle => 'Nis një bisedë me një mik';

  @override
  String get chatNewGroup => 'Grup i ri';

  @override
  String get chatNewGroupSubtitle => 'Bisedoni me disa miq njëkohësisht';

  @override
  String get chatNone => 'Nuk ka ende mesazhe.';

  @override
  String get chatYou => 'Ju';

  @override
  String chatYouSaid(String text) {
    return 'Ju: $text';
  }

  @override
  String get chatPhoto => 'Foto';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Kërko emoji';

  @override
  String get chatNoRecentEmoji => 'Nuk ka emoji të fundit';

  @override
  String get chatViewPhoto => 'Shiko foton';

  @override
  String get chatHint => 'Shkruani një mesazh';

  @override
  String get chatAttach => 'Dërgo një foto';

  @override
  String get chatEdited => 'i redaktuar';

  @override
  String get chatSeen => 'Parë';

  @override
  String get chatSent => 'Dërguar';

  @override
  String get chatEditing => 'Po redaktohet mesazhi';

  @override
  String get chatMessageOptions => 'Opsionet e mesazhit';

  @override
  String get chatDeleteBody => 'Të fshihet ky mesazh për të gjithë?';

  @override
  String get chatClear => 'Pastro bisedën';

  @override
  String get chatClearBody =>
      'Të fshihet çdo mesazh në këtë bisedë për të gjithë pjesëmarrësit?';

  @override
  String get chatGroupInfo => 'Informacioni i grupit';

  @override
  String get chatGroupName => 'Emri i grupit';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anëtarë',
      one: '1 anëtar',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Pronari';

  @override
  String get chatAdmin => 'Administrator';

  @override
  String get chatMakeAdmin => 'Cakto si administrator';

  @override
  String get chatRemoveAdmin => 'Hiq rolin e administratorit';

  @override
  String get chatRemoveMember => 'Hiq nga grupi';

  @override
  String get chatAddMember => 'Shto persona';

  @override
  String get chatNobodyToAdd => 'Nuk ka mbetur askush për të shtuar.';

  @override
  String get chatLeave => 'Largohu nga grupi';

  @override
  String get chatLeaveBody =>
      'Të largoheni nga ky grup? Dikush do të duhet t\'ju shtojë përsëri për t\'u ribashkuar.';

  @override
  String get chatCreate => 'Krijo grup';

  @override
  String get chatPickMembers => 'Zgjidhni të paktën dy miq';

  @override
  String chatNewMessageFrom(String name) {
    return 'Mesazh i ri nga $name';
  }

  @override
  String get chatImageTooLarge => 'Ky imazh është mbi 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Mund të dërgohen vetëm imazhe PNG, JPEG, GIF dhe WebP.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Shfletuesi i integruar nuk ofrohet në këtë platformë.';

  @override
  String get adminRestartServerConfirmation =>
      'Jeni i sigurt që doni ta rinisni serverin?';

  @override
  String get adminShutdownServerConfirmation =>
      'Jeni i sigurt që doni ta fikni serverin? Do t\'ju duhet ta rinisni manualisht.';

  @override
  String get internal => 'I brendshëm';

  @override
  String get idle => 'Në pritje';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Nuk u gjet asnjë përdorues';

  @override
  String get adminNoUsersMatchSearch =>
      'Asnjë përdorues nuk përputhet me kërkimin tuaj';

  @override
  String get adminNoDevicesFound => 'Nuk u gjet asnjë pajisje';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Asnjë pajisje nuk përputhet me filtrat aktualë';

  @override
  String get remoteAccess => 'Akses në largësi';

  @override
  String get localOnly => 'Vetëm lokal';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Ngarkimi i analitikës së medias dështoi';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Analitikë e kombinuar për të gjitha bibliotekat e medias.';

  @override
  String get analyticsTopArtists => 'Artistët kryesorë';

  @override
  String get analyticsTopAuthors => 'Autorët kryesorë';

  @override
  String get analyticsTopContributors => 'Kontribuuesit kryesorë';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Biblioteka',
      one: '1 Bibliotekë',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Ende nuk ofrohen totale të medias së indeksuar për këtë përzgjedhje.';

  @override
  String get analyticsLibraryDetails => 'Detajet e bibliotekës';

  @override
  String get analyticsLibraryBreakdown => 'Ndarja e bibliotekës';

  @override
  String get analyticsNoLibrariesAvailable => 'Nuk ofrohet asnjë bibliotekë.';

  @override
  String get analyticsLibraryShare => 'Pjesa e artikujve sipas bibliotekës';

  @override
  String get analyticsTopRating => 'Vlerësimi më i zakonshëm';

  @override
  String get analyticsTypicalRuntime => 'Kohëzgjatja tipike';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% e artikujve';
  }

  @override
  String get adminServerAdministrationTitle => 'Administrimi i serverit';

  @override
  String get adminServerPathData => 'Të dhënat';

  @override
  String get adminServerPathImageCache => 'Memoria e fshehtë e imazheve';

  @override
  String get adminServerPathCache => 'Memoria e fshehtë';

  @override
  String get adminServerPathLogs => 'Regjistrat';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Transkodimi';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Ky server nuk ktheu asnjë shteg serveri.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% të përdorura';
  }

  @override
  String get userActivity => 'Aktiviteti i përdoruesve';

  @override
  String get systemEvents => 'Ngjarjet e sistemit';

  @override
  String get needsAttention => 'Kërkon vëmendje';

  @override
  String get homeVideos => 'Video shtëpiake';

  @override
  String get mixedContent => 'Përmbajtje e përzier';

  @override
  String get homeVideosAndPhotos => 'Video dhe foto shtëpiake';

  @override
  String get mixedMoviesAndShows => 'Filma dhe seriale të përzier';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Nuk u gjet asnjë regjistrim';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Nuk u gjet asnjë faqe imazhi brenda arkivit .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Renderuesi i integruar dështoi ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Renderuesi EPUB dështoi ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Mungon skedari lokal për lexuesin: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status gjatë hapjes së të dhënave të librit nga $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Nuk ofrohet asnjë pikëmbarim i lexueshëm libri';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Format arkivi komiku i pambështetur: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Shtojca e nxjerrjes CBR nuk ofrohet në këtë platformë.';

  @override
  String get failedToExtractCbrArchive => 'Nxjerrja e arkivit .cbr dështoi.';

  @override
  String get cb7ExtractionUnavailable =>
      'Nxjerrja CB7 nuk ofrohet në këtë platformë.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Shtojca e nxjerrjes CB7 nuk ofrohet në këtë platformë.';

  @override
  String get autoHdrSwitching => 'Ndërrimi automatik i HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Aktivizo automatikisht HDR për luajtjen e videove HDR dhe rikthe modalitetin e ekranit në dalje.';

  @override
  String get whenFullscreen => 'Kur është në ekran të plotë';

  @override
  String get changeArtwork => 'Ndrysho grafikën';

  @override
  String get missing => 'Mungon';

  @override
  String get clearAllArtworkButton => 'Të pastrohen të gjitha grafikat?';

  @override
  String get clearAllArtworkWarning =>
      'Jeni i sigurt që doni të pastroni të gjitha grafikat e shkarkuara?';

  @override
  String get confirmClear => 'Konfirmo pastrimin';

  @override
  String confirmClearMessage(String itemType) {
    return 'Jeni i sigurt që doni ta pastroni këtë $itemType?';
  }

  @override
  String get uploadButton => 'Të ngarkohet?';

  @override
  String get resolutionLabel => 'Rezolucioni: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Shfaq grafikat vetëm në gjuhën e ndërfaqes';

  @override
  String get confirmClearAll => 'Konfirmo pastrimin e të gjithave';

  @override
  String get imageUploadSuccess => 'Imazhi u ngarkua me sukses!';

  @override
  String imageUploadFailed(String error) {
    return 'Ngarkimi i imazhit dështoi: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Caktimi i imazhit dështoi: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Fshirja e imazhit dështoi: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Pastrimi i të gjitha grafikave dështoi: $error';
  }

  @override
  String get yes => 'Po';

  @override
  String get posterCategory => 'Poster';

  @override
  String get backdropsCategory => 'Sfonde';

  @override
  String get bannerCategory => 'Baner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Miniaturë';

  @override
  String get artCategory => 'Grafikë';

  @override
  String get discArtCategory => 'Grafika e diskut';

  @override
  String get screenshotCategory => 'Pamje ekrani';

  @override
  String get boxCoverCategory => 'Kapaku i kutisë';

  @override
  String get boxRearCoverCategory => 'Kapaku i pasmë i kutisë';

  @override
  String get menuArtCategory => 'Grafika e menysë';

  @override
  String get confirmItemPoster => 'poster';

  @override
  String get confirmItemBackdrop => 'sfond';

  @override
  String get confirmItemBanner => 'baner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'miniaturë';

  @override
  String get confirmItemArt => 'grafikë';

  @override
  String get confirmItemDiscArt => 'grafikë disku';

  @override
  String get confirmItemScreenshot => 'pamje ekrani';

  @override
  String get confirmItemBoxCover => 'kapak kutie';

  @override
  String get confirmItemBoxRearCover => 'kapak i pasmë kutie';

  @override
  String get confirmItemMenuArt => 'grafikë menyje';

  @override
  String get resolutionAll => 'Të gjitha';

  @override
  String get resolutionHigh => 'E lartë (1080p+)';

  @override
  String get resolutionMedium => 'Mesatare (720p)';

  @override
  String get resolutionLow => 'E ulët (<720p)';

  @override
  String get sources => 'Burimet';

  @override
  String get audiobookChapters => 'Kapitujt';

  @override
  String get audiobookBookmarks => 'Faqeshënuesit';

  @override
  String get audiobookNotes => 'Shënimet';

  @override
  String get audiobookQueue => 'Radha';

  @override
  String get audiobookTimeline => 'Vija kohore';

  @override
  String get audiobookTimelineEmpty => 'Vija kohore është bosh';

  @override
  String get audiobookFocusedTimeline => 'Vija kohore e fokusuar';

  @override
  String get audiobookFullTimeline => 'Kronologjia e plotë';

  @override
  String get audiobookExportBookmarks => 'Eksporto faqeshënuesit';

  @override
  String get audiobookExportNotes => 'Eksporto shënimet';

  @override
  String get audiobookExportAll => 'Eksporto të gjitha';

  @override
  String audiobookExportSuccess(String path) {
    return 'U eksportua te $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Eksportimi dështoi: $error';
  }

  @override
  String get audiobookLyrics => 'Tekstet';

  @override
  String get audiobookAddBookmark => 'Shto faqeshënues';

  @override
  String get audiobookAddNote => 'Shto shënim';

  @override
  String get audiobookEditNote => 'Redakto shënimin';

  @override
  String get audiobookNoteHint => 'Shkruaj një shënim për këtë moment';

  @override
  String get audiobookSleepTimer => 'Kohëmatësi i gjumit';

  @override
  String get audiobookSleepOff => 'Fikur';

  @override
  String get audiobookSleepEndOfChapter => 'Fundi i kapitullit';

  @override
  String get audiobookSleepCustom => 'I personalizuar';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining të mbetura';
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
  String get audiobookPlaybackSpeed => 'Shpejtësia e luajtjes';

  @override
  String get audiobookRemainingTime => 'Të mbetura';

  @override
  String get audiobookElapsedTime => 'Të kaluara';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Prapa ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Përpara ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Kapitulli i mëparshëm';

  @override
  String get audiobookNextChapter => 'Kapitulli tjetër';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Kapitulli $current nga $total';
  }

  @override
  String get audiobookNoChapters => 'Pa kapituj';

  @override
  String get audiobookNoBookmarks => 'Ende pa faqeshënues';

  @override
  String get audiobookNoNotes => 'Ende pa shënime';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Faqeshënuesi u shtua te $position';
  }

  @override
  String get audiobookSpeedReset => 'Rivendos në 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Ruaj';

  @override
  String get audiobookCancel => 'Anulo';

  @override
  String get audiobookDelete => 'Fshi';

  @override
  String get subtitlePreferencesDescription =>
      'Ndrysho modalitetet e titrave, gjuhët e parazgjedhura, pamjen dhe opsionet e renderimit.';

  @override
  String get subtitleRendering => 'Renderimi i titrave';

  @override
  String get displayOptions => 'Opsionet e shfaqjes';

  @override
  String get releaseDateAscending => 'Data e publikimit (Në rritje)';

  @override
  String get releaseDateDescending => 'Data e publikimit (Në zbritje)';

  @override
  String get groupContributions => 'Grupo kontributet';

  @override
  String get groupMultipleRoles => 'Grupo rolet e shumta';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Paralajmërim për aksesin e shkrimit në bibliotekë';

  @override
  String get libraryWriteAccessHowToFix => 'Si ta rregulloni këtë:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Jepini leje shkrimi përdoruesit të shërbimit Jellyfin (p.sh. jellyfin ose PUID/PGID i Docker) për dosjet e bibliotekës suaj të medias në server.\n\n2. Ose shkoni te Paneli i Jellyfin -> Bibliotekat, redaktoni këtë bibliotekë dhe çaktivizoni \'Ruaj grafikat në dosjet e medias\' për t\'i ruajtur grafikat në bazën e brendshme të të dhënave të Jellyfin.';

  @override
  String get dismiss => 'Mbyll';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Biblioteka juaj \"$libraryName\" është konfiguruar t\'i ruajë grafikat drejtpërdrejt në dosjet e medias (\'Ruaj grafikat në dosjet e medias\' është aktiv). Megjithatë, Jellyfin testoi aksesin e shkrimit dhe nuk ka leje të shkruajë skedarë në këtë direktori:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Duket se Jellyfin nuk arriti t\'i përditësojë grafikat. Biblioteka juaj është konfiguruar t\'i ruajë grafikat drejtpërdrejt në dosjet e medias (\'Ruaj grafikat në dosjet e medias\' është aktiv). Ky gabim zakonisht ndodh kur procesi i serverit Jellyfin nuk ka leje të shkruajë skedarë në direktoritë tuaja të medias.';

  @override
  String get replay => 'Luaj sërish';

  @override
  String get fileInformation => 'Informacioni i skedarit';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Madhësia: $size  •  Formati: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Data e shtimit: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Shfaq të gjitha ($count) pistat audio';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Shfaq të gjitha ($count) pistat e titrave';
  }

  @override
  String get checkingDirectPlay =>
      'Po kontrollohet aftësia e luajtjes së drejtpërdrejtë...';

  @override
  String get directPlayCapabilityLabel =>
      'Aftësia e luajtjes së drejtpërdrejtë: ';

  @override
  String get forced => 'Të detyruara';

  @override
  String get transcodeContainerNotSupported =>
      'Formati i kontejnerit nuk mbështetet nga luajtësi.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Kodeku i videos nuk mbështetet.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Kodeku i audios nuk mbështetet.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Formati i titrave nuk mbështetet (kërkon djegie mbi video).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Profili i audios nuk mbështetet.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Profili i videos nuk mbështetet.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Niveli i videos nuk mbështetet.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Rezolucioni i videos nuk mbështetet nga kjo pajisje.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Thellësia e bitit të videos nuk mbështetet.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Shpejtësia e kuadrove të videos nuk mbështetet.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Bitrate-i i skedarit e tejkalon kufirin e transmetimit të luajtësit.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Bitrate-i i videos e tejkalon kufirin e transmetimit.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Bitrate-i i audios e tejkalon kufirin e transmetimit.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Numri i kanaleve audio nuk mbështetet.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Kodeku audio ($codec) nuk mbështetet drejtpërdrejt.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Këshillë: Nëse marrësi juaj audio ose soundbar-i mbështet $codec, aktivizoni Kalimin e drejtpërdrejtë të audios te cilësimet e audios.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Numri i kanaleve audio (${channels}ch) tejkalon kufirin e luajtësit.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Këshillë: Rregulloni \'Kanale maksimale audio\' ose përzierjen në më pak kanale te cilësimet e audios.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Titrat ASS/SSA kërkojnë transkodim sepse luajtja e drejtpërdrejtë është e çaktivizuar.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Këshillë: Aktivizoni \'Luajtje e drejtpërdrejtë ASS/SSA\' te cilësimet e luajtjes për të luajtur drejtpërdrejt pa transkodim.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Titrat PGS kërkojnë transkodim sepse luajtja e drejtpërdrejtë është e çaktivizuar.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Këshillë: Aktivizoni \'Luajtje e drejtpërdrejtë PGS\' te cilësimet e luajtjes për të luajtur drejtpërdrejt pa transkodim.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Formati i titrave ($codec) nuk mbështetet drejtpërdrejt dhe duhet të integrohet në video.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Shpejtësia e biteve e skedarit ($fileBitrate) tejkalon kufirin e konfiguruar të transmetimit ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Shpejtësia e biteve për skedarin ($fileBitrate) tejkalon kufirin e transmetimit të vendosur në server ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Këshillë: Rritni \'Shpejtësia maksimale e biteve për transmetim\' te cilësimet e luajtjes për të lejuar transmetimin e drejtpërdrejtë.';

  @override
  String get transcodeResolutionHint =>
      'Këshillë: Rritni \'Rezolucioni maksimal\' te cilësimet e luajtjes për të lejuar transmetimin e drejtpërdrejtë.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Gama dinamike e videos (p.sh. Dolby Vision / HDR) nuk mbështetet nga ky ekran.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Luajtja e drejtpërdrejtë e shtresës së përmirësimit për Dolby Vision Profile 7 është e çaktivizuar.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Këshillë: Aktivizoni \'Luajtje e drejtpërdrejtë Dolby Vision Profile 7\' te cilësimet e luajtjes nëse ekrani juaj e mbështet.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Transkodimi preferohet si zgjidhje alternative për Dolby Vision sipas cilësimeve të përdoruesit.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Këshillë: Caktoni \'Zgjidhja alternative për Dolby Vision\' në \'Luaj si HDR10\' te cilësimet e luajtjes për të shmangur transkodimin.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Ekrani i lidhur nuk raporton mbështetje për HDR ose Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Ekranit të lidhur i mungon mbështetja për HDR10 që nevojitet për zgjidhjen alternative të Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Frekuenca e kampionimit të audios nuk mbështetet.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Thellësia e biteve të audios nuk mbështetet.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Kuadrot e referencës së videos tejkalojnë kufijtë e luajtësit.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Videoja anamorfike nuk mbështetet.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Videoja e gërshetuar nuk mbështetet.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Rrjedha dytësore e audios kërkon transkodim.';

  @override
  String get transcodeDirectPlayError =>
      'Luajtja e drejtpërdrejtë nuk mbështetet për këtë format mediatik.';

  @override
  String get sortServerOrder => 'Renditja e serverëve';

  @override
  String get sortAlphabetical => 'Alfabetike';

  @override
  String get sortReleaseAscending => 'Renditja e publikimit (Në rritje)';

  @override
  String get sortReleaseDescending => 'Renditja e publikimit (Në zbritje)';

  @override
  String get sortCustomDragDrop => 'E personalizuar (Tërhiq dhe lësho)';

  @override
  String sortCurrent(String option) {
    return 'Renditja: $option';
  }

  @override
  String get playlistSortOptions =>
      'Opsionet e renditjes së listës së luajtjes';

  @override
  String playlistSortPill(String sort) {
    return 'Renditja: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filtri: $filter';
  }

  @override
  String get resetSort => 'Rivendos renditjen';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Shiko sërish S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Shiko sërish listën e luajtjes';

  @override
  String get noSubtitlesFound => 'Nuk u gjet asnjë titër.';

  @override
  String get adminControls => 'Kontrollet e administratorit';

  @override
  String get impellerRendering => 'Motori i renderimit (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller është renderuesi modern i GPU-së i Flutter për animacione më të buta dhe më pak ndërprerje. Në disa TV box dhe GPU të vjetra mund të shkaktojë defekte ose video të zezë; çaktivizoje nëse i vëren. Automatik zgjedh parazgjedhjen më të mirë për pajisjen tuaj. Rinis Moonfin për ta zbatuar.';

  @override
  String get impellerAuto => 'Automatik';

  @override
  String get impellerOn => 'Ndezur';

  @override
  String get impellerOff => 'Fikur';

  @override
  String get impellerRestartTitle => 'Kërkohet rinisje';

  @override
  String get impellerRestartMessage =>
      'Moonfin duhet të rinisë për të ndryshuar motorin e renderimit. Mbylle aplikacionin tani, pastaj hape sërish për ta zbatuar.';

  @override
  String get impellerCloseNow => 'Mbyll aplikacionin tani';

  @override
  String get adminRefreshLibrary => 'Rifresko bibliotekën';

  @override
  String get adminRefreshAllLibraries => 'Rifresko të gjitha bibliotekat';

  @override
  String get adminRepoSortDateOldest =>
      'Data e shtimit (Më të vjetrat në fillim)';

  @override
  String get adminRepoSortDateNewest =>
      'Data e shtimit (Më të rejat në fillim)';

  @override
  String get adminRepoSortNameAsc => 'Alfabetike (A deri Z)';

  @override
  String get adminRepoSortNameDesc => 'Alfabetike (Z deri A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Po ngarkohet analitika e serverit... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Përputh me burimin';

  @override
  String get imdbTop250Movies => '250 filmat më të mirë në IMDb';

  @override
  String get imdbTop250TvShows => '250 serialet më të mira në IMDb';

  @override
  String get imdbMostPopularMovies => 'Filmat më popullorë në IMDb';

  @override
  String get imdbMostPopularTvShows => 'Serialet më popullore në IMDb';

  @override
  String get imdbLowestRatedMovies => 'Filmat me vlerësimin më të ulët në IMDb';

  @override
  String get imdbTopEnglishMovies => 'Filmat anglisht më të vlerësuar në IMDb';

  @override
  String get addToWatchlist => 'Shto në listën e shikimit';

  @override
  String get removeFromWatchlist => 'Hiq nga lista e shikimit';

  @override
  String get watchlistUpdateFailed =>
      'Nuk u arrit të përditësohej lista e shikimit';

  @override
  String get adminSearchParameters => 'Parametrat e kërkimit';

  @override
  String get adminCurrentMetadata => 'Metadatat aktuale';

  @override
  String get adminLabelYear => 'Viti';

  @override
  String get adminReplaceImages => 'Zëvendëso imazhet ekzistuese';

  @override
  String get adminBackToSearch => 'Prapa te kriteret e kërkimit';

  @override
  String get grouping => 'Grupimi';

  @override
  String get groupByType => 'Grupo sipas llojit';

  @override
  String get playlistTypes => 'Llojet e listave të luajtjes';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Video muzikore';

  @override
  String get playlistTypeAudio => 'Audio (muzikë)';

  @override
  String get playlistTypeAudiobook => 'Audiolibër';

  @override
  String get playlistTypeBook => 'Libër';

  @override
  String get playlistTypePhoto => 'Foto';

  @override
  String get playlistTypeMixed => 'I përzier';

  @override
  String get videoPlaylistsSection => 'Listat e luajtjes me video';

  @override
  String get musicVideoPlaylistsSection => 'Listat e luajtjes së videoklipeve';

  @override
  String get audioPlaylistsSection => 'Listat e luajtjes audio';

  @override
  String get audiobookPlaylistsSection => 'Listat e luajtjes për libra audio';

  @override
  String get bookPlaylistsSection => 'Listat e luajtjes së librave';

  @override
  String get photoPlaylistsSection => 'Listat e luajtjes me foto';

  @override
  String get mixedPlaylistsSection => 'Listat e përziera të luajtjes';

  @override
  String get currentTime => 'Ora aktuale';

  @override
  String get playbackTimeDisplay => 'Koha në shiritin e progresit';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Zgjidhni cilat etiketa kohe shfaqen rreth shiritit të progresit të luajtjes.';

  @override
  String get playbackTimeTotal => 'Kohëzgjatja totale';

  @override
  String get playbackTimeRemaining => 'Koha e mbetur';

  @override
  String get playbackTimeEndsAt => 'Përfundon në';

  @override
  String get playbackTimeElapsed => 'Koha e kaluar';

  @override
  String get playbackTimeVideoSection => 'Luajtësi i videove';

  @override
  String get playbackTimeMusicSection => 'Luajtësi i muzikës';

  @override
  String get playbackTimeSlotDescription =>
      'Zgjidhni çfarë shfaqet këtu, ose lëreni të fshehur.';

  @override
  String get playbackTimeAboveBarLeft => 'Mbi shirit, majtas';

  @override
  String get playbackTimeAboveBarCenter => 'Mbi shirit, në qendër';

  @override
  String get playbackTimeAboveBarRight => 'Mbi shirit, djathtas';

  @override
  String get playbackTimeBelowBarLeft => 'Nën shirit, majtas';

  @override
  String get playbackTimeBelowBarCenter => 'Nën shirit, në qendër';

  @override
  String get playbackTimeBelowBarRight => 'Nën shirit, djathtas';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Zgjidhni çfarë shfaqet në anën e djathtë të shiritit të progresit të muzikës.';

  @override
  String get groupByTitle => 'Grupo sipas';

  @override
  String get groupByDecade => 'Dekada (viti)';

  @override
  String get groupByParentalRating => 'Vlerësimi prindëror';

  @override
  String get groupByStudio => 'Studioja';

  @override
  String get showAlphabeticalFilters => 'Shfaq alfabetin';

  @override
  String get libraryFolderView => 'Pamja me dosje';

  @override
  String get personalRatingStyle => 'Stili i vlerësimit personal';

  @override
  String get personalRatingThumbs => 'Pëlqim / mospëlqim';

  @override
  String get personalRatingStars => '5 yje';

  @override
  String get personalRatingNumeric => 'Vlerësim numerik nga 10';

  @override
  String get personalRatingIntervals => 'Intervalet e vlerësimit';

  @override
  String get personalRatingIntervalWhole => 'I plotë (1)';

  @override
  String get personalRatingIntervalHalf => 'Gjysmë (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'Çerek (0.25)';

  @override
  String get rate => 'Vlerëso';

  @override
  String get like => 'Më pëlqen';

  @override
  String get dislike => 'Nuk më pëlqen';

  @override
  String get personalRatingClear => 'Hiq vlerësimin';

  @override
  String get personalRatingRated => 'I vlerësuar';

  @override
  String get personalRatingMine => 'Vlerësimi im';

  @override
  String get personalRatingSaveFailed => 'Vlerësimi nuk u ruajt dot';

  @override
  String get increase => 'Rrit';

  @override
  String get decrease => 'Ul';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Në progres';

  @override
  String get filterUnreleased => 'I patransmetuar';

  @override
  String get filterTrailers => 'Trailerat';

  @override
  String get filterExtras => 'Ekstra';

  @override
  String get filterThemeSongs => 'Këngët e temës';

  @override
  String get filterThemeVideos => 'Videot e temës';

  @override
  String get source => 'Burimi';

  @override
  String get years => 'Vitet';

  @override
  String get audioLanguage => 'Gjuha e audios';

  @override
  String get subtitleLanguage => 'Gjuha e titrave';

  @override
  String get clearFilters => 'Pastro filtrat';

  @override
  String get seerrShortcutsRow => 'Shfletimi në Seerr';

  @override
  String get seerrReleased => 'Publikuar';

  @override
  String get seerrMinRating => 'Vlerësimi minimal';

  @override
  String get seerrMinVotes => 'Votat minimale';

  @override
  String get seerrOriginalLanguage => 'Gjuha origjinale';

  @override
  String get seerrRuntime => 'Koha e ekzekutimit';

  @override
  String get seerrStatusReturning => 'Në vazhdim';

  @override
  String get seerrStatusPlanned => 'I planifikuar';

  @override
  String get seerrStatusInProduction => 'Në prodhim';

  @override
  String get seerrStatusCanceled => 'Anuluar';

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
  String get subtitleHdrSeparate => 'Stil i veçantë për HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'E bardha është shumë më e ndritshme në HDR sesa në SDR, ndaj një stil më i zbehtë këtu shmang shkëlqimin e tepërt';

  @override
  String get subtitleBold => 'Tekst i trashë';

  @override
  String get subtitleStrokeWidth => 'Trashësia e konturit të tekstit';

  @override
  String get subtitleFont => 'Fonti';

  @override
  String get subtitleFontDescription =>
      'Fontet shkarkohen nga Google Fonts herën e parë që i zgjidhni';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Nuk u shkarkua dot $font';
  }

  @override
  String get subtitleShadow => 'Hija e tekstit';

  @override
  String get subtitleShadowIntensity => 'Intensiteti i hijes';

  @override
  String get subtitleShadowOffset => 'Zhvendosja e hijes';

  @override
  String get subtitleShadowBlur => 'Turbullimi i hijes';

  @override
  String get scrollSensitivity => 'Ndjeshmëria e lëvizjes';

  @override
  String get scrollSensitivitySubtitle =>
      'Sa larg lëviz pamja për çdo hap të rrotës së miut';

  @override
  String get mediaDetailsAndSpoilers => 'Detajet e medias dhe spoilerët';

  @override
  String get openTrailersExternally => 'Hap trajlerët në aplikacion të jashtëm';

  @override
  String get openTrailersExternallySubtitle =>
      'Trajlerët hapen në aplikacionin YouTube ose në shfletues në vend të luajtësit të integruar';

  @override
  String get hideDetailsMediaDescription => 'Fshih përshkrimin e medias';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Fshih tekstin përshkrues të filmit ose episodit.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Ndrysho dukshmërinë e përshkrimit të medias';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Fsheh përshkrimet e medias nga faqe të ndryshme detajesh.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'Dukshmëria e përshkrimit të medias';

  @override
  String get hideMediaDescriptionMovie => 'Faqet e filmave';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Fshih përshkrimet në faqet e detajeve të filmave';

  @override
  String get hideMediaDescriptionShow => 'Faqet e serialeve';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Fshih përshkrimet në faqet e detajeve të serialeve';

  @override
  String get hideMediaDescriptionSeason => 'Faqet e sezoneve';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Fshih përshkrimet në faqet e detajeve të sezoneve';

  @override
  String get hideMediaDescriptionEpisode => 'Faqet e episodeve';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Fshih përshkrimet në faqet e detajeve të episodeve, listat e episodeve të sezonit dhe panelin e luajtësit';

  @override
  String get hideMediaDescriptionBoxSet => 'Faqet e koleksioneve';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Fshih përshkrimet në faqet e koleksioneve dhe kompleteve';

  @override
  String get detailUseSeriesThumbnails => 'Përdor miniaturat e serialit';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Zëvendëso të gjitha miniaturat në faqen klasike të detajeve me miniaturën e serialit';

  @override
  String get minimalistEpisodeDetails =>
      'Detajet e episodit në stilin Minimalist';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Shfaq përshkrimin, kohëzgjatjen dhe ecurinë e çdo episodi në kartat e episodeve të stilit Minimalist.';

  @override
  String get hideHomeMediaDescription => 'Fshih përshkrimin e medias';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Fshih tekstin përshkrues të filmit ose episodit.';

  @override
  String get hideHomeWatchProgress => 'Fshih progresin e shikimit';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Fshihni shiritin e progresit në posterat që keni filluar të shikoni.';

  @override
  String get hideHomeUnwatchedCount => 'Fshih numrin e të pashikuarve';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Fshihni distinktivin që tregon sa episode kanë mbetur për të shikuar.';

  @override
  String get continueWatchingAndNextUpHeader => 'Vazhdo shikimin dhe Në vijim';

  @override
  String get setupSkip => 'Anashkalo konfigurimin';

  @override
  String get setupNavbarQuestion => 'Ku duhet të vendoset navigimi?';

  @override
  String get setupMediaBarQuestion =>
      'Si dëshironi të duket pjesa e sipërme e ekranit tuaj kryesor?';

  @override
  String get setupHomeRowsQuestion => 'Si dëshironi të duken rreshtat tuaj?';

  @override
  String get setupDetailQuestion =>
      'Si dëshironi të duket një film ose serial kur e hapni?';

  @override
  String get setupTourQuestion => 'Jeni gati. Ja çfarë tjetër ka këtu.';

  @override
  String get setupPlaybackLanguages => 'Gjuhët e luajtjes';

  @override
  String get setupOptional => 'Opsional';

  @override
  String get setupStyleClassic => 'Klasik';

  @override
  String get setupStyleModern => 'Moderne';

  @override
  String get setupRowsClassicHint =>
      'Kompakt. Më shumë rreshta njëherësh në ekran.';

  @override
  String get setupRowsModernHint => 'Karta më të mëdha me titujt poshtë tyre.';

  @override
  String get setupRowsCarouselHint =>
      'Postera me një panel të madh detajesh poshtë.';

  @override
  String get setupDetailClassicHint =>
      'Gjithçka e qendërzuar në një kolonë të vetme.';

  @override
  String get setupDetailModernHint =>
      'Kinematografik, me skeda për aktorët dhe shtesat.';

  @override
  String get setupStyleSpotlight => 'Në fokus';

  @override
  String get setupDetailSpotlightHint =>
      'Imazhi kryesor në plan të parë, me karta që hapen sipër për aktorët dhe materialet shtesë.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Në ekran të plotë, me seksionet njëri mbi tjetrin në vend të skedave.';

  @override
  String get setupStyleMinimalist => 'Minimalist';

  @override
  String get setupDetailMinimalistHint =>
      'Imazhi, një buton luajtjeje dhe episodet.';

  @override
  String get setupStyleStage => 'Skena';

  @override
  String get setupDetailStageHint =>
      'Posteri në ballë, me butonin e luajtjes poshtë tij dhe detajet pranë tij.';

  @override
  String get setupStylePremiere => 'Premiera';

  @override
  String get setupDetailPremiereHint =>
      'Titulli i qendërzuar mbi një sfond në ekran të plotë, me gjithçka tjetër më poshtë.';

  @override
  String get setupStyleQuickLook => 'Pamje e shpejtë';

  @override
  String get setupDetailQuickLookHint =>
      'Një panel mbi ekranin ku ishit, me butonin Luaj dhe opsionet bazë, ndërsa faqja e plotë është vetëm një shtypje larg.';

  @override
  String get setupStyleFrost => 'Bryma';

  @override
  String get setupDetailFrostHint =>
      'Titulli në një dritare xhami mbi imazhin e turbulluar, me skedat poshtë butonave.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Skeda të ndriçuara mbi titull, një biletë për luajtje dhe secila pjesë e faqes në skedën e vet.';

  @override
  String get marqueeNowShowing => 'Tani në ekran';

  @override
  String get marqueeDirectorsWriters => 'Regjisorët dhe skenaristët';

  @override
  String get marqueePartOf => 'Pjesë e';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Luajtje e drejtpërdrejtë në këtë pajisje';

  @override
  String get marqueeEpisodeDetails => 'Detajet e episodit';

  @override
  String get marqueeOpenSeason => 'Hap sezonin';

  @override
  String get marqueeNowReading => 'Tani në lexim';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, libri $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Kapitulli $number nga $count';
  }

  @override
  String get marqueePerson => 'Personi';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Në $count tituj',
      one: 'Në 1 titull',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Së shpejti';

  @override
  String get marqueeNotInLibrary => 'Nuk është në bibliotekën tuaj';

  @override
  String marqueeRequestedOn(String date) {
    return 'Kërkuar më $date';
  }

  @override
  String get marqueeArtist => 'Artisti';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artikuj',
      one: '1 artikull',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filma',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position nga $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count në bibliotekën tuaj';
  }

  @override
  String get marqueeDirectPlayNo => 'Transkodohet në këtë pajisje';

  @override
  String get setupNavbarStyleQuestion =>
      'Si dëshironi të duket shiriti i poshtëm?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Si dëshironi të duket shiriti i sipërm?';

  @override
  String get setupSidebarStyleQuestion =>
      'Si dëshironi të duket shiriti anësor?';

  @override
  String get setupNavbarStyleDockHint =>
      'Një kapsulë lundruese me etiketa poshtë çdo skede.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Kërkimi ka butonin e vet dhe shiriti zvogëlohet ndërsa lëvizni.';

  @override
  String get setupNavbarStyleStripHint =>
      'Një shirit me gjerësi të plotë përgjatë skajit të poshtëm.';

  @override
  String get setupPickALook => 'Zgjidhni një pamje';

  @override
  String get setupTourMoreHeader => 'Më shumë ju pret në Cilësimet';

  @override
  String get setupTourBulletRequests => 'Kërkesat në Seerr';

  @override
  String get setupTourBulletThemes => 'Tema të personalizuara';

  @override
  String get setupTourBulletDownloads => 'Shkarkime jashtë linje';

  @override
  String get setupTourBulletMore => 'Dhe shumë të tjera';

  @override
  String setupStepOf(int current, int total) {
    return 'Hapi $current nga $total';
  }

  @override
  String get setupCurrent => 'Aktual';

  @override
  String get setupMoonbaseTitle => 'Shtoni Moonbase në serverin tuaj';

  @override
  String get setupMoonbaseHint =>
      'Një shtojcë falas për serverin që zhbllokon më shumë mundësi të Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase është falas dhe punon në serverin tuaj. Me të, Moonfin përfiton:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Vetëm një administrator serveri mund ta instalojë. Dërgojini këtë lidhje.';

  @override
  String get setupMoonbaseManualSteps =>
      'Instalimi kërkon disa hapa në serverin tuaj. Të gjithë janë në këtë lidhje.';

  @override
  String get setupMoonbaseInstalling => 'Po instalohet Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase u instalua. Aktivizohet pas rinisjes së serverit, gjë që ndalon gjithçka që po luhet tani.';

  @override
  String get setupMoonbaseRestarting =>
      'Serveri po riniset. Moonbase aktivizohet sapo të kthehet.';

  @override
  String get moonbaseFeatureSync =>
      'Cilësime të sinkronizuara në pajisjet tuaja';

  @override
  String get moonbaseFeatureRatings =>
      'Vlerësime shtesë dhe recensione nga TMDB';

  @override
  String get moonbaseFeatureRows =>
      'Rreshta të personalizuar nga listat tuaja të preferuara';

  @override
  String get moonbaseFeatureGames => 'Lojëra retro me ruajtje të sinkronizuara';

  @override
  String get moonbaseFeatureCalendar =>
      'Një kalendar i publikimeve të ardhshme';

  @override
  String get moonbaseFeatureCollections =>
      'Renditja juaj personale për çdo koleksion';

  @override
  String get moonbaseFeatureMessages =>
      'Mesazhe nga administratori i serverit tuaj';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase nuk mund të instalohej. $error';
  }

  @override
  String get setupTvHint =>
      'Lart dhe poshtë për parapamje · OK për të zgjedhur · Prapa dy herë për të anashkaluar';

  @override
  String get setupNavbarTopHint => 'Skedat në krye të ekranit.';

  @override
  String get setupNavbarLeftHint =>
      'Një shirit i hollë me ikona përgjatë anës së majtë.';

  @override
  String get setupNavbarBottomHint =>
      'Skeda përgjatë skajit të poshtëm, lehtësisht të arritshme me gishtin e madh.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Imazh i madh me titullin, detajet dhe përmbledhjen të vendosura sipër.';

  @override
  String get setupMediaBarMakdHint =>
      'Imazh i madh me një logo të madhe titulli në plan të parë.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Titujt e vendosur si kurrize librash, me titullin e veçuar me ballin përpara.';

  @override
  String get setupMediaBarGalleryHint =>
      'Titulli i veçuar i hapur, me titujt pasues të radhitur pranë tij.';

  @override
  String get setupMediaBarBannerHint =>
      'Një baner më i shkurtër mbi rreshtat tuaj, që në ekran të shfaqen më shumë prej tyre.';

  @override
  String get setupMediaBarAyaHint =>
      'Imazhi në plan të parë në një panel me kornizë, me rreshtat tuaj menjëherë poshtë.';

  @override
  String get setupMediaBarOffHint =>
      'Pa zonë të veçuar. Kreu hapet drejtpërdrejt te rreshtat tuaj.';

  @override
  String get runSetupAgain => 'Nis konfigurimin sërish';

  @override
  String get serverMessages => 'Mesazhet';

  @override
  String get serverMessagesEmpty => 'Ende nuk ka mesazhe nga serveri juaj';

  @override
  String get serverMessagesMarkAllRead => 'Shëno të gjitha si të lexuara';

  @override
  String get serverMessagesShowButton => 'Shfaq butonin e mesazheve';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Shton një buton në meny për mesazhet e dërguara nga administratori i serverit tuaj';

  @override
  String get showBookDiscoverTab => 'Shfaq zbulimin në bibliotekën e librave';

  @override
  String get showBookDiscoverTabDescription =>
      'Shfletoni tituj nga Open Library dhe LibriVox në bibliotekat tuaja të librave dhe librave audio';

  @override
  String get bookFoldersAsSeries => 'Trajto dosjet e librave si seri librash';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Trajtoni dosjet që përmbajnë libra si seri në vend që të mbështeteni te metadatat e librave të veçantë';

  @override
  String get autoDownloadNewEpisodes => 'Shkarko automatikisht episodet e reja';

  @override
  String get autoDownloadStop => 'Ndalo shkarkimin automatik';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Shkarkon episode të reja, deri në $count të pashikuara njëherësh',
      one: 'Shkarkon episode të reja, deri në 1 të pashikuar njëherësh',
      zero: 'Shkarkon çdo episod të ri',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Aktiv • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Cilësitë e transkoduara shkarkohen vetëm kur Moonfin është i hapur. Cilësia origjinale shkarkohet edhe në sfond.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Shkarkimet e transkoduara nuk mund të vazhdojnë pas një ndërprerjeje dhe nisin nga fillimi. Cilësia origjinale mund të vazhdojë.';

  @override
  String get autoDownloadForegroundOnly =>
      'Shkarkohet vetëm kur Moonfin është i hapur';

  @override
  String get autoDownloadQualityTitle => 'Cilësia e shkarkimit automatik';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Shkarkimi automatik u aktivizua për $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Shkarkimi automatik u ndalua për $title';
  }

  @override
  String get smartDownloadsSection => 'Shkarkimet inteligjente';

  @override
  String get smartDownloadsEnable => 'Shkarko episodet e radhës';

  @override
  String get smartDownloadsEnableDescription =>
      'Kur përfundoni një episod në cilëndo pajisje, Moonfin shkarkon episodet e radhës. Episodet e shkarkuara fshihen pasi të shikohen.';

  @override
  String get smartDownloadsKeepReady => 'Episodet që mbahen të shkarkuara';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mban të shkarkuara $count episodet e radhës',
      one: 'Mban të shkarkuar episodin e radhës',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Episodet e shkarkuara tashmë mbeten në pajisjen tuaj. Numri i ri zbatohet për shkarkimet e ardhshme.';

  @override
  String get autoDownloadSection => 'Shkarkimet automatike';

  @override
  String get autoDownloadEnable => 'Aktivizo shkarkimet automatike';

  @override
  String get autoDownloadEnableSubtitle =>
      'Shkarkon episodet e reja të serialeve që ndiqni. Episodet ekzistuese mund të shkarkohen ende manualisht.';

  @override
  String get autoDownloadKeepUnwatched => 'Mbaj episodet e pashikuara';

  @override
  String get autoDownloadKeepAll => 'Të gjitha';

  @override
  String get autoDownloadDelete => 'Fshi episodet e shkarkuara';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Kur të hiqen episodet e shkarkuara për serialet që ndiqni, pasi t\'i shikoni';

  @override
  String get removeWatchedDownloads => 'Hiq shkarkimet e shikuara';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Kur të hiqen episodet dhe filmat që i keni shkarkuar vetë. Hiqen vetëm ato që i shikoni pasi ta aktivizoni këtë opsion';

  @override
  String get removeWatchedAsk => 'Më pyet';

  @override
  String get deleteFinishedDownloadTitle => 'Të fshihet ky shkarkim?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'E përfunduat $title. Fshijeni shkarkimin për të liruar hapësirë ose mbajeni që të mos pyeteni më.';
  }

  @override
  String get notNow => 'Jo tani';

  @override
  String get keepDownloaded => 'Mbaj të shkarkuar';

  @override
  String get keepDownloadedSubtitle =>
      'Mos e hiq kurrë automatikisht pas shikimit';

  @override
  String get autoDownloadDeleteNever => 'kurrë';

  @override
  String get autoDownloadDeleteImmediately => 'Menjëherë pas shikimit';

  @override
  String get autoDownloadDeleteAfterDay => '1 ditë pas shikimit';

  @override
  String get autoDownloadDeleteAfterWeek => '1 javë pas shikimit';

  @override
  String get autoDownloadBackgroundRefresh => 'Kontrollo në sfond';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Lejo sistemin të kontrollojë periodikisht për episode të reja ndërsa Moonfin është i mbyllur';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Rifreskimi i aplikacioneve në sfond është çaktivizuar për Moonfin. Aktivizojeni në Cilësimet e iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Përdorimi në sfond është i kufizuar për Moonfin në Cilësimet e Android.';

  @override
  String get autoDownloadCheckNow => 'Kontrollo tani';

  @override
  String get autoDownloadChecking => 'Po kontrollohet...';

  @override
  String get autoDownloadNeverChecked => 'Nuk është kontrolluar ende';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued episode në radhë',
      one: '1 episod në radhë',
      zero: 'asgjë e re',
    );
    return 'Kontrolli i fundit $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Kontrolli i fundit $when dështoi: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Serialet e ndjekura';

  @override
  String get autoDownloadNoSubscriptions =>
      'Hapni një serial dhe zgjidhni \"Shkarko automatikisht episodet e reja\" nga menyja e shkarkimit';

  @override
  String get autoDownloadRemove => 'Ndalo ndjekjen';

  @override
  String get autoDownloadStorageFull => 'Hapësirë ruajtjeje e pamjaftueshme';

  @override
  String get autoDownloadWaitingForWifi => 'Në pritje të WiFi';

  @override
  String get downloadNotificationRunning => 'Po shkarkohet';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Po shkarkohet ($done/$total)';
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
      other: 'Shkarkimet përfunduan',
      one: 'Shkarkimi përfundoi',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name u ruajt për përdorim jashtë linje';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artikuj të ruajtur për përdorim jashtë linje',
      one: '1 artikull i ruajtur për përdorim jashtë linje',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episode',
      one: '1 episod',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Shkarkimi dështoi';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Mesazh në distancë';

  @override
  String get serverMessagesNotificationReceived => 'U mor një mesazh';

  @override
  String get downloadStorageLimitReached =>
      'U arrit kufiri i hapësirës. Lironi hapësirë ose rritni kufirin.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Hapësirë e pamjaftueshme: nevojiten $needed, $free të lira';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Hapësirë e pamjaftueshme për episode të reja';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episode po presin hapësirë.',
      one: '$name ka nevojë për $size.',
    );
    return '$_temp0 Lironi hapësirë ose rritni kufirin e shkarkimeve.';
  }

  @override
  String get pageTransitions => 'Tranzicionet e faqeve';

  @override
  String get pageTransitionsSubtitle =>
      'Rregullon kohën e zbehjes gjatë kalimit ndërmjet faqeve';

  @override
  String get navigationSpeed => 'Shpejtësia e navigimit';

  @override
  String get navigationSpeedSubtitle =>
      'Rregullon sa shpejt lëviz treguesi i fokusit ndërmjet elementeve dhe rreshtave';

  @override
  String get modernCardsTransitionSpeed =>
      'Shpejtësia e kalimit të kartave moderne';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Rregullon shpejtësinë e animacionit kur zgjerohen kartat moderne në fokus';

  @override
  String get animationSpeedExtraSlow => 'Shumë ngadalë';

  @override
  String get animationSpeedSlow => 'Ngadalë';

  @override
  String get animationSpeedMedium => 'E mesme';

  @override
  String get animationSpeedFast => 'E shpejtë';

  @override
  String get animationSpeedOff => 'Fikur';

  @override
  String get pageTransitionFadeNone => 'Pa zbehje';

  @override
  String get pageTransitionFadeShort => 'Zbehje e shkurtër';

  @override
  String get pageTransitionFadeMedium => 'Zbehje mesatare';

  @override
  String get pageTransitionFadeLong => 'Zbehje e gjatë';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Ndjeshmëria e rrëshqitjes në touchpad';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Sa larg lëviz fokusi për çdo rrëshqitje në touchpad-in e Siri Remote';

  @override
  String get appleTvHomeScreen => 'Ekrani kryesor i Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Çfarë shfaq ekrani kryesor i Apple TV mbi ikonën e Moonfin kur ajo zgjidhet. Ky cilësim mbetet në këtë pajisje.';

  @override
  String get topShelfLatestMedia => 'Mediat më të fundit';

  @override
  String get topShelfAppBanner => 'Baneri i Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland => 'Mbaj videon larg Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Në orientim horizontal, hapësira e kamerës mbulon njërën anë të ekranit. Ky opsion e mban figurën larg saj dhe ka efekt vetëm te videot mjaftueshëm të gjera për të arritur deri aty.';

  @override
  String get bottomNavbarStyle => 'Stili i shiritit të poshtëm';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'I ndarë';

  @override
  String get bottomNavbarStyleStrip => 'Shirit';

  @override
  String get bottomNavbarTabs => 'Skedat e shiritit të poshtëm';

  @override
  String get bottomNavbarTabsDescription =>
      'Fiksoni deri në 3 skeda ndërmjet Kreut dhe skedës Ju. Gjithçka tjetër ndodhet në qendrën e shiritit të poshtëm.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automatik';

  @override
  String get bottomNavbarTabsPinned => 'Të fiksuara';

  @override
  String get bottomNavbarTabsAvailable => 'Në dispozicion';

  @override
  String get bottomNavbarTabsReset => 'Rikthe në automatik';

  @override
  String get bottomNavbarTabsLimit =>
      'Mund të fiksoni deri në 3 skeda. Hiqni njërën për të fiksuar një tjetër.';

  @override
  String get bottomNavbarTabTurnedOff => 'Çaktivizuar te Butonat';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Në stilin I ndarë, Kërkimi ka gjithmonë butonin e vet.';

  @override
  String get bottomNavbarButtonsNote =>
      'Këto përcaktojnë se çfarë shfaqet në qendrën e shiritit të poshtëm dhe cilat skeda mund t\'i fiksoni në shirit. Skedat që janë tashmë në shirit nuk listohen këtu.';

  @override
  String get navYou => 'Ju';

  @override
  String get cinemaSkipPrerolls =>
      'Butoni i anashkalimit për modalitetin kinema';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Shfaq butonin «Anashkalo» gjatë trajlerëve, reklamave dhe videove të tjera hyrëse në modalitetin e kinemasë.';

  @override
  String get detailsPage => 'Faqja e detajeve';

  @override
  String get storageAndDownloads => 'Ruajtja dhe shkarkimet';

  @override
  String get integrations => 'Integrimet';

  @override
  String get settingsSync => 'Sinkronizimi i cilësimeve';

  @override
  String get settingsSyncSubtitle =>
      'Sinkronizimi i shtojcës Moonbase dhe profilet e personalizimit';

  @override
  String get navigationBar => 'Shiriti i navigimit';

  @override
  String get homeRows => 'Rreshtat';

  @override
  String get arrangeRows => 'Rendit rreshtat';

  @override
  String get arrangeRowsSubtitle =>
      'Aktivizoni ose çaktivizoni rreshtat dhe lëvizini me Majtas dhe Djathtas';

  @override
  String get homeRowsSubtitle =>
      'Aktivizoni ose çaktivizoni rreshtat dhe ndryshoni renditjen e tyre';

  @override
  String get rowOptions => 'Opsionet e rreshtit';

  @override
  String get rowOptionsSubtitle => 'Renditja dhe përmbajtja për secilin rresht';

  @override
  String get imageTypePerRow => 'Lloji i imazhit për rresht';

  @override
  String get externalSources => 'Burimet e jashtme';

  @override
  String get qualityAndDecoding => 'Cilësia dhe dekodimi';

  @override
  String get qualityAndDecodingSubtitle =>
      'Shpejtësia e biteve, rezolucioni, dekodimi, HDR dhe Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Anashkalimi dhe luajtja automatike';

  @override
  String get advancedPlayback => 'Luajtja e avancuar';

  @override
  String get advancedPlaybackSubtitle =>
      'Drejtimi i luajtësit, luajtësit e jashtëm dhe mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Hap në luajtës të jashtëm';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Transkodo transmetimin: cilësi e lartë (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Transkodo transmetimin: cilësi mesatare (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Transkodo transmetimin: cilësi e ulët (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Hyrja, kodi PIN, modaliteti për fëmijë, kontrollet prindërore dhe sinkronizimi i cilësimeve';

  @override
  String get settingsGeneralSubtitle => 'Gjuha, ora, hyrja dhe performanca';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigimi, ekrani i Kreut, bibliotekat, faqja e detajeve dhe temat';

  @override
  String get settingsHomeScreenSubtitle =>
      'Rreshtat, shiriti i medias, pamjet dhe burimet e jashtme';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Shikueshmëria, renditja dhe faqet e bibliotekave';

  @override
  String get settingsDetailsPageSubtitle =>
      'Paraqitja, butonat, seksionet, vlerësimet dhe muzika e temës';

  @override
  String get settingsPlaybackSubtitle =>
      'Luajtësi, cilësia, audio, titrat, anashkalimi dhe shikimi në grup';

  @override
  String get settingsStorageSubtitle =>
      'Shkarkimet, vendndodhja e ruajtjes dhe memoria e përkohshme e imazheve';

  @override
  String get settingsServicesSubtitle => 'Seerr dhe distinktivët e arritjeve';

  @override
  String get settingsSignInSection => 'Hyrja';

  @override
  String get settingsFamilySection => 'Familja';

  @override
  String get settingsServersSection => 'Serverët';

  @override
  String get settingsLanguageSection => 'Gjuha';

  @override
  String get settingsInputSection => 'Hyrja';

  @override
  String get settingsMotionSection => 'Lëvizja';

  @override
  String get settingsContentsSection => 'Përmbajtja';

  @override
  String get settingsLooksSection => 'Pamja';

  @override
  String get settingsAudioAndSubtitlesSection => 'Audio dhe titrat';

  @override
  String get settingsSkippingAndQueueSection => 'Anashkalimi dhe radha';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay u aktivizua';

  @override
  String get settingsAdvancedSection => 'Të avancuara';

  @override
  String get settingsDecodingAndRenderingSection => 'Dekodimi dhe renderimi';

  @override
  String get settingsAudioStreamSection => 'Rrjedha audio';

  @override
  String get settingsAudioOutputSection => 'Dalja audio';

  @override
  String get settingsPassthroughSettingsSection =>
      'Cilësimet e kalimit të drejtpërdrejtë';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Rreshtat e Seerr në faqen kryesore';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Rreshtat e ruajtur të personalizuar të Kreut';

  @override
  String get settingsRewatchSection => 'Shiko sërish';

  @override
  String get favoritesSwitchViewSection => 'Ndrysho pamjen';

  @override
  String get playerSettingsSubtitle =>
      'Kontrollet, lëvizja në kohë, butonat e luajtësit dhe parapamjet e skenave';

  @override
  String get siloPasswordChangeTitle => 'Zgjidhni një fjalëkalim të ri';

  @override
  String get siloPasswordChangeMessage =>
      'Kjo llogari ka një fjalëkalim të përkohshëm. Zgjidhni një të ri për të përfunduar hyrjen.';

  @override
  String get siloPasswordChangeNew => 'Fjalëkalimi i ri';

  @override
  String get siloPasswordChangeConfirm => 'Konfirmoni fjalëkalimin e ri';

  @override
  String get siloPasswordChangeSubmit => 'Ndrysho fjalëkalimin';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Përdorni të paktën $count karaktere',
      one: 'Përdorni të paktën 1 karakter',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Ky fjalëkalim është shumë i gjatë';

  @override
  String get siloPasswordChangeMismatch => 'Fjalëkalimet nuk përputhen';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Zgjidhni një fjalëkalim të ndryshëm nga ai i përkohshmi';

  @override
  String get siloPasswordChangeFailed =>
      'Fjalëkalimi nuk mund të ndryshohej. Provoni përsëri.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Kjo llogari ka një fjalëkalim të përkohshëm dhe ky server nuk lejon ndryshimin e tij këtu. Ndryshojeni në aplikacionin ueb të Silo, pastaj hyni përsëri.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Fjalëkalimi juaj u ndryshua. Hyni me fjalëkalimin e ri.';

  @override
  String get siloServerRowSubtitle => 'Nga serveri juaj';

  @override
  String get playlistSortReleaseDate => 'Data e publikimit';

  @override
  String get playlistSortCriticRating => 'Vlerësimi i kritikëve';

  @override
  String get playlistSortRuntime => 'Koha e ekzekutimit';

  @override
  String get playlistSortLastPlayed => 'Luajtur së fundi';

  @override
  String get playlistSortPlayCount => 'Numri i luajtjeve';

  @override
  String get playlistSortRandom => 'Të rastësishme';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktivë',
      one: '1 aktiv',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Asnjë pjesë nuk përputhet me filtrat aktivë';

  @override
  String get librarySortPlaylistOrder => 'Renditja e listës së luajtjes';

  @override
  String get librarySortDateAdded => 'Data e shtimit';

  @override
  String get librarySortDateEpisodeAdded => 'Data e shtimit të episodit';

  @override
  String get librarySortParentalRating => 'Vlerësimi prindëror';

  @override
  String get librarySortMyRating => 'Vlerësimi im';

  @override
  String get librarySortAlbumArtist => 'Artisti i albumit';

  @override
  String get librarySortAlbum => 'Albumi';

  @override
  String get librarySortArtist => 'Artisti';

  @override
  String get librarySortTrackNumber => 'Numri i këngës';

  @override
  String get librarySortGenre => 'Zhanri';

  @override
  String get librarySortFoldersFirst => 'Dosjet të parat';

  @override
  String get librarySortLength => 'Kohëzgjatja';

  @override
  String get homeScreenBackdrop => 'Sfondi i ekranit kryesor';

  @override
  String get homeScreenBackdropFullScreen => 'Ekran i plotë';

  @override
  String get homeScreenBackdropCorner => 'Këndi';

  @override
  String get homeScreenBackdropTop => 'Lart';

  @override
  String get detailsScreenBackdrop => 'Sfondi i ekranit të detajeve';

  @override
  String get shuffleBackdrops => 'Përziej sfondet';

  @override
  String get shuffleBackdropsDescription =>
      'Shfaq sfondet sipas rendit të serverit ose në rend të rastësishëm';

  @override
  String get backdropDuration => 'Kohëzgjatja e sfondit';

  @override
  String get detailsBackdropSize => 'Madhësia e sfondit';

  @override
  String get detailsBackdropFullScreen => 'Ekran i plotë';

  @override
  String get detailsBackdropFit => 'Përshtatet';

  @override
  String get libraryBackdrops => 'Sfondet e bibliotekës';

  @override
  String get playbackInfoChannel => 'Kanali';

  @override
  String get playbackInfoProgram => 'Programi';

  @override
  String get playbackInfoWhy => 'Arsyeja';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Kontrolli i përputhshmërisë me serverin';

  @override
  String get playbackInfoBitrateUnavailable =>
      'Shpejtësia e biteve e padisponueshme';

  @override
  String get playbackInfoQualityLimit => 'Kufiri i cilësisë';

  @override
  String get playbackInfoFrameRate => 'Shpejtësia e kornizave';

  @override
  String get playbackInfoDelivery => 'Dorëzimi';

  @override
  String get playbackInfoFile => 'Skedari';

  @override
  String get playbackInfoTechnical => 'Të dhëna teknike';

  @override
  String get playbackInfoDevice => 'Pajisja';

  @override
  String get playbackInfoAudioRoute => 'Dalja audio';

  @override
  String get playbackInfoSurround51 => '5.1 rrethues';

  @override
  String get playbackInfoSurround71 => '7.1 rrethues';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanale';
  }

  @override
  String get playbackInfoBurnedIn => 'Të integruara në video nga serveri';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (origjinali $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (konvertuar nga $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, konvertuar nga $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Po luhet skedari origjinal ashtu siç është.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Serveri po e ripaketon skedarin pa e konvertuar.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Serveri po e përcjell kanalin pa e konvertuar.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'koka e transmetimit';

  @override
  String get playbackInfoRateSourceMeasured => 'e matur';

  @override
  String get playbackInfoRateSourceServer => 'serveri';

  @override
  String get playbackInfoServerFrameRate => 'Frekuenca e kuadrove nga serveri';

  @override
  String get playbackInfoScan => 'Skanimi';

  @override
  String get playbackInfoProgressive => 'Progresiv';

  @override
  String get playbackInfoInterlaced => 'I ndërthurur';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (fusha të përsëritura)';

  @override
  String get playbackInfoHdmiOutput => 'Dalja HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Korrigjimet e frekuencës';

  @override
  String get playbackInfoAudioOutput => 'Dalja';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Kalim i drejtpërdrejtë ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'E dekoduar ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Serveri po konverton videon që kjo pajisje ta luajë.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Serveri po konverton audion që kjo pajisje ta luajë.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Serveri po konverton videon dhe audion që kjo pajisje t\'i luajë.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Serveri po konverton këtë skedar që kjo pajisje ta luajë.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Serveri po konverton videon për të qëndruar nën kufirin e transmetimit.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Serveri po konverton audion për të qëndruar nën kufirin e transmetimit.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Serveri po konverton videon dhe audion për të qëndruar nën kufirin e transmetimit.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Serveri po konverton këtë skedar për të qëndruar nën kufirin e transmetimit.';

  @override
  String get playbackInfoNoteOffline => 'Po luhet një kopje e shkarkuar.';

  @override
  String get playbackInfoWhyForced =>
      'Transkodimi është i detyruar në cilësime';

  @override
  String get playbackInfoWhyBitrate =>
      'Shpejtësia e biteve është mbi kufirin e transmetimit';

  @override
  String get playbackInfoWhyContainer =>
      'Kjo pajisje nuk mund të luajë këtë lloj skedari';

  @override
  String get playbackInfoWhyVideo =>
      'Kjo pajisje nuk mund të luajë këtë format videoje';

  @override
  String get playbackInfoWhyHdr =>
      'Kjo pajisje nuk mund ta shfaqë këtë format HDR';

  @override
  String get playbackInfoWhyAudio =>
      'Kjo pajisje nuk mund të luajë këtë format audioje';

  @override
  String get playbackInfoWhySubtitles => 'Titrat po stampohen në video';

  @override
  String get playbackInfoWhyOther => 'Skedari nuk mund të luhej drejtpërdrejt';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate tejkalon kufirin e transmetimit prej $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Kjo pajisje nuk mund të hapë skedarë $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Kjo pajisje nuk mund të luajë video $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Serveri nuk mundi ta verifikonte profilin $codec të këtij transmetimi.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Kjo pajisje nuk mund të luajë video $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Kjo pajisje nuk mund të luajë video $codec të nivelit $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Kjo pajisje nuk mund të luajë video $bits-bit';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Kjo pajisje nuk mund të luajë video $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Kjo pajisje nuk mund të luajë video $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Kjo pajisje nuk mund të luajë video të ndërthurur';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Kjo pajisje nuk mund të luajë video anamorfike';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Kjo pajisje nuk mund ta shfaqë $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Kjo pajisje nuk mund të luajë audio $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Kjo pajisje nuk mund të luajë $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Kjo pajisje nuk mund të luajë audio $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Kjo pajisje nuk mund të luajë audio $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Kjo pajisje nuk mund të luajë audio $bits-bit';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Gjurma audio ndodhet në një skedar të veçantë';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Kjo pajisje mund të luajë vetëm gjurmën e parë audio';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Titrat $format po stampohen në video';
  }

  @override
  String get playbackInfoDroppedFrames => 'Korniza të humbura';

  @override
  String get playFromServer => 'Luaj nga serveri';

  @override
  String get settingsApplePlayerUi => 'Luajtësi i videove';

  @override
  String get settingsApplePlayerUiStandard => 'Standard';

  @override
  String get settingsApplePlayerUiNative => 'Stili nativ i Apple';

  @override
  String get playerTransportPosition => 'Butonat e luajtjes';

  @override
  String get playerTransportPositionDescription =>
      'Shfaq butonat e luajtjes, anashkalimit dhe zhvendosjes në mes të videos ose të fiksuar në shiritin e poshtëm';

  @override
  String get playerTransportOnScreen => 'Në ekran';

  @override
  String get playerTransportDocked => 'E fiksuar';

  @override
  String get incompleteRecording => 'I paplotë';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded nga $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Transmetimi i plotë është planifikuar më $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Kopja e plotë u regjistrua më $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Nuk u gjet asnjë transmetim i plotë';

  @override
  String get keepAsComplete => 'Mbaje si të plotë';

  @override
  String get keptAsComplete => 'U shënua si i përfunduar';

  @override
  String get unableToKeepAsComplete => 'Nuk mund të shënohet si i përfunduar';

  @override
  String recordPromptTitle(String name) {
    return 'Regjistro $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Ky transmetim filloi para $minutes minutash, kështu që regjistrimi do të humbasë fillimin.',
      one: 'Ky transmetim filloi para 1 minute, kështu që regjistrimi do të humbasë fillimin.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Të regjistrohet edhe shfaqja e ardhshme për një regjistrim të plotë?';

  @override
  String get recordPromptSearchLater =>
      'Të regjistrohet automatikisht edhe një transmetim i ardhshëm sapo të gjendet, për të pasur një regjistrim të plotë?';

  @override
  String get recordPromptNow => 'Tani';

  @override
  String get recordPromptLater => 'Transmetimi i ardhshëm';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min të transmetuara tashmë',
      one: '1 min e transmetuar tashmë',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'U përputh vetëm sipas titullit dhe përshkrimit. Kontrolloni nëse është i njëjti program.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Përshkrimet ndryshojnë, ndaj ky mund të jetë një program tjetër.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'I njëjti episod (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled =>
      'Është programuar tashmë për regjistrim';

  @override
  String get recordPromptTomorrow => 'Nesër';

  @override
  String get recordNowOnly => 'Regjistro vetëm tani';

  @override
  String recordNowAnd(String when) {
    return 'Regjistro tani dhe $when';
  }

  @override
  String get recordNowAndLater => 'Regjistro tani dhe transmetimin e ardhshëm';

  @override
  String recordOnlyLater(String when) {
    return 'Regjistro vetëm $when';
  }

  @override
  String get recordLaterShowingOnly =>
      'Regjistro vetëm transmetimin e ardhshëm';

  @override
  String get laterShowingOnlyRequested =>
      'Shfaqja e ardhshme do të regjistrohet.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Nuk u dërgua dot kërkesa për transmetimin e ardhshëm, ndaj nuk do të regjistrohet asgjë.';

  @override
  String get laterShowingRequested =>
      'Regjistrimi filloi. Do të regjistrohet edhe një transmetim i ardhshëm.';

  @override
  String get unableToRequestLaterShowing =>
      'Regjistrimi filloi, por nuk mund të kërkohej një transmetim i ardhshëm.';

  @override
  String get siloCodeSignIn => 'Hyni me një kod';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Skanoni kodin QR me telefonin tuaj ose shkoni te $address në çdo pajisje ku keni hyrë dhe shkruani këtë kod:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Shkruani këtë kod në Silo në një pajisje ku keni hyrë:';

  @override
  String get siloCodeSignInOpened =>
      'Kodi u gjet. Miratoni hyrjen në pajisjen tuaj tjetër.';

  @override
  String get siloCodeSignInDenied => 'Kjo hyrje u refuzua.';

  @override
  String get siloCodeSignInNewCode => 'Merr një kod të ri';

  @override
  String get siloCodeSignInOff =>
      'Hyrja me kod është çaktivizuar në këtë server.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Kjo llogari ka një fjalëkalim të përkohshëm. Hyni një herë me fjalëkalimin për ta zëvendësuar.';

  @override
  String get siloApproveSignIn => 'Miratoni një hyrje';

  @override
  String get siloApproveSignInHint => 'Kodi i shfaqur në pajisjen tjetër';

  @override
  String get siloApproveSignInApprove => 'Mirato';

  @override
  String get siloApproveSignInDone => 'U miratua. Pajisja tjetër po hyn.';

  @override
  String get siloApproveSignInNoRequest =>
      'Asnjë hyrje nuk është në pritje me këtë kod. Kontrollojeni ose merrni një kod të ri në pajisjen tjetër.';

  @override
  String get siloNativeOfferTitle => 'Të lidheni drejtpërdrejt me Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Kjo adresë është shërbimi i përputhshëm me Jellyfin i $serverName. Moonfin mund të lidhet drejtpërdrejt me Silo në $address, me veçoritë e vetë Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Përdor Silo';

  @override
  String get siloNativeOfferKeep => 'Mbaj Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Ky server Silo kërkon një version më të ri të Moonfin. Përditësoni Moonfin për ta përdorur.';

  @override
  String get siloServerUpdateRequired =>
      'Ky server Silo është shumë i vjetër për këtë version të Moonfin. Përditësoni Silo për ta përdorur.';

  @override
  String get siloTooManyAttempts => 'Shumë përpjekje. Provoni përsëri më vonë.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Shumë përpjekje. Provoni përsëri pas $wait.';
  }

  @override
  String get siloServerBusy =>
      'Serveri është i zënë ose ende po niset. Provoni përsëri më vonë.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Serveri është i zënë ose ende po niset. Provoni përsëri pas $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekonda',
      one: '1 sekondë',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuta',
      one: '1 minutë',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Luajtja nuk është e disponueshme në këtë server Silo.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Ky server Silo kërkon një version më të ri të Moonfin për të luajtur.';

  @override
  String get siloPlaybackEndedOnServer => 'Luajtja u ndërpre në serverin Silo.';

  @override
  String get siloPlaybackStoppedOnServer => 'Luajtja u ndal në serverin Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN për $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Zhblloko';

  @override
  String get siloPinRemember => 'Mbajeni mend kodin PIN në këtë pajisje';

  @override
  String get siloPinWrong => 'Ky PIN nuk është i saktë.';

  @override
  String get siloPinLocked =>
      'Shumë kode PIN të gabuara. Provoni përsëri më vonë.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Shumë kode PIN të gabuara. Provoni përsëri pas $wait.';
  }

  @override
  String get siloPinFailed =>
      'Kodi PIN nuk mund të kontrollohej. Provoni përsëri.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trajlerë',
      one: '1 trajler',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Trajleri $number';
  }

  @override
  String get subtitled => 'Me titra';

  @override
  String get rommAccount => 'Llogaria RomM';

  @override
  String get rommAccountIntro =>
      'Lidhni llogarinë tuaj RomM për të luajtur nga biblioteka juaj RomM dhe për t\'i mbajtur ruajtjet tuaja në RomM.';

  @override
  String get rommLinkAccount => 'Lidh llogarinë RomM';

  @override
  String get rommLinkInstructions =>
      'Hyni në RomM dhe shkruani këtë kod për të lidhur llogarinë tuaj.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Skanoni kodin QR me telefonin tuaj ose shkoni te $url';
  }

  @override
  String get rommOpen => 'Hap RomM';

  @override
  String get rommWaitingForApproval => 'Po pritet të miratoni kodin në RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Lidhur si $username';
  }

  @override
  String get rommLinked => 'Llogaria juaj RomM është e lidhur.';

  @override
  String get rommUnlinkNote =>
      'Shkëputja ndalon Moonfin të përdorë çelësin tuaj RomM. Çelësi mbetet në RomM derisa ta hiqni nga tokenët tuaj API atje.';

  @override
  String get rommUnlink => 'Shkëput';

  @override
  String get rommLinkExpired =>
      'Kodi skadoi para se të miratohej. Lidhni llogarinë përsëri për të marrë një kod të ri.';

  @override
  String get rommLinkDenied => 'Lidhja u refuzua në RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin nuk arriti të lidhej me RomM. Provoni përsëri pas pak.';

  @override
  String get rommNotAvailable => 'Ky server nuk ka bibliotekë RomM.';

  @override
  String get rommAccountLoadFailed =>
      'Llogaria juaj RomM nuk mund të ngarkohej.';

  @override
  String get reviews => 'Recensionet';

  @override
  String get detailSectionReviews => 'Recensionet';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recensione',
      one: '1 recension',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Lexo në TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Me adresë, ose me llogari Plex a Emby Connect';

  @override
  String get addServerChooseHow => 'Zgjidhni si dëshironi të lidheni.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby ose Silo në rrjetin tuaj ose në internet';

  @override
  String get addServerPlexChoice =>
      'Përdorni llogarinë tuaj Plex për të gjetur serverët e saj';

  @override
  String get addServerAddressHelp =>
      'E njëjta adresë që do të hapnit në shfletues, duke përfshirë portën.';

  @override
  String get addServerDetectNote =>
      'Funksionon me Jellyfin, Emby dhe Silo. Një adresë Plex hap hyrjen në Plex.';

  @override
  String addServerChecking(String address) {
    return 'Po kontrollohet $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Kontrolloni adresën dhe portin, si dhe sigurohuni që serveri është aktiv.';

  @override
  String get addServerFound => 'Serveri u gjet';

  @override
  String get addServerFoundNote => 'Vazhdoni për të zgjedhur kush po hyn.';

  @override
  String get addServerUseDifferentAddress => 'Përdorni një adresë tjetër';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artistë',
      one: '1 artist',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count këngë',
      one: '1 këngë',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lista luajtjeje',
      one: '1 listë luajtjeje',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count luajtje',
      one: '1 luajtje',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Të gjithë artistët';

  @override
  String get libraryZToA => 'Nga Z te A';

  @override
  String get musicSortYear => 'Viti';

  @override
  String get musicFilter => 'Filtro';

  @override
  String get musicGenreFilterTitle => 'Filtro sipas zhanrit';

  @override
  String get openAlbum => 'Hap albumin';

  @override
  String get openPlaylist => 'Hap listën e luajtjes';

  @override
  String get allSongsAToZ => 'Të gjitha këngët nga A në Z';

  @override
  String get musicMix => 'Përzierje';

  @override
  String get musicMixEverything => 'Gjithçka';

  @override
  String get musicMixEverythingSubtitle => '300 këngë të rastësishme';

  @override
  String get mostPlayed => 'Më të luajturat';

  @override
  String get musicMixMostPlayedSubtitle => '100 më të luajturat tuaja';

  @override
  String get musicMixFreshArrivals => 'Të sapoardhurat';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 këngët më të reja';

  @override
  String get musicMixRediscover => 'Rizbulo';

  @override
  String get musicMixRediscoverSubtitle =>
      'Të preferuarat që nuk i keni dëgjuar së fundmi';

  @override
  String get musicSortMostAlbums => 'Më së shumti albume';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Libri $index nga $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count të preferuara',
      one: '1 e preferuar',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Nga Z te A';

  @override
  String get bookSortMostTitles => 'Më së shumti tituj';

  @override
  String get bookSurpriseMe => 'Më befaso';

  @override
  String get bookShuffleAudiobooks => 'Përziej audiolibrat';

  @override
  String get bookStartReading => 'Fillo leximin';

  @override
  String get bookOtherBooks => 'Libra të tjerë';

  @override
  String get bookDiscoverSearchBooks => 'Kërko në Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Kërko në LibriVox';

  @override
  String get bookDiscoverFeatured => 'I veçuar';

  @override
  String get bookReaderControlsAutoHide => 'Kontrollet fshihen automatikisht';

  @override
  String get bookReaderControlsStayVisible => 'Kontrollet mbeten të dukshme';

  @override
  String get settingsLivePreview => 'Parapamje drejtpërdrejt';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Shfaqet në parapamjen $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Nuk shfaqet në parapamje';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Albumet, Artistët dhe Listat e luajtjes audio janë çaktivizuar. Për të shfaqur një prej tyre, shkoni te Rreshtat, hapni $group nën $disabled dhe aktivizojeni.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Për të parë Albumet, Artistët ose Listat e luajtjes audio në Kre, fillimisht aktivizoni $setting. Pastaj shkoni te Rreshtat, hapni $group nën $disabled dhe aktivizoni një prej tyre.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Rreshti i koleksioneve është i çaktivizuar. Për ta shfaqur, shkoni te Rreshtat, hapni $group nën $disabled dhe aktivizojeni.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Për të parë rreshtin e koleksioneve në Kreu, së pari aktivizoni $setting. Më pas shkoni te Rreshtat, hapni $group nën $disabled dhe aktivizojeni.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Modaliteti për fëmijë i mban këta rreshta jashtë ekranit Kreu, ndaj këto cilësime nuk e ndryshojnë atë.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Aktivizoni një rresht te Rreshtat, nën $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Aktivizoni $setting, pastaj aktivizoni një rresht te Rreshtat';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Modaliteti për fëmijë e mban këtë jashtë ekranit Kreu';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Nuk ka muzikë për të shfaqur, ndaj Kreu i lë jashtë këta rreshta.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Nuk ka asgjë për të shfaqur në këta rreshta, prandaj Kreu nuk i përfshin.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Nuk ka koleksione për të shfaqur, ndaj Kreu e lë jashtë këtë rresht.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Kjo ndryshon vetëm rreshtat për një koleksion të vetëm të shtuar te Rreshtat. Rreshti i koleksioneve mbetet i njëjtë.';

  @override
  String get settingsPreviewSaved => 'U ruajt';

  @override
  String get smartSearch => 'Kërkimi inteligjent';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Kërkimi inteligjent në $seerr';
  }

  @override
  String get calendar => 'Kalendari';

  @override
  String get showCalendarButton => 'Shfaq butonin e kalendarit';

  @override
  String get showCalendarButtonSubtitle =>
      'Shfaq kalendarin e episodeve dhe filmave të ardhshëm në shiritin e lundrimit';

  @override
  String get calendarFullCalendar => 'Kalendari i plotë';

  @override
  String get calendarUpcoming => 'Në ardhje';

  @override
  String get calendarRecentlyAired => 'Transmetuar së fundi';

  @override
  String get calendarRemindMe => 'Më kujto';

  @override
  String get calendarReminderSet => 'Kujtuesi u vendos';

  @override
  String get calendarReminderFailed => 'Kujtuesi nuk mund të ruhej';

  @override
  String get calendarReadyToWatch => 'Gati për shikim';

  @override
  String get calendarComingUpThisWeek => 'Në vijim këtë javë';

  @override
  String get calendarNothingUpcoming => 'Asgjë në vijim';

  @override
  String get calendarNothingRecent => 'Asgjë nuk është transmetuar së fundmi';

  @override
  String get calendarEmptyDay => 'Asgjë në këtë ditë';

  @override
  String get calendarStartsIn => 'Fillon pas';

  @override
  String get calendarUnitDays => 'ditë';

  @override
  String get calendarUnitHours => 'orë';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day në orën $time';
  }

  @override
  String get calendarAllDay => 'Gjithë ditën';

  @override
  String get calendarBadgeSeriesPremiere => 'Premiera e serialit';

  @override
  String get calendarBadgeSeasonPremiere => 'Sezon i ri';

  @override
  String get calendarBadgeSeasonFinale => 'Finalja';

  @override
  String get calendarBadgeMidseasonFinale => 'Finalja e mesit të sezonit';

  @override
  String get calendarBadgeSeriesFinale => 'Finalja e serialit';

  @override
  String get calendarBadgeNew => 'E RE';

  @override
  String get calendarStatusInLibrary => 'Në bibliotekë';

  @override
  String get calendarNotMonitored => 'I pamonitoruar';

  @override
  String get calendarMovieDetails => 'Detajet e filmit';

  @override
  String get calendarProblemAdminsOnly =>
      'Kalendari është i kufizuar për administratorët në këtë server.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Një administrator duhet të hyjë në Seerr te Moonfin para se kalendari të mund të ngarkohet.';

  @override
  String get calendarProblemNotConfigured =>
      'Nuk është lidhur ende asnjë server Sonarr ose Radarr.';

  @override
  String get calendarProblemFailed => 'Kalendari nuk u ngarkua dot.';

  @override
  String get calendarSettingsSubtitle =>
      'Stili, filtrat dhe veprimet për kalendarin';

  @override
  String get calendarSettingsView => 'Shiko';

  @override
  String get calendarSettingsStyle => 'Stili i kalendarit';

  @override
  String get calendarSettingsStyleDescription =>
      'Çfarë hap butoni Kalendari. Muaji i plotë hapet me një shtypje të vetme në të dyja rastet.';

  @override
  String get calendarSettingsStyleAgenda => 'Agjenda';

  @override
  String get calendarSettingsStyleCountdown => 'Numërimi mbrapsht';

  @override
  String get calendarSettingsWeekStart => 'Dita e parë e javës';

  @override
  String get calendarSettingsWhatShows => 'Çfarë shfaqet';

  @override
  String get calendarSettingsScope => 'Shfaq';

  @override
  String get calendarSettingsScopeDescription =>
      '«Serialet e mia» mban serialet që i keni shtuar te të preferuarat ose keni filluar t\'i shikoni';

  @override
  String get calendarSettingsScopeEverything => 'Gjithçka';

  @override
  String get calendarSettingsScopeMyShows => 'Serialet e mia';

  @override
  String get calendarSettingsUnmonitored => 'Përfshi të pamonitoruarit';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Listo edhe episodet dhe filmat që Sonarr dhe Radarr nuk janë caktuar t\'i shkarkojnë';

  @override
  String get calendarSettingsSpecials => 'Speciale';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Episodet e sezonit 0, si shtesat dhe specialet e festave';

  @override
  String get calendarSettingsBadges => 'Etiketat e premierës dhe finales';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Shënon premierat, finalet dhe sezonet e reja';

  @override
  String get calendarSettingsColorBy => 'Ngjyros sipas';

  @override
  String get calendarSettingsColorByDescription =>
      'Lloji dallon episodet nga filmat. Statusi tregon çfarë keni në bibliotekë, çfarë pritet së shpejti ose çfarë mungon.';

  @override
  String get calendarSettingsColorByType => 'Lloji';

  @override
  String get calendarSettingsImageType => 'Imazhi i kartës';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Imazhi në rreshtat e numërimit mbrapsht';

  @override
  String get calendarSettingsSpoilerSafe => 'Pa zbulim ngjarjesh';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Fshihni titujt dhe imazhet e episodeve për serialet ku keni mbetur prapa';

  @override
  String get calendarSettingsActions => 'Veprimet';

  @override
  String get calendarSettingsSelectAction => 'Përzgjedhja e një artikulli';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Çfarë bën butoni OK ose një prekje mbi diçka që është tashmë në bibliotekën tuaj';

  @override
  String get calendarSettingsSelectDetails => 'Hap detajet';

  @override
  String get calendarSettingsSelectPlay => 'Luaj kur është në bibliotekë';

  @override
  String get calendarSettingsRequestButton => 'Butoni i kërkesës';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Shfaq butonin e kërkesës Seerr në filmat dhe sezonet që mungojnë';

  @override
  String get calendarSettingsReminders => 'Kujtues';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Shfaq Më kujto, që dërgon një njoftim kur një titull shtohet në bibliotekën tuaj';

  @override
  String get calendarRowSeeAll => 'Karta «Shiko të gjitha»';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Mbyll rreshtat e ardhshëm me një kartë që hap kalendarin';

  @override
  String get showNextAirDate => 'Data e transmetimit të radhës në fund';

  @override
  String get showNextAirDateSubtitle =>
      'Kur episodi tjetër nuk është ende në bibliotekën tuaj, karta në fund të episodit tregon kur transmetohet';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours u zhbllokua';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Edhe $count shtypje',
      one: 'Edhe 1 shtypje',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Edhe $count prekje',
      one: 'Edhe 1 prekje',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Luaj';

  @override
  String get afterHoursLeaderboards => 'Renditjet';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Rezultatet nga $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Rezultatet në këtë pajisje';

  @override
  String get afterHoursGameOver => 'Loja mbaroi';

  @override
  String afterHoursNewRank(int rank) {
    return 'Vend i ri #$rank në renditje';
  }

  @override
  String get afterHoursPlayAgain => 'Luaj përsëri';

  @override
  String get afterHoursBackToArcade => 'Kthehu në arkadë';

  @override
  String get afterHoursArcade => 'Arkada';

  @override
  String get afterHoursLandscapeNote =>
      'Rrotullohet horizontalisht ndërsa luani';

  @override
  String get afterHoursTouch => 'Prekje';

  @override
  String get afterHoursNewTag => 'E RE';

  @override
  String get afterHoursNoScores => 'Ende nuk ka rezultate';

  @override
  String get afterHoursPerfect => 'PERFEKT';

  @override
  String get afterHoursBoxSet => 'KOMPLET';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre =>
      'Lojë vrapimi e pafundme me përmbysje graviteti';

  @override
  String get afterHoursBufferRunPitch =>
      'Vrapuesi i ekranit të ngarkimit më në fund ka ku të shkojë. Kërcimi i dyfishtë dhe graviteti e përmbysin në tavan.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK kërcen, sërish në ajër ndërron anë. Poshtë rrëshqet. Në tavan Lart e Poshtë ndërrohen.';

  @override
  String get afterHoursBufferRunTouch =>
      'Prekni për kërcim, sërish në ajër për përmbysje. Rrëshqitni drejt anës suaj për shkarje.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'Vrapim me tri korsi';

  @override
  String get afterHoursFastForwardPitch =>
      'Një vrapim përgjatë tre korridoreve të hollit. Kapërceni pengesat e ulëta dhe mos harroni: karrocat e kokoshkave nuk lëvizin për askënd.';

  @override
  String get afterHoursFastForwardRemote =>
      'Lart dhe Poshtë ndërrojnë korsitë. OK kërcen.';

  @override
  String get afterHoursFastForwardTouch =>
      'Rrëshqitni lart ose poshtë për të ndërruar korsi. Prekni për të kërcyer.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Lojë lëvizjeje në rrjetë';

  @override
  String get afterHoursCableCrawlPitch =>
      'Drejtoni një kabllo HDMI pas mobilies së TV-së dhe lidheni me sinjalin. Çdo vizë e sinjalit e zgjat më shumë.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Shigjetat kthejnë. Kablloja nuk ndalon kurrë.';

  @override
  String get afterHoursCableCrawlTouch => 'Rrëshqitni për t\'u kthyer.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'Lojë grumbullimi me një buton';

  @override
  String get afterHoursCaseStackPitch =>
      'Ndërtoni një kullë të lartë sa rafti me kuti Blu-ray, secila një titull nga biblioteka juaj. Gjithçka që del jashtë skajit pritet, ndaj vendosini fiks mbi njëra-tjetrën.';

  @override
  String get afterHoursCaseStackRemote => 'OK lëshon kutinë.';

  @override
  String get afterHoursCaseStackTouch => 'Prekni kudo për ta lëshuar.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'Thyes blloqesh me raketë';

  @override
  String get afterHoursPixelPurgePitch =>
      'Një kodim i keq e la figurën plot me artefakte katrore, që zbresin nga pak çdo sekondë. Përplaseni butonin e luajtjes te shiriti i kohës për t\'i pastruar para se të arrijnë atje.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Majtas dhe Djathtas lëvizin shiritin. Topi niset vetë.';

  @override
  String get afterHoursPixelPurgeTouch => 'Tërhiqni për të lëvizur shiritin.';

  @override
  String get afterHoursHowToPlay => 'Si të luani';

  @override
  String get afterHoursStart => 'Fillimi';

  @override
  String get afterHoursBackToGame => 'Prapa në lojë';

  @override
  String get afterHoursEnemies => 'Armiqtë';

  @override
  String get afterHoursObstacles => 'Pengesat';

  @override
  String get afterHoursPowerups => 'Fuqizimet';

  @override
  String get afterHoursCastShieldLine => 'Një mburojë që mban një goditje.';

  @override
  String get afterHoursCastPointsLine => '25 pikë për copë.';

  @override
  String get afterHoursCastLagBat => 'Lakuriq vonese';

  @override
  String get afterHoursCastLagBatLine =>
      'Sulmon në lartësi të kokës. Rrëshqitni poshtë tij.';

  @override
  String get afterHoursCastGremlin => 'Gremlin statike';

  @override
  String get afterHoursCastGremlinLine =>
      'Kërcen në dysheme ose tavan drejt jush. Kapërcejeni.';

  @override
  String get afterHoursCastCable => 'Spirale kablli';

  @override
  String get afterHoursCastCableLine =>
      'Ulët në dysheme ose në tavan. Kapërcejeni.';

  @override
  String get afterHoursCastBanner => 'Baner ngarkimi';

  @override
  String get afterHoursCastBannerLine =>
      'Rrëshqitni nën tabelë. Shtylla është mur në anën tjetër.';

  @override
  String get afterHoursCastSkipIntro => 'Anashkalo hyrjen';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Tri sekonda vrull që shkatërron çdo gjë.';

  @override
  String get afterHoursCastPopcorn => 'Kokoshka';

  @override
  String get afterHoursCastRollingReel => 'Bobina e lirë';

  @override
  String get afterHoursCastRollingReelLine =>
      'Rrokulliset në korsinë tuaj më shpejt se ju. Kërcejeni.';

  @override
  String get afterHoursCastUsher => 'Shoqëruesi';

  @override
  String get afterHoursCastUsherLine =>
      'Ecën drejt jush dhe ndërron korsi një herë.';

  @override
  String get afterHoursCastVelvetRope => 'Litari i kadifesë';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'I ulët. Kërcejeni ose ndërroni korsi.';

  @override
  String get afterHoursCastPopcornCart => 'Karroca e kokoshkave';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Shumë e lartë për t\'u kërcyer. Ndërroni korsi.';

  @override
  String get afterHoursCastFrontRowPass => 'Leja e rreshtit të parë';

  @override
  String get afterHoursCastMagnet => 'Magneti';

  @override
  String get afterHoursCastMagnetLine =>
      'Tërheq biletat nga çdo korsi për tetë sekonda.';

  @override
  String get afterHoursCastTicket => 'Bileta';

  @override
  String get afterHoursCastBug => 'Insekti i ndërhyrjes';

  @override
  String get afterHoursCastBugLine => 'Endet rastësisht.';

  @override
  String get afterHoursCastTangle => 'Lëmshi';

  @override
  String get afterHoursCastTangleLine => 'Ndjek ngadalë spinën tuaj.';

  @override
  String get afterHoursCastStatic => 'Statik';

  @override
  String get afterHoursCastStaticLine =>
      'Qelizë e vdekur. Shfaqet një në çdo tre sinjale.';

  @override
  String get afterHoursCastBrick => 'Blloku i rrymës';

  @override
  String get afterHoursCastBrickLine => 'Një bllok 2×2 çdo pesë sinjale.';

  @override
  String get afterHoursCastGhost => 'Fantazma';

  @override
  String get afterHoursCastGhostLine =>
      'Pesë sekonda duke kaluar përmes gjithçkaje, veç skajit.';

  @override
  String get afterHoursCastSnip => 'Prerja';

  @override
  String get afterHoursCastSnipLine =>
      'E pret kabllon përgjysmë për pikë bonus.';

  @override
  String get afterHoursCastSignal => 'Sinjali';

  @override
  String get afterHoursCastSignalLine => 'Pikë, dhe dy segmente më shumë.';

  @override
  String get afterHoursCastShelfCat => 'Macja e raftit';

  @override
  String get afterHoursCastShelfCatLine =>
      'Godet kutinë që hyn, ndaj ajo rrëshqet më shpejt.';

  @override
  String get afterHoursCastBluCase => 'Kutia Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'Titull nga biblioteka juaj. Pjesa që del jashtë pritet.';

  @override
  String get afterHoursCastSteelbook => 'Kutia metalike';

  @override
  String get afterHoursCastSteelbookLine =>
      'Çdo kuti e dhjetë. Rrëshqet shumë më shpejt.';

  @override
  String get afterHoursCastPerfect => 'Lëshimi perfekt';

  @override
  String get afterHoursCastPerfectLine =>
      'Lëshojeni saktë dhe stiva zgjerohet pak.';

  @override
  String get afterHoursCastBoxSet => 'Kompleti i disqeve';

  @override
  String get afterHoursCastBoxSetLine =>
      'Tre lëshime perfekte radhazi e zgjerojnë shumë.';

  @override
  String get afterHoursCastDeadPixel => 'Pikseli i vdekur';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Bie nga blloqet e pastruara. Kapja e zvogëlon rrëshqitësin.';

  @override
  String get afterHoursCastMacroblock => 'Makroblloku';

  @override
  String get afterHoursCastMacroblockLine => 'Një goditje e pastron.';

  @override
  String get afterHoursCastKeyframe => 'Kuadri kyç';

  @override
  String get afterHoursCastKeyframeLine =>
      'Duhen tri goditje dhe lëshon një fuqizim.';

  @override
  String get afterHoursCastHdrLine =>
      'Rrëshqitës dy herë më i gjerë për tetë sekonda.';

  @override
  String get afterHoursCastBufferNet => 'Buferi';

  @override
  String get afterHoursCastBufferNetLine =>
      'Rrjetë nën rrëshqitës që shpëton një gabim.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Prekni për kërcim, sërish në ajër për ndërrim ane. Rrëshqitni nga ana juaj për shkarje.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Majtas dhe Djathtas lëvizin rrëshqitësin.';

  @override
  String get remoteMediaNotificationTitle =>
      'Njoftimi për luajtjen në distancë';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Shfaq kontrollet e medias së sistemit kur shikoni në një pajisje tjetër';

  @override
  String get remoteActivityWatching => 'Duke shikuar në Moonfin';

  @override
  String get remoteActivityListening => 'Duke dëgjuar në Moonfin';

  @override
  String get clickpadSeeking => 'Lejo zhvendosjen me Clickpad';

  @override
  String get clickpadSeekingDescription =>
      'Kur Majtas, Djathtas dhe rrëshqitjet në sipërfaqen me prekje mund të zhvendosin videon. Përndryshe, veprimi i parë shfaq kontrollet.';

  @override
  String get clickpadSeekingControlsVisible => 'Kur shfaqen kontrollet';

  @override
  String get clickpadSeekingPausedOnly => 'Vetëm kur është në pauzë';

  @override
  String get topNavbarStyle => 'Stili i shiritit të sipërm';

  @override
  String get topNavbarStyleClassic => 'Klasik';

  @override
  String get topNavbarStyleTabline => 'Linjë skedash';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Shiriti standard';

  @override
  String get topNavbarStyleTablineHint =>
      'Skeda teksti me vijë poshtë, pa kornizë';

  @override
  String get topNavbarStyleAtlasHint =>
      'Skedat hapin një panel me shkurtore dhe imazhe';

  @override
  String get sidebarStyle => 'Stili i shiritit anësor';

  @override
  String get sidebarStyleClassic => 'Klasik';

  @override
  String get sidebarStyleReel => 'Bobinë';

  @override
  String get sidebarStyleMosaic => 'Mozaik';

  @override
  String get sidebarStyleClassicHint => 'Shiriti anësor standard';

  @override
  String get sidebarStyleReelHint =>
      'Një rrotë që rrotullohet nëpër destinacione';

  @override
  String get sidebarStyleMosaicHint =>
      'Një panel pllakash me imazhet e bibliotekave';

  @override
  String navContinueIn(String section) {
    return 'Vazhdo te $section';
  }

  @override
  String navFeatured(String title) {
    return 'Në fokus: $title';
  }

  @override
  String get navOpenMenu => 'Hap menynë';

  @override
  String get navReelSwipeHint =>
      'Rrëshqitni për ta rrotulluar, prekni mesin për të shkuar';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Sepse ju pëlqen: $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Sepse shikuat';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Sepse shikuat $title';
  }

  @override
  String get siloSectionForYou => 'Për ju';

  @override
  String get siloSectionHiddenGems => 'Perla të fshehura';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Me vlerësim të lartë në bibliotekën tuaj';

  @override
  String get siloSectionNextInYourSeries => 'Në vijim te serialet tuaja';

  @override
  String get siloSectionPickedFromYourHistory =>
      'Të zgjedhura nga historiku juaj';

  @override
  String get siloSectionPopularOnServer => 'Popullore në këtë server';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Të pëlqyera nga profile si ju';

  @override
  String get siloSectionRandomPicks => 'Përzgjedhje të rastësishme';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Audiolibra të shtuar së fundi';

  @override
  String get siloSectionRecentlyAddedEbooks =>
      'Libra elektronikë të shtuar së fundi';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Të shtuara së fundi në $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Manga të shtuara së fundi';

  @override
  String get siloSectionRecentlyAddedMovies => 'Filma të shtuar së fundi';

  @override
  String get siloSectionRecentlyAddedTv => 'Seriale të shtuara së fundi';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Audiolibra të publikuar së fundi';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'Libra elektronikë të publikuar së fundi';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Episode të publikuara së fundi në $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Të publikuara së fundi në $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Manga të publikuara së fundi';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Filma të publikuar së fundi';

  @override
  String get siloSectionRecommendedForYou => 'Të rekomanduara për ju';

  @override
  String get siloSectionReturningShows => 'Seriale që rikthehen';

  @override
  String get siloSectionSeasonalChristmasClassics =>
      'Klasikët e Krishtlindjeve';

  @override
  String get siloSectionSeasonalChristmasComedies =>
      'Komeditë e Krishtlindjeve';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Krishtlindje familjare';

  @override
  String get siloSectionSeasonalChristmasFavorites =>
      'Të preferuarat e Krishtlindjeve';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Krishtlindje Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Komeditë romantike të Krishtlindjeve';

  @override
  String get siloSectionSeasonalEasterFaith => 'Historitë e Pashkëve';

  @override
  String get siloSectionSeasonalEasterFamily => 'Filmat e Pashkëve';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Të preferuarat e familjes';

  @override
  String get siloSectionSeasonalFamilyMovieNight =>
      'Mbrëmje filmash për familjen';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Halloween i animuar';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Halloween familjar';

  @override
  String get siloSectionSeasonalHalloweenFavorites =>
      'Të preferuarat për Halloween';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Horror për Halloween';

  @override
  String get siloSectionSeasonalHalloweenTv => 'TV për Halloween';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Filma për Vitin e Ri';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Filma vizatimorë të së shtunës në mëngjes';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Të preferuarat e së shtunës në mëngjes';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Mëngjeset e së shtunës në vitet \'90';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Filma irlandezë';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'TV irlandez';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Hitet e verës';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Filmat klasikë të verës';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Nostalgji vere';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Filma për Ditën e Falënderimeve';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Të preferuarat për humor të mirë';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Të preferuarat e Shën Valentinit';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Historitë klasike të dashurisë';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Drama romantike';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Komeditë romantike të Shën Valentinit';

  @override
  String get siloSectionSeasonalPicks => 'Përzgjedhje sezonale';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Më të mirat: $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Zgjedhjet më të mira sot';

  @override
  String get siloSectionTopRated => 'Më të vlerësuarat';

  @override
  String get siloSectionTopRatedMovies => 'Filmat më të vlerësuar';

  @override
  String get siloSectionTopRatedTv => 'Serialet më të vlerësuara';

  @override
  String get siloSectionTrendingOnServer => 'Trendet në server';

  @override
  String get siloSectionTrendingThisWeek => 'Në trend këtë javë';

  @override
  String get recordingsScopeMine => 'Të miat';

  @override
  String get recordingsScopeEveryone => 'Të gjithë';

  @override
  String get myRecordings => 'Regjistrimet e mia';

  @override
  String get myRecordingsEmpty =>
      'Regjistrimet që planifikoni do të shfaqen këtu.';

  @override
  String get addToMyRecordings => 'Shto te Regjistrimet e mia';

  @override
  String get addedToMyRecordings => 'U shtua te Regjistrimet e mia';

  @override
  String get addSeriesToMyRecordings => 'Shto serialin te Regjistrimet e mia';

  @override
  String ownerRecordingOne(String name) {
    return '$name po e regjistron këtë';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first dhe $second po e regjistrojnë këtë';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count përdorues të tjerë po e regjistrojnë këtë',
      one: '$count përdorues tjetër po e regjistron këtë',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return 'Edhe $name po pret për këtë';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return 'Edhe $first dhe $second po presin për këtë';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count përdorues të tjerë po e presin gjithashtu këtë',
      one: '$count përdorues tjetër po e pret gjithashtu këtë',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'Edhe $name e ka këtë te Regjistrimet e mia. Anulimi e ndalon për të gjithë.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'Edhe $first dhe $second e kanë këtë te Regjistrimet e mia. Anulimi e ndalon për të gjithë.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count përdorues të tjerë e kanë gjithashtu këtë në Regjistrimet e mia. Anulimi e ndalon për të gjithë.',
      one:
          '$count përdorues tjetër e ka gjithashtu këtë në Regjistrimet e mia. Anulimi e ndalon për të gjithë.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name e ka gjithashtu këtë në Regjistrimet e mia. Fshirja e heq për të gjithë.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first dhe $second e kanë gjithashtu këtë në Regjistrimet e mia. Fshirja e heq për të gjithë.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count përdorues të tjerë e kanë gjithashtu këtë në Regjistrimet e mia. Fshirja e heq për të gjithë.',
      one:
          '$count përdorues tjetër e ka gjithashtu këtë në Regjistrimet e mia. Fshirja e heq për të gjithë.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Mbaj';

  @override
  String get sharedCancelForEveryone => 'Anulo për të gjithë';

  @override
  String get sharedDeleteForEveryone => 'Fshi për të gjithë';

  @override
  String get sharedSeriesChange =>
      'Edhe përdorues të tjerë e regjistrojnë këtë serial. Ndryshimet vlejnë për të gjithë.';

  @override
  String get sharedKeepAsIs => 'Mbaje siç është';

  @override
  String get sharedChangeForEveryone => 'Ndrysho për të gjithë';

  @override
  String get showOriginalTitle => 'Shfaq titullin origjinal';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Shfaq titullin origjinal në faqet e detajeve kur ndryshon nga titulli i lokalizuar';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Shfaq titullin origjinal te titujt e bibliotekës kur ndryshon nga titulli i lokalizuar';

  @override
  String get originalTitleModeOff => 'Fikur';

  @override
  String get originalTitleModeReplace => 'Shfaq titullin origjinal';

  @override
  String get originalTitleModeSubtitle => 'Shfaq si nëntitull';

  @override
  String get originalTitleModeParentheses => 'Shfaq në kllapa';

  @override
  String get readerLayoutSingle => 'Një faqe';

  @override
  String get readerLayoutTwoPage => 'Dy faqe';

  @override
  String get readerLayoutVertical => 'Vertikal';

  @override
  String get readerRightToLeft => 'Nga e djathta në të majtë (manga)';

  @override
  String get readerLeftToRight => 'Nga e majta në të djathtë';

  @override
  String get readerThumbnails => 'Miniaturat';

  @override
  String get readerHighlight => 'Thekso';

  @override
  String get readerHighlightSaved => 'Theksimi u ruajt';

  @override
  String get readerTextSelected => 'Tekst i përzgjedhur';

  @override
  String get readerSearchInDocument => 'Kërko në dokument';

  @override
  String get readerContents => 'Përmbajtja';

  @override
  String get readerHighlights => 'Theksimet';

  @override
  String get readerNoHighlights => 'Ende nuk ka theksime';

  @override
  String get readerSettings => 'Cilësimet e leximit';

  @override
  String get readerThemeOriginal => 'Origjinale';

  @override
  String get readerThemePaper => 'Letër';

  @override
  String get readerThemeQuiet => 'E qetë';

  @override
  String get readerThemeCalm => 'I qetë';

  @override
  String get readerThemeNight => 'Natë';

  @override
  String get readerFontSystem => 'Sistemi';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Rreshtim i plotë';

  @override
  String get readerBold => 'I trashë';

  @override
  String get readerScroll => 'Rrëshqitje';

  @override
  String get readerInvertColors => 'Përmbys ngjyrat';

  @override
  String get readerMarkRead => 'Shëno si të lexuar';

  @override
  String get readerReload => 'Ringarko';

  @override
  String get readerFontBook => 'Libër';

  @override
  String get readerLinkFailed => 'Nuk mund të hapej kjo lidhje';

  @override
  String get readerFitPage => 'Përshtat faqen';

  @override
  String get readerFitWidth => 'Përshtat gjerësinë';

  @override
  String get readerFitHeight => 'Përshtat lartësinë';

  @override
  String get readerZoom => 'Zmadho';

  @override
  String get readerReadNextIssue => 'Lexo numrin e ardhshëm';

  @override
  String get readerPdfWrongPassword => 'Ai fjalëkalim nuk e hap këtë PDF';

  @override
  String get shufflePickBadge => 'MË NDIHMO TË ZGJEDH';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Pyetja $current nga $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current nga $total';
  }

  @override
  String get shufflePickYourAnswers => 'PËRGJIGJET TUAJA';

  @override
  String get shufflePickChange => 'Ndrysho';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'PYETJA $number';
  }

  @override
  String get shufflePickTypeTitle => 'Film apo serial?';

  @override
  String get shufflePickTypeSub => 'Zgjidhni një, ose lëreni pa përcaktuar.';

  @override
  String get shufflePickMovie => 'Një film';

  @override
  String get shufflePickShow => 'Një serial';

  @override
  String get shufflePickEither => 'Cilido';

  @override
  String get shufflePickAnythingGoes => 'Çdo gjë vlen';

  @override
  String get shufflePickMovieOrShow => 'Film ose serial';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filma',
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
      other: '$countString seriale',
      one: '1 serial',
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
      other: '$countString tituj',
      one: '1 titull',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Cila bibliotekë?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Listohen vetëm bibliotekat me filma.';

  @override
  String get shufflePickLibrarySubShows =>
      'Listohen vetëm bibliotekat me seriale.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Listohen vetëm bibliotekat me filma ose seriale.';

  @override
  String get shufflePickAllLibraries => 'Të gjitha bibliotekat';

  @override
  String get shufflePickGenreTitle => 'Ndonjë zhanër në mendje?';

  @override
  String get shufflePickGenreSub => 'Zgjidhni një, ose lëreni të hapur.';

  @override
  String get shufflePickAnyGenre => 'Çdo zhanër';

  @override
  String get shufflePickTimeTitle => 'Sa kohë keni?';

  @override
  String get shufflePickTimeSub => 'Do të zgjedhim vetëm filma që përshtaten.';

  @override
  String get shufflePickTimeShort => 'Nën 90 minuta';

  @override
  String get shufflePickTimeShortHint => 'Diçka e shpejtë';

  @override
  String get shufflePickTimeNormal => 'Rreth 2 orë';

  @override
  String get shufflePickTimeNormalHint => 'Një mbrëmje normale filmi';

  @override
  String get shufflePickTimeLong => 'Një film epik';

  @override
  String get shufflePickTimeLongHint => 'Edhe të gjatët janë të mirëpritur';

  @override
  String get shufflePickDoesntMatter => 'Nuk ka rëndësi';

  @override
  String get shufflePickAnyLength => 'Çdo kohëzgjatje';

  @override
  String get shufflePickSeenTitle => 'E keni parë më parë?';

  @override
  String get shufflePickSeenSub =>
      'Zgjidhni diçka të re, ose rikthejuni një titulli të preferuar.';

  @override
  String get shufflePickSomethingNew => 'Diçka e re';

  @override
  String get shufflePickSomethingNewHint => 'Nuk e keni parë';

  @override
  String get shufflePickRewatch => 'Një rishikim';

  @override
  String get shufflePickRewatchHint => 'Një titull i preferuar i vjetër';

  @override
  String get shufflePickSeenOrNot => 'I shikuar ose jo';

  @override
  String get shufflePickProgressTitle => 'Diçka të re apo vazhdim shikimi?';

  @override
  String get shufflePickProgressSub =>
      'Nisni një serial të ri ose vazhdoni një që e keni lënë përgjysmë.';

  @override
  String get shufflePickStartNew => 'Nis diçka të re';

  @override
  String get shufflePickStartNewHint => 'Seriale që nuk i keni nisur';

  @override
  String get shufflePickKeepWatching => 'Vazhdo shikimin';

  @override
  String get shufflePickKeepWatchingHint => 'Vazhdoni aty ku e latë';

  @override
  String get shufflePickNewOrStarted => 'I ri ose i nisur';

  @override
  String get shufflePickSurprise => 'Më befaso';

  @override
  String get shufflePickPicked => 'PËRZGJEDHUR PËR JU';

  @override
  String get shufflePickClosest => 'PËRPUTHJA MË E AFËRT';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Asgjë nuk përputhej me të gjitha përgjigjet, ndaj kjo zgjedhje anashkalon përgjigjet tuaja ($answers).',
      one:
          'Asgjë nuk përputhej me të gjitha përgjigjet, ndaj kjo zgjedhje anashkalon përgjigjen tuaj ($answers).',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'shikimin e mëparshëm';

  @override
  String get shufflePickRelaxProgress => 'serialin e ri ose të nisur';

  @override
  String get shufflePickRelaxTime => 'kohëzgjatjen';

  @override
  String get shufflePickRelaxGenre => 'zhanrin';

  @override
  String get shufflePickRelaxLibrary => 'bibliotekën';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first dhe $second';
  }

  @override
  String get shufflePickMoreInfo => 'Më shumë info';

  @override
  String get shufflePickNotThisOne => 'Jo këtë';

  @override
  String get shufflePickShuffleAgain => 'Përziej sërish';

  @override
  String get shufflePickStartOver => 'Fillo nga e para';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Zgjedhja $current nga $totalString përputhje',
      one: 'Zgjedhja $current nga 1 përputhje',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'PËRSHTATEN GJITHASHTU';

  @override
  String get shufflePickInProgress => 'Në progres';

  @override
  String get shufflePickNothing => 'Asgjë për të zgjedhur';

  @override
  String get shufflePickLoadFailed => 'Nuk mund të ngarkohej nga serveri.';

  @override
  String get subtitleSyncTitle => 'Sinkronizo me audion';

  @override
  String get subtitleSyncAction => 'Sinkronizo';

  @override
  String get subtitleSyncReset => 'Rivendos sinkronizimin';

  @override
  String get subtitleSyncOriginalTiming => 'Sinkronizimi origjinal';

  @override
  String get subtitleSyncHint =>
      'Serveri dëgjon audion dhe zhvendos titrat që të përputhen. Për një video të gjatë kjo mund të zgjasë disa minuta.';

  @override
  String get subtitleSyncQueued => 'Në pritje të serverit';

  @override
  String get subtitleSyncAnalyzing => 'Po dëgjohet audioja';

  @override
  String get subtitleSyncMatching => 'Po përputhen titrat';

  @override
  String get subtitleSyncAlreadySynced => 'Titrat përputhen tashmë me audion.';

  @override
  String get subtitleSyncNoMatch =>
      'Këta titra nuk përputhen me audion. Ndoshta janë për një version tjetër.';

  @override
  String get subtitleSyncNoAudio =>
      'Serveri nuk mund ta lexojë audion e kësaj videoje.';

  @override
  String get subtitleSyncUnavailable =>
      'Serveri nuk mund t\'i sinkronizojë titrat tani. Provoni përsëri më vonë.';

  @override
  String get subtitleSyncChanged =>
      'Titrat ndryshuan gjatë sinkronizimit. Provoni përsëri.';

  @override
  String get subtitleSyncFailed => 'Titrat nuk mund të sinkronizoheshin.';

  @override
  String get subtitleSyncResetDone => 'Sinkronizimi origjinal u rikthye.';

  @override
  String get subtitleSyncError =>
      'Nuk u arrit lidhja me sinkronizimin e titrave të serverit.';

  @override
  String get subtitleSyncForbidden =>
      'Kjo llogari nuk mund t\'i sinkronizojë titrat.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'U sinkronizua ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Serveri po vazhdon sinkronizimin. Koha e re e sinkronizimit shfaqet herën tjetër kur të ngarkohen titrat.';

  @override
  String get favoriteMoviesRow => 'Filmat e preferuar';

  @override
  String get favoriteSeriesRow => 'Serialet e preferuara';

  @override
  String get favoriteEpisodesRow => 'Episodet e preferuara';

  @override
  String get favoritePeopleRow => 'Personat e preferuar';

  @override
  String get favoriteArtistsRow => 'Artistët e preferuar';

  @override
  String get favoriteMusicVideosRow => 'Videoklipet e preferuara';

  @override
  String get favoriteAlbumsRow => 'Albumet e preferuara';

  @override
  String get favoriteSongsRow => 'Këngët e preferuara';

  @override
  String get imdbListsTitle => 'Listat IMDb';

  @override
  String get imdbListsSubtitle => 'Renditni rreshtat e klasifikimeve të IMDb.';

  @override
  String get tmdbListsTitle => 'Listat TMDB';

  @override
  String get tmdbListsSubtitle => 'Renditni rreshtat e klasifikimeve të TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Çelësi API i TMDB duhet të konfigurohet në cilësimet e Moonbase për të përdorur këtë veçori.';

  @override
  String get seerrRowsTitle => 'Rreshtat e Seerr';

  @override
  String get seerrRowsSubtitle => 'Konfiguroni rreshtat e zbulimit të Seerr.';

  @override
  String get customRowsTitle => 'Rreshtat e personalizuar';

  @override
  String get customRowsSubtitle =>
      'PËR TË AVANCUAR: Konfiguroni rreshta të personalizuar të kreut nga burime të ndryshme.';

  @override
  String get mediaTypeBadgesTitle => 'Distinktivët e llojit të medias';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Shfaq etiketat FILM / SERIAL në kartat e rreshtave të jashtëm te \"Kreu\"';

  @override
  String get refreshCustomRowsTitle => 'Rifresko rreshtat e personalizuar';

  @override
  String get refreshCustomRowsSubtitle =>
      'Detyroni përditësimin e plotë të memorieve të përkohshme të rreshtave të personalizuar.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'Po rifreskohen rreshtat e personalizuar';

  @override
  String get refreshCustomRowsProgressBody =>
      'Po rifreskohen rreshtat tuaj të personalizuar dhe po përditësohen memoriet e tyre të përkohshme...';

  @override
  String get refreshCustomRowsDone =>
      'Rreshtat tuaj të personalizuar u rifreskuan.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Rifreskimi i rreshtave të personalizuar dështoi: $detail';
  }

  @override
  String get rewatchRowTitle => 'Shiko sërish';

  @override
  String get displayRewatchRow => 'Shfaq rreshtin e rishikimit';

  @override
  String get displayRewatchRowSubtitle =>
      'Shfaq rreshtin e rishikimit në seksionet e Kreut.';

  @override
  String get rewatchSortDescription =>
      'Zgjidhni mënyrën e renditjes për artikujt e përfunduar';

  @override
  String get rewatchSortRecentlyWatched => 'Të shikuara së fundmi';

  @override
  String get rewatchSortRandom => 'Të rastësishme';

  @override
  String get rewatchIncludeMovies => 'Përfshi filmat';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Shfaq filmat e shikuar në rreshtin e rishikimit';

  @override
  String get rewatchIncludeShows => 'Përfshi serialet';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Shfaq serialet e shikuara në rreshtin e rishikimit';

  @override
  String get rewatchIncludeCollections => 'Përfshi koleksionet';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Shfaq koleksionet e shikuara në rreshtin e rishikimit';

  @override
  String get homeRowKindCollections => 'Rreshti i koleksioneve';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Rreshti i koleksioneve nga $server';
  }

  @override
  String get homeRowKindGenres => 'Rreshti i zhanreve';

  @override
  String get homeRowKindPlaylists => 'Rreshti i listave të luajtjes';

  @override
  String get homeRowKindAudio => 'Rresht audio';

  @override
  String get stillWatchingPromptDescription =>
      'Pyet për të vazhduar shikimin pas X episodesh radhazi.';

  @override
  String get audioRedetectTitle => 'Rizbulo dhe zbato të rekomanduarat';

  @override
  String get audioRedetectSubtitle =>
      'Kryeni sërish zbulimin e audios dhe rivendosni cilësimet e rekomanduara.';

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
