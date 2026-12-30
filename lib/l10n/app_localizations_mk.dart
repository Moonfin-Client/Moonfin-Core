// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Macedonian (`mk`).
class AppLocalizationsMk extends AppLocalizations {
  AppLocalizationsMk([String locale = 'mk']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Филер';

  @override
  String get animeMarkerMixed => 'Мешано';

  @override
  String get animeMarkerAnimeCanon => 'Аниме канон';

  @override
  String get animeMarkerMangaCanon => 'Манга канон';

  @override
  String get animeMarkerSubbed => 'Титлувано';

  @override
  String get animeMarkerDubbed => 'Дублирано';

  @override
  String get animeMarkerSubbedAndDubbed => 'Титлувано/Дублирано';

  @override
  String get animeMarkerSubbedShort => 'Титл';

  @override
  String get animeMarkerDubbedShort => 'Дубл';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Титл/Дубл';

  @override
  String get animeMarkerPending => 'Во очекување';

  @override
  String get animeMarkerRecap => 'Резиме';

  @override
  String get interfaceLanguage => 'Јазик на интерфејсот';

  @override
  String get systemLanguageDefault => 'Системски стандард';

  @override
  String get signIn => 'Пријавете се';

  @override
  String get signingIn => 'Пријавување...';

  @override
  String get empty => 'Празно';

  @override
  String connectingToServer(String serverName) {
    return 'Поврзување со $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Лозинка';

  @override
  String get username => 'Корисничко име';

  @override
  String get email => 'Е-пошта';

  @override
  String get quickConnectInstruction =>
      'Внесете го овој код на веб-таблата на вашиот сервер:';

  @override
  String get quickConnectScanHint =>
      'Или скенирајте го ова со телефон пријавен на вашиот сервер';

  @override
  String get quickConnectTapOrScanHint =>
      'Допрете за да одобрите во прелистувачот или скенирајте го кодот со друг уред';

  @override
  String get timesUpTitle => 'Времето истече';

  @override
  String get timesUpMessage => 'Оваа сметка моментално не е достапна.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Сметката на $name моментално не е достапна.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Повторно достапно за $minutes минути',
      one: 'Повторно достапно за $minutes минута',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Можете повторно да ја користите денес во $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Можете повторно да ја користите утре во $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Можете повторно да ја користите во $day во $time.';
  }

  @override
  String get waitingForAuthorization => 'Се чека овластување...';

  @override
  String get back => 'Назад';

  @override
  String get serverUnavailable => 'Серверот е недостапен';

  @override
  String get loginFailed => 'Најавата не успеа';

  @override
  String get loginForbidden =>
      'Моментално не може да се пријавите со оваа сметка. Можеби е надвор од дозволеното време, заклучена или оневозможена. Обидете се повторно подоцна или обратете се до администраторот.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect е недостапен: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect е недостапен ($status): $detail';
  }

  @override
  String get whosWatching => 'Кој гледа?';

  @override
  String get signedInOnThisDevice => 'Пријавени на овој уред';

  @override
  String get pinRequired => 'Потребен е PIN';

  @override
  String get passwordRequired => 'Потребна е лозинка';

  @override
  String continueAsUser(String name) {
    return 'Продолжете како $name';
  }

  @override
  String switchToUser(String name) {
    return 'Префрлете се на $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Пријавени сте како $user на $server';
  }

  @override
  String get accountActive => 'Активен';

  @override
  String get profilePictureChange => 'Променете слика';

  @override
  String get profilePictureRemove => 'Отстранете слика';

  @override
  String get profilePictureEditHint => 'Променете ја сликата на профилот';

  @override
  String profilePictureUnsupported(String server) {
    return 'Оваа слика не може да се користи како слика на профилот на $server';
  }

  @override
  String get profilePictureFailed => 'Не можеше да се ажурира профилната слика';

  @override
  String get avatarPickerTitle => 'Изберете аватар';

  @override
  String get avatarPickerSubtitle =>
      'Ова ќе стане вашата слика на профилот на овој сервер.';

  @override
  String get avatarPickerPeople => 'Луѓе';

  @override
  String get avatarPickerAnimals => 'Животни';

  @override
  String get avatarPickerUse => 'Користете го овој аватар';

  @override
  String get avatarPickerUpdated => 'Профилната слика е ажурирана';

  @override
  String get avatarPickerUploadPhoto => 'Прикачете фотографија';

  @override
  String get avatarPickerNow => 'Сега';

  @override
  String get avatarPickerNew => 'Нов';

  @override
  String get avatarPickerYourPicture => 'Вашата тековна слика';

  @override
  String get avatarPickerKeepCurrent => 'Задржете ја тековната слика';

  @override
  String get addUser => 'Додај корисник';

  @override
  String get selectServer => 'Изберете Сервер';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin верзија $version';
  }

  @override
  String get savedServers => 'Зачувани сервери';

  @override
  String get discoveredServers => 'Откриени сервери';

  @override
  String get noneFound => 'Никој не е пронајден';

  @override
  String get unableToConnectToServer => 'Не може да се поврзе со серверот';

  @override
  String get addServer => 'Додадете сервер';

  @override
  String get embyConnect => 'Emby Поврзете се';

  @override
  String get removeServer => 'Отстранете го серверот';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Да се отстрани „$serverName“ од вашите сервери?';
  }

  @override
  String get cancel => 'Откажи';

  @override
  String get remove => 'Отстрани';

  @override
  String get connectToServer => 'Поврзете се со серверот';

  @override
  String get serverAddress => 'Адреса на серверот';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Поврзете се';

  @override
  String get secureStorageUnavailable => 'Безбедното складирање е недостапно';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin не можеше да пристапи до вашиот системски приклучок. Најавувањето може да продолжи, но сигурното складирање на токени може да биде недостапно додека не се отклучи приклучокот за клучеви.';

  @override
  String get ok => 'Во ред';

  @override
  String get settingsAppearanceTheme => 'Тема на апликацијата';

  @override
  String get detailScreenStyle => 'Стил на екранот со детали';

  @override
  String get detailScreenStyleSubtitle =>
      'Класичен е оригиналниот центриран распоред на Moonfin. Модерен е адаптивен кинематографски распоред.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Се користи за музика, книги и плејлисти додека е вклучен распоредот на $themeName';
  }

  @override
  String get detailScreenStyleMoonfin => 'Класичен';

  @override
  String get detailScreenStyleModern => 'Модерен';

  @override
  String get detailScreenStyleSpotlight => 'Во фокус';

  @override
  String get spotlightMoreActions => 'Повеќе дејства';

  @override
  String get spotlightCastCrewStudios => 'Улоги, екипа и студија';

  @override
  String get spotlightChaptersExtras => 'Поглавја и додатоци';

  @override
  String get spotlightFileDetails => 'Детали за датотеката';

  @override
  String get spotlightSimilarRecommendations => 'Слични и препораки';

  @override
  String get spotlightSeasonsEpisodes => 'Сезони и епизоди';

  @override
  String get spotlightMoreEpisodes => 'Повеќе епизоди';

  @override
  String get spotlightFilmography => 'Филмографија';

  @override
  String get spotlightCollectionsCard => 'Колекции';

  @override
  String get spotlightPlaylistOrder => 'Редослед на плејлистата';

  @override
  String get spotlightMoviesAndShows => 'Филмови и серии';

  @override
  String get spotlightSimilarSeerr => 'Слични (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Препораки (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лица',
      one: '$count лице',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count факти',
      one: '$count факт',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ознаки',
      one: '$count ознака',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count студија',
      one: '$count студио',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поглавја',
      one: '$count поглавје',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count додатоци',
      one: '$count додаток',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сезони',
      one: '$count сезона',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епизоди',
      one: '$count епизода',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count филма',
      one: '$count филм',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count серии',
      one: '$count серија',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count песни',
      one: '$count песна',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ставки',
      one: '$count ставка',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count албума',
      one: '$count албум',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count колекции',
      one: '$count колекција',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count наслова',
      one: '$count наслов',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Минималистички';

  @override
  String get detailScreenStyleStage => 'Сцена';

  @override
  String get detailScreenStylePremiere => 'Премиера';

  @override
  String get detailScreenStyleQuickLook => 'Брз преглед';

  @override
  String get detailScreenStyleFrost => 'Мраз';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Отворете ја целата страница';

  @override
  String get quickLookBackToClose => 'Назад за затворање';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played од $total';
  }

  @override
  String get expandedTabs => 'Проширени јазичиња';

  @override
  String get expandedTabsSubtitle =>
      'Автоматски прикажувај ја содржината на јазичињата при прегледување. Исклучете за рачно отворање и затворање на секое јазиче.';

  @override
  String get showTechnicalDetails => 'Прикажи технички детали?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Прикажувај кодек, резолуција и информации за стримот во резимето на банерот';

  @override
  String get detailShowFullDate => 'Прикажете целосен датум';

  @override
  String get detailShowFullDateSubtitle =>
      'Прикажете го целосниот датум на издавање или емитување наместо само годината на страниците со детали';

  @override
  String get recommendationSystem => 'Систем за препораки';

  @override
  String get recommendationSystemSubtitle =>
      'Користете го алгоритамот Moonfin Recommends за локалната библиотека или онлајн метриките за сличност на TMDb. Забелешка: онлајн препораките бараат интеграција со Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Серверот препорачува';

  @override
  String get recommendationSystemTmdb => 'Сличност според TMDb';

  @override
  String get recommendationSystemHybrid => 'Хибриден';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Примени ограничување според родителска оцена?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Ограничи ги предлозите на Moonfin Recommends според родителската оцена на целната содржина';

  @override
  String get interfaceStyle => 'Стил на интерфејсот';

  @override
  String get interfaceStyleSubtitle =>
      'Автоматски се прилагодува на вашиот уред. Изберете Apple или Material за да наметнете изглед.';

  @override
  String get appIcon => 'Икона на апликацијата';

  @override
  String get appIconClassic => 'Класичен';

  @override
  String get appIconDeepSea => 'Длабоко море';

  @override
  String get appIconPearl => 'Бисер';

  @override
  String get appIconAurora => 'Аурора';

  @override
  String get appIconDusk => 'Самрак';

  @override
  String get appIconEmber => 'Жар';

  @override
  String get appIconLagoon => 'Лагуна';

  @override
  String get appIconGilded => 'Позлатена';

  @override
  String get appIconNeon => 'Неон';

  @override
  String get appIconGraphite => 'Графит';

  @override
  String get appIconBlossom => 'Цут';

  @override
  String get appIconStarlight => 'Ѕвездена светлина';

  @override
  String get appIconAndroidCloses =>
      'Moonfin ќе се затвори за да ја промени иконата. Отворете го повторно од новата икона.';

  @override
  String get interfaceStyleAutomatic => 'Автоматски';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Распоред на интерфејсот';

  @override
  String get interfaceLayoutSubtitle =>
      'Заменете го откриениот распоред ако овој уред е погрешно препознаен. Рестартирајте го Moonfin за да стапат промените во сила.';

  @override
  String get interfaceLayoutAutomatic => 'Автоматски';

  @override
  String get interfaceLayoutTv => 'ТВ';

  @override
  String get interfaceLayoutDesktop => 'Десктоп';

  @override
  String get interfaceLayoutPhone => 'Телефон';

  @override
  String get glassQuality => 'Квалитет на стаклото';

  @override
  String get oledMode => 'OLED режим';

  @override
  String get oledModeSubtitle =>
      'Подлабоки црни тонови и побогата графика. Најдобро на OLED екрани.';

  @override
  String get oledModeSubtle => 'Благо';

  @override
  String get oledModeVivid => 'Живописно';

  @override
  String get glassQualitySubtitle =>
      'Автоматски го избира најдобриот стаклен ефект за овој уред. Целосно наметнува вистинско заматување; Намалено користи лесно стакло што штеди GPU.';

  @override
  String get glassQualityAuto => 'Автоматски';

  @override
  String get glassQualityFull => 'Целосно';

  @override
  String get glassQualityReduced => 'Намалено';

  @override
  String get performanceMode => 'Перформанси';

  @override
  String get performanceModeSubtitle =>
      'Автоматски го проценува овој уред и ги ограничува ефектите кај уредите со помалку меморија, така што чува помалку слики во меморијата и ги прикажува трејлерите како статични слики. Целосно стапува во сила при следното стартување.';

  @override
  String get performanceModeAuto => 'Автоматски';

  @override
  String get performanceModeStandard => 'Стандардно';

  @override
  String get performanceModeReduced => 'Намалено';

  @override
  String get rendererMode => 'Рендерер';

  @override
  String get rendererModeSubtitle =>
      'Автоматски користи Impeller на уредите чија графика го извршува непречено, а Skia на сите други. Изберете Skia ако анимациите или видеото не изгледаат добро. Стапува во сила при следното стартување.';

  @override
  String get rendererModeAuto => 'Автоматски';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Исклучено бидејќи перформансите се поставени на „Намалено“ за овој уред';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Префрлете се помеѓу Moonfin и Neon Pulse без да ја рестартирате апликацијата';

  @override
  String get customThemeTitle => 'Прилагодена тема';

  @override
  String get customThemeSubtitle =>
      'Прилагодените теми ги менуваат визуелните елементи низ Moonfin. Изберете една од овие опции според вашиот стил.';

  @override
  String get keyboardStyle => 'Стил на тастатурата';

  @override
  String get keyboardStyleDescription =>
      '„Системска“ ја користи тастатурата на вашиот телевизор. „Класична“ е оригиналната тастатура на Moonfin. „Стаклена“ е заматен панел со поголеми копчиња. „Прицврстена“ го исполнува долниот дел од екранот и го прикажува текстот што го пишувате над копчињата.';

  @override
  String get keyboardStyleNative => 'Системска';

  @override
  String get keyboardStyleClassic => 'Класичен';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => 'Вкотвена';

  @override
  String get keyboardSpace => 'празно место';

  @override
  String get keyboardHoldForAccents => 'задржете за акценти';

  @override
  String get keyboardClose => 'затворете';

  @override
  String get controller => 'Контролер';

  @override
  String get gamepadNavigation => 'Навигација со гејмпад';

  @override
  String get gamepadNavigationDescription =>
      'Дозволете поврзан контролер за игри да го поместува фокусот и да избира ставки';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Моменталниот изглед на Moonfin што сите сте го засакале';

  @override
  String get themeNeonPulse => 'Неонски пулс';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave стајлинг со магента сјај, цијан текст и посилен хромиран контраст';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Стил со течно стакло, подвижна градиентна позадина, заматени површини и акцент во Apple сина';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Ретро пиксел-арт стил со дебела палета, блокови рабови, остри сенки и пикселен фонт';

  @override
  String get embyConnectSignInSubtitle =>
      'Најавете се со вашата сметка на Emby Connect';

  @override
  String get emailOrUsername => 'Е-пошта или корисничко име';

  @override
  String get selectAServer => 'Изберете сервер';

  @override
  String get tryAgain => 'Обидете се повторно';

  @override
  String get noLinkedServers =>
      'Нема сервери поврзани со оваа сметка на Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'Неважечки акредитиви за Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Неважечко корисничко име или лозинка за Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Серверот не поддржува размена на Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Мрежна грешка при контактирање на Emby Connect или избраниот сервер';

  @override
  String get signInWithPlex => 'Пријавете се со Plex';

  @override
  String get plexLinkInstructions =>
      'Одете на plex.tv/link од кој било уред и внесете го овој код';

  @override
  String get plexOpenLink => 'Отворете plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Се чека да го одобрите кодот...';

  @override
  String get plexSignInWithPassword => 'Пријавете се со лозинка';

  @override
  String get plexVerificationCode => 'Код за верификација';

  @override
  String get plexNoServers => 'Не се пронајдени Plex сервери на оваа сметка';

  @override
  String get loadingLinkedServers => 'Се вчитуваат поврзаните сервери...';

  @override
  String get connectingToServerEllipsis => 'Се поврзува со серверот...';

  @override
  String get noReachableAddress => 'Не е наведена достапна адреса';

  @override
  String get invalidServerExchangeResponse =>
      'Неважечки одговор од крајната точка за размена на сервер';

  @override
  String unableToConnectTo(String target) {
    return 'Не може да се поврзе со $target';
  }

  @override
  String get exitApp => 'Излезете од Moonfin?';

  @override
  String get exitAppConfirmation => 'Дали сте сигурни дека сакате да излезете?';

  @override
  String get exit => 'Излезете';

  @override
  String get gameMenu => 'Мени';

  @override
  String get gamePaused => 'Паузирано';

  @override
  String get gameSaveState => 'Зачувај состојба';

  @override
  String get games => 'Игри';

  @override
  String get gameLoadState => 'Вчитај состојба';

  @override
  String get gameFastForward => 'Брзо напред';

  @override
  String get gameOrientation => 'Ориентација при играње';

  @override
  String get gameOrientationSubtitle =>
      'Ориентација на екранот додека играте игри';

  @override
  String get landscape => 'Хоризонтално';

  @override
  String get portrait => 'Вертикално';

  @override
  String get gameEmulatorSettings => 'Поставки на емулаторот';

  @override
  String get gameNoCoreOptions => 'Ова јадро нема прилагодливи опции.';

  @override
  String get gameHoldToOpenMenu => 'Задржете за мени';

  @override
  String get gameKeepPlaying => 'Продолжете со играње';

  @override
  String get gameSaveAndExit => 'Зачувајте и излезете';

  @override
  String get gameExitGame => 'Излезете од играта';

  @override
  String get gameSavingBeforeExit => 'Се зачувува…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Состојбата не можеше да се зачува. Играта продолжува.';

  @override
  String get gamePlaybackUnsupported =>
      'Играњето игри сè уште не е поддржано на овој уред.';

  @override
  String get noHomeRowsLoaded => 'Не можеше да се вчитаат почетни редови';

  @override
  String get noHomeRowsHint =>
      'Обидете се да ги освежите или намалите активните домашни секции.';

  @override
  String get retryHomeRows => 'Обидете се повторно со почетните редови';

  @override
  String get guide => 'Водич';

  @override
  String get recordings => 'Снимки';

  @override
  String get schedule => 'Распоред';

  @override
  String get series => 'Серии';

  @override
  String get noItemsFound => 'Не се пронајдени ставки';

  @override
  String get home => 'Почетна';

  @override
  String get browseAll => 'Прелистајте ги сите';

  @override
  String get genres => 'Жанрови';

  @override
  String get collectionPlaceholder => 'Овде ќе се појават ставки од колекција';

  @override
  String get browseByLetter => 'Прелистајте по писмо';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Прелистувањето по азбучен ред ќе се појави овде';

  @override
  String get suggestions => 'Предлози';

  @override
  String get suggestionsPlaceholder => 'Предложените ставки ќе се појават овде';

  @override
  String get failedToLoadLibraries => 'Не успеа да се вчитаат библиотеките';

  @override
  String get noLibrariesFound => 'Не се пронајдени библиотеки';

  @override
  String get library => 'Библиотека';

  @override
  String get displaySettings => 'Поставки за приказ';

  @override
  String get allGenres => 'Сите жанрови';

  @override
  String get noGenresFound => 'Не се пронајдени жанрови';

  @override
  String failedToLoadFolderError(String error) {
    return 'Неуспешно вчитување на папката: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Оваа папка е празна';

  @override
  String itemCountLabel(int count) {
    return '$count ставки';
  }

  @override
  String get failedToLoadFavorites => 'Не успеа да се вчитаат омилените';

  @override
  String get retry => 'Обидете се повторно';

  @override
  String get noFavoritesYet => 'Сè уште нема омилени';

  @override
  String get favorites => 'Омилени';

  @override
  String totalCountItems(int count) {
    return '$count Ставки';
  }

  @override
  String get continuing => 'Продолжувајќи';

  @override
  String get ended => 'Заврши';

  @override
  String get seriesStatusUnreleased => 'Необјавена';

  @override
  String get sortAndFilter => 'Сортирање и филтрирање';

  @override
  String get type => 'Тип';

  @override
  String get sortBy => 'Подреди по';

  @override
  String get display => 'Приказ';

  @override
  String get imageType => 'Тип на слика';

  @override
  String get posterSize => 'Големина на постер';

  @override
  String get small => 'Мали';

  @override
  String get medium => 'Средно';

  @override
  String get large => 'Големи';

  @override
  String get extraLarge => 'Екстра голем';

  @override
  String get uiScaleGrandparents => 'За баба и дедо';

  @override
  String get uiScaleGreatGrandparents => 'Прабаби и прадедовци';

  @override
  String get scrollDirection => 'Насока на лизгање';

  @override
  String get scrollDirectionVertical => 'Вертикално';

  @override
  String get scrollDirectionHorizontal => 'Хоризонтално';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Жанрови';
  }

  @override
  String get views => 'Прегледи';

  @override
  String get albums => 'Албуми';

  @override
  String get albumArtists => 'Изведувачи на албуми';

  @override
  String get artists => 'Изведувачи';

  @override
  String get bookmarks => 'Обележувачи';

  @override
  String get noSavedBookmarks =>
      'Сè уште нема зачувани обележувачи за овој наслов.';

  @override
  String get openBook => 'Отвори книга';

  @override
  String get chapter => 'Поглавје';

  @override
  String get page => 'Страница';

  @override
  String get bookmark => 'Обележете';

  @override
  String get justNow => 'Само сега';

  @override
  String minutesAgo(int count) {
    return 'пред $countм';
  }

  @override
  String hoursAgo(int count) {
    return 'пред $countч';
  }

  @override
  String daysAgo(int count) {
    return 'пред $countд';
  }

  @override
  String get discoverySubjects => 'Предмети за откривање';

  @override
  String get apply => 'Примени';

  @override
  String get openLink => 'Отворете ја врската';

  @override
  String get scanWithYourPhone => 'Скенирајте со вашиот телефон';

  @override
  String get audiobookGenres => 'Жанрови на аудио книги';

  @override
  String get scrollLeft => 'Скролувајте лево';

  @override
  String get scrollRight => 'Скролувајте десно';

  @override
  String get scrollToTop => 'Вратете се на врвот';

  @override
  String get couldNotLoadGenre => 'Не може да се вчита овој жанр во моментов.';

  @override
  String get continueReading => 'Продолжи со читање';

  @override
  String get savedHighlights => 'Зачувани Определување';

  @override
  String get continueListening => 'Продолжи со слушање';

  @override
  String get listen => 'Слушај';

  @override
  String get resume => 'Продолжи';

  @override
  String get failedToLoadLibrary => 'Не успеа да се вчита библиотеката';

  @override
  String get popularNow => 'Популарно сега';

  @override
  String get savedForLater => 'Зачувано за подоцна';

  @override
  String get topListens => 'Врвни слушања';

  @override
  String get unreadDiscoveries => 'Непрочитани откритија';

  @override
  String get pickUpAgain => 'Подигнете повторно';

  @override
  String get bookHighlightsDescription =>
      'Вашите книги со најважни моменти, омилени или напредок во читањето.';

  @override
  String get handPickedFromLibrary => 'Рачно избрано од вашата библиотека.';

  @override
  String get handPickedFromListeningQueue =>
      'Рачно избрано од редот за слушање.';

  @override
  String get booksWithHighlights =>
      'Книги со најважни моменти, омилени или напредок во читањето.';

  @override
  String get jumpBackNarration =>
      'Скокни назад во нарацијата без да го бараш своето место.';

  @override
  String get unreadBooksReady =>
      'Непрочитаните книги подготвени за следниот мирен час.';

  @override
  String get quickAccessFavorites =>
      'Брз пристап до книгите на кои постојано се враќате.';

  @override
  String get searchAudiobooks => 'Пребарувајте аудио книги';

  @override
  String get searchYourLibrary => 'Пребарајте ја вашата библиотека';

  @override
  String get pickUpStory =>
      'Продолжете со приказната таму каде што сте застанале';

  @override
  String get savedPlacesChapters =>
      'Вашите зачувани места и недовршени поглавја';

  @override
  String authorsCount(int count) {
    return '$count автори';
  }

  @override
  String genresCount(int count) {
    return '$count жанрови';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% завршено';
  }

  @override
  String get readyWhenYouAre => 'Подготвени кога сте';

  @override
  String get details => 'Детали';

  @override
  String get listeningRoom => 'Соба за слушање';

  @override
  String get bookmarksAndProgress => 'Обележувачи и напредок';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count наслови подредени за прегледување ориентирано кон читање.';
  }

  @override
  String get titles => 'Наслови';

  @override
  String get allTitles => 'Сите титули';

  @override
  String get authors => 'Автори';

  @override
  String get browseByAuthor => 'Прелистувајте по автор';

  @override
  String get browseByGenre => 'Прелистувајте по жанр';

  @override
  String get discover => 'Откријте';

  @override
  String get noBookmarkedItems => 'Сè уште нема обележани ставки';

  @override
  String get nothingMatchesSection =>
      'Сè уште ништо не одговара на овој дел. Обидете се со друга картичка или вратете се откако ќе заврши синхронизацијата на библиотеката.';

  @override
  String get audiobooks => 'Аудио книги';

  @override
  String noLabelFound(String label) {
    return 'Не се пронајдени $label';
  }

  @override
  String get folder => 'Папка';

  @override
  String get filters => 'Филтри';

  @override
  String get readingStatus => 'Статус на читање';

  @override
  String get playedStatus => 'Статус на репродукција';

  @override
  String get readStatus => 'Прочитајте';

  @override
  String get watched => 'Гледано';

  @override
  String get unread => 'Непрочитано';

  @override
  String get unwatched => 'Негледано';

  @override
  String get seriesStatus => 'Статус на серијата';

  @override
  String get allLibraries => 'Сите библиотеки';

  @override
  String get books => 'Книги';

  @override
  String get latestBooks => 'Најнови книги';

  @override
  String get latestAudiobooks => 'Најнови аудиокниги';

  @override
  String get latestComics => 'Најнови стрипови';

  @override
  String get comics => 'Стрипови';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книги',
      one: '$count книга',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Книга';

  @override
  String get bookFormatAudiobook => 'Аудиокнига';

  @override
  String get bookFormatComic => 'Стрип';

  @override
  String get noBooksFound => 'Не се пронајдени книги за овој автор.';

  @override
  String get noBooksFoundDescription =>
      'Оваа библиотека сѐ уште не содржи книги, аудиокниги или стрипови.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% прочитано';
  }

  @override
  String bookTimeLeft(String time) {
    return 'уште $time';
  }

  @override
  String get bookHeroRead => 'Читај';

  @override
  String get bookHeroListen => 'Слушај';

  @override
  String get author => 'Автор';

  @override
  String get unknownAuthor => 'Непознат автор';

  @override
  String get uncategorized => 'Некатегоризирано';

  @override
  String get overview => 'Преглед';

  @override
  String get noLibrivoxDescription =>
      'Сè уште нема опис на LibriVox за овој наслов.';

  @override
  String get readers => 'Читатели';

  @override
  String get openLinks => 'Отворете ги врските';

  @override
  String get librivoxPage => 'Страница LibriVox';

  @override
  String get internetArchive => 'Интернет архива';

  @override
  String get rssFeed => 'RSS канал';

  @override
  String get downloadZip => 'Преземете Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count делови';
  }

  @override
  String firstPublished(int year) {
    return 'Првпат објавено $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Сè уште нема достапен преглед од Open Library за овој наслов.';

  @override
  String get subjects => 'Предмети';

  @override
  String get all => 'Сите';

  @override
  String booksCount(int count) {
    return '$count книги';
  }

  @override
  String get couldNotLoadSubject =>
      'Не може да се вчита оваа тема во моментов.';

  @override
  String get audiobookDetails => 'Детали за аудио книга';

  @override
  String authorsCountTitle(int count) {
    return '$count Автори';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аудиокниги',
      one: '$count аудиокнига',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Листа на песни';

  @override
  String get itemListPlaceholder => 'Списокот со ставки ќе се појави овде';

  @override
  String get failedToLoad => 'Не успеа да се вчита';

  @override
  String get delete => 'Избриши';

  @override
  String get save => 'Зачувај';

  @override
  String get moreLikeThis => 'Повеќе како ова';

  @override
  String get castAndCrew => 'Улоги и екипаж';

  @override
  String get collection => 'Колекција';

  @override
  String get episodes => 'Епизоди';

  @override
  String get nextUp => 'Следно Нагоре';

  @override
  String get seasons => 'Сезони';

  @override
  String get chapters => 'Поглавја';

  @override
  String get features => 'Карактеристики';

  @override
  String get movies => 'Филмови';

  @override
  String get musicVideos => 'Музички видеа';

  @override
  String get other => 'Друго';

  @override
  String get discography => 'Дискографија';

  @override
  String get similarArtists => 'Слични уметници';

  @override
  String get tableOfContents => 'Содржина';

  @override
  String get tracklist => 'Листа на песни';

  @override
  String discNumber(int number) {
    return 'Диск $number';
  }

  @override
  String get biography => 'Биографија';

  @override
  String get authorDetails => 'Детали за авторот';

  @override
  String get noOverviewAvailable =>
      'Сè уште нема достапен преглед за овој наслов.';

  @override
  String get noBiographyAvailable => 'Нема достапна биографија за овој автор.';

  @override
  String get unableToLoadAuthorDetails =>
      'Не може да се вчитаат деталите за авторот во моментов.';

  @override
  String published(int year) {
    return 'Објавено $year';
  }

  @override
  String get publicationDateUnknown => 'Непознат датум на објавување';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Сезони',
      one: '$count Сезона',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Завршува во $time';
  }

  @override
  String get items => 'Ставки';

  @override
  String get extras => 'Додатоци';

  @override
  String get additionalParts => 'Дополнителни делови';

  @override
  String get behindTheScenes => 'Зад сцената';

  @override
  String get deletedScenes => 'Избришани сцени';

  @override
  String get featurettes => 'Кратки материјали';

  @override
  String get interviews => 'Интервјуа';

  @override
  String get scenes => 'Сцени';

  @override
  String get shorts => 'Краткометражни филмови';

  @override
  String get trailers => 'Трејлери';

  @override
  String timeRemaining(String time) {
    return 'уште $time';
  }

  @override
  String endsIn(String time) {
    return 'Завршува за $time';
  }

  @override
  String get view => 'Прикажи';

  @override
  String get resumeReading => 'Продолжи со читање';

  @override
  String get read => 'Прочитајте';

  @override
  String resumeFrom(String position) {
    return 'Продолжи од $position';
  }

  @override
  String get play => 'Пушти';

  @override
  String get startOver => 'Започнете одново';

  @override
  String get restart => 'Рестартирајте';

  @override
  String get readOffline => 'Прочитајте Офлајн';

  @override
  String get playOffline => 'Играјте офлајн';

  @override
  String get audio => 'Аудио';

  @override
  String get subtitles => 'Преводи';

  @override
  String get version => 'Верзија';

  @override
  String get cast => 'Емитувај';

  @override
  String get castMembers => 'Емитувај';

  @override
  String get trailer => 'Трејлер';

  @override
  String get finished => 'Завршено';

  @override
  String get favorited => 'Омилени';

  @override
  String get favorite => 'Омилен';

  @override
  String get playlist => 'Плејлиста';

  @override
  String get downloaded => 'Преземено';

  @override
  String get finalizingDownload => 'Се завршува…';

  @override
  String get queuedDownload => 'Во редослед';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Уште $count во редоследот',
      one: 'Уште $count во редоследот',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Преземете ги сите';

  @override
  String get download => 'Преземи';

  @override
  String get deleteDownloaded => 'Избришете го преземеното';

  @override
  String get goToSeries => 'Одете во Серии';

  @override
  String get goToAlbum => 'Одете во албумот';

  @override
  String get goToArtist => 'Одете во Уметникот';

  @override
  String get goToAlbumOrArtist => 'Одете на албум или изведувач';

  @override
  String get editMetadata => 'Уреди метаподатоци';

  @override
  String get less => 'Помалку';

  @override
  String get more => 'Повеќе';

  @override
  String get deleteItem => 'Избриши ставка';

  @override
  String get deletePlaylist => 'Избришете ја плејлистата';

  @override
  String get deletePlaylistMessage =>
      'Да се ​​избрише оваа плејлиста од серверот?';

  @override
  String get deleteItemMessage => 'Да се ​​избрише оваа ставка од серверот?';

  @override
  String get failedToDeletePlaylist => 'Не успеа да се избрише плејлистата';

  @override
  String get failedToDeleteItem => 'Не успеа да се избрише ставката';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Операцијата за бришење не успеа со следнава грешка: $error';
  }

  @override
  String get renamePlaylist => 'Преименувајте ја плејлистата';

  @override
  String get playlistName => 'Име на плејлистата';

  @override
  String get deleteDownloadedAlbum => 'Избришете го преземениот албум';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Да се избришат преземените песни за „$title“?';
  }

  @override
  String get downloadedTracksDeleted => 'Преземените песни се избришани';

  @override
  String get downloadedTracksDeleteFailed =>
      'Некои преземени песни не може да се избришат';

  @override
  String get noTracksLoaded => 'Нема вчитани песни';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Не се вчитани $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Се презема $title ($count ставки)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Дали сте сигурни дека сакате да го избришете „$name“ од серверот? Ова дејство не може да се врати.';
  }

  @override
  String get itemDeleted => 'Ставката е избришана';

  @override
  String get noPlayableTrailerFound =>
      'Не е пронајдена трејлер за репродукција.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Неподдржан формат на книга: .$extension';
  }

  @override
  String get audioTrack => 'Аудио песна';

  @override
  String get noOtherAudioTracks => 'Нема други аудиопатеки';

  @override
  String get subtitleTrack => 'Песна со титл';

  @override
  String get none => 'Нема';

  @override
  String get downloadSubtitlesLabel => 'Преземете титлови...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Пребарувајте користејќи го приклучокот OpenSubtitles';

  @override
  String get downloadSubtitles => 'Преземете преводи';

  @override
  String get searchingSubtitles => 'Се пребаруваат титлови…';

  @override
  String get fetchingSubtitles => 'Се преземаат титлови';

  @override
  String get downloadingSubtitle => 'Се презема титлот…';

  @override
  String get selectedSubtitleInvalid => 'Избраниот титл е неважечки.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Преводот е преземен и избран: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Преводот е преземен. Можеби ќе треба еден момент да се појави додека Jellyfin ја освежува ставката.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Не се пронајдени оддалечени преводи за $language.';
  }

  @override
  String get selectVersion => 'Изберете верзија';

  @override
  String versionNumber(int number) {
    return 'Верзија $number';
  }

  @override
  String get downloadAllQuality => 'Преземи ги сите — Квалитет';

  @override
  String get downloadQuality => 'Квалитет на преземање';

  @override
  String get downloadQualityHigh => 'Високо';

  @override
  String get downloadQualityMedium => 'Средно';

  @override
  String get downloadQualityLow => 'Ниско';

  @override
  String get downloadQualityMobile => 'Мобилен';

  @override
  String get originalFileNoReencoding =>
      'Оригинална датотека, без повторно кодирање';

  @override
  String get originalFilesNoReencoding =>
      'Оригинални датотеки, без повторно кодирање';

  @override
  String get noEpisodesLoaded => 'Нема вчитани епизоди';

  @override
  String get downloadScopeTitle => 'Што да се преземе';

  @override
  String get downloadAllEpisodes => 'Сите епизоди';

  @override
  String get downloadUnwatchedEpisodes => 'Сите неизгледани епизоди';

  @override
  String get downloadAllMovies => 'Сите филмови';

  @override
  String get downloadUnwatchedMovies => 'Сите неизгледани филмови';

  @override
  String get downloadAllItems => 'Сите ставки';

  @override
  String get downloadUnwatchedItems => 'Сите неизгледани ставки';

  @override
  String get downloadScopeLoading => 'Се вчитуваат ставки...';

  @override
  String get downloadScopeLoadFailed =>
      'Не можеа да се вчитаат ставките за преземање';

  @override
  String downloadEstimateTotal(String size) {
    return 'Вкупно ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received од $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'Вкупно $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count непознати';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Се презема $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Избришете ги преземените датотеки';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Да се избришат локалните датотеки за $typeLabel?\n\nОва ќе ослободи простор за складирање. Можете повторно да преземете подоцна.';
  }

  @override
  String get downloadedFilesDeleted => 'Преземените датотеки се избришани';

  @override
  String get failedToDeleteFiles => 'Не успеа да се избришат датотеките';

  @override
  String get deleteFiles => 'Избришете датотеки';

  @override
  String get director => 'ДИРЕКТОР';

  @override
  String get starring => 'ГЛАВНИ УЛОГИ';

  @override
  String get directors => 'РЕЖИСЕРИ';

  @override
  String get writer => 'СЦЕНАРИСТ';

  @override
  String get writers => 'СЦЕНАРИСТИ';

  @override
  String get episodeDirector => 'Режисер на епизода';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (режисер на епизода)';
  }

  @override
  String get episodeWriter => 'Сценарист на епизода';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (сценарист на епизода)';
  }

  @override
  String get guestStar => 'Гостин-ѕвезда';

  @override
  String guestStarWithRole(String role) {
    return '$role (гостин-ѕвезда)';
  }

  @override
  String get studio => 'СТУДИО';

  @override
  String studioMoreCount(int count) {
    return '+$count повеќе';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Епизоди';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Епизода $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Поглавје $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count песни',
      one: '$count песна',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поглавја',
      one: '$count поглавје',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Роден/а $date';
  }

  @override
  String died(String date) {
    return 'Починал/а $date';
  }

  @override
  String age(int age) {
    return 'Возраст $age';
  }

  @override
  String get showLess => 'Прикажи помалку';

  @override
  String get readMore => 'Прочитај повеќе';

  @override
  String get shuffle => 'Измешај';

  @override
  String get shuffleAll => 'Измешајте сѐ';

  @override
  String get shuffleAllMusic => 'Измешај ја целата музика';

  @override
  String get carSignInPrompt => 'Најавете се на Moonfin на вашиот телефон';

  @override
  String get carServerUnreachable => 'Не може да се пристапи до вашиот сервер';

  @override
  String get carListenNow => 'Слушајте сега';

  @override
  String get carRecentlyPlayed => 'Неодамна слушано';

  @override
  String get carInstantMix => 'Инстант микс';

  @override
  String downloadsCount(int count) {
    return '$count преземања';
  }

  @override
  String get perfectMatch => 'Совршен натпревар';

  @override
  String get aiTranslated => 'Преведено со AI';

  @override
  String get machineTranslated => 'Машински превод';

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
    return '$action на оддалечени преводи бара дозвола за управување со преводи во Jellyfin за овој корисник.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Оваа ставка не може да се најде на серверот за $action на оддалечени преводи.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return '$action на оддалечени преводи не успеа: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return '$action на оддалечени преводи не успеа (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Неуспешно $action на оддалечени преводи.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'сите преземени епизоди за „$name“';
  }

  @override
  String get deleteSeasonFiles => 'сите преземени епизоди во оваа сезона';

  @override
  String get stillWatching => 'Сè уште гледате?';

  @override
  String get unableToLoadTrailerStream =>
      'Не може да се вчита преносот на приколката.';

  @override
  String get trailerTimedOut =>
      'Времето на приколката истече додека се вчитуваше.';

  @override
  String get playbackFailedForTrailer =>
      'Репродукцијата не успеа за оваа трејлер.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Емитувањето е недостапно за време на офлајн репродукција.';

  @override
  String castActionFailed(String label, String error) {
    return 'Дејството $label не успеа: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Неуспешно поставување на волуменот при емитување: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Контроли за $label';
  }

  @override
  String get deviceVolume => 'Јачина на звук на уредот';

  @override
  String get unavailable => 'Недостапно';

  @override
  String get pause => 'Пауза';

  @override
  String get syncPosition => 'Синхронизирај позиција';

  @override
  String stopCast(String label) {
    return 'Запри $label';
  }

  @override
  String get playerQueue => 'Редослед за репродукција';

  @override
  String get playerPreviousQueueItem => 'Претходна ставка во редоследот';

  @override
  String get playerNextQueueItem => 'Следна ставка во редоследот';

  @override
  String get queueIsEmpty => 'Редот е празен';

  @override
  String trackNumber(int number) {
    return 'Песна $number';
  }

  @override
  String get remotePlayback => 'Далечинска репродукција';

  @override
  String get castingToGoogleCast => 'Емитување на Google Cast';

  @override
  String get castingViaAirPlay => 'Кастинг преку AirPlay';

  @override
  String get castingViaDlna => 'Кастинг преку DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds секунди';
  }

  @override
  String get longPressToUnlock => 'Долго притиснете за отклучување';

  @override
  String get off => 'Исклучено';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Автоматски';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Аудио одложување';

  @override
  String delayMinusMs(int value) {
    return '-$valueмс';
  }

  @override
  String delayPlusMs(int value) {
    return '+$valueмс';
  }

  @override
  String get subtitleDelay => 'Одложување на титловите';

  @override
  String get reset => 'Ресетирај';

  @override
  String get unknown => 'Непознат';

  @override
  String get unknownSize => 'Непозната големина';

  @override
  String get unknownCodec => 'Непознат кодек';

  @override
  String get playbackInformation => 'Информации за репродукција';

  @override
  String get showMpvStats => 'Прикажете статистика на mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Скријте статистика на mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Прикажете статистика за репродукција';

  @override
  String get hidePlaybackStats => 'Сокријте статистика за репродукција';

  @override
  String get playbackStatsNetworkActivity => 'Мрежна активност';

  @override
  String get playbackStatsBufferHealth => 'Состојба на баферот';

  @override
  String get playbackStatsBufferMemory => 'Меморија на баферот';

  @override
  String get playbackStatsRebuffers => 'Повторни баферирања';

  @override
  String get keyboardShortcutsTitle => 'Кратенки на тастатурата';

  @override
  String get keyboardShortcutsSubtitle =>
      'Тастери за апликацијата, видеоплеерот и читачот';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Притиснете ? или F1 додека се репродуцира видео за да ја видите оваа листа без да го напуштите плеерот.';

  @override
  String get keyboardShortcutsSectionApp => 'Насекаде';

  @override
  String get keyboardShortcutsSectionAppScope => 'На секој екран';

  @override
  String get keyboardShortcutsSectionPlayer => 'Видеоплеер';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Додека е отворено видео, при репродукција или пауза';

  @override
  String get keyboardShortcutsSectionReader => 'Читач за книги и стрипови';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Додека читате книга или стрип';

  @override
  String get keyNameArrowKeys => 'Стрелки';

  @override
  String get keyNameSpace => 'Space';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Бришење';

  @override
  String get keyNameDelete => 'Избриши';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Почетна';

  @override
  String get keyNameEnd => 'Крај';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Тркалце за лизгање';

  @override
  String get shortcutMoveFocus => 'Движење меѓу ставките';

  @override
  String get shortcutActivate => 'Отворање на избраната ставка';

  @override
  String get shortcutGoBack => 'Враќање назад';

  @override
  String get shortcutToggleFullscreen => 'Вклучување или исклучување цел екран';

  @override
  String get shortcutQuit => 'Излез од Moonfin';

  @override
  String get shortcutPlayPause => 'Пуштање или пауза';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Прикажување контроли или пуштање/пауза ако се прикажани';

  @override
  String get shortcutSeekBack =>
      'Премотување наназад (задржете за поголеми скокови)';

  @override
  String get shortcutSeekForward =>
      'Премотување нанапред (задржете за поголеми скокови)';

  @override
  String get shortcutVolumeUp => 'Зголемување на звукот';

  @override
  String get shortcutVolumeDown => 'Намалување на звукот';

  @override
  String get shortcutMute => 'Исклучување или вклучување на звукот';

  @override
  String get shortcutToggleSubtitles =>
      'Вклучување или исклучување на титловите';

  @override
  String get shortcutSlower => 'Забавување';

  @override
  String get shortcutFaster => 'Забрзување';

  @override
  String get shortcutPlaybackInfo => 'Прикажување информации за репродукцијата';

  @override
  String get shortcutMpvStats =>
      'Вклучување или исклучување на статистиката на mpv';

  @override
  String get shortcutRecropBlackBars => 'Повторно отсекување на црните ленти';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Излез од цел екран или запирање ако не е на цел екран';

  @override
  String get shortcutHideControls => 'Сокривање на контролите';

  @override
  String get shortcutStopPlayback => 'Запирање на репродукцијата';

  @override
  String get shortcutNextItem => 'Следна ставка';

  @override
  String get shortcutPreviousItem => 'Претходна ставка';

  @override
  String get shortcutSkipSegment =>
      'Прескокнување вовед или одјавна шпица кога е понудено';

  @override
  String get shortcutShowShortcuts => 'Прикажување на оваа листа';

  @override
  String get shortcutNextPage => 'Следна страница';

  @override
  String get shortcutPreviousPage => 'Претходна страница';

  @override
  String get shortcutScrollPage => 'Лизгање на страницата (е-книги)';

  @override
  String get shortcutFirstPage => 'Прва страница или почеток на поглавјето';

  @override
  String get shortcutLastPage => 'Последна страница или крај на поглавјето';

  @override
  String get shortcutZoom => 'Зумирање или одзумирање (стрипови)';

  @override
  String get shortcutResetZoom => 'Ресетирање на зумирањето (стрипови)';

  @override
  String get playback => 'Репродукција';

  @override
  String get playMethod => 'Метод на играње';

  @override
  String get directPlay => 'Директна игра';

  @override
  String get directStream => 'Директен тек';

  @override
  String get transcoding => 'Транскодирање';

  @override
  String get transcodeReasons => 'Причини за транскодирање';

  @override
  String get player => 'Плеер';

  @override
  String get container => 'Контејнер';

  @override
  String get bitrate => 'Брзина на битови';

  @override
  String get video => 'Видео';

  @override
  String get resolution => 'Резолуција';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Рендерер за видео';

  @override
  String get videoRendererDescription =>
      'Изворниот прозорец овозможува најмазно движење и го испраќа HDR непроменет до екранот. Пробајте друга опција ако видеото не се прикажува правилно.';

  @override
  String get videoRendererNativeWindow => 'Изворен прозорец (препорачано)';

  @override
  String get videoRendererNativeHdrOnly => 'Изворен прозорец само за HDR';

  @override
  String get videoRendererInApp => 'Во апликацијата (застарено)';

  @override
  String get track => 'Запис';

  @override
  String get channels => 'Канали';

  @override
  String get format => 'Формат';

  @override
  String get external => 'Надворешен';

  @override
  String get embedded => 'Вградени';

  @override
  String castSessionError(String protocol) {
    return 'Грешка во $protocol сесијата';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Неуспешно вчитување на деталите за книгата: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Предавањето EPUB во апликација сè уште не е достапно на оваа платформа.';

  @override
  String get bookReadingUnavailableTitle =>
      'Книгите не може да се читаат на Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Отворете ја содржината во Moonfin на телефон, таблет или компјутер за да читате. Аудиокнигите и понатаму се пуштаат тука.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Овој формат (.$extension) сè уште не може да се прикаже во апликацијата.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Претставувањето на вградените документи е недостапно на оваа платформа.';

  @override
  String get couldNotOpenExternalViewer =>
      'Не може да се отвори надворешниот прегледувач.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Неуспешно отворање на читачот во апликацијата: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Обележувачот е веќе зачуван на $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Додаден обележувач: $label';
  }

  @override
  String get noBookmarksYet =>
      'Сè уште нема обележувачи.\nДопрете ја иконата за обележувачи додека читате за да ја зачувате вашата позиција.';

  @override
  String get noTableOfContentsAvailable => 'Нема достапна табела со содржини';

  @override
  String pageLabel(int number) {
    return 'Страница $number';
  }

  @override
  String get position => 'Позиција';

  @override
  String get bookReader => 'Читач на книги';

  @override
  String formatExtension(String extension) {
    return 'Формат: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% прочитано';
  }

  @override
  String get updating => 'Се ажурира...';

  @override
  String get markUnread => 'Означи непрочитано';

  @override
  String get markAsRead => 'Означи како прочитано';

  @override
  String get reloadReader => 'Вчитај повторно читач';

  @override
  String get noPagesFound => 'Не се пронајдени страници.';

  @override
  String get failedToDecodePageImage =>
      'Не успеа да се декодира сликата на страницата.';

  @override
  String resetZoom(String zoom) {
    return 'Ресетирај го зумот (${zoom}x)';
  }

  @override
  String get singlePage => 'Единечна страница';

  @override
  String get twoPageSpread => 'Ширење на две страници';

  @override
  String get addBookmark => 'Додадете обележувач';

  @override
  String get bookmarksEllipsis => 'Обележувачи...';

  @override
  String get markedAsRead => 'Означено како прочитано';

  @override
  String get markedAsUnread => 'Означено како непрочитано';

  @override
  String failedToUpdateReadState(String error) {
    return 'Неуспешно ажурирање на статусот на читање: $error';
  }

  @override
  String get themeSystem => 'Тема: Систем';

  @override
  String get themeLight => 'Тема: Светлина';

  @override
  String get themeDark => 'Тема: Темно';

  @override
  String get themeSepia => 'Тема: Сепија';

  @override
  String get invertColorsFixedLayout => 'Инвертирај бои (фиксен распоред)';

  @override
  String get invertColorsPdf => 'Инвертирај бои (PDF)';

  @override
  String get preparingInAppReader => 'Се подготвува читач во апликација...';

  @override
  String get pdfDataNotAvailable => 'Податоците за PDF не се достапни.';

  @override
  String get readerFallbackModeActive =>
      'Режимот за враќање на читачот е активен';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Оваа платформа не може да го вгради документскиот погон за $extension датотеки.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Користете Reload Reader откако ќе се префрлите на поддржана цел на платформа (Android, iOS, macOS).';

  @override
  String get openExternally => 'Отвори надворешно';

  @override
  String get noEpubChaptersFound => 'Не се пронајдени поглавја од EPUB.';

  @override
  String get readerNotReady => 'Читачот не е подготвен.';

  @override
  String get seriesRecordings => 'Снимки од серии';

  @override
  String get now => 'Сега';

  @override
  String get sports => 'Спорт';

  @override
  String get news => 'Вести';

  @override
  String get kids => 'Деца';

  @override
  String get premiere => 'Премиера';

  @override
  String get guideRepeatBadge => 'Повторете';

  @override
  String get guideTimeline => 'Водич временска линија';

  @override
  String failedToLoadGuide(String error) {
    return 'Неуспешно вчитување на водичот: $error';
  }

  @override
  String get noChannelsFound => 'Не се пронајдени канали';

  @override
  String get noProgramData => 'Нема податоци за програмата';

  @override
  String get liveBadge => 'ВО ЖИВО';

  @override
  String get liveTvJumpToLive => 'Вратете се во живо';

  @override
  String guideNextProgram(String time, String title) {
    return 'Следно: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'уште $minutes мин';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'уште $hours ч';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'уште $hours ч $minutes мин';
  }

  @override
  String get movie => 'Филм';

  @override
  String get removedFromFavoriteChannels => 'Отстрането од омилените канали';

  @override
  String get addedToFavoriteChannels => 'Додадено во омилените канали';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Не успеа да се ажурира омилениот канал';

  @override
  String get unfavoriteChannel => 'Неомилен канал';

  @override
  String get favoriteChannel => 'Омилен канал';

  @override
  String get record => 'Снимај';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Следно снимање на серијата: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Снимањето на серијата е закажано, но водичот нема претстојни епизоди';

  @override
  String get seriesRecordingSkipsShowing =>
      'Снимањето на серијата ќе го прескокне ова емитување';

  @override
  String get seriesRecordingEpisodesQuestion => 'Кои епизоди да се снимаат?';

  @override
  String get seriesRecordingAllEpisodes => 'Сите епизоди';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Секое емитување, вклучувајќи и репризи';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Епизоди што сѐ уште не се снимени';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Ги прескокнува епизодите што веќе се во вашата библиотека и ја снима секоја епизода по еднаш';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Само нови епизоди';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Само први емитувања, без репризи';

  @override
  String get seriesRecordingSettings => 'Поставки за серијата';

  @override
  String get seriesRecordingUpdated => 'Снимањето на серијата е ажурирано';

  @override
  String get failedToUpdateSeriesRecording =>
      'Не може да се ажурира снимањето на серијата';

  @override
  String get recordCurrentEpisode => 'Снимајте ја оваа епизода';

  @override
  String get recordCurrentProgram => 'Снимајте ја оваа емисија';

  @override
  String get cancelCurrentRecording => 'Откажете го ова снимање';

  @override
  String get cancelRecordingAction => 'Откажи снимање';

  @override
  String get programSetToRecord => 'Програмата е закажана за снимање';

  @override
  String get recordingCancelled => 'Снимањето е откажано';

  @override
  String get unableToCreateRecording => 'Не може да се создаде снимка';

  @override
  String get recordSeries => 'Снимајте ја серијата';

  @override
  String get seriesSetToRecord => 'Серијата е закажана за снимање';

  @override
  String get seriesRecordingCancelled => 'Снимањето на серијата е откажано';

  @override
  String get unableToCreateSeriesRecording =>
      'Не може да се закаже снимање на серија';

  @override
  String get watch => 'Гледај';

  @override
  String get watchChannelLive => 'Гледајте го каналот во живо';

  @override
  String get liveTvWatchFromStart => 'Гледајте од почеток';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Оваа програма моментално се снима, па можете да ја гледате од почеток.';

  @override
  String get close => 'Затвори';

  @override
  String failedToPlayChannel(String name) {
    return 'Неуспешно пуштање на $name';
  }

  @override
  String get playbackStreamLost =>
      'Репродукцијата запре и не можеше да се возобнови.';

  @override
  String get playbackVideoUnsupported =>
      'Овој уред не може да го репродуцира форматот на ова видео. Обидете се со надворешен плеер.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Повторно поврзување… ($attempt од $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Усогласување на екранот на $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Се вчитува стримот...';

  @override
  String get playerStoppingPrevious =>
      'Запирање на претходната репродукција...';

  @override
  String get playerRestoringPosition => 'Враќање на позицијата...';

  @override
  String get failedToLoadRecordings => 'Не успеа да се вчитаат снимките';

  @override
  String get scheduledInNext24Hours => 'Закажано во следните 24 часа';

  @override
  String get recentRecordings => 'Неодамнешни снимки';

  @override
  String get tvSeries => 'ТВ серии';

  @override
  String get failedToLoadSchedule => 'Не успеа да се вчита распоредот';

  @override
  String get noScheduledRecordings => 'Нема закажани снимки';

  @override
  String get cancelRecording => 'Да се ​​откаже снимањето?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Да се откаже закажаното снимање на „$name“?';
  }

  @override
  String get no => 'Не';

  @override
  String get yesCancel => 'Да, Откажи';

  @override
  String get failedToCancelRecording => 'Не успеа да се откаже снимањето';

  @override
  String get failedToLoadSeriesRecordings =>
      'Не успеа да се вчитаат сериските снимки';

  @override
  String get noSeriesRecordings => 'Нема снимки од серии';

  @override
  String get cancelSeriesRecording => 'Откажете го снимањето на серијата';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Да се ​​откаже снимањето на серијата?';

  @override
  String stopRecordingName(String name) {
    return 'Да се запре снимањето на „$name“?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Не успеа да се откаже снимањето на серијата';

  @override
  String get searchThisLibrary => 'Пребарајте ја оваа библиотека...';

  @override
  String get searchEllipsis => 'Барај...';

  @override
  String noResultsForQuery(String query) {
    return 'Нема резултати за „$query“';
  }

  @override
  String searchFailedError(String error) {
    return 'Пребарувањето не успеа: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Сѐ уште се пребарува: $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Тип на Seerr сметка';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Локално';

  @override
  String get savedMedia => 'Зачувани медиуми';

  @override
  String get tvShows => 'ТВ емисии';

  @override
  String get music => 'Музика';

  @override
  String get musicAlbums => 'Музички албуми';

  @override
  String get noMediaInFilter => 'Нема медиум во овој филтер';

  @override
  String get noDownloadedMediaYet => 'Сè уште нема преземени медиуми';

  @override
  String get browseLibrary => 'Прелистајте ја библиотеката';

  @override
  String get deleteDownload => 'Избриши преземање';

  @override
  String removeItemAndFiles(String name) {
    return 'Да се отстрани „$name“ и неговите датотеки?';
  }

  @override
  String tracksCount(int count) {
    return '$count песни';
  }

  @override
  String get album => 'Албум';

  @override
  String get playAlbum => 'Пушти го албумот';

  @override
  String failedToLoadAlbum(String error) {
    return 'Неуспешно вчитување на албумот: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Не се пронајдени преземени песни за $name.';
  }

  @override
  String get season => 'Сезона';

  @override
  String get errorLoadingEpisodes => 'Грешка при вчитување епизоди';

  @override
  String get noDownloadedEpisodes => 'Нема преземени епизоди';

  @override
  String get deleteEpisode => 'Избришете ја епизодата';

  @override
  String removeName(String name) {
    return 'Да се отстрани „$name“?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'С$season Е$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'С$season:Е$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Епизода $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Епизода $first-$last';
  }

  @override
  String get seriesNotFound => 'Серијата не е пронајдена';

  @override
  String get errorLoadingSeries => 'Грешка при вчитување на серијата';

  @override
  String get downloadedEpisodes => 'Преземени епизоди';

  @override
  String seasonNumber(int number) {
    return 'Сезона $number';
  }

  @override
  String seasonChip(int number) {
    return 'С$number';
  }

  @override
  String get specials => 'Специјални';

  @override
  String get deleteSeason => 'Избриши сезона';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Да се избришат сите преземени епизоди во $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епизоди',
      one: '$count епизода',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Управување со складирање';

  @override
  String get storageBreakdown => 'Дефект на складирање';

  @override
  String get downloadedItems => 'Преземени ставки';

  @override
  String get activeDownloads => 'Активни преземања';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ставки',
      one: '$count ставка',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used од $limit';
  }

  @override
  String get savedMediaSelectItems => 'Изберете ставки';

  @override
  String get savedMediaNoDownloads => 'Сѐ уште нема ништо зачувано';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Преземањата што ќе ги започнете се појавуваат тука и може да се пуштаат без врска.';

  @override
  String get savedMediaNoActiveDownloads => 'Во моментов ништо не се презема';

  @override
  String get savedMediaNoResults =>
      'Нема преземања што одговараат на пребарувањето';

  @override
  String get savedMediaPlayFromStart => 'Пуштете од почеток';

  @override
  String get savedMediaGoToDetails => 'Отворете детали';

  @override
  String get savedMediaDeleteDownload => 'Избришете го преземањето';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Избришете $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Избришете $count епизоди',
      one: 'Избришете $count епизода',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Отворете ја серијата';

  @override
  String get savedMediaPlayNextUnwatched =>
      'Пуштете ја следната неизгледана епизода';

  @override
  String get savedMediaRead => 'Прочитајте';

  @override
  String get savedMediaCancelDownload => 'Откажете го преземањето';

  @override
  String get sortBySize => 'Големина';

  @override
  String get sortByName => 'Име';

  @override
  String get sortByDateAdded => 'Датум на додавање';

  @override
  String get storageLimit => 'Ограничување на складирање';

  @override
  String get noLimit => 'Нема ограничување';

  @override
  String get deleteAllDownloads => 'Избришете ги сите преземања';

  @override
  String get deleteAllDownloadsWarning =>
      'Ова ќе ги отстрани сите преземени медиумски датотеки и не може да се врати.';

  @override
  String get deleteAll => 'Избриши ги сите';

  @override
  String get deleteSelected => 'Избриши го избраното';

  @override
  String deleteSelectedCount(int count) {
    return 'Да се избришат $count преземени ставки?';
  }

  @override
  String get musicAndAudiobooks => 'Музика и аудио книги';

  @override
  String get images => 'Слики';

  @override
  String get database => 'База на податоци';

  @override
  String ofStorageLimit(String limit) {
    return 'од лимитот од $limit';
  }

  @override
  String get settings => 'Поставки';

  @override
  String get settingsSearchHint => 'Пребарајте поставки';

  @override
  String get authentication => 'Автентикација';

  @override
  String get autoLoginServerManagement =>
      'Автоматско најавување, управување со серверот';

  @override
  String get pinCode => 'ПИН код';

  @override
  String get setUpPinCodeProtection => 'Поставете заштита на PIN кодот';

  @override
  String get parentalControls => 'Родителска контрола';

  @override
  String get contentRatingRestrictions =>
      'Ограничувања за оценување на содржината';

  @override
  String get bitRateResolutionBehavior =>
      'Брзина на битови, резолуција, однесување';

  @override
  String get languageSizeAppearance => 'Јазик, големина, изглед';

  @override
  String get qualityStorage => 'Квалитет, складирање';

  @override
  String get mediaRequestIntegration => 'Интеграција на барање за медиуми';

  @override
  String get switchServer => 'Префрли сервер';

  @override
  String get signOut => 'Одјавете се';

  @override
  String get versionLicenses => 'Верзија, лиценци';

  @override
  String get account => 'Сметка';

  @override
  String get signInAndSecurity => 'Пријавување и безбедност';

  @override
  String get administration => 'Администрација';

  @override
  String get serverSettingsUsersLibraries =>
      'Поставки на серверот, корисници, библиотеки';

  @override
  String get customization => 'Прилагодување';

  @override
  String get themeAndLayout => 'Тема и распоред';

  @override
  String get videoAndSubtitles => 'Видео и преводи';

  @override
  String get pluginAndRequests => 'Приклучок и барања';

  @override
  String get customizeAccountPlaybackInterface =>
      'Приспособете го однесувањето на сметката, репродукцијата и интерфејсот';

  @override
  String optionsCount(int count) {
    return '$count опции';
  }

  @override
  String get themeAndAppearance => 'Тема и изглед';

  @override
  String get focusBorderColor => 'Фокусирајте ја бојата на границата';

  @override
  String get focusColorThemeDefault => 'Стандардно за темата';

  @override
  String get watchedIndicators => 'Гледани индикатори';

  @override
  String get showPosterLabels => 'Ознаки на постерите';

  @override
  String get showPosterLabelsSubtitle =>
      'Ги прикажува ознаките на постерите, како 4K или HDR.';

  @override
  String get always => 'Секогаш';

  @override
  String get mixedRowsOnly => 'Само мешани редови';

  @override
  String get hideUnwatched => 'Сокриј го невиденото';

  @override
  String get episodesOnly => 'Само епизоди';

  @override
  String get never => 'Никогаш';

  @override
  String get focusExpansionAnimation => 'Анимација за проширување на фокусот';

  @override
  String get desktopUiScale => 'Скала за интерфејс на работната површина';

  @override
  String get scaleFocusedCards =>
      'Размерете ги фокусираните или лебдените картички и плочки';

  @override
  String get seriesThumbnails => 'Сликички од серии';

  @override
  String get seriesThumbnailsDescription =>
      'Само епизоди: користете сериски уметнички дела што одговараат на секој тип на слика на ред';

  @override
  String get homeRowInfoOverlay =>
      'Преклопување на информации за почетниот ред';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Прикажи наслов и метаподатоци при прелистување на почетните редови';

  @override
  String get clockDisplay => 'Приказ на часовник';

  @override
  String get inMenus => 'Во менијата';

  @override
  String get inVideo => 'Во Видео';

  @override
  String get seasonalEffects => 'Сезонски ефекти';

  @override
  String get seasonalEffectsDescription => 'Визуелни ефекти и сезонски украси';

  @override
  String get loadingAnimation => 'Анимација при вчитување';

  @override
  String get loadingAnimationDescription =>
      'Приспособете ги анимациите за вчитување што се користат низ Moonfin';

  @override
  String get loadingAnimationConfiguration =>
      'Поставки за анимацијата при вчитување';

  @override
  String get loadingAnimationImage => 'Слика';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Лого на Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Спинер';

  @override
  String get loadingAnimationImageRunner => 'Тркач';

  @override
  String get loadingAnimationImageMoonPhases => 'Месечеви мени';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Фази на Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Фази на Neonfin';

  @override
  String get loadingAnimationSize => 'Големина на анимацијата';

  @override
  String get loadingAnimationSizeThumbnail => 'Сликичка';

  @override
  String get loadingAnimationSizeSmall => 'Мали';

  @override
  String get loadingAnimationSizeMedium => 'Средно';

  @override
  String get loadingAnimationSizeLarge => 'Големи';

  @override
  String get loadingAnimationPosition => 'Позиција на анимацијата';

  @override
  String get loadingAnimationPositionTopLeft => 'Горе лево';

  @override
  String get loadingAnimationPositionTopCenter => 'Горе во средина';

  @override
  String get loadingAnimationPositionTopRight => 'Горе десно';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Средина-лево';

  @override
  String get loadingAnimationPositionMiddle => 'Средина';

  @override
  String get loadingAnimationPositionMiddleRight => 'Средина-десно';

  @override
  String get loadingAnimationPositionBottomLeft => 'Долу лево';

  @override
  String get loadingAnimationPositionBottomCenter => 'Долу во средина';

  @override
  String get loadingAnimationPositionBottomRight => 'Долу десно';

  @override
  String get loadingAnimationPositionBouncing => 'Отскокнувачки';

  @override
  String get loadingAnimationSpeed => 'Брзина на анимацијата';

  @override
  String get loadingAnimationSpeedSlow => 'Бавно';

  @override
  String get loadingAnimationSpeedModerate => 'Умерено';

  @override
  String get loadingAnimationSpeedFast => 'Брзо';

  @override
  String get loadingAnimationSpeedUltra => 'Ултра';

  @override
  String get showLoadingAnimationText => 'Прикажете текст';

  @override
  String get loadingAnimationPreview => 'Преглед';

  @override
  String get snow => 'Снег';

  @override
  String get fireworks => 'огномет';

  @override
  String get confetti => 'Конфети';

  @override
  String get fallingLeaves => 'Паѓаат лисја';

  @override
  String get seasonalChristmas => 'Божик';

  @override
  String get seasonalPetals => 'Пролетни ливчиња';

  @override
  String get seasonalFireflies => 'Светулки';

  @override
  String get seasonalHalloween => 'Ноќ на вештерките';

  @override
  String get seasonalDensity => 'Густина';

  @override
  String get seasonalDensityLight => 'Слабо';

  @override
  String get seasonalDensityNormal => 'Нормално';

  @override
  String get seasonalDensityHeavy => 'Густо';

  @override
  String get seasonalFollower => 'Следач на фокусот';

  @override
  String get seasonalFollowerDescription =>
      'Празничен елемент, како планшетата за Ноќта на вештерките, го следи она што го избирате на почетната страница';

  @override
  String get seasonalFollowerPointerDescription =>
      'Празничен украс, како планшетата за Ноќта на вештерките, го заменува покажувачот на глувчето на Почетна';

  @override
  String get seasonalRow => 'Сезонски ред';

  @override
  String get seasonalRowDescription =>
      'Прикажувајте ред со празнични филмови од вашата библиотека, со предлози од Seerr кога се достапни.';

  @override
  String get seasonalRowSubtitle => 'Сезонски';

  @override
  String get seasonalRowCountry => 'Држава';

  @override
  String get seasonalRowCountryAuto => 'Автоматски';

  @override
  String get countryUnitedStates => 'Соединети Американски Држави';

  @override
  String get countryCanada => 'Канада';

  @override
  String get seasonalRowCountryOther => 'Друго';

  @override
  String get seasonalRowHolidays => 'Празници';

  @override
  String get seasonalRowHolidaysHint =>
      'Отстранете ја ознаката на празник за да го скриете неговиот ред.';

  @override
  String get seasonalRowAllYear => 'Прикажување преку целата година';

  @override
  String get seasonalRowAllYearDescription =>
      'Прикажувајте ред за празник и надвор од празничните датуми, секој ден различен избран празник.';

  @override
  String get holidayNewYear => 'Нова година';

  @override
  String get holidayValentines => 'Свети Валентин';

  @override
  String get holidayEaster => 'Велигден';

  @override
  String get holidayPride => 'Прајд';

  @override
  String get holidayHalloween => 'Ноќ на вештерките';

  @override
  String get holidayThanksgiving => 'Ден на благодарноста';

  @override
  String get holidayChristmas => 'Божикни филмови';

  @override
  String get holidayLunarNewYear => 'Лунарна Нова година';

  @override
  String get holidayDiwali => 'Дивали';

  @override
  String get themeMusic => 'Тематска музика';

  @override
  String get playThemeMusicOnDetailPages =>
      'Репродуцирајте музика со теми на страниците со детали';

  @override
  String get themeMusicVolume => 'Јачина на звук на тема музика';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Тематска музика на почетните редови';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Репродуцирајте при прелистување на почетниот екран';

  @override
  String get loopThemeMusic => 'Повторувај ја тематската музика';

  @override
  String get loopThemeMusicSubtitle =>
      'Повторувај ја песната наместо да се пушти еднаш';

  @override
  String get detailsBackgroundBlur => 'Детали Заматување на позадината';

  @override
  String get detailsBackgroundOpacity => 'Непроѕирност на позадината';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Прелистување замаглување на позадината';

  @override
  String get maxStreamingBitrate => 'Максимална брзина на пренос на битови';

  @override
  String get maxResolution => 'Максимална резолуција';

  @override
  String get playerZoomMode => 'Режим на зумирање на играчот';

  @override
  String get settingsScrollWheelAction => 'Тркалце на глувчето';

  @override
  String get settingsScrollWheelActionDescription =>
      'Изберете што прави движењето на тркалцето на глувчето врз видеото при репродукција.';

  @override
  String get scrollWheelActionOff => 'Исклучено';

  @override
  String get scrollWheelActionSeek => 'Премотување (напред / назад)';

  @override
  String get scrollWheelActionVolume => 'Јачина на звук';

  @override
  String get playerTooltipVolume => 'Јачина на звук';

  @override
  String get fit => 'Се вклопуваат';

  @override
  String get autoCrop => 'Автоматско отсекување';

  @override
  String get cropBlackBars => 'Отсекување на црните ленти';

  @override
  String get settingsCropBlackBarsDescription =>
      'Ги открива вградените црни ленти откако ќе започне репродукцијата, ги отсекува и го пополнува екранот. Повторно отсечете ги од копчето за зумирање во плеерот.';

  @override
  String get cropBlackBarsRecropInterval => 'Интервал на повторно отсекување';

  @override
  String get cropBlackBarsOnce => 'Еднаш на почетокот';

  @override
  String get cropBlackBarsEverySecond => 'Секоја секунда';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Ги следи промените на односот на страните за време на репродукцијата.';

  @override
  String get playerRecroppingBlackBars => 'Повторно се отсекуваат црните ленти';

  @override
  String get playerBlackBarsCropped => 'Црните ленти се отсечени';

  @override
  String get playerNoBlackBarsFound => 'Не се пронајдени црни ленти';

  @override
  String get playerBlackBarsNotDetected =>
      'Не можеа да се откријат црните ленти. Обидете се повторно во посветла сцена';

  @override
  String get stretch => 'Истегнете се';

  @override
  String get refreshRateSwitching => 'Префрлување на стапката на освежување';

  @override
  String get disabled => 'Оневозможено';

  @override
  String get manual => 'Рачно';

  @override
  String get autoDetect => 'Автоматско откривање';

  @override
  String get scaleOnTv => 'Скала на ТВ';

  @override
  String get scaleOnDevice => 'Скала на уредот';

  @override
  String get trickPlay => 'Играј со трик';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Прикажи преглед на сликички кога барате';

  @override
  String get trickplayDisplayStyleSingle => 'Една сликичка';

  @override
  String get trickplayDisplayStyleStrip => 'Филмска лента';

  @override
  String get trickplayModeFull => 'Цел екран';

  @override
  String get trickplaySettingsPreviewHint =>
      'Повлечете го лизгачот за преглед на премотувањето';

  @override
  String get trickplayPreviewScale => 'Големина на прегледот';

  @override
  String get trickplayVerticalOffset => 'Растојание од лентата за премотување';

  @override
  String get trickplayFollowScrubPosition =>
      'Следење на позицијата на премотување';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Прегледот се лизга по лентата за премотување додека премотувате, наместо да остане центриран';

  @override
  String get trickplayPauseWhileScrubbing => 'Пауза при премотување';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Репродукцијата се паузира додека премотувате и продолжува кога ќе притиснете „Пуштете“. Исклучете го ова за репродукцијата да продолжи без прекин и директно да скокне на новото место';

  @override
  String get showDescriptionOnPause => 'Прикажи опис на пауза';

  @override
  String get dimVideoShowOverview =>
      'Затемнете го видеото и прикажете го текстот за преглед додека е паузиран';

  @override
  String get showChapterMarkers => 'Ознаки за поглавја';

  @override
  String get showChapterMarkersDescription =>
      'Го означува почетокот на секое поглавје на лентата за премотување';

  @override
  String get osdLockButton => 'Копче за заклучување на OSD';

  @override
  String get osdLockButtonDescription =>
      'Прикажи копче за заклучување што го блокира внесувањето на допир додека не се притисне долго';

  @override
  String get playerSwipeGestures => 'Повлекувања за звук и осветленост';

  @override
  String get playerSwipeGesturesDescription =>
      'Повлечете нагоре или надолу во плеерот за да ја менувате осветленоста лево и звукот десно';

  @override
  String get playerSwipeSeek => 'Повлекување за премотување';

  @override
  String get playerSwipeSeekDescription =>
      'Повлечете налево или надесно во плеерот за премотување наназад или нанапред додека контролите се скриени';

  @override
  String get invertGestureIndicators => 'Обратни показатели за гестови';

  @override
  String get invertGestureIndicatorsDescription =>
      'Поставете ги визуелните показатели за осветленост и звук на истата или на спротивната страна на екранот во однос на повлекувањето';

  @override
  String get gestureIndicatorSame => 'Исто';

  @override
  String get gestureIndicatorInverted => 'Обратно';

  @override
  String get osdButtons => 'Копчиња на плеерот';

  @override
  String get osdButtonsDescription =>
      'Изберете кои копчиња се прикажуваат во плеерот';

  @override
  String get osdButtonsSectionDescription =>
      'Контролите за репродукција секогаш се прикажуваат. Сѐ подолу зависи од вас, а секој тип уред си чува сопствена листа.';

  @override
  String get detailButtons => 'Копчиња за дејства';

  @override
  String get detailButtonsDescription =>
      'Изберете кои копчиња се прикажуваат на екранот со детали';

  @override
  String get detailButtonsSectionDescription =>
      '„Пуштете“ е секогаш прво, а заклучените копчиња секогаш се прикажуваат. Сѐ друго зависи од вас, а секој тип уред си чува сопствена листа.';

  @override
  String get actionButtonsOnScreen => 'Копчиња за дејства на екранот';

  @override
  String get actionButtonsOnScreenDescription =>
      'Приспособете колку копчиња за дејства се прикажуваат пред да се соберат во менито „Повеќе дејства“.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage прикажува најмногу 5 копчиња, Quick Look 6, а Frost 5 или 6 во зависност од екранот. Останатите се под „Повеќе“.';

  @override
  String get actionButtonsOnScreenAuto => 'Автоматски (стандардно за темата)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (само пуштање)';

  @override
  String get actionButtonsOnScreenAll => 'Сите (хоризонтално лизгање)';

  @override
  String get detailMetadata => 'Ред со метаподатоци';

  @override
  String get detailMetadataDescription =>
      'Изберете и подредете ги метаподатоците што се прикажуваат на екранот со детали';

  @override
  String get detailMetadataSectionDescription =>
      'Вклучете или исклучете ги ставките со метаподатоци и подредете го редоследот по кој се појавуваат на екранот со детали. Секој тип уред си чува сопствена листа.';

  @override
  String get detailMetadataYear => 'Година на објавување';

  @override
  String get detailMetadataParentalRating => 'Возрасна ознака';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Времетраење и сезони';

  @override
  String get detailMetadataStatus => 'Статус на серијата';

  @override
  String get detailMetadataStatusSubtitle =>
      'Прикажува дали серијата трае, е завршена или се враќа';

  @override
  String get detailMetadataGenres => 'Жанрови';

  @override
  String get detailMetadataSeerrAvailability => 'Достапност на Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Го прикажува статусот на барањето и достапноста на медиумот од Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Претстојни епизоди';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Ги користи Sonarr и TMDB за да ги прикаже датумите на претстојните изданија';

  @override
  String get detailSections => 'Секции';

  @override
  String get detailSectionsDescription =>
      'Изберете кои делови од екранот со детали да се прикажуваат';

  @override
  String get detailSectionsScreenDescription =>
      'Наведени се само секциите што може да ги прикаже тековниот стил на екранот со детали. Ако скриете една, ќе се скрие во секој стил што ја содржи.';

  @override
  String get detailSectionGroupHeader => 'Заглавие';

  @override
  String get detailSectionGroupSections => 'Секции';

  @override
  String get detailSectionGroupPerson => 'Страници за личности';

  @override
  String get detailSectionGroupCollection => 'Страници за колекции';

  @override
  String get detailSectionGroupOther => 'Друго';

  @override
  String get detailSectionLogo => 'Лого';

  @override
  String get detailSectionLogoSubtitle =>
      'Го прикажува насловот како текст кога е исклучено';

  @override
  String get detailSectionTagline => 'Ознака';

  @override
  String get detailSectionPoster => 'Постер';

  @override
  String get detailSectionVersionBadge => 'Значка за верзија';

  @override
  String get detailSectionUpNext => 'Следно Нагоре';

  @override
  String get detailSectionLyrics => 'Текст';

  @override
  String get detailSectionCast => 'Емитувај';

  @override
  String get detailSectionCastSubtitle => 'Исто и на страниците за колекции';

  @override
  String get detailSectionCrew => 'Режисери и сценаристи';

  @override
  String get detailSectionStudios => 'Студија';

  @override
  String get detailSectionChapters => 'Поглавја';

  @override
  String get detailSectionExtras => 'Додатоци';

  @override
  String get detailSectionCollections => 'Колекции';

  @override
  String get detailSectionMoreLikeThis => 'Повеќе како ова';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'И слични албуми и изведувачи';

  @override
  String get detailSectionMoreEpisodes => 'Повеќе епизоди';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'На страниците за епизоди';

  @override
  String get detailSectionMediaInfo => 'Информации за медиумот';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Датотека, текови и проверка за директна репродукција';

  @override
  String get detailSectionSeerrGenresTags => 'Жанрови и ознаки';

  @override
  String get detailSectionSeerrStats => 'Статистика';

  @override
  String get detailSectionSeerrStreaming => 'Стриминг-сервиси';

  @override
  String get seerrStreamingOn => 'Достапно на';

  @override
  String get detailSectionSeerrRecommendations => 'Препораки';

  @override
  String get detailSectionSeerrSimilar => 'Слични наслови';

  @override
  String get detailSectionSeerrCollection => 'Банер на колекцијата';

  @override
  String get detailSectionSeerrPersonAppearances => 'Појавувања';

  @override
  String get detailSectionSeerrPersonCrew => 'Заслуги во екипата';

  @override
  String get detailSectionPersonPagesSubtitle => 'На страниците за личности';

  @override
  String get detailSectionBiography => 'Биографија';

  @override
  String get detailSectionBirthplace => 'Место на раѓање';

  @override
  String get detailSectionPersonLinks => 'Врски';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB и социјални мрежи';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Се прикажува на страниците што Minimalist ги предава на Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Гостувања';

  @override
  String get detailSectionMusicVideos => 'Музички видеа';

  @override
  String get detailSectionPlaylistOrder => 'Редослед на плејлистата';

  @override
  String get detailSectionBookGenres => 'Жанрови на книгата';

  @override
  String get detailSectionPhotoExif => 'Детали за фотографијата';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Следно: $date (С$season:Е$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Денес';

  @override
  String get upcomingEpisodeTomorrow => 'Утре';

  @override
  String get radarrCalendarRow => 'Претстојни филмови (Radarr)';

  @override
  String get sonarrCalendarRow => 'Претстојни ТВ-серии (Sonarr)';

  @override
  String get mergedCalendarRow => 'Претстојни изданија';

  @override
  String get arrCalendarsRowSubtitle => 'Календари на Radarr и Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Календар на Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Календар на Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'За $days дена',
      one: 'За $days ден',
      zero: 'Денес',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Кино';

  @override
  String get calendarReleaseDigital => 'Дигитално';

  @override
  String get calendarReleasePhysical => 'Физичко';

  @override
  String get upcomingCalendars => 'Календари со претстојни изданија';

  @override
  String get upcomingCalendarsDescription =>
      'Изберете што прикажуваат редовите на Radarr и Sonarr.';

  @override
  String get radarrCalendarShowCinema => 'Прикажете претстојни кинопремиери';

  @override
  String get radarrCalendarShowDigital =>
      'Прикажете претстојни дигитални изданија';

  @override
  String get radarrCalendarShowPhysical =>
      'Прикажете претстојни физички изданија';

  @override
  String get calendarShowReleaseDate =>
      'Прикажување датум на објавување на почетниот екран';

  @override
  String get radarrCalendarHideDownloaded =>
      'Скријте ги филмовите што се веќе на серверот';

  @override
  String get sonarrCalendarShowEpisodeInfo =>
      'Прикажување информации за епизодата';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Скријте ги епизодите што се веќе на серверот';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Спојување на календарите од Sonarr и Radarr';

  @override
  String get moveUp => 'Движете се нагоре';

  @override
  String get moveDown => 'Движете се надолу';

  @override
  String get buttonOrderHint =>
      'Користете ги стрелките за да го промените редоследот. На далечинскиот управувач, лево и десно го поместуваат означеното копче. Ако исклучите некое, тоа се спушта под останатите.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Се прикажува само додека сте во групно гледање';

  @override
  String get orientationLock => 'Заклучување на ориентацијата';

  @override
  String get fullscreen => 'Цел екран';

  @override
  String get audioBehavior => 'Аудио однесување';

  @override
  String get downmixToStereo => 'Спуштање во стерео';

  @override
  String get defaultAudioLanguage => 'Стандарден аудио јазик';

  @override
  String get fallbackAudioLanguage => 'Резервен јазик на аудиото';

  @override
  String get preferDefaultAudioTrack => 'Претпочитај стандарден аудио запис';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Ја избира патеката што датотеката ја означува како стандардна пред усогласување на јазиците.';

  @override
  String get preferAudioDescription => 'Претпочитај записи со аудио опис';

  @override
  String get preferAudioDescriptionDescription =>
      'Претпочитај ги записите со аудио опис наместо обичните записи.';

  @override
  String get autoServerDefault => 'Автоматски (стандарден сервер)';

  @override
  String get english => 'Англиски јазик';

  @override
  String get spanish => 'шпански';

  @override
  String get french => 'француски';

  @override
  String get german => 'германски';

  @override
  String get italian => 'италијански';

  @override
  String get portuguese => 'португалски';

  @override
  String get japanese => 'јапонски';

  @override
  String get korean => 'корејски';

  @override
  String get chinese => 'кинески';

  @override
  String get russian => 'руски';

  @override
  String get arabic => 'арапски';

  @override
  String get hindi => 'хинди';

  @override
  String get dutch => 'холандски';

  @override
  String get swedish => 'шведски';

  @override
  String get norwegian => 'норвешки';

  @override
  String get danish => 'дански';

  @override
  String get finnish => 'фински';

  @override
  String get polish => 'полски';

  @override
  String get ac3Passthrough => 'AC3 Passthrough';

  @override
  String get dtsPassthrough => 'DTS Passthrough';

  @override
  String get trueHdSupport => 'TrueHD поддршка';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS аудио само до AVR; бара поддршка од ресиверот и изворна песна на DTS';

  @override
  String get settingsAudioFallbackCodec => 'Резервен аудио кодек';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Изберете го целниот формат за транскодирање на повеќеканално аудио кога изворниот стрим не може да се пушти директно или да помине без обработка.';

  @override
  String get transcodeAudioCodecs => 'Аудиокодеци за транскодирање';

  @override
  String get transcodeAudioCodecsDescription =>
      'Серверот го претвора аудиото од овие формати наместо да го испраќа во изворниот формат.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Автоматско откривање\n(Препорачано)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Стандардно)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Само стерео)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Ефикасен)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Без загуби)';

  @override
  String get settingsMaxAudioChannels => 'Максимум аудио канали';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Поставете го максималниот број канали на вашиот аудио систем. Повеќеканалните стримови над овој лимит ќе бидат измешани или транскодирани.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Автоматско откривање\n(Стандардно за хардверот)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Моно';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Стерео';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Квадрофонски';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (напредно)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough на кодеци';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Овозможете ги само форматите што ги поддржува вашиот AVR или HDMI приемник.';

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
      'Како компресираниот опкружувачки звук стигнува до вашиот ТВ или ресивер.';

  @override
  String get settingsAudioDelayDecoded => 'Доцнење на аудиото (декодирано)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Се применува на секое видео кога овој уред го декодира аудиото. Негативна вредност го пушта звукот порано.';

  @override
  String get settingsAudioDelayPassthrough =>
      'Доцнење на аудиото (директно проследување)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Се применува на секое видео кога аудиото директно се проследува до вашиот ТВ или ресивер. Негативна вредност го пушта звукот порано.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Оневозможено (секогаш се декодира на овој уред)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Автоматски (според откриената поддршка на уредот)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Рачно (изберете формати подолу)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Вашиот уред на Apple сам одлучува кое аудио стигнува до ресиверот непроменето. DTS и TrueHD секогаш прво се декодираат на уредот.';

  @override
  String get settingsAudioPassthroughOutput => 'Излез за директно проследување';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Што ги пакува битните текови за HDMI-врската. Обидете се со пакувачот на апликацијата ако директното проследување е без звук или има пречки на овој уред.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Автоматски, системски пакувач (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Пакувач на апликацијата (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Апликација (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Пакувач на апликацијата само за TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Апликација (само TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Работи со повеќето телевизори и ресивери. Почнете оттука.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Обидете се со ова ако директното проследување е без звук или има пречки со автоматскиот режим.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Обидете се со ова ако TrueHD се репродуцира без Atmos во автоматскиот режим, а другите формати не се пуштаат со пакувачот на апликацијата.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Декодирање на директно проследување без звук';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Ако излезот не може да пушти запис со директно проследување и остане без звук, наместо тоа декодирајте го на овој уред.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Сведете го целото декодирано аудио на два канала.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Директно проследување на E-AC-3, вклучувајќи Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Директно проследување на DTS-HD, вклучувајќи DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Директно проследување на TrueHD, вклучувајќи Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD Passthrough';

  @override
  String get settingsDetectedAudioCapabilities => 'Откриени аудио можности';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Сè уште нема достапна снимка од можностите при извршување.';

  @override
  String get settingsAudioRouteLabel => 'Рута';

  @override
  String get settingsAudioDecodeLabel => 'Декодирање';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'HD аудио рута';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Звучник';

  @override
  String get settingsAudioRouteHeadphones => 'Слушалки';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'Ноќен режим';

  @override
  String get compressDynamicRange => 'Компресирајте го динамичкиот опсег';

  @override
  String get advancedMpv => 'Напредно mpv';

  @override
  String get enableCustomMpvConf => 'Овозможете Прилагодено mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Применете mpv.conf одредена од корисникот пред да започне репродукцијата';

  @override
  String get unsafeAdvancedMpvOptions => 'Небезбедни Напредни опции за mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Дозволете поширок сет на опции за mpv. Може да го прекине однесувањето на репродукцијата.';

  @override
  String get hardwareDecoding => 'Хардверско декодирање';

  @override
  String get hardwareDecodingSubtitle =>
      'Може да ги подобри перформансите, но може да предизвика проблеми со репродукцијата на некои уреди.';

  @override
  String get nextUpAndQueuing => 'Следно и редици';

  @override
  String get nextUpDisplay => 'Следно нагоре приказ';

  @override
  String get extended => 'Проширено';

  @override
  String get minimal => 'Минимална';

  @override
  String get nextUpTimeout => 'Следен тајмут';

  @override
  String secondsValue(int value) {
    return '$valueс';
  }

  @override
  String get mediaQueuing => 'Медиумски редици';

  @override
  String get autoQueueNextEpisodes =>
      'Автоматски редицирај ги следните епизоди';

  @override
  String get stillWatchingPrompt => 'Сè уште го гледам промптот';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'По $episodes епизоди / $hoursч';
  }

  @override
  String get resumeAndSkip => 'Продолжи и прескокни';

  @override
  String get resumeRewind => 'Продолжи со премотување назад';

  @override
  String get unpauseRewind => 'Откажете го премотувањето назад';

  @override
  String get fiveSeconds => '5 секунди';

  @override
  String get tenSeconds => '10 секунди';

  @override
  String get fifteenSeconds => '15 секунди';

  @override
  String get thirtySeconds => '30 секунди';

  @override
  String get skipBackLength => 'Прескокнете ја должината на грбот';

  @override
  String get skipForwardLength => 'Прескокнете ја должината нанапред';

  @override
  String get customMpvConfPath => 'Прилагодена патека mpv.conf';

  @override
  String get notSetMpvConf =>
      'Не е поставено. Moonfin ќе проба стандардно mpv.conf во папките со апликации/податоци.';

  @override
  String get selectMpvConf => 'Изберете mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Поставките за стил (големина, боја, поместување) се применуваат на текстуални преводи (SRT, VTT, TTML). Преводите на ASS/SSA користат сопствен вграден стајлинг освен ако „ASS/SSA Direct Play“ не е исклучено. Битмап преводи (PGS, DVB, VobSub) не може да се рестилизираат.';

  @override
  String get defaultSubtitleLanguage => 'Стандарден јазик на преводи';

  @override
  String get subtitleDownloadLanguages => 'Јазици за преземање титлови';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Јазици што ќе се пребаруваат при преземање титлови, најмногу 5. „Автоматски“ пребарува еден јазик избран од вашиот стандарден јазик за титлови или од видеото.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Претпочитан секундарен јазик за титлови';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Прикажувајте втора патека за титлови истовремено. Менито за титлови потоа прво ќе ве праша за примарната или секундарната патека';

  @override
  String get defaultToNoSubtitles => 'Стандардно е без преводи';

  @override
  String get turnOffSubtitlesByDefault => 'Стандардно исклучете ги преводите';

  @override
  String get subtitleSize => 'Големина на титл';

  @override
  String get primarySubtitleSlot => 'Примарен запис';

  @override
  String get secondarySubtitleSlot => 'Секундарен запис';

  @override
  String get secondarySubtitleTrack => 'Секундарни титлови';

  @override
  String get secondaryDelayAdjustment =>
      'Приспособување на секундарното доцнење';

  @override
  String decreaseValue(String setting) {
    return 'Намалете: $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Зголемете: $setting';
  }

  @override
  String get textFillColor => 'Боја за пополнување на текст';

  @override
  String get backgroundColor => 'Боја на позадината';

  @override
  String get textStrokeColor => 'Боја на текстуален удар';

  @override
  String get subtitleCustomization => 'Приспособување на титл';

  @override
  String get subtitleCustomizationDescription =>
      'Приспособете го изгледот на титлите';

  @override
  String get subtitleMode => 'Режим на преводите';

  @override
  String get subtitleModeFlagged => 'Означени';

  @override
  String get subtitleModeAlways => 'Секогаш';

  @override
  String get subtitleModeForeign => 'Странски';

  @override
  String get subtitleModeForced => 'Принудни';

  @override
  String get subtitleModeFlaggedDescription =>
      'Ги пушта записите означени во метаподатоците на медиумската датотека како „стандардни“ или „принудни“.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Автоматски вчитува и прикажува преводи секогаш кога започнува видео.';

  @override
  String get subtitleModeForeignDescription =>
      'Автоматски ги вклучува преводите ако стандардниот аудио запис е на странски јазик.';

  @override
  String get subtitleModeForcedDescription =>
      'Вчитува само преводи што се експлицитно означени со принудното знаменце во метаподатоците.';

  @override
  String get subtitleModeNoneDescription =>
      'Целосно го оневозможува автоматското вчитување преводи.';

  @override
  String get fallbackSubtitleLanguage => 'Резервен јазик на преводите';

  @override
  String get subtitleStream => 'Стрим на преводите';

  @override
  String get subtitlePreviewText =>
      'Брзата кафена лисица го прескокнува мрзливото куче';

  @override
  String get verticalOffset => 'Вертикално поместување';

  @override
  String get pgsDirectPlay => 'PGS директно пуштање';

  @override
  String get directPlayPgsSubtitles => 'Директна репродукција на PGS преводи';

  @override
  String get assSsaDirectPlay => 'Директна игра ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Директна репродукција на ASS/SSA преводи';

  @override
  String get white => 'Бело';

  @override
  String get black => 'Црното';

  @override
  String get yellow => 'Жолта';

  @override
  String get green => 'Зелена';

  @override
  String get cyan => 'цијан';

  @override
  String get red => 'Црвено';

  @override
  String get transparent => 'Транспарентен';

  @override
  String get semiTransparentBlack => 'Полупроѕирна црна боја';

  @override
  String get semiTransparentWhite => 'Полупроѕирна бела';

  @override
  String get lightGray => 'Светлосива';

  @override
  String get darkGray => 'Темносива';

  @override
  String get blue => 'Сина';

  @override
  String get magenta => 'Магента';

  @override
  String get global => 'Глобална';

  @override
  String get desktop => 'Десктоп';

  @override
  String get mobile => 'Мобилен';

  @override
  String get tv => 'ТВ';

  @override
  String loadedProfileSettings(String profile) {
    return 'Вчитани се поставките за профилот $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Неуспешно вчитување на поставките за профилот $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Локалните поставки се синхронизирани со профилот $profile.';
  }

  @override
  String get syncing => 'Се синхронизира...';

  @override
  String resetProfileTitle(String profile) {
    return 'Да се ресетира $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Ова го брише профилот $profile од серверот и ги враќа сите синхронизирани поставки на овој уред на стандардните вредности.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Ова ги брише сите зачувани профили од серверот и ги враќа сите синхронизирани поставки на овој уред на стандардните вредности.';

  @override
  String profileReset(String profile) {
    return 'Профилот $profile е ресетиран на стандардните вредности.';
  }

  @override
  String get resetRatingsTitle => 'Да се ресетираат оценките?';

  @override
  String get resetRatingsDescription =>
      'Ова ги враќа сите поставки за оценки на стандардните вредности, вклучувајќи ги изворите што се прикажуваат и нивниот редослед.';

  @override
  String get ratingsReset =>
      'Оценките се ресетирани на стандардните вредности.';

  @override
  String failedToResetProfile(String profile) {
    return 'Не успеа ресетирањето на профилот $profile.';
  }

  @override
  String get profileSyncHidden => 'Сокриена синхронизација на профилот';

  @override
  String get enablePluginSyncDescription =>
      'Овозможете Синхронизација на приклучокот за сервер во поставките за приклучоци за да се прикажат контролите на профилот овде.';

  @override
  String get quality => 'Квалитет';

  @override
  String get defaultDownloadQuality => 'Стандарден квалитет на преземање';

  @override
  String get network => 'Мрежа';

  @override
  String get wifiOnlyDownloads => 'Преземања само за WiFi';

  @override
  String get tvOfflineDownloads => 'Овозможете офлајн преземања';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Прикажувајте опции за преземање на страниците за наслови';

  @override
  String get reportDownloadsActivity => 'Прикажи ги преземањата на серверот';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Дозволете му на администраторот на серверот да ги гледа вашите транскодирани преземања во таблата';

  @override
  String get onlyDownloadOnWifi => 'Преземете само кога сте поврзани на WiFi';

  @override
  String get storage => 'Складирање';

  @override
  String get storageUsed => 'Искористено складирање';

  @override
  String get manage => 'Управувај';

  @override
  String get calculating => 'Се пресметува...';

  @override
  String get downloadLocation => 'Локација за преземање';

  @override
  String get defaultLabel => 'Стандардно';

  @override
  String get sdCard => 'SD-картичка';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android му дозволува на Moonfin да запишува само во папките што му припаѓаат, а овој уред нема пренослива меморија. Вклучете ја опцијата „Зачувајте во папката Преземања“ погоре за да ги чувате преземањата на место достапно и за други апликации.';

  @override
  String get saveToDownloadsFolder => 'Зачувајте во папката Преземања';

  @override
  String get downloadsVisibleToOtherApps =>
      'Преземања/Moonfin — видливи за други апликации';

  @override
  String get dangerZone => 'Опасна зона';

  @override
  String get clearAllDownloads => 'Исчистете ги сите преземања';

  @override
  String get original => 'Оригинален';

  @override
  String get changeDownloadLocation => 'Променете ја локацијата за преземање';

  @override
  String get changeDownloadLocationDescription =>
      'Новите преземања ќе се зачуваат во избраната папка. Постоечките преземања ќе останат на нивната моментална локација и може да се управуваат од поставките за складирање.';

  @override
  String get confirm => 'Потврди';

  @override
  String get cannotWriteToFolder =>
      'Не може да се запише во избраната папка. Изберете друга локација или доделете дозволи за складирање.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Да се ​​зачува во папката Преземања?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Преземените медиуми ќе се зачуваат во Downloads/Moonfin на вашиот уред. Овие датотеки ќе бидат видливи за други апликации како што се вашата галерија или музички плеер.\n\nПостојните преземања ќе останат на нивната моментална локација.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Транскодирање: преостанатото време е недостапно';

  @override
  String get enable => 'Овозможи';

  @override
  String get clearAllDownloadsWarning =>
      'Ова ќе ги избрише сите преземени медиуми и не може да се врати.';

  @override
  String get clearAll => 'Исчисти ги сите';

  @override
  String get navigationStyle => 'Стил на навигација';

  @override
  String get topBar => 'Топ бар';

  @override
  String get leftSidebar => 'Лева странична лента';

  @override
  String get showShuffleButton => 'Прикажи копче за мешање';

  @override
  String get showGenresButton => 'Копче за прикажување жанрови';

  @override
  String get showFavoritesButton => 'Копче за прикажување омилени';

  @override
  String get showLiveTvButton => 'Прикажете копче за ТВ во живо';

  @override
  String get showDownloadsButton => 'Прикажувајте копче за преземања';

  @override
  String get showLibrariesInButton => 'Прикажи библиотеки во лентата со алатки';

  @override
  String get showLibrariesIndividually =>
      'Прикажете ги библиотеките поединечно';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Прикажувајте ја секоја библиотека како посебно копче во лентата за навигација наместо во менито „Библиотеки“';

  @override
  String get navbarAlwaysExpanded =>
      'Секогаш прошируј ги ознаките во навигацијата';

  @override
  String get showSeerrButton => 'Прикажи го копчето Seerr';

  @override
  String get navbarOpacity => 'Непроѕирност на навигација';

  @override
  String get navbarColor => 'Боја на лентата за навигација';

  @override
  String get mediaBarOverlayColor => 'Боја на слојот';

  @override
  String get mediaBarOverlayOpacity => 'Непроѕирност на слојот';

  @override
  String get gray => 'Греј';

  @override
  String get darkBlue => 'Темно сина';

  @override
  String get purple => 'Виолетова';

  @override
  String get teal => 'ТЕАЛ';

  @override
  String get navy => 'Морнарица';

  @override
  String get charcoal => 'Јаглен';

  @override
  String get brown => 'Браун';

  @override
  String get darkRed => 'Темно црвено';

  @override
  String get darkGreen => 'Темно зелена';

  @override
  String get slate => 'Шкрилец';

  @override
  String get indigo => 'Индиго';

  @override
  String get libraryDisplay => 'Приказ на библиотека';

  @override
  String get posterLabel => 'Постер';

  @override
  String get thumbnailLabel => 'Сликичка';

  @override
  String get bannerLabel => 'Банер';

  @override
  String get overridePerLibrarySettings => 'Отфрли ги поставките за библиотека';

  @override
  String get applyImageTypeToAllLibraries =>
      'Применете го типот на слика на сите библиотеки';

  @override
  String get multiServerLibraries => 'Библиотеки со повеќе сервери';

  @override
  String get showLibrariesFromAllServers =>
      'Прикажи библиотеки од сите поврзани сервери';

  @override
  String get mergeLibrariesByType =>
      'Спојте ги библиотеките за филмови и ТВ-емисии';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Кога библиотеките од повеќе сервери се вклучени, прикажувајте една библиотека „Филмови“ и една библиотека „ТВ-емисии“ за сите сервери. Наслов што се наоѓа на повеќе сервери се прикажува само еднаш.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На $count сервери',
      one: 'На $count сервер',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Не е променето на $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Неодамна додадени и објавени';

  @override
  String get hideWatchedInRecentRows => 'Сокријте ги изгледаните';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Сокријте ги изгледаните содржини од редовите „Неодамна додадени“ и „Неодамна објавени“ на почетната страница.';

  @override
  String get mergeRecentRowsByType => 'Спојување на скорешните редови по тип';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Спојте ги одделните библиотеки од ист тип за редовите „Неодамна додадени“ и „Неодамна објавени“ на почетната страница.';

  @override
  String get libraryView => 'Приказ на библиотеката';

  @override
  String get libraryStyle => 'Стил на видеобиблиотеката';

  @override
  String get libraryStyleDescription =>
      '„Класичен“ е оригиналното заглавие со копчиња со икони. „Модерен“ ги става пребарувањето и означените копчиња за подредување, групирање и филтрирање во една лента. „Прицврстен“ ги преместува контролите и буквите во страничен панел.';

  @override
  String get libraryStyleDescriptionPhone =>
      '„Класичен“ е оригиналното заглавие со копчиња со икони. „Модерен“ додава означени копчиња за подредување, групирање и филтрирање под пребарувањето. „Прицврстен“ ги држи контролите во лента на дното на екранот.';

  @override
  String get libraryStyleClassic => 'Класичен';

  @override
  String get libraryStyleModern => 'Модерен';

  @override
  String get libraryStyleDocked => 'Вкотвена';

  @override
  String get bookLibraryStyle => 'Стил на библиотеката за книги';

  @override
  String get bookLibraryStyleDescription =>
      '„Класичен“ ги прикажува оригиналните полици под истакнат наслов. „Читална“ го става во преден план она што го читате на големи картички. „Книжарница“ овозможува прелистување на целата библиотека во мрежа.';

  @override
  String get bookLibraryStyleClassic => 'Класичен';

  @override
  String get bookLibraryStyleReadingRoom => 'Читална';

  @override
  String get bookLibraryStyleBookstore => 'Книжарница';

  @override
  String get musicLibraryStyle => 'Стил на музичката библиотека';

  @override
  String get musicLibraryStyleDescription =>
      '„Класичен“ ги прикажува оригиналните редови под картичката „Продолжете од каде што застанавте“. „Брз пристап“ започнува со мрежа од вашите неодамнешни албуми и плејлисти. „Имерзивен“ го става во преден план албумот што го слушате.';

  @override
  String get musicLibraryStyleClassic => 'Класичен';

  @override
  String get musicLibraryStyleQuickAccess => 'Брз пристап';

  @override
  String get musicLibraryStyleImmersive => 'Имерзивен';

  @override
  String get jumpBackIn => 'Продолжете со слушање';

  @override
  String get yourPlaylists => 'Вашите плејлисти';

  @override
  String get fromThisAlbum => 'Од овој албум';

  @override
  String get searchMusic => 'Пребарајте музика';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count серијали',
      one: '$count серијал',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count во тек';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Разгледајте ги сите $count наслови',
      one: 'Разгледајте ги сите $count наслови',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Пребарајте книги';

  @override
  String get libraryShowLabel => 'Приказ';

  @override
  String get libraryAToZ => 'А до Ш';

  @override
  String get libraryJumpToLetter => 'Прејдете на буква';

  @override
  String get groupItemsIntoCollections => 'Групирај ги ставките во колекции';

  @override
  String get hideCollectionAssociatedItems =>
      'Скриј ги ставките поврзани со колекција при прегледување на библиотеките';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Известување за групирање на библиотеката';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'За да ја користите оваа поставка, проверете дали поставките на библиотеката „Групирај ги филмовите во колекции“ и/или „Групирај ги сериите во колекции“ се овозможени во поставките за приказ на вашата библиотека на вашиот Jellyfin или Emby сервер.';

  @override
  String get libraryVisibility => 'Видливост на библиотеката';

  @override
  String get libraryVisibilityDescription =>
      'Вклучете ја видливоста на почетната страница по библиотека. Рестартирајте го Moonfin за да стапат на сила промените.';

  @override
  String get showInNavigation => 'Прикажи во навигацијата';

  @override
  String get showInLatestMedia => 'Прикажи во најновите медиуми';

  @override
  String get libraryOrder => 'Редослед на библиотеките';

  @override
  String get libraryOrderSubtitle =>
      'Изберете го редоследот на вашите библиотеки';

  @override
  String get libraryOrderDescription =>
      'Вашите библиотеки се прикажуваат по овој редослед во Мои медиуми, во редовите со неодамна додадени содржини и во лентата за навигација. Редоследот се зачувува на вашата серверска сметка, па го користат и другите апликации во кои ќе се пријавите.';

  @override
  String get libraryOrderTvHint =>
      'Притиснете лево или десно за да ја поместите означената библиотека.';

  @override
  String get libraryOrderSaveFailed =>
      'Не можеше да се зачува редоследот на библиотеките';

  @override
  String get sourceLibraries => 'Изворни библиотеки';

  @override
  String get sourceCollections => 'Изворни колекции';

  @override
  String get excludedGenres => 'Исклучени жанрови';

  @override
  String get selectAll => 'Изберете Сите';

  @override
  String itemsSelected(int count) {
    return '$count избрани';
  }

  @override
  String get mediaBar => 'Медиумска лента';

  @override
  String get mediaSources => 'Извори на медиумите';

  @override
  String get behavior => 'Однесување';

  @override
  String get seconds => 'секунди';

  @override
  String get mediaBarMode => 'Стил на медиумска лента';

  @override
  String get mediaBarModeDescription =>
      'Изберете помеѓу различни стилови на медиумска лента или исклучете ја медиумската лента';

  @override
  String get peekHomeRows => 'Делумен приказ на редовите од Почетна';

  @override
  String get peekHomeRowsDescription =>
      'Прикажете ја горната половина од првиот ред на долниот раб од медиумската лента';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'МакД';

  @override
  String get mediaBarModeOff => 'Исклучено';

  @override
  String get mediaBarModeBookshelf => 'Полица за книги';

  @override
  String get mediaBarModeGallery => 'Галерија';

  @override
  String get mediaBarModeBanner => 'Банер';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Овозможи медиумска лента';

  @override
  String get showFeaturedContentSlideshow =>
      'Прикажи слајдшоу на истакната содржина дома';

  @override
  String get contentType => 'Тип на содржина';

  @override
  String get mediaBarSourceType => 'Извор';

  @override
  String get mediaBarSourceRandom => 'Случаен избор';

  @override
  String get mediaBarSortOrder => 'Редослед на подредување';

  @override
  String get mediaBarSortOrderDescription =>
      'Редослед по кој се прикажуваат избраните слајдови на медиумската лента';

  @override
  String get mediaBarSortDefault => 'Стандардно од изворот';

  @override
  String get mediaBarSortRandom => 'Случаен избор';

  @override
  String get mediaBarSortDateAddedNewest =>
      'Датум на додавање (најновите први)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Датум на додавање (најстарите први)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Датум на излегување (најнови прво)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Датум на излегување (најстари прво)';

  @override
  String get mediaBarNewReleaseBanner => 'Банер за нови изданија';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Колку долго по емитувањето една епизода и понатаму се смета за нова.';

  @override
  String get mediaBarNewSeries => 'Нова серија';

  @override
  String get mediaBarNewSeason => 'Нова сезона';

  @override
  String get mediaBarNewEpisode => 'Нова епизода';

  @override
  String get mediaBarNewEpisodes => 'Нови епизоди';

  @override
  String get mediaBarNewMovie => 'Нов филм';

  @override
  String get mediaBarNewReleasesSection => 'Нови изданија';

  @override
  String get mediaBarSourceNewReleasesAll => 'Нови изданија';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Означувајте нови серии, сезони, епизоди и филмови.';

  @override
  String get mediaBarNewReleaseKinds => 'Ознаки';

  @override
  String get mediaBarNewEpisodeDays => 'Период за нова епизода';

  @override
  String get mediaBarNewMovieDays => 'Период за нов филм';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Колку долго филмот останува означен како нов по премиерата. Кинофилмовите често пристигнуваат на серверите подолго време по нивното објавување, па поставете подолг период отколку за епизодите.';

  @override
  String get mediaBarNewMovieDetail => 'Прикажувајте слоган';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Под ознаката „Нов филм“, прикажувајте го слоганот на филмот. Ако нема слоган, ознаката останува сама.';

  @override
  String get mediaBarFollowedFirst => 'Прво сериите што ги следите';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Сериите што сте ги започнале или означиле како омилени се прикажуваат први.';

  @override
  String get moviesAndTvShows => 'Филмови и ТВ серии';

  @override
  String get moviesOnly => 'Само филмови';

  @override
  String get tvShowsOnly => 'Само ТВ емисии';

  @override
  String get itemCount => 'Број на ставки';

  @override
  String get noneSelected => 'Никој не е избран';

  @override
  String get noneExcluded => 'Никој исклучен';

  @override
  String get autoAdvance => 'Автоматско напредување';

  @override
  String get autoAdvanceSlides => 'Автоматски преминете на следниот слајд';

  @override
  String get autoAdvanceInterval => 'Интервал за автоматско напредување';

  @override
  String get trailerPreview => 'Преглед на трејлер';

  @override
  String get autoPlayTrailers =>
      'Автоматска репродукција на трејлери во лентата за медиуми по 3 секунди';

  @override
  String get trailerAudio => 'Аудио на трејлерите';

  @override
  String get enableTrailerAudio =>
      'Овозможи аудио за трејлерите во медиумската лента';

  @override
  String get trailerVolume => 'Јачина на звук на трејлерите';

  @override
  String get trailerVolumeDescription =>
      'Јачина на звукот на трејлерите во медиумската лента';

  @override
  String get trailerCaptions => 'Титлови за трејлери';

  @override
  String get trailerCaptionsDescription =>
      'Прикажете титлови на трејлерите на YouTube';

  @override
  String get episodePreview => 'Преглед на епизода';

  @override
  String get mediaPreview => 'Преглед на медиуми';

  @override
  String get episodePreviewDescription =>
      'Пуштете 30 секунди внатрешен преглед на фокусирани, лебдечки или долго притиснати картички';

  @override
  String get mediaPreviewDescription =>
      'Пуштете 30 секунди внатрешен преглед на фокусирани, лебдечки или долго притиснати картички';

  @override
  String get previewAudio => 'Преглед на аудио';

  @override
  String get enablePreviewAudio =>
      'Овозможете аудио за преглед на трејлери и епизоди';

  @override
  String get previewVolume => 'Јачина на звук на прегледите';

  @override
  String get previewVolumeDescription =>
      'Колку гласно се репродуцираат медиумските прегледи на картичките';

  @override
  String get latestMedia => 'Најнови медиуми';

  @override
  String get recentlyReleased => 'Неодамна објавени';

  @override
  String get recentlyReleasedSeriesType =>
      'Подредување на неодамна објавени серии';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Подредете ги редовите со неодамна објавени серии на почетната страница според датумот на емитување на серијата, последната сезона или последната епизода';

  @override
  String get myMedia => 'Мои медиуми';

  @override
  String get myMediaSmall => 'Мои медиуми (мали)';

  @override
  String get continueWatching => 'Продолжи со гледање';

  @override
  String get resumeAudio => 'Продолжи со аудио';

  @override
  String get resumeBooks => 'Книги за биографија';

  @override
  String get activeRecordings => 'Активни снимки';

  @override
  String get playlists => 'Плејлисти';

  @override
  String get liveTV => 'ТВ во живо';

  @override
  String get favoriteChannels => 'Омилени канали';

  @override
  String get resetToDefaults => 'Ресетирање на стандардните';

  @override
  String get homeRowPosterSize => 'Големина на постер за домашен ред';

  @override
  String get configureImageTypeForEachRow =>
      'Конфигурирајте го типот на слика за секој овозможен почетен ред';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Спојте Продолжи со гледање и Следно';

  @override
  String get combineBothRows =>
      'Комбинирајте ги двата реда во еден домашен дел';

  @override
  String get continueWatchingDefaultAction => 'Стандардно дејство';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Што се случува при избор на ставка од „Продолжете со гледање“ или „Следно на ред“';

  @override
  String get goToDetailsScreen => 'Отворете детали';

  @override
  String get playImmediately => 'Пуштете веднаш';

  @override
  String get nextUpMaxDays => 'Максимален број денови во „Следно на ред“';

  @override
  String get nextUpMaxDaysDescription =>
      'Колку долго серијата останува во „Следно на ред“ по последното гледање';

  @override
  String daysValue(int days) {
    return '$days дена';
  }

  @override
  String get fullScreenRows => 'Проширени почетни редови';

  @override
  String get fullScreenRowsDescription =>
      'Ограничи ги почетните редови на 1 ред по екран';

  @override
  String get homeRowsPadding => 'Растојание меѓу редовите';

  @override
  String get homeRowsPaddingDescription =>
      'Приспособете го растојанието меѓу редовите на почетната страница';

  @override
  String get homeRowsPaddingClassic => 'Растојание за класични редови';

  @override
  String get homeRowsPaddingModern => 'Растојание за модерни редови';

  @override
  String get homeRowsGenresAndStudios => 'Жанрови и студија';

  @override
  String get homeRowsExternalLists => 'Надворешни списоци';

  @override
  String get homeRowsStreamingServices => 'Стриминг-сервиси';

  @override
  String get perRowSettings => 'Поставки по ред';

  @override
  String get autoLogin => 'Автоматско најавување';

  @override
  String get lastUser => 'Последен корисник';

  @override
  String get currentUser => 'Тековен корисник';

  @override
  String get alwaysAuthenticate => 'Секогаш автентицирај';

  @override
  String get requirePasswordWithToken =>
      'Барајте лозинка дури и со зачуван токен';

  @override
  String get confirmExit => 'Потврдете Излез';

  @override
  String get showConfirmationBeforeExiting =>
      'Покажете потврда пред да излезете';

  @override
  String get blockContentWithRatings =>
      'Блокирајте содржини со следните оценки:';

  @override
  String get noContentRatingsFound =>
      'Сè уште не се пронајдени оценки за содржина на овој сервер.';

  @override
  String get couldNotLoadServerRatings =>
      'Не може да се вчитаат оцените на серверот. Се прикажуваат само зачуваните оценки.';

  @override
  String get couldNotRefreshRatings =>
      'Не може да се освежат оценките од серверот. Се прикажуваат зачуваните оценки.';

  @override
  String get enablePinCode => 'Овозможи PIN код';

  @override
  String get pinSynced => 'PIN е синхронизиран';

  @override
  String get pinResetFailed =>
      'PIN-кодот на серверот не можеше да се избрише. Ако сè уште е поставен, побарајте од администраторот на серверот да го отстрани.';

  @override
  String get requirePinToAccess => 'Потребен е PIN за пристап до вашата сметка';

  @override
  String get changePin => 'Променете го PIN-от';

  @override
  String get setNewPinCode => 'Поставете нов ПИН-код';

  @override
  String get removePin => 'Отстранете го PIN-кодот';

  @override
  String get removePinProtection => 'Отстранете ја заштитата со PIN кодот';

  @override
  String get screensaver => 'Заштитник на екранот';

  @override
  String get inAppScreensaver => 'Заштитник на екран во апликација';

  @override
  String get enableBuiltInScreensaver =>
      'Овозможете го вградениот заштитник на екранот';

  @override
  String get mode => 'Режим';

  @override
  String get libraryArt => 'Библиотечна уметност';

  @override
  String get logo => 'Лого';

  @override
  String get clock => 'Часовник';

  @override
  String get timeout => 'Тајмаут';

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get dimmingLevel => 'Ниво на затемнување';

  @override
  String get screensaverDuringAudio => 'Прикажување при музика и аудиокниги';

  @override
  String get screensaverDuringAudioDescription =>
      'Дозволете чуварот на екранот да се активира додека се репродуцира аудио, за омотите да не стојат на екранот со часови.';

  @override
  String get sleepAfterIdle => 'Дозволете мирување на ТВ по';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Затворете ја Moonfin по ова време без притисок на копче за да можат чуварот на екранот и тајмерот за мирување на вашиот ТВ да ја преземат контролата. Сѐ што е паузирано прво се запира за да се зачува точката на продолжување.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'По ова време без притискање копче, препуштете го екранот на чуварот на екранот и на поставките за мирување на вашиот Apple TV. Moonfin останува отворен, за да продолжите точно таму каде што застанавте.';

  @override
  String get maxAgeRating => 'Максимална возрасна оценка';

  @override
  String get any => 'Било кој';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Потребна оцена за возраста';

  @override
  String get onlyShowRatedContent => 'Прикажи само оценети содржини';

  @override
  String get displayClockDuringScreensaver =>
      'Приказ на часовникот за време на заштитниот екран';

  @override
  String get clockModeStatic => 'Статичен';

  @override
  String get clockModeBouncing => 'Отскокнувачки';

  @override
  String get screensaverGeneralSettings => 'Општи поставки';

  @override
  String get screensaverVisualComponents => 'Визуелни компоненти';

  @override
  String get screensaverLibraryContent => 'Содржина на библиотеката';

  @override
  String get screensaverBackdrop => 'Заднина';

  @override
  String get screensaverBackdropBlack => 'Црното';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Мирно';

  @override
  String get screensaverBackdropNeonPulse => 'Неонски пулс';

  @override
  String get screensaverBackdropAurora => 'Аурора';

  @override
  String get screensaverAdditionalComponent => 'Дополнителна компонента';

  @override
  String get screensaverComponentMoonfinLogo => 'Лого на Moonfin';

  @override
  String get screensaverComponentRunner => 'Тркач';

  @override
  String get screensaverComponentMovement => 'Движење на компонентата';

  @override
  String get screensaverComponentPosition => 'Позиција на компонентата';

  @override
  String get screensaverComponentSize => 'Големина на компонентата';

  @override
  String get screensaverSourceLibrariesDefault => 'Сите (стандардно)';

  @override
  String get rottenTomatoesCritics => 'Расипани домати (критичари)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (публика)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Метакритик';

  @override
  String get metacriticUser => 'Метакритик (корисник)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Кутија со писмо';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Оценка на заедницата';

  @override
  String get ratings => 'Оценки';

  @override
  String get additionalRatings => 'Дополнителни оценки';

  @override
  String get mdblistWatchingNow => 'Се гледа на MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count гледаат';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users гледаат сега · $movies филмови · $shows серии';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users гледаа денес · $movies филмови · $shows серии';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Прикажи оцени од MDBList и TMDB';

  @override
  String get ratingLabels => 'Рејтинг етикети';

  @override
  String get showLabelsNextToIcons => 'Прикажи етикети до иконите за оценување';

  @override
  String get ratingBadges => 'Значки за рејтинг';

  @override
  String get showDecorativeBadges => 'Прикажи украсни значки зад оценките';

  @override
  String get episodeRatings => 'Оценки за епизоди';

  @override
  String get showRatingsOnEpisodes => 'Прикажи оценки за поединечни епизоди';

  @override
  String get ratingSources => 'Извори за рејтинг';

  @override
  String get ratingSourcesDescription =>
      'Овозможете ги и преуредите ги изворите за оценување прикажани низ апликацијата';

  @override
  String get pluginDetected => 'Откриен е приклучокот';

  @override
  String get pluginNotDetected => 'Приклучокот не е откриен';

  @override
  String get pluginNotDetectedDescription =>
      'Приклучокот за серверот во моментов не е откриен. Локалните поставки сè уште ги користат нивните зачувани вредности или вградените стандардни поставки.';

  @override
  String get moonbaseAddress => 'Адреса на Moonbase';

  @override
  String get pluginConnected => 'Поврзано';

  @override
  String pluginConnectedVersion(String version) {
    return 'Поврзано, верзија $version';
  }

  @override
  String get pluginSyncOn => 'Вклучена синхронизација';

  @override
  String get pluginSyncOff => 'Исклучена синхронизација';

  @override
  String get syncProfileDescription =>
      'Овој уред се синхронизира со профилот што ќе го изберете сѐ додека не изберете друг.';

  @override
  String get profileAppliesEverywhere => 'Се применува насекаде';

  @override
  String get profileOverridesGlobal => 'Ги заменува глобалните поставки';

  @override
  String get profileThisDevice => 'Овој уред';

  @override
  String get profileLoad => 'Вчитајте';

  @override
  String get profileLoadSubtitle => 'Од серверот на овој уред';

  @override
  String get profileSaveSubtitle => 'Од овој уред кон серверот';

  @override
  String resetNamedProfile(String profile) {
    return 'Ресетирајте го профилот $profile';
  }

  @override
  String get recentRequests => 'Неодамнешни барања';

  @override
  String get recentlyAdded => 'Неодамна додадено';

  @override
  String get trending => 'Во тренд';

  @override
  String get popularMovies => 'Популарни филмови';

  @override
  String get movieGenres => 'Филмски жанрови';

  @override
  String get upcomingMovies => 'Претстојни филмови';

  @override
  String get studios => 'Студија';

  @override
  String get popularSeries => 'Популарни серии';

  @override
  String get seriesGenres => 'Жанрови на серии';

  @override
  String get upcomingSeries => 'Претстојната серија';

  @override
  String get networks => 'Мрежи';

  @override
  String get tags => 'Тагови';

  @override
  String get genresAndTags => 'Жанрови и ознаки';

  @override
  String get seerrDiscoveryRows => 'Редови за откривање во Seerr';

  @override
  String get seerrDiscoverSliders => 'Лизгачи за откривање на Seerr';

  @override
  String get yourWatchlist => 'Вашата листа за гледање';

  @override
  String get resetRowsToDefaults => 'Ресетирајте ги редовите на стандардни';

  @override
  String get enableSeerr => 'Овозможи Seerr';

  @override
  String get showSeerrInNavigation =>
      'Прикажи Seerr во навигацијата (потребен е приклучок за сервер)';

  @override
  String get seerrUnavailable =>
      'Недостапно затоа што поддршката за Seerr приклучокот за серверот е оневозможена.';

  @override
  String get nsfwFilter => 'NSFW филтер';

  @override
  String get hideAdultContent => 'Сокријте содржини за возрасни во резултатите';

  @override
  String get showMissingCollectionItems =>
      'Прикажете ги ставките што недостасуваат во колекцијата';

  @override
  String get showMissingCollectionItemsDesc =>
      'Вклучете ги ставките што недостасуваат на страниците за колекции';

  @override
  String get showSeerrAvailabilityBadges =>
      'Прикажете значки за достапност на Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Прикажувајте го статусот на Seerr на постерите и сезоните низ целата апликација';

  @override
  String get seerrBadgeStyle => 'Стил на значка';

  @override
  String get seerrBadgeStyleDescription =>
      'Значката ја става точката на Seerr во агол. Банерот го прикажува статусот долж горниот раб на постерот.';

  @override
  String get seerrBadgeStyleBadge => 'Значка';

  @override
  String get seerrNotificationsSection => 'Известувања';

  @override
  String get seerrNotifyNewRequestsTitle => 'Известувања за нови барања';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Извести ме кога некој ќе поднесе барање';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Ажурирања на барањата';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Одобрени, одбиени и додадени во вашата библиотека';

  @override
  String get seerrNotifyIssuesTitle => 'Ажурирања на проблемите';

  @override
  String get seerrNotifyIssuesSubtitle => 'Нови проблеми, одговори и решенија';

  @override
  String get seerrNotifyNewMediaTitle => 'Додадени нови содржини';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Сѐ ново што ќе се додаде во библиотеката на серверот';

  @override
  String get seerrTestNotification => 'Испратете пробно известување';

  @override
  String get seerrTestNotificationDesc =>
      'Проверете ја испораката на push-известувања во апликацијата и во заднина';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString уреди',
      one: '$countString уред',
    );
    return 'Испратено до $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Известувањето во апликацијата е испратено. Push-известувањата на серверот не се овозможени.';

  @override
  String get seerrTestNotificationFailed =>
      'Пробното известување не можеше да се испрати';

  @override
  String get seerrPushServerStatus => 'Push од серверот';

  @override
  String get seerrPushDeviceStatus => 'Push на уредот';

  @override
  String get seerrPushDeviceRegistered => 'Регистриран';

  @override
  String get seerrPushDeviceNotRegistered => 'Не е регистриран';

  @override
  String get notificationsTitle => 'Известувања';

  @override
  String get notificationsSettingsSubtitle =>
      'Известувања од вашиот сервер, тивки часови и историја';

  @override
  String get notificationsSeerrLink =>
      'Изберете какви известувања за барања, проблеми и библиотеки сакате да добивате';

  @override
  String get notificationsLibrarySection => 'Библиотека';

  @override
  String get notificationsNewEpisodes => 'Нови епизоди';

  @override
  String get notificationsNewEpisodesDescription =>
      'За филмови секогаш добивате известувања. Сериите што ги гледате се оние што сте ги означиле како омилени или сте ги започнале.';

  @override
  String get notificationsNewEpisodesAll => 'Сите серии';

  @override
  String get notificationsNewEpisodesWatching => 'Само серии што ги гледам';

  @override
  String get notificationsRecordings => 'Снимки';

  @override
  String get notificationsRecordingsSubtitle =>
      'Кога закажаното снимање ќе заврши или нема да успее';

  @override
  String get notificationsOtherSection => 'Друго';

  @override
  String get quietHours => 'Тивки часови';

  @override
  String get quietHoursSubtitle =>
      'Задржувајте ги известувањата на телефонот и испраќајте едно резиме кога ќе завршат';

  @override
  String get quietHoursStart => 'Почнува';

  @override
  String get quietHoursEnd => 'Завршува';

  @override
  String get notificationHistory => 'Историја на известувања';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString непрочитани',
      one: '$countString непрочитано',
      zero: 'Нема непрочитани',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Сѐ уште нема известувања';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString уреди',
      one: '$countString уред',
    );
    return 'Испратено до $_temp0.';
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
      other: '$countString уреди повеќе не се регистрирани и се отстранети.',
      one: '$countString уред повеќе не е регистриран и е отстранет.',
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
      other: 'Не можеше да се воспостави врска со $countString уреди.',
      one: 'Не можеше да се воспостави врска со $countString уред.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Известувањето во апликацијата е испратено. Нема регистрирани уреди за push-известувања.';

  @override
  String get notificationChannelGeneral => 'Општо';

  @override
  String get notificationChannelRequests => 'Нови барања';

  @override
  String get notificationChannelRequestUpdates => 'Ажурирања за барања';

  @override
  String get notificationChannelIssues => 'Проблеми';

  @override
  String get notificationChannelNewMedia => 'Нови содржини';

  @override
  String get notificationChannelReminders => 'Потсетници';

  @override
  String get notificationChannelMessages => 'Пораки од серверот';

  @override
  String get notificationChannelWatchParty => 'Заеднички гледања';

  @override
  String get notificationChannelRecordings => 'Снимки';

  @override
  String loggedInAs(String username) {
    return 'Најавен како: $username';
  }

  @override
  String get discoverRows => 'Страница за откривање во Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Овозможете ги редовите што сакате да ги гледате на главната страница на Seerr. Влечете за да ги преуредите. Прилагодениот редослед се синхронизира со Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Овозможете ги редовите што сакате да ги гледате на главната страница на Seerr. Влечете за да ги преуредите. Прилагодениот редослед се синхронизира со Moonbase.';

  @override
  String get enabled => 'Овозможено';

  @override
  String get hidden => 'Скриени';

  @override
  String get aboutTitle => 'За';

  @override
  String versionValue(String version) {
    return 'Верзија $version';
  }

  @override
  String get openSourceLicenses => 'Лиценци со отворен код';

  @override
  String get sourceCode => 'Изворниот код';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Проверете дали има ажурирања сега';

  @override
  String get checksLatestDesktopRelease =>
      'Го проверува најновото издание на работната површина за оваа платформа';

  @override
  String get youAreUpToDate => 'Во тек сте.';

  @override
  String get couldNotCheckForUpdates =>
      'Не може да се провери дали има ажурирања во моментов.';

  @override
  String get noCompatibleUpdate =>
      'Не е пронајден компатибилен пакет за ажурирање за оваа платформа.';

  @override
  String get updateChecksNotSupported =>
      'Проверките за ажурирање не се поддржани на оваа платформа.';

  @override
  String get updateNotificationsDisabled =>
      'Известувањата за ажурирање се оневозможени.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Ве молиме почекајте пред повторно да проверите.';

  @override
  String get latestUpdateAlreadyShown =>
      'Последното ажурирање веќе беше прикажано.';

  @override
  String get updateAvailable => 'Достапно е ажурирање.';

  @override
  String updateAvailableVersion(String version) {
    return 'Достапно ажурирање: v$version';
  }

  @override
  String get updateNotifications => 'Ажурирајте ги известувањата';

  @override
  String get showWhenUpdatesAvailable => 'Прикажи кога ажурирањата се достапни';

  @override
  String updateAvailableTitle(String version) {
    return 'Достапна е v$version';
  }

  @override
  String get readReleaseNotes => 'Прочитајте ги Белешките за издавање';

  @override
  String get downloadingUpdate => 'Се презема ажурирањето...';

  @override
  String get updateDownloadFailed =>
      'Преземањето на ажурирањето не успеа. Ве молиме обидете се повторно.';

  @override
  String get openReleasesPage => 'Отворете ја страницата со изданија';

  @override
  String get navigation => 'Навигација';

  @override
  String get watchedIndicatorsBackdrops => 'Гледани индикатори, заднини';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Боја на фокусирање, гледани индикатори, заднини';

  @override
  String get navbarStyleToolbarAppearance =>
      'Стил на лента, копчиња на лентата со алатки, изглед';

  @override
  String get featuredContentAppearance => 'Избрана содржина, изглед';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Лимит на кешот за слики';

  @override
  String get clearImageCache => 'Исчисти го кешот за слики';

  @override
  String get imageCacheCleared => 'Кешот за слики е исчистен';

  @override
  String get clear => 'Исчисти';

  @override
  String get browse => 'Прелистајте';

  @override
  String get noResults => 'Нема резултати';

  @override
  String get seerrAvailableStatus => 'Достапно';

  @override
  String get seerrRequestedStatus => 'Побарана';

  @override
  String get seerrDownloading => 'Преземање';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Се презема · $done / $total';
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
    return 'Се презема · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Се увезува';

  @override
  String get seerrWaitingForImport => 'Преземено, се чека увоз';

  @override
  String get seerrDownloadStalled => 'Во застој';

  @override
  String get seerrDownloadFailed => 'Преземањето не успеа';

  @override
  String get seerrImportBlocked => 'Увозот е блокиран';

  @override
  String get seerrNotFoundYet => 'Сѐ уште не е пронајдено';

  @override
  String get seerrSearchingIndexers => 'Се пребаруваат индексатори';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Сè уште не е пронајдено · пребарано $when';
  }

  @override
  String get seerrNotAvailableYet => 'Сè уште не е достапно';

  @override
  String seerrAvailableOn(String date) {
    return 'Достапно на $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Следна епизода на $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Преземете друго издание';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service ќе го отстрани $release од клиентот за преземање, ќе го блокира за да не се преземе повторно и ќе побара друго издание.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Отстрането. $service бара друго издание.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Преземањето не можеше да се отстрани';

  @override
  String itemsCount(int count) {
    return '$count Ставки';
  }

  @override
  String get seerrSettings => 'Поставки за Seerr';

  @override
  String get requestMore => 'Побарајте повеќе';

  @override
  String get requestMore4k => 'Побарајте повеќе во 4K';

  @override
  String get request => 'Барање';

  @override
  String get request4k => 'Побарајте 4K';

  @override
  String get requested4k => 'Побарано во 4K';

  @override
  String get cancelRequest => 'Откажете го барањето';

  @override
  String get cancelRequest4k => 'Откажете го барањето за 4K';

  @override
  String get playInMoonfin => 'Играјте во Moonfin';

  @override
  String get requestedByLabel => 'Побарано од';

  @override
  String requestedByName(String name) {
    return 'Побарано од $name';
  }

  @override
  String get manageRequests => 'Управувајте со барањата';

  @override
  String get watchlist => 'Листа за гледање';

  @override
  String get onWatchlist => 'На листата за гледање';

  @override
  String get approve => 'Одобри';

  @override
  String get declineAction => 'Одбивање';

  @override
  String get similar => 'Слично';

  @override
  String get recommendations => 'Препораки';

  @override
  String cancelRequestForTitle(String title) {
    return 'Да се откаже барањето за „$title“?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Да се откажат $count барања за „$title“?';
  }

  @override
  String get keep => 'Задржи';

  @override
  String get removeRequest => 'Отстранете барање';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Вашето неуспешно барање за „$title“ ќе биде избришано. Можете повторно да го побарате подоцна.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Барањето не беше отстрането. Беше повторно испратено или дел од него веќе пристигна.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Неуспешното барање за „$title“ од $name ќе биде избришано. Корисникот може повторно да го побара подоцна.';
  }

  @override
  String get removeFailedRequestError =>
      'Барањето не можеше да се отстрани. Обидете се повторно.';

  @override
  String get itemNotFoundInLibrary =>
      'Ставката не е пронајдена во вашата библиотека Moonfin';

  @override
  String get errorSearchingLibrary => 'Грешка при пребарување на библиотеката';

  @override
  String budgetAmount(String amount) {
    return 'Буџет: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Приход: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Побарај $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Побарајте 4K $type';
  }

  @override
  String get submitRequest => 'Поднесете барање';

  @override
  String get allSeasons => 'Сите годишни времиња';

  @override
  String get seerrSeriesContinuing =>
      'Серијата продолжува · Можат да се побараат идни сезони';

  @override
  String get seerrSeriesMatchDescription =>
      'Не можевме автоматски да најдеме совпаѓање за оваа серија. Изберете ја вистинската подолу.';

  @override
  String get seerrSeriesNoMatch =>
      'Не можевме да најдеме совпаѓање за оваа серија, па не може да се побара.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr не можеше да најде совпаѓање за оваа серија или не е достапен. Обидете се повторно или проверете ја серијата на Seerr.';

  @override
  String get advancedOptions => 'Напредни опции';

  @override
  String get noServiceServersConfigured =>
      'Не се конфигурирани сервери за услуги';

  @override
  String get server => 'Сервер';

  @override
  String get qualityProfile => 'Профил за квалитет';

  @override
  String get rootFolder => 'Коренска папка';

  @override
  String get showMore => 'Прикажи повеќе';

  @override
  String get appearances => 'Појавувања';

  @override
  String get crewSection => 'Екипаж';

  @override
  String get noRequests => 'Нема барања';

  @override
  String get pendingStatus => 'Во очекување';

  @override
  String get declinedStatus => 'Одбиено';

  @override
  String get partiallyAvailable => 'Делумно достапно';

  @override
  String get downloadingStatus => 'Преземање';

  @override
  String get approvedStatus => 'Одобрено';

  @override
  String get notRequestedStatus => 'Не е побарано';

  @override
  String get blocklistedStatus => 'Наведени на блокови';

  @override
  String get deletedStatus => 'Избришано';

  @override
  String get failedStatus => 'Неуспешно';

  @override
  String get processingStatus => 'Се обработува';

  @override
  String modifiedByName(String name) {
    return 'Изменето од $name';
  }

  @override
  String get completedStatus => 'Завршено';

  @override
  String get requestErrorDuplicate => 'Овој наслов е веќе побаран';

  @override
  String get requestErrorQuota => 'Достигнат е лимитот на барања';

  @override
  String get requestErrorBlocklisted =>
      'Овој наслов е на списокот на блокирани';

  @override
  String get requestErrorNoSeasons => 'Не останаа сезони за барање';

  @override
  String get requestErrorPermission =>
      'Немате дозвола да го поднесете ова барање';

  @override
  String get seerrRequestsTitle => 'Барања';

  @override
  String get seerrIssuesTitle => 'Проблеми';

  @override
  String get sortNewest => 'Најнови';

  @override
  String get sortLastModified => 'Последно изменети';

  @override
  String get noIssues => 'Нема проблеми';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Преостанати $remaining од $limit барања за филмови';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Преостанати $remaining од $limit барања за сезони';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Дел од $name';
  }

  @override
  String get viewCollection => 'Прикажи ја колекцијата';

  @override
  String get requestCollection => 'Побарај ја колекцијата';

  @override
  String requestMoviesCount(int count) {
    return 'Побарај $count филмови';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Се бара $current од $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Побарани се $count филмови';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Побарани се $ok од $total филмови';
  }

  @override
  String get reportIssue => 'Пријави проблем';

  @override
  String get issueTypeVideo => 'Видео';

  @override
  String get issueTypeAudio => 'Аудио';

  @override
  String get issueTypeMetadata => 'Детали или слики';

  @override
  String get issueTypeVersion => 'Погрешна верзија или издание';

  @override
  String get issueDetailsOptional => 'Детали (незадолжително)';

  @override
  String get issueDetailsRequiredHint =>
      'Опишете го проблемот за да го пријавите под „Друго“.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Користете најмногу $max знаци.';
  }

  @override
  String get issueReportPrivate =>
      'Вашата пријава е видлива само за вас и за администраторите.';

  @override
  String get issueReportSharedWithTracker =>
      'Вашата пријава во Silo е видлива само за вас и за администраторите. Таа исто така се испраќа, со вашето име, до системот за следење проблеми што го користат администраторите.';

  @override
  String get issueReported => 'Проблемот е пријавен';

  @override
  String get issueStatusDismissed => 'Отфрлено';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пријави',
      one: '$count пријава',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Пријавено од $name и уште $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Коментарите исто така се испраќаат до системот за следење проблеми што го користат администраторите на вашиот сервер.';

  @override
  String get withdrawIssueAction => 'Повлечете го проблемот';

  @override
  String get withdrawIssueConfirm =>
      'Да се повлече овој проблем? Вашата пријава и коментарите ќе бидат избришани.';

  @override
  String get deleteSiloIssueConfirm =>
      'Да се избрише овој проблем? Неговите пријави и временската линија ќе бидат избришани. Секоја копија во системот за следење проблеми останува.';

  @override
  String get issueReportDisabled =>
      'Пријавувањето проблеми е исклучено на овој сервер.';

  @override
  String get issueReportUnavailable => 'Овој наслов повеќе не ви е достапен.';

  @override
  String get issueReportQuota =>
      'Имате премногу отворени пријави. Ќе можете да пријавите нови откако некои ќе бидат решени.';

  @override
  String get issueReportLater =>
      'Моментално не можете да пријавите повеќе проблеми. Обидете се повторно подоцна.';

  @override
  String get issueReportFailed =>
      'Проблемот не можеше да се пријави. Обидете се повторно.';

  @override
  String get issueActionFailed =>
      'Оваа пријава не можеше да се ажурира. Обидете се повторно.';

  @override
  String get whatsWrong => 'Што е проблемот?';

  @override
  String get allEpisodes => 'Сите епизоди';

  @override
  String get episode => 'Епизода';

  @override
  String get openStatus => 'Отворено';

  @override
  String get resolvedStatus => 'Решен';

  @override
  String get resolveAction => 'Реши';

  @override
  String get reopenAction => 'Отвори повторно';

  @override
  String reportedByName(String name) {
    return 'Пријавено од $name';
  }

  @override
  String commentsCount(int count) {
    return '$count коментари';
  }

  @override
  String get addComment => 'Додадете коментар';

  @override
  String get deleteIssueConfirm => 'Да се избрише овој проблем?';

  @override
  String get submitReport => 'Испрати извештај';

  @override
  String get tmdbScore => 'Резултат на TMDB';

  @override
  String get releaseDateLabel => 'Датум на издавање';

  @override
  String get firstAirDateLabel => 'Датум на првиот воздух';

  @override
  String get revenueLabel => 'Приходи';

  @override
  String get runtimeLabel => 'Време на траење';

  @override
  String get budgetLabel => 'Буџет';

  @override
  String get originalLanguageLabel => 'Оригинален јазик';

  @override
  String get seasonsLabel => 'Сезони';

  @override
  String get episodesLabel => 'Епизоди';

  @override
  String get access => 'Пристап';

  @override
  String get add => 'Додај';

  @override
  String get address => 'Адреса';

  @override
  String get analytics => 'Анализа';

  @override
  String get catalog => 'Каталог';

  @override
  String get content => 'Содржина';

  @override
  String get copy => 'Копирај';

  @override
  String get create => 'Креирај';

  @override
  String get disable => 'Оневозможи';

  @override
  String get done => 'Готово';

  @override
  String get edit => 'Уреди';

  @override
  String get encoding => 'Кодирање';

  @override
  String get error => 'Грешка';

  @override
  String get forward => 'Напред';

  @override
  String get general => 'Општо';

  @override
  String get go => 'Оди';

  @override
  String get install => 'Инсталирајте';

  @override
  String get installed => 'Инсталиран';

  @override
  String get interval => 'Интервал';

  @override
  String get name => 'Име';

  @override
  String get networking => 'Вмрежување';

  @override
  String get next => 'Следно';

  @override
  String get path => 'Пат';

  @override
  String get paused => 'Паузирано';

  @override
  String get permissions => 'Дозволи';

  @override
  String get processing => 'Обработка';

  @override
  String get profile => 'Профил';

  @override
  String get provider => 'Провајдер';

  @override
  String get refresh => 'Освежи';

  @override
  String get remote => 'Далечински управувач';

  @override
  String get rename => 'Преименувај';

  @override
  String get revoke => 'Отповикување';

  @override
  String get role => 'Улога';

  @override
  String get root => 'Корен';

  @override
  String get run => 'Трчај';

  @override
  String get search => 'Пребарување';

  @override
  String get select => 'Изберете';

  @override
  String get send => 'Испрати';

  @override
  String get sessions => 'Сесии';

  @override
  String get set => 'Поставете';

  @override
  String get status => 'Статус';

  @override
  String get stop => 'Стоп';

  @override
  String get streaming => 'Стриминг';

  @override
  String get time => 'Време';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Деинсталирајте';

  @override
  String get up => 'Горе';

  @override
  String get update => 'Ажурирање';

  @override
  String get upload => 'Поставете';

  @override
  String get unmute => 'Вклучи звук';

  @override
  String get mute => 'Исклучи звук';

  @override
  String get branding => 'Брендирање';

  @override
  String get adminDrawerDashboard => 'Контролна табла';

  @override
  String get adminDrawerAnalytics => 'Анализа';

  @override
  String get adminDrawerSettings => 'Поставки';

  @override
  String get adminDrawerBranding => 'Брендирање';

  @override
  String get adminDrawerUsers => 'Корисници';

  @override
  String get adminDrawerLibraries => 'Библиотеки';

  @override
  String get adminDrawerDisplay => 'Приказ';

  @override
  String get adminDrawerMetadata => 'Метаподатоци';

  @override
  String get adminDrawerNfo => 'NFO поставки';

  @override
  String get adminDrawerTranscoding => 'Транскодирање';

  @override
  String get adminDrawerResume => 'Продолжи';

  @override
  String get adminDrawerStreaming => 'Стриминг';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Уреди';

  @override
  String get adminDrawerActivity => 'Активност';

  @override
  String get adminDrawerNetworking => 'Вмрежување';

  @override
  String get adminDrawerApiKeys => 'API клучеви';

  @override
  String get adminDrawerBackups => 'Резервни копии';

  @override
  String get adminDrawerLogs => 'Дневници';

  @override
  String get adminDrawerScheduledTasks => 'Закажани задачи';

  @override
  String get adminDrawerPlugins => 'Приклучоци';

  @override
  String get adminDrawerRepositories => 'Репозиториуми';

  @override
  String get adminDrawerLiveTv => 'ТВ во живо';

  @override
  String get adminExitTooltip => 'Излезете од администраторот';

  @override
  String get adminPremiereNoteLiveTv =>
      'За ТВ во живо е потребен Emby Premiere. Без него серверот не увезува канали и не снима ништо.';

  @override
  String get adminPremiereNoteBackups =>
      'За Backup & Restore е потребен Emby Premiere откако ќе истече пробниот период.';

  @override
  String get adminGeneralRunAtStartup =>
      'Покренувајте го серверот при стартување';

  @override
  String get adminGeneralLaunchWebApp =>
      'Отворајте ја веб-апликацијата во прелистувач кога ќе се покрене серверот';

  @override
  String get adminGeneralBannerText => 'Текст на банерот на почетниот екран';

  @override
  String get adminGeneralBannerTextHelp =>
      'Се прикажува за секој корисник на неговиот почетен екран';

  @override
  String get adminGeneralSectionMaintenance => 'Режим на одржување';

  @override
  String get adminGeneralMaintenanceMode =>
      'Префрлете го серверот во режим на одржување';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Корисниците ја гледаат само пораката за одржување.';

  @override
  String get adminGeneralMaintenanceMessage => 'Порака за одржување';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Оставете го полето празно за општа порака на јазикот на секој корисник.';

  @override
  String get adminGeneralSectionUpdates => 'Автоматски ажурирања';

  @override
  String get adminGeneralAutoUpdate => 'Ажурирајте го серверот автоматски';

  @override
  String get adminGeneralAutoRestart =>
      'Автоматско рестартирање за примена на ажурирањата';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Серверот се рестартира само кога нема активни корисници.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'По системски настан ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Потребен е Emby Premiere по 14-дневен бесплатен пробен период';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby прави резервни копии преку својот додаток Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Додатокот Backup & Restore не е инсталиран. Инсталирајте го од каталогот со додатоци за да направите резервна копија од овој сервер.';

  @override
  String get adminEmbyBackupNow => 'Направете резервна копија сега';

  @override
  String get adminEmbyFullBackup => 'Целосна резервна копија';

  @override
  String get adminEmbyLightBackups => 'Резервни копии на базата на податоци';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Да се врати $name? Ова ги заменува библиотеките, поставките, корисниците и лозинките на овој сервер, а серверот ќе се исклучи кога ќе заврши. Можеби ќе треба сами повторно да го покренете.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Вратете го ID-то на серверот';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Исклучете го ова кога враќате иста резервна копија на повеќе од еден сервер.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Враќањето заврши и серверот се исклучува. Покренете го повторно ако не се рестартира сам.';

  @override
  String get adminHiddenRemotely =>
      'Сокријте од екраните за најава при далечинско поврзување';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Сокријте од екраните за најава на уреди на кои корисникот никогаш не се пријавил';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Ограничува колку видеа може овој корисник да пушта истовремено.';

  @override
  String get adminUnlimited => 'Неограничено';

  @override
  String get adminAutoRemoteQuality => 'Автоматски далечински квалитет (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Се користи далечински кога плеерот е поставен на автоматски квалитет. Оставете празно за автоматско откривање.';

  @override
  String get adminAllowCameraUpload => 'Дозволете прикачување од камера';

  @override
  String get adminAllowSubtitleDownloading => 'Дозволете преземање титлови';

  @override
  String get adminAllowMediaConversion => 'Дозволете конверзија на содржини';

  @override
  String get adminAllowSyncTranscoding =>
      'Дозволете преземања за кои е потребно транскодирање';

  @override
  String get adminAllowSharingPersonalItems =>
      'Дозволете споделување плејлисти со други корисници';

  @override
  String get adminAllowPreferenceAccess =>
      'Дозволете промена на сопствената лозинка и профилна слика';

  @override
  String get adminTagMode => 'Режим на ознаки';

  @override
  String get adminEmbyConnect => 'Emby Поврзете се';

  @override
  String get adminEmbyConnectUser =>
      'Корисничко име или е-пошта за Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Му овозможува на овој корисник да се пријави од која било апликација на Emby без да ја знае адресата на серверот.';

  @override
  String get adminEmbyConnectLink => 'Поврзете';

  @override
  String get adminEmbyConnectUnlink => 'Прекинете врска';

  @override
  String get adminEmbyConnectLinked => 'Поврзано со Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Поканата е испратена. Поврзувањето ќе се воспостави откако ќе биде прифатена.';

  @override
  String get adminEmbyConnectUnlinked =>
      'Поврзувањето со Emby Connect е отстрането';

  @override
  String get adminEmbyConnectNotFound =>
      'Нема сметка на Emby Connect со тоа корисничко име или е-пошта.';

  @override
  String get adminLibImportPlaylists => 'Увезувајте датотеки со плејлисти';

  @override
  String get adminLibExcludeFromSearch => 'Исклучете од глобално пребарување';

  @override
  String get adminLibForcedSubtitlesOnly => 'Преземајте само принудни титлови';

  @override
  String get adminLibImportCollections =>
      'Увезувајте колекции од преземачи на метаподатоци';

  @override
  String get adminLibThumbnailInterval => 'Интервал на сликички за преглед';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'На секои $count секунди';
  }

  @override
  String get adminLibThumbnailAtChapters => 'На ознаките за поглавја';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Зачувувајте сликички за преглед во папките со содржини';

  @override
  String get adminLibrarySectionMarkers => 'Ознаки за вовед';

  @override
  String get adminLibIntroDetection => 'Откривајте воведи';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Откривајте воведи при скенирање на библиотеката';

  @override
  String get adminProviderEmbyGuide => 'Податоци за ТВ-водич од Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Изберете понуда на канали. Ако нема ниедна наведена, проверете го поштенскиот број. За понудите на канали е потребен Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Будете го серверот за снимања';

  @override
  String get adminDrawerLiveTvChannels => 'Канали на ТВ во живо';

  @override
  String get adminPageDescLiveTvChannels =>
      'Вклучувајте и исклучувајте канали и поставувајте го нивниот редослед';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Засега нема канали. Ќе се појават овде откако ќе се постави тјунер и серверот ќе ги увезе неговите канали.';

  @override
  String get adminTranscodingHwaAdvanced => 'Напредно';

  @override
  String get adminTranscodingHwaHelp =>
      '„Напредно“ ви овозможува да ги изберете и подредите хардверските кодеци.';

  @override
  String get adminTranscodingHwDecoders => 'Преферирани хардверски декодери';

  @override
  String get adminTranscodingHwEncoders => 'Преферирани хардверски енкодери';

  @override
  String get adminTranscodingTempPathHelp =>
      'Каде транскодерот ги чува работните датотеки. Оставете празно за да се користи папката со податоци на серверот.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Го забавува транскодирањето откако ќе се баферира доволно содржина, за да се намали оптоварувањето на CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Ја зголемува јачината на звукот при сведување на аудиоканалите. 1 ја зачувува изворната јачина.';

  @override
  String get adminTranscodingFontExtraction =>
      'Дозволете извлекување фонтови во од';

  @override
  String get adminTranscodingMaxResolution =>
      'Максимална резолуција за транскодирање';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Ограничување за секое транскодирање, без оглед на квалитетот што го бара апликацијата.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Мапирање на тонови при софтверско транскодирање';

  @override
  String get adminTranscodingToneMapHardware =>
      'Мапирање на тонови при хардверско транскодирање';

  @override
  String get adminTranscodingToneMapHelp =>
      'Спречува HDR-видеото да изгледа темно и бледо при транскодирање.';

  @override
  String get adminNetworkingLocalAddress => 'Локална IP-адреса';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Локалната адреса што серверот им ја дава на апликациите. Оставете празно за автоматско откривање.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS се обработува преку обратен прокси-сервер';

  @override
  String get adminNetworkingExternalDomain => 'Надворешен домен';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Домен или динамично DNS-име за далечински поврзувања, без протокол или порта. Ова е потребно за прилагоден сертификат.';

  @override
  String get adminNetworkingUpnp => 'Овозможете автоматско мапирање на порти';

  @override
  String get adminNetworkingUpnpHelp =>
      'Се обидува да ја мапира јавната порта кон локалната порта преку UPnP. Некои рутери не го поддржуваат ова.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Читајте заглавија на прокси-серверот за адресите на клиентите';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Користи заглавија како X-Forwarded-For за да ја пронајде адресата на секој клиент. Вклучете го ова само зад обратен прокси-сервер.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Само кога содржат далечински адреси';

  @override
  String get adminNetworkingIpv4Only => 'Користете IPv4 за појдовни барања';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'За ситуации кога давателите на метаподатоци и другите услуги не се достапни преку IPv6.';

  @override
  String get adminOnePerLine => 'По едно во ред';

  @override
  String get adminStreamingStreamLimit =>
      'Максимален број истовремени видеостримови';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Колку видеа може да се репродуцираат истовремено на целиот сервер. 0 значи без ограничување.';

  @override
  String get adminSyncJobsConversions => 'Задачи за конверзија';

  @override
  String get adminSyncJobsDownloads => 'Задачи за преземање';

  @override
  String get adminSyncJobsEmpty => 'Нема задачи';

  @override
  String get adminSyncJobCancel => 'Откажете ја задачата';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Да се откаже $name и да се отстрани од листата?';
  }

  @override
  String get adminSyncJobConverting => 'Се конвертира';

  @override
  String get adminSyncJobReady => 'Подготвено за пренос';

  @override
  String get adminSyncJobTransferring => 'Се пренесува';

  @override
  String get adminSyncJobCompletedWithError => 'Завршено со грешки';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ставки',
      one: '$count ставка',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'База на податоци';

  @override
  String get adminPageDescDatabase => 'Големина и одржување на кешот';

  @override
  String get adminDatabaseWarning =>
      'Ова се напредни опции. Оставете ги на стандардните вредности освен ако немате причина да ги промените.';

  @override
  String get adminDatabaseCacheSize =>
      'Големина на кешот на базата на податоци (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Колкав дел од секоја датотека на базата на податоци серверот чува во меморија. Поголема вредност може да го забрза серверот. Стапува во сила по рестартирање.';

  @override
  String get adminDatabaseOptimize =>
      'Оптимизирајте ја базата на податоци при исклучување на серверот';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Обично ова не прави ништо, но повремено извршува анализа што им помага на барањата на серверот. Исклучувањето може да трае подолго.';

  @override
  String get adminDatabaseAnalysisLimit => 'Ограничување на редови за анализа';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Приближно колку редови од секој индекс чита чекорот за оптимизација. Повеќе редови даваат подобри резултати, но може да го забават исклучувањето.';

  @override
  String get adminDatabaseVacuum =>
      'Компактирајте ја базата на податоци при следното стартување';

  @override
  String get adminDatabaseVacuumHelp =>
      'Повторно ја гради датотеката на базата на податоци за да зазема најмалку простор, што може да ги подобри перформансите. Серверот не може да се користи додека трае процесот и не прикажува напредок, па не го затворајте присилно. Опцијата сама се исклучува по тоа стартување.';

  @override
  String get adminDrawerCinemaIntros => 'Кинововеди';

  @override
  String get adminPageDescCinemaIntros => 'Трејлери и воведи пред репродукција';

  @override
  String get adminCinemaIntrosPlayBefore => 'Пуштајте воведи пред';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Вклучете трејлери од нови и претстојни филмови';

  @override
  String get adminCinemaIntrosOlder => 'Вклучете трејлери од постари филмови';

  @override
  String get adminCinemaIntrosLibrary =>
      'Вклучете трејлери од филмови во моите библиотеки';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Потребни се поставени локални трејлери.';

  @override
  String get adminCinemaIntrosCount => 'Број на трејлери за пуштање';

  @override
  String get adminCinemaIntrosParental => 'Паметен родителски надзор';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Избира само трејлери со иста или пониска возрасна ознака од содржината што се гледа.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Пуштајте воведи само пред неизгледана содржина';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Пуштајте само трејлери слични на содржината што се гледа';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Врз основа на заеднички жанрови, ознаки, студија и слично.';

  @override
  String get adminCinemaIntrosCustom => 'Прилагодени воведи';

  @override
  String get adminCinemaIntrosCustomPath => 'Папка со прилагодени воведи';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Папка со видеа. Едно се избира по случаен редослед и се пушта по трејлерите.';

  @override
  String get adminCinemaIntrosCodecPath => 'Папка со воведи за кодеци';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Папка со видеа. Пред главната содржина се пушта едно видео чие име на датотека се совпаѓа со видеокодекот, аудиокодекот, аудиопрофилот или некоја ознака.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To и DLNA-серверот';

  @override
  String get adminDlnaPlayTo => 'Овозможете DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby може да пронаоѓа уреди на вашата мрежа и далечински да ги контролира.';

  @override
  String get adminDlnaServer => 'Овозможете го DLNA-серверот';

  @override
  String get adminDlnaServerHelp =>
      'Му овозможува на серверот да стримува содржини до DLNA-уреди.';

  @override
  String get adminDlnaDefaultUser => 'Стандарден корисник';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Чии библиотеки ги гледаат поврзаните уреди. Профилот на уредот може да го замени ова.';

  @override
  String get adminDlnaDebugLog => 'Овозможете логови за дијагностика на DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Создава големи датотеки со логови. Вклучете го само додека решавате проблеми.';

  @override
  String get adminDrawerCameraUpload => 'Прикачување од камера';

  @override
  String get adminPageDescCameraUpload =>
      'Каде се зачувуваат фотографиите од телефоните';

  @override
  String get adminCameraUploadPath => 'Папка за прикачување од камера';

  @override
  String get adminCameraUploadPathHelp =>
      'Оставете празно за да се користи стандардната папка. Прилагодена папка мора да се додаде и како библиотека.';

  @override
  String get adminCameraUploadSubfolders => 'Создавајте потпапка за секој уред';

  @override
  String get adminDrawerConversions => 'Конверзии';

  @override
  String get adminPageDescConversions => 'Конвертирани содржини и преземања';

  @override
  String get adminConversionsTempPath => 'Папка за привремени датотеки';

  @override
  String get adminConversionsTempPathHelp =>
      'Каде се чуваат содржините додека се конвертираат.';

  @override
  String get adminConversionsFullSpeed => 'Конвертирајте со полна брзина';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Конверзиите стандардно се извршуваат бавно за да се намали оптоварувањето.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Статус и клуч на лиценцата';

  @override
  String get adminPremiereActive => 'Premiere е активен на овој сервер.';

  @override
  String get adminPremiereInactive => 'Овој сервер нема клуч за Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Поставен е клуч, но не е активен. Можеби е погрешно внесен или истекол.';

  @override
  String get adminPremiereCurrentKey => 'Тековен клуч';

  @override
  String get adminPremiereNewKey => 'Нов клуч';

  @override
  String get adminPremiereNewKeyHint =>
      'Залепете го клучот од вашата е-пошта за Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Зачувајте клуч';

  @override
  String get adminPremiereRemoveKey => 'Отстранете клуч';

  @override
  String get adminPremiereKeyRejected =>
      'Emby го зачува клучот, но не го прифати.';

  @override
  String get adminPremiereLoadFailed =>
      'Не можеше да се вчита статусот на Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Потребен е Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'За ова е потребна активна претплата за Emby Premiere на серверот.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'За ова е потребна активна претплата за Emby Premiere. Emby ја зачувува поставката, но нема да ја користи додека Premiere не стане активен.';

  @override
  String get embyPremiereLearnMore => 'Дознајте повеќе';

  @override
  String get embyPremiereSaveAnyway => 'Сепак зачувајте';

  @override
  String get embyPremiereEnterKey => 'Внесете клуч';

  @override
  String get adminPremiereNote =>
      'Потребен е Emby Premiere. Серверот ја зачувува оваа поставка, но нема да ја користи додека Premiere не стане активен.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID на $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Личност';

  @override
  String get adminExternalIdTypeArtist => 'Изведувач';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Изведувач на албумот';

  @override
  String get adminExternalIdTypeOtherArtist => 'Друг изведувач';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Група изданија';

  @override
  String get adminExternalIdTypeBook => 'Книга';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Хардверското забрзување може да биде нестабилно на некои системи. Одржувајте ги оперативниот систем и видеодрајверите ажурни и вратете ја оваа поставка на „Нема“ ако видеото престане да се репродуцира.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Промените во поставките за метаподатоци важат за нова содржина. За да ја ажурирате постојната содржина, освежете ја од нејзината страница со детали или освежете ја библиотеката.';

  @override
  String get adminLibFetcherSettings => 'Поставки за преземачи';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Опции за слики: $type';
  }

  @override
  String get adminLibFetchImages => 'Преземање слики';

  @override
  String get adminLibMaxBackdrops =>
      'Максимален број позадински слики по ставка';

  @override
  String get adminLibMinBackdropWidth =>
      'Минимална ширина на позадинска слика за преземање';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Кутија';

  @override
  String get adminImageTypeBoxRear => 'Кутија (задна страна)';

  @override
  String get adminImageTypeDisc => 'Диск';

  @override
  String get adminImageTypeMenu => 'Мени';

  @override
  String get adminActivityMediaDetails => 'Детали за медиумот';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'на пр. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Оригинален јазик';

  @override
  String get adminMetadataFieldDateAdded => 'Датум на додавање';

  @override
  String get adminMetadataFieldArtists => 'Изведувачи';

  @override
  String get adminMetadataFieldAlbumArtists => 'Изведувачи на албумот';

  @override
  String get adminMetadataFieldAlbum => 'Албум';

  @override
  String get adminMetadataFieldSeriesName => 'Име на серијата';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Број на епизода';

  @override
  String get adminMetadataFieldSeasonNumber => 'Број на сезона';

  @override
  String get adminMetadataFieldTrackNumber => 'Број на нумера';

  @override
  String get adminMetadataFieldDiscNumber => 'Број на диск';

  @override
  String get adminMetadataFieldAirTime => 'Време на емитување';

  @override
  String get adminMetadataFieldRuntime => 'Времетраење во минути';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Место на раѓање';

  @override
  String get adminMetadataFieldBirthDate => 'Датум на раѓање';

  @override
  String get adminMetadataFieldBirthYear => 'Година на раѓање';

  @override
  String get adminMetadataFieldDeathDate => 'Датум на смрт';

  @override
  String get adminMetadataFieldAspectRatio => 'Оригинален сооднос';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Се емитува пред сезона';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Се емитува по сезона';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Се емитува пред епизода';

  @override
  String get adminMetadataNamesHelp => 'Одвојте повеќе имиња со точка-запирка.';

  @override
  String get adminMetadataSectionRatings => 'Оценки';

  @override
  String get adminMetadataItemLocked =>
      'Метаподатоците на оваа ставка се заклучени. Отклучете ги пред да ја идентификувате.';

  @override
  String get adminMetadataNameOrIdRequired => 'Внесете име или надворешен ID.';

  @override
  String get adminLibMetadataReaders => 'Читачи на метаподатоци';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Даватели на слични ставки: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Даватели на медиумски сегменти';

  @override
  String get adminLibEnableLibrary => 'Овозможете ја библиотеката';

  @override
  String get adminLibEnableLibraryHelp =>
      'Оневозможувањето на библиотеката ја сокрива од сите кориснички прикази.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Зачувувајте текстови на песни во папките со медиуми';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Користете прилагоден одделувач на ознаки';

  @override
  String get adminLibCustomTagDelimiters => 'Прилагоден одделувач на ознаки';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Знаци што ќе се третираат како одделувачи за разделување на ознаките.';

  @override
  String get adminLibDelimiterWhitelist => 'Листа на дозволени одделувачи';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Ставки што треба да се исклучат од разделувањето на ознаките, по една во ред.';

  @override
  String get adminLibDownloadLanguages => 'Јазици за преземање';

  @override
  String get adminLibraryFolderRequired =>
      'Додадете барем една папка во оваа библиотека.';

  @override
  String get adminRenameLibraryWarning =>
      'При преименување на библиотека се губат сите нејзини метаподатоци. Продолжете внимателно.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Да се отстрани библиотеката „$name“? Датотеките на дискот нема да бидат избришани.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Овие медиумски локации ќе бидат отстранети од библиотеката:';

  @override
  String get adminRefreshMode => 'Режим на освежување';

  @override
  String get adminRefreshModeScan => 'Скенирање за нови и ажурирани датотеки';

  @override
  String get adminRefreshModeMissing =>
      'Пребарување метаподатоци што недостасуваат';

  @override
  String get adminReplaceTrickplayImages =>
      'Заменете ги постојните trickplay-слики';

  @override
  String get adminRefreshDialogHelp =>
      'Метаподатоците се освежуваат според поставките и интернет-услугите овозможени на контролната табла.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown од $total';
  }

  @override
  String get adminLiveTvTabSources => 'Тјунери и водич';

  @override
  String get adminLiveTvTabRecordings => 'Снимки';

  @override
  String get adminLiveTvAddTuner => 'Додадете тјунер-уред';

  @override
  String get adminLiveTvEditTuner => 'Уредете тјунер-уред';

  @override
  String get adminLiveTvTunerType => 'Тип на тјунер';

  @override
  String get adminLiveTvDetectDevices => 'Откријте ги моите уреди';

  @override
  String get adminLiveTvNoNewDevices => 'Не се пронајдени нови уреди';

  @override
  String get adminLiveTvDrmNote => 'Каналите со DRM нема да бидат увезени.';

  @override
  String get adminLiveTvTunerSaved => 'Тјунерот е зачуван';

  @override
  String get adminLiveTvDeleteTuner => 'Избришете тјунер-уред';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Дали сте сигурни дека сакате да го избришете овој тјунер-уред?';

  @override
  String get adminLiveTvDeleteProvider => 'Избришете давател на водич';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Дали сте сигурни дека сакате да го избришете овој давател на водич?';

  @override
  String get adminLiveTvProviderSaved => 'Давателот на водич е зачуван';

  @override
  String get adminLiveTvAddProvider => 'Додадете давател';

  @override
  String get adminLiveTvRefreshGuide => 'Освежете ги податоците за водичот';

  @override
  String get adminLiveTvMapChannels => 'Поврзете канали';

  @override
  String get adminLiveTvNoTunerChannels =>
      'Не се пронајдени канали од тјунерот';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Патека или URL до XMLTV-датотека. Серверот ја чита и проверува дали има ажурирања. Вие сте одговорни за создавање и ажурирање на датотеката.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Создадете сметка на $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Пријавете се';

  @override
  String get adminLiveTvSdLineup => 'Листа на канали';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Изберете листа на канали. Ако не е наведена ниедна, проверете ги корисничкото име, лозинката и поштенскиот број.';

  @override
  String get adminLiveTvGuideDays =>
      'Број на денови за преземање податоци од водичот';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Повеќе денови ви овозможуваат да закажувате за подолг период однапред и да гледате повеќе емисии, но преземањето трае подолго. „Автоматски“ избира вредност според бројот на канали.';

  @override
  String get adminLiveTvRecordingPath => 'Стандардна патека за снимање';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Каде се зачувуваат снимките. Ако полето е празно, се користи папката за програмски податоци на серверот.';

  @override
  String get adminLiveTvStartWhenPossible => 'Започнување кога е можно';

  @override
  String get adminLiveTvStopWhenPossible => 'Запирање кога е можно';

  @override
  String get adminLiveTvMinutesBefore => 'минути порано';

  @override
  String get adminLiveTvMinutesAfter => 'минути подоцна';

  @override
  String get adminLiveTvSectionGuide => 'Податоци за водичот';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Стандардни поставки за снимање';

  @override
  String get adminLiveTvSectionMetadata => 'Метаподатоци за снимки';

  @override
  String adminUserLastActivity(String time) {
    return 'Последна активност: $time';
  }

  @override
  String get adminCurrentPassword => 'Тековна лозинка';

  @override
  String get adminChannelAccess => 'Пристап до канали';

  @override
  String get adminDeviceAccess => 'Пристап до уреди';

  @override
  String get adminDeleteFromAllLibraries => 'Сите библиотеки';

  @override
  String get adminUserDisabledBanner =>
      'Овој корисник е оневозможен. Исклучете ја опцијата „Оневозможен“ во „Дозволи“ за да може повторно да се пријави.';

  @override
  String get adminNewPasswordEmpty => 'Новата лозинка не може да биде празна';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Времето на почеток мора да биде пред времето на завршување';

  @override
  String get adminDashboardAlerts => 'Предупредувања';

  @override
  String get adminSessionGoHome => 'Одете на почетниот екран';

  @override
  String get adminPlayMethodRemux => 'Ремуксирање';

  @override
  String get adminPlayMethodDirectStream => 'Директно стримување';

  @override
  String get adminPlayMethodDirectPlay => 'Директна репродукција';

  @override
  String get adminLogLevelTrace => 'Следење';

  @override
  String get adminLogLevelDebug => 'Дебагирање';

  @override
  String get adminLogLevelInformation => 'Информација';

  @override
  String get adminLogLevelWarning => 'Предупредување';

  @override
  String get adminLogLevelError => 'Грешка';

  @override
  String get adminLogLevelCritical => 'Критично';

  @override
  String get adminLogLevelNone => 'Нема';

  @override
  String get adminActivityAllUsers => 'Сите корисници';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Последно извршено $time, траеше $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Неуспешно';

  @override
  String get adminTaskResultCancelled => 'Откажано';

  @override
  String get adminTaskResultAborted =>
      'Прекинато поради исклучување на серверот';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds с';
  }

  @override
  String get adminDeleteTaskTrigger => 'Избришете активатор на задача';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Дали сте сигурни дека сакате да го избришете овој активатор на задача?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'На секои $minutes минути';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'На секои $hours часа';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes минути';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours часа';
  }

  @override
  String get adminTimeLimitHours => 'Временско ограничување (часови)';

  @override
  String get adminTranscodingDecodingFor =>
      'Овозможете хардверско декодирање за';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Максимален број нишки што може да ги користи транскодирањето. Помалку нишки ја намалуваат искористеноста на CPU, но може да бидат пребавни за непречена репродукција.';

  @override
  String get adminTranscodingThreadMax => 'Максимум';

  @override
  String get adminTranscodingFfmpegPath => 'Патека до FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'FFmpeg што го извршува серверот. Се поставува на серверот, а не овде.';

  @override
  String get adminTranscodingAudioSeek => 'Стратегија за премотување аудио';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Како серверот го обработува аудиото кога премотувате во HLS-стрим.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Скратување на копирано аудио';

  @override
  String get adminTranscodingTranscodeAudio => 'Транскодирање на аудио';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Минимално време за продолжување аудиокнига (минути)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Аудиокнигите запрени пред ова време се сметаат за непреслушани.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Преостанати минути за продолжување аудиокнига';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Аудиокнигите запрени кога преостануваат помалку од овој број минути се сметаат за преслушани.';

  @override
  String get adminBrandingSplashSection => 'Воведен екран';

  @override
  String get adminBrandingSectionWebClient => 'Веб-клиент';

  @override
  String get adminBrandingSplashSizeHint =>
      'Приспособените слики треба да бидат во сооднос 16x9 со минимална големина од 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Поставки за адреса на серверот';

  @override
  String get adminNetworkingSectionHttps => 'Поставки за HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Поставки за далечински пристап';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP-протоколи';

  @override
  String get adminNetworkingSectionDiscovery => 'Мрежно откривање';

  @override
  String get adminNetworkingSectionFirewall => 'Поставки за огнен ѕид и прокси';

  @override
  String get adminNetworkingLocalHttpPort => 'Број на локалната HTTP-порта';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Број на TCP-портата за HTTP-серверот.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Овозможете слушање на HTTPS-портата. За да стапи во сила, мора да биде поставен и важечки сертификат.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Број на локалната HTTPS-порта';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Број на TCP-портата за HTTPS-серверот.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Додава поддиректориум во URL-адресата на серверот, на пример https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Поврзете со локална мрежна адреса';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Ја заменува локалната IP-адреса на HTTP-серверот. Оставете празно за да се поврзе со сите адреси. Промената бара рестартирање.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP-адреси или записи IP/мрежна маска на мрежи што се сметаат за локални при ограничувања на пропусниот опсег и далечинскиот пристап. Оставете празно за сите RFC1918-адреси да се сметаат за локални.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP-адреси или имиња на хостови на прокси-серверите пред овој сервер. Потребно за читање на заглавјата X-Forwarded-For. Промената бара рестартирање.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Патека до приспособен SSL-сертификат';

  @override
  String get adminNetworkingCertPathHelp =>
      'Патека до датотека PKCS #12 со сертификат и приватен клуч, за TLS на приспособен домен.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Внесете ја лозинката ако вашиот сертификат бара лозинка.';

  @override
  String get adminNetworkingAllowRemote =>
      'Дозволете далечински врски до овој сервер';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Кога е исклучено, сите далечински врски се блокирани.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP-адреси или записи IP/мрежна маска на далечински мрежи. Оставете празно за да се дозволат сите далечински адреси.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Режим на филтер за далечински IP-адреси';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Јавната порта мапирана кон локалната HTTP-порта.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Јавната порта мапирана кон локалната HTTPS-порта.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Овозможете автоматско откривање';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Им овозможува на апликациите да го пронајдат овој сервер на UDP-портата 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Користете ист објавен URI на серверот за внатрешен и надворешен пристап';

  @override
  String get adminNetworkingPublishedUri => 'Објавен URI на серверот';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Го заменува URI што го дава серверот, врз основа на интерфејсот или IP-адресата на клиентот.';

  @override
  String get adminNetworkingInternalUri => 'Внатрешен URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Објавен URI на серверот за внатрешен пристап.';

  @override
  String get adminNetworkingExternalUri => 'Надворешен URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Објавен URI на серверот за надворешен пристап.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Други објавени URI-адреси';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI-адреси за една подмрежа или интерфејс, запишани како subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'Создавајте и враќајте снимки од состојбата на вашиот сервер. Тие може да ги вклучуваат базата на податоци, метаподатоците, титловите и сликите за преглед при премотување.';

  @override
  String get adminBackupDisclaimer =>
      'Во зависност од големината на вашата библиотека, создавањето резервна копија може да потрае.';

  @override
  String get adminBackupTasksWarningTitle => 'Се извршуваат закажани задачи';

  @override
  String get adminBackupTasksWarning =>
      'Запрете ги овие задачи или почекајте да завршат пред да создадете резервна копија.';

  @override
  String get adminBackupArchiveNotFound =>
      'Серверот не можеше да ја пронајде оваа архива со резервна копија.';

  @override
  String get adminRestoreInProgress => 'Враќањето е во тек';

  @override
  String get adminRestoreWaitingForServer =>
      'Се чека серверот повторно да стане достапен.';

  @override
  String get adminRestoreSucceeded => 'Враќањето е завршено';

  @override
  String get adminLogWatch => 'Гледај';

  @override
  String get adminLogStopWatching => 'Престанете со гледање';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Потврдете инсталација на додаток';

  @override
  String get adminPluginInstallDisclaimer =>
      'Инсталирањето додаток од трета страна носи ризици. Може да содржи нестабилен или злонамерен код и може да се промени во секое време. Инсталирајте додатоци само од автори на кои им верувате и бидете свесни што можат да прават, како на пример да испраќаат барања до надворешни сервиси, да го забават скенирањето на библиотеката или да додаваат работа во заднина.';

  @override
  String get adminGroupOverview => 'Преглед';

  @override
  String get adminGroupLibrary => 'Библиотека';

  @override
  String get adminGroupPlayback => 'Репродукција';

  @override
  String get adminGroupPeople => 'Луѓе';

  @override
  String get adminGroupSystem => 'Системски';

  @override
  String get adminAreasLabel => 'Администраторски делови';

  @override
  String get adminPagesLabel => 'Страници';

  @override
  String get adminPageDescDashboard =>
      'Состојба на серверот, сесии и неодамнешна активност';

  @override
  String get adminPageDescAnalytics =>
      'Големини на библиотеки, кодеци и формати';

  @override
  String get adminPageDescActivity => 'Сѐ што се случило на серверот';

  @override
  String get adminPageDescTasks => 'Скенирања, чистења и нивните активатори';

  @override
  String get adminPageDescLibraries =>
      'Папки, скенери и преземачи на метаподатоци';

  @override
  String get adminPageDescDisplay =>
      'Како им се прикажуваат библиотеките на корисниците';

  @override
  String get adminPageDescMetadata => 'Стандарден јазик, земја и слики';

  @override
  String get adminPageDescNfo => 'Читање и зачувување на Kodi NFO-датотеки';

  @override
  String get adminPageDescLiveTv => 'Тјунери, податоци за ТВ-водич и снимки';

  @override
  String get adminPageDescTranscoding =>
      'Хардверско забрзување, енкодери, мапирање на тонови';

  @override
  String get adminPageDescResume =>
      'Кога ставките се сметаат за започнати или репродуцирани';

  @override
  String get adminPageDescStreaming => 'Ограничување на далечински битрејт';

  @override
  String get adminPageDescTrickplay => 'Сликички за преглед при премотување';

  @override
  String get adminPageDescUsers => 'Сметки, пристап и родителски надзор';

  @override
  String get adminPageDescDevices => 'Пријавени уреди и нивните имиња';

  @override
  String get adminPageDescApiKeys => 'Клучеви за апликации и скрипти';

  @override
  String get adminPageDescSettings =>
      'Име на серверот, јазик, патеки, перформанси';

  @override
  String get adminPageDescBranding =>
      'Порака при пријавување, приспособен CSS, воведен екран';

  @override
  String get adminPageDescNetworking =>
      'Порти, HTTPS, LAN и далечински пристап';

  @override
  String get adminPageDescPlugins => 'Инсталирани додатоци и каталог';

  @override
  String get adminPageDescRepositories => 'Од каде потекнуваат додатоците';

  @override
  String get adminPageDescBackups =>
      'Создавајте и враќајте резервни копии на серверот';

  @override
  String get adminPageDescLogs => 'Датотеки со дневници на серверот';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Пребарајте $count поставки';
  }

  @override
  String get adminSearchNoResults => 'Нема соодветни поставки';

  @override
  String get adminSearchClear => 'Исчистете пребарување';

  @override
  String get adminUnsavedChanges => 'Незачувани промени';

  @override
  String get adminDiscard => 'Отфрлете';

  @override
  String get adminLeaveTitle => 'Да се отфрлат незачуваните промени?';

  @override
  String get adminLeaveMessage =>
      'Промените на оваа страница сѐ уште не се зачувани.';

  @override
  String get adminKeepEditing => 'Продолжете со уредување';

  @override
  String get adminDashboardLoadFailed =>
      'Не успеа да се вчита контролната табла';

  @override
  String get adminMediaOverview => 'Преглед на медиуми';

  @override
  String get adminMediaTotalsError =>
      'Не може да се вчитаат збирките на медиумите на серверот.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Брзо читање за тоа колку содржина има на овој сервер.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Достапни ажурирања за приклучоци: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Приклучоци што бараат рестартирање: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Неуспешни закажани задачи: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Медиумска дистрибуција';

  @override
  String get analyticsVideoCodecs => 'Видео кодеци';

  @override
  String get analyticsAudioCodecs => 'Аудио кодеци';

  @override
  String get analyticsContainers => 'Контејнери';

  @override
  String get analyticsTopGenres => 'Врвни жанрови';

  @override
  String get analyticsReleaseYears => 'Години на издавање';

  @override
  String get analyticsContentRatings => 'Оценки за содржина';

  @override
  String get analyticsRuntimeBuckets => 'Кофи за траење';

  @override
  String get analyticsFileFormats => 'Формати на датотеки';

  @override
  String get analyticsNoData => 'Нема достапни податоци.';

  @override
  String get adminServerInfo => 'Информации за серверот';

  @override
  String get adminRestartPending => 'Рестартирај Во очекување';

  @override
  String get adminServerPaths => 'Серверски патеки';

  @override
  String get adminServerActions => 'Дејства на серверот';

  @override
  String get adminRestartServer => 'Рестартирајте го серверот';

  @override
  String get adminShutdownServer => 'Сервер за исклучување';

  @override
  String get adminLibraryScanStarted => 'Скенирањето на библиотеката започна';

  @override
  String errorGeneric(String error) {
    return 'Грешка: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Во тек е рестартирање на серверот';

  @override
  String get adminServerRebootMessage =>
      'Рестартирањето на серверот е во тек, рестартирајте го Moonfin';

  @override
  String get adminActiveSessions => 'Активни сесии';

  @override
  String get adminSessionsLoadFailed => 'Не успеа да се вчитаат сесиите';

  @override
  String get adminNoActiveSessions => 'Нема активни сесии';

  @override
  String get adminRecentActivity => 'Неодамнешна активност';

  @override
  String get adminNoRecentActivity => 'Нема неодамнешна активност';

  @override
  String adminCommandFailed(String error) {
    return 'Командата не успеа: $error';
  }

  @override
  String get adminSendMessage => 'Испрати порака';

  @override
  String get adminMessageTextHint => 'Текст на пораката';

  @override
  String get adminSetVolume => 'Поставете ја јачината на звукот';

  @override
  String get sessionPrev => 'Прет';

  @override
  String get sessionRewind => 'Премотајте назад';

  @override
  String get sessionForward => 'Напред';

  @override
  String get sessionNext => 'Следно';

  @override
  String get sessionVolumeDown => 'Том -';

  @override
  String get sessionVolumeUp => 'Вол +';

  @override
  String get uhd4k => '4К';

  @override
  String get nowPlaying => 'Сега се игра';

  @override
  String get volume => 'Јачина на звук';

  @override
  String get actions => 'Акции';

  @override
  String get videoCodec => 'Видео кодек';

  @override
  String get audioCodec => 'Аудио кодек';

  @override
  String get hwAccel => 'Хард. забрзување';

  @override
  String get completion => 'Завршување';

  @override
  String get adminClearDates => 'Јасни датуми';

  @override
  String get adminActivitySeverityAll => 'Сите нивоа';

  @override
  String get adminActivityDateRange => 'Временски опсег';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Неуспешно вчитување на дневникот на активности: $error';
  }

  @override
  String get adminNoActivityEntries => 'Нема записи за активност';

  @override
  String get adminEditDeviceName => 'Уредете го името на уредот';

  @override
  String get adminCustomName => 'Прилагодено име';

  @override
  String get adminDeviceNameUpdated => 'Името на уредот е ажурирано';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Неуспешно ажурирање на уредот: $error';
  }

  @override
  String get adminDeleteDevice => 'Избриши Уред';

  @override
  String get adminDeviceDeleted => 'Уредот е избришан';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Неуспешно бришење на уредот: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Да се отстрани уредот „$name“? Корисникот ќе треба повторно да се најави на овој уред.';
  }

  @override
  String get adminDeleteAllDevices => 'Избриши ги сите уреди';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Да се отстранат $count уреди? Засегнатите корисници ќе треба повторно да се најават. Вашиот тековен уред не е засегнат.';
  }

  @override
  String get adminDevicesDeletedAll => 'Уредите се отстранети';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Некои уреди се отстранети; $count не можеа да се отстранат.';
  }

  @override
  String get adminDevicesLoadFailed => 'Не успеа да се вчитаат уредите';

  @override
  String get adminSearchDevices => 'Уреди за пребарување';

  @override
  String get adminThisDevice => 'Овој уред';

  @override
  String get adminEditName => 'Уреди име';

  @override
  String get adminLibrariesLoadFailed => 'Не успеа да се вчитаат библиотеките';

  @override
  String get adminNoLibraries => 'Нема конфигурирани библиотеки';

  @override
  String get adminScanAllLibraries => 'Скенирајте ги сите библиотеки';

  @override
  String get adminAddLibrary => 'Додадете библиотека';

  @override
  String adminScanFailed(String error) {
    return 'Неуспешно започнување на скенирањето: $error';
  }

  @override
  String get adminRenameLibrary => 'Преименувај библиотека';

  @override
  String get adminNewName => 'Ново име';

  @override
  String adminLibraryRenamed(String name) {
    return 'Библиотеката е преименувана во „$name“';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Неуспешно преименување: $error';
  }

  @override
  String get adminDeleteLibrary => 'Избришете ја библиотеката';

  @override
  String adminLibraryDeleted(String name) {
    return 'Библиотеката „$name“ е избришана';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Неуспешно бришење на библиотеката: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Неуспешно додавање на патеката: $error';
  }

  @override
  String get adminRemovePath => 'Отстранете ја патеката';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Да се отстрани „$path“ од оваа библиотека?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Неуспешно отстранување на патеката: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Не успеа да се вчита библиотеката';

  @override
  String get adminNoMediaPaths => 'Нема конфигурирани медиумски патеки';

  @override
  String get adminAddPath => 'Додадете патека';

  @override
  String get adminBrowseFilesystem =>
      'Прелистајте го датотечен систем на серверот:';

  @override
  String get adminPreferredMetadataLanguage =>
      'Префериран јазик на метаподатоци';

  @override
  String get adminMetadataLanguageHint => 'на пр. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Код на земјата на метаподатоци';

  @override
  String get adminMetadataCountryHint => 'на пр. САД, ДЕ, ФР';

  @override
  String get adminLibraryTabPaths => 'Патеки';

  @override
  String get adminLibraryTabOptions => 'Опции';

  @override
  String get adminLibraryTabDownloaders => 'Преземачи';

  @override
  String get adminLibMetadataSavers => 'Зачувувачи на метаподатоци';

  @override
  String get adminLibSubtitleDownloaders => 'Преземачи на преводи';

  @override
  String get adminLibLyricDownloaders => 'Преземачи на текстови';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Преземачи на метаподатоци: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Добавувачи на слики: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Овој сервер не нуди преземачи за овој тип библиотека.';

  @override
  String get adminLibrarySectionGeneral => 'Општо';

  @override
  String get adminLibrarySectionMetadata => 'Метаподатоци';

  @override
  String get adminLibrarySectionEmbedded => 'Вградени информации';

  @override
  String get adminLibrarySectionSubtitles => 'Преводи';

  @override
  String get adminLibrarySectionImages => 'Слики';

  @override
  String get adminLibrarySectionSeries => 'Серии';

  @override
  String get adminLibrarySectionMusic => 'Музика';

  @override
  String get adminLibrarySectionMovies => 'Филмови';

  @override
  String get adminLibRealtimeMonitor => 'Овозможи следење во реално време';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Откривај промени во датотеките и обработувај ги автоматски.';

  @override
  String get adminLibEnablePhotos => 'Прикажувај фотографии';

  @override
  String get adminLibSaveLocalMetadata =>
      'Зачувувај ги сликите во медиумските папки';

  @override
  String get adminLibRefreshInterval =>
      'Автоматско освежување на метаподатоците';

  @override
  String get adminLibRefreshNever => 'Никогаш';

  @override
  String get adminLibDefault => 'Стандардно';

  @override
  String get adminLibDisplayTitle => 'Приказ';

  @override
  String get adminLibDisplaySection => 'Приказ на библиотеката';

  @override
  String get adminLibFolderView =>
      'Прикажувај приказ со папки за обичните медиумски папки';

  @override
  String get adminLibSpecialsInSeasons =>
      'Прикажувај ги специјалните епизоди во сезоните во кои се емитувани';

  @override
  String get adminLibGroupMovies => 'Групирај ги филмовите во колекции';

  @override
  String get adminLibGroupShows => 'Групирај ги сериите во колекции';

  @override
  String get adminLibExternalSuggestions =>
      'Прикажувај надворешна содржина во предлозите';

  @override
  String get adminLibDateAddedSection => 'Однесување на датумот на додавање';

  @override
  String get adminLibDateAddedLabel => 'Користи датум на додавање од';

  @override
  String get adminLibDateAddedImport => 'Датумот на скенирање во библиотеката';

  @override
  String get adminLibDateAddedFile => 'Датумот на создавање на датотеката';

  @override
  String get adminLibMetadataTitle => 'Метаподатоци и слики';

  @override
  String get adminLibMetadataLangSection =>
      'Претпочитан јазик на метаподатоците';

  @override
  String get adminLibChaptersSection => 'Поглавја';

  @override
  String get adminLibDummyChapterDuration =>
      'Времетраење на фиктивните поглавја (секунди)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Должина на поглавјата генерирани за медиуми што немаат такви. Поставете 0 за оневозможување.';

  @override
  String get adminLibChapterImageResolution =>
      'Резолуција на сликите за поглавјата';

  @override
  String get adminLibNfoTitle => 'NFO поставки';

  @override
  String get adminLibNfoHelp =>
      'NFO метаподатоците се компатибилни со Kodi и слични клиенти. Поставките важат за сите библиотеки што зачувуваат NFO метаподатоци.';

  @override
  String get adminLibKodiUser =>
      'Корисник за кого се зачувуваат податоците за гледање во NFO датотеките';

  @override
  String get adminLibSaveImagePaths =>
      'Зачувувај ги патеките на сликите во NFO датотеките';

  @override
  String get adminLibPathSubstitution =>
      'Овозможи замена на патеките за сликите во NFO датотеките';

  @override
  String get adminLibExtraThumbs =>
      'Копирај ги extrafanart сликите во папка extrathumbs';

  @override
  String get adminLibNone => 'Нема';

  @override
  String adminLibRefreshDays(int days) {
    return '$days дена';
  }

  @override
  String get adminLibEmbeddedTitles => 'Користи ги вградените наслови';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Користи ги вградените наслови за додатоците';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Користи ги вградените информации за епизодите';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Дозволи вградени преводи';

  @override
  String get adminLibEmbeddedAllowAll => 'Сите';

  @override
  String get adminLibEmbeddedAllowText => 'Само текст';

  @override
  String get adminLibEmbeddedAllowImage => 'Само слики';

  @override
  String get adminLibEmbeddedAllowNone => 'Нема';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Прескокни го преземањето ако постојат вградени преводи';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Прескокни го преземањето ако аудио записот се совпаѓа со јазикот за преземање';

  @override
  String get adminLibRequirePerfectMatch =>
      'Барај совршено совпаѓање на преводот';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Зачувувај ги преводите во медиумските папки';

  @override
  String get adminLibChapterImageExtraction => 'Извлекувај слики за поглавјата';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Извлекувај ги сликите за поглавјата при скенирањето на библиотеката';

  @override
  String get adminLibTrickplayExtraction =>
      'Овозможи извлекување на Trickplay слики';

  @override
  String get adminLibTrickplayDuringScan =>
      'Извлекувај ги Trickplay сликите при скенирањето на библиотеката';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Зачувувај ги Trickplay сликите во медиумските папки';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Автоматски спојувај серии што се распространети во повеќе папки';

  @override
  String get adminLibSeasonZeroName => 'Име за приказ на нултата сезона';

  @override
  String get adminLibLufsScan =>
      'Овозможи LUFS скенирање за нормализација на аудиото';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Претпочитај нестандардна ознака за изведувачи';

  @override
  String get adminLibAutoAddToCollection =>
      'Автоматски додавај ги филмовите во колекции';

  @override
  String get adminLibraryNameRequired => 'Потребно е името на библиотеката';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Неуспешно создавање на библиотеката: $error';
  }

  @override
  String get adminLibraryName => 'Име на библиотека';

  @override
  String get adminSelectedPaths => 'Избрани патеки:';

  @override
  String get adminCreateLibrary => 'Креирај библиотека';

  @override
  String get paths => 'Патеки:';

  @override
  String get adminDisableUser => 'Оневозможи корисник';

  @override
  String get adminEnableUser => 'Овозможи корисник';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Да се оневозможи $name? Нема да може да се најави.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Да се овозможи $name? Ќе може повторно да се најави.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Корисникот „$name“ е оневозможен';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Корисникот „$name“ е овозможен';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Неуспешно ажурирање на политиката за корисникот: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Не успеа да се вчитаат корисници';

  @override
  String get adminSearchUsers => 'Пребарувајте корисници';

  @override
  String get adminEditUser => 'Уреди корисник';

  @override
  String get adminAddUser => 'Додај корисник';

  @override
  String adminUserCreateFailed(String error) {
    return 'Неуспешно создавање на корисникот: $error';
  }

  @override
  String get adminCreateUser => 'Креирај корисник';

  @override
  String get adminPasswordOptional => 'Лозинка (изборно)';

  @override
  String get adminUsernameRequired => 'Корисничкото име не може да биде празно';

  @override
  String adminSaveFailed(String error) {
    return 'Неуспешно зачувување: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Лозинките не се совпаѓаат';

  @override
  String adminFailed(String error) {
    return 'Неуспешно: $error';
  }

  @override
  String get adminUserLoadFailed => 'Не успеа да се вчита корисникот';

  @override
  String get adminDeleteUser => 'Избриши корисник';

  @override
  String get admin => 'Админ';

  @override
  String get adminFullAccessWarning =>
      'Администраторите имаат целосен пристап до серверот. Доделете со претпазливост.';

  @override
  String get administrator => 'Администратор';

  @override
  String get adminHiddenUser => 'Скриен корисник';

  @override
  String get adminAllowMediaPlayback => 'Дозволете репродукција на медиуми';

  @override
  String get adminAllowAudioTranscoding => 'Дозволете аудио транскодирање';

  @override
  String get adminAllowVideoTranscoding => 'Дозволете транскодирање на видео';

  @override
  String get adminAllowRemuxing => 'Дозволете ремуксирање';

  @override
  String get adminForceRemoteTranscoding =>
      'Принудно транскодирање на далечинскиот извор';

  @override
  String get adminAllowContentDownloading => 'Дозволете преземање содржина';

  @override
  String get adminAllowPublicSharing => 'Дозволете јавно споделување';

  @override
  String get adminAllowRemoteControl =>
      'Дозволете далечинска контрола на други корисници';

  @override
  String get adminAllowSharedDeviceControl =>
      'Дозволи контрола на споделениот уред';

  @override
  String get adminAllowRemoteAccess => 'Дозволете далечински пристап';

  @override
  String get adminLeaveEmptyNoLimit => 'Оставете празно без ограничување';

  @override
  String get adminMaxActiveSessions => 'Максимални активни сесии';

  @override
  String get adminAllowLiveTvAccess => 'Дозволете пристап до ТВ во живо';

  @override
  String get adminAllowLiveTvManagement => 'Дозволете управување со ТВ во живо';

  @override
  String get adminAllowCollectionManagement =>
      'Дозволете управување со наплатата';

  @override
  String get adminAllowSubtitleManagement => 'Дозволете управување со преводи';

  @override
  String get adminAllowLyricManagement => 'Дозволете управување со лириката';

  @override
  String get adminEnableAllLibraryAccess =>
      'Овозможете пристап до сите библиотеки';

  @override
  String get adminChangePassword => 'Променете ја лозинката';

  @override
  String get adminNewPassword => 'Нова лозинка';

  @override
  String get adminConfirmPassword => 'Потврдете ја лозинката';

  @override
  String get adminSetPassword => 'Поставете лозинка';

  @override
  String get adminResetPassword => 'Ресетирајте ја лозинката';

  @override
  String get adminPasswordReset => 'Ресетирање на лозинката';

  @override
  String get adminPasswordUpdated => 'Лозинката е ажурирана';

  @override
  String get adminUserSettings => 'Кориснички поставки';

  @override
  String get adminLibraryAccess => 'Пристап до библиотека';

  @override
  String get adminEnableAllDevices => 'Овозможете пристап до сите уреди';

  @override
  String get adminEnableAllChannels => 'Овозможете пристап до сите канали';

  @override
  String get adminParentalControl => 'Родителска контрола';

  @override
  String get adminMaxParentalRating => 'Максимална дозволена родителска оцена';

  @override
  String get adminMaxParentalRatingHint =>
      'Содржината со повисока оцена ќе биде скриена од овој корисник.';

  @override
  String get adminParentalRatingNone => 'Нема';

  @override
  String get adminBlockUnratedItems =>
      'Блокирај ставки без или со непрепознаени информации за оцена';

  @override
  String get adminUnratedBook => 'Книги';

  @override
  String get adminUnratedChannelContent => 'Канали';

  @override
  String get adminUnratedLiveTvChannel => 'ТВ во живо';

  @override
  String get adminUnratedMovie => 'Филмови';

  @override
  String get adminUnratedMusic => 'Музика';

  @override
  String get adminUnratedTrailer => 'Трејлери';

  @override
  String get adminUnratedSeries => 'Серии';

  @override
  String get adminAccessSchedules => 'Распореди за пристап';

  @override
  String get adminAccessSchedulesHint =>
      'Дозволи пристап само во закажаните времиња подолу. Кога не е поставен распоред, пристапот е дозволен цел ден.';

  @override
  String get adminAddSchedule => 'Додај распоред';

  @override
  String get adminScheduleDay => 'Ден';

  @override
  String get adminScheduleStart => 'Почеток';

  @override
  String get adminScheduleEnd => 'Крај';

  @override
  String get adminDayEveryday => 'Секој ден';

  @override
  String get adminDayWeekday => 'Работен ден';

  @override
  String get adminDayWeekend => 'Викенд';

  @override
  String get adminDaySunday => 'Недела';

  @override
  String get adminDayMonday => 'Понеделник';

  @override
  String get adminDayTuesday => 'Вторник';

  @override
  String get adminDayWednesday => 'Среда';

  @override
  String get adminDayThursday => 'Четврток';

  @override
  String get adminDayFriday => 'Петок';

  @override
  String get adminDaySaturday => 'Сабота';

  @override
  String get adminAllowedTags => 'Дозволени ознаки';

  @override
  String get adminAllowedTagsHint =>
      'Се прикажува само содржина со овие ознаки. Оставете празно за да дозволите сè.';

  @override
  String get adminBlockedTags => 'Блокирани ознаки';

  @override
  String get adminBlockedTagsHint =>
      'Содржината со овие ознаки е скриена од овој корисник.';

  @override
  String get adminAddTag => 'Додај ознака';

  @override
  String get adminAuthProvider => 'Провајдер за автентикација';

  @override
  String get adminPasswordResetProvider => 'Провајдер за ресетирање лозинка';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Максимален број неуспешни обиди за најава пред заклучување';

  @override
  String get adminLoginAttemptsHint =>
      'Поставете 0 за стандардната вредност или -1 за да го оневозможите заклучувањето.';

  @override
  String get adminSyncPlayAccess => 'Пристап до SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Дозволи создавање и придружување кон групи';

  @override
  String get adminSyncPlayJoin => 'Дозволи придружување кон групи';

  @override
  String get adminSyncPlayNone => 'Без пристап';

  @override
  String get adminContentDeletionFolders => 'Дозволи бришење содржина од';

  @override
  String get adminResetPasswordWarning =>
      'Ова ќе ја отстрани лозинката. Корисникот ќе може да се најави без лозинка.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Серверот врати HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Дали сте сигурни дека сакате да го избришете $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Корисникот „$name“ е избришан';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Неуспешно бришење на корисникот: $error';
  }

  @override
  String get adminCreateApiKey => 'Креирај API клуч';

  @override
  String get adminAppName => 'Име на апликацијата';

  @override
  String get adminApiKeyCreated => 'Создаден клуч API';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Клучот е успешно создаден. Серверот не го врати токенот. Проверете ги клучевите на API на серверот.';

  @override
  String get adminKeyCopied => 'Клучот е копиран во таблата со исечоци';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Неуспешно создавање на клучот: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Недостасува клучен токен од одговорот на серверот';

  @override
  String get adminRevokeApiKey => 'Отповикајте го клучот на API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Да се отповика клучот за $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Клучот API е отповикан';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Неуспешно отповикување на клучот: $error';
  }

  @override
  String get adminApiKeysLoadFailed =>
      'Не успеа да се вчитаат клучевите на API';

  @override
  String get adminApiKeysTitle => 'API клучеви';

  @override
  String get adminCreateKey => 'Креирај клуч';

  @override
  String get adminNoApiKeys => 'Не се пронајдени клучеви за API';

  @override
  String get adminUnknownApp => 'Непозната апликација';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Токен: $token\\nСоздаден: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Создај резервна копија';

  @override
  String get adminBackupDatabase => 'База на податоци';

  @override
  String get adminBackupDatabaseAlways => 'Секогаш вклучена';

  @override
  String get adminBackupMetadata => 'Метаподатоци';

  @override
  String get adminBackupSubtitles => 'Преводи';

  @override
  String get adminBackupTrickplay => 'Trickplay слики';

  @override
  String get adminCreatingBackup => 'Се создава резервна копија...';

  @override
  String get adminBackupCreated => 'Бекапот е направен успешно';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Неуспешно создавање на резервната копија: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Недостасува резервна патека во одговорот на серверот';

  @override
  String adminBackupManifest(String name) {
    return 'Манифест: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Неуспешно вчитување на манифестот: $error';
  }

  @override
  String get adminConfirmRestore => 'Потврдете го обновувањето';

  @override
  String get adminRestoringBackup => 'Се враќа резервната копија...';

  @override
  String adminRestoreFailed(String error) {
    return 'Неуспешно враќање на резервната копија: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Не успеа да се вчитаат бекап';

  @override
  String get adminCreateBackup => 'Направете резервна копија';

  @override
  String get adminNoBackups => 'Не се пронајдени резервни копии';

  @override
  String get adminViewDetails => 'Погледнете ги деталите';

  @override
  String get restore => 'Врати';

  @override
  String get adminLogsLoadFailed =>
      'Не успеа да се вчитаат дневниците на серверот';

  @override
  String get adminNoLogFiles => 'Не се пронајдени датотеки за евиденција';

  @override
  String get adminLogCopied => 'Дневникот е копиран во таблата со исечоци';

  @override
  String get adminSaveLogFile => 'Зачувајте ја датотеката за евиденција';

  @override
  String adminSavedTo(String path) {
    return 'Зачувано во $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Неуспешно зачувување на датотеката: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Неуспешно вчитување на $fileName';
  }

  @override
  String get adminSearchInLog => 'Пребарајте во дневникот';

  @override
  String get adminNoMatchingLines => 'Нема соодветни линии';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Неуспешно вчитување на задачите: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Не се пронајдени закажани задачи';

  @override
  String get adminNoTasksMatchFilter =>
      'Ниту една задача не одговара на тековниот филтер';

  @override
  String adminTaskStartFailed(String error) {
    return 'Неуспешно стартување на задачата: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Неуспешно запирање на задачата: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Неуспешно вчитување на задачата: $error';
  }

  @override
  String get adminRunNow => 'Стартувај сега';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Неуспешно отстранување на активирањето: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Неуспешно додавање на активирање: $error';
  }

  @override
  String get adminLastExecution => 'Последно извршување';

  @override
  String get adminTriggers => 'Предизвикувачи';

  @override
  String get adminAddTrigger => 'Додадете активирач';

  @override
  String get adminNoTriggers => 'Нема конфигурирани предизвикувачи';

  @override
  String get adminTriggerType => 'Тип на активирањето';

  @override
  String get adminNoLimit => 'Нема ограничување';

  @override
  String adminHours(String hours) {
    return '$hours час(а)';
  }

  @override
  String get adminDayOfWeek => 'Ден во неделата';

  @override
  String get adminSearchPlugins => 'Пребарајте приклучоци...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Неуспешно префрлање на приклучокот: $error';
  }

  @override
  String get adminUninstallPlugin => 'Деинсталирајте го приклучокот';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Дали сте сигурни дека сакате да го деинсталирате „$name“?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Неуспешна деинсталација на приклучокот: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Неуспешна инсталација на пакетот: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Неуспешна инсталација на ажурирањето: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Неуспешно вчитување на приклучоците: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Нема додатоци кои одговараат на вашето пребарување';

  @override
  String get adminNoPluginsInstalled => 'Нема инсталирани додатоци';

  @override
  String adminInstallUpdate(String version) {
    return 'Инсталирај ажурирање (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Неуспешно вчитување на каталогот: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Ниту еден пакет не одговара на вашето пребарување';

  @override
  String get adminNoPackagesAvailable => 'Нема достапни пакети';

  @override
  String get adminExperimentalIntegration => 'Експериментална интеграција';

  @override
  String get adminExperimentalWarning =>
      'Интеграцијата на поставките на приклучокот е сè уште експериментална. Некои страници со поставки може да не се прикажуваат правилно.';

  @override
  String get continueAction => 'Продолжи';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '„$name“ ќе биде отстранет по рестартирање на серверот';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Неуспешна деинсталација: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Се ажурира „$name“ на v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Неуспешно вчитување на приклучокот: $error';
  }

  @override
  String get adminPluginNotFound => 'Приклучокот не е пронајден';

  @override
  String adminPluginVersion(String version) {
    return 'Верзија $version';
  }

  @override
  String get adminEnablePlugin => 'Овозможи приклучок';

  @override
  String get adminPluginSettingsPage => 'Страница за поставки на приклучокот';

  @override
  String get adminRevisionHistory => 'Историја на ревизии';

  @override
  String get adminNoChangelog => 'Нема достапен дневник за промени.';

  @override
  String get adminRemoveRepository => 'Отстранете го складиштето';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Дали сте сигурни дека сакате да го отстраните „$name“?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Неуспешно зачувување на складиштата: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Неуспешно вчитување на складиштата: $error';
  }

  @override
  String get adminRepositoryNameHint => 'на пр. Jellyfin Стабилна';

  @override
  String get adminRepositoryUrl => 'URL на складиштето';

  @override
  String get adminAddEntry => 'Додадете запис';

  @override
  String get adminInvalidUrl => 'Неважечка URL-адреса';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Не може да се вчитаат поставките на приклучокот: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Не може да се отвори $uri';
  }

  @override
  String get adminOpenInBrowser => 'Отворете во прелистувачот';

  @override
  String get adminOpenExternally => 'Отворете надворешно';

  @override
  String get adminGeneralSettings => 'Општи поставки';

  @override
  String get adminServerName => 'Име на серверот';

  @override
  String get adminPreferredMetadataCountry =>
      'Претпочитана земја на метаподатоци';

  @override
  String get adminCachePath => 'Патека на кешот';

  @override
  String get adminMetadataPath => 'Патека за метаподатоци';

  @override
  String get adminLibraryScanConcurrency =>
      'Истовремено скенирање на библиотеката';

  @override
  String get adminParallelImageEncodingLimit =>
      'Паралелно ограничување за кодирање на слики';

  @override
  String get adminSlowResponseThreshold => 'Бавен праг на одговор (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Не успеа да се вчитаат поставките за брендирање';

  @override
  String get adminLoginDisclaimer => 'Одрекување за најава';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML прикажан под формуларот за најавување';

  @override
  String get adminCustomCss => 'Прилагодено CSS';

  @override
  String get adminCustomCssHint => 'Прилагодено CSS на веб-интерфејсот';

  @override
  String get adminEnableSplashScreen => 'Овозможи прскање на екранот';

  @override
  String get adminStreamingLoadFailed =>
      'Не успеа да се вчитаат поставките за пренос';

  @override
  String get adminStreamingDescription =>
      'Поставете глобални ограничувања на брзината на пренос за далечински врски.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Ограничување на брзината на далечински клиент (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Оставете празно или 0 за неограничено';

  @override
  String get adminPlaybackLoadFailed =>
      'Не успеа да се вчитаат поставките за репродукција';

  @override
  String get adminHardwareAcceleration => 'Хардверско забрзување';

  @override
  String get adminVaapiDevice => 'VA-API уред';

  @override
  String get adminEnableHardwareEncoding => 'Овозможи хардверско кодирање';

  @override
  String get adminEnableHardwareDecoding =>
      'Овозможете хардверско декодирање за:';

  @override
  String get adminEncodingThreads => 'Нишки за кодирање';

  @override
  String get adminAutomatic => '0 = автоматски';

  @override
  String get adminTranscodingTempPath => 'Температурна патека за транскодирање';

  @override
  String get adminEnableFallbackFont => 'Овозможи резервен фонт';

  @override
  String get adminFallbackFontPath => 'Повторна патека на фонтот';

  @override
  String get adminAllowSegmentDeletion => 'Дозволи бришење сегмент';

  @override
  String get adminSegmentKeepSeconds => 'Задржување на сегментот (секунди)';

  @override
  String get adminThrottleBuffering => 'Пуферирање на гас';

  @override
  String get adminTrickplayLoadFailed =>
      'Не успеа да се вчитаат поставките за trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Овозможи хардверско забрзување';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Овозможете екстракција само на рамката со клучеви';

  @override
  String get adminKeyFrameSubtitle => 'Побрза, но помала точност';

  @override
  String get adminScanBehavior => 'Скенирајте однесување';

  @override
  String get adminProcessPriority => 'Приоритет на процесот';

  @override
  String get adminImageSettings => 'Поставки за слика';

  @override
  String get adminIntervalMs => 'Интервал (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Колку често да снимате рамки';

  @override
  String get adminWidthResolutions => 'Ширина резолуции';

  @override
  String get adminTileWidth => 'Ширина на плочка';

  @override
  String get adminTileHeight => 'Висина на плочка';

  @override
  String get adminQualitySubtitle =>
      'Пониски вредности = подобар квалитет, поголеми датотеки';

  @override
  String get adminProcessThreads => 'Процес на нишки';

  @override
  String get adminResumeLoadFailed =>
      'Не успеа да се вчитаат поставките за продолжување';

  @override
  String get adminResumeDescription =>
      'Конфигурирајте кога содржината треба да биде означена како делумно репродуцирана или целосно репродуцирана.';

  @override
  String get adminMinResumePercentage => 'Минимален процент на биографија';

  @override
  String get adminMinResumeSubtitle =>
      'Содржините мора да се репродуцираат над овој процент за да се заштеди напредок';

  @override
  String get adminMaxResumePercentage => 'Максимален процент на биографија';

  @override
  String get adminMaxResumeSubtitle =>
      'Содржините се сметаат за целосно пуштени по овој процент';

  @override
  String get adminMinResumeDuration =>
      'Минимално времетраење на биографија (секунди)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Ставките пократки од ова не се продолжуваат';

  @override
  String get adminMinAudiobookResume =>
      'Минимален процент за продолжување на аудиокнигата';

  @override
  String get adminMaxAudiobookResume =>
      'Максимален процент за продолжување на аудиокнигата';

  @override
  String get adminNetworkingLoadFailed =>
      'Не успеа да се вчитаат поставките за мрежа';

  @override
  String get adminNetworkingWarning =>
      'Промените на мрежните поставки може да бараат рестартирање на серверот.';

  @override
  String get adminEnableRemoteAccess => 'Овозможете далечински пристап';

  @override
  String get ports => 'Пристаништа';

  @override
  String get adminHttpPort => 'HTTP порта';

  @override
  String get adminHttpsPort => 'HTTPS порта';

  @override
  String get adminPublicHttpsPort => 'Јавна HTTPS порта';

  @override
  String get adminBaseUrl => 'Основен URL';

  @override
  String get adminBaseUrlHint => 'на пр. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Овозможи HTTPS';

  @override
  String get adminLocalNetwork => 'Локална мрежа';

  @override
  String get adminLocalNetworkAddresses => 'Адреси на локалната мрежа';

  @override
  String get adminKnownProxies => 'Познати полномошници';

  @override
  String get adminRemoteIpFilter => 'Далечински IP филтер';

  @override
  String get adminRemoteIpFilterEntries => 'Далечински IP филтер';

  @override
  String get adminCertificatePath => 'Патека за сертификат';

  @override
  String get whitelist => 'Белата листа';

  @override
  String get blacklist => 'Црна листа';

  @override
  String get notSet => 'Не е поставено';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Неуспешно вчитување на метаподатоците: $error';
  }

  @override
  String get adminRefreshMetadata => 'Освежете ги метаподатоците';

  @override
  String get recursive => 'Рекурзивен';

  @override
  String get adminReplaceAllMetadata => 'Заменете ги сите метаподатоци';

  @override
  String get adminMetadataRefreshRequested =>
      'Побарано е освежување на метаподатоци';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Неуспешно освежување на метаподатоците: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Не се пронајдени далечински совпаѓања';

  @override
  String get adminRemoteResults => 'Далечински резултати';

  @override
  String get adminRemoteMetadataApplied => 'Применети далечински метаподатоци';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Оддалеченото пребарување не успеа: $error';
  }

  @override
  String get adminUpdateContentType => 'Ажурирајте го типот на содржина';

  @override
  String get adminContentType => 'Тип на содржина';

  @override
  String get adminContentTypeUpdated => 'Типот на содржина е ажуриран';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Неуспешно ажурирање на типот содржина: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Не успеа да се вчита уредувачот на метаподатоци';

  @override
  String get adminNoPeopleEntries => 'Нема записи од луѓе';

  @override
  String get adminNoExternalIds => 'Нема достапни надворешни лични карти';

  @override
  String adminImageUpdated(String imageType) {
    return 'Сликата $imageType е ажурирана';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Неуспешно преземање на сликата: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Неподдржан формат на слика';

  @override
  String get adminImageReadFailed => 'Не успеа да се прочита избраната слика';

  @override
  String adminImageUploaded(String imageType) {
    return 'Сликата $imageType е подигната';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Неуспешно подигање на сликата: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Избриши ја сликата $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Сликата $imageType е избришана';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Неуспешно бришење на сликата: $error';
  }

  @override
  String get adminAllProviders => 'Сите провајдери';

  @override
  String get adminNoRemoteImages => 'Не се пронајдени далечински слики';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Откривањето на тјунери не успеа: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U тјунер';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Датотека или URL';

  @override
  String get adminTunerIpAddress => 'IP адреса на тјунерот';

  @override
  String get adminTunerFriendlyName => 'Име за приказ';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Лимит на истовремени врски';

  @override
  String get adminTunerCountHelp =>
      'Максималниот број стримови што тјунерот ги дозволува истовремено. Поставете 0 за неограничено.';

  @override
  String get adminTunerFallbackBitrate =>
      'Резервен максимален битрејт за стриминг';

  @override
  String get adminTunerImportFavoritesOnly => 'Увезувај само омилени канали';

  @override
  String get adminTunerAllowHwTranscoding => 'Дозволи хардверско транскодирање';

  @override
  String get adminTunerAllowFmp4 => 'Дозволи fMP4 контејнер за транскодирање';

  @override
  String get adminTunerAllowStreamSharing => 'Дозволи споделување на стримот';

  @override
  String get adminTunerEnableStreamLooping => 'Овозможи повторување на стримот';

  @override
  String get adminTunerIgnoreDts => 'Игнорирај DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Читај го влезот со изворната честота на кадри';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Датотека или URL';

  @override
  String get adminXmltvMoviePrefix => 'Префикс за филмови';

  @override
  String get adminXmltvMovieCategories => 'Категории за филмови';

  @override
  String get adminXmltvCategoriesHelp =>
      'Одделете повеќе категории со вертикална црта.';

  @override
  String get adminXmltvKidsCategories => 'Категории за деца';

  @override
  String get adminXmltvNewsCategories => 'Категории за вести';

  @override
  String get adminXmltvSportsCategories => 'Категории за спорт';

  @override
  String get adminSdUsername => 'Корисничко име';

  @override
  String get adminSdPassword => 'Лозинка';

  @override
  String get adminSdCountry => 'Држава';

  @override
  String get adminSdCountrySelect => 'Изберете држава';

  @override
  String get adminSdPostalCode => 'Поштенски код';

  @override
  String get adminEnableAllTuners => 'Овозможи ги сите тјунери';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Неуспешно отстранување на тјунерот: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Неуспешно отстранување на провајдерот: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Патека за снимање на серии';

  @override
  String get adminMovieRecordingPath => 'Патека за снимките на филмови';

  @override
  String get adminGuideDaysAuto => 'Автоматски';

  @override
  String get adminRecordingPostProcessor =>
      'Патека до апликацијата за последователна обработка';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Аргументи за последователната обработка';

  @override
  String get adminSaveRecordingNfo => 'Зачувувај NFO метаподатоци за снимките';

  @override
  String get adminSaveRecordingImages => 'Зачувувај слики за снимките';

  @override
  String get adminLiveTvSectionPaths => 'Патеки за снимките';

  @override
  String get adminLiveTvSectionPostProcessing => 'Последователна обработка';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Неуспешно зачувување на поставките: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Не успеа да се вчита администрацијата на ТВ во живо';

  @override
  String get adminTunerDevices => 'Уреди за тјунер';

  @override
  String get adminNoTunerHosts => 'Не се конфигурирани хостови за тјунер';

  @override
  String get adminGuideProviders => 'Даватели на водичи';

  @override
  String get adminGuideRefreshStarted =>
      'Освежувањето на податоците за водичот започна';

  @override
  String get adminGuideRefreshUnavailable =>
      'Задачата за освежување на водичот не е достапна на овој сервер.';

  @override
  String get adminNoListingProviders =>
      'Не се конфигурирани даватели на огласи';

  @override
  String get adminSettingsSaved => 'Поставките се зачувани';

  @override
  String get adminBackupsNotAvailable =>
      'Резервните копии не се достапни на оваа верзија на серверот.';

  @override
  String get adminRestoreWarning1 =>
      'Враќањето ќе ги замени СИТЕ тековни податоци на серверот со резервните податоци.';

  @override
  String get adminRestoreWarning2 =>
      'Тековните поставки на серверот, корисниците и податоците од библиотеката ќе бидат препишани.';

  @override
  String get adminRestoreWarning3 =>
      'Серверот ќе се рестартира по реставрацијата.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Да се врати резервната копија $name сега?';
  }

  @override
  String get adminBackupsTitle => 'Резервни копии';

  @override
  String get adminUnknownDate => 'Непознат датум';

  @override
  String get adminUnnamedBackup => 'Неименувана резервна копија';

  @override
  String get adminApply => 'Примени';

  @override
  String get adminLogsTitle => 'Дневници на серверот';

  @override
  String get adminLogsNewestFirst => 'Најновото прво';

  @override
  String get adminLogsOldestFirst => 'Прво најстариот';

  @override
  String get adminLogsJustNow => 'Само сега';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'пред $minutesм';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'пред $hoursч';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'пред $daysд';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Неуспешно вчитување на $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count совпаѓања';
  }

  @override
  String get adminLogViewerNoMatches => 'Нема соодветни линии';

  @override
  String get adminMetadataEditorTitle => 'Уредувач на метаподатоци';

  @override
  String get adminMetadataIdentify => 'Идентификувај';

  @override
  String get adminMetadataType => 'Тип';

  @override
  String get adminMetadataDetails => 'Детали';

  @override
  String get adminMetadataExternalIds => 'Надворешни лични карти';

  @override
  String get adminMetadataImages => 'Слики';

  @override
  String get adminMetadataFieldTitle => 'Наслов';

  @override
  String get adminMetadataFieldSortTitle => 'Подреди наслов';

  @override
  String get adminMetadataFieldOriginalTitle => 'Оригинален наслов';

  @override
  String get adminMetadataFieldPremiereDate => 'Датум на премиера (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldEndDate => 'Датум на завршување (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldProductionYear => 'Година на производство';

  @override
  String get adminMetadataFieldOfficialRating => 'Официјален рејтинг';

  @override
  String get adminMetadataFieldCommunityRating => 'Оценка на заедницата';

  @override
  String get adminMetadataFieldCriticRating => 'Оценка на критичарите';

  @override
  String get adminMetadataFieldCustomRating => 'Приспособена возрасна ознака';

  @override
  String get adminMetadataFieldTagline => 'Ознака';

  @override
  String get adminMetadataFieldOverview => 'Преглед';

  @override
  String get adminMetadataFieldDisplayOrder => 'Редослед на прикажување';

  @override
  String get adminMetadataDisplayOrderAired => 'Според емитување';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Датум на прво емитување';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Апсолутно';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Дигитално';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Наративен лак';

  @override
  String get adminMetadataDisplayOrderProduction => 'Продукциски';

  @override
  String get adminMetadataDisplayOrderTv => 'ТВ';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Алтернативен';

  @override
  String get adminMetadataDisplayOrderRegional => 'Регионален';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Алтернативен DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Датум на измена';

  @override
  String get adminMetadataDisplayOrderSortName => 'Име за подредување';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Датум на објавување';

  @override
  String get adminMetadataSettings => 'Поставки за метаподатоци';

  @override
  String get adminMetadataDownloadLanguage => 'Претпочитан јазик за преземање';

  @override
  String get adminMetadataCountryRegion => 'Држава/регион';

  @override
  String get adminMetadataInheritHelp =>
      'Оставете го ова на Стандардно за да се наследи поставката од родителската ставка или од стандардната поставка на серверот.';

  @override
  String get adminMetadataField3DFormat => '3D-формат';

  @override
  String get adminMetadataPersonKindActor => 'Актер';

  @override
  String get adminMetadataPersonKindDirector => 'Режисер';

  @override
  String get adminMetadataPersonKindComposer => 'Композитор';

  @override
  String get adminMetadataPersonKindWriter => 'Сценарист';

  @override
  String get adminMetadataPersonKindGuestStar => 'Гостин-ѕвезда';

  @override
  String get adminMetadataPersonKindProducer => 'Продуцент';

  @override
  String get adminMetadataPersonKindConductor => 'Диригент';

  @override
  String get adminMetadataPersonKindLyricist => 'Текстописец';

  @override
  String get adminMetadataPersonKindArranger => 'Аранжер';

  @override
  String get adminMetadataPersonKindEngineer => 'Инженер';

  @override
  String get adminMetadataPersonKindMixer => 'Инженер за микс';

  @override
  String get adminMetadataPersonKindRemixer => 'Ремиксер';

  @override
  String get adminMetadataPersonKindCreator => 'Креатор';

  @override
  String get adminMetadataPersonKindArtist => 'Изведувач';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Изведувач на албумот';

  @override
  String get adminMetadataPersonKindAuthor => 'Автор';

  @override
  String get adminMetadataPersonKindIllustrator => 'Илустратор';

  @override
  String get adminMetadataPersonKindPenciller => 'Цртач со молив';

  @override
  String get adminMetadataPersonKindInker => 'Цртач со туш';

  @override
  String get adminMetadataPersonKindColorist => 'Колорист';

  @override
  String get adminMetadataPersonKindLetterer => 'Испишувач на текст';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Автор на корицата';

  @override
  String get adminMetadataPersonKindEditor => 'Уредник';

  @override
  String get adminMetadataPersonKindTranslator => 'Преведувач';

  @override
  String get adminMetadataPersonKindNarrator => 'Наратор';

  @override
  String get adminMetadataAirDays => 'Денови на емитување';

  @override
  String get adminMetadataLockItem =>
      'Заклучете ја оваа ставка за да спречите идни промени на метаподатоците';

  @override
  String get adminMetadataEnabledFields => 'Овозможени полиња';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Отстранете ја ознаката од полето за да го заклучите и да спречите промена на неговите податоци.';

  @override
  String get adminMetadataLockFieldName => 'Име';

  @override
  String get adminMetadataLockFieldOverview => 'Преглед';

  @override
  String get adminMetadataLockFieldGenres => 'Жанрови';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Возрасна ознака';

  @override
  String get adminMetadataLockFieldCast => 'Луѓе';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Локации на продукција';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Место на раѓање';

  @override
  String get adminMetadataLockFieldRuntime => 'Време на траење';

  @override
  String get adminMetadataLockFieldStudios => 'Студија';

  @override
  String get adminMetadataLockFieldTags => 'Тагови';

  @override
  String get adminMetadataGenres => 'Жанрови';

  @override
  String get adminMetadataTags => 'Тагови';

  @override
  String get adminMetadataStudios => 'Студија';

  @override
  String get adminMetadataPeople => 'Луѓе';

  @override
  String get adminMetadataAddGenre => 'Додадете жанр';

  @override
  String get adminMetadataAddTag => 'Додадете ознака';

  @override
  String get adminMetadataAddStudio => 'Додадете студио';

  @override
  String get adminMetadataAddPerson => 'Додадете лице';

  @override
  String get adminMetadataEditPerson => 'Уреди лице';

  @override
  String get adminMetadataRole => 'Улога';

  @override
  String get adminMetadataImagePrimary => 'Примарен';

  @override
  String get adminMetadataImageBackdrop => 'Заднина';

  @override
  String get adminMetadataImageLogo => 'Лого';

  @override
  String get adminMetadataImageBanner => 'Банер';

  @override
  String get adminMetadataImageThumb => 'Палецот';

  @override
  String get adminMetadataProvider => 'Провајдер';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Сликата $imageType е ажурирана';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Сликата $imageType е подигната';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Сликата $imageType е избришана';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Неуспешно преземање на сликата: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Не успеа да се прочита избраната слика';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Неуспешно подигање на сликата: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Избриши ја сликата $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Ова ја отстранува моменталната слика од ставката.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Неуспешно бришење на сликата: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Изберете слика $imageType';
  }

  @override
  String get adminMetadataUpload => 'Поставете';

  @override
  String get adminMetadataUpdate => 'Ажурирање';

  @override
  String get adminMetadataRemoteImage => 'Далечинска слика';

  @override
  String get adminPluginsInstalled => 'Инсталиран';

  @override
  String get adminPluginsCatalog => 'Каталог';

  @override
  String get adminPluginsActive => 'Активен';

  @override
  String get adminPluginsRestart => 'Рестартирајте';

  @override
  String get adminPluginsRestartRequired => 'Потребно е рестартирање';

  @override
  String get adminPluginsNoSearchResults =>
      'Нема додатоци кои одговараат на вашето пребарување';

  @override
  String get adminPluginsNoneInstalled => 'Нема инсталирани додатоци';

  @override
  String get adminPluginsNoneActive => 'Нема активни приклучоци';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Ниеден приклучок не бара рестартирање на серверот';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Достапно ажурирање: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Достапно е ажурирање';

  @override
  String get adminPluginsPendingRemoval =>
      'Во очекување на отстранување по рестартирање';

  @override
  String get adminPluginsChangesPending => 'Промените чекаат на рестартирање';

  @override
  String get adminPluginsEnable => 'Овозможи';

  @override
  String get adminPluginsDisable => 'Оневозможи';

  @override
  String get adminPluginsInstallUpdate => 'Инсталирајте ажурирање';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Инсталирај ажурирање (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Ниту еден пакет не одговара на вашето пребарување';

  @override
  String get adminPluginsCatalogEmpty => 'Нема достапни пакети';

  @override
  String adminPluginsInstalling(String name) {
    return '„$name“ се инсталира...';
  }

  @override
  String get adminPluginDetailExperimental => 'Експериментална интеграција';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Интеграцијата на поставките на приклучокот е сè уште експериментална. Некои полиња или распореди можеби сè уште не се прикажуваат правилно.';

  @override
  String get adminPluginDetailToggle404 =>
      'Не успеа да се вклучи приклучокот. Серверот не можеше да ја пронајде оваа верзија на приклучокот. Обидете се да ги освежите приклучоците, а потоа обидете се повторно.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Не успеа да се вклучи приклучокот. Ве молиме проверете ги дневниците на серверот за детали.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Поставки за $name';
  }

  @override
  String get adminPluginDetailDetails => 'Детали';

  @override
  String get adminPluginDetailDeveloper => 'Програмер';

  @override
  String get adminPluginDetailRepository => 'Репозиториум';

  @override
  String get adminPluginDetailBundled => 'Во комплет';

  @override
  String get adminPluginDetailEnablePlugin => 'Овозможи приклучок';

  @override
  String get adminPluginDetailRestartRequired =>
      'Потребно е рестартирање на серверот за да стапат на сила промените.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Овој приклучок ќе се отстрани по рестартирање на серверот.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Овој приклучок не функционираше и може да не работи правилно.';

  @override
  String get adminPluginDetailNotSupported =>
      'Овој приклучок не е поддржан од тековната верзија на серверот.';

  @override
  String get adminPluginDetailSuperseded =>
      'Овој приклучок е заменет со понова верзија.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Неуспешно вчитување на складиштата: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Отстранете го складиштето';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Дали сте сигурни дека сакате да го отстраните „$name“?';
  }

  @override
  String get adminReposRemove => 'Отстрани';

  @override
  String adminReposSaveFailed(String error) {
    return 'Неуспешно зачувување на складиштата: $error';
  }

  @override
  String get adminReposEmpty => 'Нема конфигурирани складишта';

  @override
  String get adminReposEmptySubtitle =>
      'Додајте складиште за да ги пребарувате достапните приклучоци';

  @override
  String get adminReposUnnamed => '(неименуван)';

  @override
  String get adminReposEditTitle => 'Уреди складиште';

  @override
  String get adminReposAddTitle => 'Додадете складиште';

  @override
  String get adminReposUrl => 'URL на складиштето';

  @override
  String get adminReposNameHint => 'на пр. Jellyfin Стабилна';

  @override
  String get adminPluginSettingsInvalidUrl => 'Неважечка URL-адреса';

  @override
  String get adminGeneralSettingsTitle => 'Општи поставки';

  @override
  String get adminGeneralMetadataLanguage => 'Префериран јазик на метаподатоци';

  @override
  String get adminGeneralMetadataLanguageHint => 'на пр. en, de, fr';

  @override
  String get adminGeneralMetadataCountry =>
      'Претпочитана земја на метаподатоци';

  @override
  String get adminGeneralMetadataCountryHint => 'на пр. САД, ДЕ, ФР';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Истовремено скенирање на библиотеката';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Паралелно ограничување за кодирање на слики';

  @override
  String get adminUnknownError => 'Непозната грешка';

  @override
  String get adminBrowse => 'Прелистајте';

  @override
  String get adminCloseBrowser => 'Затворете го прелистувачот';

  @override
  String get adminNetworkingTitle => 'Вмрежување';

  @override
  String get adminNetworkingRestartWarning =>
      'Промените на мрежните поставки може да бараат рестартирање на серверот.';

  @override
  String get adminNetworkingEnableHttps => 'Овозможи HTTPS';

  @override
  String get adminNetworkingAddressHint => 'на пр. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Познати полномошници';

  @override
  String get adminNetworkingProxyHint => 'на пр. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Белата листа';

  @override
  String get adminNetworkingBlacklist => 'Црна листа';

  @override
  String get adminNetworkingAddEntry => 'Додадете запис';

  @override
  String get adminBrandingTitle => 'Брендирање';

  @override
  String get adminBrandingLoginDisclaimer => 'Одрекување за најава';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML прикажан под формуларот за најавување';

  @override
  String get adminBrandingCustomCss => 'Прилагодено CSS';

  @override
  String get adminBrandingCustomCssHint => 'Прилагодено CSS на веб-интерфејсот';

  @override
  String get adminBrandingEnableSplash => 'Овозможи прскање на екранот';

  @override
  String get adminBrandingSplashUpload => 'Подигни слика';

  @override
  String get adminBrandingSplashUploaded => 'Почетниот екран е ажуриран';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Неуспешно подигање на почетниот екран';

  @override
  String get adminBrandingSplashDeleted => 'Почетниот екран е отстранет';

  @override
  String get adminBrandingNoSplash => 'Нема прилагоден почетен екран';

  @override
  String get adminPlaybackHwAccel => 'Хардверско забрзување';

  @override
  String get adminPlaybackHwAccelLabel => 'Хардверско забрзување';

  @override
  String get adminPlaybackEnableHwEncoding => 'Овозможи хардверско кодирање';

  @override
  String get adminPlaybackQsvDevice => 'QSV уред';

  @override
  String get adminPlaybackEnhancedNvdec => 'Овозможи подобрен NVDEC декодер';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Претпочитај го системскиот хардверски декодер';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-битно HEVC декодирање';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-битно VP9 декодирање';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-битно декодирање';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12-битно декодирање';

  @override
  String get adminPlaybackHwEncodingSection => 'Хардверско кодирање';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Дозволи HEVC кодирање';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Дозволи AV1 кодирање';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Овозможи Intel нискоенергетски H.264 кодер';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Овозможи Intel нискоенергетски HEVC кодер';

  @override
  String get adminPlaybackToneMapping => 'Тонско мапирање';

  @override
  String get adminPlaybackEnableTonemapping => 'Овозможи тонско мапирање';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Овозможи VPP тонско мапирање';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Овозможи VideoToolbox тонско мапирање';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Алгоритам за тонско мапирање';

  @override
  String get adminPlaybackTonemappingMode => 'Режим на тонско мапирање';

  @override
  String get adminPlaybackTonemappingRange => 'Опсег на тонско мапирање';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Десатурација при тонско мапирање';

  @override
  String get adminPlaybackTonemappingPeak => 'Врв на тонско мапирање';

  @override
  String get adminPlaybackTonemappingParam => 'Параметар за тонско мапирање';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Осветленост при VPP тонско мапирање';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Контраст при VPP тонско мапирање';

  @override
  String get adminPlaybackEncoderPreset => 'Пресет на кодерот';

  @override
  String get adminPlaybackH264Crf => 'CRF при H.264 кодирање';

  @override
  String get adminPlaybackH265Crf => 'CRF при H.265 (HEVC) кодирање';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Метод на деинтерлејсинг';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Удвој ја честотата на кадри при деинтерлејсинг';

  @override
  String get adminPlaybackAudioSection => 'Аудио';

  @override
  String get adminPlaybackEnableAudioVbr => 'Овозможи VBR кодирање на аудиото';

  @override
  String get adminPlaybackDownmixBoost => 'Засилување при downmix на аудиото';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Алгоритам за стерео downmix';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Максимална големина на редицата за муксирање';

  @override
  String get adminPlaybackAutoOption => 'Автоматски';

  @override
  String get adminPlaybackEncoding => 'Кодирање';

  @override
  String get adminPlaybackEncodingThreads => 'Нишки за кодирање';

  @override
  String get adminPlaybackFallbackFont => 'Овозможи резервен фонт';

  @override
  String get adminPlaybackFallbackFontPath => 'Повторна патека на фонтот';

  @override
  String get adminPlaybackStreaming => 'Стриминг';

  @override
  String get adminResumeVideo => 'Видео';

  @override
  String get adminResumeAudiobooks => 'Аудио книги';

  @override
  String get adminStreamingBitrateLimit =>
      'Ограничување на брзината на далечински клиент (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Оставете празно или 0 за неограничено';

  @override
  String get adminTrickplayHwAccel => 'Овозможи хардверско забрзување';

  @override
  String get adminTrickplayHwEncoding => 'Овозможи хардверско кодирање';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Овозможете екстракција само на рамката со клучеви';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'Побрза, но помала точност';

  @override
  String get adminTrickplayNonBlocking => 'Не-Блокирање';

  @override
  String get adminTrickplayBlocking => 'Блокирање';

  @override
  String get adminTrickplayPriorityHigh => 'Високо';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Над нормалното';

  @override
  String get adminTrickplayPriorityNormal => 'Нормално';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Под нормалата';

  @override
  String get adminTrickplayPriorityIdle => 'Неактивен';

  @override
  String get adminTrickplayImageSettings => 'Поставки за слика';

  @override
  String get adminTrickplayInterval => 'Интервал (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Колку често да снимате рамки';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Широчини на пиксели разделени со запирки (на пр. 320)';

  @override
  String get adminTrickplayQuality => 'Квалитет';

  @override
  String get adminTrickplayQScale => 'Скала за квалитет';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Пониски вредности = подобар квалитет, поголеми датотеки';

  @override
  String get adminTrickplayJpegQuality => 'JPEG квалитет';

  @override
  String get adminTrickplayProcessing => 'Обработка';

  @override
  String get adminTasksEmpty => 'Не се пронајдени закажани задачи';

  @override
  String get adminTasksNoFilterMatch =>
      'Ниту една задача не одговара на тековниот филтер';

  @override
  String get adminTaskCancelling => 'Се откажува...';

  @override
  String get adminTaskRunning => 'Трчање...';

  @override
  String get adminTaskNeverRun => 'Никогаш не трчај';

  @override
  String get adminTaskStop => 'Стоп';

  @override
  String get adminRunningTasks => 'Активни задачи';

  @override
  String get adminTaskRun => 'Трчај';

  @override
  String get adminTaskDetailLastExecution => 'Последно извршување';

  @override
  String get adminTaskDetailStarted => 'Започна';

  @override
  String get adminTaskDetailEnded => 'Заврши';

  @override
  String get adminTaskDetailDuration => 'Времетраење';

  @override
  String get adminTaskDetailErrorLabel => 'Грешка:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Секој ден во $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Секој $day во $time';
  }

  @override
  String get adminTaskTriggerStartup => 'При стартување на апликацијата';

  @override
  String get adminTaskTriggerTypeDaily => 'Дневно';

  @override
  String get adminTaskTriggerTypeWeekly => 'Неделно';

  @override
  String get adminTaskTriggerTypeInterval => 'На интервал';

  @override
  String get adminTaskTriggerIntervalLabel => 'Интервал';

  @override
  String get adminTaskTriggerEveryHour => 'Секој час';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часа',
      one: '$count час',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Време';

  @override
  String get adminActivityJustNow => 'Само сега';

  @override
  String get adminActivityLastHour => 'Последниот час';

  @override
  String get adminActivityToday => 'Денес';

  @override
  String get adminActivityYesterday => 'Вчера';

  @override
  String get adminActivityOlder => 'Постари';

  @override
  String adminActivityDaysAgo(int days) {
    return 'пред $daysд';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'пред $hoursч';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'пред $minutesм';
  }

  @override
  String get adminActivityNow => 'сега';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutesм';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hoursч';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$daysд';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day.$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Конфигурирајте генерирање слики за trickplay за сликички за преглед на пребарување.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Јавна HTTPS порта';

  @override
  String get adminNetworkingBaseUrl => 'Основен URL';

  @override
  String get adminNetworkingBaseUrlHint => 'на пр. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Јавен HTTP порт';

  @override
  String get adminNetworkingRequireHttps => 'Барај HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Пренасочи ги сите оддалечени барања кон HTTPS. Нема ефект ако серверот нема важечки сертификат.';

  @override
  String get adminNetworkingCertPassword => 'Лозинка на сертификатот';

  @override
  String get adminNetworkingEnableIpv4 => 'Овозможи IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Овозможи IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'LAN мрежи';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Далечински IP филтер';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API уред';

  @override
  String get adminPlaybackAutomatic => '0 = автоматски';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Температурна патека за транскодирање';

  @override
  String get adminPlaybackSegmentDeletion => 'Дозволи бришење сегмент';

  @override
  String get adminPlaybackSegmentKeep => 'Задржување на сегментот (секунди)';

  @override
  String get adminPlaybackThrottleBuffering => 'Пуферирање на гас';

  @override
  String get adminPlaybackThrottleDelay =>
      'Одложување при ограничување (секунди)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Дозволи извлекување на преводи во реално време';

  @override
  String get adminResumeMinPct => 'Минимален процент на биографија';

  @override
  String get adminResumeMinPctSubtitle =>
      'Содржините мора да се репродуцираат над овој процент за да се заштеди напредок';

  @override
  String get adminResumeMaxPct => 'Максимален процент на биографија';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Содржините се сметаат за целосно пуштени по овој процент';

  @override
  String get adminResumeMinDuration =>
      'Минимално времетраење на биографија (секунди)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Ставките пократки од ова не се продолжуваат';

  @override
  String get adminTrickplayScanBehavior => 'Скенирајте однесување';

  @override
  String get adminTrickplayProcessPriority => 'Приоритет на процесот';

  @override
  String get adminTrickplayTileWidth => 'Ширина на плочка';

  @override
  String get adminTrickplayTileHeight => 'Висина на плочка';

  @override
  String get adminTrickplayProcessThreads => 'Процес на нишки';

  @override
  String get adminTrickplayWidthResolutions => 'Ширина резолуции';

  @override
  String get adminMetadataDefault => 'Стандардно';

  @override
  String get adminMetadataContentTypeUpdated => 'Типот на содржина е ажуриран';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Неуспешно ажурирање на типот содржина: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Бавен праг на одговор (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Овозможи предупредувања за бавен одговор';

  @override
  String get adminGeneralQuickConnect => 'Овозможи Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Сервер';

  @override
  String get adminGeneralSectionMetadata => 'Метаподатоци';

  @override
  String get adminGeneralSectionPaths => 'Патеки';

  @override
  String get adminGeneralSectionPerformance => 'Перформанси';

  @override
  String get adminGeneralCachePath => 'Патека на кешот';

  @override
  String get adminGeneralMetadataPath => 'Патека за метаподатоци';

  @override
  String get adminGeneralServerName => 'Име на серверот';

  @override
  String get adminGeneralDisplayLanguage => 'Претпочитан јазик за приказ';

  @override
  String get adminSettingsLoadFailed => 'Не успеа да се вчитаат поставките';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Неуспешно ажурирање на мапирањата: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Временско ограничување: $duration';
  }

  @override
  String get folders => 'Папки';

  @override
  String get libraries => 'Библиотеки';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay е оневозможен';

  @override
  String get syncPlayDisabledMessage =>
      'Овозможете SyncPlay во Поставки за да користите синхронизирана репродукција.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Серверот не е поддржан';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay бара Jellyfin сервер. Тековниот сервер не го поддржува.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Група';

  @override
  String get syncPlayGroupTooltip => 'Група SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# учесници',
      one: '# учесник',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Игнорирај чекање';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Не ја задржувајте групата додека уредов се баферира';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Продолжете локално без да чекате бавни членови';

  @override
  String get syncPlayRepeat => 'Повторете';

  @override
  String get syncPlayRepeatSubtitle =>
      'Повторувајте една ставка или целиот редослед';

  @override
  String get syncPlayRepeatOne => 'Еден';

  @override
  String get syncPlayShuffleSubtitle =>
      'Пуштајте го редоследот по ред или измешано';

  @override
  String get syncPlayShuffleModeShuffled => 'Измешано';

  @override
  String get syncPlayShuffleModeSorted => 'Подредени';

  @override
  String get syncPlayParticipantYou => 'Вие';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'сѐ уште нема ништо во редоследот';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Другите можат да се приклучат од нивниот екран на SyncPlay додека постои оваа група.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Синхронизирајте го тековниот ред за репродукција';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Заменете ја групната редица со она што се игра локално';

  @override
  String get syncPlayLeaveGroup => 'Напуштете ја групата';

  @override
  String get syncPlayGroupQueue => 'Групна редица';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Ставка $index';
  }

  @override
  String get syncPlayPlayNow => 'Играј сега';

  @override
  String get syncPlayCreateNewGroup => 'Направете нова група';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Гледајте заедно со сите што ќе се приклучат';

  @override
  String get syncPlayGroupName => 'Име на групата';

  @override
  String get syncPlayDefaultGroupName => 'Мојата група SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Креирај група';

  @override
  String get syncPlayAvailableGroups => 'Достапни групи';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Достапни групи · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Нема достапни групи';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Групите што ќе ги создадат други на овој сервер ќе се појават тука.';

  @override
  String get syncPlayJoinGroupQuestion =>
      'Да се ​​придружите на групата SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Приклучувањето на група SyncPlay може да ја замени вашата тековна редица за репродукција. Да продолжиме?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Приклучувањето кон група може да го замени вашиот тековен редослед на репродукција.';

  @override
  String get syncPlayJoin => 'Приклучи се';

  @override
  String get syncPlayStateIdle => 'Неактивен';

  @override
  String get syncPlayStateWaiting => 'Чекање';

  @override
  String get syncPlayStatePaused => 'Паузирано';

  @override
  String get syncPlayStatePlaying => 'Играње';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName се приклучи на SyncPlay групата';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName ја напушти SyncPlay групата';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Пристапот во SyncPlay е одбиен';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Немате пристап до една или повеќе ставки во оваа група SyncPlay. Побарајте од сопственикот на групата да ги потврди дозволите за библиотеката или да избере друга редица.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Синхронизирање на репродукцијата со $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Гласовното пребарување е недостапно.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Неуспешно репродукција на Dolby Vision Direct';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Директната репродукција не успеа да започне за овој пренос на Dolby Vision. Обидете се повторно да користите транскод на серверот?';

  @override
  String get retryWithTranscode => 'Обидете се повторно со транскод';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision не е поддржан';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Овој уред не може директно да ја декодира содржината на Dolby Vision. Користете резервен HDR10 или побарајте транскодирање на серверот.';

  @override
  String get rememberMyChoice => 'Запомнете го мојот избор';

  @override
  String get playHdr10Fallback => 'Репродуцирајте го резервниот HDR10';

  @override
  String get requestTranscode => 'Побарајте транскод';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'откриени # редови',
      one: 'откриен # ред',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Види ги сите';

  @override
  String get noItems => 'Нема ставки';

  @override
  String get switchUser => 'Префрли корисник';

  @override
  String get remoteControl => 'Далечински управувач';

  @override
  String get mediaBarLoading => 'Се вчитува медиумската лента...';

  @override
  String get mediaBarError => 'Медиумската лента не успеа да се вчита';

  @override
  String get offlineServerUnavailable =>
      'Поврзан на интернет, но тековниот сервер е недостапен.';

  @override
  String get offlineNoInternet =>
      'Вие сте офлајн. Достапна е само преземената содржина.';

  @override
  String get offlineFileNotAvailable => 'Датотеката не е достапна';

  @override
  String get offlineSwitchServer => 'Префрли сервер';

  @override
  String get offlineSavedMedia => 'Зачувани медиуми';

  @override
  String get offlineBannerTitle => 'Не сте поврзани';

  @override
  String get offlineBannerSubtitle => 'Се прикажуваат вашите преземања';

  @override
  String get serverUnreachableBannerTitle =>
      'Не може да се пристапи до вашиот сервер';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Се пушта од преземањата додека не се врати';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Далечинска репродукција';

  @override
  String castControlFailed(String error) {
    return 'Контролата за емитување не успеа: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Контроли за $kind';
  }

  @override
  String get castDeviceVolume => 'Јачина на звук на уредот';

  @override
  String get castVolumeUnavailable => 'Недостапно';

  @override
  String castStopKind(String kind) {
    return 'Запри $kind';
  }

  @override
  String get audioLabel => 'Аудио';

  @override
  String get subtitlesLabel => 'Преводи';

  @override
  String get pinConfirmTitle => 'Потврдете PIN';

  @override
  String get pinSetTitle => 'Поставете PIN';

  @override
  String get pinEnterTitle => 'Внесете PIN';

  @override
  String get pinReenterToConfirm =>
      'Повторно внесете го вашиот PIN за да потврдите';

  @override
  String pinEnterNDigit(int length) {
    return 'Внесете $length-цифрен PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Внесете го вашиот $length-цифрен PIN';
  }

  @override
  String get kidsMode => 'Детски режим';

  @override
  String get kidsModeSubtitle =>
      'Поедноставете ја апликацијата и заклучете го излезот со PIN';

  @override
  String get kidsModeExit => 'Излезете од детски режим';

  @override
  String get kidsModeExitSubtitle =>
      'Внесете го вашиот PIN за да ја вратите целата апликација';

  @override
  String get kidsModeNoPin =>
      'На овој уред нема PIN за Детскиот режим, па останува вклучен. Ќе се исклучи ако ги избришете податоците на апликацијата.';

  @override
  String get kidsShowsTitle => 'Мои серии';

  @override
  String get kidsShowsSayIt => 'Кажи го';

  @override
  String get kidsShowsSpellIt => 'Напиши го';

  @override
  String get kidsShowsEmpty => 'Сѐ уште нема серии овде';

  @override
  String get kidsSpellPickLetter => 'Избери буква';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Ништо не се вика „$letters“';
  }

  @override
  String get kidsSpellTryAnother =>
      'Пробај со друга буква или избери некое од овие';

  @override
  String get kidsMoviesTitle => 'Мои филмови';

  @override
  String get kidsMoviesEmpty => 'Сѐ уште нема филмови овде';

  @override
  String get kidsGamesTitle => 'Мои игри';

  @override
  String get kidsGamesEmpty => 'Сѐ уште нема игри овде';

  @override
  String kidsHomeGreeting(String name) {
    return 'Здраво, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Побарај од $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Им испраќа порака да го исклучат Детскиот режим';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first или $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Се чека одговор од $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title рече да';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title рече не сега';
  }

  @override
  String get kidsModeAskEnded =>
      'Никој не одговори. Можеш да прашаш повторно подоцна.';

  @override
  String get kidsModeAskFailed => 'Пораката не стигна. Пробај повторно.';

  @override
  String kidsAskTitle(String name) {
    return '$name сака да го напушти Детскиот режим';
  }

  @override
  String kidsAskBody(String name) {
    return 'Со одобрувањето се исклучува Детскиот режим на уредот што го користи $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Детскиот режим се исклучува за $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Детскиот режим останува вклучен за $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title веќе одговори';
  }

  @override
  String get kidsAskGone => 'Ова барање заврши';

  @override
  String get kidsAskInKidsMode =>
      'Овој уред е во Детски режим, па возрасно лице мора да одговори на својот уред.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Внесете го PIN-кодот за Детски режим за да се префрлите на $name';
  }

  @override
  String get kidsPlayerWords => 'Зборови на екранот';

  @override
  String get kidsPlayerAlmostDone => 'Уште малку!';

  @override
  String get pinIncorrect => 'Неточен ПИН';

  @override
  String pinTryAgainIn(String wait) {
    return 'Премногу обиди. Обидете се повторно за $wait.';
  }

  @override
  String get pinMismatch => 'PIN-кодовите не се совпаѓаат';

  @override
  String get pinForgot => 'Го заборавивте ПИН-кодот?';

  @override
  String get pinClear => 'Исчисти';

  @override
  String get pinBackspace => 'Бришење';

  @override
  String get quickConnectAuthorized => 'Барањето за Quick Connect е одобрено.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Кодот за Quick Connect е неважечки или истечен.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect не е поддржан на овој сервер.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Неуспешно одобрување на кодот за Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect е оневозможен на овој сервер.';

  @override
  String get quickConnectForbidden =>
      'Вашата сметка не може да го одобри ова барање за Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Кодот за Quick Connect не е пронајден. Обидете се со нов код.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect не успеа: $message';
  }

  @override
  String get quickConnectEnterCode => 'Внесете код';

  @override
  String get quickConnectAuthorize => 'Овластете';

  @override
  String remoteCommandFailed(String error) {
    return 'Командата не успеа: $error';
  }

  @override
  String get remoteControlTitle => 'Далечински управувач';

  @override
  String get remoteFailedToLoadSessions => 'Не успеа да се вчитаат сесиите';

  @override
  String get remoteNoSessions => 'Нема контролирани сесии';

  @override
  String get remoteStartPlayback => 'Започнете со репродукција на друг уред';

  @override
  String get unknownUser => 'Непознат';

  @override
  String get unknownItem => 'Непознат';

  @override
  String get remoteNothingPlaying => 'Ништо не се игра на оваа сесија';

  @override
  String get castingStarted => 'Емитувањето започна на избраниот уред';

  @override
  String castingFailed(String error) {
    return 'Неуспешно започнување на емитувањето: $error';
  }

  @override
  String get noRemoteDevices =>
      'Нема достапни уреди за далечинско репродукција.';

  @override
  String get noRemoteDevicesIos =>
      'Нема достапни уреди за далечинско репродукција.\n\nНа iOS, целите на AirPlay може да се недостапни во симулаторот.';

  @override
  String get trackActionPlayNext => 'Играј Следно';

  @override
  String get trackActionViewDetails => 'Погледнете ги деталите';

  @override
  String get trackActionAddToQueue => 'Додај во редица';

  @override
  String get trackActionAddToPlaylist => 'Додај во плејлиста';

  @override
  String get trackActionCancelDownload => 'Откажи преземање';

  @override
  String get trackActionDeleteFromPlaylist => 'Избриши од плејлиста';

  @override
  String get trackActionMoveUp => 'Движете се нагоре';

  @override
  String get trackActionMoveDown => 'Движете се надолу';

  @override
  String get trackActionRemoveFromFavorites => 'Отстрани од Омилени';

  @override
  String get trackActionAddToFavorites => 'Додај во Омилени';

  @override
  String get trackActionGoToAlbum => 'Одете во албумот';

  @override
  String get trackActionGoToArtist => 'Одете во Уметникот';

  @override
  String trackActionDownloading(String name) {
    return 'Се презема $name...';
  }

  @override
  String get trackActionDeletedFile => 'Избришана преземената датотека';

  @override
  String get trackActionDeleteFileFailed =>
      'Не може да се избрише преземената датотека';

  @override
  String get shuffleBy => 'Мешај од';

  @override
  String get shuffleLibrary => 'Библиотека';

  @override
  String get shuffleGenre => 'Жанр';

  @override
  String get posterDisplayTitle => 'Приказ';

  @override
  String get posterImageType => 'Тип на слика';

  @override
  String get imageTypePoster => 'Постер';

  @override
  String get imageTypeThumbnail => 'Сликичка';

  @override
  String get imageTypeBanner => 'Банер';

  @override
  String get playlistAddFailed => 'Не успеа да се додаде во плејлистата';

  @override
  String get playlistCreateFailed => 'Не успеа да се создаде плејлиста';

  @override
  String get playlistNew => 'Нова плејлиста';

  @override
  String get playlistCreate => 'Креирај';

  @override
  String get playlistCreateNew => 'Креирајте нова плејлиста';

  @override
  String get playlistNoneFound => 'Не се пронајдени плејлисти';

  @override
  String get addToPlaylist => 'Додај во плејлиста';

  @override
  String get removeFromPlaylist => 'Отстранете од плејлиста';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Да се отстрани $item од $playlist?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Неуспешно отстранување од плејлистата';

  @override
  String get lyricsNotAvailable => 'Нема достапни стихови';

  @override
  String get upNext => 'Напред Следно';

  @override
  String get playNext => 'Играј Следно';

  @override
  String get stillWatchingContent =>
      'Репродукцијата е паузирана. Дали сеуште гледате?';

  @override
  String get stillWatchingStop => 'Стоп';

  @override
  String get stillWatchingContinue => 'Продолжи';

  @override
  String skipSegment(String segment) {
    return 'Прескокни $segment';
  }

  @override
  String get liveTv => 'ТВ во живо';

  @override
  String get continueWatchingAndNextUp => 'Продолжете да гледате и понатаму';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Се презема $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Се презема $fileName';
  }

  @override
  String get nextEpisode => 'Следна епизода';

  @override
  String get moreFromThisSeason => 'Повеќе од оваа сезона';

  @override
  String get playerTooltipPlaybackSpeed => 'Брзина на репродукција';

  @override
  String get playerTooltipCastControls => 'Контроли на Cast';

  @override
  String get playerTooltipPlaybackQuality => 'Брзина на битови';

  @override
  String get playerTooltipEnterFullscreen => 'Влезете на цел екран';

  @override
  String get playerTooltipExitFullscreen => 'Излезете од цел екран';

  @override
  String get playerTooltipFloatOnTop => 'Плови на врвот';

  @override
  String get playerTooltipExitFloatOnTop => 'Оневозможи плови на врвот';

  @override
  String get playerTooltipPictureInPicture => 'Слика во слика';

  @override
  String get playerTooltipExitPictureInPicture => 'Излезете од слика во слика';

  @override
  String get playerPlayingInPictureInPicture =>
      'Се репродуцира во слика во слика';

  @override
  String get playerTooltipLockLandscape => 'Пејзаж за заклучување';

  @override
  String get playerTooltipUnlockOrientation => 'Дозволете ротација';

  @override
  String get playerTooltipPrevious => 'Претходно';

  @override
  String get playerTooltipSeekBack => 'Барај назад';

  @override
  String get playerTooltipSeekForward => 'Барајте напред';

  @override
  String get playerTooltipMinimize => 'Минимизирајте го плеерот';

  @override
  String get miniPlayerOpenPlayer => 'Отворете го плеерот';

  @override
  String get contextMenuMarkWatched => 'Означи како гледано';

  @override
  String get contextMenuMarkUnwatched => 'Означи како невидено';

  @override
  String get contextMenuAddToFavorites => 'Додај во Омилени';

  @override
  String get contextMenuRemoveFromFavorites => 'Отстрани од Омилени';

  @override
  String get contextMenuGoToSeason => 'Одете на сезоната';

  @override
  String get contextMenuGoToSeries => 'Одете во Серии';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Скриј од „Продолжи со гледање“';

  @override
  String get contextMenuHideFromNextUp => 'Скриј од „Следно“';

  @override
  String get contextMenuAddToCollection => 'Додај во колекција';

  @override
  String get contextMenuRemoveFromCollection => 'Отстранете од колекција';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Да се отстрани $item од $collection? Ставката останува во вашата библиотека.';
  }

  @override
  String get removeFromCollectionFailed =>
      'Неуспешно отстранување од колекцијата';

  @override
  String get settingsAdministrationSubtitle =>
      'Пристапете до панелот за администрација на серверот';

  @override
  String get settingsDynamicContent => 'Динамичка содржина';

  @override
  String get settingsDynamicContentSubtitle =>
      'Медиумска лента и визуелни преклопувања';

  @override
  String get settingsAboutSubtitle =>
      'Верзија на апликација, правни информации и кредити';

  @override
  String get settingsSortServersBy => 'Подреди сервери по';

  @override
  String get settingsLastUsed => 'Последно користено';

  @override
  String get settingsAlphabetical => 'Азбучно';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Дозволи самопотпишани сертификати';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Верувај им на серверите што користат самопотпишани TLS сертификати или сертификати од приватен CA. Овозможете само за сервери што ги контролирате. Ова ја оневозможува проверката на сертификатите за сите врски.';

  @override
  String get untrustedServerCertificate =>
      'Сертификатот на овој сервер не е доверлив. Ако ова е ваш сервер и користи самопотпишан или приватен сертификат, можете да го дозволите овде.';

  @override
  String get clientCertTitle => 'Клиентски сертификат';

  @override
  String clientCertHost(String host) {
    return 'Сертификат за $host';
  }

  @override
  String get clientCertChooseFile => 'Изберете датотека';

  @override
  String get clientCertPassword => 'Лозинка на сертификатот';

  @override
  String get clientCertStartUpload => 'Испратете од телефон';

  @override
  String get clientCertUploadHint =>
      'Скенирајте го овој код со вашиот телефон или отворете ја адресата во неговиот прелистувач, па изберете ја датотеката и внесете ја нејзината лозинка.';

  @override
  String get clientCertStopUpload => 'Прекинете со чекање';

  @override
  String get clientCertNoFileData =>
      'Датотеката не можеше да се прочита. Обидете се повторно.';

  @override
  String get clientCertPickFailed =>
      'Не можеше да се отвори избирачот на датотеки.';

  @override
  String get clientCertUploadFailed =>
      'Страницата за прикачување не можеше да се стартува. Обидете се повторно.';

  @override
  String get clientCertNoSecureStorage =>
      'Овој уред нема безбедно складиште, па сертификатот не може да се зачува. На Linux инсталирајте libsecret и обидете се повторно.';

  @override
  String get clientCertDecodeFailed =>
      'Таа датотека не можеше да се прочита како сертификат. Проверете дали е .p12 или .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Таа лозинка не го отклучува овој сертификат.';

  @override
  String get clientCertRequired =>
      'На овој сервер му треба клиентски сертификат (mTLS). Додадете сертификат за овој хост за да продолжите.';

  @override
  String clientCertExpired(String date) {
    return 'Сертификатот за овој сервер истече на $date. Заменете го за да продолжите.';
  }

  @override
  String get clientCertAddButton => 'Додадете клиентски сертификат';

  @override
  String get settingsClientCertificates => 'Клиентски сертификати';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Сертификати што оваа апликација им ги доставува на серверите што бараат сертификат (mTLS)';

  @override
  String get clientCertSubject => 'Субјект';

  @override
  String clientCertExpires(String date) {
    return 'Истекува на $date';
  }

  @override
  String get clientCertReplace => 'Заменете';

  @override
  String get clientCertAdd => 'Додадете сертификат';

  @override
  String get clientCertAddHostPrompt =>
      'На кој хост на серверот му треба сертификат?';

  @override
  String get itemBlockedByParentalControls => 'Ова не е достапно';

  @override
  String get blockedRatingsCeilingHint =>
      'Блокирањето на возрасна ознака ги блокира и сите повисоки од неа.';

  @override
  String get blockedRatingsUnrankedSection => 'Ја блокира само таа ознака';

  @override
  String get settingsHomePage => 'Почетна страница';

  @override
  String get settingsTwentyFourHourClock => '24-часовен часовник';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Користете 24-часовно форматирање на времето каде и да е прикажан часовникот';

  @override
  String get settingsDateFormat => 'Формат на датум';

  @override
  String get settingsDateFormatDescription =>
      'Изберете помеѓу месец-ден, ден-месец или стандардно за јазичниот регион за календарските датуми и датумите на објавување';

  @override
  String get dateFormatSystem => 'Стандардно за регионот';

  @override
  String get dateFormatMonthDay => 'Месец / ден (ное 10)';

  @override
  String get dateFormatDayMonth => 'Ден / месец (10 ное)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Прикажи го копчето за мешање во лентата за навигација';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Прикажи го копчето за жанрови во лентата за навигација';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Прикажи го копчето за омилени во лентата за навигација';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Прикажувајте го копчето за ТВ во живо во лентата за навигација кога серверот има библиотека за ТВ во живо';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Прикажи го копчето за библиотеки во лентата за навигација';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Прикажи го копчето Seerr во навигациската лента';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Секогаш прикажувај ги текстуалните ознаки во горната навигациска лента';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Вклучете ја видливоста на почетната страница по библиотека. Рестартирајте го Moonfin за да стапат на сила промените.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Медиумска лента и локални прегледи';

  @override
  String get settingsVisualOverlays => 'Визуелни преклопувања';

  @override
  String get settingsSeasonalSurprise => 'Сезонско изненадување';

  @override
  String get useNativeEmulator => 'Изворна емулација';

  @override
  String get useNativeEmulatorSubtitle =>
      'Играјте игри со изворни јадра наместо со веб-плеерот на EmulatorJS';

  @override
  String get emulatorCores => 'Емулаторски јадра';

  @override
  String get emulatorCoresSubtitle =>
      'Преземете системи за да играте игри изворно';

  @override
  String get emulatorCoresDescription =>
      'Изберете кои системи да се инсталираат. Јадрата се обезбедени од проектот libretro и овозможуваат игрите да работат изворно наместо во приказ на прелистувач.';

  @override
  String get emulatorCoreDownloading => 'Преземање';

  @override
  String get emulatorCoreUnavailable => 'Не е достапно за овој уред';

  @override
  String get emulatorCoreDownloadFailed =>
      'Јадрото не можеше да се преземе. Проверете ја врската и обидете се повторно.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Ресетирајте ги поставките за $system на стандардни';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Поставките се ресетирани на стандардни.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Поставките не можеа да се ресетираат. Проверете ја врската и обидете се повторно.';

  @override
  String get downloadedGames => 'Преземени игри';

  @override
  String get downloadedGamesSubtitle =>
      'Ослободете простор зафатен од датотеки на игри';

  @override
  String get downloadedGamesDescription =>
      'Игрите се копираат на овој уред пред да се пуштат. Отстранете ги оние што сте ги завршиле за да ослободите простор. Зачуваните позиции остануваат на серверот и не се бришат.';

  @override
  String get downloadedGamesEmpty => 'Досега нема преземени игри на овој уред.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count игри, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Отстранете ги сите';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Да се отстрани $title од овој уред? Ќе се преземе повторно при следното играње.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Да се отстранат сите преземени игри од овој уред? Ќе се преземат повторно следниот пат кога ќе ги играте.';

  @override
  String get settingsHigh => 'Високо';

  @override
  String get settingsLow => 'Ниско';

  @override
  String get settingsCustomPath => 'Прилагодена патека';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Внесете ја патеката на папката за преземање';

  @override
  String get settingsConcurrentDownloads => 'Истовремени преземања';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Максимален број на ставки за преземање одеднаш.';

  @override
  String get settingsAppInfo => 'ИНФОРМАЦИИ ЗА АПЛИКАЦИЈАТА';

  @override
  String get settingsReportAnIssue => 'Пријавете проблем';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Отворете го следењето на проблеми на GitHub';

  @override
  String get settingsJoinDiscord => 'Придружете се на Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Разговарајте со заедницата';

  @override
  String get settingsJoinTheDiscord => 'Придружете се на Discord';

  @override
  String get settingsSupportMoonfin => 'Поддржете го Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Почестете го развивачот со кафе';

  @override
  String get settingsLegal => 'ПРАВНИ';

  @override
  String get settingsLicenses => 'Лиценци';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Известувања за лиценци со отворен код';

  @override
  String get settingsPrivacyPolicy => 'Политика за приватност';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Како Moonfin се справува со вашите податоци';

  @override
  String get settingsCheckForUpdates => 'Проверете дали има ажурирања';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Проверете за најновото издание на Moonfin';

  @override
  String get settingsBoth => 'И двете';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Измешај го филтерот за тип на содржина';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Опции за аудио траки, обработка и премин';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Автоматска репродукција и секвенционирање';

  @override
  String get settingsSyncplaySubtitle =>
      'Логика за синхронизација за групни сесии';

  @override
  String get settingsSkipIntrosAndOutros => 'Прескокнете воведни и аутроси?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Сегменти: $segment';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Одбројување за медиумските сегменти';

  @override
  String get settingsProgressBar => 'Лента за напредок';

  @override
  String get settingsTimer => 'Тајмер';

  @override
  String get settingsNone => 'Нема';

  @override
  String get settingsSkipButtonAutoHide =>
      'Автоматско сокривање на копчето за прескокнување';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Автоматски го сокрива копчето за прескокнување вовед и одјавна шпица по неколку секунди.';

  @override
  String get settingsPromptUser => 'Пратен корисник';

  @override
  String get settingsSkip => 'Прескокни';

  @override
  String get settingsDoNothing => 'Не правете ништо';

  @override
  String get settingsMaxBitrateDescription =>
      'Отворете ја бит-стапката на стриминг. Содржините над овој праг ќе се транскодираат за да одговараат.';

  @override
  String get settingsMaxResolutionDescription =>
      'Ограничете ја максималната резолуција што ќе ја побара плеерот. Содржините со повисока резолуција ќе бидат транскодирани.';

  @override
  String get settingsPlayerZoomDescription =>
      'Како видеото треба да се скалира за да одговара на екранот.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Мотор за репродукција (Андроид ТВ)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Изберете го стандардниот мотор за репродукција на уредите со Android TV. Промените се применуваат на следната сесија за репродукција.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (препорачано)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (наследство)';

  @override
  String get settingsRedetectDisplay => 'Повторно откријте го екранот';

  @override
  String get settingsRedetectDisplayDescription =>
      'Проверете повторно кои HDR-формати ги поддржува телевизорот. Користете го ова ако насловите во Dolby Vision или HDR10 се транскодираат откако телевизорот или приемникот е вклучен подоцна.';

  @override
  String get settingsDisplayIsSdr => 'Мојот ТВ не поддржува HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Престанете да пријавувате поддршка за HDR за овој екран. Користете го ова само ако откривањето постојано пријавува HDR што вашиот ТВ всушност не може да го прикаже.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Екранот е повторно откриен: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Не се откриени HDR-формати';

  @override
  String get settingsDisplayMarkedSdr => 'Екранот е зачуван како SDR';

  @override
  String get settingsDolbyVisionFallback =>
      'Повратни информации за Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Однесување за наслови на Dolby Vision на уреди без декодирање на Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Прашајте секој пат';

  @override
  String get settingsPreferHdr10Fallback => 'Претпочитајте резервен HDR10';

  @override
  String get settingsPreferServerTranscode => 'Претпочита транскод на серверот';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 Директна репродукција';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Контролира дали стримовите со подобрувачки слој на профилот на Dolby Vision 7 треба да ја насочуваат репродукцијата.';

  @override
  String get settingsAutoAftkrtEnabled => 'Автоматски';

  @override
  String get settingsEnabledOnThisDevice => 'Овозможено';

  @override
  String get settingsDisabledPreferTranscode => 'Исклучено';

  @override
  String get settingsResumeRewindDescription =>
      'Кога продолжувате со репродукцијата (од „Продолжи со гледање“ или од страница со медиумска ставка), колку секунди треба да се преврти?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Кога продолжувате со репродукцијата по притискање на копчето за пауза, колку секунди треба да се преврти?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Колку секунди да скокнете назад откако ќе го притиснете копчето за премотување назад.';

  @override
  String get settingsOneSecond => '1 секунда';

  @override
  String get settingsThreeSeconds => '3 секунди';

  @override
  String get settingsFortyFiveSeconds => '45 секунди';

  @override
  String get settingsSixtySeconds => '60 секунди';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Колку секунди да скокнете напред откако ќе го притиснете копчето за брзо напред.';

  @override
  String get settingsHideControlsAfter => 'Сокривање на контролите по';

  @override
  String get settingsHideControlsAfterDescription =>
      'Колку долго контролите на плеерот остануваат на екранот по последното притискање на копче, допир или движење на глувчето.';

  @override
  String get settingsHdrControlsDimming => 'Затемнување на контролите во HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Белата боја изгледа многу посветло покрај HDR-видео, па контролите на плеерот се затемнуваат за толку додека се репродуцира.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Битстрим AC3 до надворешен декодер';

  @override
  String get settingsCinemaMode => 'Режим на кино';

  @override
  String get settingsCinemaModeSubtitle =>
      'Репродуцирајте трејлери/прелистувачи пред главната карактеристика';

  @override
  String get settingsCinemaModeEpisodes => 'Кинорежим за епизоди';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Пуштајте и воведни видеа пред ТВ-епизодите';

  @override
  String get settingsNextUpDisplayDescription =>
      'Проширено прикажува целосна картичка со уметнички дела и опис на епизодата. Минималното покажува компактно преклопување на одбројувањето. Оневозможено целосно го крие известувањето.';

  @override
  String get settingsShort => 'Кратко';

  @override
  String get settingsLong => 'Долго';

  @override
  String get settingsVeryLong => 'Многу долго';

  @override
  String get settingsVideoStartDelay => 'Одложување на започнување на видеото';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value мс';
  }

  @override
  String get settingsLiveTvDirect => 'Директно ТВ во живо';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Овозможете директна репродукција за ТВ во живо';

  @override
  String get settingsOpenGroups => 'Отворете ги групите';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Креирајте, придружете се или управувајте со групи на SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay е овозможено';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Овозможете ги функциите за групно гледање';

  @override
  String get settingsSyncplayButton => 'Копче SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Прикажи го копчето SyncPlay на лентата за навигација';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Напредна корекција';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Овозможете ситно-грануларна логика за синхронизација';

  @override
  String get settingsSyncplaySyncCorrection => 'Корекција на синхронизација';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Автоматски приспособете ја репродукцијата за да останете синхронизирани';

  @override
  String get settingsSyncplaySpeedToSync => 'Брзина за синхронизација';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Користете прилагодување на брзината на репродукција за да се синхронизирате';

  @override
  String get settingsSyncplaySkipToSync => 'Прескокнете на синхронизација';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Користете барање за синхронизација';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Доцнење со минимална брзина';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Доцнење на максимална брзина';

  @override
  String get settingsSyncplaySpeedDuration => 'Времетраење на брзината';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Минимално доцнење со прескокнување';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Дополнително поместување';

  @override
  String get onNow => 'На сега';

  @override
  String get collections => 'Колекции';

  @override
  String get lastPlayed => 'Последно одиграно';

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
    return 'Неодамна издадени $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Автоматски пушти ја следната епизода';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Автоматски пушти ја следната епизода кога е достапна.';

  @override
  String get skipSilenceTitle => 'Прескокни тишина';

  @override
  String get skipSilenceSubtitle =>
      'Автоматски прескокнувај ги тивките аудио сегменти кога стримот го поддржува тоа.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Дозволи надворешни аудио ефекти';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Дозволи им на апликациите за еквилајзер и ефекти (на пр. Wavelet) да се прикачат на Media3 сесиите за репродукција.';

  @override
  String get disableTunnelingTitle => 'Оневозможи тунелирање';

  @override
  String get disableTunnelingSubtitle =>
      'Наметни репродукција без тунелирање. Корисно на уреди со прекини на аудиото/видеото при тунелирање.';

  @override
  String get enableTunnelingTitle => 'Овозможи тунелирање';

  @override
  String get enableTunnelingSubtitle =>
      'За напредни корисници. Го насочува аудиото и видеото преку спрегнат хардверски пат. Стандардно исклучено бидејќи предизвикува прекини на аудиото/видеото на некои уреди.';

  @override
  String get mapDolbyVisionP7Title => 'Мапирај Dolby Vision профил 7 во HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Пуштај ги стримовите со Dolby Vision профил 7 како HDR10-компатибилен HEVC на уреди без DV.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Пуштајте Dolby Vision со HDR10+ како HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Отфрлете го слојот Dolby Vision од видеата што имаат и HDR10+. Вклучете го ова ако тие видеа се пуштаат со звук, но со црн екран.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Користи вградени стилови на преводите';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Применувај ги боите, фонтовите и позиционирањето вградени во преводот. Оневозможете за да ги користите вашите преференции за стил на преводите.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Користи вградени големини на фонтот на преводите';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Применувај ги предлозите за големина на фонтот вградени во преводот. Оневозможете за да ја користите големината на преводите од вашите преференции за стил.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Прикажи детали за медиумот';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Прикажувај детали за избраната ставка на врвот на страниците со библиотеки.';

  @override
  String get libraryCardTitles => 'Наслови под постери';

  @override
  String get libraryCardTitlesDescription =>
      'Прикажете ги насловот и деталите на секоја ставка под нејзината слика во мрежите на библиотеката.';

  @override
  String get useDetailedSubHeadings => 'Користи детални поднаслови';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Прикажувај детален или минимален поднаслов на страниците со библиотеки.';

  @override
  String get savedThemesDeleteDialogTitle => 'Да се избрише зачуваната тема?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Да се отстрани „$themeName“ од кешот на овој уред?';
  }

  @override
  String get themeStore => 'Продавница за теми';

  @override
  String get themeStoreSubtitle =>
      'Прегледувајте и зачувувајте теми од заедницата';

  @override
  String get themeStoreDescription =>
      'Зачувајте тема за да ја користите како другите ваши зачувани теми.';

  @override
  String get themeStoreEmpty => 'Во моментот нема достапни теми.';

  @override
  String get themeStoreLoadFailed =>
      'Продавницата за теми не можеше да се вчита. Проверете ја врската и обидете се повторно.';

  @override
  String get themeStoreSave => 'Зачувај';

  @override
  String get themeStoreSaveAndApply => 'Зачувај и примени';

  @override
  String get themeStoreSaved => 'Зачувана';

  @override
  String get themeStoreInvalidMessage => 'Оваа тема не можеше да се вчита.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Не можеше да се преземе оваа тема. Проверете ја врската и обидете се повторно.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '„$themeName“ е зачувана.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '„$themeName“ е избришана од овој уред.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '„$themeName“ не можеше да се избрише.';
  }

  @override
  String get savedThemesTitle => 'Зачувани теми';

  @override
  String get savedThemesEmpty =>
      'Не се пронајдени зачувани теми за овој сервер.';

  @override
  String get savedThemesListDescription =>
      'Теми од вашиот сервер и оние што сте ги зачувале од Продавницата за теми. Овде можат да се избришат само теми од Продавницата за теми.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Моментално активна';
  }

  @override
  String get savedThemesDeleteTooltip => 'Избриши ја зачуваната тема';

  @override
  String get savedThemesManageSubtitle =>
      'Управувајте со преземените теми од приклучоци на овој уред';

  @override
  String get themePreview => 'Преглед';

  @override
  String get themePreviewKeep => 'Задржи';

  @override
  String get themePreviewRevert => 'Вратете';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName има свој распоред';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Да се користи нејзиниот распоред и на овој уред? Ги менува: $settings.';
  }

  @override
  String get themeLayoutUse => 'Користете го нејзиниот распоред';

  @override
  String get themeLayoutKeepMine => 'Задржете ги моите';

  @override
  String get themeLayoutRestore => 'Вратете го претходниот распоред';

  @override
  String get themeLayoutScreens => 'Распоред на страницата со детали';

  @override
  String get themeLayoutMediaBar => 'Распоред на медиумската лента';

  @override
  String get themeScreenLayouts => 'Користете го распоредот на темата';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName го уредува распоредот на медиумската лента на свој начин, наместо режимот погоре';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName го уредува распоредот на оваа страница на свој начин, наместо стилот погоре';
  }

  @override
  String get themeEditor => 'Уредувач на теми';

  @override
  String get themeEditorSubtitle =>
      'Отворете го уредувачот на теми на Moonfin во вашиот прелистувач';

  @override
  String get homeScreen => 'Почетен екран';

  @override
  String get bottomBar => 'Долна лента';

  @override
  String get homeRowsStyleClassic => 'Класичен';

  @override
  String get homeRowsStyleModern => 'Модерен';

  @override
  String get homeRowsStyleCarousel => 'Карусел';

  @override
  String get homeRowsSection => 'Почетни редови';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Класичниот задржува тип на слика по ред и информативен слој. Модерниот користи редови од портрет до позадина.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Модерни картички во редот „Мои медиуми“';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Прикажувајте приспособливи постери што се прошируваат при фокусирање. Исклучете за секогаш да се прикажува хоризонтална сликичка.';

  @override
  String get homeRowsAllRows => 'Сите редови';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Го користат редовите поставени на „Според сите редови“';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Слика на картичката за редови поставени на „Според сите редови“';

  @override
  String get homeRowTypeCarouselDescription => 'Панел со детали под редот';

  @override
  String get homeRowTypeModernDescription =>
      'Краток ред со информации под картичката';

  @override
  String get homeRowTypeClassicDescription =>
      'Изберете тип на слика, деталите се на врвот на Почетна';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Картичките ја задржуваат формата, без детали';

  @override
  String get homeRowFollowAllRows => 'Според сите редови';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Моментално: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Според сите редови ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Детали: вклучени';

  @override
  String get homeRowDetailsOff => 'Детали: исклучени';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Прикажете ги деталите за означената ставка во панелот под редот';

  @override
  String get homeRowDetailsModernDescription =>
      'Прикажете ги оценките и описот на означената ставка под нејзината картичка';

  @override
  String get homeRowDetailsClassicDescription =>
      'Прикажете ги деталите за означената ставка на врвот на Почетна';

  @override
  String get homeRowImageTypeDescription => 'Слика на картичката за овој ред';

  @override
  String get homeRowOptions => 'Опции';

  @override
  String get homeRowShowOnHome => 'Прикажете на Почетна';

  @override
  String get homeRowMusicNote =>
      'Музичките редови задржуваат квадратни омоти и никогаш не прикажуваат детали, па „Карусел“, „Тип на слика“ и „Детали“ не се достапни овде.';

  @override
  String get homeRowMyMediaNote =>
      'Редот „Мои медиуми“ ги задржува плочките на библиотеките и никогаш не прикажува детали, па „Карусел“, „Тип на слика“ и „Детали“ не се достапни овде.';

  @override
  String get homeRowMergedNextUpNote =>
      'Споено со редот „Продолжете со гледање“, кој го одредува изгледот на овој ред.';

  @override
  String get sortOrder => 'Редослед на подредување';

  @override
  String get ascending => 'Растечки';

  @override
  String get descending => 'Опаѓачки';

  @override
  String get displayFavoritesRows => 'Прикажи редови со омилени';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Прикажувај редови со омилени филмови, серии и други омилени во почетните секции.';

  @override
  String get favoritesRowSorting => 'Подредување на редовите со омилени';

  @override
  String get favoritesRowSortingDescription =>
      'Подредувајте ги редовите со омилени по датум на додавање, датум на издавање, азбучно и повеќе.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Подредете ги редовите за омилени по растечки или опаѓачки редослед.';

  @override
  String get displayCollectionsRows => 'Прикажи редови со колекции';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Прикажувај редови со колекции во почетните секции.';

  @override
  String get collectionsRowSorting => 'Подредување на редовите со колекции';

  @override
  String get collectionsRowSortingDescription =>
      'Подредувајте ги редовите со колекции по датум на додавање, датум на издавање, азбучно и повеќе.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Подредете ги редовите за колекции по растечки или опаѓачки редослед.';

  @override
  String get collectionsRowShowEpisodes => 'Прикажете поединечни епизоди';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Проширете ги ТВ-сериите за да се прикаже секоја епизода посебно.';

  @override
  String get displayGenresRows => 'Прикажи редови со жанрови';

  @override
  String get displayGenresRowsSubtitle =>
      'Прикажувај редови со жанрови во почетните секции.';

  @override
  String get genresRowSorting => 'Подредување на редовите со жанрови';

  @override
  String get genresRowSortingDescription =>
      'Подредувајте ги редовите со жанрови по датум на додавање, датум на издавање, азбучно и повеќе.';

  @override
  String get genresRowSortOrderDescription =>
      'Подредете ги редовите за жанрови по растечки или опаѓачки редослед.';

  @override
  String get genresRowItems => 'Ставки во редовите со жанрови';

  @override
  String get genresRowItemsDescription =>
      'Прикажувај филмови, серии или и двете во редовите со жанрови.';

  @override
  String get displayStudiosRows => 'Прикажете ред со студија';

  @override
  String get displayStudiosRowsSubtitle =>
      'Прикажете ред за студија во секциите на Почетна.';

  @override
  String get sinceYouWatched => 'Бидејќи гледавте';

  @override
  String get sinceYouWatchedRowTitle => 'Бидејќи гледавте';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Бидејќи гледавте „$title“';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Ред „Бидејќи гледавте“ $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Приказ на редови „Бидејќи гледавте“';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Прикажете и приспособете ги редовите „Бидејќи гледавте“ во деловите на Почетна.';

  @override
  String get sinceYouWatchedSource => 'Извор на препораки';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Изберете извор на препораки (приспособениот локален алгоритам „Moonfin препорачува“, „Серверот препорачува“ од вашиот медиумски сервер или метриките за сличност на TMDb. Напомена: онлајн-препораките бараат интеграција со Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Серверот препорачува';

  @override
  String get sinceYouWatchedSourceOnline => 'Сличност според TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Тип на извор';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Изберете вид на содржини за препорака';

  @override
  String get sinceYouWatchedSourceItem => 'Изворна ставка';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Изберете на која изворна содржина да се засноваат препораките';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Неодамна изгледано';

  @override
  String get sinceYouWatchedNumRows => 'Број на редови за додавање';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Изберете колку редови „Бидејќи гледавте“ да се прикажуваат (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Вклучете претходно изгледани';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Вклучете ги изгледаните ставки во препораките';

  @override
  String get studiosRowSorting => 'Подредување на редовите со студија';

  @override
  String get studiosRowSortingDescription =>
      'Ред со студија по име, неодамна додадени и друго.';

  @override
  String get studiosRowSortOrderDescription =>
      'Изберете растечки или опаѓачки редослед на подредување.';

  @override
  String get selectStudiosToInclude => 'Изберете студија за вклучување';

  @override
  String get selectStudiosToIncludeDescription =>
      'Изберете кои студија да бидат вклучени во редот на Почетна.';

  @override
  String get selectAllStudios => 'Изберете Сите';

  @override
  String get deselectAllStudios => 'Поништете го изборот';

  @override
  String get tvStudiosFilter => 'ТВ-студија';

  @override
  String get movieStudiosFilter => 'Филмски студија';

  @override
  String get selectedStudiosFilter => 'Избрани студија';

  @override
  String get unselectedStudiosFilter => 'Неизбрани студија';

  @override
  String get filtersHeader => 'Филтри';

  @override
  String get showHeader => 'Приказ';

  @override
  String get displayPlaylistsRows => 'Прикажи редови со плејлисти';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Прикажувај редови со плејлисти во почетните секции.';

  @override
  String get playlistsRowSorting => 'Подредување на редовите со плејлисти';

  @override
  String get playlistsRowSortingDescription =>
      'Подредувајте ги редовите со плејлисти по датум на додавање, датум на издавање, азбучно и повеќе.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Подредете ги редовите за плејлисти по растечки или опаѓачки редослед.';

  @override
  String get playlistsRowShowEpisodes => 'Прикажете поединечни епизоди';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Проширете ги ТВ-сериите за да се прикаже секоја епизода посебно.';

  @override
  String get displayAudioRows => 'Прикажи аудио редови';

  @override
  String get displayAudioRowsSubtitle =>
      'Прикажувај аудио редови во почетните секции.';

  @override
  String get audioRowsSorting => 'Подредување на аудио редовите';

  @override
  String get audioRowsSortingDescription =>
      'Подредувајте ги аудио редовите по датум на додавање, датум на издавање, азбучно и повеќе.';

  @override
  String get audioRowsSortOrderDescription =>
      'Подредете ги редовите за аудио по растечки или опаѓачки редослед.';

  @override
  String get sorting => 'Подредување';

  @override
  String get imdbRowsSorting => 'Подредување на редовите од IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Подредете ги редовите од IMDb по име, датум на издавање, оценка и друго.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Подредете ги редовите од IMDb по растечки или опаѓачки редослед.';

  @override
  String get tmdbRowsSorting => 'Подредување на редовите на TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Подредете ги редовите на TMDB по име, датум на излегување, оценка и друго.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Подредете ги редовите на TMDB во растечки или опаѓачки редослед.';

  @override
  String get seerrRowsSorting => 'Подредување на редовите од Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Подредете ги редовите од Seerr по име, датум на издавање, оценка и друго.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Подредете ги редовите на Seerr во растечки или опаѓачки редослед.';

  @override
  String get externalRowSortDefault => 'Стандардно (редослед на листата)';

  @override
  String get externalRowSortName => 'Име';

  @override
  String get externalRowSortReleaseDate => 'Датум на издавање';

  @override
  String get externalRowSortRating => 'Оценка';

  @override
  String get externalRowSortPopularity => 'Популарност';

  @override
  String get externalRowSortShuffle => 'Измешај';

  @override
  String get audioPlaylists => 'Аудио плејлисти';

  @override
  String get appearance => 'Изглед';

  @override
  String get layout => 'Распоред';

  @override
  String get theme => 'Тема';

  @override
  String get keyboard => 'Тастатура';

  @override
  String get navButtons => 'Копчиња';

  @override
  String get rendering => 'Рендерирање';

  @override
  String get mpvConfiguration => 'MPV конфигурација';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Надворешна апликација за пуштање';

  @override
  String get externalPlayerAppDescription =>
      'Поставете надворешен плеер за да ја овозможите опцијата за пуштање со долг притисок';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Прикажи избирач на апликации кога започнува репродукцијата.';

  @override
  String get loadingInstalledPlayers => 'Се вчитуваат инсталираните плеери...';

  @override
  String get connection => 'Врска';

  @override
  String get locallyDecodedCodecs => 'Локално декодирани кодеци';

  @override
  String get transcodeTargetCodecs => 'Целни кодеци за транскодирање';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Поддржано на овој уред';

  @override
  String get notSupportedOnThisDevice => 'Не е поддржано на овој уред';

  @override
  String get mediaPlayerBehavior => 'Однесување на медиумскиот плеер';

  @override
  String get playbackEnhancements => 'Подобрувања на репродукцијата';

  @override
  String get alwaysOn => 'Секогаш вклучено.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Замени го „Прескокни ја шпицата“ со приказот „Следно“';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Прикажи го слојот „Следно“ наместо копчето „Прескокни ја шпицата“.';

  @override
  String get playerRouting => 'Насочување на плеерот';

  @override
  String get preferSoftwareDecoders => 'Претпочитај софтверски декодери';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Користи FFmpeg (аудио) и libgav1 (AV1) пред хардверските декодери. Оневозможете ако HDMI аудио passthrough не работи.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Директна репродукција на HEVC (софтверско декодирање)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Пуштајте HEVC до 1080p од оригиналната датотека наместо серверот да го транскодира. Овој Apple TV го декодира софтверски, па потешките 10-битни датотеки или оние со висок битрејт може да засецкуваат.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Директна репродукција на 4K AV1 (софтверско декодирање)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Пуштајте AV1 над 1080p, вклучително и HDR10, од оригиналната датотека наместо серверот да го транскодира. Овој уред го декодира AV1 софтверски, па потешките 4K датотеки или оние со висок битрејт може да засецкуваат.';

  @override
  String get cadenceSlowdown => 'Рамномерни 24 fps на ТВ од 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'Кога усогласувањето на стапката на слики е исклучено, видеото со 24 fps се пушта за 0,1% побавно за да одговара на телевизорот без испуштени слики. Не се користи кога звукот се проследува директно до ресивер.';

  @override
  String get upscaleLowResolutionVideo =>
      'Зголемување на резолуцијата на видео под 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Го изострува SD и 720p видеото за да одговара на вашиот екран. Бара iOS, tvOS или macOS 26 и троши повеќе енергија. HDR и Dolby Vision се репродуцираат вообичаено.';

  @override
  String get upscaleFullHdVideo => 'Зголемување на резолуцијата на 1080p видео';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Го изострува 1080p видеото на екрани над 1080p, како на пример 4K ТВ. Бара iOS, tvOS или macOS 26 и троши повеќе енергија. На Apple TV, Dolby Atmos во Dolby Digital Plus се репродуцира како обичен сараунд-звук.';

  @override
  String get upscaleAnimationLineArt =>
      'Зголемување на резолуцијата на аниме со линиски цртеж';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Користи алгоритам за скалирање наменет за цртана анимација кај анимирани серии и содржини од жанрот Аниме, до 1080p. Бара iOS, tvOS или macOS 26 и троши повеќе енергија.';

  @override
  String get hdrToneMapping => 'Тонско мапирање на HDR';

  @override
  String get hdrToneMappingDescription =>
      'Поставете ја максималната осветленост на вашиот екран и насловите во HDR10 што се мастерирани со поголема светлина ќе бидат тонски мапирани според неа во Moonfin наместо од екранот. Бара tvOS или macOS 26. Dolby Vision и HDR10+ се репродуцираат вообичаено. На Apple TV, Dolby Atmos во Dolby Digital Plus се репродуцира како обичен сараунд-звук.';

  @override
  String get binauralHeadphones => 'Бинаурален звук за слушалки';

  @override
  String get binauralHeadphonesSubtitle =>
      'Го репродуцира звукот 5.1 и 7.1 како 3D стерео, така што сараунд-звукот доаѓа од сите страни околу вас. Се користи само додека се поврзани слушалки.';

  @override
  String get atmosSpeakerLayout => 'Распоред на звучници за Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Го задржува Dolby Atmos кај видеата што самиот Apple TV ги декодира, како на пример AV1. Изберете го распоредот на звучници на вашиот ресивер или саундбар, или оставете ја опцијата исклучена ако нема Atmos.';

  @override
  String get loudnessTarget => 'Целна гласност';

  @override
  String get loudnessTargetDescription =>
      'Ја зголемува гласноста на тивко миксаните филмови и серии на рамномерно ниво. Никогаш не намалува ништо. Додека е вклучена, Atmos се репродуцира како обичен сараунд-звук и директното проследување е исклучено.';

  @override
  String get loudnessTargetStandard => 'Стандардна (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Гласна (-16 LUFS)';

  @override
  String get bufferAhead => 'Баферирање однапред';

  @override
  String get bufferAheadDescription =>
      'Колку однапред се вчитува видеото додека се репродуцира. Повеќе помага при слаба врска, но зафаќа повеќе простор за складирање. Не влијае на ТВ во живо и транскодираните видеа.';

  @override
  String get bufferAheadWholeVideo => 'Цело видео';

  @override
  String get cadenceTipTitle => 'Вклучете усогласување на стапка на слики';

  @override
  String get cadenceTipMessage =>
      'Ова видео не може да се репродуцира рамномерно на тековната стапка на освежување на вашиот телевизор. На вашиот Apple TV, отворете Поставки > Видео и аудио > Усогласување на содржината и вклучете „Усогласување на стапка на слики“.';

  @override
  String get cadenceTipSlowdownHint =>
      'Или вклучете „Рамномерни 24 fps на ТВ од 60 Hz“ во Moonfin под Репродукција > Квалитет и декодирање.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Отворај ја видео репродукцијата во избраната надворешна апликација на Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Само ТВ во живо';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Користете го надворешниот плеер за ТВ во живо, а сè друго нека остане во вградениот плеер.';

  @override
  String get automaticQueuing => 'Автоматско редење';

  @override
  String get preferSdhSubtitles => 'Претпочитај SDH преводи';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Дај приоритет на SDH/CC преводите при автоматски избор.';

  @override
  String get preferTextSubtitles => 'Предност за текстуални титлови';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Им дава предност на текстуалните титлови (SRT, VTT) пред форматите базирани на слики (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Предност за надворешни титлови';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Им дава предност на надворешните датотеки со титлови пред вградените титлови.';

  @override
  String get rewindSubtitles => 'Титлови при кратко враќање';

  @override
  String get rewindSubtitlesDescription =>
      'Кога титловите се исклучени, при враќање до 30 секунди тие се прикажуваат сѐ додека репродукцијата не ја достигне претходната точка.';

  @override
  String get quickSubtitleToggle => 'Брз прекинувач за титлови';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Притиснете нагоре додека контролите се скриени или кратко притиснете го копчето CC на далечинскиот управувач за да ги вклучите или исклучите титловите. Задржете го CC за да изберете титл.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Допрете го копчето за титлови за да ги вклучите или исклучите. Задржете го за да изберете титл.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Притиснете C или кликнете на копчето за титлови за да ги вклучите или исклучите. Задржете го копчето за да изберете титл.';

  @override
  String get quickSubtitleToggleToast =>
      'Известување за прекинувачот за титлови';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Прикажете кратко известување при брзо вклучување или исклучување на титловите.';

  @override
  String get playerSubtitlesOff => 'Титлови: Исклучени';

  @override
  String playerSubtitlesOn(String track) {
    return 'Титлови: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Нема достапни титлови';

  @override
  String get webDiagnostics => 'Веб дијагностика';

  @override
  String get webDiagnosticsTitle => 'Moonfin веб дијагностика';

  @override
  String get webDiagnosticsIntro =>
      'Користете ја оваа страница за да дијагностицирате проблеми со поврзувањето во прелистувачот (CORS, мешана содржина и поставки за откривање).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Откриен е неуспех поради мешана содржина';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Откриен е неуспех на CORS/Preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin откри HTTPS страница што се обидува да повика HTTP URL на серверот. Прелистувачите го блокираат ова барање пред да стигне до вашиот сервер.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin откри неуспех на барање на ниво на прелистувач, што обично е предизвикано од недостасувачки CORS или preflight заглавја на медиумскиот сервер.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Целен URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Детал: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Тековен контекст на извршување';

  @override
  String get webDiagnosticsOrigin => 'Потекло';

  @override
  String get webDiagnosticsScheme => 'Шема';

  @override
  String get webDiagnosticsPluginMode => 'Режим на приклучок';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC скенирање';

  @override
  String get webDiagnosticsForcedServerUrl => 'Наметнат URL на серверот';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Стандарден URL на серверот';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL на прокси за откривање';

  @override
  String get notConfigured => 'не е конфигурирано';

  @override
  String get webDiagnosticsMixedContent => 'Мешана содржина';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Оваа страница е вчитана преку HTTPS, но една или повеќе конфигурирани URL-адреси се HTTP. Прелистувачите блокираат HTTPS страници да повикуваат HTTP API-ја.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Решение: сервирајте го вашиот медиумски сервер или прокси крајна точка преку HTTPS, или вчитувајте го Moonfin преку HTTP само на доверливи локални мрежи.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Не е откриена очигледна конфигурација со мешана содржина од тековните поставки за извршување.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS список за проверка';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Дозволете го потеклото на прелистувачот во Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Вклучете Authorization, X-Emby-Authorization и X-Emby-Token во Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Изложете Content-Range и Accept-Ranges за стриминг и премотување.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Враќајте 204 на OPTIONS preflight барањата.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Пример за заглавје (nginx-стил)';

  @override
  String get note => 'Забелешка';

  @override
  String get webDiagnosticsNonWebNote =>
      'Оваа рута за дијагностика е наменета за веб верзии. Ако го гледате ова на друга платформа, овие проверки може да не важат.';

  @override
  String get backToServerSelect => 'Назад кон изборот на сервер';

  @override
  String get signOutAllUsers => 'Одјави ги сите корисници';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Дозволата за микрофон е трајно одбиена. Овозможете ја во системските поставки.';

  @override
  String get voiceSearchPermissionRequired =>
      'Потребна е дозвола за микрофон за гласовно пребарување.';

  @override
  String get voiceSearchNoMatch => 'Не разбрав. Обидете се повторно.';

  @override
  String get voiceSearchNoSpeechDetected => 'Не е откриен говор.';

  @override
  String get voiceSearchMicrophoneError => 'Грешка со микрофонот.';

  @override
  String get voiceSearchNeedsInternet =>
      'Гласовното пребарување бара интернет.';

  @override
  String get voiceSearchServiceBusy =>
      'Гласовната услуга е зафатена. Обидете се повторно.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Дозволата за микрофон е трајно одбиена.';

  @override
  String get microphonePermissionDenied => 'Дозволата за микрофон е одбиена.';

  @override
  String get speechRecognitionUnavailable =>
      'Препознавањето на говор не е достапно на овој уред.';

  @override
  String get openIosRoutePicker => 'Отвори го iOS избирачот на рути';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay избирачот на рути не е достапен на овој уред.';

  @override
  String get videos => 'Видеа';

  @override
  String get programs => 'Програми';

  @override
  String get songs => 'Песни';

  @override
  String get photoAlbums => 'Фото албуми';

  @override
  String get photos => 'Фотографии';

  @override
  String get people => 'Луѓе';

  @override
  String get recentlyReleasedEpisodes => 'Неодамна издадени епизоди';

  @override
  String get watchAgain => 'Гледај повторно';

  @override
  String get guestAppearances => 'Гостински појавувања';

  @override
  String get appearancesSeerr => 'Појавувања (Seerr)';

  @override
  String get crewContributionsSeerr => 'Придонеси на екипата (Seerr)';

  @override
  String get personWebsite => 'Официјална веб-страница';

  @override
  String get watchWithGroup => 'Гледај со група';

  @override
  String get watchPartyGroupSubtitles => 'Титлови за сите';

  @override
  String get watchPartyOwnSubtitles => 'По избор на секого';

  @override
  String get watchPartyLobby => 'Во лобито';

  @override
  String get watchPartyUpNextLabel => 'Следно на ред';

  @override
  String get watchPartyRoomSettings => 'Поставки на собата';

  @override
  String get watchPartyCodeOrLink => 'Код на соба или линк за покана';

  @override
  String get watchPartyCopyInvite => 'Копирајте линк за покана';

  @override
  String get watchPartyInviteCopied => 'Линкот за покана е копиран';

  @override
  String get watchPartyLetEveryoneVote =>
      'Дозволете сите да гласаат за филмови';

  @override
  String get watchPartyVoteHelp =>
      'Додадете филмови за сите да гласаат, па пуштете го оној што го сакате. ТВ-епизодите и понатаму ги избирате вие.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Гласајте за тоа што сакате да го гледате. Домаќинот ќе пушти еден.';

  @override
  String get watchPartySearchMovies => 'Пребарајте филмови';

  @override
  String get watchPartyNoSuggestions => 'Засега нема филмови за гласање.';

  @override
  String get watchPartySuggested =>
      'Додадено во гласањето за заедничко гледање';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гласа',
      one: '$count глас',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Заедничко гледање';

  @override
  String get watchPartyUnavailable => 'Овој сервер не нуди заедничко гледање.';

  @override
  String get watchPartyRoomCode => 'Код на собата';

  @override
  String get watchPartyStart => 'Започнете забава за гледање';

  @override
  String get watchPartyPickTitle =>
      'Отворете наслов и изберете „Гледајте со групата“ за да одберете што ќе гледаат сите.';

  @override
  String get watchPartyWaitingForHost => 'Се чека домаќинот да избере нешто.';

  @override
  String get watchPartyShareCode =>
      'Другите се приклучуваат со овој код од нивниот екран за заедничко гледање.';

  @override
  String get watchPartyReconnecting => 'Повторно поврзување...';

  @override
  String get watchPartyOffline => 'офлајн';

  @override
  String get watchPartyStartForEveryone => 'Пуштете за сите';

  @override
  String watchPartyResumeAt(String time) {
    return 'Продолжете од $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Започнете од почеток';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Каде што застана $name — најраниот момент до кој стигна некој овде.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Најраната точка до која стигнал некој од присутните.';

  @override
  String get watchPartyResumeYours =>
      'Каде што застанавте. Сите почнуваат оттаму.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count луѓе сѐ уште не почнале со гледање.',
      one: '$count човек сѐ уште не почнал со гледање.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Назад во лобито';

  @override
  String get watchPartyGuestsCanPause =>
      'Гостите можат да пуштаат и да паузираат';

  @override
  String get watchPartyEnd => 'Завршете за сите';

  @override
  String get watchPartyEnded => 'Заедничкото гледање заврши.';

  @override
  String get watchPartyStaged => 'Избрано за заедничко гледање';

  @override
  String watchPartyUpNext(String title) {
    return 'Следно на ред: $title';
  }

  @override
  String get watchParties => 'SyncPlay е овозможено';

  @override
  String get watchPartyStartWith => 'Започнувајте забави со';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Разговор, реакции и гласање. Работи преку Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Вградената опција на Jellyfin. Може да се приклучат и пријатели од други апликации за Jellyfin.';

  @override
  String get watchPartyServiceNote =>
      'Можете да се приклучите во соби од двата вида. Ова само одредува што започнувате вие.';

  @override
  String get watchPartyDuringParty => 'За време на заедничко гледање';

  @override
  String get watchPartyChatOverlay => 'Прикажете го разговорот над видеото';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Новите пораки се прикажуваат неколку секунди';

  @override
  String get watchPartyAlerts => 'Известувања за заеднички гледања';

  @override
  String get watchPartyAlertsSubtitle =>
      'Известете ме кога некој на овој сервер ќе започне гледање';

  @override
  String get watchPartyJoinWithCode => 'Приклучете се со код';

  @override
  String get watchPartyOnThisServer => 'На овој сервер';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count на овој сервер';
  }

  @override
  String get watchPartyRoomsHint =>
      'Потребен ви е пристап до содржината за да се приклучите. Собата се затвора кога ќе излезе последниот учесник.';

  @override
  String get watchPartyRoomsEmpty =>
      'Тука се прикажуваат заедничките гледања што можете да ги следите. Имате код од некого? Изберете „Приклучете се со код“.';

  @override
  String get watchPartyPasteHint =>
      'Тука можете да залепите и линк за покана. На телефон, линкот го отвора Moonfin директно во заедничкото гледање.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гледаат',
      one: '$count гледа',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Заедничко гледање на $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Контрола за сите';

  @override
  String get watchPartyVotingNow => 'Се гласа што да се гледа';

  @override
  String get watchPartyNeedsMoonbase =>
      'Заедничкото гледање бара Moonbase на овој сервер';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Побарајте од оној што го одржува серверот да го инсталира додатокот Moonbase. На Jellyfin, SyncPlay работи и без него.';

  @override
  String get watchPartyWrongPin => 'Тој PIN не е точен. Обидете се повторно.';

  @override
  String get watchPartyTooManyTries => 'Премногу обиди. Почекајте една минута.';

  @override
  String get watchPartyFull => 'Оваа забава е полна.';

  @override
  String get watchPartyNoSuchCode => 'Нема соба со тој код.';

  @override
  String get watchPartyNoAccess => 'Немате пристап до тоа што го гледаат.';

  @override
  String get watchPartyRemoved => 'Домаќинот ве отстрани од забавата.';

  @override
  String get watchPartyYours => 'Вашето заедничко гледање';

  @override
  String get watchPartyInviteHint =>
      'Залепете го во кој било разговор. Отвора страница на овој сервер со копче „Отворете во Moonfin“.';

  @override
  String get watchPartySendInvite => 'Испратете ја поканата';

  @override
  String get watchPartyScanInvite =>
      'Скенирајте со телефонот за да го добиете линкот за покана, па испратете го оттаму. Или само споделете го кодот.';

  @override
  String get watchPartyStartsTogether =>
      '„Пуштете“ го чека плеерот на сите, најмногу 10 секунди, а потоа одбројува 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Синхронизирано';

  @override
  String get watchPartyStatusCatchingUp => 'Се усогласува';

  @override
  String get watchPartyStatusBuffering => 'Баферирање';

  @override
  String get watchPartyStatusNotWatching => 'Не гледа';

  @override
  String get watchPartyStatusReady => 'Подготвен';

  @override
  String get watchPartyStatusJoining => 'Се приклучува';

  @override
  String get watchPartyHost => 'Домаќин';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Се чека плеерот на $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Се чека на $count плеери',
      one: 'Се чека на $count плеер',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Сепак започнува за $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Започнуваме заедно';

  @override
  String watchPartyToastPaused(String name) {
    return '$name паузираше';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name продолжи';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name прескокна на $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name се приклучи';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name излезе';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name префрли на $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Сега вие сте домаќин';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name сега е домаќин';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Сега сите можат да ја контролираат репродукцијата';

  @override
  String get watchPartyToastHostControls =>
      'Сега само домаќинот управува со репродукцијата';

  @override
  String get watchPartyOnlyHostControls =>
      'Само домаќинот може да управува со репродукцијата.';

  @override
  String get watchPartyToastReconnecting => 'Повторно поврзување со групата...';

  @override
  String get watchPartyToastReconnected => 'Повторно сте во собата';

  @override
  String watchPartyToastEnded(String name) {
    return '$name го заврши заедничкото гледање';
  }

  @override
  String get watchPartyChat => 'Разговор';

  @override
  String get watchPartySendToParty => 'Испратете до групата';

  @override
  String get watchPartyBackToClose => 'Назад за затворање';

  @override
  String get watchPartyType => 'Тип';

  @override
  String get watchPartyReplyHaha => 'Хаха';

  @override
  String get watchPartyReplyNoWay => 'Нема шанси';

  @override
  String get watchPartyReplyPausePlease => 'Пауза, ве молам';

  @override
  String get watchPartyReplyBrb => 'Веднаш се враќам';

  @override
  String get watchPartyReplyAgain => 'Уште еднаш!';

  @override
  String get watchPartyReactionLove => 'Љубов';

  @override
  String get watchPartyReactionHaha => 'Хаха';

  @override
  String get watchPartyReactionWow => 'Леле';

  @override
  String get watchPartyReactionSad => 'Тажно';

  @override
  String get watchPartyReactionFire => 'Оган';

  @override
  String get watchPartyReactionPopcorn => 'Пуканки';

  @override
  String get watchPartyMakeHost => 'Назначете за домаќин';

  @override
  String get watchPartyEveryoneControls =>
      'Сите можат да ја контролираат репродукцијата';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Секој може да пушта, паузира и прескокнува';

  @override
  String get watchPartyRoomPin => 'PIN на собата';

  @override
  String get watchPartyRoomPinHint => 'Се бара PIN пред некој да се приклучи';

  @override
  String get watchPartyPinDigits => '4 до 8 цифри';

  @override
  String get watchPartyLeave => 'Напуштете';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Напуштете · $name е домаќин';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name започна заедничко гледање';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count во лобито',
      one: '$title · $count во лобито',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'На прво место е во „Заедничко гледање“ на Почетна';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Оваа покана е за сервер што сè уште го немате додадено: $address. Додадете го и пријавете се за да се приклучите.';
  }

  @override
  String get disk => 'Диск';

  @override
  String get openInBrowser => 'Отвори во прелистувач';

  @override
  String get achievementBadges => 'Значки за достигнувања';

  @override
  String get achievementBadgesSubtitle =>
      'Значки, рангови и мисии освоени од она што го гледате';

  @override
  String get achievementsBadges => 'Значки';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked од $total значки';
  }

  @override
  String get achievementsUnlockToasts => 'Известувања за отклучени значки';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Прикажувајте известување кога ќе отклучите значка';

  @override
  String get achievementsUnlockedNotification => 'Отклучено достигнување';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отклучени достигнувања',
      one: '$count отклучено достигнување',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count повеќе';
  }

  @override
  String get achievementsQuests => 'Мисии';

  @override
  String achievementsQuestCount(int count) {
    return '$count завршени';
  }

  @override
  String get achievementsLeaderboard => 'Табела со резултати';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Како се споредувате со другите корисници на овој сервер';

  @override
  String get achievementsRecap => 'Резиме';

  @override
  String get achievementsRecapSubtitle => 'Што гледавте неодамна';

  @override
  String get achievementsLibraryCompletion => 'Завршеност на библиотеката';

  @override
  String achievementsLibraryCount(int count) {
    return '$count библиотеки';
  }

  @override
  String achievementsScore(int score) {
    return '$score поени';
  }

  @override
  String get achievementsScoreLabel => 'Поени';

  @override
  String get achievementsTopRank => 'Достигнат е највисокиот ранг';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points поени до $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days-дневна низа';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Најдобра: $days дена';
  }

  @override
  String get achievementsShowcase => 'Витрина';

  @override
  String get achievementsUnlocked => 'Отклучени';

  @override
  String get achievementsLocked => 'Заклучени';

  @override
  String get achievementsNothingHere => 'Сѐ уште нема ништо тука.';

  @override
  String get achievementsHiddenBadge => 'Скриено достигнување';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Отклучена: $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points поени';
  }

  @override
  String get achievementsDailyQuests => 'Дневно';

  @override
  String get achievementsWeeklyQuests => 'Неделно';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Заменете ги дневните мисии';

  @override
  String get achievementsRerollWeekly => 'Заменете ги неделните мисии';

  @override
  String get achievementsRerollOffer => 'Заменете го овој комплет со друг';

  @override
  String get achievementsRerollSpentDaily =>
      'Искористено денес, повторно достапно на полноќ (UTC)';

  @override
  String get achievementsRerollSpentWeekly =>
      'Искористено неделава, повторно достапно в понеделник (UTC)';

  @override
  String get achievementsRerollConfirm => 'Да се заменат овие мисии?';

  @override
  String get achievementsRerollConfirmBody =>
      'Добивате по една дневна и една неделна замена, а со ова ја искористувате.';

  @override
  String get achievementsRerollFailed => 'Не можеа да се заменат тие мисии.';

  @override
  String get achievementsSuggested => 'Предлози за гледање';

  @override
  String get achievementsNoSuggestions => 'Нема предлози за оваа значка.';

  @override
  String get achievementsProgressLabel => 'Напредок';

  @override
  String get achievementsLoadout => 'Опрема';

  @override
  String get achievementsLoadoutSubtitle =>
      'Поени за трошење и засилувањата што ги имате';

  @override
  String get achievementsAppearance => 'Изглед';

  @override
  String get achievementsAppearanceSubtitle =>
      'Аватарот и титулата на вашиот профил';

  @override
  String get achievementsAvatars => 'Аватари';

  @override
  String get achievementsTitles => 'Наслови';

  @override
  String get achievementsEquipped => 'Опремено';

  @override
  String get achievementsOwned => 'Во посед';

  @override
  String achievementsEarnedAt(int score) {
    return 'Се стекнува со $score вкупни поени';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Овој сервер нема достапни аватари или титули.';

  @override
  String get achievementsAppearanceFailed =>
      'Не можеше да се промени изгледот на профилот.';

  @override
  String get achievementsPowerUps => 'Засилувања';

  @override
  String get achievementsStats => 'Статистика';

  @override
  String get achievementsStatsSubtitle =>
      'Вашите рекорди и состојбата на серверот';

  @override
  String get achievementsStatsWatched => 'Гледано';

  @override
  String get achievementsStatsBests => 'Рекорди';

  @override
  String get achievementsStatsHabits => 'Навики';

  @override
  String get achievementsStatsVariety => 'Разновидност';

  @override
  String get achievementsStatsServer => 'Овој сервер';

  @override
  String get achievementsStatsClock => 'Кога гледате';

  @override
  String get achievementsStatItems => 'Изгледани ставки';

  @override
  String get achievementsStatMovies => 'Изгледани филмови';

  @override
  String get achievementsStatSeries => 'Завршени серии';

  @override
  String get achievementsStatHours => 'Часови гледање';

  @override
  String get achievementsStatDays => 'Денови со гледање';

  @override
  String get achievementsStatRewatches => 'Повторни гледања';

  @override
  String get achievementsStatBestWatchStreak => 'Најдобра низа на гледање';

  @override
  String get achievementsStatBestLoginStreak => 'Најдобра низа на најави';

  @override
  String get achievementsStatMostEpisodes => 'Најмногу епизоди во еден ден';

  @override
  String get achievementsStatMostMovies => 'Најмногу филмови во еден ден';

  @override
  String get achievementsStatLongestItem => 'Најдолга поединечна содржина';

  @override
  String get achievementsStatBestCombo => 'Најдобра комбинација';

  @override
  String get achievementsStatLateNight => 'Доцни ноќни сесии';

  @override
  String get achievementsStatEarlyMorning => 'Раноутрински сесии';

  @override
  String get achievementsStatWeekend => 'Викенд-сесии';

  @override
  String get achievementsStatDaysSignedIn => 'Денови со најава';

  @override
  String get achievementsStatLibraries => 'Посетени библиотеки';

  @override
  String get achievementsStatGenres => 'Гледани жанрови';

  @override
  String get achievementsStatDecades => 'Гледани децении';

  @override
  String get achievementsStatCountries => 'Гледани земји';

  @override
  String get achievementsStatLanguages => 'Гледани јазици';

  @override
  String get achievementsStatUsers => 'Корисници';

  @override
  String get achievementsStatBadgesUnlocked => 'Отклучени значки';

  @override
  String get achievementsStatScoreEarned => 'Освоени поени';

  @override
  String get achievementsStatCommonBadge => 'Најчеста значка';

  @override
  String get achievementsActivity => 'Активност';

  @override
  String get achievementsActivitySubtitle => 'Што отклучи серверот неодамна';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user отклучи $badge';
  }

  @override
  String get achievementsShop => 'Продавница';

  @override
  String get achievementsShopSubtitle => 'Потрошете поени за повеќе засилувања';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Моментално нема ништо на продажба.';

  @override
  String get achievementsBuyConfirm => 'Да го купите ова?';

  @override
  String get achievementsBuyConfirmBody =>
      'Се одзема директно од вашиот збир на поени.';

  @override
  String get achievementsBuyFailed => 'Купувањето не успеа.';

  @override
  String get achievementsScoreBank => 'Достапни поени';

  @override
  String get achievementsBoost => 'XP-засилување';

  @override
  String get achievementsBoostBody =>
      'Ги удвојува поените за еден час. Ако го искористите повторно, часот почнува одново.';

  @override
  String get achievementsDoubleCredit => 'Двојно вреднување';

  @override
  String get achievementsDoubleCreditBody =>
      'Следното нешто што ќе го завршите се брои двојно за значките.';

  @override
  String get achievementsStreakFreeze => 'Замрзнување низа';

  @override
  String get achievementsStreakFreezeBody =>
      'Покрива еден пропуштен ден. Можете да чувате само едно во резерва.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Имате $count',
      one: 'Имате $count',
      zero: 'Немате ниту едно',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Активно сега';

  @override
  String get achievementsUsePowerUp => 'Да го искористите ова засилување?';

  @override
  String get achievementsUsePowerUpBody => 'Се троши веднаш штом потврдите.';

  @override
  String get achievementsPowerUpFailed =>
      'Не можеше да се искористи тоа засилување.';

  @override
  String get achievementsHours => 'Часови';

  @override
  String get achievementsStreak => 'Низа';

  @override
  String get achievementsPeriodWeek => 'Недела';

  @override
  String get achievementsPeriodMonth => 'Месец';

  @override
  String get achievementsPeriodYear => 'Година';

  @override
  String achievementsDaysWatched(int count) {
    return '$count дена со гледање';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count освоени значки';
  }

  @override
  String get achievementsTopDirectors => 'Најгледани режисери';

  @override
  String get achievementsTopActors => 'Најгледани актери';

  @override
  String get achievementsLoadFailed =>
      'Не можеа да се вчитаат вашите достигнувања.';

  @override
  String get friends => 'Пријатели';

  @override
  String get friendsSubtitle =>
      'Видете кој е онлајн и разговарајте со луѓето на овој сервер';

  @override
  String get friendsShowButton => 'Прикажете копче за пријатели';

  @override
  String get friendsShowButtonSubtitle =>
      'Пријатели и разговор од додатокот Achievement Badges';

  @override
  String get friendsMessages => 'Пораки';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочитани пораки',
      one: '$count непрочитана порака',
      zero: 'Нема непрочитани пораки',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Барања за пријателство';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чекаат на вас',
      one: '$count чека на вас',
      zero: 'Нема ништо на чекање',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Додадете пријатели';

  @override
  String get friendsAddSubtitle => 'Пронајдете луѓе на овој сервер';

  @override
  String get friendsPrivacy => 'Приватност';

  @override
  String get friendsPrivacySubtitle => 'Што можат да видат вашите пријатели';

  @override
  String get friendsOnline => 'Онлајн';

  @override
  String get friendsOffline => 'Офлајн';

  @override
  String get friendsNone =>
      'Сѐ уште немате пријатели. Додадете луѓе од овој сервер за да ги гледате тука.';

  @override
  String friendsWatching(String title) {
    return 'Гледа $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Последно гледано: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Последен пат онлајн: $time';
  }

  @override
  String get friendsLoadFailed =>
      'Ова не можеше да се вчита. Проверете ја врската и обидете се повторно.';

  @override
  String get friendsActionFailed => 'Тоа не успеа. Обидете се повторно за миг.';

  @override
  String get friendsIncoming => 'Чекаат на вас';

  @override
  String get friendsOutgoing => 'Испратени од вас';

  @override
  String get friendsNoRequests => 'Нема барања за пријателство.';

  @override
  String get friendsAccept => 'Прифатете';

  @override
  String get friendsDecline => 'Одбивање';

  @override
  String get friendsCancelRequest => 'Откажете го барањето';

  @override
  String friendsRequestFrom(String name) {
    return '$name сака да бидете пријатели';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Дали сакате да го повлечете барањето испратено до $name?';
  }

  @override
  String get friendsSearchHint => 'Пребарајте луѓе';

  @override
  String get friendsNoMatches => 'Никој не се совпаѓа со тоа име.';

  @override
  String friendsRequestSent(String name) {
    return 'Барањето е испратено до $name';
  }

  @override
  String get friendsSendRequest => 'Додадете како пријател';

  @override
  String get friendsSendMessage => 'Испратете порака';

  @override
  String friendsOpenItem(String title) {
    return 'Отворете $title';
  }

  @override
  String get friendsRemove => 'Отстранете пријател';

  @override
  String friendsRemoveBody(String name) {
    return 'Да се отстрани $name од вашите пријатели? Подоцна можете повторно да го додадете.';
  }

  @override
  String get friendsBlock => 'Блокирајте';

  @override
  String get friendsUnblock => 'Одблокирајте';

  @override
  String friendsBlockBody(String name) {
    return 'Да се блокира $name? Никој од вас нема да може да испраќа директни пораки до другиот. Заедничките групни разговори остануваат отворени.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Да се одблокира $name?';
  }

  @override
  String get friendsBlocked => 'Блокирани корисници';

  @override
  String friendsProfileHidden(String name) {
    return 'Профилот на $name е приватен.';
  }

  @override
  String get friendsAppearOffline => 'Приказ како офлајн';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Пријателите секогаш ве гледаат како офлајн';

  @override
  String get friendsHideNowPlaying => 'Скривање на она што го гледам';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Пријателите и понатаму ве гледаат онлајн, но не и што се репродуцира';

  @override
  String get friendsHideLastWatched => 'Скривање на последно изгледаното';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Пријателите нема да видат што сте гледале последно додека сте офлајн';

  @override
  String get friendsMessageNotifications => 'Известувања за пораки';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Прикажувајте банер кога пријател ќе ви испрати порака';

  @override
  String get friendsMuteDuringPlayback => 'Без известувања при репродукција';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Без банери за пораки додека се пушта видео или игра';

  @override
  String get friendsSaveFailed => 'Не можеа да се зачуваат вашите поставки.';

  @override
  String get chatNew => 'Нова порака';

  @override
  String get chatNewSubtitle => 'Започнете разговор со пријател';

  @override
  String get chatNewGroup => 'Нова група';

  @override
  String get chatNewGroupSubtitle => 'Разговарајте со повеќе пријатели одеднаш';

  @override
  String get chatNone => 'Сѐ уште нема пораки.';

  @override
  String get chatYou => 'Вие';

  @override
  String chatYouSaid(String text) {
    return 'Вие: $text';
  }

  @override
  String get chatPhoto => 'Фотографија';

  @override
  String get chatEmoji => 'Емоџи';

  @override
  String get chatEmojiSearch => 'Пребарајте емоџи';

  @override
  String get chatNoRecentEmoji => 'Нема неодамнешни емоџи';

  @override
  String get chatViewPhoto => 'Погледнете ја фотографијата';

  @override
  String get chatHint => 'Напишете порака';

  @override
  String get chatAttach => 'Испратете фотографија';

  @override
  String get chatEdited => 'изменето';

  @override
  String get chatSeen => 'Видено';

  @override
  String get chatSent => 'Испратено';

  @override
  String get chatEditing => 'Уредување порака';

  @override
  String get chatMessageOptions => 'Опции за пораката';

  @override
  String get chatDeleteBody => 'Да се избрише оваа порака за сите?';

  @override
  String get chatClear => 'Исчистете го разговорот';

  @override
  String get chatClearBody =>
      'Да се избрише секоја порака во овој разговор за сите учесници?';

  @override
  String get chatGroupInfo => 'Информации за групата';

  @override
  String get chatGroupName => 'Име на групата';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count членови',
      one: '$count член',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Сопственик';

  @override
  String get chatAdmin => 'Админ';

  @override
  String get chatMakeAdmin => 'Назначете за администратор';

  @override
  String get chatRemoveAdmin => 'Отстранете администраторски права';

  @override
  String get chatRemoveMember => 'Отстранете од група';

  @override
  String get chatAddMember => 'Додадете луѓе';

  @override
  String get chatNobodyToAdd => 'Нема никој друг за додавање.';

  @override
  String get chatLeave => 'Напуштете ја групата';

  @override
  String get chatLeaveBody =>
      'Дали сакате да ја напуштите оваа група? Некој ќе мора повторно да ве додаде за да се вратите.';

  @override
  String get chatCreate => 'Креирај група';

  @override
  String get chatPickMembers => 'Изберете барем двајца пријатели';

  @override
  String chatNewMessageFrom(String name) {
    return 'Нова порака од $name';
  }

  @override
  String get chatImageTooLarge => 'Оваа слика е поголема од 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Може да се испраќаат само слики во формат PNG, JPEG, GIF и WebP.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Вградениот прелистувач не е достапен на оваа платформа.';

  @override
  String get adminRestartServerConfirmation =>
      'Дали сте сигурни дека сакате да го рестартирате серверот?';

  @override
  String get adminShutdownServerConfirmation =>
      'Дали сте сигурни дека сакате да го исклучите серверот? Ќе треба рачно да го рестартирате.';

  @override
  String get internal => 'Внатрешно';

  @override
  String get idle => 'Неактивно';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Не се пронајдени корисници';

  @override
  String get adminNoUsersMatchSearch =>
      'Ниту еден корисник не одговара на вашето пребарување';

  @override
  String get adminNoDevicesFound => 'Не се пронајдени уреди';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Ниту еден уред не одговара на тековните филтри';

  @override
  String get remoteAccess => 'Оддалечен пристап';

  @override
  String get localOnly => 'Само локално';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Неуспешно вчитување на аналитиката за медиуми';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Комбинирана аналитика низ сите медиумски библиотеки.';

  @override
  String get analyticsTopArtists => 'Топ изведувачи';

  @override
  String get analyticsTopAuthors => 'Топ автори';

  @override
  String get analyticsTopContributors => 'Топ придонесувачи';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Библиотеки',
      one: '$count Библиотека',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Сè уште нема достапни вкупни индексирани медиуми за овој избор.';

  @override
  String get analyticsLibraryDetails => 'Детали за библиотеката';

  @override
  String get analyticsLibraryBreakdown => 'Распределба по библиотеки';

  @override
  String get analyticsNoLibrariesAvailable => 'Нема достапни библиотеки.';

  @override
  String get analyticsLibraryShare => 'Удел на содржини по библиотека';

  @override
  String get analyticsTopRating => 'Најчеста оценка';

  @override
  String get analyticsTypicalRuntime => 'Вообичаено времетраење';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% од содржините';
  }

  @override
  String get adminServerAdministrationTitle => 'Администрација на серверот';

  @override
  String get adminServerPathData => 'Податоци';

  @override
  String get adminServerPathImageCache => 'Кеш за слики';

  @override
  String get adminServerPathCache => 'Кеш';

  @override
  String get adminServerPathLogs => 'Дневници';

  @override
  String get adminServerPathMetadata => 'Метаподатоци';

  @override
  String get adminServerPathTranscode => 'Транскодирање';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned => 'Овој сервер не врати патеки.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% искористено';
  }

  @override
  String get userActivity => 'Активност на корисниците';

  @override
  String get systemEvents => 'Системски настани';

  @override
  String get needsAttention => 'Бара внимание';

  @override
  String get homeVideos => 'Домашни видеа';

  @override
  String get mixedContent => 'Мешана содржина';

  @override
  String get homeVideosAndPhotos => 'Домашни видеа и фотографии';

  @override
  String get mixedMoviesAndShows => 'Мешани филмови и серии';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Не се пронајдени снимки';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Не се пронајдени страници со слики во .$extension архивата.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Вградениот рендерер не успеа ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB рендерерот не успеа ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Недостасува локална датотека за читачот: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status при отворање на податоците за книгата од $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Нема достапна крајна точка за читање на книгата';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Неподдржан формат на архива за стрип: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Приклучокот за извлекување CBR не е достапен на оваа платформа.';

  @override
  String get failedToExtractCbrArchive =>
      'Неуспешно извлекување на .cbr архивата.';

  @override
  String get cb7ExtractionUnavailable =>
      'Извлекувањето на CB7 не е достапно на оваа платформа.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Приклучокот за извлекување CB7 не е достапен на оваа платформа.';

  @override
  String get autoHdrSwitching => 'Автоматско префрлање на HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Автоматски овозможи HDR за репродукција на HDR видео и врати го режимот на приказ при излез.';

  @override
  String get whenFullscreen => 'Кога е на цел екран';

  @override
  String get changeArtwork => 'Промени ја сликата';

  @override
  String get missing => 'Недостасува';

  @override
  String get clearAllArtworkButton => 'Да се исчистат сите слики?';

  @override
  String get clearAllArtworkWarning =>
      'Дали сте сигурни дека сакате да ги исчистите сите преземени слики?';

  @override
  String get confirmClear => 'Потврди го чистењето';

  @override
  String confirmClearMessage(String itemType) {
    return 'Дали сте сигурни дека сакате да го исчистите следново: $itemType?';
  }

  @override
  String get uploadButton => 'Подигање?';

  @override
  String get resolutionLabel => 'Резолуција: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Прикажувај само слики на јазикот на интерфејсот';

  @override
  String get confirmClearAll => 'Потврди чистење на сè';

  @override
  String get imageUploadSuccess => 'Сликата е успешно подигната!';

  @override
  String imageUploadFailed(String error) {
    return 'Неуспешно подигање на сликата: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Неуспешно поставување на сликата: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Неуспешно бришење на сликата: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Неуспешно чистење на сите слики: $error';
  }

  @override
  String get yes => 'Да';

  @override
  String get posterCategory => 'Постер';

  @override
  String get backdropsCategory => 'Позадини';

  @override
  String get bannerCategory => 'Банер';

  @override
  String get logoCategory => 'Лого';

  @override
  String get thumbnailCategory => 'Минијатура';

  @override
  String get artCategory => 'Слика';

  @override
  String get discArtCategory => 'Слика на дискот';

  @override
  String get screenshotCategory => 'Слика од екранот';

  @override
  String get boxCoverCategory => 'Предна корица';

  @override
  String get boxRearCoverCategory => 'Задна корица';

  @override
  String get menuArtCategory => 'Слика на менито';

  @override
  String get confirmItemPoster => 'постер';

  @override
  String get confirmItemBackdrop => 'позадина';

  @override
  String get confirmItemBanner => 'банер';

  @override
  String get confirmItemLogo => 'лого';

  @override
  String get confirmItemThumbnail => 'минијатура';

  @override
  String get confirmItemArt => 'слика';

  @override
  String get confirmItemDiscArt => 'слика на дискот';

  @override
  String get confirmItemScreenshot => 'слика од екранот';

  @override
  String get confirmItemBoxCover => 'предна корица';

  @override
  String get confirmItemBoxRearCover => 'задна корица';

  @override
  String get confirmItemMenuArt => 'слика на менито';

  @override
  String get resolutionAll => 'Сите';

  @override
  String get resolutionHigh => 'Висока (1080p+)';

  @override
  String get resolutionMedium => 'Средна (720p)';

  @override
  String get resolutionLow => 'Ниска (<720p)';

  @override
  String get sources => 'Извори';

  @override
  String get audiobookChapters => 'Поглавја';

  @override
  String get audiobookBookmarks => 'Обележувачи';

  @override
  String get audiobookNotes => 'Белешки';

  @override
  String get audiobookQueue => 'Редица';

  @override
  String get audiobookTimeline => 'Временска линија';

  @override
  String get audiobookTimelineEmpty => 'Временската линија е празна';

  @override
  String get audiobookFocusedTimeline => 'Фокусирана временска линија';

  @override
  String get audiobookFullTimeline => 'Целосна временска линија';

  @override
  String get audiobookExportBookmarks => 'Извези ги обележувачите';

  @override
  String get audiobookExportNotes => 'Извези ги белешките';

  @override
  String get audiobookExportAll => 'Извези сè';

  @override
  String audiobookExportSuccess(String path) {
    return 'Извезено во $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Извозот не успеа: $error';
  }

  @override
  String get audiobookLyrics => 'Текст';

  @override
  String get audiobookAddBookmark => 'Додај обележувач';

  @override
  String get audiobookAddNote => 'Додај белешка';

  @override
  String get audiobookEditNote => 'Уреди ја белешката';

  @override
  String get audiobookNoteHint => 'Напишете белешка за овој момент';

  @override
  String get audiobookSleepTimer => 'Тајмер за спиење';

  @override
  String get audiobookSleepOff => 'Исклучено';

  @override
  String get audiobookSleepEndOfChapter => 'Крај на поглавјето';

  @override
  String get audiobookSleepCustom => 'Прилагоден';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'уште $remaining';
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
  String get audiobookPlaybackSpeed => 'Брзина на репродукција';

  @override
  String get audiobookRemainingTime => 'Преостанато';

  @override
  String get audiobookElapsedTime => 'Изминато';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Назад $secondsс';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Напред $secondsс';
  }

  @override
  String get audiobookPreviousChapter => 'Претходно поглавје';

  @override
  String get audiobookNextChapter => 'Следно поглавје';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Поглавје $current од $total';
  }

  @override
  String get audiobookNoChapters => 'Нема поглавја';

  @override
  String get audiobookNoBookmarks => 'Сè уште нема обележувачи';

  @override
  String get audiobookNoNotes => 'Сè уште нема белешки';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Додаден е обележувач на $position';
  }

  @override
  String get audiobookSpeedReset => 'Врати на 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Зачувај';

  @override
  String get audiobookCancel => 'Откажи';

  @override
  String get audiobookDelete => 'Избриши';

  @override
  String get subtitlePreferencesDescription =>
      'Променете ги режимите на преводите, стандардните јазици, изгледот и опциите за рендерирање.';

  @override
  String get subtitleRendering => 'Рендерирање на преводите';

  @override
  String get displayOptions => 'Опции за приказ';

  @override
  String get releaseDateAscending => 'Датум на издавање (растечки)';

  @override
  String get releaseDateDescending => 'Датум на издавање (опаѓачки)';

  @override
  String get groupContributions => 'Групирај ги придонесите';

  @override
  String get groupMultipleRoles => 'Групирај повеќе улоги';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Предупредување за пристап за запишување во библиотеката';

  @override
  String get libraryWriteAccessHowToFix => 'Како да го поправите ова:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Дајте дозволи за запишување на корисникот на услугата Jellyfin (на пр. jellyfin или Docker PUID/PGID) за папките на вашата медиумска библиотека на серверот.\n\n2. Или, одете во таблата на Jellyfin -> Библиотеки, уредете ја оваа библиотека и оневозможете „Зачувувај ги сликите во медиумските папки“ за сликите да се складираат во внатрешната база на податоци на Jellyfin.';

  @override
  String get dismiss => 'Отфрли';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Вашата библиотека „$libraryName“ е конфигурирана да ги зачувува сликите директно во медиумските папки (овозможено е „Зачувувај ги сликите во медиумските папки“). Меѓутоа, Jellyfin го тестираше пристапот за запишување и нема дозвола да запишува датотеки во овој директориум:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Изгледа дека Jellyfin не успеа да ја ажурира сликата. Вашата библиотека е конфигурирана да ги зачувува сликите директно во медиумските папки (овозможено е „Зачувувај ги сликите во медиумските папки“). Оваа грешка обично се јавува кога процесот на серверот Jellyfin нема дозвола да запишува датотеки во вашите медиумски директориуми.';

  @override
  String get replay => 'Пушти повторно';

  @override
  String get fileInformation => 'Информации за датотеката';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Големина: $size  •  Формат: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Датум на додавање: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Прикажи ги сите ($count) аудио записи';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Прикажи ги сите ($count) преводи';
  }

  @override
  String get checkingDirectPlay =>
      'Се проверува можноста за директно пуштање...';

  @override
  String get directPlayCapabilityLabel => 'Можност за директно пуштање: ';

  @override
  String get forced => 'Принудни';

  @override
  String get transcodeContainerNotSupported =>
      'Форматот на контејнерот не е поддржан од плеерот.';

  @override
  String get transcodeVideoCodecNotSupported => 'Видео кодекот не е поддржан.';

  @override
  String get transcodeAudioCodecNotSupported => 'Аудио кодекот не е поддржан.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Форматот на преводот не е поддржан (бара втиснување).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Аудио профилот не е поддржан.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Видео профилот не е поддржан.';

  @override
  String get transcodeVideoLevelNotSupported => 'Видео нивото не е поддржано.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Видео резолуцијата не е поддржана од овој уред.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Битската длабочина на видеото не е поддржана.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Честотата на кадри не е поддржана.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Битрејтот на датотеката го надминува лимитот за стриминг на плеерот.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Битрејтот на видеото го надминува лимитот за стриминг.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Битрејтот на аудиото го надминува лимитот за стриминг.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Бројот на аудио канали не е поддржан.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Аудиокодекот ($codec) не е директно поддржан.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Совет: ако вашиот аудио-ресивер или саундбар поддржува $codec, вклучете „Директно проследување на аудио“ во поставките за аудио.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Бројот на аудиоканали ($channels кан.) го надминува ограничувањето на плеерот.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Совет: приспособете ги „Максимални аудио-канали“ или сведувањето на повеќеканалниот звук во поставките за аудио.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Титловите ASS/SSA бараат транскодирање бидејќи директната репродукција е исклучена.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Совет: вклучете „Директна репродукција на ASS/SSA“ во поставките за репродукција за директно пуштање без транскодирање.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS титловите бараат транскодирање бидејќи директната репродукција е исклучена.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Совет: вклучете „Директна репродукција на PGS“ во поставките за репродукција за директно пуштање без транскодирање.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Форматот на титловите ($codec) не е директно поддржан и мора да се вгради во видеото.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Битрејтот на датотеката ($fileBitrate) го надминува поставеното ограничување за стриминг ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Битрејтот на датотеката ($fileBitrate) го надминува ограничувањето за стриминг поставено на серверот ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Совет: зголемете ја вредноста на „Максимален битрејт за стриминг“ во поставките за репродукција за да овозможите директен стриминг.';

  @override
  String get transcodeResolutionHint =>
      'Совет: зголемете ја „Максимална резолуција“ во поставките за репродукција за да овозможите директен стриминг.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Динамичкиот опсег на видеото (на пр. Dolby Vision / HDR) не е поддржан од овој екран.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Директната репродукција на слојот за подобрување кај Dolby Vision Profile 7 е исклучена.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Совет: вклучете „Директна репродукција на Dolby Vision Profile 7“ во поставките за репродукција ако вашиот екран го поддржува.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Според поставките на корисникот, за резервен режим на Dolby Vision се претпочита транскодирање.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Совет: поставете „Резервен режим за Dolby Vision“ на „Репродукција како HDR10“ во поставките за репродукција за да избегнете транскодирање.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Поврзаниот екран не пријавува поддршка за HDR или Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Поврзаниот екран нема поддршка за HDR10, потребна за резервниот режим на Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Фреквенцијата на семплирање на аудиото не е поддржана.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Бит-длабочината на аудиото не е поддржана.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Референтните рамки на видеото ги надминуваат ограничувањата на плеерот.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Анаморфното видео не е поддржано.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Испреплетеното видео не е поддржано.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Секундарниот аудиопоток бара транскодирање.';

  @override
  String get transcodeDirectPlayError =>
      'Директната репродукција не е поддржана за овој медиумски формат.';

  @override
  String get sortServerOrder => 'Редослед на серверот';

  @override
  String get sortAlphabetical => 'Азбучно';

  @override
  String get sortReleaseAscending => 'Редослед на издавање (растечки)';

  @override
  String get sortReleaseDescending => 'Редослед на издавање (опаѓачки)';

  @override
  String get sortCustomDragDrop => 'Прилагоден (со влечење)';

  @override
  String sortCurrent(String option) {
    return 'Подредување: $option';
  }

  @override
  String get playlistSortOptions => 'Опции за подредување на плејлистата';

  @override
  String playlistSortPill(String sort) {
    return 'Подредување: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Филтер: $filter';
  }

  @override
  String get resetSort => 'Ресетирај го подредувањето';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Гледај повторно С$season:Е$episode';
  }

  @override
  String get rewatchPlaylist => 'Гледај ја плејлистата повторно';

  @override
  String get noSubtitlesFound => 'Не се пронајдени преводи.';

  @override
  String get adminControls => 'Административни контроли';

  @override
  String get impellerRendering => 'Мотор за рендерирање (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller е модерниот GPU рендерер на Flutter за помазни анимации и помалку засекнувања. На некои TV уреди и постари GPU може да предизвика дефекти или црно видео; исклучете го ако забележите такви. „Автоматски“ ја избира најдобрата стандардна поставка за вашиот уред. Рестартирајте го Moonfin за да се примени.';

  @override
  String get impellerAuto => 'Автоматски';

  @override
  String get impellerOn => 'Вклучено';

  @override
  String get impellerOff => 'Исклучено';

  @override
  String get impellerRestartTitle => 'Потребно е рестартирање';

  @override
  String get impellerRestartMessage =>
      'Moonfin треба да се рестартира за да го смени моторот за рендерирање. Затворете ја апликацијата сега, потоа отворете ја повторно за да се примени.';

  @override
  String get impellerCloseNow => 'Затвори ја апликацијата сега';

  @override
  String get adminRefreshLibrary => 'Освежи ја библиотеката';

  @override
  String get adminRefreshAllLibraries => 'Освежи ги сите библиотеки';

  @override
  String get adminRepoSortDateOldest => 'Датум на додавање (најстарите први)';

  @override
  String get adminRepoSortDateNewest => 'Датум на додавање (најновите први)';

  @override
  String get adminRepoSortNameAsc => 'Азбучно (А до Ш)';

  @override
  String get adminRepoSortNameDesc => 'Азбучно (Ш до А)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Се вчитува аналитиката на серверот... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Како изворот';

  @override
  String get imdbTop250Movies => 'IMDb Топ 250 филмови';

  @override
  String get imdbTop250TvShows => 'IMDb Топ 250 ТВ серии';

  @override
  String get imdbMostPopularMovies => 'IMDb Најпопуларни филмови';

  @override
  String get imdbMostPopularTvShows => 'IMDb Најпопуларни ТВ серии';

  @override
  String get imdbLowestRatedMovies => 'IMDb Најниско оценети филмови';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb Најдобро оценети филмови на англиски';

  @override
  String get addToWatchlist => 'Додадете во листата за гледање';

  @override
  String get removeFromWatchlist => 'Отстранете од листата за гледање';

  @override
  String get watchlistUpdateFailed =>
      'Листата за гледање не можеше да се ажурира';

  @override
  String get adminSearchParameters => 'Параметри за пребарување';

  @override
  String get adminCurrentMetadata => 'Тековни метаподатоци';

  @override
  String get adminLabelYear => 'Година';

  @override
  String get adminReplaceImages => 'Заменете ги постојните слики';

  @override
  String get adminBackToSearch => 'Назад кон критериумите за пребарување';

  @override
  String get grouping => 'Групирање';

  @override
  String get groupByType => 'Групирање по тип';

  @override
  String get playlistTypes => 'Видови плејлисти';

  @override
  String get playlistTypeVideo => 'Видео';

  @override
  String get playlistTypeMusicVideo => 'Музичко видео';

  @override
  String get playlistTypeAudio => 'Аудио (музика)';

  @override
  String get playlistTypeAudiobook => 'Аудиокнига';

  @override
  String get playlistTypeBook => 'Книга';

  @override
  String get playlistTypePhoto => 'Фотографија';

  @override
  String get playlistTypeMixed => 'Мешано';

  @override
  String get videoPlaylistsSection => 'Плејлисти со видеа';

  @override
  String get musicVideoPlaylistsSection => 'Плејлисти со музички спотови';

  @override
  String get audioPlaylistsSection => 'Аудио плејлисти';

  @override
  String get audiobookPlaylistsSection => 'Плејлисти со аудиокниги';

  @override
  String get bookPlaylistsSection => 'Плејлисти со книги';

  @override
  String get photoPlaylistsSection => 'Плејлисти со фотографии';

  @override
  String get mixedPlaylistsSection => 'Мешани плејлисти';

  @override
  String get currentTime => 'Тековно време';

  @override
  String get playbackTimeDisplay => 'Време на лентата за напредок';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Изберете кои временски ознаки се прикажуваат околу лентата за напредок на репродукцијата.';

  @override
  String get playbackTimeTotal => 'Вкупно времетраење';

  @override
  String get playbackTimeRemaining => 'Преостанато време';

  @override
  String get playbackTimeEndsAt => 'Завршува во';

  @override
  String get playbackTimeElapsed => 'Поминато време';

  @override
  String get playbackTimeVideoSection => 'Видеоплеер';

  @override
  String get playbackTimeMusicSection => 'Музички плеер';

  @override
  String get playbackTimeSlotDescription =>
      'Изберете што да се прикажува тука или скријте го.';

  @override
  String get playbackTimeAboveBarLeft => 'Над лентата, лево';

  @override
  String get playbackTimeAboveBarCenter => 'Над лентата, во средина';

  @override
  String get playbackTimeAboveBarRight => 'Над лентата, десно';

  @override
  String get playbackTimeBelowBarLeft => 'Под лентата, лево';

  @override
  String get playbackTimeBelowBarCenter => 'Под лентата, во средина';

  @override
  String get playbackTimeBelowBarRight => 'Под лентата, десно';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Изберете што да се прикажува на десната страна од лентата за напредок на музиката.';

  @override
  String get groupByTitle => 'Групирање по';

  @override
  String get groupByDecade => 'Деценија (година)';

  @override
  String get groupByParentalRating => 'Возрасна ознака';

  @override
  String get groupByStudio => 'Студио';

  @override
  String get showAlphabeticalFilters => 'Прикажете азбука';

  @override
  String get libraryFolderView => 'Приказ по папки';

  @override
  String get personalRatingStyle => 'Стил на лични оценки';

  @override
  String get personalRatingThumbs => 'Ми се допаѓа / не ми се допаѓа';

  @override
  String get personalRatingStars => '5 ѕвезди';

  @override
  String get personalRatingNumeric => 'Нумеричка оценка до 10';

  @override
  String get personalRatingIntervals => 'Интервали на оценување';

  @override
  String get personalRatingIntervalWhole => 'Цело (1)';

  @override
  String get personalRatingIntervalHalf => 'Половина (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Четвртина (0,25)';

  @override
  String get rate => 'Оценете';

  @override
  String get like => 'Ми се допаѓа';

  @override
  String get dislike => 'Не ми се допаѓа';

  @override
  String get personalRatingClear => 'Отстранете ја оценката';

  @override
  String get personalRatingRated => 'Оценето';

  @override
  String get personalRatingMine => 'Моја оценка';

  @override
  String get personalRatingSaveFailed => 'Не можеше да се зачува оценката';

  @override
  String get increase => 'Зголемете';

  @override
  String get decrease => 'Намалете';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Во тек';

  @override
  String get filterUnreleased => 'Необјавена';

  @override
  String get filterTrailers => 'Трејлери';

  @override
  String get filterExtras => 'Додатоци';

  @override
  String get filterThemeSongs => 'Тематски песни';

  @override
  String get filterThemeVideos => 'Тематски видеа';

  @override
  String get source => 'Извор';

  @override
  String get years => 'Години';

  @override
  String get audioLanguage => 'Јазик на аудиото';

  @override
  String get subtitleLanguage => 'Јазик на титловите';

  @override
  String get clearFilters => 'Исчистете ги филтрите';

  @override
  String get seerrShortcutsRow => 'Прелистување на Seerr';

  @override
  String get seerrReleased => 'Објавено';

  @override
  String get seerrMinRating => 'Минимална оценка';

  @override
  String get seerrMinVotes => 'Минимален број гласови';

  @override
  String get seerrOriginalLanguage => 'Оригинален јазик';

  @override
  String get seerrRuntime => 'Време на траење';

  @override
  String get seerrStatusReturning => 'Се враќа';

  @override
  String get seerrStatusPlanned => 'Планирано';

  @override
  String get seerrStatusInProduction => 'Во продукција';

  @override
  String get seerrStatusCanceled => 'Откажано';

  @override
  String get seerrStatusPilot => 'Пилот';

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
  String get subtitleHdrSeparate => 'Посебен стил за HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Белата боја е многу посветла во HDR отколку во SDR, па попригушен стил тука го избегнува отсјајот';

  @override
  String get subtitleBold => 'Задебелен текст';

  @override
  String get subtitleStrokeWidth => 'Дебелина на контурата на текстот';

  @override
  String get subtitleFont => 'Фонт';

  @override
  String get subtitleFontDescription =>
      'Фонтовите се преземаат од Google Fonts при првиот избор';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Не можеше да се преземе $font';
  }

  @override
  String get subtitleShadow => 'Сенка на текстот';

  @override
  String get subtitleShadowIntensity => 'Јачина на сенката';

  @override
  String get subtitleShadowOffset => 'Поместување на сенката';

  @override
  String get subtitleShadowBlur => 'Заматување на сенката';

  @override
  String get scrollSensitivity => 'Чувствителност на лизгање';

  @override
  String get scrollSensitivitySubtitle =>
      'Колку далеку се лизга со едно свртување на тркалцето на глувчето';

  @override
  String get mediaDetailsAndSpoilers => 'Детали за содржината и спојлери';

  @override
  String get openTrailersExternally =>
      'Отворање трејлери во надворешна апликација';

  @override
  String get openTrailersExternallySubtitle =>
      'Трејлерите се отвораат во апликацијата YouTube или во прелистувачот наместо во вградениот плеер';

  @override
  String get hideDetailsMediaDescription => 'Скријте го описот на содржината';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Скријте го описот на филмот или епизодата.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Прикажете или сокријте описи на медиуми';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Сокријте ги описите на медиумите на разни страници со детали.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'Видливост на описите на медиумите';

  @override
  String get hideMediaDescriptionMovie => 'Страници за филмови';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Сокријте ги описите на страниците со детали за филмови';

  @override
  String get hideMediaDescriptionShow => 'Страници за серии';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Сокријте ги описите на страниците со детали за ТВ-серии';

  @override
  String get hideMediaDescriptionSeason => 'Страници за сезони';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Сокријте ги описите на страниците со детали за сезони';

  @override
  String get hideMediaDescriptionEpisode => 'Страници за епизоди';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Сокријте ги описите на страниците со детали за епизоди, листите со епизоди по сезона и панелот на плеерот';

  @override
  String get hideMediaDescriptionBoxSet => 'Страници за колекции';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Сокријте ги описите на страниците за колекции и комплети';

  @override
  String get detailUseSeriesThumbnails => 'Користете сликички од серијата';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Заменете ги сите сликички на класичната страница за детали со сликичката од серијата';

  @override
  String get minimalistEpisodeDetails =>
      'Детали за епизодите во минималистички стил';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Прикажете опис, времетраење и напредок на картичките за секоја епизода во минималистичкиот стил.';

  @override
  String get hideHomeMediaDescription => 'Скријте го описот на содржината';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Скријте го описот на филмот или епизодата.';

  @override
  String get hideHomeWatchProgress => 'Сокривање напредок на гледање';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Сокријте ја лентата за напредок на постерите што сте почнале да ги гледате.';

  @override
  String get hideHomeUnwatchedCount => 'Скријте го бројот на неизгледани';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Сокријте ја значката што покажува колку епизоди остануваат за гледање.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Продолжете со гледање и Следно на ред';

  @override
  String get setupSkip => 'Прескокнете го поставувањето';

  @override
  String get setupNavbarQuestion => 'Каде да се наоѓа навигацијата?';

  @override
  String get setupMediaBarQuestion =>
      'Како да изгледа горниот дел од почетниот екран?';

  @override
  String get setupHomeRowsQuestion => 'Како да изгледаат вашите редови?';

  @override
  String get setupDetailQuestion =>
      'Како да изгледа филм или серија кога ќе се отвори?';

  @override
  String get setupTourQuestion => 'Подготвени сте. Еве што уште има тука.';

  @override
  String get setupPlaybackLanguages => 'Јазици за репродукција';

  @override
  String get setupOptional => 'Изборно';

  @override
  String get setupStyleClassic => 'Класичен';

  @override
  String get setupStyleModern => 'Модерен';

  @override
  String get setupRowsClassicHint =>
      'Компактен. Повеќе редови на екранот одеднаш.';

  @override
  String get setupRowsModernHint => 'Поголеми картички со наслови под нив.';

  @override
  String get setupRowsCarouselHint =>
      'Постери со голем панел за детали одоздола.';

  @override
  String get setupDetailClassicHint =>
      'Сите елементи се центрирани во една колона.';

  @override
  String get setupDetailModernHint =>
      'Кинематографски изглед, со јазичиња за улоги и додатоци.';

  @override
  String get setupStyleSpotlight => 'Во фокус';

  @override
  String get setupDetailSpotlightHint =>
      'Насловната слика е во преден план, со скокачки картички за актерската екипа и додатоците.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Преку цел екран, со делови наредени еден под друг наместо јазичиња.';

  @override
  String get setupStyleMinimalist => 'Минималистички';

  @override
  String get setupDetailMinimalistHint =>
      'Слика, едно копче за пуштање и епизодите.';

  @override
  String get setupStyleStage => 'Сцена';

  @override
  String get setupDetailStageHint =>
      'Постерот напред, со копче за репродукција под него и деталите покрај него.';

  @override
  String get setupStylePremiere => 'Премиера';

  @override
  String get setupDetailPremiereHint =>
      'Насловот центриран над позадинска слика на цел екран, а сѐ останато подолу на страницата.';

  @override
  String get setupStyleQuickLook => 'Брз преглед';

  @override
  String get setupDetailQuickLookHint =>
      'Панел преку екранот на кој бевте, со пуштање и основното, а целосната страница е на едно притискање.';

  @override
  String get setupStyleFrost => 'Мраз';

  @override
  String get setupDetailFrostHint =>
      'Насловот во стаклен прозорец над заматена слика, со јазичиња под копчињата.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Осветлени јазичиња над насловот, билет за пуштање и секој дел од страницата во свое јазиче.';

  @override
  String get marqueeNowShowing => 'Сега се прикажува';

  @override
  String get marqueeDirectorsWriters => 'Режисери и сценаристи';

  @override
  String get marqueePartOf => 'Дел од';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'Е$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'Е$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Директна репродукција на овој уред';

  @override
  String get marqueeEpisodeDetails => 'Детали за епизодата';

  @override
  String get marqueeOpenSeason => 'Отворете сезона';

  @override
  String get marqueeNowReading => 'Сега се чита';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, книга $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Поглавје $number од $count';
  }

  @override
  String get marqueePerson => 'Личност';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Во $count наслова',
      one: 'Во $count наслов',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Наскоро';

  @override
  String get marqueeNotInLibrary => 'Не е во вашата библиотека';

  @override
  String marqueeRequestedOn(String date) {
    return 'Побарано на $date';
  }

  @override
  String get marqueeArtist => 'Изведувач';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ставки',
      one: '$count ставка',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count филма',
      one: '$count филм',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position од $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count во вашата библиотека';
  }

  @override
  String get marqueeDirectPlayNo => 'Се транскодира на овој уред';

  @override
  String get setupNavbarStyleQuestion => 'Како да изгледа долната лента?';

  @override
  String get setupTopNavbarStyleQuestion => 'Како да изгледа горната лента?';

  @override
  String get setupSidebarStyleQuestion => 'Како да изгледа страничната лента?';

  @override
  String get setupNavbarStyleDockHint =>
      'Лебдечка капсула со ознаки под секое јазиче.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Пребарување добива посебно копче, а лентата се намалува додека лизгате.';

  @override
  String get setupNavbarStyleStripHint =>
      'Лента со полна ширина долж долниот раб.';

  @override
  String get setupPickALook => 'Изберете изглед';

  @override
  String get setupTourMoreHeader => 'Во Поставки ве чека уште многу';

  @override
  String get setupTourBulletRequests => 'Барања на Seerr';

  @override
  String get setupTourBulletThemes => 'Приспособени теми';

  @override
  String get setupTourBulletDownloads => 'Офлајн преземања';

  @override
  String get setupTourBulletMore => 'И уште многу друго';

  @override
  String setupStepOf(int current, int total) {
    return 'Чекор $current од $total';
  }

  @override
  String get setupCurrent => 'Тековно';

  @override
  String get setupMoonbaseTitle => 'Додадете Moonbase на вашиот сервер';

  @override
  String get setupMoonbaseHint =>
      'Бесплатен приклучок за сервер што отклучува повеќе можности во Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase е бесплатен и работи на вашиот сервер. Со него, Moonfin добива:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Само администратор на серверот може да го инсталира. Испратете им ја оваа врска.';

  @override
  String get setupMoonbaseManualSteps =>
      'За инсталација се потребни неколку чекори на вашиот сервер. Сите се на оваа врска.';

  @override
  String get setupMoonbaseInstalling => 'Се инсталира Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase е инсталиран. Ќе се активира по рестартирање на серверот, со што ќе се прекине сѐ што моментално се репродуцира.';

  @override
  String get setupMoonbaseRestarting =>
      'Серверот се рестартира. Moonbase ќе се вклучи штом ќе биде повторно достапен.';

  @override
  String get moonbaseFeatureSync =>
      'Поставки синхронизирани на сите ваши уреди';

  @override
  String get moonbaseFeatureRatings => 'Дополнителни оценки и рецензии од TMDB';

  @override
  String get moonbaseFeatureRows =>
      'Приспособени редови од вашите омилени листи';

  @override
  String get moonbaseFeatureGames =>
      'Ретро-игри со синхронизирани зачувани позиции';

  @override
  String get moonbaseFeatureCalendar => 'Календар со сѐ што следува';

  @override
  String get moonbaseFeatureCollections =>
      'Ваш сопствен редослед за секоја колекција';

  @override
  String get moonbaseFeatureMessages =>
      'Пораки од администраторот на вашиот сервер';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase не можеше да се инсталира. $error';
  }

  @override
  String get setupTvHint =>
      'Горе и долу за преглед · OK за избор · Назад двапати за прескокнување';

  @override
  String get setupNavbarTopHint => 'Јазичиња на горниот дел од екранот.';

  @override
  String get setupNavbarLeftHint => 'Тенка лента со икони по левата страна.';

  @override
  String get setupNavbarBottomHint =>
      'Јазичиња долж долниот раб, лесно достапни со палецот.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Голема слика со наслов, детали и опис поставени преку неа.';

  @override
  String get setupMediaBarMakdHint =>
      'Голема слика со истакнато лого на насловот во преден план.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Насловите наредени како грбови на книги на полица, со истакнатиот свртен напред.';

  @override
  String get setupMediaBarGalleryHint =>
      'Истакнатиот наслов е проширен, со следните неколку наредени покрај него.';

  @override
  String get setupMediaBarBannerHint =>
      'Понизок банер над вашите редови, за да собира повеќе од нив на екранот.';

  @override
  String get setupMediaBarAyaHint =>
      'Сликата во преден план во врамен панел, со вашите редови веднаш под неа.';

  @override
  String get setupMediaBarOffHint =>
      'Без истакнат дел. Почетна се отвора директно на вашите редови.';

  @override
  String get runSetupAgain => 'Повторно покренете го поставувањето';

  @override
  String get serverMessages => 'Пораки';

  @override
  String get serverMessagesEmpty => 'Сѐ уште нема пораки од вашиот сервер';

  @override
  String get serverMessagesMarkAllRead => 'Означете ги сите како прочитани';

  @override
  String get serverMessagesShowButton => 'Прикажете копче за пораки';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Додава копче во менито за пораки испратени од администраторот на вашиот сервер';

  @override
  String get showBookDiscoverTab =>
      'Прикажете го „Откријте“ во библиотеката за книги';

  @override
  String get showBookDiscoverTabDescription =>
      'Разгледувајте наслови од Open Library и LibriVox во вашите библиотеки за книги и аудиокниги';

  @override
  String get bookFoldersAsSeries => 'Третирање папки со книги како серијали';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Сметајте ги папките што содржат книги за серии наместо да се потпирате на метаподатоците на поединечните книги';

  @override
  String get autoDownloadNewEpisodes => 'Автоматско преземање нови епизоди';

  @override
  String get autoDownloadStop => 'Запрете автоматско преземање';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ги презема новите епизоди, до $count неизгледани истовремено',
      one: 'Ги презема новите епизоди, до $count неизгледана истовремено',
      zero: 'Ги презема сите нови епизоди',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Вклучено • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Транскодираните квалитети се преземаат само додека Moonfin е отворен. Оригиналниот квалитет се презема и во заднина.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Транскодираните преземања не можат да продолжат по прекин и започнуваат од почеток. Оригиналниот квалитет може да продолжи.';

  @override
  String get autoDownloadForegroundOnly =>
      'Се презема само додека Moonfin е отворен';

  @override
  String get autoDownloadQualityTitle => 'Квалитет за автоматско преземање';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Автоматското преземање е вклучено за $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Автоматското преземање е запрено за $title';
  }

  @override
  String get smartDownloadsSection => 'Паметни преземања';

  @override
  String get smartDownloadsEnable => 'Преземање следни епизоди';

  @override
  String get smartDownloadsEnableDescription =>
      'Кога ќе завршите со епизода на кој било уред, Moonfin ги презема следните. Епизодите што ги презема се бришат штом ќе ги изгледате.';

  @override
  String get smartDownloadsKeepReady => 'Преземени епизоди што се чуваат';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ги чува следните $count епизоди преземени',
      one: 'Ги чува следните $count епизоди преземени',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Веќе преземените епизоди остануваат на вашиот уред. Новиот број важи за идните преземања.';

  @override
  String get autoDownloadSection => 'Автоматски преземања';

  @override
  String get autoDownloadEnable => 'Вклучување автоматски преземања';

  @override
  String get autoDownloadEnableSubtitle =>
      'Презема нови епизоди од сериите што ги следите. Постојните епизоди сѐ уште можете да ги преземете рачно.';

  @override
  String get autoDownloadKeepUnwatched => 'Чување неизгледани епизоди';

  @override
  String get autoDownloadKeepAll => 'Сите';

  @override
  String get autoDownloadDelete => 'Бришење преземени епизоди';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Кога да се отстранат преземените епизоди од сериите што ги следите откако ќе ги изгледате';

  @override
  String get removeWatchedDownloads => 'Отстранување изгледани преземања';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Кога да се отстранат епизодите и филмовите што сте ги презеле самите. Ќе се отстранат само оние што ќе ги изгледате откако ќе го вклучите ова';

  @override
  String get removeWatchedAsk => 'Прашајте ме';

  @override
  String get deleteFinishedDownloadTitle => 'Да се избрише ова преземање?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Завршивте со $title. Избришете го преземањето за да ослободите простор или зачувајте го за да не ве прашуваме повторно.';
  }

  @override
  String get notNow => 'Не сега';

  @override
  String get keepDownloaded => 'Да остане преземено';

  @override
  String get keepDownloadedSubtitle =>
      'Никогаш да не се отстранува автоматски по гледањето';

  @override
  String get autoDownloadDeleteNever => 'Никогаш';

  @override
  String get autoDownloadDeleteImmediately => 'Веднаш по гледањето';

  @override
  String get autoDownloadDeleteAfterDay => '1 ден по гледањето';

  @override
  String get autoDownloadDeleteAfterWeek => '1 недела по гледањето';

  @override
  String get autoDownloadBackgroundRefresh => 'Проверка во заднина';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Дозволете му на системот периодично да проверува дали има нови епизоди додека Moonfin е затворен';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Освежувањето во заднина е исклучено за Moonfin. Вклучете го во Поставки на iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Употребата во заднина за Moonfin е ограничена во Поставки на Android.';

  @override
  String get autoDownloadCheckNow => 'Проверете сега';

  @override
  String get autoDownloadChecking => 'Се проверува...';

  @override
  String get autoDownloadNeverChecked => 'Сѐ уште не е проверено';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued епизоди во редоследот',
      one: '$queued епизода во редоследот',
      zero: 'нема ништо ново',
    );
    return 'Последна проверка $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Последната проверка $when не успеа: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Серии што ги следите';

  @override
  String get autoDownloadNoSubscriptions =>
      'Отворете серија и изберете „Автоматско преземање нови епизоди“ од нејзиното мени за преземање';

  @override
  String get autoDownloadRemove => 'Престанете со следење';

  @override
  String get autoDownloadStorageFull => 'Нема доволно простор';

  @override
  String get autoDownloadWaitingForWifi => 'Се чека Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Преземање';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Се презема ($done/$total)';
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
      other: 'Преземањата се завршени',
      one: 'Преземањата се завршени',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name е зачувано за офлајн';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ставки зачувани офлајн',
      one: '$count ставка зачувана офлајн',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епизоди',
      one: '$count епизода',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Преземањето не успеа';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Порака од серверот';

  @override
  String get serverMessagesNotificationReceived => 'Примена е порака';

  @override
  String get downloadStorageLimitReached =>
      'Достигнато е ограничувањето за простор. Ослободете простор или зголемете го ограничувањето.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Нема доволно простор: потребно: $needed, слободно: $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Нема доволно простор за нови епизоди';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епизоди чекаат простор.',
      one: '$count епизода чека простор.',
    );
    return '$_temp0 Ослободете простор или зголемете го ограничувањето за преземање.';
  }

  @override
  String get pageTransitions => 'Премини меѓу страници';

  @override
  String get pageTransitionsSubtitle =>
      'Го приспособува времето на избледување при премин меѓу страници';

  @override
  String get navigationSpeed => 'Брзина на навигација';

  @override
  String get navigationSpeedSubtitle =>
      'Приспособува колку брзо индикаторот за фокус се движи меѓу ставките и редовите';

  @override
  String get modernCardsTransitionSpeed =>
      'Брзина на премин на модерните картички';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Ја приспособува брзината на анимацијата при проширување на фокусираните модерни картички';

  @override
  String get animationSpeedExtraSlow => 'Многу бавно';

  @override
  String get animationSpeedSlow => 'Бавно';

  @override
  String get animationSpeedMedium => 'Средно';

  @override
  String get animationSpeedFast => 'Брзо';

  @override
  String get animationSpeedOff => 'Исклучено';

  @override
  String get pageTransitionFadeNone => 'Без избледување';

  @override
  String get pageTransitionFadeShort => 'Кратко избледување';

  @override
  String get pageTransitionFadeMedium => 'Средно избледување';

  @override
  String get pageTransitionFadeLong => 'Долго избледување';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Чувствителност на лизгање по допирната површина';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Колку далеку се поместува фокусот со секое лизгање по допирната површина на Siri Remote';

  @override
  String get appleTvHomeScreen => 'Почетен екран на Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Што прикажува почетниот екран на Apple TV над иконата на Moonfin кога е избрана. Оваа поставка останува на овој уред.';

  @override
  String get topShelfLatestMedia => 'Најнови содржини';

  @override
  String get topShelfAppBanner => 'Банер на Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Без преклопување на видеото со Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Во хоризонтален режим, куќиштето на камерата го покрива едниот раб на екранот. Ова ја држи сликата понастрана од него, што има ефект само кај доволно широки видеа.';

  @override
  String get bottomNavbarStyle => 'Стил на долната лента';

  @override
  String get bottomNavbarStyleDock => 'Док';

  @override
  String get bottomNavbarStyleSplit => 'Поделена';

  @override
  String get bottomNavbarStyleStrip => 'Лента';

  @override
  String get bottomNavbarTabs => 'Јазичиња на долната лента';

  @override
  String get bottomNavbarTabsDescription =>
      'Закачете до 3 јазичиња помеѓу Почетна и Вие. Сѐ друго е во менито на долната лента.';

  @override
  String get bottomNavbarTabsAutomatic => 'Автоматски';

  @override
  String get bottomNavbarTabsPinned => 'Закачени';

  @override
  String get bottomNavbarTabsAvailable => 'Достапно';

  @override
  String get bottomNavbarTabsReset => 'Вратете на автоматски';

  @override
  String get bottomNavbarTabsLimit =>
      'Можете да закачите до 3 јазичиња. Отстранете едно за да закачите друго.';

  @override
  String get bottomNavbarTabTurnedOff => 'Исклучено во „Копчиња“';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Во стилот „Поделена“, Пребарување секогаш има сопствено копче.';

  @override
  String get bottomNavbarButtonsNote =>
      'Овие поставки одредуваат што се прикажува во менито на долната лента и кои јазичиња можете да ги закачите на неа. Јазичињата што се веќе на лентата не се наведени тука.';

  @override
  String get navYou => 'Вие';

  @override
  String get cinemaSkipPrerolls => 'Копче за прескокнување во кинорежим';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Прикажувајте копче за прескокнување за време на трејлери, реклами и други воведни содржини во режимот Кино.';

  @override
  String get detailsPage => 'Страница со детали';

  @override
  String get storageAndDownloads => 'Простор и преземања';

  @override
  String get integrations => 'Интеграции';

  @override
  String get settingsSync => 'Синхронизација на поставки';

  @override
  String get settingsSyncSubtitle =>
      'Синхронизација со додатокот Moonbase и профили за приспособување';

  @override
  String get navigationBar => 'Лента за навигација';

  @override
  String get homeRows => 'Редови';

  @override
  String get arrangeRows => 'Распоредување редови';

  @override
  String get arrangeRowsSubtitle =>
      'Вклучувајте и исклучувајте редови и поместувајте ги со Лево и Десно';

  @override
  String get homeRowsSubtitle =>
      'Вклучете или исклучете редови и променете го нивниот редослед';

  @override
  String get rowOptions => 'Опции за редови';

  @override
  String get rowOptionsSubtitle => 'Подредување и содржина за секој ред';

  @override
  String get imageTypePerRow => 'Тип на слика по ред';

  @override
  String get externalSources => 'Надворешни извори';

  @override
  String get qualityAndDecoding => 'Квалитет и декодирање';

  @override
  String get qualityAndDecodingSubtitle =>
      'Битрејт, резолуција, декодирање, HDR и Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Прескокнување и автоматска репродукција';

  @override
  String get advancedPlayback => 'Напредна репродукција';

  @override
  String get advancedPlaybackSubtitle =>
      'Насочување на плеер, надворешни плеери и mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Отворете во надворешен плеер';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Транскодирајте пренос: висок квалитет (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Транскодирајте пренос: среден квалитет (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Транскодирајте пренос: низок квалитет (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Пријавување, PIN-код, детски режим, родителски надзор и синхронизација на поставки';

  @override
  String get settingsGeneralSubtitle => 'Јазик, часовник, внес и перформанси';

  @override
  String get settingsAppearanceSubtitle =>
      'Навигација, почетен екран, библиотеки, страница со детали и теми';

  @override
  String get settingsHomeScreenSubtitle =>
      'Редови, медиумска лента, изглед и надворешни извори';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Видливост, редослед и страници на библиотеките';

  @override
  String get settingsDetailsPageSubtitle =>
      'Распоред, копчиња, делови, оценки и тематска музика';

  @override
  String get settingsPlaybackSubtitle =>
      'Плеер, квалитет, аудио, титлови, прескокнување и заедничко гледање';

  @override
  String get settingsStorageSubtitle =>
      'Преземања, локација за складирање и кеш за слики';

  @override
  String get settingsServicesSubtitle => 'Seerr и значки за достигнувања';

  @override
  String get settingsSignInSection => 'Пријавување';

  @override
  String get settingsFamilySection => 'Семејство';

  @override
  String get settingsServersSection => 'Сервери';

  @override
  String get settingsLanguageSection => 'Јазик';

  @override
  String get settingsInputSection => 'Внес';

  @override
  String get settingsMotionSection => 'Движење';

  @override
  String get settingsContentsSection => 'Содржина';

  @override
  String get settingsLooksSection => 'Изглед';

  @override
  String get settingsAudioAndSubtitlesSection => 'Аудио и титлови';

  @override
  String get settingsSkippingAndQueueSection => 'Прескокнување и редослед';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay е овозможено';

  @override
  String get settingsAdvancedSection => 'Напредно';

  @override
  String get settingsDecodingAndRenderingSection => 'Декодирање и рендерирање';

  @override
  String get settingsAudioStreamSection => 'Аудиозапис';

  @override
  String get settingsAudioOutputSection => 'Излез за звук';

  @override
  String get settingsPassthroughSettingsSection =>
      'Поставки за директно проследување';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Редови на Seerr на почетната страница';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Зачувани приспособени редови на Почетна';

  @override
  String get settingsRewatchSection => 'Повторно гледање';

  @override
  String get favoritesSwitchViewSection => 'Промена на приказ';

  @override
  String get playerSettingsSubtitle =>
      'Контроли, премотување, копчиња на плеерот и преглед при премотување';

  @override
  String get siloPasswordChangeTitle => 'Изберете нова лозинка';

  @override
  String get siloPasswordChangeMessage =>
      'Оваа сметка има привремена лозинка. Изберете нова за да го завршите пријавувањето.';

  @override
  String get siloPasswordChangeNew => 'Нова лозинка';

  @override
  String get siloPasswordChangeConfirm => 'Потврдете ја новата лозинка';

  @override
  String get siloPasswordChangeSubmit => 'Променете лозинка';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Користете најмалку $count знаци',
      one: 'Користете најмалку $count знак',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Лозинката е предолга';

  @override
  String get siloPasswordChangeMismatch => 'Лозинките не се совпаѓаат';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Изберете лозинка различна од привремената';

  @override
  String get siloPasswordChangeFailed =>
      'Лозинката не можеше да се промени. Обидете се повторно.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Оваа сметка има привремена лозинка, а овој сервер не дозволува нејзина промена овде. Променете ја во веб-апликацијата на Silo, па пријавете се повторно.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Вашата лозинка е променета. Пријавете се со новата лозинка.';

  @override
  String get siloServerRowSubtitle => 'Од вашиот сервер';

  @override
  String get playlistSortReleaseDate => 'Датум на издавање';

  @override
  String get playlistSortCriticRating => 'Оценка од критичарите';

  @override
  String get playlistSortRuntime => 'Време на траење';

  @override
  String get playlistSortLastPlayed => 'Последно одиграно';

  @override
  String get playlistSortPlayCount => 'Број на репродукции';

  @override
  String get playlistSortRandom => 'Случаен избор';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активни',
      one: '$count активен',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Нема нумери што одговараат на активните филтри';

  @override
  String get librarySortPlaylistOrder => 'Редослед на плејлистата';

  @override
  String get librarySortDateAdded => 'Датум на додавање';

  @override
  String get librarySortDateEpisodeAdded => 'Датум на додавање на епизода';

  @override
  String get librarySortParentalRating => 'Возрасна ознака';

  @override
  String get librarySortMyRating => 'Моја оценка';

  @override
  String get librarySortAlbumArtist => 'Изведувач на албумот';

  @override
  String get librarySortAlbum => 'Албум';

  @override
  String get librarySortArtist => 'Изведувач';

  @override
  String get librarySortTrackNumber => 'Број на нумера';

  @override
  String get librarySortGenre => 'Жанр';

  @override
  String get librarySortFoldersFirst => 'Прво папки';

  @override
  String get librarySortLength => 'Времетраење';

  @override
  String get homeScreenBackdrop => 'Позадинска слика на почетниот екран';

  @override
  String get homeScreenBackdropFullScreen => 'Цел екран';

  @override
  String get homeScreenBackdropCorner => 'Агол';

  @override
  String get homeScreenBackdropTop => 'Горе';

  @override
  String get detailsScreenBackdrop => 'Позадинска слика на екранот со детали';

  @override
  String get shuffleBackdrops => 'Позадински слики по случаен редослед';

  @override
  String get shuffleBackdropsDescription =>
      'Прикажете ги позадинските слики по редоследот на серверот или по случаен редослед';

  @override
  String get backdropDuration => 'Времетраење на позадинската слика';

  @override
  String get detailsBackdropSize => 'Големина на позадинската слика';

  @override
  String get detailsBackdropFullScreen => 'Цел екран';

  @override
  String get detailsBackdropFit => 'Се вклопуваат';

  @override
  String get libraryBackdrops => 'Позадински слики во библиотеките';

  @override
  String get playbackInfoChannel => 'Канал';

  @override
  String get playbackInfoProgram => 'Програма';

  @override
  String get playbackInfoWhy => 'Зошто';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Проверка на компатибилност со серверот';

  @override
  String get playbackInfoBitrateUnavailable => 'Битрејтот е недостапен';

  @override
  String get playbackInfoQualityLimit => 'Ограничување на квалитетот';

  @override
  String get playbackInfoFrameRate => 'Стапка на кадри';

  @override
  String get playbackInfoDelivery => 'Испорака';

  @override
  String get playbackInfoFile => 'Датотека';

  @override
  String get playbackInfoTechnical => 'Технички детали';

  @override
  String get playbackInfoDevice => 'Уред';

  @override
  String get playbackInfoAudioRoute => 'Излез на звук';

  @override
  String get playbackInfoSurround51 => '5.1 просторен звук';

  @override
  String get playbackInfoSurround71 => '7.1 просторен звук';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count канали';
  }

  @override
  String get playbackInfoBurnedIn => 'Вградени во сликата од серверот';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (оригинално $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (претворено од $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, претворено од $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Се репродуцира оригиналната датотека без измени.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Серверот ја препакува датотеката без да ја конвертира.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Серверот го проследува каналот без конверзија.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'заглавје на стримот';

  @override
  String get playbackInfoRateSourceMeasured => 'измерено';

  @override
  String get playbackInfoRateSourceServer => 'сервер';

  @override
  String get playbackInfoServerFrameRate => 'Стапка на сликички од серверот';

  @override
  String get playbackInfoScan => 'Скенирање';

  @override
  String get playbackInfoProgressive => 'Прогресивно';

  @override
  String get playbackInfoInterlaced => 'Испреплетено';

  @override
  String get playbackInfoRepeatedFields => 'Телесинирано (повторени полиња)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI излез';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Корекции на стапката';

  @override
  String get playbackInfoAudioOutput => 'Излез';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Директно проследување ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Декодирано ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Серверот го конвертира видеото за да може овој уред да го репродуцира.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Серверот го конвертира аудиото за да може овој уред да го репродуцира.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Серверот ги конвертира видеото и аудиото за да може овој уред да ги репродуцира.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Серверот ја конвертира оваа датотека за да може овој уред да ја репродуцира.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Серверот го претвора видеото за да остане под ограничувањето за стриминг.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Серверот го претвора аудиото за да остане под ограничувањето за стриминг.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Серверот ги претвора видеото и аудиото за да остане под ограничувањето за стриминг.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Серверот ја претвора оваа датотека за да остане под ограничувањето за стриминг.';

  @override
  String get playbackInfoNoteOffline => 'Се репродуцира преземена копија.';

  @override
  String get playbackInfoWhyForced =>
      'Транскодирањето е принудно вклучено во поставките';

  @override
  String get playbackInfoWhyBitrate =>
      'Битрејтот го надминува ограничувањето за стриминг';

  @override
  String get playbackInfoWhyContainer =>
      'Овој уред не може да го репродуцира овој тип датотека';

  @override
  String get playbackInfoWhyVideo =>
      'Овој уред не може да го репродуцира овој видеоформат';

  @override
  String get playbackInfoWhyHdr =>
      'Овој уред не може да го прикаже овој HDR формат';

  @override
  String get playbackInfoWhyAudio =>
      'Овој уред не може да го репродуцира овој аудиоформат';

  @override
  String get playbackInfoWhySubtitles =>
      'Титловите се вградуваат директно во видеото';

  @override
  String get playbackInfoWhyOther =>
      'Датотеката не можеше да се репродуцира директно';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate го надминува ограничувањето за стриминг од $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Овој уред не може да отвори $container датотеки';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Овој уред не може да репродуцира $codec видео';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Серверот не можеше да го провери $codec профилот на овој стрим.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Овој уред не може да репродуцира $codec $profile видео';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Овој уред не може да репродуцира $codec видео од ниво $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Овој уред не може да репродуцира $bits-битно видео';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Овој уред не може да репродуцира $resolution видео';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Овој уред не може да репродуцира видео со $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Овој уред не може да репродуцира испреплетено видео';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Овој уред не може да репродуцира анаморфно видео';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Овој уред не може да прикаже $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Овој уред не може да репродуцира $format аудио';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Овој уред не може да репродуцира $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Овој уред не може да репродуцира $channels аудио';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Овој уред не може да репродуцира аудио од $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Овој уред не може да репродуцира $bits-битно аудио';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Аудиопатеката е во посебна датотека';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Овој уред може да ја репродуцира само првата аудиопатека';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Титловите $format се втиснуваат во видеото';
  }

  @override
  String get playbackInfoDroppedFrames => 'Испуштени кадри';

  @override
  String get playFromServer => 'Пуштете од серверот';

  @override
  String get settingsApplePlayerUi => 'Видеоплеер';

  @override
  String get settingsApplePlayerUiStandard => 'Стандардно';

  @override
  String get settingsApplePlayerUiNative => 'Изворен Apple стил';

  @override
  String get playerTransportPosition => 'Копчиња за репродукција';

  @override
  String get playerTransportPositionDescription =>
      'Прикажете ги копчињата за пуштање, прескокнување и премотување на средината на видеото или прицврстени во долната лента';

  @override
  String get playerTransportOnScreen => 'На екранот';

  @override
  String get playerTransportDocked => 'Вкотвена';

  @override
  String get incompleteRecording => 'Нецелосна';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded од $expected мин';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Закажано е целосно емитување $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Снимена е целосна копија $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Не е пронајдено целосно емитување';

  @override
  String get keepAsComplete => 'Задржете ја како целосна';

  @override
  String get keptAsComplete => 'Означено како завршено';

  @override
  String get unableToKeepAsComplete => 'Не може да се означи како завршено';

  @override
  String recordPromptTitle(String name) {
    return 'Снимање на $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Ова емитување почна пред $minutes минути, па снимката ќе го пропушти почетокот.',
      one:
          'Ова емитување почна пред $minutes минута, па снимката ќе го пропушти почетокот.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Да го снимите и идното емитување за да добиете целосна снимка?';

  @override
  String get recordPromptSearchLater =>
      'Дали автоматски да се сними и некое идно емитување штом ќе се пронајде, за да добиете целосна снимка?';

  @override
  String get recordPromptNow => 'Сега';

  @override
  String get recordPromptLater => 'Идно емитување';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Веќе се емитувани $minutes мин',
      one: 'Веќе е емитувана $minutes мин',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Совпаѓање само по наслов и опис. Проверете дали станува збор за истата емисија.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Описите се разликуваат, па ова може да биде друга програма.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Иста епизода (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Веќе е закажано за снимање';

  @override
  String get recordPromptTomorrow => 'Утре';

  @override
  String get recordNowOnly => 'Снимете само сега';

  @override
  String recordNowAnd(String when) {
    return 'Снимете сега и $when';
  }

  @override
  String get recordNowAndLater => 'Снимете сега и идно емитување';

  @override
  String recordOnlyLater(String when) {
    return 'Снимете само $when';
  }

  @override
  String get recordLaterShowingOnly => 'Снимете само идно емитување';

  @override
  String get laterShowingOnlyRequested => 'Идното емитување ќе биде снимено.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Не можеше да се побара идното емитување, па ништо нема да се сними.';

  @override
  String get laterShowingRequested =>
      'Снимањето започна. Ќе се сними и идно емитување.';

  @override
  String get unableToRequestLaterShowing =>
      'Снимањето започна, но не можеше да се побара идно емитување.';

  @override
  String get siloCodeSignIn => 'Пријавете се со код';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Скенирајте го QR-кодот со вашиот телефон или одете на $address на кој било уред на кој сте пријавени и внесете го овој код:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Внесете го овој код во Silo на уред на кој сте пријавени:';

  @override
  String get siloCodeSignInOpened =>
      'Кодот е пронајден. Одобрете го пријавувањето на вашиот друг уред.';

  @override
  String get siloCodeSignInDenied => 'Ова пријавување е одбиено.';

  @override
  String get siloCodeSignInNewCode => 'Побарајте нов код';

  @override
  String get siloCodeSignInOff =>
      'Пријавувањето со код е исклучено на овој сервер.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Оваа сметка има привремена лозинка. Пријавете се еднаш со лозинката за да ја замените.';

  @override
  String get siloApproveSignIn => 'Одобрете пријавување';

  @override
  String get siloApproveSignInHint => 'Код прикажан на другиот уред';

  @override
  String get siloApproveSignInApprove => 'Одобри';

  @override
  String get siloApproveSignInDone => 'Одобрено. Другиот уред се пријавува.';

  @override
  String get siloApproveSignInNoRequest =>
      'Нема пријавување што чека со тој код. Проверете го или побарајте нов код на другиот уред.';

  @override
  String get siloNativeOfferTitle => 'Да се поврзете директно со Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Оваа адреса е Jellyfin-компатибилната услуга на $serverName. Moonfin може да се поврзе директно со Silo на $address, со функциите на самиот Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Користете Silo';

  @override
  String get siloNativeOfferKeep => 'Задржете Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Овој сервер на Silo бара понова верзија на Moonfin. Ажурирајте го Moonfin за да го користите.';

  @override
  String get siloServerUpdateRequired =>
      'Овој сервер на Silo е престар за оваа верзија на Moonfin. Ажурирајте го Silo за да го користите.';

  @override
  String get siloTooManyAttempts =>
      'Премногу обиди. Обидете се повторно подоцна.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Премногу обиди. Обидете се повторно за $wait.';
  }

  @override
  String get siloServerBusy =>
      'Серверот е зафатен или уште се стартува. Обидете се повторно подоцна.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Серверот е зафатен или уште се стартува. Обидете се повторно за $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунди',
      one: '$count секунда',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минути',
      one: '$count минута',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Репродукцијата не е достапна на овој сервер на Silo.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Овој сервер на Silo бара понова верзија на Moonfin за репродукција.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Репродукцијата беше прекината на серверот на Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Репродукцијата беше прекината на серверот Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN за $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Отклучете';

  @override
  String get siloPinRemember => 'Запомнете го PIN-кодот на овој уред';

  @override
  String get siloPinWrong => 'Внесениот PIN не е точен.';

  @override
  String get siloPinLocked =>
      'Премногу погрешни PIN-кодови. Обидете се повторно подоцна.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Премногу погрешни PIN-кодови. Обидете се повторно за $wait.';
  }

  @override
  String get siloPinFailed =>
      'PIN-кодот не можеше да се провери. Обидете се повторно.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трејлери',
      one: '$count трејлер',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Трејлер $number';
  }

  @override
  String get subtitled => 'Со титлови';

  @override
  String get rommAccount => 'Сметка на RomM';

  @override
  String get rommAccountIntro =>
      'Поврзете ја вашата сметка на RomM за да играте од сопствената библиотека на RomM и да ги чувате зачуваните игри во RomM.';

  @override
  String get rommLinkAccount => 'Поврзете сметка на RomM';

  @override
  String get rommLinkInstructions =>
      'Пријавете се на RomM и внесете го овој код за да ја поврзете вашата сметка.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Скенирајте го QR-кодот со вашиот телефон или одете на $url';
  }

  @override
  String get rommOpen => 'Отворете RomM';

  @override
  String get rommWaitingForApproval =>
      'Се чека да го одобрите кодот во RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Поврзано како $username';
  }

  @override
  String get rommLinked => 'Вашата сметка на RomM е поврзана.';

  @override
  String get rommUnlinkNote =>
      'Со прекинувањето на врската, Moonfin престанува да го користи вашиот клуч за RomM. Клучот останува во RomM сè додека не го отстраните од вашите API-токени таму.';

  @override
  String get rommUnlink => 'Прекинете врска';

  @override
  String get rommLinkExpired =>
      'Кодот истече пред да биде одобрен. Поврзете се повторно за да добиете нов.';

  @override
  String get rommLinkDenied => 'Поврзувањето беше одбиено во RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin не можеше да се поврзе со RomM. Обидете се повторно за кратко.';

  @override
  String get rommNotAvailable => 'Овој сервер нема библиотека на RomM.';

  @override
  String get rommAccountLoadFailed =>
      'Не можеше да се вчита вашата сметка на RomM.';

  @override
  String get reviews => 'Рецензии';

  @override
  String get detailSectionReviews => 'Рецензии';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рецензии',
      one: '$count рецензија',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Прочитајте на TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Преку адреса или со сметка на Plex или Emby Connect';

  @override
  String get addServerChooseHow => 'Изберете како сакате да се поврзете.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby или Silo во вашата мрежа или онлајн';

  @override
  String get addServerPlexChoice =>
      'Користете ја вашата Plex сметка за да ги пронајдете нејзините сервери';

  @override
  String get addServerAddressHelp =>
      'Истата адреса што би ја отвориле во прелистувач, вклучувајќи го и портот.';

  @override
  String get addServerDetectNote =>
      'Работи со Jellyfin, Emby и Silo. Адреса на Plex го отвора пријавувањето на Plex.';

  @override
  String addServerChecking(String address) {
    return 'Се проверува $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Проверете ги адресата и портата, како и дали серверот работи.';

  @override
  String get addServerFound => 'Пронајден е сервер';

  @override
  String get addServerFoundNote =>
      'Продолжете за да изберете кој се пријавува.';

  @override
  String get addServerUseDifferentAddress => 'Користете друга адреса';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count изведувачи',
      one: '$count изведувач',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count песни',
      one: '$count песна',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count плејлисти',
      one: '$count плејлиста',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пуштања',
      one: '$count пуштање',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Сите изведувачи';

  @override
  String get libraryZToA => 'Z до A';

  @override
  String get musicSortYear => 'Година';

  @override
  String get musicFilter => 'Филтер';

  @override
  String get musicGenreFilterTitle => 'Филтрирајте по жанр';

  @override
  String get openAlbum => 'Отворете албум';

  @override
  String get openPlaylist => 'Отворете плејлиста';

  @override
  String get allSongsAToZ => 'Сите песни од А до Ш';

  @override
  String get musicMix => 'Микс';

  @override
  String get musicMixEverything => 'Сѐ';

  @override
  String get musicMixEverythingSubtitle => '300 песни по случаен редослед';

  @override
  String get mostPlayed => 'Најслушани';

  @override
  String get musicMixMostPlayedSubtitle => 'Вашите топ 100';

  @override
  String get musicMixFreshArrivals => 'Свежи новитети';

  @override
  String get musicMixFreshArrivalsSubtitle => 'Најновите 100 песни';

  @override
  String get musicMixRediscover => 'Откријте повторно';

  @override
  String get musicMixRediscoverSubtitle =>
      'Омилени што не сте ги пуштиле неодамна';

  @override
  String get musicSortMostAlbums => 'Најмногу албуми';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Книга $index од $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count омилени ставки',
      one: '$count омилена ставка',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z до A';

  @override
  String get bookSortMostTitles => 'Најмногу наслови';

  @override
  String get bookSurpriseMe => 'Изненадете ме';

  @override
  String get bookShuffleAudiobooks => 'Измешајте аудиокниги';

  @override
  String get bookStartReading => 'Започнете со читање';

  @override
  String get bookOtherBooks => 'Други книги';

  @override
  String get bookDiscoverSearchBooks => 'Пребарајте на Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Пребарајте на LibriVox';

  @override
  String get bookDiscoverFeatured => 'Истакнато';

  @override
  String get bookReaderControlsAutoHide => 'Контролите се кријат автоматски';

  @override
  String get bookReaderControlsStayVisible => 'Контролите остануваат видливи';

  @override
  String get settingsLivePreview => 'Преглед во живо';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Се прикажува на прегледот за $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Не се прикажува во прегледот';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Албуми, Изведувачи и Аудио плејлисти се исклучени. За да прикажете некој ред, одете во Редови, отворете $group под $disabled и вклучете го.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'За да ги гледате Албуми, Изведувачи или Аудио плејлисти на Почетна, прво вклучете $setting. Потоа одете во Редови, отворете $group под $disabled и вклучете некој ред.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Редот „Колекции“ е исклучен. За да го прикажете, одете во „Редови“, отворете $group под $disabled и вклучете го.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'За да го видите редот „Колекции“ на „Почетна“, прво вклучете ја поставката $setting. Потоа одете во „Редови“, отворете $group под $disabled и вклучете го.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Детскиот режим ги крие овие редови од Почетна, па овие поставки не ја менуваат.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Вклучете ред во Редови, под $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Вклучете ја поставката $setting, па вклучете ред во Редови';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Детскиот режим го крие ова од Почетна';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Нема музика за прикажување, па „Почетна“ ги изостава овие редови.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Нема што да се прикаже во овие редови, па Почетна ги изоставува.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Нема колекции за прикажување, па „Почетна“ го изостава овој ред.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Ова ги менува само редовите за поединечна колекција додадена во „Редови“. Редот „Колекции“ изгледа исто.';

  @override
  String get settingsPreviewSaved => 'Зачувана';

  @override
  String get smartSearch => 'Паметно пребарување';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Паметно пребарување на $seerr';
  }

  @override
  String get calendar => 'Календар';

  @override
  String get showCalendarButton => 'Прикажете копче за календар';

  @override
  String get showCalendarButtonSubtitle =>
      'Прикажете го календарот со претстојни епизоди и филмови во лентата за навигација';

  @override
  String get calendarFullCalendar => 'Целосен календар';

  @override
  String get calendarUpcoming => 'Претстојни';

  @override
  String get calendarRecentlyAired => 'Неодамна емитувани';

  @override
  String get calendarRemindMe => 'Потсетете ме';

  @override
  String get calendarReminderSet => 'Потсетникот е поставен';

  @override
  String get calendarReminderFailed => 'Потсетникот не можеше да се зачува';

  @override
  String get calendarReadyToWatch => 'Подготвени за гледање';

  @override
  String get calendarComingUpThisWeek => 'Претстои оваа недела';

  @override
  String get calendarNothingUpcoming => 'Нема ништо наскоро';

  @override
  String get calendarNothingRecent => 'Ништо не е емитувано неодамна';

  @override
  String get calendarEmptyDay => 'Нема ништо на овој ден';

  @override
  String get calendarStartsIn => 'Започнува за';

  @override
  String get calendarUnitDays => 'дена';

  @override
  String get calendarUnitHours => 'ч';

  @override
  String get calendarUnitMinutes => 'мин';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day во $time';
  }

  @override
  String get calendarAllDay => 'Цел ден';

  @override
  String get calendarBadgeSeriesPremiere => 'Премиера на серијата';

  @override
  String get calendarBadgeSeasonPremiere => 'Нова сезона';

  @override
  String get calendarBadgeSeasonFinale => 'Финале';

  @override
  String get calendarBadgeMidseasonFinale => 'Финале на полусезона';

  @override
  String get calendarBadgeSeriesFinale => 'Финале на серијата';

  @override
  String get calendarBadgeNew => 'НОВО';

  @override
  String get calendarStatusInLibrary => 'Во библиотека';

  @override
  String get calendarNotMonitored => 'Не се следи';

  @override
  String get calendarMovieDetails => 'Детали за филмот';

  @override
  String get calendarProblemAdminsOnly =>
      'Календарот е ограничен само на администратори на овој сервер.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Администратор треба да се пријави на Seerr во Moonfin пред да може да се вчита календарот.';

  @override
  String get calendarProblemNotConfigured =>
      'Сѐ уште не е поврзан сервер на Sonarr или Radarr.';

  @override
  String get calendarProblemFailed => 'Не можеше да се вчита календарот.';

  @override
  String get calendarSettingsSubtitle => 'Стил, филтри и дејства за календарот';

  @override
  String get calendarSettingsView => 'Прикажи';

  @override
  String get calendarSettingsStyle => 'Стил на календарот';

  @override
  String get calendarSettingsStyleDescription =>
      'Што отвора копчето Календар. Целиот месец е достапен со едно копче во двете опции.';

  @override
  String get calendarSettingsStyleAgenda => 'Агенда';

  @override
  String get calendarSettingsStyleCountdown => 'Одбројување';

  @override
  String get calendarSettingsWeekStart => 'Прв ден во неделата';

  @override
  String get calendarSettingsWhatShows => 'Што се прикажува';

  @override
  String get calendarSettingsScope => 'Приказ';

  @override
  String get calendarSettingsScopeDescription =>
      '„Мои серии“ ги прикажува сериите што сте ги означиле како омилени или сте почнале да ги гледате';

  @override
  String get calendarSettingsScopeEverything => 'Сѐ';

  @override
  String get calendarSettingsScopeMyShows => 'Мои серии';

  @override
  String get calendarSettingsUnmonitored => 'Вклучете ги неследените';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Ги прикажува и епизодите и филмовите за кои не е поставено преземање во Sonarr и Radarr';

  @override
  String get calendarSettingsSpecials => 'Специјални';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Епизоди од сезона 0, како додатоци и празнични специјали';

  @override
  String get calendarSettingsBadges => 'Ознаки за премиери и финалиња';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Означете премиери, финалиња и нови сезони';

  @override
  String get calendarSettingsColorBy => 'Боја според';

  @override
  String get calendarSettingsColorByDescription =>
      'Типот ги разликува епизодите од филмовите. Статусот покажува што е во вашата библиотека, што следува или што недостига.';

  @override
  String get calendarSettingsColorByType => 'Тип';

  @override
  String get calendarSettingsImageType => 'Слика на картичката';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Сликата на редовите за одбројување';

  @override
  String get calendarSettingsSpoilerSafe => 'Без спојлери';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Скријте ги насловите и кадрите на епизодите за сериите кај кои заостанувате';

  @override
  String get calendarSettingsActions => 'Акции';

  @override
  String get calendarSettingsSelectAction => 'Избор на ставка';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Што прави OK или допир врз содржина што е веќе во вашата библиотека';

  @override
  String get calendarSettingsSelectDetails => 'Отворете детали';

  @override
  String get calendarSettingsSelectPlay => 'Пуштете кога е во библиотеката';

  @override
  String get calendarSettingsRequestButton => 'Копче за барање';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Прикажете го копчето за барање на Seerr кај филмовите и сезоните што недостигаат';

  @override
  String get calendarSettingsReminders => 'Потсетници';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Прикажете го копчето „Потсетете ме“, кое испраќа известување кога некој наслов ќе пристигне во вашата библиотека';

  @override
  String get calendarRowSeeAll => 'Картичка „Видете ги сите“';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Завршете ги редовите за претстојни содржини со картичка што го отвора календарот';

  @override
  String get showNextAirDate => 'Датум на следното емитување на крајот';

  @override
  String get showNextAirDateSubtitle =>
      'Кога следната епизода сѐ уште не е во вашата библиотека, картичката на крајот од епизодата прикажува кога се емитува';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'Го отклучивте After Hours';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Уште $count притиснувања',
      one: 'Уште $count притиснување',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Уште $count допира',
      one: 'Уште $count допир',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Пушти';

  @override
  String get afterHoursLeaderboards => 'Ранг-листи';

  @override
  String get afterHoursTop3 => 'Топ 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Резултати од $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Резултати на овој уред';

  @override
  String get afterHoursGameOver => 'Крај на играта';

  @override
  String afterHoursNewRank(int rank) {
    return 'Ново #$rank место на ранг-листата';
  }

  @override
  String get afterHoursPlayAgain => 'Играјте повторно';

  @override
  String get afterHoursBackToArcade => 'Назад во аркадата';

  @override
  String get afterHoursArcade => 'Аркада';

  @override
  String get afterHoursLandscapeNote => 'Се врти хоризонтално додека играте';

  @override
  String get afterHoursTouch => 'Допир';

  @override
  String get afterHoursNewTag => 'НОВО';

  @override
  String get afterHoursNoScores => 'Засега нема резултати';

  @override
  String get afterHoursPerfect => 'СОВРШЕНО';

  @override
  String get afterHoursBoxSet => 'КОМПЛЕТ';

  @override
  String get afterHoursBufferRun => 'Бафер-трка';

  @override
  String get afterHoursBufferRunGenre =>
      'Бесконечна трка со промена на гравитацијата';

  @override
  String get afterHoursBufferRunPitch =>
      'Тркачот од екранот за вчитување конечно има каде да оди. Двоен скок и гравитацијата го превртува на таванот.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK скока, пак во воздух се превртува. Долу лизга. На таванот Горе и Долу се менуваат.';

  @override
  String get afterHoursBufferRunTouch =>
      'Допрете за скок и пак во воздух за превртување. Повлечете кон вашата страна за лизгање.';

  @override
  String get afterHoursFastForward => 'Брзо премотување';

  @override
  String get afterHoursFastForwardGenre => 'Трка во три ленти';

  @override
  String get afterHoursFastForwardPitch =>
      'Спринт низ три премини во фоајето. Прескокнете ги ниските препреки и запомнете — количките со пуканки не се тргаат за никого.';

  @override
  String get afterHoursFastForwardRemote =>
      'Горе и Долу менуваат ленти. OK скока.';

  @override
  String get afterHoursFastForwardTouch =>
      'Повлечете нагоре или надолу за промена на лента. Допрете за скок.';

  @override
  String get afterHoursCableCrawl => 'Кабел-лавиринт';

  @override
  String get afterHoursCableCrawlGenre => 'Провлекување по мрежа';

  @override
  String get afterHoursCableCrawlPitch =>
      'Управувајте со HDMI-кабел зад ТВ-комодата и приклучете го на сигналот. Секоја црта го продолжува.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Стрелките вртат. Кабелот никогаш не запира.';

  @override
  String get afterHoursCableCrawlTouch => 'Повлечете за да свртите.';

  @override
  String get afterHoursCaseStack => 'Кула од кутии';

  @override
  String get afterHoursCaseStackGenre => 'Редење со едно копче';

  @override
  String get afterHoursCaseStackPitch =>
      'Изградете кула висока колку полица од Blu-ray кутии, секоја со наслов од вашата библиотека. Сè што штрчи преку работ се отсекува, па спуштајте ги прецизно.';

  @override
  String get afterHoursCaseStackRemote => 'OK ја спушта кутијата.';

  @override
  String get afterHoursCaseStackTouch => 'Допрете каде било за да спуштите.';

  @override
  String get afterHoursPixelPurge => 'Чистење пиксели';

  @override
  String get afterHoursPixelPurgeGenre => 'Кршење блокови со палка';

  @override
  String get afterHoursPixelPurgePitch =>
      'Лошото кодирање ја наполни сликата со коцкести артефакти, кои се спуштаат по малку секоја секунда. Одбивајте го копчето за пуштање од лентата за премотување за да ги исчистите пред да стигнат до неа.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Лево и Десно ја лизгаат лентата. Топчето се лансира само.';

  @override
  String get afterHoursPixelPurgeTouch => 'Влечете за да ја лизгате лентата.';

  @override
  String get afterHoursHowToPlay => 'Како се игра';

  @override
  String get afterHoursStart => 'Почеток';

  @override
  String get afterHoursBackToGame => 'Назад во играта';

  @override
  String get afterHoursEnemies => 'Непријатели';

  @override
  String get afterHoursObstacles => 'Препреки';

  @override
  String get afterHoursPowerups => 'Засилувања';

  @override
  String get afterHoursCastShieldLine => 'Штит што издржува еден удар.';

  @override
  String get afterHoursCastPointsLine => 'По 25 поени.';

  @override
  String get afterHoursCastLagBat => 'Лаг-лилјак';

  @override
  String get afterHoursCastLagBatLine =>
      'Се спушта во висина на главата. Лизнете под него.';

  @override
  String get afterHoursCastGremlin => 'Шум-гремлин';

  @override
  String get afterHoursCastGremlinLine =>
      'Скока по подот или таванот кон вас. Прескокнете го.';

  @override
  String get afterHoursCastCable => 'Намотан кабел';

  @override
  String get afterHoursCastCableLine =>
      'Ниско на подот или таванот. Прескокнете го.';

  @override
  String get afterHoursCastBanner => 'Бафер-банер';

  @override
  String get afterHoursCastBannerLine =>
      'Лизнете под знакот. Столбот е ѕид од другата страна.';

  @override
  String get afterHoursCastSkipIntro => 'Прескокнете вовед';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Три секунди јуриш што урива секоја пречка.';

  @override
  String get afterHoursCastPopcorn => 'Пуканки';

  @override
  String get afterHoursCastRollingReel => 'Откачена ролна';

  @override
  String get afterHoursCastRollingReelLine =>
      'Се тркала по патеката побрзо од вас. Прескокнете ја.';

  @override
  String get afterHoursCastUsher => 'Разводник';

  @override
  String get afterHoursCastUsherLine =>
      'Оди кон вас и еднаш ја менува патеката.';

  @override
  String get afterHoursCastVelvetRope => 'Кадифено јаже';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Ниско. Прескокнете го или сменете патека.';

  @override
  String get afterHoursCastPopcornCart => 'Количка за пуканки';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Превисока за прескокнување. Сменете патека.';

  @override
  String get afterHoursCastFrontRowPass => 'Пропусница за прв ред';

  @override
  String get afterHoursCastMagnet => 'Магнет';

  @override
  String get afterHoursCastMagnetLine =>
      'Привлекува билети од секоја патека осум секунди.';

  @override
  String get afterHoursCastTicket => 'Билет';

  @override
  String get afterHoursCastBug => 'Бубачка-пречка';

  @override
  String get afterHoursCastBugLine => 'Талка по случаен пат.';

  @override
  String get afterHoursCastTangle => 'Заплеткан кабел';

  @override
  String get afterHoursCastTangleLine => 'Бавно го брка вашиот приклучок.';

  @override
  String get afterHoursCastStatic => 'Статичен';

  @override
  String get afterHoursCastStaticLine =>
      'Мртво поле. По едно на секој трет сигнал.';

  @override
  String get afterHoursCastBrick => 'Блок за напојување';

  @override
  String get afterHoursCastBrickLine => 'Блок 2×2 на секој петти сигнал.';

  @override
  String get afterHoursCastGhost => 'Дух';

  @override
  String get afterHoursCastGhostLine =>
      'Пет секунди минувате низ сѐ освен работ.';

  @override
  String get afterHoursCastSnip => 'Сечење';

  @override
  String get afterHoursCastSnipLine =>
      'Го сече кабелот на половина за бонус поени.';

  @override
  String get afterHoursCastSignal => 'Сигнал';

  @override
  String get afterHoursCastSignalLine => 'Поени и уште два сегмента.';

  @override
  String get afterHoursCastShelfCat => 'Мачка на полица';

  @override
  String get afterHoursCastShelfCatLine =>
      'Ја удира кутијата што доаѓа и таа се лизга побрзо.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray кутија';

  @override
  String get afterHoursCastBluCaseLine =>
      'Наслов од вашата библиотека. Делот што штрчи се сече.';

  @override
  String get afterHoursCastSteelbook => 'Метална кутија';

  @override
  String get afterHoursCastSteelbookLine =>
      'Секоја десетта кутија. Се лизга многу побрзо.';

  @override
  String get afterHoursCastPerfect => 'Совршено спуштање';

  @override
  String get afterHoursCastPerfectLine =>
      'Спуштете ја точно и купот станува малку поширок.';

  @override
  String get afterHoursCastBoxSet => 'Комплет дискови';

  @override
  String get afterHoursCastBoxSetLine =>
      'Три совршени спуштања по ред многу го шират купот.';

  @override
  String get afterHoursCastDeadPixel => 'Мртов пиксел';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Паѓа од исчистени блокови. Фаќањето го смалува лизгачот.';

  @override
  String get afterHoursCastMacroblock => 'Макроблок';

  @override
  String get afterHoursCastMacroblockLine => 'Се отстранува со еден удар.';

  @override
  String get afterHoursCastKeyframe => 'Клучен кадар';

  @override
  String get afterHoursCastKeyframeLine =>
      'Издржува три удара и испушта засилување.';

  @override
  String get afterHoursCastHdrLine => 'Двојно поширок лизгач осум секунди.';

  @override
  String get afterHoursCastBufferNet => 'Бафер';

  @override
  String get afterHoursCastBufferNetLine =>
      'Мрежа под лизгачот што спасува едно промашување.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Допрете за скок, пак во воздух за превртување. Повлечете кон вашата страна за лизгање.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Лево и Десно го движат лизгачот.';

  @override
  String get remoteMediaNotificationTitle =>
      'Известување за далечинска репродукција';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Прикажете системски контроли за медиуми кога гледате на друг уред';

  @override
  String get remoteActivityWatching => 'Се гледа на Moonfin';

  @override
  String get remoteActivityListening => 'Се слуша на Moonfin';

  @override
  String get clickpadSeeking => 'Дозволете премотување со Clickpad';

  @override
  String get clickpadSeekingDescription =>
      'Кога Лево, Десно и повлекувањата на допирната површина можат да премотуваат. Во спротивно, првиот потег ги прикажува контролите.';

  @override
  String get clickpadSeekingControlsVisible => 'Кога контролите се прикажани';

  @override
  String get clickpadSeekingPausedOnly => 'Само додека е паузирано';

  @override
  String get topNavbarStyle => 'Стил на горната лента';

  @override
  String get topNavbarStyleClassic => 'Класичен';

  @override
  String get topNavbarStyleTabline => 'Подвлечени јазичиња';

  @override
  String get topNavbarStyleAtlas => 'Атлас';

  @override
  String get topNavbarStyleClassicHint => 'Стандардната лента';

  @override
  String get topNavbarStyleTablineHint =>
      'Текстуални јазичиња со подвлечена линија, без рамка';

  @override
  String get topNavbarStyleAtlasHint =>
      'Јазичињата отвораат панел со кратенки и слики';

  @override
  String get sidebarStyle => 'Стил на страничната лента';

  @override
  String get sidebarStyleClassic => 'Класичен';

  @override
  String get sidebarStyleReel => 'Ролна';

  @override
  String get sidebarStyleMosaic => 'Мозаик';

  @override
  String get sidebarStyleClassicHint => 'Стандардната странична лента';

  @override
  String get sidebarStyleReelHint => 'Тркало што се врти низ дестинациите';

  @override
  String get sidebarStyleMosaicHint =>
      'Панел со плочки и слики од библиотеките';

  @override
  String navContinueIn(String section) {
    return 'Продолжете во $section';
  }

  @override
  String navFeatured(String title) {
    return 'Издвоено: $title';
  }

  @override
  String get navOpenMenu => 'Отворете мени';

  @override
  String get navReelSwipeHint =>
      'Повлечете за да свртите, допрете во средина за да отворите';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Бидејќи уживате во $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Бидејќи гледавте';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Бидејќи гледавте $title';
  }

  @override
  String get siloSectionForYou => 'За вас';

  @override
  String get siloSectionHiddenGems => 'Скриени бисери';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Високо оценети во вашата библиотека';

  @override
  String get siloSectionNextInYourSeries => 'Следно во вашите серии';

  @override
  String get siloSectionPickedFromYourHistory => 'Избрано од вашата историја';

  @override
  String get siloSectionPopularOnServer => 'Популарно на овој сервер';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Слични профили уживаа во ова';

  @override
  String get siloSectionRandomPicks => 'Случајни предлози';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Неодамна додадени аудиокниги';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Неодамна додадени е-книги';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Неодамна додадено во $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Неодамна додадена манга';

  @override
  String get siloSectionRecentlyAddedMovies => 'Неодамна додадени филмови';

  @override
  String get siloSectionRecentlyAddedTv => 'Неодамна додадени ТВ-содржини';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Неодамна објавени аудиокниги';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Неодамна објавени е-книги';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Неодамна објавени епизоди во $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Неодамна објавено во $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Неодамна објавена манга';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Неодамна објавени филмови';

  @override
  String get siloSectionRecommendedForYou => 'Препорачано за вас';

  @override
  String get siloSectionReturningShows => 'Серии што се враќаат';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Божикни класици';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Божикни комедии';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Семеен Божик';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Омилени за Божик';

  @override
  String get siloSectionSeasonalChristmasHallmark =>
      'Божиќ во стилот на Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Божикни романтични комедии';

  @override
  String get siloSectionSeasonalEasterFaith => 'Велигденски приказни';

  @override
  String get siloSectionSeasonalEasterFamily => 'Велигденски филмови';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Омилени за целото семејство';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Семејна филмска вечер';

  @override
  String get siloSectionSeasonalHalloweenAnimated =>
      'Анимирани за Ноќта на вештерките';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Семејна Ноќ на вештерките';

  @override
  String get siloSectionSeasonalHalloweenFavorites =>
      'Омилени за Ноќта на вештерките';

  @override
  String get siloSectionSeasonalHalloweenHorror =>
      'Хорор за Ноќта на вештерките';

  @override
  String get siloSectionSeasonalHalloweenTv => 'ТВ за Ноќта на вештерките';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Новогодишни филмови';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Саботни утрински цртани';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Омилени за саботно утро';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Саботни утра од 90-тите';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Ирски филм';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Ирска ТВ';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Летни блокбастери';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Класични летни филмови';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Летна носталгија';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Филмови за Денот на благодарноста';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Омилени за добро расположение';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Омилени за Свети Валентин';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Класични љубовни приказни';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Романтични драми';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Романтични комедии за Свети Валентин';

  @override
  String get siloSectionSeasonalPicks => 'Сезонски предлози';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Најдобро од $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Најдобри предлози денес';

  @override
  String get siloSectionTopRated => 'Највисоко оценети';

  @override
  String get siloSectionTopRatedMovies => 'Најдобро оценети филмови';

  @override
  String get siloSectionTopRatedTv => 'Најдобро оценети ТВ-серии';

  @override
  String get siloSectionTrendingOnServer => 'Во тренд на серверот';

  @override
  String get siloSectionTrendingThisWeek => 'Во тренд оваа недела';

  @override
  String get recordingsScopeMine => 'Мои';

  @override
  String get recordingsScopeEveryone => 'Сите';

  @override
  String get myRecordings => 'Мои снимки';

  @override
  String get myRecordingsEmpty =>
      'Снимките што ќе ги закажете ќе се појават тука.';

  @override
  String get addToMyRecordings => 'Додадете во Мои снимки';

  @override
  String get addedToMyRecordings => 'Додадено во Мои снимки';

  @override
  String get addSeriesToMyRecordings => 'Додадете ја серијата во Мои снимки';

  @override
  String ownerRecordingOne(String name) {
    return '$name го снима ова';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first и $second го снимаат ова';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Уште $count други корисници го снимаат ова',
      one: 'Уште $count друг корисник го снима ова',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name исто така го чека ова';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first и $second исто така го чекаат ова';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Уште $count други корисници исто така го чекаат ова',
      one: 'Уште $count друг корисник исто така го чека ова',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name исто така го има ова во Мои снимки. Откажувањето го запира за сите.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first и $second исто така го имаат ова во Мои снимки. Откажувањето го запира за сите.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Уште $count други корисници го имаат ова во Мои снимки. Откажувањето ќе го запре за сите.',
      one:
          'Уште $count друг корисник го има ова во Мои снимки. Откажувањето ќе го запре за сите.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name исто така го има ова во „Мои снимки“. Бришењето го отстранува за сите.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first и $second исто така го имаат ова во „Мои снимки“. Бришењето го отстранува за сите.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Уште $count други корисници го имаат ова во Мои снимки. Бришењето ќе го отстрани за сите.',
      one:
          'Уште $count друг корисник го има ова во Мои снимки. Бришењето ќе го отстрани за сите.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Задржи';

  @override
  String get sharedCancelForEveryone => 'Откажете за сите';

  @override
  String get sharedDeleteForEveryone => 'Избришете за сите';

  @override
  String get sharedSeriesChange =>
      'И други корисници ја снимаат оваа серија. Промените важат за сите.';

  @override
  String get sharedKeepAsIs => 'Задржете како што е';

  @override
  String get sharedChangeForEveryone => 'Променете за сите';

  @override
  String get showOriginalTitle => 'Прикажете оригинален наслов';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Прикажете го оригиналниот наслов на страниците со детали кога се разликува од локализираниот наслов';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Прикажете го оригиналниот наслов кај ставките во библиотеката кога се разликува од локализираниот наслов';

  @override
  String get originalTitleModeOff => 'Исклучено';

  @override
  String get originalTitleModeReplace => 'Прикажете оригинален наслов';

  @override
  String get originalTitleModeSubtitle => 'Прикажете како поднаслов';

  @override
  String get originalTitleModeParentheses => 'Прикажете во загради';

  @override
  String get readerLayoutSingle => 'Една страница';

  @override
  String get readerLayoutTwoPage => 'Две страници';

  @override
  String get readerLayoutVertical => 'Вертикално';

  @override
  String get readerRightToLeft => 'Оддесно налево (манга)';

  @override
  String get readerLeftToRight => 'Од лево кон десно';

  @override
  String get readerThumbnails => 'Сликички';

  @override
  String get readerHighlight => 'Означете';

  @override
  String get readerHighlightSaved => 'Ознаката е зачувана';

  @override
  String get readerTextSelected => 'Избран текст';

  @override
  String get readerSearchInDocument => 'Пребарајте во документот';

  @override
  String get readerContents => 'Содржина';

  @override
  String get readerHighlights => 'Истакнувања';

  @override
  String get readerNoHighlights => 'Сѐ уште нема истакнувања';

  @override
  String get readerSettings => 'Поставки за читање';

  @override
  String get readerThemeOriginal => 'Оригинален';

  @override
  String get readerThemePaper => 'Хартија';

  @override
  String get readerThemeQuiet => 'Тивка';

  @override
  String get readerThemeCalm => 'Мирно';

  @override
  String get readerThemeNight => 'Ноќ';

  @override
  String get readerFontSystem => 'Системски';

  @override
  String get readerFontSerif => 'Серифен';

  @override
  String get readerFontSans => 'Безсерифен';

  @override
  String get readerFontMono => 'Моно';

  @override
  String get readerJustify => 'Обострано порамнување';

  @override
  String get readerBold => 'Задебелено';

  @override
  String get readerScroll => 'Лизгање';

  @override
  String get readerInvertColors => 'Инвертирајте ги боите';

  @override
  String get readerMarkRead => 'Означете како прочитано';

  @override
  String get readerReload => 'Вчитајте повторно';

  @override
  String get readerFontBook => 'Книга';

  @override
  String get readerLinkFailed => 'Овој линк не можеше да се отвори';

  @override
  String get readerFitPage => 'Вклопете цела страница';

  @override
  String get readerFitWidth => 'Вклопете по ширина';

  @override
  String get readerFitHeight => 'Вклопете по висина';

  @override
  String get readerZoom => 'Зумирајте';

  @override
  String get readerReadNextIssue => 'Прочитајте го следниот број';

  @override
  String get readerPdfWrongPassword => 'Таа лозинка не го отвора овој PDF';

  @override
  String get shufflePickBadge => 'ПОМОГНЕТЕ МИ ДА ИЗБЕРАМ';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Прашање $current од $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current од $total';
  }

  @override
  String get shufflePickYourAnswers => 'ВАШИТЕ ОДГОВОРИ';

  @override
  String get shufflePickChange => 'Променете';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'ПРАШАЊЕ $number';
  }

  @override
  String get shufflePickTypeTitle => 'Филм или серија?';

  @override
  String get shufflePickTypeSub =>
      'Изберете едно или оставете да биде кое било.';

  @override
  String get shufflePickMovie => 'Филм';

  @override
  String get shufflePickShow => 'Серија';

  @override
  String get shufflePickEither => 'Кое било';

  @override
  String get shufflePickAnythingGoes => 'Сѐ доаѓа предвид';

  @override
  String get shufflePickMovieOrShow => 'Филм или серија';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString филма',
      one: '$countString филм',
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
      other: '$countString серии',
      one: '$countString серија',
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
      other: '$countString наслова',
      one: '$countString наслов',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Која библиотека?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Прикажани се само библиотеки со филмови.';

  @override
  String get shufflePickLibrarySubShows =>
      'Прикажани се само библиотеки со серии.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Прикажани се само библиотеки со филмови или серии.';

  @override
  String get shufflePickAllLibraries => 'Сите библиотеки';

  @override
  String get shufflePickGenreTitle => 'Имате ли некој жанр на ум?';

  @override
  String get shufflePickGenreSub => 'Изберете еден или оставете отворено.';

  @override
  String get shufflePickAnyGenre => 'Кој било жанр';

  @override
  String get shufflePickTimeTitle => 'Колку време имате?';

  @override
  String get shufflePickTimeSub => 'Ќе избереме само филмови што одговараат.';

  @override
  String get shufflePickTimeShort => 'Под 90 минути';

  @override
  String get shufflePickTimeShortHint => 'Нешто кратко';

  @override
  String get shufflePickTimeNormal => 'Околу 2 часа';

  @override
  String get shufflePickTimeNormalHint => 'Обична филмска вечер';

  @override
  String get shufflePickTimeLong => 'Епски филм';

  @override
  String get shufflePickTimeLongHint => 'И долгите се добредојдени';

  @override
  String get shufflePickDoesntMatter => 'Не е важно';

  @override
  String get shufflePickAnyLength => 'Кое било времетраење';

  @override
  String get shufflePickSeenTitle => 'Сте го гледале порано?';

  @override
  String get shufflePickSeenSub =>
      'Изберете нови наслови или вратете се на стар омилен.';

  @override
  String get shufflePickSomethingNew => 'Нешто ново';

  @override
  String get shufflePickSomethingNewHint => 'Го немам гледано';

  @override
  String get shufflePickRewatch => 'Повторно гледање';

  @override
  String get shufflePickRewatchHint => 'Стар омилен наслов';

  @override
  String get shufflePickSeenOrNot => 'Изгледано или не';

  @override
  String get shufflePickProgressTitle =>
      'Нешто ново или да продолжите со гледање?';

  @override
  String get shufflePickProgressSub =>
      'Започнете нова серија или продолжете со некоја започната.';

  @override
  String get shufflePickStartNew => 'Започнете нешто ново';

  @override
  String get shufflePickStartNewHint => 'Серии што не сте ги започнале';

  @override
  String get shufflePickKeepWatching => 'Продолжете со гледање';

  @override
  String get shufflePickKeepWatchingHint => 'Продолжете каде што застанавте';

  @override
  String get shufflePickNewOrStarted => 'Ново или започнато';

  @override
  String get shufflePickSurprise => 'Изненадете ме';

  @override
  String get shufflePickPicked => 'ИЗБРАНО ЗА ВАС';

  @override
  String get shufflePickClosest => 'НАЈБЛИСКО СОВПАЃАЊЕ';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ништо не се совпадна со сите одговори, па овој избор ги игнорира вашите одговори за $answers.',
      one:
          'Ништо не се совпадна со сите одговори, па овој избор ги игнорира вашите одговори за $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'веќе гледано';

  @override
  String get shufflePickRelaxProgress => 'ново или започнато';

  @override
  String get shufflePickRelaxTime => 'времетраење';

  @override
  String get shufflePickRelaxGenre => 'жанр';

  @override
  String get shufflePickRelaxLibrary => 'библиотека';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first и $second';
  }

  @override
  String get shufflePickMoreInfo => 'Повеќе информации';

  @override
  String get shufflePickNotThisOne => 'Не овој';

  @override
  String get shufflePickShuffleAgain => 'Измешајте повторно';

  @override
  String get shufflePickStartOver => 'Почнете одново';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Избор $current од $totalString совпаѓања',
      one: 'Избор $current од $totalString совпаѓање',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ИСТО ТАКА ОДГОВАРААТ';

  @override
  String get shufflePickInProgress => 'Во тек';

  @override
  String get shufflePickNothing => 'Нема од што да се избере';

  @override
  String get shufflePickLoadFailed => 'Не можеше да се вчита од серверот.';

  @override
  String get subtitleSyncTitle => 'Синхронизација со аудиото';

  @override
  String get subtitleSyncAction => 'Синхронизирајте';

  @override
  String get subtitleSyncReset => 'Ресетирајте тајминг';

  @override
  String get subtitleSyncOriginalTiming => 'Оригинален тајминг';

  @override
  String get subtitleSyncHint =>
      'Серверот го слуша аудиото и ги поместува титловите за да се усогласат. Кај подолги видеа ова може да потрае неколку минути.';

  @override
  String get subtitleSyncQueued => 'Се чека серверот';

  @override
  String get subtitleSyncAnalyzing => 'Се анализира аудиото';

  @override
  String get subtitleSyncMatching => 'Се усогласуваат титловите';

  @override
  String get subtitleSyncAlreadySynced =>
      'Титловите веќе се усогласени со аудиото.';

  @override
  String get subtitleSyncNoMatch =>
      'Овие титлови не се усогласени со аудиото. Веројатно се за друго издание.';

  @override
  String get subtitleSyncNoAudio =>
      'Серверот не може да го прочита аудиото на ова видео.';

  @override
  String get subtitleSyncUnavailable =>
      'Серверот моментално не може да ги синхронизира титловите. Обидете се повторно подоцна.';

  @override
  String get subtitleSyncChanged =>
      'Титловите се променија додека се синхронизираа. Обидете се повторно.';

  @override
  String get subtitleSyncFailed => 'Титловите не можеа да се синхронизираат.';

  @override
  String get subtitleSyncResetDone => 'Оригиналниот тајминг е вратен.';

  @override
  String get subtitleSyncError =>
      'Не можеше да се воспостави врска со синхронизацијата на титлови на серверот.';

  @override
  String get subtitleSyncForbidden =>
      'Оваа сметка не може да синхронизира титлови.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Синхронизирано ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Серверот сѐ уште синхронизира. Новото временско усогласување ќе се прикаже следниот пат кога ќе се вчитаат титловите.';

  @override
  String get favoriteMoviesRow => 'Омилени филмови';

  @override
  String get favoriteSeriesRow => 'Омилени серии';

  @override
  String get favoriteEpisodesRow => 'Омилени епизоди';

  @override
  String get favoritePeopleRow => 'Омилени личности';

  @override
  String get favoriteArtistsRow => 'Омилени изведувачи';

  @override
  String get favoriteMusicVideosRow => 'Омилени музички спотови';

  @override
  String get favoriteAlbumsRow => 'Омилени албуми';

  @override
  String get favoriteSongsRow => 'Омилени песни';

  @override
  String get imdbListsTitle => 'Листи на IMDb';

  @override
  String get imdbListsSubtitle => 'Подредете ги редовите со топ-листи на IMDb.';

  @override
  String get tmdbListsTitle => 'TMDB листи';

  @override
  String get tmdbListsSubtitle => 'Подредете ги редовите со топ-листи на TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'За да ја користите оваа функција, мора да се конфигурира API-клуч за TMDB во поставките на Moonbase.';

  @override
  String get seerrRowsTitle => 'Редови од Seerr';

  @override
  String get seerrRowsSubtitle =>
      'Конфигурирајте ги редовите за откривање од Seerr.';

  @override
  String get customRowsTitle => 'Приспособени редови';

  @override
  String get customRowsSubtitle =>
      'НАПРЕДНО: Конфигурирајте приспособени редови на почетната страница од различни извори.';

  @override
  String get mediaTypeBadgesTitle => 'Значки за тип на медиум';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Прикажува ознаки ФИЛМ / СЕРИЈА на картичките од надворешните редови на почетната страница';

  @override
  String get refreshCustomRowsTitle => 'Освежете ги приспособените редови';

  @override
  String get refreshCustomRowsSubtitle =>
      'Принудно ажурирајте го целиот кеш на приспособените редови.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'Освежување на приспособените редови';

  @override
  String get refreshCustomRowsProgressBody =>
      'Се освежуваат вашите приспособени редови и се ажурира нивниот кеш...';

  @override
  String get refreshCustomRowsDone => 'Вашите приспособени редови се освежени.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Не успеа освежувањето на приспособените редови: $detail';
  }

  @override
  String get rewatchRowTitle => 'Повторно гледање';

  @override
  String get displayRewatchRow => 'Прикажете ред за повторно гледање';

  @override
  String get displayRewatchRowSubtitle =>
      'Прикажете ред за повторно гледање во секциите на Почетна.';

  @override
  String get rewatchSortDescription =>
      'Изберете начин на подредување за изгледаните содржини';

  @override
  String get rewatchSortRecentlyWatched => 'Неодамна изгледано';

  @override
  String get rewatchSortRandom => 'Случаен избор';

  @override
  String get rewatchIncludeMovies => 'Вклучете филмови';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Прикажувајте изгледани филмови во редот за повторно гледање';

  @override
  String get rewatchIncludeShows => 'Вклучете серии';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Прикажувајте изгледани серии во редот за повторно гледање';

  @override
  String get rewatchIncludeCollections => 'Вклучете колекции';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Прикажувајте изгледани колекции во редот за повторно гледање';

  @override
  String get homeRowKindCollections => 'Ред за колекции';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Ред за колекции од $server';
  }

  @override
  String get homeRowKindGenres => 'Ред со жанрови';

  @override
  String get homeRowKindPlaylists => 'Ред со плејлисти';

  @override
  String get homeRowKindAudio => 'Аудио-ред';

  @override
  String get stillWatchingPromptDescription =>
      'Прашува дали да продолжите со гледање по X последователни епизоди.';

  @override
  String get audioRedetectTitle =>
      'Повторно детектирајте и применете ги препорачаните';

  @override
  String get audioRedetectSubtitle =>
      'Повторно извршете аудио-детекција и вратете ги препорачаните поставки.';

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
