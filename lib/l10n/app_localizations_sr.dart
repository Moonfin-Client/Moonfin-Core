// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Филер';

  @override
  String get animeMarkerMixed => 'Мешовито';

  @override
  String get animeMarkerAnimeCanon => 'Аниме канон';

  @override
  String get animeMarkerMangaCanon => 'Манга канон';

  @override
  String get animeMarkerSubbed => 'С титловима';

  @override
  String get animeMarkerDubbed => 'Синхронизовано';

  @override
  String get animeMarkerSubbedAndDubbed => 'С титловима/синхронизовано';

  @override
  String get animeMarkerSubbedShort => 'Саб';

  @override
  String get animeMarkerDubbedShort => 'Даб';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Саб/Даб';

  @override
  String get animeMarkerPending => 'На чекању';

  @override
  String get animeMarkerRecap => 'Резиме';

  @override
  String get interfaceLanguage => 'Језик интерфејса';

  @override
  String get systemLanguageDefault => 'Подразумевани језик система';

  @override
  String get signIn => 'Пријава';

  @override
  String get signingIn => 'Пријављивање...';

  @override
  String get empty => 'Празно';

  @override
  String connectingToServer(String serverName) {
    return 'Повезивање са сервером $serverName';
  }

  @override
  String get quickConnect => 'Брзо повезивање';

  @override
  String get password => 'Лозинка';

  @override
  String get username => 'Корисничко име';

  @override
  String get email => 'Имејл';

  @override
  String get quickConnectInstruction =>
      'Унесите овај код на веб-контролној табли свог сервера:';

  @override
  String get quickConnectScanHint =>
      'Или скенирајте ово телефоном који је пријављен на ваш сервер';

  @override
  String get quickConnectTapOrScanHint =>
      'Додирните да бисте одобрили у прегледачу или скенирајте ово другим уређајем';

  @override
  String get timesUpTitle => 'Време је истекло';

  @override
  String get timesUpMessage => 'Овај налог тренутно није доступан.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Налог корисника $name тренутно није доступан.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Поново доступно за $minutes минута',
      few: 'Поново доступно за $minutes минута',
      one: 'Поново доступно за $minutes минут',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Биће вам поново доступан за коришћење данас у $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Биће вам поново доступан за коришћење сутра у $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Биће вам поново доступно за коришћење $day у $time.';
  }

  @override
  String get waitingForAuthorization => 'Чекање на ауторизацију...';

  @override
  String get back => 'Назад';

  @override
  String get serverUnavailable => 'Сервер није доступан';

  @override
  String get loginFailed => 'Пријава није успела';

  @override
  String get loginForbidden =>
      'Овим налогом тренутно не можете да се пријавите. Могуће је да пријављивање није дозвољено у ово време, да је налог закључан или да је онемогућен. Покушајте поново касније или затражите помоћ од администратора.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Брзо повезивање није доступно: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Брзо повезивање није доступно ($status): $detail';
  }

  @override
  String get whosWatching => 'Ко гледа?';

  @override
  String get signedInOnThisDevice => 'Пријављено на овом уређају';

  @override
  String get pinRequired => 'Потребан PIN';

  @override
  String get passwordRequired => 'Потребна лозинка';

  @override
  String continueAsUser(String name) {
    return 'Настави као $name';
  }

  @override
  String switchToUser(String name) {
    return 'Пребаци се на профил $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Пријављени сте као $user на серверу $server';
  }

  @override
  String get accountActive => 'Активно';

  @override
  String get profilePictureChange => 'Промени слику';

  @override
  String get profilePictureRemove => 'Уклони слику';

  @override
  String get profilePictureEditHint => 'Промени слику профила';

  @override
  String profilePictureUnsupported(String server) {
    return 'Ова слика не може да се користи као слика профила на серверу $server';
  }

  @override
  String get profilePictureFailed => 'Ажурирање слике профила није успело';

  @override
  String get avatarPickerTitle => 'Изабери аватар';

  @override
  String get avatarPickerSubtitle =>
      'Ово ће бити твоја слика профила на овом серверу.';

  @override
  String get avatarPickerPeople => 'Особе';

  @override
  String get avatarPickerAnimals => 'Животиње';

  @override
  String get avatarPickerUse => 'Користи овај аватар';

  @override
  String get avatarPickerUpdated => 'Слика профила је ажурирана';

  @override
  String get avatarPickerUploadPhoto => 'Отпреми фотографију';

  @override
  String get avatarPickerNow => 'Сада';

  @override
  String get avatarPickerNew => 'Нова';

  @override
  String get avatarPickerYourPicture => 'Твоја тренутна слика';

  @override
  String get avatarPickerKeepCurrent => 'Задржи тренутну слику';

  @override
  String get addUser => 'Додај корисника';

  @override
  String get selectServer => 'Изабери сервер';

  @override
  String appVersionFooter(String version) {
    return 'Мунфин, верзија $version';
  }

  @override
  String get savedServers => 'Сачувани сервери';

  @override
  String get discoveredServers => 'Откривени сервери';

  @override
  String get noneFound => 'Ниједан није пронађен';

  @override
  String get unableToConnectToServer => 'Повезивање са сервером није могуће';

  @override
  String get addServer => 'Додај сервер';

  @override
  String get embyConnect => 'Емби конект (Emby Connect)';

  @override
  String get removeServer => 'Уклони сервер';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Уклонити „$serverName“ са списка ваших сервера?';
  }

  @override
  String get cancel => 'Откажи';

  @override
  String get remove => 'Уклони';

  @override
  String get connectToServer => 'Повежи се са сервером';

  @override
  String get serverAddress => 'Адреса сервера';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Повежи се';

  @override
  String get secureStorageUnavailable => 'Безбедно складиште није доступно';

  @override
  String get secureStorageUnavailableMessage =>
      'Мунфин није могао да приступи системском привеску за кључеве. Можете наставити са пријавом, али безбедно чување токена можда неће бити доступно док се привезак за кључеве не откључа.';

  @override
  String get ok => 'У реду';

  @override
  String get settingsAppearanceTheme => 'Тема апликације';

  @override
  String get detailScreenStyle => 'Стил екрана са детаљима';

  @override
  String get detailScreenStyleSubtitle =>
      'Класични је изворни, центрирани изглед Мунфина. Савремени је прилагодљив, филмски изглед. У центру пажње најпре истиче главни садржај, уз искачуће картице. Нови је приказ преко целог екрана са одељцима поређаним један испод другог. Минималистички приказује графички приказ садржаја, једно дугме за репродукцију и епизоде.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Користи се за музику, књиге и плејлисте док је укључен распоред теме $themeName';
  }

  @override
  String get detailScreenStyleMoonfin => 'Класични';

  @override
  String get detailScreenStyleModern => 'Савремени';

  @override
  String get detailScreenStyleSpotlight => 'У центру пажње';

  @override
  String get spotlightMoreActions => 'Још радњи';

  @override
  String get spotlightCastCrewStudios => 'Глумци, екипа и студији';

  @override
  String get spotlightChaptersExtras => 'Поглавља и додаци';

  @override
  String get spotlightFileDetails => 'Детаљи о датотеци';

  @override
  String get spotlightSimilarRecommendations => 'Слични наслови и препоруке';

  @override
  String get spotlightSeasonsEpisodes => 'Сезоне и епизоде';

  @override
  String get spotlightMoreEpisodes => 'Још епизода';

  @override
  String get spotlightFilmography => 'Филмографија';

  @override
  String get spotlightCollectionsCard => 'Колекције';

  @override
  String get spotlightPlaylistOrder => 'Редослед на листи за репродукцију';

  @override
  String get spotlightMoviesAndShows => 'Филмови и серије';

  @override
  String get spotlightSimilarSeerr => 'Слични наслови (Сир (Seerr))';

  @override
  String get spotlightRecommendationsSeerr => 'Препоруке (Сир (Seerr))';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count особа',
      few: '$count особе',
      one: '1 особа',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чињеница',
      few: '$count чињенице',
      one: '1 чињеница',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ознака',
      few: '$count ознаке',
      one: '1 ознака',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count студија',
      few: '$count студија',
      one: '1 студио',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поглавља',
      few: '$count поглавља',
      one: '1 поглавље',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count додатака',
      few: '$count додатка',
      one: '1 додатак',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сезона',
      few: '$count сезоне',
      one: '1 сезона',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епизода',
      few: '$count епизоде',
      one: '1 епизода',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count филмова',
      few: '$count филма',
      one: '1 филм',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count серија',
      few: '$count серије',
      one: '1 серија',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аудио-записа',
      few: '$count аудио-записа',
      one: '1 аудио-запис',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ставки',
      few: '$count ставке',
      one: '1 ставка',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count албума',
      few: '$count албума',
      one: '1 албум',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count колекција',
      few: '$count колекције',
      one: '1 колекција',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count наслова',
      few: '$count наслова',
      one: '1 наслов',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Нови';

  @override
  String get detailScreenStyleMinimalist => 'Минималистички';

  @override
  String get detailScreenStyleStage => 'Сцена';

  @override
  String get detailScreenStylePremiere => 'Премијера';

  @override
  String get detailScreenStyleQuickLook => 'Брзи преглед';

  @override
  String get detailScreenStyleFrost => 'Мраз';

  @override
  String get detailScreenStyleMarquee => 'Биоскопска табла';

  @override
  String get quickLookOpenFullPage => 'Отвори целу страницу';

  @override
  String get quickLookBackToClose => 'Назад за затварање';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played од $total';
  }

  @override
  String get expandedTabs => 'Проширене картице';

  @override
  String get expandedTabsSubtitle =>
      'Аутоматски приказујте садржај картица док их прегледате. Искључите ову опцију да бисте сваку картицу отварали и затварали ручно.';

  @override
  String get showTechnicalDetails => 'Приказати техничке детаље?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Приказујте кодек, резолуцију и податке о стриму у сажетку банера';

  @override
  String get detailShowFullDate => 'Прикажи пун датум';

  @override
  String get detailShowFullDateSubtitle =>
      'Прикажи пун датум изласка или емитовања уместо само године на страницама са детаљима';

  @override
  String get recommendationSystem => 'Систем препорука';

  @override
  String get recommendationSystemSubtitle =>
      'Користите алгоритам Мунфинових препорука заснован на локалној библиотеци, серверски механизам препорука Џелифина (Jellyfin) или онлајн метрике сличности ТМДБ-а (TMDb). Напомена: за онлајн препоруке потребна је интеграција са Сиром (Seerr).';

  @override
  String get recommendationSystemMoonfin => 'Мунфинове препоруке';

  @override
  String get recommendationSystemJellyfin => 'Препоруке сервера';

  @override
  String get recommendationSystemTmdb => 'Сличност према ТМДБ-у (TMDb)';

  @override
  String get recommendationSystemHybrid => 'Хибридно';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Применити ограничење према узрасној класификацији?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Ограничите Мунфинове препоруке према узрасној класификацији изабраног медијског садржаја';

  @override
  String get interfaceStyle => 'Стил интерфејса';

  @override
  String get interfaceStyleSubtitle =>
      'Аутоматски стил се прилагођава вашем уређају. Изаберите Епл (Apple) или Материјал (Material) да бисте користили одређени изглед.';

  @override
  String get appIcon => 'Икона апликације';

  @override
  String get appIconClassic => 'Класични';

  @override
  String get appIconDeepSea => 'Дубоко море';

  @override
  String get appIconPearl => 'Бисер';

  @override
  String get appIconAurora => 'Аурора';

  @override
  String get appIconDusk => 'Сумрак';

  @override
  String get appIconEmber => 'Жар';

  @override
  String get appIconLagoon => 'Лагуна';

  @override
  String get appIconGilded => 'Позлата';

  @override
  String get appIconNeon => 'Неон';

  @override
  String get appIconGraphite => 'Графит';

  @override
  String get appIconBlossom => 'Цват';

  @override
  String get appIconStarlight => 'Звездана светлост';

  @override
  String get appIconAndroidCloses =>
      'Moonfin ће се затворити ради промене иконе. Отвори га поново преко нове иконе.';

  @override
  String get interfaceStyleAutomatic => 'Аутоматски';

  @override
  String get interfaceStyleApple => 'Епл (Apple)';

  @override
  String get interfaceStyleMaterial => 'Материјал (Material)';

  @override
  String get interfaceLayout => 'Распоред интерфејса';

  @override
  String get interfaceLayoutSubtitle =>
      'Ручно изаберите распоред ако је овај уређај погрешно препознат. Поново покрените Мунфин да би измене ступиле на снагу.';

  @override
  String get interfaceLayoutAutomatic => 'Аутоматски';

  @override
  String get interfaceLayoutTv => 'ТВ';

  @override
  String get interfaceLayoutDesktop => 'Рачунар';

  @override
  String get interfaceLayoutPhone => 'Телефон';

  @override
  String get glassQuality => 'Квалитет стакластог ефекта';

  @override
  String get oledMode => 'ОЛЕД режим';

  @override
  String get oledModeSubtitle =>
      'Продубљује црне тонове и обогаћује графички приказ. Најбоље изгледа на ОЛЕД екранима.';

  @override
  String get oledModeSubtle => 'Суптилно';

  @override
  String get oledModeVivid => 'Живописно';

  @override
  String get glassQualitySubtitle =>
      'Аутоматски бира најбољи ефекат стакла за овај уређај. Потпуно намеће стварно замућење; Смањено користи лагани ефекат стакла који штеди ресурсе графичког процесора.';

  @override
  String get glassQualityAuto => 'Аутоматски';

  @override
  String get glassQualityFull => 'Потпуно';

  @override
  String get glassQualityReduced => 'Смањено';

  @override
  String get performanceMode => 'Перформансе';

  @override
  String get performanceModeSubtitle =>
      'Аутоматски процењује могућности овог уређаја и ограничава рад на уређајима са мало меморије, тако да се у меморији задржава мање слика, а трејлери се приказују као статичне слике. Подешавање у потпуности ступа на снагу при следећем покретању.';

  @override
  String get performanceModeAuto => 'Аутоматски';

  @override
  String get performanceModeStandard => 'Стандардно';

  @override
  String get performanceModeReduced => 'Смањено';

  @override
  String get rendererMode => 'Рендерер';

  @override
  String get rendererModeSubtitle =>
      'Аутоматски режим користи Импелер на боксовима чија графика омогућава да ради глатко, а Скију свуда другде. Изаберите Скију ако анимације или видео не изгледају исправно. Промена ступа на снагу при следећем покретању.';

  @override
  String get rendererModeAuto => 'Аутоматски';

  @override
  String get rendererModeSkia => 'Скиа';

  @override
  String get trailerPreviewHeldBack =>
      'Искључено јер су перформансе за овај уређај подешене на „Смањено“';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Примените потпуно прилагођену тему и бирајте између корисничког интерфејса инспирисаног Епловим (Apple) дизајном или дизајном Материјал (Material).';

  @override
  String get customThemeTitle => 'Прилагођена тема';

  @override
  String get customThemeSubtitle =>
      'Прилагођене теме мењају изглед елемената широм апликације Мунфин (Moonfin). Изаберите једну од понуђених опција према свом укусу.';

  @override
  String get keyboardStyle => 'Стил тастатуре';

  @override
  String get keyboardStyleDescription =>
      'Нативна користи тастатуру вашег телевизора. Класична је оригинална Мунфин тастатура. Стаклена је панел од мат стакла са већим тастерима. Усидрена испуњава доњи део екрана и приказује оно што куцате изнад тастера.';

  @override
  String get keyboardStyleNative => 'Нативна';

  @override
  String get keyboardStyleClassic => 'Класична';

  @override
  String get keyboardStyleGlass => 'Стаклена';

  @override
  String get keyboardStyleDocked => 'Усидрена';

  @override
  String get keyboardSpace => 'размак';

  @override
  String get keyboardHoldForAccents => 'држи за акценте';

  @override
  String get keyboardClose => 'затвори';

  @override
  String get controller => 'Контролер';

  @override
  String get gamepadNavigation => 'Навигација контролером';

  @override
  String get gamepadNavigationDescription =>
      'Омогућава повезаном контролеру за игре да помера фокус и бира ставке';

  @override
  String get themeMoonfin => 'Мунфин (Moonfin)';

  @override
  String get themeMoonfinSubtitle =>
      'Оригинални, једноставни подразумевани изглед Мунфина.';

  @override
  String get themeNeonPulse => 'Неонски пулс';

  @override
  String get themeNeonPulseSubtitle =>
      'Синтвејв естетика са магента сјајем, цијан текстом и израженијим контрастом елемената интерфејса';

  @override
  String get themeGlass => 'Стакло';

  @override
  String get themeGlassSubtitle =>
      'Изглед течног стакла са преливном позадином која се помера, матираним површинама и плавим нагласком у стилу Епла (Apple)';

  @override
  String get theme8BitHero => 'Осмобитни јунак';

  @override
  String get theme8BitHeroSubtitle =>
      'Ретро пиксел-арт изглед са изразитом палетом боја, угластим ивицама, оштрим сенкама и пикселским фонтом';

  @override
  String get embyConnectSignInSubtitle =>
      'Пријавите се помоћу налога Емби конект (Emby Connect)';

  @override
  String get emailOrUsername => 'Имејл адреса или корисничко име';

  @override
  String get selectAServer => 'Изаберите сервер';

  @override
  String get tryAgain => 'Покушајте поново';

  @override
  String get noLinkedServers =>
      'Ниједан сервер није повезан са овим налогом Емби конекта';

  @override
  String get invalidEmbyConnectCredentials =>
      'Неважећи подаци за пријаву на Емби конект';

  @override
  String get invalidEmbyConnectLogin =>
      'Неважеће корисничко име или лозинка за Емби конект';

  @override
  String get embyConnectExchangeNotSupported =>
      'Сервер не подржава размену података са Емби конектом';

  @override
  String get embyConnectNetworkError =>
      'Мрежна грешка при повезивању са Емби конектом или изабраним сервером';

  @override
  String get signInWithPlex => 'Пријави се на Плекс';

  @override
  String get plexLinkInstructions =>
      'На било ком уређају отворите plex.tv/link и унесите овај код';

  @override
  String get plexOpenLink => 'Отвори plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Чекам да одобриш код...';

  @override
  String get plexSignInWithPassword => 'Пријавите се лозинком';

  @override
  String get plexVerificationCode => 'Верификациони код';

  @override
  String get plexNoServers => 'На овом налогу нису пронађени Плекс сервери';

  @override
  String get loadingLinkedServers => 'Учитавање повезаних сервера...';

  @override
  String get connectingToServerEllipsis => 'Повезивање са сервером...';

  @override
  String get noReachableAddress => 'Није наведена доступна адреса';

  @override
  String get invalidServerExchangeResponse =>
      'Неважећи одговор серверске приступне тачке за размену података';

  @override
  String unableToConnectTo(String target) {
    return 'Није могуће повезати се са $target';
  }

  @override
  String get exitApp => 'Желите ли да изађете из Мунфина?';

  @override
  String get exitAppConfirmation => 'Да ли сте сигурни да желите да изађете?';

  @override
  String get exit => 'Изађи';

  @override
  String get gameMenu => 'Мени';

  @override
  String get gamePaused => 'Паузирано';

  @override
  String get gameSaveState => 'Сачувај стање';

  @override
  String get games => 'Игре';

  @override
  String get gameLoadState => 'Учитај стање';

  @override
  String get gameFastForward => 'Премотавање унапред';

  @override
  String get gameOrientation => 'Оријентација игре';

  @override
  String get gameOrientationSubtitle =>
      'Оријентација екрана током играња игара';

  @override
  String get landscape => 'Водоравно';

  @override
  String get portrait => 'Вертикално';

  @override
  String get gameEmulatorSettings => 'Подешавања емулатора';

  @override
  String get gameNoCoreOptions => 'Ово језгро нема подесивих опција.';

  @override
  String get gameHoldToOpenMenu => 'Држите притиснуто да бисте отворили мени';

  @override
  String get gameKeepPlaying => 'Настави са игром';

  @override
  String get gameSaveAndExit => 'Сачувај и изађи';

  @override
  String get gameExitGame => 'Изађи из игре';

  @override
  String get gameSavingBeforeExit => 'Чувам…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Стање није могло да се сачува. Игра и даље траје.';

  @override
  String get gamePlaybackUnsupported =>
      'Покретање игара још није подржано на овом уређају.';

  @override
  String get noHomeRowsLoaded =>
      'Није могуће учитати ниједан ред почетног екрана';

  @override
  String get noHomeRowsHint =>
      'Покушајте да освежите екран или смањите број активних одељака почетног екрана.';

  @override
  String get retryHomeRows => 'Поново учитај редове почетног екрана';

  @override
  String get guide => 'Програм';

  @override
  String get recordings => 'Снимци';

  @override
  String get schedule => 'Распоред';

  @override
  String get series => 'Серије';

  @override
  String get noItemsFound => 'Ниједна ставка није пронађена';

  @override
  String get home => 'Почетна';

  @override
  String get browseAll => 'Прегледај све';

  @override
  String get genres => 'Жанрови';

  @override
  String get collectionPlaceholder =>
      'Ставке из колекције ће се приказивати овде';

  @override
  String get browseByLetter => 'Прегледај по слову';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Овде ће се приказивати азбучни преглед';

  @override
  String get suggestions => 'Предлози';

  @override
  String get suggestionsPlaceholder =>
      'Предложене ставке ће се приказивати овде';

  @override
  String get failedToLoadLibraries => 'Учитавање библиотека није успело';

  @override
  String get noLibrariesFound => 'Ниједна библиотека није пронађена';

  @override
  String get library => 'Библиотека';

  @override
  String get displaySettings => 'Подешавања приказа';

  @override
  String get allGenres => 'Сви жанрови';

  @override
  String get noGenresFound => 'Ниједан жанр није пронађен';

  @override
  String failedToLoadFolderError(String error) {
    return 'Учитавање фасцикле није успело: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Ова фасцикла је празна';

  @override
  String itemCountLabel(int count) {
    return '$count ставки';
  }

  @override
  String get failedToLoadFavorites => 'Учитавање омиљених ставки није успело';

  @override
  String get retry => 'Покушај поново';

  @override
  String get noFavoritesYet => 'Још нема омиљених ставки';

  @override
  String get favorites => 'Омиљено';

  @override
  String totalCountItems(int count) {
    return '$count ставки';
  }

  @override
  String get continuing => 'У току';

  @override
  String get ended => 'Завршено';

  @override
  String get seriesStatusUnreleased => 'Још није објављено';

  @override
  String get sortAndFilter => 'Сортирај и филтрирај';

  @override
  String get type => 'Тип';

  @override
  String get sortBy => 'Сортирај по';

  @override
  String get display => 'Приказ';

  @override
  String get imageType => 'Тип слике';

  @override
  String get posterSize => 'Величина постера';

  @override
  String get small => 'Мала';

  @override
  String get medium => 'Средња';

  @override
  String get large => 'Велика';

  @override
  String get extraLarge => 'Веома велика';

  @override
  String get uiScaleGrandparents => 'Баке и деке';

  @override
  String get uiScaleGreatGrandparents => 'Прабаке и прадеке';

  @override
  String get scrollDirection => 'Смер померања';

  @override
  String get scrollDirectionVertical => 'Усправно';

  @override
  String get scrollDirectionHorizontal => 'Водоравно';

  @override
  String libraryGenresTitle(String name) {
    return '$name — жанрови';
  }

  @override
  String get views => 'Прикази';

  @override
  String get albums => 'Албуми';

  @override
  String get albumArtists => 'Извођачи албума';

  @override
  String get artists => 'Извођачи';

  @override
  String get bookmarks => 'Обележивачи';

  @override
  String get noSavedBookmarks =>
      'За овај наслов још нема сачуваних обележивача.';

  @override
  String get openBook => 'Отвори књигу';

  @override
  String get chapter => 'Поглавље';

  @override
  String get page => 'Страница';

  @override
  String get bookmark => 'Обележивач';

  @override
  String get justNow => 'Управо сада';

  @override
  String minutesAgo(int count) {
    return 'Пре $count мин';
  }

  @override
  String hoursAgo(int count) {
    return 'Пре $count ч';
  }

  @override
  String daysAgo(int count) {
    return 'Пре $count д';
  }

  @override
  String get discoverySubjects => 'Теме за откривање';

  @override
  String get apply => 'Примени';

  @override
  String get openLink => 'Отвори везу';

  @override
  String get scanWithYourPhone => 'Скенирајте телефоном';

  @override
  String get audiobookGenres => 'Жанрови аудио-књига';

  @override
  String get scrollLeft => 'Помери улево';

  @override
  String get scrollRight => 'Помери удесно';

  @override
  String get scrollToTop => 'Помери на врх';

  @override
  String get couldNotLoadGenre => 'Тренутно није могуће учитати овај жанр.';

  @override
  String get continueReading => 'Настави читање';

  @override
  String get savedHighlights => 'Сачувани истакнути одломци';

  @override
  String get continueListening => 'Наставите са слушањем';

  @override
  String get listen => 'Слушајте';

  @override
  String get resume => 'Наставите';

  @override
  String get failedToLoadLibrary => 'Учитавање библиотеке није успело';

  @override
  String get popularNow => 'Тренутно популарно';

  @override
  String get savedForLater => 'Сачувано за касније';

  @override
  String get topListens => 'Најслушаније';

  @override
  String get unreadDiscoveries => 'Непрочитана открића';

  @override
  String get pickUpAgain => 'Наставите где сте стали';

  @override
  String get bookHighlightsDescription =>
      'Ваше књиге са истакнутим деловима, омиљеним насловима или напретком у читању.';

  @override
  String get handPickedFromLibrary => 'Пажљиво одабрано из ваше библиотеке.';

  @override
  String get handPickedFromListeningQueue =>
      'Пажљиво одабрано из вашег реда за слушање.';

  @override
  String get booksWithHighlights =>
      'Књиге са истакнутим деловима, омиљеним насловима или напретком у читању.';

  @override
  String get jumpBackNarration =>
      'Вратите се слушању без тражења места на ком сте стали.';

  @override
  String get unreadBooksReady =>
      'Непрочитане књиге спремне за следећи миран час.';

  @override
  String get quickAccessFavorites =>
      'Брз приступ књигама којима се увек изнова враћате.';

  @override
  String get searchAudiobooks => 'Претражите аудио-књиге';

  @override
  String get searchYourLibrary => 'Претражите своју библиотеку';

  @override
  String get pickUpStory => 'Наставите причу тамо где сте стали';

  @override
  String get savedPlacesChapters => 'Ваша сачувана места и недовршена поглавља';

  @override
  String authorsCount(int count) {
    return '$count аутора';
  }

  @override
  String genresCount(int count) {
    return '$count жанрова';
  }

  @override
  String percentCompleted(int percent) {
    return 'Завршено $percent%';
  }

  @override
  String get readyWhenYouAre => 'Спремно кад и ви будете';

  @override
  String get details => 'Детаљи';

  @override
  String get listeningRoom => 'Простор за слушање';

  @override
  String get bookmarksAndProgress => 'Обележивачи и напредак';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count наслова распоређених тако да читање буде у првом плану.';
  }

  @override
  String get titles => 'Наслови';

  @override
  String get allTitles => 'Сви наслови';

  @override
  String get authors => 'Аутори';

  @override
  String get browseByAuthor => 'Прегледајте по аутору';

  @override
  String get browseByGenre => 'Прегледајте по жанру';

  @override
  String get discover => 'Откријте';

  @override
  String get noBookmarkedItems => 'Још нема обележених ставки';

  @override
  String get nothingMatchesSection =>
      'Још нема ничега што одговара овом одељку. Испробајте другу картицу или се вратите када се синхронизација библиотеке заврши.';

  @override
  String get audiobooks => 'Аудио-књиге';

  @override
  String noLabelFound(String label) {
    return 'Није пронађено: $label';
  }

  @override
  String get folder => 'Фасцикла';

  @override
  String get filters => 'Филтери';

  @override
  String get readingStatus => 'Статус читања';

  @override
  String get playedStatus => 'Статус репродукције';

  @override
  String get readStatus => 'Прочитано';

  @override
  String get watched => 'Одгледано';

  @override
  String get unread => 'Непрочитано';

  @override
  String get unwatched => 'Неодгледано';

  @override
  String get seriesStatus => 'Статус серијала';

  @override
  String get allLibraries => 'Све библиотеке';

  @override
  String get books => 'Књиге';

  @override
  String get latestBooks => 'Најновије књиге';

  @override
  String get latestAudiobooks => 'Најновије аудио-књиге';

  @override
  String get latestComics => 'Најновији стрипови';

  @override
  String get comics => 'Стрипови';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count књига',
      few: '$count књиге',
      one: '1 књига',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Књига';

  @override
  String get bookFormatAudiobook => 'Аудио-књига';

  @override
  String get bookFormatComic => 'Стрип';

  @override
  String get noBooksFound => 'Нису пронађене књиге овог аутора.';

  @override
  String get noBooksFoundDescription =>
      'Ова библиотека још не садржи књиге, аудио-књиге нити стрипове.';

  @override
  String bookPercentRead(int percent) {
    return 'Прочитано $percent%';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Преостало је $time';
  }

  @override
  String get bookHeroRead => 'Читајте';

  @override
  String get bookHeroListen => 'Слушајте';

  @override
  String get author => 'Аутор';

  @override
  String get unknownAuthor => 'Непознат аутор';

  @override
  String get uncategorized => 'Некатегорисано';

  @override
  String get overview => 'Преглед';

  @override
  String get noLibrivoxDescription =>
      'Либривокс (LibriVox) још није доставио опис овог наслова.';

  @override
  String get readers => 'Читаоци';

  @override
  String get openLinks => 'Отворите везе';

  @override
  String get librivoxPage => 'Страница Либривокса (LibriVox)';

  @override
  String get internetArchive => 'Интернет архива (Internet Archive)';

  @override
  String get rssFeed => 'РСС (RSS) извор';

  @override
  String get downloadZip => 'Преузми ЗИП (ZIP)';

  @override
  String sectionCountLabel(int count) {
    return '$count одељака';
  }

  @override
  String firstPublished(int year) {
    return 'Први пут објављено $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'За овај наслов још нема доступног прегледа у Отвореној библиотеци (Open Library).';

  @override
  String get subjects => 'Теме';

  @override
  String get all => 'Све';

  @override
  String booksCount(int count) {
    return '$count књига';
  }

  @override
  String get couldNotLoadSubject => 'Тренутно није могуће учитати ову тему.';

  @override
  String get audiobookDetails => 'Детаљи аудио-књиге';

  @override
  String authorsCountTitle(int count) {
    return '$count аутора';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аудио-књига',
      few: '$count аудио-књиге',
      one: '1 аудио-књига',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Листа нумера';

  @override
  String get itemListPlaceholder => 'Листа ставки ће се појавити овде';

  @override
  String get failedToLoad => 'Учитавање није успело';

  @override
  String get delete => 'Избриши';

  @override
  String get save => 'Сачувај';

  @override
  String get moreLikeThis => 'Још сличног';

  @override
  String get castAndCrew => 'Глумци и екипа';

  @override
  String get collection => 'Колекција';

  @override
  String get episodes => 'Епизоде';

  @override
  String get nextUp => 'Следеће';

  @override
  String get seasons => 'Сезоне';

  @override
  String get chapters => 'Поглавља';

  @override
  String get features => 'Додатни садржаји';

  @override
  String get movies => 'Филмови';

  @override
  String get musicVideos => 'Музички спотови';

  @override
  String get other => 'Остало';

  @override
  String get discography => 'Дискографија';

  @override
  String get similarArtists => 'Слични извођачи';

  @override
  String get tableOfContents => 'Садржај';

  @override
  String get tracklist => 'Листа нумера';

  @override
  String discNumber(int number) {
    return 'Диск $number';
  }

  @override
  String get biography => 'Биографија';

  @override
  String get authorDetails => 'Детаљи о аутору';

  @override
  String get noOverviewAvailable =>
      'За овај наслов још нема доступног прегледа.';

  @override
  String get noBiographyAvailable => 'Биографија овог аутора није доступна.';

  @override
  String get unableToLoadAuthorDetails =>
      'Тренутно није могуће учитати детаље о аутору.';

  @override
  String published(int year) {
    return 'Објављено $year';
  }

  @override
  String get publicationDateUnknown => 'Датум објављивања није познат';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сезона',
      few: '$count сезоне',
      one: '1 сезона',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Завршава се у $time';
  }

  @override
  String get items => 'Ставке';

  @override
  String get extras => 'Додаци';

  @override
  String get additionalParts => 'Додатни делови';

  @override
  String get behindTheScenes => 'Иза кулиса';

  @override
  String get deletedScenes => 'Избачене сцене';

  @override
  String get featurettes => 'Кратки прилози';

  @override
  String get interviews => 'Интервјуи';

  @override
  String get scenes => 'Сцене';

  @override
  String get shorts => 'Кратки филмови';

  @override
  String get trailers => 'Трејлери';

  @override
  String timeRemaining(String time) {
    return 'Преостало је $time';
  }

  @override
  String endsIn(String time) {
    return 'Завршава се за $time';
  }

  @override
  String get view => 'Погледај';

  @override
  String get resumeReading => 'Наставите са читањем';

  @override
  String get read => 'Читај';

  @override
  String resumeFrom(String position) {
    return 'Наставите од $position';
  }

  @override
  String get play => 'Пусти';

  @override
  String get startOver => 'Почни изнова';

  @override
  String get restart => 'Покрени поново';

  @override
  String get readOffline => 'Читај ван мреже';

  @override
  String get playOffline => 'Репродукуј ван мреже';

  @override
  String get audio => 'Аудио';

  @override
  String get subtitles => 'Титлови';

  @override
  String get version => 'Верзија';

  @override
  String get cast => 'Емитовање';

  @override
  String get castMembers => 'Глумачка екипа';

  @override
  String get trailer => 'Трејлер';

  @override
  String get finished => 'Завршено';

  @override
  String get favorited => 'Означено као омиљено';

  @override
  String get favorite => 'Означи као омиљено';

  @override
  String get playlist => 'Листа песама';

  @override
  String get downloaded => 'Преузето';

  @override
  String get finalizingDownload => 'Довршавање…';

  @override
  String get queuedDownload => 'На чекању';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Још $count на чекању',
      one: 'Још 1 на чекању',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Преузми све';

  @override
  String get download => 'Преузми';

  @override
  String get deleteDownloaded => 'Избриши преузето';

  @override
  String get goToSeries => 'Иди на серију';

  @override
  String get goToAlbum => 'Иди на албум';

  @override
  String get goToArtist => 'Иди на извођача';

  @override
  String get goToAlbumOrArtist => 'Иди на албум или извођача';

  @override
  String get editMetadata => 'Уреди метаподатке';

  @override
  String get less => 'Мање';

  @override
  String get more => 'Више';

  @override
  String get deleteItem => 'Избриши ставку';

  @override
  String get deletePlaylist => 'Избриши листу песама';

  @override
  String get deletePlaylistMessage => 'Избрисати ову листу песама са сервера?';

  @override
  String get deleteItemMessage => 'Избрисати ову ставку са сервера?';

  @override
  String get failedToDeletePlaylist => 'Није успело брисање листе песама';

  @override
  String get failedToDeleteItem => 'Није успело брисање ставке';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Брисање није успело због следеће грешке: $error';
  }

  @override
  String get renamePlaylist => 'Преименуј листу песама';

  @override
  String get playlistName => 'Назив листе песама';

  @override
  String get deleteDownloadedAlbum => 'Избриши преузети албум';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Избрисати преузете нумере са албума „$title“?';
  }

  @override
  String get downloadedTracksDeleted => 'Преузете нумере су избрисане';

  @override
  String get downloadedTracksDeleteFailed =>
      'Неке преузете нумере није било могуће избрисати';

  @override
  String get noTracksLoaded => 'Нема учитаних нумера';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Нема учитаних ставки типа „$itemLabel“';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Преузимање ставке „$title“ ($count ставки)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Да ли сте сигурни да желите да избришете „$name“ са сервера? Ова радња се не може опозвати.';
  }

  @override
  String get itemDeleted => 'Ставка је избрисана';

  @override
  String get noPlayableTrailerFound =>
      'Није пронађен трејлер који може да се репродукује.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Неподржан формат књиге: .$extension';
  }

  @override
  String get audioTrack => 'Аудио-запис';

  @override
  String get noOtherAudioTracks => 'Нема других аудио записа';

  @override
  String get subtitleTrack => 'Титл';

  @override
  String get none => 'Ниједан';

  @override
  String get downloadSubtitlesLabel => 'Преузми титлове...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Претражи помоћу Опенсабтајтлс (OpenSubtitles)';

  @override
  String get downloadSubtitles => 'Преузми титлове';

  @override
  String get searchingSubtitles => 'Претрага титлова у току…';

  @override
  String get fetchingSubtitles => 'Преузимање титлова';

  @override
  String get downloadingSubtitle => 'Преузимање титла у току…';

  @override
  String get selectedSubtitleInvalid => 'Изабрани титл није исправан.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Титл је преузет и изабран: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Титл је преузет. Можда ће проћи мало времена пре него што се појави, док Џелифин (Jellyfin) не освежи ставку.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Нису пронађени удаљени титлови за језик: $language.';
  }

  @override
  String get selectVersion => 'Изабери верзију';

  @override
  String versionNumber(int number) {
    return 'Верзија $number';
  }

  @override
  String get downloadAllQuality => 'Преузми све — квалитет';

  @override
  String get downloadQuality => 'Квалитет преузимања';

  @override
  String get downloadQualityHigh => 'Висок';

  @override
  String get downloadQualityMedium => 'Средње';

  @override
  String get downloadQualityLow => 'Ниско';

  @override
  String get downloadQualityMobile => 'Мобилни';

  @override
  String get originalFileNoReencoding =>
      'Оригинална датотека, без поновног кодирања';

  @override
  String get originalFilesNoReencoding =>
      'Оригиналне датотеке, без поновног кодирања';

  @override
  String get noEpisodesLoaded => 'Нема учитаних епизода';

  @override
  String get downloadScopeTitle => 'Шта преузети';

  @override
  String get downloadAllEpisodes => 'Све епизоде';

  @override
  String get downloadUnwatchedEpisodes => 'Све негледане епизоде';

  @override
  String get downloadAllMovies => 'Сви филмови';

  @override
  String get downloadUnwatchedMovies => 'Сви негледани филмови';

  @override
  String get downloadAllItems => 'Све ставке';

  @override
  String get downloadUnwatchedItems => 'Све неодгледане ставке';

  @override
  String get downloadScopeLoading => 'Учитавање ставки...';

  @override
  String get downloadScopeLoadFailed =>
      'Учитавање ставки за преузимање није успело';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size укупно';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received од $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/с';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size укупно';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count непознато';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Преузимање ставке „$name“ ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Избриши преузете датотеке';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Избрисати локалне датотеке за ставку типа „$typeLabel“?\n\nТиме ћете ослободити простор за складиштење. Можете их поново преузети касније.';
  }

  @override
  String get downloadedFilesDeleted => 'Преузете датотеке су избрисане';

  @override
  String get failedToDeleteFiles => 'Није успело брисање датотека';

  @override
  String get deleteFiles => 'Избриши датотеке';

  @override
  String get director => 'РЕЖИСЕР';

  @override
  String get starring => 'У ГЛАВНИМ УЛОГАМА';

  @override
  String get directors => 'РЕЖИСЕРИ';

  @override
  String get writer => 'СЦЕНАРИСТА';

  @override
  String get writers => 'СЦЕНАРИСТИ';

  @override
  String get episodeDirector => 'Редитељ епизоде';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (редитељ епизоде)';
  }

  @override
  String get episodeWriter => 'Сценариста епизоде';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (сценариста епизоде)';
  }

  @override
  String get guestStar => 'Гостујућа звезда';

  @override
  String guestStarWithRole(String role) {
    return '$role (гостујућа звезда)';
  }

  @override
  String get studio => 'СТУДИО';

  @override
  String studioMoreCount(int count) {
    return '+$count још';
  }

  @override
  String totalEpisodes(int count) {
    return '$count епизода';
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
    return 'Поглавље $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нумера',
      few: '$count нумере',
      one: '$count нумера',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поглавља',
      few: '$count поглавља',
      one: '$count поглавље',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Рођен/а $date';
  }

  @override
  String died(String date) {
    return 'Преминуо/ла $date';
  }

  @override
  String age(int age) {
    return 'Узраст $age';
  }

  @override
  String get showLess => 'Прикажи мање';

  @override
  String get readMore => 'Прочитај више';

  @override
  String get shuffle => 'Насумична репродукција';

  @override
  String get shuffleAll => 'Насумично пусти све';

  @override
  String get shuffleAllMusic => 'Насумично пусти сву музику';

  @override
  String get carSignInPrompt =>
      'Пријавите се у апликацију Мунфин (Moonfin) на телефону';

  @override
  String get carServerUnreachable => 'Није могуће повезати се са сервером';

  @override
  String get carListenNow => 'Слушај сада';

  @override
  String get carRecentlyPlayed => 'Недавно пуштано';

  @override
  String get carInstantMix => 'Инстант микс';

  @override
  String downloadsCount(int count) {
    return '$count преузимања';
  }

  @override
  String get perfectMatch => 'Савршено поклапање';

  @override
  String get aiTranslated => 'Преведено помоћу вештачке интелигенције';

  @override
  String get machineTranslated => 'Машински преведено';

  @override
  String get hearingImpaired => 'За особе оштећеног слуха';

  @override
  String framerateFps(String rate) {
    return '$rate кадрова/с';
  }

  @override
  String get mono => 'Моно';

  @override
  String get stereo => 'Стерео';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'За радњу „$action“ над удаљеним титловима кориснику је потребна Џелифинова (Jellyfin) дозвола за управљање титловима.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Ставка за радњу „$action“ над удаљеним титловима није пронађена на серверу.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Радња „$action“ над удаљеним титловима није успела: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Радња „$action“ над удаљеним титловима није успела (ХТТП $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Није успело извршавање радње „$action“ над удаљеним титловима.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'све преузете епизоде за „$name“';
  }

  @override
  String get deleteSeasonFiles => 'све преузете епизоде у овој сезони';

  @override
  String get stillWatching => 'Још увек гледате?';

  @override
  String get unableToLoadTrailerStream => 'Није могуће учитати ток трејлера.';

  @override
  String get trailerTimedOut => 'Истекло је време за учитавање трејлера.';

  @override
  String get playbackFailedForTrailer =>
      'Репродукција овог трејлера није успела.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Емитовање није доступно током репродукције ван мреже.';

  @override
  String castActionFailed(String label, String error) {
    return 'Радња за $label није успела: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Није успело подешавање јачине звука емитовања: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Контроле за $label';
  }

  @override
  String get deviceVolume => 'Јачина звука уређаја';

  @override
  String get unavailable => 'Није доступно';

  @override
  String get pause => 'Паузирај';

  @override
  String get syncPosition => 'Синхронизуј позицију';

  @override
  String stopCast(String label) {
    return 'Заустави $label';
  }

  @override
  String get playerQueue => 'Ред репродукције';

  @override
  String get playerPreviousQueueItem => 'Претходна ставка у реду репродукције';

  @override
  String get playerNextQueueItem => 'Следећа ставка у реду репродукције';

  @override
  String get queueIsEmpty => 'Ред чекања је празан';

  @override
  String trackNumber(int number) {
    return 'Нумера $number';
  }

  @override
  String get remotePlayback => 'Удаљена репродукција';

  @override
  String get castingToGoogleCast => 'Емитовање на Гугл Каст (Google Cast)';

  @override
  String get castingViaAirPlay => 'Емитовање преко ЕрПлеја (AirPlay)';

  @override
  String get castingViaDlna => 'Емитовање преко ДЛНА (DLNA)';

  @override
  String secondsCount(int seconds) {
    return '$seconds секунди';
  }

  @override
  String get longPressToUnlock => 'Дуго притисните да бисте откључали';

  @override
  String get off => 'Искључено';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Аутоматски';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Мб/с';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Кашњење звука';

  @override
  String delayMinusMs(int value) {
    return '-$value мс';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value мс';
  }

  @override
  String get subtitleDelay => 'Кашњење титлова';

  @override
  String get reset => 'Ресетуј';

  @override
  String get unknown => 'Непознато';

  @override
  String get unknownSize => 'Непозната величина';

  @override
  String get unknownCodec => 'Непознат кодек';

  @override
  String get playbackInformation => 'Информације о репродукцији';

  @override
  String get showMpvStats => 'Прикажи статистику плејера мпв (mpv) (Shift+I)';

  @override
  String get hideMpvStats => 'Сакриј статистику плејера мпв (mpv) (Shift+I)';

  @override
  String get showPlaybackStats => 'Прикажи статистику репродукције';

  @override
  String get hidePlaybackStats => 'Сакриј статистику репродукције';

  @override
  String get playbackStatsNetworkActivity => 'Активност мреже';

  @override
  String get playbackStatsBufferHealth => 'Стање бафера';

  @override
  String get playbackStatsBufferMemory => 'Меморија бафера';

  @override
  String get playbackStatsRebuffers => 'Поновна баферовања';

  @override
  String get keyboardShortcutsTitle => 'Пречице на тастатури';

  @override
  String get keyboardShortcutsSubtitle =>
      'Тастери за апликацију, видео-плејер и читач';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Притисните ? или F1 током репродукције видео-снимка да бисте приказали овај списак без напуштања плејера.';

  @override
  String get keyboardShortcutsSectionApp => 'Свуда';

  @override
  String get keyboardShortcutsSectionAppScope => 'На било ком екрану';

  @override
  String get keyboardShortcutsSectionPlayer => 'Видео-плејер';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Док је видео отворен, репродукује се или је паузиран';

  @override
  String get keyboardShortcutsSectionReader => 'Читач књига и стрипова';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Током читања књиге или стрипа';

  @override
  String get keyNameArrowKeys => 'Стрелице';

  @override
  String get keyNameSpace => 'Размак';

  @override
  String get keyNameEnter => 'Ентер';

  @override
  String get keyNameEsc => 'Ескејп';

  @override
  String get keyNameBackspace => 'Бекспејс';

  @override
  String get keyNameDelete => 'Обриши';

  @override
  String get keyNamePageUp => 'Страница нагоре';

  @override
  String get keyNamePageDown => 'Страница надоле';

  @override
  String get keyNameHome => 'Почетак';

  @override
  String get keyNameEnd => 'Крај';

  @override
  String get keyNameShift => 'Шифт';

  @override
  String get keyNameCtrl => 'Контрол';

  @override
  String get keyNameAlt => 'Алт';

  @override
  String get keyNameScrollWheel => 'Точкић миша';

  @override
  String get shortcutMoveFocus => 'Кретање између ставки';

  @override
  String get shortcutActivate => 'Отвори изабрану ставку';

  @override
  String get shortcutGoBack => 'Назад';

  @override
  String get shortcutToggleFullscreen =>
      'Укључи или искључи приказ преко целог екрана';

  @override
  String get shortcutQuit => 'Изађи из апликације';

  @override
  String get shortcutPlayPause => 'Пусти или паузирај';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Прикажи контроле или пусти/паузирај ако су већ приказане';

  @override
  String get shortcutSeekBack => 'Премотај уназад (задржите за веће скокове)';

  @override
  String get shortcutSeekForward =>
      'Премотај унапред (задржите за веће скокове)';

  @override
  String get shortcutVolumeUp => 'Појачај звук';

  @override
  String get shortcutVolumeDown => 'Смањи јачину звука';

  @override
  String get shortcutMute => 'Искључи или укључи звук';

  @override
  String get shortcutToggleSubtitles => 'Укључи или искључи титлове';

  @override
  String get shortcutSlower => 'Успори';

  @override
  String get shortcutFaster => 'Убрзај';

  @override
  String get shortcutPlaybackInfo => 'Прикажи информације о репродукцији';

  @override
  String get shortcutMpvStats =>
      'Укључи или искључи статистику плејера мпв (mpv)';

  @override
  String get shortcutRecropBlackBars => 'Поново одсеци црне траке';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Изађи из приказа преко целог екрана или заустави репродукцију ако тај приказ није активан';

  @override
  String get shortcutHideControls => 'Сакриј контроле';

  @override
  String get shortcutStopPlayback => 'Заустави репродукцију';

  @override
  String get shortcutNextItem => 'Следећа ставка';

  @override
  String get shortcutPreviousItem => 'Претходна ставка';

  @override
  String get shortcutSkipSegment =>
      'Прескочите уводну или одјавну шпицу када вам се понуди та могућност';

  @override
  String get shortcutShowShortcuts => 'Прикажи овај списак';

  @override
  String get shortcutNextPage => 'Следећа страница';

  @override
  String get shortcutPreviousPage => 'Претходна страница';

  @override
  String get shortcutScrollPage => 'Померите страницу (електронске књиге)';

  @override
  String get shortcutFirstPage => 'Прва страница или почетак поглавља';

  @override
  String get shortcutLastPage => 'Последња страница или крај поглавља';

  @override
  String get shortcutZoom => 'Увећај или умањи (стрипови)';

  @override
  String get shortcutResetZoom => 'Врати подразумевано увећање (стрипови)';

  @override
  String get playback => 'Репродукција';

  @override
  String get playMethod => 'Начин репродукције';

  @override
  String get directPlay => 'Директна репродукција';

  @override
  String get directStream => 'Директни ток';

  @override
  String get transcoding => 'Транскодирање';

  @override
  String get transcodeReasons => 'Разлози за транскодирање';

  @override
  String get player => 'Плејер';

  @override
  String get container => 'Контејнер';

  @override
  String get bitrate => 'Битрејт';

  @override
  String get video => 'Видео';

  @override
  String get resolution => 'Резолуција';

  @override
  String get hdr => 'ХДР (HDR)';

  @override
  String get videoRenderer => 'Видео рендерер';

  @override
  String get videoRendererDescription =>
      'Изворни прозор омогућава најглаткији приказ покрета и прослеђује ХДР екрану без измена. Ако се видео не приказује исправно, покушајте са другом опцијом.';

  @override
  String get videoRendererNativeWindow => 'Нативни прозор (препоручено)';

  @override
  String get videoRendererNativeHdrOnly => 'Нативни прозор само за ХДР';

  @override
  String get videoRendererInApp => 'У апликацији (застарело)';

  @override
  String get track => 'Нумера';

  @override
  String get channels => 'Канали';

  @override
  String get format => 'Формат';

  @override
  String get external => 'Спољни';

  @override
  String get embedded => 'Уграђени';

  @override
  String castSessionError(String protocol) {
    return 'Грешка у сесији $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Учитавање детаља о књизи није успело: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Приказивање ЕПУБ (EPUB) књига у апликацији још није доступно на овој платформи.';

  @override
  String get bookReadingUnavailableTitle =>
      'Књиге не могу да се читају на Епл ТВ-у';

  @override
  String get bookReadingUnavailableMessage =>
      'Отвори у апликацији Moonfin на телефону, таблету или рачунару ради читања. Аудио-књиге се и даље пуштају овде.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Приказивање овог формата (.$extension) у апликацији још није подржано.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Уграђени приказ докумената није доступан на овој платформи.';

  @override
  String get couldNotOpenExternalViewer =>
      'Није могуће отворити спољни прегледач.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Отварање у читачу у апликацији није успело: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Обележивач је већ сачуван на позицији $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Обележивач је додат: $label';
  }

  @override
  String get noBookmarksYet =>
      'Још нема обележивача.\nДодирните икону обележивача током читања да бисте сачували позицију.';

  @override
  String get noTableOfContentsAvailable => 'Садржај није доступан';

  @override
  String pageLabel(int number) {
    return 'Страница $number';
  }

  @override
  String get position => 'Позиција';

  @override
  String get bookReader => 'Читач књига';

  @override
  String formatExtension(String extension) {
    return 'Формат: .$extension';
  }

  @override
  String percentRead(String percent) {
    return 'Прочитано $percent%';
  }

  @override
  String get updating => 'Ажурирање...';

  @override
  String get markUnread => 'Означи као непрочитано';

  @override
  String get markAsRead => 'Означи као прочитано';

  @override
  String get reloadReader => 'Поново учитај читач';

  @override
  String get noPagesFound => 'Ниједна страница није пронађена.';

  @override
  String get failedToDecodePageImage =>
      'Декодирање слике странице није успело.';

  @override
  String resetZoom(String zoom) {
    return 'Ресетуј увећање (${zoom}x)';
  }

  @override
  String get singlePage => 'Једна страница';

  @override
  String get twoPageSpread => 'Двостранични приказ';

  @override
  String get addBookmark => 'Додај обележивач';

  @override
  String get bookmarksEllipsis => 'Обележивачи...';

  @override
  String get markedAsRead => 'Означено као прочитано';

  @override
  String get markedAsUnread => 'Означено као непрочитано';

  @override
  String failedToUpdateReadState(String error) {
    return 'Ажурирање статуса читања није успело: $error';
  }

  @override
  String get themeSystem => 'Тема: системска';

  @override
  String get themeLight => 'Тема: светла';

  @override
  String get themeDark => 'Тема: тамна';

  @override
  String get themeSepia => 'Тема: сепија';

  @override
  String get invertColorsFixedLayout => 'Инвертуј боје (фиксни распоред)';

  @override
  String get invertColorsPdf => 'Инвертуј боје (ПДФ)';

  @override
  String get preparingInAppReader => 'Припрема се читач у апликацији...';

  @override
  String get pdfDataNotAvailable => 'Подаци ПДФ-а нису доступни.';

  @override
  String get readerFallbackModeActive => 'Режим резервног читача је активан';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ова платформа не може да покрене уграђени механизам за документе формата $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Након преласка на подржану платформу (Андроид, иОС, макОС), изаберите „Поново учитај читач“.';

  @override
  String get openExternally => 'Отвори у спољној апликацији';

  @override
  String get noEpubChaptersFound => 'Ниједно поглавље ЕПУБ-а није пронађено.';

  @override
  String get readerNotReady => 'Читач није спреман.';

  @override
  String get seriesRecordings => 'Снимања серија';

  @override
  String get now => 'Сада';

  @override
  String get sports => 'Спорт';

  @override
  String get news => 'Вести';

  @override
  String get kids => 'Дечји програм';

  @override
  String get premiere => 'Премијера';

  @override
  String get guideRepeatBadge => 'Реприза';

  @override
  String get guideTimeline => 'Временска линија ТВ водича';

  @override
  String failedToLoadGuide(String error) {
    return 'Учитавање ТВ водича није успело: $error';
  }

  @override
  String get noChannelsFound => 'Ниједан канал није пронађен';

  @override
  String get noProgramData => 'Нема података о програму';

  @override
  String get liveBadge => 'УЖИВО';

  @override
  String get liveTvJumpToLive => 'Пређи на пренос уживо';

  @override
  String guideNextProgram(String time, String title) {
    return 'Следеће: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Још $minutes мин';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Још $hours ч';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Још $hours ч и $minutes мин';
  }

  @override
  String get movie => 'Филм';

  @override
  String get removedFromFavoriteChannels => 'Уклоњено из омиљених канала';

  @override
  String get addedToFavoriteChannels => 'Додато у омиљене канале';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Ажурирање омиљеног канала није успело';

  @override
  String get unfavoriteChannel => 'Уклони канал из омиљених';

  @override
  String get favoriteChannel => 'Додај канал у омиљене';

  @override
  String get record => 'Сними';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Следеће снимање серије: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Снимање серије је заказано, али у водичу нема предстојећих епизода';

  @override
  String get seriesRecordingSkipsShowing =>
      'Снимање серије ће прескочити ово емитовање';

  @override
  String get seriesRecordingEpisodesQuestion => 'Које епизоде треба снимити?';

  @override
  String get seriesRecordingAllEpisodes => 'Све епизоде';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Свако емитовање, укључујући репризе';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Епизоде које још нису снимљене';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Прескаче епизоде које су већ у библиотеци и снима сваку епизоду само једном';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Само нове епизоде';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Само премијерна емитовања, без реприза';

  @override
  String get seriesRecordingSettings => 'Подешавања серије';

  @override
  String get seriesRecordingUpdated => 'Снимање серије је ажурирано';

  @override
  String get failedToUpdateSeriesRecording =>
      'Није могуће ажурирати снимање серије';

  @override
  String get recordCurrentEpisode => 'Сними ову епизоду';

  @override
  String get recordCurrentProgram => 'Сними ову емисију';

  @override
  String get cancelCurrentRecording => 'Откажи ово снимање';

  @override
  String get cancelRecordingAction => 'Откажи снимање';

  @override
  String get programSetToRecord => 'Програм је додат у распоред снимања';

  @override
  String get recordingCancelled => 'Снимање је отказано';

  @override
  String get unableToCreateRecording => 'Није могуће заказати снимање';

  @override
  String get recordSeries => 'Снимај серију';

  @override
  String get seriesSetToRecord => 'Серија је додата у распоред снимања';

  @override
  String get seriesRecordingCancelled => 'Снимање серије је отказано';

  @override
  String get unableToCreateSeriesRecording =>
      'Није могуће заказати снимање серије';

  @override
  String get watch => 'Гледај';

  @override
  String get watchChannelLive => 'Гледај канал уживо';

  @override
  String get liveTvWatchFromStart => 'Гледај од почетка';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Ова емисија се снима, па можеш да је гледаш од почетка.';

  @override
  String get close => 'Затвори';

  @override
  String failedToPlayChannel(String name) {
    return 'Репродукција канала $name није успела';
  }

  @override
  String get playbackStreamLost =>
      'Репродукција је заустављена и није је било могуће наставити.';

  @override
  String get playbackVideoUnsupported =>
      'Овај уређај не може да пусти формат овог видеа. Покушај са спољним плејером.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Поновно повезивање… ($attempt од $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Усклађивање приказа са $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Учитавање стрима...';

  @override
  String get playerStoppingPrevious => 'Заустављање претходне репродукције...';

  @override
  String get playerRestoringPosition => 'Враћање на претходну позицију...';

  @override
  String get failedToLoadRecordings => 'Учитавање снимака није успело';

  @override
  String get scheduledInNext24Hours => 'Заказано у наредна 24 сата';

  @override
  String get recentRecordings => 'Недавна снимања';

  @override
  String get tvSeries => 'ТВ серије';

  @override
  String get failedToLoadSchedule => 'Учитавање распореда није успело';

  @override
  String get noScheduledRecordings => 'Нема заказаних снимања';

  @override
  String get cancelRecording => 'Отказати снимање?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Отказати заказано снимање „$name“?';
  }

  @override
  String get no => 'Не';

  @override
  String get yesCancel => 'Да, откажи';

  @override
  String get failedToCancelRecording => 'Отказивање снимања није успело';

  @override
  String get failedToLoadSeriesRecordings =>
      'Учитавање снимања серија није успело';

  @override
  String get noSeriesRecordings => 'Нема снимања серија';

  @override
  String get cancelSeriesRecording => 'Откажи снимање серије';

  @override
  String get cancelSeriesRecordingQuestion => 'Отказати снимање серије?';

  @override
  String stopRecordingName(String name) {
    return 'Зауставити снимање „$name“?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Отказивање снимања серије није успело';

  @override
  String get searchThisLibrary => 'Претражи ову библиотеку...';

  @override
  String get searchEllipsis => 'Претрага...';

  @override
  String noResultsForQuery(String query) {
    return 'Нема резултата за „$query“';
  }

  @override
  String searchFailedError(String error) {
    return 'Претрага није успела: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Претрага још траје: $sources';
  }

  @override
  String get seerr => 'Сир (Seerr)';

  @override
  String get seerrAccountType => 'Тип налога за Сир (Seerr)';

  @override
  String get jellyfinAccount => 'Џелифин (Jellyfin)';

  @override
  String get localAccount => 'Локални';

  @override
  String get savedMedia => 'Преузимања';

  @override
  String get tvShows => 'ТВ серије';

  @override
  String get music => 'Музика';

  @override
  String get musicAlbums => 'Музички албуми';

  @override
  String get noMediaInFilter =>
      'Нема медијских садржаја који одговарају овом филтеру';

  @override
  String get noDownloadedMediaYet => 'Још нема преузетих медијских садржаја';

  @override
  String get browseLibrary => 'Прегледај библиотеку';

  @override
  String get deleteDownload => 'Обриши преузети садржај';

  @override
  String removeItemAndFiles(String name) {
    return 'Уклонити „$name“ и његове датотеке?';
  }

  @override
  String tracksCount(int count) {
    return '$count нумера';
  }

  @override
  String get album => 'Албум';

  @override
  String get playAlbum => 'Пусти албум';

  @override
  String failedToLoadAlbum(String error) {
    return 'Учитавање албума није успело: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Нису пронађене преузете нумере за албум $name.';
  }

  @override
  String get season => 'Сезона';

  @override
  String get errorLoadingEpisodes => 'Грешка при учитавању епизода';

  @override
  String get noDownloadedEpisodes => 'Нема преузетих епизода';

  @override
  String get deleteEpisode => 'Обриши епизоду';

  @override
  String removeName(String name) {
    return 'Уклонити „$name“?';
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
    return 'Епизоде $first-$last';
  }

  @override
  String get seriesNotFound => 'Серија није пронађена';

  @override
  String get errorLoadingSeries => 'Грешка при учитавању серије';

  @override
  String get downloadedEpisodes => 'Преузете епизоде';

  @override
  String seasonNumber(int number) {
    return 'Сезона $number';
  }

  @override
  String seasonChip(int number) {
    return 'С$number';
  }

  @override
  String get specials => 'Специјалне епизоде';

  @override
  String get deleteSeason => 'Обриши сезону';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Обрисати све преузете епизоде у сезони $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епизода',
      one: '1 епизода',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Управљање складиштем';

  @override
  String get storageBreakdown => 'Преглед заузећа складишта';

  @override
  String get downloadedItems => 'Преузете ставке';

  @override
  String get activeDownloads => 'Активна преузимања';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ставки',
      one: '1 ставка',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used од $limit';
  }

  @override
  String get savedMediaSelectItems => 'Изабери ставке';

  @override
  String get savedMediaNoDownloads => 'Још ништа није сачувано';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Преузимања која покренете појавиће се овде и моћи ћете да их репродукујете без везе.';

  @override
  String get savedMediaNoActiveDownloads => 'Тренутно се ништа не преузима';

  @override
  String get savedMediaNoResults => 'Ниједно преузимање не одговара претрази';

  @override
  String get savedMediaPlayFromStart => 'Пусти од почетка';

  @override
  String get savedMediaGoToDetails => 'Иди на детаље';

  @override
  String get savedMediaDeleteDownload => 'Обриши преузимање';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Обриши $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Обриши $count епизода',
      one: 'Обриши 1 епизоду',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Отвори серију';

  @override
  String get savedMediaPlayNextUnwatched => 'Пусти следећу неогледану епизоду';

  @override
  String get savedMediaRead => 'Читај';

  @override
  String get savedMediaCancelDownload => 'Откажи преузимање';

  @override
  String get sortBySize => 'Величина';

  @override
  String get sortByName => 'Назив';

  @override
  String get sortByDateAdded => 'Датум додавања';

  @override
  String get storageLimit => 'Ограничење складишта';

  @override
  String get noLimit => 'Без ограничења';

  @override
  String get deleteAllDownloads => 'Обриши сва преузимања';

  @override
  String get deleteAllDownloadsWarning =>
      'Овим ће бити уклоњене све преузете медијске датотеке и та радња се не може опозвати.';

  @override
  String get deleteAll => 'Обриши све';

  @override
  String get deleteSelected => 'Обриши изабране';

  @override
  String deleteSelectedCount(int count) {
    return 'Обрисати $count преузетих ставки?';
  }

  @override
  String get musicAndAudiobooks => 'Музика и аудио-књиге';

  @override
  String get images => 'Слике';

  @override
  String get database => 'База података';

  @override
  String ofStorageLimit(String limit) {
    return 'од ограничења од $limit';
  }

  @override
  String get settings => 'Подешавања';

  @override
  String get settingsSearchHint => 'Претражи подешавања';

  @override
  String get authentication => 'Аутентификација';

  @override
  String get autoLoginServerManagement =>
      'Аутоматска пријава, управљање сервером';

  @override
  String get pinCode => 'ПИН код';

  @override
  String get setUpPinCodeProtection => 'Подеси заштиту ПИН кодом';

  @override
  String get parentalControls => 'Родитељски надзор';

  @override
  String get contentRatingRestrictions =>
      'Ограничења према узрасној категорији садржаја';

  @override
  String get bitRateResolutionBehavior =>
      'Брзина преноса, резолуција, понашање';

  @override
  String get languageSizeAppearance => 'Језик, величина, изглед';

  @override
  String get qualityStorage => 'Квалитет, складиште';

  @override
  String get mediaRequestIntegration => 'Интеграција захтева за медије';

  @override
  String get switchServer => 'Промени сервер';

  @override
  String get signOut => 'Одјави се';

  @override
  String get versionLicenses => 'Верзија, лиценце';

  @override
  String get account => 'Налог';

  @override
  String get signInAndSecurity => 'Пријава и безбедност';

  @override
  String get administration => 'Администрација';

  @override
  String get serverSettingsUsersLibraries =>
      'Подешавања сервера, корисници, библиотеке';

  @override
  String get customization => 'Прилагођавање';

  @override
  String get themeAndLayout => 'Тема и распоред';

  @override
  String get videoAndSubtitles => 'Видео и титлови';

  @override
  String get pluginAndRequests => 'Додатак и захтеви';

  @override
  String get customizeAccountPlaybackInterface =>
      'Прилагодите понашање налога, репродукције и интерфејса';

  @override
  String optionsCount(int count) {
    return '$count опција';
  }

  @override
  String get themeAndAppearance => 'Тема и изглед';

  @override
  String get focusBorderColor => 'Боја оквира фокуса';

  @override
  String get focusColorThemeDefault => 'Подразумевано за тему';

  @override
  String get watchedIndicators => 'Ознаке одгледаног';

  @override
  String get showPosterLabels => 'Ознаке на постерима';

  @override
  String get showPosterLabelsSubtitle =>
      'Прикажи ознаке на постерима, као што су 4K или HDR.';

  @override
  String get always => 'Увек';

  @override
  String get mixedRowsOnly => 'Само редови са мешовитим садржајем';

  @override
  String get hideUnwatched => 'Сакриј ознаке неогледаног';

  @override
  String get episodesOnly => 'Само епизоде';

  @override
  String get never => 'Никада';

  @override
  String get focusExpansionAnimation => 'Анимација увећања при фокусу';

  @override
  String get desktopUiScale => 'Размера корисничког интерфејса';

  @override
  String get scaleFocusedCards =>
      'Увећај картице и плочице у фокусу или под показивачем';

  @override
  String get seriesThumbnails => 'Прикажи сличице серија';

  @override
  String get seriesThumbnailsDescription =>
      'За ТВ серије користи главну илустрацију серије уместо сличице епизоде.';

  @override
  String get homeRowInfoOverlay => 'Информације преко редова почетне странице';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Прикажи наслов и метаподатке при прегледању редова почетне странице';

  @override
  String get clockDisplay => 'Приказ сата';

  @override
  String get inMenus => 'У менијима';

  @override
  String get inVideo => 'Током видеа';

  @override
  String get seasonalEffects => 'Сезонски ефекти';

  @override
  String get seasonalEffectsDescription => 'Визуелни ефекти и сезонски украси';

  @override
  String get loadingAnimation => 'Анимација учитавања';

  @override
  String get loadingAnimationDescription =>
      'Прилагодите анимације учитавања које се користе широм Мунфина (Moonfin)';

  @override
  String get loadingAnimationConfiguration => 'Подешавање анимације учитавања';

  @override
  String get loadingAnimationImage => 'Слика';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Лого Мунфина (Moonfin)';

  @override
  String get loadingAnimationImageSpinner => 'Ротирајући индикатор';

  @override
  String get loadingAnimationImageRunner => 'Тркач';

  @override
  String get loadingAnimationImageMoonPhases => 'Месечеве мене';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Мене Мунфина (Moonfin)';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Мене Неонфина (Neonfin)';

  @override
  String get loadingAnimationSize => 'Величина анимације';

  @override
  String get loadingAnimationSizeThumbnail => 'Сличица';

  @override
  String get loadingAnimationSizeSmall => 'Мала';

  @override
  String get loadingAnimationSizeMedium => 'Средња';

  @override
  String get loadingAnimationSizeLarge => 'Велика';

  @override
  String get loadingAnimationPosition => 'Положај анимације';

  @override
  String get loadingAnimationPositionTopLeft => 'Горе лево';

  @override
  String get loadingAnimationPositionTopCenter => 'Горе по средини';

  @override
  String get loadingAnimationPositionTopRight => 'Горе десно';

  @override
  String get loadingAnimationPositionMiddleLeft => 'По средини лево';

  @override
  String get loadingAnimationPositionMiddle => 'По средини';

  @override
  String get loadingAnimationPositionMiddleRight => 'По средини десно';

  @override
  String get loadingAnimationPositionBottomLeft => 'Доле лево';

  @override
  String get loadingAnimationPositionBottomCenter => 'Доле по средини';

  @override
  String get loadingAnimationPositionBottomRight => 'Доле десно';

  @override
  String get loadingAnimationPositionBouncing => 'Одбијање од ивица';

  @override
  String get loadingAnimationSpeed => 'Брзина анимације';

  @override
  String get loadingAnimationSpeedSlow => 'Споро';

  @override
  String get loadingAnimationSpeedModerate => 'Умерено';

  @override
  String get loadingAnimationSpeedFast => 'Брзо';

  @override
  String get loadingAnimationSpeedUltra => 'Ултрабрзо';

  @override
  String get showLoadingAnimationText => 'Прикажи текст?';

  @override
  String get loadingAnimationPreview => 'Преглед';

  @override
  String get snow => 'Снег';

  @override
  String get fireworks => 'Ватромет';

  @override
  String get confetti => 'Конфете';

  @override
  String get fallingLeaves => 'Опадање лишћа';

  @override
  String get seasonalChristmas => 'Божић';

  @override
  String get seasonalPetals => 'Пролећне латице';

  @override
  String get seasonalFireflies => 'Свици';

  @override
  String get seasonalHalloween => 'Ноћ вештица';

  @override
  String get seasonalDensity => 'Густина';

  @override
  String get seasonalDensityLight => 'Мала';

  @override
  String get seasonalDensityNormal => 'Уобичајена';

  @override
  String get seasonalDensityHeavy => 'Велика';

  @override
  String get seasonalFollower => 'Пратилац фокуса';

  @override
  String get seasonalFollowerDescription =>
      'Празнични детаљ, попут планшете за Ноћ вештица, прати оно што изабереш на екрану Почетна';

  @override
  String get seasonalFollowerPointerDescription =>
      'Празнични детаљ, попут планшете за Ноћ вештица, замењује показивач миша на Почетној';

  @override
  String get seasonalRow => 'Сезонски ред';

  @override
  String get seasonalRowDescription =>
      'Прикажи ред празничних филмова из своје библиотеке, уз предлоге Сиира (Seerr) када су доступни.';

  @override
  String get seasonalRowSubtitle => 'Сезонски';

  @override
  String get seasonalRowCountry => 'Земља';

  @override
  String get seasonalRowCountryAuto => 'Аутоматски';

  @override
  String get countryUnitedStates => 'Сједињене Америчке Државе';

  @override
  String get countryCanada => 'Канада';

  @override
  String get seasonalRowCountryOther => 'Остало';

  @override
  String get seasonalRowHolidays => 'Празници';

  @override
  String get seasonalRowHolidaysHint =>
      'Поништите избор празника да бисте сакрили његов ред.';

  @override
  String get seasonalRowAllYear => 'Приказуј целе године';

  @override
  String get seasonalRowAllYearDescription =>
      'Приказуј ред са празницима и ван датума празника, сваког дана други означени празник.';

  @override
  String get holidayNewYear => 'Нова година';

  @override
  String get holidayValentines => 'Дан заљубљених';

  @override
  String get holidayEaster => 'Ускрс';

  @override
  String get holidayPride => 'Прајд';

  @override
  String get holidayHalloween => 'Ноћ вештица';

  @override
  String get holidayThanksgiving => 'Дан захвалности';

  @override
  String get holidayChristmas => 'Божићни филмови';

  @override
  String get holidayLunarNewYear => 'Лунарна нова година';

  @override
  String get holidayDiwali => 'Дивали';

  @override
  String get themeMusic => 'Тематска музика';

  @override
  String get playThemeMusicOnDetailPages =>
      'Пуштај тематску музику на страницама са детаљима';

  @override
  String get themeMusicVolume => 'Јачина звука тематске музике';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows =>
      'Тематска музика у редовима на почетном екрану';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Пуштај током прегледања почетног екрана';

  @override
  String get loopThemeMusic => 'Понављај тематску музику';

  @override
  String get loopThemeMusicSubtitle =>
      'Понављај нумеру уместо да је пустиш само једном';

  @override
  String get detailsBackgroundBlur => 'Замућење позадине екрана са детаљима';

  @override
  String get detailsBackgroundOpacity =>
      'Непрозирност позадине екрана са детаљима';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Замућење позадине при прегледању';

  @override
  String get maxStreamingBitrate => 'Највећа брзина протока при стримовању';

  @override
  String get maxResolution => 'Највећа резолуција';

  @override
  String get playerZoomMode => 'Режим зумирања плејера';

  @override
  String get settingsScrollWheelAction => 'Точкић миша';

  @override
  String get settingsScrollWheelActionDescription =>
      'Изаберите шта се дешава када током репродукције померате точкић миша изнад видеа.';

  @override
  String get scrollWheelActionOff => 'Искључено';

  @override
  String get scrollWheelActionSeek => 'Премотавање (напред / назад)';

  @override
  String get scrollWheelActionVolume => 'Јачина звука';

  @override
  String get playerTooltipVolume => 'Јачина звука';

  @override
  String get fit => 'Уклопи';

  @override
  String get autoCrop => 'Аутоматско исецање';

  @override
  String get cropBlackBars => 'Исеци црне траке';

  @override
  String get settingsCropBlackBarsDescription =>
      'По покретању репродукције откриј кодиране црне траке, исеци их и попуни екран. Поново их исеци помоћу дугмета за зумирање плејера.';

  @override
  String get cropBlackBarsRecropInterval => 'Учесталост поновног исецања';

  @override
  String get cropBlackBarsOnce => 'Једном на почетку';

  @override
  String get cropBlackBarsEverySecond => 'Сваке секунде';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Прати промене односа ширине и висине током репродукције.';

  @override
  String get playerRecroppingBlackBars => 'Поновно исецање црних трака';

  @override
  String get playerBlackBarsCropped => 'Црне траке су исечене';

  @override
  String get playerNoBlackBarsFound => 'Црне траке нису пронађене';

  @override
  String get playerBlackBarsNotDetected =>
      'Није могуће препознати црне траке. Покушај поново у светлијој сцени';

  @override
  String get stretch => 'Развуци';

  @override
  String get refreshRateSwitching => 'Промена брзине освежавања';

  @override
  String get disabled => 'Онемогућено';

  @override
  String get manual => 'Ручно';

  @override
  String get autoDetect => 'Аутоматско откривање';

  @override
  String get scaleOnTv => 'Скалирај на телевизору';

  @override
  String get scaleOnDevice => 'Скалирај на уређају';

  @override
  String get trickPlay => 'Преглед при премотавању';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Прикажи сличице прегледа при премотавању';

  @override
  String get trickplayDisplayStyleSingle => 'Једна сличица';

  @override
  String get trickplayDisplayStyleStrip => 'Филмска трака';

  @override
  String get trickplayModeFull => 'Цео екран';

  @override
  String get trickplaySettingsPreviewHint =>
      'Превуците клизач да бисте видели преглед премотавања';

  @override
  String get trickplayPreviewScale => 'Величина прегледа';

  @override
  String get trickplayVerticalOffset => 'Удаљеност од траке за премотавање';

  @override
  String get trickplayFollowScrubPosition => 'Прати положај премотавања';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Преглед се помера дуж траке за премотавање док превлачите клизач, уместо да остане у средини';

  @override
  String get trickplayPauseWhileScrubbing => 'Паузирај током премотавања';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Репродукција се паузира док премотавате и наставља када притиснете дугме за репродукцију. Искључите ову опцију да би се репродукција наставила током премотавања, а затим одмах прешла на ново место';

  @override
  String get showDescriptionOnPause => 'Прикажи опис при паузи';

  @override
  String get dimVideoShowOverview =>
      'Затамни видео и прикажи кратак опис док је репродукција паузирана';

  @override
  String get showChapterMarkers => 'Ознаке поглавља';

  @override
  String get showChapterMarkersDescription =>
      'Означи почетак сваког поглавља на траци за премотавање';

  @override
  String get osdLockButton => 'Дугме за закључавање контрола на екрану';

  @override
  String get osdLockButtonDescription =>
      'Прикажи дугме за закључавање које блокира унос додиром док га не притиснете и задржите';

  @override
  String get playerSwipeGestures =>
      'Превлачење за подешавање јачине звука и осветљености';

  @override
  String get playerSwipeGesturesDescription =>
      'Превуците нагоре или надоле преко плејера да бисте мењали осветљеност са леве стране и јачину звука са десне стране';

  @override
  String get playerSwipeSeek => 'Превлачење за премотавање';

  @override
  String get playerSwipeSeekDescription =>
      'Превуци налево или надесно на плејеру за премотавање уназад или унапред док су контроле сакривене';

  @override
  String get invertGestureIndicators => 'Обрни индикаторе покрета';

  @override
  String get invertGestureIndicatorsDescription =>
      'Прикажи индикаторе осветљености и јачине звука на истој или супротној страни екрана од превлачења';

  @override
  String get gestureIndicatorSame => 'Исто';

  @override
  String get gestureIndicatorInverted => 'Обрнуто';

  @override
  String get osdButtons => 'Дугмад плејера';

  @override
  String get osdButtonsDescription =>
      'Изаберите која дугмад ће плејер приказивати';

  @override
  String get osdButtonsSectionDescription =>
      'Контроле репродукције су увек приказане. Све остало бирате сами, а свака врста уређаја има сопствену листу.';

  @override
  String get detailButtons => 'Дугмад за радње';

  @override
  String get detailButtonsDescription =>
      'Изаберите која дугмад ће се приказивати на екрану са детаљима';

  @override
  String get detailButtonsSectionDescription =>
      'Дугме за репродукцију је увек прво, а закључана дугмад су увек приказана. Све остало бирате сами, а свака врста уређаја има сопствену листу.';

  @override
  String get actionButtonsOnScreen => 'Дугмад за радње на екрану';

  @override
  String get actionButtonsOnScreenDescription =>
      'Подесите колико ће се дугмади за радње приказивати пре него што пређу у мени „Још радњи“.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage приказује највише 5 дугмади, Quick Look 6, а Frost 5 или 6 у зависности од екрана. Остала су под „Више“.';

  @override
  String get actionButtonsOnScreenAuto => 'Аутоматски (подразумевано за тему)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (само репродукција)';

  @override
  String get actionButtonsOnScreenAll => 'Сва (хоризонтално померање)';

  @override
  String get detailMetadata => 'Ред метаподатака';

  @override
  String get detailMetadataDescription =>
      'Изаберите и промените редослед метаподатака који се приказују на екрану са детаљима';

  @override
  String get detailMetadataSectionDescription =>
      'Укључите или искључите ставке метаподатака и одредите редослед којим ће се приказивати на екрану са детаљима. Свака врста уређаја има сопствену листу.';

  @override
  String get detailMetadataYear => 'Година издања';

  @override
  String get detailMetadataParentalRating => 'Старосна ознака';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Трајање и сезоне';

  @override
  String get detailMetadataStatus => 'Статус серије';

  @override
  String get detailMetadataStatusSubtitle =>
      'Приказује да ли се серија наставља, завршена је или се враћа';

  @override
  String get detailMetadataGenres => 'Жанрови';

  @override
  String get detailMetadataSeerrAvailability =>
      'Доступност на сервису Сир (Seerr)';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Приказује статус захтева и доступност медија из сервиса Сир (Seerr)';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Предстојеће епизоде';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Користи Сонар (Sonarr) и Ти-Ем-Ди-Би (TMDB) за приказ предстојећих датума изласка';

  @override
  String get detailSections => 'Одељци';

  @override
  String get detailSectionsDescription =>
      'Изаберите које делове екрана са детаљима желите да прикажете';

  @override
  String get detailSectionsScreenDescription =>
      'На списку су само одељци које може да прикаже тренутни стил екрана са детаљима. Скривањем одељка сакривате га у сваком стилу који га садржи.';

  @override
  String get detailSectionGroupHeader => 'Заглавље';

  @override
  String get detailSectionGroupSections => 'Одељци';

  @override
  String get detailSectionGroupPerson => 'Странице особа';

  @override
  String get detailSectionGroupCollection => 'Странице колекција';

  @override
  String get detailSectionGroupOther => 'Остало';

  @override
  String get detailSectionLogo => 'Лого';

  @override
  String get detailSectionLogoSubtitle =>
      'Када је искључено, приказује наслов као текст';

  @override
  String get detailSectionTagline => 'Слоган';

  @override
  String get detailSectionPoster => 'Постер';

  @override
  String get detailSectionVersionBadge => 'Ознака верзије';

  @override
  String get detailSectionUpNext => 'Следеће';

  @override
  String get detailSectionLyrics => 'Текст песме';

  @override
  String get detailSectionCast => 'Глумачка екипа';

  @override
  String get detailSectionCastSubtitle =>
      'Приказује се и на страницама колекција';

  @override
  String get detailSectionCrew => 'Редитељи и сценаристи';

  @override
  String get detailSectionStudios => 'Студији';

  @override
  String get detailSectionChapters => 'Поглавља';

  @override
  String get detailSectionExtras => 'Додаци';

  @override
  String get detailSectionCollections => 'Колекције';

  @override
  String get detailSectionMoreLikeThis => 'Слично овоме';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Такође слични албуми и извођачи';

  @override
  String get detailSectionMoreEpisodes => 'Још епизода';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'На страницама епизода';

  @override
  String get detailSectionMediaInfo => 'Информације о медију';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Провера датотеке, токова и директне репродукције';

  @override
  String get detailSectionSeerrGenresTags => 'Жанрови и ознаке';

  @override
  String get detailSectionSeerrStats => 'Статистика';

  @override
  String get detailSectionSeerrStreaming => 'Стриминг сервиси';

  @override
  String get seerrStreamingOn => 'Доступно на';

  @override
  String get detailSectionSeerrRecommendations => 'Препоруке';

  @override
  String get detailSectionSeerrSimilar => 'Слични наслови';

  @override
  String get detailSectionSeerrCollection => 'Банер колекције';

  @override
  String get detailSectionSeerrPersonAppearances => 'Појављивања';

  @override
  String get detailSectionSeerrPersonCrew => 'Ангажмани у филмској екипи';

  @override
  String get detailSectionPersonPagesSubtitle => 'На страницама особа';

  @override
  String get detailSectionBiography => 'Биографија';

  @override
  String get detailSectionBirthplace => 'Место рођења';

  @override
  String get detailSectionPersonLinks => 'Линкови';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB и друштвене мреже';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Приказује се на страницама које Minimalist препушта стилу Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Гостовања';

  @override
  String get detailSectionMusicVideos => 'Музички спотови';

  @override
  String get detailSectionPlaylistOrder => 'Редослед на плејлисти';

  @override
  String get detailSectionBookGenres => 'Жанрови књиге';

  @override
  String get detailSectionPhotoExif => 'Детаљи фотографије';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Следећа: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Данас';

  @override
  String get upcomingEpisodeTomorrow => 'Сутра';

  @override
  String get radarrCalendarRow => 'Предстојећи филмови (Radarr)';

  @override
  String get sonarrCalendarRow => 'Предстојеће серије (Sonarr)';

  @override
  String get mergedCalendarRow => 'Предстојећа издања';

  @override
  String get arrCalendarsRowSubtitle => 'Календари сервиса Radarr и Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr календар';

  @override
  String get sonarrCalendarRowSubtitle => 'Календар сервиса Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'За $days дана',
      few: 'За $days дана',
      one: 'За $days дан',
      zero: 'Данас',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Биоскоп';

  @override
  String get calendarReleaseDigital => 'Дигитални';

  @override
  String get calendarReleasePhysical => 'Физичко издање';

  @override
  String get upcomingCalendars => 'Календари предстојећих издања';

  @override
  String get upcomingCalendarsDescription =>
      'Изабери шта приказују редови за Radarr и Sonarr.';

  @override
  String get radarrCalendarShowCinema =>
      'Прикажи предстојеће биоскопске премијере';

  @override
  String get radarrCalendarShowDigital =>
      'Прикажи предстојећа дигитална издања';

  @override
  String get radarrCalendarShowPhysical => 'Прикажи предстојећа физичка издања';

  @override
  String get calendarShowReleaseDate =>
      'Прикажи датум изласка на почетном екрану';

  @override
  String get radarrCalendarHideDownloaded =>
      'Сакриј филмове који су већ на серверу';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Прикажи податке о епизоди';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Сакриј епизоде које су већ на серверу';

  @override
  String get mergeRadarrSonarrCalendars => 'Споји календаре Sonarr и Radarr';

  @override
  String get moveUp => 'Помери нагоре';

  @override
  String get moveDown => 'Помери надоле';

  @override
  String get buttonOrderHint =>
      'Користите стрелице да промените редослед. На даљинском управљачу притисните лево или десно да померите означено дугме. Када неко дугме искључите, оно ће бити померено испод осталих.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Приказује се само током заједничког гледања';

  @override
  String get orientationLock => 'Закључавање оријентације';

  @override
  String get fullscreen => 'Цео екран';

  @override
  String get audioBehavior => 'Понашање звука';

  @override
  String get downmixToStereo => 'Свођење на стерео';

  @override
  String get defaultAudioLanguage => 'Подразумевани језик звука';

  @override
  String get fallbackAudioLanguage => 'Резервни језик звука';

  @override
  String get preferDefaultAudioTrack => 'Предност подразумеваном аудио-запису';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Изабери запис који је у датотеци означен као подразумевани пре упаривања језика.';

  @override
  String get preferAudioDescription => 'Предност аудио-описима';

  @override
  String get preferAudioDescriptionDescription =>
      'Дајте предност записима са аудио-описом у односу на уобичајене аудио-записе.';

  @override
  String get autoServerDefault => 'Аутоматски (подразумевано на серверу)';

  @override
  String get english => 'Енглески';

  @override
  String get spanish => 'Шпански';

  @override
  String get french => 'Француски';

  @override
  String get german => 'Немачки';

  @override
  String get italian => 'Италијански';

  @override
  String get portuguese => 'Португалски';

  @override
  String get japanese => 'Јапански';

  @override
  String get korean => 'Корејски';

  @override
  String get chinese => 'Кинески';

  @override
  String get russian => 'Руски';

  @override
  String get arabic => 'Арапски';

  @override
  String get hindi => 'Хинди';

  @override
  String get dutch => 'Холандски';

  @override
  String get swedish => 'Шведски';

  @override
  String get norwegian => 'Норвешки';

  @override
  String get danish => 'Дански';

  @override
  String get finnish => 'Фински';

  @override
  String get polish => 'Пољски';

  @override
  String get ac3Passthrough => 'Прослеђивање АЦ-3 (AC3)';

  @override
  String get dtsPassthrough => 'Прослеђивање ДТС-а (DTS)';

  @override
  String get trueHdSupport => 'Подршка за Тру-ХД (TrueHD)';

  @override
  String get enableDtsPassthrough =>
      'Прослеђује ДТС (DTS) звук као битски ток искључиво АВ-пријемнику (AVR); неопходни су пријемник који подржава овај формат и изворни ДТС (DTS) запис.';

  @override
  String get settingsAudioFallbackCodec => 'Резервни аудио-кодек';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Изаберите циљни формат у који ће се транскодирати вишеканални звук када изворни ток не може да се репродукује директно нити да се проследи.';

  @override
  String get transcodeAudioCodecs => 'Аудио кодеци за транскодирање';

  @override
  String get transcodeAudioCodecsDescription =>
      'Сервер претвара звук у овим форматима уместо да га шаље у изворном облику.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Аутоматско откривање\n(препоручено)';

  @override
  String get settingsAudioFallbackCodecAac => 'ААЦ (AAC)\n(подразумевано)';

  @override
  String get settingsAudioFallbackCodecAc3 =>
      'АЦ-3 (AC3)\n(Долби дигитал (Dolby Digital))';

  @override
  String get settingsAudioFallbackCodecEac3 =>
      'Е-АЦ-3 (EAC3)\n(Долби дигитал плус (Dolby Digital Plus))';

  @override
  String get settingsAudioFallbackCodecMp3 => 'МП3 (MP3)\n(само стерео)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Опус (Opus)\n(ефикасан)';

  @override
  String get settingsAudioFallbackCodecFlac => 'ФЛАК (FLAC)\n(без губитака)';

  @override
  String get settingsMaxAudioChannels => 'Највећи број аудио-канала';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Подесите највећи број канала које ваш аудио-систем подржава. Вишеканални токови који премашују ово ограничење биће сведени на мањи број канала или транскодирани.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Аутоматско откривање\n(подразумевано за хардвер)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 моно';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 стерео';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 окружујући звук';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 квадрофонија';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 окружујући звук';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 окружујући звук';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 окружујући звук';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 окружујући звук';

  @override
  String get settingsAudioPassthroughAdvanced => 'Прослеђивање (напредно)';

  @override
  String get settingsAudioCodecPassthrough => 'Прослеђивање кодека';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Омогућите само формате које подржавају ваш АВ-пријемник (AVR) или ХДМИ (HDMI) уређај који прима сигнал.';

  @override
  String get settingsAudioEac3Passthrough => 'Прослеђивање Е-АЦ-3 (EAC3)';

  @override
  String get settingsAudioDtsCorePassthrough =>
      'Прослеђивање ДТС-језгра (DTS Core)';

  @override
  String get settingsAudioDtsHdPassthrough =>
      'Прослеђивање ДТС-ХД МА (DTS-HD MA)';

  @override
  String get settingsAudioPassthroughMode => 'Прослеђивање';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Како компримовани окружујући звук стиже до телевизора или пријемника.';

  @override
  String get settingsAudioDelayDecoded => 'Кашњење звука (декодирано)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Примењује се на сваки видео када овај уређај декодира звук. Негативна вредност пушта звук раније.';

  @override
  String get settingsAudioDelayPassthrough => 'Кашњење звука (директни пролаз)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Примењује се на сваки видео када се звук прослеђује директно на ТВ или рисивер. Негативна вредност пушта звук раније.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Искључено (увек декодирај на овом уређају)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Аутоматски (усклади са откривеном подршком уређаја)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Ручно (изаберите формате испод)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Твој Apple уређај сам одлучује који звук стиже до рисивера неизмењен. DTS и TrueHD се увек прво декодирају на уређају.';

  @override
  String get settingsAudioPassthroughOutput => 'Излаз за прослеђивање';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Ко пакује битске токове за ХДМИ (HDMI) везу. Ако на овом уређају нема звука при прослеђивању или звук прекида, испробајте пакер апликације.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Аутоматски, системски пакер (АудиоТрак РАВ (AudioTrack RAW))';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Пакер апликације (АудиоТрак ИЕЦ (AudioTrack IEC))';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Апликација (ИЕЦ (IEC))';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Паковање у апликацији само за TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Апликација (само TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Ради са већином телевизора и рисивера. Почни одавде.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Испробај ово ако директни пролаз нема звука или прекида уз опцију „Аутоматски“.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Испробај ово ако се TrueHD пушта без Atmos звука уз опцију „Аутоматски“, али се други формати не покрећу уз паковање у апликацији.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Декодирај директни пролаз без звука';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Ако излаз не може да пусти запис директним пролазом и остане без звука, декодирај га на овом уређају.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Сведите сав декодирани звук на два канала.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Прослеђује Е-АЦ-3 (E-AC-3) као битски ток, укључујући Долби Атмос (Dolby Atmos) (ЈОЦ (JOC)).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Прослеђује ДТС-ХД (DTS-HD) као битски ток, укључујући ДТС:Икс (DTS:X).';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Прослеђује Тру-ХД (TrueHD) као битски ток, укључујући Долби Атмос (Dolby Atmos).';

  @override
  String get settingsAudioTrueHdPassthrough => 'Прослеђивање Тру-ХД (TrueHD)';

  @override
  String get settingsDetectedAudioCapabilities => 'Откривене аудио-могућности';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Снимак тренутних могућности још није доступан.';

  @override
  String get settingsAudioRouteLabel => 'Путања';

  @override
  String get settingsAudioDecodeLabel => 'Декодирање';

  @override
  String get settingsAudioPassthroughLabel => 'Прослеђивање';

  @override
  String get settingsAudioHdRoute => 'Путања за звук високе резолуције';

  @override
  String get settingsAudioRouteHdmi => 'ХДМИ (HDMI)';

  @override
  String get settingsAudioRouteArc => 'АРЦ (ARC)';

  @override
  String get settingsAudioRouteEarc => 'еАРЦ (eARC)';

  @override
  String get settingsAudioRouteBluetooth => 'Блутут (Bluetooth)';

  @override
  String get settingsAudioRouteSpeaker => 'Звучник';

  @override
  String get settingsAudioRouteHeadphones => 'Слушалице';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count канала ПЦМ (PCM)';
  }

  @override
  String get nightMode => 'Ноћни режим';

  @override
  String get compressDynamicRange => 'Компресија динамичког опсега';

  @override
  String get advancedMpv => 'Напредна подешавања мпв-а (mpv)';

  @override
  String get enableCustomMpvConf => 'Омогући прилагођену датотеку mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Примени кориснички наведену конфигурацију mpv.conf пре почетка репродукције';

  @override
  String get unsafeAdvancedMpvOptions =>
      'Небезбедне напредне опције за мпв (mpv)';

  @override
  String get unsafeMpvOptionsDescription =>
      'Дозволи шири скуп опција за мпв (mpv). То може да поремети репродукцију.';

  @override
  String get hardwareDecoding => 'Хардверско декодирање';

  @override
  String get hardwareDecodingSubtitle =>
      'Може да побољша перформансе, али и да изазове проблеме са репродукцијом на неким уређајима.';

  @override
  String get nextUpAndQueuing => 'Следеће и ред за репродукцију';

  @override
  String get nextUpDisplay => 'Приказ следеће ставке';

  @override
  String get extended => 'Проширено';

  @override
  String get minimal => 'Минимално';

  @override
  String get nextUpTimeout => 'Време приказа следеће ставке';

  @override
  String secondsValue(int value) {
    return '$value с';
  }

  @override
  String get mediaQueuing =>
      'Додавање медијског садржаја у ред за репродукцију';

  @override
  String get autoQueueNextEpisodes =>
      'Аутоматски додај следеће епизоде у ред за репродукцију';

  @override
  String get stillWatchingPrompt => 'Упит „Још увек гледате?“';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'После $episodes епизода / $hours ч';
  }

  @override
  String get resumeAndSkip => 'Наставак и прескакање';

  @override
  String get resumeRewind => 'Премотавање при наставку';

  @override
  String get unpauseRewind => 'Премотавање при наставку после паузе';

  @override
  String get fiveSeconds => '5 секунди';

  @override
  String get tenSeconds => '10 секунди';

  @override
  String get fifteenSeconds => '15 секунди';

  @override
  String get thirtySeconds => '30 секунди';

  @override
  String get skipBackLength => 'Дужина прескакања уназад';

  @override
  String get skipForwardLength => 'Дужина прескакања унапред';

  @override
  String get customMpvConfPath => 'Путања до прилагођене датотеке mpv.conf';

  @override
  String get notSetMpvConf =>
      'Није подешено. Мунфин (Moonfin) ће покушати да пронађе подразумевану датотеку mpv.conf у фасциклама апликације или података.';

  @override
  String get selectMpvConf => 'Изабери mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Подешавања стила (величина, боја, померај) примењују се на текстуалне титлове (СРТ (SRT), ВТТ (VTT), ТТМЛ (TTML)). Титлови АСС/ССА (ASS/SSA) користе сопствени уграђени стил, осим ако је опција „Директна репродукција АСС/ССА (ASS/SSA)“ искључена. Титловима у облику битмапе (ПГС (PGS), ДВБ (DVB), Вобсаб (VobSub)) није могуће мењати стил.';

  @override
  String get defaultSubtitleLanguage => 'Подразумевани језик титлова';

  @override
  String get subtitleDownloadLanguages => 'Језици за преузимање титлова';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Језици за претрагу при преузимању титлова, највише 5. „Аутоматски“ претражује један језик изабран на основу подразумеваног језика титлова или самог видеа.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Жељени језик секундарног титла';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Прикажи истовремено и други запис титла. Мени титлова ће тада прво питати да ли бираш примарни или секундарни запис';

  @override
  String get defaultToNoSubtitles => 'Подразумевано без титлова';

  @override
  String get turnOffSubtitlesByDefault => 'Подразумевано искључи титлове';

  @override
  String get subtitleSize => 'Величина титлова';

  @override
  String get primarySubtitleSlot => 'Примарни запис';

  @override
  String get secondarySubtitleSlot => 'Секундарни запис';

  @override
  String get secondarySubtitleTrack => 'Секундарни титлови';

  @override
  String get secondaryDelayAdjustment => 'Подешавање кашњења секундарног титла';

  @override
  String decreaseValue(String setting) {
    return 'Смањи: $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Повећај: $setting';
  }

  @override
  String get textFillColor => 'Боја испуне текста';

  @override
  String get backgroundColor => 'Боја позадине';

  @override
  String get textStrokeColor => 'Боја контуре текста';

  @override
  String get subtitleCustomization => 'Прилагођавање титлова';

  @override
  String get subtitleCustomizationDescription => 'Прилагодите изглед титлова';

  @override
  String get subtitleMode => 'Режим титлова';

  @override
  String get subtitleModeFlagged => 'Означени';

  @override
  String get subtitleModeAlways => 'Увек';

  @override
  String get subtitleModeForeign => 'Страни језик';

  @override
  String get subtitleModeForced => 'Принудни';

  @override
  String get subtitleModeFlaggedDescription =>
      'Репродукује титлове који су у метаподацима медијске датотеке означени као „подразумевани“ или „принудни“.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Аутоматски учитава и приказује титлове сваки пут када започне репродукција видео-снимка.';

  @override
  String get subtitleModeForeignDescription =>
      'Аутоматски укључује титлове ако је подразумевани аудио-запис на страном језику.';

  @override
  String get subtitleModeForcedDescription =>
      'Учитава само титлове који су изричито означени метаподатком за принудни приказ.';

  @override
  String get subtitleModeNoneDescription =>
      'Потпуно онемогућава аутоматско учитавање титлова.';

  @override
  String get fallbackSubtitleLanguage => 'Резервни језик титлова';

  @override
  String get subtitleStream => 'Ток титлова';

  @override
  String get subtitlePreviewText => 'Брза смеђа лисица прескаче лењог пса';

  @override
  String get verticalOffset => 'Вертикални померај';

  @override
  String get pgsDirectPlay => 'Директна репродукција ПГС (PGS)';

  @override
  String get directPlayPgsSubtitles => 'Директно репродукуј ПГС (PGS) титлове';

  @override
  String get assSsaDirectPlay => 'Директна репродукција АСС/ССА (ASS/SSA)';

  @override
  String get directPlayAssSsaSubtitles =>
      'Директно репродукуј АСС/ССА (ASS/SSA) титлове';

  @override
  String get white => 'Бела';

  @override
  String get black => 'Црна';

  @override
  String get yellow => 'Жута';

  @override
  String get green => 'Зелена';

  @override
  String get cyan => 'Цијан';

  @override
  String get red => 'Црвена';

  @override
  String get transparent => 'Провидна';

  @override
  String get semiTransparentBlack => 'Полупровидна црна';

  @override
  String get semiTransparentWhite => 'Полупровидна бела';

  @override
  String get lightGray => 'Светлосива';

  @override
  String get darkGray => 'Тамносива';

  @override
  String get blue => 'Плава';

  @override
  String get magenta => 'Магента';

  @override
  String get global => 'Општи';

  @override
  String get desktop => 'Рачунар';

  @override
  String get mobile => 'Мобилни';

  @override
  String get tv => 'ТВ';

  @override
  String loadedProfileSettings(String profile) {
    return 'Подешавања профила $profile су учитана.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Учитавање подешавања профила $profile није успело.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Локална подешавања су синхронизована са профилом $profile.';
  }

  @override
  String get syncing => 'Синхронизација...';

  @override
  String resetProfileTitle(String profile) {
    return 'Вратити профил $profile на подразумеване вредности?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Овим се профил $profile брише са сервера, а сва синхронизована подешавања на овом уређају враћају на подразумеване вредности.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Овим се са сервера бришу сви сачувани профили, а сва синхронизована подешавања на овом уређају враћају на подразумеване вредности.';

  @override
  String profileReset(String profile) {
    return 'Профил $profile је враћен на подразумеване вредности.';
  }

  @override
  String get resetRatingsTitle =>
      'Вратити подешавања оцена на подразумеване вредности?';

  @override
  String get resetRatingsDescription =>
      'Овим се сва подешавања оцена враћају на подразумеване вредности, укључујући то који се извори приказују и којим редоследом.';

  @override
  String get ratingsReset =>
      'Подешавања оцена су враћена на подразумеване вредности.';

  @override
  String failedToResetProfile(String profile) {
    return 'Враћање профила $profile на подразумеване вредности није успело.';
  }

  @override
  String get profileSyncHidden => 'Синхронизација профила је скривена';

  @override
  String get enablePluginSyncDescription =>
      'Укључите синхронизацију са серверским додатком у подешавањима додатака да би се овде приказале контроле профила.';

  @override
  String get quality => 'Квалитет';

  @override
  String get defaultDownloadQuality => 'Подразумевани квалитет преузимања';

  @override
  String get network => 'Мрежа';

  @override
  String get wifiOnlyDownloads => 'Преузимања само преко вај-фаја (WiFi)';

  @override
  String get tvOfflineDownloads => 'Омогући преузимања за коришћење ван мреже';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Прикажи радње за преузимање на страницама ставки';

  @override
  String get reportDownloadsActivity => 'Прикажи преузимања на серверу';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Омогући администратору сервера да на контролној табли види ваша транскодирана преузимања';

  @override
  String get onlyDownloadOnWifi =>
      'Преузимај само када је уређај повезан на вај-фај (WiFi)';

  @override
  String get storage => 'Складиште';

  @override
  String get storageUsed => 'Заузет простор';

  @override
  String get manage => 'Управљај';

  @override
  String get calculating => 'Израчунавање...';

  @override
  String get downloadLocation => 'Локација преузимања';

  @override
  String get defaultLabel => 'Подразумевано';

  @override
  String get sdCard => 'СД (SD) картица';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Андроид (Android) дозвољава Мунфину (Moonfin) да уписује само у фасцикле које припадају апликацији, а овај уређај нема преносиво складиште. Укључите опцију „Сачувај у фасциклу за преузимања“ изнад да би преузимања била на месту доступном другим апликацијама.';

  @override
  String get saveToDownloadsFolder => 'Сачувај у фасциклу за преузимања';

  @override
  String get downloadsVisibleToOtherApps =>
      'Downloads/Moonfin — видљиво другим апликацијама';

  @override
  String get dangerZone => 'Зона опасности';

  @override
  String get clearAllDownloads => 'Обриши сва преузимања';

  @override
  String get original => 'Оригинални';

  @override
  String get changeDownloadLocation => 'Промени локацију преузимања';

  @override
  String get changeDownloadLocationDescription =>
      'Нова преузимања биће сачувана у изабраној фасцикли. Постојећа преузимања остаће на тренутној локацији и њима можете управљати у подешавањима складишта.';

  @override
  String get confirm => 'Потврди';

  @override
  String get cannotWriteToFolder =>
      'Није могуће уписивати у изабрану фасциклу. Изаберите другу локацију или одобрите приступ складишту.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Сачувати у фасциклу за преузимања?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Преузети медијски садржај биће сачуван у фасцикли Downloads/Moonfin на вашем уређају. Те датотеке биће видљиве другим апликацијама, као што су галерија или музички плејер.\n\nПостојећа преузимања остаће на тренутној локацији.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Транскодирање: преостало време није доступно';

  @override
  String get enable => 'Омогући';

  @override
  String get clearAllDownloadsWarning =>
      'Овим ће бити обрисан сав преузети медијски садржај и то се не може опозвати.';

  @override
  String get clearAll => 'Обриши све';

  @override
  String get navigationStyle => 'Стил навигације';

  @override
  String get topBar => 'Горња трака';

  @override
  String get leftSidebar => 'Лева бочна трака';

  @override
  String get showShuffleButton => 'Прикажи дугме за насумичну репродукцију';

  @override
  String get showGenresButton => 'Прикажи дугме за жанрове';

  @override
  String get showFavoritesButton => 'Прикажи дугме за омиљене ставке';

  @override
  String get showLiveTvButton => 'Прикажи дугме за ТВ уживо';

  @override
  String get showDownloadsButton => 'Прикажи дугме за преузимања';

  @override
  String get showLibrariesInButton => 'Прикажи библиотеке на траци са алаткама';

  @override
  String get showLibrariesIndividually => 'Прикажи библиотеке појединачно';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Прикажи сваку библиотеку као засебно дугме у навигационој траци уместо у менију „Библиотеке“';

  @override
  String get navbarAlwaysExpanded => 'Увек прикажи ознаке навигационе траке';

  @override
  String get showSeerrButton => 'Прикажи дугме Сир (Seerr)';

  @override
  String get navbarOpacity => 'Непрозирност навигационе траке';

  @override
  String get navbarColor => 'Боја навигационе траке';

  @override
  String get mediaBarOverlayColor => 'Боја прекривног слоја';

  @override
  String get mediaBarOverlayOpacity => 'Непрозирност прекривног слоја';

  @override
  String get gray => 'Сива';

  @override
  String get darkBlue => 'Тамноплава';

  @override
  String get purple => 'Љубичаста';

  @override
  String get teal => 'Плавозелена';

  @override
  String get navy => 'Морнарскоплава';

  @override
  String get charcoal => 'Угљеносива';

  @override
  String get brown => 'Смеђа';

  @override
  String get darkRed => 'Тамноцрвена';

  @override
  String get darkGreen => 'Тамнозелена';

  @override
  String get slate => 'Шкриљастосива';

  @override
  String get indigo => 'Индиго';

  @override
  String get libraryDisplay => 'Приказ библиотеке';

  @override
  String get posterLabel => 'Плакат';

  @override
  String get thumbnailLabel => 'Сличица';

  @override
  String get bannerLabel => 'Банер';

  @override
  String get overridePerLibrarySettings =>
      'Замени подешавања појединачних библиотека';

  @override
  String get applyImageTypeToAllLibraries =>
      'Примени тип слике на све библиотеке';

  @override
  String get multiServerLibraries => 'Библиотеке са више сервера';

  @override
  String get showLibrariesFromAllServers =>
      'Прикажи библиотеке са свих повезаних сервера';

  @override
  String get mergeLibrariesByType => 'Споји библиотеке филмова и серија';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Када су библиотеке са више сервера укључене, прикажи једну библиотеку „Филмови“ и једну библиотеку „Серије“ за све сервере. Наслов који постоји на више сервера приказује се једном.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На $count сервера',
      few: 'На $count сервера',
      one: 'На $count серверу',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Није промењено на серверима: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Недавно додато и објављено';

  @override
  String get hideWatchedInRecentRows => 'Сакриј одгледано';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Сакриј одгледани садржај из редова „Недавно додато“ и „Недавно објављено“ на почетној страни.';

  @override
  String get mergeRecentRowsByType =>
      'Обједини редове недавних ставки по врсти';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Обједини засебне библиотеке исте врсте у редовима „Недавно додато“ и „Недавно објављено“ на почетној страници.';

  @override
  String get libraryView => 'Приказ библиотеке';

  @override
  String get libraryStyle => 'Стил видео-библиотеке';

  @override
  String get libraryStyleDescription =>
      '„Класични“ је изворно заглавље са дугмадима у облику иконица. „Модерни“ смешта претрагу и дугмад са називима за сортирање, груписање и филтрирање у једну траку. „Усидрени“ премешта контроле и слова у бочни панел.';

  @override
  String get libraryStyleDescriptionPhone =>
      '„Класични“ је изворно заглавље са дугмадима у облику иконица. „Модерни“ додаје чипове са називима за сортирање, груписање и филтрирање испод претраге. „Усидрени“ држи контроле у траци на дну екрана.';

  @override
  String get libraryStyleClassic => 'Класични';

  @override
  String get libraryStyleModern => 'Модерни';

  @override
  String get libraryStyleDocked => 'Усидрена';

  @override
  String get bookLibraryStyle => 'Стил библиотеке књига';

  @override
  String get bookLibraryStyleDescription =>
      '„Класични“ приказује изворне полице испод истакнутог наслова. „Читаоница“ на великим картицама истиче оно што тренутно читаш. „Књижара“ приказује целу библиотеку у мрежи.';

  @override
  String get bookLibraryStyleClassic => 'Класични';

  @override
  String get bookLibraryStyleReadingRoom => 'Читаоница';

  @override
  String get bookLibraryStyleBookstore => 'Књижара';

  @override
  String get musicLibraryStyle => 'Стил музичке библиотеке';

  @override
  String get musicLibraryStyleDescription =>
      '„Класични“ приказује изворне редове испод картице „Брзи повратак“. „Брзи приступ“ почиње мрежом твојих недавних албума и плејлиста. „Имерзивни“ на прво место ставља албум који тренутно слушаш.';

  @override
  String get musicLibraryStyleClassic => 'Класични';

  @override
  String get musicLibraryStyleQuickAccess => 'Брзи приступ';

  @override
  String get musicLibraryStyleImmersive => 'Имерзивно';

  @override
  String get jumpBackIn => 'Настави слушање';

  @override
  String get yourPlaylists => 'Твоје плејлисте';

  @override
  String get fromThisAlbum => 'Са овог албума';

  @override
  String get searchMusic => 'Претражи музику';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count серијала',
      few: '$count серијала',
      one: '$count серијал',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count у току';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Прегледај све наслове ($count)',
      few: 'Прегледај све наслове ($count)',
      one: 'Прегледај све наслове ($count)',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Претражи књиге';

  @override
  String get libraryShowLabel => 'Прикажи';

  @override
  String get libraryAToZ => 'А до Ш';

  @override
  String get libraryJumpToLetter => 'Пређи на слово';

  @override
  String get groupItemsIntoCollections => 'Групиши ставке у колекције';

  @override
  String get hideCollectionAssociatedItems =>
      'Сакриј ставке библиотеке повезане са колекцијама приликом прегледања библиотека';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Обавештење о груписању ставки библиотеке';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Да бисте користили ово подешавање, уверите се да су у подешавањима приказа ваше библиотеке на серверу Џелифин (Jellyfin) или Емби (Emby) омогућене опције „Групиши филмове у колекције“ и/или „Групиши серије у колекције“.';

  @override
  String get libraryVisibility => 'Видљивост библиотеке';

  @override
  String get libraryVisibilityDescription =>
      'Укључите или искључите видљивост сваке библиотеке на почетној страници. Поново покрените Мунфин (Moonfin) да би промене ступиле на снагу.';

  @override
  String get showInNavigation => 'Прикажи у навигацији';

  @override
  String get showInLatestMedia =>
      'Прикажи међу недавно додатим/објављеним медијима';

  @override
  String get libraryOrder => 'Редослед библиотека';

  @override
  String get libraryOrderSubtitle => 'Изаберите редослед својих библиотека';

  @override
  String get libraryOrderDescription =>
      'Ваше библиотеке се овим редоследом приказују у одељку „Моји медији“, редовима недавно додатих ставки и на навигационој траци. Редослед се чува на вашем серверском налогу, па га користе и друге апликације у које се пријавите.';

  @override
  String get libraryOrderTvHint =>
      'Притисните лево или десно да померите истакнуту библиотеку.';

  @override
  String get libraryOrderSaveFailed =>
      'Није могуће сачувати редослед библиотека';

  @override
  String get sourceLibraries => 'Изворне библиотеке';

  @override
  String get sourceCollections => 'Изворне колекције';

  @override
  String get excludedGenres => 'Искључени жанрови';

  @override
  String get selectAll => 'Изабери све';

  @override
  String itemsSelected(int count) {
    return 'Изабрано: $count';
  }

  @override
  String get mediaBar => 'Медијска трака';

  @override
  String get mediaSources => 'Извори медија';

  @override
  String get behavior => 'Понашање';

  @override
  String get seconds => 'секунде';

  @override
  String get mediaBarMode => 'Стил медијске траке';

  @override
  String get mediaBarModeDescription =>
      'Изаберите један од различитих стилова медијске траке или је искључите';

  @override
  String get peekHomeRows => 'Прикажи део редова на Почетној';

  @override
  String get peekHomeRowsDescription =>
      'Приказује горњу половину првог реда дуж дна медијске траке';

  @override
  String get mediaBarModeMoonfin => 'Мунфин (Moonfin)';

  @override
  String get mediaBarModeMakd => 'МакД (MakD)';

  @override
  String get mediaBarModeOff => 'Искључено';

  @override
  String get mediaBarModeBookshelf => 'Полица за књиге';

  @override
  String get mediaBarModeGallery => 'Галерија';

  @override
  String get mediaBarModeBanner => 'Банер';

  @override
  String get mediaBarModeAya => 'Аја (Aya)';

  @override
  String get enableMediaBar => 'Омогући медијску траку';

  @override
  String get showFeaturedContentSlideshow =>
      'Прикажи пројекцију истакнутог садржаја на почетној страници';

  @override
  String get contentType => 'Врста садржаја';

  @override
  String get mediaBarSourceType => 'Извор';

  @override
  String get mediaBarSourceRandom => 'Насумично';

  @override
  String get mediaBarSortOrder => 'Редослед сортирања';

  @override
  String get mediaBarSortOrderDescription =>
      'Редослед приказивања изабраних слајдова на медијској траци';

  @override
  String get mediaBarSortDefault => 'Подразумевано за извор';

  @override
  String get mediaBarSortRandom => 'Насумично';

  @override
  String get mediaBarSortDateAddedNewest => 'Датум додавања (од најновијег)';

  @override
  String get mediaBarSortDateAddedOldest => 'Датум додавања (од најстаријег)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Датум објављивања (прво најновије)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Датум објављивања (прво најстарије)';

  @override
  String get mediaBarNewReleaseBanner => 'Банер за нова издања';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Колико дуго се епизода након емитовања и даље сматра новом.';

  @override
  String get mediaBarNewSeries => 'Нова серија';

  @override
  String get mediaBarNewSeason => 'Нова сезона';

  @override
  String get mediaBarNewEpisode => 'Нова епизода';

  @override
  String get mediaBarNewEpisodes => 'Нове епизоде';

  @override
  String get mediaBarNewMovie => 'Нови филм';

  @override
  String get mediaBarNewReleasesSection => 'Нова издања';

  @override
  String get mediaBarSourceNewReleasesAll => 'Нова издања';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Означи нове серије, сезоне, епизоде и филмове.';

  @override
  String get mediaBarNewReleaseKinds => 'Ознаке';

  @override
  String get mediaBarNewEpisodeDays => 'Период за нову епизоду';

  @override
  String get mediaBarNewMovieDays => 'Период за нови филм';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Колико дуго филм остаје означен као нов након изласка. Биоскопски филмови често стижу на сервере неко време након премијере, па подеси дужи период него за епизоде.';

  @override
  String get mediaBarNewMovieDetail => 'Прикажи слоган';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Испод ознаке „Нови филм“ прикажи слоган филма. Ако га нема, ознака остаје сама.';

  @override
  String get mediaBarFollowedFirst => 'Прво праћене серије';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Прво се приказују серије које сте започели или означили као омиљене.';

  @override
  String get moviesAndTvShows => 'Филмови и ТВ серије';

  @override
  String get moviesOnly => 'Само филмови';

  @override
  String get tvShowsOnly => 'Само ТВ серије';

  @override
  String get itemCount => 'Број ставки';

  @override
  String get noneSelected => 'Ништа није изабрано';

  @override
  String get noneExcluded => 'Ниједан жанр није искључен';

  @override
  String get autoAdvance => 'Аутоматски прелазак';

  @override
  String get autoAdvanceSlides => 'Аутоматски пређи на следећи слајд';

  @override
  String get autoAdvanceInterval => 'Интервал аутоматског преласка';

  @override
  String get trailerPreview => 'Преглед трејлера';

  @override
  String get autoPlayTrailers =>
      'Аутоматски пусти трејлере у медијској траци након 3 секунде';

  @override
  String get trailerAudio => 'Звук трејлера';

  @override
  String get enableTrailerAudio => 'Омогући звук трејлера у медијској траци';

  @override
  String get trailerVolume => 'Јачина звука трејлера';

  @override
  String get trailerVolumeDescription =>
      'Јачина звука трејлера у медијској траци';

  @override
  String get trailerCaptions => 'Титлови трејлера';

  @override
  String get trailerCaptionsDescription =>
      'Прикажи титлове на трејлерима са Јутјуба (YouTube) у медијској траци';

  @override
  String get episodePreview => 'Преглед епизоде';

  @override
  String get mediaPreview => 'Преглед медија';

  @override
  String get episodePreviewDescription =>
      'Пусти преглед у трајању од 30 секунди у оквиру картица које су у фокусу, над којима је показивач или које су дуго притиснуте';

  @override
  String get mediaPreviewDescription =>
      'Пусти преглед у трајању од 30 секунди у оквиру картица које су у фокусу, над којима је показивач или које су дуго притиснуте';

  @override
  String get previewAudio => 'Звук прегледа';

  @override
  String get enablePreviewAudio => 'Омогући звук у прегледима медија';

  @override
  String get previewVolume => 'Јачина звука прегледа';

  @override
  String get previewVolumeDescription =>
      'Јачина звука при репродукцији прегледа на картицама';

  @override
  String get latestMedia => 'Недавно додати медији';

  @override
  String get recentlyReleased => 'Недавно објављено';

  @override
  String get recentlyReleasedSeriesType =>
      'Начин сортирања недавно објављених серија';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Сортирај редове недавно објављених серија на почетној страници према серији, последњој сезони или датуму емитовања последње епизоде';

  @override
  String get myMedia => 'Моји медији';

  @override
  String get myMediaSmall => 'Моји медији (мало)';

  @override
  String get continueWatching => 'Настави са гледањем';

  @override
  String get resumeAudio => 'Настави са слушањем';

  @override
  String get resumeBooks => 'Настави са читањем';

  @override
  String get activeRecordings => 'Активна снимања';

  @override
  String get playlists => 'Листе за репродукцију';

  @override
  String get liveTV => 'ТВ уживо';

  @override
  String get favoriteChannels => 'Омиљени канали';

  @override
  String get resetToDefaults => 'Врати подразумеване вредности';

  @override
  String get homeRowPosterSize =>
      'Величина плаката у реду на почетној страници';

  @override
  String get configureImageTypeForEachRow =>
      'Подесите врсту слике за сваки омогућени ред на почетној страници';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Обједини „Настави са гледањем“ и „Следеће“';

  @override
  String get combineBothRows =>
      'Обједини оба реда у један одељак на почетној страници';

  @override
  String get continueWatchingDefaultAction => 'Подразумевана радња';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Шта се дешава при избору ставке из реда „Настави гледање“ или „Следеће“';

  @override
  String get goToDetailsScreen => 'Отвори детаље';

  @override
  String get playImmediately => 'Пусти одмах';

  @override
  String get nextUpMaxDays => 'Највећи број дана у одељку „Следеће“';

  @override
  String get nextUpMaxDaysDescription =>
      'Колико дуго серија остаје у одељку „Следеће“ након што сте је последњи пут гледали';

  @override
  String daysValue(int days) {
    return '$days дана';
  }

  @override
  String get fullScreenRows => 'Проширени редови на почетној страници';

  @override
  String get fullScreenRowsDescription =>
      'Ограничи приказ на један ред почетне странице по екрану';

  @override
  String get homeRowsPadding => 'Размак између редова на почетној страници';

  @override
  String get homeRowsPaddingDescription =>
      'Прилагодите размак између редова на почетној страници';

  @override
  String get homeRowsPaddingClassic => 'Размак класичних редова';

  @override
  String get homeRowsPaddingModern => 'Размак модерних редова';

  @override
  String get homeRowsGenresAndStudios => 'Жанрови и студији';

  @override
  String get homeRowsExternalLists => 'Спољне листе';

  @override
  String get homeRowsStreamingServices => 'Стриминг сервиси';

  @override
  String get perRowSettings => 'Подешавања за сваки ред';

  @override
  String get autoLogin => 'Аутоматска пријава';

  @override
  String get lastUser => 'Последњи корисник';

  @override
  String get currentUser => 'Тренутни корисник';

  @override
  String get alwaysAuthenticate => 'Увек захтевај потврду идентитета';

  @override
  String get requirePasswordWithToken =>
      'Захтевај лозинку чак и када је токен сачуван';

  @override
  String get confirmExit => 'Потврди излазак';

  @override
  String get showConfirmationBeforeExiting => 'Прикажи потврду пре изласка';

  @override
  String get blockContentWithRatings =>
      'Блокирај садржај са следећим ознакама приступа:';

  @override
  String get noContentRatingsFound =>
      'На овом серверу још нису пронађене ознаке приступа садржају.';

  @override
  String get couldNotLoadServerRatings =>
      'Није могуће учитати ознаке приступа са сервера. Приказују се само сачуване ознаке.';

  @override
  String get couldNotRefreshRatings =>
      'Није могуће освежити ознаке приступа са сервера. Приказују се сачуване ознаке.';

  @override
  String get enablePinCode => 'Омогући ПИН код';

  @override
  String get pinSynced => 'PIN се синхронизује';

  @override
  String get pinResetFailed =>
      'PIN на серверу није могао да се обрише. Ако је и даље постављен, замоли администратора сервера да га уклони.';

  @override
  String get requirePinToAccess => 'Захтевај ПИН за приступ налогу';

  @override
  String get changePin => 'Промени ПИН';

  @override
  String get setNewPinCode => 'Постави нови ПИН код';

  @override
  String get removePin => 'Уклони ПИН';

  @override
  String get removePinProtection => 'Уклони заштиту ПИН кодом';

  @override
  String get screensaver => 'Чувар екрана';

  @override
  String get inAppScreensaver => 'Чувар екрана у апликацији';

  @override
  String get enableBuiltInScreensaver => 'Омогући уграђени чувар екрана';

  @override
  String get mode => 'Режим';

  @override
  String get libraryArt => 'Уметнички прикази библиотеке';

  @override
  String get logo => 'Лого';

  @override
  String get clock => 'Сат';

  @override
  String get timeout => 'Време до активирања';

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get dimmingLevel => 'Ниво затамњења';

  @override
  String get screensaverDuringAudio => 'Прикажи током музике и аудио-књига';

  @override
  String get screensaverDuringAudioDescription =>
      'Дозволи покретање чувара екрана током репродукције звука, да омот не би сатима остајао на екрану.';

  @override
  String get sleepAfterIdle => 'Дозволи мировање ТВ-а након';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Затвори Moonfin након овог времена без притиска дугмета, како би се покренули чувар екрана и тајмер за искључивање ТВ-а. Све што је паузирано прво се зауставља, тако да чува тачку наставка.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Након оволико времена без притиска на дугме, екран се препушта чувару екрана и подешавању мировања уређаја Apple TV. Moonfin остаје отворен, тако да можеш да наставиш тачно од места прекида.';

  @override
  String get maxAgeRating => 'Највиша старосна оцена';

  @override
  String get any => 'Било која';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Захтевај старосну оцену';

  @override
  String get onlyShowRatedContent => 'Прикажи само садржај са старосном оценом';

  @override
  String get displayClockDuringScreensaver =>
      'Приказуј сат током чувара екрана';

  @override
  String get clockModeStatic => 'Непомичан';

  @override
  String get clockModeBouncing => 'Одбијање';

  @override
  String get screensaverGeneralSettings => 'Општа подешавања';

  @override
  String get screensaverVisualComponents => 'Визуелне компоненте';

  @override
  String get screensaverLibraryContent => 'Садржај библиотеке';

  @override
  String get screensaverBackdrop => 'Позадина';

  @override
  String get screensaverBackdropBlack => 'Црна';

  @override
  String get screensaverBackdropMoonfin => 'Мунфин (Moonfin)';

  @override
  String get screensaverBackdropCalm => 'Смирена';

  @override
  String get screensaverBackdropNeonPulse => 'Неонски пулс';

  @override
  String get screensaverBackdropAurora => 'Аурора';

  @override
  String get screensaverAdditionalComponent => 'Додатна компонента';

  @override
  String get screensaverComponentMoonfinLogo => 'Лого Мунфина (Moonfin)';

  @override
  String get screensaverComponentRunner => 'Покретни елемент';

  @override
  String get screensaverComponentMovement => 'Кретање компоненте';

  @override
  String get screensaverComponentPosition => 'Положај компоненте';

  @override
  String get screensaverComponentSize => 'Величина компоненте';

  @override
  String get screensaverSourceLibrariesDefault => 'Све (подразумевано)';

  @override
  String get rottenTomatoesCritics =>
      'Ротен томејтос (Rotten Tomatoes) (критичари)';

  @override
  String get rottenTomatoesAudience =>
      'Ротен томејтос (Rotten Tomatoes) (публика)';

  @override
  String get imdb => 'ИМДБ (IMDb)';

  @override
  String get tmdb => 'ТМДБ (TMDB)';

  @override
  String get metacritic => 'Метакритик (Metacritic)';

  @override
  String get metacriticUser => 'Метакритик (Metacritic) (корисници)';

  @override
  String get trakt => 'Тракт (Trakt)';

  @override
  String get letterboxd => 'Летербоксд (Letterboxd)';

  @override
  String get myAnimeList => 'Мај аниме лист (MyAnimeList)';

  @override
  String get aniList => 'Анилист (AniList)';

  @override
  String get communityRating => 'Оцена заједнице';

  @override
  String get ratings => 'Оцене';

  @override
  String get additionalRatings => 'Додатне оцене';

  @override
  String get mdblistWatchingNow => 'Гледа се на MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return 'Гледа: $count';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return 'Тренутно гледа: $users · $movies филмова · $shows серија';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return 'Данас је гледало: $users · $movies филмова · $shows серија';
  }

  @override
  String get showMdbListAndTmdbRatings =>
      'Прикажи оцене са МДБЛиста (MDBList) и ТМДБ-а (TMDB)';

  @override
  String get ratingLabels => 'Ознаке оцена';

  @override
  String get showLabelsNextToIcons => 'Прикажи ознаке поред икона оцена';

  @override
  String get ratingBadges => 'Беџеви оцена';

  @override
  String get showDecorativeBadges => 'Прикажи украсне беџеве иза оцена';

  @override
  String get episodeRatings => 'Оцене епизода';

  @override
  String get showRatingsOnEpisodes => 'Прикажи оцене појединачних епизода';

  @override
  String get ratingSources => 'Извори оцена';

  @override
  String get ratingSourcesDescription =>
      'Омогућите и промените редослед извора оцена који се приказују у апликацији';

  @override
  String get pluginDetected => 'Додатак је откривен';

  @override
  String get pluginNotDetected => 'Додатак није откривен';

  @override
  String get pluginNotDetectedDescription =>
      'Додатак на серверу тренутно није откривен. Локална подешавања и даље користе сачуване вредности или уграђене подразумеване вредности.';

  @override
  String get moonbaseAddress => 'Адреса сервиса Moonbase';

  @override
  String get pluginConnected => 'Повезано';

  @override
  String pluginConnectedVersion(String version) {
    return 'Повезано, верзија $version';
  }

  @override
  String get pluginSyncOn => 'Синхронизација укључена';

  @override
  String get pluginSyncOff => 'Синхронизација искључена';

  @override
  String get syncProfileDescription =>
      'Овај уређај се синхронизује са изабраним профилом док не изабереш други.';

  @override
  String get profileAppliesEverywhere => 'Примењује се свуда';

  @override
  String get profileOverridesGlobal => 'Замењује глобална подешавања';

  @override
  String get profileThisDevice => 'Овај уређај';

  @override
  String get profileLoad => 'Учитај';

  @override
  String get profileLoadSubtitle => 'Са сервера на овај уређај';

  @override
  String get profileSaveSubtitle => 'Са овог уређаја на сервер';

  @override
  String resetNamedProfile(String profile) {
    return 'Ресетуј профил $profile';
  }

  @override
  String get recentRequests => 'Недавни захтеви';

  @override
  String get recentlyAdded => 'Недавно додато';

  @override
  String get trending => 'У тренду';

  @override
  String get popularMovies => 'Популарни филмови';

  @override
  String get movieGenres => 'Жанрови филмова';

  @override
  String get upcomingMovies => 'Предстојећи филмови';

  @override
  String get studios => 'Студији';

  @override
  String get popularSeries => 'Популарне серије';

  @override
  String get seriesGenres => 'Жанрови серија';

  @override
  String get upcomingSeries => 'Предстојеће серије';

  @override
  String get networks => 'Мреже';

  @override
  String get tags => 'Ознаке';

  @override
  String get genresAndTags => 'Жанрови и ознаке';

  @override
  String get seerrDiscoveryRows => 'Редови за откривање у Сиру (Seerr)';

  @override
  String get seerrDiscoverSliders => 'Клизачи за откривање у Сиру (Seerr)';

  @override
  String get yourWatchlist => 'Ваша листа за гледање';

  @override
  String get resetRowsToDefaults => 'Врати редове на подразумеване вредности';

  @override
  String get enableSeerr => 'Омогући Сир (Seerr)';

  @override
  String get showSeerrInNavigation =>
      'Прикажи Сир (Seerr) у навигацији (захтева додатак на серверу)';

  @override
  String get seerrUnavailable =>
      'Није доступно јер је подршка за Сир (Seerr) у додатку на серверу онемогућена.';

  @override
  String get nsfwFilter => 'Филтер за садржај за одрасле';

  @override
  String get hideAdultContent => 'Сакриј садржај за одрасле из резултата';

  @override
  String get showMissingCollectionItems =>
      'Прикажи ставке које недостају у колекцији';

  @override
  String get showMissingCollectionItemsDesc =>
      'Укључи ставке које недостају на страницама колекција';

  @override
  String get showSeerrAvailabilityBadges =>
      'Прикажи беџеве доступности Сира (Seerr)';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Прикажи беџеве доступности сезона на страницама са детаљима медија';

  @override
  String get seerrBadgeStyle => 'Стил значке';

  @override
  String get seerrBadgeStyleDescription =>
      'Значка приказује тачкицу сервиса Seerr у углу. Банер приказује статус дуж горње ивице постера.';

  @override
  String get seerrBadgeStyleBadge => 'Значка';

  @override
  String get seerrNotificationsSection => 'Обавештења';

  @override
  String get seerrNotifyNewRequestsTitle => 'Обавештења о новим захтевима';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Обавести ме када неко пошаље захтев';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Ажурирања захтева';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Одобрено, одбијено и додато у вашу библиотеку';

  @override
  String get seerrNotifyIssuesTitle => 'Ажурирања проблема';

  @override
  String get seerrNotifyIssuesSubtitle => 'Нови проблеми, одговори и решења';

  @override
  String get seerrNotifyNewMediaTitle => 'Додат је нови медијски садржај';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Све што се ново дода у библиотеку на серверу';

  @override
  String get seerrTestNotification => 'Пошаљи пробно обавештење';

  @override
  String get seerrTestNotificationDesc =>
      'Провери испоруку пуш обавештења у апликацији и у позадини';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString уређаја',
      few: '$countString уређаја',
      one: '$countString уређај',
    );
    return 'Послато на $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Обавештење у апликацији је послато. Пуш обавештења на серверу нису омогућена.';

  @override
  String get seerrTestNotificationFailed =>
      'Слање пробног обавештења није успело';

  @override
  String get seerrPushServerStatus => 'Пуш са сервера';

  @override
  String get seerrPushDeviceStatus => 'Пуш на уређају';

  @override
  String get seerrPushDeviceRegistered => 'Регистровано';

  @override
  String get seerrPushDeviceNotRegistered => 'Није регистровано';

  @override
  String get notificationsTitle => 'Обавештења';

  @override
  String get notificationsSettingsSubtitle =>
      'Обавештења са сервера, тихи сати и историја';

  @override
  String get notificationsSeerrLink =>
      'Изабери која обавештења о захтевима, проблемима и библиотеци желиш да примаш';

  @override
  String get notificationsLibrarySection => 'Библиотека';

  @override
  String get notificationsNewEpisodes => 'Нове епизоде';

  @override
  String get notificationsNewEpisodesDescription =>
      'За филмове увек стижу обавештења. Серије које гледаш су оне у омиљеним или започете.';

  @override
  String get notificationsNewEpisodesAll => 'Све серије';

  @override
  String get notificationsNewEpisodesWatching => 'Само серије које гледам';

  @override
  String get notificationsRecordings => 'Снимци';

  @override
  String get notificationsRecordingsSubtitle =>
      'Када се заказани снимак заврши или не успе';

  @override
  String get notificationsOtherSection => 'Остало';

  @override
  String get quietHours => 'Тихи сати';

  @override
  String get quietHoursSubtitle =>
      'Задржи обавештења на телефону и пошаљи један сажетак када се тихи сати заврше';

  @override
  String get quietHoursStart => 'Почиње';

  @override
  String get quietHoursEnd => 'Завршава се';

  @override
  String get notificationHistory => 'Историја обавештења';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString непрочитаних',
      few: '$countString непрочитана',
      one: '$countString непрочитано',
      zero: 'Нема непрочитаних',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Још нема обавештења';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString уређаја',
      few: '$countString уређаја',
      one: '$countString уређај',
    );
    return 'Послато на $_temp0.';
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
      other: '$countString уређаја више није регистровано и уклоњено је.',
      few: '$countString уређаја више нису регистрована и уклоњена су.',
      one: '$countString уређај више није регистрован и уклоњен је.',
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
      other: '$countString уређаја није било доступно.',
      few: '$countString уређаја нису била доступна.',
      one: '$countString уређај није био доступан.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Обавештење у апликацији је послато. Ниједан уређај није регистрован за пуш обавештења.';

  @override
  String get notificationChannelGeneral => 'Опште';

  @override
  String get notificationChannelRequests => 'Нови захтеви';

  @override
  String get notificationChannelRequestUpdates => 'Ажурирања захтева';

  @override
  String get notificationChannelIssues => 'Проблеми';

  @override
  String get notificationChannelNewMedia => 'Нови садржај';

  @override
  String get notificationChannelReminders => 'Подсетници';

  @override
  String get notificationChannelMessages => 'Поруке сервера';

  @override
  String get notificationChannelWatchParty => 'Заједничко гледање';

  @override
  String get notificationChannelRecordings => 'Снимци';

  @override
  String loggedInAs(String username) {
    return 'Пријављени сте као: $username';
  }

  @override
  String get discoverRows => 'Страница за откривање у Сиру (Seerr)';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Омогућите редове који ће се приказивати на главној страници Сира (Seerr). Превуците их да бисте променили редослед. Прилагођени редослед се синхронизује са Мунбејсом (Moonbase).';

  @override
  String get discoverRowsDescription =>
      'Омогућите редове који ће се приказивати на главној страници Сира (Seerr). Превуците их да бисте променили редослед. Прилагођени редослед се синхронизује са Мунбејсом (Moonbase).';

  @override
  String get enabled => 'Омогућено';

  @override
  String get hidden => 'Сакривено';

  @override
  String get aboutTitle => 'О апликацији';

  @override
  String versionValue(String version) {
    return 'Верзија $version';
  }

  @override
  String get openSourceLicenses => 'Лиценце отвореног кода';

  @override
  String get sourceCode => 'Изворни код';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Провери да ли има ажурирања';

  @override
  String get checksLatestDesktopRelease =>
      'Проверава најновије издање за рачунаре за ову платформу';

  @override
  String get youAreUpToDate => 'Користите најновију верзију.';

  @override
  String get couldNotCheckForUpdates =>
      'Тренутно није могуће проверити да ли има ажурирања.';

  @override
  String get noCompatibleUpdate =>
      'Није пронађен пакет ажурирања компатибилан са овом платформом.';

  @override
  String get updateChecksNotSupported =>
      'Провера ажурирања није подржана на овој платформи.';

  @override
  String get updateNotificationsDisabled =>
      'Обавештења о ажурирањима су онемогућена.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Сачекајте пре него што поново проверите.';

  @override
  String get latestUpdateAlreadyShown =>
      'Најновије ажурирање је већ приказано.';

  @override
  String get updateAvailable => 'Доступно је ажурирање.';

  @override
  String updateAvailableVersion(String version) {
    return 'Доступно је ажурирање: v$version';
  }

  @override
  String get updateNotifications => 'Обавештења о ажурирањима';

  @override
  String get showWhenUpdatesAvailable => 'Прикажи када су доступна ажурирања';

  @override
  String updateAvailableTitle(String version) {
    return 'Доступна је верзија v$version';
  }

  @override
  String get readReleaseNotes => 'Прочитај белешке о издању';

  @override
  String get downloadingUpdate => 'Преузимање ажурирања...';

  @override
  String get updateDownloadFailed =>
      'Преузимање ажурирања није успело. Покушајте поново.';

  @override
  String get openReleasesPage => 'Отвори страницу са издањима';

  @override
  String get navigation => 'Навигација';

  @override
  String get watchedIndicatorsBackdrops =>
      'Индикатори одгледаног садржаја, позадине';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Боја фокуса, индикатори одгледаног садржаја, позадине';

  @override
  String get navbarStyleToolbarAppearance =>
      'Изглед траке за навигацију, дугмад на траци са алаткама, изглед';

  @override
  String get featuredContentAppearance => 'Истакнути садржај, изглед';

  @override
  String gbValue(String value) {
    return '$value ГБ';
  }

  @override
  String mbValue(int value) {
    return '$value МБ';
  }

  @override
  String get imageCacheLimit => 'Ограничење кеша слика';

  @override
  String get clearImageCache => 'Обриши кеш слика';

  @override
  String get imageCacheCleared => 'Кеш слика је обрисан';

  @override
  String get clear => 'Обриши';

  @override
  String get browse => 'Прегледај';

  @override
  String get noResults => 'Нема резултата';

  @override
  String get seerrAvailableStatus => 'Доступно';

  @override
  String get seerrRequestedStatus => 'Затражено';

  @override
  String get seerrDownloading => 'Преузимање';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Преузимање · $done / $total';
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
    return 'Преузимање · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Увоз';

  @override
  String get seerrWaitingForImport => 'Преузето, чека се увоз';

  @override
  String get seerrDownloadStalled => 'Застало';

  @override
  String get seerrDownloadFailed => 'Преузимање није успело';

  @override
  String get seerrImportBlocked => 'Увоз блокиран';

  @override
  String get seerrNotFoundYet => 'Још није пронађено';

  @override
  String get seerrSearchingIndexers => 'Претрага индексера';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Још није пронађено · претражено $when';
  }

  @override
  String get seerrNotAvailableYet => 'Још није доступно';

  @override
  String seerrAvailableOn(String date) {
    return 'Доступно: $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Следећа епизода: $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Потражи друго издање';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service ће уклонити издање $release из клијента за преузимање, блокирати га да се не преузме поново и потражити друго издање.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Уклоњено. $service тражи друго издање.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Уклањање преузимања није успело';

  @override
  String itemsCount(int count) {
    return '$count ставки';
  }

  @override
  String get seerrSettings => 'Подешавања Сира (Seerr)';

  @override
  String get requestMore => 'Затражи још';

  @override
  String get requestMore4k => 'Затражи још у 4К резолуцији';

  @override
  String get request => 'Затражи';

  @override
  String get request4k => 'Затражи у 4К резолуцији';

  @override
  String get requested4k => 'Затражено у 4К резолуцији';

  @override
  String get cancelRequest => 'Откажи захтев';

  @override
  String get cancelRequest4k => 'Откажи захтев за 4К резолуцију';

  @override
  String get playInMoonfin => 'Пусти у Мунфину (Moonfin)';

  @override
  String get requestedByLabel => 'Затражио/ла';

  @override
  String requestedByName(String name) {
    return 'Затражио/ла: $name';
  }

  @override
  String get manageRequests => 'Управљај захтевима';

  @override
  String get watchlist => 'Листа за праћење';

  @override
  String get onWatchlist => 'На листи за праћење';

  @override
  String get approve => 'Одобри';

  @override
  String get declineAction => 'Одбиј';

  @override
  String get similar => 'Слично';

  @override
  String get recommendations => 'Препоруке';

  @override
  String cancelRequestForTitle(String title) {
    return 'Отказати захтев за „$title“?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Отказати $count захтева за „$title“?';
  }

  @override
  String get keep => 'Задржи';

  @override
  String get removeRequest => 'Уклони захтев';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Твој неуспешан захтев за „$title“ биће обрисан. Можеш га поново затражити касније.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Захтев није уклоњен. Поново је покренут или је део садржаја већ стигао.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Неуспешан захтев за „$title“ корисника $name биће обрисан. Може га поново затражити касније.';
  }

  @override
  String get removeFailedRequestError =>
      'Уклањање захтева није успело. Покушај поново.';

  @override
  String get itemNotFoundInLibrary =>
      'Ставка није пронађена у вашој библиотеци Мунфина (Moonfin)';

  @override
  String get errorSearchingLibrary => 'Грешка при претрази библиотеке';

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
    return 'Затражи $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Затражи $type у 4К резолуцији';
  }

  @override
  String get submitRequest => 'Пошаљи захтев';

  @override
  String get allSeasons => 'Све сезоне';

  @override
  String get seerrSeriesContinuing =>
      'Серија се наставља · Могуће је затражити будуће сезоне';

  @override
  String get seerrSeriesMatchDescription =>
      'Нисмо успели аутоматски да упаримо ову серију. Изабери одговарајућу испод.';

  @override
  String get seerrSeriesNoMatch =>
      'Нисмо пронашли подударање за ову серију, па је није могуће затражити.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr није пронашао подударање за ову серију или није доступан. Покушај поново или провери серију на сервису Seerr.';

  @override
  String get advancedOptions => 'Напредне опције';

  @override
  String get noServiceServersConfigured =>
      'Није конфигурисан ниједан сервер сервиса';

  @override
  String get server => 'Сервер';

  @override
  String get qualityProfile => 'Профил квалитета';

  @override
  String get rootFolder => 'Коренска фасцикла';

  @override
  String get showMore => 'Прикажи више';

  @override
  String get appearances => 'Појављивања';

  @override
  String get crewSection => 'Екипа';

  @override
  String get noRequests => 'Нема захтева';

  @override
  String get pendingStatus => 'На чекању';

  @override
  String get declinedStatus => 'Одбијено';

  @override
  String get partiallyAvailable => 'Делимично доступно';

  @override
  String get downloadingStatus => 'Преузимање';

  @override
  String get approvedStatus => 'Одобрено';

  @override
  String get notRequestedStatus => 'Није затражено';

  @override
  String get blocklistedStatus => 'На списку блокираних';

  @override
  String get deletedStatus => 'Обрисано';

  @override
  String get failedStatus => 'Неуспело';

  @override
  String get processingStatus => 'Обрада';

  @override
  String modifiedByName(String name) {
    return 'Изменио/ла: $name';
  }

  @override
  String get completedStatus => 'Завршено';

  @override
  String get requestErrorDuplicate => 'Овај наслов је већ затражен';

  @override
  String get requestErrorQuota => 'Достигнуто је ограничење броја захтева';

  @override
  String get requestErrorBlocklisted =>
      'Овај наслов се налази на списку блокираних';

  @override
  String get requestErrorNoSeasons =>
      'Нема више сезона које можете да затражите';

  @override
  String get requestErrorPermission =>
      'Немате дозволу да поднесете овај захтев';

  @override
  String get seerrRequestsTitle => 'Захтеви';

  @override
  String get seerrIssuesTitle => 'Проблеми';

  @override
  String get sortNewest => 'Најновије';

  @override
  String get sortLastModified => 'Последње измењено';

  @override
  String get noIssues => 'Нема проблема';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Преостало је $remaining од $limit захтева за филмове';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Преостало је $remaining од $limit захтева за сезоне';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Део колекције „$name“';
  }

  @override
  String get viewCollection => 'Погледај колекцију';

  @override
  String get requestCollection => 'Затражи колекцију';

  @override
  String requestMoviesCount(int count) {
    return 'Затражи $count филмова';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Подношење захтева $current од $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Затражено филмова: $count';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Затражено $ok од $total филмова';
  }

  @override
  String get reportIssue => 'Пријави проблем';

  @override
  String get issueTypeVideo => 'Видео';

  @override
  String get issueTypeAudio => 'Аудио';

  @override
  String get issueTypeMetadata => 'Подаци или слике';

  @override
  String get issueTypeVersion => 'Погрешна верзија или издање';

  @override
  String get issueDetailsOptional => 'Детаљи (опционо)';

  @override
  String get issueDetailsRequiredHint =>
      'Опиши проблем да би био пријављен под „Остало“.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Унеси највише $max знакова.';
  }

  @override
  String get issueReportPrivate =>
      'Само ти и администратори можете да видите своју пријаву.';

  @override
  String get issueReportSharedWithTracker =>
      'Само ти и администратори можете да видите своју пријаву на серверу Silo. Пријава се, уз твоје име, шаље и у систем за праћење проблема који администратори користе.';

  @override
  String get issueReported => 'Проблем је пријављен';

  @override
  String get issueStatusDismissed => 'Одбачено';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пријава',
      few: '$count пријаве',
      one: '$count пријава',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Пријавили: $name и још $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Коментари се такође шаљу у систем за праћење проблема који користе администратори твог сервера.';

  @override
  String get withdrawIssueAction => 'Повуци пријаву';

  @override
  String get withdrawIssueConfirm =>
      'Повући пријаву проблема? Твој извештај и коментари биће обрисани.';

  @override
  String get deleteSiloIssueConfirm =>
      'Обрисати овај проблем? Његове пријаве и временска линија биће обрисане. Евентуална копија у систему за праћење проблема остаје.';

  @override
  String get issueReportDisabled =>
      'Пријава проблема је искључена на овом серверу.';

  @override
  String get issueReportUnavailable => 'Овај наслов ти више није доступан.';

  @override
  String get issueReportQuota =>
      'Имаш превише отворених пријава. Моћи ћеш да пријавиш нове када неке буду решене.';

  @override
  String get issueReportLater =>
      'Тренутно не можеш да пријавиш више проблема. Покушај поново касније.';

  @override
  String get issueReportFailed =>
      'Није могуће пријавити овај проблем. Покушај поново.';

  @override
  String get issueActionFailed =>
      'Није могуће ажурирати овај проблем. Покушај поново.';

  @override
  String get whatsWrong => 'У чему је проблем?';

  @override
  String get allEpisodes => 'Све епизоде';

  @override
  String get episode => 'Епизода';

  @override
  String get openStatus => 'Отворено';

  @override
  String get resolvedStatus => 'Решено';

  @override
  String get resolveAction => 'Означи као решено';

  @override
  String get reopenAction => 'Поново отвори';

  @override
  String reportedByName(String name) {
    return 'Пријавио/ла: $name';
  }

  @override
  String commentsCount(int count) {
    return '$count коментара';
  }

  @override
  String get addComment => 'Додај коментар';

  @override
  String get deleteIssueConfirm => 'Избрисати овај проблем?';

  @override
  String get submitReport => 'Пошаљи пријаву';

  @override
  String get tmdbScore => 'Оцена на ТМДБ-у (TMDB)';

  @override
  String get releaseDateLabel => 'Датум објављивања';

  @override
  String get firstAirDateLabel => 'Датум првог емитовања';

  @override
  String get revenueLabel => 'Приход';

  @override
  String get runtimeLabel => 'Трајање';

  @override
  String get budgetLabel => 'Буџет';

  @override
  String get originalLanguageLabel => 'Изворни језик';

  @override
  String get seasonsLabel => 'Сезоне';

  @override
  String get episodesLabel => 'Епизоде';

  @override
  String get access => 'Приступ';

  @override
  String get add => 'Додај';

  @override
  String get address => 'Адреса';

  @override
  String get analytics => 'Аналитика';

  @override
  String get catalog => 'Каталог';

  @override
  String get content => 'Садржај';

  @override
  String get copy => 'Копирај';

  @override
  String get create => 'Направи';

  @override
  String get disable => 'Онемогући';

  @override
  String get done => 'Готово';

  @override
  String get edit => 'Измени';

  @override
  String get encoding => 'Кодирање';

  @override
  String get error => 'Грешка';

  @override
  String get forward => 'Проследи';

  @override
  String get general => 'Опште';

  @override
  String get go => 'Иди';

  @override
  String get install => 'Инсталирај';

  @override
  String get installed => 'Инсталирано';

  @override
  String get interval => 'Интервал';

  @override
  String get name => 'Име';

  @override
  String get networking => 'Умрежавање';

  @override
  String get next => 'Следеће';

  @override
  String get path => 'Путања';

  @override
  String get paused => 'Паузирано';

  @override
  String get permissions => 'Дозволе';

  @override
  String get processing => 'Обрада';

  @override
  String get profile => 'Профил';

  @override
  String get provider => 'Добављач';

  @override
  String get refresh => 'Освежи';

  @override
  String get remote => 'Удаљено';

  @override
  String get rename => 'Преименуј';

  @override
  String get revoke => 'Опозови';

  @override
  String get role => 'Улога';

  @override
  String get root => 'Коренски';

  @override
  String get run => 'Покрени';

  @override
  String get search => 'Претражи';

  @override
  String get select => 'Изабери';

  @override
  String get send => 'Пошаљи';

  @override
  String get sessions => 'Сесије';

  @override
  String get set => 'Постави';

  @override
  String get status => 'Статус';

  @override
  String get stop => 'Заустави';

  @override
  String get streaming => 'Стримовање';

  @override
  String get time => 'Време';

  @override
  String get trickplay => 'Навигација кроз видео';

  @override
  String get uninstall => 'Деинсталирај';

  @override
  String get up => 'Горе';

  @override
  String get update => 'Ажурирај';

  @override
  String get upload => 'Отпреми';

  @override
  String get unmute => 'Укључи звук';

  @override
  String get mute => 'Искључи звук';

  @override
  String get branding => 'Брендирање';

  @override
  String get adminDrawerDashboard => 'Контролна табла';

  @override
  String get adminDrawerAnalytics => 'Аналитика';

  @override
  String get adminDrawerSettings => 'Подешавања';

  @override
  String get adminDrawerBranding => 'Брендирање';

  @override
  String get adminDrawerUsers => 'Корисници';

  @override
  String get adminDrawerLibraries => 'Библиотеке';

  @override
  String get adminDrawerDisplay => 'Приказ';

  @override
  String get adminDrawerMetadata => 'Метаподаци';

  @override
  String get adminDrawerNfo => 'НФО (NFO) подешавања';

  @override
  String get adminDrawerTranscoding => 'Транскодирање';

  @override
  String get adminDrawerResume => 'Наставак репродукције';

  @override
  String get adminDrawerStreaming => 'Стримовање';

  @override
  String get adminDrawerTrickplay => 'Навигација кроз видео';

  @override
  String get adminDrawerDevices => 'Уређаји';

  @override
  String get adminDrawerActivity => 'Активност';

  @override
  String get adminDrawerNetworking => 'Умрежавање';

  @override
  String get adminDrawerApiKeys => 'АПИ (API) кључеви';

  @override
  String get adminDrawerBackups => 'Резервне копије';

  @override
  String get adminDrawerLogs => 'Евиденције';

  @override
  String get adminDrawerScheduledTasks => 'Планирани задаци';

  @override
  String get adminDrawerPlugins => 'Додаци';

  @override
  String get adminDrawerRepositories => 'Репозиторијуми';

  @override
  String get adminDrawerLiveTv => 'Телевизија уживо';

  @override
  String get adminExitTooltip => 'Изађи из администрације';

  @override
  String get adminPremiereNoteLiveTv =>
      'За ТВ уживо је потребан Emby Premiere. Без њега сервер не увози канале и не снима ништа.';

  @override
  String get adminPremiereNoteBackups =>
      'За израду и враћање резервних копија потребан је Emby Premiere након истека пробног периода.';

  @override
  String get adminGeneralRunAtStartup => 'Покрени сервер при покретању система';

  @override
  String get adminGeneralLaunchWebApp =>
      'Отвори веб-апликацију у прегледачу када се сервер покрене';

  @override
  String get adminGeneralBannerText => 'Текст банера на почетном екрану';

  @override
  String get adminGeneralBannerTextHelp =>
      'Приказује се свим корисницима на почетном екрану';

  @override
  String get adminGeneralSectionMaintenance => 'Режим одржавања';

  @override
  String get adminGeneralMaintenanceMode => 'Пребаци сервер у режим одржавања';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Корисници виде само поруку о одржавању.';

  @override
  String get adminGeneralMaintenanceMessage => 'Порука о одржавању';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Остави празно за општу поруку на језику сваког корисника.';

  @override
  String get adminGeneralSectionUpdates => 'Аутоматска ажурирања';

  @override
  String get adminGeneralAutoUpdate => 'Аутоматски ажурирај сервер';

  @override
  String get adminGeneralAutoRestart =>
      'Аутоматски поново покрени ради примене ажурирања';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Сервер се поново покреће само када нема активних корисника.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Након системског догађаја ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Потребан је Emby Premiere након бесплатног пробног периода од 14 дана';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby прави резервне копије преко додатка Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Додатак Backup & Restore није инсталиран. Инсталирај га из каталога додатака за израду резервних копија овог сервера.';

  @override
  String get adminEmbyBackupNow => 'Направи резервну копију одмах';

  @override
  String get adminEmbyFullBackup => 'Потпуна резервна копија';

  @override
  String get adminEmbyLightBackups => 'Резервне копије базе података';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Вратити резервну копију $name? Тиме се замењују библиотеке, подешавања, корисници и лозинке овог сервера, а сервер се гаси по завршетку. Можда ће бити потребно да га ручно поново покренеш.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Врати ID сервера';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Искључи ово када враћаш исту резервну копију на више сервера.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Враћање је завршено и сервер се гаси. Покрени га поново ако се не покрене сам.';

  @override
  String get adminHiddenRemotely =>
      'Сакриј са екрана за пријаву при удаљеном повезивању';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Сакриј са екрана за пријаву на уређајима на којима се корисник никада није пријавио';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Ограничава колико видеа овај корисник може да пушта истовремено.';

  @override
  String get adminUnlimited => 'Неограничено';

  @override
  String get adminAutoRemoteQuality => 'Аутоматски удаљени квалитет (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Користи се при удаљеном приступу када је плејер подешен на аутоматски квалитет. Остави празно за аутоматско откривање.';

  @override
  String get adminAllowCameraUpload => 'Дозволи отпремање са камере';

  @override
  String get adminAllowSubtitleDownloading => 'Дозволи преузимање титлова';

  @override
  String get adminAllowMediaConversion => 'Дозволи конверзију садржаја';

  @override
  String get adminAllowSyncTranscoding =>
      'Дозволи преузимања која захтевају транскодирање';

  @override
  String get adminAllowSharingPersonalItems =>
      'Дозволи дељење плејлиста са другим корисницима';

  @override
  String get adminAllowPreferenceAccess =>
      'Дозволи промену сопствене лозинке и слике профила';

  @override
  String get adminTagMode => 'Режим ознака';

  @override
  String get adminEmbyConnect => 'Emby Connect';

  @override
  String get adminEmbyConnectUser => 'Корисничко име или имејл за Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Омогућава овом кориснику да се пријави из било које апликације Emby без познавања адресе сервера.';

  @override
  String get adminEmbyConnectLink => 'Повежи';

  @override
  String get adminEmbyConnectUnlink => 'Прекини везу';

  @override
  String get adminEmbyConnectLinked => 'Повезано са Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Позивница је послата. Веза се успоставља када је прихвате.';

  @override
  String get adminEmbyConnectUnlinked =>
      'Веза са налогом Emby Connect је уклоњена';

  @override
  String get adminEmbyConnectNotFound =>
      'Не постоји Emby Connect налог са тим корисничким именом или имејлом.';

  @override
  String get adminLibImportPlaylists => 'Увези датотеке плејлиста';

  @override
  String get adminLibExcludeFromSearch => 'Изузми из глобалне претраге';

  @override
  String get adminLibForcedSubtitlesOnly => 'Преузимај само обавезне титлове';

  @override
  String get adminLibImportCollections =>
      'Увези колекције преко сервиса за преузимање метаподатака';

  @override
  String get adminLibThumbnailInterval => 'Интервал сличица за преглед';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'На сваких $count секунди';
  }

  @override
  String get adminLibThumbnailAtChapters => 'На ознакама поглавља';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Чувај сличице за преглед у фасциклама медија';

  @override
  String get adminLibrarySectionMarkers => 'Ознаке увода';

  @override
  String get adminLibIntroDetection => 'Откривај уводе';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Откривај уводе током скенирања библиотеке';

  @override
  String get adminProviderEmbyGuide => 'Emby подаци водича';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Изабери програмску шему. Ако ниједна није наведена, провери поштански број. За програмске шеме је потребан Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Пробуди сервер за снимања';

  @override
  String get adminDrawerLiveTvChannels => 'Канали за ТВ уживо';

  @override
  String get adminPageDescLiveTvChannels =>
      'Укључи или искључи канале и подеси њихов редослед';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Још нема канала. Појавиће се овде када се подеси тјунер и сервер увезе његове канале.';

  @override
  String get adminTranscodingHwaAdvanced => 'Напредно';

  @override
  String get adminTranscodingHwaHelp =>
      'Опција „Напредно“ омогућава да изабереш и поређаш хардверске кодеке.';

  @override
  String get adminTranscodingHwDecoders => 'Жељени хардверски декодери';

  @override
  String get adminTranscodingHwEncoders => 'Жељени хардверски енкодери';

  @override
  String get adminTranscodingTempPathHelp =>
      'Где транскодер чува радне датотеке. Остави празно да би се користила фасцикла са подацима сервера.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Успорава транскодирање када се довољно баферује, ради мањег оптерећења процесора.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Појачава звук при свођењу броја канала. Вредност 1 задржава оригиналну јачину.';

  @override
  String get adminTranscodingFontExtraction =>
      'Дозволи издвајање фонтова у ходу';

  @override
  String get adminTranscodingMaxResolution =>
      'Максимална резолуција транскодирања';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Ограничење за свако транскодирање, без обзира на квалитет који апликација затражи.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Мапирање тонова при софтверском транскодирању';

  @override
  String get adminTranscodingToneMapHardware =>
      'Мапирање тонова при хардверском транскодирању';

  @override
  String get adminTranscodingToneMapHelp =>
      'Спречава да HDR видео изгледа тамно и испрано приликом транскодирања.';

  @override
  String get adminNetworkingLocalAddress => 'Локална IP адреса';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Локална адреса коју сервер шаље апликацијама. Остави празно за аутоматско откривање.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS саобраћај обрађује обрнути прокси';

  @override
  String get adminNetworkingExternalDomain => 'Спољни домен';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Домен или динамичко DNS име за удаљене везе, без протокола и порта. Неопходно је за прилагођени сертификат.';

  @override
  String get adminNetworkingUpnp => 'Омогући аутоматско мапирање портова';

  @override
  String get adminNetworkingUpnpHelp =>
      'Покушава да мапира јавни порт на локални помоћу протокола UPnP. Неки рутери ово не подржавају.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Читај прокси-заглавља за адресе клијената';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Користи заглавља попут X-Forwarded-For за одређивање адресе сваког клијента. Укључи ово само иза обрнутог проксија.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Само када садрже удаљене адресе';

  @override
  String get adminNetworkingIpv4Only => 'Користи IPv4 за одлазне захтеве';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Када добављачи метаподатака и други сервиси нису доступни преко протокола IPv6.';

  @override
  String get adminOnePerLine => 'Једна ставка по реду';

  @override
  String get adminStreamingStreamLimit =>
      'Максималан број истовремених видео-стримова';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Колико видео-снимака може да се пушта истовремено на серверу. Вредност 0 значи без ограничења.';

  @override
  String get adminSyncJobsConversions => 'Послови конверзије';

  @override
  String get adminSyncJobsDownloads => 'Послови преузимања';

  @override
  String get adminSyncJobsEmpty => 'Нема послова';

  @override
  String get adminSyncJobCancel => 'Откажи посао';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Желиш ли да откажеш ставку $name и уклониш је са листе?';
  }

  @override
  String get adminSyncJobConverting => 'Конвертује се';

  @override
  String get adminSyncJobReady => 'Спремно за пренос';

  @override
  String get adminSyncJobTransferring => 'Преноси се';

  @override
  String get adminSyncJobCompletedWithError => 'Завршено са грешкама';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ставки',
      few: '$count ставке',
      one: '$count ставка',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'База података';

  @override
  String get adminPageDescDatabase => 'Величина и одржавање кеша';

  @override
  String get adminDatabaseWarning =>
      'Ово су напредне опције. Остави подразумеване вредности осим ако немаш разлог да их промениш.';

  @override
  String get adminDatabaseCacheSize => 'Величина кеша базе података (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Колики део сваке датотеке базе података сервер чува у меморији. Већа вредност може да убрза сервер. Примењује се након поновног покретања.';

  @override
  String get adminDatabaseOptimize =>
      'Оптимизуј базу података при гашењу сервера';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Обично не ради ништа, али повремено покреће анализу која побољшава упите сервера. Гашење сервера може трајати дуже.';

  @override
  String get adminDatabaseAnalysisLimit => 'Ограничење броја редова за анализу';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Отприлике колико редова сваког индекса чита корак оптимизације. Већи број редова даје боље резултате, али може успорити гашење.';

  @override
  String get adminDatabaseVacuum =>
      'Сажми базу података при следећем покретању';

  @override
  String get adminDatabaseVacuumHelp =>
      'Поново гради датотеку базе података тако да заузима што мање простора, што може побољшати перформансе. Сервер не може да се користи док то траје и не приказује напредак, зато га немој принудно затварати. Опција се сама искључује након тог покретања.';

  @override
  String get adminDrawerCinemaIntros => 'Биоскопски уводи';

  @override
  String get adminPageDescCinemaIntros => 'Трејлери и уводи пре репродукције';

  @override
  String get adminCinemaIntrosPlayBefore => 'Пуштај уводе пре';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Укључи трејлере нових и предстојећих филмова';

  @override
  String get adminCinemaIntrosOlder => 'Укључи трејлере старијих филмова';

  @override
  String get adminCinemaIntrosLibrary =>
      'Укључи трејлере филмова из мојих библиотека';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Потребно је подесити локалне трејлере.';

  @override
  String get adminCinemaIntrosCount => 'Број трејлера за репродукцију';

  @override
  String get adminCinemaIntrosParental => 'Паметни родитељски надзор';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Бира само трејлере са истом или нижом старосном ознаком од садржаја који се гледа.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Пуштај уводе само пре неодгледаног садржаја';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Пуштај само трејлере сличне садржају који се гледа';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'На основу заједничких жанрова, ознака, студија и слично.';

  @override
  String get adminCinemaIntrosCustom => 'Прилагођени уводи';

  @override
  String get adminCinemaIntrosCustomPath => 'Фасцикла за прилагођене уводе';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Фасцикла са видео-снимцима. Један се бира насумично и пушта након трејлера.';

  @override
  String get adminCinemaIntrosCodecPath => 'Фасцикла за уводе према кодеку';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Фасцикла са видео-снимцима. Снимак чији се назив датотеке подудара са видео-кодеком, аудио-кодеком, аудио-профилом или ознаком пушта се пре главног садржаја.';

  @override
  String get adminDrawerDlna => 'ДЛНА (DLNA)';

  @override
  String get adminPageDescDlna => 'Play To и DLNA сервер';

  @override
  String get adminDlnaPlayTo => 'Омогући DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby може да пронађе уређаје на твојој мрежи и да их даљински контролише.';

  @override
  String get adminDlnaServer => 'Омогући DLNA сервер';

  @override
  String get adminDlnaServerHelp =>
      'Омогућава серверу да стримује медије на DLNA уређаје.';

  @override
  String get adminDlnaDefaultUser => 'Подразумевани корисник';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Чије библиотеке виде повезани уређаји. Профил уређаја може да замени ово подешавање.';

  @override
  String get adminDlnaDebugLog => 'Омогући DLNA дневник за отклањање грешака';

  @override
  String get adminDlnaDebugLogHelp =>
      'Прави велике датотеке дневника. Укључи ово само док отклањаш проблеме.';

  @override
  String get adminDrawerCameraUpload => 'Отпремање са камере';

  @override
  String get adminPageDescCameraUpload =>
      'Где се чувају фотографије са телефона';

  @override
  String get adminCameraUploadPath => 'Фасцикла за отпремање са камере';

  @override
  String get adminCameraUploadPathHelp =>
      'Остави празно да би се користила подразумевана фасцикла. Прилагођена фасцикла такође мора да се дода као библиотека.';

  @override
  String get adminCameraUploadSubfolders =>
      'Направи потфасциклу за сваки уређај';

  @override
  String get adminDrawerConversions => 'Конверзије';

  @override
  String get adminPageDescConversions => 'Конвертовани медији и преузимања';

  @override
  String get adminConversionsTempPath => 'Фасцикла за привремене датотеке';

  @override
  String get adminConversionsTempPathHelp =>
      'Где се медији чувају док се конвертују.';

  @override
  String get adminConversionsFullSpeed => 'Конвертуј пуном брзином';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Конверзије се подразумевано одвијају споро да би оптерећење било мање.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Статус лиценце и кључ';

  @override
  String get adminPremiereActive => 'Premiere је активан на овом серверу.';

  @override
  String get adminPremiereInactive => 'Овај сервер нема Premiere кључ.';

  @override
  String get adminPremiereKeyInvalid =>
      'Кључ је постављен, али није активан. Можда је погрешно откуцан или је истекао.';

  @override
  String get adminPremiereCurrentKey => 'Тренутни кључ';

  @override
  String get adminPremiereNewKey => 'Нови кључ';

  @override
  String get adminPremiereNewKeyHint =>
      'Налепи кључ из имејла за Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Сачувај кључ';

  @override
  String get adminPremiereRemoveKey => 'Уклони кључ';

  @override
  String get adminPremiereKeyRejected =>
      'Emby је сачувао кључ, али га није прихватио.';

  @override
  String get adminPremiereLoadFailed =>
      'Није могуће учитати статус за Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Потребан је Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'За ово је потребна активна Emby Premiere претплата на серверу.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'За ово је потребна активна Emby Premiere претплата. Emby чува подешавање, али га неће користити док Premiere не буде активан.';

  @override
  String get embyPremiereLearnMore => 'Сазнај више';

  @override
  String get embyPremiereSaveAnyway => 'Ипак сачувај';

  @override
  String get embyPremiereEnterKey => 'Унеси кључ';

  @override
  String get adminPremiereNote =>
      'Потребан је Emby Premiere. Сервер чува ово подешавање, али га неће користити док Premiere не буде активан.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name ID';
  }

  @override
  String get adminExternalIdTypePerson => 'Особа';

  @override
  String get adminExternalIdTypeArtist => 'Извођач';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Извођач албума';

  @override
  String get adminExternalIdTypeOtherArtist => 'Други извођач';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Група издања';

  @override
  String get adminExternalIdTypeBook => 'Књига';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Хардверско убрзање може бити нестабилно на неким системима. Редовно ажурирај оперативни систем и графичке драјвере и врати ово подешавање на „Ниједно“ ако видео престане да се репродукује.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Измене подешавања метаподатака примењују се на нови садржај. За ажурирање постојећег садржаја освежи га на страници са детаљима или освежи библиотеку.';

  @override
  String get adminLibFetcherSettings => 'Подешавања преузимача';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Опције слика за тип $type';
  }

  @override
  String get adminLibFetchImages => 'Преузимање слика';

  @override
  String get adminLibMaxBackdrops =>
      'Максимални број позадинских слика по ставци';

  @override
  String get adminLibMinBackdropWidth =>
      'Минимална ширина позадинске слике за преузимање';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Омот';

  @override
  String get adminImageTypeBoxRear => 'Омот (задња страна)';

  @override
  String get adminImageTypeDisc => 'Диск';

  @override
  String get adminImageTypeMenu => 'Мени';

  @override
  String get adminActivityMediaDetails => 'Детаљи медија';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'нпр. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Оригинални језик';

  @override
  String get adminMetadataFieldDateAdded => 'Датум додавања';

  @override
  String get adminMetadataFieldArtists => 'Извођачи';

  @override
  String get adminMetadataFieldAlbumArtists => 'Извођачи албума';

  @override
  String get adminMetadataFieldAlbum => 'Албум';

  @override
  String get adminMetadataFieldSeriesName => 'Назив серије';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Број епизоде';

  @override
  String get adminMetadataFieldSeasonNumber => 'Број сезоне';

  @override
  String get adminMetadataFieldTrackNumber => 'Број нумере';

  @override
  String get adminMetadataFieldDiscNumber => 'Број диска';

  @override
  String get adminMetadataFieldAirTime => 'Време емитовања';

  @override
  String get adminMetadataFieldRuntime => 'Трајање у минутима';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Место рођења';

  @override
  String get adminMetadataFieldBirthDate => 'Датум рођења';

  @override
  String get adminMetadataFieldBirthYear => 'Година рођења';

  @override
  String get adminMetadataFieldDeathDate => 'Датум смрти';

  @override
  String get adminMetadataFieldAspectRatio => 'Оригинални однос страна';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Емитује се пре сезоне';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Емитује се после сезоне';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Емитује се пре епизоде';

  @override
  String get adminMetadataNamesHelp => 'Одвоји више назива тачком и зарезом.';

  @override
  String get adminMetadataSectionRatings => 'Оцене';

  @override
  String get adminMetadataItemLocked =>
      'Метаподаци ове ставке су закључани. Откључај их пре идентификације.';

  @override
  String get adminMetadataNameOrIdRequired => 'Унеси назив или спољни ID.';

  @override
  String get adminLibMetadataReaders => 'Читачи метаподатака';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Добављачи сличних ставки: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Добављачи медијских сегмената';

  @override
  String get adminLibEnableLibrary => 'Омогући библиотеку';

  @override
  String get adminLibEnableLibraryHelp =>
      'Онемогућавање библиотеке скрива је из свих корисничких приказа.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Чувај текстове песама у фасциклама медија';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Користи прилагођени граничник ознака';

  @override
  String get adminLibCustomTagDelimiters => 'Прилагођени граничник ознака';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Знакови који служе као граничници за раздвајање ознака.';

  @override
  String get adminLibDelimiterWhitelist => 'Бела листа граничника';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Ставке које се изузимају из раздвајања ознака, по једна у реду.';

  @override
  String get adminLibDownloadLanguages => 'Језици за преузимање';

  @override
  String get adminLibraryFolderRequired =>
      'Додај бар једну фасциклу у ову библиотеку.';

  @override
  String get adminRenameLibraryWarning =>
      'Преименовањем библиотеке губе се сви њени метаподаци. Настави опрезно.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Уклонити библиотеку „$name“? Датотеке на диску се не бришу.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Ове локације медија биће уклоњене из библиотеке:';

  @override
  String get adminRefreshMode => 'Режим освежавања';

  @override
  String get adminRefreshModeScan => 'Скенирај нове и ажуриране датотеке';

  @override
  String get adminRefreshModeMissing => 'Потражи метаподатке који недостају';

  @override
  String get adminReplaceTrickplayImages => 'Замени постојеће trickplay слике';

  @override
  String get adminRefreshDialogHelp =>
      'Метаподаци се освежавају на основу подешавања и интернет-сервиса омогућених на контролној табли.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown од $total';
  }

  @override
  String get adminLiveTvTabSources => 'Тјунери и водич';

  @override
  String get adminLiveTvTabRecordings => 'Снимци';

  @override
  String get adminLiveTvAddTuner => 'Додај тјунер-уређај';

  @override
  String get adminLiveTvEditTuner => 'Уреди тјунер-уређај';

  @override
  String get adminLiveTvTunerType => 'Тип тјунера';

  @override
  String get adminLiveTvDetectDevices => 'Пронађи моје уређаје';

  @override
  String get adminLiveTvNoNewDevices => 'Нису пронађени нови уређаји';

  @override
  String get adminLiveTvDrmNote => 'Канали са DRM заштитом неће бити увезени.';

  @override
  String get adminLiveTvTunerSaved => 'Тјунер је сачуван';

  @override
  String get adminLiveTvDeleteTuner => 'Обриши тјунер-уређај';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Сигурно желиш да обришеш овај тјунер-уређај?';

  @override
  String get adminLiveTvDeleteProvider => 'Обриши добављача водича';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Сигурно желиш да обришеш овог добављача водича?';

  @override
  String get adminLiveTvProviderSaved => 'Добављач водича је сачуван';

  @override
  String get adminLiveTvAddProvider => 'Додај добављача';

  @override
  String get adminLiveTvRefreshGuide => 'Освежи податке водича';

  @override
  String get adminLiveTvMapChannels => 'Мапирај канале';

  @override
  String get adminLiveTvNoTunerChannels => 'Нису пронађени канали тјунера';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Путања или URL до XMLTV датотеке. Сервер је чита и проверава да ли има ажурирања. Креирање и ажурирање датотеке је твоја одговорност.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Направи налог на адреси $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Пријава';

  @override
  String get adminLiveTvSdLineup => 'Понуда канала';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Изабери понуду канала. Ако ниједна није приказана, провери корисничко име, лозинку и поштански број.';

  @override
  String get adminLiveTvGuideDays =>
      'Број дана за које се преузимају подаци водича';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Више дана омогућава заказивање даље унапред и преглед више емисија, али преузимање траје дуже. Опција „Аутоматски“ бира вредност на основу броја канала.';

  @override
  String get adminLiveTvRecordingPath => 'Подразумевана путања за снимке';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Место где се чувају снимци. Ако је поље празно, користи се фасцикла са програмским подацима сервера.';

  @override
  String get adminLiveTvStartWhenPossible => 'Почни кад је могуће';

  @override
  String get adminLiveTvStopWhenPossible => 'Заустави кад је могуће';

  @override
  String get adminLiveTvMinutesBefore => 'минута раније';

  @override
  String get adminLiveTvMinutesAfter => 'минута касније';

  @override
  String get adminLiveTvSectionGuide => 'Подаци водича';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Подразумевана подешавања снимања';

  @override
  String get adminLiveTvSectionMetadata => 'Метаподаци снимака';

  @override
  String adminUserLastActivity(String time) {
    return 'Последња активност $time';
  }

  @override
  String get adminCurrentPassword => 'Тренутна лозинка';

  @override
  String get adminChannelAccess => 'Приступ каналима';

  @override
  String get adminDeviceAccess => 'Приступ уређајима';

  @override
  String get adminDeleteFromAllLibraries => 'Све библиотеке';

  @override
  String get adminUserDisabledBanner =>
      'Овај корисник је онемогућен. Искључи опцију „Онемогућен“ у одељку „Дозволе“ да би могао поново да се пријави.';

  @override
  String get adminNewPasswordEmpty => 'Нова лозинка не може бити празна';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Време почетка мора бити пре времена завршетка';

  @override
  String get adminDashboardAlerts => 'Обавештења';

  @override
  String get adminSessionGoHome => 'Иди на почетни екран';

  @override
  String get adminPlayMethodRemux => 'Ремуксовање';

  @override
  String get adminPlayMethodDirectStream => 'Директно стримовање';

  @override
  String get adminPlayMethodDirectPlay => 'Директна репродукција';

  @override
  String get adminLogLevelTrace => 'Праћење';

  @override
  String get adminLogLevelDebug => 'Отклањање грешака';

  @override
  String get adminLogLevelInformation => 'Информације';

  @override
  String get adminLogLevelWarning => 'Упозорење';

  @override
  String get adminLogLevelError => 'Грешка';

  @override
  String get adminLogLevelCritical => 'Критично';

  @override
  String get adminLogLevelNone => 'Ниједан';

  @override
  String get adminActivityAllUsers => 'Сви корисници';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Последње покретање: $time, трајање: $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Неуспешно';

  @override
  String get adminTaskResultCancelled => 'Отказано';

  @override
  String get adminTaskResultAborted => 'Прекинуто због гашења сервера';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$secondsс';
  }

  @override
  String get adminDeleteTaskTrigger => 'Обриши окидач задатка';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Сигурно желиш да обришеш овај окидач задатка?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Сваких $minutes минута';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Сваких $hours сати';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes минута';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours сати';
  }

  @override
  String get adminTimeLimitHours => 'Временско ограничење (сати)';

  @override
  String get adminTranscodingDecodingFor => 'Омогући хардверско декодирање за';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Највећи број нити које транскодирање може да користи. Мањи број нити смањује оптерећење процесора, али може бити преспор за глатку репродукцију.';

  @override
  String get adminTranscodingThreadMax => 'Максимум';

  @override
  String get adminTranscodingFfmpegPath => 'Путања до програма FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'FFmpeg који сервер покреће. Подешава се на серверу, а не овде.';

  @override
  String get adminTranscodingAudioSeek => 'Стратегија премотавања звука';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Како сервер обрађује звук приликом премотавања HLS стрима.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Скрати копирани звук';

  @override
  String get adminTranscodingTranscodeAudio => 'Транскодирај звук';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Минимално време за наставак аудио-књиге (минути)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Аудио-књиге заустављене пре овог времена рачунају се као неодслушане.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Преостали минути за наставак аудио-књиге';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Аудио-књиге заустављене са мање од овог броја преосталих минута рачунају се као одслушане.';

  @override
  String get adminBrandingSplashSection => 'Уводни екран';

  @override
  String get adminBrandingSectionWebClient => 'Веб-клијент';

  @override
  String get adminBrandingSplashSizeHint =>
      'Прилагођене слике треба да имају однос страна 16x9 и минималну величину од 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress => 'Подешавања адресе сервера';

  @override
  String get adminNetworkingSectionHttps => 'Подешавања за HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Подешавања удаљеног приступа';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP протоколи';

  @override
  String get adminNetworkingSectionDiscovery => 'Мрежно откривање';

  @override
  String get adminNetworkingSectionFirewall =>
      'Подешавања заштитног зида и проксија';

  @override
  String get adminNetworkingLocalHttpPort => 'Број локалног HTTP порта';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Број TCP порта за HTTP сервер.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Прима везе на HTTPS порту. Да би ово ступило на снагу, мора бити подешен и важећи сертификат.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Број локалног HTTPS порта';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Број TCP порта за HTTPS сервер.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Додаје поддиректоријум у URL сервера, на пример https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Вежи за локалну мрежну адресу';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Замењује локалну IP адресу HTTP сервера. Остави празно да се веже за све адресе. Промена захтева поновно покретање.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP адресе или уноси облика IP/мрежна маска за мреже које се сматрају локалним у погледу ограничења пропусног опсега и удаљеног приступа. Остави празно да се све RFC1918 адресе сматрају локалним.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP адресе или називи хостова прокси сервера испред овог сервера. Потребно за читање X-Forwarded-For заглавља. Промена захтева поновно покретање.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Путања до прилагођеног SSL сертификата';

  @override
  String get adminNetworkingCertPathHelp =>
      'Путања до PKCS #12 датотеке са сертификатом и приватним кључем, за TLS на прилагођеном домену.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Унеси лозинку ако је сертификат захтева.';

  @override
  String get adminNetworkingAllowRemote =>
      'Дозволи удаљене везе са овим сервером';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Када је искључено, све удаљене везе су блокиране.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP адресе или уноси облика IP/мрежна маска за удаљене мреже. Остави празно да се дозволе све удаљене адресе.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Режим филтрирања удаљених IP адреса';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Јавни порт мапиран на локални HTTP порт.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Јавни порт мапиран на локални HTTPS порт.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Омогући аутоматско откривање';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Омогућава апликацијама да пронађу овај сервер на UDP порту 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Користи исти објављени URI сервера за унутрашњи и спољашњи приступ';

  @override
  String get adminNetworkingPublishedUri => 'Објављени URI сервера';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Замењује URI који сервер шаље, на основу интерфејса или IP адресе клијента.';

  @override
  String get adminNetworkingInternalUri => 'Унутрашњи URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Објављени URI сервера за унутрашњи приступ.';

  @override
  String get adminNetworkingExternalUri => 'Спољашњи URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Објављени URI сервера за спољашњи приступ.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Остале објављене URI адресе';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI адресе за једну подмрежу или интерфејс, у облику subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'Направи и врати снимке стања сервера. Могу да обухвате базу података, метаподатке, титлове и сличице за преглед при премотавању.';

  @override
  String get adminBackupDisclaimer =>
      'У зависности од величине библиотеке, прављење резервне копије може потрајати.';

  @override
  String get adminBackupTasksWarningTitle => 'Заказани задаци се извршавају';

  @override
  String get adminBackupTasksWarning =>
      'Заустави ове задатке или сачекај да се заврше пре него што направиш резервну копију.';

  @override
  String get adminBackupArchiveNotFound =>
      'Сервер није успео да пронађе ову архиву резервне копије.';

  @override
  String get adminRestoreInProgress => 'Враћање у току';

  @override
  String get adminRestoreWaitingForServer =>
      'Чека се да сервер поново постане доступан.';

  @override
  String get adminRestoreSucceeded => 'Враћање завршено';

  @override
  String get adminLogWatch => 'Гледај';

  @override
  String get adminLogStopWatching => 'Прекини гледање';

  @override
  String get adminPluginInstallConfirmTitle => 'Потврди инсталацију додатка';

  @override
  String get adminPluginInstallDisclaimer =>
      'Инсталирање додатка треће стране носи ризике. Може да садржи нестабилан или злонамеран код и да се промени у било ком тренутку. Инсталирај само додатке аутора којима верујеш и провери шта могу да раде, на пример да шаљу упите спољним сервисима, успоравају скенирање библиотеке или додају позадинске задатке.';

  @override
  String get adminGroupOverview => 'Преглед';

  @override
  String get adminGroupLibrary => 'Библиотека';

  @override
  String get adminGroupPlayback => 'Репродукција';

  @override
  String get adminGroupPeople => 'Особе';

  @override
  String get adminGroupSystem => 'Системски';

  @override
  String get adminAreasLabel => 'Администраторске области';

  @override
  String get adminPagesLabel => 'Странице';

  @override
  String get adminPageDescDashboard =>
      'Стање сервера, сесије и недавна активност';

  @override
  String get adminPageDescAnalytics => 'Величине библиотека, кодеци и формати';

  @override
  String get adminPageDescActivity => 'Све што се догодило на серверу';

  @override
  String get adminPageDescTasks => 'Скенирања, чишћења и њихови покретачи';

  @override
  String get adminPageDescLibraries =>
      'Фасцикле, скенери и преузимачи метаподатака';

  @override
  String get adminPageDescDisplay => 'Како се библиотеке приказују корисницима';

  @override
  String get adminPageDescMetadata => 'Подразумевани језик, земља и слике';

  @override
  String get adminPageDescNfo => 'Читање и чување Kodi NFO датотека';

  @override
  String get adminPageDescLiveTv => 'Тјунери, подаци водича и снимци';

  @override
  String get adminPageDescTranscoding =>
      'Хардверско убрзање, енкодери, мапирање тонова';

  @override
  String get adminPageDescResume =>
      'Када се ставке рачунају као започете или завршене';

  @override
  String get adminPageDescStreaming =>
      'Ограничење брзине протока за удаљени приступ';

  @override
  String get adminPageDescTrickplay => 'Сличице за преглед при премотавању';

  @override
  String get adminPageDescUsers => 'Налози, приступ и родитељски надзор';

  @override
  String get adminPageDescDevices => 'Пријављени уређаји и њихови називи';

  @override
  String get adminPageDescApiKeys => 'Кључеви за апликације и скрипте';

  @override
  String get adminPageDescSettings =>
      'Назив сервера, језик, путање, перформансе';

  @override
  String get adminPageDescBranding =>
      'Порука при пријави, прилагођени CSS, уводни екран';

  @override
  String get adminPageDescNetworking => 'Портови, HTTPS, LAN и удаљени приступ';

  @override
  String get adminPageDescPlugins => 'Инсталирани додаци и каталог';

  @override
  String get adminPageDescRepositories => 'Одакле се преузимају додаци';

  @override
  String get adminPageDescBackups =>
      'Прављење и враћање резервних копија сервера';

  @override
  String get adminPageDescLogs => 'Датотеке дневника сервера';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Претражи $count подешавања';
  }

  @override
  String get adminSearchNoResults => 'Нема одговарајућих подешавања';

  @override
  String get adminSearchClear => 'Очисти претрагу';

  @override
  String get adminUnsavedChanges => 'Несачуване измене';

  @override
  String get adminDiscard => 'Одбаци';

  @override
  String get adminLeaveTitle => 'Одбацити несачуване измене?';

  @override
  String get adminLeaveMessage => 'Измене на овој страници још нису сачуване.';

  @override
  String get adminKeepEditing => 'Настави уређивање';

  @override
  String get adminDashboardLoadFailed =>
      'Учитавање контролне табле није успело';

  @override
  String get adminMediaOverview => 'Преглед медија';

  @override
  String get adminMediaTotalsError =>
      'Учитавање укупног броја медија на серверу није успело.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Кратак преглед количине садржаја на овом серверу.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Доступна су ажурирања додатака: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Додаци који захтевају поновно покретање: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Неуспешни заказани задаци: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Расподела медија';

  @override
  String get analyticsVideoCodecs => 'Видео кодеци';

  @override
  String get analyticsAudioCodecs => 'Аудио кодеци';

  @override
  String get analyticsContainers => 'Контејнери';

  @override
  String get analyticsTopGenres => 'Најзаступљенији жанрови';

  @override
  String get analyticsReleaseYears => 'Године издања';

  @override
  String get analyticsContentRatings => 'Оцене садржаја';

  @override
  String get analyticsRuntimeBuckets => 'Категорије трајања';

  @override
  String get analyticsFileFormats => 'Формати датотека';

  @override
  String get analyticsNoData => 'Нема доступних података.';

  @override
  String get adminServerInfo => 'Информације о серверу';

  @override
  String get adminRestartPending => 'Чека се поновно покретање';

  @override
  String get adminServerPaths => 'Путање сервера';

  @override
  String get adminServerActions => 'Радње сервера';

  @override
  String get adminRestartServer => 'Поново покрени сервер';

  @override
  String get adminShutdownServer => 'Искључи сервер';

  @override
  String get adminLibraryScanStarted => 'Скенирање библиотеке је покренуто';

  @override
  String errorGeneric(String error) {
    return 'Грешка: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Поновно покретање сервера је у току';

  @override
  String get adminServerRebootMessage =>
      'Поновно покретање сервера је у току, поново покрените Мунфин (Moonfin)';

  @override
  String get adminActiveSessions => 'Активне сесије';

  @override
  String get adminSessionsLoadFailed => 'Учитавање сесија није успело';

  @override
  String get adminNoActiveSessions => 'Нема активних сесија';

  @override
  String get adminRecentActivity => 'Недавна активност';

  @override
  String get adminNoRecentActivity => 'Нема недавне активности';

  @override
  String adminCommandFailed(String error) {
    return 'Извршавање команде није успело: $error';
  }

  @override
  String get adminSendMessage => 'Пошаљи поруку';

  @override
  String get adminMessageTextHint => 'Текст поруке';

  @override
  String get adminSetVolume => 'Подеси јачину звука';

  @override
  String get sessionPrev => 'Претходно';

  @override
  String get sessionRewind => 'Премотај уназад';

  @override
  String get sessionForward => 'Премотај унапред';

  @override
  String get sessionNext => 'Следеће';

  @override
  String get sessionVolumeDown => 'Јачина –';

  @override
  String get sessionVolumeUp => 'Јачина +';

  @override
  String get uhd4k => '4К';

  @override
  String get nowPlaying => 'Сада се репродукује';

  @override
  String get volume => 'Јачина звука';

  @override
  String get actions => 'Радње';

  @override
  String get videoCodec => 'Видео кодек';

  @override
  String get audioCodec => 'Аудио кодек';

  @override
  String get hwAccel => 'Хардверско убрзање';

  @override
  String get completion => 'Завршеност';

  @override
  String get adminClearDates => 'Обриши датуме';

  @override
  String get adminActivitySeverityAll => 'Сви нивои озбиљности';

  @override
  String get adminActivityDateRange => 'Период';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Учитавање дневника активности није успело: $error';
  }

  @override
  String get adminNoActivityEntries => 'Нема записа о активностима';

  @override
  String get adminEditDeviceName => 'Измени назив уређаја';

  @override
  String get adminCustomName => 'Прилагођени назив';

  @override
  String get adminDeviceNameUpdated => 'Назив уређаја је ажуриран';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Ажурирање уређаја није успело: $error';
  }

  @override
  String get adminDeleteDevice => 'Обриши уређај';

  @override
  String get adminDeviceDeleted => 'Уређај је обрисан';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Брисање уређаја није успело: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Уклонити уређај „$name“? Корисник ће морати поново да се пријави на овом уређају.';
  }

  @override
  String get adminDeleteAllDevices => 'Обриши све уређаје';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Уклонити уређаје ($count)? Корисници на које се ово односи мораће поново да се пријаве. Ово неће утицати на ваш тренутни уређај.';
  }

  @override
  String get adminDevicesDeletedAll => 'Уређаји су уклоњени';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Неки уређаји су уклоњени; број уређаја које није било могуће уклонити: $count.';
  }

  @override
  String get adminDevicesLoadFailed => 'Учитавање уређаја није успело';

  @override
  String get adminSearchDevices => 'Претражи уређаје';

  @override
  String get adminThisDevice => 'Овај уређај';

  @override
  String get adminEditName => 'Измени назив';

  @override
  String get adminLibrariesLoadFailed => 'Учитавање библиотека није успело';

  @override
  String get adminNoLibraries => 'Ниједна библиотека није подешена';

  @override
  String get adminScanAllLibraries => 'Скенирај све библиотеке';

  @override
  String get adminAddLibrary => 'Додај библиотеку';

  @override
  String adminScanFailed(String error) {
    return 'Покретање скенирања није успело: $error';
  }

  @override
  String get adminRenameLibrary => 'Преименуј библиотеку';

  @override
  String get adminNewName => 'Нови назив';

  @override
  String adminLibraryRenamed(String name) {
    return 'Назив библиотеке је промењен у „$name“';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Преименовање није успело: $error';
  }

  @override
  String get adminDeleteLibrary => 'Обриши библиотеку';

  @override
  String adminLibraryDeleted(String name) {
    return 'Библиотека „$name“ је обрисана';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Брисање библиотеке није успело: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Додавање путање није успело: $error';
  }

  @override
  String get adminRemovePath => 'Уклони путању';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Уклонити „$path“ из ове библиотеке?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Уклањање путање није успело: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Учитавање библиотеке није успело';

  @override
  String get adminNoMediaPaths => 'Ниједна путања до медија није подешена';

  @override
  String get adminAddPath => 'Додај путању';

  @override
  String get adminBrowseFilesystem => 'Прегледај систем датотека сервера:';

  @override
  String get adminPreferredMetadataLanguage => 'Жељени језик метаподатака';

  @override
  String get adminMetadataLanguageHint => 'нпр. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Код земље за метаподатке';

  @override
  String get adminMetadataCountryHint => 'нпр. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Путање';

  @override
  String get adminLibraryTabOptions => 'Опције';

  @override
  String get adminLibraryTabDownloaders => 'Програми за преузимање';

  @override
  String get adminLibMetadataSavers => 'Програми за чување метаподатака';

  @override
  String get adminLibSubtitleDownloaders => 'Програми за преузимање титлова';

  @override
  String get adminLibLyricDownloaders =>
      'Програми за преузимање текстова песама';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Програми за преузимање метаподатака: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Програми за преузимање слика: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Овај сервер не нуди програме за преузимање за ову врсту библиотеке.';

  @override
  String get adminLibrarySectionGeneral => 'Опште';

  @override
  String get adminLibrarySectionMetadata => 'Метаподаци';

  @override
  String get adminLibrarySectionEmbedded => 'Уграђене информације';

  @override
  String get adminLibrarySectionSubtitles => 'Титлови';

  @override
  String get adminLibrarySectionImages => 'Слике';

  @override
  String get adminLibrarySectionSeries => 'Серије';

  @override
  String get adminLibrarySectionMusic => 'Музика';

  @override
  String get adminLibrarySectionMovies => 'Филмови';

  @override
  String get adminLibRealtimeMonitor => 'Омогући праћење у реалном времену';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Открива промене датотека и аутоматски их обрађује.';

  @override
  String get adminLibEnablePhotos => 'Прикажи фотографије';

  @override
  String get adminLibSaveLocalMetadata =>
      'Сачувај слике у фасциклама са медијима';

  @override
  String get adminLibRefreshInterval => 'Аутоматско освежавање метаподатака';

  @override
  String get adminLibRefreshNever => 'Никада';

  @override
  String get adminLibDefault => 'Подразумевано';

  @override
  String get adminLibDisplayTitle => 'Приказ';

  @override
  String get adminLibDisplaySection => 'Приказ библиотеке';

  @override
  String get adminLibFolderView =>
      'Прикажи приказ фасцикли да би се виделе обичне фасцикле са медијима';

  @override
  String get adminLibSpecialsInSeasons =>
      'Прикажи специјалне епизоде у сезонама у којима су емитоване';

  @override
  String get adminLibGroupMovies => 'Групиши филмове у колекције';

  @override
  String get adminLibGroupShows => 'Групиши серије у колекције';

  @override
  String get adminLibExternalSuggestions =>
      'Прикажи спољни садржај у предлозима';

  @override
  String get adminLibDateAddedSection => 'Начин одређивања датума додавања';

  @override
  String get adminLibDateAddedLabel => 'Користи датум додавања из';

  @override
  String get adminLibDateAddedImport => 'Датум скенирања у библиотеку';

  @override
  String get adminLibDateAddedFile => 'Датум креирања датотеке';

  @override
  String get adminLibMetadataTitle => 'Метаподаци и слике';

  @override
  String get adminLibMetadataLangSection => 'Жељени језик метаподатака';

  @override
  String get adminLibChaptersSection => 'Поглавља';

  @override
  String get adminLibDummyChapterDuration =>
      'Трајање привременог поглавља (у секундама)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Трајање поглавља генерисаних за медије који немају поглавља. Подесите на 0 да бисте онемогућили.';

  @override
  String get adminLibChapterImageResolution => 'Резолуција слика поглавља';

  @override
  String get adminLibNfoTitle => 'Подешавања НФО датотека (NFO)';

  @override
  String get adminLibNfoHelp =>
      'НФО метаподаци (NFO) компатибилни су са Кодијем (Kodi) и сличним клијентима. Подешавања важе за све библиотеке у које се чувају НФО метаподаци.';

  @override
  String get adminLibKodiUser =>
      'Корисник чији ће се подаци о гледању чувати у НФО датотекама';

  @override
  String get adminLibSaveImagePaths => 'Сачувај путање слика у НФО датотекама';

  @override
  String get adminLibPathSubstitution =>
      'Омогући замену путања за слике у НФО датотекама';

  @override
  String get adminLibExtraThumbs =>
      'Копирај слике extrafanart у фасциклу extrathumbs';

  @override
  String get adminLibNone => 'Ништа';

  @override
  String adminLibRefreshDays(int days) {
    return '$days дана';
  }

  @override
  String get adminLibEmbeddedTitles => 'Користи уграђене наслове';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Користи уграђене наслове за додатке';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Користи уграђене информације о епизодама';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Дозволи уграђене титлове';

  @override
  String get adminLibEmbeddedAllowAll => 'Дозволи све';

  @override
  String get adminLibEmbeddedAllowText => 'Само текстуалне';

  @override
  String get adminLibEmbeddedAllowImage => 'Само сликовне';

  @override
  String get adminLibEmbeddedAllowNone => 'Ништа';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Прескочи преузимање ако већ постоје уграђени титлови';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Прескочи преузимање ако се језик аудио-записа подудара са језиком преузимања';

  @override
  String get adminLibRequirePerfectMatch =>
      'Захтевај потпуно подударање титлова';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Сачувај титлове у фасциклама са медијима';

  @override
  String get adminLibChapterImageExtraction => 'Издвајај слике поглавља';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Издвајај слике поглавља током скенирања библиотеке';

  @override
  String get adminLibTrickplayExtraction =>
      'Омогући издвајање слика за преглед током премотавања';

  @override
  String get adminLibTrickplayDuringScan =>
      'Издвајај слике за преглед током премотавања приликом скенирања библиотеке';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Сачувај слике за преглед током премотавања у фасциклама са медијима';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Аутоматски обједињуј серије смештене у више фасцикли';

  @override
  String get adminLibSeasonZeroName => 'Назив за приказ нулте сезоне';

  @override
  String get adminLibLufsScan =>
      'Омогући ЛУФС (LUFS) скенирање за нормализацију звука';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Дај предност нестандардној ознаци извођача';

  @override
  String get adminLibAutoAddToCollection =>
      'Аутоматски додај филмове у колекције';

  @override
  String get adminLibraryNameRequired => 'Назив библиотеке је обавезан';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Креирање библиотеке није успело: $error';
  }

  @override
  String get adminLibraryName => 'Назив библиотеке';

  @override
  String get adminSelectedPaths => 'Изабране путање:';

  @override
  String get adminCreateLibrary => 'Креирај библиотеку';

  @override
  String get paths => 'Путање:';

  @override
  String get adminDisableUser => 'Онемогући корисника';

  @override
  String get adminEnableUser => 'Омогући корисника';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Онемогућити налог корисника $name? Неће моћи да се пријави.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Омогућити налог корисника $name? Поново ће моћи да се пријави.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Кориснички налог „$name“ је онемогућен';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Кориснички налог „$name“ је омогућен';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Ажурирање смерница корисника није успело: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Учитавање корисника није успело';

  @override
  String get adminSearchUsers => 'Претражи кориснике';

  @override
  String get adminEditUser => 'Измени корисника';

  @override
  String get adminAddUser => 'Додај корисника';

  @override
  String adminUserCreateFailed(String error) {
    return 'Креирање корисника није успело: $error';
  }

  @override
  String get adminCreateUser => 'Креирај корисника';

  @override
  String get adminPasswordOptional => 'Лозинка (опционално)';

  @override
  String get adminUsernameRequired => 'Корисничко име не може бити празно';

  @override
  String adminSaveFailed(String error) {
    return 'Чување није успело: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Лозинке се не подударају';

  @override
  String adminFailed(String error) {
    return 'Није успело: $error';
  }

  @override
  String get adminUserLoadFailed => 'Учитавање корисника није успело';

  @override
  String get adminDeleteUser => 'Обриши корисника';

  @override
  String get admin => 'Администратор';

  @override
  String get adminFullAccessWarning =>
      'Администратори имају потпун приступ серверу. Додељујте ово овлашћење опрезно.';

  @override
  String get administrator => 'Администратор';

  @override
  String get adminHiddenUser => 'Скривени корисник';

  @override
  String get adminAllowMediaPlayback => 'Дозволи репродукцију медија';

  @override
  String get adminAllowAudioTranscoding => 'Дозволи транскодирање звука';

  @override
  String get adminAllowVideoTranscoding => 'Дозволи транскодирање видеа';

  @override
  String get adminAllowRemuxing => 'Дозволи поновно мултиплексирање';

  @override
  String get adminForceRemoteTranscoding =>
      'Присилно транскодирај удаљени извор';

  @override
  String get adminAllowContentDownloading => 'Дозволи преузимање садржаја';

  @override
  String get adminAllowPublicSharing => 'Дозволи јавно дељење';

  @override
  String get adminAllowRemoteControl =>
      'Дозволи даљинско управљање другим корисницима';

  @override
  String get adminAllowSharedDeviceControl =>
      'Дозволи управљање дељеним уређајима';

  @override
  String get adminAllowRemoteAccess => 'Дозволи удаљени приступ';

  @override
  String get adminLeaveEmptyNoLimit =>
      'Оставите празно ако не желите ограничење';

  @override
  String get adminMaxActiveSessions => 'Највећи број активних сесија';

  @override
  String get adminAllowLiveTvAccess => 'Дозволи приступ телевизији уживо';

  @override
  String get adminAllowLiveTvManagement =>
      'Дозволи управљање телевизијом уживо';

  @override
  String get adminAllowCollectionManagement => 'Дозволи управљање колекцијама';

  @override
  String get adminAllowSubtitleManagement => 'Дозволи управљање титловима';

  @override
  String get adminAllowLyricManagement => 'Дозволи управљање текстовима песама';

  @override
  String get adminEnableAllLibraryAccess => 'Омогући приступ свим библиотекама';

  @override
  String get adminChangePassword => 'Промени лозинку';

  @override
  String get adminNewPassword => 'Нова лозинка';

  @override
  String get adminConfirmPassword => 'Потврди лозинку';

  @override
  String get adminSetPassword => 'Постави лозинку';

  @override
  String get adminResetPassword => 'Ресетуј лозинку';

  @override
  String get adminPasswordReset => 'Лозинка је ресетована';

  @override
  String get adminPasswordUpdated => 'Лозинка је ажурирана';

  @override
  String get adminUserSettings => 'Корисничка подешавања';

  @override
  String get adminLibraryAccess => 'Приступ библиотекама';

  @override
  String get adminEnableAllDevices => 'Омогући приступ свим уређајима';

  @override
  String get adminEnableAllChannels => 'Омогући приступ свим каналима';

  @override
  String get adminParentalControl => 'Родитељски надзор';

  @override
  String get adminMaxParentalRating => 'Највиша дозвољена старосна оцена';

  @override
  String get adminMaxParentalRatingHint =>
      'Садржај са вишом оценом биће скривен од овог корисника.';

  @override
  String get adminParentalRatingNone => 'Ништа';

  @override
  String get adminBlockUnratedItems =>
      'Блокирај ставке без оцена или са непрепознатим подацима о оцени';

  @override
  String get adminUnratedBook => 'Књиге';

  @override
  String get adminUnratedChannelContent => 'Канали';

  @override
  String get adminUnratedLiveTvChannel => 'Телевизија уживо';

  @override
  String get adminUnratedMovie => 'Филмови';

  @override
  String get adminUnratedMusic => 'Музика';

  @override
  String get adminUnratedTrailer => 'Трејлери';

  @override
  String get adminUnratedSeries => 'Серије';

  @override
  String get adminAccessSchedules => 'Распореди приступа';

  @override
  String get adminAccessSchedulesHint =>
      'Дозволи приступ само у доленаведеним терминима. Ако распоред није подешен, приступ је дозвољен током целог дана.';

  @override
  String get adminAddSchedule => 'Додај распоред';

  @override
  String get adminScheduleDay => 'Дан';

  @override
  String get adminScheduleStart => 'Почетак';

  @override
  String get adminScheduleEnd => 'Крај';

  @override
  String get adminDayEveryday => 'Сваког дана';

  @override
  String get adminDayWeekday => 'Радним даном';

  @override
  String get adminDayWeekend => 'Викендом';

  @override
  String get adminDaySunday => 'Недеља';

  @override
  String get adminDayMonday => 'Понедељак';

  @override
  String get adminDayTuesday => 'Уторак';

  @override
  String get adminDayWednesday => 'Среда';

  @override
  String get adminDayThursday => 'Четвртак';

  @override
  String get adminDayFriday => 'Петак';

  @override
  String get adminDaySaturday => 'Субота';

  @override
  String get adminAllowedTags => 'Дозвољене ознаке';

  @override
  String get adminAllowedTagsHint =>
      'Приказује се само садржај са овим ознакама. Оставите празно да бисте дозволили сав садржај.';

  @override
  String get adminBlockedTags => 'Блокиране ознаке';

  @override
  String get adminBlockedTagsHint =>
      'Садржај са овим ознакама биће скривен од овог корисника.';

  @override
  String get adminAddTag => 'Додај ознаку';

  @override
  String get adminAuthProvider => 'Провајдер аутентификације';

  @override
  String get adminPasswordResetProvider => 'Провајдер за ресетовање лозинке';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Највећи број неуспешних покушаја пријаве пре закључавања';

  @override
  String get adminLoginAttemptsHint =>
      'Поставите на 0 за подразумевану вредност или на -1 да бисте онемогућили закључавање.';

  @override
  String get adminSyncPlayAccess => 'Приступ функцији СинкПлеј (SyncPlay)';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Дозволи креирање група и придруживање њима';

  @override
  String get adminSyncPlayJoin => 'Дозволи придруживање групама';

  @override
  String get adminSyncPlayNone => 'Нема приступа';

  @override
  String get adminContentDeletionFolders => 'Дозволи брисање садржаја из';

  @override
  String get adminResetPasswordWarning =>
      'Овим ће лозинка бити уклоњена. Корисник ће моћи да се пријави без лозинке.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Сервер је вратио ХТТП (HTTP) статус $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Да ли сте сигурни да желите да обришете корисника $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Корисник „$name“ је обрисан';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Брисање корисника није успело: $error';
  }

  @override
  String get adminCreateApiKey => 'Креирај кључ АПИ-ја';

  @override
  String get adminAppName => 'Назив апликације';

  @override
  String get adminApiKeyCreated => 'Кључ АПИ-ја је креиран';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Кључ је успешно креиран. Сервер није вратио токен. Проверите кључеве АПИ-ја на серверу.';

  @override
  String get adminKeyCopied => 'Кључ је копиран у међуспремник';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Креирање кључа није успело: $error';
  }

  @override
  String get adminKeyTokenMissing => 'У одговору сервера недостаје токен кључа';

  @override
  String get adminRevokeApiKey => 'Опозови кључ АПИ-ја';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Опозвати кључ за $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Кључ АПИ-ја је опозван';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Опозив кључа није успео: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Учитавање АПИ кључева није успело';

  @override
  String get adminApiKeysTitle => 'АПИ кључеви';

  @override
  String get adminCreateKey => 'Направи кључ';

  @override
  String get adminNoApiKeys => 'Није пронађен ниједан АПИ кључ';

  @override
  String get adminUnknownApp => 'Непозната апликација';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Токен: $token\\nНаправљено: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Направи резервну копију';

  @override
  String get adminBackupDatabase => 'База података';

  @override
  String get adminBackupDatabaseAlways => 'Увек укључено';

  @override
  String get adminBackupMetadata => 'Метаподаци';

  @override
  String get adminBackupSubtitles => 'Титлови';

  @override
  String get adminBackupTrickplay => 'Слике за навигацију кроз видео';

  @override
  String get adminCreatingBackup => 'Прављење резервне копије...';

  @override
  String get adminBackupCreated => 'Резервна копија је успешно направљена';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Прављење резервне копије није успело: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Путања до резервне копије недостаје у одговору сервера';

  @override
  String adminBackupManifest(String name) {
    return 'Манифест: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Учитавање манифеста није успело: $error';
  }

  @override
  String get adminConfirmRestore => 'Потврди враћање';

  @override
  String get adminRestoringBackup => 'Враћање резервне копије...';

  @override
  String adminRestoreFailed(String error) {
    return 'Враћање резервне копије није успело: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Учитавање резервних копија није успело';

  @override
  String get adminCreateBackup => 'Направи резервну копију';

  @override
  String get adminNoBackups => 'Није пронађена ниједна резервна копија';

  @override
  String get adminViewDetails => 'Прикажи детаље';

  @override
  String get restore => 'Врати';

  @override
  String get adminLogsLoadFailed => 'Учитавање евиденција сервера није успело';

  @override
  String get adminNoLogFiles => 'Нису пронађене датотеке евиденције';

  @override
  String get adminLogCopied => 'Евиденција је копирана у привремену меморију';

  @override
  String get adminSaveLogFile => 'Сачувај датотеку евиденције';

  @override
  String adminSavedTo(String path) {
    return 'Сачувано у $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Чување датотеке није успело: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Учитавање датотеке $fileName није успело';
  }

  @override
  String get adminSearchInLog => 'Претражи евиденцију';

  @override
  String get adminNoMatchingLines => 'Нема одговарајућих редова';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Учитавање задатака није успело: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Није пронађен ниједан заказани задатак';

  @override
  String get adminNoTasksMatchFilter =>
      'Ниједан задатак не одговара тренутном филтеру';

  @override
  String adminTaskStartFailed(String error) {
    return 'Покретање задатка није успело: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Заустављање задатка није успело: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Учитавање задатка није успело: $error';
  }

  @override
  String get adminRunNow => 'Покрени одмах';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Уклањање окидача није успело: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Додавање окидача није успело: $error';
  }

  @override
  String get adminLastExecution => 'Последње извршавање';

  @override
  String get adminTriggers => 'Окидачи';

  @override
  String get adminAddTrigger => 'Додај окидач';

  @override
  String get adminNoTriggers => 'Ниједан окидач није подешен';

  @override
  String get adminTriggerType => 'Тип окидача';

  @override
  String get adminNoLimit => 'Без ограничења';

  @override
  String adminHours(String hours) {
    return '$hours ч.';
  }

  @override
  String get adminDayOfWeek => 'Дан у недељи';

  @override
  String get adminSearchPlugins => 'Претражи додатке...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Промена стања додатка није успела: $error';
  }

  @override
  String get adminUninstallPlugin => 'Деинсталирај додатак';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Да ли сте сигурни да желите да деинсталирате „$name“?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Деинсталација додатка није успела: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Инсталација пакета није успела: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Инсталација ажурирања није успела: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Учитавање додатака није успело: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Ниједан додатак не одговара претрази';

  @override
  String get adminNoPluginsInstalled => 'Ниједан додатак није инсталиран';

  @override
  String adminInstallUpdate(String version) {
    return 'Инсталирај ажурирање (в$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Учитавање каталога није успело: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'Ниједан пакет не одговара претрази';

  @override
  String get adminNoPackagesAvailable => 'Нема доступних пакета';

  @override
  String get adminExperimentalIntegration => 'Експериментална интеграција';

  @override
  String get adminExperimentalWarning =>
      'Интеграција подешавања додатака је и даље експериментална. Неке странице са подешавањима можда се неће исправно приказивати.';

  @override
  String get continueAction => 'Настави';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '„$name“ ће бити уклоњен након поновног покретања сервера';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Деинсталација није успела: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Ажурирање додатка „$name“ на в$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Учитавање додатка није успело: $error';
  }

  @override
  String get adminPluginNotFound => 'Додатак није пронађен';

  @override
  String adminPluginVersion(String version) {
    return 'Верзија $version';
  }

  @override
  String get adminEnablePlugin => 'Омогући додатак';

  @override
  String get adminPluginSettingsPage => 'Страница са подешавањима додатка';

  @override
  String get adminRevisionHistory => 'Историја ревизија';

  @override
  String get adminNoChangelog => 'Нема доступног дневника измена.';

  @override
  String get adminRemoveRepository => 'Уклони складиште';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Да ли сте сигурни да желите да уклоните „$name“?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Чување складишта није успело: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Учитавање складишта није успело: $error';
  }

  @override
  String get adminRepositoryNameHint => 'нпр. Џелифин Стејбл (Jellyfin Stable)';

  @override
  String get adminRepositoryUrl => 'УРЛ складишта';

  @override
  String get adminAddEntry => 'Додај ставку';

  @override
  String get adminInvalidUrl => 'Неважећи УРЛ';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Учитавање подешавања додатка није успело: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Није могуће отворити $uri';
  }

  @override
  String get adminOpenInBrowser => 'Отвори у прегледачу';

  @override
  String get adminOpenExternally => 'Отвори у спољној апликацији';

  @override
  String get adminGeneralSettings => 'Општа подешавања';

  @override
  String get adminServerName => 'Назив сервера';

  @override
  String get adminPreferredMetadataCountry => 'Жељена земља метаподатака';

  @override
  String get adminCachePath => 'Путања до кеша';

  @override
  String get adminMetadataPath => 'Путања до метаподатака';

  @override
  String get adminLibraryScanConcurrency => 'Паралелност скенирања библиотеке';

  @override
  String get adminParallelImageEncodingLimit =>
      'Ограничење паралелног кодирања слика';

  @override
  String get adminSlowResponseThreshold => 'Праг спорог одговора (мс)';

  @override
  String get adminBrandingLoadFailed =>
      'Учитавање подешавања брендирања није успело';

  @override
  String get adminLoginDisclaimer => 'Напомена при пријављивању';

  @override
  String get adminLoginDisclaimerHint =>
      'ХТМЛ који се приказује испод обрасца за пријављивање';

  @override
  String get adminCustomCss => 'Прилагођени ЦСС';

  @override
  String get adminCustomCssHint => 'Прилагођени ЦСС примењен на веб-интерфејс';

  @override
  String get adminEnableSplashScreen => 'Омогући уводни екран';

  @override
  String get adminStreamingLoadFailed =>
      'Учитавање подешавања стримовања није успело';

  @override
  String get adminStreamingDescription =>
      'Подесите глобална ограничења брзине протока за стримовање путем удаљених веза.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Ограничење брзине протока за удаљене клијенте (Мб/с)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Оставите празно или унесите 0 за неограничено';

  @override
  String get adminPlaybackLoadFailed =>
      'Учитавање подешавања репродукције није успело';

  @override
  String get adminHardwareAcceleration => 'Хардверско убрзање';

  @override
  String get adminVaapiDevice => 'ВА-АПИ (VA-API) уређај';

  @override
  String get adminEnableHardwareEncoding => 'Омогући хардверско кодирање';

  @override
  String get adminEnableHardwareDecoding => 'Омогући хардверско декодирање за:';

  @override
  String get adminEncodingThreads => 'Нити кодирања';

  @override
  String get adminAutomatic => '0 = аутоматски';

  @override
  String get adminTranscodingTempPath =>
      'Путања до привремене фасцикле за транскодирање';

  @override
  String get adminEnableFallbackFont => 'Омогући резервни фонт';

  @override
  String get adminFallbackFontPath => 'Путања до резервног фонта';

  @override
  String get adminAllowSegmentDeletion => 'Дозволи брисање сегмената';

  @override
  String get adminSegmentKeepSeconds => 'Време задржавања сегмента (секунде)';

  @override
  String get adminThrottleBuffering => 'Ограничи баферовање';

  @override
  String get adminTrickplayLoadFailed =>
      'Учитавање подешавања слика за навигацију кроз видео није успело';

  @override
  String get adminEnableHardwareAcceleration => 'Омогући хардверско убрзање';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Омогући издвајање само кључних кадрова';

  @override
  String get adminKeyFrameSubtitle => 'Брже, али мање прецизно';

  @override
  String get adminScanBehavior => 'Понашање скенирања';

  @override
  String get adminProcessPriority => 'Приоритет процеса';

  @override
  String get adminImageSettings => 'Подешавања слика';

  @override
  String get adminIntervalMs => 'Интервал (мс)';

  @override
  String get adminCaptureFrameSubtitle => 'Учесталост снимања кадрова';

  @override
  String get adminWidthResolutions => 'Резолуције ширине';

  @override
  String get adminTileWidth => 'Ширина плочице';

  @override
  String get adminTileHeight => 'Висина плочице';

  @override
  String get adminQualitySubtitle =>
      'Мање вредности = бољи квалитет, веће датотеке';

  @override
  String get adminProcessThreads => 'Нити процеса';

  @override
  String get adminResumeLoadFailed =>
      'Учитавање подешавања наставка репродукције није успело';

  @override
  String get adminResumeDescription =>
      'Подесите када садржај треба означити као делимично или у потпуности репродукован.';

  @override
  String get adminMinResumePercentage => 'Минимални проценат за наставак';

  @override
  String get adminMinResumeSubtitle =>
      'Садржај мора бити репродукован преко овог процента да би се напредак сачувао';

  @override
  String get adminMaxResumePercentage => 'Максимални проценат за наставак';

  @override
  String get adminMaxResumeSubtitle =>
      'Садржај се сматра репродукованим у целости када пређе овај проценат';

  @override
  String get adminMinResumeDuration =>
      'Минимално трајање за наставак (секунде)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'За ставке краће од овог трајања није могуће наставити репродукцију';

  @override
  String get adminMinAudiobookResume =>
      'Минимални проценат за наставак аудио-књиге';

  @override
  String get adminMaxAudiobookResume =>
      'Максимални проценат за наставак аудио-књиге';

  @override
  String get adminNetworkingLoadFailed =>
      'Учитавање мрежних подешавања није успело';

  @override
  String get adminNetworkingWarning =>
      'Измене мрежних подешавања могу захтевати поновно покретање сервера.';

  @override
  String get adminEnableRemoteAccess => 'Омогући удаљени приступ';

  @override
  String get ports => 'Портови';

  @override
  String get adminHttpPort => 'ХТТП порт';

  @override
  String get adminHttpsPort => 'ХТТПС порт';

  @override
  String get adminPublicHttpsPort => 'Јавни ХТТПС порт';

  @override
  String get adminBaseUrl => 'Основни УРЛ';

  @override
  String get adminBaseUrlHint => 'нпр. /jellyfin';

  @override
  String get https => 'ХТТПС';

  @override
  String get adminEnableHttps => 'Омогући ХТТПС';

  @override
  String get adminLocalNetwork => 'Локална мрежа';

  @override
  String get adminLocalNetworkAddresses => 'Адресе локалне мреже';

  @override
  String get adminKnownProxies => 'Познати посреднички сервери';

  @override
  String get adminRemoteIpFilter => 'Филтер удаљених ИП адреса';

  @override
  String get adminRemoteIpFilterEntries => 'Филтер удаљених ИП адреса';

  @override
  String get adminCertificatePath => 'Путања до сертификата';

  @override
  String get whitelist => 'Бела листа';

  @override
  String get blacklist => 'Црна листа';

  @override
  String get notSet => 'Није постављено';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Учитавање метаподатака није успело: $error';
  }

  @override
  String get adminRefreshMetadata => 'Освежи метаподатке';

  @override
  String get recursive => 'Рекурзивно';

  @override
  String get adminReplaceAllMetadata => 'Замени све метаподатке';

  @override
  String get adminMetadataRefreshRequested =>
      'Затражено је освежавање метаподатака';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Освежавање метаподатака није успело: $error';
  }

  @override
  String get adminNoRemoteMatches =>
      'Нису пронађени подударни резултати на удаљеним изворима';

  @override
  String get adminRemoteResults => 'Резултати са удаљених извора';

  @override
  String get adminRemoteMetadataApplied =>
      'Примењени су метаподаци са удаљеног извора';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Претрага удаљених извора није успела: $error';
  }

  @override
  String get adminUpdateContentType => 'Ажурирај тип садржаја';

  @override
  String get adminContentType => 'Тип садржаја';

  @override
  String get adminContentTypeUpdated => 'Тип садржаја је ажуриран';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Ажурирање типа садржаја није успело: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Учитавање уређивача метаподатака није успело';

  @override
  String get adminNoPeopleEntries => 'Нема уноса о особама';

  @override
  String get adminNoExternalIds => 'Нема доступних спољних идентификатора';

  @override
  String adminImageUpdated(String imageType) {
    return 'Слика типа „$imageType“ је ажурирана';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Преузимање слике није успело: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Формат слике није подржан';

  @override
  String get adminImageReadFailed => 'Читање изабране слике није успело';

  @override
  String adminImageUploaded(String imageType) {
    return 'Слика типа „$imageType“ је отпремљена';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Отпремање слике није успело: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Обриши слику типа „$imageType“';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Слика типа „$imageType“ је обрисана';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Брисање слике није успело: $error';
  }

  @override
  String get adminAllProviders => 'Сви добављачи';

  @override
  String get adminNoRemoteImages => 'Нису пронађене слике на удаљеним изворима';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Откривање тјунера није успело: $error';
  }

  @override
  String get adminTunerTypeM3u => 'М3У тјунер';

  @override
  String get adminTunerTypeHdHomerun => 'ХДХоумРан (HDHomeRun)';

  @override
  String get adminTunerFileOrUrl => 'Датотека или УРЛ';

  @override
  String get adminTunerIpAddress => 'ИП адреса тјунера';

  @override
  String get adminTunerFriendlyName => 'Приказно име';

  @override
  String get adminTunerUserAgent => 'Кориснички агент';

  @override
  String get adminTunerCount => 'Ограничење истовремених веза';

  @override
  String get adminTunerCountHelp =>
      'Највећи број стримова које тјунер може истовремено да испоручује. Поставите на 0 за неограничен број.';

  @override
  String get adminTunerFallbackBitrate =>
      'Резервно ограничење брзине протока за стримовање';

  @override
  String get adminTunerImportFavoritesOnly => 'Увези само омиљене канале';

  @override
  String get adminTunerAllowHwTranscoding => 'Дозволи хардверско транскодирање';

  @override
  String get adminTunerAllowFmp4 =>
      'Дозволи фМП4 (fMP4) контејнер за транскодирање';

  @override
  String get adminTunerAllowStreamSharing => 'Дозволи дељење стримова';

  @override
  String get adminTunerEnableStreamLooping => 'Омогући понављање стрима';

  @override
  String get adminTunerIgnoreDts => 'Занемари ДТС (DTS)';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Читај улазни ток изворном брзином кадрова';

  @override
  String get adminProviderXmltv => 'Икс-ем-ел-ти-ви (XMLTV)';

  @override
  String get adminProviderSchedulesDirect =>
      'Шедјулс Дајрект (Schedules Direct)';

  @override
  String get adminXmltvPath => 'Датотека или УРЛ';

  @override
  String get adminXmltvMoviePrefix => 'Префикс филмова';

  @override
  String get adminXmltvMovieCategories => 'Категорије филмова';

  @override
  String get adminXmltvCategoriesHelp =>
      'Раздвојите више категорија усправном цртом.';

  @override
  String get adminXmltvKidsCategories => 'Дечје категорије';

  @override
  String get adminXmltvNewsCategories => 'Категорије вести';

  @override
  String get adminXmltvSportsCategories => 'Категорије спорта';

  @override
  String get adminSdUsername => 'Корисничко име';

  @override
  String get adminSdPassword => 'Лозинка';

  @override
  String get adminSdCountry => 'Земља';

  @override
  String get adminSdCountrySelect => 'Изаберите земљу';

  @override
  String get adminSdPostalCode => 'Поштански број';

  @override
  String get adminEnableAllTuners => 'Омогући све тјунере';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Уклањање тјунера није успело: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Уклањање добављача није успело: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Путања за снимање серија';

  @override
  String get adminMovieRecordingPath => 'Путања за снимање филмова';

  @override
  String get adminGuideDaysAuto => 'Аутоматски';

  @override
  String get adminRecordingPostProcessor =>
      'Путања до апликације за накнадну обраду';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Аргументи апликације за накнадну обраду';

  @override
  String get adminSaveRecordingNfo => 'Сачувај НФО (NFO) метаподатке снимка';

  @override
  String get adminSaveRecordingImages => 'Сачувај слике снимка';

  @override
  String get adminLiveTvSectionPaths => 'Путање за снимање';

  @override
  String get adminLiveTvSectionPostProcessing => 'Накнадна обрада';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Чување подешавања није успело: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Учитавање администрације ТВ-а уживо није успело';

  @override
  String get adminTunerDevices => 'Тјунерски уређаји';

  @override
  String get adminNoTunerHosts => 'Није конфигурисан ниједан тјунерски домаћин';

  @override
  String get adminGuideProviders => 'Пружаоци ТВ водича';

  @override
  String get adminGuideRefreshStarted =>
      'Освежавање података ТВ водича је започето';

  @override
  String get adminGuideRefreshUnavailable =>
      'Задатак за освежавање ТВ водича није доступан на овом серверу.';

  @override
  String get adminNoListingProviders =>
      'Није конфигурисан ниједан пружалац ТВ програма';

  @override
  String get adminSettingsSaved => 'Подешавања су сачувана';

  @override
  String get adminBackupsNotAvailable =>
      'Резервне копије нису доступне у овој верзији сервера.';

  @override
  String get adminRestoreWarning1 =>
      'Враћањем резервне копије СВИ тренутни подаци сервера биће замењени подацима из резервне копије.';

  @override
  String get adminRestoreWarning2 =>
      'Тренутна подешавања сервера, корисници и подаци библиотеке биће преписани.';

  @override
  String get adminRestoreWarning3 =>
      'Сервер ће се поново покренути након враћања резервне копије.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Желите ли сада да вратите резервну копију $name?';
  }

  @override
  String get adminBackupsTitle => 'Резервне копије';

  @override
  String get adminUnknownDate => 'Непознат датум';

  @override
  String get adminUnnamedBackup => 'Неименована резервна копија';

  @override
  String get adminApply => 'Примени';

  @override
  String get adminLogsTitle => 'Дневници сервера';

  @override
  String get adminLogsNewestFirst => 'Најновије прво';

  @override
  String get adminLogsOldestFirst => 'Најстарије прво';

  @override
  String get adminLogsJustNow => 'Управо сада';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'Пре $minutes мин';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'Пре $hours ч';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'Пре $days д';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Учитавање датотеке $fileName није успело';
  }

  @override
  String adminLogViewerMatches(int count) {
    return 'Подударања: $count';
  }

  @override
  String get adminLogViewerNoMatches => 'Нема редова који се подударају';

  @override
  String get adminMetadataEditorTitle => 'Уређивач метаподатака';

  @override
  String get adminMetadataIdentify => 'Идентификуј';

  @override
  String get adminMetadataType => 'Тип';

  @override
  String get adminMetadataDetails => 'Детаљи';

  @override
  String get adminMetadataExternalIds => 'Спољни идентификатори';

  @override
  String get adminMetadataImages => 'Слике';

  @override
  String get adminMetadataFieldTitle => 'Наслов';

  @override
  String get adminMetadataFieldSortTitle => 'Наслов за сортирање';

  @override
  String get adminMetadataFieldOriginalTitle => 'Оригинални наслов';

  @override
  String get adminMetadataFieldPremiereDate => 'Датум премијере (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldEndDate => 'Датум завршетка (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldProductionYear => 'Година производње';

  @override
  String get adminMetadataFieldOfficialRating => 'Званична оцена';

  @override
  String get adminMetadataFieldCommunityRating => 'Оцена заједнице';

  @override
  String get adminMetadataFieldCriticRating => 'Оцена критичара';

  @override
  String get adminMetadataFieldCustomRating => 'Прилагођена оцена';

  @override
  String get adminMetadataFieldTagline => 'Слоган';

  @override
  String get adminMetadataFieldOverview => 'Садржај';

  @override
  String get adminMetadataFieldDisplayOrder => 'Редослед приказа';

  @override
  String get adminMetadataDisplayOrderAired => 'Према емитовању';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Према датуму првог емитовања';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Апсолутни';

  @override
  String get adminMetadataDisplayOrderDvd => 'ДВД';

  @override
  String get adminMetadataDisplayOrderDigital => 'Дигитални';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Према наративном луку';

  @override
  String get adminMetadataDisplayOrderProduction => 'Према продукцији';

  @override
  String get adminMetadataDisplayOrderTv => 'ТВ';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Алтернативни';

  @override
  String get adminMetadataDisplayOrderRegional => 'Регионални';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Алтернативни ДВД';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Према датуму измене';

  @override
  String get adminMetadataDisplayOrderSortName => 'Према називу за сортирање';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Према датуму објављивања';

  @override
  String get adminMetadataSettings => 'Подешавања метаподатака';

  @override
  String get adminMetadataDownloadLanguage => 'Жељени језик преузимања';

  @override
  String get adminMetadataCountryRegion => 'Земља/регион';

  @override
  String get adminMetadataInheritHelp =>
      'Оставите подразумевану вредност да бисте наследили подешавање од надређене ставке или подразумевано подешавање сервера.';

  @override
  String get adminMetadataField3DFormat => '3Д формат';

  @override
  String get adminMetadataPersonKindActor => 'Глумац';

  @override
  String get adminMetadataPersonKindDirector => 'Редитељ';

  @override
  String get adminMetadataPersonKindComposer => 'Композитор';

  @override
  String get adminMetadataPersonKindWriter => 'Писац';

  @override
  String get adminMetadataPersonKindGuestStar => 'Гостујућа звезда';

  @override
  String get adminMetadataPersonKindProducer => 'Продуцент';

  @override
  String get adminMetadataPersonKindConductor => 'Диригент';

  @override
  String get adminMetadataPersonKindLyricist => 'Текстописац';

  @override
  String get adminMetadataPersonKindArranger => 'Аранжер';

  @override
  String get adminMetadataPersonKindEngineer => 'Инжењер';

  @override
  String get adminMetadataPersonKindMixer => 'Миксер';

  @override
  String get adminMetadataPersonKindRemixer => 'Ремиксер';

  @override
  String get adminMetadataPersonKindCreator => 'Творац';

  @override
  String get adminMetadataPersonKindArtist => 'Уметник';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Извођач албума';

  @override
  String get adminMetadataPersonKindAuthor => 'Аутор';

  @override
  String get adminMetadataPersonKindIllustrator => 'Илустратор';

  @override
  String get adminMetadataPersonKindPenciller => 'Цртач оловком';

  @override
  String get adminMetadataPersonKindInker => 'Тушер';

  @override
  String get adminMetadataPersonKindColorist => 'Колориста';

  @override
  String get adminMetadataPersonKindLetterer => 'Аутор текста у стрипу';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Аутор омота';

  @override
  String get adminMetadataPersonKindEditor => 'Уредник';

  @override
  String get adminMetadataPersonKindTranslator => 'Преводилац';

  @override
  String get adminMetadataPersonKindNarrator => 'Наратор';

  @override
  String get adminMetadataAirDays => 'Дани емитовања';

  @override
  String get adminMetadataLockItem =>
      'Закључај ову ставку да би се спречиле будуће измене метаподатака';

  @override
  String get adminMetadataEnabledFields => 'Омогућена поља';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Опозовите избор поља да бисте га закључали и спречили измену његових података.';

  @override
  String get adminMetadataLockFieldName => 'Назив';

  @override
  String get adminMetadataLockFieldOverview => 'Садржај';

  @override
  String get adminMetadataLockFieldGenres => 'Жанрови';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Родитељска оцена';

  @override
  String get adminMetadataLockFieldCast => 'Особе';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Локације продукције';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Место рођења';

  @override
  String get adminMetadataLockFieldRuntime => 'Трајање';

  @override
  String get adminMetadataLockFieldStudios => 'Студији';

  @override
  String get adminMetadataLockFieldTags => 'Ознаке';

  @override
  String get adminMetadataGenres => 'Жанрови';

  @override
  String get adminMetadataTags => 'Ознаке';

  @override
  String get adminMetadataStudios => 'Студији';

  @override
  String get adminMetadataPeople => 'Особе';

  @override
  String get adminMetadataAddGenre => 'Додај жанр';

  @override
  String get adminMetadataAddTag => 'Додај ознаку';

  @override
  String get adminMetadataAddStudio => 'Додај студио';

  @override
  String get adminMetadataAddPerson => 'Додај особу';

  @override
  String get adminMetadataEditPerson => 'Уреди особу';

  @override
  String get adminMetadataRole => 'Улога';

  @override
  String get adminMetadataImagePrimary => 'Главна';

  @override
  String get adminMetadataImageBackdrop => 'Позадинска слика';

  @override
  String get adminMetadataImageLogo => 'Лого';

  @override
  String get adminMetadataImageBanner => 'Банер';

  @override
  String get adminMetadataImageThumb => 'Сличица';

  @override
  String get adminMetadataProvider => 'Добављач';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Слика типа $imageType је ажурирана';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Слика типа $imageType је отпремљена';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Слика типа $imageType је обрисана';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Преузимање слике није успело: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Читање изабране слике није успело';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Отпремање слике није успело: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Обриши слику типа $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Овим се уклања тренутна слика са ставке.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Брисање слике није успело: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Изабери слику типа $imageType';
  }

  @override
  String get adminMetadataUpload => 'Отпреми';

  @override
  String get adminMetadataUpdate => 'Ажурирај';

  @override
  String get adminMetadataRemoteImage => 'Удаљена слика';

  @override
  String get adminPluginsInstalled => 'Инсталирани';

  @override
  String get adminPluginsCatalog => 'Каталог';

  @override
  String get adminPluginsActive => 'Активни';

  @override
  String get adminPluginsRestart => 'Поново покрени';

  @override
  String get adminPluginsRestartRequired => 'Потребно је поновно покретање';

  @override
  String get adminPluginsNoSearchResults =>
      'Ниједан додатак не одговара вашој претрази';

  @override
  String get adminPluginsNoneInstalled => 'Нема инсталираних додатака';

  @override
  String get adminPluginsNoneActive => 'Нема активних додатака';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Ниједан додатак не захтева поновно покретање сервера';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Доступно је ажурирање: в$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Доступно је ажурирање';

  @override
  String get adminPluginsPendingRemoval =>
      'Чека уклањање након поновног покретања';

  @override
  String get adminPluginsChangesPending => 'Измене чекају поновно покретање';

  @override
  String get adminPluginsEnable => 'Омогући';

  @override
  String get adminPluginsDisable => 'Онемогући';

  @override
  String get adminPluginsInstallUpdate => 'Инсталирај ажурирање';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Инсталирај ажурирање (в$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Ниједан пакет не одговара вашој претрази';

  @override
  String get adminPluginsCatalogEmpty => 'Нема доступних пакета';

  @override
  String adminPluginsInstalling(String name) {
    return 'Инсталација пакета „$name“ је у току...';
  }

  @override
  String get adminPluginDetailExperimental => 'Експериментална интеграција';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Интеграција подешавања додатака је и даље експериментална. Нека поља или распореди можда се још неће исправно приказивати.';

  @override
  String get adminPluginDetailToggle404 =>
      'Промена стања додатка није успела. Сервер није могао да пронађе ову верзију додатка. Освежите листу додатака, па покушајте поново.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Промена стања додатка није успела. За детаље погледајте дневнике сервера.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Подешавања: $name';
  }

  @override
  String get adminPluginDetailDetails => 'Детаљи';

  @override
  String get adminPluginDetailDeveloper => 'Програмер';

  @override
  String get adminPluginDetailRepository => 'Репозиторијум';

  @override
  String get adminPluginDetailBundled => 'Укључен у пакет';

  @override
  String get adminPluginDetailEnablePlugin => 'Омогући додатак';

  @override
  String get adminPluginDetailRestartRequired =>
      'Да би измене ступиле на снагу, потребно је поново покренути сервер.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Овај додатак биће уклоњен након поновног покретања сервера.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Дошло је до квара овог додатка и можда неће исправно радити.';

  @override
  String get adminPluginDetailNotSupported =>
      'Тренутна верзија сервера не подржава овај додатак.';

  @override
  String get adminPluginDetailSuperseded =>
      'Овај додатак је замењен новијом верзијом.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Учитавање репозиторијума није успело: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Уклони репозиторијум';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Желите ли заиста да уклоните „$name“?';
  }

  @override
  String get adminReposRemove => 'Уклони';

  @override
  String adminReposSaveFailed(String error) {
    return 'Чување репозиторијума није успело: $error';
  }

  @override
  String get adminReposEmpty => 'Ниједан репозиторијум није конфигурисан';

  @override
  String get adminReposEmptySubtitle =>
      'Додајте репозиторијум да бисте прегледали доступне додатке';

  @override
  String get adminReposUnnamed => '(без назива)';

  @override
  String get adminReposEditTitle => 'Уреди репозиторијум';

  @override
  String get adminReposAddTitle => 'Додај репозиторијум';

  @override
  String get adminReposUrl => 'УРЛ репозиторијума';

  @override
  String get adminReposNameHint => 'нпр. Џелифин стабилна верзија';

  @override
  String get adminPluginSettingsInvalidUrl => 'Неважећи УРЛ';

  @override
  String get adminGeneralSettingsTitle => 'Општа подешавања';

  @override
  String get adminGeneralMetadataLanguage => 'Жељени језик метаподатака';

  @override
  String get adminGeneralMetadataLanguageHint => 'нпр. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Жељена земља за метаподатке';

  @override
  String get adminGeneralMetadataCountryHint => 'нпр. US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Паралелност скенирања библиотеке';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Ограничење паралелног кодирања слика';

  @override
  String get adminUnknownError => 'Непозната грешка';

  @override
  String get adminBrowse => 'Прегледај';

  @override
  String get adminCloseBrowser => 'Затвори прегледач';

  @override
  String get adminNetworkingTitle => 'Мрежа';

  @override
  String get adminNetworkingRestartWarning =>
      'Промене мрежних подешавања могу захтевати поновно покретање сервера.';

  @override
  String get adminNetworkingEnableHttps => 'Омогући ХТТПС';

  @override
  String get adminNetworkingAddressHint => 'нпр. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Познати проксији';

  @override
  String get adminNetworkingProxyHint => 'нпр. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Листа дозвољених';

  @override
  String get adminNetworkingBlacklist => 'Листа забрањених';

  @override
  String get adminNetworkingAddEntry => 'Додај ставку';

  @override
  String get adminBrandingTitle => 'Брендирање';

  @override
  String get adminBrandingLoginDisclaimer => 'Напомена при пријављивању';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'ХТМЛ који се приказује испод обрасца за пријаву';

  @override
  String get adminBrandingCustomCss => 'Прилагођени ЦСС';

  @override
  String get adminBrandingCustomCssHint =>
      'Прилагођени ЦСС који се примењује на веб-интерфејс';

  @override
  String get adminBrandingEnableSplash => 'Омогући уводни екран';

  @override
  String get adminBrandingSplashUpload => 'Отпреми слику';

  @override
  String get adminBrandingSplashUploaded => 'Уводни екран је ажуриран';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Отпремање уводног екрана није успело';

  @override
  String get adminBrandingSplashDeleted => 'Уводни екран је уклоњен';

  @override
  String get adminBrandingNoSplash => 'Нема прилагођеног уводног екрана';

  @override
  String get adminPlaybackHwAccel => 'Хардверско убрзање';

  @override
  String get adminPlaybackHwAccelLabel => 'Хардверско убрзање';

  @override
  String get adminPlaybackEnableHwEncoding => 'Омогући хардверско кодирање';

  @override
  String get adminPlaybackQsvDevice => 'Квик синк видео уређај';

  @override
  String get adminPlaybackEnhancedNvdec => 'Омогући побољшани декодер НВДЕК';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Дај предност изворном системском хардверском декодеру';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Десетобитно декодирање ХЕВЦ-а';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Десетобитно декодирање ВП9';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'Декодирање ХЕВЦ РЕкст од 8/10 бита';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'Декодирање ХЕВЦ РЕкст од 12 бита';

  @override
  String get adminPlaybackHwEncodingSection => 'Хардверско кодирање';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Дозволи ХЕВЦ кодирање';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Дозволи АВ1 кодирање';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Омогући Интелов Х.264 кодер мале потрошње';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Омогући Интелов ХЕВЦ кодер мале потрошње';

  @override
  String get adminPlaybackToneMapping => 'Мапирање тонова';

  @override
  String get adminPlaybackEnableTonemapping => 'Омогући мапирање тонова';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Омогући ВПП мапирање тонова';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Омогући мапирање тонова у Видео тулбоксу';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Алгоритам мапирања тонова';

  @override
  String get adminPlaybackTonemappingMode => 'Режим мапирања тонова';

  @override
  String get adminPlaybackTonemappingRange => 'Опсег мапирања тонова';

  @override
  String get adminPlaybackTonemappingDesat => 'Дезасићење при мапирању тонова';

  @override
  String get adminPlaybackTonemappingPeak => 'Вршна вредност мапирања тонова';

  @override
  String get adminPlaybackTonemappingParam => 'Параметар мапирања тонова';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Осветљеност ВПП мапирања тонова';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Контраст ВПП мапирања тонова';

  @override
  String get adminPlaybackEncoderPreset =>
      'Унапред подешена конфигурација кодера';

  @override
  String get adminPlaybackH264Crf => 'ЦРФ вредност Х.264 кодирања';

  @override
  String get adminPlaybackH265Crf => 'ЦРФ вредност Х.265 (ХЕВЦ) кодирања';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Метод уклањања испреплетености';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Удвостручи број кадрова у секунди приликом уклањања испреплетености';

  @override
  String get adminPlaybackAudioSection => 'Звук';

  @override
  String get adminPlaybackEnableAudioVbr => 'Омогући ВБР кодирање звука';

  @override
  String get adminPlaybackDownmixBoost => 'Појачање при свођењу звучног микса';

  @override
  String get adminPlaybackDownmixAlgorithm =>
      'Алгоритам свођења звука на стерео';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Највећа величина реда за мултиплексирање';

  @override
  String get adminPlaybackAutoOption => 'Аутоматски';

  @override
  String get adminPlaybackEncoding => 'Кодирање';

  @override
  String get adminPlaybackEncodingThreads => 'Нити за кодирање';

  @override
  String get adminPlaybackFallbackFont => 'Омогући резервни фонт';

  @override
  String get adminPlaybackFallbackFontPath => 'Путања до резервног фонта';

  @override
  String get adminPlaybackStreaming => 'Стримовање';

  @override
  String get adminResumeVideo => 'Видео';

  @override
  String get adminResumeAudiobooks => 'Аудио-књиге';

  @override
  String get adminStreamingBitrateLimit =>
      'Ограничење брзине протока за удаљене клијенте (Мбпс)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Оставите празно или унесите 0 за неограничену вредност';

  @override
  String get adminTrickplayHwAccel => 'Омогући хардверско убрзање';

  @override
  String get adminTrickplayHwEncoding => 'Омогући хардверско кодирање';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Омогући издвајање само кључних кадрова';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'Брже, али мање прецизно';

  @override
  String get adminTrickplayNonBlocking => 'Без блокирања';

  @override
  String get adminTrickplayBlocking => 'Блокирање';

  @override
  String get adminTrickplayPriorityHigh => 'Висок';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Изнад нормалног';

  @override
  String get adminTrickplayPriorityNormal => 'Нормалан';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Испод нормалног';

  @override
  String get adminTrickplayPriorityIdle => 'Неактиван';

  @override
  String get adminTrickplayImageSettings => 'Подешавања слике';

  @override
  String get adminTrickplayInterval => 'Интервал (мс)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Колико често се снимају кадрови';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Ширине у пикселима раздвојене зарезима (нпр. 320)';

  @override
  String get adminTrickplayQuality => 'Квалитет';

  @override
  String get adminTrickplayQScale => 'Скала квалитета';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Мање вредности = бољи квалитет, веће датотеке';

  @override
  String get adminTrickplayJpegQuality => 'Квалитет ЈПЕГ-а (JPEG)';

  @override
  String get adminTrickplayProcessing => 'Обрада';

  @override
  String get adminTasksEmpty => 'Нема заказаних задатака';

  @override
  String get adminTasksNoFilterMatch =>
      'Ниједан задатак не одговара тренутном филтеру';

  @override
  String get adminTaskCancelling => 'Отказивање...';

  @override
  String get adminTaskRunning => 'Извршавање...';

  @override
  String get adminTaskNeverRun => 'Никада није покренут';

  @override
  String get adminTaskStop => 'Заустави';

  @override
  String get adminRunningTasks => 'Задаци у току';

  @override
  String get adminTaskRun => 'Покрени';

  @override
  String get adminTaskDetailLastExecution => 'Последње извршавање';

  @override
  String get adminTaskDetailStarted => 'Почело';

  @override
  String get adminTaskDetailEnded => 'Завршено';

  @override
  String get adminTaskDetailDuration => 'Трајање';

  @override
  String get adminTaskDetailErrorLabel => 'Грешка:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Сваког дана у $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Сваке недеље, $day у $time';
  }

  @override
  String get adminTaskTriggerStartup => 'При покретању апликације';

  @override
  String get adminTaskTriggerTypeDaily => 'Дневно';

  @override
  String get adminTaskTriggerTypeWeekly => 'Недељно';

  @override
  String get adminTaskTriggerTypeInterval => 'У интервалима';

  @override
  String get adminTaskTriggerIntervalLabel => 'Интервал';

  @override
  String get adminTaskTriggerEveryHour => 'Сваког сата';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сати',
      few: '$count сата',
      one: '1 сат',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Време';

  @override
  String get adminActivityJustNow => 'Управо сада';

  @override
  String get adminActivityLastHour => 'У последњих сат времена';

  @override
  String get adminActivityToday => 'Данас';

  @override
  String get adminActivityYesterday => 'Јуче';

  @override
  String get adminActivityOlder => 'Раније';

  @override
  String adminActivityDaysAgo(int days) {
    return 'Пре $days д';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'Пре $hours ч';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'Пре $minutes мин';
  }

  @override
  String get adminActivityNow => 'сада';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours ч';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days д';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'Подесите генерисање сличица за преглед при премотавању.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Јавни ХТТПС порт';

  @override
  String get adminNetworkingBaseUrl => 'Основна УРЛ адреса';

  @override
  String get adminNetworkingBaseUrlHint => 'нпр. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Јавни ХТТП порт';

  @override
  String get adminNetworkingRequireHttps => 'Захтевај ХТТПС';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Преусмери све удаљене захтеве на ХТТПС. Нема ефекта ако сервер нема важећи сертификат.';

  @override
  String get adminNetworkingCertPassword => 'Лозинка сертификата';

  @override
  String get adminNetworkingEnableIpv4 => 'Омогући ИПв4';

  @override
  String get adminNetworkingEnableIpv6 => 'Омогући ИПв6';

  @override
  String get adminNetworkingLocalSubnets => 'Локалне мреже';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Филтер удаљених ИП адреса';

  @override
  String get adminPlaybackVaapiDevice => 'ВА-АПИ уређај (VA-API)';

  @override
  String get adminPlaybackAutomatic => '0 = аутоматски';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Путања до привремених датотека за транскодирање';

  @override
  String get adminPlaybackSegmentDeletion => 'Дозволи брисање сегмената';

  @override
  String get adminPlaybackSegmentKeep => 'Задржавање сегмената (секунде)';

  @override
  String get adminPlaybackThrottleBuffering => 'Ограничи баферовање';

  @override
  String get adminPlaybackThrottleDelay => 'Кашњење ограничења (секунде)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Дозволи издвајање титлова у ходу';

  @override
  String get adminResumeMinPct => 'Најмањи проценат за наставак';

  @override
  String get adminResumeMinPctSubtitle =>
      'Садржај мора бити репродукован преко овог процента да би се сачувао напредак';

  @override
  String get adminResumeMaxPct => 'Највећи проценат за наставак';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Садржај се сматра потпуно репродукованим након овог процента';

  @override
  String get adminResumeMinDuration => 'Најкраће трајање за наставак (секунде)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Репродукција ставки краћих од овога не може да се настави';

  @override
  String get adminTrickplayScanBehavior => 'Понашање скенирања';

  @override
  String get adminTrickplayProcessPriority => 'Приоритет процеса';

  @override
  String get adminTrickplayTileWidth => 'Ширина плочице';

  @override
  String get adminTrickplayTileHeight => 'Висина плочице';

  @override
  String get adminTrickplayProcessThreads => 'Нити процеса';

  @override
  String get adminTrickplayWidthResolutions => 'Резолуције ширине';

  @override
  String get adminMetadataDefault => 'Подразумевано';

  @override
  String get adminMetadataContentTypeUpdated => 'Тип садржаја је ажуриран';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Ажурирање типа садржаја није успело: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Праг спорог одзива (мс)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Омогући упозорења о спором одзиву';

  @override
  String get adminGeneralQuickConnect => 'Омогући Брзо повезивање';

  @override
  String get adminGeneralSectionServer => 'Сервер';

  @override
  String get adminGeneralSectionMetadata => 'Метаподаци';

  @override
  String get adminGeneralSectionPaths => 'Путање';

  @override
  String get adminGeneralSectionPerformance => 'Перформансе';

  @override
  String get adminGeneralCachePath => 'Путања до кеша';

  @override
  String get adminGeneralMetadataPath => 'Путања до метаподатака';

  @override
  String get adminGeneralServerName => 'Назив сервера';

  @override
  String get adminGeneralDisplayLanguage => 'Жељени језик приказа';

  @override
  String get adminSettingsLoadFailed => 'Учитавање подешавања није успело';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Ажурирање мапирања није успело: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Временско ограничење: $duration';
  }

  @override
  String get folders => 'Фасцикле';

  @override
  String get libraries => 'Библиотеке';

  @override
  String get syncPlay => 'Синхронизована репродукција';

  @override
  String get syncPlayDisabledTitle =>
      'Синхронизована репродукција је онемогућена';

  @override
  String get syncPlayDisabledMessage =>
      'Омогућите синхронизовану репродукцију у подешавањима да бисте је користили.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Сервер није подржан';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'За синхронизовану репродукцију је потребан Џелифин сервер (Jellyfin). Тренутни сервер је не подржава.';

  @override
  String get syncPlayGroupFallbackName =>
      'Група за синхронизовану репродукцију';

  @override
  String get syncPlayGroupTooltip => 'Група за синхронизовану репродукцију';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# учесника',
      few: '# учесника',
      one: '# учесник',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Занемари чекање';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Не задржавај групу док се садржај баферује на овом уређају';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Настави локално без чекања споријих чланова';

  @override
  String get syncPlayRepeat => 'Понављање';

  @override
  String get syncPlayRepeatSubtitle =>
      'Понављање једне ставке или целог реда репродукције';

  @override
  String get syncPlayRepeatOne => 'Једна ставка';

  @override
  String get syncPlayShuffleSubtitle =>
      'Пуштање реда репродукције редом или насумично';

  @override
  String get syncPlayShuffleModeShuffled => 'Насумичним редоследом';

  @override
  String get syncPlayShuffleModeSorted => 'По реду';

  @override
  String get syncPlayParticipantYou => 'Ви';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'још ништа није у реду репродукције';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Други могу да се придруже са свог SyncPlay екрана док ова група постоји.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Синхронизуј тренутни ред за репродукцију';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Замени групни ред тренутним локалним редом за репродукцију';

  @override
  String get syncPlayLeaveGroup => 'Напусти групу';

  @override
  String get syncPlayGroupQueue => 'Групни ред за репродукцију';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Ставка $index';
  }

  @override
  String get syncPlayPlayNow => 'Пусти сада';

  @override
  String get syncPlayCreateNewGroup => 'Направи нову групу';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Гледај заједно са свима који се придруже';

  @override
  String get syncPlayGroupName => 'Назив групе';

  @override
  String get syncPlayDefaultGroupName =>
      'Моја група за синхронизовану репродукцију';

  @override
  String get syncPlayCreateGroup => 'Направи групу';

  @override
  String get syncPlayAvailableGroups => 'Доступне групе';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Доступне групе · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Нема доступних група';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Овде ће се појавити групе које други направе на овом серверу.';

  @override
  String get syncPlayJoinGroupQuestion =>
      'Придружити се групи за синхронизовану репродукцију?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Придруживање групи за синхронизовану репродукцију може заменити ваш тренутни ред за репродукцију. Желите ли да наставите?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Придруживање групи може заменити твој тренутни ред репродукције.';

  @override
  String get syncPlayJoin => 'Придружи се';

  @override
  String get syncPlayStateIdle => 'Неактивно';

  @override
  String get syncPlayStateWaiting => 'Чекање';

  @override
  String get syncPlayStatePaused => 'Паузирано';

  @override
  String get syncPlayStatePlaying => 'Репродукција';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName се придружио групи за синхронизовану репродукцију';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName је напустио групу за синхронизовану репродукцију';
  }

  @override
  String get syncPlayAccessDeniedTitle =>
      'Приступ синхронизованој репродукцији је одбијен';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Немате приступ једној или више ставки у овој групи за синхронизовану репродукцију. Замолите власника групе да провери дозволе за библиотеке или изаберите други ред за репродукцију.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Синхронизује се репродукција са групом $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Гласовна претрага није доступна.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Непосредна репродукција Долби вижна (Dolby Vision) није успела';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Непосредна репродукција овог Долби вижн (Dolby Vision) тока није успела да се покрене. Покушати поново уз транскодирање на серверу?';

  @override
  String get retryWithTranscode => 'Покушај поново уз транскодирање';

  @override
  String get dolbyVisionNotSupportedTitle =>
      'Долби вижн (Dolby Vision) није подржан';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Овај уређај не може непосредно да декодира садржај у формату Долби вижн (Dolby Vision). Користите резервну ХДР10 верзију или затражите транскодирање на серверу.';

  @override
  String get rememberMyChoice => 'Запамти мој избор';

  @override
  String get playHdr10Fallback => 'Пусти резервну ХДР10 верзију';

  @override
  String get requestTranscode => 'Затражи транскодирање';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# откривених редова',
      few: '# откривена реда',
      one: '# откривен ред',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Прикажи све';

  @override
  String get noItems => 'Нема ставки';

  @override
  String get switchUser => 'Промени корисника';

  @override
  String get remoteControl => 'Даљински управљач';

  @override
  String get mediaBarLoading => 'Учитавање траке са медијима...';

  @override
  String get mediaBarError => 'Учитавање траке са медијима није успело';

  @override
  String get offlineServerUnavailable =>
      'Повезани сте на интернет, али тренутни сервер није доступан.';

  @override
  String get offlineNoInternet =>
      'Нисте повезани на интернет. Доступан је само преузети садржај.';

  @override
  String get offlineFileNotAvailable => 'Датотека није доступна';

  @override
  String get offlineSwitchServer => 'Промени сервер';

  @override
  String get offlineSavedMedia => 'Преузимања';

  @override
  String get offlineBannerTitle => 'Нисте повезани на интернет';

  @override
  String get offlineBannerSubtitle => 'Приказују се преузети садржаји';

  @override
  String get serverUnreachableBannerTitle => 'Серверу није могуће приступити';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Репродукција преузетих садржаја док сервер поново не буде доступан';

  @override
  String get castGoogleCast => 'Гугл каст (Google Cast)';

  @override
  String get castAirPlay => 'Ерплеј (AirPlay)';

  @override
  String get castDlna => 'ДЛНА (DLNA)';

  @override
  String get castRemotePlayback => 'Удаљена репродукција';

  @override
  String castControlFailed(String error) {
    return 'Управљање пребацивањем није успело: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Контроле за $kind';
  }

  @override
  String get castDeviceVolume => 'Јачина звука уређаја';

  @override
  String get castVolumeUnavailable => 'Није доступно';

  @override
  String castStopKind(String kind) {
    return 'Заустави $kind';
  }

  @override
  String get audioLabel => 'Звук';

  @override
  String get subtitlesLabel => 'Титлови';

  @override
  String get pinConfirmTitle => 'Потврди ПИН';

  @override
  String get pinSetTitle => 'Постави ПИН';

  @override
  String get pinEnterTitle => 'Унеси ПИН';

  @override
  String get pinReenterToConfirm => 'Поново унесите ПИН да бисте га потврдили';

  @override
  String pinEnterNDigit(int length) {
    return 'Унесите ПИН од $length цифара';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Унесите свој ПИН од $length цифара';
  }

  @override
  String get kidsMode => 'Дечји режим';

  @override
  String get kidsModeSubtitle =>
      'Поједноставите апликацију и закључајте излаз ПИН-ом';

  @override
  String get kidsModeExit => 'Изађи из дечјег режима';

  @override
  String get kidsModeExitSubtitle =>
      'Унесите ПИН да бисте поново приступили свим функцијама апликације';

  @override
  String get kidsModeNoPin =>
      'На овом уређају није подешен PIN за Дечји режим, па Дечји режим остаје укључен. Искључује се брисањем података апликације.';

  @override
  String get kidsShowsTitle => 'Моје серије';

  @override
  String get kidsShowsSayIt => 'Кажи';

  @override
  String get kidsShowsSpellIt => 'Напиши';

  @override
  String get kidsShowsEmpty => 'Овде још нема серија';

  @override
  String get kidsSpellPickLetter => 'Изабери слово';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Нема ништа што се зове „$letters“';
  }

  @override
  String get kidsSpellTryAnother =>
      'Пробај друго слово или изабери нешто од овога';

  @override
  String get kidsMoviesTitle => 'Моји филмови';

  @override
  String get kidsMoviesEmpty => 'Овде још нема филмова';

  @override
  String get kidsGamesTitle => 'Моје игре';

  @override
  String get kidsGamesEmpty => 'Овде још нема игара';

  @override
  String kidsHomeGreeting(String name) {
    return 'Здраво, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Питај: $names';
  }

  @override
  String get kidsModeAskSubtitle => 'Шаље им поруку да искључе Дечји режим';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first или $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Чекамо да одговори $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title каже: да';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title каже: не сада';
  }

  @override
  String get kidsModeAskEnded =>
      'Нико није одговорио. Можеш да питаш поново касније.';

  @override
  String get kidsModeAskFailed => 'Порука није послата. Покушај поново.';

  @override
  String kidsAskTitle(String name) {
    return '$name жели да изађе из дечјег режима';
  }

  @override
  String kidsAskBody(String name) {
    return 'Одобравањем се искључује дечји режим на уређају који користи $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Дечји режим се искључује за профил $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Дечји режим остаје укључен за профил $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return 'Већ је одговорено ($title)';
  }

  @override
  String get kidsAskGone => 'Овај захтев више не важи';

  @override
  String get kidsAskInKidsMode =>
      'Овај уређај је у дечјем режиму, па одрасла особа мора да одговори на свом уређају.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Унеси PIN за дечји режим да пређеш на профил $name';
  }

  @override
  String get kidsPlayerWords => 'Речи на екрану';

  @override
  String get kidsPlayerAlmostDone => 'Скоро готово!';

  @override
  String get pinIncorrect => 'Погрешан ПИН';

  @override
  String pinTryAgainIn(String wait) {
    return 'Превише покушаја. Покушајте поново за $wait.';
  }

  @override
  String get pinMismatch => 'ПИН-ови се не подударају';

  @override
  String get pinForgot => 'Заборавили сте ПИН?';

  @override
  String get pinClear => 'Обриши';

  @override
  String get pinBackspace => 'Брисање уназад';

  @override
  String get quickConnectAuthorized => 'Захтев за Брзо повезивање је одобрен.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Кôд за Брзо повезивање је неважећи или је истекао.';

  @override
  String get quickConnectNotSupported =>
      'Овај сервер не подржава Брзо повезивање.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Одобравање кôда за Брзо повезивање није успело.';

  @override
  String get quickConnectDisabled =>
      'Брзо повезивање је онемогућено на овом серверу.';

  @override
  String get quickConnectForbidden =>
      'Ваш налог не може да одобри овај захтев за Брзо повезивање.';

  @override
  String get quickConnectNotFound =>
      'Кôд за Брзо повезивање није пронађен. Покушајте са новим кôдом.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Брзо повезивање није успело: $message';
  }

  @override
  String get quickConnectEnterCode => 'Унеси кôд';

  @override
  String get quickConnectAuthorize => 'Одобри';

  @override
  String remoteCommandFailed(String error) {
    return 'Команда није успела: $error';
  }

  @override
  String get remoteControlTitle => 'Даљински управљач';

  @override
  String get remoteFailedToLoadSessions => 'Учитавање сесија није успело';

  @override
  String get remoteNoSessions => 'Нема сесија којима се може управљати';

  @override
  String get remoteStartPlayback => 'Покрени репродукцију на другом уређају';

  @override
  String get unknownUser => 'Непознат';

  @override
  String get unknownItem => 'Непознато';

  @override
  String get remoteNothingPlaying => 'У овој сесији се ништа не репродукује';

  @override
  String get castingStarted => 'Пребацивање је покренуто на изабраном уређају';

  @override
  String castingFailed(String error) {
    return 'Покретање пребацивања није успело: $error';
  }

  @override
  String get noRemoteDevices =>
      'Нема доступних уређаја за удаљену репродукцију.';

  @override
  String get noRemoteDevicesIos =>
      'Нема доступних уређаја за удаљену репродукцију.\n\nНа иОС-у (iOS), Ерплеј (AirPlay) одредишта можда нису доступна у симулатору.';

  @override
  String get trackActionPlayNext => 'Пусти следеће';

  @override
  String get trackActionViewDetails => 'Прикажи детаље';

  @override
  String get trackActionAddToQueue => 'Додај у ред';

  @override
  String get trackActionAddToPlaylist => 'Додај на листу за репродукцију';

  @override
  String get trackActionCancelDownload => 'Откажи преузимање';

  @override
  String get trackActionDeleteFromPlaylist => 'Уклони са листе за репродукцију';

  @override
  String get trackActionMoveUp => 'Помери нагоре';

  @override
  String get trackActionMoveDown => 'Помери надоле';

  @override
  String get trackActionRemoveFromFavorites => 'Уклони из омиљених';

  @override
  String get trackActionAddToFavorites => 'Додај у омиљене';

  @override
  String get trackActionGoToAlbum => 'Иди на албум';

  @override
  String get trackActionGoToArtist => 'Иди на извођача';

  @override
  String trackActionDownloading(String name) {
    return 'Преузимање: $name...';
  }

  @override
  String get trackActionDeletedFile => 'Преузета датотека је обрисана';

  @override
  String get trackActionDeleteFileFailed =>
      'Брисање преузете датотеке није успело';

  @override
  String get shuffleBy => 'Насумично пуштање по';

  @override
  String get shuffleLibrary => 'Библиотека';

  @override
  String get shuffleGenre => 'Жанр';

  @override
  String get posterDisplayTitle => 'Приказ';

  @override
  String get posterImageType => 'Тип слике';

  @override
  String get imageTypePoster => 'Постер';

  @override
  String get imageTypeThumbnail => 'Сличица';

  @override
  String get imageTypeBanner => 'Банер';

  @override
  String get playlistAddFailed =>
      'Додавање на листу за репродукцију није успело';

  @override
  String get playlistCreateFailed =>
      'Прављење листе за репродукцију није успело';

  @override
  String get playlistNew => 'Нова листа за репродукцију';

  @override
  String get playlistCreate => 'Направи';

  @override
  String get playlistCreateNew => 'Направи нову листу за репродукцију';

  @override
  String get playlistNoneFound =>
      'Није пронађена ниједна листа за репродукцију';

  @override
  String get addToPlaylist => 'Додај на листу за репродукцију';

  @override
  String get removeFromPlaylist => 'Уклони са плејлисте';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Уклонити ставку $item са плејлисте $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Уклањање из плејлисте није успело';

  @override
  String get lyricsNotAvailable => 'Текст песме није доступан';

  @override
  String get upNext => 'Следеће';

  @override
  String get playNext => 'Пусти следеће';

  @override
  String get stillWatchingContent =>
      'Репродукција је паузирана. Да ли још гледате?';

  @override
  String get stillWatchingStop => 'Заустави';

  @override
  String get stillWatchingContinue => 'Настави';

  @override
  String skipSegment(String segment) {
    return 'Прескочи: $segment';
  }

  @override
  String get liveTv => 'ТВ уживо';

  @override
  String get continueWatchingAndNextUp => 'Наставите гледање и следеће';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Преузимање $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Преузимање датотеке $fileName';
  }

  @override
  String get nextEpisode => 'Следећа епизода';

  @override
  String get moreFromThisSeason => 'Још из ове сезоне';

  @override
  String get playerTooltipPlaybackSpeed => 'Брзина репродукције';

  @override
  String get playerTooltipCastControls => 'Контроле пребацивања';

  @override
  String get playerTooltipPlaybackQuality => 'Брзина протока';

  @override
  String get playerTooltipEnterFullscreen => 'Прикажи преко целог екрана';

  @override
  String get playerTooltipExitFullscreen =>
      'Изађи из приказа преко целог екрана';

  @override
  String get playerTooltipFloatOnTop => 'Прикажи изнад осталих прозора';

  @override
  String get playerTooltipExitFloatOnTop =>
      'Искључи приказ изнад осталих прозора';

  @override
  String get playerTooltipPictureInPicture => 'Слика у слици';

  @override
  String get playerTooltipExitPictureInPicture => 'Изађи из слике у слици';

  @override
  String get playerPlayingInPictureInPicture =>
      'Репродукује се у режиму слика у слици';

  @override
  String get playerTooltipLockLandscape => 'Закључај положену оријентацију';

  @override
  String get playerTooltipUnlockOrientation => 'Дозволи ротирање';

  @override
  String get playerTooltipPrevious => 'Претходно';

  @override
  String get playerTooltipSeekBack => 'Премотај уназад';

  @override
  String get playerTooltipSeekForward => 'Премотај унапред';

  @override
  String get playerTooltipMinimize => 'Умањи плејер';

  @override
  String get miniPlayerOpenPlayer => 'Отвори плејер';

  @override
  String get contextMenuMarkWatched => 'Означи као одгледано';

  @override
  String get contextMenuMarkUnwatched => 'Означи као неодгледано';

  @override
  String get contextMenuAddToFavorites => 'Додај у омиљене';

  @override
  String get contextMenuRemoveFromFavorites => 'Уклони из омиљених';

  @override
  String get contextMenuGoToSeason => 'Иди на сезону';

  @override
  String get contextMenuGoToSeries => 'Иди на серију';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Сакриј из одељка „Настави са гледањем“';

  @override
  String get contextMenuHideFromNextUp => 'Сакриј из одељка „Следеће“';

  @override
  String get contextMenuAddToCollection => 'Додај у колекцију';

  @override
  String get contextMenuRemoveFromCollection => 'Уклони из колекције';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Уклонити ставку $item из колекције $collection? Ставка ће остати у вашој библиотеци.';
  }

  @override
  String get removeFromCollectionFailed => 'Уклањање из колекције није успело';

  @override
  String get settingsAdministrationSubtitle =>
      'Приступите серверском административном панелу';

  @override
  String get settingsDynamicContent => 'Динамички садржај';

  @override
  String get settingsDynamicContentSubtitle =>
      'Медијска трака и визуелни преклопи';

  @override
  String get settingsAboutSubtitle =>
      'Верзија апликације, правне информације и заслуге';

  @override
  String get settingsSortServersBy => 'Сортирај сервере по';

  @override
  String get settingsLastUsed => 'Последњем коришћењу';

  @override
  String get settingsAlphabetical => 'Азбучном реду';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Дозволи самопотписане сертификате';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Веруј серверима који користе самопотписане ТЛС (TLS) сертификате или сертификате приватног сертификационог тела. Омогућите ово само за сервере под вашом контролом. Овим се искључује провера сертификата за све везе.';

  @override
  String get untrustedServerCertificate =>
      'Сертификат овог сервера није поуздан. Ако је сервер ваш и користи самопотписан или приватни сертификат, можете то да дозволите овде.';

  @override
  String get clientCertTitle => 'Сертификат клијента';

  @override
  String clientCertHost(String host) {
    return 'Сертификат за сервер $host';
  }

  @override
  String get clientCertChooseFile => 'Изабери датотеку';

  @override
  String get clientCertPassword => 'Лозинка сертификата';

  @override
  String get clientCertStartUpload => 'Пошаљи са телефона';

  @override
  String get clientCertUploadHint =>
      'Скенирај овај код телефоном или отвори адресу у његовом прегледачу, затим изабери датотеку и унеси њену лозинку.';

  @override
  String get clientCertStopUpload => 'Прекини чекање';

  @override
  String get clientCertNoFileData =>
      'Није могуће прочитати датотеку. Покушај поново.';

  @override
  String get clientCertPickFailed => 'Није могуће отворити бирач датотека.';

  @override
  String get clientCertUploadFailed =>
      'Није могуће покренути страницу за отпремање. Покушај поново.';

  @override
  String get clientCertNoSecureStorage =>
      'Овај уређај нема безбедно складиште, па сертификат не може да се сачува. На систему Linux инсталирај libsecret и покушај поново.';

  @override
  String get clientCertDecodeFailed =>
      'Није могуће прочитати ту датотеку као сертификат. Провери да ли је у формату .p12 или .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Та лозинка не откључава овај сертификат.';

  @override
  String get clientCertRequired =>
      'Овај сервер захтева клијентски сертификат (mTLS). Додај га за овај хост да наставиш.';

  @override
  String clientCertExpired(String date) {
    return 'Сертификат за овај сервер истекао је $date. Замени га да наставиш.';
  }

  @override
  String get clientCertAddButton => 'Додај клијентски сертификат';

  @override
  String get settingsClientCertificates => 'Клијентски сертификати';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Сертификати које апликација прилаже серверима који то захтевају (mTLS)';

  @override
  String get clientCertSubject => 'Субјекат';

  @override
  String clientCertExpires(String date) {
    return 'Истиче $date';
  }

  @override
  String get clientCertReplace => 'Замени';

  @override
  String get clientCertAdd => 'Додај сертификат';

  @override
  String get clientCertAddHostPrompt => 'Који хост сервера захтева сертификат?';

  @override
  String get itemBlockedByParentalControls => 'Ово није доступно';

  @override
  String get blockedRatingsCeilingHint =>
      'Блокирањем неке старосне ознаке блокирају се и све ознаке за старији узраст.';

  @override
  String get blockedRatingsUnrankedSection => 'Блокира само ту ознаку';

  @override
  String get settingsHomePage => 'Почетна страница';

  @override
  String get settingsTwentyFourHourClock => '24-часовни формат';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Користи 24-часовни формат времена свуда где се приказује сат';

  @override
  String get settingsDateFormat => 'Формат датума';

  @override
  String get settingsDateFormatDescription =>
      'Изабери формат месец-дан, дан-месец или подразумевани формат региона за календар и датуме објаве';

  @override
  String get dateFormatSystem => 'Подразумевано за регион';

  @override
  String get dateFormatMonthDay => 'Месец / дан (нов 10)';

  @override
  String get dateFormatDayMonth => 'Дан / месец (10. нов)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Прикажи дугме за насумичну репродукцију у траци за навигацију';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Прикажи дугме за жанрове у траци за навигацију';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Прикажи дугме за омиљене у траци за навигацију';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Прикажи дугме за телевизију уживо у траци за навигацију ако сервер има библиотеку телевизије уживо';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Прикажи дугме за библиотеке у траци за навигацију';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Прикажи дугме за Сир (Seerr) у траци за навигацију';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Увек приказуј текстуалне ознаке у горњој траци за навигацију';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Укључите или искључите видљивост сваке библиотеке на почетној страници. Поново покрените Мунфин (Moonfin) да би промене ступиле на снагу.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Медијска трака и локални прегледи';

  @override
  String get settingsVisualOverlays => 'Визуелни преклопи';

  @override
  String get settingsSeasonalSurprise => 'Сезонско изненађење';

  @override
  String get useNativeEmulator => 'Изворна емулација';

  @override
  String get useNativeEmulatorSubtitle =>
      'Играјте игре помоћу изворних језгара уместо веб-плејера Емулатор Џеј-Ес (EmulatorJS)';

  @override
  String get emulatorCores => 'Језгра емулатора';

  @override
  String get emulatorCoresSubtitle =>
      'Преузмите системе за изворно играње игара';

  @override
  String get emulatorCoresDescription =>
      'Изаберите системе које желите да инсталирате. Језгра обезбеђује пројекат либретро (libretro) и она омогућавају покретање игара изворно, уместо у прегледачу.';

  @override
  String get emulatorCoreDownloading => 'Преузимање';

  @override
  String get emulatorCoreUnavailable => 'Није доступно за овај уређај';

  @override
  String get emulatorCoreDownloadFailed =>
      'Преузимање језгра није успело. Проверите везу и покушајте поново.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Врати подешавања система $system на подразумеване вредности';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Подешавања су враћена на подразумеване вредности.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Враћање подешавања није успело. Проверите везу и покушајте поново.';

  @override
  String get downloadedGames => 'Преузете игре';

  @override
  String get downloadedGamesSubtitle =>
      'Ослободите простор који заузимају датотеке игара';

  @override
  String get downloadedGamesDescription =>
      'Игре се копирају на овај уређај пре покретања. Уклоните игре које сте завршили да бисте ослободили простор. Сачуване позиције остају на серверу и не бришу се.';

  @override
  String get downloadedGamesEmpty =>
      'Још ниједна игра није преузета на овај уређај.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count игара, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Уклони све';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Уклонити игру $title са овог уређаја? Поново ће се преузети када је следећи пут покренете.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Уклонити све преузете игре са овог уређаја? Поново ће се преузети када их следећи пут покренете.';

  @override
  String get settingsHigh => 'Високо';

  @override
  String get settingsLow => 'Ниско';

  @override
  String get settingsCustomPath => 'Прилагођена путања';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Унесите путању до фасцикле за преузимање';

  @override
  String get settingsConcurrentDownloads => 'Истовремена преузимања';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Највећи број ставки које се могу преузимати истовремено.';

  @override
  String get settingsAppInfo => 'ИНФОРМАЦИЈЕ О АПЛИКАЦИЈИ';

  @override
  String get settingsReportAnIssue => 'Пријави проблем';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Отворите списак пријављених проблема на Гитхабу (GitHub)';

  @override
  String get settingsJoinDiscord => 'Придружи се Дискорду (Discord)';

  @override
  String get settingsJoinDiscordSubtitle => 'Разговарајте са заједницом';

  @override
  String get settingsJoinTheDiscord => 'Придружи се Дискорду (Discord)';

  @override
  String get settingsSupportMoonfin => 'Подржи Мунфин (Moonfin)';

  @override
  String get settingsSupportMoonfinSubtitle => 'Частите програмера кафом';

  @override
  String get settingsLegal => 'ПРАВНЕ ИНФОРМАЦИЈЕ';

  @override
  String get settingsLicenses => 'Лиценце';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Обавештења о лиценцама отвореног кода';

  @override
  String get settingsPrivacyPolicy => 'Политика приватности';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Како Мунфин (Moonfin) поступа са вашим подацима';

  @override
  String get settingsCheckForUpdates => 'Провери да ли постоје ажурирања';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Проверите да ли је доступно најновије издање Мунфина (Moonfin)';

  @override
  String get settingsBoth => 'Обоје';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Филтер врсте садржаја за насумичну репродукцију';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Аудио-записи, обрада звука и опције директног преноса';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Аутоматизована репродукција и редослед ставки';

  @override
  String get settingsSyncplaySubtitle =>
      'Логика синхронизације за групне сесије';

  @override
  String get settingsSkipIntrosAndOutros => 'Прескочи уводне и завршне шпице?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Сегменти типа $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Одбројавање медијског сегмента';

  @override
  String get settingsProgressBar => 'Трака напретка';

  @override
  String get settingsTimer => 'Тајмер';

  @override
  String get settingsNone => 'Ништа';

  @override
  String get settingsSkipButtonAutoHide =>
      'Аутоматски сакриј дугме за прескакање';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Аутоматски сакриј дугме за прескакање увода и завршних шпица након неколико секунди.';

  @override
  String get settingsPromptUser => 'Питај корисника';

  @override
  String get settingsSkip => 'Прескочи';

  @override
  String get settingsDoNothing => 'Не ради ништа';

  @override
  String get settingsMaxBitrateDescription =>
      'Ограничава брзину преноса при стримовању. Садржај чија је брзина преноса изнад овог прага биће транскодиран како би се уклопио у ограничење.';

  @override
  String get settingsMaxResolutionDescription =>
      'Ограничава највећу резолуцију коју ће плејер захтевати. Садржај веће резолуције биће транскодиран на нижу резолуцију.';

  @override
  String get settingsPlayerZoomDescription =>
      'Начин скалирања видеа како би се уклопио у екран.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Механизам репродукције (Андроид ТВ (Android TV))';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Изаберите подразумевани механизам репродукције на уређајима са Андроидом ТВ (Android TV). Промене ће се применити при следећој репродукцији.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Медија 3 (Media3) (препоручено)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'мпв (mpv) (застарело)';

  @override
  String get settingsRedetectDisplay => 'Поново откриј екран';

  @override
  String get settingsRedetectDisplayDescription =>
      'Поново затражи од телевизора информације о подржаним ХДР (HDR) форматима. Користите ову опцију ако се садржај у форматима Долби вижн (Dolby Vision) или ХДР10 (HDR10) транскодира након што су телевизор или пријемник укључени са закашњењем.';

  @override
  String get settingsDisplayIsSdr => 'Мој телевизор не подржава ХДР (HDR)';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Престани да пријављујеш подршку за ХДР (HDR) на овом екрану. Користите ово само ако се упорно пријављује подршка за ХДР (HDR) који ваш телевизор заправо не може да прикаже.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Екран је поново откривен: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Нису откривени ХДР (HDR) формати';

  @override
  String get settingsDisplayMarkedSdr => 'Екран је сачуван као СДР (SDR)';

  @override
  String get settingsDolbyVisionFallback =>
      'Резервни режим за Долби вижн (Dolby Vision)';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Понашање при репродукцији садржаја у формату Долби вижн (Dolby Vision) на уређајима који га не могу декодирати.';

  @override
  String get settingsAskEachTime => 'Питај сваки пут';

  @override
  String get settingsPreferHdr10Fallback =>
      'Дај предност резервном режиму ХДР10 (HDR10)';

  @override
  String get settingsPreferServerTranscode =>
      'Дај предност транскодирању на серверу';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Директна репродукција Долби вижн (Dolby Vision) профила 7';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Одређује да ли се токови слоја побољшања Долби вижн (Dolby Vision) профила 7 репродукују директно.';

  @override
  String get settingsAutoAftkrtEnabled => 'Аутоматски';

  @override
  String get settingsEnabledOnThisDevice => 'Омогућено';

  @override
  String get settingsDisabledPreferTranscode => 'Искључено';

  @override
  String get settingsResumeRewindDescription =>
      'При наставку репродукције (из одељка „Настави са гледањем“ или са странице ставке), за колико секунди треба вратити репродукцију уназад?';

  @override
  String get settingsUnpauseRewindDescription =>
      'При наставку репродукције након притиска на дугме за паузу, за колико секунди треба вратити репродукцију уназад?';

  @override
  String get settingsSkipBackLengthDescription =>
      'За колико секунди треба премотати уназад након притиска на дугме за премотавање?';

  @override
  String get settingsOneSecond => '1 секунда';

  @override
  String get settingsThreeSeconds => '3 секунде';

  @override
  String get settingsFortyFiveSeconds => '45 секунди';

  @override
  String get settingsSixtySeconds => '60 секунди';

  @override
  String get settingsSkipForwardLengthDescription =>
      'За колико секунди треба премотати унапред након притиска на дугме за брзо премотавање унапред?';

  @override
  String get settingsHideControlsAfter => 'Сакриј контроле након';

  @override
  String get settingsHideControlsAfterDescription =>
      'Колико дуго контроле плејера остају на екрану након последњег притиска дугмета, додира или померања миша.';

  @override
  String get settingsHdrControlsDimming => 'Затамни контроле у HDR-у';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Бела боја делује знатно светлије поред HDR видеа, па се контроле плејера оволико затамњују током репродукције.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Пошаљи АЦ3 (AC3) битски ток спољном декодеру';

  @override
  String get settingsCinemaMode => 'Биоскопски режим';

  @override
  String get settingsCinemaModeSubtitle =>
      'Репродукуј трејлере и уводне клипове пре главног филма';

  @override
  String get settingsCinemaModeEpisodes => 'Биоскопски режим за епизоде';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Репродукуј уводне клипове и пре ТВ епизода';

  @override
  String get settingsNextUpDisplayDescription =>
      'Проширени приказ приказује целу картицу са илустрацијом епизоде и описом. Минимални приказ приказује сажет преклоп са одбројавањем. Искључен приказ у потпуности сакрива упит.';

  @override
  String get settingsShort => 'Кратко';

  @override
  String get settingsLong => 'Дуго';

  @override
  String get settingsVeryLong => 'Веома дуго';

  @override
  String get settingsVideoStartDelay => 'Кашњење почетка видеа';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value мс';
  }

  @override
  String get settingsLiveTvDirect => 'Директна репродукција ТВ програма уживо';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Омогући директну репродукцију ТВ програма уживо';

  @override
  String get settingsOpenGroups => 'Отвори групе';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Креирајте групе за синхронизовано гледање, придружите им се или управљајте њима';

  @override
  String get settingsSyncplayEnabled => 'Синхронизовано гледање је омогућено';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Омогући функције групног гледања';

  @override
  String get settingsSyncplayButton => 'Дугме за синхронизовано гледање';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Прикажи дугме за синхронизовано гледање на траци за навигацију';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Напредна корекција';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Омогући прецизну логику синхронизације';

  @override
  String get settingsSyncplaySyncCorrection => 'Корекција синхронизације';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Аутоматски прилагођавај репродукцију ради одржавања синхронизације';

  @override
  String get settingsSyncplaySpeedToSync => 'Брзина за синхронизацију';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Користи прилагођавање брзине репродукције за синхронизацију';

  @override
  String get settingsSyncplaySkipToSync => 'Премотавање ради синхронизације';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Користи премотавање ради синхронизације';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Минимално кашњење брзине';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Максимално кашњење брзине';

  @override
  String get settingsSyncplaySpeedDuration => 'Трајање промене брзине';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Минимално кашњење премотавања';

  @override
  String get settingsSyncplayExtraOffset => 'Додатни помак синхронизације';

  @override
  String get onNow => 'Тренутно на програму';

  @override
  String get collections => 'Колекције';

  @override
  String get lastPlayed => 'Последње репродуковано';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Недавно додато: $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Недавно објављено: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Аутоматски пусти следећу епизоду';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Аутоматски пусти следећу епизоду када буде доступна.';

  @override
  String get skipSilenceTitle => 'Прескочи тишину';

  @override
  String get skipSilenceSubtitle =>
      'Аутоматски прескочи делове без звука ако ток то подржава.';

  @override
  String get allowExternalAudioEffectsTitle => 'Дозволи спољне звучне ефекте';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Дозволи апликацијама за еквилајзер и звучне ефекте (нпр. Вејвлет (Wavelet)) да се повежу са сесијама репродукције Медиа3 (Media3).';

  @override
  String get disableTunnelingTitle => 'Онемогући тунелски пренос';

  @override
  String get disableTunnelingSubtitle =>
      'Присилно користи репродукцију без тунелског преноса. Корисно на уређајима код којих тунелски пренос узрокује прекиде у звуку и слици.';

  @override
  String get enableTunnelingTitle => 'Омогући тунелски пренос';

  @override
  String get enableTunnelingSubtitle =>
      'Напредно. Усмерава звук и слику кроз заједничку хардверску путању. Подразумевано је искључено јер на неким уређајима изазива прекиде звука и слике.';

  @override
  String get mapDolbyVisionP7Title =>
      'Увек репродукуј Долби Вижн (Dolby Vision) профил 7 као ХДР10 (HDR10)';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Прескочи конверзију у профил 8 и из токова Долби Вижн (Dolby Vision) профила 7 уклони податке Долби Вижна, тако да остане ХЕВЦ (HEVC) компатибилан са ХДР10 (HDR10). Користи ову опцију ако конвертовани токови изгледају неисправно.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Пуштај Dolby Vision са HDR10+ као HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Уклони Dolby Vision слој из видео-снимака који имају и HDR10+. Укључи ову опцију ако ти снимци имају звук, али је екран црн.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Користи уграђене стилове титлова';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Примени боје, фонтове и положај уграђене у запис титлова. Искључи ову опцију да би се уместо тога користиле твоје поставке стила титлова.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Користи уграђене величине фонта титлова';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Примени податке о величини фонта уграђене у запис титлова. Искључи ову опцију да би се користила величина титлова из твојих поставки стила.';

  @override
  String get showMediaDetailsOnLibraryPage =>
      'Прикажи детаље о медијском садржају';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Прикажи детаље о изабраној ставци на врху страница библиотеке.';

  @override
  String get libraryCardTitles => 'Наслови испод постера';

  @override
  String get libraryCardTitlesDescription =>
      'Приказује наслов и детаље сваке ставке испод слике у мрежама библиотека.';

  @override
  String get useDetailedSubHeadings => 'Користи детаљније поднаслове';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Прикажи детаљнији или сажетији подред на страницама библиотеке.';

  @override
  String get savedThemesDeleteDialogTitle => 'Избрисати сачувану тему?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Уклонити тему „$themeName“ из кеша овог уређаја?';
  }

  @override
  String get themeStore => 'Продавница тема';

  @override
  String get themeStoreSubtitle => 'Прегледај и сачувај теме заједнице';

  @override
  String get themeStoreDescription =>
      'Сачувај тему да би је користио као и остале сачуване теме.';

  @override
  String get themeStoreEmpty => 'Тренутно нема доступних тема.';

  @override
  String get themeStoreLoadFailed =>
      'Учитавање продавнице тема није успело. Проверите везу и покушајте поново.';

  @override
  String get themeStoreSave => 'Сачувај';

  @override
  String get themeStoreSaveAndApply => 'Сачувај и примени';

  @override
  String get themeStoreSaved => 'Сачувано';

  @override
  String get themeStoreInvalidMessage => 'Учитавање ове теме није успело.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Преузимање ове теме није успело. Провери везу и покушај поново.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Тема „$themeName“ је сачувана.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Тема „$themeName“ је избрисана са овог уређаја.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Брисање теме „$themeName“ није успело.';
  }

  @override
  String get savedThemesTitle => 'Сачуване теме';

  @override
  String get savedThemesEmpty => 'За овај сервер нису пронађене сачуване теме.';

  @override
  String get savedThemesListDescription =>
      'Теме са сервера и оне сачуване из Продавнице тема. Овде се могу обрисати само теме из Продавнице тема.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Тренутно активна';
  }

  @override
  String get savedThemesDeleteTooltip => 'Избриши сачувану тему';

  @override
  String get savedThemesManageSubtitle =>
      'Управљај преузетим темама додатка на овом уређају';

  @override
  String get themePreview => 'Преглед';

  @override
  String get themePreviewKeep => 'Задржи';

  @override
  String get themePreviewRevert => 'Врати';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'Тема $themeName има сопствени распоред';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Желиш ли да користиш њен распоред и на овом уређају? Мења се: $settings.';
  }

  @override
  String get themeLayoutUse => 'Користи њен распоред';

  @override
  String get themeLayoutKeepMine => 'Задржи своје';

  @override
  String get themeLayoutRestore => 'Врати претходни распоред';

  @override
  String get themeLayoutScreens => 'Распоред странице са детаљима';

  @override
  String get themeLayoutMediaBar => 'Распоред медијске траке';

  @override
  String get themeScreenLayouts => 'Користи распоред теме';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'Тема $themeName приказује медијску траку на свој начин, уместо режима изнад';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'Тема $themeName приказује ову страницу на свој начин, уместо стила изнад';
  }

  @override
  String get themeEditor => 'Уређивач тема';

  @override
  String get themeEditorSubtitle =>
      'Отвори уређивач тема Муфин (Moonfin) у прегледачу';

  @override
  String get homeScreen => 'Почетни екран';

  @override
  String get bottomBar => 'Доња трака';

  @override
  String get homeRowsStyleClassic => 'Класични';

  @override
  String get homeRowsStyleModern => 'Модерни';

  @override
  String get homeRowsStyleCarousel => 'Карусел';

  @override
  String get homeRowsSection => 'Редови почетне странице';

  @override
  String get rowsType => 'Врста реда';

  @override
  String get rowsTypeDescription =>
      'Класични приказ задржава сопствену врсту слике и преклопни приказ информација за сваки ред. Модерни приказ користи редове који прелазе са усправних слика на позадинске слике.';

  @override
  String get modernCardsOnMyMediaRow => 'Модерне картице у реду „Моји медији“';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Прикажи прилагодљиве постере који се увећавају када су у фокусу. Искључи ову опцију да би се увек приказивале водоравне сличице.';

  @override
  String get homeRowsAllRows => 'Сви редови';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Редови подешени на „Као за све редове“ користе ово';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Слика картице за редове подешене на „Као за све редове“';

  @override
  String get homeRowTypeCarouselDescription => 'Панел са детаљима испод реда';

  @override
  String get homeRowTypeModernDescription =>
      'Кратак ред са информацијама испод картице';

  @override
  String get homeRowTypeClassicDescription =>
      'Избор типа слике, детаљи на врху Почетне';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Картице задржавају облик, без детаља';

  @override
  String get homeRowFollowAllRows => 'Као за све редове';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Тренутно: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Као за све редове ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Детаљи укључени';

  @override
  String get homeRowDetailsOff => 'Детаљи искључени';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Прикажи детаље означене ставке у панелу испод реда';

  @override
  String get homeRowDetailsModernDescription =>
      'Прикажи оцене и опис означене ставке испод њене картице';

  @override
  String get homeRowDetailsClassicDescription =>
      'Прикажи детаље означене ставке на врху Почетне';

  @override
  String get homeRowImageTypeDescription => 'Слика картице за овај ред';

  @override
  String get homeRowOptions => 'Опције';

  @override
  String get homeRowShowOnHome => 'Прикажи на Почетној';

  @override
  String get homeRowMusicNote =>
      'Музички редови задржавају квадратне омоте и никада не приказују детаље, па опције „Карусел“, „Тип слике“ и „Детаљи“ овде нису доступне.';

  @override
  String get homeRowMyMediaNote =>
      'Ред „Моји медији“ задржава плочице библиотека и никада не приказује детаље, па опције „Карусел“, „Тип слике“ и „Детаљи“ овде нису доступне.';

  @override
  String get homeRowMergedNextUpNote =>
      'Спојено са редом „Настави гледање“, који одређује изглед овог реда.';

  @override
  String get sortOrder => 'Редослед сортирања';

  @override
  String get ascending => 'Растући';

  @override
  String get descending => 'Опадајући';

  @override
  String get displayFavoritesRows => 'Прикажи редове омиљених ставки';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Прикажи редове омиљених филмова, серија и других омиљених ставки у одељцима почетне странице.';

  @override
  String get favoritesRowSorting => 'Сортирање редова омиљених ставки';

  @override
  String get favoritesRowSortingDescription =>
      'Сортирај редове омиљених ставки по датуму додавања, датуму објављивања, азбучном реду и другим критеријумима.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Сортирај редове омиљених ставки растућим или опадајућим редоследом.';

  @override
  String get displayCollectionsRows => 'Прикажи редове колекција';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Прикажи редове колекција у одељцима почетне странице.';

  @override
  String get collectionsRowSorting => 'Сортирање редова колекција';

  @override
  String get collectionsRowSortingDescription =>
      'Сортирај редове колекција по датуму додавања, датуму објављивања, азбучном реду и другим критеријумима.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Сортирај редове колекција растућим или опадајућим редоследом.';

  @override
  String get collectionsRowShowEpisodes => 'Прикажи појединачне епизоде';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Разложи ТВ серије тако да се свака епизода приказује засебно.';

  @override
  String get displayGenresRows => 'Прикажи редове жанрова';

  @override
  String get displayGenresRowsSubtitle =>
      'Прикажи редове жанрова у одељцима почетне странице.';

  @override
  String get genresRowSorting => 'Сортирање редова жанрова';

  @override
  String get genresRowSortingDescription =>
      'Сортирај редове жанрова по датуму додавања, датуму објављивања, азбучном реду и другим критеријумима.';

  @override
  String get genresRowSortOrderDescription =>
      'Сортирај редове жанрова растућим или опадајућим редоследом.';

  @override
  String get genresRowItems => 'Ставке у редовима жанрова';

  @override
  String get genresRowItemsDescription =>
      'Прикажи филмове, серије или обоје у редовима жанрова.';

  @override
  String get displayStudiosRows => 'Прикажи ред студија';

  @override
  String get displayStudiosRowsSubtitle =>
      'Прикажи ред студија у одељцима почетне странице.';

  @override
  String get sinceYouWatched => 'Након гледања';

  @override
  String get sinceYouWatchedRowTitle => 'На основу одгледаног';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Након гледања наслова „$title“';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Ред „Након гледања“ $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Прикажи редове „Након гледања“';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Прикажи и прилагоди редове „Након гледања“ у одељцима Почетне.';

  @override
  String get sinceYouWatchedSource => 'Извор препорука';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Изабери извор препорука (прилагођени локални алгоритам „Moonfin препоручује“, „Сервер препоручује“ са твог медијског сервера или метрике сличности сервиса TMDb. Напомена: онлајн препоруке захтевају интеграцију са сервисом Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Мунфинове препоруке';

  @override
  String get sinceYouWatchedSourceServer => 'Препоруке сервера';

  @override
  String get sinceYouWatchedSourceOnline => 'Сличност према ТМДБ-у (TMDb)';

  @override
  String get sinceYouWatchedSourceType => 'Тип извора';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Изабери тип ставки за препоруку';

  @override
  String get sinceYouWatchedSourceItem => 'Изворна ставка';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Изабери изворну ставку на основу које се дају препоруке';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Недавно одгледано';

  @override
  String get sinceYouWatchedNumRows => 'Број редова за додавање';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Изабери колико редова „Након гледања“ да се прикаже (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Укључи раније одгледано';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Укључи одгледане ставке у препоруке';

  @override
  String get studiosRowSorting => 'Сортирање реда студија';

  @override
  String get studiosRowSortingDescription =>
      'Сортирај ред студија по називу, времену додавања и другим критеријумима.';

  @override
  String get studiosRowSortOrderDescription =>
      'Изабери растући или опадајући редослед сортирања.';

  @override
  String get selectStudiosToInclude => 'Изабери студије које желиш да укључиш';

  @override
  String get selectStudiosToIncludeDescription =>
      'Изабери који студији треба да буду укључени у ред на почетној страници.';

  @override
  String get selectAllStudios => 'Изабери све';

  @override
  String get deselectAllStudios => 'Опозови избор свих';

  @override
  String get tvStudiosFilter => 'ТВ студији';

  @override
  String get movieStudiosFilter => 'Филмски студији';

  @override
  String get selectedStudiosFilter => 'Изабрани студији';

  @override
  String get unselectedStudiosFilter => 'Неизабрани студији';

  @override
  String get filtersHeader => 'Филтери';

  @override
  String get showHeader => 'Прикажи';

  @override
  String get displayPlaylistsRows => 'Прикажи редове плејлиста';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Прикажи редове плејлиста у одељцима почетне странице.';

  @override
  String get playlistsRowSorting => 'Сортирање редова плејлиста';

  @override
  String get playlistsRowSortingDescription =>
      'Сортирај редове плејлиста по датуму додавања, датуму објављивања, азбучном реду и другим критеријумима.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Сортирај редове плејлиста растућим или опадајућим редоследом.';

  @override
  String get playlistsRowShowEpisodes => 'Прикажи појединачне епизоде';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Разложи ТВ серије тако да се свака епизода приказује засебно.';

  @override
  String get displayAudioRows => 'Прикажи аудио-редове';

  @override
  String get displayAudioRowsSubtitle =>
      'Прикажи аудио-редове у одељцима почетне странице.';

  @override
  String get audioRowsSorting => 'Сортирање аудио-редова';

  @override
  String get audioRowsSortingDescription =>
      'Сортирај аудио-редове по датуму додавања, датуму објављивања, азбучном реду и другим критеријумима.';

  @override
  String get audioRowsSortOrderDescription =>
      'Сортирај аудио-редове растућим или опадајућим редоследом.';

  @override
  String get sorting => 'Сортирање';

  @override
  String get imdbRowsSorting => 'Сортирање IMDb редова';

  @override
  String get imdbRowsSortingDescription =>
      'Сортирај IMDb редове по називу, датуму изласка, оцени и другом.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Сортирај IMDb редове у растућем или опадајућем редоследу.';

  @override
  String get tmdbRowsSorting => 'Сортирање TMDB редова';

  @override
  String get tmdbRowsSortingDescription =>
      'Сортирај TMDB редове по називу, датуму изласка, оцени и другом.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Сортирај TMDB редове у растућем или опадајућем редоследу.';

  @override
  String get seerrRowsSorting => 'Сортирање Seerr редова';

  @override
  String get seerrRowsSortingDescription =>
      'Сортирај Seerr редове по називу, датуму изласка, оцени и другом.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Сортирај Seerr редове у растућем или опадајућем редоследу.';

  @override
  String get externalRowSortDefault => 'Подразумевано (редослед листе)';

  @override
  String get externalRowSortName => 'Име';

  @override
  String get externalRowSortReleaseDate => 'Датум изласка';

  @override
  String get externalRowSortRating => 'Оцена';

  @override
  String get externalRowSortPopularity => 'Популарност';

  @override
  String get externalRowSortShuffle => 'Насумично';

  @override
  String get audioPlaylists => 'Аудио-плејлисте';

  @override
  String get appearance => 'Изглед';

  @override
  String get layout => 'Распоред';

  @override
  String get theme => 'Тема';

  @override
  String get keyboard => 'Тастатура';

  @override
  String get navButtons => 'Дугмад';

  @override
  String get rendering => 'Рендеровање';

  @override
  String get mpvConfiguration => 'Конфигурација МПВ-а (MPV)';

  @override
  String get cardSize => 'Величина картица у реду почетне странице';

  @override
  String get externalPlayerApp => 'Апликација за спољни плејер';

  @override
  String get externalPlayerAppDescription =>
      'Изабери спољни плејер да би омогућио опцију репродукције дугим притиском';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Прикажи избор апликације када репродукција почне.';

  @override
  String get loadingInstalledPlayers => 'Учитавање инсталираних плејера...';

  @override
  String get connection => 'Веза';

  @override
  String get locallyDecodedCodecs => 'Кодеци који се декодирају локално';

  @override
  String get transcodeTargetCodecs => 'Циљни кодеци за транскодирање';

  @override
  String get passthrough => 'Пропуштање сигнала';

  @override
  String get supportedOnThisDevice => 'Подржано на овом уређају';

  @override
  String get notSupportedOnThisDevice => 'Није подржано на овом уређају';

  @override
  String get mediaPlayerBehavior => 'Понашање медијског плејера';

  @override
  String get playbackEnhancements => 'Побољшања репродукције';

  @override
  String get alwaysOn => 'Увек укључено.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Замени дугме за прескакање одјавне шпице приказом следеће ставке';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Прикажи преклопни приказ следеће ставке уместо дугмета за прескакање одјавне шпице.';

  @override
  String get playerRouting => 'Усмеравање плејера';

  @override
  String get preferSoftwareDecoders => 'Дај предност софтверским декодерима';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Користи ФФмпег (FFmpeg) за звук и либгејв1 (libgav1) за АВ1 (AV1) пре хардверских декодера. Искључи ову опцију ако пролазни пренос звука преко ХДМИ-ја (HDMI) престане да ради.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Директна репродукција HEVC (софтверско декодирање)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Пуштај HEVC до 1080p из оригиналне датотеке уместо да тражиш од сервера да га транскодира. Овај Apple TV га декодира софтверски, па захтевне 10-битне датотеке или оне са великом брзином протока могу да сецкају.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Директна репродукција 4K AV1 (софтверско декодирање)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Пуштај AV1 изнад 1080p, укључујући HDR10, из оригиналне датотеке уместо да тражиш од сервера да га транскодира. Овај уређај декодира AV1 софтверски, па захтевне 4K датотеке или оне са великом брзином протока могу да сецкају.';

  @override
  String get cadenceSlowdown => 'Глатких 24 fps на ТВ-у од 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'Када је „Усклади брзину кадрова“ искључено, пуштај видео од 24 fps за 0,1% спорије да одговара ТВ-у без испуштених кадрова. Не користи се када се звук шаље директним пролазом до рисивера.';

  @override
  String get upscaleLowResolutionVideo =>
      'Повећај резолуцију видеа испод 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Изоштрава SD и 720p видео да се уклопи у екран. Захтева iOS, tvOS или macOS 26 и троши више енергије. HDR и Dolby Vision се пуштају уобичајено.';

  @override
  String get upscaleFullHdVideo => 'Повећај резолуцију видеа од 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Изоштрава видео од 1080p на екранима изнад 1080p, као што је 4K ТВ. Захтева iOS, tvOS или macOS 26 и троши више енергије. На уређају Apple TV, Dolby Atmos у формату Dolby Digital Plus пушта се као обичан просторни звук.';

  @override
  String get upscaleAnimationLineArt =>
      'Повећај резолуцију анимеа (линијски цртеж)';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Користи алгоритам за скалирање цртане анимације на анимираним серијама и свему у жанру „Аниме“, до 1080p. Захтева iOS, tvOS или macOS 26 и троши више енергије.';

  @override
  String get hdrToneMapping => 'HDR мапирање тонова';

  @override
  String get hdrToneMappingDescription =>
      'Подеси ово на максималну осветљеност свог екрана, па ће се HDR10 наслови мастеровани са већом осветљеношћу мапирати на ту вредност у апликацији Moonfin уместо на екрану. Захтева tvOS или macOS 26. Dolby Vision и HDR10+ се пуштају уобичајено. На уређају Apple TV, Dolby Atmos у формату Dolby Digital Plus пушта се као обичан просторни звук.';

  @override
  String get binauralHeadphones => 'Бинаурални звук за слушалице';

  @override
  String get binauralHeadphonesSubtitle =>
      'Пушта 5.1 и 7.1 звук као 3D стерео, тако да просторни звук долази са свих страна око тебе. Користи се само док су слушалице повезане.';

  @override
  String get atmosSpeakerLayout => 'Распоред звучника за Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Чува Dolby Atmos на видео-снимцима које Apple TV сам декодира, као што је AV1. Изабери распоред звучника свог рисивера или саундбара, или остави искључено ако нема подршку за Atmos.';

  @override
  String get loudnessTarget => 'Циљни ниво гласности';

  @override
  String get loudnessTargetDescription =>
      'Појачава тихо миксоване филмове и серије на уједначену гласност. Никада ништа не утишава. Док је укључено, Atmos се пушта као обичан просторни звук, а директни пролаз је искључен.';

  @override
  String get loudnessTargetStandard => 'Стандардно (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Гласно (-16 LUFS)';

  @override
  String get bufferAhead => 'Бафер унапред';

  @override
  String get bufferAheadDescription =>
      'Колико унапред се видео учитава током репродукције. Већа вредност помаже на слабој вези, али заузима више простора за складиштење. Не утиче на ТВ уживо и транскодиране видео-снимке.';

  @override
  String get bufferAheadWholeVideo => 'Цео видео';

  @override
  String get cadenceTipTitle => 'Укључи усклађивање брзине кадрова';

  @override
  String get cadenceTipMessage =>
      'Овај видео не може глатко да се пушта на тренутној брзини освежавања ТВ-а. На уређају Apple TV отвори Подешавања > Видео и звук > Усклади садржај и укључи „Усклади брзину кадрова“.';

  @override
  String get cadenceTipSlowdownHint =>
      'Или укључи „Глатких 24 fps на ТВ-у од 60 Hz“ у апликацији Moonfin под Репродукција > Квалитет и декодирање.';

  @override
  String get useExternalPlayer => 'Увек користи спољни плејер';

  @override
  String get useExternalPlayerSubtitle =>
      'Отвори репродукцију видеа у изабраној спољној апликацији на Андроид ТВ-у (Android TV).';

  @override
  String get externalPlayerLiveTvOnly => 'Само ТВ уживо';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Користи спољни плејер за ТВ уживо, а све остало пуштај у уграђеном плејеру.';

  @override
  String get automaticQueuing => 'Аутоматско додавање у ред';

  @override
  String get preferSdhSubtitles => 'Дај предност титловима за глуве и наглуве';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'При аутоматском избору дај предност титловима за глуве и наглуве (SDH/CC).';

  @override
  String get preferTextSubtitles => 'Предност текстуалним титловима';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Дај предност текстуалним титловима (SRT, VTT) у односу на графичке формате (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Предност спољним титловима';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Дај предност спољним датотекама титлова у односу на уграђене записе.';

  @override
  String get rewindSubtitles => 'Титлови при кратком премотавању уназад';

  @override
  String get rewindSubtitlesDescription =>
      'Када су титлови искључени, премотавање до 30 секунди уназад приказује их док репродукција не стигне до тог места.';

  @override
  String get quickSubtitleToggle => 'Брзи прекидач за титлове';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Притисни стрелицу нагоре док су контроле скривене или кратко притисни дугме CC на даљинском да укључиш или искључиш титлове. Дугим притиском на CC изабери запис.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Додирни дугме за титлове да их укључиш или искључиш. Дугим притиском изабери запис.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Притисни тастер C или кликни на дугме за титлове да их укључиш или искључиш. Дугим притиском на дугме изабери запис.';

  @override
  String get quickSubtitleToggleToast => 'Обавештење о стању титлова';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Прикажи кратко обавештење при брзом укључивању и искључивању титлова.';

  @override
  String get playerSubtitlesOff => 'Титлови: искључени';

  @override
  String playerSubtitlesOn(String track) {
    return 'Титлови: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Нема доступних титлова';

  @override
  String get webDiagnostics => 'Веб-дијагностика';

  @override
  String get webDiagnosticsTitle => 'Веб-дијагностика Муфин (Moonfin)';

  @override
  String get webDiagnosticsIntro =>
      'Ову страницу користите за откривање проблема са повезивањем прегледача (ЦОРС (CORS), мешовит садржај и поставке откривања сервера).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Откривен је неуспех због мешовитог садржаја';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Откривен је неуспех ЦОРС-а (CORS) или претходне провере';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Муфин (Moonfin) је открио да страница учитана преко ХТТПС-а (HTTPS) покушава да приступи адреси сервера преко ХТТП-а (HTTP). Прегледачи блокирају овај захтев пре него што стигне до сервера.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Муфин (Moonfin) је открио неуспех захтева на нивоу прегледача, који је често последица недостајућих заглавља за ЦОРС (CORS) или претходну проверу на медијском серверу.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Циљна адреса: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Детаљи: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Тренутни контекст извршавања';

  @override
  String get webDiagnosticsOrigin => 'Порекло';

  @override
  String get webDiagnosticsScheme => 'Шема';

  @override
  String get webDiagnosticsPluginMode => 'Режим додатка';

  @override
  String get webDiagnosticsWebRtcScan => 'ВебРТЦ (WebRTC) скенирање';

  @override
  String get webDiagnosticsForcedServerUrl => 'Принудно задата адреса сервера';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Подразумевана адреса сервера';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'Адреса посредника за откривање сервера';

  @override
  String get notConfigured => 'није подешено';

  @override
  String get webDiagnosticsMixedContent => 'Мешовит садржај';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Ова страница је учитана преко ХТТПС-а (HTTPS), али једна или више подешених адреса користе ХТТП (HTTP). Прегледачи блокирају приступ ХТТП (HTTP) програмским интерфејсима са страница учитаних преко ХТТПС-а (HTTPS).';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Решење: омогућите приступ медијском серверу или адреси посредника преко ХТТПС-а (HTTPS), или учитајте Муфин (Moonfin) преко ХТТП-а (HTTP) само на поузданим локалним мрежама.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'У тренутним поставкама окружења нису уочена очигледна подешавања мешовитог садржаја.';

  @override
  String get webDiagnosticsCorsChecklist => 'Контролна листа за ЦОРС (CORS)';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Дозволите порекло прегледача у заглављу Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• У заглавље Access-Control-Allow-Headers уврстите Authorization, X-Emby-Authorization и X-Emby-Token.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Омогућите приступ заглављима Content-Range и Accept-Ranges ради стримовања и премотавања.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• На захтеве за претходну проверу OPTIONS одговорите статусом 204.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Пример исечка заглавља (у стилу Енџинкса (nginx))';

  @override
  String get note => 'Напомена';

  @override
  String get webDiagnosticsNonWebNote =>
      'Ова дијагностичка путања намењена је веб-верзијама. Ако ово видите на другој платформи, ове провере можда нису применљиве.';

  @override
  String get backToServerSelect => 'Назад на избор сервера';

  @override
  String get signOutAllUsers => 'Одјави све кориснике';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Приступ микрофону је трајно одбијен. Омогућите га у системским поставкама.';

  @override
  String get voiceSearchPermissionRequired =>
      'За гласовну претрагу је потребна дозвола за приступ микрофону.';

  @override
  String get voiceSearchNoMatch => 'Нисмо вас разумели. Покушајте поново.';

  @override
  String get voiceSearchNoSpeechDetected => 'Говор није откривен.';

  @override
  String get voiceSearchMicrophoneError => 'Грешка микрофона.';

  @override
  String get voiceSearchNeedsInternet =>
      'За гласовну претрагу је потребан интернет.';

  @override
  String get voiceSearchServiceBusy =>
      'Гласовна услуга је заузета. Покушајте поново.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Приступ микрофону је трајно одбијен.';

  @override
  String get microphonePermissionDenied => 'Приступ микрофону је одбијен.';

  @override
  String get speechRecognitionUnavailable =>
      'Препознавање говора није доступно на овом уређају.';

  @override
  String get openIosRoutePicker => 'Отвори бирач аудио-излаза за иОС (iOS)';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Бирач аудио-излаза ЕрПлеја (AirPlay) није доступан на овом уређају.';

  @override
  String get videos => 'Видео-снимци';

  @override
  String get programs => 'Програми';

  @override
  String get songs => 'Песме';

  @override
  String get photoAlbums => 'Фото-албуми';

  @override
  String get photos => 'Фотографије';

  @override
  String get people => 'Особе';

  @override
  String get recentlyReleasedEpisodes => 'Недавно објављене епизоде';

  @override
  String get watchAgain => 'Поново погледај';

  @override
  String get guestAppearances => 'Гостујућа појављивања';

  @override
  String get appearancesSeerr => 'Појављивања (Сир (Seerr))';

  @override
  String get crewContributionsSeerr => 'Доприноси екипе (Сир (Seerr))';

  @override
  String get personWebsite => 'Званични сајт';

  @override
  String get watchWithGroup => 'Гледај са групом';

  @override
  String get watchPartyGroupSubtitles => 'Титлови за све';

  @override
  String get watchPartyOwnSubtitles => 'Свако бира за себе';

  @override
  String get watchPartyLobby => 'У лобију';

  @override
  String get watchPartyUpNextLabel => 'Следеће';

  @override
  String get watchPartyRoomSettings => 'Подешавања собе';

  @override
  String get watchPartyCodeOrLink => 'Код собе или позивни линк';

  @override
  String get watchPartyCopyInvite => 'Копирај линк за позив';

  @override
  String get watchPartyInviteCopied => 'Линк за позив је копиран';

  @override
  String get watchPartyLetEveryoneVote => 'Дозволи свима да гласају за филмове';

  @override
  String get watchPartyVoteHelp =>
      'Додај филмове за гласање, па пусти онај који желиш. ТВ епизоде и даље бираш само ти.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Гласај за оно што желиш да гледаш. Домаћин пушта један од њих.';

  @override
  String get watchPartySearchMovies => 'Претражи филмове';

  @override
  String get watchPartyNoSuggestions => 'Још нема филмова за гласање.';

  @override
  String get watchPartySuggested => 'Додато на гласање за заједничко гледање';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гласова',
      few: '$count гласа',
      one: '$count глас',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Заједничко гледање';

  @override
  String get watchPartyUnavailable =>
      'Овај сервер не подржава заједничко гледање.';

  @override
  String get watchPartyRoomCode => 'Код собе';

  @override
  String get watchPartyStart => 'Покрени заједничко гледање';

  @override
  String get watchPartyPickTitle =>
      'Отвори наслов и изабери „Гледај у групи“ да одлучиш шта сви гледате.';

  @override
  String get watchPartyWaitingForHost => 'Чека се да домаћин нешто изабере.';

  @override
  String get watchPartyShareCode =>
      'Други се придружују овим кодом са екрана за заједничко гледање.';

  @override
  String get watchPartyReconnecting => 'Поновно повезивање...';

  @override
  String get watchPartyOffline => 'ван мреже';

  @override
  String get watchPartyStartForEveryone => 'Покрени за све';

  @override
  String watchPartyResumeAt(String time) {
    return 'Настави од $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Пусти испочетка';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Место где је члан $name стао, најранија тачка до које је неко овде стигао.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Најранија тачка до које је неко овде стигао.';

  @override
  String get watchPartyResumeYours =>
      'Место где је гледање стало. Сви крећу одатле.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count особа још није почело да гледа.',
      few: '$count особе још нису почеле да гледају.',
      one: '$count особа још није почела да гледа.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Назад у лоби';

  @override
  String get watchPartyGuestsCanPause => 'Гости могу да пуштају и паузирају';

  @override
  String get watchPartyEnd => 'Заврши за све';

  @override
  String get watchPartyEnded => 'Заједничко гледање је завршено.';

  @override
  String get watchPartyStaged => 'Изабрано за заједничко гледање';

  @override
  String watchPartyUpNext(String title) {
    return 'Следеће: $title';
  }

  @override
  String get watchParties => 'Синхронизовано гледање је омогућено';

  @override
  String get watchPartyStartWith => 'Тип заједничког гледања';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Ћаскање, реакције и гласање. Ради на платформи Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Изворно решење сервиса Jellyfin. Могу да се придруже и пријатељи из других Jellyfin апликација.';

  @override
  String get watchPartyServiceNote =>
      'Можеш да се придружиш собама обе врсте. Ово бира само шта ти покрећеш.';

  @override
  String get watchPartyDuringParty => 'Током заједничког гледања';

  @override
  String get watchPartyChatOverlay => 'Прикажи ћаскање преко видеа';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Нове поруке се приказују неколико секунди';

  @override
  String get watchPartyAlerts => 'Обавештења о заједничком гледању';

  @override
  String get watchPartyAlertsSubtitle =>
      'Обавести ме када неко на овом серверу покрене заједничко гледање';

  @override
  String get watchPartyJoinWithCode => 'Придружи се помоћу кода';

  @override
  String get watchPartyOnThisServer => 'На овом серверу';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count на овом серверу';
  }

  @override
  String get watchPartyRoomsHint =>
      'За придруживање је потребан приступ ставци. Соба се затвара када последња особа изађе.';

  @override
  String get watchPartyRoomsEmpty =>
      'Овде се приказују заједничка гледања којима можеш да се придружиш. Имаш код од некога? Изабери „Придружи се помоћу кода“.';

  @override
  String get watchPartyPasteHint =>
      'Овде можеш и да налепиш линк за позив. На телефону линк отвара Moonfin директно у собу за гледање.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count особа гледа',
      few: '$count особе гледају',
      one: '$count особа гледа',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Заједничко гледање: $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Контрола за све';

  @override
  String get watchPartyVotingNow => 'Гласање шта да се гледа';

  @override
  String get watchPartyNeedsMoonbase =>
      'За заједничко гледање је потребан Moonbase на овом серверу';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Замоли особу која води сервер да инсталира додатак Moonbase. На сервису Jellyfin, SyncPlay и даље ради без њега.';

  @override
  String get watchPartyWrongPin => 'Тај PIN није исправан. Покушај поново.';

  @override
  String get watchPartyTooManyTries => 'Превише покушаја. Сачекај минут.';

  @override
  String get watchPartyFull => 'Заједничко гледање је попуњено.';

  @override
  String get watchPartyNoSuchCode => 'Не постоји соба са тим кодом.';

  @override
  String get watchPartyNoAccess => 'Немаш приступ садржају који гледају.';

  @override
  String get watchPartyRemoved =>
      'Домаћин те је уклонио са заједничког гледања.';

  @override
  String get watchPartyYours => 'Твоје заједничко гледање';

  @override
  String get watchPartyInviteHint =>
      'Налепи га у било које ћаскање. Отвара страницу на овом серверу са дугметом „Отвори у апликацији Moonfin“.';

  @override
  String get watchPartySendInvite => 'Пошаљи позивницу';

  @override
  String get watchPartyScanInvite =>
      'Скенирај телефоном да добијеш линк позивнице, па га пошаљи одатле. Или само подели код.';

  @override
  String get watchPartyStartsTogether =>
      'Репродукција чека свачији плејер, највише 10 секунди, а затим одбројава 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Усклађено';

  @override
  String get watchPartyStatusCatchingUp => 'Сустизање';

  @override
  String get watchPartyStatusBuffering => 'Баферовање';

  @override
  String get watchPartyStatusNotWatching => 'Не гледа';

  @override
  String get watchPartyStatusReady => 'Спреман';

  @override
  String get watchPartyStatusJoining => 'Придружује се';

  @override
  String get watchPartyHost => 'Домаћин';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Чека се плејер члана $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Чека се $count плејера',
      few: 'Чекају се $count плејера',
      one: 'Чека се $count плејер',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Ипак почиње за $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Почињемо заједно';

  @override
  String watchPartyToastPaused(String name) {
    return '$name паузира';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name наставља';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name прескаче на $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name се придружује';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name напушта собу';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name прелази на $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Сада си ти домаћин';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name је сада домаћин';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Сви сада могу да контролишу репродукцију';

  @override
  String get watchPartyToastHostControls =>
      'Сада само домаћин управља репродукцијом';

  @override
  String get watchPartyOnlyHostControls =>
      'Само домаћин може да управља репродукцијом.';

  @override
  String get watchPartyToastReconnecting =>
      'Поновно повезивање на заједничко гледање...';

  @override
  String get watchPartyToastReconnected => 'Поново си у соби';

  @override
  String watchPartyToastEnded(String name) {
    return 'Заједничко гледање које води $name је завршено';
  }

  @override
  String get watchPartyChat => 'Ћаскање';

  @override
  String get watchPartySendToParty => 'Пошаљи свима';

  @override
  String get watchPartyBackToClose => 'Назад за затварање';

  @override
  String get watchPartyType => 'Тип';

  @override
  String get watchPartyReplyHaha => 'Хаха';

  @override
  String get watchPartyReplyNoWay => 'Нема шансе';

  @override
  String get watchPartyReplyPausePlease => 'Пауза, молим';

  @override
  String get watchPartyReplyBrb => 'Одмах се враћам';

  @override
  String get watchPartyReplyAgain => 'Поново!';

  @override
  String get watchPartyReactionLove => 'Обожавам';

  @override
  String get watchPartyReactionHaha => 'Хаха';

  @override
  String get watchPartyReactionWow => 'Вау';

  @override
  String get watchPartyReactionSad => 'Тужно';

  @override
  String get watchPartyReactionFire => 'Ватра';

  @override
  String get watchPartyReactionPopcorn => 'Кокице';

  @override
  String get watchPartyMakeHost => 'Постави за домаћина';

  @override
  String get watchPartyEveryoneControls =>
      'Сви могу да контролишу репродукцију';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Свако може да пушта, паузира и прескаче';

  @override
  String get watchPartyRoomPin => 'PIN собе';

  @override
  String get watchPartyRoomPinHint => 'Тражи PIN пре него што се неко придружи';

  @override
  String get watchPartyPinDigits => '4 до 8 цифара';

  @override
  String get watchPartyLeave => 'Напусти';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Напусти · преузима $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name покреће заједничко гледање';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count особа у предворју',
      few: '$title · $count особе у предворју',
      one: '$title · $count особа у предворју',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'На првом је месту у одељку „Заједничко гледање“ на Почетној';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Овај позив је за сервер који још немаш на листи: $address. Додај га и пријави се да се придружиш.';
  }

  @override
  String get disk => 'Диск';

  @override
  String get openInBrowser => 'Отвори у прегледачу';

  @override
  String get achievementBadges => 'Значке за достигнућа';

  @override
  String get achievementBadgesSubtitle =>
      'Значке, рангови и мисије освојени гледањем';

  @override
  String get achievementsBadges => 'Значке';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked од $total значки';
  }

  @override
  String get achievementsUnlockToasts => 'Обавештења о откључавању';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Прикажи обавештење када откључаш значку';

  @override
  String get achievementsUnlockedNotification => 'Достигнуће је откључано';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count откључаних достигнућа',
      one: '$count откључано достигнуће',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count још';
  }

  @override
  String get achievementsQuests => 'Мисије';

  @override
  String achievementsQuestCount(int count) {
    return '$count завршено';
  }

  @override
  String get achievementsLeaderboard => 'Табела са пласманом';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Како се котираш у поређењу са другим корисницима на овом серверу';

  @override
  String get achievementsRecap => 'Преглед';

  @override
  String get achievementsRecapSubtitle => 'Шта си недавно гледао';

  @override
  String get achievementsLibraryCompletion => 'Завршеност библиотека';

  @override
  String achievementsLibraryCount(int count) {
    return '$count библиотека';
  }

  @override
  String achievementsScore(int score) {
    return '$score поена';
  }

  @override
  String get achievementsScoreLabel => 'Резултат';

  @override
  String get achievementsTopRank => 'Достигнут највиши ранг';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return 'Још $points поена до ранга „$tier“';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Низ од $days дана';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Најбоље: $days дана';
  }

  @override
  String get achievementsShowcase => 'Издвојено';

  @override
  String get achievementsUnlocked => 'Откључане';

  @override
  String get achievementsLocked => 'Закључане';

  @override
  String get achievementsNothingHere => 'Овде још нема ничега.';

  @override
  String get achievementsHiddenBadge => 'Скривено достигнуће';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Откључано $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points поена';
  }

  @override
  String get achievementsDailyQuests => 'Дневне';

  @override
  String get achievementsWeeklyQuests => 'Недељне';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Замени дневне мисије';

  @override
  String get achievementsRerollWeekly => 'Замени недељне мисије';

  @override
  String get achievementsRerollOffer => 'Замени овај скуп другим';

  @override
  String get achievementsRerollSpentDaily =>
      'Искоришћено данас; поново доступно у поноћ по универзалном времену';

  @override
  String get achievementsRerollSpentWeekly =>
      'Искоришћено ове недеље; поново доступно у понедељак по универзалном времену';

  @override
  String get achievementsRerollConfirm =>
      'Поново насумично изабрати ове мисије?';

  @override
  String get achievementsRerollConfirmBody =>
      'На располагању имаш по једну дневну и недељну замену, а овим ћеш искористити једну од њих.';

  @override
  String get achievementsRerollFailed => 'Није било могуће заменити те мисије.';

  @override
  String get achievementsSuggested => 'Предложени садржаји за гледање';

  @override
  String get achievementsNoSuggestions => 'Нема предлога за ову значку.';

  @override
  String get achievementsProgressLabel => 'Напредак';

  @override
  String get achievementsLoadout => 'Опрема';

  @override
  String get achievementsLoadoutSubtitle =>
      'Поени за трошење и појачања која поседујеш';

  @override
  String get achievementsAppearance => 'Изглед';

  @override
  String get achievementsAppearanceSubtitle =>
      'Аватар и титула на твом профилу';

  @override
  String get achievementsAvatars => 'Аватари';

  @override
  String get achievementsTitles => 'Титуле';

  @override
  String get achievementsEquipped => 'Опремљено';

  @override
  String get achievementsOwned => 'Поседујеш';

  @override
  String achievementsEarnedAt(int score) {
    return 'Откључава се при укупном резултату од $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'На овом серверу нема аватара нити титула које можеш да користиш.';

  @override
  String get achievementsAppearanceFailed =>
      'Није било могуће променити изглед профила.';

  @override
  String get achievementsPowerUps => 'Појачања';

  @override
  String get achievementsStats => 'Статистика';

  @override
  String get achievementsStatsSubtitle => 'Твоји рекорди и стање на серверу';

  @override
  String get achievementsStatsWatched => 'Одгледано';

  @override
  String get achievementsStatsBests => 'Најбољи резултати';

  @override
  String get achievementsStatsHabits => 'Навике';

  @override
  String get achievementsStatsVariety => 'Разноврсност';

  @override
  String get achievementsStatsServer => 'Овај сервер';

  @override
  String get achievementsStatsClock => 'Када гледаш';

  @override
  String get achievementsStatItems => 'Одгледани садржаји';

  @override
  String get achievementsStatMovies => 'Одгледани филмови';

  @override
  String get achievementsStatSeries => 'Завршене серије';

  @override
  String get achievementsStatHours => 'Сати гледања';

  @override
  String get achievementsStatDays => 'Дани гледања';

  @override
  String get achievementsStatRewatches => 'Поновна гледања';

  @override
  String get achievementsStatBestWatchStreak => 'Најдужи низ гледања';

  @override
  String get achievementsStatBestLoginStreak =>
      'Најдужи низ узастопних пријава';

  @override
  String get achievementsStatMostEpisodes => 'Највише епизода у једном дану';

  @override
  String get achievementsStatMostMovies => 'Највише филмова у једном дану';

  @override
  String get achievementsStatLongestItem => 'Најдужи појединачни садржај';

  @override
  String get achievementsStatBestCombo => 'Најбоља комбинација';

  @override
  String get achievementsStatLateNight => 'Ноћне сесије';

  @override
  String get achievementsStatEarlyMorning => 'Ранојутарње сесије';

  @override
  String get achievementsStatWeekend => 'Викенд-сесије';

  @override
  String get achievementsStatDaysSignedIn => 'Дани пријављивања';

  @override
  String get achievementsStatLibraries => 'Посећене библиотеке';

  @override
  String get achievementsStatGenres => 'Гледани жанрови';

  @override
  String get achievementsStatDecades => 'Гледане деценије';

  @override
  String get achievementsStatCountries => 'Земље порекла гледаних садржаја';

  @override
  String get achievementsStatLanguages => 'Језици гледаних садржаја';

  @override
  String get achievementsStatUsers => 'Корисници';

  @override
  String get achievementsStatBadgesUnlocked => 'Откључане значке';

  @override
  String get achievementsStatScoreEarned => 'Освојени поени';

  @override
  String get achievementsStatCommonBadge => 'Најчешћа значка';

  @override
  String get achievementsActivity => 'Активност';

  @override
  String get achievementsActivitySubtitle =>
      'Шта је недавно откључано на серверу';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user је откључао/откључала значку „$badge“';
  }

  @override
  String get achievementsShop => 'Продавница';

  @override
  String get achievementsShopSubtitle => 'Потроши поене на додатна појачања';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Тренутно се ништа не продаје.';

  @override
  String get achievementsBuyConfirm => 'Купити ово?';

  @override
  String get achievementsBuyConfirmBody =>
      'Износ ће бити одмах одузет од твојих расположивих поена.';

  @override
  String get achievementsBuyFailed => 'Куповина није успела.';

  @override
  String get achievementsScoreBank => 'Расположиви поени';

  @override
  String get achievementsBoost => 'Појачање искуства';

  @override
  String get achievementsBoostBody =>
      'Удвостручује поене на сат времена. Поновном употребом почиње нови сат.';

  @override
  String get achievementsDoubleCredit => 'Двоструки кредит';

  @override
  String get achievementsDoubleCreditBody =>
      'Следећи садржај који завршиш рачуна се двоструко за значке.';

  @override
  String get achievementsStreakFreeze => 'Замрзавање низа';

  @override
  String get achievementsStreakFreezeBody =>
      'Покрива један пропуштени дан. Можеш да имаш само једно на залихама.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Имаш $count',
      one: 'Имаш 1',
      zero: 'Немаш ниједно',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Тренутно активно';

  @override
  String get achievementsUsePowerUp => 'Употребити ово појачање?';

  @override
  String get achievementsUsePowerUpBody => 'Појачање се троши чим потврдиш.';

  @override
  String get achievementsPowerUpFailed =>
      'Није било могуће употребити то појачање.';

  @override
  String get achievementsHours => 'Сати';

  @override
  String get achievementsStreak => 'Низ';

  @override
  String get achievementsPeriodWeek => 'Недеља';

  @override
  String get achievementsPeriodMonth => 'Месец';

  @override
  String get achievementsPeriodYear => 'Година';

  @override
  String achievementsDaysWatched(int count) {
    return '$count дана гледања';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'Освојено значки: $count';
  }

  @override
  String get achievementsTopDirectors => 'Најгледанији редитељи';

  @override
  String get achievementsTopActors => 'Најгледанији глумци';

  @override
  String get achievementsLoadFailed =>
      'Није било могуће учитати твоја достигнућа.';

  @override
  String get friends => 'Пријатељи';

  @override
  String get friendsSubtitle =>
      'Погледајте ко је на мрежи и ћаскајте са људима на овом серверу';

  @override
  String get friendsShowButton => 'Прикажи дугме Пријатељи';

  @override
  String get friendsShowButtonSubtitle =>
      'Пријатељи и ћаскање из додатка Значке достигнућа';

  @override
  String get friendsMessages => 'Поруке';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочитаних порука',
      few: '$count непрочитане поруке',
      one: '$count непрочитана порука',
      zero: 'Нема непрочитаних порука',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Захтеви за пријатељство';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count захтева чека на ваш одговор',
      few: '$count захтева чекају на ваш одговор',
      one: '$count захтев чека на ваш одговор',
      zero: 'Ништа не чека на ваш одговор',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Додај пријатеље';

  @override
  String get friendsAddSubtitle => 'Пронађите људе на овом серверу';

  @override
  String get friendsPrivacy => 'Приватност';

  @override
  String get friendsPrivacySubtitle => 'Шта ваши пријатељи могу да виде';

  @override
  String get friendsOnline => 'На мрежи';

  @override
  String get friendsOffline => 'Ван мреже';

  @override
  String get friendsNone =>
      'Још немате пријатеља. Додајте људе са овог сервера да бисте их видели овде.';

  @override
  String friendsWatching(String title) {
    return 'Гледа $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Последње гледано: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Последњи пут виђен $time';
  }

  @override
  String get friendsLoadFailed =>
      'Учитавање није успело. Проверите везу и покушајте поново.';

  @override
  String get friendsActionFailed =>
      'Радња није успела. Покушајте поново за тренутак.';

  @override
  String get friendsIncoming => 'Захтеви које сте примили';

  @override
  String get friendsOutgoing => 'Захтеви које сте послали';

  @override
  String get friendsNoRequests => 'Нема захтева за пријатељство.';

  @override
  String get friendsAccept => 'Прихвати';

  @override
  String get friendsDecline => 'Одбиј';

  @override
  String get friendsCancelRequest => 'Откажи захтев';

  @override
  String friendsRequestFrom(String name) {
    return '$name жели да вам буде пријатељ';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Да ли желите да повучете захтев који сте послали кориснику $name?';
  }

  @override
  String get friendsSearchHint => 'Претражи људе';

  @override
  String get friendsNoMatches => 'Нико не одговара том имену.';

  @override
  String friendsRequestSent(String name) {
    return 'Захтев је послат кориснику $name';
  }

  @override
  String get friendsSendRequest => 'Додај у пријатеље';

  @override
  String get friendsSendMessage => 'Пошаљи поруку';

  @override
  String friendsOpenItem(String title) {
    return 'Отвори $title';
  }

  @override
  String get friendsRemove => 'Уклони пријатеља';

  @override
  String friendsRemoveBody(String name) {
    return 'Уклонити корисника $name из пријатеља? Можете га поново додати касније.';
  }

  @override
  String get friendsBlock => 'Блокирај';

  @override
  String get friendsUnblock => 'Деблокирај';

  @override
  String friendsBlockBody(String name) {
    return 'Блокирати корисника $name? Нећете моћи да шаљете директне поруке једно другом. Заједничка групна ћаскања остају отворена.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Деблокирати корисника $name?';
  }

  @override
  String get friendsBlocked => 'Блокирани корисници';

  @override
  String friendsProfileHidden(String name) {
    return '$name држи свој профил приватним.';
  }

  @override
  String get friendsAppearOffline => 'Прикажи ме као да сам ван мреже';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Пријатељи ће вас увек видети као да сте ван мреже';

  @override
  String get friendsHideNowPlaying => 'Сакриј шта гледам';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Пријатељи ће и даље видети да сте на мрежи, али не и шта гледате';

  @override
  String get friendsHideLastWatched => 'Сакриј последње гледани садржај';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Пријатељи неће видети шта сте последње гледали док сте ван мреже';

  @override
  String get friendsMessageNotifications => 'Обавештења о порукама';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Прикажи банер када вам пријатељ пошаље поруку';

  @override
  String get friendsMuteDuringPlayback => 'Утишај током репродукције';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Без банера са порукама док се репродукује видео или игра';

  @override
  String get friendsSaveFailed => 'Чување подешавања није успело.';

  @override
  String get chatNew => 'Нова порука';

  @override
  String get chatNewSubtitle => 'Започните ћаскање са пријатељем';

  @override
  String get chatNewGroup => 'Нова група';

  @override
  String get chatNewGroupSubtitle => 'Ћаскајте са више пријатеља истовремено';

  @override
  String get chatNone => 'Још нема порука.';

  @override
  String get chatYou => 'Ви';

  @override
  String chatYouSaid(String text) {
    return 'Ви: $text';
  }

  @override
  String get chatPhoto => 'Фотографија';

  @override
  String get chatEmoji => 'Емоџи';

  @override
  String get chatEmojiSearch => 'Претражи емоџије';

  @override
  String get chatNoRecentEmoji => 'Нема недавно коришћених емоџија';

  @override
  String get chatViewPhoto => 'Погледај фотографију';

  @override
  String get chatHint => 'Напишите поруку';

  @override
  String get chatAttach => 'Пошаљи фотографију';

  @override
  String get chatEdited => 'измењено';

  @override
  String get chatSeen => 'Прочитано';

  @override
  String get chatSent => 'Послато';

  @override
  String get chatEditing => 'Уређивање поруке';

  @override
  String get chatMessageOptions => 'Опције поруке';

  @override
  String get chatDeleteBody => 'Избрисати ову поруку за све?';

  @override
  String get chatClear => 'Обриши разговор';

  @override
  String get chatClearBody =>
      'Избрисати све поруке у овом ћаскању за све учеснике?';

  @override
  String get chatGroupInfo => 'Информације о групи';

  @override
  String get chatGroupName => 'Назив групе';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чланова',
      few: '$count члана',
      one: '$count члан',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Власник';

  @override
  String get chatAdmin => 'Администратор';

  @override
  String get chatMakeAdmin => 'Постави за администратора';

  @override
  String get chatRemoveAdmin => 'Уклони администраторска овлашћења';

  @override
  String get chatRemoveMember => 'Уклони из групе';

  @override
  String get chatAddMember => 'Додај људе';

  @override
  String get chatNobodyToAdd => 'Нема више никога за додавање.';

  @override
  String get chatLeave => 'Напусти групу';

  @override
  String get chatLeaveBody =>
      'Напустити ову групу? Неко ће морати поново да вас дода да бисте се вратили.';

  @override
  String get chatCreate => 'Направи групу';

  @override
  String get chatPickMembers => 'Изаберите најмање два пријатеља';

  @override
  String chatNewMessageFrom(String name) {
    return 'Нова порука од корисника $name';
  }

  @override
  String get chatImageTooLarge => 'Слика је већа од 8 МБ.';

  @override
  String get chatImageUnsupported =>
      'Могу се слати само слике у форматима ПНГ (PNG), ЈПЕГ (JPEG), ГИФ (GIF) и ВебП (WebP).';

  @override
  String get embeddedBrowserNotAvailable =>
      'Уграђени прегледач није доступан на овој платформи.';

  @override
  String get adminRestartServerConfirmation =>
      'Да ли сте сигурни да желите да поново покренете сервер?';

  @override
  String get adminShutdownServerConfirmation =>
      'Да ли сте сигурни да желите да искључите сервер? Мораћете ручно поново да га покренете.';

  @override
  String get internal => 'Интерно';

  @override
  String get idle => 'Неактивно';

  @override
  String get os => 'Оперативни систем';

  @override
  String get adminNoUsersFound => 'Није пронађен ниједан корисник';

  @override
  String get adminNoUsersMatchSearch => 'Ниједан корисник не одговара претрази';

  @override
  String get adminNoDevicesFound => 'Није пронађен ниједан уређај';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Ниједан уређај не одговара тренутним филтерима';

  @override
  String get remoteAccess => 'Удаљени приступ';

  @override
  String get localOnly => 'Само локално';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Учитавање аналитике медија није успело';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Обједињена аналитика за све медијатеке.';

  @override
  String get analyticsTopArtists => 'Водећи извођачи';

  @override
  String get analyticsTopAuthors => 'Водећи аутори';

  @override
  String get analyticsTopContributors => 'Водећи сарадници';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count медијатека',
      few: '$count медијатеке',
      one: '$count медијатека',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'За овај избор још нема података о укупном броју индексираних медијских садржаја.';

  @override
  String get analyticsLibraryDetails => 'Детаљи медијатеке';

  @override
  String get analyticsLibraryBreakdown => 'Преглед по медијатекама';

  @override
  String get analyticsNoLibrariesAvailable => 'Нема доступних медијатека.';

  @override
  String get analyticsLibraryShare => 'Удео ставки по библиотеци';

  @override
  String get analyticsTopRating => 'Најчешћа оцена';

  @override
  String get analyticsTypicalRuntime => 'Уобичајено трајање';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% ставки';
  }

  @override
  String get adminServerAdministrationTitle => 'Администрација сервера';

  @override
  String get adminServerPathData => 'Подаци';

  @override
  String get adminServerPathImageCache => 'Кеш слика';

  @override
  String get adminServerPathCache => 'Кеш';

  @override
  String get adminServerPathLogs => 'Дневници';

  @override
  String get adminServerPathMetadata => 'Метаподаци';

  @override
  String get adminServerPathTranscode => 'Транскодирање';

  @override
  String get adminServerPathWeb => 'Веб';

  @override
  String get adminNoServerPathsReturned =>
      'Овај сервер није вратио ниједну путању.';

  @override
  String adminPercentUsed(int percent) {
    return 'Искоришћено: $percent%';
  }

  @override
  String get userActivity => 'Активност корисника';

  @override
  String get systemEvents => 'Системски догађаји';

  @override
  String get needsAttention => 'Захтева пажњу';

  @override
  String get homeVideos => 'Кућни видео-снимци';

  @override
  String get mixedContent => 'Мешовити садржај';

  @override
  String get homeVideosAndPhotos => 'Кућни видео-снимци и фотографије';

  @override
  String get mixedMoviesAndShows => 'Мешовити филмови и серије';

  @override
  String get dolbyVision => 'Долби Вижн (Dolby Vision)';

  @override
  String get noRecordingsFound => 'Нису пронађени снимци';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'У архиви .$extension нису пронађене странице са сликама.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Уграђени приказивач није успео ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Приказивач ЕПУБ-а (EPUB) није успео ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Недостаје локална датотека за читач: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'ХТТП (HTTP) статус $status при отварању података књиге са адресе $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Није доступна ниједна крајња тачка са које се књига може прочитати';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Неподржан формат архиве стрипа: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Додатак за распакивање ЦБР-а (CBR) није доступан на овој платформи.';

  @override
  String get failedToExtractCbrArchive =>
      'Распаковање архиве .cbr није успело.';

  @override
  String get cb7ExtractionUnavailable =>
      'Распаковање ЦБ7-а (CB7) није доступно на овој платформи.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Додатак за распакивање ЦБ7-а (CB7) није доступан на овој платформи.';

  @override
  String get autoHdrSwitching => 'Аутоматско пребацивање ХДР-а (HDR)';

  @override
  String get autoHdrSwitchingDescription =>
      'Аутоматски укључи ХДР за репродукцију ХДР видеа и врати претходни режим приказа по изласку.';

  @override
  String get whenFullscreen => 'Када је приказ преко целог екрана';

  @override
  String get changeArtwork => 'Промени слику';

  @override
  String get missing => 'Недостаје';

  @override
  String get clearAllArtworkButton => 'Обриши све слике?';

  @override
  String get clearAllArtworkWarning =>
      'Да ли сте сигурни да желите да обришете све преузете слике?';

  @override
  String get confirmClear => 'Потврди брисање';

  @override
  String confirmClearMessage(String itemType) {
    return 'Да ли сте сигурни да желите да обришете ову ставку ($itemType)?';
  }

  @override
  String get uploadButton => 'Отпреми?';

  @override
  String get resolutionLabel => 'Резолуција: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Прикажи слике само на језику интерфејса';

  @override
  String get confirmClearAll => 'Потврди брисање свега';

  @override
  String get imageUploadSuccess => 'Слика је успешно отпремљена!';

  @override
  String imageUploadFailed(String error) {
    return 'Отпремање слике није успело: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Постављање слике није успело: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Брисање слике није успело: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Брисање свих слика није успело: $error';
  }

  @override
  String get yes => 'Да';

  @override
  String get posterCategory => 'Плакат';

  @override
  String get backdropsCategory => 'Позадине';

  @override
  String get bannerCategory => 'Банер';

  @override
  String get logoCategory => 'Лого';

  @override
  String get thumbnailCategory => 'Сличица';

  @override
  String get artCategory => 'Илустрација';

  @override
  String get discArtCategory => 'Илустрација диска';

  @override
  String get screenshotCategory => 'Снимак екрана';

  @override
  String get boxCoverCategory => 'Предња страна омота';

  @override
  String get boxRearCoverCategory => 'Задња страна омота';

  @override
  String get menuArtCategory => 'Илустрација менија';

  @override
  String get confirmItemPoster => 'плакат';

  @override
  String get confirmItemBackdrop => 'позадина';

  @override
  String get confirmItemBanner => 'банер';

  @override
  String get confirmItemLogo => 'лого';

  @override
  String get confirmItemThumbnail => 'сличица';

  @override
  String get confirmItemArt => 'илустрација';

  @override
  String get confirmItemDiscArt => 'илустрација диска';

  @override
  String get confirmItemScreenshot => 'снимак екрана';

  @override
  String get confirmItemBoxCover => 'предња страна омота';

  @override
  String get confirmItemBoxRearCover => 'задња страна омота';

  @override
  String get confirmItemMenuArt => 'илустрација менија';

  @override
  String get resolutionAll => 'Све';

  @override
  String get resolutionHigh => 'Висока (1080п и више)';

  @override
  String get resolutionMedium => 'Средња (720п)';

  @override
  String get resolutionLow => 'Ниска (мање од 720п)';

  @override
  String get sources => 'Извори';

  @override
  String get audiobookChapters => 'Поглавља';

  @override
  String get audiobookBookmarks => 'Обележивачи';

  @override
  String get audiobookNotes => 'Белешке';

  @override
  String get audiobookQueue => 'Ред за репродукцију';

  @override
  String get audiobookTimeline => 'Временска линија';

  @override
  String get audiobookTimelineEmpty => 'Временска линија је празна';

  @override
  String get audiobookFocusedTimeline => 'Фокусирана временска линија';

  @override
  String get audiobookFullTimeline => 'Цела временска линија';

  @override
  String get audiobookExportBookmarks => 'Извези обележиваче';

  @override
  String get audiobookExportNotes => 'Извези белешке';

  @override
  String get audiobookExportAll => 'Извези све';

  @override
  String audiobookExportSuccess(String path) {
    return 'Извезено у $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Извоз није успео: $error';
  }

  @override
  String get audiobookLyrics => 'Текст песме';

  @override
  String get audiobookAddBookmark => 'Додај обележивач';

  @override
  String get audiobookAddNote => 'Додај белешку';

  @override
  String get audiobookEditNote => 'Измени белешку';

  @override
  String get audiobookNoteHint => 'Напишите белешку о овом тренутку';

  @override
  String get audiobookSleepTimer => 'Тајмер за спавање';

  @override
  String get audiobookSleepOff => 'Искључено';

  @override
  String get audiobookSleepEndOfChapter => 'На крају поглавља';

  @override
  String get audiobookSleepCustom => 'Прилагођено';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Преостало: $remaining';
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
  String get audiobookPlaybackSpeed => 'Брзина репродукције';

  @override
  String get audiobookRemainingTime => 'Преостало';

  @override
  String get audiobookElapsedTime => 'Протекло';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Назад $seconds с';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Напред $seconds с';
  }

  @override
  String get audiobookPreviousChapter => 'Претходно поглавље';

  @override
  String get audiobookNextChapter => 'Следеће поглавље';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Поглавље $current од $total';
  }

  @override
  String get audiobookNoChapters => 'Нема поглавља';

  @override
  String get audiobookNoBookmarks => 'Још нема обележивача';

  @override
  String get audiobookNoNotes => 'Још нема белешки';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Обележивач је додат на позицији $position';
  }

  @override
  String get audiobookSpeedReset => 'Врати на 1,0×';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '$value×';
  }

  @override
  String get audiobookSave => 'Сачувај';

  @override
  String get audiobookCancel => 'Откажи';

  @override
  String get audiobookDelete => 'Обриши';

  @override
  String get subtitlePreferencesDescription =>
      'Промените режиме титлова, подразумеване језике, изглед и опције приказивања.';

  @override
  String get subtitleRendering => 'Приказ титлова';

  @override
  String get displayOptions => 'Опције приказа';

  @override
  String get releaseDateAscending => 'Датум објављивања (растући редослед)';

  @override
  String get releaseDateDescending => 'Датум објављивања (опадајући редослед)';

  @override
  String get groupContributions => 'Групиши доприносе';

  @override
  String get groupMultipleRoles => 'Групиши више улога';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Упозорење о дозволи уписа у библиотеку';

  @override
  String get libraryWriteAccessHowToFix => 'Како да решите проблем:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Доделите кориснику сервиса Џелифин (нпр. jellyfin или Docker PUID/PGID) дозволе за упис у фасцикле медијске библиотеке на серверу.\n\n2. Или отворите контролну таблу Џелифина → Библиотеке, уредите ову библиотеку и онемогућите опцију „Чувај слике у фасциклама медија“ како би се слике чувале у интерној бази података Џелифина.';

  @override
  String get dismiss => 'Затвори';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Библиотека „$libraryName“ подешена је тако да чува слике непосредно у фасциклама медија (опција „Чувај слике у фасциклама медија“ је укључена). Међутим, Џелифин је проверио приступ за упис и утврдио да нема дозволу за уписивање датотека у овај директоријум:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Изгледа да Џелифин није успео да ажурира слику. Библиотека је подешена тако да чува слике непосредно у фасциклама медија (опција „Чувај слике у фасциклама медија“ је укључена). До ове грешке обично долази када серверски процес Џелифина нема дозволу за уписивање датотека у директоријуме медија.';

  @override
  String get replay => 'Пусти поново';

  @override
  String get fileInformation => 'Информације о датотеци';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Величина: $size  •  Формат: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Датум додавања: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Прикажи све аудио-записе ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Прикажи све титлове ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Провера могућности непосредне репродукције...';

  @override
  String get directPlayCapabilityLabel => 'Могућност непосредне репродукције: ';

  @override
  String get forced => 'Принудни';

  @override
  String get transcodeContainerNotSupported =>
      'Плејер не подржава формат контејнера.';

  @override
  String get transcodeVideoCodecNotSupported => 'Видео-кодек није подржан.';

  @override
  String get transcodeAudioCodecNotSupported => 'Аудио-кодек није подржан.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Формат титлова није подржан (потребно је уграђивање у видео).';

  @override
  String get transcodeAudioProfileNotSupported => 'Аудио-профил није подржан.';

  @override
  String get transcodeVideoProfileNotSupported => 'Видео-профил није подржан.';

  @override
  String get transcodeVideoLevelNotSupported => 'Видео-ниво није подржан.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Овај уређај не подржава видео-резолуцију.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Дубина бита видео-записа није подржана.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Брзина кадрова видео-записа није подржана.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Битска брзина датотеке премашује ограничење стримовања плејера.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Битска брзина видео-записа премашује ограничење стримовања.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Битска брзина аудио-записа премашује ограничење стримовања.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Број аудио-канала није подржан.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Аудио-кодек ($codec) није непосредно подржан.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Савет: Ако ваш аудио-пријемник или звучна трака подржава $codec, укључите прослеђивање звука у аудио-подешавањима.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Број аудио-канала ($channels канала) премашује ограничење плејера.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Савет: Подесите опцију „Максималан број аудио-канала“ или мешање вишеканалног звука у аудио-подешавањима.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Титлови АСС/ССА захтевају транскодирање јер је непосредна репродукција искључена.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Савет: Укључите „Непосредна репродукција АСС/ССА титлова“ у подешавањима репродукције да бисте их пуштали без транскодирања.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'ПГС титлови захтевају транскодирање јер је непосредна репродукција искључена.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Савет: Укључите „Непосредна репродукција ПГС титлова“ у подешавањима репродукције да бисте их пуштали без транскодирања.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Формат титлова ($codec) није непосредно подржан и мора бити уграђен у видео.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Битска брзина датотеке ($fileBitrate) премашује подешено ограничење стримовања ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Брзина протока датотеке ($fileBitrate) премашује ограничење стриминга подешено на серверу ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Савет: Повећајте „Максималну битску брзину“ у подешавањима репродукције да бисте омогућили непосредно стримовање.';

  @override
  String get transcodeResolutionHint =>
      'Савет: Повећајте „Максималну резолуцију“ у подешавањима репродукције да бисте омогућили непосредно стримовање.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Овај екран не подржава динамички опсег видео-сигнала (нпр. Долби вижн / ХДР).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Непосредна репродукција побољшавајућег слоја профила 7 Долби вижна је онемогућена.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Савет: Ако ваш екран то подржава, укључите „Непосредна репродукција профила 7 Долби вижна“ у подешавањима репродукције.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Према корисничким подешавањима, за резервни режим Долби вижна даје се предност транскодирању.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Савет: Подесите „Резервни режим Долби вижна“ на „Репродукуј као ХДР10“ у подешавањима репродукције да бисте избегли транскодирање.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Повезани екран не пријављује подршку за ХДР или Долби вижн.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Повезани екран не подржава ХДР10, који је неопходан за резервни режим Долби вижна.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Фреквенција одабирања звука није подржана.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Дубина бита звука није подржана.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Број референтних видео-кадрова премашује ограничења плејера.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Анаморфни видео-запис није подржан.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Преплетени видео-запис није подржан.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Секундарни аудио-ток захтева транскодирање.';

  @override
  String get transcodeDirectPlayError =>
      'Непосредна репродукција овог медијског формата није подржана.';

  @override
  String get sortServerOrder => 'Редослед сервера';

  @override
  String get sortAlphabetical => 'Азбучни редослед';

  @override
  String get sortReleaseAscending => 'Редослед објављивања (растући)';

  @override
  String get sortReleaseDescending => 'Редослед објављивања (опадајући)';

  @override
  String get sortCustomDragDrop => 'Прилагођено (превлачење и отпуштање)';

  @override
  String sortCurrent(String option) {
    return 'Сортирање: $option';
  }

  @override
  String get playlistSortOptions => 'Опције сортирања листе за репродукцију';

  @override
  String playlistSortPill(String sort) {
    return 'Сортирање: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Филтер: $filter';
  }

  @override
  String get resetSort => 'Поништи сортирање';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Поново гледај сезону $season, епизоду $episode';
  }

  @override
  String get rewatchPlaylist => 'Поново гледај листу за репродукцију';

  @override
  String get noSubtitlesFound => 'Нису пронађени титлови.';

  @override
  String get adminControls => 'Администраторске контроле';

  @override
  String get impellerRendering => 'Механизам за приказивање (Импелер)';

  @override
  String get impellerRenderingSubtitle =>
      'Импелер је савремени Флатеров ГПУ рендерер који обезбеђује глаткије анимације и мање застајања. На неким ТВ-кутијама и старијим графичким процесорима може изазвати грешке у приказу или црну слику; искључите га ако наиђете на такве проблеме. Аутоматски режим бира најприкладније подразумевано подешавање за ваш уређај. Поново покрените Мунфин да би промене ступиле на снагу.';

  @override
  String get impellerAuto => 'Аутоматски';

  @override
  String get impellerOn => 'Укључено';

  @override
  String get impellerOff => 'Искључено';

  @override
  String get impellerRestartTitle => 'Потребно је поновно покретање';

  @override
  String get impellerRestartMessage =>
      'Мунфин треба поново покренути да би се променио механизам за приказивање. Затворите апликацију сада, па је поново отворите да би промена ступила на снагу.';

  @override
  String get impellerCloseNow => 'Затвори апликацију сада';

  @override
  String get adminRefreshLibrary => 'Освежи библиотеку';

  @override
  String get adminRefreshAllLibraries => 'Освежи све библиотеке';

  @override
  String get adminRepoSortDateOldest => 'Датум додавања (од најстаријег)';

  @override
  String get adminRepoSortDateNewest => 'Датум додавања (од најновијег)';

  @override
  String get adminRepoSortNameAsc => 'Азбучни редослед (А–Ш)';

  @override
  String get adminRepoSortNameDesc => 'Азбучни редослед (Ш–А)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Учитавање аналитике сервера... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Према извору';

  @override
  String get imdbTop250Movies => 'ИМДб 250 најбољих филмова';

  @override
  String get imdbTop250TvShows => 'ИМДб 250 најбољих ТВ серија';

  @override
  String get imdbMostPopularMovies => 'ИМДб најпопуларнији филмови';

  @override
  String get imdbMostPopularTvShows => 'ИМДб најпопуларније ТВ серије';

  @override
  String get imdbLowestRatedMovies => 'ИМДб најслабије оцењени филмови';

  @override
  String get imdbTopEnglishMovies =>
      'ИМДб најбоље оцењени филмови на енглеском језику';

  @override
  String get addToWatchlist => 'Додај на листу за гледање';

  @override
  String get removeFromWatchlist => 'Уклони са листе за гледање';

  @override
  String get watchlistUpdateFailed => 'Ажурирање листе за гледање није успело';

  @override
  String get adminSearchParameters => 'Параметри претраге';

  @override
  String get adminCurrentMetadata => 'Тренутни метаподаци';

  @override
  String get adminLabelYear => 'Година';

  @override
  String get adminReplaceImages => 'Замени постојеће слике';

  @override
  String get adminBackToSearch => 'Назад на критеријуме претраге';

  @override
  String get grouping => 'Груписање';

  @override
  String get groupByType => 'Групиши по типу';

  @override
  String get playlistTypes => 'Типови плејлиста';

  @override
  String get playlistTypeVideo => 'Видео';

  @override
  String get playlistTypeMusicVideo => 'Музички спот';

  @override
  String get playlistTypeAudio => 'Аудио (музика)';

  @override
  String get playlistTypeAudiobook => 'Аудио-књига';

  @override
  String get playlistTypeBook => 'Књига';

  @override
  String get playlistTypePhoto => 'Фотографија';

  @override
  String get playlistTypeMixed => 'Мешовито';

  @override
  String get videoPlaylistsSection => 'Видео-плејлисте';

  @override
  String get musicVideoPlaylistsSection => 'Плејлисте музичких спотова';

  @override
  String get audioPlaylistsSection => 'Аудио-плејлисте';

  @override
  String get audiobookPlaylistsSection => 'Плејлисте аудио-књига';

  @override
  String get bookPlaylistsSection => 'Плејлисте књига';

  @override
  String get photoPlaylistsSection => 'Фото-плејлисте';

  @override
  String get mixedPlaylistsSection => 'Мешовите плејлисте';

  @override
  String get currentTime => 'Тренутно време';

  @override
  String get playbackTimeDisplay => 'Време на траци напретка';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Изаберите које се ознаке времена приказују око траке напретка репродукције.';

  @override
  String get playbackTimeTotal => 'Укупно трајање';

  @override
  String get playbackTimeRemaining => 'Преостало време';

  @override
  String get playbackTimeEndsAt => 'Завршава се у';

  @override
  String get playbackTimeElapsed => 'Протекло време';

  @override
  String get playbackTimeVideoSection => 'Видео-плејер';

  @override
  String get playbackTimeMusicSection => 'Музички плејер';

  @override
  String get playbackTimeSlotDescription =>
      'Изаберите шта ће се овде приказивати или сакријте приказ.';

  @override
  String get playbackTimeAboveBarLeft => 'Изнад траке, лево';

  @override
  String get playbackTimeAboveBarCenter => 'Изнад траке, у средини';

  @override
  String get playbackTimeAboveBarRight => 'Изнад траке, десно';

  @override
  String get playbackTimeBelowBarLeft => 'Испод траке, лево';

  @override
  String get playbackTimeBelowBarCenter => 'Испод траке, у средини';

  @override
  String get playbackTimeBelowBarRight => 'Испод траке, десно';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Изаберите шта се приказује са десне стране траке напретка музике.';

  @override
  String get groupByTitle => 'Групиши по';

  @override
  String get groupByDecade => 'Деценија (година)';

  @override
  String get groupByParentalRating => 'Родитељска оцена';

  @override
  String get groupByStudio => 'Студио';

  @override
  String get showAlphabeticalFilters => 'Прикажи абецеду';

  @override
  String get libraryFolderView => 'Приказ по фасциклама';

  @override
  String get personalRatingStyle => 'Стил личне оцене';

  @override
  String get personalRatingThumbs => 'Свиђа ми се / не свиђа ми се';

  @override
  String get personalRatingStars => '5 звездица';

  @override
  String get personalRatingNumeric => 'Нумеричка оцена од 10';

  @override
  String get personalRatingIntervals => 'Интервали оцењивања';

  @override
  String get personalRatingIntervalWhole => 'Цео број (1)';

  @override
  String get personalRatingIntervalHalf => 'Половина (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Четвртина (0,25)';

  @override
  String get rate => 'Оцени';

  @override
  String get like => 'Свиђа ми се';

  @override
  String get dislike => 'Не свиђа ми се';

  @override
  String get personalRatingClear => 'Уклони оцену';

  @override
  String get personalRatingRated => 'Оцењено';

  @override
  String get personalRatingMine => 'Моја оцена';

  @override
  String get personalRatingSaveFailed => 'Чување оцене није успело';

  @override
  String get increase => 'Повећај';

  @override
  String get decrease => 'Смањи';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Започето';

  @override
  String get filterUnreleased => 'Још није објављено';

  @override
  String get filterTrailers => 'Трејлери';

  @override
  String get filterExtras => 'Додатни садржаји';

  @override
  String get filterThemeSongs => 'Уводне песме';

  @override
  String get filterThemeVideos => 'Уводни видео-садржаји';

  @override
  String get source => 'Извор';

  @override
  String get years => 'Године';

  @override
  String get audioLanguage => 'Језик аудио-записа';

  @override
  String get subtitleLanguage => 'Језик титлова';

  @override
  String get clearFilters => 'Обриши филтере';

  @override
  String get seerrShortcutsRow => 'Прегледање услуге Сер (Seerr)';

  @override
  String get seerrReleased => 'Датум објављивања';

  @override
  String get seerrMinRating => 'Најнижа оцена';

  @override
  String get seerrMinVotes => 'Најмањи број гласова';

  @override
  String get seerrOriginalLanguage => 'Изворни језик';

  @override
  String get seerrRuntime => 'Трајање';

  @override
  String get seerrStatusReturning => 'Наставља се';

  @override
  String get seerrStatusPlanned => 'Планирано';

  @override
  String get seerrStatusInProduction => 'У продукцији';

  @override
  String get seerrStatusCanceled => 'Отказано';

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
  String get subtitleHdrSeparate => 'Посебан стил за ХДР (HDR)';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Бела боја је у ХДР-у (HDR) знатно светлија него у СДР-у (SDR), па ће тамнији стил овде смањити одсјај';

  @override
  String get subtitleBold => 'Подебљан текст';

  @override
  String get subtitleStrokeWidth => 'Дебљина обриса текста';

  @override
  String get subtitleFont => 'Фонт';

  @override
  String get subtitleFontDescription =>
      'Фонтови се преузимају са сервиса Google Fonts при првом одабиру';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Преузимање фонта $font није успело';
  }

  @override
  String get subtitleShadow => 'Сенка текста';

  @override
  String get subtitleShadowIntensity => 'Јачина сенке';

  @override
  String get subtitleShadowOffset => 'Померај сенке';

  @override
  String get subtitleShadowBlur => 'Замућење сенке';

  @override
  String get scrollSensitivity => 'Осетљивост померања';

  @override
  String get scrollSensitivitySubtitle =>
      'Колико далеко се помери садржај једним зарезом точкића миша';

  @override
  String get mediaDetailsAndSpoilers => 'Детаљи о медијима и спојлери';

  @override
  String get openTrailersExternally => 'Отварај трејлере у спољној апликацији';

  @override
  String get openTrailersExternallySubtitle =>
      'Трејлери се отварају у апликацији Јутјуб (YouTube) или прегледачу, уместо у уграђеном плејеру';

  @override
  String get hideDetailsMediaDescription =>
      'Сакриј опис медија на страници са детаљима';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Сакриј описни текст филма или епизоде.';

  @override
  String get toggleMediaDescriptionVisibility => 'Приказ описа садржаја';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Сакриј описе садржаја на различитим страницама са детаљима.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Видљивост описа садржаја';

  @override
  String get hideMediaDescriptionMovie => 'Странице филмова';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Сакриј описе на страницама са детаљима филмова';

  @override
  String get hideMediaDescriptionShow => 'Странице серија';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Сакриј описе на страницама са детаљима ТВ серија';

  @override
  String get hideMediaDescriptionSeason => 'Странице сезона';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Сакриј описе на страницама са детаљима сезона';

  @override
  String get hideMediaDescriptionEpisode => 'Странице епизода';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Сакриј описе на страницама са детаљима епизода, листама епизода сезоне и у панелу плејера';

  @override
  String get hideMediaDescriptionBoxSet => 'Странице колекција';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Сакриј описе на страницама колекција и комплета';

  @override
  String get detailUseSeriesThumbnails =>
      'Користи сличице серије на страници са детаљима';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Замени све сличице на класичној страници са детаљима сличицом серије';

  @override
  String get minimalistEpisodeDetails => 'Минималистички детаљи епизода';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Прикажи опис, трајање и напредак сваке епизоде на картицама епизода у минималистичком стилу.';

  @override
  String get hideHomeMediaDescription =>
      'Сакриј опис медија на почетном екрану';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Сакриј описни текст филма или епизоде.';

  @override
  String get hideHomeWatchProgress => 'Сакриј напредак гледања';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Сакриј траку напретка на постерима започетих наслова.';

  @override
  String get hideHomeUnwatchedCount => 'Сакриј број неодгледаних';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Сакриј значку са бројем преосталих епизода.';

  @override
  String get continueWatchingAndNextUpHeader => 'Настави гледање и следеће';

  @override
  String get setupSkip => 'Прескочи подешавање';

  @override
  String get setupNavbarQuestion => 'Где желите да се налази навигација?';

  @override
  String get setupMediaBarQuestion =>
      'Како желите да изгледа врх почетног екрана?';

  @override
  String get setupHomeRowsQuestion => 'Како желите да изгледају редови?';

  @override
  String get setupDetailQuestion =>
      'Како желите да изгледа филм или серија када га отворите?';

  @override
  String get setupTourQuestion =>
      'Све је спремно. Погледајте шта вас још чека.';

  @override
  String get setupPlaybackLanguages => 'Језици репродукције';

  @override
  String get setupOptional => 'Опционо';

  @override
  String get setupStyleClassic => 'Класични';

  @override
  String get setupStyleModern => 'Модерни';

  @override
  String get setupRowsClassicHint =>
      'Компактан приказ. Више редова истовремено на екрану.';

  @override
  String get setupRowsModernHint => 'Веће картице са насловима испод.';

  @override
  String get setupRowsCarouselHint =>
      'Постери са великим панелом за детаље испод.';

  @override
  String get setupDetailClassicHint => 'Сав садржај поређан у једном низу.';

  @override
  String get setupDetailModernHint =>
      'Кинематографски приказ, са картицама за глумце и додатне садржаје.';

  @override
  String get setupStyleSpotlight => 'У центру пажње';

  @override
  String get setupDetailSpotlightHint =>
      'У првом плану је главни садржај, уз искачуће картице за глумце и додатне садржаје.';

  @override
  String get setupStyleNouveau => 'Ново';

  @override
  String get setupDetailNouveauHint =>
      'Преко целог екрана, са одељцима поређаним један испод другог уместо картица.';

  @override
  String get setupStyleMinimalist => 'Минималистички';

  @override
  String get setupDetailMinimalistHint =>
      'Илустрација, једно дугме за репродукцију и епизоде.';

  @override
  String get setupStyleStage => 'Сцена';

  @override
  String get setupDetailStageHint =>
      'Постер у првом плану, дугме за репродукцију испод њега и детаљи поред њега.';

  @override
  String get setupStylePremiere => 'Премијера';

  @override
  String get setupDetailPremiereHint =>
      'Наслов на средини позадинске слике преко целог екрана, а све остало ниже на страници.';

  @override
  String get setupStyleQuickLook => 'Брзи преглед';

  @override
  String get setupDetailQuickLookHint =>
      'Панел преко тренутног екрана са опцијом за пуштање и основним подацима, док је пуна страница на један притисак.';

  @override
  String get setupStyleFrost => 'Мраз';

  @override
  String get setupDetailFrostHint =>
      'Наслов у стакленом оквиру преко замућене слике, са картицама испод дугмади.';

  @override
  String get setupStyleMarquee => 'Биоскопска табла';

  @override
  String get setupDetailMarqueeHint =>
      'Осветљени језичци изнад наслова, улазница за репродукцију и сваки део странице у посебном језичку.';

  @override
  String get marqueeNowShowing => 'На репертоару';

  @override
  String get marqueeDirectorsWriters => 'Редитељи и сценаристи';

  @override
  String get marqueePartOf => 'Део колекције';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'Е$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'Е$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Директна репродукција на овом уређају';

  @override
  String get marqueeEpisodeDetails => 'Детаљи епизоде';

  @override
  String get marqueeOpenSeason => 'Отвори сезону';

  @override
  String get marqueeNowReading => 'Тренутно се чита';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, књига $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Поглавље $number од $count';
  }

  @override
  String get marqueePerson => 'Особа';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У $count наслова',
      few: 'У $count наслова',
      one: 'У $count наслову',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Ускоро';

  @override
  String get marqueeNotInLibrary => 'Није у твојој библиотеци';

  @override
  String marqueeRequestedOn(String date) {
    return 'Затражено $date';
  }

  @override
  String get marqueeArtist => 'Извођач';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ставки',
      few: '$count ставке',
      one: '$count ставка',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count филмова',
      few: '$count филма',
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
    return '$count у твојој библиотеци';
  }

  @override
  String get marqueeDirectPlayNo => 'Транскодира се на овом уређају';

  @override
  String get setupNavbarStyleQuestion => 'Како желите да изгледа доња трака?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Како треба да изгледа горња трака?';

  @override
  String get setupSidebarStyleQuestion => 'Како треба да изгледа бочна трака?';

  @override
  String get setupNavbarStyleDockHint =>
      'Плутајућа трака у облику пилуле, са натписом испод сваке картице.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Претрага има засебно дугме, а трака се смањује док померате садржај.';

  @override
  String get setupNavbarStyleStripHint => 'Трака целом ширином дуж доње ивице.';

  @override
  String get setupPickALook => 'Изаберите изглед';

  @override
  String get setupTourMoreHeader => 'Још много тога вас чека у подешавањима';

  @override
  String get setupTourBulletRequests => 'Захтеви преко услуге Сер (Seerr)';

  @override
  String get setupTourBulletThemes => 'Прилагођене теме';

  @override
  String get setupTourBulletDownloads => 'Преузимање за гледање ван мреже';

  @override
  String get setupTourBulletMore => 'И још много тога';

  @override
  String setupStepOf(int current, int total) {
    return 'Корак $current од $total';
  }

  @override
  String get setupCurrent => 'Тренутно';

  @override
  String get setupMoonbaseTitle => 'Додај Moonbase на свој сервер';

  @override
  String get setupMoonbaseHint =>
      'Бесплатан додатак за сервер који откључава додатне могућности апликације Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase је бесплатан и ради на твом серверу. Уз њега, Moonfin добија:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Само администратор сервера може да га инсталира. Пошаљи му овај линк.';

  @override
  String get setupMoonbaseManualSteps =>
      'Инсталација захтева неколико корака на серверу. Сви кораци су на овом линку.';

  @override
  String get setupMoonbaseInstalling => 'Инсталирање додатка Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase је инсталиран. Укључиће се након поновног покретања сервера, што ће прекинути све што се тренутно репродукује.';

  @override
  String get setupMoonbaseRestarting =>
      'Сервер се поново покреће. Moonbase се укључује чим поново буде доступан.';

  @override
  String get moonbaseFeatureSync =>
      'Синхронизација подешавања на свим уређајима';

  @override
  String get moonbaseFeatureRatings => 'Додатне оцене и TMDB рецензије';

  @override
  String get moonbaseFeatureRows =>
      'Прилагођени редови са твојих омиљених листа';

  @override
  String get moonbaseFeatureGames =>
      'Ретро игре са синхронизацијом сачуваних позиција';

  @override
  String get moonbaseFeatureCalendar => 'Календар предстојећих наслова';

  @override
  String get moonbaseFeatureCollections =>
      'Сопствени редослед за сваку колекцију';

  @override
  String get moonbaseFeatureMessages => 'Поруке администратора сервера';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Инсталација додатка Moonbase није успела. $error';
  }

  @override
  String get setupTvHint =>
      'Горе и доле за преглед · OK за избор · Назад двапут за прескакање';

  @override
  String get setupNavbarTopHint => 'Картице на врху екрана.';

  @override
  String get setupNavbarLeftHint => 'Уска трака са иконицама дуж леве стране.';

  @override
  String get setupNavbarBottomHint =>
      'Картице дуж доње ивице, на дохват палца.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Велика позадинска слика преко које су приказани наслов, детаљи и опис.';

  @override
  String get setupMediaBarMakdHint =>
      'Велика позадинска слика са истакнутим логотипом наслова.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Наслови поређани као хрбати књига, док је истакнути окренут предњом страном.';

  @override
  String get setupMediaBarGalleryHint =>
      'Истакнути наслов је проширен, а неколико следећих поређано је поред њега.';

  @override
  String get setupMediaBarBannerHint =>
      'Нижи банер изнад редова, па их више стаје на екран.';

  @override
  String get setupMediaBarAyaHint =>
      'Слика у првом плану у уоквиреном панелу, са редовима одмах испод.';

  @override
  String get setupMediaBarOffHint =>
      'Без истакнутог дела. Почетна се отвара право на редове.';

  @override
  String get runSetupAgain => 'Поново покрени подешавање';

  @override
  String get serverMessages => 'Поруке';

  @override
  String get serverMessagesEmpty => 'Још увек нема порука са вашег сервера';

  @override
  String get serverMessagesMarkAllRead => 'Означи све као прочитано';

  @override
  String get serverMessagesShowButton => 'Прикажи дугме за поруке';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Додаје у мени дугме за поруке које шаље администратор вашег сервера';

  @override
  String get showBookDiscoverTab =>
      'Прикажи откривање садржаја у библиотеци књига';

  @override
  String get showBookDiscoverTabDescription =>
      'Прегледајте наслове са сервиса Опен лајбрари (Open Library) и ЛибриВокс (LibriVox) у библиотекама књига и аудио-књига';

  @override
  String get bookFoldersAsSeries => 'Третирај фасцикле књига као серијале';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Третирај фасцикле са књигама као серије уместо да се ослањаш на метаподатке појединачних књига';

  @override
  String get autoDownloadNewEpisodes => 'Аутоматски преузимај нове епизоде';

  @override
  String get autoDownloadStop => 'Заустави аутоматско преузимање';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Преузима нове епизоде, највише $count непрегледаних одједном',
      one: 'Преузима нове епизоде, највише 1 непрегледану одједном',
      zero: 'Преузима сваку нову епизоду',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Укључено • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Транскодирани квалитети преузимају се само док је Мунфин (Moonfin) отворен. Оригинални квалитет се преузима и у позадини.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Транскодирана преузимања не могу да се наставе након прекида, већ почињу испочетка. Преузимање у оригиналном квалитету може да се настави.';

  @override
  String get autoDownloadForegroundOnly =>
      'Преузима се само док је Мунфин (Moonfin) отворен';

  @override
  String get autoDownloadQualityTitle => 'Квалитет аутоматског преузимања';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Аутоматско преузимање је укључено за $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Аутоматско преузимање је заустављено за $title';
  }

  @override
  String get smartDownloadsSection => 'Паметна преузимања';

  @override
  String get smartDownloadsEnable => 'Преузимај следеће епизоде';

  @override
  String get smartDownloadsEnableDescription =>
      'Када одгледаш епизоду на било ком уређају, Moonfin преузима следеће. Епизоде које преузме бришу се након што их одгледаш.';

  @override
  String get smartDownloadsKeepReady => 'Епизоде које остају преузете';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Следећих $count епизода остаје преузето',
      few: 'Следеће $count епизоде остају преузете',
      one: 'Следећа $count епизода остаје преузета',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Већ преузете епизоде остају на уређају. Нови број важи за будућа преузимања.';

  @override
  String get autoDownloadSection => 'Аутоматска преузимања';

  @override
  String get autoDownloadEnable => 'Укључи аутоматска преузимања';

  @override
  String get autoDownloadEnableSubtitle =>
      'Преузима нове епизоде серија које пратите. Постојеће епизоде и даље можете да преузимате ручно.';

  @override
  String get autoDownloadKeepUnwatched => 'Задржи непрегледане епизоде';

  @override
  String get autoDownloadKeepAll => 'Све';

  @override
  String get autoDownloadDelete => 'Обриши преузете епизоде';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Када уклонити епизоде преузете за серије које пратиш, након што их одгледаш';

  @override
  String get removeWatchedDownloads => 'Уклони одгледана преузимања';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Када уклонити епизоде и филмове које лично преузмеш. Уклањају се само они које одгледаш након укључивања ове опције';

  @override
  String get removeWatchedAsk => 'Питај ме';

  @override
  String get deleteFinishedDownloadTitle => 'Обрисати ово преузимање?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Наслов $title је одгледан. Обриши преузимање да ослободиш простор или га задржи да те више не питамо.';
  }

  @override
  String get notNow => 'Не сада';

  @override
  String get keepDownloaded => 'Задржи преузето';

  @override
  String get keepDownloadedSubtitle =>
      'Никада не уклањај ово аутоматски након гледања';

  @override
  String get autoDownloadDeleteNever => 'Никада';

  @override
  String get autoDownloadDeleteImmediately => 'Одмах након гледања';

  @override
  String get autoDownloadDeleteAfterDay => '1 дан након гледања';

  @override
  String get autoDownloadDeleteAfterWeek => '1 недеља након гледања';

  @override
  String get autoDownloadBackgroundRefresh => 'Проверавај у позадини';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Дозволи систему да повремено проверава има ли нових епизода док је Мунфин (Moonfin) затворен';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Освежавање апликације у позадини је онемогућено за Мунфин (Moonfin). Омогућите га у подешавањима иОС-а (iOS).';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Употреба Мунфина (Moonfin) у позадини ограничена је у подешавањима Андроида (Android).';

  @override
  String get autoDownloadCheckNow => 'Провери сада';

  @override
  String get autoDownloadChecking => 'Провера у току...';

  @override
  String get autoDownloadNeverChecked => 'Још није проверено';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued епизода је стављено у ред',
      one: '1 епизода је стављена у ред',
      zero: 'ништа ново',
    );
    return 'Последња провера $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Последња провера $when није успела: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Серије које пратите';

  @override
  String get autoDownloadNoSubscriptions =>
      'Отворите серију и у менију за преузимање изаберите „Аутоматски преузимај нове епизоде“';

  @override
  String get autoDownloadRemove => 'Престани да пратиш';

  @override
  String get autoDownloadStorageFull => 'Нема довољно простора за складиштење';

  @override
  String get autoDownloadWaitingForWifi => 'Чека се вај-фај (WiFi)';

  @override
  String get downloadNotificationRunning => 'Преузимање у току';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Преузимање у току ($done/$total)';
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
      other: 'Преузимања су завршена',
      one: 'Преузимање је завршено',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name је сачувано за коришћење ван мреже';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ставки је сачувано за коришћење ван мреже',
      one: '1 ставка је сачувана за коришћење ван мреже',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епизода',
      one: '1 епизода',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Преузимање није успело';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Даљинска порука';

  @override
  String get serverMessagesNotificationReceived => 'Порука је примљена';

  @override
  String get downloadStorageLimitReached =>
      'Достигнуто је ограничење простора за складиштење. Ослободите простор или повећајте ограничење.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Нема довољно простора за складиштење: потребно је $needed, доступно је $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Нема довољно простора за нове епизоде';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епизода чека да се ослободи простор.',
      one: '$name захтева $size.',
    );
    return '$_temp0 Ослободите простор или повећајте ограничење преузимања.';
  }

  @override
  String get pageTransitions => 'Прелази између страница';

  @override
  String get pageTransitionsSubtitle =>
      'Подешава трајање постепеног ишчезавања при преласку са странице на страницу';

  @override
  String get navigationSpeed => 'Брзина навигације';

  @override
  String get navigationSpeedSubtitle =>
      'Подешава брзину кретања показивача фокуса између ставки и редова';

  @override
  String get modernCardsTransitionSpeed => 'Брзина прелаза модерних картица';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Подешава брзину анимације при проширивању модерних картица у фокусу';

  @override
  String get animationSpeedExtraSlow => 'Изузетно споро';

  @override
  String get animationSpeedSlow => 'Споро';

  @override
  String get animationSpeedMedium => 'Средње';

  @override
  String get animationSpeedFast => 'Брзо';

  @override
  String get animationSpeedOff => 'Искључено';

  @override
  String get pageTransitionFadeNone => 'Без постепеног ишчезавања';

  @override
  String get pageTransitionFadeShort => 'Кратко постепено ишчезавање';

  @override
  String get pageTransitionFadeMedium => 'Средње постепено ишчезавање';

  @override
  String get pageTransitionFadeLong => 'Дуго постепено ишчезавање';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Осетљивост додирне површине на превлачење';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Колико се далеко помери фокус при сваком превлачењу по додирној површини даљинског управљача Сири (Siri)';

  @override
  String get appleTvHomeScreen => 'Почетни екран Епл ТВ-а (Apple TV)';

  @override
  String get topShelf => 'Горња полица';

  @override
  String get topShelfDescription =>
      'Садржај који се приказује изнад иконе Мунфина (Moonfin) на почетном екрану Епл ТВ-а (Apple TV) када је изабрана. Ово подешавање важи само за овај уређај.';

  @override
  String get topShelfLatestMedia => 'Најновији садржаји';

  @override
  String get topShelfAppBanner => 'Банер Мунфина (Moonfin)';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Не прекривај видео динамичким острвом';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'У пејзажном положају кућиште камере прекрива једну ивицу екрана. Ова опција помера слику тако да је кућиште не прекрива; то има утицаја само на видео-записе довољно широке да допиру до те ивице.';

  @override
  String get bottomNavbarStyle => 'Стил доње траке';

  @override
  String get bottomNavbarStyleDock => 'Док';

  @override
  String get bottomNavbarStyleSplit => 'Подељено';

  @override
  String get bottomNavbarStyleStrip => 'Трака';

  @override
  String get bottomNavbarTabs => 'Картице доње траке';

  @override
  String get bottomNavbarTabsDescription =>
      'Закачите до 3 картице између одељака „Почетна“ и „Ви“. Све остало је у чворишту доње траке.';

  @override
  String get bottomNavbarTabsAutomatic => 'Аутоматски';

  @override
  String get bottomNavbarTabsPinned => 'Закачено';

  @override
  String get bottomNavbarTabsAvailable => 'Доступно';

  @override
  String get bottomNavbarTabsReset => 'Врати на аутоматски избор';

  @override
  String get bottomNavbarTabsLimit =>
      'Можете закачити највише 3 картице. Уклоните једну да бисте закачили другу.';

  @override
  String get bottomNavbarTabTurnedOff => 'Искључено у одељку „Дугмад“';

  @override
  String get bottomNavbarSplitSearchNote =>
      'У стилу „Подељено“, претрага увек има засебно дугме.';

  @override
  String get bottomNavbarButtonsNote =>
      'Овде одређујете шта се приказује у чворишту доње траке и које картице можете да закачите на доњу траку. Картице које су већ на траци нису наведене овде.';

  @override
  String get navYou => 'Ви';

  @override
  String get cinemaSkipPrerolls => 'Дугме за прескакање у биоскопском режиму';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Прикажи дугме „Прескочи“ током трејлера, реклама и других уводних клипова у биоскопском режиму.';

  @override
  String get detailsPage => 'Страница са детаљима';

  @override
  String get storageAndDownloads => 'Складиште и преузимања';

  @override
  String get integrations => 'Интеграције';

  @override
  String get settingsSync => 'Синхронизација подешавања';

  @override
  String get settingsSyncSubtitle =>
      'Синхронизација додатка Moonbase и профили прилагођавања';

  @override
  String get navigationBar => 'Навигациона трака';

  @override
  String get homeRows => 'Редови';

  @override
  String get arrangeRows => 'Распореди редове';

  @override
  String get arrangeRowsSubtitle =>
      'Укључуј и искључуј редове и померај их тастерима лево и десно';

  @override
  String get homeRowsSubtitle =>
      'Укључи или искључи редове и промени им редослед';

  @override
  String get rowOptions => 'Опције редова';

  @override
  String get rowOptionsSubtitle => 'Сортирање и садржај за сваки ред';

  @override
  String get imageTypePerRow => 'Тип слике по реду';

  @override
  String get externalSources => 'Спољни извори';

  @override
  String get qualityAndDecoding => 'Квалитет и декодирање';

  @override
  String get qualityAndDecodingSubtitle =>
      'Брзина протока, резолуција, декодирање, HDR и Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Прескакање и аутоматска репродукција';

  @override
  String get advancedPlayback => 'Напредна репродукција';

  @override
  String get advancedPlaybackSubtitle =>
      'Усмеравање плејера, спољни плејери и mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'Отвори у спољном плејеру';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Транскодирање стрима: висок квалитет (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Транскодирање стрима: средњи квалитет (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Транскодирање стрима: низак квалитет (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Пријава, PIN код, дечји режим, родитељски надзор и синхронизација подешавања';

  @override
  String get settingsGeneralSubtitle => 'Језик, сат, унос и перформансе';

  @override
  String get settingsAppearanceSubtitle =>
      'Навигација, почетни екран, библиотеке, страница детаља и теме';

  @override
  String get settingsHomeScreenSubtitle =>
      'Редови, медијска трака, изглед и спољни извори';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Видљивост, редослед и странице библиотека';

  @override
  String get settingsDetailsPageSubtitle =>
      'Распоред, дугмад, одељци, оцене и тематска музика';

  @override
  String get settingsPlaybackSubtitle =>
      'Плејер, квалитет, звук, титлови, прескакање и заједничко гледање';

  @override
  String get settingsStorageSubtitle =>
      'Преузимања, локација складишта и кеш слика';

  @override
  String get settingsServicesSubtitle => 'Seerr и значке достигнућа';

  @override
  String get settingsSignInSection => 'Пријава';

  @override
  String get settingsFamilySection => 'Породица';

  @override
  String get settingsServersSection => 'Сервери';

  @override
  String get settingsLanguageSection => 'Језик';

  @override
  String get settingsInputSection => 'Унос';

  @override
  String get settingsMotionSection => 'Покрети';

  @override
  String get settingsContentsSection => 'Садржај';

  @override
  String get settingsLooksSection => 'Изглед';

  @override
  String get settingsAudioAndSubtitlesSection => 'Звук и титлови';

  @override
  String get settingsSkippingAndQueueSection => 'Прескакање и ред репродукције';

  @override
  String get settingsWatchTogetherSection =>
      'Синхронизовано гледање је омогућено';

  @override
  String get settingsAdvancedSection => 'Напредно';

  @override
  String get settingsDecodingAndRenderingSection => 'Декодирање и рендеровање';

  @override
  String get settingsAudioStreamSection => 'Аудио стрим';

  @override
  String get settingsAudioOutputSection => 'Аудио излаз';

  @override
  String get settingsPassthroughSettingsSection =>
      'Подешавања директног пролаза';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Seerr редови на почетној страни';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Сачувани прилагођени редови на почетној страни';

  @override
  String get settingsRewatchSection => 'Поновно гледање';

  @override
  String get favoritesSwitchViewSection => 'Промени приказ';

  @override
  String get playerSettingsSubtitle =>
      'Контроле, премотавање, дугмад плејера и сличице сцена';

  @override
  String get siloPasswordChangeTitle => 'Изабери нову лозинку';

  @override
  String get siloPasswordChangeMessage =>
      'Овај налог има привремену лозинку. Изабери нову да завршиш пријаву.';

  @override
  String get siloPasswordChangeNew => 'Нова лозинка';

  @override
  String get siloPasswordChangeConfirm => 'Потврди нову лозинку';

  @override
  String get siloPasswordChangeSubmit => 'Промени лозинку';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Користи најмање $count знакова',
      few: 'Користи најмање $count знака',
      one: 'Користи најмање $count знак',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Та лозинка је предугачка';

  @override
  String get siloPasswordChangeMismatch => 'Лозинке се не подударају';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Изабери лозинку различиту од привремене';

  @override
  String get siloPasswordChangeFailed =>
      'Промена лозинке није успела. Покушај поново.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Овај налог има привремену лозинку, а овај сервер не дозвољава њену промену овде. Промени је у веб-апликацији Silo, па се поново пријави.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Лозинка је промењена. Пријави се новом лозинком.';

  @override
  String get siloServerRowSubtitle => 'Са твог сервера';

  @override
  String get playlistSortReleaseDate => 'Датум изласка';

  @override
  String get playlistSortCriticRating => 'Оцена критике';

  @override
  String get playlistSortRuntime => 'Рунтиме';

  @override
  String get playlistSortLastPlayed => 'Последње пуштено';

  @override
  String get playlistSortPlayCount => 'Број репродукција';

  @override
  String get playlistSortRandom => 'Насумично';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активних',
      few: '$count активна',
      one: '$count активан',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Ниједна нумера не одговара активним филтерима';

  @override
  String get librarySortPlaylistOrder => 'Редослед на листи за репродукцију';

  @override
  String get librarySortDateAdded => 'Датум додавања';

  @override
  String get librarySortDateEpisodeAdded => 'Датум додавања епизоде';

  @override
  String get librarySortParentalRating => 'Родитељска оцена';

  @override
  String get librarySortMyRating => 'Моја оцена';

  @override
  String get librarySortAlbumArtist => 'Извођач албума';

  @override
  String get librarySortAlbum => 'Албум';

  @override
  String get librarySortArtist => 'Извођач';

  @override
  String get librarySortTrackNumber => 'Број нумере';

  @override
  String get librarySortGenre => 'Жанр';

  @override
  String get librarySortFoldersFirst => 'Прво фасцикле';

  @override
  String get librarySortLength => 'Трајање';

  @override
  String get homeScreenBackdrop => 'Позадинска слика почетног екрана';

  @override
  String get homeScreenBackdropFullScreen => 'Цео екран';

  @override
  String get homeScreenBackdropCorner => 'Угао';

  @override
  String get homeScreenBackdropTop => 'Врх';

  @override
  String get detailsScreenBackdrop => 'Позадинска слика на екрану са детаљима';

  @override
  String get shuffleBackdrops => 'Насумичне позадинске слике';

  @override
  String get shuffleBackdropsDescription =>
      'Приказуј позадинске слике по редоследу са сервера или насумично';

  @override
  String get backdropDuration => 'Трајање позадинске слике';

  @override
  String get detailsBackdropSize => 'Величина позадинске слике';

  @override
  String get detailsBackdropFullScreen => 'Цео екран';

  @override
  String get detailsBackdropFit => 'Фит';

  @override
  String get libraryBackdrops => 'Позадинске слике библиотека';

  @override
  String get playbackInfoChannel => 'Канал';

  @override
  String get playbackInfoProgram => 'Емисија';

  @override
  String get playbackInfoWhy => 'Разлог';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Провера компатибилности сервера';

  @override
  String get playbackInfoBitrateUnavailable => 'Брзина протока није доступна';

  @override
  String get playbackInfoQualityLimit => 'Ограничење квалитета';

  @override
  String get playbackInfoFrameRate => 'Брзина кадрова';

  @override
  String get playbackInfoDelivery => 'Начин приказа';

  @override
  String get playbackInfoFile => 'Датотека';

  @override
  String get playbackInfoTechnical => 'Технички подаци';

  @override
  String get playbackInfoDevice => 'Уређај';

  @override
  String get playbackInfoAudioRoute => 'Аудио излаз';

  @override
  String get playbackInfoSurround51 => '5.1 просторни звук';

  @override
  String get playbackInfoSurround71 => '7.1 просторни звук';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count канала';
  }

  @override
  String get playbackInfoBurnedIn => 'Урезани на серверу';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (изворно: $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (конвертовано из $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, конвертовано из $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Репродукује се оригинална датотека без измена.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Сервер препакује датотеку без конвертовања.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Сервер прослеђује канал без конверзије.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'заглавље стрима';

  @override
  String get playbackInfoRateSourceMeasured => 'измерено';

  @override
  String get playbackInfoRateSourceServer => 'сервер';

  @override
  String get playbackInfoServerFrameRate => 'Број кадрова у секунди (сервер)';

  @override
  String get playbackInfoScan => 'Скенирање';

  @override
  String get playbackInfoProgressive => 'Прогресивно';

  @override
  String get playbackInfoInterlaced => 'Испреплетано';

  @override
  String get playbackInfoRepeatedFields => 'Телесине (поновљена поља)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI излаз';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Корекције брзине освежавања';

  @override
  String get playbackInfoAudioOutput => 'Излаз';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Директни пролаз ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Декодирано ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Сервер конвертује видео како би овај уређај могао да га репродукује.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Сервер конвертује звук како би овај уређај могао да га репродукује.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Сервер конвертује видео и звук како би овај уређај могао да их репродукује.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Сервер конвертује ову датотеку како би овај уређај могао да је репродукује.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Сервер конвертује видео како не би премашио ограничење стриминга.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Сервер конвертује звук како не би премашио ограничење стриминга.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Сервер конвертује видео и звук како не би премашио ограничење стриминга.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Сервер конвертује ову датотеку како не би премашио ограничење стриминга.';

  @override
  String get playbackInfoNoteOffline => 'Репродукује се преузета копија.';

  @override
  String get playbackInfoWhyForced =>
      'Транскодирање је принудно укључено у подешавањима';

  @override
  String get playbackInfoWhyBitrate =>
      'Брзина протока премашује ограничење стриминга';

  @override
  String get playbackInfoWhyContainer =>
      'Овај уређај не може да репродукује овај тип датотеке';

  @override
  String get playbackInfoWhyVideo =>
      'Овај уређај не може да репродукује овај видео формат';

  @override
  String get playbackInfoWhyHdr =>
      'Овај уређај не може да прикаже овај HDR формат';

  @override
  String get playbackInfoWhyAudio =>
      'Овај уређај не може да репродукује овај аудио формат';

  @override
  String get playbackInfoWhySubtitles => 'Титлови се уграђују у видео';

  @override
  String get playbackInfoWhyOther =>
      'Датотека није могла директно да се репродукује';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate премашује ограничење за стриминг од $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Овај уређај не може да отвори датотеке формата $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Овај уређај не може да репродукује видео у формату $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Сервер није могао да провери профил кодека $codec за овај стрим.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Овај уређај не може да репродукује видео у формату $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Овај уређај не може да репродукује видео у формату $codec (ниво $level)';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Овај уређај не може да репродукује $bits-битни видео';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Овај уређај не може да репродукује видео у резолуцији $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Овај уређај не може да репродукује видео од $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Овај уређај не може да репродукује испреплетени видео';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Овај уређај не може да репродукује анаморфни видео';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Овај уређај не може да прикаже формат $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Овај уређај не може да репродукује звук у формату $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Овај уређај не може да репродукује формат $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Овај уређај не може да репродукује звук ($channels)';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Овај уређај не може да репродукује звук од $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Овај уређај не може да репродукује $bits-битни звук';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Аудио запис је у засебној датотеци';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Овај уређај може да репродукује само први аудио запис';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Титлови формата $format урезују се у видео';
  }

  @override
  String get playbackInfoDroppedFrames => 'Испуштени кадрови';

  @override
  String get playFromServer => 'Пусти са сервера';

  @override
  String get settingsApplePlayerUi => 'Видео-плејер';

  @override
  String get settingsApplePlayerUiStandard => 'Стандардно';

  @override
  String get settingsApplePlayerUiNative => 'Изворни Apple стил';

  @override
  String get playerTransportPosition => 'Дугмад за репродукцију';

  @override
  String get playerTransportPositionDescription =>
      'Прикажи дугмад за репродукцију, прескакање и премотавање на средини видеа или у доњој траци';

  @override
  String get playerTransportOnScreen => 'На екрану';

  @override
  String get playerTransportDocked => 'Усидрена';

  @override
  String get incompleteRecording => 'Непотпуно';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded од $expected мин';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Потпуно емитовање заказано за $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Комплетна копија снимљена $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Није пронађено потпуно емитовање';

  @override
  String get keepAsComplete => 'Задржи као потпуно';

  @override
  String get keptAsComplete => 'Означено као завршено';

  @override
  String get unableToKeepAsComplete => 'Није могуће означити као завршено';

  @override
  String recordPromptTitle(String name) {
    return 'Сними $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Ово емитовање је почело пре $minutes минута, па почетак неће бити снимљен.',
      few:
          'Ово емитовање је почело пре $minutes минута, па почетак неће бити снимљен.',
      one:
          'Ово емитовање је почело пре $minutes минута, па почетак неће бити снимљен.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Да ли да се сними и будуће емитовање ради комплетног снимка?';

  @override
  String get recordPromptSearchLater =>
      'Да ли да се аутоматски сними и неко будуће емитовање чим се пронађе, ради комплетног снимка?';

  @override
  String get recordPromptNow => 'Сада';

  @override
  String get recordPromptLater => 'Будуће приказивање';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Већ је емитовано $minutes мин.',
      few: 'Већ су емитована $minutes мин.',
      one: 'Већ је емитован $minutes мин.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Упарено само по наслову и опису. Провери да ли је реч о истом програму.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Описи се разликују, па је ово можда друга емисија.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Иста епизода (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Већ је заказано снимање';

  @override
  String get recordPromptTomorrow => 'Сутра';

  @override
  String get recordNowOnly => 'Сними само сада';

  @override
  String recordNowAnd(String when) {
    return 'Сними сада и $when';
  }

  @override
  String get recordNowAndLater => 'Сними сада и наредно емитовање';

  @override
  String recordOnlyLater(String when) {
    return 'Сними само $when';
  }

  @override
  String get recordLaterShowingOnly => 'Сними само наредно емитовање';

  @override
  String get laterShowingOnlyRequested => 'Будуће емитовање ће бити снимљено.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Није могуће затражити будуће приказивање, па ништа неће бити снимљено.';

  @override
  String get laterShowingRequested =>
      'Снимање је почело. Биће снимљено и наредно емитовање.';

  @override
  String get unableToRequestLaterShowing =>
      'Снимање је почело, али захтев за наредно емитовање није успео.';

  @override
  String get siloCodeSignIn => 'Пријава помоћу кода';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Скенирај QR код телефоном или отвори адресу $address на било ком пријављеном уређају и унеси овај код:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Унеси овај код у апликацији Silo на већ пријављеном уређају:';

  @override
  String get siloCodeSignInOpened =>
      'Код је пронађен. Одобри пријаву на другом уређају.';

  @override
  String get siloCodeSignInDenied => 'Ова пријава је одбијена.';

  @override
  String get siloCodeSignInNewCode => 'Затражи нови код';

  @override
  String get siloCodeSignInOff =>
      'Пријава помоћу кода је искључена на овом серверу.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Овај налог има привремену лозинку. Пријави се једном помоћу лозинке да је замениш.';

  @override
  String get siloApproveSignIn => 'Одобри пријаву';

  @override
  String get siloApproveSignInHint => 'Код приказан на другом уређају';

  @override
  String get siloApproveSignInApprove => 'Одобри';

  @override
  String get siloApproveSignInDone => 'Одобрено. Други уређај се пријављује.';

  @override
  String get siloApproveSignInNoRequest =>
      'Ниједна пријава не чека са тим кодом. Провери га или затражи нови код на другом уређају.';

  @override
  String get siloNativeOfferTitle => 'Повезати се директно са сервером Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Ова адреса је сервис компатибилан са платформом Jellyfin за сервер $serverName. Moonfin може директно да се повеже са сервером Silo на адреси $address, уз све функције платформе Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Користи Silo';

  @override
  String get siloNativeOfferKeep => 'Задржи Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Овај Silo сервер захтева новију верзију апликације Moonfin. Ажурирај Moonfin за коришћење овог сервера.';

  @override
  String get siloServerUpdateRequired =>
      'Овај Silo сервер је престар за ову верзију апликације Moonfin. Ажурирај Silo за даље коришћење.';

  @override
  String get siloTooManyAttempts => 'Превише покушаја. Покушај поново касније.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Превише покушаја. Покушајте поново за $wait.';
  }

  @override
  String get siloServerBusy =>
      'Сервер је заузет или се још покреће. Покушај поново касније.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Сервер је заузет или се још покреће. Покушај поново за $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунди',
      few: '$count секунде',
      one: '$count секунда',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минута',
      few: '$count минута',
      one: '$count минут',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Репродукција није доступна на овом Silo серверу.';

  @override
  String get siloPlaybackUpdateRequired =>
      'За репродукцију на овом Silo серверу потребна је новија верзија апликације Moonfin.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Репродукција је прекинута на Silo серверу.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Репродукција је заустављена на серверу Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN за профил $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Откључај';

  @override
  String get siloPinRemember => 'Запамти PIN на овом уређају';

  @override
  String get siloPinWrong => 'Тај PIN није тачан.';

  @override
  String get siloPinLocked =>
      'Превише погрешних уноса PIN кода. Покушај поново касније.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Превише погрешних уноса PIN кода. Покушај поново за $wait.';
  }

  @override
  String get siloPinFailed => 'Провера PIN кода није успела. Покушај поново.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трејлера',
      few: '$count трејлера',
      one: '$count трејлер',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Трејлер $number';
  }

  @override
  String get subtitled => 'С титловима';

  @override
  String get rommAccount => 'RomM налог';

  @override
  String get rommAccountIntro =>
      'Повежи свој RomM налог да играш из своје RomM библиотеке и чуваш напредак у сервису RomM.';

  @override
  String get rommLinkAccount => 'Повежи RomM налог';

  @override
  String get rommLinkInstructions =>
      'Пријави се на RomM и унеси овај код да повежеш налог.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Скенирај QR код телефоном или отвори $url';
  }

  @override
  String get rommOpen => 'Отвори RomM';

  @override
  String get rommWaitingForApproval =>
      'Чека се одобрење кода у сервису RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Повезано као $username';
  }

  @override
  String get rommLinked => 'Твој RomM налог је повезан.';

  @override
  String get rommUnlinkNote =>
      'Прекидом везе Moonfin престаје да користи твој RomM кључ. Кључ остаје сачуван у сервису RomM док га тамо не уклониш из API токена.';

  @override
  String get rommUnlink => 'Прекини везу';

  @override
  String get rommLinkExpired =>
      'Код је истекао пре одобрења. Повежи налог поново да затражиш нови.';

  @override
  String get rommLinkDenied =>
      'Захтев за повезивање је одбијен у апликацији RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin не може да приступи сервису RomM. Покушај поново за тренутак.';

  @override
  String get rommNotAvailable => 'Овај сервер нема RomM библиотеку.';

  @override
  String get rommAccountLoadFailed => 'Учитавање RomM налога није успело.';

  @override
  String get reviews => 'Рецензије';

  @override
  String get detailSectionReviews => 'Рецензије';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рецензија',
      few: '$count рецензије',
      one: '$count рецензија',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Прочитај на сајту TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Преко адресе или са налогом за Plex или Emby Connect';

  @override
  String get addServerChooseHow => 'Изабери како желиш да се повежеш.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby или Silo на твојој мрежи или на интернету';

  @override
  String get addServerPlexChoice =>
      'Користи свој Plex налог да пронађеш његове сервере';

  @override
  String get addServerAddressHelp =>
      'Иста адреса коју отвараш у прегледачу, укључујући и порт.';

  @override
  String get addServerDetectNote =>
      'Ради са серверима Jellyfin, Emby и Silo. Адреса за Plex отвара пријаву на Plex.';

  @override
  String addServerChecking(String address) {
    return 'Провера адресе $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Провери адресу и порт и увери се да сервер ради.';

  @override
  String get addServerFound => 'Сервер је пронађен';

  @override
  String get addServerFoundNote => 'Настави да изабереш ко се пријављује.';

  @override
  String get addServerUseDifferentAddress => 'Користи другу адресу';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count извођача',
      few: '$count извођача',
      one: '$count извођач',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count песама',
      few: '$count песме',
      one: '$count песма',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count плејлиста',
      few: '$count плејлисте',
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
      few: '$count пуштања',
      one: '$count пуштање',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Сви извођачи';

  @override
  String get libraryZToA => 'Од Ш до А';

  @override
  String get musicSortYear => 'Година';

  @override
  String get musicFilter => 'Филтрирај';

  @override
  String get musicGenreFilterTitle => 'Филтрирај по жанру';

  @override
  String get openAlbum => 'Отвори албум';

  @override
  String get openPlaylist => 'Отвори плејлисту';

  @override
  String get allSongsAToZ => 'Све песме од А до Ш';

  @override
  String get musicMix => 'Микс';

  @override
  String get musicMixEverything => 'Све';

  @override
  String get musicMixEverythingSubtitle => '300 насумичних песама';

  @override
  String get mostPlayed => 'Најслушаније';

  @override
  String get musicMixMostPlayedSubtitle => 'Твојих топ 100';

  @override
  String get musicMixFreshArrivals => 'Тек пристигло';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 најновијих песама';

  @override
  String get musicMixRediscover => 'Откриј поново';

  @override
  String get musicMixRediscoverSubtitle => 'Омиљено што није скоро пуштано';

  @override
  String get musicSortMostAlbums => 'Највише албума';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Књига $index од $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count омиљених ставки',
      few: '$count омиљене ставке',
      one: '$count омиљена ставка',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Од Ш до А';

  @override
  String get bookSortMostTitles => 'Највише наслова';

  @override
  String get bookSurpriseMe => 'Изненади ме';

  @override
  String get bookShuffleAudiobooks => 'Пусти аудио-књиге насумично';

  @override
  String get bookStartReading => 'Почни читање';

  @override
  String get bookOtherBooks => 'Остале књиге';

  @override
  String get bookDiscoverSearchBooks => 'Претражи Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Претражи LibriVox';

  @override
  String get bookDiscoverFeatured => 'Истакнуто';

  @override
  String get bookReaderControlsAutoHide => 'Контроле се аутоматски скривају';

  @override
  String get bookReaderControlsStayVisible => 'Контроле остају видљиве';

  @override
  String get settingsLivePreview => 'Преглед уживо';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Приказује се у прегледу екрана $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Не приказује се у прегледу';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Албуми, извођачи и аудио плејлисте су искључени. Да прикажеш неки од тих редова, иди у „Редови“, отвори групу $group у одељку $disabled и укључи га.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Да би се на почетној страни приказивали албуми, извођачи или аудио плејлисте, прво укључи опцију $setting. Затим иди у „Редови“, отвори групу $group у одељку $disabled и укључи један од тих редова.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Ред „Колекције“ је искључен. Да би се приказао, иди у одељак „Редови“, отвори „$group“ под „$disabled“ и укључи га.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Да би се ред „Колекције“ приказивао на Почетној, прво укључи „$setting“. Затим иди у одељак „Редови“, отвори „$group“ под „$disabled“ и укључи га.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Дечји режим скрива ове редове са Почетне, па ова подешавања не утичу на њу.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Укључи ред у одељку „Редови“, под „$disabled“';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Укључи „$setting“, па укључи ред у одељку „Редови“';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Дечји режим скрива ово са Почетне';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Нема музике за приказ, па Почетна изоставља ове редове.';

  @override
  String get settingsPreviewRowsEmpty =>
      'У овим редовима нема ничега за приказ, па их почетна страна изоставља.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Нема колекција за приказ, па Почетна изоставља овај ред.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Ово мења само редове за појединачну колекцију додату у одељку „Редови“. Ред „Колекције“ изгледа исто.';

  @override
  String get settingsPreviewSaved => 'Сачувано';

  @override
  String get smartSearch => 'Паметна претрага';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Паметна претрага ($seerr)';
  }

  @override
  String get calendar => 'Календар';

  @override
  String get showCalendarButton => 'Прикажи дугме за календар';

  @override
  String get showCalendarButtonSubtitle =>
      'Приказује календар предстојећих епизода и филмова у навигационој траци';

  @override
  String get calendarFullCalendar => 'Цео календар';

  @override
  String get calendarUpcoming => 'Предстојеће';

  @override
  String get calendarRecentlyAired => 'Недавно емитовано';

  @override
  String get calendarRemindMe => 'Подсети ме';

  @override
  String get calendarReminderSet => 'Подсетник постављен';

  @override
  String get calendarReminderFailed => 'Чување подсетника није успело';

  @override
  String get calendarReadyToWatch => 'Спремно за гледање';

  @override
  String get calendarComingUpThisWeek => 'Стиже ове недеље';

  @override
  String get calendarNothingUpcoming => 'Нема предстојећих наслова';

  @override
  String get calendarNothingRecent => 'Ништа није скоро емитовано';

  @override
  String get calendarEmptyDay => 'Нема ничега овог дана';

  @override
  String get calendarStartsIn => 'Почиње за';

  @override
  String get calendarUnitDays => 'дана';

  @override
  String get calendarUnitHours => 'ч';

  @override
  String get calendarUnitMinutes => 'мин';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day у $time';
  }

  @override
  String get calendarAllDay => 'Цео дан';

  @override
  String get calendarBadgeSeriesPremiere => 'Премијера серије';

  @override
  String get calendarBadgeSeasonPremiere => 'Нова сезона';

  @override
  String get calendarBadgeSeasonFinale => 'Финале';

  @override
  String get calendarBadgeMidseasonFinale => 'Финале полусезоне';

  @override
  String get calendarBadgeSeriesFinale => 'Финале серије';

  @override
  String get calendarBadgeNew => 'НОВО';

  @override
  String get calendarStatusInLibrary => 'У библиотеци';

  @override
  String get calendarNotMonitored => 'Не прати се';

  @override
  String get calendarMovieDetails => 'Детаљи филма';

  @override
  String get calendarProblemAdminsOnly =>
      'Календар је на овом серверу ограничен на администраторе.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Администратор мора да се пријави на Seerr у апликацији Moonfin да би календар могао да се учита.';

  @override
  String get calendarProblemNotConfigured =>
      'Још није повезан ниједан Sonarr или Radarr сервер.';

  @override
  String get calendarProblemFailed => 'Није могуће учитати календар.';

  @override
  String get calendarSettingsSubtitle => 'Стил, филтери и радње за календар';

  @override
  String get calendarSettingsView => 'Погледај';

  @override
  String get calendarSettingsStyle => 'Стил календара';

  @override
  String get calendarSettingsStyleDescription =>
      'Шта отвара дугме „Календар“. Цео месец је у оба случаја на један притисак.';

  @override
  String get calendarSettingsStyleAgenda => 'Распоред';

  @override
  String get calendarSettingsStyleCountdown => 'Одбројавање';

  @override
  String get calendarSettingsWeekStart => 'Први дан у недељи';

  @override
  String get calendarSettingsWhatShows => 'Шта се приказује';

  @override
  String get calendarSettingsScope => 'Прикажи';

  @override
  String get calendarSettingsScopeDescription =>
      'Опција „Моје серије“ задржава серије у омиљеним или оне које су већ започете';

  @override
  String get calendarSettingsScopeEverything => 'Све';

  @override
  String get calendarSettingsScopeMyShows => 'Моје серије';

  @override
  String get calendarSettingsUnmonitored => 'Укључи непраћене';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Прикажи и епизоде и филмове за које сервиси Sonarr и Radarr немају подешено преузимање';

  @override
  String get calendarSettingsSpecials => 'Специјалне епизоде';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Епизоде сезоне 0, као што су додаци и празнични специјали';

  @override
  String get calendarSettingsBadges => 'Ознаке премијера и финала';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Означи премијере, финала и нове сезоне';

  @override
  String get calendarSettingsColorBy => 'Обоји према';

  @override
  String get calendarSettingsColorByDescription =>
      '„Тип“ разликује епизоде од филмова. „Статус“ показује шта је у библиотеци, шта тек долази или шта недостаје.';

  @override
  String get calendarSettingsColorByType => 'Тип';

  @override
  String get calendarSettingsImageType => 'Слика картице';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Слика на редовима за одбројавање';

  @override
  String get calendarSettingsSpoilerSafe => 'Без спојлера';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Сакриј наслове и сличице епизода за серије са којима касниш';

  @override
  String get calendarSettingsActions => 'Радње';

  @override
  String get calendarSettingsSelectAction => 'Избор ставке';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Шта ради притисак на ОК или додир ставке која је већ у твојој библиотеци';

  @override
  String get calendarSettingsSelectDetails => 'Отвори детаље';

  @override
  String get calendarSettingsSelectPlay => 'Пусти када је у библиотеци';

  @override
  String get calendarSettingsRequestButton => 'Дугме „Затражи“';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Прикажи дугме за захтев (Seerr) на филмовима и сезонама који недостају';

  @override
  String get calendarSettingsReminders => 'Подсетници';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Прикажи опцију „Подсети ме“, која шаље обавештење када наслов стигне у библиотеку';

  @override
  String get calendarRowSeeAll => 'Картица „Прикажи све“';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Заврши редове надолазећих наслова картицом која отвара календар';

  @override
  String get showNextAirDate => 'Датум следећег емитовања на крају';

  @override
  String get showNextAirDateSubtitle =>
      'Када следећа епизода још није у твојој библиотеци, картица на крају епизоде приказује када се емитује';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours је откључан';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Још $count притисака',
      few: 'Још $count притиска',
      one: 'Још $count притисак',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Још $count додира',
      few: 'Још $count додира',
      one: 'Још $count додир',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Пусти';

  @override
  String get afterHoursLeaderboards => 'Ранг-листе';

  @override
  String get afterHoursTop3 => 'Топ 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Резултати са сервера $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Резултати на овом уређају';

  @override
  String get afterHoursGameOver => 'Крај игре';

  @override
  String afterHoursNewRank(int rank) {
    return 'Ново место на листи: #$rank';
  }

  @override
  String get afterHoursPlayAgain => 'Играј поново';

  @override
  String get afterHoursBackToArcade => 'Назад у аркаду';

  @override
  String get afterHoursArcade => 'Аркада';

  @override
  String get afterHoursLandscapeNote => 'Окреће екран водоравно током игре';

  @override
  String get afterHoursTouch => 'Додир';

  @override
  String get afterHoursNewTag => 'НОВО';

  @override
  String get afterHoursNoScores => 'Још нема резултата';

  @override
  String get afterHoursPerfect => 'САВРШЕНО';

  @override
  String get afterHoursBoxSet => 'БОКС СЕТ';

  @override
  String get afterHoursBufferRun => 'Трка кроз бафер';

  @override
  String get afterHoursBufferRunGenre =>
      'Бескрајна трка уз обртање гравитације';

  @override
  String get afterHoursBufferRunPitch =>
      'Тркач са екрана за учитавање коначно има куда да крене. Двоструки скок и гравитација окрећу га на плафон.';

  @override
  String get afterHoursBufferRunRemote =>
      'ОК: скок, опет у ваздуху: обрт. Доле: клизање. На плафону горе и доле мењају места.';

  @override
  String get afterHoursBufferRunTouch =>
      'Додирни за скок, опет у ваздуху за окрет. Превуци ка страни по којој трчиш за клизање.';

  @override
  String get afterHoursFastForward => 'Брзо премотавање';

  @override
  String get afterHoursFastForwardGenre => 'Трка у три траке';

  @override
  String get afterHoursFastForwardPitch =>
      'Спринт кроз три пролаза у фоајеу. Прескачи ниске препреке и не заборави да се колица за кокице никоме не склањају.';

  @override
  String get afterHoursFastForwardRemote =>
      'Горе и доле мењају траку. ОК служи за скок.';

  @override
  String get afterHoursFastForwardTouch =>
      'Превуци горе или доле да пређеш у други пролаз. Додирни за скок.';

  @override
  String get afterHoursCableCrawl => 'Провлачење кабла';

  @override
  String get afterHoursCableCrawlGenre => 'Змијица на мрежи';

  @override
  String get afterHoursCableCrawlPitch =>
      'Води HDMI кабл иза ТВ ормарића и укључи га у сигнал. Свака цртица га продужава.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Стрелице скрећу. Кабл се никад не зауставља.';

  @override
  String get afterHoursCableCrawlTouch => 'Превуци да скренеш.';

  @override
  String get afterHoursCaseStack => 'Слагање кутија';

  @override
  String get afterHoursCaseStackGenre => 'Слагање једним тастером';

  @override
  String get afterHoursCaseStackPitch =>
      'Сагради кулу од Blu-ray кутија до висине полице — свака је наслов из твоје библиотеке. Све што вири преко ивице одсеца се, зато их спуштај савршено поравнате.';

  @override
  String get afterHoursCaseStackRemote => 'ОК спушта кутију.';

  @override
  String get afterHoursCaseStackTouch => 'Додирни било где да спустиш.';

  @override
  String get afterHoursPixelPurge => 'Чишћење пиксела';

  @override
  String get afterHoursPixelPurgeGenre => 'Разбијач блокова';

  @override
  String get afterHoursPixelPurgePitch =>
      'Лоше кодирање оставило је слику пуну коцкастих артефаката, који се сваке секунде помало спуштају. Одбијај дугме за репродукцију од траке за премотавање да их очистиш пре него што стигну до ње.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Лево и десно померају траку за премотавање. Лоптица креће сама.';

  @override
  String get afterHoursPixelPurgeTouch =>
      'Превуци да помериш траку за премотавање.';

  @override
  String get afterHoursHowToPlay => 'Како се игра';

  @override
  String get afterHoursStart => 'Почетак';

  @override
  String get afterHoursBackToGame => 'Назад у игру';

  @override
  String get afterHoursEnemies => 'Непријатељи';

  @override
  String get afterHoursObstacles => 'Препреке';

  @override
  String get afterHoursPowerups => 'Појачања';

  @override
  String get afterHoursCastShieldLine => 'Штит који прима један ударац.';

  @override
  String get afterHoursCastPointsLine => '25 поена по комаду.';

  @override
  String get afterHoursCastLagBat => 'Лаг-шишмиш';

  @override
  String get afterHoursCastLagBatLine =>
      'Налеће у висини главе. Уклизај испод.';

  @override
  String get afterHoursCastGremlin => 'Гремлин сметњи';

  @override
  String get afterHoursCastGremlinLine =>
      'Скакуће по поду или плафону ка теби. Прескочи га.';

  @override
  String get afterHoursCastCable => 'Смотуљак кабла';

  @override
  String get afterHoursCastCableLine =>
      'Ниско на поду или плафону. Прескочи га.';

  @override
  String get afterHoursCastBanner => 'Знак баферовања';

  @override
  String get afterHoursCastBannerLine =>
      'Уклизај испод знака. Стуб је зид с друге стране.';

  @override
  String get afterHoursCastSkipIntro => 'Прескочи увод';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Три секунде јуриша који руши све пред собом.';

  @override
  String get afterHoursCastPopcorn => 'Кокице';

  @override
  String get afterHoursCastRollingReel => 'Одбегла ролна';

  @override
  String get afterHoursCastRollingReelLine =>
      'Котрља се твојом траком брже од тебе. Прескочи је.';

  @override
  String get afterHoursCastUsher => 'Разводник';

  @override
  String get afterHoursCastUsherLine => 'Иде ка теби и једном мења траку.';

  @override
  String get afterHoursCastVelvetRope => 'Плишано уже';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Ниско је. Прескочи га или промени траку.';

  @override
  String get afterHoursCastPopcornCart => 'Колица с кокицама';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Превисока су за прескакање. Промени траку.';

  @override
  String get afterHoursCastFrontRowPass => 'Пропусница за први ред';

  @override
  String get afterHoursCastMagnet => 'Магнет';

  @override
  String get afterHoursCastMagnetLine =>
      'Привлачи улазнице из свих трака осам секунди.';

  @override
  String get afterHoursCastTicket => 'Улазница';

  @override
  String get afterHoursCastBug => 'Буба сметњи';

  @override
  String get afterHoursCastBugLine => 'Лута насумично.';

  @override
  String get afterHoursCastTangle => 'Клупко кабла';

  @override
  String get afterHoursCastTangleLine => 'Полако јури твој утикач.';

  @override
  String get afterHoursCastStatic => 'Статични';

  @override
  String get afterHoursCastStaticLine =>
      'Мртво поље. Појављује се на сваки трећи сигнал.';

  @override
  String get afterHoursCastBrick => 'Блок напајања';

  @override
  String get afterHoursCastBrickLine => 'Блок 2×2 на сваки пети сигнал.';

  @override
  String get afterHoursCastGhost => 'Дух';

  @override
  String get afterHoursCastGhostLine =>
      'Пет секунди пролазиш кроз све осим ивице.';

  @override
  String get afterHoursCastSnip => 'Рез';

  @override
  String get afterHoursCastSnipLine => 'Сече кабл напола за додатне поене.';

  @override
  String get afterHoursCastSignal => 'Сигнал';

  @override
  String get afterHoursCastSignalLine => 'Поени и још два сегмента.';

  @override
  String get afterHoursCastShelfCat => 'Мачка на полици';

  @override
  String get afterHoursCastShelfCatLine =>
      'Гурне кутију при уласку, па она клизи брже.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray кутија';

  @override
  String get afterHoursCastBluCaseLine =>
      'Наслов из твоје библиотеке. Вишак се одсеца.';

  @override
  String get afterHoursCastSteelbook => 'Метална кутија';

  @override
  String get afterHoursCastSteelbookLine =>
      'Свака десета кутија. Клизи много брже.';

  @override
  String get afterHoursCastPerfect => 'Савршено спуштање';

  @override
  String get afterHoursCastPerfectLine =>
      'Спусти је потпуно тачно и кула постаје мало шира.';

  @override
  String get afterHoursCastBoxSet => 'Бокс-сет';

  @override
  String get afterHoursCastBoxSetLine =>
      'Три савршена спуштања заредом знатно шире кулу.';

  @override
  String get afterHoursCastDeadPixel => 'Мртав пиксел';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Пада из разбијених блокова. Хватање смањује клизач.';

  @override
  String get afterHoursCastMacroblock => 'Макроблок';

  @override
  String get afterHoursCastMacroblockLine => 'Један ударац га уклања.';

  @override
  String get afterHoursCastKeyframe => 'Кључни кадар';

  @override
  String get afterHoursCastKeyframeLine =>
      'Трпи три ударца и испушта појачање.';

  @override
  String get afterHoursCastHdrLine => 'Клизач двоструко шири осам секунди.';

  @override
  String get afterHoursCastBufferNet => 'Бафер';

  @override
  String get afterHoursCastBufferNetLine =>
      'Мрежа испод клизача која спасава један промашај.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Додирни за скок, опет у ваздуху за другу страну. Превуци ка својој за клизање.';

  @override
  String get afterHoursPixelPurgeCardRemote => 'Лево и десно померају клизач.';

  @override
  String get remoteMediaNotificationTitle =>
      'Обавештење о удаљеној репродукцији';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Прикажи системске контроле медија током гледања на другом уређају';

  @override
  String get remoteActivityWatching => 'Гледање у апликацији Moonfin';

  @override
  String get remoteActivityListening => 'Слушање у апликацији Moonfin';

  @override
  String get clickpadSeeking => 'Дозволи премотавање кликпедом';

  @override
  String get clickpadSeekingDescription =>
      'Када тастери лево, десно и превлачење по тачпеду могу да премотавају. У супротном, први потез приказује контроле.';

  @override
  String get clickpadSeekingControlsVisible => 'Док су контроле приказане';

  @override
  String get clickpadSeekingPausedOnly => 'Само док је паузирано';

  @override
  String get topNavbarStyle => 'Стил горње траке';

  @override
  String get topNavbarStyleClassic => 'Класични';

  @override
  String get topNavbarStyleTabline => 'Линија картица';

  @override
  String get topNavbarStyleAtlas => 'Атлас';

  @override
  String get topNavbarStyleClassicHint => 'Стандардна трака';

  @override
  String get topNavbarStyleTablineHint =>
      'Подвучене текстуалне картице, без оквира';

  @override
  String get topNavbarStyleAtlasHint =>
      'Картице отварају панел са пречицама и сликама';

  @override
  String get sidebarStyle => 'Стил бочне траке';

  @override
  String get sidebarStyleClassic => 'Класични';

  @override
  String get sidebarStyleReel => 'Ролна';

  @override
  String get sidebarStyleMosaic => 'Мозаик';

  @override
  String get sidebarStyleClassicHint => 'Стандардна бочна трака';

  @override
  String get sidebarStyleReelHint => 'Точак који се окреће кроз одредишта';

  @override
  String get sidebarStyleMosaicHint => 'Панел плочица са сликама библиотека';

  @override
  String navContinueIn(String section) {
    return 'Настави у одељку $section';
  }

  @override
  String navFeatured(String title) {
    return 'Издвојено: $title';
  }

  @override
  String get navOpenMenu => 'Отвори мени';

  @override
  String get navReelSwipeHint =>
      'Превуци да завртиш, додирни средину да отвориш';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Зато што волиш: $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'На основу одгледаног';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'На основу одгледаног наслова $title';
  }

  @override
  String get siloSectionForYou => 'За тебе';

  @override
  String get siloSectionHiddenGems => 'Скривени драгуљи';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Високо оцењено у твојој библиотеци';

  @override
  String get siloSectionNextInYourSeries => 'Следеће у твојим серијама';

  @override
  String get siloSectionPickedFromYourHistory => 'Одабрано из твоје историје';

  @override
  String get siloSectionPopularOnServer => 'Популарно на овом серверу';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Свидело се сличним профилима';

  @override
  String get siloSectionRandomPicks => 'Насумични избор';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'Недавно додате аудио-књиге';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Недавно додате е-књиге';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Недавно додато у библиотеци $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Недавно додате манге';

  @override
  String get siloSectionRecentlyAddedMovies => 'Недавно додати филмови';

  @override
  String get siloSectionRecentlyAddedTv => 'Недавно додате серије';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Недавно објављене аудио-књиге';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Недавно објављене е-књиге';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Недавно објављене епизоде у библиотеци $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Недавно објављено у библиотеци $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Недавно објављене манге';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Недавно објављени филмови';

  @override
  String get siloSectionRecommendedForYou => 'Препоручено за тебе';

  @override
  String get siloSectionReturningShows => 'Серије које се враћају';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Божићни класици';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Божићне комедије';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Породични Божић';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Омиљено за Божић';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark Божић';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Божићне романтичне комедије';

  @override
  String get siloSectionSeasonalEasterFaith => 'Ускршње приче';

  @override
  String get siloSectionSeasonalEasterFamily => 'Ускршњи филмови';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Омиљено за целу породицу';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Породично филмско вече';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Анимирана Ноћ вештица';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Породична Ноћ вештица';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Омиљено за Ноћ вештица';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Хорор за Ноћ вештица';

  @override
  String get siloSectionSeasonalHalloweenTv => 'ТВ за Ноћ вештица';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Новогодишњи филмови';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Суботњи јутарњи цртани филмови';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Омиљено за суботње јутро';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Суботња јутра 90-их';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Ирски филм';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Ирске ТВ серије';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Летњи блокбастери';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Класични летњи филмови';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Летња носталгија';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Филмови за Дан захвалности';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Омиљено за добро расположење';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Омиљено за Дан заљубљених';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Класичне љубавне приче';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Романтичне драме';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Романтичне комедије за Дан заљубљених';

  @override
  String get siloSectionSeasonalPicks => 'Сезонски избор';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Најбоље из жанра $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Издвојено данас';

  @override
  String get siloSectionTopRated => 'Најбоље оцењено';

  @override
  String get siloSectionTopRatedMovies => 'Најбоље оцењени филмови';

  @override
  String get siloSectionTopRatedTv => 'Најбоље оцењене ТВ серије';

  @override
  String get siloSectionTrendingOnServer => 'Популарно на серверу';

  @override
  String get siloSectionTrendingThisWeek => 'Популарно ове недеље';

  @override
  String get recordingsScopeMine => 'Моји';

  @override
  String get recordingsScopeEveryone => 'Сви';

  @override
  String get myRecordings => 'Моји снимци';

  @override
  String get myRecordingsEmpty => 'Овде ће се појавити снимци које закажеш.';

  @override
  String get addToMyRecordings => 'Додај у „Моји снимци“';

  @override
  String get addedToMyRecordings => 'Додато у „Моји снимци“';

  @override
  String get addSeriesToMyRecordings => 'Додај серију у „Моји снимци“';

  @override
  String ownerRecordingOne(String name) {
    return '$name снима ово';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first и $second снимају ово';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count других корисника ово снима',
      few: '$count друга корисника ово снимају',
      one: '$count други корисник ово снима',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name такође чека ово';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first и $second такође чекају ово';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count других корисника такође чека ово',
      few: '$count друга корисника такође чекају ово',
      one: '$count други корисник такође чека ово',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name такође има ово у одељку „Моји снимци“. Отказивање прекида снимање за све.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first и $second такође имају ово у одељку „Моји снимци“. Отказивање прекида снимање за све.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count других корисника такође има ово у одељку „Моји снимци“. Отказивање зауставља снимање за све.',
      few:
          '$count друга корисника такође имају ово у одељку „Моји снимци“. Отказивање зауставља снимање за све.',
      one:
          '$count други корисник такође има ово у одељку „Моји снимци“. Отказивање зауставља снимање за све.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name такође има ово у „Моји снимци“. Брисањем се уклања за све.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first и $second такође имају ово у „Моји снимци“. Брисањем се уклања за све.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count других корисника такође има ово у одељку „Моји снимци“. Брисање уклања снимак за све.',
      few:
          '$count друга корисника такође имају ово у одељку „Моји снимци“. Брисање уклања снимак за све.',
      one:
          '$count други корисник такође има ово у одељку „Моји снимци“. Брисање уклања снимак за све.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Задржи';

  @override
  String get sharedCancelForEveryone => 'Откажи за све';

  @override
  String get sharedDeleteForEveryone => 'Обриши за све';

  @override
  String get sharedSeriesChange =>
      'И други корисници снимају ову серију. Измене важе за све.';

  @override
  String get sharedKeepAsIs => 'Остави како јесте';

  @override
  String get sharedChangeForEveryone => 'Измени за све';

  @override
  String get showOriginalTitle => 'Прикажи оригинални наслов';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Приказуј оригинални наслов на страницама са детаљима када се разликује од локализованог наслова';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Приказуј оригинални наслов на ставкама у библиотеци када се разликује од локализованог наслова';

  @override
  String get originalTitleModeOff => 'Искључено';

  @override
  String get originalTitleModeReplace => 'Прикажи оригинални наслов';

  @override
  String get originalTitleModeSubtitle => 'Прикажи као поднаслов';

  @override
  String get originalTitleModeParentheses => 'Прикажи у загради';

  @override
  String get readerLayoutSingle => 'Једна страна';

  @override
  String get readerLayoutTwoPage => 'Две стране';

  @override
  String get readerLayoutVertical => 'Усправно';

  @override
  String get readerRightToLeft => 'Здесна налево (манга)';

  @override
  String get readerLeftToRight => 'Слева надесно';

  @override
  String get readerThumbnails => 'Сличице';

  @override
  String get readerHighlight => 'Истакни';

  @override
  String get readerHighlightSaved => 'Истицање је сачувано';

  @override
  String get readerTextSelected => 'Текст је изабран';

  @override
  String get readerSearchInDocument => 'Претражи документ';

  @override
  String get readerContents => 'Садржај';

  @override
  String get readerHighlights => 'Истицања';

  @override
  String get readerNoHighlights => 'Још нема истицања';

  @override
  String get readerSettings => 'Подешавања читања';

  @override
  String get readerThemeOriginal => 'Оригинални';

  @override
  String get readerThemePaper => 'Папир';

  @override
  String get readerThemeQuiet => 'Пригушено';

  @override
  String get readerThemeCalm => 'Смирена';

  @override
  String get readerThemeNight => 'Ноћ';

  @override
  String get readerFontSystem => 'Системски';

  @override
  String get readerFontSerif => 'Серифни';

  @override
  String get readerFontSans => 'Бессерифни';

  @override
  String get readerFontMono => 'Моно';

  @override
  String get readerJustify => 'Обострано поравнање';

  @override
  String get readerBold => 'Подебљано';

  @override
  String get readerScroll => 'Скроловање';

  @override
  String get readerInvertColors => 'Обрни боје';

  @override
  String get readerMarkRead => 'Означи као прочитано';

  @override
  String get readerReload => 'Учитај поново';

  @override
  String get readerFontBook => 'Књига';

  @override
  String get readerLinkFailed => 'Није могуће отворити овај линк';

  @override
  String get readerFitPage => 'Уклопи страну';

  @override
  String get readerFitWidth => 'Уклопи ширину';

  @override
  String get readerFitHeight => 'Уклопи висину';

  @override
  String get readerZoom => 'Увећај';

  @override
  String get readerReadNextIssue => 'Читај следећи број';

  @override
  String get readerPdfWrongPassword => 'Та лозинка не отвара овај PDF';

  @override
  String get shufflePickBadge => 'ПОМОЗИ МИ ДА ИЗАБЕРЕМ';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Питање $current од $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current од $total';
  }

  @override
  String get shufflePickYourAnswers => 'ТВОЈИ ОДГОВОРИ';

  @override
  String get shufflePickChange => 'Промени';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'ПИТАЊЕ $number';
  }

  @override
  String get shufflePickTypeTitle => 'Филм или серија?';

  @override
  String get shufflePickTypeSub => 'Изабери једно или остави обе опције.';

  @override
  String get shufflePickMovie => 'Филм';

  @override
  String get shufflePickShow => 'Серија';

  @override
  String get shufflePickEither => 'Свеједно';

  @override
  String get shufflePickAnythingGoes => 'Све долази у обзир';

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
      other: '$countString филмова',
      few: '$countString филма',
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
      other: '$countString серија',
      few: '$countString серије',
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
      few: '$countString наслова',
      one: '$countString наслов',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Која библиотека?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Приказане су само библиотеке са филмовима.';

  @override
  String get shufflePickLibrarySubShows =>
      'Приказане су само библиотеке са серијама.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Приказане су само библиотеке са филмовима или серијама.';

  @override
  String get shufflePickAllLibraries => 'Све библиотеке';

  @override
  String get shufflePickGenreTitle => 'Имаш ли неки жанр на уму?';

  @override
  String get shufflePickGenreSub => 'Изабери један или остави све опције.';

  @override
  String get shufflePickAnyGenre => 'Било који жанр';

  @override
  String get shufflePickTimeTitle => 'Колико времена имаш?';

  @override
  String get shufflePickTimeSub => 'Изабраћемо само филмове који се уклапају.';

  @override
  String get shufflePickTimeShort => 'Краће од 90 минута';

  @override
  String get shufflePickTimeShortHint => 'Нешто кратко';

  @override
  String get shufflePickTimeNormal => 'Око 2 сата';

  @override
  String get shufflePickTimeNormalHint => 'Обично филмско вече';

  @override
  String get shufflePickTimeLong => 'Епски филм';

  @override
  String get shufflePickTimeLongHint => 'Дуги филмови су добродошли';

  @override
  String get shufflePickDoesntMatter => 'Свеједно';

  @override
  String get shufflePickAnyLength => 'Било које трајање';

  @override
  String get shufflePickSeenTitle => 'Већ гледано?';

  @override
  String get shufflePickSeenSub =>
      'Држи се нових наслова или се врати старом фавориту.';

  @override
  String get shufflePickSomethingNew => 'Нешто ново';

  @override
  String get shufflePickSomethingNewHint => 'Још није одгледано';

  @override
  String get shufflePickRewatch => 'Поновно гледање';

  @override
  String get shufflePickRewatchHint => 'Стари фаворит';

  @override
  String get shufflePickSeenOrNot => 'Одгледано или не';

  @override
  String get shufflePickProgressTitle => 'Нешто ново или да наставиш гледање?';

  @override
  String get shufflePickProgressSub =>
      'Започни нову серију или настави неку започету.';

  @override
  String get shufflePickStartNew => 'Започни нешто ново';

  @override
  String get shufflePickStartNewHint => 'Серије које још нису започете';

  @override
  String get shufflePickKeepWatching => 'Настави гледање';

  @override
  String get shufflePickKeepWatchingHint => 'Настави одакле је стало';

  @override
  String get shufflePickNewOrStarted => 'Ново или започето';

  @override
  String get shufflePickSurprise => 'Изненади ме';

  @override
  String get shufflePickPicked => 'ИЗАБРАНО ЗА ТЕБЕ';

  @override
  String get shufflePickClosest => 'НАЈБЛИЖЕ ПОКЛАПАЊЕ';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ништа није одговарало свим одговорима, па овај предлог занемарује твоје одговоре ($answers).',
      few:
          'Ништа није одговарало свим одговорима, па овај предлог занемарује твоје одговоре ($answers).',
      one:
          'Ништа није одговарало свим одговорима, па овај предлог занемарује твоје одговоре ($answers).',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'да ли је одгледано';

  @override
  String get shufflePickRelaxProgress => 'ново или започето';

  @override
  String get shufflePickRelaxTime => 'трајање';

  @override
  String get shufflePickRelaxGenre => 'жанр';

  @override
  String get shufflePickRelaxLibrary => 'библиотека';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first и $second';
  }

  @override
  String get shufflePickMoreInfo => 'Више информација';

  @override
  String get shufflePickNotThisOne => 'Нешто друго';

  @override
  String get shufflePickShuffleAgain => 'Промешај поново';

  @override
  String get shufflePickStartOver => 'Почни испочетка';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Предлог $current од $totalString подударања',
      few: 'Предлог $current од $totalString подударања',
      one: 'Предлог $current од $totalString подударања',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ТАКОЂЕ ОДГОВАРА';

  @override
  String get shufflePickInProgress => 'У току';

  @override
  String get shufflePickNothing => 'Нема ничега за избор';

  @override
  String get shufflePickLoadFailed => 'Учитавање са сервера није успело.';

  @override
  String get subtitleSyncTitle => 'Синхронизуј са звуком';

  @override
  String get subtitleSyncAction => 'Синхронизуј';

  @override
  String get subtitleSyncReset => 'Ресетуј тајминг';

  @override
  String get subtitleSyncOriginalTiming => 'Изворни тајминг';

  @override
  String get subtitleSyncHint =>
      'Сервер слуша звук и помера титлове да се ускладе. Код дужег видеа ово може потрајати неколико минута.';

  @override
  String get subtitleSyncQueued => 'Чека се сервер';

  @override
  String get subtitleSyncAnalyzing => 'Слушање звука';

  @override
  String get subtitleSyncMatching => 'Усклађивање титлова';

  @override
  String get subtitleSyncAlreadySynced => 'Титлови су већ усклађени са звуком.';

  @override
  String get subtitleSyncNoMatch =>
      'Ови титлови не одговарају звуку. Вероватно су за друго издање.';

  @override
  String get subtitleSyncNoAudio => 'Сервер не може да учита звук овог видеа.';

  @override
  String get subtitleSyncUnavailable =>
      'Сервер тренутно не може да синхронизује титлове. Покушај поново касније.';

  @override
  String get subtitleSyncChanged =>
      'Титлови су се променили током синхронизације. Покушај поново.';

  @override
  String get subtitleSyncFailed => 'Синхронизација титлова није успела.';

  @override
  String get subtitleSyncResetDone => 'Враћен је изворни тајминг.';

  @override
  String get subtitleSyncError =>
      'Није могуће приступити синхронизацији титлова на серверу.';

  @override
  String get subtitleSyncForbidden =>
      'Овај налог не може да синхронизује титлове.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Усклађено ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Сервер и даље синхронизује. Ново време биће приказано при следећем учитавању титлова.';

  @override
  String get favoriteMoviesRow => 'Омиљени филмови';

  @override
  String get favoriteSeriesRow => 'Омиљене серије';

  @override
  String get favoriteEpisodesRow => 'Омиљене епизоде';

  @override
  String get favoritePeopleRow => 'Омиљене особе';

  @override
  String get favoriteArtistsRow => 'Омиљени извођачи';

  @override
  String get favoriteMusicVideosRow => 'Омиљени музички спотови';

  @override
  String get favoriteAlbumsRow => 'Омиљени албуми';

  @override
  String get favoriteSongsRow => 'Омиљене песме';

  @override
  String get imdbListsTitle => 'IMDb листе';

  @override
  String get imdbListsSubtitle => 'Сортирај редове IMDb топ-листа.';

  @override
  String get tmdbListsTitle => 'TMDB листе';

  @override
  String get tmdbListsSubtitle => 'Сортирај редове TMDB топ-листа.';

  @override
  String get tmdbListsNeedsKey =>
      'За коришћење ове функције потребно је подесити TMDB API кључ у подешавањима додатка Moonbase.';

  @override
  String get seerrRowsTitle => 'Seerr редови';

  @override
  String get seerrRowsSubtitle => 'Подеси Seerr редове за откривање.';

  @override
  String get customRowsTitle => 'Прилагођени редови';

  @override
  String get customRowsSubtitle =>
      'НАПРЕДНО: Подеси прилагођене редове на почетној страни из различитих извора.';

  @override
  String get mediaTypeBadgesTitle => 'Значке типа медија';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Приказује ознаке ФИЛМ / СЕРИЈА на картицама спољних редова на почетној страни';

  @override
  String get refreshCustomRowsTitle => 'Освежи прилагођене редове';

  @override
  String get refreshCustomRowsSubtitle =>
      'Присилно ажурирај цео кеш прилагођених редова.';

  @override
  String get refreshCustomRowsProgressTitle => 'Освежавање прилагођених редова';

  @override
  String get refreshCustomRowsProgressBody =>
      'Освежавање прилагођених редова и ажурирање њиховог кеша...';

  @override
  String get refreshCustomRowsDone => 'Прилагођени редови су освежени.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Освежавање прилагођених редова није успело: $detail';
  }

  @override
  String get rewatchRowTitle => 'Поновно гледање';

  @override
  String get displayRewatchRow => 'Прикажи ред за поновно гледање';

  @override
  String get displayRewatchRowSubtitle =>
      'Прикажи ред „Поновно гледање“ у одељцима почетне.';

  @override
  String get rewatchSortDescription =>
      'Изаберите начин сортирања за завршене ставке';

  @override
  String get rewatchSortRecentlyWatched => 'Недавно одгледано';

  @override
  String get rewatchSortRandom => 'Насумично';

  @override
  String get rewatchIncludeMovies => 'Укључи филмове';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Прикажи одгледане филмове у реду „Поновно гледање“';

  @override
  String get rewatchIncludeShows => 'Укључи серије';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Прикажи одгледане ТВ серије у реду „Поновно гледање“';

  @override
  String get rewatchIncludeCollections => 'Укључи колекције';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Прикажи одгледане колекције у реду „Поновно гледање“';

  @override
  String get homeRowKindCollections => 'Ред колекција';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Ред колекција са сервера $server';
  }

  @override
  String get homeRowKindGenres => 'Ред жанрова';

  @override
  String get homeRowKindPlaylists => 'Ред са плејлистама';

  @override
  String get homeRowKindAudio => 'Аудио ред';

  @override
  String get stillWatchingPromptDescription =>
      'Упит за наставак гледања након X узастопних епизода.';

  @override
  String get audioRedetectTitle => 'Поново откриј и примени препоручено';

  @override
  String get audioRedetectSubtitle =>
      'Поново покрени откривање звука и врати на препоручена подешавања.';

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
