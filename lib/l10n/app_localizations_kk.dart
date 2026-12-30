// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Филлер';

  @override
  String get animeMarkerMixed => 'Аралас';

  @override
  String get animeMarkerAnimeCanon => 'Аниме каноны';

  @override
  String get animeMarkerMangaCanon => 'Манга каноны';

  @override
  String get animeMarkerSubbed => 'Субтитрмен';

  @override
  String get animeMarkerDubbed => 'Дубляжбен';

  @override
  String get animeMarkerSubbedAndDubbed => 'Субтитр/дубляж';

  @override
  String get animeMarkerSubbedShort => 'Суб';

  @override
  String get animeMarkerDubbedShort => 'Дуб';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Суб/дуб';

  @override
  String get animeMarkerPending => 'Күтуде';

  @override
  String get animeMarkerRecap => 'Қысқаша мазмұн';

  @override
  String get interfaceLanguage => 'Интерфейс тілі';

  @override
  String get systemLanguageDefault => 'Жүйе бойынша';

  @override
  String get signIn => 'Кіру';

  @override
  String get signingIn => 'Кіру орындалуда...';

  @override
  String get empty => 'Бос';

  @override
  String connectingToServer(String serverName) {
    return '$serverName серверіне қосылуда';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Құпия сөз';

  @override
  String get username => 'Пайдаланушы аты';

  @override
  String get email => 'Электрондық пошта';

  @override
  String get quickConnectInstruction =>
      'Бұл кодты серверіңіздің веб-бақылау тақтасына енгізіңіз:';

  @override
  String get quickConnectScanHint =>
      'Немесе серверіңізге кірген телефонмен осыны сканерлеңіз';

  @override
  String get quickConnectTapOrScanHint =>
      'Браузерде растау үшін түртіңіз немесе мұны басқа құрылғымен сканерлеңіз';

  @override
  String get timesUpTitle => 'Уақыт аяқталды';

  @override
  String get timesUpMessage => 'Бұл аккаунт қазір қолжетімсіз.';

  @override
  String timesUpMessageNamed(String name) {
    return '$name аккаунты қазір қолжетімсіз.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуттан кейін қолжетімді',
      one: '$minutes минуттан кейін қолжетімді',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Бүгін сағат $time уақытында қайта қолдана аласыз.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Ертең сағат $time уақытында қайта қолдана аласыз.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return '$day күні сағат $time уақытында қайта қолдана аласыз.';
  }

  @override
  String get waitingForAuthorization => 'Авторизация күтілуде...';

  @override
  String get back => 'Артқа';

  @override
  String get serverUnavailable => 'Сервер қолжетімсіз';

  @override
  String get loginFailed => 'Логин кірмеді';

  @override
  String get loginForbidden =>
      'Бұл аккаунтпен қазір кіру мүмкін емес. Рұқсат етілген уақыттан тыс, құлыпталған немесе өшірілген болуы мүмкін. Кейінірек қайталап көріңіз немесе әкімшіге хабарласыңыз.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect қолжетімсіз: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect қолжетімсіз ($status): $detail';
  }

  @override
  String get whosWatching => 'Кім қарап отыр?';

  @override
  String get signedInOnThisDevice => 'Осы құрылғыда жүйеге кірген';

  @override
  String get pinRequired => 'PIN қажет';

  @override
  String get passwordRequired => 'Құпиясөз қажет';

  @override
  String continueAsUser(String name) {
    return '$name ретінде жалғастыру';
  }

  @override
  String switchToUser(String name) {
    return '$name профиліне ауысу';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return '$user ретінде $server серверіне кіргенсіз';
  }

  @override
  String get accountActive => 'Белсенді';

  @override
  String get profilePictureChange => 'Суретті өзгерту';

  @override
  String get profilePictureRemove => 'Суретті алып тастау';

  @override
  String get profilePictureEditHint => 'Профиль суретін өзгерту';

  @override
  String profilePictureUnsupported(String server) {
    return 'Бұл суретті $server серверінде профиль суреті ретінде пайдалану мүмкін емес';
  }

  @override
  String get profilePictureFailed => 'Профиль суретін жаңарту мүмкін болмады';

  @override
  String get avatarPickerTitle => 'Аватар таңдау';

  @override
  String get avatarPickerSubtitle =>
      'Бұл осы сервердегі профиль суретіңіз болады.';

  @override
  String get avatarPickerPeople => 'Адамдар';

  @override
  String get avatarPickerAnimals => 'Жануарлар';

  @override
  String get avatarPickerUse => 'Осы аватарды қолдану';

  @override
  String get avatarPickerUpdated => 'Профиль суреті жаңартылды';

  @override
  String get avatarPickerUploadPhoto => 'Фото жүктеп салу';

  @override
  String get avatarPickerNow => 'Қазір';

  @override
  String get avatarPickerNew => 'Жаңа';

  @override
  String get avatarPickerYourPicture => 'Қазіргі суретіңіз';

  @override
  String get avatarPickerKeepCurrent => 'Ағымдағы суретті қалдыру';

  @override
  String get addUser => 'Пайдаланушы қосу';

  @override
  String get selectServer => 'Серверді таңдаңыз';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin нұсқасы $version';
  }

  @override
  String get savedServers => 'Сақталған серверлер';

  @override
  String get discoveredServers => 'Табылған серверлер';

  @override
  String get noneFound => 'Ешқайсысы табылмады';

  @override
  String get unableToConnectToServer => 'Серверге қосылу мүмкін емес';

  @override
  String get addServer => 'Сервер қосу';

  @override
  String get embyConnect => 'Emby Қосылу';

  @override
  String get removeServer => 'Серверді жою';

  @override
  String removeServerConfirmation(String serverName) {
    return '«$serverName» серверлер тізімінен жойылсын ба?';
  }

  @override
  String get cancel => 'Болдырмау';

  @override
  String get remove => 'Алып тастау';

  @override
  String get connectToServer => 'Серверге қосылу';

  @override
  String get serverAddress => 'Сервер мекенжайы';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Қосылу';

  @override
  String get secureStorageUnavailable => 'Қауіпсіз жад қолжетімсіз';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin жүйе кілттеріне қол жеткізе алмады. Жүйеге кіруді жалғастыруға болады, бірақ кілт сақинасының құлпы ашылғанша қауіпсіз таңбалауыш қоймасы қолжетімсіз болуы мүмкін.';

  @override
  String get ok => 'Жарайды';

  @override
  String get settingsAppearanceTheme => 'Қолданба тақырыбы';

  @override
  String get detailScreenStyle => 'Мәліметтер экранының стилі';

  @override
  String get detailScreenStyleSubtitle =>
      '«Классикалық» — Moonfin бағдарламасының бастапқы, ортаға тураланған қалыбы. «Заманауи» — бейімделгіш кинематографиялық қалып.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return '$themeName макеті қосулы тұрғанда музыка, кітаптар және ойнату тізімдері үшін қолданылады';
  }

  @override
  String get detailScreenStyleMoonfin => 'Классикалық';

  @override
  String get detailScreenStyleModern => 'Заманауи';

  @override
  String get detailScreenStyleSpotlight => 'Назарда';

  @override
  String get spotlightMoreActions => 'Қосымша әрекеттер';

  @override
  String get spotlightCastCrewStudios =>
      'Актерлер құрамы, түсіру тобы және студиялар';

  @override
  String get spotlightChaptersExtras => 'Тараулар мен қосымша материалдар';

  @override
  String get spotlightFileDetails => 'Файл мәліметтері';

  @override
  String get spotlightSimilarRecommendations =>
      'Ұқсас туындылар және ұсыныстар';

  @override
  String get spotlightSeasonsEpisodes => 'Маусымдар мен бөлімдер';

  @override
  String get spotlightMoreEpisodes => 'Басқа бөлімдер';

  @override
  String get spotlightFilmography => 'Фильмография';

  @override
  String get spotlightCollectionsCard => 'Жинақтар';

  @override
  String get spotlightPlaylistOrder => 'Ойнату тізімінің реті';

  @override
  String get spotlightMoviesAndShows => 'Фильмдер мен сериалдар';

  @override
  String get spotlightSimilarSeerr => 'Ұқсас (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Ұсыныстар (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count адам',
      one: '$count адам',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дерек',
      one: '$count дерек',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тег',
      one: '$count тег',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count студия',
      one: '$count студия',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тарау',
      one: '$count тарау',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count қосымша материал',
      one: '$count қосымша материал',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count маусым',
      one: '$count маусым',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бөлім',
      one: '$count бөлім',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фильм',
      one: '$count фильм',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сериал',
      one: '$count сериал',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трек',
      one: '$count трек',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемент',
      one: '$count элемент',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count альбом',
      one: '$count альбом',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count жинақ',
      one: '$count жинақ',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count туынды',
      one: '$count туынды',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Минималистік';

  @override
  String get detailScreenStyleStage => 'Сахна';

  @override
  String get detailScreenStylePremiere => 'Премьера';

  @override
  String get detailScreenStyleQuickLook => 'Жылдам шолу';

  @override
  String get detailScreenStyleFrost => 'Қырау';

  @override
  String get detailScreenStyleMarquee => 'Афиша';

  @override
  String get quickLookOpenFullPage => 'Толық бетті ашу';

  @override
  String get quickLookBackToClose => 'Жабу үшін «Артқа» түймесін басыңыз';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$total ішінен $played';
  }

  @override
  String get expandedTabs => 'Жайылған қойындылар';

  @override
  String get expandedTabsSubtitle =>
      'Қойындыларды шолу кезінде олардың мазмұнын автоматты түрде көрсету. Әр қойындыны қолмен ашып-жабу үшін өшіріңіз.';

  @override
  String get showTechnicalDetails => 'Техникалық мәліметтер көрсетілсін бе?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Баннер түйіндемесінде кодек, ажыратымдылық және ағын туралы мәліметтерді көрсету';

  @override
  String get detailShowFullDate => 'Толық күнді көрсету';

  @override
  String get detailShowFullDateSubtitle =>
      'Мәліметтер беттерінде тек жылдың орнына толық шығу немесе эфир күнін көрсету';

  @override
  String get recommendationSystem => 'Ұсыныс жүйесі';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin ұсынады жергілікті кітапхана алгоритмін немесе TMDb ұсынатын желілік ұқсастық метрикаларын пайдаланыңыз. Ескертпе: желілік ұсыныстар Seerr интеграциясын талап етеді.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin ұсынады';

  @override
  String get recommendationSystemJellyfin => 'Сервер ұсыныстары';

  @override
  String get recommendationSystemTmdb => 'TMDb ұқсастығы';

  @override
  String get recommendationSystemHybrid => 'Гибридті';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Жас шектеуі бойынша шек қойылсын ба?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Moonfin ұсынады тізіміндегі ұсыныстарды таңдалған медиафайлдың жас шектеуі бойынша шектеу';

  @override
  String get interfaceStyle => 'Интерфейс стилі';

  @override
  String get interfaceStyleSubtitle =>
      '«Автоматты» құрылғыңызға сәйкес келеді. Белгілі бір көріністі мәжбүрлеп орнату үшін Apple немесе Material таңдаңыз.';

  @override
  String get appIcon => 'Қолданба белгішесі';

  @override
  String get appIconClassic => 'Классикалық';

  @override
  String get appIconDeepSea => 'Терең теңіз';

  @override
  String get appIconPearl => 'Інжу';

  @override
  String get appIconAurora => 'Шұғыла';

  @override
  String get appIconDusk => 'Ымырт';

  @override
  String get appIconEmber => 'Шоқ';

  @override
  String get appIconLagoon => 'Лагуна';

  @override
  String get appIconGilded => 'Алтын жалатылған';

  @override
  String get appIconNeon => 'Неон';

  @override
  String get appIconGraphite => 'Графит';

  @override
  String get appIconBlossom => 'Гүлдену';

  @override
  String get appIconStarlight => 'Жұлдыз сәулесі';

  @override
  String get appIconAndroidCloses =>
      'Белгішесін өзгерту үшін Moonfin жабылады. Оны жаңа белгішеден қайта ашыңыз.';

  @override
  String get interfaceStyleAutomatic => 'Автоматты';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Интерфейс макеті';

  @override
  String get interfaceLayoutSubtitle =>
      'Құрылғы түрі қате анықталса, макетті қолмен таңдаңыз. Өзгерістер күшіне енуі үшін Moonfin қолданбасын қайта іске қосыңыз.';

  @override
  String get interfaceLayoutAutomatic => 'Автоматты';

  @override
  String get interfaceLayoutTv => 'теледидар';

  @override
  String get interfaceLayoutDesktop => 'Жұмыс үстелі';

  @override
  String get interfaceLayoutPhone => 'Телефон';

  @override
  String get glassQuality => 'Шыны сапасы';

  @override
  String get oledMode => 'OLED режимі';

  @override
  String get oledModeSubtitle =>
      'Қара түсті тереңдетіп, суреттерді қанықтырады. OLED экрандарына өте қолайлы.';

  @override
  String get oledModeSubtle => 'Жеңіл';

  @override
  String get oledModeVivid => 'Қанық';

  @override
  String get glassQualitySubtitle =>
      '«Авто» осы құрылғыға ең қолайлы шыны әсерін таңдайды. «Толық» нақты бұлдырлатуды қосады, «Азайтылған» GPU қуатын үнемдейтін жеңіл шыныны пайдаланады.';

  @override
  String get glassQualityAuto => 'Авто';

  @override
  String get glassQualityFull => 'Толық';

  @override
  String get glassQualityReduced => 'Азайтылған';

  @override
  String get performanceMode => 'Өнімділік';

  @override
  String get performanceModeSubtitle =>
      'Авто режимі құрылғыны бағалап, жады аз құрылғыларда ресурстарды үнемдейді: жадта азырақ сурет сақтайды және трейлерлерді статикалық сурет ретінде көрсетеді. Толық әсері келесі іске қосқанда көрінеді.';

  @override
  String get performanceModeAuto => 'Авто';

  @override
  String get performanceModeStandard => 'Стандартты';

  @override
  String get performanceModeReduced => 'Азайтылған';

  @override
  String get rendererMode => 'Рендерер';

  @override
  String get rendererModeSubtitle =>
      'Авто режимі графикасы Impeller рендерерін бірқалыпты өңдейтін құрылғыларда соны, ал қалғандарында Skia рендерерін қолданады. Анимация немесе бейне дұрыс көрсетілмесе, Skia рендерерін таңдаңыз. Өзгеріс келесі іске қосқанда күшіне енеді.';

  @override
  String get rendererModeAuto => 'Авто';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Бұл құрылғыда өнімділік «Төмендетілген» күйіне қойылғандықтан өшірулі';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Қолданбаны қайта іске қоспай, Moonfin және Neon Pulse арасында ауысыңыз';

  @override
  String get customThemeTitle => 'Жеке тақырып';

  @override
  String get customThemeSubtitle =>
      'Жеке тақырыптар Moonfin бойынша визуалды элементтерді өзгертеді. Өз стиліңізге сай нұсқаны таңдаңыз.';

  @override
  String get keyboardStyle => 'Пернетақта стилі';

  @override
  String get keyboardStyleDescription =>
      '«Жүйелік» теледидарыңыздың өз пернетақтасын пайдаланады. «Классикалық» — бастапқы Moonfin пернетақтасы. «Шыны» — пернелері үлкенірек күңгірт мөлдір панель. «Бекітілген» экранның төменгі бөлігін алып, тергеніңізді пернелердің үстінен көрсетеді.';

  @override
  String get keyboardStyleNative => 'Жүйелік';

  @override
  String get keyboardStyleClassic => 'Классикалық';

  @override
  String get keyboardStyleGlass => 'Шыны';

  @override
  String get keyboardStyleDocked => 'Бекітілген';

  @override
  String get keyboardSpace => 'бос орын';

  @override
  String get keyboardHoldForAccents => 'қосымша әріптер үшін басып тұрыңыз';

  @override
  String get keyboardClose => 'жабу';

  @override
  String get controller => 'Контроллер';

  @override
  String get gamepadNavigation => 'Геймпадпен шарлау';

  @override
  String get gamepadNavigationDescription =>
      'Қосылған ойын контроллерімен фокусты жылжытып, элементтерді таңдауға мүмкіндік береді';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle => 'Ағымдағы Moonfin келбеті бәріңізге ұнады';

  @override
  String get themeNeonPulse => 'Неон импульсі';

  @override
  String get themeNeonPulseSubtitle =>
      'Күлгін түсті жарқыл, көгілдір мәтін және күшті хром контрастымен Synthwave стилі';

  @override
  String get themeGlass => 'Шыны';

  @override
  String get themeGlassSubtitle =>
      'Сұйық шыны стилі: жылжымалы градиент фоны, күңгірт беттер және Apple көк екпіні';

  @override
  String get theme8BitHero => '8-биттік батыр';

  @override
  String get theme8BitHeroSubtitle =>
      'Ретро пиксель-арт стилі: ірі палитра, блокты жиектер, қатты көлеңкелер және пиксельдік қаріп';

  @override
  String get embyConnectSignInSubtitle =>
      'Emby Connect есептік жазбасымен кіріңіз';

  @override
  String get emailOrUsername => 'Электрондық пошта немесе пайдаланушы аты';

  @override
  String get selectAServer => 'Серверді таңдаңыз';

  @override
  String get tryAgain => 'Қайтадан байқап көріңіз';

  @override
  String get noLinkedServers =>
      'Осы Emby Connect тіркелгісімен байланыстырылған серверлер жоқ';

  @override
  String get invalidEmbyConnectCredentials =>
      'Жарамсыз Emby Connect тіркелгі деректері';

  @override
  String get invalidEmbyConnectLogin =>
      'Жарамсыз Emby Connect пайдаланушы аты немесе құпия сөз';

  @override
  String get embyConnectExchangeNotSupported =>
      'Сервер Emby Connect алмасуын қолдамайды';

  @override
  String get embyConnectNetworkError =>
      'Emby Connect немесе таңдалған сервермен байланысу кезінде желі қатесі';

  @override
  String get signInWithPlex => 'Plex арқылы кіру';

  @override
  String get plexLinkInstructions =>
      'Кез келген құрылғыда plex.tv/link сайтына кіріп, осы кодты енгізіңіз';

  @override
  String get plexOpenLink => 'plex.tv/link бетін ашу';

  @override
  String get plexWaitingForApproval => 'Кодты растауыңызды күтуде...';

  @override
  String get plexSignInWithPassword => 'Құпиясөзбен кіру';

  @override
  String get plexVerificationCode => 'Растау коды';

  @override
  String get plexNoServers => 'Бұл аккаунтта Plex серверлері табылмады';

  @override
  String get loadingLinkedServers => 'Байланыстырылған серверлер жүктелуде...';

  @override
  String get connectingToServerEllipsis => 'Серверге қосылуда...';

  @override
  String get noReachableAddress => 'Қолжетімді мекенжай көрсетілмеген';

  @override
  String get invalidServerExchangeResponse =>
      'Сервер алмасудың соңғы нүктесінен жарамсыз жауап';

  @override
  String unableToConnectTo(String target) {
    return '$target серверіне қосылу мүмкін болмады';
  }

  @override
  String get exitApp => 'Moonfin шығу керек пе?';

  @override
  String get exitAppConfirmation => 'Шығыңыз келетініне сенімдісіз бе?';

  @override
  String get exit => 'Шығу';

  @override
  String get gameMenu => 'Мәзір';

  @override
  String get gamePaused => 'Кідіртілді';

  @override
  String get gameSaveState => 'Күйді сақтау';

  @override
  String get games => 'Ойындар';

  @override
  String get gameLoadState => 'Күйді жүктеу';

  @override
  String get gameFastForward => 'Жылдам алға';

  @override
  String get gameOrientation => 'Ойын бағдары';

  @override
  String get gameOrientationSubtitle => 'Ойын ойнаған кездегі экран бағдары';

  @override
  String get landscape => 'Көлденең';

  @override
  String get portrait => 'Тік';

  @override
  String get gameEmulatorSettings => 'Эмулятор параметрлері';

  @override
  String get gameNoCoreOptions => 'Бұл ядроның реттелетін параметрлері жоқ.';

  @override
  String get gameHoldToOpenMenu => 'Мәзірді ашу үшін басып тұрыңыз';

  @override
  String get gameKeepPlaying => 'Ойынды жалғастыру';

  @override
  String get gameSaveAndExit => 'Сақтау және шығу';

  @override
  String get gameExitGame => 'Ойыннан шығу';

  @override
  String get gameSavingBeforeExit => 'Сақталуда…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Күйді сақтау мүмкін болмады. Ойын жалғасуда.';

  @override
  String get gamePlaybackUnsupported =>
      'Ойындар бұл құрылғыда әзірге қолдау таппайды.';

  @override
  String get noHomeRowsLoaded => 'Ешбір негізгі жолдарды жүктеу мүмкін болмады';

  @override
  String get noHomeRowsHint =>
      'Белсенді үй бөлімдерін жаңартып немесе азайтып көріңіз.';

  @override
  String get retryHomeRows => 'Басты жолдарды қайталап көріңіз';

  @override
  String get guide => 'Гид';

  @override
  String get recordings => 'Жазбалар';

  @override
  String get schedule => 'Кесте';

  @override
  String get series => 'Сериалдар';

  @override
  String get noItemsFound => 'Ешбір элемент табылмады';

  @override
  String get home => 'Басты бет';

  @override
  String get browseAll => 'Барлығын шолу';

  @override
  String get genres => 'Жанрлар';

  @override
  String get collectionPlaceholder =>
      'Жинақ элементтері осы жерде пайда болады';

  @override
  String get browseByLetter => 'Хат бойынша шолу';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Мұнда алфавиттік шолу пайда болады';

  @override
  String get suggestions => 'Ұсыныстар';

  @override
  String get suggestionsPlaceholder =>
      'Ұсынылған элементтер осы жерде пайда болады';

  @override
  String get failedToLoadLibraries => 'Кітапханалар жүктелмеді';

  @override
  String get noLibrariesFound => 'Ешқандай кітапхана табылмады';

  @override
  String get library => 'Медиатека';

  @override
  String get displaySettings => 'Дисплей параметрлері';

  @override
  String get allGenres => 'Барлық жанрлар';

  @override
  String get noGenresFound => 'Жанрлар табылмады';

  @override
  String failedToLoadFolderError(String error) {
    return 'Қалтаны жүктеу мүмкін болмады: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Бұл қалта бос';

  @override
  String itemCountLabel(int count) {
    return '$count элемент';
  }

  @override
  String get failedToLoadFavorites => 'Таңдаулылар жүктелмеді';

  @override
  String get retry => 'Қайталап көріңіз';

  @override
  String get noFavoritesYet => 'Таңдаулылар әлі жоқ';

  @override
  String get favorites => 'Таңдаулылар';

  @override
  String totalCountItems(int count) {
    return '$count Элемент';
  }

  @override
  String get continuing => 'Жалғастыруда';

  @override
  String get ended => 'Аяқталды';

  @override
  String get seriesStatusUnreleased => 'Шықпаған';

  @override
  String get sortAndFilter => 'Сұрыптау және сүзу';

  @override
  String get type => 'Түр';

  @override
  String get sortBy => 'Бойынша сұрыптау';

  @override
  String get display => 'Дисплей';

  @override
  String get imageType => 'Кескін түрі';

  @override
  String get posterSize => 'Постер өлшемі';

  @override
  String get small => 'Кішкентай';

  @override
  String get medium => 'Орташа';

  @override
  String get large => 'Үлкен';

  @override
  String get extraLarge => 'Өте үлкен';

  @override
  String get uiScaleGrandparents => 'Ата-әже';

  @override
  String get uiScaleGreatGrandparents => 'Арғы ата-әжелер';

  @override
  String get scrollDirection => 'Айналдыру бағыты';

  @override
  String get scrollDirectionVertical => 'Тік';

  @override
  String get scrollDirectionHorizontal => 'Көлденең';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Жанрлар';
  }

  @override
  String get views => 'Көрулер';

  @override
  String get albums => 'Альбомдар';

  @override
  String get albumArtists => 'Альбом әртістері';

  @override
  String get artists => 'Орындаушылар';

  @override
  String get bookmarks => 'Бетбелгілер';

  @override
  String get noSavedBookmarks =>
      'Бұл тақырып үшін әлі сақталған бетбелгілер жоқ.';

  @override
  String get openBook => 'Ашық кітап';

  @override
  String get chapter => 'тарау';

  @override
  String get page => 'Бет';

  @override
  String get bookmark => 'Бетбелгі';

  @override
  String get justNow => 'Жаңа ғана';

  @override
  String minutesAgo(int count) {
    return '$count мин бұрын';
  }

  @override
  String hoursAgo(int count) {
    return '$count сағ бұрын';
  }

  @override
  String daysAgo(int count) {
    return '$count күн бұрын';
  }

  @override
  String get discoverySubjects => 'Ашу тақырыптары';

  @override
  String get apply => 'Қолдану';

  @override
  String get openLink => 'Сілтемені ашу';

  @override
  String get scanWithYourPhone => 'Телефонмен сканерлеңіз';

  @override
  String get audiobookGenres => 'Аудиокітап жанрлары';

  @override
  String get scrollLeft => 'Солға айналдырыңыз';

  @override
  String get scrollRight => 'Оңға айналдырыңыз';

  @override
  String get scrollToTop => 'Жоғарыға айналдыру';

  @override
  String get couldNotLoadGenre => 'Дәл қазір бұл жанрды жүктеу мүмкін емес.';

  @override
  String get continueReading => 'Оқуды жалғастыру';

  @override
  String get savedHighlights => 'Сақталған ерекшеліктер';

  @override
  String get continueListening => 'Тыңдауды жалғастыру';

  @override
  String get listen => 'Тыңда';

  @override
  String get resume => 'Жалғастыру';

  @override
  String get failedToLoadLibrary => 'Кітапхана жүктелмеді';

  @override
  String get popularNow => 'Қазір танымал';

  @override
  String get savedForLater => 'Кейінірек үшін сақталды';

  @override
  String get topListens => 'Үздік тыңдаушылар';

  @override
  String get unreadDiscoveries => 'Оқылмаған жаңалықтар';

  @override
  String get pickUpAgain => 'Қайтадан алыңыз';

  @override
  String get bookHighlightsDescription =>
      'Маңызды жерлері, таңдаулылары немесе оқылу барысы бар кітаптарыңыз.';

  @override
  String get handPickedFromLibrary => 'Кітапханаңыздан таңдалған.';

  @override
  String get handPickedFromListeningQueue =>
      'Тыңдау кезегінен қолмен таңдалды.';

  @override
  String get booksWithHighlights =>
      'Маңызды жерлері, таңдаулылары немесе оқылу барысы бар кітаптар.';

  @override
  String get jumpBackNarration => 'Орныңызды іздемей, әңгімеге қайта оралыңыз.';

  @override
  String get unreadBooksReady =>
      'Оқылмаған кітаптар келесі тыныш сағатқа дайын.';

  @override
  String get quickAccessFavorites =>
      'Қайта оралатын кітаптарға жылдам қол жеткізу.';

  @override
  String get searchAudiobooks => 'Аудиокітаптарды іздеу';

  @override
  String get searchYourLibrary => 'Кітапханаңызды іздеңіз';

  @override
  String get pickUpStory => 'Әңгімені тоқтаған жерден жалғастырыңыз';

  @override
  String get savedPlacesChapters =>
      'Сақталған орындарыңыз бен аяқталмаған тарауларыңыз';

  @override
  String authorsCount(int count) {
    return '$count автор';
  }

  @override
  String genresCount(int count) {
    return '$count жанр';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% аяқталды';
  }

  @override
  String get readyWhenYouAre => 'Бар кезде дайын';

  @override
  String get details => 'Мәліметтер';

  @override
  String get listeningRoom => 'Тыңдау бөлмесі';

  @override
  String get bookmarksAndProgress => 'Бетбелгілер және орындалу барысы';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'Оқуға бағытталған шолу үшін $count атау реттелген.';
  }

  @override
  String get titles => 'Атаулар';

  @override
  String get allTitles => 'Барлық тақырыптар';

  @override
  String get authors => 'Авторлар';

  @override
  String get browseByAuthor => 'Авторы бойынша шолу';

  @override
  String get browseByGenre => 'Жанр бойынша шолу';

  @override
  String get discover => 'Ашу';

  @override
  String get noBookmarkedItems => 'Әлі бетбелгі қойылған элементтер жоқ';

  @override
  String get nothingMatchesSection =>
      'Бұл бөлімге әлі ештеңе сәйкес келмейді. Басқа қойындыны қолданып көріңіз немесе кітапхана синхрондауы аяқталғаннан кейін қайта оралыңыз.';

  @override
  String get audiobooks => 'Аудиокітаптар';

  @override
  String noLabelFound(String label) {
    return '$label табылмады';
  }

  @override
  String get folder => 'Қалта';

  @override
  String get filters => 'Сүзгілер';

  @override
  String get readingStatus => 'Оқу күйі';

  @override
  String get playedStatus => 'Ойналған күй';

  @override
  String get readStatus => 'Оқы';

  @override
  String get watched => 'Қаралған';

  @override
  String get unread => 'Оқылмаған';

  @override
  String get unwatched => 'Қаралмаған';

  @override
  String get seriesStatus => 'Серия күйі';

  @override
  String get allLibraries => 'Барлық кітапханалар';

  @override
  String get books => 'Кітаптар';

  @override
  String get latestBooks => 'Соңғы кітаптар';

  @override
  String get latestAudiobooks => 'Соңғы аудиокітаптар';

  @override
  String get latestComics => 'Жаңа комикстер';

  @override
  String get comics => 'Комикстер';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кітап',
      one: '$count кітап',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Кітап';

  @override
  String get bookFormatAudiobook => 'Аудиокітап';

  @override
  String get bookFormatComic => 'Комикс';

  @override
  String get noBooksFound => 'Бұл авторға арналған кітаптар табылмады.';

  @override
  String get noBooksFoundDescription =>
      'Бұл кітапханада әлі кітаптар, аудиокітаптар немесе комикстер жоқ.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% оқылды';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time қалды';
  }

  @override
  String get bookHeroRead => 'Оқу';

  @override
  String get bookHeroListen => 'Тыңдау';

  @override
  String get author => 'Автор';

  @override
  String get unknownAuthor => 'Белгісіз автор';

  @override
  String get uncategorized => 'Санатсыз';

  @override
  String get overview => 'Шолу';

  @override
  String get noLibrivoxDescription =>
      'Бұл тақырып үшін LibriVox әлі сипаттама бермеген.';

  @override
  String get readers => 'Оқырмандар';

  @override
  String get openLinks => 'Сілтемелерді ашу';

  @override
  String get librivoxPage => 'LibriVox беті';

  @override
  String get internetArchive => 'Интернет мұрағаты';

  @override
  String get rssFeed => 'RSS арнасы';

  @override
  String get downloadZip => 'Zip жүктеп алыңыз';

  @override
  String sectionCountLabel(int count) {
    return '$count бөлім';
  }

  @override
  String firstPublished(int year) {
    return 'Алғаш $year жылы жарық көрген';
  }

  @override
  String get noOpenLibraryOverview =>
      'Бұл тақырып үшін Open Library шолу әлі жоқ.';

  @override
  String get subjects => 'Тақырыптар';

  @override
  String get all => 'Барлығы';

  @override
  String booksCount(int count) {
    return '$count кітап';
  }

  @override
  String get couldNotLoadSubject =>
      'Бұл тақырыпты дәл қазір жүктеу мүмкін емес.';

  @override
  String get audiobookDetails => 'Аудиокітап туралы мәліметтер';

  @override
  String authorsCountTitle(int count) {
    return '$count Автор';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аудиокітап',
      one: '$count аудиокітап',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Трек тізімі';

  @override
  String get itemListPlaceholder => 'Элемент тізімі осы жерде пайда болады';

  @override
  String get failedToLoad => 'Жүктелмеді';

  @override
  String get delete => 'Жою';

  @override
  String get save => 'Сақтау';

  @override
  String get moreLikeThis => 'Осыған ұқсас';

  @override
  String get castAndCrew => 'Рөлдер және түсірілім тобы';

  @override
  String get collection => 'Жинақ';

  @override
  String get episodes => 'Эпизодтар';

  @override
  String get nextUp => 'Келесі';

  @override
  String get seasons => 'Маусымдар';

  @override
  String get chapters => 'тараулар';

  @override
  String get features => 'Ерекше өзгешеліктері';

  @override
  String get movies => 'Фильмдер';

  @override
  String get musicVideos => 'Музыкалық бейнелер';

  @override
  String get other => 'Басқа';

  @override
  String get discography => 'Дискография';

  @override
  String get similarArtists => 'Ұқсас суретшілер';

  @override
  String get tableOfContents => 'Мазмұны';

  @override
  String get tracklist => 'Трек тізімі';

  @override
  String discNumber(int number) {
    return '$number-диск';
  }

  @override
  String get biography => 'Өмірбаяны';

  @override
  String get authorDetails => 'Автор туралы мәліметтер';

  @override
  String get noOverviewAvailable => 'Бұл тақырыпқа шолу әлі жоқ.';

  @override
  String get noBiographyAvailable => 'Бұл автордың өмірбаяны жоқ.';

  @override
  String get unableToLoadAuthorDetails =>
      'Дәл қазір автор туралы мәліметтерді жүктеу мүмкін емес.';

  @override
  String published(int year) {
    return '$year жылы жарық көрген';
  }

  @override
  String get publicationDateUnknown => 'Жарияланатын күні белгісіз';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Маусым',
      one: '$count Маусым',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$time аяқталады';
  }

  @override
  String get items => 'Элементтер';

  @override
  String get extras => 'Қосымшалар';

  @override
  String get additionalParts => 'Қосымша бөліктер';

  @override
  String get behindTheScenes => 'Сахна артында';

  @override
  String get deletedScenes => 'Жойылған көріністер';

  @override
  String get featurettes => 'Қысқа сюжеттер';

  @override
  String get interviews => 'Сұхбаттар';

  @override
  String get scenes => 'Көріністер';

  @override
  String get shorts => 'Қысқаметражды фильмдер';

  @override
  String get trailers => 'Трейлерлер';

  @override
  String timeRemaining(String time) {
    return '$time қалды';
  }

  @override
  String endsIn(String time) {
    return '$time кейін аяқталады';
  }

  @override
  String get view => 'Көру';

  @override
  String get resumeReading => 'Оқуды жалғастыру';

  @override
  String get read => 'Оқы';

  @override
  String resumeFrom(String position) {
    return '$position орнынан жалғастыру';
  }

  @override
  String get play => 'Ойнату';

  @override
  String get startOver => 'Қайтадан бастау';

  @override
  String get restart => 'Қайтадан қосу';

  @override
  String get readOffline => 'Офлайн оқу';

  @override
  String get playOffline => 'Офлайн ойнаңыз';

  @override
  String get audio => 'Аудио';

  @override
  String get subtitles => 'Субтитрлер';

  @override
  String get version => 'Нұсқа';

  @override
  String get cast => 'Трансляциялау';

  @override
  String get castMembers => 'Трансляциялау';

  @override
  String get trailer => 'Трейлер';

  @override
  String get finished => 'Аяқталды';

  @override
  String get favorited => 'Таңдаулы';

  @override
  String get favorite => 'Таңдаулы';

  @override
  String get playlist => 'Ойнату тізімі';

  @override
  String get downloaded => 'Жүктеп алынды';

  @override
  String get finalizingDownload => 'Аяқталуда…';

  @override
  String get queuedDownload => 'Кезекте';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кезекте тағы $count',
      one: 'Кезекте тағы $count',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Барлығын жүктеп алыңыз';

  @override
  String get download => 'Жүктеп алу';

  @override
  String get deleteDownloaded => 'Жүктеп алынғанды ​​жою';

  @override
  String get goToSeries => 'Серияға өтіңіз';

  @override
  String get goToAlbum => 'Альбомға өтіңіз';

  @override
  String get goToArtist => 'Суретшіге өтіңіз';

  @override
  String get goToAlbumOrArtist => 'Альбомға немесе орындаушыға өту';

  @override
  String get editMetadata => 'Метадеректерді өңдеу';

  @override
  String get less => 'Аздау';

  @override
  String get more => 'Көбірек';

  @override
  String get deleteItem => 'Элементті жою';

  @override
  String get deletePlaylist => 'Ойнату тізімін жою';

  @override
  String get deletePlaylistMessage =>
      'Бұл ойнату тізімін серверден жою керек пе?';

  @override
  String get deleteItemMessage => 'Бұл элементті серверден жою керек пе?';

  @override
  String get failedToDeletePlaylist => 'Ойнату тізімін жою мүмкін болмады';

  @override
  String get failedToDeleteItem => 'Элементті жою мүмкін болмады';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Жою әрекеті келесі қатемен сәтсіз аяқталды: $error';
  }

  @override
  String get renamePlaylist => 'Ойнату тізімінің атын өзгерту';

  @override
  String get playlistName => 'Ойнату тізімінің аты';

  @override
  String get deleteDownloadedAlbum => 'Жүктеп алынған альбомды жою';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '«$title» үшін жүктелген тректер жойылсын ба?';
  }

  @override
  String get downloadedTracksDeleted => 'Жүктеп алынған тректер жойылды';

  @override
  String get downloadedTracksDeleteFailed =>
      'Кейбір жүктеп алынған тректерді жою мүмкін болмады';

  @override
  String get noTracksLoaded => 'Жүктелген тректер жоқ';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel жүктелмеген';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title жүктелуде ($count элемент)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return '«$name» серверден жойылсын ба? Бұл әрекетті қайтару мүмкін емес.';
  }

  @override
  String get itemDeleted => 'Элемент жойылды';

  @override
  String get noPlayableTrailerFound => 'Ойналатын трейлер табылмады.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Қолдау көрсетілмейтін кітап пішімі: .$extension';
  }

  @override
  String get audioTrack => 'Аудио трек';

  @override
  String get noOtherAudioTracks => 'Басқа аудиожолдар жоқ';

  @override
  String get subtitleTrack => 'Субтитр жолы';

  @override
  String get none => 'Жоқ';

  @override
  String get downloadSubtitlesLabel => 'Субтитрлерді жүктеп алу...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles плагинін пайдаланып іздеңіз';

  @override
  String get downloadSubtitles => 'Субтитрлерді жүктеп алыңыз';

  @override
  String get searchingSubtitles => 'Субтитрлер ізделуде…';

  @override
  String get fetchingSubtitles => 'Субтитрлер жүктелуде';

  @override
  String get downloadingSubtitle => 'Субтитр жүктелуде…';

  @override
  String get selectedSubtitleInvalid => 'Таңдалған субтитр жарамсыз.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Субтитр жүктелді және таңдалды: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Субтитр жүктеп алынды. Jellyfin элементті жаңартқанда пайда болуына біраз уақыт кетуі мүмкін.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language тілі үшін қашықтағы субтитрлер табылмады.';
  }

  @override
  String get selectVersion => 'Нұсқа таңдаңыз';

  @override
  String versionNumber(int number) {
    return '$number-нұсқа';
  }

  @override
  String get downloadAllQuality => 'Барлығын жүктеп алу — сапалы';

  @override
  String get downloadQuality => 'Жүктеп алу сапасы';

  @override
  String get downloadQualityHigh => 'Жоғары';

  @override
  String get downloadQualityMedium => 'Орташа';

  @override
  String get downloadQualityLow => 'Төмен';

  @override
  String get downloadQualityMobile => 'Ұялы';

  @override
  String get originalFileNoReencoding => 'Түпнұсқа файл, қайта кодтау жоқ';

  @override
  String get originalFilesNoReencoding => 'Түпнұсқа файлдар, қайта кодтау жоқ';

  @override
  String get noEpisodesLoaded => 'Жүктелген эпизодтар жоқ';

  @override
  String get downloadScopeTitle => 'Нені жүктеп алу керек';

  @override
  String get downloadAllEpisodes => 'Барлық бөлімдер';

  @override
  String get downloadUnwatchedEpisodes => 'Барлық қаралмаған бөлімдер';

  @override
  String get downloadAllMovies => 'Барлық фильмдер';

  @override
  String get downloadUnwatchedMovies => 'Барлық қаралмаған фильмдер';

  @override
  String get downloadAllItems => 'Барлық элементтер';

  @override
  String get downloadUnwatchedItems => 'Барлық қаралмаған элементтер';

  @override
  String get downloadScopeLoading => 'Элементтер жүктелуде...';

  @override
  String get downloadScopeLoadFailed =>
      'Жүктеп алынатын элементтерді алу мүмкін болмады';

  @override
  String downloadEstimateTotal(String size) {
    return 'Барлығы ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$total ішінен $received';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/с';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'Барлығы $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count белгісіз';
  }

  @override
  String downloadingItem(String name, String quality) {
    return '$name жүктелуде ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Жүктелген файлдарды жою';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel үшін жергілікті файлдар жойылсын ба?\n\nБұл жад орнын босатады. Кейінірек қайта жүктей аласыз.';
  }

  @override
  String get downloadedFilesDeleted => 'Жүктеп алынған файлдар жойылды';

  @override
  String get failedToDeleteFiles => 'Файлдарды жою мүмкін болмады';

  @override
  String get deleteFiles => 'Файлдарды жою';

  @override
  String get director => 'ДИРЕКТОР';

  @override
  String get starring => 'БАСТЫ РӨЛДЕРДЕ';

  @override
  String get directors => 'РЕЖИССЁРЛЕР';

  @override
  String get writer => 'СЦЕНАРИСТ';

  @override
  String get writers => 'СЦЕНАРИСТЕР';

  @override
  String get episodeDirector => 'Бөлім режиссері';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (бөлім режиссері)';
  }

  @override
  String get episodeWriter => 'Бөлім сценаристі';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (бөлім сценаристі)';
  }

  @override
  String get guestStar => 'Шақырылған жұлдыз';

  @override
  String guestStarWithRole(String role) {
    return '$role (шақырылған жұлдыз)';
  }

  @override
  String get studio => 'СТУДИЯ';

  @override
  String studioMoreCount(int count) {
    return '+$count тағы';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Эпизод';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return '$number-эпизод';
  }

  @override
  String chapterNumber(int number) {
    return '$number-тарау';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трек',
      one: '$count трек',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тарау',
      one: '$count тарау',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Туған күні: $date';
  }

  @override
  String died(String date) {
    return 'Қайтыс болған күні: $date';
  }

  @override
  String age(int age) {
    return 'Жасы: $age';
  }

  @override
  String get showLess => 'Аз көрсету';

  @override
  String get readMore => 'Толығырақ оқу';

  @override
  String get shuffle => 'Араластыру';

  @override
  String get shuffleAll => 'Барлығын араластыру';

  @override
  String get shuffleAllMusic => 'Барлық музыканы араластыру';

  @override
  String get carSignInPrompt => 'Телефоныңызда Moonfin-ге кіріңіз';

  @override
  String get carServerUnreachable => 'Серверге қосылу мүмкін емес';

  @override
  String get carListenNow => 'Қазір тыңдау';

  @override
  String get carRecentlyPlayed => 'Жақында ойнатылғандар';

  @override
  String get carInstantMix => 'Жылдам микс';

  @override
  String downloadsCount(int count) {
    return '$count жүктеу';
  }

  @override
  String get perfectMatch => 'Керемет сәйкестік';

  @override
  String get aiTranslated => 'ЖИ аударған';

  @override
  String get machineTranslated => 'Машиналық аударма';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'Моно';

  @override
  String get stereo => 'Стерео';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Қашықтағы субтитрді $action үшін бұл пайдаланушыға Jellyfin субтитрлерін басқару рұқсаты қажет.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Қашықтағы субтитрді $action үшін бұл элемент серверде табылмады.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Қашықтағы субтитрді $action орындалмады: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Қашықтағы субтитрді $action орындалмады (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Қашықтағы субтитрлерді $action мүмкін болмады.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '«$name» үшін жүктелген барлық эпизодтар';
  }

  @override
  String get deleteSeasonFiles =>
      'осы маусымдағы барлық жүктеп алынған эпизодтар';

  @override
  String get stillWatching => 'Әлі қарайсыз ба?';

  @override
  String get unableToLoadTrailerStream => 'Трейлер ағынын жүктеу мүмкін емес.';

  @override
  String get trailerTimedOut =>
      'Жүктеу кезінде трейлердің күту уақыты аяқталды.';

  @override
  String get playbackFailedForTrailer => 'Бұл трейлер ойнатылмады.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Офлайн ойнату кезінде трансляциялау мүмкін емес.';

  @override
  String castActionFailed(String label, String error) {
    return '$label әрекеті орындалмады: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Cast дыбыс деңгейін орнату мүмкін болмады: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label басқару элементтері';
  }

  @override
  String get deviceVolume => 'Құрылғының дыбыс деңгейі';

  @override
  String get unavailable => 'Қолжетімсіз';

  @override
  String get pause => 'Кідірту';

  @override
  String get syncPosition => 'Синхрондау орны';

  @override
  String stopCast(String label) {
    return '$label тоқтату';
  }

  @override
  String get playerQueue => 'Ойнату кезегі';

  @override
  String get playerPreviousQueueItem => 'Кезектегі алдыңғы элемент';

  @override
  String get playerNextQueueItem => 'Кезектегі келесі элемент';

  @override
  String get queueIsEmpty => 'Кезек бос';

  @override
  String trackNumber(int number) {
    return '$number-трек';
  }

  @override
  String get remotePlayback => 'Қашықтан ойнату';

  @override
  String get castingToGoogleCast => 'Google Cast қызметіне трансляциялау';

  @override
  String get castingViaAirPlay => 'AirPlay арқылы трансляциялау';

  @override
  String get castingViaDlna => 'DLNA арқылы трансляция';

  @override
  String secondsCount(int seconds) {
    return '$seconds секунд';
  }

  @override
  String get longPressToUnlock => 'Құлыпты ашу үшін ұзақ басыңыз';

  @override
  String get off => 'Өшірулі';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Авто';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps кбит/с';
  }

  @override
  String get audioDelay => 'Дыбыс кідірісі';

  @override
  String delayMinusMs(int value) {
    return '-$value мс';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value мс';
  }

  @override
  String get subtitleDelay => 'Субтитрді кешіктіру';

  @override
  String get reset => 'Қалпына келтіру';

  @override
  String get unknown => 'Белгісіз';

  @override
  String get unknownSize => 'Өлшемі белгісіз';

  @override
  String get unknownCodec => 'Белгісіз кодек';

  @override
  String get playbackInformation => 'Ойнату туралы ақпарат';

  @override
  String get showMpvStats => 'mpv статистикасын көрсету (Shift+I)';

  @override
  String get hideMpvStats => 'mpv статистикасын жасыру (Shift+I)';

  @override
  String get showPlaybackStats => 'Ойнату статистикасын көрсету';

  @override
  String get hidePlaybackStats => 'Ойнату статистикасын жасыру';

  @override
  String get playbackStatsNetworkActivity => 'Желі белсенділігі';

  @override
  String get playbackStatsBufferHealth => 'Буфер қоры';

  @override
  String get playbackStatsBufferMemory => 'Буфер жады';

  @override
  String get playbackStatsRebuffers => 'Қайта буферлеу';

  @override
  String get keyboardShortcutsTitle => 'Пернетақта тіркесімдері';

  @override
  String get keyboardShortcutsSubtitle =>
      'Қолданба, бейнеойнатқыш және оқу құралына арналған пернелер';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Ойнатқыштан шықпай-ақ осы тізімді көру үшін бейне ойнап тұрғанда ? немесе F1 пернесін басыңыз.';

  @override
  String get keyboardShortcutsSectionApp => 'Барлық жерде';

  @override
  String get keyboardShortcutsSectionAppScope => 'Кез келген экранда';

  @override
  String get keyboardShortcutsSectionPlayer => 'Бейнеойнатқыш';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Бейне ашық тұрғанда, ойнап немесе кідіртілген кезде';

  @override
  String get keyboardShortcutsSectionReader => 'Кітап пен комикс оқу құралы';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Кітап немесе комикс оқып отырғанда';

  @override
  String get keyNameArrowKeys => 'Көрсеткі пернелер';

  @override
  String get keyNameSpace => 'Бос орын';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Жою';

  @override
  String get keyNameDelete => 'Жою';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Басты бет';

  @override
  String get keyNameEnd => 'Аяқталуы';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Айналдыру дөңгелегі';

  @override
  String get shortcutMoveFocus => 'Элементтер арасында жылжу';

  @override
  String get shortcutActivate => 'Таңдалған элементті ашу';

  @override
  String get shortcutGoBack => 'Артқа қайту';

  @override
  String get shortcutToggleFullscreen => 'Толық экранды қосу немесе өшіру';

  @override
  String get shortcutQuit => 'Moonfin қолданбасынан шығу';

  @override
  String get shortcutPlayPause => 'Ойнату немесе кідірту';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Басқару элементтерін көрсету, ал көрініп тұрса — ойнату/кідірту';

  @override
  String get shortcutSeekBack =>
      'Артқа өткізу (қадамды үлкейту үшін басып тұрыңыз)';

  @override
  String get shortcutSeekForward =>
      'Алға өткізу (қадамды үлкейту үшін басып тұрыңыз)';

  @override
  String get shortcutVolumeUp => 'Дыбысты көбейту';

  @override
  String get shortcutVolumeDown => 'Дыбысты азайту';

  @override
  String get shortcutMute => 'Дыбысты өшіру немесе қосу';

  @override
  String get shortcutToggleSubtitles => 'Субтитрлерді қосу немесе өшіру';

  @override
  String get shortcutSlower => 'Баяулату';

  @override
  String get shortcutFaster => 'Жылдамдату';

  @override
  String get shortcutPlaybackInfo => 'Ойнату ақпаратын көрсету';

  @override
  String get shortcutMpvStats => 'mpv статистикасын қосу немесе өшіру';

  @override
  String get shortcutRecropBlackBars => 'Қара жолақтарды қайта қию';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Толық экраннан шығу, ал толық экранда болмаса — тоқтату';

  @override
  String get shortcutHideControls => 'Басқару элементтерін жасыру';

  @override
  String get shortcutStopPlayback => 'Ойнатуды тоқтату';

  @override
  String get shortcutNextItem => 'Келесі элемент';

  @override
  String get shortcutPreviousItem => 'Алдыңғы элемент';

  @override
  String get shortcutSkipSegment =>
      'Көрсетілгенде кіріспені немесе титрді өткізіп жіберу';

  @override
  String get shortcutShowShortcuts => 'Осы тізімді көрсету';

  @override
  String get shortcutNextPage => 'Келесі бет';

  @override
  String get shortcutPreviousPage => 'Алдыңғы бет';

  @override
  String get shortcutScrollPage => 'Бетті айналдыру (электрондық кітаптар)';

  @override
  String get shortcutFirstPage => 'Бірінші бет немесе тараудың басы';

  @override
  String get shortcutLastPage => 'Соңғы бет немесе тараудың соңы';

  @override
  String get shortcutZoom => 'Үлкейту немесе кішірейту (комикстер)';

  @override
  String get shortcutResetZoom => 'Масштабты қалпына келтіру (комикстер)';

  @override
  String get playback => 'Ойнату';

  @override
  String get playMethod => 'Ойын әдісі';

  @override
  String get directPlay => 'Тікелей ойнату';

  @override
  String get directStream => 'Тікелей ағын';

  @override
  String get transcoding => 'Транскодтау';

  @override
  String get transcodeReasons => 'Транскодтың себептері';

  @override
  String get player => 'Ойнатқыш';

  @override
  String get container => 'Контейнер';

  @override
  String get bitrate => 'Бит жылдамдығы';

  @override
  String get video => 'Бейне';

  @override
  String get resolution => 'Ажыратымдылық';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Бейне көрсету тәсілі';

  @override
  String get videoRendererDescription =>
      'Жүйелік терезе ең бірқалыпты қозғалысты қамтамасыз етеді және HDR сигналын дисплейге өзгеріссіз жібереді. Бейне дұрыс көрсетілмесе, басқа нұсқаны таңдап көріңіз.';

  @override
  String get videoRendererNativeWindow => 'Жүйелік терезе (ұсынылады)';

  @override
  String get videoRendererNativeHdrOnly => 'Тек HDR үшін жүйелік терезе';

  @override
  String get videoRendererInApp => 'Қолданба ішінде (ескі)';

  @override
  String get track => 'Трек';

  @override
  String get channels => 'Арналар';

  @override
  String get format => 'Формат';

  @override
  String get external => 'Сыртқы';

  @override
  String get embedded => 'Ендірілген';

  @override
  String castSessionError(String protocol) {
    return '$protocol сеансының қатесі';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Кітап мәліметтерін жүктеу мүмкін болмады: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Қолданбада EPUB көрсету бұл платформада әлі қолжетімді емес.';

  @override
  String get bookReadingUnavailableTitle =>
      'Apple TV құрылғысында кітап оқу мүмкін емес';

  @override
  String get bookReadingUnavailableMessage =>
      'Оқу үшін оны телефонда, планшетте немесе компьютерде Moonfin қолданбасында ашыңыз. Аудиокітаптар мұнда бұрынғыдай ойнатылады.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Бұл пішім (.$extension) қолданбада әзірге көрсетілмейді.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Бұл платформада ендірілген құжатты көрсету мүмкін емес.';

  @override
  String get couldNotOpenExternalViewer =>
      'Сыртқы қарау құралын ашу мүмкін болмады.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Кірістірілген оқу құралын ашу мүмкін болмады: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label орнында бетбелгі бұрыннан сақталған.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Бетбелгі қосылды: $label';
  }

  @override
  String get noBookmarksYet =>
      'Әлі бетбелгілер жоқ.\nОрныңызды сақтау үшін оқу кезінде бетбелгі белгішесін түртіңіз.';

  @override
  String get noTableOfContentsAvailable => 'Мазмұны жоқ';

  @override
  String pageLabel(int number) {
    return '$number-бет';
  }

  @override
  String get position => 'Позиция';

  @override
  String get bookReader => 'Кітап оқу құралы';

  @override
  String formatExtension(String extension) {
    return 'Пішім: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% оқылды';
  }

  @override
  String get updating => 'Жаңарту...';

  @override
  String get markUnread => 'Оқылмаған деп белгілеу';

  @override
  String get markAsRead => 'Оқылған деп белгілеңіз';

  @override
  String get reloadReader => 'Оқу құралын қайта жүктеңіз';

  @override
  String get noPagesFound => 'Ешбір бет табылмады.';

  @override
  String get failedToDecodePageImage => 'Бет кескінін декодтау мүмкін болмады.';

  @override
  String resetZoom(String zoom) {
    return 'Масштабты ысыру (${zoom}x)';
  }

  @override
  String get singlePage => 'Бір бет';

  @override
  String get twoPageSpread => 'Екі беттік тарату';

  @override
  String get addBookmark => 'Бетбелгі қосу';

  @override
  String get bookmarksEllipsis => 'Бетбелгілер...';

  @override
  String get markedAsRead => 'Оқылған деп белгіленген';

  @override
  String get markedAsUnread => 'Оқылмаған деп белгіленді';

  @override
  String failedToUpdateReadState(String error) {
    return 'Оқылу күйін жаңарту мүмкін болмады: $error';
  }

  @override
  String get themeSystem => 'Тақырыбы: Жүйе';

  @override
  String get themeLight => 'Тақырыбы: Жарық';

  @override
  String get themeDark => 'Тақырыбы: Қараңғы';

  @override
  String get themeSepia => 'Тақырыбы: Сепия';

  @override
  String get invertColorsFixedLayout =>
      'Түстерді инверттеу (бекітілген орналасу)';

  @override
  String get invertColorsPdf => 'Түстерді өзгерту (PDF)';

  @override
  String get preparingInAppReader => 'Қолданбадағы оқу құралы дайындалуда...';

  @override
  String get pdfDataNotAvailable => 'PDF деректері қолжетімді емес.';

  @override
  String get readerFallbackModeActive =>
      'Оқырманның қалпына келтіру режимі белсенді';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Бұл платформа $extension файлдары үшін кірістірілген құжат жүйесін іске қоса алмайды.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Қолдау көрсетілетін платформа мақсатына (Android, iOS, macOS) ауысқаннан кейін Reload Reader бағдарламасын пайдаланыңыз.';

  @override
  String get openExternally => 'Сырттай ашу';

  @override
  String get noEpubChaptersFound => 'EPUB тараулары табылмады.';

  @override
  String get readerNotReady => 'Оқырман дайын емес.';

  @override
  String get seriesRecordings => 'Сериялық жазбалар';

  @override
  String get now => 'Қазір';

  @override
  String get sports => 'Спорт';

  @override
  String get news => 'Жаңалықтар';

  @override
  String get kids => 'Балалар';

  @override
  String get premiere => 'Премьера';

  @override
  String get guideRepeatBadge => 'Қайталау';

  @override
  String get guideTimeline => 'Нұсқаулық хронологиясы';

  @override
  String failedToLoadGuide(String error) {
    return 'Бағдарламаны жүктеу мүмкін болмады: $error';
  }

  @override
  String get noChannelsFound => 'Ешбір арна табылмады';

  @override
  String get noProgramData => 'Бағдарлама деректері жоқ';

  @override
  String get liveBadge => 'ТІКЕЛЕЙ ЭФИР';

  @override
  String get liveTvJumpToLive => 'Тікелей эфирге өту';

  @override
  String guideNextProgram(String time, String title) {
    return 'Келесі: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes мин қалды';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours сағ қалды';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours сағ $minutes мин қалды';
  }

  @override
  String get movie => 'Фильм';

  @override
  String get removedFromFavoriteChannels => 'Таңдаулы арналардан жойылды';

  @override
  String get addedToFavoriteChannels => 'Таңдаулы арналарға қосылды';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Таңдаулы арнаны жаңарту мүмкін болмады';

  @override
  String get unfavoriteChannel => 'Таңдаулы емес арна';

  @override
  String get favoriteChannel => 'Сүйікті арна';

  @override
  String get record => 'Жазу';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Сериалдың келесі жазбасы: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Сериал жазбасы жоспарланған, бірақ телебағдарламада алдағы бөлімдер жоқ';

  @override
  String get seriesRecordingSkipsShowing =>
      'Сериалды жазу ережесі бұл көрсетілімді өткізіп жібереді';

  @override
  String get seriesRecordingEpisodesQuestion => 'Қай бөлімдер жазылсын?';

  @override
  String get seriesRecordingAllEpisodes => 'Барлық эпизодтар';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Қайталауларды қоса, барлық көрсетілімдер';

  @override
  String get seriesRecordingNotRecordedEpisodes => 'Әлі жазылмаған бөлімдер';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Кітапханаңызда бар бөлімдерді өткізіп жіберіп, әр бөлімді бір рет қана жазады';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Тек жаңа бөлімдер';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Тек алғашқы көрсетілімдер, қайталаусыз';

  @override
  String get seriesRecordingSettings => 'Сериал баптаулары';

  @override
  String get seriesRecordingUpdated => 'Сериал жазбасы жаңартылды';

  @override
  String get failedToUpdateSeriesRecording =>
      'Сериалды жазу ережесін жаңарту мүмкін болмады';

  @override
  String get recordCurrentEpisode => 'Бұл бөлімді жазу';

  @override
  String get recordCurrentProgram => 'Бұл бағдарламаны жазу';

  @override
  String get cancelCurrentRecording => 'Осы жазбадан бас тарту';

  @override
  String get cancelRecordingAction => 'Жазуды болдырмау';

  @override
  String get programSetToRecord => 'Бағдарлама жазуға қойылды';

  @override
  String get recordingCancelled => 'Жазу болдырылмады';

  @override
  String get unableToCreateRecording => 'Жазу жасау мүмкін болмады';

  @override
  String get recordSeries => 'Сериалды жазу';

  @override
  String get seriesSetToRecord => 'Сериал жазбасы жоспарланды';

  @override
  String get seriesRecordingCancelled => 'Сериал жазбасы тоқтатылды';

  @override
  String get unableToCreateSeriesRecording =>
      'Сериалды жазу ережесін жасау мүмкін болмады';

  @override
  String get watch => 'Қарау';

  @override
  String get watchChannelLive => 'Арнаны тікелей эфирде қарау';

  @override
  String get liveTvWatchFromStart => 'Басынан қарау';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Бұл бағдарлама жазылуда, сондықтан оны басынан бастап қарауға болады.';

  @override
  String get close => 'Жабу';

  @override
  String failedToPlayChannel(String name) {
    return '$name ойнату мүмкін болмады';
  }

  @override
  String get playbackStreamLost =>
      'Ойнату тоқтатылды және оны қалпына келтіру мүмкін болмады.';

  @override
  String get playbackVideoUnsupported =>
      'Бұл құрылғы осы бейненің пішімін ойната алмайды. Сыртқы ойнатқышты пайдаланып көріңіз.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Қайта қосылуда… ($attempt/$total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Дисплей $fps fps жиілігіне бейімделуде…';
  }

  @override
  String get playerLoadingStream => 'Ағын жүктелуде...';

  @override
  String get playerStoppingPrevious => 'Алдыңғы ойнату тоқтатылуда...';

  @override
  String get playerRestoringPosition => 'Ойнату орны қалпына келтірілуде...';

  @override
  String get failedToLoadRecordings => 'Жазбалар жүктелмеді';

  @override
  String get scheduledInNext24Hours => 'Келесі 24 сағатта жоспарланған';

  @override
  String get recentRecordings => 'Соңғы жазбалар';

  @override
  String get tvSeries => 'Телехикая';

  @override
  String get failedToLoadSchedule => 'Кесте жүктелмеді';

  @override
  String get noScheduledRecordings => 'Жоспарланған жазбалар жоқ';

  @override
  String get cancelRecording => 'Жазуды тоқтату керек пе?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '«$name» жоспарланған жазуы болдырылмасын ба?';
  }

  @override
  String get no => 'Жоқ';

  @override
  String get yesCancel => 'Иә, Бас тарту';

  @override
  String get failedToCancelRecording => 'Жазудан бас тарту мүмкін болмады';

  @override
  String get failedToLoadSeriesRecordings => 'Сериялық жазбалар жүктелмеді';

  @override
  String get noSeriesRecordings => 'Сериялық жазбалар жоқ';

  @override
  String get cancelSeriesRecording => 'Сериялық жазудан бас тарту';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Сериялық жазудан бас тарту керек пе?';

  @override
  String stopRecordingName(String name) {
    return '«$name» жазуы тоқтатылсын ба?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Сериялық жазудан бас тарту мүмкін болмады';

  @override
  String get searchThisLibrary => 'Осы кітапхананы іздеу...';

  @override
  String get searchEllipsis => 'Іздеу...';

  @override
  String noResultsForQuery(String query) {
    return '«$query» бойынша нәтиже жоқ';
  }

  @override
  String searchFailedError(String error) {
    return 'Іздеу орындалмады: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Іздеу жалғасуда: $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr тіркелгі түрі';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Жергілікті';

  @override
  String get savedMedia => 'Сақталған медиа';

  @override
  String get tvShows => 'Телешоулар';

  @override
  String get music => 'Музыка';

  @override
  String get musicAlbums => 'Музыкалық альбомдар';

  @override
  String get noMediaInFilter => 'Бұл сүзгіде медиа жоқ';

  @override
  String get noDownloadedMediaYet => 'Жүктеп алынған медиа әлі жоқ';

  @override
  String get browseLibrary => 'Кітапхананы шолу';

  @override
  String get deleteDownload => 'Жүктеп алуды жою';

  @override
  String removeItemAndFiles(String name) {
    return '«$name» және оның файлдары жойылсын ба?';
  }

  @override
  String tracksCount(int count) {
    return '$count трек';
  }

  @override
  String get album => 'Альбом';

  @override
  String get playAlbum => 'Альбомды ойнату';

  @override
  String failedToLoadAlbum(String error) {
    return 'Альбомды жүктеу мүмкін болмады: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name үшін жүктелген тректер табылмады.';
  }

  @override
  String get season => 'Маусым';

  @override
  String get errorLoadingEpisodes => 'Эпизодтарды жүктеу қатесі';

  @override
  String get noDownloadedEpisodes => 'Жүктеп алынған эпизодтар жоқ';

  @override
  String get deleteEpisode => 'Эпизодты жою';

  @override
  String removeName(String name) {
    return '«$name» жойылсын ба?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'М$season Э$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'S$season:E$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return '$number-эпизод';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return '$first-$last-бөлім';
  }

  @override
  String get seriesNotFound => 'Серия табылмады';

  @override
  String get errorLoadingSeries => 'Серияларды жүктеу қатесі';

  @override
  String get downloadedEpisodes => 'Жүктеп алынған эпизодтар';

  @override
  String seasonNumber(int number) {
    return '$number-маусым';
  }

  @override
  String seasonChip(int number) {
    return 'М$number';
  }

  @override
  String get specials => 'Ерекшеліктер';

  @override
  String get deleteSeason => 'Маусымды жою';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season ішіндегі барлық жүктелген эпизодтар жойылсын ба?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эпизод',
      one: '$count эпизод',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Сақтауды басқару';

  @override
  String get storageBreakdown => 'Жадтың бұзылуы';

  @override
  String get downloadedItems => 'Жүктеп алынған элементтер';

  @override
  String get activeDownloads => 'Белсенді жүктеулер';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемент',
      one: '$count элемент',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$limit ішінен $used';
  }

  @override
  String get savedMediaSelectItems => 'Элементтерді таңдау';

  @override
  String get savedMediaNoDownloads => 'Әзірге ештеңе сақталмаған';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Бастаған жүктеулеріңіз осында пайда болады және байланыссыз ойнатылады.';

  @override
  String get savedMediaNoActiveDownloads => 'Қазір ештеңе жүктеліп жатқан жоқ';

  @override
  String get savedMediaNoResults => 'Бұл іздеу бойынша жүктеулер табылмады';

  @override
  String get savedMediaPlayFromStart => 'Басынан ойнату';

  @override
  String get savedMediaGoToDetails => 'Мәліметтерге өту';

  @override
  String get savedMediaDeleteDownload => 'Жүктеуді жою';

  @override
  String savedMediaDeleteSeason(String season) {
    return '$season бөлімдерін жою';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бөлімді жою',
      one: '$count бөлімді жою',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Сериалды ашу';

  @override
  String get savedMediaPlayNextUnwatched => 'Келесі қаралмаған бөлімді ойнату';

  @override
  String get savedMediaRead => 'Оқы';

  @override
  String get savedMediaCancelDownload => 'Жүктеуден бас тарту';

  @override
  String get sortBySize => 'Өлшемі';

  @override
  String get sortByName => 'Аты';

  @override
  String get sortByDateAdded => 'Қосылған күні';

  @override
  String get storageLimit => 'Сақтау шегі';

  @override
  String get noLimit => 'Шектеу жоқ';

  @override
  String get deleteAllDownloads => 'Барлық жүктеулерді жою';

  @override
  String get deleteAllDownloadsWarning =>
      'Бұл барлық жүктелген медиа файлдарды жояды және оны қайтару мүмкін емес.';

  @override
  String get deleteAll => 'Барлығын жою';

  @override
  String get deleteSelected => 'Таңдалғанды ​​жою';

  @override
  String deleteSelectedCount(int count) {
    return '$count жүктелген элемент жойылсын ба?';
  }

  @override
  String get musicAndAudiobooks => 'Музыка және аудиокітаптар';

  @override
  String get images => 'Суреттер';

  @override
  String get database => 'Мәліметтер қоры';

  @override
  String ofStorageLimit(String limit) {
    return '$limit шегінен';
  }

  @override
  String get settings => 'Параметрлер';

  @override
  String get settingsSearchHint => 'Баптаулардан іздеу';

  @override
  String get authentication => 'Аутентификация';

  @override
  String get autoLoginServerManagement =>
      'Автоматты түрде кіру, серверді басқару';

  @override
  String get pinCode => 'PIN коды';

  @override
  String get setUpPinCodeProtection => 'PIN кодты қорғауды орнатыңыз';

  @override
  String get parentalControls => 'Ата-ана бақылауы';

  @override
  String get contentRatingRestrictions => 'Мазмұнды бағалауға шектеулер';

  @override
  String get bitRateResolutionBehavior =>
      'Бит жылдамдығы, ажыратымдылық, мінез-құлық';

  @override
  String get languageSizeAppearance => 'Тілі, көлемі, сыртқы түрі';

  @override
  String get qualityStorage => 'Сапа, сақтау';

  @override
  String get mediaRequestIntegration => 'Медиа сұранысты біріктіру';

  @override
  String get switchServer => 'Серверді ауыстыру';

  @override
  String get signOut => 'Шығу';

  @override
  String get versionLicenses => 'Нұсқа, лицензиялар';

  @override
  String get account => 'Есептік жазба';

  @override
  String get signInAndSecurity => 'Жүйеге кіру және қауіпсіздік';

  @override
  String get administration => 'Әкімшілік';

  @override
  String get serverSettingsUsersLibraries =>
      'Сервер параметрлері, пайдаланушылар, кітапханалар';

  @override
  String get customization => 'Баптау';

  @override
  String get themeAndLayout => 'Тақырып және орналасу';

  @override
  String get videoAndSubtitles => 'Бейне және субтитрлер';

  @override
  String get pluginAndRequests => 'Плагин және сұраулар';

  @override
  String get customizeAccountPlaybackInterface =>
      'Тіркелгіні, ойнатуды және интерфейс әрекетін теңшеңіз';

  @override
  String optionsCount(int count) {
    return '$count параметр';
  }

  @override
  String get themeAndAppearance => 'Тақырып және сыртқы түрі';

  @override
  String get focusBorderColor => 'Жиек түсі';

  @override
  String get focusColorThemeDefault => 'Безендірудің әдепкі түсі';

  @override
  String get watchedIndicators => 'Қаралған көрсеткіштер';

  @override
  String get showPosterLabels => 'Постер белгілері';

  @override
  String get showPosterLabelsSubtitle =>
      'Постерлерде 4K немесе HDR сияқты белгілерді көрсету.';

  @override
  String get always => 'Әрқашан';

  @override
  String get mixedRowsOnly => 'Тек аралас қатарларда';

  @override
  String get hideUnwatched => 'Қаралмағандарды жасыру';

  @override
  String get episodesOnly => 'Тек эпизодтар';

  @override
  String get never => 'Ешқашан';

  @override
  String get focusExpansionAnimation => 'Фокусты кеңейту анимациясы';

  @override
  String get desktopUiScale =>
      'Жұмыс үстелінің пайдаланушы интерфейсі масштабы';

  @override
  String get scaleFocusedCards =>
      'Фокусталған немесе жылжытылған карталар мен тақтайшаларды масштабтаңыз';

  @override
  String get seriesThumbnails => 'Нобайлар сериясы';

  @override
  String get seriesThumbnailsDescription =>
      'Тек эпизодтар: әр жол кескін түріне сәйкес келетін сериялық өнер туындысын пайдаланыңыз';

  @override
  String get homeRowInfoOverlay => 'Басты жол ақпаратының қабаттасуы';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Негізгі жолдарды шолу кезінде тақырып пен метадеректерді көрсету';

  @override
  String get clockDisplay => 'Сағат дисплейі';

  @override
  String get inMenus => 'Мәзірлерде';

  @override
  String get inVideo => 'Бейнеде';

  @override
  String get seasonalEffects => 'Маусымдық әсерлер';

  @override
  String get seasonalEffectsDescription =>
      'Көрнекі әсерлер және маусымдық декорациялар';

  @override
  String get loadingAnimation => 'Жүктелу анимациясы';

  @override
  String get loadingAnimationDescription =>
      'Бүкіл Moonfin қолданбасындағы жүктеу анимацияларын баптау';

  @override
  String get loadingAnimationConfiguration => 'Жүктелу анимациясын баптау';

  @override
  String get loadingAnimationImage => 'Сурет';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin логотипі';

  @override
  String get loadingAnimationImageSpinner => 'Спиннер';

  @override
  String get loadingAnimationImageRunner => 'Жүгіруші';

  @override
  String get loadingAnimationImageMoonPhases => 'Ай фазалары';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin фазалары';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin фазалары';

  @override
  String get loadingAnimationSize => 'Анимация өлшемі';

  @override
  String get loadingAnimationSizeThumbnail => 'Нобай';

  @override
  String get loadingAnimationSizeSmall => 'Кішкентай';

  @override
  String get loadingAnimationSizeMedium => 'Орташа';

  @override
  String get loadingAnimationSizeLarge => 'Үлкен';

  @override
  String get loadingAnimationPosition => 'Анимация орны';

  @override
  String get loadingAnimationPositionTopLeft => 'Жоғарғы сол жақ';

  @override
  String get loadingAnimationPositionTopCenter => 'Жоғарғы орта';

  @override
  String get loadingAnimationPositionTopRight => 'Жоғарғы оң жақ';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Сол жақ орта';

  @override
  String get loadingAnimationPositionMiddle => 'Орта';

  @override
  String get loadingAnimationPositionMiddleRight => 'Оң жақ орта';

  @override
  String get loadingAnimationPositionBottomLeft => 'Төменгі сол жақ';

  @override
  String get loadingAnimationPositionBottomCenter => 'Төменгі орта';

  @override
  String get loadingAnimationPositionBottomRight => 'Төменгі оң жақ';

  @override
  String get loadingAnimationPositionBouncing => 'Секіретін';

  @override
  String get loadingAnimationSpeed => 'Анимация жылдамдығы';

  @override
  String get loadingAnimationSpeedSlow => 'Баяу';

  @override
  String get loadingAnimationSpeedModerate => 'Орташа';

  @override
  String get loadingAnimationSpeedFast => 'Жылдам';

  @override
  String get loadingAnimationSpeedUltra => 'Өте жылдам';

  @override
  String get showLoadingAnimationText => 'Мәтінді көрсету';

  @override
  String get loadingAnimationPreview => 'Алдын ала қарау';

  @override
  String get snow => 'Қар';

  @override
  String get fireworks => 'Отшашу';

  @override
  String get confetti => 'Конфетти';

  @override
  String get fallingLeaves => 'Жапырақтардың түсуі';

  @override
  String get seasonalChristmas => 'Рождество';

  @override
  String get seasonalPetals => 'Көктемгі гүл жапырақтары';

  @override
  String get seasonalFireflies => 'Жарқырауық қоңыздар';

  @override
  String get seasonalHalloween => 'Хэллоуин';

  @override
  String get seasonalDensity => 'Тығыздық';

  @override
  String get seasonalDensityLight => 'Жеңіл';

  @override
  String get seasonalDensityNormal => 'Қалыпты';

  @override
  String get seasonalDensityHeavy => 'Қалың';

  @override
  String get seasonalFollower => 'Фокус серігі';

  @override
  String get seasonalFollowerDescription =>
      'Мерекелік белгі (мысалы, Хэллоуин планшеткасы) «Басты бет» бөлімінде таңдаған элементіңізге ілесіп отырады';

  @override
  String get seasonalFollowerPointerDescription =>
      'Мерекелік белгі, мысалы, Хэллоуиннің планшеткасы, «Басты бет» бөлімінде тінтуір меңзегішін алмастырады';

  @override
  String get seasonalRow => 'Маусымдық жол';

  @override
  String get seasonalRowDescription =>
      'Кітапханаңыздағы мерекелік фильмдер жолын, ал қолжетімді болғанда Seerr ұсыныстарын көрсету.';

  @override
  String get seasonalRowSubtitle => 'Маусымдық';

  @override
  String get seasonalRowCountry => 'Ел';

  @override
  String get seasonalRowCountryAuto => 'Автоматты';

  @override
  String get countryUnitedStates => 'Америка Құрама Штаттары';

  @override
  String get countryCanada => 'Канада';

  @override
  String get seasonalRowCountryOther => 'Басқа';

  @override
  String get seasonalRowHolidays => 'Мерекелер';

  @override
  String get seasonalRowHolidaysHint =>
      'Қатарын жасыру үшін мерекеден белгіні алып тастаңыз.';

  @override
  String get seasonalRowAllYear => 'Жыл бойы көрсету';

  @override
  String get seasonalRowAllYearDescription =>
      'Мереке қатарын мереке күндерінен тыс уақытта да көрсету — күн сайын белгіленген мерекелердің бірі ауысып шығады.';

  @override
  String get holidayNewYear => 'Жаңа жыл';

  @override
  String get holidayValentines => 'Әулие Валентин күні';

  @override
  String get holidayEaster => 'Пасха';

  @override
  String get holidayPride => 'Прайд';

  @override
  String get holidayHalloween => 'Хэллоуин';

  @override
  String get holidayThanksgiving => 'Алғыс айту күні';

  @override
  String get holidayChristmas => 'Рождество фильмдері';

  @override
  String get holidayLunarNewYear => 'Ай күнтізбесі бойынша Жаңа жыл';

  @override
  String get holidayDiwali => 'Дивали';

  @override
  String get themeMusic => 'Тақырыптық музыка';

  @override
  String get playThemeMusicOnDetailPages =>
      'Тақырыптық музыканы егжей-тегжейлі беттерде ойнатыңыз';

  @override
  String get themeMusicVolume => 'Тақырыптық музыка көлемі';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Негізгі қатарлардағы тақырыптық музыка';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Негізгі экранды шолу кезінде ойнату';

  @override
  String get loopThemeMusic => 'Тақырыптық музыканы қайталау';

  @override
  String get loopThemeMusicSubtitle =>
      'Тректі бір рет ойнатудың орнына циклмен қайталау';

  @override
  String get detailsBackgroundBlur => 'Мәліметтер Фонды бұлыңғырлау';

  @override
  String get detailsBackgroundOpacity => 'Фон мөлдірсіздігі';

  @override
  String pixelValue(int value) {
    return '$value пикс';
  }

  @override
  String get browsingBackgroundBlur => 'Шолуда фондық бұлыңғыр';

  @override
  String get maxStreamingBitrate => 'Ағынның максималды бит жылдамдығы';

  @override
  String get maxResolution => 'Максималды ажыратымдылық';

  @override
  String get playerZoomMode => 'Ойыншының масштабтау режимі';

  @override
  String get settingsScrollWheelAction => 'Тінтуір дөңгелегі';

  @override
  String get settingsScrollWheelActionDescription =>
      'Ойнату кезінде бейне үстінде тінтуір дөңгелегін айналдыру не істейтінін таңдаңыз.';

  @override
  String get scrollWheelActionOff => 'Өшірулі';

  @override
  String get scrollWheelActionSeek => 'Айналдыру (алға / артқа)';

  @override
  String get scrollWheelActionVolume => 'Дыбыс деңгейі';

  @override
  String get playerTooltipVolume => 'Дыбыс деңгейі';

  @override
  String get fit => 'Сәйкес';

  @override
  String get autoCrop => 'Автоматты қию';

  @override
  String get cropBlackBars => 'Қара жолақтарды қию';

  @override
  String get settingsCropBlackBarsDescription =>
      'Ойнату басталған соң бейнедегі қара жолақтарды анықтап, оларды қию және экранды толтыру. Қайта қиюды ойнатқыштың масштаб түймесінен орындаңыз.';

  @override
  String get cropBlackBarsRecropInterval => 'Қайта қию аралығы';

  @override
  String get cropBlackBarsOnce => 'Басталғанда бір рет';

  @override
  String get cropBlackBarsEverySecond => 'Әр секунд сайын';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Ойнату барысында кескін арақатынасының өзгерістерін қадағалау.';

  @override
  String get playerRecroppingBlackBars => 'Қара жолақтар қайта қиылуда';

  @override
  String get playerBlackBarsCropped => 'Қара жолақтар қиылды';

  @override
  String get playerNoBlackBarsFound => 'Қара жолақтар табылмады';

  @override
  String get playerBlackBarsNotDetected =>
      'Қара жолақтар анықталмады. Жарығырақ көріністе қайта байқап көріңіз';

  @override
  String get stretch => 'Созылу';

  @override
  String get refreshRateSwitching => 'Жаңарту жылдамдығын ауыстыру';

  @override
  String get disabled => 'Өшірілген';

  @override
  String get manual => 'Қолмен';

  @override
  String get autoDetect => 'Автоанықтау';

  @override
  String get scaleOnTv => 'Теледидарда масштабтау';

  @override
  String get scaleOnDevice => 'Құрылғыдағы масштабтау';

  @override
  String get trickPlay => 'Трик ойнау';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Іздеу кезінде алдын ала қарау нобайларын көрсетіңіз';

  @override
  String get trickplayDisplayStyleSingle => 'Бір нобай';

  @override
  String get trickplayDisplayStyleStrip => 'Кадрлар жолағы';

  @override
  String get trickplayModeFull => 'Толық экран';

  @override
  String get trickplaySettingsPreviewHint =>
      'Жылжытып алдын ала көру үшін жүгірткіні сүйреңіз';

  @override
  String get trickplayPreviewScale => 'Алдын ала көру өлшемі';

  @override
  String get trickplayVerticalOffset => 'Уақыт жолағынан қашықтық';

  @override
  String get trickplayFollowScrubPosition => 'Жүгірткі орнына ілесу';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Алдын ала көру ортада тұра бермей, жылжытқан сайын уақыт жолағымен бірге сырғиды';

  @override
  String get trickplayPauseWhileScrubbing => 'Жылжыту кезінде кідірту';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Жылжыту кезінде ойнату кідіртіліп, «Ойнату» түймесін басқанда жалғасады. Тоқтамай ойнатып, жаңа тұсқа бірден өту үшін бұл баптауды өшіріңіз';

  @override
  String get showDescriptionOnPause => 'Сипаттаманы кідіртуде көрсету';

  @override
  String get dimVideoShowOverview =>
      'Бейнені күңгірттеңіз және кідірту кезінде шолу мәтінін көрсетіңіз';

  @override
  String get showChapterMarkers => 'Тарау белгілері';

  @override
  String get showChapterMarkersDescription =>
      'Ойнату жолағында әр тараудың басталуын белгілеу';

  @override
  String get osdLockButton => 'OSD құлыптау түймесі';

  @override
  String get osdLockButtonDescription =>
      'Ұзақ басылғанша сенсорлық енгізуді блоктайтын құлыптау түймесін көрсетіңіз';

  @override
  String get playerSwipeGestures => 'Дыбыс пен жарықтықты сырғытып басқару';

  @override
  String get playerSwipeGesturesDescription =>
      'Сол жақта жарықтықты, оң жақта дыбысты өзгерту үшін ойнатқышта жоғары не төмен сырғытыңыз';

  @override
  String get playerSwipeSeek => 'Сырғытып өткізу';

  @override
  String get playerSwipeSeekDescription =>
      'Басқару элементтері жасырылған кезде артқа не алға өту үшін ойнатқышта солға не оңға сырғытыңыз';

  @override
  String get invertGestureIndicators => 'Қимыл индикаторларын кері орналастыру';

  @override
  String get invertGestureIndicatorsDescription =>
      'Жарықтық пен дыбыстың көрнекі индикаторларын сырғыту жағына не қарама-қарсы жаққа орналастыру';

  @override
  String get gestureIndicatorSame => 'Бірдей';

  @override
  String get gestureIndicatorInverted => 'Кері';

  @override
  String get osdButtons => 'Ойнатқыш түймелері';

  @override
  String get osdButtonsDescription =>
      'Ойнатқышта көрсетілетін түймелерді таңдаңыз';

  @override
  String get osdButtonsSectionDescription =>
      'Ойнатуды басқару элементтері әрдайым көрсетіледі. Төмендегілерді өзіңіз таңдайсыз, ал әр құрылғы түрінде бөлек тізім сақталады.';

  @override
  String get detailButtons => 'Әрекет түймелері';

  @override
  String get detailButtonsDescription =>
      'Мәліметтер экранында көрсетілетін түймелерді таңдаңыз';

  @override
  String get detailButtonsSectionDescription =>
      '«Ойнату» әрдайым бірінші тұрады, ал құлыпталған түймелер әрдайым көрсетіледі. Қалғанын өзіңіз таңдайсыз, ал әр құрылғы түрінде бөлек тізім сақталады.';

  @override
  String get actionButtonsOnScreen => 'Экрандағы әрекет түймелері';

  @override
  String get actionButtonsOnScreenDescription =>
      '«Қосымша әрекеттер» мәзіріне жиналмас бұрын қанша әрекет батырмасы көрсетілетінін баптаңыз.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      '«Stage» ең көбі 5 түйме, «Quick Look» 6 түйме, ал «Frost» экранға байланысты 5 не 6 түйме көрсетеді. Қалғандары «Көбірек» бөлімінде орналасады.';

  @override
  String get actionButtonsOnScreenAuto => 'Авто (безендірудегі әдепкі мән)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (тек ойнату)';

  @override
  String get actionButtonsOnScreenAll => 'Барлығы (көлденең жылжыту)';

  @override
  String get detailMetadata => 'Метадеректер жолы';

  @override
  String get detailMetadataDescription =>
      'Мәліметтер экранында көрсетілетін метадеректерді таңдаңыз және олардың ретін өзгертіңіз';

  @override
  String get detailMetadataSectionDescription =>
      'Метадеректер элементтерін қосып не өшіріңіз және олардың мәліметтер экранындағы орналасу ретін баптаңыз. Әр құрылғы түрінде бөлек тізім сақталады.';

  @override
  String get detailMetadataYear => 'Шыққан жылы';

  @override
  String get detailMetadataParentalRating => 'Жас шектеуі';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Ұзақтығы және маусымдар';

  @override
  String get detailMetadataStatus => 'Серия күйі';

  @override
  String get detailMetadataStatusSubtitle =>
      'Сериалдың жалғасып жатқанын, аяқталғанын немесе қайта оралатынын көрсетеді';

  @override
  String get detailMetadataGenres => 'Жанрлар';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr қолжетімділігі';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Seerr жүйесіндегі сұраныс пен медиа қолжетімділігі күйін көрсетеді';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Алдағы бөлімдер';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Алдағы шығарылым күндерін көрсету үшін Sonarr мен TMDB деректерін пайдаланады';

  @override
  String get detailSections => 'Бөлімдер';

  @override
  String get detailSectionsDescription =>
      'Мәліметтер экранының көрсетілетін бөліктерін таңдаңыз';

  @override
  String get detailSectionsScreenDescription =>
      'Тізімде қазіргі мәліметтер бетінің стилі көрсете алатын бөлімдер ғана берілген. Біреуін жасырсаңыз, ол кездесетін барлық стильде жасырылады.';

  @override
  String get detailSectionGroupHeader => 'Тақырып аймағы';

  @override
  String get detailSectionGroupSections => 'Бөлімдер';

  @override
  String get detailSectionGroupPerson => 'Тұлға беттері';

  @override
  String get detailSectionGroupCollection => 'Жинақ беттері';

  @override
  String get detailSectionGroupOther => 'Басқа';

  @override
  String get detailSectionLogo => 'Логотип';

  @override
  String get detailSectionLogoSubtitle =>
      'Өшірулі кезде атауды мәтін түрінде көрсетеді';

  @override
  String get detailSectionTagline => 'Таглайн';

  @override
  String get detailSectionPoster => 'Постер';

  @override
  String get detailSectionVersionBadge => 'Нұсқа белгісі';

  @override
  String get detailSectionUpNext => 'Келесі';

  @override
  String get detailSectionLyrics => 'Мәтін';

  @override
  String get detailSectionCast => 'Трансляциялау';

  @override
  String get detailSectionCastSubtitle => 'Жинақ беттерінде де көрсету';

  @override
  String get detailSectionCrew => 'Режиссерлер мен сценаристер';

  @override
  String get detailSectionStudios => 'Студиялар';

  @override
  String get detailSectionChapters => 'тараулар';

  @override
  String get detailSectionExtras => 'Қосымшалар';

  @override
  String get detailSectionCollections => 'Жинақтар';

  @override
  String get detailSectionMoreLikeThis => 'Осыған ұқсас';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Ұқсас альбомдар мен орындаушыларды да көрсету';

  @override
  String get detailSectionMoreEpisodes => 'Басқа бөлімдер';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Бөлім беттерінде';

  @override
  String get detailSectionMediaInfo => 'Медиа ақпараты';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Файл, ағындар және тікелей ойнату тексерісі';

  @override
  String get detailSectionSeerrGenresTags => 'Жанрлар мен тегтер';

  @override
  String get detailSectionSeerrStats => 'Статистика';

  @override
  String get detailSectionSeerrStreaming => 'Стриминг сервистері';

  @override
  String get seerrStreamingOn => 'Мына сервистерде қолжетімді';

  @override
  String get detailSectionSeerrRecommendations => 'Ұсыныстар';

  @override
  String get detailSectionSeerrSimilar => 'Ұқсас туындылар';

  @override
  String get detailSectionSeerrCollection => 'Жинақ баннері';

  @override
  String get detailSectionSeerrPersonAppearances => 'Фильмография';

  @override
  String get detailSectionSeerrPersonCrew => 'Түсіру тобындағы жұмыстары';

  @override
  String get detailSectionPersonPagesSubtitle => 'Тұлға беттерінде';

  @override
  String get detailSectionBiography => 'Өмірбаяны';

  @override
  String get detailSectionBirthplace => 'Туған жері';

  @override
  String get detailSectionPersonLinks => 'Сілтемелер';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB және әлеуметтік желілер';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      '«Minimalist» стилі «Spotlight» стиліне беретін беттерде көрсетіледі';

  @override
  String get detailSectionGuestAppearances => 'Қонақ ретінде қатысқандары';

  @override
  String get detailSectionMusicVideos => 'Музыкалық бейнелер';

  @override
  String get detailSectionPlaylistOrder => 'Ойнату тізімінің реті';

  @override
  String get detailSectionBookGenres => 'Кітап жанрлары';

  @override
  String get detailSectionPhotoExif => 'Фото мәліметтері';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Келесі: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Бүгін';

  @override
  String get upcomingEpisodeTomorrow => 'Ертең';

  @override
  String get radarrCalendarRow => 'Алдағы фильмдер (Radarr)';

  @override
  String get sonarrCalendarRow => 'Алдағы сериалдар (Sonarr)';

  @override
  String get mergedCalendarRow => 'Алдағы шығарылымдар';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr және Sonarr күнтізбелері';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr күнтізбесі';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr күнтізбесі';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days күннен кейін',
      one: 'Ертең',
      zero: 'Бүгін',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Кинотеатр';

  @override
  String get calendarReleaseDigital => 'Цифрлық';

  @override
  String get calendarReleasePhysical => 'Физикалық шығарылым';

  @override
  String get upcomingCalendars => 'Алдағы шығарылым күнтізбелері';

  @override
  String get upcomingCalendarsDescription =>
      'Radarr және Sonarr қатарларында не көрсетілетінін таңдаңыз.';

  @override
  String get radarrCalendarShowCinema =>
      'Алдағы кинотеатр премьераларын көрсету';

  @override
  String get radarrCalendarShowDigital =>
      'Алдағы цифрлық шығарылымдарды көрсету';

  @override
  String get radarrCalendarShowPhysical =>
      'Алдағы дискілік шығарылымдарды көрсету';

  @override
  String get calendarShowReleaseDate => 'Басты бетте шығу күнін көрсету';

  @override
  String get radarrCalendarHideDownloaded => 'Серверде бар фильмдерді жасыру';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Бөлім ақпаратын көрсету';

  @override
  String get sonarrCalendarHideDownloaded => 'Серверде бар бөлімдерді жасыру';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Sonarr және Radarr күнтізбелерін біріктіру';

  @override
  String get moveUp => 'Жоғары жылжыту';

  @override
  String get moveDown => 'Төменге жылжытыңыз';

  @override
  String get buttonOrderHint =>
      'Ретін өзгерту үшін көрсеткілерді пайдаланыңыз. Пульттегі «Солға» және «Оңға» түймелері бөлектелген элементті жылжытады. Біреуін өшірсеңіз, ол қалғандарының астына түседі.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Бірге қарау тобында болғанда ғана көрсетіледі';

  @override
  String get orientationLock => 'Бағдарды құлыптау';

  @override
  String get fullscreen => 'Толық экран';

  @override
  String get audioBehavior => 'Аудио мінез-құлық';

  @override
  String get downmixToStereo => 'Стереоға дейін араластырыңыз';

  @override
  String get defaultAudioLanguage => 'Әдепкі аудио тілі';

  @override
  String get fallbackAudioLanguage => 'Резервтік аудио тілі';

  @override
  String get preferDefaultAudioTrack => 'Әдепкі аудиотрек таңдалсын';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Тілдерді сәйкестендірмес бұрын файлда әдепкі ретінде белгіленген жолды таңдау.';

  @override
  String get preferAudioDescription => 'Аудиосипаттама тректері таңдалсын';

  @override
  String get preferAudioDescriptionDescription =>
      'Қарапайым тректердің орнына аудиосипаттама тректерін таңдау.';

  @override
  String get autoServerDefault => 'Авто (Сервердің әдепкі)';

  @override
  String get english => 'Ағылшын';

  @override
  String get spanish => 'испан';

  @override
  String get french => 'француз';

  @override
  String get german => 'неміс';

  @override
  String get italian => 'итальян';

  @override
  String get portuguese => 'португал';

  @override
  String get japanese => 'жапон';

  @override
  String get korean => 'корей';

  @override
  String get chinese => 'қытай';

  @override
  String get russian => 'орыс';

  @override
  String get arabic => 'араб';

  @override
  String get hindi => 'хинди';

  @override
  String get dutch => 'голланд';

  @override
  String get swedish => 'швед';

  @override
  String get norwegian => 'норвег';

  @override
  String get danish => 'дат';

  @override
  String get finnish => 'фин';

  @override
  String get polish => 'поляк';

  @override
  String get ac3Passthrough => 'AC3 өту жолы';

  @override
  String get dtsPassthrough => 'DTS өту жолы';

  @override
  String get trueHdSupport => 'TrueHD қолдауы';

  @override
  String get enableDtsPassthrough =>
      'DTS дыбысының биттік ағыны тек AVR үшін; ресивер қолдауын және DTS бастапқы жолын қажет етеді';

  @override
  String get settingsAudioFallbackCodec => 'Резервтік аудиокодек';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Бастапқы ағынды тікелей ойнату немесе транзитпен жіберу мүмкін болмағанда, көпарналы аудионы транскодтайтын мақсатты пішімді таңдаңыз.';

  @override
  String get transcodeAudioCodecs => 'Транскодталатын аудио кодектер';

  @override
  String get transcodeAudioCodecsDescription =>
      'Сервер бұл пішімдердегі аудионы сол күйінде жібермей, түрлендіріп жібереді.';

  @override
  String get settingsAudioFallbackCodecAuto => 'Автоанықтау\n(ұсынылады)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(әдепкі)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(тек стерео)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(үнемді)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(шығынсыз)';

  @override
  String get settingsMaxAudioChannels => 'Ең көп аудиоарна';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Аудиожүйеңіздің ең көп арна санын реттеңіз. Осы шектен асатын көпарналы ағындар араластырылады немесе транскодталады.';

  @override
  String get settingsMaxAudioChannelsAuto => 'Автоанықтау\n(жабдық әдепкісі)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Моно';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Стерео';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Көлемді дыбыс';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Квадрофониялық';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Көлемді дыбыс';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Көлемді дыбыс';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Көлемді дыбыс';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Көлемді дыбыс';

  @override
  String get settingsAudioPassthroughAdvanced => 'Транзит (кеңейтілген)';

  @override
  String get settingsAudioCodecPassthrough => 'Кодек транзиті';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Тек AVR немесе HDMI қабылдағышыңыз қолдайтын пішімдерді қосыңыз.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 транзиті';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core транзиті';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA транзиті';

  @override
  String get settingsAudioPassthroughMode => 'Транзит';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Сығылған көлемді дыбыстың теледидарға немесе ресиверге қалай жеткізілетіні.';

  @override
  String get settingsAudioDelayDecoded => 'Аудио кідірісі (декодталған)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Осы құрылғы аудионы декодтағанда барлық бейнеге қолданылады. Теріс мән дыбысты ертерек ойнатады.';

  @override
  String get settingsAudioDelayPassthrough => 'Аудио кідірісі (тікелей өткізу)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Аудио теледидарға немесе ресиверге тікелей өткізілгенде барлық бейнеге қолданылады. Теріс мән дыбысты ертерек ойнатады.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Өшірулі (әрдайым осы құрылғыда декодтау)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Авто (құрылғы қолдауына сәйкес)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Қолмен (төмендегі пішімдерді таңдаңыз)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Қандай аудио ресиверге өзгеріссіз жететінін Apple құрылғыңыз өзі шешеді. DTS және TrueHD әрдайым алдымен құрылғыда декодталады.';

  @override
  String get settingsAudioPassthroughOutput => 'Тікелей өткізу шығысы';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'HDMI қосылымына арналған бит ағынын пакеттеу тәсілі. Бұл құрылғыда тікелей өткізу дыбыссыз не ақаумен жұмыс істесе, қолданба пакеттеушісін қолданып көріңіз.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Автоматты, жүйелік пакеттеуші (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Қолданба пакеттеушісі (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Қолданба (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Тек TrueHD үшін қолданба пакеттеушісі';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Қолданба (тек TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Көптеген теледидарлар мен ресиверлерде жұмыс істейді. Осыдан бастаңыз.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      '«Автоматты» режимінде тікелей өткізу дыбыссыз не ақаумен жұмыс істесе, осыны қолданып көріңіз.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      '«Автоматты» режимінде TrueHD дыбысы Atmos қолдауынсыз ойнатылса, ал қолданба пакеттеушісімен басқа пішімдер іске қосылмаса, осыны қолданып көріңіз.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Дыбыссыз тікелей өткізуді декодтау';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Шығыс құрылғысы тікелей өткізу жолағын ойната алмай, дыбыссыз қалса, ол осы құрылғыда декодталады.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Барлық декодталған аудионы екі арнаға біріктіру.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'E-AC-3 ағынын, оның ішінде Dolby Atmos (JOC) форматын тікелей өткізу.';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'DTS-HD ағынын, оның ішінде DTS:X форматын тікелей өткізу.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'TrueHD ағынын, оның ішінде Dolby Atmos форматын тікелей өткізу.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD транзиті';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Анықталған аудио мүмкіндіктері';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Орындалу кезіндегі мүмкіндіктер туралы дерек әзірге жоқ.';

  @override
  String get settingsAudioRouteLabel => 'Бағыт';

  @override
  String get settingsAudioDecodeLabel => 'Декодтау';

  @override
  String get settingsAudioPassthroughLabel => 'Транзит';

  @override
  String get settingsAudioHdRoute => 'HD аудио бағыты';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Динамик';

  @override
  String get settingsAudioRouteHeadphones => 'Құлаққап';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count арна PCM';
  }

  @override
  String get nightMode => 'Түнгі режим';

  @override
  String get compressDynamicRange => 'Динамикалық диапазонды қысу';

  @override
  String get advancedMpv => 'Жетілдірілген mpv';

  @override
  String get enableCustomMpvConf => 'Custom mpv.conf мүмкіндігін қосыңыз';

  @override
  String get applyMpvConfBeforePlayback =>
      'Ойнату басталғанға дейін пайдаланушы көрсеткен mpv.conf файлын қолданыңыз';

  @override
  String get unsafeAdvancedMpvOptions => 'Қауіпті кеңейтілген mpv опциялары';

  @override
  String get unsafeMpvOptionsDescription =>
      'mpv опцияларының кеңірек жинағына рұқсат етіңіз. Ойнату әрекетін бұзуы мүмкін.';

  @override
  String get hardwareDecoding => 'Аппараттық құралдарды декодтау';

  @override
  String get hardwareDecodingSubtitle =>
      'Өнімділікті жақсартуы мүмкін, бірақ кейбір құрылғыларда ойнату мәселелерін тудыруы мүмкін.';

  @override
  String get nextUpAndQueuing => 'Келесі және кезек';

  @override
  String get nextUpDisplay => 'Келесі дисплей';

  @override
  String get extended => 'Ұзартылған';

  @override
  String get minimal => 'Минималды';

  @override
  String get nextUpTimeout => 'Келесі күту уақыты';

  @override
  String secondsValue(int value) {
    return '$value с';
  }

  @override
  String get mediaQueuing => 'БАҚ кезегі';

  @override
  String get autoQueueNextEpisodes =>
      'Келесі эпизодтарды автоматты түрде кезекке қою';

  @override
  String get stillWatchingPrompt => 'Сұрау әлі де қаралуда';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes эпизодтан / $hours сағаттан кейін';
  }

  @override
  String get resumeAndSkip => 'Жалғастыру және өткізіп жіберу';

  @override
  String get resumeRewind => 'Артқа айналдыруды жалғастыру';

  @override
  String get unpauseRewind => 'Артқа айналдыруды тоқтату';

  @override
  String get fiveSeconds => '5 секунд';

  @override
  String get tenSeconds => '10 секунд';

  @override
  String get fifteenSeconds => '15 секунд';

  @override
  String get thirtySeconds => '30 секунд';

  @override
  String get skipBackLength => 'Артқа ұзындықты өткізіп жіберу';

  @override
  String get skipForwardLength => 'Алға ұзындықты өткізіп жіберу';

  @override
  String get customMpvConfPath => 'Теңшелетін mpv.conf жолы';

  @override
  String get notSetMpvConf =>
      'Орнатылмаған. Moonfin қолданба/деректер қалталарында әдепкі mpv.conf файлын қолданып көреді.';

  @override
  String get selectMpvConf => 'mpv.conf таңдаңыз';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Мәнер параметрлері (өлшем, түс, офсет) мәтінге негізделген субтитрлерге (SRT, VTT, TTML) қолданылады. ASS/SSA субтитрлері \"ASS/SSA Direct Play\" өшірілмейінше, өздерінің кірістірілген стилін пайдаланады. Растрлық субтитрлерді (PGS, DVB, VobSub) қайта стильдеу мүмкін емес.';

  @override
  String get defaultSubtitleLanguage => 'Әдепкі субтитр тілі';

  @override
  String get subtitleDownloadLanguages => 'Субтитр жүктеу тілдері';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Субтитр жүктеу кезінде ізделетін тілдер (5 тілге дейін). «Авто» режимі әдепкі субтитр тіліне немесе бейнеге қарай бір тілді таңдап іздейді.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Қосымша субтитрдің қалаулы тілі';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Бір уақытта екінші субтитр жолын көрсету. Одан кейін субтитрлер мәзірі алдымен негізгі немесе қосалқы жолды таңдауды сұрайды';

  @override
  String get defaultToNoSubtitles => 'Әдепкі бойынша Субтитрлер жоқ';

  @override
  String get turnOffSubtitlesByDefault =>
      'Әдепкі бойынша субтитрлерді өшіріңіз';

  @override
  String get subtitleSize => 'Субтитр өлшемі';

  @override
  String get primarySubtitleSlot => 'Негізгі жолақ';

  @override
  String get secondarySubtitleSlot => 'Қосымша жолақ';

  @override
  String get secondarySubtitleTrack => 'Қосалқы субтитрлер';

  @override
  String get secondaryDelayAdjustment => 'Қосымша кідірісті реттеу';

  @override
  String decreaseValue(String setting) {
    return '$setting мәнін азайту';
  }

  @override
  String increaseValue(String setting) {
    return '$setting мәнін арттыру';
  }

  @override
  String get textFillColor => 'Мәтінді толтыру түсі';

  @override
  String get backgroundColor => 'Фон түсі';

  @override
  String get textStrokeColor => 'Мәтін штрих түсі';

  @override
  String get subtitleCustomization => 'Субтитрді теңшеу';

  @override
  String get subtitleCustomizationDescription => 'Субтитр көрінісін реттеңіз';

  @override
  String get subtitleMode => 'Субтитр режимі';

  @override
  String get subtitleModeFlagged => 'Белгіленген';

  @override
  String get subtitleModeAlways => 'Әрқашан';

  @override
  String get subtitleModeForeign => 'Шет тіліндегі';

  @override
  String get subtitleModeForced => 'Мәжбүрлі';

  @override
  String get subtitleModeFlaggedDescription =>
      'Медиафайл метадеректерінде «default» немесе «forced» деп белгіленген тректерді ойнатады.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Бейне басталған сайын субтитрлерді автоматты түрде жүктеп көрсетеді.';

  @override
  String get subtitleModeForeignDescription =>
      'Әдепкі аудиотрек шет тілінде болса, субтитрлерді автоматты түрде қосады.';

  @override
  String get subtitleModeForcedDescription =>
      'Тек метадеректерде forced деп белгіленген субтитрлерді жүктейді.';

  @override
  String get subtitleModeNoneDescription =>
      'Субтитрлерді автоматты жүктеуді толығымен өшіреді.';

  @override
  String get fallbackSubtitleLanguage => 'Резервтік субтитр тілі';

  @override
  String get subtitleStream => 'Субтитр ағыны';

  @override
  String get subtitlePreviewText =>
      'Жылдам қоңыр түлкі жалқау иттің үстінен секіреді';

  @override
  String get verticalOffset => 'Тік ығысу';

  @override
  String get pgsDirectPlay => 'PGS тікелей ойнату';

  @override
  String get directPlayPgsSubtitles => 'PGS субтитрлерін тікелей ойнату';

  @override
  String get assSsaDirectPlay => 'ASS/SSA тікелей ойнату';

  @override
  String get directPlayAssSsaSubtitles => 'ASS/SSA субтитрлерін тікелей ойнату';

  @override
  String get white => 'Ақ';

  @override
  String get black => 'Қара';

  @override
  String get yellow => 'Сары';

  @override
  String get green => 'Жасыл';

  @override
  String get cyan => 'Көгілдір';

  @override
  String get red => 'Қызыл';

  @override
  String get transparent => 'Мөлдір';

  @override
  String get semiTransparentBlack => 'Жартылай мөлдір қара';

  @override
  String get semiTransparentWhite => 'Жартылай мөлдір ақ';

  @override
  String get lightGray => 'Ашық сұр';

  @override
  String get darkGray => 'Қою сұр';

  @override
  String get blue => 'Көк';

  @override
  String get magenta => 'Қызыл-күлгін';

  @override
  String get global => 'Ғаламдық';

  @override
  String get desktop => 'Жұмыс үстелі';

  @override
  String get mobile => 'Ұялы';

  @override
  String get tv => 'теледидар';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile профилінің параметрлері жүктелді.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile профилінің параметрлерін жүктеу мүмкін болмады.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Жергілікті параметрлер $profile профиліне синхрондалды.';
  }

  @override
  String get syncing => 'Синхрондалуда...';

  @override
  String resetProfileTitle(String profile) {
    return '$profile профилі әдепкі күйіне қайтарылсын ба?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Бұл әрекет $profile профилін серверден жояды және осы құрылғыдағы барлық синхрондалған баптауды әдепкі күйіне қайтарады.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Бұл әрекет сервердегі барлық сақталған профильді жояды және осы құрылғыдағы барлық синхрондалған баптауды әдепкі күйіне қайтарады.';

  @override
  String profileReset(String profile) {
    return '$profile профилі әдепкі күйіне қайтарылды.';
  }

  @override
  String get resetRatingsTitle => 'Рейтингтер әдепкі күйіне қайтарылсын ба?';

  @override
  String get resetRatingsDescription =>
      'Бұл әрекет барлық рейтинг баптауын, оның ішінде көрсетілетін дереккөздер мен олардың ретін әдепкі күйіне қайтарады.';

  @override
  String get ratingsReset => 'Рейтингтер әдепкі күйіне қайтарылды.';

  @override
  String failedToResetProfile(String profile) {
    return '$profile профилін әдепкі күйіне қайтару сәтсіз аяқталды.';
  }

  @override
  String get profileSyncHidden => 'Профильді синхрондау жасырын';

  @override
  String get enablePluginSyncDescription =>
      'Профильді басқару элементтерін осы жерде көрсету үшін Плагин параметрлерінде Сервер плагинін синхрондауды қосыңыз.';

  @override
  String get quality => 'Сапасы';

  @override
  String get defaultDownloadQuality => 'Әдепкі жүктеп алу сапасы';

  @override
  String get network => 'Желі';

  @override
  String get wifiOnlyDownloads => 'Тек WiFi жүктеп алулар';

  @override
  String get tvOfflineDownloads => 'Офлайн жүктеп алуды қосу';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Элемент беттерінде жүктеп алу әрекеттерін көрсету';

  @override
  String get reportDownloadsActivity => 'Жүктеулерді серверде көрсету';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Сервер әкімшісіне басқару тақтасында транскодталған жүктеулеріңізді көруге рұқсат ету';

  @override
  String get onlyDownloadOnWifi =>
      'WiFi желісіне қосылған кезде ғана жүктеп алыңыз';

  @override
  String get storage => 'Сақтау';

  @override
  String get storageUsed => 'Қолданылатын сақтау орны';

  @override
  String get manage => 'Басқару';

  @override
  String get calculating => 'Есептелуде...';

  @override
  String get downloadLocation => 'Орын жүктеп алыңыз';

  @override
  String get defaultLabel => 'Әдепкі';

  @override
  String get sdCard => 'SD карта';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android жүйесі Moonfin қолданбасына тек өзіне тиесілі қалталарға жазуға рұқсат етеді, ал бұл құрылғыда алмалы-салмалы жад жоқ. Жүктемелерді басқа қолданбалар қол жеткізе алатын жерде сақтау үшін жоғарыдағы «Жүктемелер қалтасына сақтау» баптауын қосыңыз.';

  @override
  String get saveToDownloadsFolder => 'Жүктеулер қалтасына сақтаңыз';

  @override
  String get downloadsVisibleToOtherApps =>
      'Жүктеулер/Moonfin — басқа қолданбаларға көрінеді';

  @override
  String get dangerZone => 'Қауіпті аймақ';

  @override
  String get clearAllDownloads => 'Барлық жүктеп алынғандарды өшіріңіз';

  @override
  String get original => 'Түпнұсқа';

  @override
  String get changeDownloadLocation => 'Жүктеп алу орнын өзгерту';

  @override
  String get changeDownloadLocationDescription =>
      'Жаңа жүктеп алынғандар таңдалған қалтаға сақталады. Бар жүктеп алынған файлдар ағымдағы орнында қалады және оларды Жад параметрлерінен басқаруға болады.';

  @override
  String get confirm => 'Растау';

  @override
  String get cannotWriteToFolder =>
      'Таңдалған қалтаға жазу мүмкін емес. Басқа орынды таңдаңыз немесе сақтау рұқсаттарын беріңіз.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Жүктеулер қалтасына сақтау керек пе?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Жүктеп алынған медиа құрылғыңыздағы Жүктеулер/Moonfin ішіне сақталады. Бұл файлдар галерея немесе музыка ойнатқышы сияқты басқа қолданбаларға көрінеді.\n\nБар жүктеп алынған файлдар ағымдағы орнында қалады.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Транскодтау: қалған уақыт қолжетімсіз';

  @override
  String get enable => 'Қосу';

  @override
  String get clearAllDownloadsWarning =>
      'Бұл барлық жүктеп алынған медианы жояды және оны кері қайтару мүмкін емес.';

  @override
  String get clearAll => 'Барлығын өшіру';

  @override
  String get navigationStyle => 'Навигация стилі';

  @override
  String get topBar => 'Жоғарғы жолақ';

  @override
  String get leftSidebar => 'Сол жақ бүйірлік тақта';

  @override
  String get showShuffleButton => 'Араластыру түймешігін көрсету';

  @override
  String get showGenresButton => 'Жанрларды көрсету түймесі';

  @override
  String get showFavoritesButton => 'Таңдаулыларды көрсету түймесі';

  @override
  String get showLiveTvButton => 'Тікелей эфир түймесін көрсету';

  @override
  String get showDownloadsButton => 'Жүктемелер түймесін көрсету';

  @override
  String get showLibrariesInButton =>
      'Құралдар тақтасында кітапханаларды көрсету';

  @override
  String get showLibrariesIndividually => 'Кітапханаларды жеке-жеке көрсету';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Әр кітапхананы «Кітапханалар» мәзірінде емес, шарлау жолағында жеке түйме ретінде көрсету';

  @override
  String get navbarAlwaysExpanded =>
      'Навигация жолағының белгілері әрқашан жайылсын';

  @override
  String get showSeerrButton => 'Seerr түймесін көрсету';

  @override
  String get navbarOpacity => 'Шарлау тақтасының мөлдірлігі';

  @override
  String get navbarColor => 'Шарлау тақтасының түсі';

  @override
  String get mediaBarOverlayColor => 'Қабат түсі';

  @override
  String get mediaBarOverlayOpacity => 'Қабат мөлдірсіздігі';

  @override
  String get gray => 'Сұр';

  @override
  String get darkBlue => 'Қою көк';

  @override
  String get purple => 'Күлгін';

  @override
  String get teal => 'Қызғылт';

  @override
  String get navy => 'Әскери-теңіз күштері';

  @override
  String get charcoal => 'Көмір';

  @override
  String get brown => 'Қоңыр';

  @override
  String get darkRed => 'Қою қызыл';

  @override
  String get darkGreen => 'Қою жасыл';

  @override
  String get slate => 'Шифер';

  @override
  String get indigo => 'Индиго';

  @override
  String get libraryDisplay => 'Кітапхана дисплейі';

  @override
  String get posterLabel => 'Постер';

  @override
  String get thumbnailLabel => 'Нобай';

  @override
  String get bannerLabel => 'Баннер';

  @override
  String get overridePerLibrarySettings =>
      'Әр кітапхана параметрлерін қайта анықтау';

  @override
  String get applyImageTypeToAllLibraries =>
      'Кескін түрін барлық кітапханаларға қолданыңыз';

  @override
  String get multiServerLibraries => 'Көп серверлік кітапханалар';

  @override
  String get showLibrariesFromAllServers =>
      'Барлық қосылған серверлерден кітапханаларды көрсету';

  @override
  String get mergeLibrariesByType =>
      'Фильмдер мен сериалдар кітапханаларын біріктіру';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Көпсерверлі кітапханалар қосылған кезде барлық серверге ортақ бір «Фильмдер» және бір «Сериалдар» кітапханасы көрсетіледі. Бірнеше серверде бар туынды тізімде бір рет қана шығады.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count серверде',
      one: '$count серверде',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Мына серверлерде өзгертілмеді: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Жақында қосылғандар және шыққандар';

  @override
  String get hideWatchedInRecentRows => 'Қаралғандарды жасыру';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Басты беттегі «Жақында қосылғандар» және «Жақында шыққандар» қатарларынан қаралған мазмұнды жасыру.';

  @override
  String get mergeRecentRowsByType => 'Соңғы жолдарды түрі бойынша біріктіру';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Басты беттегі «Жақында қосылғандар» және «Жақында шыққандар» жолдары үшін бірдей түрдегі бөлек кітапханаларды біріктіру.';

  @override
  String get libraryView => 'Кітапхана көрінісі';

  @override
  String get libraryStyle => 'Бейне кітапханасының стилі';

  @override
  String get libraryStyleDescription =>
      '«Классикалық» — белгіше түймелері бар бастапқы тақырып. «Заманауи» — іздеу мен атауы жазылған сұрыптау, топтастыру және сүзгі түймелері бір жолақта. «Бекітілген» — басқару элементтері мен әріптер бүйірлік панельде орналасады.';

  @override
  String get libraryStyleDescriptionPhone =>
      '«Классикалық» — белгіше түймелері бар бастапқы тақырып. «Заманауи» — іздеу жолағының астында атауы жазылған сұрыптау, топтастыру және сүзгі белгілері бар. «Бекітілген» — басқару элементтері экранның төменгі жолағында орналасады.';

  @override
  String get libraryStyleClassic => 'Классикалық';

  @override
  String get libraryStyleModern => 'Заманауи';

  @override
  String get libraryStyleDocked => 'Бекітілген';

  @override
  String get bookLibraryStyle => 'Кітап кітапханасының стилі';

  @override
  String get bookLibraryStyleDescription =>
      '«Классикалық» — ұсынылған туындының астындағы бастапқы сөрелер. «Оқу залы» — қазір оқып жатқан кітаптарыңызды үлкен карталарда көрсетеді. «Кітап дүкені» — бүкіл кітапхананы тор түрінде шолуға мүмкіндік береді.';

  @override
  String get bookLibraryStyleClassic => 'Классикалық';

  @override
  String get bookLibraryStyleReadingRoom => 'Оқу залы';

  @override
  String get bookLibraryStyleBookstore => 'Кітап дүкені';

  @override
  String get musicLibraryStyle => 'Музыкалық кітапхана стилі';

  @override
  String get musicLibraryStyleDescription =>
      '«Классикалық» — «Қайта оралу» картасының астындағы бастапқы жолдар. «Жылдам қол жеткізу» — соңғы альбомдар мен ойнату тізімдеріңіздің торынан басталады. «Әсерлі» — қазір тыңдап отырған альбомыңыздан басталады.';

  @override
  String get musicLibraryStyleClassic => 'Классикалық';

  @override
  String get musicLibraryStyleQuickAccess => 'Жылдам қолжетімділік';

  @override
  String get musicLibraryStyleImmersive => 'Иммерсивті';

  @override
  String get jumpBackIn => 'Тыңдауды жалғастыру';

  @override
  String get yourPlaylists => 'Ойнату тізімдеріңіз';

  @override
  String get fromThisAlbum => 'Осы альбомнан';

  @override
  String get searchMusic => 'Музыка іздеу';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count топтама',
      one: '$count топтама',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count басталған';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Барлық $count туындыны шолу',
      one: '$count туындыны шолу',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Кітап іздеу';

  @override
  String get libraryShowLabel => 'Көрсету';

  @override
  String get libraryAToZ => 'А–Я';

  @override
  String get libraryJumpToLetter => 'Әріпке өту';

  @override
  String get groupItemsIntoCollections => 'Элементтерді жинақтарға топтау';

  @override
  String get hideCollectionAssociatedItems =>
      'Кітапханаларды шолу кезінде жинаққа байланысты элементтерді жасыру';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Кітапхананы топтау туралы ескертпе';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Бұл параметрді пайдалану үшін Jellyfin немесе Emby серверіңіздегі кітапхананың «Көрсету» параметрлерінде «Фильмдерді жинақтарға топтау» және/немесе «Сериалдарды жинақтарға топтау» параметрлерінің қосулы екеніне көз жеткізіңіз.';

  @override
  String get libraryVisibility => 'Кітапхананың көрінуі';

  @override
  String get libraryVisibilityDescription =>
      'Әрбір кітапхананың басты бетінің көріну мүмкіндігін ауыстырып-қосқыш. Өзгерістердің күшіне енуі үшін Moonfin қолданбасын қайта іске қосыңыз.';

  @override
  String get showInNavigation => 'Навигацияда көрсету';

  @override
  String get showInLatestMedia => 'Соңғы медиада көрсету';

  @override
  String get libraryOrder => 'Кітапханалар реті';

  @override
  String get libraryOrderSubtitle => 'Кітапханаларыңыздың ретін таңдаңыз';

  @override
  String get libraryOrderDescription =>
      'Кітапханаларыңыз «Менің медиам» бөлімінде, жақында қосылғандар қатарларында және шарлау жолағында осы ретпен көрсетіледі. Бұл рет сервер аккаунтыңызға сақталады, сондықтан сіз кірген басқа қолданбалар да оны қолданады.';

  @override
  String get libraryOrderTvHint =>
      'Ерекшеленген кітапхананы жылжыту үшін солға немесе оңға басыңыз.';

  @override
  String get libraryOrderSaveFailed => 'Кітапхана ретін сақтау мүмкін болмады';

  @override
  String get sourceLibraries => 'Бастапқы кітапханалар';

  @override
  String get sourceCollections => 'Бастапқы жинақтар';

  @override
  String get excludedGenres => 'Шығарылған жанрлар';

  @override
  String get selectAll => 'Барлығын таңдаңыз';

  @override
  String itemsSelected(int count) {
    return '$count таңдалды';
  }

  @override
  String get mediaBar => 'Медиа жолағы';

  @override
  String get mediaSources => 'БАҚ көздері';

  @override
  String get behavior => 'Мінез-құлық';

  @override
  String get seconds => 'секунд';

  @override
  String get mediaBarMode => 'Медиа жолақ стилі';

  @override
  String get mediaBarModeDescription =>
      'Түрлі медиа жолақ мәнерлерінің бірін таңдаңыз немесе медиа жолағын өшіріңіз';

  @override
  String get peekHomeRows => 'Басты бет қатарларын сәл көрсету';

  @override
  String get peekHomeRowsDescription =>
      'Медиа жолағының төменгі жағында бірінші жолдың жоғарғы жартысын көрсету';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'МакД';

  @override
  String get mediaBarModeOff => 'Өшірулі';

  @override
  String get mediaBarModeBookshelf => 'Кітап сөресі';

  @override
  String get mediaBarModeGallery => 'Галерея';

  @override
  String get mediaBarModeBanner => 'Баннер';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Медиа жолағын қосыңыз';

  @override
  String get showFeaturedContentSlideshow =>
      'Үйде таңдаулы мазмұн слайдшоуын көрсету';

  @override
  String get contentType => 'Мазмұн түрі';

  @override
  String get mediaBarSourceType => 'Дереккөз';

  @override
  String get mediaBarSourceRandom => 'Кездейсоқ';

  @override
  String get mediaBarSortOrder => 'Сұрыптау реті';

  @override
  String get mediaBarSortOrderDescription =>
      'Таңдалған медиа жолағы слайдтарының көрсетілу реті';

  @override
  String get mediaBarSortDefault => 'Дереккөздің әдепкі реті';

  @override
  String get mediaBarSortRandom => 'Кездейсоқ';

  @override
  String get mediaBarSortDateAddedNewest => 'Қосылған күні (алдымен жаңалары)';

  @override
  String get mediaBarSortDateAddedOldest => 'Қосылған күні (алдымен ескілері)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Шыққан күні (жаңасынан бастап)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Шыққан күні (ескісінен бастап)';

  @override
  String get mediaBarNewReleaseBanner => 'Жаңа шығарылым баннері';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Бөлім шыққаннан кейін оның қанша уақыт бойы жаңа болып саналатыны.';

  @override
  String get mediaBarNewSeries => 'Жаңа сериал';

  @override
  String get mediaBarNewSeason => 'Жаңа маусым';

  @override
  String get mediaBarNewEpisode => 'Жаңа бөлім';

  @override
  String get mediaBarNewEpisodes => 'Жаңа бөлімдер';

  @override
  String get mediaBarNewMovie => 'Жаңа фильм';

  @override
  String get mediaBarNewReleasesSection => 'Жаңа шығарылымдар';

  @override
  String get mediaBarSourceNewReleasesAll => 'Жаңа шығарылымдар';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Жаңа сериалдарды, маусымдарды, бөлімдерді және фильмдерді белгілеу.';

  @override
  String get mediaBarNewReleaseKinds => 'Белгілер';

  @override
  String get mediaBarNewEpisodeDays => 'Жаңа бөлім мерзімі';

  @override
  String get mediaBarNewMovieDays => 'Жаңа фильм мерзімі';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Фильмнің шыққаннан кейін қанша уақыт жаңа болып саналатыны. Кинотеатр фильмдері серверлерге көбіне тұсаукесерінен біраз уақыт өткен соң түседі, сондықтан бөлімдерге қарағанда ұзағырақ мерзім қойыңыз.';

  @override
  String get mediaBarNewMovieDetail => 'Слоганды көрсету';

  @override
  String get mediaBarNewMovieDetailDescription =>
      '«Жаңа фильм» белгісінің астында фильмнің слоганы көрсетіледі. Ол болмаса, тек белгінің өзі қалады.';

  @override
  String get mediaBarFollowedFirst => 'Қарап жүрген сериалдар алдымен';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Бастаған немесе таңдаулыларға қосқан сериалдарыңыз алдымен көрсетіледі.';

  @override
  String get moviesAndTvShows => 'Фильмдер мен телешоулар';

  @override
  String get moviesOnly => 'Тек фильмдер';

  @override
  String get tvShowsOnly => 'Тек телешоулар';

  @override
  String get itemCount => 'Элемент саны';

  @override
  String get noneSelected => 'Ешқайсысы таңдалмаған';

  @override
  String get noneExcluded => 'Ешқайсысы алынып тасталмаған';

  @override
  String get autoAdvance => 'Автоматты алға жылжыту';

  @override
  String get autoAdvanceSlides => 'Келесі слайдқа автоматты түрде жылжытыңыз';

  @override
  String get autoAdvanceInterval => 'Автоматты ілгерілету аралығы';

  @override
  String get trailerPreview => 'Трейлерді алдын ала қарау';

  @override
  String get autoPlayTrailers =>
      '3 секундтан кейін медиа жолағында трейлерлерді автоматты түрде ойнату';

  @override
  String get trailerAudio => 'Трейлер дыбысы';

  @override
  String get enableTrailerAudio =>
      'Медиажолақтағы трейлерлер үшін дыбысты қосу';

  @override
  String get trailerVolume => 'Трейлер дыбыс деңгейі';

  @override
  String get trailerVolumeDescription =>
      'Медиа жолақтағы трейлерлердің дыбыс деңгейі';

  @override
  String get trailerCaptions => 'Трейлер субтитрлері';

  @override
  String get trailerCaptionsDescription =>
      'YouTube трейлерлерінде субтитрлерді көрсету';

  @override
  String get episodePreview => 'Эпизодты алдын ала қарау';

  @override
  String get mediaPreview => 'Медиа алдын ала қарау';

  @override
  String get episodePreviewDescription =>
      'Фокусталған, меңзердегі немесе ұзақ басылған карталарда 30 секундтық кірістірілген алдын ала қарауды ойнатыңыз';

  @override
  String get mediaPreviewDescription =>
      'Фокусталған, жылжытылған немесе ұзақ басылған карталарда 30 секундтық кірістірілген алдын ала қарауды ойнатыңыз';

  @override
  String get previewAudio => 'Аудионы алдын ала қарау';

  @override
  String get enablePreviewAudio =>
      'Трейлер мен эпизодты алдын ала қарау үшін дыбысты қосыңыз';

  @override
  String get previewVolume => 'Алдын ала қарау дыбыс деңгейі';

  @override
  String get previewVolumeDescription =>
      'Карточкалардағы медиа алдын ала қарау дыбысының деңгейі';

  @override
  String get latestMedia => 'Соңғы БАҚ';

  @override
  String get recentlyReleased => 'Жақында шығарылған';

  @override
  String get recentlyReleasedSeriesType =>
      'Жақында шыққан сериалдарды сұрыптау';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Басты беттегі «Жақында шыққан сериалдар» жолдарын сериал, соңғы маусым немесе соңғы бөлімнің эфирге шыққан күні бойынша сұрыптау';

  @override
  String get myMedia => 'Менің медиам';

  @override
  String get myMediaSmall => 'Менің медиам (шағын)';

  @override
  String get continueWatching => 'Көруді жалғастыру';

  @override
  String get resumeAudio => 'Аудионы жалғастыру';

  @override
  String get resumeBooks => 'Түйіндеме кітаптары';

  @override
  String get activeRecordings => 'Белсенді жазбалар';

  @override
  String get playlists => 'Ойнату тізімдері';

  @override
  String get liveTV => 'Тікелей теледидар';

  @override
  String get favoriteChannels => 'Таңдаулы арналар';

  @override
  String get resetToDefaults => 'Әдепкі мәндерге қайта орнату';

  @override
  String get homeRowPosterSize => 'Негізгі қатардағы постер өлшемі';

  @override
  String get configureImageTypeForEachRow =>
      'Әрбір қосылған басты жол үшін кескін түрін конфигурациялаңыз';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Біріктіру «Көруді жалғастыру» және «Келесі';

  @override
  String get combineBothRows => 'Екі жолды бір үй бөліміне біріктіріңіз';

  @override
  String get continueWatchingDefaultAction => 'Әдепкі әрекет';

  @override
  String get continueWatchingDefaultActionDescription =>
      '«Қарауды жалғастыру» немесе «Келесі кезекте» бөліміндегі элементті таңдағандағы әрекет';

  @override
  String get goToDetailsScreen => 'Мәліметтерге өту';

  @override
  String get playImmediately => 'Бірден ойнату';

  @override
  String get nextUpMaxDays => '«Келесі кезекте» жолындағы макс. күн саны';

  @override
  String get nextUpMaxDaysDescription =>
      'Сериал соңғы рет қаралғаннан кейін «Келесі кезекте» қатарында қанша уақыт сақталатыны';

  @override
  String daysValue(int days) {
    return '$days күн';
  }

  @override
  String get fullScreenRows => 'Жайылған негізгі бет жолдары';

  @override
  String get fullScreenRowsDescription =>
      'Негізгі бет жолдарын әр экранға бір жолмен шектеу';

  @override
  String get homeRowsPadding => 'Жол аралығы';

  @override
  String get homeRowsPaddingDescription =>
      'Басты беттегі жолдар арасындағы аралықты баптау';

  @override
  String get homeRowsPaddingClassic => 'Классикалық жол аралығы';

  @override
  String get homeRowsPaddingModern => 'Заманауи жол аралығы';

  @override
  String get homeRowsGenresAndStudios => 'Жанрлар мен студиялар';

  @override
  String get homeRowsExternalLists => 'Сыртқы тізімдер';

  @override
  String get homeRowsStreamingServices => 'Стриминг қызметтері';

  @override
  String get perRowSettings => 'Әр жол параметрлері';

  @override
  String get autoLogin => 'Автоматты түрде кіру';

  @override
  String get lastUser => 'Соңғы пайдаланушы';

  @override
  String get currentUser => 'Ағымдағы пайдаланушы';

  @override
  String get alwaysAuthenticate => 'Әрқашан аутентификация';

  @override
  String get requirePasswordWithToken =>
      'Сақталған таңбалауыш болса да құпия сөзді талап етіңіз';

  @override
  String get confirmExit => 'Шығуды растау';

  @override
  String get showConfirmationBeforeExiting =>
      'Шығу алдында растауды көрсетіңіз';

  @override
  String get blockContentWithRatings =>
      'Келесі рейтингтері бар мазмұнды блоктау:';

  @override
  String get noContentRatingsFound =>
      'Бұл серверде әлі мазмұн рейтингтері табылмады.';

  @override
  String get couldNotLoadServerRatings =>
      'Сервер рейтингтерін жүктеу мүмкін болмады. Тек сақталған рейтингтерді көрсету.';

  @override
  String get couldNotRefreshRatings =>
      'Серверден бағалауларды жаңарту мүмкін болмады. Сақталған рейтингтер көрсетілуде.';

  @override
  String get enablePinCode => 'PIN кодын қосыңыз';

  @override
  String get pinSynced => 'PIN синхрондалды';

  @override
  String get pinResetFailed =>
      'Сервердегі PIN кодын өшіру мүмкін болмады. Ол әлі де орнатылған болса, сервер әкімшісінен алып тастауды сұраңыз.';

  @override
  String get requirePinToAccess =>
      'Тіркелгіңізге кіру үшін PIN кодын талап етіңіз';

  @override
  String get changePin => 'PIN кодын өзгерту';

  @override
  String get setNewPinCode => 'Жаңа PIN кодын орнатыңыз';

  @override
  String get removePin => 'PIN кодын жою';

  @override
  String get removePinProtection => 'PIN кодты қорғауды алып тастаңыз';

  @override
  String get screensaver => 'Скринсейвер';

  @override
  String get inAppScreensaver => 'Қолданба ішіндегі скринсейвер';

  @override
  String get enableBuiltInScreensaver =>
      'Кірістірілген экран сақтағышын қосыңыз';

  @override
  String get mode => 'Режим';

  @override
  String get libraryArt => 'Кітапхана өнері';

  @override
  String get logo => 'Логотип';

  @override
  String get clock => 'Сағат';

  @override
  String get timeout => 'Үзіліс';

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get dimmingLevel => 'Күңгірттеу деңгейі';

  @override
  String get screensaverDuringAudio =>
      'Музыка мен аудиокітаптар кезінде көрсету';

  @override
  String get screensaverDuringAudioDescription =>
      'Мұқаба суреті экранда сағаттап тұрып қалмауы үшін аудио ойнап жатқанда экран қорғағышты іске қосуға рұқсат беру.';

  @override
  String get sleepAfterIdle => 'Теледидардың ұйқыға кету уақыты';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Теледидардың өз экран қорғағышы мен ұйқы таймері іске қосылуы үшін ешқандай батырма басылмай осы уақыт өткен соң Moonfin қолданбасын жабу. Кідіртілген мазмұн алдымен тоқтатылады, сондықтан жалғастыру нүктесі сақталады.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Осы уақыт ішінде ешбір түйме басылмаса, экран Apple TV құрылғысының өз экран қорғағышы мен ұйқы режиміне өтеді. Moonfin қолданбасы ашық қалады, сондықтан тоқтаған жеріңізден жалғастыра аласыз.';

  @override
  String get maxAgeRating => 'Максималды жас рейтингі';

  @override
  String get any => 'Кез келген';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Жас рейтингін талап етеді';

  @override
  String get onlyShowRatedContent => 'Тек бағаланған мазмұнды көрсетіңіз';

  @override
  String get displayClockDuringScreensaver =>
      'Скринсейвер кезінде сағатты көрсету';

  @override
  String get clockModeStatic => 'Тұрақты';

  @override
  String get clockModeBouncing => 'Секіретін';

  @override
  String get screensaverGeneralSettings => 'Жалпы параметрлер';

  @override
  String get screensaverVisualComponents => 'Көрнекі компоненттер';

  @override
  String get screensaverLibraryContent => 'Кітапхана мазмұны';

  @override
  String get screensaverBackdrop => 'Фон';

  @override
  String get screensaverBackdropBlack => 'Қара';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Тыныш';

  @override
  String get screensaverBackdropNeonPulse => 'Неон импульсі';

  @override
  String get screensaverBackdropAurora => 'Шұғыла';

  @override
  String get screensaverAdditionalComponent => 'Қосымша элемент';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin логотипі';

  @override
  String get screensaverComponentRunner => 'Жүгіруші';

  @override
  String get screensaverComponentMovement => 'Элементтердің қозғалысы';

  @override
  String get screensaverComponentPosition => 'Элементтердің орналасуы';

  @override
  String get screensaverComponentSize => 'Элементтердің өлшемі';

  @override
  String get screensaverSourceLibrariesDefault => 'Барлығы (әдепкі)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (сыншылар)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (аудитория)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Метакритикалық';

  @override
  String get metacriticUser => 'Metacritic (пайдаланушы)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Қауымдастық рейтингі';

  @override
  String get ratings => 'Рейтингтер';

  @override
  String get additionalRatings => 'Қосымша рейтингтер';

  @override
  String get mdblistWatchingNow => 'MDBList сайтында қаралуда';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count адам қарауда';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return 'Қазір $users адам қарап отыр · $movies фильм · $shows сериал';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return 'Бүгін $users адам қарады · $movies фильм · $shows сериал';
  }

  @override
  String get showMdbListAndTmdbRatings =>
      'MDBList және TMDB рейтингтерін көрсету';

  @override
  String get ratingLabels => 'Бағалау белгілері';

  @override
  String get showLabelsNextToIcons =>
      'Бағалау белгішелерінің жанында белгілерді көрсетіңіз';

  @override
  String get ratingBadges => 'Баға белгілері';

  @override
  String get showDecorativeBadges =>
      'Бағалардың артында сәндік белгілерді көрсетіңіз';

  @override
  String get episodeRatings => 'Эпизод рейтингтері';

  @override
  String get showRatingsOnEpisodes =>
      'Жеке эпизодтар бойынша рейтингтерді көрсету';

  @override
  String get ratingSources => 'Бағалау көздері';

  @override
  String get ratingSourcesDescription =>
      'Қолданбада көрсетілген бағалау көздерін қосыңыз және қайта реттеңіз';

  @override
  String get pluginDetected => 'Плагин анықталды';

  @override
  String get pluginNotDetected => 'Плагин анықталмады';

  @override
  String get pluginNotDetectedDescription =>
      'Сервер плагині қазір анықталмаған. Жергілікті параметрлер әлі де өздерінің сақталған мәндерін немесе кірістірілген әдепкі параметрлерді пайдаланады.';

  @override
  String get moonbaseAddress => 'Moonbase мекенжайы';

  @override
  String get pluginConnected => 'Қосылған';

  @override
  String pluginConnectedVersion(String version) {
    return 'Қосылған, $version нұсқасы';
  }

  @override
  String get pluginSyncOn => 'Синхрондау қосулы';

  @override
  String get pluginSyncOff => 'Синхрондау өшірулі';

  @override
  String get syncProfileDescription =>
      'Басқасын таңдағанша осы құрылғы сіз таңдаған профильмен синхрондалады.';

  @override
  String get profileAppliesEverywhere => 'Барлық жерде қолданылады';

  @override
  String get profileOverridesGlobal => 'Жалпы баптаулардан басым';

  @override
  String get profileThisDevice => 'Осы құрылғы';

  @override
  String get profileLoad => 'Жүктеу';

  @override
  String get profileLoadSubtitle => 'Серверден осы құрылғыға';

  @override
  String get profileSaveSubtitle => 'Осы құрылғыдан серверге';

  @override
  String resetNamedProfile(String profile) {
    return '$profile профилін қалпына келтіру';
  }

  @override
  String get recentRequests => 'Соңғы сұраулар';

  @override
  String get recentlyAdded => 'Жақында қосылған';

  @override
  String get trending => 'Тренд';

  @override
  String get popularMovies => 'Танымал фильмдер';

  @override
  String get movieGenres => 'Фильм жанрлары';

  @override
  String get upcomingMovies => 'Алдағы фильмдер';

  @override
  String get studios => 'Студиялар';

  @override
  String get popularSeries => 'Танымал сериялар';

  @override
  String get seriesGenres => 'Серия жанрлары';

  @override
  String get upcomingSeries => 'Алдағы серия';

  @override
  String get networks => 'Желілер';

  @override
  String get tags => 'Тегтер';

  @override
  String get genresAndTags => 'Жанрлар мен тегтер';

  @override
  String get seerrDiscoveryRows => 'Seerr ашу жолдары';

  @override
  String get seerrDiscoverSliders => 'Seerr шолу слайдерлері';

  @override
  String get yourWatchlist => 'Қарау тізіміңіз';

  @override
  String get resetRowsToDefaults => 'Жолдарды әдепкі мәндерге қайтарыңыз';

  @override
  String get enableSeerr => 'Seerr қосыңыз';

  @override
  String get showSeerrInNavigation =>
      'Навигацияда Seerr көрсету (сервер плагинін қажет етеді)';

  @override
  String get seerrUnavailable =>
      'Қолжетімсіз, себебі сервер плагині Seerr қолдауы өшірілген.';

  @override
  String get nsfwFilter => 'NSFW сүзгісі';

  @override
  String get hideAdultContent =>
      'Нәтижелерде ересектерге арналған мазмұнды жасыру';

  @override
  String get showMissingCollectionItems =>
      'Жинақтағы жетіспейтін элементтерді көрсету';

  @override
  String get showMissingCollectionItemsDesc =>
      'Жинақ беттерінде жетіспейтін элементтерді қамту';

  @override
  String get showSeerrAvailabilityBadges =>
      'Seerr қолжетімділік белгілерін көрсету';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Бүкіл қолданбадағы постерлер мен маусымдарда Seerr күйін көрсету';

  @override
  String get seerrBadgeStyle => 'Белгі стилі';

  @override
  String get seerrBadgeStyleDescription =>
      '«Белгі» Seerr күй нүктесін бұрышқа орналастырады. «Баннер» күйді постердің жоғарғы жағына жолақ етіп көрсетеді.';

  @override
  String get seerrBadgeStyleBadge => 'Белгі';

  @override
  String get seerrNotificationsSection => 'Хабарландырулар';

  @override
  String get seerrNotifyNewRequestsTitle => 'Жаңа сұраныс хабарландырулары';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Біреу сұраныс жібергенде маған хабарлау';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Сұраныс жаңартулары';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Мақұлданды, қабылданбады және кітапханаңызға қосылды';

  @override
  String get seerrNotifyIssuesTitle => 'Мәселе жаңартулары';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Жаңа мәселелер, жауаптар және шешімдер';

  @override
  String get seerrNotifyNewMediaTitle => 'Жаңа медиа қосылды';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Сервер кітапханасына қосылған кез келген жаңа медиа';

  @override
  String get seerrTestNotification => 'Сынақ хабарландыруын жіберу';

  @override
  String get seerrTestNotificationDesc =>
      'Қолданба ішіндегі және фондағы push хабарландыруларын тексеру';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString құрылғыға',
      one: '$countString құрылғыға',
    );
    return '$_temp0 жіберілді.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Қолданба ішіндегі хабарландыру жіберілді. Сервердің push-хабарландырулары қосылмаған.';

  @override
  String get seerrTestNotificationFailed =>
      'Сынақ хабарландыруын жіберу сәтсіз аяқталды';

  @override
  String get seerrPushServerStatus => 'Серверлік push';

  @override
  String get seerrPushDeviceStatus => 'Құрылғыдағы push';

  @override
  String get seerrPushDeviceRegistered => 'Тіркелген';

  @override
  String get seerrPushDeviceNotRegistered => 'Тіркелмеген';

  @override
  String get notificationsTitle => 'Хабарландырулар';

  @override
  String get notificationsSettingsSubtitle =>
      'Серверіңізден келетін ескертулер, тыныш сағаттар және тарих';

  @override
  String get notificationsSeerrLink =>
      'Қандай сұраныс, мәселе және кітапхана ескертулерін алатыныңызды таңдаңыз';

  @override
  String get notificationsLibrarySection => 'Медиатека';

  @override
  String get notificationsNewEpisodes => 'Жаңа бөлімдер';

  @override
  String get notificationsNewEpisodesDescription =>
      'Фильмдер туралы хабарландырулар әрдайым келеді. Сіз қарайтын сериалдар — таңдаулыларға қосқан не бастап қойған сериалдарыңыз.';

  @override
  String get notificationsNewEpisodesAll => 'Барлық сериалдар';

  @override
  String get notificationsNewEpisodesWatching => 'Тек мен қарайтын сериалдар';

  @override
  String get notificationsRecordings => 'Жазбалар';

  @override
  String get notificationsRecordingsSubtitle =>
      'Жоспарлаған жазбаңыз аяқталғанда не қате шыққанда';

  @override
  String get notificationsOtherSection => 'Басқа';

  @override
  String get quietHours => 'Тыныш сағаттар';

  @override
  String get quietHoursSubtitle =>
      'Телефон хабарландыруларын кідіртіп, тыныш сағаттар аяқталғанда бір қорытынды жіберу';

  @override
  String get quietHoursStart => 'Басталуы';

  @override
  String get quietHoursEnd => 'Аяқталуы';

  @override
  String get notificationHistory => 'Хабарландырулар тарихы';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString оқылмаған',
      one: '$countString оқылмаған',
      zero: 'Оқылмағаны жоқ',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Әзірге хабарландырулар жоқ';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString құрылғыға',
      one: '$countString құрылғыға',
    );
    return '$_temp0 жіберілді.';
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
      other: '$countString құрылғы енді тіркеуде жоқ, сондықтан алып тасталды.',
      one: '$countString құрылғы енді тіркеуде жоқ, сондықтан алып тасталды.',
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
      other: '$countString құрылғымен байланысу мүмкін болмады.',
      one: '$countString құрылғымен байланысу мүмкін болмады.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Қолданба ішіндегі хабарландыру жіберілді. Push-хабарландыруларға тіркелген құрылғылар жоқ.';

  @override
  String get notificationChannelGeneral => 'Жалпы';

  @override
  String get notificationChannelRequests => 'Жаңа сұраныстар';

  @override
  String get notificationChannelRequestUpdates => 'Сұраныс жаңартулары';

  @override
  String get notificationChannelIssues => 'Мәселелер';

  @override
  String get notificationChannelNewMedia => 'Жаңа медиа';

  @override
  String get notificationChannelReminders => 'Еске салулар';

  @override
  String get notificationChannelMessages => 'Сервер хабарламалары';

  @override
  String get notificationChannelWatchParty => 'Бірлесіп қарау';

  @override
  String get notificationChannelRecordings => 'Жазбалар';

  @override
  String loggedInAs(String username) {
    return 'Кірген пайдаланушы: $username';
  }

  @override
  String get discoverRows => 'Seerr ашу беті';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Seerr негізгі бетінде көрсетілетін жолдарды қосыңыз. Ретін өзгерту үшін сүйреңіз. Жеке рет Moonbase-пен синхрондалады.';

  @override
  String get discoverRowsDescription =>
      'Seerr негізгі бетінде көрсетілетін жолдарды қосыңыз. Ретін өзгерту үшін сүйреңіз. Жеке рет Moonbase-пен синхрондалады.';

  @override
  String get enabled => 'Қосылған';

  @override
  String get hidden => 'Жасырын';

  @override
  String get aboutTitle => 'туралы';

  @override
  String versionValue(String version) {
    return '$version нұсқасы';
  }

  @override
  String get openSourceLicenses => 'Ашық бастапқы лицензиялар';

  @override
  String get sourceCode => 'Бастапқы код';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Қазір жаңартуларды тексеріңіз';

  @override
  String get checksLatestDesktopRelease =>
      'Осы платформа үшін соңғы жұмыс үстелі шығарылымын тексереді';

  @override
  String get youAreUpToDate => 'Сіз жаңасыз.';

  @override
  String get couldNotCheckForUpdates =>
      'Дәл қазір жаңартуларды тексеру мүмкін емес.';

  @override
  String get noCompatibleUpdate =>
      'Бұл платформа үшін үйлесімді жаңарту бумасы табылмады.';

  @override
  String get updateChecksNotSupported =>
      'Бұл платформада жаңартуды тексеруге қолдау көрсетілмейді.';

  @override
  String get updateNotificationsDisabled =>
      'Жаңарту хабарландырулары өшірілген.';

  @override
  String get pleaseWaitBeforeChecking => 'Қайта тексермес бұрын күте тұрыңыз.';

  @override
  String get latestUpdateAlreadyShown => 'Соңғы жаңарту әлдеқашан көрсетілді.';

  @override
  String get updateAvailable => 'Жаңарту қолжетімді.';

  @override
  String updateAvailableVersion(String version) {
    return 'Жаңарту қолжетімді: v$version';
  }

  @override
  String get updateNotifications => 'Хабарландыруларды жаңарту';

  @override
  String get showWhenUpdatesAvailable =>
      'Жаңартулар қолжетімді болған кезде көрсету';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version қолжетімді';
  }

  @override
  String get readReleaseNotes => 'Шығарылым жазбаларын оқыңыз';

  @override
  String get downloadingUpdate => 'Жаңарту жүктеп алынуда...';

  @override
  String get updateDownloadFailed => 'Жаңарту жүктелмеді. Қайталап көріңіз.';

  @override
  String get openReleasesPage => 'Шығармалар бетін ашыңыз';

  @override
  String get navigation => 'Навигация';

  @override
  String get watchedIndicatorsBackdrops => 'Қаралған көрсеткіштер, фон';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Фокус түсі, қаралған индикаторлар, фон';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar стилі, құралдар тақтасының түймелері, сыртқы түрі';

  @override
  String get featuredContentAppearance => 'Таңдаулы мазмұн, сыртқы түрі';

  @override
  String gbValue(String value) {
    return '$value ГБ';
  }

  @override
  String mbValue(int value) {
    return '$value МБ';
  }

  @override
  String get imageCacheLimit => 'Кескін кэшінің шегі';

  @override
  String get clearImageCache => 'Кескін кэшін тазалау';

  @override
  String get imageCacheCleared => 'Кескін кэші тазаланды';

  @override
  String get clear => 'Тазалау';

  @override
  String get browse => 'Шолу';

  @override
  String get noResults => 'Нәтиже жоқ';

  @override
  String get seerrAvailableStatus => 'Қол жетімді';

  @override
  String get seerrRequestedStatus => 'Сұралған';

  @override
  String get seerrDownloading => 'Жүктеп алынуда';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Жүктеп алынуда · $done / $total';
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
    return 'Жүктелуде · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Импортталуда';

  @override
  String get seerrWaitingForImport => 'Жүктеп алынды, импорт күтілуде';

  @override
  String get seerrDownloadStalled => 'Тоқтап тұр';

  @override
  String get seerrDownloadFailed => 'Жүктеп алу сәтсіз аяқталды';

  @override
  String get seerrImportBlocked => 'Импорт бұғатталды';

  @override
  String get seerrNotFoundYet => 'Әлі табылмады';

  @override
  String get seerrSearchingIndexers => 'Индексерлерден ізделуде';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Әлі табылмады · $when ізделді';
  }

  @override
  String get seerrNotAvailableYet => 'Әлі қолжетімді емес';

  @override
  String seerrAvailableOn(String date) {
    return 'Қолжетімді: $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Келесі бөлім: $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Басқа шығарылымды алу';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service қызметі $release шығарылымын жүктеу клиентінен алып тастап, қайта жүктелмеуі үшін бұғаттайды және басқа шығарылымды іздейді.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Алып тасталды. $service қызметі басқа шығарылымды іздеуде.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Жүктеуді алып тастау мүмкін болмады';

  @override
  String itemsCount(int count) {
    return '$count Элемент';
  }

  @override
  String get seerrSettings => 'Seerr параметрлері';

  @override
  String get requestMore => 'Қосымша сұрау';

  @override
  String get requestMore4k => '4K сапасында тағы сұрау';

  @override
  String get request => 'Сұраныс';

  @override
  String get request4k => '4K сұрау';

  @override
  String get requested4k => '4K сұралды';

  @override
  String get cancelRequest => 'Сұраныстан бас тарту';

  @override
  String get cancelRequest4k => '4K сұранысынан бас тарту';

  @override
  String get playInMoonfin => 'Moonfin ойынында ойнаңыз';

  @override
  String get requestedByLabel => 'Сұраған';

  @override
  String requestedByName(String name) {
    return 'Сұраған: $name';
  }

  @override
  String get manageRequests => 'Сұраныстарды басқару';

  @override
  String get watchlist => 'Қарау тізімі';

  @override
  String get onWatchlist => 'Қарау тізімінде';

  @override
  String get approve => 'Мақұлдау';

  @override
  String get declineAction => 'Бас тарту';

  @override
  String get similar => 'Ұқсас';

  @override
  String get recommendations => 'Ұсыныстар';

  @override
  String cancelRequestForTitle(String title) {
    return '«$title» сұранысы болдырылмасын ба?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '«$title» үшін $count сұраныс болдырылмасын ба?';
  }

  @override
  String get keep => 'Сақтау';

  @override
  String get removeRequest => 'Сұранысты жою';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Сіздің «$title» бойынша сәтсіз сұранысыңыз жойылады. Кейін қайта сұрай аласыз.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Сұраныс алып тасталмады. Оған қайта әрекет жасалған немесе бір бөлігі келіп түскен.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return '$name жіберген «$title» бойынша сәтсіз сұраныс жойылады. Ол кейін қайта сұрай алады.';
  }

  @override
  String get removeFailedRequestError =>
      'Сұранысты алып тастау мүмкін болмады. Қайта әрекет етіңіз.';

  @override
  String get itemNotFoundInLibrary =>
      'Элемент Moonfin кітапханасынан табылмады';

  @override
  String get errorSearchingLibrary => 'Кітапхананы іздеу қатесі';

  @override
  String budgetAmount(String amount) {
    return 'Бюджеті: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Табысы: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type сұрау';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return '4K форматында сұрау: $type';
  }

  @override
  String get submitRequest => 'Сұраныс жіберу';

  @override
  String get allSeasons => 'Барлық маусымдар';

  @override
  String get seerrSeriesContinuing =>
      'Сериал жалғасуда · Келесі маусымдарды сұрауға болады';

  @override
  String get seerrSeriesMatchDescription =>
      'Бұл сериалды автоматты түрде сәйкестендіру мүмкін болмады. Төменнен дұрысын таңдаңыз.';

  @override
  String get seerrSeriesNoMatch =>
      'Бұл сериалға сәйкестік табылмады, сондықтан оған сұраныс жіберу мүмкін емес.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr қызметі бұл сериалға сәйкестік таба алмады немесе оған қосылу мүмкін болмады. Қайта әрекет етіңіз немесе сериалды Seerr қызметінде тексеріңіз.';

  @override
  String get advancedOptions => 'Қосымша опциялар';

  @override
  String get noServiceServersConfigured =>
      'Ешбір қызмет серверлері конфигурацияланбаған';

  @override
  String get server => 'Сервер';

  @override
  String get qualityProfile => 'Сапа профилі';

  @override
  String get rootFolder => 'Түбірлік қалта';

  @override
  String get showMore => 'Көбірек көрсету';

  @override
  String get appearances => 'Фильмография';

  @override
  String get crewSection => 'Экипаж';

  @override
  String get noRequests => 'Сұраныс жоқ';

  @override
  String get pendingStatus => 'Күтуде';

  @override
  String get declinedStatus => 'Қабылданбады';

  @override
  String get partiallyAvailable => 'Ішінара қол жетімді';

  @override
  String get downloadingStatus => 'Жүктеп алынуда';

  @override
  String get approvedStatus => 'Бекітілді';

  @override
  String get notRequestedStatus => 'Сұралған жоқ';

  @override
  String get blocklistedStatus => 'Тізімге тыйым салынған';

  @override
  String get deletedStatus => 'Жойылды';

  @override
  String get failedStatus => 'Сәтсіз';

  @override
  String get processingStatus => 'Өңделуде';

  @override
  String modifiedByName(String name) {
    return 'Өзгерткен: $name';
  }

  @override
  String get completedStatus => 'Аяқталды';

  @override
  String get requestErrorDuplicate => 'Бұл атау бұрын сұралған';

  @override
  String get requestErrorQuota => 'Сұраныс шегіне жетті';

  @override
  String get requestErrorBlocklisted => 'Бұл атау бұғаттау тізімінде';

  @override
  String get requestErrorNoSeasons => 'Сұрауға маусым қалмады';

  @override
  String get requestErrorPermission => 'Бұл сұранысты жасауға рұқсатыңыз жоқ';

  @override
  String get seerrRequestsTitle => 'Сұраныстар';

  @override
  String get seerrIssuesTitle => 'Мәселелер';

  @override
  String get sortNewest => 'Ең жаңа';

  @override
  String get sortLastModified => 'Соңғы өзгертілген';

  @override
  String get noIssues => 'Мәселе жоқ';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$limit фильм сұранысының $remaining қалды';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$limit маусым сұранысының $remaining қалды';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name құрамында';
  }

  @override
  String get viewCollection => 'Жинақты ашу';

  @override
  String get requestCollection => 'Жинақты сұрау';

  @override
  String requestMoviesCount(int count) {
    return '$count фильм сұрау';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$total ішінен $current сұралуда...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count фильм сұралды';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$total фильмнің $ok сұралды';
  }

  @override
  String get reportIssue => 'Мәселе туралы хабарлау';

  @override
  String get issueTypeVideo => 'Бейне';

  @override
  String get issueTypeAudio => 'Аудио';

  @override
  String get issueTypeMetadata => 'Мәліметтер немесе суреттер';

  @override
  String get issueTypeVersion => 'Қате нұсқа немесе басылым';

  @override
  String get issueDetailsOptional => 'Толығырақ (міндетті емес)';

  @override
  String get issueDetailsRequiredHint =>
      '«Басқа» санатында хабарлау үшін мәселені сипаттаңыз.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Ең көбі $max таңба пайдаланыңыз.';
  }

  @override
  String get issueReportPrivate =>
      'Хабарламаңызды тек сіз бен әкімшілер көреді.';

  @override
  String get issueReportSharedWithTracker =>
      'Хабарламаңызды Silo ішінде тек сіз бен әкімшілер көреді. Ол сіздің атыңызбен бірге әкімшілер қолданатын мәселелер трекеріне де жіберіледі.';

  @override
  String get issueReported => 'Мәселе туралы хабарланды';

  @override
  String get issueStatusDismissed => 'Қабылданбады';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count шағым',
      one: '$count шағым',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Хабарлаған: $name және тағы $count адам';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Пікірлер сервер әкімшілері қолданатын мәселелер трекеріне де жіберіледі.';

  @override
  String get withdrawIssueAction => 'Мәселені қайтарып алу';

  @override
  String get withdrawIssueConfirm =>
      'Бұл мәселе қайтарып алынсын ба? Сіздің хабарламаңыз бен пікірлеріңіз жойылады.';

  @override
  String get deleteSiloIssueConfirm =>
      'Бұл мәселе жойылсын ба? Оның хабарламалары мен хронологиясы жойылады. Мәселелер трекеріндегі көшірмесі сақталады.';

  @override
  String get issueReportDisabled =>
      'Бұл серверде мәселелер туралы хабарлау өшірілген.';

  @override
  String get issueReportUnavailable => 'Бұл мазмұн сізге енді қолжетімсіз.';

  @override
  String get issueReportQuota =>
      'Сізде ашық мәселелер тым көп. Олардың біразы шешілгеннен кейін жаңасын жібере аласыз.';

  @override
  String get issueReportLater =>
      'Қазір бұдан көп мәселе туралы хабарлай алмайсыз. Кейінірек қайта әрекет етіңіз.';

  @override
  String get issueReportFailed =>
      'Бұл мәселе туралы хабарлау мүмкін болмады. Қайта әрекет етіңіз.';

  @override
  String get issueActionFailed =>
      'Бұл мәселені жаңарту мүмкін болмады. Қайта әрекет етіңіз.';

  @override
  String get whatsWrong => 'Не дұрыс емес?';

  @override
  String get allEpisodes => 'Барлық эпизодтар';

  @override
  String get episode => 'Эпизод';

  @override
  String get openStatus => 'Ашық';

  @override
  String get resolvedStatus => 'Шешілді';

  @override
  String get resolveAction => 'Шешу';

  @override
  String get reopenAction => 'Қайта ашу';

  @override
  String reportedByName(String name) {
    return 'Хабарлаған: $name';
  }

  @override
  String commentsCount(int count) {
    return '$count пікір';
  }

  @override
  String get addComment => 'Пікір қосу';

  @override
  String get deleteIssueConfirm => 'Бұл мәселе жойылсын ба?';

  @override
  String get submitReport => 'Хабарламаны жіберу';

  @override
  String get tmdbScore => 'TMDB ұпайы';

  @override
  String get releaseDateLabel => 'Шығарылған күні';

  @override
  String get firstAirDateLabel => 'Алғашқы эфир күні';

  @override
  String get revenueLabel => 'Кіріс';

  @override
  String get runtimeLabel => 'Орындалу уақыты';

  @override
  String get budgetLabel => 'Бюджет';

  @override
  String get originalLanguageLabel => 'Түпнұсқа тілі';

  @override
  String get seasonsLabel => 'Маусымдар';

  @override
  String get episodesLabel => 'Эпизодтар';

  @override
  String get access => 'Қол жеткізу';

  @override
  String get add => 'Қосу';

  @override
  String get address => 'Мекенжай';

  @override
  String get analytics => 'Аналитика';

  @override
  String get catalog => 'Каталог';

  @override
  String get content => 'Мазмұны';

  @override
  String get copy => 'Көшіру';

  @override
  String get create => 'Жасау';

  @override
  String get disable => 'Өшіру';

  @override
  String get done => 'Дайын';

  @override
  String get edit => 'Өңдеу';

  @override
  String get encoding => 'Кодтау';

  @override
  String get error => 'Қате';

  @override
  String get forward => 'Алға';

  @override
  String get general => 'Жалпы';

  @override
  String get go => 'Бар';

  @override
  String get install => 'Орнату';

  @override
  String get installed => 'Орнатылған';

  @override
  String get interval => 'Интервал';

  @override
  String get name => 'Аты';

  @override
  String get networking => 'Желі құру';

  @override
  String get next => 'Келесі';

  @override
  String get path => 'Жол';

  @override
  String get paused => 'Кідіртілді';

  @override
  String get permissions => 'Рұқсаттар';

  @override
  String get processing => 'Өңдеу';

  @override
  String get profile => 'Профиль';

  @override
  String get provider => 'Провайдер';

  @override
  String get refresh => 'Жаңарту';

  @override
  String get remote => 'Қашықтағы';

  @override
  String get rename => 'Атын өзгерту';

  @override
  String get revoke => 'Күшін жою';

  @override
  String get role => 'Рөл';

  @override
  String get root => 'Түбір';

  @override
  String get run => 'Жүгіру';

  @override
  String get search => 'Іздеу';

  @override
  String get select => 'таңдаңыз';

  @override
  String get send => 'Жіберу';

  @override
  String get sessions => 'Сеанстар';

  @override
  String get set => 'Орнату';

  @override
  String get status => 'Күй';

  @override
  String get stop => 'Тоқтату';

  @override
  String get streaming => 'Ағын';

  @override
  String get time => 'Уақыт';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Жою';

  @override
  String get up => 'Жоғары';

  @override
  String get update => 'Жаңарту';

  @override
  String get upload => 'Жүктеп салу';

  @override
  String get unmute => 'Дыбысты қосу';

  @override
  String get mute => 'Дыбысты өшіру';

  @override
  String get branding => 'Брендинг';

  @override
  String get adminDrawerDashboard => 'Бақылау тақтасы';

  @override
  String get adminDrawerAnalytics => 'Аналитика';

  @override
  String get adminDrawerSettings => 'Параметрлер';

  @override
  String get adminDrawerBranding => 'Брендинг';

  @override
  String get adminDrawerUsers => 'Пайдаланушылар';

  @override
  String get adminDrawerLibraries => 'Медиатекалар';

  @override
  String get adminDrawerDisplay => 'Көрсету';

  @override
  String get adminDrawerMetadata => 'Метадеректер';

  @override
  String get adminDrawerNfo => 'NFO параметрлері';

  @override
  String get adminDrawerTranscoding => 'Транскодтау';

  @override
  String get adminDrawerResume => 'Жалғастыру';

  @override
  String get adminDrawerStreaming => 'Ағын';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Құрылғылар';

  @override
  String get adminDrawerActivity => 'Белсенділік';

  @override
  String get adminDrawerNetworking => 'Желі құру';

  @override
  String get adminDrawerApiKeys => 'API кілттері';

  @override
  String get adminDrawerBackups => 'Сақтық көшірмелер';

  @override
  String get adminDrawerLogs => 'Журналдар';

  @override
  String get adminDrawerScheduledTasks => 'Жоспарланған тапсырмалар';

  @override
  String get adminDrawerPlugins => 'Плагиндер';

  @override
  String get adminDrawerRepositories => 'Репозиторийлер';

  @override
  String get adminDrawerLiveTv => 'Тікелей теледидар';

  @override
  String get adminExitTooltip => 'Әкімшіден шығыңыз';

  @override
  String get adminPremiereNoteLiveTv =>
      'Тікелей эфир үшін Emby Premiere қажет. Онсыз сервер арналарды импорттамайды және ештеңе жазбайды.';

  @override
  String get adminPremiereNoteBackups =>
      'Сынақ мерзімі аяқталғаннан кейін «Backup & Restore» үшін Emby Premiere қажет болады.';

  @override
  String get adminGeneralRunAtStartup => 'Жүйе қосылғанда серверді іске қосу';

  @override
  String get adminGeneralLaunchWebApp =>
      'Сервер іске қосылғанда веб-қолданбаны браузерде ашу';

  @override
  String get adminGeneralBannerText => 'Басты экран баннерінің мәтіні';

  @override
  String get adminGeneralBannerTextHelp =>
      'Барлық пайдаланушының басты экранында көрсетіледі';

  @override
  String get adminGeneralSectionMaintenance =>
      'Техникалық қызмет көрсету режимі';

  @override
  String get adminGeneralMaintenanceMode =>
      'Серверді техникалық қызмет көрсету режиміне ауыстыру';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Пайдаланушылар тек техникалық қызмет көрсету хабарламасын көреді.';

  @override
  String get adminGeneralMaintenanceMessage =>
      'Техникалық қызмет көрсету хабарламасы';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Әр пайдаланушының өз тілінде жалпы хабарлама көрсету үшін бос қалдырыңыз.';

  @override
  String get adminGeneralSectionUpdates => 'Автоматты жаңартулар';

  @override
  String get adminGeneralAutoUpdate => 'Серверді автоматты түрде жаңарту';

  @override
  String get adminGeneralAutoRestart =>
      'Жаңартуларды қолдану үшін автоматты түрде қайта іске қосу';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Сервер тек белсенді пайдаланушылар болмаған кезде ғана қайта іске қосылады.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Жүйелік оқиғадан кейін ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      '14 күндік тегін сынақ мерзімінен кейін Emby Premiere қажет';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby сервері сақтық көшірмені өзінің «Backup & Restore» плагині арқылы жасайды.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      '«Backup & Restore» плагині орнатылмаған. Бұл сервердің сақтық көшірмесін жасау үшін оны плагиндер каталогынан орнатыңыз.';

  @override
  String get adminEmbyBackupNow => 'Қазір сақтық көшірме жасау';

  @override
  String get adminEmbyFullBackup => 'Толық сақтық көшірме';

  @override
  String get adminEmbyLightBackups => 'Дерекқор сақтық көшірмелері';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return '$name көшірмесі қалпына келтірілсін бе? Ол осы сервердің кітапханаларын, баптауларын, пайдаланушылары мен құпиясөздерін ауыстырады, соңында сервер өшіріледі. Оны өзіңіз қайта іске қосуыңыз қажет болуы мүмкін.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Сервер ID нөмірін қалпына келтіру';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Бір сақтық көшірмені бірнеше серверге қалпына келтірген кезде мұны өшіріп қойыңыз.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Қалпына келтіру аяқталды, сервер өшірілуде. Өздігінен қайта іске қосылмаса, оны қолмен іске қосыңыз.';

  @override
  String get adminHiddenRemotely =>
      'Қашықтан қосылғанда кіру экрандарынан жасыру';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Бұрын кірмеген құрылғылардың кіру экрандарынан жасыру';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Бұл пайдаланушының бір уақытта қанша бейне ойната алатынын шектейді.';

  @override
  String get adminUnlimited => 'Шексіз';

  @override
  String get adminAutoRemoteQuality =>
      'Қашықтан ойнатудың автоматты сапасы (Мбит/с)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Ойнатқышта автоматты сапа таңдалғанда қашықтан қосылу үшін қолданылады. Автоматты түрде анықтау үшін бос қалдырыңыз.';

  @override
  String get adminAllowCameraUpload => 'Камерадан жүктеп салуға рұқсат беру';

  @override
  String get adminAllowSubtitleDownloading =>
      'Субтитрлерді жүктеп алуға рұқсат беру';

  @override
  String get adminAllowMediaConversion => 'Медианы түрлендіруге рұқсат беру';

  @override
  String get adminAllowSyncTranscoding =>
      'Транскодтауды қажет ететін файлдарды жүктеп алуға рұқсат беру';

  @override
  String get adminAllowSharingPersonalItems =>
      'Ойнату тізімдерін басқа пайдаланушылармен бөлісуге рұқсат беру';

  @override
  String get adminAllowPreferenceAccess =>
      'Өз құпиясөзі мен профиль суретін өзгертуге рұқсат беру';

  @override
  String get adminTagMode => 'Тег режимі';

  @override
  String get adminEmbyConnect => 'Emby Қосылу';

  @override
  String get adminEmbyConnectUser =>
      'Emby Connect пайдаланушы аты немесе эл. поштасы';

  @override
  String get adminEmbyConnectHelp =>
      'Бұл пайдаланушыға сервер мекенжайын білмей-ақ кез келген Emby қолданбасынан кіруге мүмкіндік береді.';

  @override
  String get adminEmbyConnectLink => 'Байланыстыру';

  @override
  String get adminEmbyConnectUnlink => 'Байланысты үзу';

  @override
  String get adminEmbyConnectLinked =>
      'Emby Connect есептік жазбасына байланыстырылған';

  @override
  String get adminEmbyConnectPending =>
      'Шақыру жіберілді. Оны қабылдағаннан кейін байланыс орнатылады.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect байланысы алып тасталды';

  @override
  String get adminEmbyConnectNotFound =>
      'Мұндай пайдаланушы аты немесе эл. поштасы бар Emby Connect есептік жазбасы табылмады.';

  @override
  String get adminLibImportPlaylists => 'Ойнату тізімі файлдарын импорттау';

  @override
  String get adminLibExcludeFromSearch => 'Жалпы іздеуден алып тастау';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Тек мәжбүрлі субтитрлерді жүктеп алу';

  @override
  String get adminLibImportCollections =>
      'Метадеректер жүктеушілерінен жинақтарды импорттау';

  @override
  String get adminLibThumbnailInterval =>
      'Алдын ала қарау нобайларының аралығы';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Әр $count секунд сайын';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Тарау белгілерінде';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Алдын ала қарау нобайларын медиа қалталарына сақтау';

  @override
  String get adminLibrarySectionMarkers => 'Кіріспе белгілері';

  @override
  String get adminLibIntroDetection => 'Кіріспелерді анықтау';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Кітапхананы сканерлеу кезінде кіріспелерді анықтау';

  @override
  String get adminProviderEmbyGuide => 'Emby телебағдарлама деректері';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Арналар топтамасын таңдаңыз. Егер ештеңе көрсетілмесе, пошта индексін тексеріңіз. Топтамалар үшін Emby Premiere қажет.';

  @override
  String get adminLiveTvWakeServer => 'Жазбалар үшін серверді ояту';

  @override
  String get adminDrawerLiveTvChannels => 'Тікелей эфир арналары';

  @override
  String get adminPageDescLiveTvChannels =>
      'Арналарды қосып-өшіріп, ретін белгілеңіз';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Әзірге арналар жоқ. Тюнер бапталған соң және сервер оның арналарын импорттағаннан кейін олар осында көрсетіледі.';

  @override
  String get adminTranscodingHwaAdvanced => 'Кеңейтілген';

  @override
  String get adminTranscodingHwaHelp =>
      'Кеңейтілген режим аппараттық кодектерді таңдауға және реттеуге мүмкіндік береді.';

  @override
  String get adminTranscodingHwDecoders => 'Қалаулы аппараттық декодерлер';

  @override
  String get adminTranscodingHwEncoders => 'Қалаулы аппараттық энкодерлер';

  @override
  String get adminTranscodingTempPathHelp =>
      'Транскодер жұмыс файлдарын сақтайтын орын. Сервердің деректер қалтасын пайдалану үшін бос қалдырыңыз.';

  @override
  String get adminTranscodingThrottleHelp =>
      'CPU жүктемесін азайту үшін жеткілікті буфер жиналған соң транскодтауды баяулатады.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Аудио арналары біріктірілгенде (downmix) дыбыс деңгейін арттырады. 1 мәні бастапқы дыбыс деңгейін сақтайды.';

  @override
  String get adminTranscodingFontExtraction =>
      'Қаріптерді нақты уақытта бөліп алуға рұқсат беру';

  @override
  String get adminTranscodingMaxResolution =>
      'Ең жоғары транскодтау ажыратымдылығы';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Қолданба қандай сапаны сұраса да, әрбір транскодтауға қойылатын шектеу.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Бағдарламалық транскодтаудағы реңк сәйкестендіру';

  @override
  String get adminTranscodingToneMapHardware =>
      'Аппараттық транскодтаудағы реңк сәйкестендіру';

  @override
  String get adminTranscodingToneMapHelp =>
      'HDR бейнесі транскодталған кезде күңгірт әрі солғын көрінбеуін қамтамасыз етеді.';

  @override
  String get adminNetworkingLocalAddress => 'Жергілікті IP мекенжайы';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Сервер қолданбаларға беретін жергілікті мекенжай. Автоматты түрде анықтау үшін бос қалдырыңыз.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS қосылымы кері прокси арқылы өңделеді';

  @override
  String get adminNetworkingExternalDomain => 'Сыртқы домен';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Қашықтан қосылуға арналған домен немесе динамикалық DNS атауы (протокол мен портсыз). Арнайы сертификат үшін қажет.';

  @override
  String get adminNetworkingUpnp => 'Порттарды автоматты бағыттауды қосу';

  @override
  String get adminNetworkingUpnpHelp =>
      'UPnP арқылы сыртқы портты жергілікті портқа бағыттауға тырысады. Кейбір роутерлер мұны қолдамайды.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Клиент мекенжайлары үшін прокси тақырыптарын оқу';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Әр клиенттің мекенжайын табу үшін X-Forwarded-For сияқты тақырыптарды пайдаланады. Тек кері прокси арқылы жұмыс істегенде ғана қосыңыз.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Тек қашықтағы мекенжайларды қамтығанда';

  @override
  String get adminNetworkingIpv4Only => 'Шығыс сұраулар үшін IPv4 қолдану';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Метадеректер провайдерлері мен басқа қызметтерге IPv6 арқылы қол жеткізу мүмкін болмаған кезде.';

  @override
  String get adminOnePerLine => 'Әр жолға біреуден';

  @override
  String get adminStreamingStreamLimit =>
      'Бір уақыттағы бейне ағындарының ең көп саны';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Серверде бір уақытта қанша бейне ойнатыла алатынын көрсетеді. 0 мәні шектеу жоқ екенін білдіреді.';

  @override
  String get adminSyncJobsConversions => 'Түрлендіру жұмыстары';

  @override
  String get adminSyncJobsDownloads => 'Жүктеп алу жұмыстары';

  @override
  String get adminSyncJobsEmpty => 'Жұмыстар жоқ';

  @override
  String get adminSyncJobCancel => 'Жұмыстан бас тарту';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return '$name жұмысынан бас тартып, тізімнен алып тастау керек пе?';
  }

  @override
  String get adminSyncJobConverting => 'Түрлендірілуде';

  @override
  String get adminSyncJobReady => 'Тасымалдауға дайын';

  @override
  String get adminSyncJobTransferring => 'Тасымалдануда';

  @override
  String get adminSyncJobCompletedWithError => 'Қателермен аяқталды';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемент',
      one: '$count элемент',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Мәліметтер қоры';

  @override
  String get adminPageDescDatabase => 'Кэш өлшемі және күтімі';

  @override
  String get adminDatabaseWarning =>
      'Бұл кеңейтілген баптаулар. Өзгертуге нақты себеп болмаса, әдепкі мәндерінде қалдырыңыз.';

  @override
  String get adminDatabaseCacheSize => 'Дерекқор кэшінің өлшемі (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Сервер әр дерекқор файлының қанша бөлігін жадта сақтайтынын көрсетеді. Үлкен мән сервер жұмысын жылдамдатуы мүмкін. Қайта іске қосқаннан кейін күшіне енеді.';

  @override
  String get adminDatabaseOptimize =>
      'Сервер жұмысын аяқтағанда дерекқорды оңтайландыру';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Әдетте бұл ештеңе істемейді, бірақ кейде сервер сұрауларын жақсарту үшін талдау жүргізеді. Жұмысты аяқтау ұзағырақ созылуы мүмкін.';

  @override
  String get adminDatabaseAnalysisLimit => 'Талдау жолдарының шегі';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Оңтайландыру кезеңі әр индекстен шамамен қанша жол оқитынын көрсетеді. Көбірек жол дәлірек нәтиже береді, бірақ жұмысты аяқтауды баяулатуы мүмкін.';

  @override
  String get adminDatabaseVacuum => 'Келесі іске қосуда дерекқорды ықшамдау';

  @override
  String get adminDatabaseVacuumHelp =>
      'Дерекқор файлын ең аз орын алатындай етіп қайта құрастырады, бұл өнімділікті жақсартуы мүмкін. Бұл процесс кезінде серверді пайдалану мүмкін емес және барысы көрсетілмейді, сондықтан оны мәжбүрлеп жаппаңыз. Осы іске қосудан кейін бұл баптау өзі өшіріледі.';

  @override
  String get adminDrawerCinemaIntros => 'Кино кіріспелері';

  @override
  String get adminPageDescCinemaIntros =>
      'Ойнату алдындағы трейлерлер мен кіріспелер';

  @override
  String get adminCinemaIntrosPlayBefore =>
      'Кіріспелерді мыналардың алдында ойнату';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Жаңа және алдағы фильмдердің трейлерлерін қосу';

  @override
  String get adminCinemaIntrosOlder => 'Ескі фильмдердің трейлерлерін қосу';

  @override
  String get adminCinemaIntrosLibrary =>
      'Кітапханаларымдағы фильмдердің трейлерлерін қосу';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Жергілікті трейлерлерді баптау қажет.';

  @override
  String get adminCinemaIntrosCount => 'Ойнатылатын трейлерлер саны';

  @override
  String get adminCinemaIntrosParental => 'Ақылды ата-ана бақылауы';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Тек қаралып жатқан контентпен бірдей немесе одан төмен рейтингтегі трейлерлерді таңдайды.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Кіріспелерді тек қаралмаған контенттің алдында ойнату';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Тек қаралып жатқан контентке ұқсас трейлерлерді ойнату';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Ортақ жанрлар, тегтер, студиялар және т.б. негізінде.';

  @override
  String get adminCinemaIntrosCustom => 'Арнайы кіріспелер';

  @override
  String get adminCinemaIntrosCustomPath => 'Арнайы кіріспелер қалтасы';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Бейнелер сақталған қалта. Біреуі кездейсоқ таңдалып, трейлерлерден кейін ойнатылады.';

  @override
  String get adminCinemaIntrosCodecPath => 'Кодек кіріспелерінің қалтасы';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Бейнелер сақталған қалта. Файл атауы бейне кодегіне, аудио кодегіне, аудио профиліне немесе тегке сәйкес келетін біреуі негізгі контенттің алдында ойнатылады.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To және DLNA сервері';

  @override
  String get adminDlnaPlayTo => 'DLNA Play To функциясын қосу';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby желіңіздегі құрылғыларды тауып, оларды қашықтан басқара алады.';

  @override
  String get adminDlnaServer => 'DLNA серверін қосу';

  @override
  String get adminDlnaServerHelp =>
      'Серверге DLNA құрылғыларына медиа ағынын жіберуге мүмкіндік береді.';

  @override
  String get adminDlnaDefaultUser => 'Әдепкі пайдаланушы';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Қосылған құрылғылар кімнің кітапханаларын көретінін белгілейді. Құрылғы профилі мұны алмастыра алады.';

  @override
  String get adminDlnaDebugLog => 'DLNA жөндеу журналын қосу';

  @override
  String get adminDlnaDebugLogHelp =>
      'Үлкен журнал файлдарын жасайды. Тек ақауларды жою кезінде ғана қосыңыз.';

  @override
  String get adminDrawerCameraUpload => 'Камерадан жүктеп салу';

  @override
  String get adminPageDescCameraUpload =>
      'Телефондардағы фотосуреттер сақталатын орын';

  @override
  String get adminCameraUploadPath => 'Камерадан жүктеп салу қалтасы';

  @override
  String get adminCameraUploadPathHelp =>
      'Әдепкі қалтаны пайдалану үшін бос қалдырыңыз. Арнайы қалтаны кітапхана ретінде де қосу керек.';

  @override
  String get adminCameraUploadSubfolders => 'Әр құрылғы үшін ішкі қалта жасау';

  @override
  String get adminDrawerConversions => 'Түрлендірулер';

  @override
  String get adminPageDescConversions =>
      'Түрлендірілген медиа және жүктеп алулар';

  @override
  String get adminConversionsTempPath => 'Уақытша файлдар қалтасы';

  @override
  String get adminConversionsTempPathHelp =>
      'Медиа түрлендіру кезінде сақталатын орын.';

  @override
  String get adminConversionsFullSpeed => 'Толық жылдамдықпен түрлендіру';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Жүктемені азайту үшін түрлендірулер әдепкі бойынша баяу орындалады.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Лицензия күйі және кілті';

  @override
  String get adminPremiereActive => 'Бұл серверде Premiere белсенді.';

  @override
  String get adminPremiereInactive => 'Бұл серверде Premiere кілті жоқ.';

  @override
  String get adminPremiereKeyInvalid =>
      'Кілт орнатылған, бірақ белсенді емес. Ол қате терілген немесе мерзімі өтіп кеткен болуы мүмкін.';

  @override
  String get adminPremiereCurrentKey => 'Ағымдағы кілт';

  @override
  String get adminPremiereNewKey => 'Жаңа кілт';

  @override
  String get adminPremiereNewKeyHint =>
      'Emby Premiere хатындағы кілтті қойыңыз.';

  @override
  String get adminPremiereSaveKey => 'Кілтті сақтау';

  @override
  String get adminPremiereRemoveKey => 'Кілтті алып тастау';

  @override
  String get adminPremiereKeyRejected =>
      'Emby кілтті сақтады, бірақ оны қабылдамады.';

  @override
  String get adminPremiereLoadFailed => 'Premiere күйін жүктеу мүмкін болмады';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere қажет';

  @override
  String get embyPremiereRequiredBody =>
      'Бұл үшін серверде белсенді Emby Premiere жазылымы қажет.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Бұл үшін белсенді Emby Premiere жазылымы қажет. Emby бұл баптауды сақтайды, бірақ Premiere белсенді болғанша оны қолданбайды.';

  @override
  String get embyPremiereLearnMore => 'Толығырақ';

  @override
  String get embyPremiereSaveAnyway => 'Бәрібір сақтау';

  @override
  String get embyPremiereEnterKey => 'Кілтті енгізу';

  @override
  String get adminPremiereNote =>
      'Emby Premiere қажет. Сервер бұл баптауды сақтайды, бірақ Premiere белсенді болғанша оны қолданбайды.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name ID';
  }

  @override
  String get adminExternalIdTypePerson => 'Тұлға';

  @override
  String get adminExternalIdTypeArtist => 'Орындаушы';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Альбом орындаушысы';

  @override
  String get adminExternalIdTypeOtherArtist => 'Басқа орындаушы';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Шығарылым тобы';

  @override
  String get adminExternalIdTypeBook => 'Кітап';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Аппараттық үдету кейбір жүйелерде тұрақсыз жұмыс істеуі мүмкін. Операциялық жүйе мен бейнедрайверлерді жаңартып отырыңыз, ал бейне ойнатылмай қалса, бұл баптауды «Жоқ» күйіне қайтарыңыз.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Метадеректер баптауларындағы өзгерістер жаңа мазмұнға қолданылады. Бар мазмұнды жаңарту үшін оның мәліметтер бетінен «Жаңарту» пәрменін таңдаңыз немесе кітапхананы жаңартыңыз.';

  @override
  String get adminLibFetcherSettings => 'Жүктеуші баптаулары';

  @override
  String adminLibImageOptionsTitle(String type) {
    return '$type үшін сурет баптаулары';
  }

  @override
  String get adminLibFetchImages => 'Суреттерді жүктеу';

  @override
  String get adminLibMaxBackdrops =>
      'Бір элементке арналған фондық суреттердің ең көп саны';

  @override
  String get adminLibMinBackdropWidth => 'Фондық суретті жүктеудің ең аз ені';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Қорап';

  @override
  String get adminImageTypeBoxRear => 'Қорап (артқы жағы)';

  @override
  String get adminImageTypeDisc => 'Диск';

  @override
  String get adminImageTypeMenu => 'Мәзір';

  @override
  String get adminActivityMediaDetails => 'Медиа мәліметтері';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'мыс., 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Түпнұсқа тілі';

  @override
  String get adminMetadataFieldDateAdded => 'Қосылған күні';

  @override
  String get adminMetadataFieldArtists => 'Орындаушылар';

  @override
  String get adminMetadataFieldAlbumArtists => 'Альбом орындаушылары';

  @override
  String get adminMetadataFieldAlbum => 'Альбом';

  @override
  String get adminMetadataFieldSeriesName => 'Сериал атауы';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Бөлім нөмірі';

  @override
  String get adminMetadataFieldSeasonNumber => 'Маусым нөмірі';

  @override
  String get adminMetadataFieldTrackNumber => 'Трек нөмірі';

  @override
  String get adminMetadataFieldDiscNumber => 'Диск нөмірі';

  @override
  String get adminMetadataFieldAirTime => 'Эфир уақыты';

  @override
  String get adminMetadataFieldRuntime => 'Ұзақтығы (минут)';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Туған жері';

  @override
  String get adminMetadataFieldBirthDate => 'Туған күні';

  @override
  String get adminMetadataFieldBirthYear => 'Туған жылы';

  @override
  String get adminMetadataFieldDeathDate => 'Қайтыс болған күні';

  @override
  String get adminMetadataFieldAspectRatio => 'Түпнұсқа жақтар арақатынасы';

  @override
  String get adminMetadataFieldAirsBeforeSeason =>
      'Маусымнан бұрын көрсетіледі';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Маусымнан кейін көрсетіледі';

  @override
  String get adminMetadataFieldAirsBeforeEpisode =>
      'Бөлімнен бұрын көрсетіледі';

  @override
  String get adminMetadataNamesHelp =>
      'Бірнеше атауды нүктелі үтірмен бөліңіз.';

  @override
  String get adminMetadataSectionRatings => 'Рейтингтер';

  @override
  String get adminMetadataItemLocked =>
      'Бұл элементтің метадеректері құлыпталған. Оны сәйкестендірмес бұрын құлпын ашыңыз.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Атауын немесе сыртқы ID нөмірін енгізіңіз.';

  @override
  String get adminLibMetadataReaders => 'Метадеректерді оқу құралдары';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Ұқсас элементтер провайдерлері: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Медиа сегмент провайдерлері';

  @override
  String get adminLibEnableLibrary => 'Кітапхананы қосу';

  @override
  String get adminLibEnableLibraryHelp =>
      'Кітапхананы өшіру оны барлық пайдаланушы көріністерінен жасырады.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Ән мәтіндерін медиа қалталарына сақтау';

  @override
  String get adminLibUseCustomTagDelimiters => 'Арнайы тег бөлгішін қолдану';

  @override
  String get adminLibCustomTagDelimiters => 'Арнайы тег бөлгіші';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Тегтерді бөлетін бөлгіш ретінде қарастырылатын таңбалар.';

  @override
  String get adminLibDelimiterWhitelist => 'Бөлгіштердің ақ тізімі';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Тегтерді бөлуден тыс қалдырылатын элементтер, әр жолға біреуден.';

  @override
  String get adminLibDownloadLanguages => 'Жүктеп алу тілдері';

  @override
  String get adminLibraryFolderRequired =>
      'Бұл кітапханаға кемінде бір қалта қосыңыз.';

  @override
  String get adminRenameLibraryWarning =>
      'Кітапхана атауын өзгертсеңіз, оның барлық метадеректері жоғалады. Абайлап әрекет етіңіз.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return '«$name» кітапханасын алып тастау керек пе? Дискідегі файлдар жойылмайды.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Бұл медиа орындары кітапханадан алып тасталады:';

  @override
  String get adminRefreshMode => 'Жаңарту режимі';

  @override
  String get adminRefreshModeScan =>
      'Жаңа және жаңартылған файлдарды сканерлеу';

  @override
  String get adminRefreshModeMissing => 'Жетіспейтін метадеректерді іздеу';

  @override
  String get adminReplaceTrickplayImages => 'Бар trickplay суреттерін ауыстыру';

  @override
  String get adminRefreshDialogHelp =>
      'Метадеректер басқару тақтасында қосылған баптаулар мен интернет қызметтері негізінде жаңартылады.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$total ішінен $shown';
  }

  @override
  String get adminLiveTvTabSources => 'Тюнерлер және телебағдарлама';

  @override
  String get adminLiveTvTabRecordings => 'Жазбалар';

  @override
  String get adminLiveTvAddTuner => 'Тюнер құрылғысын қосу';

  @override
  String get adminLiveTvEditTuner => 'Тюнер құрылғысын өңдеу';

  @override
  String get adminLiveTvTunerType => 'Тюнер түрі';

  @override
  String get adminLiveTvDetectDevices => 'Құрылғыларымды анықтау';

  @override
  String get adminLiveTvNoNewDevices => 'Жаңа құрылғылар табылмады';

  @override
  String get adminLiveTvDrmNote => 'DRM қорғанысы бар арналар импортталмайды.';

  @override
  String get adminLiveTvTunerSaved => 'Тюнер сақталды';

  @override
  String get adminLiveTvDeleteTuner => 'Тюнер құрылғысын жою';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Бұл тюнер құрылғысын жойғыңыз келетініне сенімдісіз бе?';

  @override
  String get adminLiveTvDeleteProvider => 'Телебағдарлама провайдерін жою';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Бұл телебағдарлама провайдерін жойғыңыз келетініне сенімдісіз бе?';

  @override
  String get adminLiveTvProviderSaved => 'Телебағдарлама провайдері сақталды';

  @override
  String get adminLiveTvAddProvider => 'Провайдер қосу';

  @override
  String get adminLiveTvRefreshGuide => 'Телебағдарлама деректерін жаңарту';

  @override
  String get adminLiveTvMapChannels => 'Арналарды сәйкестендіру';

  @override
  String get adminLiveTvNoTunerChannels => 'Тюнер арналары табылмады';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'XMLTV файлының жолы немесе URL мекенжайы. Сервер оны оқып, жаңартуларын тексереді. Файлды жасау мен жаңартуға өзіңіз жауаптысыз.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return '$url мекенжайында тіркелгі жасаңыз';
  }

  @override
  String get adminLiveTvSdSignIn => 'Кіру';

  @override
  String get adminLiveTvSdLineup => 'Арналар тізімі';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Арналар тізімін таңдаңыз. Егер тізім бос болса, пайдаланушы атын, құпиясөзді және пошта индексін тексеріңіз.';

  @override
  String get adminLiveTvGuideDays =>
      'Жүктеп алынатын телебағдарлама деректерінің күн саны';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Күн саны көбірек болса, алдын ала жоспарлап, көбірек бағдарламаны көруге болады, бірақ жүктеу ұзағырақ уақыт алады. «Автоматты» режимі мәнді арналар санына қарай таңдайды.';

  @override
  String get adminLiveTvRecordingPath => 'Жазбалардың әдепкі жолы';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Жазбалар сақталатын орын. Бос болса, сервердің бағдарлама деректері қалтасы қолданылады.';

  @override
  String get adminLiveTvStartWhenPossible => 'Мүмкін болғанда бастау';

  @override
  String get adminLiveTvStopWhenPossible => 'Мүмкін болғанда тоқтату';

  @override
  String get adminLiveTvMinutesBefore => 'минут бұрын';

  @override
  String get adminLiveTvMinutesAfter => 'минут кейін';

  @override
  String get adminLiveTvSectionGuide => 'Телебағдарлама деректері';

  @override
  String get adminLiveTvSectionDefaultRecording => 'Әдепкі жазба баптаулары';

  @override
  String get adminLiveTvSectionMetadata => 'Жазба метадеректері';

  @override
  String adminUserLastActivity(String time) {
    return 'Соңғы белсенділік: $time';
  }

  @override
  String get adminCurrentPassword => 'Ағымдағы құпиясөз';

  @override
  String get adminChannelAccess => 'Арналарға қолжетімділік';

  @override
  String get adminDeviceAccess => 'Құрылғыларға қолжетімділік';

  @override
  String get adminDeleteFromAllLibraries => 'Барлық кітапханалар';

  @override
  String get adminUserDisabledBanner =>
      'Бұл пайдаланушы өшірілген. Қайта кіруге рұқсат беру үшін «Рұқсаттар» бөлімінде «Өшірілген» қосқышын өшіріңіз.';

  @override
  String get adminNewPasswordEmpty => 'Жаңа құпиясөз бос болмауы керек';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Басталу уақыты аяқталу уақытынан бұрын болуы керек';

  @override
  String get adminDashboardAlerts => 'Ескертулер';

  @override
  String get adminSessionGoHome => 'Басты бетке өту';

  @override
  String get adminPlayMethodRemux => 'Ремукстау';

  @override
  String get adminPlayMethodDirectStream => 'Тікелей ағын';

  @override
  String get adminPlayMethodDirectPlay => 'Тікелей ойнату';

  @override
  String get adminLogLevelTrace => 'Трассалау';

  @override
  String get adminLogLevelDebug => 'Жөндеу';

  @override
  String get adminLogLevelInformation => 'Ақпарат';

  @override
  String get adminLogLevelWarning => 'Ескерту';

  @override
  String get adminLogLevelError => 'Қате';

  @override
  String get adminLogLevelCritical => 'Сыни';

  @override
  String get adminLogLevelNone => 'Жоқ';

  @override
  String get adminActivityAllUsers => 'Барлық пайдаланушылар';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Соңғы рет $time орындалды, $duration уақыт алды.';
  }

  @override
  String get adminTaskResultFailed => 'Сәтсіз';

  @override
  String get adminTaskResultCancelled => 'Бас тартылды';

  @override
  String get adminTaskResultAborted => 'Сервердің өшуіне байланысты тоқтатылды';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds с';
  }

  @override
  String get adminDeleteTaskTrigger => 'Тапсырма триггерін жою';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Бұл тапсырма триггерін жойғыңыз келетініне сенімдісіз бе?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Әр $minutes минут сайын';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Әр $hours сағат сайын';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes минут';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours сағат';
  }

  @override
  String get adminTimeLimitHours => 'Уақыт шегі (сағат)';

  @override
  String get adminTranscodingDecodingFor =>
      'Аппараттық декодтауды мыналар үшін қосу';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Транскодтау кезінде қолданылатын ең көп ағын саны. Ағын саны аз болса, CPU жүктемесі төмендейді, бірақ бірқалыпты ойнату үшін тым баяу болуы мүмкін.';

  @override
  String get adminTranscodingThreadMax => 'Ең көп';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg жолы';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Сервер пайдаланатын FFmpeg. Ол осында емес, серверде бапталады.';

  @override
  String get adminTranscodingAudioSeek => 'Аудиода жылжыту тәсілі';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'HLS ағынында ойнату орнын жылжытқан кезде сервердің аудионы өңдеу тәсілі.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Көшірілген аудионы қию';

  @override
  String get adminTranscodingTranscodeAudio => 'Аудионы транскодтау';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Аудиокітапты жалғастырудың ең аз уақыты (минут)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Осы уақыттан бұрын тоқтатылған аудиокітаптар тыңдалмаған болып саналады.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Аудиокітапты жалғастыру үшін қалған минут саны';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Аяқталуына осыдан аз минут қалғанда тоқтатылған аудиокітаптар тыңдалған болып саналады.';

  @override
  String get adminBrandingSplashSection => 'Бастапқы экран';

  @override
  String get adminBrandingSectionWebClient => 'Веб-клиент';

  @override
  String get adminBrandingSplashSizeHint =>
      'Арнаулы суреттер 16x9 арақатынасында және кемінде 1920x1080 өлшемінде болуы керек.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Сервер мекенжайының баптаулары';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS баптаулары';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Қашықтан қол жеткізу баптаулары';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP хаттамалары';

  @override
  String get adminNetworkingSectionDiscovery => 'Желіде анықтау';

  @override
  String get adminNetworkingSectionFirewall =>
      'Желіаралық қалқан және прокси баптаулары';

  @override
  String get adminNetworkingLocalHttpPort => 'Жергілікті HTTP портының нөмірі';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'HTTP серверіне арналған TCP портының нөмірі.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'HTTPS портын тыңдау. Бұл баптау жұмыс істеуі үшін жарамды сертификат та орнатылуы керек.';

  @override
  String get adminNetworkingLocalHttpsPort =>
      'Жергілікті HTTPS портының нөмірі';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS серверіне арналған TCP портының нөмірі.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Сервер URL мекенжайына ішкі қалта қосады, мысалы: https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress =>
      'Жергілікті желі мекенжайына байланыстыру';

  @override
  String get adminNetworkingBindAddressHelp =>
      'HTTP серверінің жергілікті IP мекенжайын ауыстырады. Барлық мекенжайларға байланыстыру үшін бос қалдырыңыз. Өзгерісті қолдану үшін қайта іске қосу қажет.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Өткізу қабілеті мен қашықтан қол жеткізу шектеулері үшін жергілікті деп саналатын желілердің IP мекенжайлары немесе IP/желі маскасы жазбалары. Барлық RFC1918 мекенжайларын жергілікті деп санау үшін бос қалдырыңыз.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Осы сервердің алдындағы проксилердің IP мекенжайлары немесе хост атаулары. X-Forwarded-For тақырыптарын оқу үшін қажет. Өзгерісті қолдану үшін қайта іске қосу керек.';

  @override
  String get adminNetworkingCustomCertPath => 'Арнаулы SSL сертификатының жолы';

  @override
  String get adminNetworkingCertPathHelp =>
      'Арнаулы доменде TLS қосуға арналған сертификаты мен жеке кілті бар PKCS #12 файлының жолы.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Сертификат құпиясөзді қажет етсе, оны енгізіңіз.';

  @override
  String get adminNetworkingAllowRemote =>
      'Осы серверге қашықтан қосылуға рұқсат беру';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Өшірулі тұрғанда барлық қашықтағы қосылымдар бұғатталады.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Қашықтағы желілердің IP мекенжайлары немесе IP/желі маскасы жазбалары. Барлық қашықтағы мекенжайларға рұқсат беру үшін бос қалдырыңыз.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Қашықтағы IP мекенжайларын сүзу режимі';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Жергілікті HTTP портына сәйкестендірілген сыртқы порт.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Жергілікті HTTPS портына сәйкестендірілген сыртқы порт.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'Автоматты анықтауды қосу';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Қолданбаларға осы серверді UDP 7359 порты арқылы табуға мүмкіндік береді.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Ішкі және сыртқы қолжетімділік үшін бірдей жарияланған сервер URI мекенжайын пайдалану';

  @override
  String get adminNetworkingPublishedUri => 'Жарияланған сервер URI мекенжайы';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Интерфейске немесе клиенттің IP мекенжайына қарай сервер беретін URI мекенжайын ауыстырады.';

  @override
  String get adminNetworkingInternalUri => 'Ішкі URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Ішкі қолжетімділікке арналған жарияланған сервер URI мекенжайы.';

  @override
  String get adminNetworkingExternalUri => 'Сыртқы URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Сыртқы қолжетімділікке арналған жарияланған сервер URI мекенжайы.';

  @override
  String get adminNetworkingOtherPublishedUris =>
      'Басқа жарияланған URI мекенжайлары';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'Бір ішкі желіге немесе интерфейске арналған, subnet=URI түрінде жазылған URI мекенжайлары.';

  @override
  String get adminBackupsHelp =>
      'Сервердің лездік көшірмелерін жасаңыз және қалпына келтіріңіз. Оларға дерекқор, метадеректер, субтитрлер және trickplay суреттері кіруі мүмкін.';

  @override
  String get adminBackupDisclaimer =>
      'Кітапханаңыздың көлеміне байланысты сақтық көшірме жасау біраз уақыт алуы мүмкін.';

  @override
  String get adminBackupTasksWarningTitle =>
      'Жоспарланған тапсырмалар орындалуда';

  @override
  String get adminBackupTasksWarning =>
      'Сақтық көшірме жасамас бұрын осы тапсырмаларды тоқтатыңыз немесе олардың аяқталуын күтіңіз.';

  @override
  String get adminBackupArchiveNotFound =>
      'Сервер бұл сақтық көшірме мұрағатын таба алмады.';

  @override
  String get adminRestoreInProgress => 'Қалпына келтіру орындалуда';

  @override
  String get adminRestoreWaitingForServer =>
      'Сервердің қайта іске қосылуын күтуде.';

  @override
  String get adminRestoreSucceeded => 'Қалпына келтіру аяқталды';

  @override
  String get adminLogWatch => 'Қарау';

  @override
  String get adminLogStopWatching => 'Бақылауды тоқтату';

  @override
  String get adminPluginInstallConfirmTitle => 'Плагин орнатуды растау';

  @override
  String get adminPluginInstallDisclaimer =>
      'Бөгде плагинді орнату белгілі бір тәуекелдермен байланысты. Онда тұрақсыз немесе зиянды код болуы мүмкін және ол кез келген уақытта өзгеруі ықтимал. Тек өзіңіз сенетін авторлардың плагиндерін орнатыңыз және олардың сыртқы қызметтерге сұраныс жіберу, кітапхананы сканерлеуді баяулату немесе фондық тапсырмалар қосу сияқты мүмкіндіктерін ескеріңіз.';

  @override
  String get adminGroupOverview => 'Шолу';

  @override
  String get adminGroupLibrary => 'Медиатека';

  @override
  String get adminGroupPlayback => 'Ойнату';

  @override
  String get adminGroupPeople => 'Адамдар';

  @override
  String get adminGroupSystem => 'Жүйелік';

  @override
  String get adminAreasLabel => 'Әкімшілік бөлімдер';

  @override
  String get adminPagesLabel => 'Беттер';

  @override
  String get adminPageDescDashboard =>
      'Сервер күйі, сеанстар және соңғы белсенділік';

  @override
  String get adminPageDescAnalytics =>
      'Кітапхана көлемдері, кодектер және форматтар';

  @override
  String get adminPageDescActivity => 'Серверде болған барлық оқиғалар';

  @override
  String get adminPageDescTasks =>
      'Сканерлеу, тазалау және олардың триггерлері';

  @override
  String get adminPageDescLibraries =>
      'Қалталар, сканерлер және метадеректерді жүктеушілер';

  @override
  String get adminPageDescDisplay =>
      'Кітапханалардың пайдаланушыларға көрсетілуі';

  @override
  String get adminPageDescMetadata => 'Әдепкі тіл, ел және суреттер';

  @override
  String get adminPageDescNfo => 'Kodi NFO файлдарын оқу және сақтау';

  @override
  String get adminPageDescLiveTv =>
      'Тюнерлер, телебағдарлама деректері және жазбалар';

  @override
  String get adminPageDescTranscoding =>
      'Аппараттық жеделдету, кодтауыштар, реңктерді сәйкестендіру';

  @override
  String get adminPageDescResume =>
      'Элементтердің қай кезде басталған немесе қаралған болып саналатыны';

  @override
  String get adminPageDescStreaming => 'Қашықтағы битрейт шегі';

  @override
  String get adminPageDescTrickplay =>
      'Жылжыту кезіндегі алдын ала қарау нобайлары';

  @override
  String get adminPageDescUsers =>
      'Аккаунттар, қолжетімділік және ата-ана бақылауы';

  @override
  String get adminPageDescDevices =>
      'Жүйеге кірген құрылғылар және олардың атаулары';

  @override
  String get adminPageDescApiKeys =>
      'Қолданбалар мен скрипттерге арналған кілттер';

  @override
  String get adminPageDescSettings => 'Сервер атауы, тіл, жолдар, өнімділік';

  @override
  String get adminPageDescBranding =>
      'Кіру хабарламасы, арнаулы CSS, бастапқы экран';

  @override
  String get adminPageDescNetworking =>
      'Порттар, HTTPS, LAN және қашықтан қол жеткізу';

  @override
  String get adminPageDescPlugins => 'Орнатылған плагиндер және каталог';

  @override
  String get adminPageDescRepositories => 'Плагиндер қайдан алынады';

  @override
  String get adminPageDescBackups =>
      'Сервердің сақтық көшірмелерін жасау және қалпына келтіру';

  @override
  String get adminPageDescLogs => 'Сервер журнал файлдары';

  @override
  String adminSearchSettingsHint(int count) {
    return '$count баптау ішінен іздеу';
  }

  @override
  String get adminSearchNoResults => 'Сәйкес баптаулар табылмады';

  @override
  String get adminSearchClear => 'Іздеуді тазалау';

  @override
  String get adminUnsavedChanges => 'Сақталмаған өзгерістер';

  @override
  String get adminDiscard => 'Сақтамау';

  @override
  String get adminLeaveTitle => 'Сақталмаған өзгерістер жойылсын ба?';

  @override
  String get adminLeaveMessage => 'Бұл беттегі өзгерістер әлі сақталмаған.';

  @override
  String get adminKeepEditing => 'Өңдеуді жалғастыру';

  @override
  String get adminDashboardLoadFailed => 'Бақылау тақтасы жүктелмеді';

  @override
  String get adminMediaOverview => 'Бұқаралық ақпарат құралдарына шолу';

  @override
  String get adminMediaTotalsError =>
      'Сервер медиасының жиынтықтары жүктелмеді.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Бұл серверде қанша мазмұн бар екенін жылдам оқу.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Қолжетімді плагин жаңартулары: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Қайта іске қосуды қажет ететін плагиндер: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Орындалмаған жоспарлы тапсырмалар: $count';
  }

  @override
  String get analyticsMediaDistribution => 'БАҚ тарату';

  @override
  String get analyticsVideoCodecs => 'Бейне кодектер';

  @override
  String get analyticsAudioCodecs => 'Аудио кодектер';

  @override
  String get analyticsContainers => 'Контейнерлер';

  @override
  String get analyticsTopGenres => 'Үздік жанрлар';

  @override
  String get analyticsReleaseYears => 'Шығарылған жылдар';

  @override
  String get analyticsContentRatings => 'Мазмұн рейтингтері';

  @override
  String get analyticsRuntimeBuckets => 'Орындау уақыты шелектері';

  @override
  String get analyticsFileFormats => 'Файл пішімдері';

  @override
  String get analyticsNoData => 'Деректер жоқ.';

  @override
  String get adminServerInfo => 'Сервер ақпараты';

  @override
  String get adminRestartPending => 'Қайта бастау Күтуде';

  @override
  String get adminServerPaths => 'Сервер жолдары';

  @override
  String get adminServerActions => 'Сервер әрекеттері';

  @override
  String get adminRestartServer => 'Серверді қайта іске қосыңыз';

  @override
  String get adminShutdownServer => 'Серверді өшіру';

  @override
  String get adminLibraryScanStarted => 'Кітапхананы сканерлеу басталды';

  @override
  String errorGeneric(String error) {
    return 'Қате: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Серверді қайта жүктеу орындалуда';

  @override
  String get adminServerRebootMessage =>
      'Сервер қайта жүктелуде, Moonfin қайта іске қосыңыз';

  @override
  String get adminActiveSessions => 'Белсенді сессиялар';

  @override
  String get adminSessionsLoadFailed => 'Сеанстарды жүктеу сәтсіз аяқталды';

  @override
  String get adminNoActiveSessions => 'Белсенді сеанстар жоқ';

  @override
  String get adminRecentActivity => 'Соңғы әрекет';

  @override
  String get adminNoRecentActivity => 'Соңғы әрекет жоқ';

  @override
  String adminCommandFailed(String error) {
    return 'Пәрмен орындалмады: $error';
  }

  @override
  String get adminSendMessage => 'Хабар жіберу';

  @override
  String get adminMessageTextHint => 'Хабарлама мәтіні';

  @override
  String get adminSetVolume => 'Дыбыс деңгейін орнату';

  @override
  String get sessionPrev => 'Алдыңғы';

  @override
  String get sessionRewind => 'Артқа айналдыру';

  @override
  String get sessionForward => 'Алға айналдыру';

  @override
  String get sessionNext => 'Келесі';

  @override
  String get sessionVolumeDown => 'Том –';

  @override
  String get sessionVolumeUp => '+ том';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Қазір ойнатылады';

  @override
  String get volume => 'Дыбыс деңгейі';

  @override
  String get actions => 'Әрекеттер';

  @override
  String get videoCodec => 'Бейне кодек';

  @override
  String get audioCodec => 'Аудио кодек';

  @override
  String get hwAccel => 'Аппараттық үдету';

  @override
  String get completion => 'Аяқтау';

  @override
  String get adminClearDates => 'Күндерді тазалау';

  @override
  String get adminActivitySeverityAll => 'Барлық деңгейлер';

  @override
  String get adminActivityDateRange => 'Күн ауқымы';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Әрекеттер журналын жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminNoActivityEntries => 'Әрекет жазбалары жоқ';

  @override
  String get adminEditDeviceName => 'Құрылғы атауын өңдеу';

  @override
  String get adminCustomName => 'Пайдаланушы аты';

  @override
  String get adminDeviceNameUpdated => 'Құрылғы атауы жаңартылды';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Құрылғыны жаңарту мүмкін болмады: $error';
  }

  @override
  String get adminDeleteDevice => 'Құрылғыны жою';

  @override
  String get adminDeviceDeleted => 'Құрылғы жойылды';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Құрылғыны жою мүмкін болмады: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '«$name» құрылғысы жойылсын ба? Пайдаланушыға осы құрылғыда қайта кіру қажет болады.';
  }

  @override
  String get adminDeleteAllDevices => 'Барлық құрылғыны жою';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count құрылғы жойылсын ба? Тиісті пайдаланушыларға қайта кіру қажет болады. Ағымдағы құрылғыңызға әсер етпейді.';
  }

  @override
  String get adminDevicesDeletedAll => 'Құрылғылар жойылды';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Кейбір құрылғылар жойылды; $count құрылғыны жою мүмкін болмады.';
  }

  @override
  String get adminDevicesLoadFailed => 'Құрылғылар жүктелмеді';

  @override
  String get adminSearchDevices => 'Құрылғыларды іздеу';

  @override
  String get adminThisDevice => 'Бұл құрылғы';

  @override
  String get adminEditName => 'Атауды өңдеу';

  @override
  String get adminLibrariesLoadFailed => 'Кітапханалар жүктелмеді';

  @override
  String get adminNoLibraries => 'Бірде-бір кітапхана конфигурацияланбаған';

  @override
  String get adminScanAllLibraries => 'Барлық кітапханаларды сканерлеу';

  @override
  String get adminAddLibrary => 'Кітапхана қосу';

  @override
  String adminScanFailed(String error) {
    return 'Сканерлеуді бастау мүмкін болмады: $error';
  }

  @override
  String get adminRenameLibrary => 'Кітапхананың атын өзгерту';

  @override
  String get adminNewName => 'Жаңа атау';

  @override
  String adminLibraryRenamed(String name) {
    return 'Кітапхана «$name» деп өзгертілді';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Атын өзгерту мүмкін болмады: $error';
  }

  @override
  String get adminDeleteLibrary => 'Кітапхананы жою';

  @override
  String adminLibraryDeleted(String name) {
    return '«$name» кітапханасы жойылды';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Кітапхананы жою мүмкін болмады: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Жолды қосу мүмкін болмады: $error';
  }

  @override
  String get adminRemovePath => 'Жолды жою';

  @override
  String adminRemovePathConfirm(String path) {
    return '«$path» осы кітапханадан жойылсын ба?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Жолды жою мүмкін болмады: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Кітапхана жүктелмеді';

  @override
  String get adminNoMediaPaths => 'Ешбір медиа жолы конфигурацияланбаған';

  @override
  String get adminAddPath => 'Жол қосу';

  @override
  String get adminBrowseFilesystem => 'Сервер файлдық жүйесін шолу:';

  @override
  String get adminPreferredMetadataLanguage => 'Таңдаулы метадеректер тілі';

  @override
  String get adminMetadataLanguageHint => 'мысалы en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Метадеректер ел коды';

  @override
  String get adminMetadataCountryHint => 'мысалы АҚШ, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Жолдар';

  @override
  String get adminLibraryTabOptions => 'Параметрлер';

  @override
  String get adminLibraryTabDownloaders => 'Жүктеушілер';

  @override
  String get adminLibMetadataSavers => 'Метадеректерді сақтаушылар';

  @override
  String get adminLibSubtitleDownloaders => 'Субтитр жүктеушілері';

  @override
  String get adminLibLyricDownloaders => 'Ән мәтінін жүктеушілер';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Метадеректерді жүктеушілер: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Кескін көздері: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Бұл сервер кітапхананың осы түрі үшін жүктеушілер ұсынбайды.';

  @override
  String get adminLibrarySectionGeneral => 'Жалпы';

  @override
  String get adminLibrarySectionMetadata => 'Метадеректер';

  @override
  String get adminLibrarySectionEmbedded => 'Кірістірілген мәліметтер';

  @override
  String get adminLibrarySectionSubtitles => 'Субтитрлер';

  @override
  String get adminLibrarySectionImages => 'Кескіндер';

  @override
  String get adminLibrarySectionSeries => 'Сериалдар';

  @override
  String get adminLibrarySectionMusic => 'Музыка';

  @override
  String get adminLibrarySectionMovies => 'Фильмдер';

  @override
  String get adminLibRealtimeMonitor => 'Нақты уақыттағы бақылауды қосу';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Файл өзгерістерін анықтап, оларды автоматты түрде өңдеу.';

  @override
  String get adminLibEnablePhotos => 'Фотосуреттерді көрсету';

  @override
  String get adminLibSaveLocalMetadata => 'Мұқабаларды медиақалталарға сақтау';

  @override
  String get adminLibRefreshInterval => 'Метадеректерді автоматты жаңарту';

  @override
  String get adminLibRefreshNever => 'Ешқашан';

  @override
  String get adminLibDefault => 'Әдепкі';

  @override
  String get adminLibDisplayTitle => 'Көрсету';

  @override
  String get adminLibDisplaySection => 'Кітапхананы көрсету';

  @override
  String get adminLibFolderView =>
      'Қарапайым медиақалталарды көрсету үшін қалталар көрінісін пайдалану';

  @override
  String get adminLibSpecialsInSeasons =>
      'Арнайы шығарылымдарды шыққан маусымдарында көрсету';

  @override
  String get adminLibGroupMovies => 'Фильмдерді жинақтарға топтау';

  @override
  String get adminLibGroupShows => 'Сериалдарды жинақтарға топтау';

  @override
  String get adminLibExternalSuggestions =>
      'Ұсыныстарда сыртқы мазмұнды көрсету';

  @override
  String get adminLibDateAddedSection => 'Қосылған күн әрекеті';

  @override
  String get adminLibDateAddedLabel => 'Қосылған күнді мына көзден алу';

  @override
  String get adminLibDateAddedImport => 'Кітапханаға сканерленген күн';

  @override
  String get adminLibDateAddedFile => 'Файл жасалған күн';

  @override
  String get adminLibMetadataTitle => 'Метадеректер және кескіндер';

  @override
  String get adminLibMetadataLangSection => 'Қалаулы метадерек тілі';

  @override
  String get adminLibChaptersSection => 'Тараулар';

  @override
  String get adminLibDummyChapterDuration =>
      'Жасанды тараудың ұзақтығы (секунд)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Тараулары жоқ медиа үшін жасалатын тараулардың ұзақтығы. Өшіру үшін 0 мәнін қойыңыз.';

  @override
  String get adminLibChapterImageResolution =>
      'Тарау кескінінің ажыратымдылығы';

  @override
  String get adminLibNfoTitle => 'NFO параметрлері';

  @override
  String get adminLibNfoHelp =>
      'NFO метадеректері Kodi және ұқсас клиенттермен үйлесімді. Параметрлер NFO метадеректерін сақтайтын барлық кітапханаға қолданылады.';

  @override
  String get adminLibKodiUser =>
      'NFO файлдарында көру деректері сақталатын пайдаланушы';

  @override
  String get adminLibSaveImagePaths => 'Кескін жолдарын NFO файлдарында сақтау';

  @override
  String get adminLibPathSubstitution =>
      'NFO кескін жолдары үшін жолды алмастыруды қосу';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart кескіндерін extrathumbs қалтасына көшіру';

  @override
  String get adminLibNone => 'Жоқ';

  @override
  String adminLibRefreshDays(int days) {
    return '$days күн';
  }

  @override
  String get adminLibEmbeddedTitles => 'Кірістірілген атауларды пайдалану';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Қосымшалар үшін кірістірілген атауларды пайдалану';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Кірістірілген эпизод мәліметтерін пайдалану';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Кірістірілген субтитрлерге рұқсат ету';

  @override
  String get adminLibEmbeddedAllowAll => 'Барлығына рұқсат ету';

  @override
  String get adminLibEmbeddedAllowText => 'Тек мәтіндік';

  @override
  String get adminLibEmbeddedAllowImage => 'Тек кескіндік';

  @override
  String get adminLibEmbeddedAllowNone => 'Жоқ';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Кірістірілген субтитрлер болса, жүктеуді өткізіп жіберу';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Аудиотрек жүктеу тіліне сәйкес келсе, жүктеуді өткізіп жіберу';

  @override
  String get adminLibRequirePerfectMatch =>
      'Субтитрлердің дәл сәйкестігін талап ету';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Субтитрлерді медиақалталарға сақтау';

  @override
  String get adminLibChapterImageExtraction => 'Тарау кескіндерін шығарып алу';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Кітапхананы сканерлеу кезінде тарау кескіндерін шығарып алу';

  @override
  String get adminLibTrickplayExtraction =>
      'trickplay кескіндерін шығарып алуды қосу';

  @override
  String get adminLibTrickplayDuringScan =>
      'Кітапхананы сканерлеу кезінде trickplay кескіндерін шығарып алу';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'trickplay кескіндерін медиақалталарға сақтау';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Бірнеше қалтаға таралған сериалдарды автоматты түрде біріктіру';

  @override
  String get adminLibSeasonZeroName => 'Нөлінші маусымның көрсетілетін атауы';

  @override
  String get adminLibLufsScan =>
      'Дыбысты қалыпқа келтіру үшін LUFS сканерлеуін қосу';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Стандартты емес орындаушылар тегін таңдау';

  @override
  String get adminLibAutoAddToCollection =>
      'Фильмдерді жинақтарға автоматты түрде қосу';

  @override
  String get adminLibraryNameRequired => 'Кітапхана атауы қажет';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Кітапхана жасау мүмкін болмады: $error';
  }

  @override
  String get adminLibraryName => 'Кітапхана аты';

  @override
  String get adminSelectedPaths => 'Таңдалған жолдар:';

  @override
  String get adminCreateLibrary => 'Кітапхана жасау';

  @override
  String get paths => 'Жолдар:';

  @override
  String get adminDisableUser => 'Пайдаланушыны өшіру';

  @override
  String get adminEnableUser => 'Пайдаланушыны қосыңыз';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name өшірілсін бе? Ол кіре алмайтын болады.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name қосылсын ба? Ол қайта кіре алатын болады.';
  }

  @override
  String adminUserDisabled(String name) {
    return '«$name» пайдаланушысы өшірілді';
  }

  @override
  String adminUserEnabled(String name) {
    return '«$name» пайдаланушысы қосылды';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Пайдаланушы саясатын жаңарту мүмкін болмады: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Пайдаланушыларды жүктеу мүмкін болмады';

  @override
  String get adminSearchUsers => 'Пайдаланушыларды іздеу';

  @override
  String get adminEditUser => 'Пайдаланушыны өңдеу';

  @override
  String get adminAddUser => 'Пайдаланушы қосу';

  @override
  String adminUserCreateFailed(String error) {
    return 'Пайдаланушы жасау мүмкін болмады: $error';
  }

  @override
  String get adminCreateUser => 'Пайдаланушы жасау';

  @override
  String get adminPasswordOptional => 'Құпия сөз (міндетті емес)';

  @override
  String get adminUsernameRequired => 'Пайдаланушы аты бос болмауы керек';

  @override
  String adminSaveFailed(String error) {
    return 'Сақтау мүмкін болмады: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Құпия сөздер сәйкес келмейді';

  @override
  String adminFailed(String error) {
    return 'Сәтсіз: $error';
  }

  @override
  String get adminUserLoadFailed => 'Пайдаланушы жүктелмеді';

  @override
  String get adminDeleteUser => 'Пайдаланушыны жою';

  @override
  String get admin => 'Админ';

  @override
  String get adminFullAccessWarning =>
      'Әкімшілер серверге толық қол жеткізе алады. Сақтықпен беріңіз.';

  @override
  String get administrator => 'Әкімші';

  @override
  String get adminHiddenUser => 'Жасырын пайдаланушы';

  @override
  String get adminAllowMediaPlayback => 'Медиа ойнатуға рұқсат беріңіз';

  @override
  String get adminAllowAudioTranscoding =>
      'Дыбысты қайта кодтауға рұқсат етіңіз';

  @override
  String get adminAllowVideoTranscoding =>
      'Бейнені қайта кодтауға рұқсат беріңіз';

  @override
  String get adminAllowRemuxing => 'Ремукс жасауға рұқсат етіңіз';

  @override
  String get adminForceRemoteTranscoding =>
      'Қашықтағы дереккөзді қайта кодтауды мәжбүрлеу';

  @override
  String get adminAllowContentDownloading =>
      'Мазмұнды жүктеп алуға рұқсат беріңіз';

  @override
  String get adminAllowPublicSharing => 'Жалпыға ортақ бөлісуге рұқсат беріңіз';

  @override
  String get adminAllowRemoteControl =>
      'Басқа пайдаланушыларды қашықтан басқаруға рұқсат ету';

  @override
  String get adminAllowSharedDeviceControl =>
      'Ортақ құрылғыны басқаруға рұқсат етіңіз';

  @override
  String get adminAllowRemoteAccess => 'Қашықтан кіруге рұқсат беріңіз';

  @override
  String get adminLeaveEmptyNoLimit => 'Шектеусіз бос қалдырыңыз';

  @override
  String get adminMaxActiveSessions => 'Максималды белсенді сеанстар';

  @override
  String get adminAllowLiveTvAccess =>
      'Тікелей теледидарға кіруге рұқсат беріңіз';

  @override
  String get adminAllowLiveTvManagement => 'Live TV басқаруына рұқсат беріңіз';

  @override
  String get adminAllowCollectionManagement =>
      'Коллекцияны басқаруға рұқсат етіңіз';

  @override
  String get adminAllowSubtitleManagement =>
      'Субтитрлерді басқаруға рұқсат беріңіз';

  @override
  String get adminAllowLyricManagement => 'Лириканы басқаруға рұқсат етіңіз';

  @override
  String get adminEnableAllLibraryAccess =>
      'Барлық кітапханаларға кіру мүмкіндігін қосыңыз';

  @override
  String get adminChangePassword => 'Құпия сөзді өзгерту';

  @override
  String get adminNewPassword => 'Жаңа құпия сөз';

  @override
  String get adminConfirmPassword => 'Құпия сөзді Растау';

  @override
  String get adminSetPassword => 'Құпия сөзді орнату';

  @override
  String get adminResetPassword => 'Құпия сөзді қалпына келтіру';

  @override
  String get adminPasswordReset => 'Құпия сөзді қалпына келтіру';

  @override
  String get adminPasswordUpdated => 'Құпия сөз жаңартылды';

  @override
  String get adminUserSettings => 'Пайдаланушы параметрлері';

  @override
  String get adminLibraryAccess => 'Кітапханаға кіру';

  @override
  String get adminEnableAllDevices =>
      'Барлық құрылғыларға кіру мүмкіндігін қосыңыз';

  @override
  String get adminEnableAllChannels => 'Барлық арналарға кіруді қосыңыз';

  @override
  String get adminParentalControl => 'Ата-ана бақылауы';

  @override
  String get adminMaxParentalRating => 'Рұқсат етілген ең жоғары жас шектеуі';

  @override
  String get adminMaxParentalRatingHint =>
      'Одан жоғары шектеуі бар мазмұн бұл пайдаланушыдан жасырылады.';

  @override
  String get adminParentalRatingNone => 'Жоқ';

  @override
  String get adminBlockUnratedItems =>
      'Шектеу туралы мәліметі жоқ немесе танылмаған элементтерді бұғаттау';

  @override
  String get adminUnratedBook => 'Кітаптар';

  @override
  String get adminUnratedChannelContent => 'Арналар';

  @override
  String get adminUnratedLiveTvChannel => 'Тікелей теледидар';

  @override
  String get adminUnratedMovie => 'Фильмдер';

  @override
  String get adminUnratedMusic => 'Музыка';

  @override
  String get adminUnratedTrailer => 'Трейлерлер';

  @override
  String get adminUnratedSeries => 'Сериалдар';

  @override
  String get adminAccessSchedules => 'Қатынау кестелері';

  @override
  String get adminAccessSchedulesHint =>
      'Қатынауға тек төмендегі кесте бойынша рұқсат ету. Кесте орнатылмаса, қатынауға күні бойы рұқсат етіледі.';

  @override
  String get adminAddSchedule => 'Кесте қосу';

  @override
  String get adminScheduleDay => 'Күн';

  @override
  String get adminScheduleStart => 'Басталуы';

  @override
  String get adminScheduleEnd => 'Аяқталуы';

  @override
  String get adminDayEveryday => 'Күн сайын';

  @override
  String get adminDayWeekday => 'Жұмыс күні';

  @override
  String get adminDayWeekend => 'Демалыс күні';

  @override
  String get adminDaySunday => 'Жексенбі';

  @override
  String get adminDayMonday => 'Дүйсенбі';

  @override
  String get adminDayTuesday => 'Сейсенбі';

  @override
  String get adminDayWednesday => 'Сәрсенбі';

  @override
  String get adminDayThursday => 'Бейсенбі';

  @override
  String get adminDayFriday => 'Жұма';

  @override
  String get adminDaySaturday => 'Сенбі';

  @override
  String get adminAllowedTags => 'Рұқсат етілген тегтер';

  @override
  String get adminAllowedTagsHint =>
      'Тек осы тегтері бар мазмұн көрсетіледі. Барлығына рұқсат ету үшін бос қалдырыңыз.';

  @override
  String get adminBlockedTags => 'Бұғатталған тегтер';

  @override
  String get adminBlockedTagsHint =>
      'Осы тегтері бар мазмұн бұл пайдаланушыдан жасырылады.';

  @override
  String get adminAddTag => 'Тег қосу';

  @override
  String get adminAuthProvider => 'Аутентификация провайдері';

  @override
  String get adminPasswordResetProvider => 'Құпия сөзді ысыру провайдері';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Бұғаттауға дейінгі сәтсіз кіру әрекеттерінің ең көп саны';

  @override
  String get adminLoginAttemptsHint =>
      'Әдепкі мән үшін 0, бұғаттауды өшіру үшін -1 қойыңыз.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay қатынауы';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Топтар жасауға және оларға қосылуға рұқсат ету';

  @override
  String get adminSyncPlayJoin => 'Топтарға қосылуға рұқсат ету';

  @override
  String get adminSyncPlayNone => 'Қатынау жоқ';

  @override
  String get adminContentDeletionFolders => 'Мазмұнды жоюға рұқсат ету көзі';

  @override
  String get adminResetPasswordWarning =>
      'Бұл құпия сөзді жояды. Пайдаланушы парольсіз жүйеге кіре алады.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Сервер HTTP $status қайтарды';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return '$name жойылсын ба?';
  }

  @override
  String adminUserDeleted(String name) {
    return '«$name» пайдаланушысы жойылды';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Пайдаланушыны жою мүмкін болмады: $error';
  }

  @override
  String get adminCreateApiKey => 'API кілтін жасау';

  @override
  String get adminAppName => 'Қолданба атауы';

  @override
  String get adminApiKeyCreated => 'API кілті жасалды';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Кілт сәтті жасалды. Сервер таңбалауышты қайтармады. Сервер API кілттерін тексеріңіз.';

  @override
  String get adminKeyCopied => 'Перне алмасу буферіне көшірілді';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Кілт жасау мүмкін болмады: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Сервер жауабында кілт таңбалауышы жоқ';

  @override
  String get adminRevokeApiKey => 'API кілтін қайтарып алу';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name үшін кілт кері қайтарылсын ба?';
  }

  @override
  String get adminApiKeyRevoked => 'API кілті кері қайтарылды';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Кілтті кері қайтару мүмкін болмады: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API кілттері жүктелмеді';

  @override
  String get adminApiKeysTitle => 'API кілттері';

  @override
  String get adminCreateKey => 'Кілт жасау';

  @override
  String get adminNoApiKeys => 'API кілттері табылмады';

  @override
  String get adminUnknownApp => 'Белгісіз қолданба';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Токен: $token\\nЖасалды: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Сақтық көшірме жасау';

  @override
  String get adminBackupDatabase => 'Дерекқор';

  @override
  String get adminBackupDatabaseAlways => 'Әрқашан қосылады';

  @override
  String get adminBackupMetadata => 'Метадеректер';

  @override
  String get adminBackupSubtitles => 'Субтитрлер';

  @override
  String get adminBackupTrickplay => 'Trickplay кескіндері';

  @override
  String get adminCreatingBackup => 'Сақтық көшірме жасалуда...';

  @override
  String get adminBackupCreated => 'Сақтық көшірме сәтті жасалды';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Сақтық көшірме жасау мүмкін болмады: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Сервер жауабында сақтық көшірме жолы жоқ';

  @override
  String adminBackupManifest(String name) {
    return 'Манифест: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Манифестті жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminConfirmRestore => 'Қалпына келтіруді растаңыз';

  @override
  String get adminRestoringBackup => 'Сақтық көшірме қалпына келтірілуде...';

  @override
  String adminRestoreFailed(String error) {
    return 'Сақтық көшірмеден қалпына келтіру мүмкін болмады: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Сақтық көшірмелер жүктелмеді';

  @override
  String get adminCreateBackup => 'Сақтық көшірме жасау';

  @override
  String get adminNoBackups => 'Сақтық көшірмелер табылмады';

  @override
  String get adminViewDetails => 'Мәліметтерді көру';

  @override
  String get restore => 'Қалпына келтіру';

  @override
  String get adminLogsLoadFailed => 'Сервер журналдарын жүктеу сәтсіз аяқталды';

  @override
  String get adminNoLogFiles => 'Ешбір журнал файлдары табылмады';

  @override
  String get adminLogCopied => 'Журнал алмасу буферіне көшірілді';

  @override
  String get adminSaveLogFile => 'Журнал файлын сақтаңыз';

  @override
  String adminSavedTo(String path) {
    return '$path орнына сақталды';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Файлды сақтау мүмкін болмады: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName жүктеу мүмкін болмады';
  }

  @override
  String get adminSearchInLog => 'Журналда іздеу';

  @override
  String get adminNoMatchingLines => 'Сәйкес сызықтар жоқ';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Тапсырмаларды жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Жоспарланған тапсырмалар табылмады';

  @override
  String get adminNoTasksMatchFilter =>
      'Ағымдағы сүзгіге сәйкес тапсырмалар жоқ';

  @override
  String adminTaskStartFailed(String error) {
    return 'Тапсырманы бастау мүмкін болмады: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Тапсырманы тоқтату мүмкін болмады: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Тапсырманы жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminRunNow => 'Қазір іске қосыңыз';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Триггерді жою мүмкін болмады: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Триггер қосу мүмкін болмады: $error';
  }

  @override
  String get adminLastExecution => 'Соңғы орындалу';

  @override
  String get adminTriggers => 'Триггерлер';

  @override
  String get adminAddTrigger => 'Триггерді қосыңыз';

  @override
  String get adminNoTriggers => 'Триггерлер конфигурацияланбаған';

  @override
  String get adminTriggerType => 'Триггер түрі';

  @override
  String get adminNoLimit => 'Шектеу жоқ';

  @override
  String adminHours(String hours) {
    return '$hours сағат';
  }

  @override
  String get adminDayOfWeek => 'Аптаның күні';

  @override
  String get adminSearchPlugins => 'Плагиндерді іздеу...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Плагинді ауыстыру мүмкін болмады: $error';
  }

  @override
  String get adminUninstallPlugin => 'Плагинді жою';

  @override
  String adminUninstallPluginConfirm(String name) {
    return '«$name» жойылсын ба?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Плагинді жою мүмкін болмады: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Пакетті орнату мүмкін болмады: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Жаңартуды орнату мүмкін болмады: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Плагиндерді жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Іздеуіңізге сәйкес келетін плагиндер жоқ';

  @override
  String get adminNoPluginsInstalled => 'Ешқандай плагин орнатылмаған';

  @override
  String adminInstallUpdate(String version) {
    return 'Жаңартуды орнату (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Каталогты жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'Іздеуіңізге сәйкес пакеттер жоқ';

  @override
  String get adminNoPackagesAvailable => 'Қолжетімді пакеттер жоқ';

  @override
  String get adminExperimentalIntegration => 'Эксперименттік интеграция';

  @override
  String get adminExperimentalWarning =>
      'Плагин параметрлерін біріктіру әлі эксперименталды. Кейбір параметрлер беттері дұрыс көрсетілмеуі мүмкін.';

  @override
  String get continueAction => 'Жалғастыру';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '«$name» сервер қайта іске қосылғаннан кейін жойылады';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Жою мүмкін болмады: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '«$name» v$version нұсқасына жаңартылуда...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Плагинді жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminPluginNotFound => 'Плагин табылмады';

  @override
  String adminPluginVersion(String version) {
    return '$version нұсқасы';
  }

  @override
  String get adminEnablePlugin => 'Плагинді қосыңыз';

  @override
  String get adminPluginSettingsPage => 'Плагин параметрлері беті';

  @override
  String get adminRevisionHistory => 'Қайта қарау тарихы';

  @override
  String get adminNoChangelog => 'Өзгеріс журналы жоқ.';

  @override
  String get adminRemoveRepository => 'Репозиторийді жою';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return '«$name» жойылсын ба?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Репозиторийлерді сақтау мүмкін болмады: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Репозиторийлерді жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminRepositoryNameHint => 'мысалы Jellyfin Тұрақты';

  @override
  String get adminRepositoryUrl => 'Репозиторий URL';

  @override
  String get adminAddEntry => 'Жазба қосу';

  @override
  String get adminInvalidUrl => 'Жарамсыз URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Плагин параметрлерін жүктеу мүмкін емес: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri ашу мүмкін болмады';
  }

  @override
  String get adminOpenInBrowser => 'Браузерде ашыңыз';

  @override
  String get adminOpenExternally => 'Сырттай ашыңыз';

  @override
  String get adminGeneralSettings => 'Жалпы параметрлер';

  @override
  String get adminServerName => 'Сервер атауы';

  @override
  String get adminPreferredMetadataCountry => 'Таңдаулы метадеректер елі';

  @override
  String get adminCachePath => 'Кэш жолы';

  @override
  String get adminMetadataPath => 'Метадеректер жолы';

  @override
  String get adminLibraryScanConcurrency =>
      'Кітапхананы сканерлеудің параллельдігі';

  @override
  String get adminParallelImageEncodingLimit =>
      'Параллель кескінді кодтау шегі';

  @override
  String get adminSlowResponseThreshold => 'Баяу жауап шегі (мс)';

  @override
  String get adminBrandingLoadFailed => 'Бренд параметрлері жүктелмеді';

  @override
  String get adminLoginDisclaimer => 'Жүйеге кіруден бас тарту';

  @override
  String get adminLoginDisclaimerHint =>
      'Жүйеге кіру пішінінің астында HTML көрсетіледі';

  @override
  String get adminCustomCss => 'Арнаулы CSS';

  @override
  String get adminCustomCssHint =>
      'Веб-интерфейске қолданылған пайдаланушы CSS';

  @override
  String get adminEnableSplashScreen => 'Экранды қосу';

  @override
  String get adminStreamingLoadFailed =>
      'Ағындық параметрлерді жүктеу мүмкін болмады';

  @override
  String get adminStreamingDescription =>
      'Қашықтағы қосылымдар үшін жаһандық ағындық бит жылдамдығы шектеулерін орнатыңыз.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Қашықтағы клиенттің бит жылдамдығының шегі (Мбит/с)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Бос қалдырыңыз немесе шектеусіз үшін 0 қалдырыңыз';

  @override
  String get adminPlaybackLoadFailed => 'Ойнату параметрлері жүктелмеді';

  @override
  String get adminHardwareAcceleration => 'Аппараттық жеделдету';

  @override
  String get adminVaapiDevice => 'VA-API құрылғысы';

  @override
  String get adminEnableHardwareEncoding => 'Аппараттық кодтауды қосыңыз';

  @override
  String get adminEnableHardwareDecoding =>
      'Аппараттық құралдардың декодтауын қосыңыз:';

  @override
  String get adminEncodingThreads => 'Жіптерді кодтау';

  @override
  String get adminAutomatic => '0 = автоматты';

  @override
  String get adminTranscodingTempPath => 'Транскодтау уақытша жол';

  @override
  String get adminEnableFallbackFont => 'Қосымша қаріпті қосыңыз';

  @override
  String get adminFallbackFontPath => 'Қайта қаріп жолы';

  @override
  String get adminAllowSegmentDeletion => 'Сегментті жоюға рұқсат ету';

  @override
  String get adminSegmentKeepSeconds => 'Сегменттерді сақтау (секундтар)';

  @override
  String get adminThrottleBuffering => 'Дроссельді буферлеу';

  @override
  String get adminTrickplayLoadFailed =>
      'Trickplay параметрлерін жүктеу мүмкін болмады';

  @override
  String get adminEnableHardwareAcceleration =>
      'Аппараттық жеделдетуді қосыңыз';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Тек негізгі кадрды шығаруды қосыңыз';

  @override
  String get adminKeyFrameSubtitle => 'Жылдамырақ, бірақ дәлдігі төмен';

  @override
  String get adminScanBehavior => 'Тәртіпті сканерлеу';

  @override
  String get adminProcessPriority => 'Процесс басымдығы';

  @override
  String get adminImageSettings => 'Кескін параметрлері';

  @override
  String get adminIntervalMs => 'Аралық (мс)';

  @override
  String get adminCaptureFrameSubtitle =>
      'Жақтауларды қаншалықты жиі түсіру керек';

  @override
  String get adminWidthResolutions => 'Ені ажыратымдылықтары';

  @override
  String get adminTileWidth => 'Плитка ені';

  @override
  String get adminTileHeight => 'Плитка биіктігі';

  @override
  String get adminQualitySubtitle =>
      'Төменгі мәндер = жақсы сапа, үлкенірек файлдар';

  @override
  String get adminProcessThreads => 'Жіптерді өңдеу';

  @override
  String get adminResumeLoadFailed => 'Жалғастыру параметрлері жүктелмеді';

  @override
  String get adminResumeDescription =>
      'Мазмұнның қашан жартылай ойнатылатын немесе толық ойнатылатыны белгіленетінін конфигурациялаңыз.';

  @override
  String get adminMinResumePercentage => 'Резюменің минималды пайызы';

  @override
  String get adminMinResumeSubtitle =>
      'Прогрессті сақтау үшін мазмұн осы пайыздан жоғары ойнатылуы керек';

  @override
  String get adminMaxResumePercentage => 'Резюменің максималды пайызы';

  @override
  String get adminMaxResumeSubtitle =>
      'Осы пайыздан кейін мазмұн толығымен ойнатылды деп саналады';

  @override
  String get adminMinResumeDuration => 'Ең аз түйіндеме ұзақтығы (секунд)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Бұдан қысқа элементтерді қалпына келтіру мүмкін емес';

  @override
  String get adminMinAudiobookResume =>
      'Аудиокітап түйіндемесінің ең аз пайызы';

  @override
  String get adminMaxAudiobookResume =>
      'Аудиокітап түйіндемесінің максималды пайызы';

  @override
  String get adminNetworkingLoadFailed => 'Желі параметрлері жүктелмеді';

  @override
  String get adminNetworkingWarning =>
      'Желі параметрлерін өзгерту серверді қайта іске қосуды қажет етуі мүмкін.';

  @override
  String get adminEnableRemoteAccess => 'Қашықтан қол жеткізуді қосыңыз';

  @override
  String get ports => 'Порттар';

  @override
  String get adminHttpPort => 'HTTP порты';

  @override
  String get adminHttpsPort => 'HTTPS порты';

  @override
  String get adminPublicHttpsPort => 'Қоғамдық HTTPS порты';

  @override
  String get adminBaseUrl => 'Негізгі URL';

  @override
  String get adminBaseUrlHint => 'мыс. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS қосыңыз';

  @override
  String get adminLocalNetwork => 'Жергілікті желі';

  @override
  String get adminLocalNetworkAddresses => 'Жергілікті желі мекенжайлары';

  @override
  String get adminKnownProxies => 'Белгілі проксилер';

  @override
  String get adminRemoteIpFilter => 'Қашықтағы IP сүзгісі';

  @override
  String get adminRemoteIpFilterEntries => 'Қашықтағы IP сүзгісі';

  @override
  String get adminCertificatePath => 'Сертификат жолы';

  @override
  String get whitelist => 'Ақ тізім';

  @override
  String get blacklist => 'Қара тізім';

  @override
  String get notSet => 'Орнатылмаған';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Метадеректерді жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminRefreshMetadata => 'Метадеректерді жаңарту';

  @override
  String get recursive => 'Рекурсивті';

  @override
  String get adminReplaceAllMetadata => 'Барлық метадеректерді ауыстырыңыз';

  @override
  String get adminMetadataRefreshRequested => 'Метадеректерді жаңарту сұралды';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Метадеректерді жаңарту мүмкін болмады: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Қашықтағы сәйкестіктер табылмады';

  @override
  String get adminRemoteResults => 'Қашықтағы нәтижелер';

  @override
  String get adminRemoteMetadataApplied => 'Қашықтағы метадеректер қолданылды';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Қашықтан іздеу орындалмады: $error';
  }

  @override
  String get adminUpdateContentType => 'Мазмұн түрін жаңарту';

  @override
  String get adminContentType => 'Мазмұн түрі';

  @override
  String get adminContentTypeUpdated => 'Мазмұн түрі жаңартылды';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Мазмұн түрін жаңарту мүмкін болмады: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Метадеректер өңдегішін жүктеу сәтсіз аяқталды';

  @override
  String get adminNoPeopleEntries => 'Ешқандай адам жоқ';

  @override
  String get adminNoExternalIds => 'Сыртқы идентификаторлар жоқ';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType кескіні жаңартылды';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Кескінді жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminUnsupportedImageFormat =>
      'Қолдау көрсетілмейтін кескін пішімі';

  @override
  String get adminImageReadFailed => 'Таңдалған кескінді оқу мүмкін болмады';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType кескіні жүктеп салынды';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Кескінді жүктеп салу мүмкін болмады: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType кескінін жою';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType кескіні жойылды';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Кескінді жою мүмкін болмады: $error';
  }

  @override
  String get adminAllProviders => 'Барлық провайдерлер';

  @override
  String get adminNoRemoteImages => 'Ешқандай қашықтағы кескіндер табылмады';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Тюнерді табу мүмкін болмады: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U тюнері';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Файл немесе URL';

  @override
  String get adminTunerIpAddress => 'Тюнердің IP мекенжайы';

  @override
  String get adminTunerFriendlyName => 'Ыңғайлы атауы';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Бір мезгілдегі қосылым шегі';

  @override
  String get adminTunerCountHelp =>
      'Тюнер бір мезгілде рұқсат ететін ағындардың ең көп саны. Шектеусіз ету үшін 0 қойыңыз.';

  @override
  String get adminTunerFallbackBitrate => 'Резервтік ең жоғары ағын битрейті';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Тек таңдаулы арналарды импорттау';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Аппараттық транскодтауға рұқсат ету';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 транскодтау контейнеріне рұқсат ету';

  @override
  String get adminTunerAllowStreamSharing =>
      'Ағынды бірлесіп пайдалануға рұқсат ету';

  @override
  String get adminTunerEnableStreamLooping => 'Ағынды циклмен қайталауды қосу';

  @override
  String get adminTunerIgnoreDts => 'DTS елемеу';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Кірісті бастапқы кадр жиілігімен оқу';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Файл немесе URL';

  @override
  String get adminXmltvMoviePrefix => 'Фильм префиксі';

  @override
  String get adminXmltvMovieCategories => 'Фильм санаттары';

  @override
  String get adminXmltvCategoriesHelp =>
      'Бірнеше санатты тік сызықпен бөліңіз.';

  @override
  String get adminXmltvKidsCategories => 'Балалар санаттары';

  @override
  String get adminXmltvNewsCategories => 'Жаңалықтар санаттары';

  @override
  String get adminXmltvSportsCategories => 'Спорт санаттары';

  @override
  String get adminSdUsername => 'Пайдаланушы аты';

  @override
  String get adminSdPassword => 'Құпия сөз';

  @override
  String get adminSdCountry => 'Ел';

  @override
  String get adminSdCountrySelect => 'Елді таңдаңыз';

  @override
  String get adminSdPostalCode => 'Пошта индексі';

  @override
  String get adminEnableAllTuners => 'Барлық тюнерді қосу';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Тюнерді жою мүмкін болмады: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Провайдерді жою мүмкін болмады: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Сериялық жазу жолы';

  @override
  String get adminMovieRecordingPath => 'Фильм жазбасының жолы';

  @override
  String get adminGuideDaysAuto => 'Автоматты';

  @override
  String get adminRecordingPostProcessor => 'Кейінгі өңдеу қолданбасының жолы';

  @override
  String get adminRecordingPostProcessorArgs => 'Кейінгі өңдеу аргументтері';

  @override
  String get adminSaveRecordingNfo => 'Жазбаның NFO метадеректерін сақтау';

  @override
  String get adminSaveRecordingImages => 'Жазба кескіндерін сақтау';

  @override
  String get adminLiveTvSectionPaths => 'Жазба жолдары';

  @override
  String get adminLiveTvSectionPostProcessing => 'Кейінгі өңдеу';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Параметрлерді сақтау мүмкін болмады: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'Live TV әкімшілігі жүктелмеді';

  @override
  String get adminTunerDevices => 'Тюнер құрылғылары';

  @override
  String get adminNoTunerHosts => 'Тюнер хосттары конфигурацияланбаған';

  @override
  String get adminGuideProviders => 'Гид провайдерлері';

  @override
  String get adminGuideRefreshStarted =>
      'Бағдарлама деректерін жаңарту басталды';

  @override
  String get adminGuideRefreshUnavailable =>
      'Бағдарламаны жаңарту тапсырмасы бұл серверде қолжетімсіз.';

  @override
  String get adminNoListingProviders =>
      'Листинг провайдерлері конфигурацияланбаған';

  @override
  String get adminSettingsSaved => 'Параметрлер сақталды';

  @override
  String get adminBackupsNotAvailable =>
      'Бұл сервер құрылымында сақтық көшірмелер қол жетімді емес.';

  @override
  String get adminRestoreWarning1 =>
      'Қалпына келтіру БАРЛЫҚ ағымдағы сервер деректерін сақтық көшірме деректерімен ауыстырады.';

  @override
  String get adminRestoreWarning2 =>
      'Ағымдағы сервер параметрлері, пайдаланушылар және кітапхана деректері қайта жазылады.';

  @override
  String get adminRestoreWarning3 =>
      'Қалпына келтіруден кейін сервер қайта іске қосылады.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return '$name сақтық көшірмесі қазір қалпына келтірілсін бе?';
  }

  @override
  String get adminBackupsTitle => 'Сақтық көшірмелер';

  @override
  String get adminUnknownDate => 'Белгісіз күн';

  @override
  String get adminUnnamedBackup => 'Аты жоқ сақтық көшірме';

  @override
  String get adminApply => 'Қолдану';

  @override
  String get adminLogsTitle => 'Сервер журналдары';

  @override
  String get adminLogsNewestFirst => 'Ең жаңасы Бірінші';

  @override
  String get adminLogsOldestFirst => 'Ең ескі Бірінші';

  @override
  String get adminLogsJustNow => 'Жаңа ғана';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes мин бұрын';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours сағ бұрын';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days күн бұрын';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName жүктеу мүмкін болмады';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count сәйкестік';
  }

  @override
  String get adminLogViewerNoMatches => 'Сәйкес сызықтар жоқ';

  @override
  String get adminMetadataEditorTitle => 'Метадеректер редакторы';

  @override
  String get adminMetadataIdentify => 'Анықтау';

  @override
  String get adminMetadataType => 'Түр';

  @override
  String get adminMetadataDetails => 'Мәліметтер';

  @override
  String get adminMetadataExternalIds => 'Сыртқы идентификаторлар';

  @override
  String get adminMetadataImages => 'Суреттер';

  @override
  String get adminMetadataFieldTitle => 'Атауы';

  @override
  String get adminMetadataFieldSortTitle => 'Тақырыпты сұрыптау';

  @override
  String get adminMetadataFieldOriginalTitle => 'Түпнұсқа атауы';

  @override
  String get adminMetadataFieldPremiereDate => 'Премьера күні (ЖЖЖЖ-АА-КК)';

  @override
  String get adminMetadataFieldEndDate => 'Аяқталу күні (ЖЖЖЖ-АА-КК)';

  @override
  String get adminMetadataFieldProductionYear => 'Өндіріс жылы';

  @override
  String get adminMetadataFieldOfficialRating => 'Ресми рейтинг';

  @override
  String get adminMetadataFieldCommunityRating => 'Қауымдастық рейтингі';

  @override
  String get adminMetadataFieldCriticRating => 'Сыни бағалау';

  @override
  String get adminMetadataFieldCustomRating => 'Арнаулы рейтинг';

  @override
  String get adminMetadataFieldTagline => 'Таглайн';

  @override
  String get adminMetadataFieldOverview => 'Шолу';

  @override
  String get adminMetadataFieldDisplayOrder => 'Көрсету реті';

  @override
  String get adminMetadataDisplayOrderAired => 'Эфир реті';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Бастапқы эфир күні';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Абсолютті';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Цифрлық';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Оқиға желісі';

  @override
  String get adminMetadataDisplayOrderProduction => 'Өндіріс реті';

  @override
  String get adminMetadataDisplayOrderTv => 'теледидар';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Балама';

  @override
  String get adminMetadataDisplayOrderRegional => 'Аймақтық';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Балама DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Өзгертілген күні';

  @override
  String get adminMetadataDisplayOrderSortName => 'Сұрыптау атауы';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Шыққан күні';

  @override
  String get adminMetadataSettings => 'Метадеректер баптаулары';

  @override
  String get adminMetadataDownloadLanguage => 'Жүктеп алудың қалаулы тілі';

  @override
  String get adminMetadataCountryRegion => 'Ел/аймақ';

  @override
  String get adminMetadataInheritHelp =>
      'Баптауды жоғары деңгейдегі элементтен немесе сервердің әдепкі мәнінен алу үшін мұны «Әдепкі» күйінде қалдырыңыз.';

  @override
  String get adminMetadataField3DFormat => '3D пішімі';

  @override
  String get adminMetadataPersonKindActor => 'Актер';

  @override
  String get adminMetadataPersonKindDirector => 'Режиссер';

  @override
  String get adminMetadataPersonKindComposer => 'Композитор';

  @override
  String get adminMetadataPersonKindWriter => 'Сценарий авторы';

  @override
  String get adminMetadataPersonKindGuestStar => 'Шақырылған актер';

  @override
  String get adminMetadataPersonKindProducer => 'Продюсер';

  @override
  String get adminMetadataPersonKindConductor => 'Дирижер';

  @override
  String get adminMetadataPersonKindLyricist => 'Мәтін авторы';

  @override
  String get adminMetadataPersonKindArranger => 'Музыкалық өңдеуші';

  @override
  String get adminMetadataPersonKindEngineer => 'Инженер';

  @override
  String get adminMetadataPersonKindMixer => 'Микшерлеуші';

  @override
  String get adminMetadataPersonKindRemixer => 'Ремикс авторы';

  @override
  String get adminMetadataPersonKindCreator => 'Жасаушы';

  @override
  String get adminMetadataPersonKindArtist => 'Орындаушы';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Альбом орындаушысы';

  @override
  String get adminMetadataPersonKindAuthor => 'Автор';

  @override
  String get adminMetadataPersonKindIllustrator => 'Иллюстратор';

  @override
  String get adminMetadataPersonKindPenciller => 'Эскиз суретшісі';

  @override
  String get adminMetadataPersonKindInker => 'Контур суретшісі';

  @override
  String get adminMetadataPersonKindColorist => 'Колорист';

  @override
  String get adminMetadataPersonKindLetterer => 'Мәтін безендіруші';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Мұқаба суретшісі';

  @override
  String get adminMetadataPersonKindEditor => 'Редактор';

  @override
  String get adminMetadataPersonKindTranslator => 'Аудармашы';

  @override
  String get adminMetadataPersonKindNarrator => 'Баяндаушы';

  @override
  String get adminMetadataAirDays => 'Эфир күндері';

  @override
  String get adminMetadataLockItem =>
      'Болашақта метадеректер өзгермеуі үшін бұл элементті құлыптау';

  @override
  String get adminMetadataEnabledFields => 'Қосылған өрістер';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Өрісті құлыптап, оның деректері өзгермеуі үшін құсбелгісін алып тастаңыз.';

  @override
  String get adminMetadataLockFieldName => 'Аты';

  @override
  String get adminMetadataLockFieldOverview => 'Шолу';

  @override
  String get adminMetadataLockFieldGenres => 'Жанрлар';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Жас рейтингі';

  @override
  String get adminMetadataLockFieldCast => 'Адамдар';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Түсірілім орындары';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Туған жері';

  @override
  String get adminMetadataLockFieldRuntime => 'Орындалу уақыты';

  @override
  String get adminMetadataLockFieldStudios => 'Студиялар';

  @override
  String get adminMetadataLockFieldTags => 'Тегтер';

  @override
  String get adminMetadataGenres => 'Жанрлар';

  @override
  String get adminMetadataTags => 'Тегтер';

  @override
  String get adminMetadataStudios => 'Студиялар';

  @override
  String get adminMetadataPeople => 'Адамдар';

  @override
  String get adminMetadataAddGenre => 'Жанр қосыңыз';

  @override
  String get adminMetadataAddTag => 'Тег қосыңыз';

  @override
  String get adminMetadataAddStudio => 'Студия қосыңыз';

  @override
  String get adminMetadataAddPerson => 'Адам қосу';

  @override
  String get adminMetadataEditPerson => 'Адамды өңдеу';

  @override
  String get adminMetadataRole => 'Рөл';

  @override
  String get adminMetadataImagePrimary => 'Негізгі';

  @override
  String get adminMetadataImageBackdrop => 'Фон';

  @override
  String get adminMetadataImageLogo => 'Логотип';

  @override
  String get adminMetadataImageBanner => 'Баннер';

  @override
  String get adminMetadataImageThumb => 'Бас бармақ';

  @override
  String get adminMetadataProvider => 'Провайдер';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType кескіні жаңартылды';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType кескіні жүктеп салынды';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType кескіні жойылды';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Кескінді жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Таңдалған кескінді оқу мүмкін болмады';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Кескінді жүктеп салу мүмкін болмады: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType кескінін жою';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Бұл элементтен ағымдағы кескінді жояды.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Кескінді жою мүмкін болмады: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType кескінін таңдау';
  }

  @override
  String get adminMetadataUpload => 'Жүктеп салу';

  @override
  String get adminMetadataUpdate => 'Жаңарту';

  @override
  String get adminMetadataRemoteImage => 'Қашықтағы кескін';

  @override
  String get adminPluginsInstalled => 'Орнатылған';

  @override
  String get adminPluginsCatalog => 'Каталог';

  @override
  String get adminPluginsActive => 'Белсенді';

  @override
  String get adminPluginsRestart => 'Қайтадан қосу';

  @override
  String get adminPluginsRestartRequired => 'Қайта іске қосу қажет';

  @override
  String get adminPluginsNoSearchResults =>
      'Іздеуіңізге сәйкес келетін плагиндер жоқ';

  @override
  String get adminPluginsNoneInstalled => 'Ешқандай плагин орнатылмаған';

  @override
  String get adminPluginsNoneActive => 'Белсенді плагиндер жоқ';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Серверді қайта іске қосуды қажет ететін плагиндер жоқ';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Жаңарту қолжетімді: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Жаңарту қолжетімді';

  @override
  String get adminPluginsPendingRemoval =>
      'Қайта іске қосқаннан кейін жою күтілуде';

  @override
  String get adminPluginsChangesPending =>
      'Қайта іске қосуды күткен өзгерістер';

  @override
  String get adminPluginsEnable => 'Қосу';

  @override
  String get adminPluginsDisable => 'Өшіру';

  @override
  String get adminPluginsInstallUpdate => 'Жаңартуды орнату';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Жаңартуды орнату (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Іздеуіңізге сәйкес пакеттер жоқ';

  @override
  String get adminPluginsCatalogEmpty => 'Қолжетімді пакеттер жоқ';

  @override
  String adminPluginsInstalling(String name) {
    return '«$name» орнатылуда...';
  }

  @override
  String get adminPluginDetailExperimental => 'Эксперименттік интеграция';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Плагин параметрлерін біріктіру әлі эксперименталды. Кейбір өрістер немесе орналасулар әлі дұрыс көрсетілмеуі мүмкін.';

  @override
  String get adminPluginDetailToggle404 =>
      'Плагинді ауыстырып қосу мүмкін болмады. Сервер бұл плагин нұсқасын таба алмады. Плагиндерді жаңартып көріңіз, содан кейін әрекетті қайталаңыз.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Плагинді ауыстырып қосу мүмкін болмады. Мәліметтер алу үшін сервер журналдарын тексеріңіз.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name параметрлері';
  }

  @override
  String get adminPluginDetailDetails => 'Мәліметтер';

  @override
  String get adminPluginDetailDeveloper => 'Әзірлеуші';

  @override
  String get adminPluginDetailRepository => 'Репозиторий';

  @override
  String get adminPluginDetailBundled => 'Жинақталған';

  @override
  String get adminPluginDetailEnablePlugin => 'Плагинді қосыңыз';

  @override
  String get adminPluginDetailRestartRequired =>
      'Өзгерістердің күшіне енуі үшін серверді қайта іске қосу қажет.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Бұл плагин серверді қайта іске қосқаннан кейін жойылады.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Бұл плагин дұрыс жұмыс істемеді және дұрыс жұмыс істемеуі мүмкін.';

  @override
  String get adminPluginDetailNotSupported =>
      'Бұл плагинге ағымдағы сервер нұсқасы қолдау көрсетпейді.';

  @override
  String get adminPluginDetailSuperseded =>
      'Бұл плагин жаңарақ нұсқасымен ауыстырылды.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Репозиторийлерді жүктеу мүмкін болмады: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Репозиторийді жою';

  @override
  String adminReposRemoveConfirm(String name) {
    return '«$name» жойылсын ба?';
  }

  @override
  String get adminReposRemove => 'Алып тастау';

  @override
  String adminReposSaveFailed(String error) {
    return 'Репозиторийлерді сақтау мүмкін болмады: $error';
  }

  @override
  String get adminReposEmpty => 'Репозиторийлер конфигурацияланбаған';

  @override
  String get adminReposEmptySubtitle =>
      'Қол жетімді плагиндерді шолу үшін репозиторий қосыңыз';

  @override
  String get adminReposUnnamed => '(аты жоқ)';

  @override
  String get adminReposEditTitle => 'Репозиторийді өңдеу';

  @override
  String get adminReposAddTitle => 'Репозиторий қосу';

  @override
  String get adminReposUrl => 'Репозиторий URL';

  @override
  String get adminReposNameHint => 'мысалы Jellyfin Тұрақты';

  @override
  String get adminPluginSettingsInvalidUrl => 'Жарамсыз URL';

  @override
  String get adminGeneralSettingsTitle => 'Жалпы параметрлер';

  @override
  String get adminGeneralMetadataLanguage => 'Таңдаулы метадеректер тілі';

  @override
  String get adminGeneralMetadataLanguageHint => 'мысалы en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Таңдаулы метадеректер елі';

  @override
  String get adminGeneralMetadataCountryHint => 'мысалы АҚШ, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Кітапхананы сканерлеудің параллельдігі';

  @override
  String get adminGeneralImageEncodingLimit => 'Параллель кескінді кодтау шегі';

  @override
  String get adminUnknownError => 'Белгісіз қате';

  @override
  String get adminBrowse => 'Шолу';

  @override
  String get adminCloseBrowser => 'Браузерді жабыңыз';

  @override
  String get adminNetworkingTitle => 'Желі құру';

  @override
  String get adminNetworkingRestartWarning =>
      'Желі параметрлерін өзгерту серверді қайта іске қосуды қажет етуі мүмкін.';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS қосыңыз';

  @override
  String get adminNetworkingAddressHint => 'мысалы 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Белгілі проксилер';

  @override
  String get adminNetworkingProxyHint => 'мысалы 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Ақ тізім';

  @override
  String get adminNetworkingBlacklist => 'Қара тізім';

  @override
  String get adminNetworkingAddEntry => 'Жазба қосу';

  @override
  String get adminBrandingTitle => 'Брендинг';

  @override
  String get adminBrandingLoginDisclaimer => 'Жүйеге кіруден бас тарту';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'Жүйеге кіру пішінінің астында HTML көрсетіледі';

  @override
  String get adminBrandingCustomCss => 'Арнаулы CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Веб-интерфейске қолданылған пайдаланушы CSS';

  @override
  String get adminBrandingEnableSplash => 'Экранды қосу';

  @override
  String get adminBrandingSplashUpload => 'Кескінді жүктеп салу';

  @override
  String get adminBrandingSplashUploaded => 'Бастау экраны жаңартылды';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Бастау экранын жүктеп салу мүмкін болмады';

  @override
  String get adminBrandingSplashDeleted => 'Бастау экраны жойылды';

  @override
  String get adminBrandingNoSplash => 'Жеке бастау экраны жоқ';

  @override
  String get adminPlaybackHwAccel => 'Аппараттық жеделдету';

  @override
  String get adminPlaybackHwAccelLabel => 'Аппараттық жеделдету';

  @override
  String get adminPlaybackEnableHwEncoding => 'Аппараттық кодтауды қосыңыз';

  @override
  String get adminPlaybackQsvDevice => 'QSV құрылғысы';

  @override
  String get adminPlaybackEnhancedNvdec => 'Кеңейтілген NVDEC декодерін қосу';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Жүйенің өз аппараттық декодерін таңдау';

  @override
  String get adminPlaybackColorDepth10Hevc => '10 биттік HEVC декодтауы';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10 биттік VP9 декодтауы';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10 биттік декодтауы';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12 биттік декодтауы';

  @override
  String get adminPlaybackHwEncodingSection => 'Аппараттық кодтау';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC кодтауына рұқсат ету';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 кодтауына рұқсат ету';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel аз қуатты H.264 кодерін қосу';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel аз қуатты HEVC кодерін қосу';

  @override
  String get adminPlaybackToneMapping => 'Тон салыстыру';

  @override
  String get adminPlaybackEnableTonemapping => 'Тон салыстыруды қосу';

  @override
  String get adminPlaybackEnableVppTonemapping => 'VPP тон салыстыруын қосу';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox тон салыстыруын қосу';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Тон салыстыру алгоритмі';

  @override
  String get adminPlaybackTonemappingMode => 'Тон салыстыру режимі';

  @override
  String get adminPlaybackTonemappingRange => 'Тон салыстыру ауқымы';

  @override
  String get adminPlaybackTonemappingDesat => 'Тон салыстыру десатурациясы';

  @override
  String get adminPlaybackTonemappingPeak => 'Тон салыстыру шыңы';

  @override
  String get adminPlaybackTonemappingParam => 'Тон салыстыру параметрі';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP тон салыстыруының жарықтығы';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP тон салыстыруының контрасты';

  @override
  String get adminPlaybackEncoderPreset => 'Кодер баптауы';

  @override
  String get adminPlaybackH264Crf => 'H.264 кодтауының CRF мәні';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) кодтауының CRF мәні';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Деинтерлейс әдісі';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Деинтерлейс кезінде кадр жиілігін екі есе арттыру';

  @override
  String get adminPlaybackAudioSection => 'Аудио';

  @override
  String get adminPlaybackEnableAudioVbr => 'VBR аудиокодтауын қосу';

  @override
  String get adminPlaybackDownmixBoost =>
      'Аудионы араластыру кезіндегі күшейту';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Стереоға араластыру алгоритмі';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Мультиплекстеу кезегінің ең үлкен өлшемі';

  @override
  String get adminPlaybackAutoOption => 'Авто';

  @override
  String get adminPlaybackEncoding => 'Кодтау';

  @override
  String get adminPlaybackEncodingThreads => 'Жіптерді кодтау';

  @override
  String get adminPlaybackFallbackFont => 'Қосымша қаріпті қосыңыз';

  @override
  String get adminPlaybackFallbackFontPath => 'Қайта қаріп жолы';

  @override
  String get adminPlaybackStreaming => 'Ағын';

  @override
  String get adminResumeVideo => 'Бейне';

  @override
  String get adminResumeAudiobooks => 'Аудиокітаптар';

  @override
  String get adminStreamingBitrateLimit =>
      'Қашықтағы клиенттің бит жылдамдығының шегі (Мбит/с)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Бос қалдырыңыз немесе шектеусіз үшін 0 қалдырыңыз';

  @override
  String get adminTrickplayHwAccel => 'Аппараттық жеделдетуді қосыңыз';

  @override
  String get adminTrickplayHwEncoding => 'Аппараттық кодтауды қосыңыз';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Тек негізгі кадрды шығаруды қосыңыз';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Жылдамырақ, бірақ дәлдігі төмен';

  @override
  String get adminTrickplayNonBlocking => 'Блокталмайтын';

  @override
  String get adminTrickplayBlocking => 'Блоктау';

  @override
  String get adminTrickplayPriorityHigh => 'Жоғары';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Қалыптыдан жоғары';

  @override
  String get adminTrickplayPriorityNormal => 'Қалыпты';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Қалыптыдан төмен';

  @override
  String get adminTrickplayPriorityIdle => 'Бос';

  @override
  String get adminTrickplayImageSettings => 'Кескін параметрлері';

  @override
  String get adminTrickplayInterval => 'Аралық (мс)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Жақтауларды қаншалықты жиі түсіру керек';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Үтірмен бөлінген пиксель ені (мысалы, 320)';

  @override
  String get adminTrickplayQuality => 'Сапасы';

  @override
  String get adminTrickplayQScale => 'Сапа шкаласы';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Төменгі мәндер = жақсы сапа, үлкенірек файлдар';

  @override
  String get adminTrickplayJpegQuality => 'JPEG сапасы';

  @override
  String get adminTrickplayProcessing => 'Өңдеу';

  @override
  String get adminTasksEmpty => 'Жоспарланған тапсырмалар табылмады';

  @override
  String get adminTasksNoFilterMatch =>
      'Ағымдағы сүзгіге сәйкес тапсырмалар жоқ';

  @override
  String get adminTaskCancelling => 'Бас тартуда...';

  @override
  String get adminTaskRunning => 'Жүгіру...';

  @override
  String get adminTaskNeverRun => 'Ешқашан жүгірме';

  @override
  String get adminTaskStop => 'Тоқтату';

  @override
  String get adminRunningTasks => 'Орындалып жатқан тапсырмалар';

  @override
  String get adminTaskRun => 'Жүгіру';

  @override
  String get adminTaskDetailLastExecution => 'Соңғы орындалу';

  @override
  String get adminTaskDetailStarted => 'Басталды';

  @override
  String get adminTaskDetailEnded => 'Аяқталды';

  @override
  String get adminTaskDetailDuration => 'Ұзақтығы';

  @override
  String get adminTaskDetailErrorLabel => 'Қате:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Күн сайын $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Әр $day сайын $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Қолданбаны іске қосу кезінде';

  @override
  String get adminTaskTriggerTypeDaily => 'Күнделікті';

  @override
  String get adminTaskTriggerTypeWeekly => 'Апта сайын';

  @override
  String get adminTaskTriggerTypeInterval => 'Аралықта';

  @override
  String get adminTaskTriggerIntervalLabel => 'Интервал';

  @override
  String get adminTaskTriggerEveryHour => 'Әр сағат сайын';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сағат',
      one: '$count сағат',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Уақыт';

  @override
  String get adminActivityJustNow => 'Жаңа ғана';

  @override
  String get adminActivityLastHour => 'Соңғы сағат';

  @override
  String get adminActivityToday => 'Бүгін';

  @override
  String get adminActivityYesterday => 'Кеше';

  @override
  String get adminActivityOlder => 'Үлкенірек';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days күн бұрын';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours сағ бұрын';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes мин бұрын';
  }

  @override
  String get adminActivityNow => 'қазір';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours сағ';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days күн';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day.$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Айналдыру кезіндегі алдын ала қарау нобайлары үшін trickplay кескіндерін жасауды реттеңіз.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Қоғамдық HTTPS порты';

  @override
  String get adminNetworkingBaseUrl => 'Негізгі URL';

  @override
  String get adminNetworkingBaseUrlHint => 'мыс. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Ашық HTTP порты';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS талап ету';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Барлық қашықтағы сұраныстарды HTTPS-ке бағыттау. Серверде жарамды сертификат болмаса, әсер етпейді.';

  @override
  String get adminNetworkingCertPassword => 'Сертификат құпия сөзі';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 қосу';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 қосу';

  @override
  String get adminNetworkingLocalSubnets => 'LAN желілері';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Қашықтағы IP сүзгісі';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API құрылғысы';

  @override
  String get adminPlaybackAutomatic => '0 = автоматты';

  @override
  String get adminPlaybackTranscodeTempPath => 'Транскодтау уақытша жол';

  @override
  String get adminPlaybackSegmentDeletion => 'Сегментті жоюға рұқсат ету';

  @override
  String get adminPlaybackSegmentKeep => 'Сегменттерді сақтау (секундтар)';

  @override
  String get adminPlaybackThrottleBuffering => 'Дроссельді буферлеу';

  @override
  String get adminPlaybackThrottleDelay => 'Ағынды шектеу кідірісі (секунд)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Субтитрлерді жүріп жатқанда шығарып алуға рұқсат ету';

  @override
  String get adminResumeMinPct => 'Резюменің минималды пайызы';

  @override
  String get adminResumeMinPctSubtitle =>
      'Прогрессті сақтау үшін мазмұн осы пайыздан жоғары ойнатылуы керек';

  @override
  String get adminResumeMaxPct => 'Резюменің максималды пайызы';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Осы пайыздан кейін мазмұн толығымен ойнатылды деп саналады';

  @override
  String get adminResumeMinDuration => 'Ең аз түйіндеме ұзақтығы (секунд)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Бұдан қысқа элементтерді қалпына келтіру мүмкін емес';

  @override
  String get adminTrickplayScanBehavior => 'Тәртіпті сканерлеу';

  @override
  String get adminTrickplayProcessPriority => 'Процесс басымдығы';

  @override
  String get adminTrickplayTileWidth => 'Плитка ені';

  @override
  String get adminTrickplayTileHeight => 'Плитка биіктігі';

  @override
  String get adminTrickplayProcessThreads => 'Жіптерді өңдеу';

  @override
  String get adminTrickplayWidthResolutions => 'Ені ажыратымдылықтары';

  @override
  String get adminMetadataDefault => 'Әдепкі';

  @override
  String get adminMetadataContentTypeUpdated => 'Мазмұн түрі жаңартылды';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Мазмұн түрін жаңарту мүмкін болмады: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Баяу жауап шегі (мс)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Баяу жауап туралы ескертулерді қосу';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect қосу';

  @override
  String get adminGeneralSectionServer => 'Сервер';

  @override
  String get adminGeneralSectionMetadata => 'Метадеректер';

  @override
  String get adminGeneralSectionPaths => 'Жолдар';

  @override
  String get adminGeneralSectionPerformance => 'Өнімділік';

  @override
  String get adminGeneralCachePath => 'Кэш жолы';

  @override
  String get adminGeneralMetadataPath => 'Метадеректер жолы';

  @override
  String get adminGeneralServerName => 'Сервер атауы';

  @override
  String get adminGeneralDisplayLanguage => 'Қалаулы көрсету тілі';

  @override
  String get adminSettingsLoadFailed => 'Параметрлерді жүктеу сәтсіз аяқталды';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Салыстыруларды жаңарту мүмкін болмады: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Уақыт шегі: $duration';
  }

  @override
  String get folders => 'Қалталар';

  @override
  String get libraries => 'Медиатекалар';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay өшірілген';

  @override
  String get syncPlayDisabledMessage =>
      'Синхрондалған ойнатуды пайдалану үшін SyncPlay параметрін Параметрлерде қосыңыз.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Серверге қолдау көрсетілмейді';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay үшін Jellyfin сервері қажет. Ағымдағы сервер оны қолдамайды.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay тобы';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay тобы';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# қатысушы',
      one: '# қатысушы',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Күтуді елемеу';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Бұл құрылғы буферленген кезде топты жоғары ұстамаңыз';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Баяу мүшелерді күтпестен жергілікті жерде жалғастырыңыз';

  @override
  String get syncPlayRepeat => 'Қайталау';

  @override
  String get syncPlayRepeatSubtitle =>
      'Бір элементті немесе бүкіл кезекті қайта ойнату';

  @override
  String get syncPlayRepeatOne => 'Бір';

  @override
  String get syncPlayShuffleSubtitle =>
      'Кезекті ретімен немесе араластырып ойнату';

  @override
  String get syncPlayShuffleModeShuffled => 'Аралас';

  @override
  String get syncPlayShuffleModeSorted => 'Сұрыпталған';

  @override
  String get syncPlayParticipantYou => 'Сіз';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'кезек әзірге бос';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Бұл топ бар кезде басқалар өз SyncPlay экранынан қосыла алады.';

  @override
  String get syncPlaySyncCurrentQueue => 'Ағымдағы ойнату кезегін синхрондау';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Топтық кезекті жергілікті жерде ойнайтын нәрсемен ауыстырыңыз';

  @override
  String get syncPlayLeaveGroup => 'Топтан шығу';

  @override
  String get syncPlayGroupQueue => 'Топтық кезек';

  @override
  String syncPlayQueueItemFallback(int index) {
    return '$index-элемент';
  }

  @override
  String get syncPlayPlayNow => 'Қазір ойнаңыз';

  @override
  String get syncPlayCreateNewGroup => 'Жаңа топ құру';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Қосылған барлық қатысушымен бірге қарау';

  @override
  String get syncPlayGroupName => 'Топ аты';

  @override
  String get syncPlayDefaultGroupName => 'Менің SyncPlay тобым';

  @override
  String get syncPlayCreateGroup => 'Топ құру';

  @override
  String get syncPlayAvailableGroups => 'Қолжетімді топтар';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Қолжетімді топтар · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Топтар жоқ';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Басқа пайдаланушылар осы серверде құрған топтар осында көрсетіледі.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay тобына қосылу керек пе?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay тобына қосылу ағымдағы ойнату кезегін ауыстыруы мүмкін. Жалғастыру керек пе?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Топқа қосылу қазіргі ойнату кезегіңізді ауыстыруы мүмкін.';

  @override
  String get syncPlayJoin => 'Қосылыңыз';

  @override
  String get syncPlayStateIdle => 'Бос';

  @override
  String get syncPlayStateWaiting => 'Күтуде';

  @override
  String get syncPlayStatePaused => 'Кідіртілді';

  @override
  String get syncPlayStatePlaying => 'Ойнап жатыр';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay тобына қосылды';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName SyncPlay тобынан шықты';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay кіруге тыйым салынды';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Осы SyncPlay тобындағы бір немесе бірнеше элементтерге кіру рұқсатыңыз жоқ. Топ иесінен кітапхана рұқсаттарын тексеруді немесе басқа кезекті таңдауды сұраңыз.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Ойнату $groupName тобымен синхрондалуда';
  }

  @override
  String get voiceSearchUnavailable => 'Дауыспен іздеу қолжетімсіз.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision тікелей ойнату сәтсіз аяқталды';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Осы Dolby Vision ағыны үшін тікелей ойнатуды бастау мүмкін болмады. Серверді қайта кодтау арқылы қайталап көріңіз бе?';

  @override
  String get retryWithTranscode => 'Транскод арқылы қайталап көріңіз';

  @override
  String get dolbyVisionNotSupportedTitle =>
      'Dolby Vision қолданбасына қолдау көрсетілмейді';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Бұл құрылғы Dolby Vision мазмұнын тікелей шеше алмайды. HDR10 қалпына келтіру нұсқасын пайдаланыңыз немесе серверді қайта кодтауды сұраңыз.';

  @override
  String get rememberMyChoice => 'Менің таңдауымды есте сақтаңыз';

  @override
  String get playHdr10Fallback => 'HDR10 нұсқасын ойнату';

  @override
  String get requestTranscode => 'Транскодты сұрау';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# жол табылды',
      one: '# жол табылды',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Барлығын көру';

  @override
  String get noItems => 'Элементтер жоқ';

  @override
  String get switchUser => 'Пайдаланушыны ауыстыру';

  @override
  String get remoteControl => 'Қашықтан басқару құралы';

  @override
  String get mediaBarLoading => 'Медиа жолағы жүктелуде...';

  @override
  String get mediaBarError => 'Медиа жолақ жүктелмеді';

  @override
  String get offlineServerUnavailable =>
      'Интернетке қосылған, бірақ ағымдағы сервер қолжетімсіз.';

  @override
  String get offlineNoInternet =>
      'Сіз желіден тыссыз. Тек жүктеп алынған мазмұн қолжетімді.';

  @override
  String get offlineFileNotAvailable => 'Файл қолжетімді емес';

  @override
  String get offlineSwitchServer => 'Серверді ауыстыру';

  @override
  String get offlineSavedMedia => 'Сақталған медиа';

  @override
  String get offlineBannerTitle => 'Желіден тыссыз';

  @override
  String get offlineBannerSubtitle => 'Жүктеулеріңіз көрсетілуде';

  @override
  String get serverUnreachableBannerTitle => 'Серверге қосылу мүмкін емес';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Ол қайта қосылғанша жүктеулерден ойнатылуда';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Қашықтан ойнату';

  @override
  String castControlFailed(String error) {
    return 'Cast басқаруы орындалмады: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind басқару элементтері';
  }

  @override
  String get castDeviceVolume => 'Құрылғының дыбыс деңгейі';

  @override
  String get castVolumeUnavailable => 'Қолжетімсіз';

  @override
  String castStopKind(String kind) {
    return '$kind тоқтату';
  }

  @override
  String get audioLabel => 'Аудио';

  @override
  String get subtitlesLabel => 'Субтитрлер';

  @override
  String get pinConfirmTitle => 'PIN кодын растаңыз';

  @override
  String get pinSetTitle => 'PIN кодын орнату';

  @override
  String get pinEnterTitle => 'PIN кодын енгізіңіз';

  @override
  String get pinReenterToConfirm => 'Растау үшін PIN кодын қайта енгізіңіз';

  @override
  String pinEnterNDigit(int length) {
    return '$length таңбалы PIN енгізіңіз';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return '$length таңбалы PIN кодыңызды енгізіңіз';
  }

  @override
  String get kidsMode => 'Балалар режимі';

  @override
  String get kidsModeSubtitle =>
      'Қолданбаны жеңілдетіп, одан шығуды PIN кодымен құлыптау';

  @override
  String get kidsModeExit => 'Балалар режимінен шығу';

  @override
  String get kidsModeExitSubtitle =>
      'Қолданбаны толық қалпына келтіру үшін PIN кодын енгізіңіз';

  @override
  String get kidsModeNoPin =>
      'Бұл құрылғыда балалар режимінің PIN коды жоқ, сондықтан балалар режимі қосулы қалады. Қолданба деректерін тазалау оны өшіреді.';

  @override
  String get kidsShowsTitle => 'Менің сериалдарым';

  @override
  String get kidsShowsSayIt => 'Айтыңыз';

  @override
  String get kidsShowsSpellIt => 'Әріптеп теріңіз';

  @override
  String get kidsShowsEmpty => 'Мұнда әзірге сериалдар жоқ';

  @override
  String get kidsSpellPickLetter => 'Әріп таңдаңыз';

  @override
  String kidsSpellNoMatch(String letters) {
    return '«$letters» деген ештеңе табылмады';
  }

  @override
  String get kidsSpellTryAnother =>
      'Басқа әріпті байқап көріңіз немесе мыналардың бірін таңдаңыз';

  @override
  String get kidsMoviesTitle => 'Менің фильмдерім';

  @override
  String get kidsMoviesEmpty => 'Мұнда әзірге фильмдер жоқ';

  @override
  String get kidsGamesTitle => 'Менің ойындарым';

  @override
  String get kidsGamesEmpty => 'Мұнда әзірге ойындар жоқ';

  @override
  String kidsHomeGreeting(String name) {
    return 'Сәлем, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Сұрау: $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Балалар режимін өшіру үшін оларға хабарлама жібереді';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first немесе $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return '$names жауабын күтудеміз';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title «иә» деді';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title «қазір емес» деді';
  }

  @override
  String get kidsModeAskEnded =>
      'Ешкім жауап бермеді. Кейінірек қайта сұрап көріңіз.';

  @override
  String get kidsModeAskFailed => 'Хабарлама жетпеді. Қайта байқап көріңіз.';

  @override
  String kidsAskTitle(String name) {
    return '$name балалар режимінен шыққысы келеді';
  }

  @override
  String kidsAskBody(String name) {
    return 'Мақұлдасаңыз, $name пайдаланып отырған құрылғыда балалар режимі өшіріледі.';
  }

  @override
  String kidsAskApproved(String name) {
    return '$name үшін балалар режимі өшірілуде';
  }

  @override
  String kidsAskDenied(String name) {
    return '$name үшін балалар режимі қосулы қалады';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title жауап беріп қойды';
  }

  @override
  String get kidsAskGone => 'Бұл өтініш аяқталды';

  @override
  String get kidsAskInKidsMode =>
      'Бұл құрылғы балалар режимінде, сондықтан ересек адам өз құрылғысынан жауап беруі керек.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return '$name пайдаланушысына ауысу үшін балалар режимінің PIN кодын енгізіңіз';
  }

  @override
  String get kidsPlayerWords => 'Экрандағы сөздер';

  @override
  String get kidsPlayerAlmostDone => 'Аз ғана қалды!';

  @override
  String get pinIncorrect => 'Қате PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Әрекет саны тым көп. $wait өткен соң қайталап көріңіз.';
  }

  @override
  String get pinMismatch => 'PIN кодтары сәйкес келмейді';

  @override
  String get pinForgot => 'PIN кодын ұмыттыңыз ба?';

  @override
  String get pinClear => 'Тазалау';

  @override
  String get pinBackspace => 'Жою';

  @override
  String get quickConnectAuthorized => 'Quick Connect сұранысы расталды.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect коды жарамсыз немесе мерзімі өткен.';

  @override
  String get quickConnectNotSupported =>
      'Бұл серверде Quick Connect функциясына қолдау көрсетілмейді.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect кодын растау мүмкін болмады.';

  @override
  String get quickConnectDisabled => 'Бұл серверде Quick Connect өшірілген.';

  @override
  String get quickConnectForbidden =>
      'Тіркелгіңіз осы Quick Connect сұрауына рұқсат бере алмайды.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect коды табылмады. Жаңа кодты байқап көріңіз.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect қатесі: $message';
  }

  @override
  String get quickConnectEnterCode => 'Кодты енгізіңіз';

  @override
  String get quickConnectAuthorize => 'Рұқсат ету';

  @override
  String remoteCommandFailed(String error) {
    return 'Пәрмен орындалмады: $error';
  }

  @override
  String get remoteControlTitle => 'Қашықтан басқару құралы';

  @override
  String get remoteFailedToLoadSessions => 'Сеанстарды жүктеу сәтсіз аяқталды';

  @override
  String get remoteNoSessions => 'Басқарылатын сеанстар жоқ';

  @override
  String get remoteStartPlayback => 'Басқа құрылғыда ойнатуды бастаңыз';

  @override
  String get unknownUser => 'Белгісіз';

  @override
  String get unknownItem => 'Белгісіз';

  @override
  String get remoteNothingPlaying => 'Бұл сеанста ештеңе ойнамайды';

  @override
  String get castingStarted => 'Таңдалған құрылғыда трансляция басталды';

  @override
  String castingFailed(String error) {
    return 'Тасымалдауды бастау мүмкін болмады: $error';
  }

  @override
  String get noRemoteDevices => 'Қашықтан ойнату құрылғылары қолжетімді емес.';

  @override
  String get noRemoteDevicesIos =>
      'Қашықтан ойнату құрылғылары қолжетімді емес.\n\niOS жүйесінде AirPlay мақсаттары симуляторда қолжетімсіз болуы мүмкін.';

  @override
  String get trackActionPlayNext => 'Келесі ойнату';

  @override
  String get trackActionViewDetails => 'Мәліметтерді көру';

  @override
  String get trackActionAddToQueue => 'Кезекке қосу';

  @override
  String get trackActionAddToPlaylist => 'Ойнату тізіміне қосу';

  @override
  String get trackActionCancelDownload => 'Жүктеп алудан бас тарту';

  @override
  String get trackActionDeleteFromPlaylist => 'Ойнату тізімінен жою';

  @override
  String get trackActionMoveUp => 'Жоғары жылжыту';

  @override
  String get trackActionMoveDown => 'Төменге жылжытыңыз';

  @override
  String get trackActionRemoveFromFavorites => 'Таңдаулылардан өшіру';

  @override
  String get trackActionAddToFavorites => 'Таңдаулыларға қосу';

  @override
  String get trackActionGoToAlbum => 'Альбомға өтіңіз';

  @override
  String get trackActionGoToArtist => 'Суретшіге өтіңіз';

  @override
  String trackActionDownloading(String name) {
    return '$name жүктелуде...';
  }

  @override
  String get trackActionDeletedFile => 'Жүктеп алынған файл жойылды';

  @override
  String get trackActionDeleteFileFailed =>
      'Жүктеп алынған файлды жою мүмкін болмады';

  @override
  String get shuffleBy => 'Араластыру';

  @override
  String get shuffleLibrary => 'Медиатека';

  @override
  String get shuffleGenre => 'Жанр';

  @override
  String get posterDisplayTitle => 'Дисплей';

  @override
  String get posterImageType => 'Кескін түрі';

  @override
  String get imageTypePoster => 'Постер';

  @override
  String get imageTypeThumbnail => 'Нобай';

  @override
  String get imageTypeBanner => 'Баннер';

  @override
  String get playlistAddFailed => 'Ойнату тізіміне қосу мүмкін болмады';

  @override
  String get playlistCreateFailed => 'Ойнату тізімі жасалмады';

  @override
  String get playlistNew => 'Жаңа ойнату тізімі';

  @override
  String get playlistCreate => 'Жасау';

  @override
  String get playlistCreateNew => 'Жаңа ойнату тізімін жасау';

  @override
  String get playlistNoneFound => 'Ойнату тізімдері табылмады';

  @override
  String get addToPlaylist => 'Ойнату тізіміне қосу';

  @override
  String get removeFromPlaylist => 'Ойнату тізімінен алып тастау';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return '$item элементін $playlist ойнату тізімінен алып тастау керек пе?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Ойнату тізімінен алып тастау мүмкін болмады';

  @override
  String get lyricsNotAvailable => 'Ән мәтіндері жоқ';

  @override
  String get upNext => 'Келесі';

  @override
  String get playNext => 'Келесі ойнату';

  @override
  String get stillWatchingContent =>
      'Ойнату кідіртілді. Сіз әлі қарап отырсыз ба?';

  @override
  String get stillWatchingStop => 'Тоқтату';

  @override
  String get stillWatchingContinue => 'Жалғастыру';

  @override
  String skipSegment(String segment) {
    return '$segment өткізіп жіберу';
  }

  @override
  String get liveTv => 'Тікелей теледидар';

  @override
  String get continueWatchingAndNextUp => 'Көруді және келесіні жалғастыру';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return '$total ішінен $current жүктелуде — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName жүктелуде';
  }

  @override
  String get nextEpisode => 'Келесі эпизод';

  @override
  String get moreFromThisSeason => 'Осы маусымнан көбірек';

  @override
  String get playerTooltipPlaybackSpeed => 'Ойнату жылдамдығы';

  @override
  String get playerTooltipCastControls => 'Трансляцияны басқару элементтері';

  @override
  String get playerTooltipPlaybackQuality => 'Бит жылдамдығы';

  @override
  String get playerTooltipEnterFullscreen => 'Толық экранға өтіңіз';

  @override
  String get playerTooltipExitFullscreen => 'Толық экраннан шығу';

  @override
  String get playerTooltipFloatOnTop => 'Үстінде қалқыңыз';

  @override
  String get playerTooltipExitFloatOnTop => 'Үстіңгі жағындағы қалқыманы өшіру';

  @override
  String get playerTooltipPictureInPicture => 'Суреттегі сурет';

  @override
  String get playerTooltipExitPictureInPicture =>
      '«Суреттегі сурет» режимінен шығу';

  @override
  String get playerPlayingInPictureInPicture =>
      '«Суреттегі сурет» режимінде ойнатылуда';

  @override
  String get playerTooltipLockLandscape => 'Пейзажды құлыптау';

  @override
  String get playerTooltipUnlockOrientation => 'Айналдыруға рұқсат етіңіз';

  @override
  String get playerTooltipPrevious => 'Алдыңғы';

  @override
  String get playerTooltipSeekBack => 'Артқа іздеу';

  @override
  String get playerTooltipSeekForward => 'Алға ұмтыл';

  @override
  String get playerTooltipMinimize => 'Ойнатқышты кішірейту';

  @override
  String get miniPlayerOpenPlayer => 'Ойнатқышты ашу';

  @override
  String get contextMenuMarkWatched => 'Қаралған деп белгілеу';

  @override
  String get contextMenuMarkUnwatched => 'Қаралмаған деп белгілеңіз';

  @override
  String get contextMenuAddToFavorites => 'Таңдаулыларға қосу';

  @override
  String get contextMenuRemoveFromFavorites => 'Таңдаулылардан өшіру';

  @override
  String get contextMenuGoToSeason => 'Маусымға өту';

  @override
  String get contextMenuGoToSeries => 'Серияға өтіңіз';

  @override
  String get contextMenuHideFromContinueWatching =>
      '«Көруді жалғастыру» бөлімінен жасыру';

  @override
  String get contextMenuHideFromNextUp => '«Келесі» бөлімінен жасыру';

  @override
  String get contextMenuAddToCollection => 'Жинаққа қосу';

  @override
  String get contextMenuRemoveFromCollection => 'Жинақтан алып тастау';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return '«$item» элементін «$collection» жинағынан алып тастау керек пе? Ол кітапханаңызда қалады.';
  }

  @override
  String get removeFromCollectionFailed =>
      'Жинақтан алып тастау мүмкін болмады';

  @override
  String get settingsAdministrationSubtitle =>
      'Серверді басқару тақтасына қол жеткізіңіз';

  @override
  String get settingsDynamicContent => 'Динамикалық мазмұн';

  @override
  String get settingsDynamicContentSubtitle =>
      'Медиа жолағы және көрнекі қабаттасмалар';

  @override
  String get settingsAboutSubtitle =>
      'Қолданба нұсқасы, заңды ақпарат және несиелер';

  @override
  String get settingsSortServersBy => 'Серверлерді сұрыптау';

  @override
  String get settingsLastUsed => 'Соңғы пайдаланылған';

  @override
  String get settingsAlphabetical => 'Алфавиттік';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Өздігінен қол қойылған сертификаттарға рұқсат ету';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Өздігінен қол қойылған немесе жеке ЦС берген TLS сертификаттарын пайдаланатын серверлерге сену. Тек өзіңіз басқаратын серверлер үшін қосыңыз. Бұл барлық қосылым үшін сертификатты тексеруді өшіреді.';

  @override
  String get untrustedServerCertificate =>
      'Бұл сервердің сертификаты сенімді емес. Егер бұл өз серверіңіз болса және ол өздігінен қол қойылған немесе жеке сертификатты пайдаланса, оған осы жерде рұқсат бере аласыз.';

  @override
  String get clientCertTitle => 'Клиент сертификаты';

  @override
  String clientCertHost(String host) {
    return '$host хостына арналған сертификат';
  }

  @override
  String get clientCertChooseFile => 'Файлды таңдау';

  @override
  String get clientCertPassword => 'Сертификат құпия сөзі';

  @override
  String get clientCertStartUpload => 'Телефоннан жіберу';

  @override
  String get clientCertUploadHint =>
      'Бұл кодты телефонмен сканерлеңіз немесе мекенжайды телефон браузерінде ашыңыз, содан кейін файлды таңдап, құпиясөзін енгізіңіз.';

  @override
  String get clientCertStopUpload => 'Күтуді тоқтату';

  @override
  String get clientCertNoFileData =>
      'Файлды оқу мүмкін болмады. Қайта әрекет етіңіз.';

  @override
  String get clientCertPickFailed =>
      'Файл таңдау терезесін ашу мүмкін болмады.';

  @override
  String get clientCertUploadFailed =>
      'Жүктеп салу бетін іске қосу мүмкін болмады. Қайта әрекет етіңіз.';

  @override
  String get clientCertNoSecureStorage =>
      'Бұл құрылғыда қауіпсіз сақтау орны жоқ, сондықтан сертификатты сақтау мүмкін емес. Linux жүйесінде libsecret бумасын орнатып, қайта әрекет етіңіз.';

  @override
  String get clientCertDecodeFailed =>
      'Бұл файлды сертификат ретінде оқу мүмкін болмады. Оның .p12 немесе .pfx файл екеніне көз жеткізіңіз.';

  @override
  String get clientCertWrongPassword =>
      'Енгізілген құпиясөз бұл сертификатты ашпайды.';

  @override
  String get clientCertRequired =>
      'Бұл серверге клиент сертификаты (mTLS) қажет. Жалғастыру үшін осы хостқа сертификат қосыңыз.';

  @override
  String clientCertExpired(String date) {
    return 'Бұл серверге арналған сертификаттың мерзімі $date күні аяқталды. Жалғастыру үшін оны ауыстырыңыз.';
  }

  @override
  String get clientCertAddButton => 'Клиент сертификатын қосу';

  @override
  String get settingsClientCertificates => 'Клиент сертификаттары';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Сертификат талап ететін серверлерге (mTLS) қолданба ұсынатын сертификаттар';

  @override
  String get clientCertSubject => 'Иесі';

  @override
  String clientCertExpires(String date) {
    return 'Жарамдылық мерзімі: $date';
  }

  @override
  String get clientCertReplace => 'Ауыстыру';

  @override
  String get clientCertAdd => 'Сертификат қосу';

  @override
  String get clientCertAddHostPrompt => 'Қай сервер хостына сертификат қажет?';

  @override
  String get itemBlockedByParentalControls => 'Бұл қолжетімсіз';

  @override
  String get blockedRatingsCeilingHint =>
      'Белгілі бір рейтингті бұғаттасаңыз, одан жоғары барлық рейтингтер де бұғатталады.';

  @override
  String get blockedRatingsUnrankedSection => 'Тек өзін ғана бұғаттайды';

  @override
  String get settingsHomePage => 'Негізгі бет';

  @override
  String get settingsTwentyFourHourClock => '24 сағаттық сағат';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Сағат көрсетілген жерде 24 сағаттық уақыт пішімдеуін пайдаланыңыз';

  @override
  String get settingsDateFormat => 'Күн пішімі';

  @override
  String get settingsDateFormatDescription =>
      'Күнтізбе мен шыққан күндер үшін ай-күн, күн-ай немесе аймақ бойынша әдепкі пішімді таңдаңыз';

  @override
  String get dateFormatSystem => 'Аймақ бойынша әдепкі';

  @override
  String get dateFormatMonthDay => 'Ай / күн (қараша 10)';

  @override
  String get dateFormatDayMonth => 'Күн / ай (10 қараша)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Шарлау жолағында араластыру түймесін көрсетіңіз';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Шарлау жолағында жанрлар түймесін көрсетіңіз';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Навигация жолағында таңдаулылар түймесін көрсетіңіз';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Серверде тікелей эфир кітапханасы болса, шарлау жолағында «Тікелей эфир» түймесін көрсету';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Шарлау жолағында кітапханалар түймесін көрсетіңіз';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Навигация жолағында Seerr түймесін көрсету';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Жоғарғы навигация жолағында мәтіндік белгілерді әрқашан көрсету';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Әрбір кітапхананың басты бетінің көріну мүмкіндігін ауыстырып-қосқыш. Өзгерістердің күшіне енуі үшін Moonfin қолданбасын қайта іске қосыңыз.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Медиа жолағы және жергілікті алдын ала қараулар';

  @override
  String get settingsVisualOverlays => 'Көрнекі қабаттасулар';

  @override
  String get settingsSeasonalSurprise => 'Маусымдық тосынсый';

  @override
  String get useNativeEmulator => 'Нативті эмуляция';

  @override
  String get useNativeEmulatorSubtitle =>
      'Ойындарды EmulatorJS веб-ойнатқышының орнына нативті ядролармен ойнау';

  @override
  String get emulatorCores => 'Эмулятор ядролары';

  @override
  String get emulatorCoresSubtitle =>
      'Ойындарды нативті түрде ойнау үшін жүйелерді жүктеп алыңыз';

  @override
  String get emulatorCoresDescription =>
      'Қай жүйелерді орнату керектігін таңдаңыз. Ядроларды libretro жобасы ұсынады және олар ойындарды браузер терезесінде емес, нативті түрде іске қосуға мүмкіндік береді.';

  @override
  String get emulatorCoreDownloading => 'Жүктеп алынуда';

  @override
  String get emulatorCoreUnavailable => 'Бұл құрылғы үшін қолжетімсіз';

  @override
  String get emulatorCoreDownloadFailed =>
      'Ядроны жүктеп алу мүмкін болмады. Байланысты тексеріп, қайта әрекет етіңіз.';

  @override
  String emulatorCoreResetSettings(String system) {
    return '$system баптауларын әдепкі мәндерге қайтару';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Баптаулар әдепкі мәндерге қайтарылды.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Баптауларды қайтару мүмкін болмады. Байланысты тексеріп, қайта әрекет етіңіз.';

  @override
  String get downloadedGames => 'Жүктеп алынған ойындар';

  @override
  String get downloadedGamesSubtitle => 'Ойын файлдары алған орынды босату';

  @override
  String get downloadedGamesDescription =>
      'Ойындар іске қосылмас бұрын осы құрылғыға көшіріледі. Орын босату үшін аяқтаған ойындарыңызды алып тастаңыз. Сақталған деректер серверде қалады және жойылмайды.';

  @override
  String get downloadedGamesEmpty =>
      'Бұл құрылғыға әзірше бірде-бір ойын жүктеп алынбаған.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count ойын, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Барлығын алып тастау';

  @override
  String removeDownloadedGameConfirm(String title) {
    return '$title ойынын осы құрылғыдан алып тастау керек пе? Келесі жолы ойнағанда ол қайта жүктеп алынады.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Жүктеп алынған барлық ойынды осы құрылғыдан алып тастау керек пе? Келесі жолы ойнағанда олар қайта жүктеп алынады.';

  @override
  String get settingsHigh => 'Жоғары';

  @override
  String get settingsLow => 'Төмен';

  @override
  String get settingsCustomPath => 'Теңшелетін жол';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Жүктеп алу қалтасының жолын енгізіңіз';

  @override
  String get settingsConcurrentDownloads => 'Бір мезгілде жүктеулер';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Бірден жүктеп алуға болатын элементтердің максималды саны.';

  @override
  String get settingsAppInfo => 'ҚОЛДАНБА АҚПАРАТЫ';

  @override
  String get settingsReportAnIssue => 'Мәселе туралы хабарлау';

  @override
  String get settingsReportAnIssueSubtitle =>
      'GitHub жүйесінде мәселені бақылау құралын ашыңыз';

  @override
  String get settingsJoinDiscord => 'Discord-қа қосылыңыз';

  @override
  String get settingsJoinDiscordSubtitle => 'Қауымдастықпен сөйлесу';

  @override
  String get settingsJoinTheDiscord => 'Discord қосылыңыз';

  @override
  String get settingsSupportMoonfin => 'Қолдау Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Әзірлеушіге бір кесе кофеге қайыр беру';

  @override
  String get settingsLegal => 'ЗАҢДЫ';

  @override
  String get settingsLicenses => 'Лицензиялар';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Ашық бастапқы лицензия туралы ескертулер';

  @override
  String get settingsPrivacyPolicy => 'Құпиялылық саясаты';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moonfin деректеріңізді қалай өңдейді';

  @override
  String get settingsCheckForUpdates => 'Жаңартуларды тексеріңіз';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Соңғы Moonfin шығарылымын тексеріңіз';

  @override
  String get settingsBoth => 'Екеуі де';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Мазмұн түрі сүзгісін араластыру';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Аудио тректер, өңдеу және өту опциялары';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Автоматтандырылған ойнату және реттілік';

  @override
  String get settingsSyncplaySubtitle =>
      'Топтық сеанстар үшін синхрондау логикасы';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Кіріспелер мен шығыстарды өткізіп жіберу керек пе?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment сегменттері';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Медиасегмент кері санағы';

  @override
  String get settingsProgressBar => 'Прогресс жолағы';

  @override
  String get settingsTimer => 'Таймер';

  @override
  String get settingsNone => 'Жоқ';

  @override
  String get settingsSkipButtonAutoHide => 'Өткізіп жіберу түймесін автожасыру';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Кіріспе мен титрді өткізіп жіберу түймесін бірнеше секундтан кейін автоматты түрде жасыру.';

  @override
  String get settingsPromptUser => 'Шұғыл пайдаланушы';

  @override
  String get settingsSkip => 'Өткізіп жіберу';

  @override
  String get settingsDoNothing => 'Ештеңе жасама';

  @override
  String get settingsMaxBitrateDescription =>
      'Ағынның бит жылдамдығын шектеңіз. Осы шекті мәннен жоғары мазмұн сәйкестендіру үшін қайта кодталады.';

  @override
  String get settingsMaxResolutionDescription =>
      'Ойыншы сұрайтын максималды ажыратымдылықты шектеңіз. Ажыратымдылығы жоғары мазмұн қайта кодталады.';

  @override
  String get settingsPlayerZoomDescription =>
      'Бейнені экранға сыйғызу үшін қалай масштабтау керек.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Ойнату механизмі (Android теледидары)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV құрылғыларында әдепкі ойнату механизмін таңдаңыз. Өзгерістер келесі ойнату сеансына қолданылады.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (ұсынылады)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (мұра)';

  @override
  String get settingsRedetectDisplay => 'Экранды қайта анықтау';

  @override
  String get settingsRedetectDisplayDescription =>
      'Теледидардың қандай HDR пішімдерін қолдайтынын қайта тексеріңіз. Егер теледидар немесе ресивер кеш қосылғандықтан Dolby Vision немесе HDR10 бейнелері транскодталып жатса, осыны қолданыңыз.';

  @override
  String get settingsDisplayIsSdr => 'Теледидарым HDR қолдамайды';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Бұл экранның HDR қолдауын хабарлауды тоқтатыңыз. Анықтау жүйесі теледидарыңыз іс жүзінде көрсете алмайтын HDR пішімін қайта-қайта көрсетіп жатса ғана қолданыңыз.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Экран қайта анықталды: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'HDR пішімдері анықталмады';

  @override
  String get settingsDisplayMarkedSdr => 'Экран SDR ретінде сақталды';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Қайта';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision декодтауы жоқ құрылғылардағы Dolby Vision тақырыптарының әрекеті.';

  @override
  String get settingsAskEachTime => 'Әр жолы сұраңыз';

  @override
  String get settingsPreferHdr10Fallback =>
      'HDR10 қалпына келтіруге артықшылық беріңіз';

  @override
  String get settingsPreferServerTranscode => 'Серверді транскодтауды ұнатыңыз';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision профилі 7 тікелей ойнату';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision профилінің 7 жақсарту қабатының ағындарының тікелей ойнату қажеттігін басқарады.';

  @override
  String get settingsAutoAftkrtEnabled => 'Авто';

  @override
  String get settingsEnabledOnThisDevice => 'Қосылған';

  @override
  String get settingsDisabledPreferTranscode => 'Өшірулі';

  @override
  String get settingsResumeRewindDescription =>
      'Ойнатуды жалғастырған кезде (Көруді жалғастыру немесе мультимедиа элементі бетінен) қанша секундты кері айналдыру керек?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Кідірту түймесін басқаннан кейін ойнатуды жалғастырған кезде, неше секунд қайта оралу керек?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Артқа айналдыру түймесін басқаннан кейін неше секунд артқа секіру керек.';

  @override
  String get settingsOneSecond => '1 секунд';

  @override
  String get settingsThreeSeconds => '3 секунд';

  @override
  String get settingsFortyFiveSeconds => '45 секунд';

  @override
  String get settingsSixtySeconds => '60 секунд';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Жылдам алға түймесін басқаннан кейін қанша секунд алға секіру керек.';

  @override
  String get settingsHideControlsAfter => 'Басқару элементтерін жасыру уақыты';

  @override
  String get settingsHideControlsAfterDescription =>
      'Түймені соңғы рет басқаннан, экранды түрткеннен немесе тінтуірді жылжытқаннан кейін ойнатқыштың басқару элементтерінің экранда тұру уақыты.';

  @override
  String get settingsHdrControlsDimming =>
      'HDR режимінде басқару элементтерін күңгірттеу';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'HDR бейнесінде ақ түс әлдеқайда жарық көрінеді, сондықтан ойнату кезінде басқару элементтері осы шамада күңгірттенеді.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'AC3 биттік ағыны сыртқы декодерге';

  @override
  String get settingsCinemaMode => 'Кинотеатр режимі';

  @override
  String get settingsCinemaModeSubtitle =>
      'Негізгі мүмкіндіктен бұрын трейлерлерді/алдын ала роликтерді ойнату';

  @override
  String get settingsCinemaModeEpisodes =>
      'Бөлімдерге арналған кинотеатр режимі';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Сериал бөлімдерінің алдында кіріспе роликтерді де ойнату';

  @override
  String get settingsNextUpDisplayDescription =>
      'Кеңейтілген эпизод суреті мен сипаттамасы бар толық картаны көрсетеді. Минималды ықшам кері санақ қабатын көрсетеді. Өшірулі болса шақыруды толығымен жасырады.';

  @override
  String get settingsShort => 'Қысқа';

  @override
  String get settingsLong => 'Ұзақ';

  @override
  String get settingsVeryLong => 'Өте ұзақ';

  @override
  String get settingsVideoStartDelay => 'Бейнені бастаудың кешігуі';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value мс';
  }

  @override
  String get settingsLiveTvDirect => 'Тікелей тікелей эфир';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Live TV үшін тікелей ойнатуды қосыңыз';

  @override
  String get settingsOpenGroups => 'Топтарды ашыңыз';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay топтарын жасаңыз, қосылыңыз немесе басқарыңыз';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay қосулы';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Топтық көру мүмкіндіктерін қосыңыз';

  @override
  String get settingsSyncplayButton => 'SyncPlay түймесі';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Шарлау жолағында SyncPlay түймесін көрсетіңіз';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Жетілдірілген түзету';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Ұқсас синхрондау логикасын қосыңыз';

  @override
  String get settingsSyncplaySyncCorrection => 'Синхронды түзету';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Синхронда болу үшін ойнатуды автоматты түрде реттеңіз';

  @override
  String get settingsSyncplaySpeedToSync => 'Синхрондау жылдамдығы';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Синхрондау үшін ойнату жылдамдығын реттеуді пайдаланыңыз';

  @override
  String get settingsSyncplaySkipToSync => 'Синхрондауға өтіңіз';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Синхрондау үшін іздеуді пайдаланыңыз';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Ең аз жылдамдықты кешіктіру';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Максималды жылдамдықты кешіктіру';

  @override
  String get settingsSyncplaySpeedDuration => 'Жылдамдық ұзақтығы';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Ең аз өткізіп жіберу кешігуі';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay қосымша офсет';

  @override
  String get onNow => 'Қазір қосулы';

  @override
  String get collections => 'Жинақтар';

  @override
  String get lastPlayed => 'Соңғы ойналған';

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
    return 'Жақында шыққан: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Келесі эпизодты автоойнату';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Қолжетімді болғанда келесі эпизодты автоматты түрде ойнату.';

  @override
  String get skipSilenceTitle => 'Үнсіздікті өткізіп жіберу';

  @override
  String get skipSilenceSubtitle =>
      'Ағын қолдаса, үнсіз аудиосегменттерді автоматты түрде өткізіп жіберу.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Сыртқы аудиоәсерлерге рұқсат ету';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Эквалайзер мен әсер қолданбаларына (мыс. Wavelet) Media3 ойнату сеанстарына қосылуға рұқсат ету.';

  @override
  String get disableTunnelingTitle => 'Туннельдеуді өшіру';

  @override
  String get disableTunnelingSubtitle =>
      'Туннельсіз ойнатуды мәжбүрлеу. Туннельдеу кезінде аудио/бейне үзілістері бар құрылғыларда пайдалы.';

  @override
  String get enableTunnelingTitle => 'Туннельдеуді қосу';

  @override
  String get enableTunnelingSubtitle =>
      'Кеңейтілген. Аудио мен бейнені байланысқан аппараттық жол арқылы бағыттайды. Кейбір құрылғыларда аудио/бейне үзілістерін тудыратындықтан әдепкіде өшірулі.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision 7-профилін HEVC-ке салыстыру';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'DV емес құрылғыларда Dolby Vision 7-профиль ағындарын HDR10-үйлесімді HEVC ретінде ойнату.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Dolby Vision және HDR10+ бар бейнені HDR10+ ретінде ойнату';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Құрамында HDR10+ пішімі де бар бейнелерден Dolby Vision қабатын алып тастау. Мұндай бейнелердің дыбысы шығып, бірақ экран қара болып тұрса, осы баптауды қосыңыз.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Кірістірілген субтитр стильдерін пайдалану';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Субтитр трегіне кірістірілген түстерді, қаріптерді және орналасуды қолдану. Оның орнына өз субтитр стилі параметрлеріңізді пайдалану үшін өшіріңіз.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Кірістірілген субтитр қаріп өлшемдерін пайдалану';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Субтитр трегіне кірістірілген қаріп өлшемі кеңестерін қолдану. Стиль параметрлеріңіздегі субтитр өлшемін пайдалану үшін өшіріңіз.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Медиа мәліметтерін көрсету';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Таңдалған элементтің мәліметтерін кітапхана беттерінің жоғарғы жағында көрсету.';

  @override
  String get libraryCardTitles => 'Постерлер астындағы атаулар';

  @override
  String get libraryCardTitlesDescription =>
      'Кітапхана торларында әр элементтің атауы мен мәліметтерін суретінің астында көрсету.';

  @override
  String get useDetailedSubHeadings => 'Толық ішкі тақырыптарды пайдалану';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Кітапхана беттерінде толық немесе қысқа ішкі жолды көрсету.';

  @override
  String get savedThemesDeleteDialogTitle => 'Сақталған тақырып жойылсын ба?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return '«$themeName» осы құрылғының кэшінен жойылсын ба?';
  }

  @override
  String get themeStore => 'Тақырыптар дүкені';

  @override
  String get themeStoreSubtitle => 'Қауымдастық тақырыптарын шолу және сақтау';

  @override
  String get themeStoreDescription =>
      'Тақырыпты басқа сақталған тақырыптарыңыздай пайдалану үшін оны сақтаңыз.';

  @override
  String get themeStoreEmpty => 'Қазір қолжетімді тақырыптар жоқ.';

  @override
  String get themeStoreLoadFailed =>
      'Тақырыптар дүкенін жүктеу мүмкін болмады. Қосылымыңызды тексеріп, қайталап көріңіз.';

  @override
  String get themeStoreSave => 'Сақтау';

  @override
  String get themeStoreSaveAndApply => 'Сақтап, қолдану';

  @override
  String get themeStoreSaved => 'Сақталды';

  @override
  String get themeStoreInvalidMessage => 'Бұл тақырыпты жүктеу мүмкін болмады.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Бұл безендіруді жүктеп алу мүмкін болмады. Қосылымды тексеріп, қайта әрекет етіңіз.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '«$themeName» сақталды.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '«$themeName» осы құрылғыдан жойылды.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '«$themeName» жою мүмкін болмады.';
  }

  @override
  String get savedThemesTitle => 'Сақталған тақырыптар';

  @override
  String get savedThemesEmpty =>
      'Бұл сервер үшін сақталған тақырыптар табылмады.';

  @override
  String get savedThemesListDescription =>
      'Серверіңізден алынған және Безендірулер дүкенінен сақталған безендірулер. Мұнда тек Безендірулер дүкенінің безендірулерін жоюға болады.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Қазір белсенді';
  }

  @override
  String get savedThemesDeleteTooltip => 'Сақталған тақырыпты жою';

  @override
  String get savedThemesManageSubtitle =>
      'Осы құрылғыда жүктелген плагин тақырыптарын басқару';

  @override
  String get themePreview => 'Алдын ала қарау';

  @override
  String get themePreviewKeep => 'Сақтау';

  @override
  String get themePreviewRevert => 'Қайтару';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName безендіруінің өз орналасуы бар';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Осы құрылғыда да оның орналасуын қолдану керек пе? Мыналар өзгереді: $settings.';
  }

  @override
  String get themeLayoutUse => 'Осы макетті қолдану';

  @override
  String get themeLayoutKeepMine => 'Өзімдікін қалдыру';

  @override
  String get themeLayoutRestore => 'Алдыңғы орналасуымды қалпына келтіру';

  @override
  String get themeLayoutScreens => 'Мәліметтер бетінің макеті';

  @override
  String get themeLayoutMediaBar => 'Медиа жолағының макеті';

  @override
  String get themeScreenLayouts => 'Безендіру макетін қолдану';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName безендіруі медиа жолақты жоғарыдағы режимнің орнына өзінше орналастырады';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName безендіруі бұл бетті жоғарыдағы стильдің орнына өзінше орналастырады';
  }

  @override
  String get themeEditor => 'Тақырып өңдегіші';

  @override
  String get themeEditorSubtitle => 'Браузерде Moonfin тақырып өңдегішін ашу';

  @override
  String get homeScreen => 'Негізгі экран';

  @override
  String get bottomBar => 'Төменгі жолақ';

  @override
  String get homeRowsStyleClassic => 'Классикалық';

  @override
  String get homeRowsStyleModern => 'Заманауи';

  @override
  String get homeRowsStyleCarousel => 'Карусель';

  @override
  String get homeRowsSection => 'Негізгі бет жолдары';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      '«Классикалық» әр жолдың кескін түрі мен ақпарат қабатын сақтайды. «Заманауи» тік бағыттан фондық кескінге өтетін жолдарды пайдаланады.';

  @override
  String get modernCardsOnMyMediaRow =>
      '«Менің медиам» қатарындағы заманауи карточкалар';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Фокус түскенде үлкейетін бапталатын постерлерді көрсету. Әрдайым көлденең нобайды көрсету үшін өшіріңіз.';

  @override
  String get homeRowsAllRows => 'Барлық жолдар';

  @override
  String get homeRowsAllRowsTypeDescription =>
      '«Барлық жолдармен бірдей» деп таңдалған жолдар осыны қолданады';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      '«Барлық жолдармен бірдей» деп таңдалған жолдарға арналған карточка суреті';

  @override
  String get homeRowTypeCarouselDescription =>
      'Жолдың астындағы мәліметтер панелі';

  @override
  String get homeRowTypeModernDescription =>
      'Карточка астындағы қысқа ақпарат жолы';

  @override
  String get homeRowTypeClassicDescription =>
      'Сурет түрін таңдаңыз, мәліметтер басты беттің жоғарғы жағында';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Карточкалар пішіні сақталады, мәліметтер көрсетілмейді';

  @override
  String get homeRowFollowAllRows => 'Барлық жолдармен бірдей';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Қазір: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Барлық жолдармен бірдей ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Мәліметтер қосулы';

  @override
  String get homeRowDetailsOff => 'Мәліметтер өшірулі';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Таңдалған элементтің мәліметтерін жол астындағы панельде көрсету';

  @override
  String get homeRowDetailsModernDescription =>
      'Таңдалған элементтің рейтингтері мен сипаттамасын карточкасының астында көрсету';

  @override
  String get homeRowDetailsClassicDescription =>
      'Таңдалған элементтің мәліметтерін басты беттің жоғарғы жағында көрсету';

  @override
  String get homeRowImageTypeDescription =>
      'Осы жолға арналған карточка суреті';

  @override
  String get homeRowOptions => 'Параметрлер';

  @override
  String get homeRowShowOnHome => 'Басты бетте көрсету';

  @override
  String get homeRowMusicNote =>
      'Музыка жолдары шаршы мұқабаларды сақтайды және мәліметтерді көрсетпейді, сондықтан мұнда «Карусель», «Сурет түрі» және «Мәліметтер» баптаулары қолжетімсіз.';

  @override
  String get homeRowMyMediaNote =>
      '«Менің медиам» жолы кітапхана тақташаларын сақтайды және мәліметтерді көрсетпейді, сондықтан мұнда «Карусель», «Сурет түрі» және «Мәліметтер» баптаулары қолжетімсіз.';

  @override
  String get homeRowMergedNextUpNote =>
      '«Қарауды жалғастыру» жолымен біріктірілген, бұл жолдың көрінісі сонда бапталады.';

  @override
  String get sortOrder => 'Сұрыптау реті';

  @override
  String get ascending => 'Өсу ретімен';

  @override
  String get descending => 'Кему ретімен';

  @override
  String get displayFavoritesRows => 'Таңдаулылар жолдарын көрсету';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Негізгі бет бөлімдерінде таңдаулы фильмдер, сериалдар және басқа таңдаулы жолдарды көрсету.';

  @override
  String get favoritesRowSorting => 'Таңдаулылар жолын сұрыптау';

  @override
  String get favoritesRowSortingDescription =>
      'Таңдаулылар жолдарын қосылған күні, шығу күні, әліпби бойынша және басқаша сұрыптаңыз.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Таңдаулылар жолдарын өсу немесе кему ретімен сұрыптау.';

  @override
  String get displayCollectionsRows => 'Жинақтар жолдарын көрсету';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Негізгі бет бөлімдерінде жинақтар жолдарын көрсету.';

  @override
  String get collectionsRowSorting => 'Жинақтар жолын сұрыптау';

  @override
  String get collectionsRowSortingDescription =>
      'Жинақтар жолдарын қосылған күні, шығу күні, әліпби бойынша және басқаша сұрыптаңыз.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Жинақтар жолдарын өсу немесе кему ретімен сұрыптау.';

  @override
  String get collectionsRowShowEpisodes => 'Жеке бөлімдерді көрсету';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Әр бөлімді бөлек көрсету үшін сериалдарды жайып ашу.';

  @override
  String get displayGenresRows => 'Жанрлар жолдарын көрсету';

  @override
  String get displayGenresRowsSubtitle =>
      'Негізгі бет бөлімдерінде жанрлар жолдарын көрсету.';

  @override
  String get genresRowSorting => 'Жанрлар жолын сұрыптау';

  @override
  String get genresRowSortingDescription =>
      'Жанрлар жолдарын қосылған күні, шығу күні, әліпби бойынша және басқаша сұрыптаңыз.';

  @override
  String get genresRowSortOrderDescription =>
      'Жанрлар жолдарын өсу немесе кему ретімен сұрыптау.';

  @override
  String get genresRowItems => 'Жанрлар жолының элементтері';

  @override
  String get genresRowItemsDescription =>
      'Жанрлар жолдарында фильмдерді, сериалдарды немесе екеуін де көрсету.';

  @override
  String get displayStudiosRows => 'Студиялар қатарын көрсету';

  @override
  String get displayStudiosRowsSubtitle =>
      'Басты бет бөлімдерінде «Студия» қатарын көрсету.';

  @override
  String get sinceYouWatched => 'Қарағаныңыз бойынша';

  @override
  String get sinceYouWatchedRowTitle => 'Қарағаныңыз бойынша';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return '«$title» туындысын қарағаныңыз бойынша';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return '«Қарағаныңыз бойынша» $number-жолы';
  }

  @override
  String get displaySinceYouWatchedRows =>
      '«Қарағаныңыз бойынша» жолдарын көрсету';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      '«Басты бет бөлімдері» ішінде «Қарағаныңыз бойынша» жолдарын көрсету және баптау.';

  @override
  String get sinceYouWatchedSource => 'Ұсыныстар дереккөзі';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Ұсыныс дереккөзін таңдаңыз («Moonfin ұсынады» арнайы жергілікті алгоритмі, медиасерверіңізден «Сервер ұсынады» немесе TMDb ұқсастық көрсеткіштері. Ескерту: онлайн ұсыныстар үшін Seerr интеграциясы қажет).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin ұсынады';

  @override
  String get sinceYouWatchedSourceServer => 'Сервер ұсыныстары';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb ұқсастығы';

  @override
  String get sinceYouWatchedSourceType => 'Дереккөз түрі';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Ұсынылатын элементтер түрін таңдаңыз';

  @override
  String get sinceYouWatchedSourceItem => 'Дереккөз элементі';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Ұсыныстар негізделетін бастапқы элементті таңдаңыз';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Жақында қаралған';

  @override
  String get sinceYouWatchedNumRows => 'Қосылатын жолдар саны';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Көрсетілетін «Қарағаныңыз бойынша» жолдарының санын таңдаңыз (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Бұрын қаралғандарды қосу';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Ұсыныстарға қаралған элементтерді қосу';

  @override
  String get studiosRowSorting => 'Студия жолын сұрыптау';

  @override
  String get studiosRowSortingDescription =>
      'Атауы, жақында қосылғандары және т.б. бойынша студия жолы.';

  @override
  String get studiosRowSortOrderDescription =>
      'Өсу немесе кему ретімен сұрыптауды таңдаңыз.';

  @override
  String get selectStudiosToInclude => 'Қосылатын студияларды таңдау';

  @override
  String get selectStudiosToIncludeDescription =>
      'Басты бет жолына қосылатын студияларды таңдаңыз.';

  @override
  String get selectAllStudios => 'Барлығын таңдаңыз';

  @override
  String get deselectAllStudios => 'Барлық таңдауды алып тастау';

  @override
  String get tvStudiosFilter => 'Телестудиялар';

  @override
  String get movieStudiosFilter => 'Киностудиялар';

  @override
  String get selectedStudiosFilter => 'Таңдалған студиялар';

  @override
  String get unselectedStudiosFilter => 'Таңдалмаған студиялар';

  @override
  String get filtersHeader => 'Сүзгілер';

  @override
  String get showHeader => 'Көрсету';

  @override
  String get displayPlaylistsRows => 'Ойнату тізімі жолдарын көрсету';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Негізгі бет бөлімдерінде ойнату тізімі жолдарын көрсету.';

  @override
  String get playlistsRowSorting => 'Ойнату тізімі жолын сұрыптау';

  @override
  String get playlistsRowSortingDescription =>
      'Ойнату тізімі жолдарын қосылған күні, шығу күні, әліпби бойынша және басқаша сұрыптаңыз.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Ойнату тізімі жолдарын өсу немесе кему ретімен сұрыптау.';

  @override
  String get playlistsRowShowEpisodes => 'Жеке бөлімдерді көрсету';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Әр бөлімді бөлек көрсету үшін сериалдарды жайып ашу.';

  @override
  String get displayAudioRows => 'Аудио жолдарын көрсету';

  @override
  String get displayAudioRowsSubtitle =>
      'Негізгі бет бөлімдерінде аудио жолдарын көрсету.';

  @override
  String get audioRowsSorting => 'Аудио жолдарын сұрыптау';

  @override
  String get audioRowsSortingDescription =>
      'Аудио жолдарын қосылған күні, шығу күні, әліпби бойынша және басқаша сұрыптаңыз.';

  @override
  String get audioRowsSortOrderDescription =>
      'Аудио жолдарын өсу немесе кему ретімен сұрыптау.';

  @override
  String get sorting => 'Сұрыптау';

  @override
  String get imdbRowsSorting => 'IMDb жолдарын сұрыптау';

  @override
  String get imdbRowsSortingDescription =>
      'IMDb жолдарын атауы, шыққан күні, рейтингі және басқа өлшемдер бойынша сұрыптау.';

  @override
  String get imdbRowsSortOrderDescription =>
      'IMDb жолдарын өсу немесе кему ретімен сұрыптау.';

  @override
  String get tmdbRowsSorting => 'TMDB жолдарын сұрыптау';

  @override
  String get tmdbRowsSortingDescription =>
      'TMDB жолдарын атауы, шыққан күні, рейтингі және басқа да өлшемдер бойынша сұрыптау.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'TMDB жолдарын өсу немесе кему ретімен сұрыптау.';

  @override
  String get seerrRowsSorting => 'Seerr жолдарын сұрыптау';

  @override
  String get seerrRowsSortingDescription =>
      'Seerr жолдарын атауы, шыққан күні, рейтингі және басқа өлшемдер бойынша сұрыптау.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Seerr жолдарын өсу немесе кему ретімен сұрыптау.';

  @override
  String get externalRowSortDefault => 'Әдепкі (тізім реті)';

  @override
  String get externalRowSortName => 'Аты';

  @override
  String get externalRowSortReleaseDate => 'Шығарылған күні';

  @override
  String get externalRowSortRating => 'Рейтинг';

  @override
  String get externalRowSortPopularity => 'Танымалдық';

  @override
  String get externalRowSortShuffle => 'Араластыру';

  @override
  String get audioPlaylists => 'Аудио ойнату тізімдері';

  @override
  String get appearance => 'Сыртқы түрі';

  @override
  String get layout => 'Қалып';

  @override
  String get theme => 'Тақырып';

  @override
  String get keyboard => 'Пернетақта';

  @override
  String get navButtons => 'Түймелер';

  @override
  String get rendering => 'Рендеринг';

  @override
  String get mpvConfiguration => 'MPV конфигурациясы';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Сыртқы ойнатқыш қолданбасы';

  @override
  String get externalPlayerAppDescription =>
      'Ұзақ басу арқылы ойнату опциясын қосу үшін сыртқы ойнатқышты орнатыңыз';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Ойнату басталғанда қолданба таңдағышын көрсету.';

  @override
  String get loadingInstalledPlayers => 'Орнатылған ойнатқыштар жүктелуде...';

  @override
  String get connection => 'Қосылым';

  @override
  String get locallyDecodedCodecs => 'Жергілікті декодталатын кодектер';

  @override
  String get transcodeTargetCodecs => 'Транскодтаудың мақсатты кодектері';

  @override
  String get passthrough => 'Транзит';

  @override
  String get supportedOnThisDevice => 'Бұл құрылғыда қолдау көрсетіледі';

  @override
  String get notSupportedOnThisDevice => 'Бұл құрылғыда қолдау көрсетілмейді';

  @override
  String get mediaPlayerBehavior => 'Медиаойнатқыш әрекеті';

  @override
  String get playbackEnhancements => 'Ойнату жақсартулары';

  @override
  String get alwaysOn => 'Әрқашан қосулы.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      '«Титрді өткізу» орнына «Келесі» көрінісін қолдану';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      '«Титрді өткізу» түймесінің орнына «Келесі» қабатын көрсету.';

  @override
  String get playerRouting => 'Ойнатқыш бағыттауы';

  @override
  String get preferSoftwareDecoders => 'Бағдарламалық декодерлерді таңдау';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Аппараттық декодерлерден бұрын FFmpeg (аудио) және libgav1 (AV1) пайдалану. HDMI аудио транзиті бұзылса, өшіріңіз.';

  @override
  String get hevcSoftwareDirectPlay =>
      'HEVC тікелей ойнату (бағдарламалық декодтау)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Серверден транскодтауды сұраудың орнына, 1080p дейінгі HEVC бейнесін түпнұсқа файлдан ойнату. Бұл Apple TV құрылғысы оны бағдарламалық түрде декодтайтындықтан, ауыр 10 биттік немесе жоғары битрейтті файлдар кідіріп қалуы мүмкін.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      '4K AV1 тікелей ойнату (бағдарламалық декодтау)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Серверден транскодтауды сұраудың орнына, 1080p ажыратымдылығынан жоғары AV1 бейнесін (HDR10 қосқанда) түпнұсқа файлдан ойнату. Бұл құрылғы AV1 форматын бағдарламалық түрде декодтайтындықтан, ауыр 4K немесе жоғары битрейтті файлдар кідіріп қалуы мүмкін.';

  @override
  String get cadenceSlowdown => '60 Гц теледидарда 24 fps бірқалыпты ойнату';

  @override
  String get cadenceSlowdownSubtitle =>
      '«Кадр жиілігін сәйкестендіру» өшірулі болғанда, кадрлар жоғалмай теледидарға дәл келуі үшін 24 fps бейнені 0,1% баяулатып ойнату. Аудио ресиверге тікелей өткізілгенде қолданылмайды.';

  @override
  String get upscaleLowResolutionVideo => '1080p төмен бейнені масштабтау';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'SD және 720p бейненің анықтығын экраныңызға сай арттырады. iOS, tvOS немесе macOS 26 қажет және қуатты көбірек тұтынады. HDR мен Dolby Vision әдеттегідей ойнатылады.';

  @override
  String get upscaleFullHdVideo => '1080p бейнені масштабтау';

  @override
  String get upscaleFullHdVideoSubtitle =>
      '4K теледидар сияқты 1080p ажыратымдылығынан жоғары экрандарда 1080p бейненің анықтығын арттырады. iOS, tvOS немесе macOS 26 қажет және қуатты көбірек тұтынады. Apple TV құрылғысында Dolby Digital Plus ішіндегі Dolby Atmos қарапайым көлемді дыбыс ретінде ойнатылады.';

  @override
  String get upscaleAnimationLineArt =>
      'Анимені сызықтық графикамен масштабтау';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Анимациялық сериалдар мен «Аниме» жанрындағы 1080p дейінгі барлық туындыларда суретті анимацияға арналған масштабтағышты қолданады. iOS, tvOS немесе macOS 26 қажет және қуатты көбірек тұтынады.';

  @override
  String get hdrToneMapping => 'HDR реңк карталау';

  @override
  String get hdrToneMappingDescription =>
      'Бұл мәнді экраныңыздың ең жоғары жарықтығына сәйкес орнатыңыз — сонда одан жарығырақ өңделген HDR10 туындыларының реңктері экранның өзінде емес, Moonfin қолданбасында бейнеленеді. tvOS немесе macOS 26 қажет. Dolby Vision және HDR10+ әдеттегідей ойнатылады. Apple TV құрылғысында Dolby Digital Plus ішіндегі Dolby Atmos қарапайым көлемді дыбыс ретінде ойнатылады.';

  @override
  String get binauralHeadphones => 'Құлаққапқа арналған бинауралды аудио';

  @override
  String get binauralHeadphonesSubtitle =>
      '5.1 және 7.1 аудионы 3D стерео ретінде ойнатады, сондықтан көлемді дыбыс айналаңыздан естіледі. Тек құлаққап жалғанған кезде қолданылады.';

  @override
  String get atmosSpeakerLayout => 'Atmos динамиктерінің орналасуы';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Apple TV өзі декодтайтын бейнелерде (мысалы, AV1) Dolby Atmos дыбысын сақтайды. Ресиверіңіздің немесе саундбарыңыздың динамиктер орналасуын таңдаңыз, ал онда Atmos болмаса, өшірулі қалдырыңыз.';

  @override
  String get loudnessTarget => 'Мақсатты дыбыс деңгейі';

  @override
  String get loudnessTargetDescription =>
      'Дыбысы бәсең фильмдер мен сериалдарды біркелкі дыбыс деңгейіне дейін көтереді. Ештеңенің дыбысын бәсеңдетпейді. Бұл функция қосулы кезде Atmos қарапайым көлемді дыбыс ретінде ойнатылады, ал тікелей өткізу өшіріледі.';

  @override
  String get loudnessTargetStandard => 'Стандартты (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Қатты (-16 LUFS)';

  @override
  String get bufferAhead => 'Алдын ала буферлеу';

  @override
  String get bufferAheadDescription =>
      'Ойнату кезінде бейненің қаншалықты алдын ала жүктелетінін анықтайды. Көбірек мәні әлсіз байланыста көмектеседі, бірақ жадты көбірек алады. Тікелей эфир мен транскодталған бейнелерге әсер етпейді.';

  @override
  String get bufferAheadWholeVideo => 'Бүкіл бейне';

  @override
  String get cadenceTipTitle => 'Кадр жиілігін сәйкестендіруді қосу';

  @override
  String get cadenceTipMessage =>
      'Бұл бейне теледидарыңыздың қазіргі жаңарту жиілігінде бірқалыпты ойнатылмайды. Apple TV құрылғыңызда «Баптаулар > Бейне және аудио > Контентті сәйкестендіру» бөлімін ашып, «Кадр жиілігін сәйкестендіру» опциясын қосыңыз.';

  @override
  String get cadenceTipSlowdownHint =>
      'Немесе Moonfin қолданбасында «Ойнату > Сапа және декодтау» бөлімінен «60 Гц теледидарда 24 fps бірқалыпты ойнату» опциясын қосыңыз.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV-де бейнені таңдалған сыртқы қолданбада ойнату.';

  @override
  String get externalPlayerLiveTvOnly => 'Тек тікелей эфир';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Сыртқы ойнатқышты тек тікелей эфир үшін пайдалану, ал қалғанының барлығын кіріктірілген ойнатқышта қалдыру.';

  @override
  String get automaticQueuing => 'Автоматты кезекке қою';

  @override
  String get preferSdhSubtitles => 'SDH субтитрлерін таңдау';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Автоматты таңдау кезінде SDH/CC субтитр тректеріне басымдық беру.';

  @override
  String get preferTextSubtitles => 'Мәтіндік субтитрлерге басымдық беру';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Кескіндік пішімдерге (PGS, VobSub) қарағанда мәтіндік субтитрлерге (SRT, VTT) басымдық беру.';

  @override
  String get preferExternalSubtitles => 'Сыртқы субтитрлерге басымдық беру';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Кіріктірілген жолдарға қарағанда сыртқы субтитр файлдарына басымдық беру.';

  @override
  String get rewindSubtitles => 'Артқа қысқа жылжытқандағы субтитрлер';

  @override
  String get rewindSubtitlesDescription =>
      'Субтитрлер өшірулі болса, 30 секундқа немесе одан аз артқа жылжытқанда, ойнату бұрынғы тұсқа жеткенше олар көрсетіліп тұрады.';

  @override
  String get quickSubtitleToggle => 'Субтитрлерді жылдам қосу/өшіру';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Субтитрлерді қосу немесе өшіру үшін басқару элементтері жасырын кезде «Жоғары» пернесін не қашықтан басқару пультіндегі CC түймесін қысқа басыңыз. Жолды таңдау үшін CC түймесін ұзақ басып тұрыңыз.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Субтитрлерді қосу немесе өшіру үшін субтитр түймесін түртіңіз. Жолды таңдау үшін оны ұзақ басып тұрыңыз.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Субтитрлерді қосу немесе өшіру үшін C пернесін басыңыз немесе субтитр түймесін шертіңіз. Жолды таңдау үшін түймені ұзақ басып тұрыңыз.';

  @override
  String get quickSubtitleToggleToast =>
      'Субтитрлерді қосу/өшіру хабарландыруы';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Субтитрлерді жылдам қосқанда немесе өшіргенде қысқа хабарландыру көрсету.';

  @override
  String get playerSubtitlesOff => 'Субтитрлер: өшірулі';

  @override
  String playerSubtitlesOn(String track) {
    return 'Субтитрлер: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Қолжетімді субтитрлер жоқ';

  @override
  String get webDiagnostics => 'Веб-диагностика';

  @override
  String get webDiagnosticsTitle => 'Moonfin веб-диагностикасы';

  @override
  String get webDiagnosticsIntro =>
      'Браузердің қосылым мәселелерін (CORS, аралас мазмұн және табу параметрлері) диагностикалау үшін осы бетті пайдаланыңыз.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Аралас мазмұн қатесі анықталды';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/Preflight қатесі анықталды';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin HTTPS бетінің HTTP сервер URL-іне қоңырау шалу әрекетін анықтады. Браузерлер бұл сұранысты серверіңізге жетпей тұрып бұғаттайды.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin браузер деңгейіндегі сұраныс қатесін анықтады, ол әдетте медиасервердегі CORS немесе preflight тақырыптарының болмауынан туындайды.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Мақсатты URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Мәлімет: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Ағымдағы орындалу контексті';

  @override
  String get webDiagnosticsOrigin => 'Бастапқы көзі';

  @override
  String get webDiagnosticsScheme => 'Схема';

  @override
  String get webDiagnosticsPluginMode => 'Плагин режимі';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC сканерлеуі';

  @override
  String get webDiagnosticsForcedServerUrl => 'Мәжбүрлі сервер URL-і';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Әдепкі сервер URL-і';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Табу прокси URL-і';

  @override
  String get notConfigured => 'конфигурацияланбаған';

  @override
  String get webDiagnosticsMixedContent => 'Аралас мазмұн';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Бұл бет HTTPS арқылы жүктелген, бірақ бір немесе бірнеше конфигурацияланған URL — HTTP. Браузерлер HTTPS беттеріне HTTP API-ге қоңырау шалуды бұғаттайды.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Түзету: медиасерверіңізді немесе прокси нүктеңізді HTTPS арқылы ұсыныңыз, немесе Moonfin-ді HTTP арқылы тек сенімді жергілікті желілерде жүктеңіз.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Ағымдағы орындалу параметрлерінен айқын аралас мазмұн конфигурациясы анықталмады.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS тексеру тізімі';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Браузердің бастапқы көзіне Access-Control-Allow-Origin ішінде рұқсат етіңіз.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Access-Control-Allow-Headers ішіне Authorization, X-Emby-Authorization және X-Emby-Token қосыңыз.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Ағын мен айналдыру әрекеті үшін Content-Range және Accept-Ranges ашыңыз.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS preflight сұраныстарына 204 қайтарыңыз.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Тақырып үзіндісінің мысалы (nginx стилінде)';

  @override
  String get note => 'Ескертпе';

  @override
  String get webDiagnosticsNonWebNote =>
      'Бұл диагностика бағыты веб-құрастырылымдарға арналған. Мұны басқа платформада көріп тұрсаңыз, бұл тексерулер қолданылмауы мүмкін.';

  @override
  String get backToServerSelect => 'Сервер таңдауға оралу';

  @override
  String get signOutAllUsers => 'Барлық пайдаланушыны шығару';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Микрофон рұқсаты біржола қабылданбады. Оны жүйе параметрлерінде қосыңыз.';

  @override
  String get voiceSearchPermissionRequired =>
      'Дауыстық іздеу үшін микрофон рұқсаты қажет.';

  @override
  String get voiceSearchNoMatch => 'Түсінбедім. Қайталап көріңіз.';

  @override
  String get voiceSearchNoSpeechDetected => 'Сөйлеу анықталмады.';

  @override
  String get voiceSearchMicrophoneError => 'Микрофон қатесі.';

  @override
  String get voiceSearchNeedsInternet => 'Дауыстық іздеу үшін интернет қажет.';

  @override
  String get voiceSearchServiceBusy =>
      'Дауыстық қызмет бос емес. Қайталап көріңіз.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Микрофон рұқсаты біржола қабылданбады.';

  @override
  String get microphonePermissionDenied => 'Микрофон рұқсаты қабылданбады.';

  @override
  String get speechRecognitionUnavailable =>
      'Сөйлеуді тану бұл құрылғыда қолжетімсіз.';

  @override
  String get openIosRoutePicker => 'iOS бағыт таңдағышын ашу';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay бағыт таңдағышы бұл құрылғыда қолжетімсіз.';

  @override
  String get videos => 'Бейнелер';

  @override
  String get programs => 'Бағдарламалар';

  @override
  String get songs => 'Әндер';

  @override
  String get photoAlbums => 'Фотоальбомдар';

  @override
  String get photos => 'Фотосуреттер';

  @override
  String get people => 'Адамдар';

  @override
  String get recentlyReleasedEpisodes => 'Жақында шыққан эпизодтар';

  @override
  String get watchAgain => 'Қайта көру';

  @override
  String get guestAppearances => 'Қонақ ретінде қатысу';

  @override
  String get appearancesSeerr => 'Қатысуы (Seerr)';

  @override
  String get crewContributionsSeerr => 'Түсіру тобының үлесі (Seerr)';

  @override
  String get personWebsite => 'Ресми веб-сайт';

  @override
  String get watchWithGroup => 'Топпен бірге көру';

  @override
  String get watchPartyGroupSubtitles => 'Барлығына арналған субтитрлер';

  @override
  String get watchPartyOwnSubtitles => 'Әркімнің өз таңдауы';

  @override
  String get watchPartyLobby => 'Күту залында';

  @override
  String get watchPartyUpNextLabel => 'Келесі кезекте';

  @override
  String get watchPartyRoomSettings => 'Бөлме баптаулары';

  @override
  String get watchPartyCodeOrLink => 'Бөлме коды немесе шақыру сілтемесі';

  @override
  String get watchPartyCopyInvite => 'Шақыру сілтемесін көшіру';

  @override
  String get watchPartyInviteCopied => 'Шақыру сілтемесі көшірілді';

  @override
  String get watchPartyLetEveryoneVote =>
      'Фильмдерге барлығының дауыс беруіне рұқсат ету';

  @override
  String get watchPartyVoteHelp =>
      'Барлығы дауыс беруі үшін фильмдер қосып, кейін қалағаныңызды ойнатыңыз. Сериал бөлімдерін бұрынғыдай өзіңіз таңдайсыз.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Қарағыңыз келетін туындыға дауыс беріңіз. Ұйымдастырушы біреуін ойнатады.';

  @override
  String get watchPartySearchMovies => 'Фильмдерді іздеу';

  @override
  String get watchPartyNoSuggestions => 'Дауыс беретін фильмдер әзірге жоқ.';

  @override
  String get watchPartySuggested => '«Бірге қарау» дауыс беруіне қосылды';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дауыс',
      one: '$count дауыс',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Бірге қарау';

  @override
  String get watchPartyUnavailable =>
      'Бұл серверде «Бірге қарау» мүмкіндігі жоқ.';

  @override
  String get watchPartyRoomCode => 'Бөлме коды';

  @override
  String get watchPartyStart => 'Бірге қарауды бастау';

  @override
  String get watchPartyPickTitle =>
      'Барлығы бірге қарайтын туындыны белгілеу үшін оны ашып, «Топпен қарау» тармағын таңдаңыз.';

  @override
  String get watchPartyWaitingForHost => 'Ұйымдастырушының таңдауын күтуде.';

  @override
  String get watchPartyShareCode =>
      'Басқалар «Бірге қарау» экранынан осы код арқылы қосылады.';

  @override
  String get watchPartyReconnecting => 'Қайта қосылуда...';

  @override
  String get watchPartyOffline => 'желіде жоқ';

  @override
  String get watchPartyStartForEveryone => 'Барлығы үшін бастау';

  @override
  String watchPartyResumeAt(String time) {
    return '$time тұсынан жалғастыру';
  }

  @override
  String get watchPartyStartFromBeginning => 'Басынан бастау';

  @override
  String watchPartyResumeWhere(String name) {
    return '$name тоқтаған жер — осындағылардың ең ерте жеткен сәті.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Осындағы қатысушылардың жеткен ең алғашқы тұсы.';

  @override
  String get watchPartyResumeYours =>
      'Тоқтаған жеріңізден. Барлығы осы жерден бастайды.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count адам әлі бастаған жоқ.',
      one: '$count адам әлі бастаған жоқ.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Күту залына қайту';

  @override
  String get watchPartyGuestsCanPause => 'Қонақтар ойната және кідірте алады';

  @override
  String get watchPartyEnd => 'Барлығы үшін аяқтау';

  @override
  String get watchPartyEnded => '«Бірге қарау» сеансы аяқталды.';

  @override
  String get watchPartyStaged => '«Бірге қарау» үшін таңдалды';

  @override
  String watchPartyUpNext(String title) {
    return 'Келесі кезекте: $title';
  }

  @override
  String get watchParties => 'SyncPlay қосулы';

  @override
  String get watchPartyStartWith => 'Бірге қарау түрі';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Чат, реакциялар және дауыс беру. Moonbase негізінде жұмыс істейді.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin ұсынған шешім. Басқа Jellyfin қолданбаларындағы достар қосыла алады.';

  @override
  String get watchPartyServiceNote =>
      'Бөлменің екі түріне де қосыла аласыз. Бұл тек өзіңіз бастайтын түрді таңдайды.';

  @override
  String get watchPartyDuringParty => 'Бірлескен қарау кезінде';

  @override
  String get watchPartyChatOverlay => 'Бейне үстінде чатты көрсету';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Жаңа хабарламалар бірнеше секунд көрсетіледі';

  @override
  String get watchPartyAlerts => 'Бірлесіп қарау хабарландырулары';

  @override
  String get watchPartyAlertsSubtitle =>
      'Осы серверде біреу бірлескен қарау бастағанда хабарлау';

  @override
  String get watchPartyJoinWithCode => 'Код арқылы қосылу';

  @override
  String get watchPartyOnThisServer => 'Осы серверде';

  @override
  String watchPartyCountOnServer(int count) {
    return 'Бұл серверде: $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'Қосылу үшін осы туындыға қолжетімділігіңіз болуы керек. Соңғы адам шыққанда бөлме жабылады.';

  @override
  String get watchPartyRoomsEmpty =>
      'Қосылуға болатын бірлескен қарау бөлмелері осында көрсетіледі. Біреуден код алдыңыз ба? «Код арқылы қосылу» тармағын таңдаңыз.';

  @override
  String get watchPartyPasteHint =>
      'Мұнда шақыру сілтемесін қоюға да болады. Телефонда сілтеме Moonfin қолданбасын бірден бірлескен қарау бөлмесіне ашады.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count адам қарап отыр',
      one: '$count адам қарап отыр',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '$name ұйымдастырған қарау';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Барлығы басқарады';

  @override
  String get watchPartyVotingNow => 'Қаралатын туындыға дауыс беру';

  @override
  String get watchPartyNeedsMoonbase =>
      '«Бірге қарау» үшін бұл серверде Moonbase қажет';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Сервер әкімшісінен Moonbase плагинін орнатуды сұраңыз. Jellyfin серверінде SyncPlay онсыз да жұмыс істей береді.';

  @override
  String get watchPartyWrongPin =>
      'Бұл PIN код сәйкес келмеді. Қайта әрекет етіңіз.';

  @override
  String get watchPartyTooManyTries =>
      'Тым көп әрекет жасалды. Бір минут күтіңіз.';

  @override
  String get watchPartyFull => 'Бұл бірге қарау бөлмесі толы.';

  @override
  String get watchPartyNoSuchCode => 'Мұндай коды бар бөлме жоқ.';

  @override
  String get watchPartyNoAccess =>
      'Олар қарап отырған мазмұнға қолжетімділігіңіз жоқ.';

  @override
  String get watchPartyRemoved =>
      'Ұйымдастырушы сізді бірге қараудан шығарып жіберді.';

  @override
  String get watchPartyYours => 'Бірге қарау бөлмеңіз';

  @override
  String get watchPartyInviteHint =>
      'Кез келген чатқа қойыңыз. Ол осы серверде «Moonfin ішінде ашу» түймесі бар бетті ашады.';

  @override
  String get watchPartySendInvite => 'Шақыруды жіберу';

  @override
  String get watchPartyScanInvite =>
      'Шақыру сілтемесін алу үшін телефонмен сканерлеп, сол жерден жіберіңіз. Немесе жай ғана кодпен бөлісіңіз.';

  @override
  String get watchPartyStartsTogether =>
      'Ойнату барлық қатысушының ойнатқышын ең көбі 10 секунд күтеді, содан кейін 3, 2, 1 деп кері санайды.';

  @override
  String get watchPartyStatusInSync => 'Синхрондалған';

  @override
  String get watchPartyStatusCatchingUp => 'Қуып жетуде';

  @override
  String get watchPartyStatusBuffering => 'Буферленуде';

  @override
  String get watchPartyStatusNotWatching => 'Қарап отырған жоқ';

  @override
  String get watchPartyStatusReady => 'Дайын';

  @override
  String get watchPartyStatusJoining => 'Қосылуда';

  @override
  String get watchPartyHost => 'Ұйымдастырушы';

  @override
  String watchPartyWaitingFor(String name) {
    return '$name ойнатқышын күтуде';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ойнатқыш күтілуде',
      one: '$count ойнатқыш күтілуде',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Бәрібір $seconds с кейін басталады';
  }

  @override
  String get watchPartyStartingTogether => 'Бірге басталуда';

  @override
  String watchPartyToastPaused(String name) {
    return '$name кідіртті';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name жалғастырды';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name $time сәтіне өтті';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name қосылды';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name шықты';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name «$title» мазмұнына ауысты';
  }

  @override
  String get watchPartyToastYouAreHost => 'Енді сіз ұйымдастырушысыз';

  @override
  String watchPartyToastNewHost(String name) {
    return 'Енді ұйымдастырушы — $name';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Енді барлығы ойнатуды басқара алады';

  @override
  String get watchPartyToastHostControls =>
      'Енді ойнатуды тек ұйымдастырушы басқарады';

  @override
  String get watchPartyOnlyHostControls =>
      'Ойнатуды тек ұйымдастырушы басқара алады.';

  @override
  String get watchPartyToastReconnecting =>
      'Бірлесіп қарау бөлмесіне қайта қосылуда...';

  @override
  String get watchPartyToastReconnected => 'Бөлмеге қайта қосылдыңыз';

  @override
  String watchPartyToastEnded(String name) {
    return '$name бірлескен қарауды аяқтады';
  }

  @override
  String get watchPartyChat => 'Чат';

  @override
  String get watchPartySendToParty => 'Қатысушыларға жіберу';

  @override
  String get watchPartyBackToClose => 'Жабу үшін «Артқа» түймесін басыңыз';

  @override
  String get watchPartyType => 'Түр';

  @override
  String get watchPartyReplyHaha => 'Ха-ха';

  @override
  String get watchPartyReplyNoWay => 'Мүмкін емес';

  @override
  String get watchPartyReplyPausePlease => 'Кідірте тұрыңызшы';

  @override
  String get watchPartyReplyBrb => 'Қазір келемін';

  @override
  String get watchPartyReplyAgain => 'Тағы!';

  @override
  String get watchPartyReactionLove => 'Махаббат';

  @override
  String get watchPartyReactionHaha => 'Ха-ха';

  @override
  String get watchPartyReactionWow => 'Оһо';

  @override
  String get watchPartyReactionSad => 'Мұңды';

  @override
  String get watchPartyReactionFire => 'От';

  @override
  String get watchPartyReactionPopcorn => 'Попкорн';

  @override
  String get watchPartyMakeHost => 'Ұйымдастырушы ету';

  @override
  String get watchPartyEveryoneControls => 'Барлығы ойнатуды басқара алады';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Кез келгені ойната, кідірте және өткізіп жібере алады';

  @override
  String get watchPartyRoomPin => 'Бөлме PIN коды';

  @override
  String get watchPartyRoomPinHint => 'Қосылмас бұрын PIN кодын сұрау';

  @override
  String get watchPartyPinDigits => '4–8 цифр';

  @override
  String get watchPartyLeave => 'Шығу';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Шығу · ұйымдастырушы: $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name бірге қарауды бастады';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · лоббиде $count адам',
      one: '$title · лоббиде $count адам',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Ол «Басты бет» экранындағы «Бірлесіп қарау» қатарында бірінші тұр';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Бұл шақыру сіз әлі қоспаған $address серверіне арналған. Қосылу үшін оны қосып, жүйеге кіріңіз.';
  }

  @override
  String get disk => 'Диск';

  @override
  String get openInBrowser => 'Браузерде ашу';

  @override
  String get achievementBadges => 'Жетістік төсбелгілері';

  @override
  String get achievementBadgesSubtitle =>
      'Қарағаныңыз үшін берілетін төсбелгілер, дәрежелер және тапсырмалар';

  @override
  String get achievementsBadges => 'Төсбелгілер';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked / $total төсбелгі';
  }

  @override
  String get achievementsUnlockToasts => 'Төсбелгі ашылғанда хабарлау';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Төсбелгі ашқанда хабарландыру көрсету';

  @override
  String get achievementsUnlockedNotification => 'Жетістік ашылды';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count жетістік ашылды',
      one: '$count жетістік ашылды',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count тағы';
  }

  @override
  String get achievementsQuests => 'Тапсырмалар';

  @override
  String achievementsQuestCount(int count) {
    return '$count орындалды';
  }

  @override
  String get achievementsLeaderboard => 'Көшбасшылар тақтасы';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Осы сервердегі басқа пайдаланушылармен салыстырғандағы нәтижеңіз';

  @override
  String get achievementsRecap => 'Қысқаша мазмұн';

  @override
  String get achievementsRecapSubtitle => 'Жақында қарағандарыңыз';

  @override
  String get achievementsLibraryCompletion => 'Кітапхананы қарау барысы';

  @override
  String achievementsLibraryCount(int count) {
    return '$count кітапхана';
  }

  @override
  String achievementsScore(int score) {
    return '$score ұпай';
  }

  @override
  String get achievementsScoreLabel => 'Ұпай';

  @override
  String get achievementsTopRank => 'Ең жоғары дәрежеге жеттіңіз';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$tier дәрежесіне дейін $points ұпай';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days күн қатарынан';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Үздік: $days күн';
  }

  @override
  String get achievementsShowcase => 'Көрме';

  @override
  String get achievementsUnlocked => 'Ашылған';

  @override
  String get achievementsLocked => 'Құлыпталған';

  @override
  String get achievementsNothingHere => 'Мұнда әзірге ештеңе жоқ.';

  @override
  String get achievementsHiddenBadge => 'Жасырын жетістік';

  @override
  String achievementsUnlockedOn(String date) {
    return '$date күні ашылды';
  }

  @override
  String achievementsPoints(int points) {
    return '$points ұпай';
  }

  @override
  String get achievementsDailyQuests => 'Күнделікті';

  @override
  String get achievementsWeeklyQuests => 'Апта сайын';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Күнделікті тапсырмаларды ауыстыру';

  @override
  String get achievementsRerollWeekly => 'Апталық тапсырмаларды ауыстыру';

  @override
  String get achievementsRerollOffer => 'Бұл жиынтықты басқасына ауыстыру';

  @override
  String get achievementsRerollSpentDaily =>
      'Бүгін пайдаланылды, UTC бойынша түн ортасында жаңарады';

  @override
  String get achievementsRerollSpentWeekly =>
      'Осы аптада пайдаланылды, UTC бойынша дүйсенбіде жаңарады';

  @override
  String get achievementsRerollConfirm =>
      'Бұл тапсырмаларды ауыстыру керек пе?';

  @override
  String get achievementsRerollConfirmBody =>
      'Сізге күніне бір рет және аптасына бір рет ауыстыру мүмкіндігі беріледі, бұл әрекет соны жұмсайды.';

  @override
  String get achievementsRerollFailed =>
      'Бұл тапсырмаларды ауыстыру мүмкін болмады.';

  @override
  String get achievementsSuggested => 'Қарауға ұсынылатын элементтер';

  @override
  String get achievementsNoSuggestions =>
      'Бұл төсбелгі үшін ұсынатын ештеңе жоқ.';

  @override
  String get achievementsProgressLabel => 'Прогресс';

  @override
  String get achievementsLoadout => 'Жабдықтар';

  @override
  String get achievementsLoadoutSubtitle =>
      'Жұмсалатын ұпай және сіздегі күшейткіштер';

  @override
  String get achievementsAppearance => 'Сыртқы түрі';

  @override
  String get achievementsAppearanceSubtitle =>
      'Профильдегі аватарыңыз бен атағыңыз';

  @override
  String get achievementsAvatars => 'Аватарлар';

  @override
  String get achievementsTitles => 'Атаулар';

  @override
  String get achievementsEquipped => 'Қолданылуда';

  @override
  String get achievementsOwned => 'Қолда бар';

  @override
  String achievementsEarnedAt(int score) {
    return 'Жалпы $score ұпай жинағанда ашылады';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Бұл серверде қолдануға болатын аватарлар мен атақтар жоқ.';

  @override
  String get achievementsAppearanceFailed =>
      'Профиль көрінісін өзгерту мүмкін болмады.';

  @override
  String get achievementsPowerUps => 'Күшейткіштер';

  @override
  String get achievementsStats => 'Статистика';

  @override
  String get achievementsStatsSubtitle =>
      'Рекордтарыңыз бен сервердің жай-күйі';

  @override
  String get achievementsStatsWatched => 'Қаралған';

  @override
  String get achievementsStatsBests => 'Үздік нәтижелер';

  @override
  String get achievementsStatsHabits => 'Әдеттер';

  @override
  String get achievementsStatsVariety => 'Әртүрлілік';

  @override
  String get achievementsStatsServer => 'Бұл сервер';

  @override
  String get achievementsStatsClock => 'Қай уақытта қарайсыз';

  @override
  String get achievementsStatItems => 'Қаралған элементтер';

  @override
  String get achievementsStatMovies => 'Қаралған фильмдер';

  @override
  String get achievementsStatSeries => 'Аяқталған сериалдар';

  @override
  String get achievementsStatHours => 'Қаралған сағат';

  @override
  String get achievementsStatDays => 'Қаралған күндер';

  @override
  String get achievementsStatRewatches => 'Қайта қараулар';

  @override
  String get achievementsStatBestWatchStreak => 'Ең ұзақ қарау тізбегі';

  @override
  String get achievementsStatBestLoginStreak => 'Ең ұзақ кіру тізбегі';

  @override
  String get achievementsStatMostEpisodes => 'Бір күндегі ең көп бөлім';

  @override
  String get achievementsStatMostMovies => 'Бір күндегі ең көп фильм';

  @override
  String get achievementsStatLongestItem => 'Ең ұзақ туынды';

  @override
  String get achievementsStatBestCombo => 'Үздік комбинация';

  @override
  String get achievementsStatLateNight => 'Түнгі сеанстар';

  @override
  String get achievementsStatEarlyMorning => 'Ерте таңғы сеанстар';

  @override
  String get achievementsStatWeekend => 'Демалыс күндеріндегі сеанстар';

  @override
  String get achievementsStatDaysSignedIn => 'Кірген күндер';

  @override
  String get achievementsStatLibraries => 'Ашылған кітапханалар';

  @override
  String get achievementsStatGenres => 'Қаралған жанрлар';

  @override
  String get achievementsStatDecades => 'Қаралған онжылдықтар';

  @override
  String get achievementsStatCountries => 'Қаралған елдер';

  @override
  String get achievementsStatLanguages => 'Қаралған тілдер';

  @override
  String get achievementsStatUsers => 'Пайдаланушылар';

  @override
  String get achievementsStatBadgesUnlocked => 'Ашылған төсбелгілер';

  @override
  String get achievementsStatScoreEarned => 'Жиналған ұпай';

  @override
  String get achievementsStatCommonBadge => 'Ең көп таралған төсбелгі';

  @override
  String get achievementsActivity => 'Белсенділік';

  @override
  String get achievementsActivitySubtitle =>
      'Серверде соңғы уақытта ашылғандар';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user «$badge» төсбелгісін ашты';
  }

  @override
  String get achievementsShop => 'Дүкен';

  @override
  String get achievementsShopSubtitle =>
      'Ұпайыңызды қосымша күшейткіштерге жұмсаңыз';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Қазір сатылымда ештеңе жоқ.';

  @override
  String get achievementsBuyConfirm => 'Осыны сатып аласыз ба?';

  @override
  String get achievementsBuyConfirmBody =>
      'Ол тікелей ұпай қорыңыздан шегеріледі.';

  @override
  String get achievementsBuyFailed => 'Сатып алу мүмкін болмады.';

  @override
  String get achievementsScoreBank => 'Ұпай қоры';

  @override
  String get achievementsBoost => 'XP күшейткіші';

  @override
  String get achievementsBoostBody =>
      'Ұпайды бір сағатқа екі еселейді. Қайта қолданғанда уақыт жаңадан басталады.';

  @override
  String get achievementsDoubleCredit => 'Екі есе есептеу';

  @override
  String get achievementsDoubleCreditBody =>
      'Келесі аяқтағаныңыз төсбелгілер үшін екі есе есептеледі.';

  @override
  String get achievementsStreakFreeze => 'Үздіксіз тізбекті қатыру';

  @override
  String get achievementsStreakFreezeBody =>
      'Өткізіп алған бір күнді өтейді. Қорда тек біреуін сақтауға болады.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Қолда $count бар',
      one: 'Қолда $count бар',
      zero: 'Қолда жоқ',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Қазір белсенді';

  @override
  String get achievementsUsePowerUp => 'Бұл күшейткішті пайдаланасыз ба?';

  @override
  String get achievementsUsePowerUpBody => 'Растаған бойда бірден жұмсалады.';

  @override
  String get achievementsPowerUpFailed =>
      'Бұл күшейткішті қолдану мүмкін болмады.';

  @override
  String get achievementsHours => 'Сағат';

  @override
  String get achievementsStreak => 'Үздіксіз тізбек';

  @override
  String get achievementsPeriodWeek => 'Апта';

  @override
  String get achievementsPeriodMonth => 'Ай';

  @override
  String get achievementsPeriodYear => 'Жыл';

  @override
  String achievementsDaysWatched(int count) {
    return '$count күн қаралды';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count төсбелгі алынды';
  }

  @override
  String get achievementsTopDirectors => 'Үздік режиссерлер';

  @override
  String get achievementsTopActors => 'Үздік актерлер';

  @override
  String get achievementsLoadFailed =>
      'Жетістіктеріңізді жүктеу мүмкін болмады.';

  @override
  String get friends => 'Достар';

  @override
  String get friendsSubtitle =>
      'Кімнің желіде екенін көріп, осы сервердегі адамдармен сөйлесіңіз';

  @override
  String get friendsShowButton => 'Достар батырмасын көрсету';

  @override
  String get friendsShowButtonSubtitle =>
      'Achievement Badges плагиніндегі достар мен чат';

  @override
  String get friendsMessages => 'Хабарламалар';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count оқылмаған хабарлама',
      one: '$count оқылмаған хабарлама',
      zero: 'Оқылмаған хабарлама жоқ',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Достық сұраныстары';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сұраныс жауабыңызды күтуде',
      one: '$count сұраныс жауабыңызды күтуде',
      zero: 'Күтудегі сұраныс жоқ',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Дос қосу';

  @override
  String get friendsAddSubtitle => 'Осы серверден адамдарды табу';

  @override
  String get friendsPrivacy => 'Құпиялық';

  @override
  String get friendsPrivacySubtitle => 'Достарыңызға көрінетін ақпарат';

  @override
  String get friendsOnline => 'Желіде';

  @override
  String get friendsOffline => 'Желіде жоқ';

  @override
  String get friendsNone =>
      'Әзірге достар жоқ. Оларды осы жерде көру үшін бұл серверден адамдар қосыңыз.';

  @override
  String friendsWatching(String title) {
    return 'Қарап отыр: «$title»';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Соңғы қарағаны: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Соңғы рет желіде $time';
  }

  @override
  String get friendsLoadFailed =>
      'Жүктеу мүмкін болмады. Байланысты тексеріп, қайта әрекет етіңіз.';

  @override
  String get friendsActionFailed =>
      'Әрекет орындалмады. Сәлден кейін қайта әрекет етіңіз.';

  @override
  String get friendsIncoming => 'Сіздің жауабыңызды күтуде';

  @override
  String get friendsOutgoing => 'Сіз жібергендер';

  @override
  String get friendsNoRequests => 'Достық сұраныстары жоқ.';

  @override
  String get friendsAccept => 'Қабылдау';

  @override
  String get friendsDecline => 'Бас тарту';

  @override
  String get friendsCancelRequest => 'Сұраныстан бас тарту';

  @override
  String friendsRequestFrom(String name) {
    return '$name сізбен дос болғысы келеді';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return '$name қолданушысына жіберген сұранысыңызды кері қайтарасыз ба?';
  }

  @override
  String get friendsSearchHint => 'Адамдарды іздеу';

  @override
  String get friendsNoMatches => 'Бұл есім бойынша ешкім табылмады.';

  @override
  String friendsRequestSent(String name) {
    return 'Сұраныс жіберілді: $name';
  }

  @override
  String get friendsSendRequest => 'Достарға қосу';

  @override
  String get friendsSendMessage => 'Хабарлама жіберу';

  @override
  String friendsOpenItem(String title) {
    return '«$title» бетін ашу';
  }

  @override
  String get friendsRemove => 'Достардан алып тастау';

  @override
  String friendsRemoveBody(String name) {
    return '«$name» пайдаланушысын достарыңыздан алып тастау керек пе? Кейін қайта қоса аласыз.';
  }

  @override
  String get friendsBlock => 'Бұғаттау';

  @override
  String get friendsUnblock => 'Бұғаттан шығару';

  @override
  String friendsBlockBody(String name) {
    return '$name пайдаланушысын бұғаттау керек пе? Екеуіңіз де бір-біріңізге жеке хабарлама жаза алмайсыздар. Ортақ топтық чаттар ашық қалады.';
  }

  @override
  String friendsUnblockBody(String name) {
    return '$name пайдаланушысын бұғаттан шығару керек пе?';
  }

  @override
  String get friendsBlocked => 'Бұғатталған пайдаланушылар';

  @override
  String friendsProfileHidden(String name) {
    return '$name профилін құпия ұстайды.';
  }

  @override
  String get friendsAppearOffline => 'Офлайн болып көріну';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Достарыңызға әрдайым желіде емес болып көрінесіз';

  @override
  String get friendsHideNowPlaying => 'Қарап жатқанымды жасыру';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Достарыңыз желіде екеніңізді көреді, бірақ не ойнатылып жатқанын көрмейді';

  @override
  String get friendsHideLastWatched => 'Соңғы қарағанымды жасыру';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Желіде емес кезіңізде достарыңыз соңғы қарағаныңызды көрмейді';

  @override
  String get friendsMessageNotifications => 'Хабарлама ескертулері';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Досыңыз хабарлама жібергенде баннер көрсету';

  @override
  String get friendsMuteDuringPlayback => 'Ойнату кезінде хабарландыруды өшіру';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Бейне ойнап тұрғанда немесе ойын кезінде хабарлама баннерлері көрсетілмейді';

  @override
  String get friendsSaveFailed => 'Баптауларыңызды сақтау мүмкін болмады.';

  @override
  String get chatNew => 'Жаңа хабарлама';

  @override
  String get chatNewSubtitle => 'Досыңызбен чат бастау';

  @override
  String get chatNewGroup => 'Жаңа топ';

  @override
  String get chatNewGroupSubtitle => 'Бірнеше доспен бір уақытта хабарласу';

  @override
  String get chatNone => 'Әзірге хабарламалар жоқ.';

  @override
  String get chatYou => 'Сіз';

  @override
  String chatYouSaid(String text) {
    return 'Сіз: $text';
  }

  @override
  String get chatPhoto => 'Фото';

  @override
  String get chatEmoji => 'Эмодзи';

  @override
  String get chatEmojiSearch => 'Эмодзи іздеу';

  @override
  String get chatNoRecentEmoji => 'Жақында қолданылған эмодзи жоқ';

  @override
  String get chatViewPhoto => 'Фотоны көру';

  @override
  String get chatHint => 'Хабарлама жазыңыз';

  @override
  String get chatAttach => 'Фото жіберу';

  @override
  String get chatEdited => 'өңделген';

  @override
  String get chatSeen => 'Оқылды';

  @override
  String get chatSent => 'Жіберілді';

  @override
  String get chatEditing => 'Хабарламаны өңдеу';

  @override
  String get chatMessageOptions => 'Хабарлама әрекеттері';

  @override
  String get chatDeleteBody => 'Бұл хабарламаны барлығы үшін жою керек пе?';

  @override
  String get chatClear => 'Чатты тазарту';

  @override
  String get chatClearBody =>
      'Осы чаттағы барлық хабарламаны барлық қатысушылар үшін жою керек пе?';

  @override
  String get chatGroupInfo => 'Топ ақпараты';

  @override
  String get chatGroupName => 'Топ аты';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count қатысушы',
      one: '$count қатысушы',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Иесі';

  @override
  String get chatAdmin => 'Админ';

  @override
  String get chatMakeAdmin => 'Әкімші ету';

  @override
  String get chatRemoveAdmin => 'Әкімші құқығын алып тастау';

  @override
  String get chatRemoveMember => 'Топтан алып тастау';

  @override
  String get chatAddMember => 'Адамдар қосу';

  @override
  String get chatNobodyToAdd => 'Қосатын ешкім қалмады.';

  @override
  String get chatLeave => 'Топтан шығу';

  @override
  String get chatLeaveBody =>
      'Осы топтан шығасыз ба? Қайта қосылу үшін біреу сізді қайтадан қосуы керек болады.';

  @override
  String get chatCreate => 'Топ құру';

  @override
  String get chatPickMembers => 'Кем дегенде екі дос таңдаңыз';

  @override
  String chatNewMessageFrom(String name) {
    return '$name жіберген жаңа хабарлама';
  }

  @override
  String get chatImageTooLarge => 'Бұл суреттің көлемі 8 МБ-тан асады.';

  @override
  String get chatImageUnsupported =>
      'Тек PNG, JPEG, GIF және WebP суреттерін жіберуге болады.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Кірістірілген браузер бұл платформада қолжетімсіз.';

  @override
  String get adminRestartServerConfirmation => 'Сервер қайта іске қосылсын ба?';

  @override
  String get adminShutdownServerConfirmation =>
      'Сервер өшірілсін бе? Оны қолмен қайта іске қосу қажет болады.';

  @override
  String get internal => 'Ішкі';

  @override
  String get idle => 'Бос';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Пайдаланушылар табылмады';

  @override
  String get adminNoUsersMatchSearch => 'Іздеуіңізге сәйкес пайдаланушы жоқ';

  @override
  String get adminNoDevicesFound => 'Құрылғылар табылмады';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Ағымдағы сүзгілерге сәйкес құрылғы жоқ';

  @override
  String get remoteAccess => 'Қашықтан қатынау';

  @override
  String get localOnly => 'Тек жергілікті';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Медиа аналитикасын жүктеу мүмкін болмады';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Барлық медиакітапхана бойынша біріктірілген аналитика.';

  @override
  String get analyticsTopArtists => 'Үздік орындаушылар';

  @override
  String get analyticsTopAuthors => 'Үздік авторлар';

  @override
  String get analyticsTopContributors => 'Үздік үлес қосушылар';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Кітапхана',
      one: '$count Кітапхана',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Бұл таңдау үшін индекстелген медиа қосындылары әзірге қолжетімсіз.';

  @override
  String get analyticsLibraryDetails => 'Кітапхана мәліметтері';

  @override
  String get analyticsLibraryBreakdown => 'Кітапхана бөлінісі';

  @override
  String get analyticsNoLibrariesAvailable => 'Қолжетімді кітапханалар жоқ.';

  @override
  String get analyticsLibraryShare => 'Кітапханалар бойынша элементтер үлесі';

  @override
  String get analyticsTopRating => 'Ең жиі кездесетін рейтинг';

  @override
  String get analyticsTypicalRuntime => 'Әдеттегі ұзақтығы';

  @override
  String analyticsShareOfItems(String percent) {
    return 'Элементтердің $percent%';
  }

  @override
  String get adminServerAdministrationTitle => 'Сервер әкімшілігі';

  @override
  String get adminServerPathData => 'Деректер';

  @override
  String get adminServerPathImageCache => 'Кескін кэші';

  @override
  String get adminServerPathCache => 'Кэш';

  @override
  String get adminServerPathLogs => 'Журналдар';

  @override
  String get adminServerPathMetadata => 'Метадеректер';

  @override
  String get adminServerPathTranscode => 'Транскодтау';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Бұл сервер сервер жолдарын қайтармады.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% пайдаланылды';
  }

  @override
  String get userActivity => 'Пайдаланушы әрекеті';

  @override
  String get systemEvents => 'Жүйелік оқиғалар';

  @override
  String get needsAttention => 'Назар аудару қажет';

  @override
  String get homeVideos => 'Үй бейнелері';

  @override
  String get mixedContent => 'Аралас мазмұн';

  @override
  String get homeVideosAndPhotos => 'Үй бейнелері мен фотосуреттер';

  @override
  String get mixedMoviesAndShows => 'Аралас фильмдер мен сериалдар';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Жазбалар табылмады';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension архивінің ішінен кескін беттері табылмады.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Кірістірілген рендерер сәтсіз болды ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB рендерері сәтсіз болды ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Оқу құралы үшін жергілікті файл жоқ: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri көзінен кітап деректерін ашу кезінде HTTP $status';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Оқуға болатын кітап нүктесі қолжетімсіз';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Қолдау көрсетілмейтін комикс архивінің пішімі: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR шығарып алу плагині бұл платформада қолжетімсіз.';

  @override
  String get failedToExtractCbrArchive =>
      '.cbr архивін шығарып алу мүмкін болмады.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7 шығарып алу бұл платформада қолжетімсіз.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7 шығарып алу плагині бұл платформада қолжетімсіз.';

  @override
  String get autoHdrSwitching => 'Автоматты HDR ауыстыру';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR бейнесін ойнату үшін HDR-ды автоматты түрде қосу және шыққанда дисплей режимін қалпына келтіру.';

  @override
  String get whenFullscreen => 'Толық экран кезінде';

  @override
  String get changeArtwork => 'Мұқабаны өзгерту';

  @override
  String get missing => 'Жоқ';

  @override
  String get clearAllArtworkButton => 'Барлық мұқаба тазалансын ба?';

  @override
  String get clearAllArtworkWarning =>
      'Барлық жүктелген мұқабаны тазалағыңыз келе ме?';

  @override
  String get confirmClear => 'Тазалауды растау';

  @override
  String confirmClearMessage(String itemType) {
    return 'Осы «$itemType» тазалағыңыз келе ме?';
  }

  @override
  String get uploadButton => 'Жүктеп салу керек пе?';

  @override
  String get resolutionLabel => 'Ажыратымдылық: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Мұқабаларды тек интерфейс тілінде көрсету';

  @override
  String get confirmClearAll => 'Барлығын тазалауды растау';

  @override
  String get imageUploadSuccess => 'Кескін сәтті жүктеп салынды!';

  @override
  String imageUploadFailed(String error) {
    return 'Кескінді жүктеп салу мүмкін болмады: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Кескінді орнату мүмкін болмады: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Кескінді жою мүмкін болмады: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Барлық мұқабаны тазалау мүмкін болмады: $error';
  }

  @override
  String get yes => 'Иә';

  @override
  String get posterCategory => 'Постер';

  @override
  String get backdropsCategory => 'Фондық кескіндер';

  @override
  String get bannerCategory => 'Баннер';

  @override
  String get logoCategory => 'Логотип';

  @override
  String get thumbnailCategory => 'Нобай';

  @override
  String get artCategory => 'Мұқаба';

  @override
  String get discArtCategory => 'Диск мұқабасы';

  @override
  String get screenshotCategory => 'Скриншот';

  @override
  String get boxCoverCategory => 'Қорап мұқабасы';

  @override
  String get boxRearCoverCategory => 'Қораптың артқы мұқабасы';

  @override
  String get menuArtCategory => 'Мәзір мұқабасы';

  @override
  String get confirmItemPoster => 'постер';

  @override
  String get confirmItemBackdrop => 'фондық кескін';

  @override
  String get confirmItemBanner => 'баннер';

  @override
  String get confirmItemLogo => 'логотип';

  @override
  String get confirmItemThumbnail => 'нобай';

  @override
  String get confirmItemArt => 'мұқаба';

  @override
  String get confirmItemDiscArt => 'диск мұқабасы';

  @override
  String get confirmItemScreenshot => 'скриншот';

  @override
  String get confirmItemBoxCover => 'қорап мұқабасы';

  @override
  String get confirmItemBoxRearCover => 'қораптың артқы мұқабасы';

  @override
  String get confirmItemMenuArt => 'мәзір мұқабасы';

  @override
  String get resolutionAll => 'Барлығы';

  @override
  String get resolutionHigh => 'Жоғары (1080p+)';

  @override
  String get resolutionMedium => 'Орташа (720p)';

  @override
  String get resolutionLow => 'Төмен (<720p)';

  @override
  String get sources => 'Көздер';

  @override
  String get audiobookChapters => 'Тараулар';

  @override
  String get audiobookBookmarks => 'Бетбелгілер';

  @override
  String get audiobookNotes => 'Ескертпелер';

  @override
  String get audiobookQueue => 'Кезек';

  @override
  String get audiobookTimeline => 'Уақыт шкаласы';

  @override
  String get audiobookTimelineEmpty => 'Уақыт шкаласы бос';

  @override
  String get audiobookFocusedTimeline => 'Фокустелген шкала';

  @override
  String get audiobookFullTimeline => 'Толық уақыт шкаласы';

  @override
  String get audiobookExportBookmarks => 'Бетбелгілерді экспорттау';

  @override
  String get audiobookExportNotes => 'Ескертпелерді экспорттау';

  @override
  String get audiobookExportAll => 'Барлығын экспорттау';

  @override
  String audiobookExportSuccess(String path) {
    return '$path орнына экспортталды';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Экспорттау мүмкін болмады: $error';
  }

  @override
  String get audiobookLyrics => 'Мәтін';

  @override
  String get audiobookAddBookmark => 'Бетбелгі қосу';

  @override
  String get audiobookAddNote => 'Ескертпе қосу';

  @override
  String get audiobookEditNote => 'Ескертпені өңдеу';

  @override
  String get audiobookNoteHint => 'Осы сәт үшін ескертпе жазыңыз';

  @override
  String get audiobookSleepTimer => 'Ұйқы таймері';

  @override
  String get audiobookSleepOff => 'Өшірулі';

  @override
  String get audiobookSleepEndOfChapter => 'Тарау соңы';

  @override
  String get audiobookSleepCustom => 'Реттелетін';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining қалды';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мин',
      one: '1 мин',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Ойнату жылдамдығы';

  @override
  String get audiobookRemainingTime => 'Қалды';

  @override
  String get audiobookElapsedTime => 'Өтті';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Артқа $seconds с';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Алға $seconds с';
  }

  @override
  String get audiobookPreviousChapter => 'Алдыңғы тарау';

  @override
  String get audiobookNextChapter => 'Келесі тарау';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return '$total ішінен $current-тарау';
  }

  @override
  String get audiobookNoChapters => 'Тараулар жоқ';

  @override
  String get audiobookNoBookmarks => 'Әзірге бетбелгілер жоқ';

  @override
  String get audiobookNoNotes => 'Әзірге ескертпелер жоқ';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position орнына бетбелгі қосылды';
  }

  @override
  String get audiobookSpeedReset => '1.0x-ке ысыру';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Сақтау';

  @override
  String get audiobookCancel => 'Болдырмау';

  @override
  String get audiobookDelete => 'Жою';

  @override
  String get subtitlePreferencesDescription =>
      'Субтитр режимдерін, әдепкі тілдерді, сыртқы түрін және көрсету параметрлерін өзгертіңіз.';

  @override
  String get subtitleRendering => 'Субтитрлерді көрсету';

  @override
  String get displayOptions => 'Көрсету параметрлері';

  @override
  String get releaseDateAscending => 'Шығу күні (өсу ретімен)';

  @override
  String get releaseDateDescending => 'Шығу күні (кему ретімен)';

  @override
  String get groupContributions => 'Үлесті топтау';

  @override
  String get groupMultipleRoles => 'Бірнеше рөлді топтау';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Кітапханаға жазу рұқсаты туралы ескерту';

  @override
  String get libraryWriteAccessHowToFix => 'Мұны қалай түзетуге болады:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Серверіңіздегі медиакітапхана қалталары үшін Jellyfin қызметінің пайдаланушысына (мыс. jellyfin немесе Docker PUID/PGID) жазу рұқсатын беріңіз.\n\n2. Немесе Jellyfin басқару тақтасы -> Кітапханалар бөліміне өтіп, осы кітапхананы өңдеп, мұқабаны Jellyfin ішкі дерекқорында сақтау үшін «Мұқабаларды медиақалталарға сақтау» параметрін өшіріңіз.';

  @override
  String get dismiss => 'Жабу';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return '«$libraryName» кітапханаңыз мұқабаларды тікелей медиақалталарға сақтауға конфигурацияланған («Мұқабаларды медиақалталарға сақтау» қосулы). Алайда Jellyfin жазу рұқсатын тексерді және осы каталогқа файлдар жазуға рұқсаты жоқ:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin мұқабаны жаңарта алмаған сияқты. Кітапханаңыз мұқабаларды тікелей медиақалталарға сақтауға конфигурацияланған («Мұқабаларды медиақалталарға сақтау» қосулы). Бұл қате әдетте Jellyfin сервер процесінің медиакаталогтарыңызға файлдар жазуға рұқсаты болмағанда орын алады.';

  @override
  String get replay => 'Қайта ойнату';

  @override
  String get fileInformation => 'Файл туралы мәлімет';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Өлшемі: $size  •  Пішімі: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Қосылған күні: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Барлық ($count) аудиотректі көрсету';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Барлық ($count) субтитр трегін көрсету';
  }

  @override
  String get checkingDirectPlay => 'Тікелей ойнату мүмкіндігі тексерілуде...';

  @override
  String get directPlayCapabilityLabel => 'Тікелей ойнату мүмкіндігі: ';

  @override
  String get forced => 'Мәжбүрлі';

  @override
  String get transcodeContainerNotSupported =>
      'Контейнер пішімі ойнатқышта қолдау таппайды.';

  @override
  String get transcodeVideoCodecNotSupported => 'Видеокодек қолдау таппайды.';

  @override
  String get transcodeAudioCodecNotSupported => 'Аудиокодек қолдау таппайды.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Субтитр пішімі қолдау таппайды (қаттауды қажет етеді).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Аудиопрофиль қолдау таппайды.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Видеопрофиль қолдау таппайды.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Бейне деңгейі қолдау таппайды.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Бейне ажыратымдылығы бұл құрылғыда қолдау таппайды.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Бейне түс тереңдігі қолдау таппайды.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Бейне кадр жиілігі қолдау таппайды.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Файл битрейті ойнатқыштың ағын шегінен асады.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Бейне битрейті ағын шегінен асады.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Аудио битрейті ағын шегінен асады.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Аудиоарналар саны қолдау таппайды.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Аудио кодегіне ($codec) тікелей қолдау көрсетілмейді.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Кеңес: аудио ресиверіңіз немесе саундбарыңыз $codec кодегін қолдаса, «Аудио» баптауларында «Аудионы тікелей өткізу» опциясын қосыңыз.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Аудио арналар саны ($channels арна) ойнатқыш шегінен асады.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Кеңес: «Аудио» баптауларында «Ең көп аудио арналары» немесе көпарналы дыбысты араластыру (downmixing) опциясын реттеңіз.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Тікелей ойнату өшірулі болғандықтан, ASS/SSA субтитрлері транскодтауды қажет етеді.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Кеңес: транскодтаусыз тікелей ойнату үшін «Ойнату» баптауларында «ASS/SSA тікелей ойнату» опциясын қосыңыз.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Тікелей ойнату өшірулі болғандықтан, PGS субтитрлері транскодтауды қажет етеді.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Кеңес: транскодтаусыз тікелей ойнату үшін «Ойнату» баптауларында «PGS тікелей ойнату» опциясын қосыңыз.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Субтитр пішіміне ($codec) тікелей қолдау көрсетілмейді, сондықтан оны бейнеге кіріктіру қажет.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Файл битрейті ($fileBitrate) бапталған ағын шегінен ($maxBitrate) асып тұр.';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Файл битрейті ($fileBitrate) серверде орнатылған ағын шегінен ($maxBitrate) асады.';
  }

  @override
  String get transcodeBitrateHint =>
      'Кеңес: тікелей ағынға рұқсат беру үшін «Ойнату» баптауларында «Ең жоғары ағын битрейті» мәнін арттырыңыз.';

  @override
  String get transcodeResolutionHint =>
      'Кеңес: тікелей ағынға рұқсат беру үшін «Ойнату» баптауларында «Ең жоғары ажыратымдылық» мәнін арттырыңыз.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Бұл экран бейненің динамикалық диапазонын (мысалы, Dolby Vision / HDR) қолдамайды.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision Profile 7 жақсарту қабатын тікелей ойнату өшірілген.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Кеңес: экраныңыз қолдаса, «Ойнату» баптауларында «Dolby Vision Profile 7 тікелей ойнату» опциясын қосыңыз.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Пайдаланушы баптаулары бойынша Dolby Vision резервтік режимі үшін транскодтауға басымдық беріледі.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Кеңес: транскодтауды болдырмау үшін «Ойнату» баптауларында «Dolby Vision резервтік режимі» опциясын «HDR10 ретінде ойнату» күйіне орнатыңыз.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Қосылған экран HDR немесе Dolby Vision қолдауы туралы хабарламайды.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Қосылған экранда Dolby Vision резервтік режиміне қажетті HDR10 қолдауы жоқ.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Аудионың дискреттеу жиілігіне қолдау көрсетілмейді.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Аудионың бит тереңдігіне қолдау көрсетілмейді.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Бейненің тірек кадрлары ойнатқыш шегінен асады.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Анаморфты бейнеге қолдау көрсетілмейді.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Жоларалық бейнеге қолдау көрсетілмейді.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Қосалқы аудио ағынды транскодтау қажет.';

  @override
  String get transcodeDirectPlayError =>
      'Бұл медиа пішімінде тікелей ойнатуға қолдау көрсетілмейді.';

  @override
  String get sortServerOrder => 'Сервердегі рет';

  @override
  String get sortAlphabetical => 'Әліпби бойынша';

  @override
  String get sortReleaseAscending => 'Шығу реті (өсу ретімен)';

  @override
  String get sortReleaseDescending => 'Шығу реті (кему ретімен)';

  @override
  String get sortCustomDragDrop => 'Реттелетін (сүйреп апару)';

  @override
  String sortCurrent(String option) {
    return 'Сұрыптау: $option';
  }

  @override
  String get playlistSortOptions => 'Ойнату тізімін сұрыптау параметрлері';

  @override
  String playlistSortPill(String sort) {
    return 'Сұрыптау: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Сүзгі: $filter';
  }

  @override
  String get resetSort => 'Сұрыптауды ысыру';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'М$season:Э$episode қайта көру';
  }

  @override
  String get rewatchPlaylist => 'Ойнату тізімін қайта көру';

  @override
  String get noSubtitlesFound => 'Субтитрлер табылмады.';

  @override
  String get adminControls => 'Әкімші басқаруы';

  @override
  String get impellerRendering => 'Рендеринг қозғалтқышы (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller — плавнырақ анимациялар мен азырақ кідірістер үшін Flutter-дің заманауи GPU рендерері. Кейбір ТД-приставкаларда және ескі GPU-ларда ол ақаулар немесе қара бейне тудыруы мүмкін; мұны көрсеңіз, өшіріңіз. «Автоматты» құрылғыңызға ең қолайлы әдепкіні таңдайды. Қолдану үшін Moonfin-ді қайта іске қосыңыз.';

  @override
  String get impellerAuto => 'Автоматты';

  @override
  String get impellerOn => 'Қосулы';

  @override
  String get impellerOff => 'Өшірулі';

  @override
  String get impellerRestartTitle => 'Қайта іске қосу қажет';

  @override
  String get impellerRestartMessage =>
      'Рендеринг қозғалтқышын өзгерту үшін Moonfin-ді қайта іске қосу қажет. Қолдану үшін қолданбаны қазір жауып, содан кейін қайта ашыңыз.';

  @override
  String get impellerCloseNow => 'Қолданбаны қазір жабу';

  @override
  String get adminRefreshLibrary => 'Кітапхананы жаңарту';

  @override
  String get adminRefreshAllLibraries => 'Барлық кітапхананы жаңарту';

  @override
  String get adminRepoSortDateOldest => 'Қосылған күні (алдымен ескілері)';

  @override
  String get adminRepoSortDateNewest => 'Қосылған күні (алдымен жаңалары)';

  @override
  String get adminRepoSortNameAsc => 'Әліпби бойынша (А-дан Я-ға)';

  @override
  String get adminRepoSortNameDesc => 'Әліпби бойынша (Я-дан А-ға)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Сервер аналитикасы жүктелуде... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Көзге сәйкес';

  @override
  String get imdbTop250Movies => 'IMDb үздік 250 фильм';

  @override
  String get imdbTop250TvShows => 'IMDb үздік 250 сериал';

  @override
  String get imdbMostPopularMovies => 'IMDb ең танымал фильмдер';

  @override
  String get imdbMostPopularTvShows => 'IMDb ең танымал сериалдар';

  @override
  String get imdbLowestRatedMovies => 'IMDb ең төмен бағаланған фильмдер';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb ең жоғары бағаланған ағылшын фильмдері';

  @override
  String get addToWatchlist => 'Қарау тізіміне қосу';

  @override
  String get removeFromWatchlist => 'Қарау тізімінен алып тастау';

  @override
  String get watchlistUpdateFailed => 'Қарау тізімін жаңарту мүмкін болмады';

  @override
  String get adminSearchParameters => 'Іздеу критерийлері';

  @override
  String get adminCurrentMetadata => 'Қазіргі метадеректер';

  @override
  String get adminLabelYear => 'Жыл';

  @override
  String get adminReplaceImages => 'Бар суреттерді ауыстыру';

  @override
  String get adminBackToSearch => 'Іздеу критерийлеріне оралу';

  @override
  String get grouping => 'Топтастыру';

  @override
  String get groupByType => 'Түрі бойынша топтастыру';

  @override
  String get playlistTypes => 'Ойнату тізімі түрлері';

  @override
  String get playlistTypeVideo => 'Бейне';

  @override
  String get playlistTypeMusicVideo => 'Музыкалық бейне';

  @override
  String get playlistTypeAudio => 'Аудио (музыка)';

  @override
  String get playlistTypeAudiobook => 'Аудиокітап';

  @override
  String get playlistTypeBook => 'Кітап';

  @override
  String get playlistTypePhoto => 'Фото';

  @override
  String get playlistTypeMixed => 'Аралас';

  @override
  String get videoPlaylistsSection => 'Бейне ойнату тізімдері';

  @override
  String get musicVideoPlaylistsSection => 'Музыкалық бейне ойнату тізімдері';

  @override
  String get audioPlaylistsSection => 'Аудио ойнату тізімдері';

  @override
  String get audiobookPlaylistsSection => 'Аудиокітап ойнату тізімдері';

  @override
  String get bookPlaylistsSection => 'Кітап ойнату тізімдері';

  @override
  String get photoPlaylistsSection => 'Фото ойнату тізімдері';

  @override
  String get mixedPlaylistsSection => 'Аралас ойнату тізімдері';

  @override
  String get currentTime => 'Қазіргі уақыт';

  @override
  String get playbackTimeDisplay => 'Орындалу жолағындағы уақыт';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Ойнату жолағының жанында қандай уақыт белгілері көрсетілетінін таңдаңыз.';

  @override
  String get playbackTimeTotal => 'Жалпы ұзақтығы';

  @override
  String get playbackTimeRemaining => 'Қалған уақыт';

  @override
  String get playbackTimeEndsAt => 'Аяқталу уақыты';

  @override
  String get playbackTimeElapsed => 'Өткен уақыт';

  @override
  String get playbackTimeVideoSection => 'Бейне ойнатқыш';

  @override
  String get playbackTimeMusicSection => 'Музыка ойнатқышы';

  @override
  String get playbackTimeSlotDescription =>
      'Мұнда не көрсетілетінін таңдаңыз немесе оны жасырыңыз.';

  @override
  String get playbackTimeAboveBarLeft => 'Жолақтың үстінде, сол жақта';

  @override
  String get playbackTimeAboveBarCenter => 'Жолақтың үстінде, ортада';

  @override
  String get playbackTimeAboveBarRight => 'Жолақтың үстінде, оң жақта';

  @override
  String get playbackTimeBelowBarLeft => 'Жолақтың астында, сол жақта';

  @override
  String get playbackTimeBelowBarCenter => 'Жолақтың астында, ортада';

  @override
  String get playbackTimeBelowBarRight => 'Жолақтың астында, оң жақта';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Музыка ойнату жолағының оң жағында не көрсетілетінін таңдаңыз.';

  @override
  String get groupByTitle => 'Топтастыру';

  @override
  String get groupByDecade => 'Онжылдық (жыл)';

  @override
  String get groupByParentalRating => 'Жас шектеуі';

  @override
  String get groupByStudio => 'Студия';

  @override
  String get showAlphabeticalFilters => 'Әліпбиді көрсету';

  @override
  String get libraryFolderView => 'Қалта көрінісі';

  @override
  String get personalRatingStyle => 'Жеке баға стилі';

  @override
  String get personalRatingThumbs => 'Ұнату / ұнатпау';

  @override
  String get personalRatingStars => '5 жұлдыз';

  @override
  String get personalRatingNumeric => '10 балдық сандық баға';

  @override
  String get personalRatingIntervals => 'Баға қадамы';

  @override
  String get personalRatingIntervalWhole => 'Бүтін (1)';

  @override
  String get personalRatingIntervalHalf => 'Жарты (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'Ширек (0.25)';

  @override
  String get rate => 'Бағалау';

  @override
  String get like => 'Ұнату';

  @override
  String get dislike => 'Ұнамайды';

  @override
  String get personalRatingClear => 'Бағаны тазарту';

  @override
  String get personalRatingRated => 'Бағаланған';

  @override
  String get personalRatingMine => 'Менің бағам';

  @override
  String get personalRatingSaveFailed => 'Бағаны сақтау мүмкін болмады';

  @override
  String get increase => 'Арттыру';

  @override
  String get decrease => 'Азайту';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Қаралуда';

  @override
  String get filterUnreleased => 'Шықпаған';

  @override
  String get filterTrailers => 'Трейлерлер';

  @override
  String get filterExtras => 'Қосымшалар';

  @override
  String get filterThemeSongs => 'Фондық әндер';

  @override
  String get filterThemeVideos => 'Фондық бейнелер';

  @override
  String get source => 'Дереккөз';

  @override
  String get years => 'Жылдар';

  @override
  String get audioLanguage => 'Аудио тілі';

  @override
  String get subtitleLanguage => 'Субтитр тілі';

  @override
  String get clearFilters => 'Сүзгілерді тазарту';

  @override
  String get seerrShortcutsRow => 'Seerr шолуы';

  @override
  String get seerrReleased => 'Шыққан уақыты';

  @override
  String get seerrMinRating => 'Ең төменгі рейтинг';

  @override
  String get seerrMinVotes => 'Ең аз дауыс саны';

  @override
  String get seerrOriginalLanguage => 'Түпнұсқа тілі';

  @override
  String get seerrRuntime => 'Орындалу уақыты';

  @override
  String get seerrStatusReturning => 'Жалғасады';

  @override
  String get seerrStatusPlanned => 'Жоспарланған';

  @override
  String get seerrStatusInProduction => 'Өндірісте';

  @override
  String get seerrStatusCanceled => 'Бас тартылды';

  @override
  String get seerrStatusPilot => 'Пилоттық бөлім';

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
  String get subtitleHdrSeparate => 'Бөлек HDR стилі';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'HDR режимінде ақ түс SDR режиміне қарағанда әлдеқайда жарық болады, сондықтан мұнда күңгірттеу стиль көз қарықтырмайды';

  @override
  String get subtitleBold => 'Қалың мәтін';

  @override
  String get subtitleStrokeWidth => 'Мәтін жиегінің қалыңдығы';

  @override
  String get subtitleFont => 'Қаріп';

  @override
  String get subtitleFontDescription =>
      'Қаріптер оларды алғаш таңдағанда Google Fonts қызметінен жүктеп алынады';

  @override
  String subtitleFontDownloadFailed(String font) {
    return '$font қарпін жүктеп алу мүмкін болмады';
  }

  @override
  String get subtitleShadow => 'Мәтін көлеңкесі';

  @override
  String get subtitleShadowIntensity => 'Көлеңке қанықтығы';

  @override
  String get subtitleShadowOffset => 'Көлеңке ығысуы';

  @override
  String get subtitleShadowBlur => 'Көлеңке бұлыңғырлығы';

  @override
  String get scrollSensitivity => 'Айналдыру сезімталдығы';

  @override
  String get scrollSensitivitySubtitle =>
      'Тінтуір дөңгелегінің бір қадамы бетті қаншалықты жылжытатыны';

  @override
  String get mediaDetailsAndSpoilers => 'Медиа мәліметтері мен спойлерлер';

  @override
  String get openTrailersExternally => 'Трейлерлерді сыртқы қолданбада ашу';

  @override
  String get openTrailersExternallySubtitle =>
      'Трейлерлер кіріктірілген ойнатқыштың орнына YouTube қолданбасында немесе браузерде ашылады';

  @override
  String get hideDetailsMediaDescription => 'Медиа сипаттамасын жасыру';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Фильм немесе бөлім сипаттамасын жасыру.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Медиа сипаттамасының көрінуін ауыстыру';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Түрлі мәліметтер беттерінде медиа сипаттамаларын жасыру.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Медиа сипаттамасының көрінуі';

  @override
  String get hideMediaDescriptionMovie => 'Фильм беттері';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Фильм мәліметтері беттерінде сипаттамаларды жасыру';

  @override
  String get hideMediaDescriptionShow => 'Сериал беттері';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Сериал мәліметтері беттерінде сипаттамаларды жасыру';

  @override
  String get hideMediaDescriptionSeason => 'Маусым беттері';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Маусым мәліметтері беттерінде сипаттамаларды жасыру';

  @override
  String get hideMediaDescriptionEpisode => 'Бөлім беттері';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Бөлім мәліметтері беттерінде, маусымдағы бөлімдер тізімінде және ойнатқыш панелінде сипаттамаларды жасыру';

  @override
  String get hideMediaDescriptionBoxSet => 'Жинақ беттері';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Жинақтар мен топтамалар беттерінде сипаттамаларды жасыру';

  @override
  String get detailUseSeriesThumbnails => 'Сериал нобайларын қолдану';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Классикалық мәліметтер бетіндегі барлық нобайды сериал нобайымен ауыстыру';

  @override
  String get minimalistEpisodeDetails =>
      '«Минималистік» стиліндегі бөлім деректері';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      '«Минималистік» стиліндегі бөлім карточкаларында әр бөлімнің сипаттамасын, ұзақтығын және барысын көрсету.';

  @override
  String get hideHomeMediaDescription => 'Медиа сипаттамасын жасыру';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Фильм немесе бөлім сипаттамасын жасыру.';

  @override
  String get hideHomeWatchProgress => 'Қарау барысын жасыру';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Қарауды бастаған постерлердегі барыс жолағын жасыру.';

  @override
  String get hideHomeUnwatchedCount => 'Қаралмағандар санын жасыру';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Қарауға қалған бөлім санын көрсететін белгіні жасыру.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Қарауды жалғастыру және келесі кезекте';

  @override
  String get setupSkip => 'Баптауды өткізіп жіберу';

  @override
  String get setupNavbarQuestion => 'Навигация жолағы қайда орналассын?';

  @override
  String get setupMediaBarQuestion =>
      'Басты беттің жоғарғы бөлігі қалай көрінуі керек?';

  @override
  String get setupHomeRowsQuestion => 'Қатарлар қалай көрінуі керек?';

  @override
  String get setupDetailQuestion =>
      'Фильмді немесе сериалды ашқанда ол қалай көрінуі керек?';

  @override
  String get setupTourQuestion =>
      'Бәрі дайын. Мұнда тағы не бар екенін көріңіз.';

  @override
  String get setupPlaybackLanguages => 'Ойнату тілдері';

  @override
  String get setupOptional => 'Міндетті емес';

  @override
  String get setupStyleClassic => 'Классикалық';

  @override
  String get setupStyleModern => 'Заманауи';

  @override
  String get setupRowsClassicHint => 'Ықшам. Экранда бірден көбірек жол сыяды.';

  @override
  String get setupRowsModernHint =>
      'Атауы астында орналасқан үлкенірек карточкалар.';

  @override
  String get setupRowsCarouselHint =>
      'Астында үлкен мәліметтер тақтасы бар постерлер.';

  @override
  String get setupDetailClassicHint =>
      'Барлық элементтер бір бағанда ортаға тураланады.';

  @override
  String get setupDetailModernHint =>
      'Актерлер құрамы мен қосымша материалдар қойындылары бар кинематографиялық стиль.';

  @override
  String get setupStyleSpotlight => 'Назарда';

  @override
  String get setupDetailSpotlightHint =>
      'Басты бейне бірінші орында, актерлер құрамы мен қосымша материалдар қалқымалы карточкаларда.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Толық экранда, қойындылардың орнына бөлімдер бірінен соң бірі орналасқан.';

  @override
  String get setupStyleMinimalist => 'Минималистік';

  @override
  String get setupDetailMinimalistHint =>
      'Сурет, бір ойнату түймесі және бөлімдер.';

  @override
  String get setupStyleStage => 'Сахна';

  @override
  String get setupDetailStageHint =>
      'Постер алда тұрады, астында ойнату батырмасы, ал жанында мәліметтері орналасады.';

  @override
  String get setupStylePremiere => 'Премьера';

  @override
  String get setupDetailPremiereHint =>
      'Атауы толық экранды фондық суреттің ортасында, ал қалған ақпарат төменгі жағында орналасады.';

  @override
  String get setupStyleQuickLook => 'Жылдам шолу';

  @override
  String get setupDetailQuickLookHint =>
      'Ағымдағы экранның үстінен ашылатын панель: мұнда ойнату мен негізгі ақпарат бар, ал толық бет бір басу арқылы ашылады.';

  @override
  String get setupStyleFrost => 'Қырау';

  @override
  String get setupDetailFrostHint =>
      'Атауы бұлыңғыр сурет үстіндегі әйнек терезеде, ал қойындылар батырмалардың астында орналасады.';

  @override
  String get setupStyleMarquee => 'Афиша';

  @override
  String get setupDetailMarqueeHint =>
      'Атаудың үстіндегі жарқыраған қойындылар, билет пішінді ойнату батырмасы және жеке қойындылардағы бет бөліктері.';

  @override
  String get marqueeNowShowing => 'Қазір экранда';

  @override
  String get marqueeDirectorsWriters => 'Режиссерлер мен сценарийшілер';

  @override
  String get marqueePartOf => 'Кіретін жинақтары';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'Б$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'Б$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Бұл құрылғыда тікелей ойнату';

  @override
  String get marqueeEpisodeDetails => 'Бөлім мәліметтері';

  @override
  String get marqueeOpenSeason => 'Маусымды ашу';

  @override
  String get marqueeNowReading => 'Қазір оқылуда';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, $number-кітап';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return '$count ішінен $number-тарау';
  }

  @override
  String get marqueePerson => 'Тұлға';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count туындыда',
      one: '$count туындыда',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Жақында шығады';

  @override
  String get marqueeNotInLibrary => 'Кітапханаңызда жоқ';

  @override
  String marqueeRequestedOn(String date) {
    return 'Сұралған күні: $date';
  }

  @override
  String get marqueeArtist => 'Орындаушы';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемент',
      one: '$count элемент',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фильм',
      one: '$count фильм',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position / $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return 'Кітапханаңызда $count';
  }

  @override
  String get marqueeDirectPlayNo => 'Бұл құрылғыда транскодталады';

  @override
  String get setupNavbarStyleQuestion => 'Төменгі тақта қалай көрінсін?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Жоғарғы панель қалай көрінуі керек?';

  @override
  String get setupSidebarStyleQuestion =>
      'Бүйірлік панель қалай көрінуі керек?';

  @override
  String get setupNavbarStyleDockHint =>
      'Әр қойындының астында жазуы бар қалқымалы капсула.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Іздеуге бөлек түйме беріледі, ал айналдырғанда тақта ықшамдалады.';

  @override
  String get setupNavbarStyleStripHint =>
      'Төменгі жиек бойындағы толық енді жолақ.';

  @override
  String get setupPickALook => 'Безендіруді таңдаңыз';

  @override
  String get setupTourMoreHeader => 'Баптауларда тағы басқа мүмкіндіктер бар';

  @override
  String get setupTourBulletRequests => 'Seerr сұраныстары';

  @override
  String get setupTourBulletThemes => 'Жеке безендіру нұсқалары';

  @override
  String get setupTourBulletDownloads => 'Офлайн жүктеп алулар';

  @override
  String get setupTourBulletMore => 'Және басқа да көптеген мүмкіндіктер';

  @override
  String setupStepOf(int current, int total) {
    return '$total ішінен $current-қадам';
  }

  @override
  String get setupCurrent => 'Ағымдағы';

  @override
  String get setupMoonbaseTitle => 'Серверіңізге Moonbase қосу';

  @override
  String get setupMoonbaseHint =>
      'Moonfin мүмкіндіктерін кеңейтетін тегін серверлік плагин';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase тегін және серверіңізде жұмыс істейді. Оның көмегімен Moonfin мына мүмкіндіктерге қол жеткізеді:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Оны тек сервер әкімшісі орната алады. Оған осы сілтемені жіберіңіз.';

  @override
  String get setupMoonbaseManualSteps =>
      'Оны серверіңізде орнату үшін бірнеше қадам қажет. Барлығы осы сілтемеде берілген.';

  @override
  String get setupMoonbaseInstalling => 'Moonbase орнатылуда...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase орнатылды. Ол сервер қайта іске қосылғанда белсенді болады, ал бұл қазір ойнап тұрғанның бәрін тоқтатады.';

  @override
  String get setupMoonbaseRestarting =>
      'Сервер қайта жүктелуде. Ол дайын болғанда Moonbase қосылады.';

  @override
  String get moonbaseFeatureSync => 'Баптаулар құрылғыларыңызда синхрондалады';

  @override
  String get moonbaseFeatureRatings => 'Қосымша рейтингтер және TMDB пікірлері';

  @override
  String get moonbaseFeatureRows =>
      'Таңдаулы тізімдеріңізден жасалған арнаулы жолдар';

  @override
  String get moonbaseFeatureGames =>
      'Сақталған деректері синхрондалатын ретро ойындар';

  @override
  String get moonbaseFeatureCalendar => 'Алдағы шығарылымдар күнтізбесі';

  @override
  String get moonbaseFeatureCollections => 'Әр жинақ үшін өз ретіңіз';

  @override
  String get moonbaseFeatureMessages =>
      'Сервер әкімшісінен келген хабарламалар';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase орнатылмады. $error';
  }

  @override
  String get setupTvHint =>
      'Жоғары және төмен — алдын ала көру · OK — таңдау · Екі рет «Артқа» — өткізіп жіберу';

  @override
  String get setupNavbarTopHint =>
      'Қойындылар экранның жоғарғы жағында орналасады.';

  @override
  String get setupNavbarLeftHint => 'Сол жақтағы жіңішке белгішелер жолағы.';

  @override
  String get setupNavbarBottomHint =>
      'Қойындылар төменгі жиекте, бас бармақ оңай жететін жерде.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Үстіне атауы, деректері және қысқаша сипаттамасы орналасқан ірі сурет.';

  @override
  String get setupMediaBarMakdHint =>
      'Үлкен атау логотипі басты орын алатын ірі сурет.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Туындылар сөредегі кітаптар сияқты қырынан тізіліп, таңдалғаны мұқабасымен алға қарап тұрады.';

  @override
  String get setupMediaBarGalleryHint =>
      'Ұсынылған туынды ашылып көрсетіліп, келесілері оның қатарына тізіледі.';

  @override
  String get setupMediaBarBannerHint =>
      'Қатарлар үстіндегі ықшам баннер, соның арқасында экранға көбірек қатар сыяды.';

  @override
  String get setupMediaBarAyaHint =>
      'Алдымен жиектелген панельде сурет, ал дәл астында қатарларыңыз орналасады.';

  @override
  String get setupMediaBarOffHint =>
      'Көрнекі аймақ болмайды. Басты бет бірден қатарларыңыздан ашылады.';

  @override
  String get runSetupAgain => 'Баптауды қайта іске қосу';

  @override
  String get serverMessages => 'Хабарламалар';

  @override
  String get serverMessagesEmpty => 'Серверіңізден әзірге хабарлама жоқ';

  @override
  String get serverMessagesMarkAllRead => 'Барлығын оқылды деп белгілеу';

  @override
  String get serverMessagesShowButton => 'Хабарламалар батырмасын көрсету';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Мәзірге сервер әкімшісі жіберген хабарламалар түймесін қосады';

  @override
  String get showBookDiscoverTab => 'Кітап кітапханасындағы шолуды көрсету';

  @override
  String get showBookDiscoverTabDescription =>
      'Кітап және аудиокітап кітапханаларында Open Library және LibriVox каталогтарындағы туындыларды шолу';

  @override
  String get bookFoldersAsSeries =>
      'Кітап қалталарын топтама ретінде қарастыру';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Жеке кітаптардың метадеректеріне сүйенудің орнына, кітаптары бар қалталарды топтама ретінде қарастыру';

  @override
  String get autoDownloadNewEpisodes => 'Жаңа бөлімдерді автоматты жүктеп алу';

  @override
  String get autoDownloadStop => 'Автоматты жүктеп алуды тоқтату';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Жаңа бөлімдерді бір уақытта $count қаралмаған бөлімге дейін жүктеп алады',
      one:
          'Жаңа бөлімдерді бір уақытта $count қаралмаған бөлімге дейін жүктеп алады',
      zero: 'Әрбір жаңа бөлімді жүктеп алады',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Қосулы • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Транскодталған сапа тек Moonfin ашық тұрғанда жүктеледі. Түпнұсқа сапа фонда да жүктеледі.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Транскодталған жүктеулер үзіліп қалса, басынан басталады. Түпнұсқа сападағы жүктеуді жалғастыруға болады.';

  @override
  String get autoDownloadForegroundOnly =>
      'Тек Moonfin ашық тұрғанда жүктеледі';

  @override
  String get autoDownloadQualityTitle => 'Автоматты жүктеп алу сапасы';

  @override
  String autoDownloadEnabledFor(String title) {
    return '$title үшін автоматты жүктеп алу қосылды';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return '$title үшін автоматты жүктеп алу тоқтатылды';
  }

  @override
  String get smartDownloadsSection => 'Ақылды жүктеулер';

  @override
  String get smartDownloadsEnable => 'Келесі бөлімдерді жүктеп алу';

  @override
  String get smartDownloadsEnableDescription =>
      'Кез келген құрылғыда бөлімді аяқтағанда, Moonfin келесі бөлімдерді жүктеп алады. Ол жүктеген бөлімдер қаралған соң жойылады.';

  @override
  String get smartDownloadsKeepReady => 'Сақталатын жүктелген бөлімдер саны';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Келесі $count бөлімді жүктеп сақтайды',
      one: 'Келесі бөлімді жүктеп сақтайды',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Бұрыннан жүктелген бөлімдер құрылғыңызда қалады. Жаңа сан алдағы жүктеулерге қолданылады.';

  @override
  String get autoDownloadSection => 'Автоматты жүктеулер';

  @override
  String get autoDownloadEnable => 'Автоматты жүктеп алуды қосу';

  @override
  String get autoDownloadEnableSubtitle =>
      'Жазылған сериалдарыңыздың жаңа бөлімдерін жүктеп алады. Бұрынғы бөлімдерді қолмен жүктеп алуға болады.';

  @override
  String get autoDownloadKeepUnwatched => 'Қаралмаған бөлімдерді сақтау';

  @override
  String get autoDownloadKeepAll => 'Барлығы';

  @override
  String get autoDownloadDelete => 'Жүктелген бөлімдерді жою';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Жазылған сериалдардың жүктелген бөлімдерін қараған соң қашан алып тастау керектігі';

  @override
  String get removeWatchedDownloads => 'Қаралған жүктеулерді алып тастау';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Өзіңіз жүктеген бөлімдер мен фильмдерді қашан алып тастау керектігі. Тек осы баптауды қосқаннан кейін қарағандарыңыз алып тасталады';

  @override
  String get removeWatchedAsk => 'Менен сұрау';

  @override
  String get deleteFinishedDownloadTitle => 'Бұл жүктеу жойылсын ба?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return '$title аяқталды. Орын босату үшін оның жүктеуін жойыңыз немесе қалдырып, енді сұрамаңыз.';
  }

  @override
  String get notNow => 'Қазір емес';

  @override
  String get keepDownloaded => 'Жүктелген күйінде сақтау';

  @override
  String get keepDownloadedSubtitle =>
      'Қараған соң автоматты түрде ешқашан алып тастамау';

  @override
  String get autoDownloadDeleteNever => 'Ешқашан';

  @override
  String get autoDownloadDeleteImmediately => 'Қарап болған соң бірден';

  @override
  String get autoDownloadDeleteAfterDay => 'Қарап болған соң 1 күннен кейін';

  @override
  String get autoDownloadDeleteAfterWeek => 'Қарап болған соң 1 аптадан кейін';

  @override
  String get autoDownloadBackgroundRefresh => 'Фонда тексеру';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Moonfin жабық тұрғанда жүйеге жаңа бөлімдерді мезгіл-мезгіл тексеруге рұқсат беру';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Moonfin үшін қолданбаны фонда жаңарту өшірілген. Оны iOS баптауларында қосыңыз.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Android баптауларында Moonfin үшін фонда пайдалану шектелген.';

  @override
  String get autoDownloadCheckNow => 'Қазір тексеру';

  @override
  String get autoDownloadChecking => 'Тексерілуде...';

  @override
  String get autoDownloadNeverChecked => 'Әлі тексерілмеген';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: 'кезекке $queued бөлім қойылды',
      one: 'кезекке $queued бөлім қойылды',
      zero: 'жаңа ештеңе жоқ',
    );
    return 'Соңғы тексеру $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Соңғы тексеру ($when) сәтсіз аяқталды: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Жазылған сериалдар';

  @override
  String get autoDownloadNoSubscriptions =>
      'Сериалды ашып, оның жүктеп алу мәзірінен «Жаңа бөлімдерді автоматты жүктеп алу» пәрменін таңдаңыз';

  @override
  String get autoDownloadRemove => 'Жазылымнан шығу';

  @override
  String get autoDownloadStorageFull => 'Жад жеткіліксіз';

  @override
  String get autoDownloadWaitingForWifi => 'Wi-Fi желісін күтуде';

  @override
  String get downloadNotificationRunning => 'Жүктеп алынуда';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Жүктелуде ($done/$total)';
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
      other: 'Жүктеулер аяқталды',
      one: 'Жүктеу аяқталды',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name офлайн қарау үшін сақталды';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемент офлайн режимге сақталды',
      one: '$count элемент офлайн режимге сақталды',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бөлім',
      one: '$count бөлім',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Жүктеп алу сәтсіз аяқталды';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Қашықтан келген хабарлама';

  @override
  String get serverMessagesNotificationReceived => 'Хабарлама алынды';

  @override
  String get downloadStorageLimitReached =>
      'Жад шегі толды. Орын босатыңыз немесе шекті арттырыңыз.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Жад жеткіліксіз: $needed қажет, $free бос';
  }

  @override
  String get autoDownloadStorageFullTitle => 'Жаңа бөлімдерге жад жеткіліксіз';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бөлім бос орын күтуде.',
      one: '$name үшін $size қажет.',
    );
    return '$_temp0 Орын босатыңыз немесе жүктеу шегін арттырыңыз.';
  }

  @override
  String get pageTransitions => 'Бет ауысулары';

  @override
  String get pageTransitionsSubtitle =>
      'Беттер арасында өткенде біртіндеп өшу уақытын реттейді';

  @override
  String get navigationSpeed => 'Шарлау жылдамдығы';

  @override
  String get navigationSpeedSubtitle =>
      'Фокус көрсеткішінің элементтер мен қатарлар арасында қаншалықты жылдам ауысатынын реттейді';

  @override
  String get modernCardsTransitionSpeed =>
      'Заманауи карточкалардың ауысу жылдамдығы';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Ерекшеленген заманауи карточкаларды үлкейту анимациясының жылдамдығын реттейді';

  @override
  String get animationSpeedExtraSlow => 'Өте баяу';

  @override
  String get animationSpeedSlow => 'Баяу';

  @override
  String get animationSpeedMedium => 'Орташа';

  @override
  String get animationSpeedFast => 'Жылдам';

  @override
  String get animationSpeedOff => 'Өшірулі';

  @override
  String get pageTransitionFadeNone => 'Өшусіз';

  @override
  String get pageTransitionFadeShort => 'Қысқа өшу';

  @override
  String get pageTransitionFadeMedium => 'Орташа өшу';

  @override
  String get pageTransitionFadeLong => 'Ұзақ өшу';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Сенсорлық тақтаны сырғыту сезімталдығы';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Siri Remote сенсорлық тақтасында әр сырғытқанда фокус қаншалықты жылжитыны';

  @override
  String get appleTvHomeScreen => 'Apple TV басты экраны';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Moonfin белгішесі таңдалғанда Apple TV басты экранында оның үстінде не көрсетілетіні. Бұл баптау тек осы құрылғыда сақталады.';

  @override
  String get topShelfLatestMedia => 'Соңғы медиа';

  @override
  String get topShelfAppBanner => 'Moonfin баннері';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Бейнені Dynamic Island аймағынан аулақ ұстау';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Көлденең бағдарда камера ойығы экранның бір жиегін жабады. Бұл баптау кескінді одан алшақтатады; тек экран жиегіне дейін жететін кең бейнелерге әсер етеді.';

  @override
  String get bottomNavbarStyle => 'Төменгі тақта стилі';

  @override
  String get bottomNavbarStyleDock => 'Док';

  @override
  String get bottomNavbarStyleSplit => 'Бөлінген';

  @override
  String get bottomNavbarStyleStrip => 'Жолақ';

  @override
  String get bottomNavbarTabs => 'Төменгі тақта қойындылары';

  @override
  String get bottomNavbarTabsDescription =>
      '«Басты бет» пен «Сіз» арасына 3 қойындыға дейін бекітіңіз. Қалғанының бәрі төменгі тақта орталығында орналасқан.';

  @override
  String get bottomNavbarTabsAutomatic => 'Автоматты';

  @override
  String get bottomNavbarTabsPinned => 'Бекітілгендер';

  @override
  String get bottomNavbarTabsAvailable => 'Қол жетімді';

  @override
  String get bottomNavbarTabsReset => 'Автоматты күйге қайтару';

  @override
  String get bottomNavbarTabsLimit =>
      '3 қойындыға дейін бекітуге болады. Басқасын бекіту үшін біреуін алып тастаңыз.';

  @override
  String get bottomNavbarTabTurnedOff => '«Түймелер» бөлімінде өшірілген';

  @override
  String get bottomNavbarSplitSearchNote =>
      '«Бөлінген» стилінде «Іздеу» әрқашан бөлек түймеде болады.';

  @override
  String get bottomNavbarButtonsNote =>
      'Бұл баптаулар төменгі тақта орталығында не көрсетілетінін және оған қандай қойындыларды бекітуге болатынын анықтайды. Тақтада бұрыннан тұрған қойындылар мұнда көрсетілмейді.';

  @override
  String get navYou => 'Сіз';

  @override
  String get cinemaSkipPrerolls => 'Кинотеатр режимін өткізіп жіберу түймесі';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Кинотеатр режиміндегі трейлерлер, жарнамалар және басқа да кіріспе роликтер кезінде «Өткізіп жіберу» түймесін көрсету.';

  @override
  String get detailsPage => 'Мәліметтер беті';

  @override
  String get storageAndDownloads => 'Жад және жүктеулер';

  @override
  String get integrations => 'Интеграциялар';

  @override
  String get settingsSync => 'Баптауларды синхрондау';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase плагині арқылы синхрондау және жекешелендіру профильдері';

  @override
  String get navigationBar => 'Шарлау жолағы';

  @override
  String get homeRows => 'Жолдар';

  @override
  String get arrangeRows => 'Қатарларды реттеу';

  @override
  String get arrangeRowsSubtitle =>
      'Қатарларды қосып-өшіру және «Солға», «Оңға» түймелерімен жылжыту';

  @override
  String get homeRowsSubtitle =>
      'Қатарларды қосу немесе өшіру және ретін өзгерту';

  @override
  String get rowOptions => 'Жол баптаулары';

  @override
  String get rowOptionsSubtitle => 'Әр жолдың сұрыпталуы мен мазмұны';

  @override
  String get imageTypePerRow => 'Әр қатардағы сурет түрі';

  @override
  String get externalSources => 'Сыртқы дереккөздер';

  @override
  String get qualityAndDecoding => 'Сапа және декодтау';

  @override
  String get qualityAndDecodingSubtitle =>
      'Битрейт, ажыратымдылық, декодтау, HDR және Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Өткізіп жіберу және автоойнату';

  @override
  String get advancedPlayback => 'Кеңейтілген ойнату';

  @override
  String get advancedPlaybackSubtitle =>
      'Ойнатқышты бағыттау, сыртқы ойнатқыштар және mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'Сыртқы ойнатқышта ашу';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Ағынды транскодтау: жоғары сапа (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Ағынды транскодтау: орташа сапа (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Ағынды транскодтау: төмен сапа (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Кіру, PIN код, Балалар режимі, ата-ана бақылауы және баптауларды синхрондау';

  @override
  String get settingsGeneralSubtitle => 'Тіл, сағат, енгізу және өнімділік';

  @override
  String get settingsAppearanceSubtitle =>
      'Шарлау, басты бет, кітапханалар, мәліметтер беті және безендіру';

  @override
  String get settingsHomeScreenSubtitle =>
      'Жолдар, медиа жолақ, көрініс және сыртқы дереккөздер';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Кітапханалардың көрінуі, реті және кітапхана беттері';

  @override
  String get settingsDetailsPageSubtitle =>
      'Орналасуы, түймелер, бөлімдер, рейтингтер және фондық музыка';

  @override
  String get settingsPlaybackSubtitle =>
      'Ойнатқыш, сапа, аудио, субтитрлер, өткізіп жіберу және бірге қарау';

  @override
  String get settingsStorageSubtitle =>
      'Жүктеулер, сақтау орны және суреттер кэші';

  @override
  String get settingsServicesSubtitle => 'Seerr және жетістік төсбелгілері';

  @override
  String get settingsSignInSection => 'Кіру';

  @override
  String get settingsFamilySection => 'Отбасы';

  @override
  String get settingsServersSection => 'Серверлер';

  @override
  String get settingsLanguageSection => 'Тіл';

  @override
  String get settingsInputSection => 'Енгізу';

  @override
  String get settingsMotionSection => 'Қозғалыс';

  @override
  String get settingsContentsSection => 'Мазмұны';

  @override
  String get settingsLooksSection => 'Сыртқы түрі';

  @override
  String get settingsAudioAndSubtitlesSection => 'Аудио және субтитрлер';

  @override
  String get settingsSkippingAndQueueSection => 'Өткізіп жіберу және кезек';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay қосулы';

  @override
  String get settingsAdvancedSection => 'Кеңейтілген';

  @override
  String get settingsDecodingAndRenderingSection => 'Декодтау және рендеринг';

  @override
  String get settingsAudioStreamSection => 'Аудио ағыны';

  @override
  String get settingsAudioOutputSection => 'Аудио шығысы';

  @override
  String get settingsPassthroughSettingsSection => 'Тікелей өткізу баптаулары';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Басты беттегі Seerr қатарлары';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Басты беттегі сақталған арнаулы қатарлар';

  @override
  String get settingsRewatchSection => 'Қайта қарау';

  @override
  String get favoritesSwitchViewSection => 'Көріністі ауыстыру';

  @override
  String get playerSettingsSubtitle =>
      'Басқару элементтері, жылжыту, ойнатқыш батырмалары және кадрлық алдын ала қарау';

  @override
  String get siloPasswordChangeTitle => 'Жаңа құпиясөзді таңдаңыз';

  @override
  String get siloPasswordChangeMessage =>
      'Бұл аккаунтта уақытша құпиясөз орнатылған. Кіруді аяқтау үшін жаңа құпиясөзді таңдаңыз.';

  @override
  String get siloPasswordChangeNew => 'Жаңа құпиясөз';

  @override
  String get siloPasswordChangeConfirm => 'Жаңа құпиясөзді растау';

  @override
  String get siloPasswordChangeSubmit => 'Құпиясөзді өзгерту';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кемінде $count таңба пайдаланыңыз',
      one: 'Кемінде $count таңба пайдаланыңыз',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Бұл құпиясөз тым ұзын';

  @override
  String get siloPasswordChangeMismatch => 'Құпиясөздер сәйкес келмейді';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Уақытша құпиясөзден өзгеше құпиясөз таңдаңыз';

  @override
  String get siloPasswordChangeFailed =>
      'Құпиясөзді өзгерту мүмкін болмады. Қайта әрекет етіңіз.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Бұл аккаунтта уақытша құпиясөз орнатылған, ал бұл сервер оны осында өзгертуге рұқсат бермейді. Құпиясөзді Silo веб-қолданбасында өзгертіп, қайта кіріңіз.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Құпиясөзіңіз өзгертілді. Жаңа құпиясөзбен кіріңіз.';

  @override
  String get siloServerRowSubtitle => 'Серверіңізден';

  @override
  String get playlistSortReleaseDate => 'Шығарылған күні';

  @override
  String get playlistSortCriticRating => 'Сыншылар рейтингі';

  @override
  String get playlistSortRuntime => 'Орындалу уақыты';

  @override
  String get playlistSortLastPlayed => 'Соңғы ойналған';

  @override
  String get playlistSortPlayCount => 'Ойнату саны';

  @override
  String get playlistSortRandom => 'Кездейсоқ';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count белсенді',
      one: '$count белсенді',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Белсенді сүзгілерге сәйкес келетін тректер жоқ';

  @override
  String get librarySortPlaylistOrder => 'Ойнату тізімінің реті';

  @override
  String get librarySortDateAdded => 'Қосылған күні';

  @override
  String get librarySortDateEpisodeAdded => 'Бөлім қосылған күні';

  @override
  String get librarySortParentalRating => 'Жас шектеуі';

  @override
  String get librarySortMyRating => 'Менің бағам';

  @override
  String get librarySortAlbumArtist => 'Альбом орындаушысы';

  @override
  String get librarySortAlbum => 'Альбом';

  @override
  String get librarySortArtist => 'Орындаушы';

  @override
  String get librarySortTrackNumber => 'Трек нөмірі';

  @override
  String get librarySortGenre => 'Жанр';

  @override
  String get librarySortFoldersFirst => 'Алдымен қалталар';

  @override
  String get librarySortLength => 'Ұзақтығы';

  @override
  String get homeScreenBackdrop => 'Басты беттің фондық суреті';

  @override
  String get homeScreenBackdropFullScreen => 'Толық экран';

  @override
  String get homeScreenBackdropCorner => 'Бұрышта';

  @override
  String get homeScreenBackdropTop => 'Жоғарыда';

  @override
  String get detailsScreenBackdrop => 'Мәліметтер экранының фондық суреті';

  @override
  String get shuffleBackdrops => 'Фондық суреттерді араластыру';

  @override
  String get shuffleBackdropsDescription =>
      'Фондық суреттерді сервер ретімен немесе кездейсоқ тәртіппен көрсету';

  @override
  String get backdropDuration => 'Фондық суретті көрсету ұзақтығы';

  @override
  String get detailsBackdropSize => 'Фондық сурет өлшемі';

  @override
  String get detailsBackdropFullScreen => 'Толық экран';

  @override
  String get detailsBackdropFit => 'Сәйкес';

  @override
  String get libraryBackdrops => 'Кітапханадағы фондық суреттер';

  @override
  String get playbackInfoChannel => 'Арна';

  @override
  String get playbackInfoProgram => 'Бағдарлама';

  @override
  String get playbackInfoWhy => 'Себебі';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Сервер үйлесімділігін тексеру';

  @override
  String get playbackInfoBitrateUnavailable => 'Битрейт қолжетімсіз';

  @override
  String get playbackInfoQualityLimit => 'Сапа шегі';

  @override
  String get playbackInfoFrameRate => 'Кадр жиілігі';

  @override
  String get playbackInfoDelivery => 'Жеткізу тәсілі';

  @override
  String get playbackInfoFile => 'Файл';

  @override
  String get playbackInfoTechnical => 'Техникалық ақпарат';

  @override
  String get playbackInfoDevice => 'Құрылғы';

  @override
  String get playbackInfoAudioRoute => 'Аудио бағыты';

  @override
  String get playbackInfoSurround51 => '5.1 көлемді дыбыс';

  @override
  String get playbackInfoSurround71 => '7.1 көлемді дыбыс';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count арна';
  }

  @override
  String get playbackInfoBurnedIn => 'Серверде бейнеге кіріктірілген';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (бастапқысы $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value ($source нұсқасынан түрлендірілген)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, $source нұсқасынан түрлендірілген)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Түпнұсқа файл өзгеріссіз ойнатылуда.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Сервер файлды түрлендірмей, қайта бумалауда.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Сервер арнаны түрлендірмей тікелей таратуда.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'ағын тақырыпшасы';

  @override
  String get playbackInfoRateSourceMeasured => 'өлшенген';

  @override
  String get playbackInfoRateSourceServer => 'сервер';

  @override
  String get playbackInfoServerFrameRate => 'Сервердегі кадр жиілігі';

  @override
  String get playbackInfoScan => 'Жайылма';

  @override
  String get playbackInfoProgressive => 'Прогрессивті';

  @override
  String get playbackInfoInterlaced => 'Жоларалық';

  @override
  String get playbackInfoRepeatedFields => 'Телесине (қайталанған өрістер)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI шығысы';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Гц';
  }

  @override
  String get playbackInfoRateCorrections => 'Жиілік түзетулері';

  @override
  String get playbackInfoAudioOutput => 'Шығыс';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Тікелей өткізу ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Декодталған ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Бұл құрылғыда ойнату үшін сервер бейнені түрлендіруде.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Бұл құрылғыда ойнату үшін сервер аудионы түрлендіруде.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Бұл құрылғыда ойнату үшін сервер бейне мен аудионы түрлендіруде.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Бұл құрылғыда ойнату үшін сервер осы файлды түрлендіруде.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Ағын шегінен аспау үшін сервер бейнені түрлендіріп жатыр.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Ағын шегінен аспау үшін сервер аудионы түрлендіріп жатыр.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Ағын шегінен аспау үшін сервер бейне мен аудионы түрлендіріп жатыр.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Ағын шегінен аспау үшін сервер бұл файлды түрлендіріп жатыр.';

  @override
  String get playbackInfoNoteOffline => 'Жүктеп алынған көшірме ойнатылуда.';

  @override
  String get playbackInfoWhyForced =>
      'Баптауларда транскодтау мәжбүрлі түрде қосылған';

  @override
  String get playbackInfoWhyBitrate => 'Битрейт ағын шегінен жоғары';

  @override
  String get playbackInfoWhyContainer =>
      'Бұл құрылғы осы файл түрін ойната алмайды';

  @override
  String get playbackInfoWhyVideo =>
      'Бұл құрылғы осы бейне пішімін ойната алмайды';

  @override
  String get playbackInfoWhyHdr =>
      'Бұл құрылғы осы HDR пішімін көрсете алмайды';

  @override
  String get playbackInfoWhyAudio =>
      'Бұл құрылғы осы аудио пішімін ойната алмайды';

  @override
  String get playbackInfoWhySubtitles =>
      'Субтитрлер бейнеге кіріктіріліп жатыр';

  @override
  String get playbackInfoWhyOther => 'Файлды тікелей ойнату мүмкін болмады';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate битрейті $limit ағын шегінен жоғары';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Бұл құрылғы $container файлдарын аша алмайды';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Бұл құрылғы $codec бейнесін ойната алмайды';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Сервер бұл ағынның $codec профилін тексере алмады.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Бұл құрылғы $codec $profile бейнесін ойната алмайды';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Бұл құрылғы $level деңгейлі $codec бейнесін ойната алмайды';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Бұл құрылғы $bits-биттік бейнені ойната алмайды';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Бұл құрылғы $resolution бейнесін ойната алмайды';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Бұл құрылғы $fps FPS бейнесін ойната алмайды';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Бұл құрылғы жоларалық бейнені ойната алмайды';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Бұл құрылғы анаморфты бейнені ойната алмайды';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Бұл құрылғы $range пішімін көрсете алмайды';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Бұл құрылғы $format аудиосын ойната алмайды';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Бұл құрылғы $fullFormat пішімін ойната алмайды';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Бұл құрылғы $channels аудиосын ойната алмайды';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Бұл құрылғы $rate кГц аудиосын ойната алмайды';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Бұл құрылғы $bits-биттік аудионы ойната алмайды';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'Аудиожол бөлек файлда орналасқан';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Бұл құрылғы тек бірінші аудиожолды ойната алады';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format субтитрлері бейнеге жазылып жатыр';
  }

  @override
  String get playbackInfoDroppedFrames => 'Түсіп қалған кадрлар';

  @override
  String get playFromServer => 'Серверден ойнату';

  @override
  String get settingsApplePlayerUi => 'Бейнеойнатқыш';

  @override
  String get settingsApplePlayerUiStandard => 'Стандартты';

  @override
  String get settingsApplePlayerUiNative => 'Жүйелік Apple стилі';

  @override
  String get playerTransportPosition => 'Ойнату түймелері';

  @override
  String get playerTransportPositionDescription =>
      'Ойнату, өткізіп жіберу және жылжыту түймелерін бейне ортасында немесе төменгі жолақта көрсету';

  @override
  String get playerTransportOnScreen => 'Экранда';

  @override
  String get playerTransportDocked => 'Бекітілген';

  @override
  String get incompleteRecording => 'Толық емес';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded / $expected мин';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Толық көрсетілімі жоспарланды: $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Толық нұсқасы жазылды: $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Толық көрсетілім табылмады';

  @override
  String get keepAsComplete => 'Толық деп сақтау';

  @override
  String get keptAsComplete => 'Аяқталды деп белгіленді';

  @override
  String get unableToKeepAsComplete => 'Аяқталды деп белгілеу мүмкін болмады';

  @override
  String recordPromptTitle(String name) {
    return 'Жазу: $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Бұл көрсетілім $minutes минут бұрын басталған, сондықтан жазбаға басы түспей қалады.',
      one:
          'Бұл көрсетілім $minutes минут бұрын басталған, сондықтан жазбаға басы түспей қалады.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Жазба толық болуы үшін алдағы көрсетілімді де жазу керек пе?';

  @override
  String get recordPromptSearchLater =>
      'Толық жазба алу үшін алдағы көрсетілім табылғанда оны да автоматты түрде жазу керек пе?';

  @override
  String get recordPromptNow => 'Қазір';

  @override
  String get recordPromptLater => 'Алдағы көрсетілім';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes мин эфирде өтті',
      one: '$minutes мин эфирде өтті',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Тек атауы мен сипаттамасы бойынша сәйкестендірілді. Бұл сол бағдарлама екеніне көз жеткізіңіз.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Сипаттамалар әртүрлі, сондықтан бұл басқа бағдарлама болуы мүмкін.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Дәл сол бөлім (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Жазуға бұрыннан жоспарланған';

  @override
  String get recordPromptTomorrow => 'Ертең';

  @override
  String get recordNowOnly => 'Тек қазіргі көрсетілімді жазу';

  @override
  String recordNowAnd(String when) {
    return 'Қазіргісін және кейінгісін ($when) жазу';
  }

  @override
  String get recordNowAndLater => 'Қазіргі және кейінгі көрсетілімді жазу';

  @override
  String recordOnlyLater(String when) {
    return 'Тек кейінгісін ($when) жазу';
  }

  @override
  String get recordLaterShowingOnly => 'Тек кейінгі көрсетілімді жазу';

  @override
  String get laterShowingOnlyRequested => 'Алдағы көрсетілім жазылады.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Алдағы көрсетілімге сұраныс жіберілмеді, сондықтан ештеңе жазылмайды.';

  @override
  String get laterShowingRequested =>
      'Жазба басталды. Кейінгі көрсетілім де жазылады.';

  @override
  String get unableToRequestLaterShowing =>
      'Жазба басталды, бірақ кейінгі көрсетілімді сұрау мүмкін болмады.';

  @override
  String get siloCodeSignIn => 'Кодпен кіру';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'QR кодын телефоныңызбен сканерлеңіз немесе кіріп тұрған кез келген құрылғыдан $address мекенжайына өтіп, осы кодты енгізіңіз:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Кіріп тұрған құрылғыдағы Silo қолданбасына осы кодты енгізіңіз:';

  @override
  String get siloCodeSignInOpened =>
      'Код табылды. Екінші құрылғыңызда кіруді растаңыз.';

  @override
  String get siloCodeSignInDenied => 'Бұл кіру сұранысы қабылданбады.';

  @override
  String get siloCodeSignInNewCode => 'Жаңа код алу';

  @override
  String get siloCodeSignInOff => 'Бұл серверде кодпен кіру өшірілген.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Бұл аккаунтта уақытша құпиясөз орнатылған. Оны ауыстыру үшін құпиясөзбен бір рет кіріңіз.';

  @override
  String get siloApproveSignIn => 'Кіруді растау';

  @override
  String get siloApproveSignInHint => 'Екінші құрылғыда көрсетілген код';

  @override
  String get siloApproveSignInApprove => 'Мақұлдау';

  @override
  String get siloApproveSignInDone => 'Расталды. Екінші құрылғы кіріп жатыр.';

  @override
  String get siloApproveSignInNoRequest =>
      'Бұл код бойынша күтудегі кіру сұранысы жоқ. Кодты тексеріңіз немесе екінші құрылғыда жаңа код алыңыз.';

  @override
  String get siloNativeOfferTitle => 'Silo серверіне тікелей қосылу керек пе?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Бұл мекенжай — $serverName серверінің Jellyfin үйлесімді сервисі. Moonfin қолданбасы Silo серверіне $address мекенжайы арқылы тікелей қосылып, оның барлық мүмкіндігін пайдалана алады.';
  }

  @override
  String get siloNativeOfferUse => 'Silo пайдалану';

  @override
  String get siloNativeOfferKeep => 'Jellyfin қалдыру';

  @override
  String get siloAppUpdateRequired =>
      'Бұл Silo сервері үшін Moonfin қолданбасының жаңарақ нұсқасы қажет. Пайдалану үшін оны жаңартыңыз.';

  @override
  String get siloServerUpdateRequired =>
      'Бұл Silo сервері осы Moonfin нұсқасы үшін тым ескі. Пайдалану үшін Silo серверін жаңартыңыз.';

  @override
  String get siloTooManyAttempts =>
      'Әрекеттер тым көп. Кейінірек қайта әрекет етіңіз.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Әрекет саны тым көп. $wait өткен соң қайталап көріңіз.';
  }

  @override
  String get siloServerBusy =>
      'Сервер бос емес немесе әлі іске қосылуда. Кейінірек қайта әрекет етіңіз.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Сервер бос емес немесе әлі іске қосылуда. $wait кейін қайта әрекет етіңіз.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунд',
      one: '$count секунд',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минут',
      one: '$count минут',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Бұл Silo серверінде ойнату қолжетімсіз.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Ойнату үшін бұл Silo серверіне Moonfin қолданбасының жаңарақ нұсқасы қажет.';

  @override
  String get siloPlaybackEndedOnServer => 'Ойнату Silo серверінде тоқтатылды.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Ойнату Silo серверінде тоқтатылды.';

  @override
  String siloPinTitle(String name) {
    return '$name профилінің PIN коды';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Құлыпты ашу';

  @override
  String get siloPinRemember => 'Бұл құрылғыда PIN кодын есте сақтау';

  @override
  String get siloPinWrong => 'Бұл PIN коды дұрыс емес.';

  @override
  String get siloPinLocked =>
      'Қате PIN коды тым көп енгізілді. Кейінірек қайта әрекет етіңіз.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Қате PIN коды тым көп енгізілді. $wait өткен соң қайта әрекет етіңіз.';
  }

  @override
  String get siloPinFailed =>
      'PIN кодын тексеру мүмкін болмады. Қайта әрекет етіңіз.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трейлер',
      one: '$count трейлер',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return '$number-трейлер';
  }

  @override
  String get subtitled => 'Субтитрлі';

  @override
  String get rommAccount => 'RomM аккаунты';

  @override
  String get rommAccountIntro =>
      'Өз RomM кітапханаңыздағы ойындарды ойнау және сақталған деректерді RomM жүйесінде сақтау үшін RomM аккаунтын байланыстырыңыз.';

  @override
  String get rommLinkAccount => 'RomM аккаунтын байланыстыру';

  @override
  String get rommLinkInstructions =>
      'Аккаунтыңызды байланыстыру үшін RomM жүйесіне кіріп, осы кодты енгізіңіз.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'QR кодын телефоныңызбен сканерлеңіз немесе $url сілтемесіне өтіңіз';
  }

  @override
  String get rommOpen => 'RomM ашу';

  @override
  String get rommWaitingForApproval =>
      'RomM жүйесінде кодты растауыңызды күтуде...';

  @override
  String rommLinkedAs(String username) {
    return '$username ретінде байланыстырылды';
  }

  @override
  String get rommLinked => 'RomM аккаунтыңыз байланыстырылды.';

  @override
  String get rommUnlinkNote =>
      'Байланысты үзсеңіз, Moonfin енді RomM кілтіңізді пайдаланбайды. Кілтті RomM жүйесіндегі API токендеріңізден өзіңіз алып тастағанша, ол сонда қала береді.';

  @override
  String get rommUnlink => 'Байланысты үзу';

  @override
  String get rommLinkExpired =>
      'Код расталмай тұрып мерзімі өтіп кетті. Жаңа код алу үшін қайта байланыстырыңыз.';

  @override
  String get rommLinkDenied =>
      'Байланыстыру сұранысы RomM жүйесінде қабылданбады.';

  @override
  String get rommUnreachable =>
      'Moonfin қолданбасы RomM серверіне қосыла алмады. Сәлден соң қайта әрекет етіңіз.';

  @override
  String get rommNotAvailable => 'Бұл серверде RomM кітапханасы жоқ.';

  @override
  String get rommAccountLoadFailed =>
      'RomM аккаунтыңызды жүктеу мүмкін болмады.';

  @override
  String get reviews => 'Пікірлер';

  @override
  String get detailSectionReviews => 'Пікірлер';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пікір',
      one: '$count пікір',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'TMDB сайтынан оқу';

  @override
  String get addServerButtonSubtitle =>
      'Мекенжай арқылы немесе Plex не Emby Connect аккаунтымен';

  @override
  String get addServerChooseHow => 'Қосылу тәсілін таңдаңыз.';

  @override
  String get addServerAddressChoice =>
      'Желіңіздегі немесе онлайн Jellyfin, Emby не Silo';

  @override
  String get addServerPlexChoice =>
      'Серверлерін табу үшін Plex аккаунтыңызды қолданыңыз';

  @override
  String get addServerAddressHelp =>
      'Браузерде ашатын дәл сол мекенжай, портын қоса алғанда.';

  @override
  String get addServerDetectNote =>
      'Jellyfin, Emby және Silo серверлерімен жұмыс істейді. Plex мекенжайы енгізілсе, Plex жүйесіне кіру беті ашылады.';

  @override
  String addServerChecking(String address) {
    return '$address мекенжайы тексерілуде';
  }

  @override
  String get addServerUnreachableDetail =>
      'Мекенжай мен портты және сервердің жұмыс істеп тұрғанын тексеріңіз.';

  @override
  String get addServerFound => 'Сервер табылды';

  @override
  String get addServerFoundNote => 'Кім кіретінін таңдау үшін жалғастырыңыз.';

  @override
  String get addServerUseDifferentAddress => 'Басқа мекенжайды қолдану';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count орындаушы',
      one: '$count орындаушы',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ән',
      one: '$count ән',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ойнату тізімі',
      one: '$count ойнату тізімі',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рет ойнатылды',
      one: '$count рет ойнатылды',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Барлық орындаушылар';

  @override
  String get libraryZToA => 'Z-тен A-ға';

  @override
  String get musicSortYear => 'Жыл';

  @override
  String get musicFilter => 'Сүзгі';

  @override
  String get musicGenreFilterTitle => 'Жанр бойынша сүзу';

  @override
  String get openAlbum => 'Альбомды ашу';

  @override
  String get openPlaylist => 'Ойнату тізімін ашу';

  @override
  String get allSongsAToZ => 'Барлық әндер (А–Я)';

  @override
  String get musicMix => 'Микс';

  @override
  String get musicMixEverything => 'Барлығы';

  @override
  String get musicMixEverythingSubtitle => 'Кездейсоқ таңдалған 300 ән';

  @override
  String get mostPlayed => 'Ең көп тыңдалған';

  @override
  String get musicMixMostPlayedSubtitle => 'Үздік 100 тізіміңіз';

  @override
  String get musicMixFreshArrivals => 'Жаңадан қосылғандар';

  @override
  String get musicMixFreshArrivalsSubtitle => 'Ең жаңа 100 ән';

  @override
  String get musicMixRediscover => 'Қайта ашу';

  @override
  String get musicMixRediscoverSubtitle =>
      'Соңғы кезде ойнатпаған таңдаулыларыңыз';

  @override
  String get musicSortMostAlbums => 'Альбомдары ең көп';

  @override
  String bookSeriesPosition(int index, int total) {
    return '$index-кітап ($total ішінен)';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count таңдаулы туынды',
      one: '$count таңдаулы туынды',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z-тен A-ға';

  @override
  String get bookSortMostTitles => 'Туындылары ең көп';

  @override
  String get bookSurpriseMe => 'Тосын таңдау';

  @override
  String get bookShuffleAudiobooks => 'Аудиокітаптарды араластыру';

  @override
  String get bookStartReading => 'Оқуды бастау';

  @override
  String get bookOtherBooks => 'Басқа кітаптар';

  @override
  String get bookDiscoverSearchBooks => 'Open Library ішінен іздеу';

  @override
  String get bookDiscoverSearchAudiobooks => 'LibriVox ішінен іздеу';

  @override
  String get bookDiscoverFeatured => 'Ұсынылған';

  @override
  String get bookReaderControlsAutoHide =>
      'Басқару элементтері автоматты түрде жасырылады';

  @override
  String get bookReaderControlsStayVisible =>
      'Басқару элементтері көрініп тұрады';

  @override
  String get settingsLivePreview => 'Тікелей алдын ала қарау';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return '$screen алдын ала қарауында көрсетіледі';
  }

  @override
  String get settingsPreviewNotShown => 'Алдын ала қарауда көрсетілмейді';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return '«Альбомдар», «Орындаушылар» және «Аудио ойнату тізімдері» өшірілген. Олардың біреуін көрсету үшін «Қатарлар» бөліміне өтіп, «$disabled» астындағы «$group» тобын ашыңыз да, оны қосыңыз.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Басты бетте «Альбомдар», «Орындаушылар» немесе «Аудио ойнату тізімдері» қатарларын көру үшін алдымен «$setting» баптауын қосыңыз. Содан кейін «Қатарлар» бөліміне өтіп, «$disabled» астындағы «$group» тобын ашыңыз да, біреуін қосыңыз.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return '«Жинақтар» жолы өшірулі. Оны көрсету үшін «Жолдар» бөліміне өтіп, $disabled астынан $group тобын ашып, оны қосыңыз.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Басты бетте «Жинақтар» жолын көру үшін алдымен $setting параметрін қосыңыз. Содан кейін «Жолдар» бөліміне өтіп, $disabled астынан $group тобын ашып, оны қосыңыз.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Балалар режимі бұл қатарларды «Басты бет» экранынан жасырады, сондықтан бұл баптаулар оны өзгертпейді.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return '«Қатарлар» бөлімінде «$disabled» астындағы қатарды қосыңыз';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return '«$setting» баптауын қосып, содан кейін «Қатарлар» бөлімінде қатарды қосыңыз';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Балалар режимі мұны «Басты бет» экранынан жасырады';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Көрсететін музыка жоқ, сондықтан Басты бетте бұл жолдар көрсетілмейді.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Бұл қатарларда көрсететін ештеңе жоқ, сондықтан олар Басты бетте көрсетілмейді.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Көрсететін жинақтар жоқ, сондықтан Басты бетте бұл жол көрсетілмейді.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Бұл тек «Жолдар» бөліміне қосылған жеке жинақ жолдарын өзгертеді. «Жинақтар» жолы бұрынғыдай қалады.';

  @override
  String get settingsPreviewSaved => 'Сақталды';

  @override
  String get smartSearch => 'Ақылды іздеу';

  @override
  String smartSearchOnSeerr(String seerr) {
    return '$seerr сервисіндегі ақылды іздеу';
  }

  @override
  String get calendar => 'Күнтізбе';

  @override
  String get showCalendarButton => 'Күнтізбе батырмасын көрсету';

  @override
  String get showCalendarButtonSubtitle =>
      'Навигация жолағында алдағы бөлімдер мен фильмдер күнтізбесін көрсету';

  @override
  String get calendarFullCalendar => 'Толық күнтізбе';

  @override
  String get calendarUpcoming => 'Алдағылар';

  @override
  String get calendarRecentlyAired => 'Жақында шыққан';

  @override
  String get calendarRemindMe => 'Еске салу';

  @override
  String get calendarReminderSet => 'Еске салу қосылды';

  @override
  String get calendarReminderFailed => 'Еске салуды сақтау мүмкін болмады';

  @override
  String get calendarReadyToWatch => 'Қарауға дайын';

  @override
  String get calendarComingUpThisWeek => 'Осы аптада шығатындар';

  @override
  String get calendarNothingUpcoming => 'Алда ештеңе жоспарланбаған';

  @override
  String get calendarNothingRecent => 'Жақында ештеңе шыққан жоқ';

  @override
  String get calendarEmptyDay => 'Бұл күні ештеңе жоқ';

  @override
  String get calendarStartsIn => 'Басталуына қалды';

  @override
  String get calendarUnitDays => 'күн';

  @override
  String get calendarUnitHours => 'сағ';

  @override
  String get calendarUnitMinutes => 'мин';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day, сағат $time';
  }

  @override
  String get calendarAllDay => 'Күні бойы';

  @override
  String get calendarBadgeSeriesPremiere => 'Сериал премьерасы';

  @override
  String get calendarBadgeSeasonPremiere => 'Жаңа маусым';

  @override
  String get calendarBadgeSeasonFinale => 'Финал';

  @override
  String get calendarBadgeMidseasonFinale => 'Маусым ортасының финалы';

  @override
  String get calendarBadgeSeriesFinale => 'Сериал финалы';

  @override
  String get calendarBadgeNew => 'ЖАҢА';

  @override
  String get calendarStatusInLibrary => 'Кітапханада';

  @override
  String get calendarNotMonitored => 'Бақыланбайды';

  @override
  String get calendarMovieDetails => 'Фильм мәліметтері';

  @override
  String get calendarProblemAdminsOnly =>
      'Бұл серверде күнтізбе тек әкімшілерге қолжетімді.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Күнтізбені жүктеу үшін әкімші Moonfin қолданбасында Seerr сервисіне кіруі керек.';

  @override
  String get calendarProblemNotConfigured =>
      'Әзірге Sonarr немесе Radarr сервері байланыстырылмаған.';

  @override
  String get calendarProblemFailed => 'Күнтізбені жүктеу мүмкін болмады.';

  @override
  String get calendarSettingsSubtitle =>
      'Күнтізбе стилі, сүзгілері және әрекеттері';

  @override
  String get calendarSettingsView => 'Көру';

  @override
  String get calendarSettingsStyle => 'Күнтізбе стилі';

  @override
  String get calendarSettingsStyleDescription =>
      '«Күнтізбе» түймесі арқылы ашылатын көрініс. Екі режимде де толық ай бір басуда қолжетімді.';

  @override
  String get calendarSettingsStyleAgenda => 'Күн тәртібі';

  @override
  String get calendarSettingsStyleCountdown => 'Кері санақ';

  @override
  String get calendarSettingsWeekStart => 'Аптаның басталатын күні';

  @override
  String get calendarSettingsWhatShows => 'Көрсетілетін мазмұн';

  @override
  String get calendarSettingsScope => 'Көрсету';

  @override
  String get calendarSettingsScopeDescription =>
      '«Менің сериалдарым» таңдауы таңдаулыларға қосқан немесе қарауды бастаған сериалдарыңызды ғана көрсетеді';

  @override
  String get calendarSettingsScopeEverything => 'Барлығы';

  @override
  String get calendarSettingsScopeMyShows => 'Менің сериалдарым';

  @override
  String get calendarSettingsUnmonitored => 'Бақыланбайтындарды қосу';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Sonarr мен Radarr жүктеуге белгілемеген бөлімдер мен фильмдерді де көрсету';

  @override
  String get calendarSettingsSpecials => 'Ерекшеліктер';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      '0 маусым бөлімдері, мысалы, қосымша материалдар мен мерекелік шығарылымдар';

  @override
  String get calendarSettingsBadges => 'Премьера және финал белгілері';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Премьераларды, финалдарды және жаңа маусымдарды белгілеу';

  @override
  String get calendarSettingsColorBy => 'Түспен белгілеу';

  @override
  String get calendarSettingsColorByDescription =>
      '«Түр» бөлімдер мен фильмдерді ажыратады. «Күй» кітапханаңызда барын, жақында шығатынын немесе жоғын көрсетеді.';

  @override
  String get calendarSettingsColorByType => 'Түр';

  @override
  String get calendarSettingsImageType => 'Карточка суреті';

  @override
  String get calendarSettingsImageTypeDescription =>
      '«Кері санақ» жолдарындағы сурет';

  @override
  String get calendarSettingsSpoilerSafe => 'Спойлерсіз';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Әлі қарамаған сериал бөлімдерінің атаулары мен кадрларын жасыру';

  @override
  String get calendarSettingsActions => 'Әрекеттер';

  @override
  String get calendarSettingsSelectAction => 'Элементті таңдау';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Кітапханаңызда бар элементке OK басқанда немесе түрткенде орындалатын әрекет';

  @override
  String get calendarSettingsSelectDetails => 'Мәліметтерді ашу';

  @override
  String get calendarSettingsSelectPlay => 'Кітапханада болса, ойнату';

  @override
  String get calendarSettingsRequestButton => 'Сұраныс түймесі';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Жетіспейтін фильмдер мен маусымдарда Seerr сұраныс түймесін көрсету';

  @override
  String get calendarSettingsReminders => 'Еске салулар';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Туынды кітапханаңызға қосылғанда хабарлама жіберетін «Еске салу» түймесін көрсету';

  @override
  String get calendarRowSeeAll => '«Барлығын көру» картасы';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Алдағы жолдардың соңына күнтізбені ашатын карта қосу';

  @override
  String get showNextAirDate => 'Соңында келесі бөлімнің шығу күні';

  @override
  String get showNextAirDateSubtitle =>
      'Келесі бөлім кітапханаңызда әлі жоқ болса, бөлім соңындағы карточкада оның эфир уақыты көрсетіледі';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours ашылды';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Тағы $count рет басу қалды',
      one: 'Тағы $count рет басу қалды',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Тағы $count рет түрту қалды',
      one: 'Тағы $count рет түрту қалды',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Ойнату';

  @override
  String get afterHoursLeaderboards => 'Көшбасшылар тақтасы';

  @override
  String get afterHoursTop3 => 'Үздік 3';

  @override
  String afterHoursScoresFrom(String server) {
    return '$server серверінің ұпайлары';
  }

  @override
  String get afterHoursScoresOnDevice => 'Осы құрылғыдағы ұпайлар';

  @override
  String get afterHoursGameOver => 'Ойын аяқталды';

  @override
  String afterHoursNewRank(int rank) {
    return 'Тақтада жаңа #$rank орын';
  }

  @override
  String get afterHoursPlayAgain => 'Қайта ойнау';

  @override
  String get afterHoursBackToArcade => 'Аркадаға қайту';

  @override
  String get afterHoursArcade => 'Аркада';

  @override
  String get afterHoursLandscapeNote =>
      'Ойын кезінде экран көлденең қалыпқа бұрылады';

  @override
  String get afterHoursTouch => 'Сенсор';

  @override
  String get afterHoursNewTag => 'ЖАҢА';

  @override
  String get afterHoursNoScores => 'Әзірге ұпай жоқ';

  @override
  String get afterHoursPerfect => 'МІНСІЗ';

  @override
  String get afterHoursBoxSet => 'ТОПТАМА';

  @override
  String get afterHoursBufferRun => 'Буферлік жүгіріс';

  @override
  String get afterHoursBufferRunGenre =>
      'Тартылыс күші ауысатын шексіз жүгіріс';

  @override
  String get afterHoursBufferRunPitch =>
      'Жүктеу экранындағы жүгірушіге ақыры барар жер табылды. Қос секіру мен гравитация оны төбеге аударып түсіреді.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK: секіру, ауада қайта — жақ ауыстыру. Төмен: сырғу. Төбеде Жоғары мен Төмен ауысады.';

  @override
  String get afterHoursBufferRunTouch =>
      'Түртіп секіріңіз, ауада қайта түртіп аударылыңыз. Сырғанау үшін өз жағыңызға сырғытыңыз.';

  @override
  String get afterHoursFastForward => 'Жылдам алға';

  @override
  String get afterHoursFastForwardGenre => 'Үш жолақты жүгіріс';

  @override
  String get afterHoursFastForwardPitch =>
      'Кинотеатр фойесіндегі үш қатар бойымен жылдам жүгіріс. Аласа кедергілерден секіріп өтіңіз, бірақ попкорн арбалары ешкімге жол бермейтінін ұмытпаңыз.';

  @override
  String get afterHoursFastForwardRemote =>
      'Жоғары және Төмен — жолақ ауыстыру. OK — секіру.';

  @override
  String get afterHoursFastForwardTouch =>
      'Жолақты ауыстыру үшін жоғары-төмен сырғытыңыз. Секіру үшін түртіңіз.';

  @override
  String get afterHoursCableCrawl => 'Кабель ирелеңі';

  @override
  String get afterHoursCableCrawlGenre => 'Тордағы жыланша ойын';

  @override
  String get afterHoursCableCrawlPitch =>
      'Теледидар тумбасының артымен HDMI кабелін басқарып, сигналға жалғаңыз. Әрбір сигнал сызығы оны ұзартады.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Көрсеткілер — бұрылу. Кабель ешқашан тоқтамайды.';

  @override
  String get afterHoursCableCrawlTouch => 'Бұрылу үшін сырғытыңыз.';

  @override
  String get afterHoursCaseStack => 'Қорап мұнарасы';

  @override
  String get afterHoursCaseStackGenre => 'Бір түймелі мұнара ойыны';

  @override
  String get afterHoursCaseStackPitch =>
      'Өз кітапханаңыздағы туындылардың Blu-ray қораптарынан сөре биіктігіндей мұнара тұрғызыңыз. Жиектен шығып тұрған бөлігі кесіліп қалады, сондықтан дәл үстіне түсіріңіз.';

  @override
  String get afterHoursCaseStackRemote => 'OK қорапты түсіреді.';

  @override
  String get afterHoursCaseStackTouch =>
      'Түсіру үшін кез келген жерді түртіңіз.';

  @override
  String get afterHoursPixelPurge => 'Пиксель тазалау';

  @override
  String get afterHoursPixelPurgeGenre => 'Қалақшалы кірпіш қиратқыш';

  @override
  String get afterHoursPixelPurgePitch =>
      'Сапасыз кодтаудан кескін төртбұрышты ақауларға толып кетті, олар секунд сайын төмен жылжиды. Ақаулар жетіп үлгермей тұрып тазалау үшін ойнату түймесін жылжыту жолағынан серпіп қайтарыңыз.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Солға/Оңға жылжыту жолағын қозғалтады. Доп өзі ұшады.';

  @override
  String get afterHoursPixelPurgeTouch => 'Жылжыту жолағын сүйреп қозғалтыңыз.';

  @override
  String get afterHoursHowToPlay => 'Қалай ойнауға болады';

  @override
  String get afterHoursStart => 'Басталуы';

  @override
  String get afterHoursBackToGame => 'Ойынға оралу';

  @override
  String get afterHoursEnemies => 'Жаулар';

  @override
  String get afterHoursObstacles => 'Кедергілер';

  @override
  String get afterHoursPowerups => 'Күшейткіштер';

  @override
  String get afterHoursCastShieldLine => 'Бір соққыдан қорғайтын қалқан.';

  @override
  String get afterHoursCastPointsLine => 'Әрқайсысы 25 ұпай.';

  @override
  String get afterHoursCastLagBat => 'Іркіліс жарқанаты';

  @override
  String get afterHoursCastLagBatLine =>
      'Бас деңгейімен шүйлігеді. Астымен сырғып өтіңіз.';

  @override
  String get afterHoursCastGremlin => 'Шуыл гремлині';

  @override
  String get afterHoursCastGremlinLine =>
      'Еден не төбемен секіріп келеді. Секіріп өтіңіз.';

  @override
  String get afterHoursCastCable => 'Кабель орамы';

  @override
  String get afterHoursCastCableLine =>
      'Еден не төбеде аласа жатыр. Секіріп өтіңіз.';

  @override
  String get afterHoursCastBanner => 'Буферлеу баннері';

  @override
  String get afterHoursCastBannerLine =>
      'Белгі астынан сырғыңыз. Оның бағанасы арғы жақта қабырға.';

  @override
  String get afterHoursCastSkipIntro => 'Кіріспені өткізіп жіберу';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Бәрін қирататын үш секундтық серпін.';

  @override
  String get afterHoursCastPopcorn => 'Попкорн';

  @override
  String get afterHoursCastRollingReel => 'Босаған катушка';

  @override
  String get afterHoursCastRollingReelLine =>
      'Жолақта сізден жылдам домалайды. Секіріп өтіңіз.';

  @override
  String get afterHoursCastUsher => 'Зал бақылаушысы';

  @override
  String get afterHoursCastUsherLine =>
      'Қарсы жүріп, жолағын бір рет ауыстырады.';

  @override
  String get afterHoursCastVelvetRope => 'Барқыт арқан';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Аласа. Секіріп өтіңіз немесе жолақ ауыстырыңыз.';

  @override
  String get afterHoursCastPopcornCart => 'Попкорн арбасы';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Секіруге тым биік. Жолақты ауыстырыңыз.';

  @override
  String get afterHoursCastFrontRowPass => 'Алдыңғы қатар билеті';

  @override
  String get afterHoursCastMagnet => 'Магнит';

  @override
  String get afterHoursCastMagnetLine =>
      'Сегіз секунд бойы барлық жолақтағы билеттерді тартады.';

  @override
  String get afterHoursCastTicket => 'Билет';

  @override
  String get afterHoursCastBug => 'Бөгеуіл қоңызы';

  @override
  String get afterHoursCastBugLine => 'Кездейсоқ кезіп жүреді.';

  @override
  String get afterHoursCastTangle => 'Шырмалған сым';

  @override
  String get afterHoursCastTangleLine => 'Қосқышыңызды баяу қуады.';

  @override
  String get afterHoursCastStatic => 'Тұрақты';

  @override
  String get afterHoursCastStaticLine =>
      'Сөнген ұяшық. Әр үшінші сигналда біреуі шығады.';

  @override
  String get afterHoursCastBrick => 'Қуат блогы';

  @override
  String get afterHoursCastBrickLine => 'Әр бесінші сигналда 2×2 блок шығады.';

  @override
  String get afterHoursCastGhost => 'Елес';

  @override
  String get afterHoursCastGhostLine =>
      'Бес секунд бойы жиектен басқа бәрінен өтуге болады.';

  @override
  String get afterHoursCastSnip => 'Қию';

  @override
  String get afterHoursCastSnipLine =>
      'Кабельді қақ бөліп, қосымша ұпай береді.';

  @override
  String get afterHoursCastSignal => 'Сигнал';

  @override
  String get afterHoursCastSignalLine => 'Ұпай және тағы екі буын.';

  @override
  String get afterHoursCastShelfCat => 'Сөредегі мысық';

  @override
  String get afterHoursCastShelfCatLine =>
      'Келген қорапты қағып, оны тезірек сырғытады.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray қорабы';

  @override
  String get afterHoursCastBluCaseLine =>
      'Кітапханаңыздағы туынды. Артық шеті қиылады.';

  @override
  String get afterHoursCastSteelbook => 'Металл қорап';

  @override
  String get afterHoursCastSteelbookLine =>
      'Әр оныншы қорап. Әлдеқайда жылдам сырғиды.';

  @override
  String get afterHoursCastPerfect => 'Дәл түсіру';

  @override
  String get afterHoursCastPerfectLine =>
      'Дәл үстіне түсірсеңіз, баған сәл кеңейеді.';

  @override
  String get afterHoursCastBoxSet => 'Диск жинағы';

  @override
  String get afterHoursCastBoxSetLine =>
      'Үш рет қатарынан дәл түсірсеңіз, баған едәуір кеңейеді.';

  @override
  String get afterHoursCastDeadPixel => 'Өлі пиксель';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Жойылған блоктан түседі. Ұстасаңыз, сырғытпа кішірейеді.';

  @override
  String get afterHoursCastMacroblock => 'Макроблок';

  @override
  String get afterHoursCastMacroblockLine => 'Бір соққыдан жойылады.';

  @override
  String get afterHoursCastKeyframe => 'Тірек кадр';

  @override
  String get afterHoursCastKeyframeLine =>
      'Үш соққыдан жойылып, күшейткіш түсіреді.';

  @override
  String get afterHoursCastHdrLine =>
      'Сегіз секундқа сырғытпа екі есе кеңейеді.';

  @override
  String get afterHoursCastBufferNet => 'Буфер';

  @override
  String get afterHoursCastBufferNetLine =>
      'Сырғытпа астында бір рет құтқаратын тор.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Түртіп секіріңіз, ауада қайта түртіп аударылыңыз. Өз жағыңызға сырғытып сырғанаңыз.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Солға және Оңға сырғытпаны жылжытады.';

  @override
  String get remoteMediaNotificationTitle => 'Қашықтан ойнату хабарламасы';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Басқа құрылғыда қараған кезде жүйелік медиа басқару түймелерін көрсету';

  @override
  String get remoteActivityWatching => 'Moonfin қолданбасында қаралуда';

  @override
  String get remoteActivityListening => 'Moonfin қолданбасында тыңдалуда';

  @override
  String get clickpadSeeking => 'Clickpad арқылы жылжытуға рұқсат ету';

  @override
  String get clickpadSeekingDescription =>
      'Солға, Оңға түймелері мен сенсорлық тақта сырғытулары қашан жылжыта алатынын анықтайды. Әйтпесе, бірінші басу тек басқару элементтерін ашады.';

  @override
  String get clickpadSeekingControlsVisible => 'Басқару элементтері көрінгенде';

  @override
  String get clickpadSeekingPausedOnly => 'Тек кідіртілген кезде';

  @override
  String get topNavbarStyle => 'Жоғарғы панель стилі';

  @override
  String get topNavbarStyleClassic => 'Классикалық';

  @override
  String get topNavbarStyleTabline => 'Сызықты';

  @override
  String get topNavbarStyleAtlas => 'Атлас';

  @override
  String get topNavbarStyleClassicHint => 'Стандартты панель';

  @override
  String get topNavbarStyleTablineHint =>
      'Жақтаусыз, асты сызылған мәтіндік қойындылар';

  @override
  String get topNavbarStyleAtlasHint =>
      'Қойындылар таңбашалары мен суреттері бар панельді ашады';

  @override
  String get sidebarStyle => 'Бүйірлік панель стилі';

  @override
  String get sidebarStyleClassic => 'Классикалық';

  @override
  String get sidebarStyleReel => 'Айналма';

  @override
  String get sidebarStyleMosaic => 'Мозаика';

  @override
  String get sidebarStyleClassicHint => 'Стандартты бүйірлік панель';

  @override
  String get sidebarStyleReelHint => 'Бөлімдер арасында айналатын дөңгелек';

  @override
  String get sidebarStyleMosaicHint =>
      'Кітапхана суреттері бар тақтайшалар панелі';

  @override
  String navContinueIn(String section) {
    return '«$section» бөлімінде жалғастыру';
  }

  @override
  String navFeatured(String title) {
    return 'Ұсынылған: $title';
  }

  @override
  String get navOpenMenu => 'Мәзірді ашу';

  @override
  String get navReelSwipeHint =>
      'Айналдыру үшін сырғытыңыз, өту үшін ортасын түртіңіз';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Сізге $genres ұнайтындықтан';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Қарағаныңызға байланысты';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return '«$title» туындысын қарағаныңызға байланысты';
  }

  @override
  String get siloSectionForYou => 'Сізге арналған';

  @override
  String get siloSectionHiddenGems => 'Жасырын жауһарлар';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Кітапханаңыздағы рейтингі жоғары туындылар';

  @override
  String get siloSectionNextInYourSeries => 'Сериалдарыңыздың жалғасы';

  @override
  String get siloSectionPickedFromYourHistory =>
      'Қарау тарихыңыз бойынша таңдалған';

  @override
  String get siloSectionPopularOnServer => 'Осы серверде танымал';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Сізге ұқсас профильдер ұнатқан';

  @override
  String get siloSectionRandomPicks => 'Кездейсоқ таңдау';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Жақында қосылған аудиокітаптар';

  @override
  String get siloSectionRecentlyAddedEbooks =>
      'Жақында қосылған электронды кітаптар';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return '$library кітапханасына жақында қосылғандар';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Жақында қосылған манга';

  @override
  String get siloSectionRecentlyAddedMovies => 'Жақында қосылған фильмдер';

  @override
  String get siloSectionRecentlyAddedTv => 'Жақында қосылған сериалдар';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Жақында шыққан аудиокітаптар';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'Жақында шыққан электронды кітаптар';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return '$library кітапханасында жақында шыққан бөлімдер';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return '$library кітапханасында жақында шыққандар';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Жақында шыққан манга';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Жақында шыққан фильмдер';

  @override
  String get siloSectionRecommendedForYou => 'Сізге ұсынылады';

  @override
  String get siloSectionReturningShows => 'Оралған сериалдар';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Рождество классикасы';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Рождество комедиялары';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Отбасылық Рождество';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Рождество таңдаулылары';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark Рождествосы';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Рождестволық романтикалық комедиялар';

  @override
  String get siloSectionSeasonalEasterFaith => 'Пасха хикаялары';

  @override
  String get siloSectionSeasonalEasterFamily => 'Пасха фильмдері';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Отбасылық таңдаулылар';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Отбасылық кино кеші';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Анимациялық Хэллоуин';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Отбасылық Хэллоуин';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Хэллоуин таңдаулылары';

  @override
  String get siloSectionSeasonalHalloweenHorror =>
      'Хэллоуин қорқынышты фильмдері';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Хэллоуин сериалдары';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Жаңа жылдық фильмдер';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Сенбі таңының мультфильмдері';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Сенбі таңының таңдаулылары';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90-жылдардың сенбі таңы';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Ирландия киносы';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Ирландия сериалдары';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Жазғы блокбастерлер';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Классикалық жазғы фильмдер';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Жазғы сағыныш';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Алғыс айту күніне арналған фильмдер';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Көңіл көтеретін таңдаулылар';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Валентин күнінің таңдаулылары';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Классикалық махаббат хикаялары';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'Романтикалық драмалар';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Валентин күнінің романтикалық комедиялары';

  @override
  String get siloSectionSeasonalPicks => 'Маусымдық таңдау';

  @override
  String siloSectionTopGenre(String genre) {
    return '$genre жанрындағы үздіктер';
  }

  @override
  String get siloSectionTopPicksToday => 'Бүгінгі үздік ұсыныстар';

  @override
  String get siloSectionTopRated => 'Рейтингі жоғары';

  @override
  String get siloSectionTopRatedMovies => 'Жоғары рейтингті фильмдер';

  @override
  String get siloSectionTopRatedTv => 'Жоғары рейтингті сериалдар';

  @override
  String get siloSectionTrendingOnServer => 'Сервердегі трендтер';

  @override
  String get siloSectionTrendingThisWeek => 'Осы аптадағы трендтер';

  @override
  String get recordingsScopeMine => 'Менікі';

  @override
  String get recordingsScopeEveryone => 'Барлығы';

  @override
  String get myRecordings => 'Менің жазбаларым';

  @override
  String get myRecordingsEmpty =>
      'Сіз жоспарлаған жазбалар осы жерде көрсетіледі.';

  @override
  String get addToMyRecordings => 'Менің жазбаларыма қосу';

  @override
  String get addedToMyRecordings => 'Менің жазбаларыма қосылды';

  @override
  String get addSeriesToMyRecordings => 'Сериалды менің жазбаларыма қосу';

  @override
  String ownerRecordingOne(String name) {
    return '$name мұны жазуда';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first және $second мұны жазуда';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Басқа $count пайдаланушы мұны жазып алуда',
      one: 'Басқа $count пайдаланушы мұны жазып алуда',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return 'Мұны сондай-ақ $name күтіп отыр';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return 'Мұны сондай-ақ $first және $second күтіп отыр';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Басқа $count пайдаланушы да мұны күтуде',
      one: 'Басқа $count пайдаланушы да мұны күтуде',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'Бұл жазба $name пайдаланушысының «Менің жазбаларым» бөлімінде де бар. Бас тартсаңыз, жазу барлығы үшін тоқтайды.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'Бұл жазба $first және $second пайдаланушыларының «Менің жазбаларым» бөлімінде де бар. Бас тартсаңыз, жазу барлығы үшін тоқтайды.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Бұл басқа $count пайдаланушының «Менің жазбаларым» тізімінде де бар. Бас тартсаңыз, жазба барлығы үшін тоқтатылады.',
      one:
          'Бұл басқа $count пайдаланушының «Менің жазбаларым» тізімінде де бар. Бас тартсаңыз, жазба барлығы үшін тоқтатылады.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return 'Бұл $name пайдаланушысының «Менің жазбаларым» тізімінде де бар. Жойсаңыз, жазба барлығы үшін алып тасталады.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return 'Бұл $first және $second пайдаланушыларының «Менің жазбаларым» тізімінде де бар. Жойсаңыз, жазба барлығы үшін алып тасталады.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Бұл басқа $count пайдаланушының «Менің жазбаларым» тізімінде де бар. Жойсаңыз, ол барлығынан алып тасталады.',
      one:
          'Бұл басқа $count пайдаланушының «Менің жазбаларым» тізімінде де бар. Жойсаңыз, ол барлығынан алып тасталады.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Сақтау';

  @override
  String get sharedCancelForEveryone => 'Барлығы үшін болдырмау';

  @override
  String get sharedDeleteForEveryone => 'Барлығы үшін жою';

  @override
  String get sharedSeriesChange =>
      'Басқа пайдаланушылар да бұл сериалды жазады. Өзгерістер барлығына қолданылады.';

  @override
  String get sharedKeepAsIs => 'Өзгеріссіз қалдыру';

  @override
  String get sharedChangeForEveryone => 'Барлығы үшін өзгерту';

  @override
  String get showOriginalTitle => 'Түпнұсқа атауын көрсету';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Түпнұсқа атауы жергілікті атауынан ерекшеленсе, оны мәліметтер беттерінде көрсету';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Түпнұсқа атауы жергілікті атауынан ерекшеленсе, оны кітапхана элементтерінде көрсету';

  @override
  String get originalTitleModeOff => 'Өшірулі';

  @override
  String get originalTitleModeReplace => 'Түпнұсқа атауын көрсету';

  @override
  String get originalTitleModeSubtitle => 'Қосымша атау ретінде көрсету';

  @override
  String get originalTitleModeParentheses => 'Жақша ішінде көрсету';

  @override
  String get readerLayoutSingle => 'Бір бет';

  @override
  String get readerLayoutTwoPage => 'Екі бет';

  @override
  String get readerLayoutVertical => 'Тік';

  @override
  String get readerRightToLeft => 'Оңнан солға (манга)';

  @override
  String get readerLeftToRight => 'Солдан оңға';

  @override
  String get readerThumbnails => 'Нобайлар';

  @override
  String get readerHighlight => 'Ерекшелеу';

  @override
  String get readerHighlightSaved => 'Ерекшеленген үзінді сақталды';

  @override
  String get readerTextSelected => 'Мәтін таңдалды';

  @override
  String get readerSearchInDocument => 'Құжаттан іздеу';

  @override
  String get readerContents => 'Мазмұны';

  @override
  String get readerHighlights => 'Ерекшеленгендер';

  @override
  String get readerNoHighlights => 'Әзірге ерекшеленген мәтін жоқ';

  @override
  String get readerSettings => 'Оқу баптаулары';

  @override
  String get readerThemeOriginal => 'Түпнұсқа';

  @override
  String get readerThemePaper => 'Қағаз';

  @override
  String get readerThemeQuiet => 'Тыныш';

  @override
  String get readerThemeCalm => 'Тыныш';

  @override
  String get readerThemeNight => 'Түн';

  @override
  String get readerFontSystem => 'Жүйелік';

  @override
  String get readerFontSerif => 'Кертікті';

  @override
  String get readerFontSans => 'Кертіксіз';

  @override
  String get readerFontMono => 'Моно';

  @override
  String get readerJustify => 'Ені бойынша туралау';

  @override
  String get readerBold => 'Қалың';

  @override
  String get readerScroll => 'Айналдыру';

  @override
  String get readerInvertColors => 'Түстерді терістеу';

  @override
  String get readerMarkRead => 'Оқылды деп белгілеу';

  @override
  String get readerReload => 'Қайта жүктеу';

  @override
  String get readerFontBook => 'Кітап';

  @override
  String get readerLinkFailed => 'Бұл сілтемені ашу мүмкін болмады';

  @override
  String get readerFitPage => 'Бетті сыйғызу';

  @override
  String get readerFitWidth => 'Ені бойынша сыйғызу';

  @override
  String get readerFitHeight => 'Биіктігі бойынша сыйғызу';

  @override
  String get readerZoom => 'Үлкейту';

  @override
  String get readerReadNextIssue => 'Келесі шығарылымды оқу';

  @override
  String get readerPdfWrongPassword => 'Бұл құпия сөз осы PDF файлын ашпайды';

  @override
  String get shufflePickBadge => 'ТАҢДАУҒА КӨМЕК';

  @override
  String shufflePickProgress(int current, int total) {
    return '$current-сұрақ (барлығы $total)';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current/$total';
  }

  @override
  String get shufflePickYourAnswers => 'ЖАУАПТАРЫҢЫЗ';

  @override
  String get shufflePickChange => 'Өзгерту';

  @override
  String shufflePickQuestionCaption(int number) {
    return '$number-СҰРАҚ';
  }

  @override
  String get shufflePickTypeTitle => 'Фильм бе, сериал ма?';

  @override
  String get shufflePickTypeSub =>
      'Біреуін таңдаңыз немесе кез келгенін қалдырыңыз.';

  @override
  String get shufflePickMovie => 'Фильм';

  @override
  String get shufflePickShow => 'Сериал';

  @override
  String get shufflePickEither => 'Кез келгені';

  @override
  String get shufflePickAnythingGoes => 'Бәрі де жарайды';

  @override
  String get shufflePickMovieOrShow => 'Фильм не сериал';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString фильм',
      one: '$countString фильм',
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
      other: '$countString сериал',
      one: '$countString сериал',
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
      other: '$countString туынды',
      one: '$countString туынды',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Қай кітапхана?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Тек фильмдері бар кітапханалар көрсетілген.';

  @override
  String get shufflePickLibrarySubShows =>
      'Тек сериалдары бар кітапханалар көрсетілген.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Тек фильмдері немесе сериалдары бар кітапханалар көрсетілген.';

  @override
  String get shufflePickAllLibraries => 'Барлық кітапханалар';

  @override
  String get shufflePickGenreTitle => 'Белгілі бір жанр қалайсыз ба?';

  @override
  String get shufflePickGenreSub => 'Біреуін таңдаңыз немесе ашық қалдырыңыз.';

  @override
  String get shufflePickAnyGenre => 'Кез келген жанр';

  @override
  String get shufflePickTimeTitle => 'Қанша уақытыңыз бар?';

  @override
  String get shufflePickTimeSub =>
      'Тек осы уақытқа сыятын фильмдерді таңдаймыз.';

  @override
  String get shufflePickTimeShort => '90 минуттан аз';

  @override
  String get shufflePickTimeShortHint => 'Қысқа ғана';

  @override
  String get shufflePickTimeNormal => '2 сағат шамасында';

  @override
  String get shufflePickTimeNormalHint => 'Қалыпты кино кеші';

  @override
  String get shufflePickTimeLong => 'Ауқымды фильм';

  @override
  String get shufflePickTimeLongHint => 'Ұзақ болса да жарайды';

  @override
  String get shufflePickDoesntMatter => 'Маңызды емес';

  @override
  String get shufflePickAnyLength => 'Кез келген ұзақтық';

  @override
  String get shufflePickSeenTitle => 'Бұрын қарағансыз ба?';

  @override
  String get shufflePickSeenSub =>
      'Жаңасын таңдаңыз немесе бұрыннан ұнайтын туындыны қайта қараңыз.';

  @override
  String get shufflePickSomethingNew => 'Жаңасы';

  @override
  String get shufflePickSomethingNewHint => 'Әлі қаралмаған';

  @override
  String get shufflePickRewatch => 'Қайта қарау';

  @override
  String get shufflePickRewatchHint => 'Бұрыннан сүйікті';

  @override
  String get shufflePickSeenOrNot => 'Қаралған не қаралмаған';

  @override
  String get shufflePickProgressTitle =>
      'Жаңасын бастайсыз ба, әлде қарауды жалғастырасыз ба?';

  @override
  String get shufflePickProgressSub =>
      'Жаңа сериал бастаңыз немесе бастағаныңызды жалғастырыңыз.';

  @override
  String get shufflePickStartNew => 'Жаңасын бастау';

  @override
  String get shufflePickStartNewHint => 'Бастамаған сериалдарыңыз';

  @override
  String get shufflePickKeepWatching => 'Қарауды жалғастыру';

  @override
  String get shufflePickKeepWatchingHint => 'Тоқтаған жерден жалғастыру';

  @override
  String get shufflePickNewOrStarted => 'Жаңа не басталған';

  @override
  String get shufflePickSurprise => 'Кездейсоқ таңдау';

  @override
  String get shufflePickPicked => 'СІЗ ҮШІН ТАҢДАЛДЫ';

  @override
  String get shufflePickClosest => 'ЕҢ ЖАҚЫН СӘЙКЕСТІК';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Барлық жауапқа сәйкес келетін ештеңе табылмады, сондықтан бұл таңдауда $answers бойынша жауаптарыңыз ескерілмеді.',
      one:
          'Барлық жауапқа сәйкес келетін ештеңе табылмады, сондықтан бұл таңдауда $answers бойынша жауабыңыз ескерілмеді.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'бұрын қаралғаны';

  @override
  String get shufflePickRelaxProgress => 'жаңа не басталғаны';

  @override
  String get shufflePickRelaxTime => 'ұзақтық';

  @override
  String get shufflePickRelaxGenre => 'жанр';

  @override
  String get shufflePickRelaxLibrary => 'кітапхана';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first және $second';
  }

  @override
  String get shufflePickMoreInfo => 'Толығырақ';

  @override
  String get shufflePickNotThisOne => 'Бұл емес';

  @override
  String get shufflePickShuffleAgain => 'Қайта араластыру';

  @override
  String get shufflePickStartOver => 'Қайтадан бастау';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$totalString сәйкестіктің $current-нұсқасы',
      one: '$totalString сәйкестіктің $current-нұсқасы',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ТАҒЫ СӘЙКЕС КЕЛЕТІНДЕР';

  @override
  String get shufflePickInProgress => 'Қаралып жатыр';

  @override
  String get shufflePickNothing => 'Таңдайтын ештеңе жоқ';

  @override
  String get shufflePickLoadFailed => 'Серверден жүктеу мүмкін болмады.';

  @override
  String get subtitleSyncTitle => 'Аудиомен синхрондау';

  @override
  String get subtitleSyncAction => 'Синхрондау';

  @override
  String get subtitleSyncReset => 'Уақыт үйлесімін қалпына келтіру';

  @override
  String get subtitleSyncOriginalTiming => 'Бастапқы уақыт үйлесімі';

  @override
  String get subtitleSyncHint =>
      'Сервер аудионы тыңдап, субтитрлерді соған сәйкестендіріп жылжытады. Ұзақ бейнелерде бұл бірнеше минутқа созылуы мүмкін.';

  @override
  String get subtitleSyncQueued => 'Серверді күтуде';

  @override
  String get subtitleSyncAnalyzing => 'Аудионы тыңдауда';

  @override
  String get subtitleSyncMatching => 'Субтитрлерді сәйкестендіруде';

  @override
  String get subtitleSyncAlreadySynced =>
      'Субтитрлер аудиомен онсыз да сәйкес келеді.';

  @override
  String get subtitleSyncNoMatch =>
      'Бұл субтитрлер аудиоға сәйкес келмейді. Олар басқа шығарылымға арналған болуы мүмкін.';

  @override
  String get subtitleSyncNoAudio => 'Сервер бұл бейненің аудиосын оқи алмайды.';

  @override
  String get subtitleSyncUnavailable =>
      'Сервер дәл қазір субтитрлерді синхрондай алмайды. Кейінірек қайта әрекет етіңіз.';

  @override
  String get subtitleSyncChanged =>
      'Синхрондау кезінде субтитрлер өзгеріп кетті. Қайта әрекет етіңіз.';

  @override
  String get subtitleSyncFailed => 'Субтитрлерді синхрондау мүмкін болмады.';

  @override
  String get subtitleSyncResetDone =>
      'Бастапқы уақыт үйлесімі қалпына келтірілді.';

  @override
  String get subtitleSyncError =>
      'Сервердің субтитр синхрондау қызметіне қосылу мүмкін болмады.';

  @override
  String get subtitleSyncForbidden =>
      'Бұл аккаунт субтитрлерді синхрондай алмайды.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Синхрондалды ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Сервер әлі синхрондап жатыр. Жаңа уақыт белгілері субтитрлер келесі рет жүктелгенде көрінеді.';

  @override
  String get favoriteMoviesRow => 'Таңдаулы фильмдер';

  @override
  String get favoriteSeriesRow => 'Таңдаулы сериалдар';

  @override
  String get favoriteEpisodesRow => 'Таңдаулы бөлімдер';

  @override
  String get favoritePeopleRow => 'Таңдаулы адамдар';

  @override
  String get favoriteArtistsRow => 'Таңдаулы орындаушылар';

  @override
  String get favoriteMusicVideosRow => 'Таңдаулы бейнеклиптер';

  @override
  String get favoriteAlbumsRow => 'Таңдаулы альбомдар';

  @override
  String get favoriteSongsRow => 'Таңдаулы әндер';

  @override
  String get imdbListsTitle => 'IMDb тізімдері';

  @override
  String get imdbListsSubtitle => 'IMDb рейтинг қатарларын сұрыптаңыз.';

  @override
  String get tmdbListsTitle => 'TMDB тізімдері';

  @override
  String get tmdbListsSubtitle => 'TMDB рейтинг қатарларын сұрыптаңыз.';

  @override
  String get tmdbListsNeedsKey =>
      'Бұл мүмкіндікті пайдалану үшін Moonbase баптауларында TMDB API кілтін орнату қажет.';

  @override
  String get seerrRowsTitle => 'Seerr қатарлары';

  @override
  String get seerrRowsSubtitle => 'Seerr шолу жолдарын баптаңыз.';

  @override
  String get customRowsTitle => 'Арнаулы жолдар';

  @override
  String get customRowsSubtitle =>
      'КЕҢЕЙТІЛГЕН: Әртүрлі дереккөздерден басты беттің арнаулы қатарларын баптау.';

  @override
  String get mediaTypeBadgesTitle => 'Медиа түрінің белгілері';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Басты беттің сыртқы жолдарындағы карталарда «ФИЛЬМ» / «СЕРИАЛ» белгілерін көрсету';

  @override
  String get refreshCustomRowsTitle => 'Арнаулы қатарларды жаңарту';

  @override
  String get refreshCustomRowsSubtitle =>
      'Арнаулы қатарлар кэшін мәжбүрлі түрде толық жаңарту.';

  @override
  String get refreshCustomRowsProgressTitle => 'Арнаулы қатарлар жаңартылуда';

  @override
  String get refreshCustomRowsProgressBody =>
      'Арнаулы қатарларыңыз бен олардың кэштері жаңартылуда...';

  @override
  String get refreshCustomRowsDone => 'Арнаулы қатарларыңыз жаңартылды.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Арнаулы қатарларды жаңарту сәтсіз аяқталды: $detail';
  }

  @override
  String get rewatchRowTitle => 'Қайта қарау';

  @override
  String get displayRewatchRow => '«Қайта қарау» қатарын көрсету';

  @override
  String get displayRewatchRowSubtitle =>
      'Басты бет бөлімдерінде «Қайта қарау» қатарын көрсету.';

  @override
  String get rewatchSortDescription =>
      'Аяқталған элементтерді сұрыптау әдісін таңдаңыз';

  @override
  String get rewatchSortRecentlyWatched => 'Жақында қаралған';

  @override
  String get rewatchSortRandom => 'Кездейсоқ';

  @override
  String get rewatchIncludeMovies => 'Фильмдерді қосу';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      '«Қайта қарау» қатарында қаралған фильмдерді көрсету';

  @override
  String get rewatchIncludeShows => 'Сериалдарды қосу';

  @override
  String get rewatchIncludeShowsSubtitle =>
      '«Қайта қарау» қатарында қаралған сериалдарды көрсету';

  @override
  String get rewatchIncludeCollections => 'Жинақтарды қосу';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      '«Қайта қарау» қатарында қаралған жинақтарды көрсету';

  @override
  String get homeRowKindCollections => 'Жинақтар жолы';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return '$server серверіндегі жинақтар жолы';
  }

  @override
  String get homeRowKindGenres => 'Жанрлар қатары';

  @override
  String get homeRowKindPlaylists => 'Ойнату тізімдері қатары';

  @override
  String get homeRowKindAudio => 'Аудио қатары';

  @override
  String get stillWatchingPromptDescription =>
      'Қатарынан X бөлімнен кейін «Қарауды жалғастыру» сұрауын көрсету.';

  @override
  String get audioRedetectTitle => 'Қайта анықтап, ұсынылғандарын қолдану';

  @override
  String get audioRedetectSubtitle =>
      'Аудионы қайта анықтап, ұсынылған баптауларды қалпына келтіру.';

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
