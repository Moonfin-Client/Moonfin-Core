// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Филър';

  @override
  String get animeMarkerMixed => 'Смесен';

  @override
  String get animeMarkerAnimeCanon => 'Аниме канон';

  @override
  String get animeMarkerMangaCanon => 'Манга канон';

  @override
  String get animeMarkerSubbed => 'Със субтитри';

  @override
  String get animeMarkerDubbed => 'С дублаж';

  @override
  String get animeMarkerSubbedAndDubbed => 'Субтитри/дублаж';

  @override
  String get animeMarkerSubbedShort => 'Суб';

  @override
  String get animeMarkerDubbedShort => 'Дуб';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Суб/Дуб';

  @override
  String get animeMarkerPending => 'В очакване';

  @override
  String get animeMarkerRecap => 'Обобщение';

  @override
  String get interfaceLanguage => 'Език на интерфейса';

  @override
  String get systemLanguageDefault => 'Системен по подразбиране';

  @override
  String get signIn => 'Вход';

  @override
  String get signingIn => 'Влизане...';

  @override
  String get empty => 'Празно';

  @override
  String connectingToServer(String serverName) {
    return 'Свързване към $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Парола';

  @override
  String get username => 'Потребителско име';

  @override
  String get email => 'Имейл';

  @override
  String get quickConnectInstruction =>
      'Въведете този код в уеб таблото за управление на вашия сървър:';

  @override
  String get quickConnectScanHint =>
      'Или сканирайте това с телефон, вписан във вашия сървър';

  @override
  String get quickConnectTapOrScanHint =>
      'Докоснете, за да одобрите в браузъра си, или сканирайте с друго устройство';

  @override
  String get timesUpTitle => 'Времето изтече';

  @override
  String get timesUpMessage => 'Този акаунт не е наличен в момента.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Акаунтът на $name не е наличен в момента.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Отново достъпно след $minutes минути',
      one: 'Отново достъпно след $minutes минута',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Можете да го използвате отново днес в $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Можете да го използвате отново утре в $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Можете да го използвате отново в $day в $time.';
  }

  @override
  String get waitingForAuthorization => 'Изчакване на разрешение...';

  @override
  String get back => 'Назад';

  @override
  String get serverUnavailable => 'Сървърът е недостъпен';

  @override
  String get loginFailed => 'Неуспешно влизане';

  @override
  String get loginForbidden =>
      'В момента не можете да влезете с този акаунт. Възможно е той да е извън разрешените часове, заключен или деактивиран. Опитайте отново по-късно или се обърнете към администратор.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect не е наличен: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect не е наличен ($status): $detail';
  }

  @override
  String get whosWatching => 'Кой гледа?';

  @override
  String get signedInOnThisDevice => 'Активна сесия на това устройство';

  @override
  String get pinRequired => 'Изисква се PIN';

  @override
  String get passwordRequired => 'Изисква се парола';

  @override
  String continueAsUser(String name) {
    return 'Продължете като $name';
  }

  @override
  String switchToUser(String name) {
    return 'Превключете към $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Влезли сте като $user в $server';
  }

  @override
  String get accountActive => 'Активен';

  @override
  String get profilePictureChange => 'Смяна на снимката';

  @override
  String get profilePictureRemove => 'Премахване на снимката';

  @override
  String get profilePictureEditHint => 'Смяна на профилната снимка';

  @override
  String profilePictureUnsupported(String server) {
    return 'Това изображение не може да се използва като профилна снимка в $server';
  }

  @override
  String get profilePictureFailed =>
      'Неуспешно обновяване на профилната снимка';

  @override
  String get avatarPickerTitle => 'Изберете аватар';

  @override
  String get avatarPickerSubtitle =>
      'Това ще стане профилната ви снимка на този сървър.';

  @override
  String get avatarPickerPeople => 'хора';

  @override
  String get avatarPickerAnimals => 'Животни';

  @override
  String get avatarPickerUse => 'Използвайте този аватар';

  @override
  String get avatarPickerUpdated => 'Профилната снимка е обновена';

  @override
  String get avatarPickerUploadPhoto => 'Качване на снимка';

  @override
  String get avatarPickerNow => 'Сега';

  @override
  String get avatarPickerNew => 'Ново';

  @override
  String get avatarPickerYourPicture => 'Текущата ви снимка';

  @override
  String get avatarPickerKeepCurrent => 'Запазете текущата снимка';

  @override
  String get addUser => 'Добавяне на потребител';

  @override
  String get selectServer => 'Изберете Сървър';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin версия $version';
  }

  @override
  String get savedServers => 'Запазени сървъри';

  @override
  String get discoveredServers => 'Открити сървъри';

  @override
  String get noneFound => 'Няма намерени';

  @override
  String get unableToConnectToServer => 'Не може да се свърже със сървъра';

  @override
  String get addServer => 'Добавете сървър';

  @override
  String get embyConnect => 'Emby Свържете се';

  @override
  String get removeServer => 'Премахване на сървъра';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Да се ​​премахне ли „$serverName“ от вашите сървъри?';
  }

  @override
  String get cancel => 'Отказ';

  @override
  String get remove => 'Премахване';

  @override
  String get connectToServer => 'Свържете се със сървъра';

  @override
  String get serverAddress => 'Адрес на сървъра';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Свържете се';

  @override
  String get secureStorageUnavailable => 'Сигурното хранилище не е налично';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin не можа да получи достъп до вашия системен ключодържател. Входът може да продължи, но защитеното съхранение на токени може да не е достъпно, докато ключодържателят не бъде отключен.';

  @override
  String get ok => 'добре';

  @override
  String get settingsAppearanceTheme => 'Тема на приложението';

  @override
  String get detailScreenStyle => 'Стил на екрана с детайли';

  @override
  String get detailScreenStyleSubtitle =>
      'Класически е оригиналното центрирано оформление на Moonfin. Модерен е адаптивно кинематографично оформление.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Използва се за музика, книги и плейлисти, докато оформлението на $themeName е включено';
  }

  @override
  String get detailScreenStyleMoonfin => 'Класически';

  @override
  String get detailScreenStyleModern => 'Модерен';

  @override
  String get detailScreenStyleSpotlight => 'Акцент';

  @override
  String get spotlightMoreActions => 'Още действия';

  @override
  String get spotlightCastCrewStudios => 'Актьорски състав, екип и студиа';

  @override
  String get spotlightChaptersExtras => 'Глави и допълнителни материали';

  @override
  String get spotlightFileDetails => 'Подробности за файла';

  @override
  String get spotlightSimilarRecommendations => 'Подобни и препоръки';

  @override
  String get spotlightSeasonsEpisodes => 'Сезони и епизоди';

  @override
  String get spotlightMoreEpisodes => 'Още епизоди';

  @override
  String get spotlightFilmography => 'Филмография';

  @override
  String get spotlightCollectionsCard => 'Колекции';

  @override
  String get spotlightPlaylistOrder => 'Ред в плейлиста';

  @override
  String get spotlightMoviesAndShows => 'Филми и сериали';

  @override
  String get spotlightSimilarSeerr => 'Подобни (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Препоръки (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count души',
      one: '$count човек',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count факта',
      one: '$count факт',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count етикета',
      one: '$count етикет',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count студиа',
      one: '$count студио',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count глави',
      one: '$count глава',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count екстри',
      one: '$count екстра',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сезона',
      one: '$count сезон',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епизода',
      one: '$count епизод',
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
      other: '$count сериала',
      one: '$count сериал',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аудиопътеки',
      one: '$count аудиопътека',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента',
      one: '$count елемент',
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
      one: '$count колекция',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count заглавия',
      one: '$count заглавие',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Минималистичен';

  @override
  String get detailScreenStyleStage => 'Сцена';

  @override
  String get detailScreenStylePremiere => 'Премиера';

  @override
  String get detailScreenStyleQuickLook => 'Бърз преглед';

  @override
  String get detailScreenStyleFrost => 'Скреж';

  @override
  String get detailScreenStyleMarquee => 'Киноафиш';

  @override
  String get quickLookOpenFullPage => 'Отваряне на цялата страница';

  @override
  String get quickLookBackToClose => '„Назад“ за затваряне';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played от $total';
  }

  @override
  String get expandedTabs => 'Разгънати раздели';

  @override
  String get expandedTabsSubtitle =>
      'Автоматично показване на съдържанието на разделите при разглеждане. Изключете, за да отваряте и затваряте всеки раздел ръчно.';

  @override
  String get showTechnicalDetails => 'Показване на технически детайли?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Показване на кодек, резолюция и информация за потока в обобщението на банера';

  @override
  String get detailShowFullDate => 'Показване на пълна дата';

  @override
  String get detailShowFullDateSubtitle =>
      'Показва пълната дата на премиера или излъчване вместо само годината на страниците с подробности';

  @override
  String get recommendationSystem => 'Система за препоръки';

  @override
  String get recommendationSystemSubtitle =>
      'Използвайте алгоритъма Moonfin Recommends за локалната библиотека или онлайн показателите за сходство на TMDb. Забележка: онлайн препоръките изискват интеграция със Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Препоръки от сървъра';

  @override
  String get recommendationSystemTmdb => 'Сходство по TMDb';

  @override
  String get recommendationSystemHybrid => 'Хибриден';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Прилагане на ограничение по родителска оценка?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Ограничаване на предложенията на Moonfin Recommends според родителската оценка на целевата медия';

  @override
  String get interfaceStyle => 'Стил на интерфейса';

  @override
  String get interfaceStyleSubtitle =>
      'Автоматично съответства на вашето устройство. Изберете Apple или Material, за да наложите определен облик.';

  @override
  String get appIcon => 'Икона на приложението';

  @override
  String get appIconClassic => 'Класически';

  @override
  String get appIconDeepSea => 'Дълбоко море';

  @override
  String get appIconPearl => 'Перла';

  @override
  String get appIconAurora => 'Аврора';

  @override
  String get appIconDusk => 'Здрач';

  @override
  String get appIconEmber => 'Жарава';

  @override
  String get appIconLagoon => 'Лагуна';

  @override
  String get appIconGilded => 'Позлата';

  @override
  String get appIconNeon => 'Неон';

  @override
  String get appIconGraphite => 'Графит';

  @override
  String get appIconBlossom => 'Цъфтеж';

  @override
  String get appIconStarlight => 'Звездна светлина';

  @override
  String get appIconAndroidCloses =>
      'Moonfin ще се затвори, за да смени иконата си. Отворете го отново от новата икона.';

  @override
  String get interfaceStyleAutomatic => 'Автоматично';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Оформление на интерфейса';

  @override
  String get interfaceLayoutSubtitle =>
      'Заменете засеченото оформление, ако устройството е разпознато неправилно. Рестартирайте Moonfin, за да влязат промените в сила.';

  @override
  String get interfaceLayoutAutomatic => 'Автоматично';

  @override
  String get interfaceLayoutTv => 'телевизор';

  @override
  String get interfaceLayoutDesktop => 'Работен плот';

  @override
  String get interfaceLayoutPhone => 'Телефон';

  @override
  String get glassQuality => 'Качество на стъклото';

  @override
  String get oledMode => 'Режим OLED';

  @override
  String get oledModeSubtitle =>
      'По-дълбоко черно и по-наситени изображения. Най-добър ефект на OLED дисплеи.';

  @override
  String get oledModeSubtle => 'Дискретен';

  @override
  String get oledModeVivid => 'Ярък';

  @override
  String get glassQualitySubtitle =>
      'Автоматично избира най-добрия стъклен ефект за това устройство. Пълно налага истинско размиване; Намалено използва олекотено стъкло, което пести GPU ресурси.';

  @override
  String get glassQualityAuto => 'Автоматично';

  @override
  String get glassQualityFull => 'Пълно';

  @override
  String get glassQualityReduced => 'Намалено';

  @override
  String get performanceMode => 'Производителност';

  @override
  String get performanceModeSubtitle =>
      '„Автоматично“ оценява устройството и ограничава натоварването при недостиг на памет, като съхранява по-малко изображения в паметта и оставя трейлърите като статични изображения. Влиза напълно в сила при следващото стартиране.';

  @override
  String get performanceModeAuto => 'Автоматично';

  @override
  String get performanceModeStandard => 'Стандартно';

  @override
  String get performanceModeReduced => 'Намалено';

  @override
  String get rendererMode => 'Рендерер';

  @override
  String get rendererModeSubtitle =>
      '„Автоматично“ използва Impeller на устройства, чиято графика го поддържа плавно, и Skia навсякъде другаде. Изберете Skia, ако анимациите или видеото изглеждат неправилно. Влиза в сила при следващото стартиране.';

  @override
  String get rendererModeAuto => 'Автоматично';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Изключено, защото „Производителност“ е зададено на „Намалено“ за това устройство';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Превключвайте между Moonfin и Neon Pulse без рестартиране на приложението';

  @override
  String get customThemeTitle => 'Персонализирана тема';

  @override
  String get customThemeSubtitle =>
      'Персонализираните теми променят визуалните елементи в Moonfin. Изберете една от тези опции според вашия стил.';

  @override
  String get keyboardStyle => 'Стил на клавиатурата';

  @override
  String get keyboardStyleDescription =>
      '„Системна“ използва собствената клавиатура на телевизора ви. „Класическа“ е оригиналната клавиатура на Moonfin. „Стъклена“ е матиран панел с по-големи клавиши. „Закотвена“ запълва долната част на екрана и показва това, което въвеждате, над клавишите.';

  @override
  String get keyboardStyleNative => 'Системна';

  @override
  String get keyboardStyleClassic => 'Класически';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => 'Закачена';

  @override
  String get keyboardSpace => 'интервал';

  @override
  String get keyboardHoldForAccents => 'задръжте за акценти';

  @override
  String get keyboardClose => 'затваряне';

  @override
  String get controller => 'Контролер';

  @override
  String get gamepadNavigation => 'Навигация с геймпад';

  @override
  String get gamepadNavigationDescription =>
      'Позволява на свързан геймпад да мести фокуса и да избира елементи';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Текущият Moonfin вид, който всички обичате';

  @override
  String get themeNeonPulse => 'Неонов импулс';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave стил с пурпурно сияние, циан текст и по-силен хромиран контраст';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Стил с течно стъкло, плавно движещ се градиентен фон, матирани повърхности и акцент в Apple синьо';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Ретро пиксел-арт стил с плътна палитра, блокови рамки, резки сенки и пикселен шрифт';

  @override
  String get embyConnectSignInSubtitle => 'Влезте с вашия акаунт Emby Connect';

  @override
  String get emailOrUsername => 'Имейл или потребителско име';

  @override
  String get selectAServer => 'Изберете сървър';

  @override
  String get tryAgain => 'Опитайте отново';

  @override
  String get noLinkedServers =>
      'Няма сървъри, свързани с този Emby Connect акаунт';

  @override
  String get invalidEmbyConnectCredentials =>
      'Невалидни идентификационни данни за Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Невалидно потребителско име или парола за Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Сървърът не поддържа обмен на Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Мрежова грешка при свързване с Emby Свързване или избрания сървър';

  @override
  String get signInWithPlex => 'Вход с Plex';

  @override
  String get plexLinkInstructions =>
      'Отворете plex.tv/link на което и да е устройство и въведете този код';

  @override
  String get plexOpenLink => 'Отваряне на plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Изчакваме да одобрите кода...';

  @override
  String get plexSignInWithPassword => 'Вход с парола';

  @override
  String get plexVerificationCode => 'Код за потвърждение';

  @override
  String get plexNoServers => 'Няма намерени сървъри на Plex в този акаунт';

  @override
  String get loadingLinkedServers => 'Свързаните сървъри се зареждат...';

  @override
  String get connectingToServerEllipsis => 'Свързване към сървър...';

  @override
  String get noReachableAddress => 'Не е предоставен достъпен адрес';

  @override
  String get invalidServerExchangeResponse =>
      'Невалиден отговор от крайната точка за обмен на сървъра';

  @override
  String unableToConnectTo(String target) {
    return 'Не може да се свърже с $target';
  }

  @override
  String get exitApp => 'Изход от Moonfin?';

  @override
  String get exitAppConfirmation => 'Сигурни ли сте, че искате да излезете?';

  @override
  String get exit => 'Изход';

  @override
  String get gameMenu => 'Меню';

  @override
  String get gamePaused => 'На пауза';

  @override
  String get gameSaveState => 'Запазване на състоянието';

  @override
  String get games => 'Игри';

  @override
  String get gameLoadState => 'Зареждане на състоянието';

  @override
  String get gameFastForward => 'Превъртане напред';

  @override
  String get gameOrientation => 'Ориентация при игра';

  @override
  String get gameOrientationSubtitle => 'Ориентация на екрана по време на игра';

  @override
  String get landscape => 'Хоризонтална';

  @override
  String get portrait => 'Вертикална';

  @override
  String get gameEmulatorSettings => 'Настройки на емулатора';

  @override
  String get gameNoCoreOptions => 'Това ядро няма настройваеми опции.';

  @override
  String get gameHoldToOpenMenu => 'Задръжте за меню';

  @override
  String get gameKeepPlaying => 'Продължаване на играта';

  @override
  String get gameSaveAndExit => 'Запазване и изход';

  @override
  String get gameExitGame => 'Изход от играта';

  @override
  String get gameSavingBeforeExit => 'Запазване…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Неуспешно запазване на състоянието. Играта продължава.';

  @override
  String get gamePlaybackUnsupported =>
      'Възпроизвеждането на игри още не се поддържа на това устройство.';

  @override
  String get noHomeRowsLoaded => 'Не можаха да бъдат заредени начални редове';

  @override
  String get noHomeRowsHint =>
      'Опитайте да обновите или намалите активните начални секции.';

  @override
  String get retryHomeRows => 'Повторен опит за начални редове';

  @override
  String get guide => 'Ръководство';

  @override
  String get recordings => 'Записи';

  @override
  String get schedule => 'График';

  @override
  String get series => 'Сериали';

  @override
  String get noItemsFound => 'Няма намерени елементи';

  @override
  String get home => 'Начало';

  @override
  String get browseAll => 'Преглед на всички';

  @override
  String get genres => 'Жанрове';

  @override
  String get collectionPlaceholder =>
      'Елементите от колекцията ще се покажат тук';

  @override
  String get browseByLetter => 'Преглед по буква';

  @override
  String get alphabeticalBrowsePlaceholder => 'Тук ще се появи азбучен преглед';

  @override
  String get suggestions => 'Предложения';

  @override
  String get suggestionsPlaceholder => 'Предложените елементи ще се появят тук';

  @override
  String get failedToLoadLibraries => 'Неуспешно зареждане на библиотеки';

  @override
  String get noLibrariesFound => 'Няма намерени библиотеки';

  @override
  String get library => 'Библиотека';

  @override
  String get displaySettings => 'Настройки на дисплея';

  @override
  String get allGenres => 'Всички жанрове';

  @override
  String get noGenresFound => 'Няма намерени жанрове';

  @override
  String failedToLoadFolderError(String error) {
    return 'Неуспешно зареждане на папка: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Тази папка е празна';

  @override
  String itemCountLabel(int count) {
    return '$count елементи';
  }

  @override
  String get failedToLoadFavorites => 'Неуспешно зареждане на любими';

  @override
  String get retry => 'Опитайте отново';

  @override
  String get noFavoritesYet => 'Все още няма любими';

  @override
  String get favorites => 'Любими';

  @override
  String totalCountItems(int count) {
    return '$count Елементи';
  }

  @override
  String get continuing => 'Продължава';

  @override
  String get ended => 'Приключи';

  @override
  String get seriesStatusUnreleased => 'Предстоящ';

  @override
  String get sortAndFilter => 'Сортиране и филтриране';

  @override
  String get type => 'Тип';

  @override
  String get sortBy => 'Сортиране по';

  @override
  String get display => 'Дисплей';

  @override
  String get imageType => 'Тип изображение';

  @override
  String get posterSize => 'Размер на плаката';

  @override
  String get small => 'малък';

  @override
  String get medium => 'Среден';

  @override
  String get large => 'Голям';

  @override
  String get extraLarge => 'Изключително голям';

  @override
  String get uiScaleGrandparents => 'Баба и дядо';

  @override
  String get uiScaleGreatGrandparents => 'Прабаби и прадядовци';

  @override
  String get scrollDirection => 'Посока на превъртане';

  @override
  String get scrollDirectionVertical => 'Вертикално';

  @override
  String get scrollDirectionHorizontal => 'Хоризонтално';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Жанрове';
  }

  @override
  String get views => 'Изгледи';

  @override
  String get albums => 'Албуми';

  @override
  String get albumArtists => 'Изпълнители на албуми';

  @override
  String get artists => 'Изпълнители';

  @override
  String get bookmarks => 'Отметки';

  @override
  String get noSavedBookmarks =>
      'Все още няма запазени отметки за това заглавие.';

  @override
  String get openBook => 'Отворете книгата';

  @override
  String get chapter => 'Глава';

  @override
  String get page => 'Страница';

  @override
  String get bookmark => 'Отметка';

  @override
  String get justNow => 'Току-що';

  @override
  String minutesAgo(int count) {
    return '$count преди мин';
  }

  @override
  String hoursAgo(int count) {
    return '$countпреди ч';
  }

  @override
  String daysAgo(int count) {
    return '$countпреди д';
  }

  @override
  String get discoverySubjects => 'Теми за откриване';

  @override
  String get apply => 'Прилагане';

  @override
  String get openLink => 'Отворете връзката';

  @override
  String get scanWithYourPhone => 'Сканирайте с телефона си';

  @override
  String get audiobookGenres => 'Жанрове аудиокниги';

  @override
  String get scrollLeft => 'Превъртете наляво';

  @override
  String get scrollRight => 'Превъртете надясно';

  @override
  String get scrollToTop => 'Превъртане до началото';

  @override
  String get couldNotLoadGenre => 'Не може да се зареди този жанр в момента.';

  @override
  String get continueReading => 'Продължете да четете';

  @override
  String get savedHighlights => 'Запазени акценти';

  @override
  String get continueListening => 'Продължете да слушате';

  @override
  String get listen => 'слушай';

  @override
  String get resume => 'Продължи';

  @override
  String get failedToLoadLibrary => 'Неуспешно зареждане на библиотеката';

  @override
  String get popularNow => 'Популярни сега';

  @override
  String get savedForLater => 'Запазено за по-късно';

  @override
  String get topListens => 'Най-добри слушания';

  @override
  String get unreadDiscoveries => 'Непрочетени открития';

  @override
  String get pickUpAgain => 'Вдигни отново';

  @override
  String get bookHighlightsDescription =>
      'Вашите книги с акценти, любими или напредък в четенето.';

  @override
  String get handPickedFromLibrary => 'Ръчно подбрани от вашата библиотека.';

  @override
  String get handPickedFromListeningQueue =>
      'Ръчно подбрани от вашата опашка за слушане.';

  @override
  String get booksWithHighlights =>
      'Книги с акценти, любими или напредък в четенето.';

  @override
  String get jumpBackNarration =>
      'Върнете се в разказ, без да търсите мястото си.';

  @override
  String get unreadBooksReady =>
      'Непрочетени книги, готови за следващия тих час.';

  @override
  String get quickAccessFavorites =>
      'Бърз достъп до книгите, към които се връщате.';

  @override
  String get searchAudiobooks => 'Търсете аудиокниги';

  @override
  String get searchYourLibrary => 'Търсете в библиотеката си';

  @override
  String get pickUpStory => 'Продължете историята от там, където сте я спрели';

  @override
  String get savedPlacesChapters => 'Вашите запазени места и недовършени глави';

  @override
  String authorsCount(int count) {
    return '$count автори';
  }

  @override
  String genresCount(int count) {
    return '$count жанрове';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% завършено';
  }

  @override
  String get readyWhenYouAre => 'Готови, когато сте';

  @override
  String get details => 'Подробности';

  @override
  String get listeningRoom => 'Стая за слушане';

  @override
  String get bookmarksAndProgress => 'Отметки и напредък';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count заглавия, подредени за сърфиране първо за четене.';
  }

  @override
  String get titles => 'Заглавия';

  @override
  String get allTitles => 'Всички заглавия';

  @override
  String get authors => 'автори';

  @override
  String get browseByAuthor => 'Преглед по автор';

  @override
  String get browseByGenre => 'Преглед по жанр';

  @override
  String get discover => 'Открийте';

  @override
  String get noBookmarkedItems => 'Все още няма отбелязани елементи';

  @override
  String get nothingMatchesSection =>
      'Все още нищо не съответства на този раздел. Опитайте друг раздел или се върнете, след като синхронизирането на библиотеката приключи.';

  @override
  String get audiobooks => 'Аудиокниги';

  @override
  String noLabelFound(String label) {
    return 'Не е намерен $label';
  }

  @override
  String get folder => 'Папка';

  @override
  String get filters => 'Филтри';

  @override
  String get readingStatus => 'Състояние на четене';

  @override
  String get playedStatus => 'Играно състояние';

  @override
  String get readStatus => 'Прочетете';

  @override
  String get watched => 'Гледани';

  @override
  String get unread => 'Непрочетено';

  @override
  String get unwatched => 'Негледани';

  @override
  String get seriesStatus => 'Състояние на серията';

  @override
  String get allLibraries => 'Всички библиотеки';

  @override
  String get books => 'Книги';

  @override
  String get latestBooks => 'Последни книги';

  @override
  String get latestAudiobooks => 'Последни аудиокниги';

  @override
  String get latestComics => 'Най-нови комикси';

  @override
  String get comics => 'Комикси';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книги',
      one: '1 книга',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Книга';

  @override
  String get bookFormatAudiobook => 'Аудиокнига';

  @override
  String get bookFormatComic => 'Комикс';

  @override
  String get noBooksFound => 'Няма намерени книги за този автор.';

  @override
  String get noBooksFoundDescription =>
      'Тази библиотека все още не съдържа книги, аудиокниги или комикси.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% прочетено';
  }

  @override
  String bookTimeLeft(String time) {
    return 'остават $time';
  }

  @override
  String get bookHeroRead => 'Четене';

  @override
  String get bookHeroListen => 'Слушане';

  @override
  String get author => 'Автор';

  @override
  String get unknownAuthor => 'Неизвестен автор';

  @override
  String get uncategorized => 'Некатегоризиран';

  @override
  String get overview => 'Преглед';

  @override
  String get noLibrivoxDescription =>
      'Все още няма описание, предоставено от LibriVox за това заглавие.';

  @override
  String get readers => 'Читатели';

  @override
  String get openLinks => 'Отворете връзки';

  @override
  String get librivoxPage => 'LibriVox Страница';

  @override
  String get internetArchive => 'Интернет архив';

  @override
  String get rssFeed => 'RSS емисия';

  @override
  String get downloadZip => 'Изтеглете Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count секции';
  }

  @override
  String firstPublished(int year) {
    return 'Първо публикувано $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Все още няма наличен преглед от Open Library за това заглавие.';

  @override
  String get subjects => 'Субекти';

  @override
  String get all => 'Всички';

  @override
  String booksCount(int count) {
    return '$count книги';
  }

  @override
  String get couldNotLoadSubject => 'Тази тема не можа да се зареди в момента.';

  @override
  String get audiobookDetails => 'Подробности за аудиокнигата';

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
      one: '1 аудиокнига',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Списък с песни';

  @override
  String get itemListPlaceholder => 'Тук ще се появи списък с артикули';

  @override
  String get failedToLoad => 'Неуспешно зареждане';

  @override
  String get delete => 'Изтриване';

  @override
  String get save => 'Запазване';

  @override
  String get moreLikeThis => 'Повече като това';

  @override
  String get castAndCrew => 'Актьори и екип';

  @override
  String get collection => 'Колекция';

  @override
  String get episodes => 'епизоди';

  @override
  String get nextUp => 'Следващ';

  @override
  String get seasons => 'Сезони';

  @override
  String get chapters => 'Глави';

  @override
  String get features => 'Характеристики';

  @override
  String get movies => 'Филми';

  @override
  String get musicVideos => 'Музикални видеоклипове';

  @override
  String get other => 'други';

  @override
  String get discography => 'Дискография';

  @override
  String get similarArtists => 'Подобни изпълнители';

  @override
  String get tableOfContents => 'Съдържание';

  @override
  String get tracklist => 'Списък с песни';

  @override
  String discNumber(int number) {
    return 'Диск $number';
  }

  @override
  String get biography => 'Биография';

  @override
  String get authorDetails => 'Подробности за автора';

  @override
  String get noOverviewAvailable =>
      'Все още няма наличен преглед за това заглавие.';

  @override
  String get noBiographyAvailable => 'Няма налична биография за този автор.';

  @override
  String get unableToLoadAuthorDetails =>
      'В момента не могат да се заредят подробности за автора.';

  @override
  String published(int year) {
    return 'Публикувано $year';
  }

  @override
  String get publicationDateUnknown => 'Дата на публикуване неизвестна';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Сезона',
      one: '1 Сезон',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Завършва в $time';
  }

  @override
  String get items => 'Елементи';

  @override
  String get extras => 'Допълнения';

  @override
  String get additionalParts => 'Допълнителни части';

  @override
  String get behindTheScenes => 'Зад кулисите';

  @override
  String get deletedScenes => 'Изтрити сцени';

  @override
  String get featurettes => 'Кратки материали';

  @override
  String get interviews => 'Интервюта';

  @override
  String get scenes => 'Сцени';

  @override
  String get shorts => 'Късометражни филми';

  @override
  String get trailers => 'Трейлъри';

  @override
  String timeRemaining(String time) {
    return 'остават $time';
  }

  @override
  String endsIn(String time) {
    return 'Завършва след $time';
  }

  @override
  String get view => 'Преглед';

  @override
  String get resumeReading => 'Възобновете четенето';

  @override
  String get read => 'Прочетете';

  @override
  String resumeFrom(String position) {
    return 'Възобновете от $position';
  }

  @override
  String get play => 'Пусни';

  @override
  String get startOver => 'Започнете отначало';

  @override
  String get restart => 'Рестартирайте';

  @override
  String get readOffline => 'Четете офлайн';

  @override
  String get playOffline => 'Играйте офлайн';

  @override
  String get audio => 'аудио';

  @override
  String get subtitles => 'субтитри';

  @override
  String get version => 'Версия';

  @override
  String get cast => 'Предаване';

  @override
  String get castMembers => 'Предаване';

  @override
  String get trailer => 'Трейлър';

  @override
  String get finished => 'Готово';

  @override
  String get favorited => 'Любими';

  @override
  String get favorite => 'Любима';

  @override
  String get playlist => 'Плейлист';

  @override
  String get downloaded => 'Изтеглено';

  @override
  String get finalizingDownload => 'Финализиране…';

  @override
  String get queuedDownload => 'На опашка';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Още $count в опашката',
      one: 'Още $count в опашката',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Изтегли всички';

  @override
  String get download => 'Изтегляне';

  @override
  String get deleteDownloaded => 'Изтриване на изтеглените';

  @override
  String get goToSeries => 'Отидете на Серия';

  @override
  String get goToAlbum => 'Отидете на Албум';

  @override
  String get goToArtist => 'Отидете на Художник';

  @override
  String get goToAlbumOrArtist => 'Към албума или изпълнителя';

  @override
  String get editMetadata => 'Редактиране на метаданни';

  @override
  String get less => 'По-малко';

  @override
  String get more => 'повече';

  @override
  String get deleteItem => 'Изтриване на елемент';

  @override
  String get deletePlaylist => 'Изтриване на плейлист';

  @override
  String get deletePlaylistMessage =>
      'Да се ​​изтрие ли този плейлист от сървъра?';

  @override
  String get deleteItemMessage => 'Да се ​​изтрие ли този елемент от сървъра?';

  @override
  String get failedToDeletePlaylist => 'Неуспешно изтриване на плейлиста';

  @override
  String get failedToDeleteItem => 'Неуспешно изтриване на елемент';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Изтриването е неуспешно със следната грешка: $error';
  }

  @override
  String get renamePlaylist => 'Преименуване на плейлист';

  @override
  String get playlistName => 'Име на плейлиста';

  @override
  String get deleteDownloadedAlbum => 'Изтриване на изтегления албум';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Да се ​​изтрият ли изтеглените записи за „$title“?';
  }

  @override
  String get downloadedTracksDeleted => 'Изтеглените песни са изтрити';

  @override
  String get downloadedTracksDeleteFailed =>
      'Някои изтеглени песни не можаха да бъдат изтрити';

  @override
  String get noTracksLoaded => 'Няма заредени песни';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Не е зареден $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Изтегля се $title ($count елементи)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Сигурни ли сте, че искате да изтриете „$name“ от сървъра? Това действие не може да бъде отменено.';
  }

  @override
  String get itemDeleted => 'Елементът е изтрит';

  @override
  String get noPlayableTrailerFound =>
      'Няма намерен трейлър за възпроизвеждане.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Неподдържан формат на книгата: .$extension';
  }

  @override
  String get audioTrack => 'Аудио запис';

  @override
  String get noOtherAudioTracks => 'Няма други аудиопътеки';

  @override
  String get subtitleTrack => 'Запис със субтитри';

  @override
  String get none => 'Без';

  @override
  String get downloadSubtitlesLabel => 'Изтегляне на субтитри...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Търсете с помощта на плъгина OpenSubtitles';

  @override
  String get downloadSubtitles => 'Изтегляне на субтитри';

  @override
  String get searchingSubtitles => 'Търсене на субтитри…';

  @override
  String get fetchingSubtitles => 'Зареждане на субтитри';

  @override
  String get downloadingSubtitle => 'Изтегляне на субтитри…';

  @override
  String get selectedSubtitleInvalid => 'Избраният субтитър е невалиден.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Изтеглени и избрани субтитри: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Субтитрите са изтеглени. Може да отнеме известно време, докато се появи, докато Jellyfin опреснява елемента.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Няма намерени отдалечени субтитри за $language.';
  }

  @override
  String get selectVersion => 'Изберете Версия';

  @override
  String versionNumber(int number) {
    return 'Версия $number';
  }

  @override
  String get downloadAllQuality => 'Изтеглете всички — качество';

  @override
  String get downloadQuality => 'Качество на изтегляне';

  @override
  String get downloadQualityHigh => 'високо';

  @override
  String get downloadQualityMedium => 'Среден';

  @override
  String get downloadQualityLow => 'ниско';

  @override
  String get downloadQualityMobile => 'Мобилен';

  @override
  String get originalFileNoReencoding =>
      'Оригинален файл, без повторно кодиране';

  @override
  String get originalFilesNoReencoding =>
      'Оригинални файлове, без повторно кодиране';

  @override
  String get noEpisodesLoaded => 'Няма заредени епизоди';

  @override
  String get downloadScopeTitle => 'Какво да се изтегли';

  @override
  String get downloadAllEpisodes => 'Всички епизоди';

  @override
  String get downloadUnwatchedEpisodes => 'Всички неизгледани епизоди';

  @override
  String get downloadAllMovies => 'Всички филми';

  @override
  String get downloadUnwatchedMovies => 'Всички неизгледани филми';

  @override
  String get downloadAllItems => 'Всички елементи';

  @override
  String get downloadUnwatchedItems => 'Всички неизгледани елементи';

  @override
  String get downloadScopeLoading => 'Зареждане на елементите...';

  @override
  String get downloadScopeLoadFailed =>
      'Неуспешно зареждане на елементите за изтегляне';

  @override
  String downloadEstimateTotal(String size) {
    return 'Общо ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received от $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'Общо $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count с неизвестен размер';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Изтегля се $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Изтриване на изтеглените файлове';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Изтриване на локални файлове за $typeLabel?\n\nТова ще освободи място за съхранение. Можете да изтеглите отново по-късно.';
  }

  @override
  String get downloadedFilesDeleted => 'Изтеглените файлове са изтрити';

  @override
  String get failedToDeleteFiles => 'Неуспешно изтриване на файлове';

  @override
  String get deleteFiles => 'Изтриване на файлове';

  @override
  String get director => 'ДИРЕКТОР';

  @override
  String get starring => 'В РОЛИТЕ';

  @override
  String get directors => 'РЕЖИСЬОРИ';

  @override
  String get writer => 'СЦЕНАРИСТ';

  @override
  String get writers => 'СЦЕНАРИСТИ';

  @override
  String get episodeDirector => 'Режисьор на епизода';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Режисьор на епизода)';
  }

  @override
  String get episodeWriter => 'Сценарист на епизода';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Сценарист на епизода)';
  }

  @override
  String get guestStar => 'Гост-звезда';

  @override
  String guestStarWithRole(String role) {
    return '$role (Гост-звезда)';
  }

  @override
  String get studio => 'СТУДИО';

  @override
  String studioMoreCount(int count) {
    return '+$count още';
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
    return 'Епизод $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Глава $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count песни',
      one: '1 песен',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count глави',
      one: '1 глава',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Роден $date';
  }

  @override
  String died(String date) {
    return 'Почина $date';
  }

  @override
  String age(int age) {
    return 'Възраст $age';
  }

  @override
  String get showLess => 'Покажи по-малко';

  @override
  String get readMore => 'Прочетете повече';

  @override
  String get shuffle => 'Разбъркай';

  @override
  String get shuffleAll => 'Разбъркване на всички';

  @override
  String get shuffleAllMusic => 'Разбъркване на цялата музика';

  @override
  String get carSignInPrompt => 'Влезте в Moonfin на телефона си';

  @override
  String get carServerUnreachable => 'Сървърът не е достъпен';

  @override
  String get carListenNow => 'Слушайте сега';

  @override
  String get carRecentlyPlayed => 'Наскоро слушани';

  @override
  String get carInstantMix => 'Моментален микс';

  @override
  String downloadsCount(int count) {
    return '$count изтегляния';
  }

  @override
  String get perfectMatch => 'Перфектно съвпадение';

  @override
  String get aiTranslated => 'Преведено с AI';

  @override
  String get machineTranslated => 'Машинен превод';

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
    return 'Отдалечените субтитри $action изискват Jellyfin разрешение за управление на субтитри за този потребител.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Този елемент не може да бъде намерен на сървъра за отдалечени субтитри $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Отдалеченият субтитър $action не бе успешен: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Отдалечените субтитри $action са неуспешни (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Неуспешно $action отдалечени субтитри.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'всички изтеглени епизоди за „$name“';
  }

  @override
  String get deleteSeasonFiles => 'всички изтеглени епизоди през този сезон';

  @override
  String get stillWatching => 'Все още гледате?';

  @override
  String get unableToLoadTrailerStream =>
      'Не може да се зареди поток от трейлър.';

  @override
  String get trailerTimedOut =>
      'Времето за изчакване на трейлъра изтече при зареждане.';

  @override
  String get playbackFailedForTrailer =>
      'Неуспешно възпроизвеждане на този трейлър.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Предаването не е налично по време на офлайн възпроизвеждане.';

  @override
  String castActionFailed(String label, String error) {
    return 'Неуспешно действие $label: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Неуспешно задаване на звука на предаване: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Контроли';
  }

  @override
  String get deviceVolume => 'Сила на звука на устройството';

  @override
  String get unavailable => 'Недостъпен';

  @override
  String get pause => 'Пауза';

  @override
  String get syncPosition => 'Позиция за синхронизиране';

  @override
  String stopCast(String label) {
    return 'Спри $label';
  }

  @override
  String get playerQueue => 'Опашка за възпроизвеждане';

  @override
  String get playerPreviousQueueItem => 'Предишен елемент в опашката';

  @override
  String get playerNextQueueItem => 'Следващ елемент в опашката';

  @override
  String get queueIsEmpty => 'Опашката е празна';

  @override
  String trackNumber(int number) {
    return 'Проследяване на $number';
  }

  @override
  String get remotePlayback => 'Дистанционно възпроизвеждане';

  @override
  String get castingToGoogleCast => 'Предаване към Google Cast';

  @override
  String get castingViaAirPlay => 'Предаването чрез AirPlay';

  @override
  String get castingViaDlna => 'Предаването чрез DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds секунди';
  }

  @override
  String get longPressToUnlock => 'Натиснете дълго за отключване';

  @override
  String get off => 'Изкл.';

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
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Закъснение на звука';

  @override
  String delayMinusMs(int value) {
    return '-$valueмс';
  }

  @override
  String delayPlusMs(int value) {
    return '+$valueмс';
  }

  @override
  String get subtitleDelay => 'Забавяне на субтитрите';

  @override
  String get reset => 'Нулиране';

  @override
  String get unknown => 'Неизвестен';

  @override
  String get unknownSize => 'Неизвестен размер';

  @override
  String get unknownCodec => 'Неизвестен кодек';

  @override
  String get playbackInformation => 'Информация за възпроизвеждане';

  @override
  String get showMpvStats => 'Показване на статистиката на mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Скриване на статистиката на mpv (Shift+I)';

  @override
  String get showPlaybackStats =>
      'Показване на статистиката за възпроизвеждане';

  @override
  String get hidePlaybackStats => 'Скриване на статистиката за възпроизвеждане';

  @override
  String get playbackStatsNetworkActivity => 'Мрежова активност';

  @override
  String get playbackStatsBufferHealth => 'Състояние на буфера';

  @override
  String get playbackStatsBufferMemory => 'Буферна памет';

  @override
  String get playbackStatsRebuffers => 'Повторни буферирания';

  @override
  String get keyboardShortcutsTitle => 'Клавишни комбинации';

  @override
  String get keyboardShortcutsSubtitle =>
      'Клавиши за приложението, видеоплейъра и четеца';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Натиснете ? или F1, докато се възпроизвежда видео, за да видите този списък, без да напускате плейъра.';

  @override
  String get keyboardShortcutsSectionApp => 'Навсякъде';

  @override
  String get keyboardShortcutsSectionAppScope => 'На всеки екран';

  @override
  String get keyboardShortcutsSectionPlayer => 'Видеоплейър';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Докато е отворено видео, при възпроизвеждане или на пауза';

  @override
  String get keyboardShortcutsSectionReader => 'Четец за книги и комикси';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Докато четете книга или комикс';

  @override
  String get keyNameArrowKeys => 'Стрелки';

  @override
  String get keyNameSpace => 'Интервал';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Изтриване';

  @override
  String get keyNameDelete => 'Изтриване';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Начало';

  @override
  String get keyNameEnd => 'Край';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Колелце на мишката';

  @override
  String get shortcutMoveFocus => 'Придвижване между елементите';

  @override
  String get shortcutActivate => 'Отваряне на избрания елемент';

  @override
  String get shortcutGoBack => 'Връщане назад';

  @override
  String get shortcutToggleFullscreen =>
      'Включване или изключване на цял екран';

  @override
  String get shortcutQuit => 'Изход от Moonfin';

  @override
  String get shortcutPlayPause => 'Възпроизвеждане или пауза';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Показване на контролите или възпроизвеждане/пауза, ако са показани';

  @override
  String get shortcutSeekBack =>
      'Превъртане назад (задръжте за по-големи скокове)';

  @override
  String get shortcutSeekForward =>
      'Превъртане напред (задръжте за по-големи скокове)';

  @override
  String get shortcutVolumeUp => 'Увеличаване на звука';

  @override
  String get shortcutVolumeDown => 'Намаляване на звука';

  @override
  String get shortcutMute => 'Изключване или включване на звука';

  @override
  String get shortcutToggleSubtitles =>
      'Включване или изключване на субтитрите';

  @override
  String get shortcutSlower => 'Забавяне';

  @override
  String get shortcutFaster => 'Ускоряване';

  @override
  String get shortcutPlaybackInfo =>
      'Показване на информация за възпроизвеждането';

  @override
  String get shortcutMpvStats =>
      'Включване или изключване на статистиката на mpv';

  @override
  String get shortcutRecropBlackBars => 'Повторно изрязване на черните ленти';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Изход от цял екран или спиране, ако не е на цял екран';

  @override
  String get shortcutHideControls => 'Скриване на контролите';

  @override
  String get shortcutStopPlayback => 'Спиране на възпроизвеждането';

  @override
  String get shortcutNextItem => 'Следващ елемент';

  @override
  String get shortcutPreviousItem => 'Предишен елемент';

  @override
  String get shortcutSkipSegment =>
      'Пропускане на интрото или надписите, когато се появи опцията';

  @override
  String get shortcutShowShortcuts => 'Показване на този списък';

  @override
  String get shortcutNextPage => 'Следваща страница';

  @override
  String get shortcutPreviousPage => 'Предишна страница';

  @override
  String get shortcutScrollPage =>
      'Превъртане на страницата (електронни книги)';

  @override
  String get shortcutFirstPage => 'Първа страница или начало на главата';

  @override
  String get shortcutLastPage => 'Последна страница или край на главата';

  @override
  String get shortcutZoom => 'Увеличаване или намаляване на мащаба (комикси)';

  @override
  String get shortcutResetZoom => 'Нулиране на мащаба (комикси)';

  @override
  String get playback => 'Възпроизвеждане';

  @override
  String get playMethod => 'Метод на игра';

  @override
  String get directPlay => 'Директна игра';

  @override
  String get directStream => 'Директен поток';

  @override
  String get transcoding => 'Транскодиране';

  @override
  String get transcodeReasons => 'Причини за прекодиране';

  @override
  String get player => 'Плейър';

  @override
  String get container => 'Контейнер';

  @override
  String get bitrate => 'Скорост на предаване';

  @override
  String get video => 'видео';

  @override
  String get resolution => 'Резолюция';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Видеорендерер';

  @override
  String get videoRendererDescription =>
      'Системният прозорец осигурява най-плавно движение и изпраща HDR към дисплея без промяна. Опитайте друга опция, ако има проблеми с видеото.';

  @override
  String get videoRendererNativeWindow => 'Системен прозорец (препоръчително)';

  @override
  String get videoRendererNativeHdrOnly => 'Системен прозорец само за HDR';

  @override
  String get videoRendererInApp => 'В приложението (остаряло)';

  @override
  String get track => 'Писта';

  @override
  String get channels => 'Канали';

  @override
  String get format => 'Форматиране';

  @override
  String get external => 'Външен';

  @override
  String get embedded => 'Вграден';

  @override
  String castSessionError(String protocol) {
    return '$protocol грешка в сесията';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Неуспешно зареждане на подробности за книгата: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Рендирането на EPUB в приложението все още не е налично на тази платформа.';

  @override
  String get bookReadingUnavailableTitle =>
      'Книгите не могат да се четат на Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Отворете заглавието в Moonfin на телефон, таблет или компютър, за да го прочетете. Аудиокнигите се възпроизвеждат и тук.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Този формат (.$extension) все още не може да бъде изобразен в приложението.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Вграденото изобразяване на документи не е налично на тази платформа.';

  @override
  String get couldNotOpenExternalViewer =>
      'Не може да се отвори външен визуализатор.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Неуспешно отваряне на четеца в приложението: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Отметката вече е запазена в $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Добавена отметка: $label';
  }

  @override
  String get noBookmarksYet =>
      'Все още няма отметки.\nДокоснете иконата на отметка, докато четете, за да запазите позицията си.';

  @override
  String get noTableOfContentsAvailable => 'Няма налично съдържание';

  @override
  String pageLabel(int number) {
    return 'Страница $number';
  }

  @override
  String get position => 'Позиция';

  @override
  String get bookReader => 'Четец на книги';

  @override
  String formatExtension(String extension) {
    return 'Формат: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% прочетено';
  }

  @override
  String get updating => 'Актуализиране...';

  @override
  String get markUnread => 'Отбележете като непрочетено';

  @override
  String get markAsRead => 'Маркирайте като прочетено';

  @override
  String get reloadReader => 'Презаредете Reader';

  @override
  String get noPagesFound => 'Няма намерени страници.';

  @override
  String get failedToDecodePageImage =>
      'Неуспешно декодиране на изображението на страницата.';

  @override
  String resetZoom(String zoom) {
    return 'Нулиране на мащаба (${zoom}x)';
  }

  @override
  String get singlePage => 'Единична страница';

  @override
  String get twoPageSpread => 'Разширение от две страници';

  @override
  String get addBookmark => 'Добавяне на отметка';

  @override
  String get bookmarksEllipsis => 'Отметки...';

  @override
  String get markedAsRead => 'Означено като прочетено';

  @override
  String get markedAsUnread => 'Означено като непрочетено';

  @override
  String failedToUpdateReadState(String error) {
    return 'Неуспешно актуализиране на състоянието на четене: $error';
  }

  @override
  String get themeSystem => 'Тема: Система';

  @override
  String get themeLight => 'Тема: Светлина';

  @override
  String get themeDark => 'Тема: Тъмно';

  @override
  String get themeSepia => 'Тема: Сепия';

  @override
  String get invertColorsFixedLayout =>
      'Инвертиране на цветовете (фиксирано оформление)';

  @override
  String get invertColorsPdf => 'Инвертиране на цветовете (PDF)';

  @override
  String get preparingInAppReader => 'Подготвя се четец в приложението...';

  @override
  String get pdfDataNotAvailable => 'PDF данните не са налични.';

  @override
  String get readerFallbackModeActive => 'Резервният режим на четеца е активен';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Тази платформа не може да хоства вградената машина за документи за $extension файлове.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Използвайте Reload Reader след превключване към поддържана целева платформа (Android, iOS, macOS).';

  @override
  String get openExternally => 'Отворете външно';

  @override
  String get noEpubChaptersFound => 'Няма намерени EPUB глави.';

  @override
  String get readerNotReady => 'Читателят не е готов.';

  @override
  String get seriesRecordings => 'Записи от сериали';

  @override
  String get now => 'Сега';

  @override
  String get sports => 'Спорт';

  @override
  String get news => 'Новини';

  @override
  String get kids => 'деца';

  @override
  String get premiere => 'Премиера';

  @override
  String get guideRepeatBadge => 'Повторете';

  @override
  String get guideTimeline => 'Ръководство Хронология';

  @override
  String failedToLoadGuide(String error) {
    return 'Неуспешно зареждане на ръководството: $error';
  }

  @override
  String get noChannelsFound => 'Няма намерени канали';

  @override
  String get noProgramData => 'Няма данни за програмата';

  @override
  String get liveBadge => 'НА ЖИВО';

  @override
  String get liveTvJumpToLive => 'Към излъчването на живо';

  @override
  String guideNextProgram(String time, String title) {
    return 'Следва: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'остават $minutes мин';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'остават $hours ч';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'остават $hours ч $minutes мин';
  }

  @override
  String get movie => 'Филм';

  @override
  String get removedFromFavoriteChannels => 'Премахнато от любимите канали';

  @override
  String get addedToFavoriteChannels => 'Добавен към любими канали';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Неуспешно актуализиране на любимия канал';

  @override
  String get unfavoriteChannel => 'Нелюбим канал';

  @override
  String get favoriteChannel => 'Любим канал';

  @override
  String get record => 'Запис';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Следващ запис на сериала: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Записът на сериала е насрочен, но в ТВ програмата няма предстоящи епизоди';

  @override
  String get seriesRecordingSkipsShowing =>
      'Записът на сериала ще пропусне това излъчване';

  @override
  String get seriesRecordingEpisodesQuestion => 'Кои епизоди да се записват?';

  @override
  String get seriesRecordingAllEpisodes => 'Всички епизоди';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Всяко излъчване, включително повторенията';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Епизоди, които не са записани';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Пропуска епизодите, които вече са в библиотеката ви, и записва всеки епизод само веднъж';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Само нови епизоди';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Само първи излъчвания, без повторения';

  @override
  String get seriesRecordingSettings => 'Настройки за запис на сериала';

  @override
  String get seriesRecordingUpdated => 'Записът на сериала е обновен';

  @override
  String get failedToUpdateSeriesRecording =>
      'Неуспешно актуализиране на записа на сериала';

  @override
  String get recordCurrentEpisode => 'Записване на този епизод';

  @override
  String get recordCurrentProgram => 'Записване на това предаване';

  @override
  String get cancelCurrentRecording => 'Отмяна на този запис';

  @override
  String get cancelRecordingAction => 'Отказ от записване';

  @override
  String get programSetToRecord => 'Програмата е настроена за запис';

  @override
  String get recordingCancelled => 'Записването е отменено';

  @override
  String get unableToCreateRecording => 'Не може да се създаде запис';

  @override
  String get recordSeries => 'Записване на сериала';

  @override
  String get seriesSetToRecord => 'Сериалът е насрочен за запис';

  @override
  String get seriesRecordingCancelled => 'Записът на сериала е отменен';

  @override
  String get unableToCreateSeriesRecording =>
      'Неуспешно създаване на запис на сериал';

  @override
  String get watch => 'Гледай';

  @override
  String get watchChannelLive => 'Гледайте канала на живо';

  @override
  String get liveTvWatchFromStart => 'Гледайте от началото';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Това предаване се записва в момента, така че можете да го гледате отначало.';

  @override
  String get close => 'Затвори';

  @override
  String failedToPlayChannel(String name) {
    return 'Неуспешно пускане на $name';
  }

  @override
  String get playbackStreamLost =>
      'Възпроизвеждането спря и не можа да бъде възстановено.';

  @override
  String get playbackVideoUnsupported =>
      'Това устройство не може да възпроизведе този видеоформат. Опитайте с външен плейър.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Повторно свързване… ($attempt от $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Съгласуване на дисплея с $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Зареждане на потока...';

  @override
  String get playerStoppingPrevious =>
      'Спиране на предишното възпроизвеждане...';

  @override
  String get playerRestoringPosition => 'Възстановяване на позицията...';

  @override
  String get failedToLoadRecordings => 'Неуспешно зареждане на записи';

  @override
  String get scheduledInNext24Hours => 'Насрочено за следващите 24 часа';

  @override
  String get recentRecordings => 'Последни записи';

  @override
  String get tvSeries => 'Телевизионен сериал';

  @override
  String get failedToLoadSchedule => 'Неуспешно зареждане на графика';

  @override
  String get noScheduledRecordings => 'Няма планирани записи';

  @override
  String get cancelRecording => 'Отмяна на записа?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Да се ​​отмени ли планираният запис на „$name“?';
  }

  @override
  String get no => 'Не';

  @override
  String get yesCancel => 'Да, Отказ';

  @override
  String get failedToCancelRecording => 'Анулирането на записа не бе успешно';

  @override
  String get failedToLoadSeriesRecordings =>
      'Неуспешно зареждане на записи на серии';

  @override
  String get noSeriesRecordings => 'Няма записи на сериали';

  @override
  String get cancelSeriesRecording => 'Отменете записа на серия';

  @override
  String get cancelSeriesRecordingQuestion => 'Анулиране на записа на серия?';

  @override
  String stopRecordingName(String name) {
    return 'Спиране на записа на „$name“?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Неуспешно отменяне на записа на серия';

  @override
  String get searchThisLibrary => 'Търсене в тази библиотека...';

  @override
  String get searchEllipsis => 'Търсене...';

  @override
  String noResultsForQuery(String query) {
    return 'Няма резултати за „$query“';
  }

  @override
  String searchFailedError(String error) {
    return 'Неуспешно търсене: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Търсенето продължава в $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Тип акаунт Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Местен';

  @override
  String get savedMedia => 'Запазени медии';

  @override
  String get tvShows => 'ТВ предавания';

  @override
  String get music => 'Музика';

  @override
  String get musicAlbums => 'Музикални албуми';

  @override
  String get noMediaInFilter => 'Няма медия в този филтър';

  @override
  String get noDownloadedMediaYet => 'Все още няма изтеглени медии';

  @override
  String get browseLibrary => 'Преглед на библиотеката';

  @override
  String get deleteDownload => 'Изтриване на изтеглянето';

  @override
  String removeItemAndFiles(String name) {
    return 'Да се ​​премахнат ли „$name“ и неговите файлове?';
  }

  @override
  String tracksCount(int count) {
    return '$count песни';
  }

  @override
  String get album => 'Албум';

  @override
  String get playAlbum => 'Възпроизвеждане на албум';

  @override
  String failedToLoadAlbum(String error) {
    return 'Неуспешно зареждане на албума: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Няма намерени изтеглени записи за $name.';
  }

  @override
  String get season => 'Сезон';

  @override
  String get errorLoadingEpisodes => 'Грешка при зареждане на епизоди';

  @override
  String get noDownloadedEpisodes => 'Няма изтеглени епизоди';

  @override
  String get deleteEpisode => 'Изтриване на епизод';

  @override
  String removeName(String name) {
    return 'Премахване на „$name“?';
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
    return 'Епизод $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Епизод $first-$last';
  }

  @override
  String get seriesNotFound => 'Серията не е намерена';

  @override
  String get errorLoadingSeries => 'Грешка при зареждането на серията';

  @override
  String get downloadedEpisodes => 'Изтеглени епизоди';

  @override
  String seasonNumber(int number) {
    return 'Сезон $number';
  }

  @override
  String seasonChip(int number) {
    return 'С$number';
  }

  @override
  String get specials => 'Специални';

  @override
  String get deleteSeason => 'Изтриване на сезон';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Да се ​​изтрият ли всички изтеглени епизоди в $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епизода',
      one: '1 епизод',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Управление на съхранението';

  @override
  String get storageBreakdown => 'Разбивка на хранилището';

  @override
  String get downloadedItems => 'Изтеглени елементи';

  @override
  String get activeDownloads => 'Активни изтегляния';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента',
      one: '$count елемент',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used от $limit';
  }

  @override
  String get savedMediaSelectItems => 'Избор на елементи';

  @override
  String get savedMediaNoDownloads => 'Все още няма нищо запазено';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Стартираните изтегляния се появяват тук и се възпроизвеждат без връзка.';

  @override
  String get savedMediaNoActiveDownloads => 'В момента нищо не се изтегля';

  @override
  String get savedMediaNoResults =>
      'Няма изтегляния, които да отговарят на това търсене';

  @override
  String get savedMediaPlayFromStart => 'Възпроизвеждане отначало';

  @override
  String get savedMediaGoToDetails => 'Към подробностите';

  @override
  String get savedMediaDeleteDownload => 'Изтриване на изтеглянето';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Изтриване на $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изтриване на $count епизода',
      one: 'Изтриване на $count епизод',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Отваряне на сериала';

  @override
  String get savedMediaPlayNextUnwatched =>
      'Възпроизвеждане на следващия неизгледан епизод';

  @override
  String get savedMediaRead => 'Прочетете';

  @override
  String get savedMediaCancelDownload => 'Отмяна на изтеглянето';

  @override
  String get sortBySize => 'Размер';

  @override
  String get sortByName => 'Име';

  @override
  String get sortByDateAdded => 'Дата на добавяне';

  @override
  String get storageLimit => 'Лимит за съхранение';

  @override
  String get noLimit => 'Без ограничение';

  @override
  String get deleteAllDownloads => 'Изтриване на всички изтегляния';

  @override
  String get deleteAllDownloadsWarning =>
      'Това ще премахне всички изтеглени медийни файлове и не може да бъде отменено.';

  @override
  String get deleteAll => 'Изтриване на всички';

  @override
  String get deleteSelected => 'Изтриване на избраното';

  @override
  String deleteSelectedCount(int count) {
    return 'Да се ​​изтрият ли $count изтеглените елементи?';
  }

  @override
  String get musicAndAudiobooks => 'Музика и аудиокниги';

  @override
  String get images => 'Изображения';

  @override
  String get database => 'База данни';

  @override
  String ofStorageLimit(String limit) {
    return 'от $limit лимит';
  }

  @override
  String get settings => 'Настройки';

  @override
  String get settingsSearchHint => 'Търсене в настройките';

  @override
  String get authentication => 'Удостоверяване';

  @override
  String get autoLoginServerManagement =>
      'Автоматично влизане, управление на сървъра';

  @override
  String get pinCode => 'PIN код';

  @override
  String get setUpPinCodeProtection => 'Настройте защита с ПИН код';

  @override
  String get parentalControls => 'Родителски контрол';

  @override
  String get contentRatingRestrictions =>
      'Ограничения за оценка на съдържанието';

  @override
  String get bitRateResolutionBehavior => 'Битрейт, резолюция, поведение';

  @override
  String get languageSizeAppearance => 'Език, размер, външен вид';

  @override
  String get qualityStorage => 'Качество, съхранение';

  @override
  String get mediaRequestIntegration => 'Интегриране на медийни заявки';

  @override
  String get switchServer => 'Превключване на сървър';

  @override
  String get signOut => 'Излезте';

  @override
  String get versionLicenses => 'Версия, лицензи';

  @override
  String get account => 'акаунт';

  @override
  String get signInAndSecurity => 'Вход и сигурност';

  @override
  String get administration => 'Администрация';

  @override
  String get serverSettingsUsersLibraries =>
      'Настройки на сървъра, потребители, библиотеки';

  @override
  String get customization => 'Персонализиране';

  @override
  String get themeAndLayout => 'Тема и оформление';

  @override
  String get videoAndSubtitles => 'Видео и субтитри';

  @override
  String get pluginAndRequests => 'Плъгин и заявки';

  @override
  String get customizeAccountPlaybackInterface =>
      'Персонализирайте поведението на акаунта, възпроизвеждането и интерфейса';

  @override
  String optionsCount(int count) {
    return '$count опции';
  }

  @override
  String get themeAndAppearance => 'Тема и външен вид';

  @override
  String get focusBorderColor => 'Цвят на рамката на фокуса';

  @override
  String get focusColorThemeDefault => 'По подразбиране за темата';

  @override
  String get watchedIndicators => 'Наблюдавани индикатори';

  @override
  String get showPosterLabels => 'Етикети на постерите';

  @override
  String get showPosterLabelsSubtitle =>
      'Показване на етикетите върху постерите, например 4K или HDR.';

  @override
  String get always => 'Винаги';

  @override
  String get mixedRowsOnly => 'Само смесени редове';

  @override
  String get hideUnwatched => 'Скриване на ненаблюдавани';

  @override
  String get episodesOnly => 'Само епизоди';

  @override
  String get never => 'Никога';

  @override
  String get focusExpansionAnimation => 'Анимация за разширяване на фокуса';

  @override
  String get desktopUiScale =>
      'Мащаб на потребителския интерфейс на работния плот';

  @override
  String get scaleFocusedCards =>
      'Мащабирайте фокусирани или задържани карти и плочки';

  @override
  String get seriesThumbnails => 'Сериални миниатюри';

  @override
  String get seriesThumbnailsDescription =>
      'Само епизоди: използвайте произведения на серията, които съответстват на всеки тип изображение на ред';

  @override
  String get homeRowInfoOverlay => 'Наслагване с информация за начален ред';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Показване на заглавие и метаданни, когато преглеждате началните редове';

  @override
  String get clockDisplay => 'Дисплей на часовника';

  @override
  String get inMenus => 'В менюта';

  @override
  String get inVideo => 'Във видео';

  @override
  String get seasonalEffects => 'Сезонни ефекти';

  @override
  String get seasonalEffectsDescription =>
      'Визуални ефекти и сезонни декорации';

  @override
  String get loadingAnimation => 'Анимация при зареждане';

  @override
  String get loadingAnimationDescription =>
      'Персонализиране на анимациите за зареждане в Moonfin';

  @override
  String get loadingAnimationConfiguration =>
      'Настройки на анимацията при зареждане';

  @override
  String get loadingAnimationImage => 'Изображение';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Лого на Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Въртящ се индикатор';

  @override
  String get loadingAnimationImageRunner => 'Бегач';

  @override
  String get loadingAnimationImageMoonPhases => 'Лунни фази';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Фази на Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Фази на Neonfin';

  @override
  String get loadingAnimationSize => 'Размер на анимацията';

  @override
  String get loadingAnimationSizeThumbnail => 'Миниатюра';

  @override
  String get loadingAnimationSizeSmall => 'малък';

  @override
  String get loadingAnimationSizeMedium => 'Среден';

  @override
  String get loadingAnimationSizeLarge => 'Голям';

  @override
  String get loadingAnimationPosition => 'Позиция на анимацията';

  @override
  String get loadingAnimationPositionTopLeft => 'Горе вляво';

  @override
  String get loadingAnimationPositionTopCenter => 'Горе в центъра';

  @override
  String get loadingAnimationPositionTopRight => 'Горе вдясно';

  @override
  String get loadingAnimationPositionMiddleLeft => 'В средата отляво';

  @override
  String get loadingAnimationPositionMiddle => 'В средата';

  @override
  String get loadingAnimationPositionMiddleRight => 'В средата отдясно';

  @override
  String get loadingAnimationPositionBottomLeft => 'Долу вляво';

  @override
  String get loadingAnimationPositionBottomCenter => 'Долу в центъра';

  @override
  String get loadingAnimationPositionBottomRight => 'Долу вдясно';

  @override
  String get loadingAnimationPositionBouncing => 'Подскачащ';

  @override
  String get loadingAnimationSpeed => 'Скорост на анимацията';

  @override
  String get loadingAnimationSpeedSlow => 'Бавно';

  @override
  String get loadingAnimationSpeedModerate => 'Умерена';

  @override
  String get loadingAnimationSpeedFast => 'Бърза';

  @override
  String get loadingAnimationSpeedUltra => 'Ултра';

  @override
  String get showLoadingAnimationText => 'Показване на текст';

  @override
  String get loadingAnimationPreview => 'Преглед';

  @override
  String get snow => 'сняг';

  @override
  String get fireworks => 'Фойерверки';

  @override
  String get confetti => 'Конфети';

  @override
  String get fallingLeaves => 'Падащи листа';

  @override
  String get seasonalChristmas => 'Коледа';

  @override
  String get seasonalPetals => 'Пролетни венчелистчета';

  @override
  String get seasonalFireflies => 'Светулки';

  @override
  String get seasonalHalloween => 'Хелоуин';

  @override
  String get seasonalDensity => 'Плътност';

  @override
  String get seasonalDensityLight => 'Лек';

  @override
  String get seasonalDensityNormal => 'нормално';

  @override
  String get seasonalDensityHeavy => 'Интензивен';

  @override
  String get seasonalFollower => 'Индикатор на фокуса';

  @override
  String get seasonalFollowerDescription =>
      'Празничен елемент, например планшетът за Хелоуин, следва избраното от вас в „Начало“';

  @override
  String get seasonalFollowerPointerDescription =>
      'Празничен елемент, като спиритическата показалка за Хелоуин, замества курсора на мишката в Начало';

  @override
  String get seasonalRow => 'Сезонен ред';

  @override
  String get seasonalRowDescription =>
      'Показване на ред с празнични филми от библиотеката ви, както и предложения от Seerr, когато има налични.';

  @override
  String get seasonalRowSubtitle => 'Сезонно';

  @override
  String get seasonalRowCountry => 'Държава';

  @override
  String get seasonalRowCountryAuto => 'Автоматично';

  @override
  String get countryUnitedStates => 'Съединени щати';

  @override
  String get countryCanada => 'Канада';

  @override
  String get seasonalRowCountryOther => 'други';

  @override
  String get seasonalRowHolidays => 'Празници';

  @override
  String get seasonalRowHolidaysHint =>
      'Премахнете отметката от празник, за да скриете реда му.';

  @override
  String get seasonalRowAllYear => 'Показване през цялата година';

  @override
  String get seasonalRowAllYearDescription =>
      'Показване на празничен ред и извън празничните дати — всеки ден различен отбелязан празник.';

  @override
  String get holidayNewYear => 'Нова година';

  @override
  String get holidayValentines => 'Свети Валентин';

  @override
  String get holidayEaster => 'Великден';

  @override
  String get holidayPride => 'Прайд';

  @override
  String get holidayHalloween => 'Хелоуин';

  @override
  String get holidayThanksgiving => 'Ден на благодарността';

  @override
  String get holidayChristmas => 'Коледни филми';

  @override
  String get holidayLunarNewYear => 'Лунна Нова година';

  @override
  String get holidayDiwali => 'Дивали';

  @override
  String get themeMusic => 'Тематична музика';

  @override
  String get playThemeMusicOnDetailPages =>
      'Пуснете тематична музика на страниците с подробности';

  @override
  String get themeMusicVolume => 'Сила на музиката на темата';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Тематична музика на Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Играйте, докато сърфирате в началния екран';

  @override
  String get loopThemeMusic => 'Повтаряне на тематичната музика';

  @override
  String get loopThemeMusicSubtitle =>
      'Повтаряне на записа вместо еднократно възпроизвеждане';

  @override
  String get detailsBackgroundBlur => 'Замъгляване на фона на детайлите';

  @override
  String get detailsBackgroundOpacity => 'Непрозрачност на фона';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Замъгляване на фона при сърфиране';

  @override
  String get maxStreamingBitrate => 'Макс. поточен битрейт';

  @override
  String get maxResolution => 'Максимална разделителна способност';

  @override
  String get playerZoomMode => 'Режим на мащабиране на играча';

  @override
  String get settingsScrollWheelAction => 'Колелце на мишката';

  @override
  String get settingsScrollWheelActionDescription =>
      'Изберете какво прави превъртането с колелцето на мишката върху видеото по време на възпроизвеждане.';

  @override
  String get scrollWheelActionOff => 'Изкл.';

  @override
  String get scrollWheelActionSeek => 'Превъртане (напред / назад)';

  @override
  String get scrollWheelActionVolume => 'Сила на звука';

  @override
  String get playerTooltipVolume => 'Сила на звука';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Автоматично изрязване';

  @override
  String get cropBlackBars => 'Изрязване на черните ленти';

  @override
  String get settingsCropBlackBarsDescription =>
      'Открива вградените черни ленти след началото на възпроизвеждането, изрязва ги и запълва екрана. Изрежете отново от бутона за мащабиране в плейъра.';

  @override
  String get cropBlackBarsRecropInterval => 'Интервал за повторно изрязване';

  @override
  String get cropBlackBarsOnce => 'Веднъж в началото';

  @override
  String get cropBlackBarsEverySecond => 'Всяка секунда';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Проследява промените в съотношението на страните по време на възпроизвеждане.';

  @override
  String get playerRecroppingBlackBars => 'Повторно изрязване на черните ленти';

  @override
  String get playerBlackBarsCropped => 'Черните ленти са изрязани';

  @override
  String get playerNoBlackBarsFound => 'Не са открити черни ленти';

  @override
  String get playerBlackBarsNotDetected =>
      'Черните ленти не можаха да бъдат открити. Опитайте отново в по-светла сцена';

  @override
  String get stretch => 'Разтягане';

  @override
  String get refreshRateSwitching => 'Превключване на скоростта на опресняване';

  @override
  String get disabled => 'Изключено';

  @override
  String get manual => 'Ръчно';

  @override
  String get autoDetect => 'Автоматично разпознаване';

  @override
  String get scaleOnTv => 'Мащаб по телевизията';

  @override
  String get scaleOnDevice => 'Мащаб на устройството';

  @override
  String get trickPlay => 'Игра на трикове';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Показване на миниатюри за визуализация при търсене';

  @override
  String get trickplayDisplayStyleSingle => 'Единично миниизображение';

  @override
  String get trickplayDisplayStyleStrip => 'Филмова лента';

  @override
  String get trickplayModeFull => 'Цял екран';

  @override
  String get trickplaySettingsPreviewHint =>
      'Преместете плъзгача, за да видите предварителен преглед при превъртане';

  @override
  String get trickplayPreviewScale => 'Размер на прегледа';

  @override
  String get trickplayVerticalOffset => 'Разстояние от лентата за превъртане';

  @override
  String get trickplayFollowScrubPosition =>
      'Следване на позицията при превъртане';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Прегледът се движи по лентата за превъртане според позицията, вместо да остава в центъра';

  @override
  String get trickplayPauseWhileScrubbing => 'Пауза при превъртане';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Възпроизвеждането се поставя на пауза, докато превъртате, и продължава, когато натиснете „Възпроизвеждане“. Изключете тази опция, за да продължава и да прескача директно към новото място';

  @override
  String get showDescriptionOnPause => 'Показване на описание на пауза';

  @override
  String get dimVideoShowOverview =>
      'Затъмняване на видеото и показване на общ текст, докато е на пауза';

  @override
  String get showChapterMarkers => 'Маркери за глави';

  @override
  String get showChapterMarkersDescription =>
      'Отбелязване на началото на всяка глава върху лентата за превъртане';

  @override
  String get osdLockButton => 'Бутон за заключване на OSD';

  @override
  String get osdLockButtonDescription =>
      'Показване на бутон за заключване, който блокира въвеждането чрез докосване до дълго натискане';

  @override
  String get playerSwipeGestures => 'Плъзгане за звук и яркост';

  @override
  String get playerSwipeGesturesDescription =>
      'Плъзнете нагоре или надолу в плейъра, за да регулирате яркостта отляво и звука отдясно';

  @override
  String get playerSwipeSeek => 'Плъзгане за превъртане';

  @override
  String get playerSwipeSeekDescription =>
      'Плъзнете наляво или надясно в плейъра, за да превъртате назад или напред, докато контролите са скрити';

  @override
  String get invertGestureIndicators => 'Обръщане на индикаторите за жестове';

  @override
  String get invertGestureIndicatorsDescription =>
      'Показва визуалните индикатори за яркост и звук от същата или от противоположната страна на екрана спрямо плъзгането';

  @override
  String get gestureIndicatorSame => 'Същата';

  @override
  String get gestureIndicatorInverted => 'Противоположна';

  @override
  String get osdButtons => 'Бутони на плейъра';

  @override
  String get osdButtonsDescription =>
      'Изберете кои бутони да се показват в плейъра';

  @override
  String get osdButtonsSectionDescription =>
      'Контролите за възпроизвеждане винаги се показват. Всичко по-долу зависи от вас, като всеки тип устройство има собствен списък.';

  @override
  String get detailButtons => 'Бутони за действия';

  @override
  String get detailButtonsDescription =>
      'Изберете кои бутони да се показват на екрана с подробности';

  @override
  String get detailButtonsSectionDescription =>
      'Бутонът „Възпроизвеждане“ винаги е първи, а заключените бутони винаги се показват. Всичко останало зависи от вас, като всеки тип устройство има собствен списък.';

  @override
  String get actionButtonsOnScreen => 'Бутони за действия на екрана';

  @override
  String get actionButtonsOnScreenDescription =>
      'Изберете колко бутона за действие да се показват, преди останалите да се групират в менюто „Още действия“.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage показва най-много 5 бутона, Quick Look – 6, а Frost – 5 или 6 в зависимост от екрана. Останалите са под „Още“.';

  @override
  String get actionButtonsOnScreenAuto =>
      'Автоматично (по подразбиране за темата)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (само възпроизвеждане)';

  @override
  String get actionButtonsOnScreenAll => 'Всички (хоризонтално превъртане)';

  @override
  String get detailMetadata => 'Ред с метаданни';

  @override
  String get detailMetadataDescription =>
      'Изберете и подредете метаданните, които се показват на екрана с подробности';

  @override
  String get detailMetadataSectionDescription =>
      'Включвайте или изключвайте елементите с метаданни и подреждайте реда, в който се показват на екрана с подробности. Всеки тип устройство има собствен списък.';

  @override
  String get detailMetadataYear => 'Година на излизане';

  @override
  String get detailMetadataParentalRating => 'Възрастов рейтинг';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Времетраене и сезони';

  @override
  String get detailMetadataStatus => 'Състояние на серията';

  @override
  String get detailMetadataStatusSubtitle =>
      'Показва дали сериалът продължава, е приключил или се завръща';

  @override
  String get detailMetadataGenres => 'Жанрове';

  @override
  String get detailMetadataSeerrAvailability => 'Наличност в Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Показва статуса на заявката и наличността на съдържанието от Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Предстоящи епизоди';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Използва Sonarr и TMDB за показване на предстоящите дати на излизане';

  @override
  String get detailSections => 'Раздели';

  @override
  String get detailSectionsDescription =>
      'Изберете кои части от екрана с подробности да се показват';

  @override
  String get detailSectionsScreenDescription =>
      'Изброени са само секциите, които текущият стил на екрана с подробности може да показва. Ако скриете дадена секция, тя се скрива във всеки стил, който я съдържа.';

  @override
  String get detailSectionGroupHeader => 'Заглавна част';

  @override
  String get detailSectionGroupSections => 'Раздели';

  @override
  String get detailSectionGroupPerson => 'Страници на личности';

  @override
  String get detailSectionGroupCollection => 'Страници на колекции';

  @override
  String get detailSectionGroupOther => 'други';

  @override
  String get detailSectionLogo => 'Лого';

  @override
  String get detailSectionLogoSubtitle =>
      'Показва заглавието като текст, когато е изключено';

  @override
  String get detailSectionTagline => 'Слоган';

  @override
  String get detailSectionPoster => 'Плакат';

  @override
  String get detailSectionVersionBadge => 'Значка за версия';

  @override
  String get detailSectionUpNext => 'Следващ';

  @override
  String get detailSectionLyrics => 'Текст';

  @override
  String get detailSectionCast => 'Предаване';

  @override
  String get detailSectionCastSubtitle => 'Също и на страниците с колекции';

  @override
  String get detailSectionCrew => 'Режисьори и сценаристи';

  @override
  String get detailSectionStudios => 'Студия';

  @override
  String get detailSectionChapters => 'Глави';

  @override
  String get detailSectionExtras => 'Допълнения';

  @override
  String get detailSectionCollections => 'Колекции';

  @override
  String get detailSectionMoreLikeThis => 'Повече като това';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Също и подобни албуми и изпълнители';

  @override
  String get detailSectionMoreEpisodes => 'Още епизоди';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'На страниците на епизодите';

  @override
  String get detailSectionMediaInfo => 'Информация за медията';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Файл, потоци и проверка за директно възпроизвеждане';

  @override
  String get detailSectionSeerrGenresTags => 'Жанрове и етикети';

  @override
  String get detailSectionSeerrStats => 'Статистика';

  @override
  String get detailSectionSeerrStreaming => 'Стрийминг услуги';

  @override
  String get seerrStreamingOn => 'Налично в';

  @override
  String get detailSectionSeerrRecommendations => 'Препоръки';

  @override
  String get detailSectionSeerrSimilar => 'Подобни заглавия';

  @override
  String get detailSectionSeerrCollection => 'Банер на колекцията';

  @override
  String get detailSectionSeerrPersonAppearances => 'Участия';

  @override
  String get detailSectionSeerrPersonCrew => 'Участия в екипа';

  @override
  String get detailSectionPersonPagesSubtitle => 'На страниците на личности';

  @override
  String get detailSectionBiography => 'Биография';

  @override
  String get detailSectionBirthplace => 'Място на раждане';

  @override
  String get detailSectionPersonLinks => 'Връзки';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB и социални мрежи';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Показва се на страниците, които стилът Minimalist оставя на Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Гост-участия';

  @override
  String get detailSectionMusicVideos => 'Музикални видеоклипове';

  @override
  String get detailSectionPlaylistOrder => 'Ред в плейлиста';

  @override
  String get detailSectionBookGenres => 'Жанрове на книгата';

  @override
  String get detailSectionPhotoExif => 'Подробности за снимката';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Следващ: $date (С$season:Е$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Днес';

  @override
  String get upcomingEpisodeTomorrow => 'Утре';

  @override
  String get radarrCalendarRow => 'Предстоящи филми (Radarr)';

  @override
  String get sonarrCalendarRow => 'Предстоящи сериали (Sonarr)';

  @override
  String get mergedCalendarRow => 'Предстоящи премиери';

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
      other: 'След $days дни',
      one: 'Утре',
      zero: 'Днес',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Кино';

  @override
  String get calendarReleaseDigital => 'Дигитално';

  @override
  String get calendarReleasePhysical => 'Физическо издание';

  @override
  String get upcomingCalendars => 'Календари с предстоящи заглавия';

  @override
  String get upcomingCalendarsDescription =>
      'Изберете какво да показват редовете на Radarr и Sonarr.';

  @override
  String get radarrCalendarShowCinema =>
      'Показване на предстоящите кинопремиери';

  @override
  String get radarrCalendarShowDigital =>
      'Показване на предстоящи дигитални издания';

  @override
  String get radarrCalendarShowPhysical =>
      'Показване на предстоящи физически издания';

  @override
  String get calendarShowReleaseDate =>
      'Показване на датата на излизане на началния екран';

  @override
  String get radarrCalendarHideDownloaded =>
      'Скриване на филмите, които вече са на сървъра';

  @override
  String get sonarrCalendarShowEpisodeInfo =>
      'Показване на информация за епизода';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Скриване на епизодите, които вече са на сървъра';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Обединяване на календарите на Sonarr и Radarr';

  @override
  String get moveUp => 'Преместване нагоре';

  @override
  String get moveDown => 'Преместване надолу';

  @override
  String get buttonOrderHint =>
      'Използвайте стрелките, за да промените реда. С дистанционното бутоните наляво и надясно преместват маркирания бутон. Изключването на даден бутон го премества под останалите.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Показва се само докато сте в групово гледане';

  @override
  String get orientationLock => 'Заключване на ориентацията';

  @override
  String get fullscreen => 'Цял екран';

  @override
  String get audioBehavior => 'Аудио поведение';

  @override
  String get downmixToStereo => 'Смесване към стерео';

  @override
  String get defaultAudioLanguage => 'Аудио език по подразбиране';

  @override
  String get fallbackAudioLanguage => 'Резервен език на звука';

  @override
  String get preferDefaultAudioTrack =>
      'Предпочитане на аудиозаписа по подразбиране';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Избира аудиопътеката, маркирана по подразбиране във файла, преди съпоставяне на езиците.';

  @override
  String get preferAudioDescription => 'Предпочитане на записи с аудиоописание';

  @override
  String get preferAudioDescriptionDescription =>
      'Предпочитайте записите с аудиоописание пред обикновените.';

  @override
  String get autoServerDefault => 'Автоматично (по подразбиране на сървъра)';

  @override
  String get english => 'английски';

  @override
  String get spanish => 'испански';

  @override
  String get french => 'френски';

  @override
  String get german => 'немски';

  @override
  String get italian => 'италиански';

  @override
  String get portuguese => 'португалски';

  @override
  String get japanese => 'японски';

  @override
  String get korean => 'корейски';

  @override
  String get chinese => 'китайски';

  @override
  String get russian => 'руски';

  @override
  String get arabic => 'арабски';

  @override
  String get hindi => 'хинди';

  @override
  String get dutch => 'холандски';

  @override
  String get swedish => 'шведски';

  @override
  String get norwegian => 'норвежки';

  @override
  String get danish => 'датски';

  @override
  String get finnish => 'финландски';

  @override
  String get polish => 'полски';

  @override
  String get ac3Passthrough => 'AC3 преминаване';

  @override
  String get dtsPassthrough => 'DTS преминаване';

  @override
  String get trueHdSupport => 'Поддръжка на TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS аудио само към AVR; изисква поддръжка на приемник и DTS изходна песен';

  @override
  String get settingsAudioFallbackCodec => 'Аудио резервен кодек';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Изберете целевия формат за прекодиране на многоканален звук, когато изходният поток не може да се възпроизведе директно или да премине без обработка.';

  @override
  String get transcodeAudioCodecs => 'Аудиокодеци за транскодиране';

  @override
  String get transcodeAudioCodecsDescription =>
      'Сървърът преобразува аудиото в тези формати, вместо да го изпраща без промяна.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Автоматично разпознаване\n(Препоръчително)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(По подразбиране)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Само стерео)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Ефективен)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Без загуби)';

  @override
  String get settingsMaxAudioChannels => 'Максимален брой аудиоканали';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Задайте максималния брой канали на вашата аудиосистема. Многоканалните потоци над този лимит ще бъдат смесени или прекодирани.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Автоматично разпознаване\n(Хардуер по подразбиране)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Моно';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Стерео';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Съраунд';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Квадрофоничен';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Съраунд';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Съраунд';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Съраунд';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Съраунд';

  @override
  String get settingsAudioPassthroughAdvanced => 'Преминаване (разширено)';

  @override
  String get settingsAudioCodecPassthrough => 'Кодек Passthrough';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Активирайте само формати, поддържани от вашия AVR или HDMI приемник.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 преминаване';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core Passthrough';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA Passthrough';

  @override
  String get settingsAudioPassthroughMode => 'Преминаване';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Как компресираният съраунд звук достига до телевизора или ресивъра ви.';

  @override
  String get settingsAudioDelayDecoded => 'Закъснение на аудиото (декодирано)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Прилага се за всяко видео, когато това устройство декодира аудиото. Отрицателната стойност възпроизвежда звука по-рано.';

  @override
  String get settingsAudioDelayPassthrough =>
      'Закъснение на аудиото (директно предаване)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Прилага се за всяко видео, когато аудиото се предава директно към вашия телевизор или ресивър. Отрицателната стойност възпроизвежда звука по-рано.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Изключено (винаги декодиране на това устройство)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Автоматично (според поддръжката на устройството)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Ръчно (изберете форматите по-долу)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Вашето устройство Apple само определя кое аудио достига до ресивъра ви без промяна. DTS и TrueHD винаги се декодират първо на устройството.';

  @override
  String get settingsAudioPassthroughOutput => 'Изход за директно предаване';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Определя как се пакетират битовите потоци за HDMI връзката. Опитайте пакетиране от приложението, ако директното предаване е без звук или със смущения на това устройство.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Автоматично, системно пакетиране (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Пакетиране от приложението (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Приложение (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Пакетиране от приложението само за TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Приложение (само TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Работи с повечето телевизори и ресивъри. Започнете оттук.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Опитайте тази опция, ако директното предаване е без звук или със смущения при „Автоматично“.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Опитайте тази опция, ако TrueHD се възпроизвежда без Atmos при „Автоматично“, но другите формати не се стартират при пакетиране от приложението.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Декодиране на директно предаване без звук';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Ако изходът не може да възпроизведе пътека с директно предаване и остане без звук, тя ще бъде декодирана на това устройство.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Смесване на цялото декодирано аудио в два канала.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Директно предаване на E-AC-3, включително Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Директно предаване на DTS-HD, включително DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Директно предаване на TrueHD, включително Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD Passthrough';

  @override
  String get settingsDetectedAudioCapabilities => 'Открити аудио възможности';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Все още няма налична моментна снимка на възможностите за изпълнение.';

  @override
  String get settingsAudioRouteLabel => 'Маршрут';

  @override
  String get settingsAudioDecodeLabel => 'Декодирай';

  @override
  String get settingsAudioPassthroughLabel => 'Преминаване';

  @override
  String get settingsAudioHdRoute => 'HD аудио маршрут';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Говорител';

  @override
  String get settingsAudioRouteHeadphones => 'Слушалки';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'Нощен режим';

  @override
  String get compressDynamicRange => 'Компресирайте динамичния диапазон';

  @override
  String get advancedMpv => 'Разширени mpv';

  @override
  String get enableCustomMpvConf => 'Активиране на потребителски mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Приложете указан от потребителя mpv.conf преди да започне възпроизвеждането';

  @override
  String get unsafeAdvancedMpvOptions => 'Небезопасни разширени mpv опции';

  @override
  String get unsafeMpvOptionsDescription =>
      'Позволете по-широк набор от mpv опции. Може да наруши поведението при възпроизвеждане.';

  @override
  String get hardwareDecoding => 'Хардуерно декодиране';

  @override
  String get hardwareDecodingSubtitle =>
      'Може да подобри производителността, но може да причини проблеми с възпроизвеждането на някои устройства.';

  @override
  String get nextUpAndQueuing => 'Следващ и на опашка';

  @override
  String get nextUpDisplay => 'Следващ дисплей';

  @override
  String get extended => 'Разширено';

  @override
  String get minimal => 'Минимална';

  @override
  String get nextUpTimeout => 'Време за изчакване на следващия';

  @override
  String secondsValue(int value) {
    return '$valueс';
  }

  @override
  String get mediaQueuing => 'Опашка за медии';

  @override
  String get autoQueueNextEpisodes =>
      'Автоматично нареждане на следващите епизоди';

  @override
  String get stillWatchingPrompt => 'Все още гледам подкана';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'След $episodes епизоди / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Възобновяване и пропускане';

  @override
  String get resumeRewind => 'Възобновяване Превъртане назад';

  @override
  String get unpauseRewind => 'Превъртане назад на пауза';

  @override
  String get fiveSeconds => '5 секунди';

  @override
  String get tenSeconds => '10 секунди';

  @override
  String get fifteenSeconds => '15 секунди';

  @override
  String get thirtySeconds => '30 секунди';

  @override
  String get skipBackLength => 'Пропускане на задната дължина';

  @override
  String get skipForwardLength => 'Прескачане на дължина напред';

  @override
  String get customMpvConfPath => 'Персонализиран mpv.conf път';

  @override
  String get notSetMpvConf =>
      'Не е зададено. Moonfin ще опита mpv.conf по подразбиране в папки app/data.';

  @override
  String get selectMpvConf => 'Изберете mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Настройките за стил (размер, цвят, отместване) се прилагат за базирани на текст субтитри (SRT, VTT, TTML). ASS/SSA субтитрите използват свой собствен вграден стил, освен ако „ASS/SSA Direct Play“ не е изключено. Растерните субтитри (PGS, DVB, VobSub) не могат да бъдат рестартирани.';

  @override
  String get defaultSubtitleLanguage => 'Език на субтитрите по подразбиране';

  @override
  String get subtitleDownloadLanguages => 'Езици за изтегляне на субтитри';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Езици за търсене при изтегляне на субтитри, до 5. „Автоматично“ търси на един език, избран според езика по подразбиране за субтитри или този на видеото.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Предпочитан вторичен език за субтитри';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Едновременно показване на втора пътека със субтитри. Менюто за субтитри тогава ще пита първо за основната или вторичната пътека';

  @override
  String get defaultToNoSubtitles => 'По подразбиране няма субтитри';

  @override
  String get turnOffSubtitlesByDefault =>
      'Изключете субтитрите по подразбиране';

  @override
  String get subtitleSize => 'Размер на субтитрите';

  @override
  String get primarySubtitleSlot => 'Основна пътека';

  @override
  String get secondarySubtitleSlot => 'Вторична пътека';

  @override
  String get secondarySubtitleTrack => 'Вторични субтитри';

  @override
  String get secondaryDelayAdjustment =>
      'Корекция на закъснението на вторичната пътека';

  @override
  String decreaseValue(String setting) {
    return 'Намаляване на $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Увеличаване на $setting';
  }

  @override
  String get textFillColor => 'Цвят на запълване на текст';

  @override
  String get backgroundColor => 'Цвят на фона';

  @override
  String get textStrokeColor => 'Цвят на текста';

  @override
  String get subtitleCustomization => 'Персонализиране на субтитрите';

  @override
  String get subtitleCustomizationDescription =>
      'Персонализирайте външния вид на субтитрите';

  @override
  String get subtitleMode => 'Режим на субтитрите';

  @override
  String get subtitleModeFlagged => 'Маркирани';

  @override
  String get subtitleModeAlways => 'Винаги';

  @override
  String get subtitleModeForeign => 'Чуждоезични';

  @override
  String get subtitleModeForced => 'Принудителни';

  @override
  String get subtitleModeFlaggedDescription =>
      'Възпроизвежда записите, маркирани в метаданните на медийния файл като „по подразбиране“ или „принудителни“.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Автоматично зарежда и показва субтитри при всяко пускане на видео.';

  @override
  String get subtitleModeForeignDescription =>
      'Автоматично включва субтитрите, ако аудиозаписът по подразбиране е на чужд език.';

  @override
  String get subtitleModeForcedDescription =>
      'Зарежда само субтитрите, изрично маркирани с флага „принудителни“ в метаданните.';

  @override
  String get subtitleModeNoneDescription =>
      'Напълно изключва автоматичното зареждане на субтитри.';

  @override
  String get fallbackSubtitleLanguage => 'Резервен език на субтитрите';

  @override
  String get subtitleStream => 'Поток на субтитрите';

  @override
  String get subtitlePreviewText =>
      'Бързата кафява лисица прескача мързеливото куче';

  @override
  String get verticalOffset => 'Вертикално отместване';

  @override
  String get pgsDirectPlay => 'Директна игра на PGS';

  @override
  String get directPlayPgsSubtitles => 'Директно пускане на PGS субтитри';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Директна игра';

  @override
  String get directPlayAssSsaSubtitles =>
      'Директно възпроизвеждане на ASS/SSA субтитри';

  @override
  String get white => 'Бяло';

  @override
  String get black => 'черен';

  @override
  String get yellow => 'Жълто';

  @override
  String get green => 'зелено';

  @override
  String get cyan => 'циан';

  @override
  String get red => 'червено';

  @override
  String get transparent => 'Прозрачен';

  @override
  String get semiTransparentBlack => 'Полупрозрачно черно';

  @override
  String get semiTransparentWhite => 'Полупрозрачно бяло';

  @override
  String get lightGray => 'Светлосив';

  @override
  String get darkGray => 'Тъмносив';

  @override
  String get blue => 'Син';

  @override
  String get magenta => 'Магента';

  @override
  String get global => 'Глобален';

  @override
  String get desktop => 'Работен плот';

  @override
  String get mobile => 'Мобилен';

  @override
  String get tv => 'телевизор';

  @override
  String loadedProfileSettings(String profile) {
    return 'Заредени са настройките на $profile профил.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Неуспешно зареждане на настройките на профила $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Синхронизирани локални настройки към $profile профил.';
  }

  @override
  String get syncing => 'Синхронизиране...';

  @override
  String resetProfileTitle(String profile) {
    return 'Нулиране на $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Това ще изтрие профила $profile от сървъра и ще върне всички синхронизирани настройки на това устройство към стойностите по подразбиране.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Това ще изтрие всички запазени профили от сървъра и ще върне всички синхронизирани настройки на това устройство към стойностите по подразбиране.';

  @override
  String profileReset(String profile) {
    return 'Профилът $profile е нулиран до стойностите по подразбиране.';
  }

  @override
  String get resetRatingsTitle => 'Нулиране на рейтингите?';

  @override
  String get resetRatingsDescription =>
      'Това ще върне всички настройки за рейтингите към стойностите по подразбиране, включително кои източници се показват и в какъв ред.';

  @override
  String get ratingsReset =>
      'Рейтингите са нулирани до стойностите по подразбиране.';

  @override
  String failedToResetProfile(String profile) {
    return 'Неуспешно нулиране на профила $profile.';
  }

  @override
  String get profileSyncHidden => 'Синхронизирането на профили е скрито';

  @override
  String get enablePluginSyncDescription =>
      'Активирайте синхронизирането на сървърни добавки в настройките на добавките, за да покажете контролите на профила тук.';

  @override
  String get quality => 'качество';

  @override
  String get defaultDownloadQuality => 'Качество на изтегляне по подразбиране';

  @override
  String get network => 'мрежа';

  @override
  String get wifiOnlyDownloads => 'Изтегляния само за WiFi';

  @override
  String get tvOfflineDownloads => 'Включване на офлайн изтегляния';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Показване на действия за изтегляне на страниците на заглавията';

  @override
  String get reportDownloadsActivity => 'Показване на изтеглянията на сървъра';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Позволете на администратора на сървъра да вижда вашите прекодирани изтегляния в таблото за управление';

  @override
  String get onlyDownloadOnWifi => 'Изтегляйте само когато сте свързани с WiFi';

  @override
  String get storage => 'Съхранение';

  @override
  String get storageUsed => 'Използвано място за съхранение';

  @override
  String get manage => 'Управлявайте';

  @override
  String get calculating => 'Изчислява се...';

  @override
  String get downloadLocation => 'Местоположение за изтегляне';

  @override
  String get defaultLabel => 'По подразбиране';

  @override
  String get sdCard => 'SD карта';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android позволява на Moonfin да записва само в собствените си папки, а това устройство няма преносимо хранилище. Включете „Запазване в папка Изтегляния“ по-горе, за да съхранявате изтеглянията на място, достъпно и за други приложения.';

  @override
  String get saveToDownloadsFolder => 'Запазване в папка за изтегляния';

  @override
  String get downloadsVisibleToOtherApps =>
      'Изтегляния/Moonfin — видими за други приложения';

  @override
  String get dangerZone => 'Опасна зона';

  @override
  String get clearAllDownloads => 'Изчистване на всички изтегляния';

  @override
  String get original => 'Оригинален';

  @override
  String get changeDownloadLocation =>
      'Промяна на местоположението за изтегляне';

  @override
  String get changeDownloadLocationDescription =>
      'Новите изтегляния ще бъдат запазени в избраната папка. Съществуващите изтегляния ще останат в текущото си местоположение и могат да се управляват от настройките за съхранение.';

  @override
  String get confirm => 'Потвърдете';

  @override
  String get cannotWriteToFolder =>
      'Не може да се записва в избраната папка. Моля, изберете друго местоположение или дайте разрешения за съхранение.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Запазване в папка за изтегляния?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Изтеглените медии ще бъдат запазени в Downloads/Moonfin на вашето устройство. Тези файлове ще бъдат видими за други приложения, като вашата галерия или музикален плейър.\n\nСъществуващите изтегляния ще останат в текущото си местоположение.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Транскодиране: оставащото време не е налично';

  @override
  String get enable => 'Активиране';

  @override
  String get clearAllDownloadsWarning =>
      'Това ще изтрие всички изтеглени медии и не може да бъде отменено.';

  @override
  String get clearAll => 'Изчистване на всички';

  @override
  String get navigationStyle => 'Стил на навигация';

  @override
  String get topBar => 'Горна лента';

  @override
  String get leftSidebar => 'Лява странична лента';

  @override
  String get showShuffleButton => 'Показване на бутона за разбъркване';

  @override
  String get showGenresButton => 'Показване на бутона за жанрове';

  @override
  String get showFavoritesButton => 'Показване на бутона за любими';

  @override
  String get showLiveTvButton => 'Показване на бутона „Телевизия на живо“';

  @override
  String get showDownloadsButton => 'Показване на бутона за изтегляния';

  @override
  String get showLibrariesInButton =>
      'Показване на библиотеки в лентата с инструменти';

  @override
  String get showLibrariesIndividually => 'Показване на библиотеките поотделно';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Показване на всяка библиотека като отделен бутон в лентата за навигация вместо в менюто „Библиотеки“';

  @override
  String get navbarAlwaysExpanded => 'Винаги разгънати надписи в навигацията';

  @override
  String get showSeerrButton => 'Показване на бутона Seerr';

  @override
  String get navbarOpacity => 'Непрозрачност на навигационната лента';

  @override
  String get navbarColor => 'Цвят на навигационната лента';

  @override
  String get mediaBarOverlayColor => 'Цвят на наслагването';

  @override
  String get mediaBarOverlayOpacity => 'Непрозрачност на наслагването';

  @override
  String get gray => 'Сив';

  @override
  String get darkBlue => 'Тъмно синьо';

  @override
  String get purple => 'Лилаво';

  @override
  String get teal => 'Тил';

  @override
  String get navy => 'ВМС';

  @override
  String get charcoal => 'дървени въглища';

  @override
  String get brown => 'кафяво';

  @override
  String get darkRed => 'Тъмно червено';

  @override
  String get darkGreen => 'Тъмно зелено';

  @override
  String get slate => 'шисти';

  @override
  String get indigo => 'Индиго';

  @override
  String get libraryDisplay => 'Библиотечен дисплей';

  @override
  String get posterLabel => 'Плакат';

  @override
  String get thumbnailLabel => 'Миниатюра';

  @override
  String get bannerLabel => 'Банер';

  @override
  String get overridePerLibrarySettings =>
      'Замяна на настройките за всяка библиотека';

  @override
  String get applyImageTypeToAllLibraries =>
      'Прилагане на тип изображение към всички библиотеки';

  @override
  String get multiServerLibraries => 'Мулти-сървърни библиотеки';

  @override
  String get showLibrariesFromAllServers =>
      'Показване на библиотеки от всички свързани сървъри';

  @override
  String get mergeLibrariesByType =>
      'Обединяване на библиотеките с филми и сериали';

  @override
  String get mergeLibrariesByTypeDescription =>
      'При включени библиотеки от няколко сървъра се показват една библиотека „Филми“ и една библиотека „Сериали“ за всички сървъри. Заглавие, налично на няколко сървъра, се появява само веднъж.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На $count сървъра',
      one: 'На $count сървър',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Не е променено на $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Наскоро добавени и излезли';

  @override
  String get hideWatchedInRecentRows => 'Скриване на изгледаните';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Скрива изгледаното съдържание от редовете „Наскоро добавени“ и „Наскоро излезли“ на началния екран.';

  @override
  String get mergeRecentRowsByType => 'Обединяване на скорошните редове по тип';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Обединяване на отделните библиотеки от един и същи тип за редовете „Наскоро добавени“ и „Наскоро излезли“ на началния екран.';

  @override
  String get libraryView => 'Изглед на библиотеката';

  @override
  String get libraryStyle => 'Стил на видеобиблиотеката';

  @override
  String get libraryStyleDescription =>
      '„Класически“ е оригиналната горна лента с бутони само с икони. „Модерен“ събира търсенето и бутоните с надписи за сортиране, групиране и филтриране в една лента. „Фиксиран“ премества контролите и буквите в страничен панел.';

  @override
  String get libraryStyleDescriptionPhone =>
      '„Класически“ е оригиналната горна лента с бутони само с икони. „Модерен“ добавя бутони с надписи за сортиране, групиране и филтриране под търсенето. „Фиксиран“ оставя контролите в лента в долната част на екрана.';

  @override
  String get libraryStyleClassic => 'Класически';

  @override
  String get libraryStyleModern => 'Модерен';

  @override
  String get libraryStyleDocked => 'Закачена';

  @override
  String get bookLibraryStyle => 'Стил на библиотеката за книги';

  @override
  String get bookLibraryStyleDescription =>
      '„Класически“ предлага оригиналните рафтове под заглавието на фокус. „Читалня“ започва с книгите, които четете, в големи карти. „Книжарница“ показва цялата библиотека в мрежа.';

  @override
  String get bookLibraryStyleClassic => 'Класически';

  @override
  String get bookLibraryStyleReadingRoom => 'Читалня';

  @override
  String get bookLibraryStyleBookstore => 'Книжарница';

  @override
  String get musicLibraryStyle => 'Стил на музикалната библиотека';

  @override
  String get musicLibraryStyleDescription =>
      '„Класически“ предлага оригиналните редове под картата „Обратно към слушаното“. „Бърз достъп“ започва с мрежа от последните Ви албуми и плейлисти. „Поглъщащ“ поставя на фокус албума, който слушате.';

  @override
  String get musicLibraryStyleClassic => 'Класически';

  @override
  String get musicLibraryStyleQuickAccess => 'Бърз достъп';

  @override
  String get musicLibraryStyleImmersive => 'Поглъщащ';

  @override
  String get jumpBackIn => 'Продължете да слушате';

  @override
  String get yourPlaylists => 'Вашите плейлисти';

  @override
  String get fromThisAlbum => 'От този албум';

  @override
  String get searchMusic => 'Търсене на музика';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поредици',
      one: '$count поредица',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count започнати';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Преглед на всички $count заглавия',
      one: 'Преглед на $count заглавие',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Търсене на книги';

  @override
  String get libraryShowLabel => 'Показване';

  @override
  String get libraryAToZ => 'А до Я';

  @override
  String get libraryJumpToLetter => 'Преход към буква';

  @override
  String get groupItemsIntoCollections => 'Групиране на елементите в колекции';

  @override
  String get hideCollectionAssociatedItems =>
      'Скриване на елементите, свързани с колекция, при разглеждане на библиотеките';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Бележка за групирането на библиотеката';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'За да използвате тази настройка, уверете се, че настройките на библиотеката „Групиране на филмите в колекции“ и/или „Групиране на сериалите в колекции“ са включени в настройките за показване на вашата библиотека на вашия Jellyfin или Emby сървър.';

  @override
  String get libraryVisibility => 'Видимост на библиотеката';

  @override
  String get libraryVisibilityDescription =>
      'Превключване на видимостта на началната страница за библиотека. Рестартирайте Moonfin, за да влязат в сила промените.';

  @override
  String get showInNavigation => 'Показване в навигацията';

  @override
  String get showInLatestMedia => 'Показване в най-новите медии';

  @override
  String get libraryOrder => 'Ред на библиотеките';

  @override
  String get libraryOrderSubtitle => 'Изберете реда на библиотеките си';

  @override
  String get libraryOrderDescription =>
      'Библиотеките ви се показват в този ред в „Моите медии“, редовете „Наскоро добавено“ и лентата за навигация. Редът се запазва в акаунта ви на сървъра, така че и другите приложения, в които влезете, ще го използват.';

  @override
  String get libraryOrderTvHint =>
      'Натиснете наляво или надясно, за да преместите маркираната библиотека.';

  @override
  String get libraryOrderSaveFailed =>
      'Неуспешно запазване на подредбата на библиотеките';

  @override
  String get sourceLibraries => 'Библиотеки с източници';

  @override
  String get sourceCollections => 'Изходни колекции';

  @override
  String get excludedGenres => 'Изключени жанрове';

  @override
  String get selectAll => 'Изберете Всички';

  @override
  String itemsSelected(int count) {
    return '$count избрано';
  }

  @override
  String get mediaBar => 'Медийна лента';

  @override
  String get mediaSources => 'Медийни източници';

  @override
  String get behavior => 'Поведение';

  @override
  String get seconds => 'секунди';

  @override
  String get mediaBarMode => 'Стил на медийната лента';

  @override
  String get mediaBarModeDescription =>
      'Изберете между различни стилове на медийната лента или я изключете';

  @override
  String get peekHomeRows => 'Частично видими начални редове';

  @override
  String get peekHomeRowsDescription =>
      'Показване на горната половина на първия ред в долната част на медийната лента';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'МакД';

  @override
  String get mediaBarModeOff => 'Изкл.';

  @override
  String get mediaBarModeBookshelf => 'Книжен рафт';

  @override
  String get mediaBarModeGallery => 'Галерия';

  @override
  String get mediaBarModeBanner => 'Банер';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Активиране на медийната лента';

  @override
  String get showFeaturedContentSlideshow =>
      'Показване на слайдшоу с представено съдържание на началната страница';

  @override
  String get contentType => 'Тип съдържание';

  @override
  String get mediaBarSourceType => 'Източник';

  @override
  String get mediaBarSourceRandom => 'Случайни';

  @override
  String get mediaBarSortOrder => 'Ред на сортиране';

  @override
  String get mediaBarSortOrderDescription =>
      'Ред на показване на избраните слайдове в медийната лента';

  @override
  String get mediaBarSortDefault => 'По подразбиране от източника';

  @override
  String get mediaBarSortRandom => 'Случайни';

  @override
  String get mediaBarSortDateAddedNewest =>
      'Дата на добавяне (първо най-новите)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Дата на добавяне (първо най-старите)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Дата на излизане (от най-новата)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Дата на излизане (от най-старата)';

  @override
  String get mediaBarNewReleaseBanner => 'Банер за нови премиери';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Колко дълго след излъчването си даден епизод се смята за нов.';

  @override
  String get mediaBarNewSeries => 'Нов сериал';

  @override
  String get mediaBarNewSeason => 'Нов сезон';

  @override
  String get mediaBarNewEpisode => 'Нов епизод';

  @override
  String get mediaBarNewEpisodes => 'Нови епизоди';

  @override
  String get mediaBarNewMovie => 'Нов филм';

  @override
  String get mediaBarNewReleasesSection => 'Нови заглавия';

  @override
  String get mediaBarSourceNewReleasesAll => 'Нови заглавия';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Обозначаване на нови сериали, сезони, епизоди и филми.';

  @override
  String get mediaBarNewReleaseKinds => 'Етикети';

  @override
  String get mediaBarNewEpisodeDays => 'Период за нов епизод';

  @override
  String get mediaBarNewMovieDays => 'Период за нов филм';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Колко дълго даден филм се счита за нов след излизането си. Кинофилмите често достигат до сървърите известно време след премиерата си, затова задайте по-дълъг период от този за епизодите.';

  @override
  String get mediaBarNewMovieDetail => 'Показване на слогана';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Под „Нов филм“ се показва слоганът на филма. Ако няма такъв, се показва само етикетът.';

  @override
  String get mediaBarFollowedFirst => 'Първо следените сериали';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Сериалите, които сте започнали или отбелязали като любими, са на първо място.';

  @override
  String get moviesAndTvShows => 'Филми и телевизионни предавания';

  @override
  String get moviesOnly => 'Само филми';

  @override
  String get tvShowsOnly => 'Само телевизионни предавания';

  @override
  String get itemCount => 'Брой артикули';

  @override
  String get noneSelected => 'Няма избрани';

  @override
  String get noneExcluded => 'Никой не е изключен';

  @override
  String get autoAdvance => 'Автоматичен аванс';

  @override
  String get autoAdvanceSlides => 'Автоматично преминаване към следващия слайд';

  @override
  String get autoAdvanceInterval => 'Интервал за автоматично изпреварване';

  @override
  String get trailerPreview => 'Преглед на трейлър';

  @override
  String get autoPlayTrailers =>
      'Автоматично пускане на трейлъри в медийната лента след 3 секунди';

  @override
  String get trailerAudio => 'Звук на трейлърите';

  @override
  String get enableTrailerAudio =>
      'Включване на звука за трейлърите в медийната лента';

  @override
  String get trailerVolume => 'Сила на звука на трейлърите';

  @override
  String get trailerVolumeDescription =>
      'Сила на звука на трейлърите в медийната лента';

  @override
  String get trailerCaptions => 'Субтитри за трейлъри';

  @override
  String get trailerCaptionsDescription =>
      'Показване на субтитри за трейлърите в YouTube';

  @override
  String get episodePreview => 'Преглед на епизод';

  @override
  String get mediaPreview => 'Преглед на медиите';

  @override
  String get episodePreviewDescription =>
      'Възпроизвеждане на 30-секунден вграден преглед на фокусирани, задържани или дълго натиснати карти';

  @override
  String get mediaPreviewDescription =>
      'Възпроизвеждане на 30-секунден вграден преглед на фокусирани, задържани или дълго натиснати карти';

  @override
  String get previewAudio => 'Преглед на аудио';

  @override
  String get enablePreviewAudio =>
      'Активирайте аудио за визуализации на трейлъри и епизоди';

  @override
  String get previewVolume => 'Сила на звука при преглед';

  @override
  String get previewVolumeDescription =>
      'Колко силно се възпроизвеждат медийните прегледи на картите';

  @override
  String get latestMedia => 'Най-новите медии';

  @override
  String get recentlyReleased => 'Наскоро пуснат';

  @override
  String get recentlyReleasedSeriesType =>
      'Сортиране на наскоро излезлите сериали по';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Сортиране на редовете „Наскоро излезли сериали“ на началния екран по дата на излъчване на сериала, последния сезон или последния епизод';

  @override
  String get myMedia => 'Моите медии';

  @override
  String get myMediaSmall => 'Моите медии (малки)';

  @override
  String get continueWatching => 'Продължете да гледате';

  @override
  String get resumeAudio => 'Възобновяване на звука';

  @override
  String get resumeBooks => 'Резюме Книги';

  @override
  String get activeRecordings => 'Активни записи';

  @override
  String get playlists => 'Плейлисти';

  @override
  String get liveTV => 'Телевизия на живо';

  @override
  String get favoriteChannels => 'Любими канали';

  @override
  String get resetToDefaults => 'Възстановяване на настройките по подразбиране';

  @override
  String get homeRowPosterSize => 'Размер на постера на началния ред';

  @override
  String get configureImageTypeForEachRow =>
      'Конфигурирайте типа на изображението за всеки активиран начален ред';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Обединете Продължете да гледате и Следващия';

  @override
  String get combineBothRows => 'Комбинирайте двата реда в една начална секция';

  @override
  String get continueWatchingDefaultAction => 'Действие по подразбиране';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Определя какво се случва при избор на елемент от „Продължете гледането“ или „Следващо“';

  @override
  String get goToDetailsScreen => 'Към подробностите';

  @override
  String get playImmediately => 'Възпроизвеждане веднага';

  @override
  String get nextUpMaxDays => 'Макс. дни в „Следващо“';

  @override
  String get nextUpMaxDaysDescription =>
      'Колко дълго даден сериал остава в „Следващо“ след последното гледане';

  @override
  String daysValue(int days) {
    return '$days дни';
  }

  @override
  String get fullScreenRows => 'Разгънати начални редове';

  @override
  String get fullScreenRowsDescription =>
      'Ограничаване до 1 начален ред на екран';

  @override
  String get homeRowsPadding => 'Отстояние на редовете';

  @override
  String get homeRowsPaddingDescription =>
      'Персонализиране на разстоянието между редовете на началния екран';

  @override
  String get homeRowsPaddingClassic => 'Отстояние на класическите редове';

  @override
  String get homeRowsPaddingModern => 'Отстояние на модерните редове';

  @override
  String get homeRowsGenresAndStudios => 'Жанрове и студиа';

  @override
  String get homeRowsExternalLists => 'Външни списъци';

  @override
  String get homeRowsStreamingServices => 'Стрийминг услуги';

  @override
  String get perRowSettings => 'Настройки за всеки ред';

  @override
  String get autoLogin => 'Автоматично влизане';

  @override
  String get lastUser => 'Последен потребител';

  @override
  String get currentUser => 'Текущ потребител';

  @override
  String get alwaysAuthenticate => 'Винаги удостоверявай';

  @override
  String get requirePasswordWithToken =>
      'Изискване на парола дори със съхранен токен';

  @override
  String get confirmExit => 'Потвърдете Изход';

  @override
  String get showConfirmationBeforeExiting =>
      'Показване на потвърждение преди излизане';

  @override
  String get blockContentWithRatings =>
      'Блокирайте съдържание със следните оценки:';

  @override
  String get noContentRatingsFound =>
      'Все още няма намерени оценки на съдържанието на този сървър.';

  @override
  String get couldNotLoadServerRatings =>
      'Оценките на сървъра не можаха да се заредят. Показват се само запазените оценки.';

  @override
  String get couldNotRefreshRatings =>
      'Оценките не можаха да се обновят от сървъра. Показване на запазени оценки.';

  @override
  String get enablePinCode => 'Активирайте PIN кода';

  @override
  String get pinSynced => 'PIN е синхронизиран';

  @override
  String get pinResetFailed =>
      'PIN кодът на сървъра не можа да бъде изчистен. Ако все още е зададен, помолете администратор на сървъра да го премахне.';

  @override
  String get requirePinToAccess => 'Изискване на ПИН за достъп до вашия акаунт';

  @override
  String get changePin => 'Промяна на PIN';

  @override
  String get setNewPinCode => 'Задайте нов ПИН код';

  @override
  String get removePin => 'Премахване на PIN';

  @override
  String get removePinProtection => 'Премахнете защитата с ПИН код';

  @override
  String get screensaver => 'Скрийнсейвър';

  @override
  String get inAppScreensaver => 'Скрийнсейвър в приложението';

  @override
  String get enableBuiltInScreensaver => 'Активирайте вградения скрийнсейвър';

  @override
  String get mode => 'Режим';

  @override
  String get libraryArt => 'Библиотечен чл';

  @override
  String get logo => 'Лого';

  @override
  String get clock => 'Часовник';

  @override
  String get timeout => 'Време за изчакване';

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get dimmingLevel => 'Ниво на затъмняване';

  @override
  String get screensaverDuringAudio => 'Показване при музика и аудиокниги';

  @override
  String get screensaverDuringAudioDescription =>
      'Позволява скрийнсейвърът да се стартира при възпроизвеждане на аудио, за да не стои обложката на екрана с часове.';

  @override
  String get sleepAfterIdle => 'Заспиване на телевизора след';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Затваря Moonfin след толкова време без натискане на бутон, за да се включат скрийнсейвърът и таймерът за заспиване на телевизора ви. Всичко на пауза се спира първо, за да се запази точката на продължаване.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'След толкова време без натискане на бутон екранът се връща към скрийнсейвъра и настройките за заспиване на вашия Apple TV. Moonfin остава отворен, за да продължите точно оттам, докъдето сте стигнали.';

  @override
  String get maxAgeRating => 'Максимална възрастова оценка';

  @override
  String get any => 'Всякакви';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Изискване на възрастова оценка';

  @override
  String get onlyShowRatedContent => 'Показвайте само оценено съдържание';

  @override
  String get displayClockDuringScreensaver =>
      'Показване на часовник по време на скрийнсейвър';

  @override
  String get clockModeStatic => 'Статичен';

  @override
  String get clockModeBouncing => 'Подскачащ';

  @override
  String get screensaverGeneralSettings => 'Общи настройки';

  @override
  String get screensaverVisualComponents => 'Визуални компоненти';

  @override
  String get screensaverLibraryContent => 'Съдържание от библиотеките';

  @override
  String get screensaverBackdrop => 'фон';

  @override
  String get screensaverBackdropBlack => 'черен';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Спокойно';

  @override
  String get screensaverBackdropNeonPulse => 'Неонов импулс';

  @override
  String get screensaverBackdropAurora => 'Аврора';

  @override
  String get screensaverAdditionalComponent => 'Допълнителен компонент';

  @override
  String get screensaverComponentMoonfinLogo => 'Лого на Moonfin';

  @override
  String get screensaverComponentRunner => 'Бегач';

  @override
  String get screensaverComponentMovement => 'Движение на компонентите';

  @override
  String get screensaverComponentPosition => 'Позиция на компонентите';

  @override
  String get screensaverComponentSize => 'Размер на компонентите';

  @override
  String get screensaverSourceLibrariesDefault => 'Всички (по подразбиране)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Критика)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Публика)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Метакритичен';

  @override
  String get metacriticUser => 'Metacritic (потребител)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Пощенска кутияd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Рейтинг на общността';

  @override
  String get ratings => 'Оценки';

  @override
  String get additionalRatings => 'Допълнителни оценки';

  @override
  String get mdblistWatchingNow => 'Гледа се в MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count гледат';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users гледат в момента · $movies филма · $shows сериала';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users гледаха днес · $movies филма · $shows сериала';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Показване на MDBList и TMDB оценки';

  @override
  String get ratingLabels => 'Етикети за оценка';

  @override
  String get showLabelsNextToIcons =>
      'Показване на етикети до иконите за оценка';

  @override
  String get ratingBadges => 'Значки за оценка';

  @override
  String get showDecorativeBadges =>
      'Показване на декоративни значки зад оценките';

  @override
  String get episodeRatings => 'Оценки на епизодите';

  @override
  String get showRatingsOnEpisodes => 'Показване на оценки за отделни епизоди';

  @override
  String get ratingSources => 'Източници на рейтинг';

  @override
  String get ratingSourcesDescription =>
      'Активирайте и пренаредете източниците на оценка, показани в приложението';

  @override
  String get pluginDetected => 'Добавката е открита';

  @override
  String get pluginNotDetected => 'Приставката не е открита';

  @override
  String get pluginNotDetectedDescription =>
      'Сървърният плъгин в момента не е открит. Локалните настройки все още използват своите запазени стойности или вградени настройки по подразбиране.';

  @override
  String get moonbaseAddress => 'Адрес на Moonbase';

  @override
  String get pluginConnected => 'Свързано';

  @override
  String pluginConnectedVersion(String version) {
    return 'Свързано, версия $version';
  }

  @override
  String get pluginSyncOn => 'Синхронизацията е включена';

  @override
  String get pluginSyncOff => 'Синхронизацията е изключена';

  @override
  String get syncProfileDescription =>
      'Това устройство се синхронизира с избрания профил, докато не изберете друг.';

  @override
  String get profileAppliesEverywhere => 'Прилага се навсякъде';

  @override
  String get profileOverridesGlobal => 'Замества глобалните настройки';

  @override
  String get profileThisDevice => 'Това устройство';

  @override
  String get profileLoad => 'Зареждане';

  @override
  String get profileLoadSubtitle => 'От сървъра към това устройство';

  @override
  String get profileSaveSubtitle => 'От това устройство към сървъра';

  @override
  String resetNamedProfile(String profile) {
    return 'Нулиране на профил $profile';
  }

  @override
  String get recentRequests => 'Последни заявки';

  @override
  String get recentlyAdded => 'Наскоро добавени';

  @override
  String get trending => 'Тенденции';

  @override
  String get popularMovies => 'Популярни филми';

  @override
  String get movieGenres => 'Филмови жанрове';

  @override
  String get upcomingMovies => 'Предстоящи филми';

  @override
  String get studios => 'Студия';

  @override
  String get popularSeries => 'Популярни сериали';

  @override
  String get seriesGenres => 'Жанрове сериали';

  @override
  String get upcomingSeries => 'Предстоящи серии';

  @override
  String get networks => 'мрежи';

  @override
  String get tags => 'Етикети';

  @override
  String get genresAndTags => 'Жанрове и етикети';

  @override
  String get seerrDiscoveryRows => 'Редове за откриване в Seerr';

  @override
  String get seerrDiscoverSliders => 'Плъзгачи от „Откриване“ в Seerr';

  @override
  String get yourWatchlist => 'Вашият списък за гледане';

  @override
  String get resetRowsToDefaults =>
      'Възстановяване на редовете по подразбиране';

  @override
  String get enableSeerr => 'Активирайте Seerr';

  @override
  String get showSeerrInNavigation =>
      'Показване на Seerr в навигацията (изисква сървърен плъгин)';

  @override
  String get seerrUnavailable =>
      'Недостъпно, тъй като поддръжката на Seerr за плъгин на сървъра е деактивирана.';

  @override
  String get nsfwFilter => 'NSFW филтър';

  @override
  String get hideAdultContent =>
      'Скриване на съдържание за възрастни в резултатите';

  @override
  String get showMissingCollectionItems =>
      'Показване на липсващите елементи в колекцията';

  @override
  String get showMissingCollectionItemsDesc =>
      'Включва липсващите заглавия на страниците на колекциите';

  @override
  String get showSeerrAvailabilityBadges =>
      'Показване на значки за наличност от Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Показване на статуса в Seerr върху постерите и сезоните в приложението';

  @override
  String get seerrBadgeStyle => 'Стил на значката';

  @override
  String get seerrBadgeStyleDescription =>
      'Значката поставя точката на Seerr в ъгъла. Банерът показва статуса в горната част на постера.';

  @override
  String get seerrBadgeStyleBadge => 'Значка';

  @override
  String get seerrNotificationsSection => 'Известия';

  @override
  String get seerrNotifyNewRequestsTitle => 'Известия за нови заявки';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Известие, когато някой подаде заявка';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Актуализации на заявките';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Одобрени, отхвърлени и добавени в библиотеката ви';

  @override
  String get seerrNotifyIssuesTitle => 'Актуализации на проблемите';

  @override
  String get seerrNotifyIssuesSubtitle => 'Нови проблеми, отговори и решения';

  @override
  String get seerrNotifyNewMediaTitle => 'Добавено ново съдържание';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Всяко ново съдържание, добавено в библиотеката на сървъра';

  @override
  String get seerrTestNotification => 'Изпращане на тестово известие';

  @override
  String get seerrTestNotificationDesc =>
      'Проверка на доставката на насочени известия в приложението и във фонов режим';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString устройства',
      one: '$countString устройство',
    );
    return 'Изпратено до $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Известието в приложението е изпратено. Насочените известия от сървъра не са включени.';

  @override
  String get seerrTestNotificationFailed =>
      'Неуспешно изпращане на тестовото известие';

  @override
  String get seerrPushServerStatus => 'Насочени известия от сървъра';

  @override
  String get seerrPushDeviceStatus => 'Насочени известия на устройството';

  @override
  String get seerrPushDeviceRegistered => 'Регистрирано';

  @override
  String get seerrPushDeviceNotRegistered => 'Не е регистрирано';

  @override
  String get notificationsTitle => 'Известия';

  @override
  String get notificationsSettingsSubtitle =>
      'Известия от сървъра, тихи часове и история';

  @override
  String get notificationsSeerrLink =>
      'Изберете какви известия за заявки, проблеми и библиотеката да получавате';

  @override
  String get notificationsLibrarySection => 'Библиотека';

  @override
  String get notificationsNewEpisodes => 'Нови епизоди';

  @override
  String get notificationsNewEpisodesDescription =>
      'За филми винаги получавате известия. Сериалите, които гледате, са тези, които сте добавили в любими или сте започнали.';

  @override
  String get notificationsNewEpisodesAll => 'Всички сериали';

  @override
  String get notificationsNewEpisodesWatching => 'Само сериалите, които гледам';

  @override
  String get notificationsRecordings => 'Записи';

  @override
  String get notificationsRecordingsSubtitle =>
      'Когато насрочен от вас запис завърши или е неуспешен';

  @override
  String get notificationsOtherSection => 'други';

  @override
  String get quietHours => 'Тихи часове';

  @override
  String get quietHoursSubtitle =>
      'Задържане на известията на телефона и изпращане на едно обобщение след края им';

  @override
  String get quietHoursStart => 'Начало';

  @override
  String get quietHoursEnd => 'Край';

  @override
  String get notificationHistory => 'История на известията';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString непрочетени',
      one: '$countString непрочетено',
      zero: 'Няма непрочетени',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Все още няма известия';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString устройства',
      one: '$countString устройство',
    );
    return 'Изпратено до $_temp0.';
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
          '$countString устройства вече не са регистрирани и бяха премахнати.',
      one: '$countString устройство вече не е регистрирано и беше премахнато.',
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
      other: 'Нямаше връзка с $countString устройства.',
      one: 'Нямаше връзка с $countString устройство.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Известието в приложението е изпратено. Няма регистрирани устройства за насочени известия.';

  @override
  String get notificationChannelGeneral => 'Общи';

  @override
  String get notificationChannelRequests => 'Нови заявки';

  @override
  String get notificationChannelRequestUpdates => 'Актуализации на заявки';

  @override
  String get notificationChannelIssues => 'Проблеми';

  @override
  String get notificationChannelNewMedia => 'Ново съдържание';

  @override
  String get notificationChannelReminders => 'Напомняния';

  @override
  String get notificationChannelMessages => 'Съобщения от сървъра';

  @override
  String get notificationChannelWatchParty => 'Съвместно гледане';

  @override
  String get notificationChannelRecordings => 'Записи';

  @override
  String loggedInAs(String username) {
    return 'Влезли сте като: $username';
  }

  @override
  String get discoverRows => 'Страница за откриване в Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Включете редовете, които да виждате на началната страница на Seerr. Плъзнете, за да пренаредите. Персонализираният ред се синхронизира с Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Включете редовете, които да виждате на началната страница на Seerr. Плъзнете, за да пренаредите. Персонализираният ред се синхронизира с Moonbase.';

  @override
  String get enabled => 'Включено';

  @override
  String get hidden => 'Скрити';

  @override
  String get aboutTitle => 'За';

  @override
  String versionValue(String version) {
    return 'Версия $version';
  }

  @override
  String get openSourceLicenses => 'Лицензи за отворен код';

  @override
  String get sourceCode => 'Изходен код';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Проверете за актуализации сега';

  @override
  String get checksLatestDesktopRelease =>
      'Проверява най-новата версия за настолен компютър за тази платформа';

  @override
  String get youAreUpToDate => 'Вие сте в крак с времето.';

  @override
  String get couldNotCheckForUpdates =>
      'Не можах да проверя за актуализации в момента.';

  @override
  String get noCompatibleUpdate =>
      'Не е намерен съвместим пакет за актуализация за тази платформа.';

  @override
  String get updateChecksNotSupported =>
      'Проверките за актуализации не се поддържат на тази платформа.';

  @override
  String get updateNotificationsDisabled =>
      'Известията за актуализиране са деактивирани.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Моля, изчакайте, преди да проверите отново.';

  @override
  String get latestUpdateAlreadyShown =>
      'Последната актуализация вече беше показана.';

  @override
  String get updateAvailable => 'Налична актуализация.';

  @override
  String updateAvailableVersion(String version) {
    return 'Налична актуализация: v$version';
  }

  @override
  String get updateNotifications => 'Известия за актуализиране';

  @override
  String get showWhenUpdatesAvailable => 'Покажи кога са налични актуализации';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Наличен';
  }

  @override
  String get readReleaseNotes => 'Прочетете бележките по изданието';

  @override
  String get downloadingUpdate => 'Актуализацията се изтегля...';

  @override
  String get updateDownloadFailed =>
      'Изтеглянето на актуализацията не бе успешно. Моля, опитайте отново.';

  @override
  String get openReleasesPage => 'Отворете страницата за издания';

  @override
  String get navigation => 'Навигация';

  @override
  String get watchedIndicatorsBackdrops => 'Гледани индикатори, фонове';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Цвят на фокуса, наблюдавани индикатори, фонове';

  @override
  String get navbarStyleToolbarAppearance =>
      'Стил на навигационната лента, бутони на лентата с инструменти, външен вид';

  @override
  String get featuredContentAppearance => 'Представено съдържание, външен вид';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Лимит на кеша за изображения';

  @override
  String get clearImageCache => 'Изчистване на кеша за изображения';

  @override
  String get imageCacheCleared => 'Кешът за изображения е изчистен';

  @override
  String get clear => 'Изчисти';

  @override
  String get browse => 'Прегледайте';

  @override
  String get noResults => 'Няма резултати';

  @override
  String get seerrAvailableStatus => 'Наличен';

  @override
  String get seerrRequestedStatus => 'Поискано';

  @override
  String get seerrDownloading => 'Изтегля се';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Изтегляне · $done / $total';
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
    return 'Изтегляне · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Импортиране';

  @override
  String get seerrWaitingForImport => 'Изтеглено, изчаква импортиране';

  @override
  String get seerrDownloadStalled => 'Без напредък';

  @override
  String get seerrDownloadFailed => 'Изтеглянето е неуспешно';

  @override
  String get seerrImportBlocked => 'Блокирано импортиране';

  @override
  String get seerrNotFoundYet => 'Все още не е намерено';

  @override
  String get seerrSearchingIndexers => 'Търсене в индексатори';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Все още не е намерено · търсено $when';
  }

  @override
  String get seerrNotAvailableYet => 'Все още не е налично';

  @override
  String seerrAvailableOn(String date) {
    return 'Налично на $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Следващ епизод на $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Търсене на друго издание';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service ще премахне $release от клиента за изтегляне, ще го блокира, за да не бъде изтеглено отново, и ще потърси друго издание.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Премахнато. $service търси друго издание.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Изтеглянето не можа да бъде премахнато';

  @override
  String itemsCount(int count) {
    return '$count Елементи';
  }

  @override
  String get seerrSettings => 'Настройки на Seerr';

  @override
  String get requestMore => 'Поискайте повече';

  @override
  String get requestMore4k => 'Заявете още в 4K';

  @override
  String get request => 'Заявка';

  @override
  String get request4k => 'Заявете в 4K';

  @override
  String get requested4k => 'Заявено в 4K';

  @override
  String get cancelRequest => 'Отказ от заявка';

  @override
  String get cancelRequest4k => 'Отмяна на заявка за 4K';

  @override
  String get playInMoonfin => 'Играйте в Moonfin';

  @override
  String get requestedByLabel => 'Заявено от';

  @override
  String requestedByName(String name) {
    return 'Поискано от $name';
  }

  @override
  String get manageRequests => 'Управление на заявки';

  @override
  String get watchlist => 'Списък за гледане';

  @override
  String get onWatchlist => 'В списъка за гледане';

  @override
  String get approve => 'Одобряване';

  @override
  String get declineAction => 'Откажи';

  @override
  String get similar => 'подобни';

  @override
  String get recommendations => 'Препоръки';

  @override
  String cancelRequestForTitle(String title) {
    return 'Анулиране на заявка за „$title“?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Анулиране на $count заявки за „$title“?';
  }

  @override
  String get keep => 'Запазете';

  @override
  String get removeRequest => 'Премахване на заявката';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Неуспешната Ви заявка за „$title“ ще бъде изтрита. Можете да я заявите отново по-късно.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Заявката не беше премахната. Повторена е или част от нея е пристигнала.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Неуспешната заявка за „$title“ от $name ще бъде изтрита. Потребителят може да я заяви отново по-късно.';
  }

  @override
  String get removeFailedRequestError =>
      'Заявката не можа да бъде премахната. Опитайте отново.';

  @override
  String get itemNotFoundInLibrary =>
      'Елементът не е намерен във вашата Moonfin библиотека';

  @override
  String get errorSearchingLibrary => 'Грешка при търсене на библиотека';

  @override
  String budgetAmount(String amount) {
    return 'Бюджет: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Приходи: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Заявка $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Заявка за $type в 4K';
  }

  @override
  String get submitRequest => 'Изпратете заявка';

  @override
  String get allSeasons => 'Всички сезони';

  @override
  String get seerrSeriesContinuing =>
      'Сериалът продължава · Бъдещите сезони могат да се заявят';

  @override
  String get seerrSeriesMatchDescription =>
      'Не успяхме да съпоставим този сериал автоматично. Изберете правилния по-долу.';

  @override
  String get seerrSeriesNoMatch =>
      'Не можахме да намерим съвпадение за този сериал, затова не може да бъде заявен.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr не можа да намери съвпадение за този сериал или не беше достъпен. Опитайте отново или проверете сериала в Seerr.';

  @override
  String get advancedOptions => 'Разширени опции';

  @override
  String get noServiceServersConfigured =>
      'Няма конфигурирани сервизни сървъри';

  @override
  String get server => 'сървър';

  @override
  String get qualityProfile => 'Качествен профил';

  @override
  String get rootFolder => 'Основна папка';

  @override
  String get showMore => 'Покажи повече';

  @override
  String get appearances => 'Участия';

  @override
  String get crewSection => 'Екипаж';

  @override
  String get noRequests => 'Няма заявки';

  @override
  String get pendingStatus => 'В очакване';

  @override
  String get declinedStatus => 'Отказано';

  @override
  String get partiallyAvailable => 'Частично наличен';

  @override
  String get downloadingStatus => 'Изтегля се';

  @override
  String get approvedStatus => 'Одобрено';

  @override
  String get notRequestedStatus => 'Не е поискано';

  @override
  String get blocklistedStatus => 'Блокиран';

  @override
  String get deletedStatus => 'Изтрито';

  @override
  String get failedStatus => 'Неуспешно';

  @override
  String get processingStatus => 'Обработва се';

  @override
  String modifiedByName(String name) {
    return 'Променено от $name';
  }

  @override
  String get completedStatus => 'Завършено';

  @override
  String get requestErrorDuplicate => 'Това заглавие вече е заявено';

  @override
  String get requestErrorQuota => 'Достигнат е лимитът на заявките';

  @override
  String get requestErrorBlocklisted => 'Това заглавие е в списъка с блокирани';

  @override
  String get requestErrorNoSeasons => 'Няма останали сезони за заявяване';

  @override
  String get requestErrorPermission =>
      'Нямате разрешение да направите тази заявка';

  @override
  String get seerrRequestsTitle => 'Заявки';

  @override
  String get seerrIssuesTitle => 'Проблеми';

  @override
  String get sortNewest => 'Най-нови';

  @override
  String get sortLastModified => 'Последно променени';

  @override
  String get noIssues => 'Няма проблеми';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Остават $remaining от $limit заявки за филми';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Остават $remaining от $limit заявки за сезони';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Част от $name';
  }

  @override
  String get viewCollection => 'Преглед на колекцията';

  @override
  String get requestCollection => 'Заявяване на колекцията';

  @override
  String requestMoviesCount(int count) {
    return 'Заявяване на $count филма';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Заявяване на $current от $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Заявени са $count филма';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Заявени са $ok от $total филма';
  }

  @override
  String get reportIssue => 'Докладване на проблем';

  @override
  String get issueTypeVideo => 'Видео';

  @override
  String get issueTypeAudio => 'Звук';

  @override
  String get issueTypeMetadata => 'Подробности или изображения';

  @override
  String get issueTypeVersion => 'Грешна версия или издание';

  @override
  String get issueDetailsOptional => 'Подробности (по избор)';

  @override
  String get issueDetailsRequiredHint =>
      'Опишете проблема, за да го докладвате в категория „Друго“.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Използвайте до $max символа.';
  }

  @override
  String get issueReportPrivate =>
      'Само вие и администраторите виждате сигнала ви.';

  @override
  String get issueReportSharedWithTracker =>
      'Само вие и администраторите виждате сигнала ви в Silo. Той се изпраща с името ви и до системата за проследяване на проблеми, използвана от администраторите.';

  @override
  String get issueReported => 'Проблемът е докладван';

  @override
  String get issueStatusDismissed => 'Отхвърлен';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сигнала',
      one: '$count сигнал',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Докладвано от $name и още $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Коментарите се изпращат и до системата за проследяване на проблеми, използвана от администраторите на сървъра ви.';

  @override
  String get withdrawIssueAction => 'Оттегляне на проблема';

  @override
  String get withdrawIssueConfirm =>
      'Оттегляне на този проблем? Вашият сигнал и коментарите ви ще бъдат изтрити.';

  @override
  String get deleteSiloIssueConfirm =>
      'Изтриване на този проблем? Сигналите и хронологията му ще бъдат изтрити. Всяко копие в системата за проследяване на проблеми остава.';

  @override
  String get issueReportDisabled =>
      'Докладването на проблеми е изключено на този сървър.';

  @override
  String get issueReportUnavailable =>
      'Това заглавие вече не е налично за вас.';

  @override
  String get issueReportQuota =>
      'Имате твърде много отворени проблеми. Можете да докладвате нови, след като някои бъдат разрешени.';

  @override
  String get issueReportLater =>
      'В момента не можете да докладвате повече проблеми. Опитайте отново по-късно.';

  @override
  String get issueReportFailed =>
      'Неуспешно докладване на проблема. Опитайте отново.';

  @override
  String get issueActionFailed =>
      'Неуспешно обновяване на проблема. Опитайте отново.';

  @override
  String get whatsWrong => 'Какъв е проблемът?';

  @override
  String get allEpisodes => 'Всички епизоди';

  @override
  String get episode => 'Епизод';

  @override
  String get openStatus => 'Отворен';

  @override
  String get resolvedStatus => 'Решен';

  @override
  String get resolveAction => 'Разрешаване';

  @override
  String get reopenAction => 'Отваряне отново';

  @override
  String reportedByName(String name) {
    return 'Докладвано от $name';
  }

  @override
  String commentsCount(int count) {
    return '$count коментара';
  }

  @override
  String get addComment => 'Добавете коментар';

  @override
  String get deleteIssueConfirm => 'Изтриване на този проблем?';

  @override
  String get submitReport => 'Изпращане на доклада';

  @override
  String get tmdbScore => 'TMDB резултат';

  @override
  String get releaseDateLabel => 'Дата на издаване';

  @override
  String get firstAirDateLabel => 'Първа дата за ефир';

  @override
  String get revenueLabel => 'приходи';

  @override
  String get runtimeLabel => 'Време за изпълнение';

  @override
  String get budgetLabel => 'Бюджет';

  @override
  String get originalLanguageLabel => 'Оригинален език';

  @override
  String get seasonsLabel => 'Сезони';

  @override
  String get episodesLabel => 'епизоди';

  @override
  String get access => 'Достъп';

  @override
  String get add => 'Добавяне';

  @override
  String get address => 'Адрес';

  @override
  String get analytics => 'Анализ';

  @override
  String get catalog => 'Каталог';

  @override
  String get content => 'Съдържание';

  @override
  String get copy => 'копие';

  @override
  String get create => 'Създавайте';

  @override
  String get disable => 'Деактивиране';

  @override
  String get done => 'Готово';

  @override
  String get edit => 'Редактиране';

  @override
  String get encoding => 'Кодиране';

  @override
  String get error => 'Грешка';

  @override
  String get forward => 'Напред';

  @override
  String get general => 'Общи';

  @override
  String get go => 'върви';

  @override
  String get install => 'Инсталирайте';

  @override
  String get installed => 'Инсталиран';

  @override
  String get interval => 'Интервал';

  @override
  String get name => 'Име';

  @override
  String get networking => 'Работа в мрежа';

  @override
  String get next => 'Следващ';

  @override
  String get path => 'Пътека';

  @override
  String get paused => 'На пауза';

  @override
  String get permissions => 'Разрешения';

  @override
  String get processing => 'Обработка';

  @override
  String get profile => 'Профил';

  @override
  String get provider => 'Доставчик';

  @override
  String get refresh => 'Опресняване';

  @override
  String get remote => 'Дистанционно';

  @override
  String get rename => 'Преименуване';

  @override
  String get revoke => 'Отмени';

  @override
  String get role => 'Роля';

  @override
  String get root => 'корен';

  @override
  String get run => 'Бягай';

  @override
  String get search => 'Търсене';

  @override
  String get select => 'Изберете';

  @override
  String get send => 'Изпратете';

  @override
  String get sessions => 'Сесии';

  @override
  String get set => 'Комплект';

  @override
  String get status => 'Статус';

  @override
  String get stop => 'Спри';

  @override
  String get streaming => 'Поточно предаване';

  @override
  String get time => 'време';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Деинсталиране';

  @override
  String get up => 'нагоре';

  @override
  String get update => 'Актуализация';

  @override
  String get upload => 'Качване';

  @override
  String get unmute => 'Включване на звука';

  @override
  String get mute => 'Без звук';

  @override
  String get branding => 'Брандиране';

  @override
  String get adminDrawerDashboard => 'Табло за управление';

  @override
  String get adminDrawerAnalytics => 'Анализ';

  @override
  String get adminDrawerSettings => 'Настройки';

  @override
  String get adminDrawerBranding => 'Брандиране';

  @override
  String get adminDrawerUsers => 'Потребители';

  @override
  String get adminDrawerLibraries => 'Библиотеки';

  @override
  String get adminDrawerDisplay => 'Показване';

  @override
  String get adminDrawerMetadata => 'Метаданни';

  @override
  String get adminDrawerNfo => 'NFO настройки';

  @override
  String get adminDrawerTranscoding => 'Транскодиране';

  @override
  String get adminDrawerResume => 'Продължаване';

  @override
  String get adminDrawerStreaming => 'Поточно предаване';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'устройства';

  @override
  String get adminDrawerActivity => 'активност';

  @override
  String get adminDrawerNetworking => 'Работа в мрежа';

  @override
  String get adminDrawerApiKeys => 'API ключове';

  @override
  String get adminDrawerBackups => 'Архивиране';

  @override
  String get adminDrawerLogs => 'трупи';

  @override
  String get adminDrawerScheduledTasks => 'Планирани задачи';

  @override
  String get adminDrawerPlugins => 'Плъгини';

  @override
  String get adminDrawerRepositories => 'Хранилища';

  @override
  String get adminDrawerLiveTv => 'Телевизия на живо';

  @override
  String get adminExitTooltip => 'Изход от администратора';

  @override
  String get adminPremiereNoteLiveTv =>
      'Телевизията на живо изисква Emby Premiere. Без него сървърът не импортира канали и не записва нищо.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore изисква Emby Premiere след изтичането на пробния период.';

  @override
  String get adminGeneralRunAtStartup =>
      'Стартиране на сървъра при зареждане на системата';

  @override
  String get adminGeneralLaunchWebApp =>
      'Отваряне на уебприложението в браузър при стартиране на сървъра';

  @override
  String get adminGeneralBannerText => 'Текст на банера на началния екран';

  @override
  String get adminGeneralBannerTextHelp =>
      'Показва се на всеки потребител на началния му екран';

  @override
  String get adminGeneralSectionMaintenance => 'Режим на поддръжка';

  @override
  String get adminGeneralMaintenanceMode =>
      'Превключване на сървъра в режим на поддръжка';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Потребителите виждат само съобщението за поддръжка.';

  @override
  String get adminGeneralMaintenanceMessage => 'Съобщение за поддръжка';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Оставете празно за общо съобщение на езика на всеки потребител.';

  @override
  String get adminGeneralSectionUpdates => 'Автоматични актуализации';

  @override
  String get adminGeneralAutoUpdate => 'Автоматично актуализиране на сървъра';

  @override
  String get adminGeneralAutoRestart =>
      'Автоматично рестартиране за прилагане на актуализациите';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Сървърът се рестартира само когато няма активни потребители.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'След системно събитие ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Изисква Emby Premiere след 14-дневен безплатен пробен период';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby създава резервни копия чрез приставката Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Приставката Backup & Restore не е инсталирана. Инсталирайте я от каталога с приставки, за да създадете резервно копие на този сървър.';

  @override
  String get adminEmbyBackupNow => 'Архивиране сега';

  @override
  String get adminEmbyFullBackup => 'Пълно резервно копие';

  @override
  String get adminEmbyLightBackups => 'Резервни копия на базата данни';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Възстановяване на $name? Това ще замени библиотеките, настройките, потребителите и паролите на този сървър, след което сървърът ще се изключи. Може да се наложи да го стартирате отново сами.';
  }

  @override
  String get adminEmbyRestoreServerId =>
      'Възстановяване на идентификатора на сървъра';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Изключете тази опция, когато възстановявате едно и също резервно копие на повече от един сървър.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Възстановяването приключи и сървърът се изключва. Стартирайте го отново, ако не се рестартира сам.';

  @override
  String get adminHiddenRemotely =>
      'Скриване от екраните за вход при отдалечена връзка';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Скриване от екраните за вход на устройства, на които потребителят никога не е влизал';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Ограничава броя видеа, които този потребител може да възпроизвежда едновременно.';

  @override
  String get adminUnlimited => 'Без ограничение';

  @override
  String get adminAutoRemoteQuality =>
      'Автоматично качество при отдалечена връзка (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Използва се при отдалечена връзка, когато плейърът е настроен на автоматично качество. Оставете празно за автоматично разпознаване.';

  @override
  String get adminAllowCameraUpload => 'Разрешаване на качване от камерата';

  @override
  String get adminAllowSubtitleDownloading =>
      'Разрешаване на изтегляне на субтитри';

  @override
  String get adminAllowMediaConversion =>
      'Разрешаване на конвертиране на медийни файлове';

  @override
  String get adminAllowSyncTranscoding =>
      'Разрешаване на изтегляния, изискващи транскодиране';

  @override
  String get adminAllowSharingPersonalItems =>
      'Разрешаване на споделяне на плейлисти с други потребители';

  @override
  String get adminAllowPreferenceAccess =>
      'Разрешаване на промяна на собствената парола и профилното изображение';

  @override
  String get adminTagMode => 'Режим на етикети';

  @override
  String get adminEmbyConnect => 'Emby Свържете се';

  @override
  String get adminEmbyConnectUser =>
      'Потребителско име или имейл за Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Позволява на този потребител да влиза от всяко приложение на Emby, без да знае адреса на сървъра.';

  @override
  String get adminEmbyConnectLink => 'Свързване';

  @override
  String get adminEmbyConnectUnlink => 'Прекъсване на връзката';

  @override
  String get adminEmbyConnectLinked => 'Свързан с Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Поканата е изпратена. Връзката ще се установи, след като бъде приета.';

  @override
  String get adminEmbyConnectUnlinked => 'Връзката с Emby Connect е премахната';

  @override
  String get adminEmbyConnectNotFound =>
      'Няма акаунт в Emby Connect с това потребителско име или имейл.';

  @override
  String get adminLibImportPlaylists => 'Импортиране на файлове с плейлисти';

  @override
  String get adminLibExcludeFromSearch => 'Изключване от глобалното търсене';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Изтегляне само на принудителни субтитри';

  @override
  String get adminLibImportCollections =>
      'Импортиране на колекции от доставчиците на метаданни';

  @override
  String get adminLibThumbnailInterval =>
      'Интервал на миниизображенията за преглед';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'На всеки $count секунди';
  }

  @override
  String get adminLibThumbnailAtChapters => 'При маркерите за глави';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Запазване на миниизображенията за преглед в медийните папки';

  @override
  String get adminLibrarySectionMarkers => 'Маркери за интро';

  @override
  String get adminLibIntroDetection => 'Разпознаване на интрота';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Разпознаване на интрота по време на сканирането на библиотеката';

  @override
  String get adminProviderEmbyGuide => 'Данни за ТВ програмата на Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Изберете програмен пакет. Ако няма показани, проверете пощенския код. Програмните пакети изискват Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Събуждане на сървъра за записи';

  @override
  String get adminDrawerLiveTvChannels => 'Канали за телевизия на живо';

  @override
  String get adminPageDescLiveTvChannels =>
      'Включвайте и изключвайте канали и задавайте реда им';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Все още няма канали. Те ще се появят тук, след като настроите тунер и сървърът импортира каналите му.';

  @override
  String get adminTranscodingHwaAdvanced => 'Разширено';

  @override
  String get adminTranscodingHwaHelp =>
      'Разширените настройки ви позволяват да избирате и подреждате хардуерните кодеци.';

  @override
  String get adminTranscodingHwDecoders => 'Предпочитани хардуерни декодери';

  @override
  String get adminTranscodingHwEncoders => 'Предпочитани хардуерни енкодери';

  @override
  String get adminTranscodingTempPathHelp =>
      'Къде транскодерът съхранява работните си файлове. Оставете полето празно, за да се използва папката с данни на сървъра.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Забавя транскодирането, след като се буферира достатъчно съдържание, за да намали натоварването на CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Усилва звука при смесване на аудиото към по-малко канали. Стойност 1 запазва оригиналната сила на звука.';

  @override
  String get adminTranscodingFontExtraction =>
      'Разрешаване на извличане на шрифтове в реално време';

  @override
  String get adminTranscodingMaxResolution =>
      'Максимална резолюция при транскодиране';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Ограничение за всяко транскодиране, независимо какво качество поиска приложението.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Тонално преобразуване при софтуерно транскодиране';

  @override
  String get adminTranscodingToneMapHardware =>
      'Тонално преобразуване при хардуерно транскодиране';

  @override
  String get adminTranscodingToneMapHelp =>
      'Предпазва HDR видеото от тъмен и избелял образ при транскодиране.';

  @override
  String get adminNetworkingLocalAddress => 'Локален IP адрес';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Локалният адрес, който сървърът предоставя на приложенията. Оставете полето празно за автоматично откриване.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS се обработва от обратен прокси сървър';

  @override
  String get adminNetworkingExternalDomain => 'Външен домейн';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Домейн или динамично DNS име за отдалечени връзки, без протокола и порта. Необходимо е при използване на собствен сертификат.';

  @override
  String get adminNetworkingUpnp =>
      'Активиране на автоматично пренасочване на портове';

  @override
  String get adminNetworkingUpnpHelp =>
      'Опитва се да пренасочи публичния порт към локалния чрез UPnP. Някои рутери не поддържат тази функция.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Четене на прокси заглавки за клиентските адреси';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Използва заглавки като X-Forwarded-For за намиране на адреса на всеки клиент. Включете това само зад обратен прокси сървър.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Само когато съдържат отдалечени адреси';

  @override
  String get adminNetworkingIpv4Only => 'Използване на IPv4 за изходящи заявки';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'За случаите, когато доставчиците на метаданни и други услуги не са достъпни през IPv6.';

  @override
  String get adminOnePerLine => 'По едно на ред';

  @override
  String get adminStreamingStreamLimit =>
      'Максимален брой едновременни видеопотоци';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Колко видеа могат да се възпроизвеждат едновременно на сървъра. 0 означава без ограничение.';

  @override
  String get adminSyncJobsConversions => 'Задачи за преобразуване';

  @override
  String get adminSyncJobsDownloads => 'Задачи за изтегляне';

  @override
  String get adminSyncJobsEmpty => 'Няма задачи';

  @override
  String get adminSyncJobCancel => 'Отмяна на задачата';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Да се отмени ли $name и да се премахне от списъка?';
  }

  @override
  String get adminSyncJobConverting => 'Преобразува се';

  @override
  String get adminSyncJobReady => 'Готово за прехвърляне';

  @override
  String get adminSyncJobTransferring => 'Прехвърля се';

  @override
  String get adminSyncJobCompletedWithError => 'Завършено с грешки';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента',
      one: '$count елемент',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'База данни';

  @override
  String get adminPageDescDatabase => 'Размер и поддръжка на кеша';

  @override
  String get adminDatabaseWarning =>
      'Това са разширени опции. Оставете стойностите по подразбиране, освен ако нямате причина да ги променяте.';

  @override
  String get adminDatabaseCacheSize => 'Размер на кеша на базата данни (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Колко от всеки файл на базата данни сървърът съхранява в паметта. По-голямата стойност може да ускори сървъра. Влиза в сила след рестартиране.';

  @override
  String get adminDatabaseOptimize =>
      'Оптимизиране на базата данни при спиране на сървъра';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Обикновено не прави нищо, но от време на време извършва анализ, който подпомага заявките на сървъра. Спирането може да отнеме повече време.';

  @override
  String get adminDatabaseAnalysisLimit => 'Лимит на редовете за анализ';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Приблизително колко реда от всеки индекс прочита стъпката за оптимизиране. Повече редове дават по-добър резултат, но могат да забавят спирането.';

  @override
  String get adminDatabaseVacuum =>
      'Компактиране на базата данни при следващото стартиране';

  @override
  String get adminDatabaseVacuumHelp =>
      'Преизгражда файла на базата данни, така че да заема възможно най-малко място, което може да подобри производителността. Сървърът не може да се използва, докато операцията тече, и не показва напредък, затова не го затваряйте принудително. Изключва се автоматично след това стартиране.';

  @override
  String get adminDrawerCinemaIntros => 'Киноинтрота';

  @override
  String get adminPageDescCinemaIntros =>
      'Трейлъри и интрота преди възпроизвеждане';

  @override
  String get adminCinemaIntrosPlayBefore => 'Възпроизвеждане на интрота преди';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Включване на трейлъри на нови и предстоящи филми';

  @override
  String get adminCinemaIntrosOlder =>
      'Включване на трейлъри на по-стари филми';

  @override
  String get adminCinemaIntrosLibrary =>
      'Включване на трейлъри на филми в моите библиотеки';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Изисква настроени локални трейлъри.';

  @override
  String get adminCinemaIntrosCount => 'Брой трейлъри за възпроизвеждане';

  @override
  String get adminCinemaIntrosParental => 'Интелигентен родителски контрол';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Избира само трейлъри със същия или по-нисък възрастов рейтинг от гледаното съдържание.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Възпроизвеждане на интрота само преди неизгледано съдържание';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Възпроизвеждане само на трейлъри, подобни на гледаното съдържание';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Въз основа на общи жанрове, етикети, студиа и други.';

  @override
  String get adminCinemaIntrosCustom => 'Персонализирани интрота';

  @override
  String get adminCinemaIntrosCustomPath => 'Папка за персонализирани интрота';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Папка с видеа. Едно се избира на случаен принцип и се възпроизвежда след трейлърите.';

  @override
  String get adminCinemaIntrosCodecPath => 'Папка с интрота за кодеци';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Папка с видеа. Преди основния филм се възпроизвежда видео, чието име на файл съвпада с видеокодека, аудиокодека, аудиопрофила или с етикет.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To и DLNA сървър';

  @override
  String get adminDlnaPlayTo => 'Активиране на DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby може да открива устройства в мрежата ви и да ги управлява дистанционно.';

  @override
  String get adminDlnaServer => 'Активиране на DLNA сървъра';

  @override
  String get adminDlnaServerHelp =>
      'Позволява на сървъра да стриймва медийно съдържание към DLNA устройства.';

  @override
  String get adminDlnaDefaultUser => 'Потребител по подразбиране';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Чии библиотеки виждат свързаните устройства. Профилът на устройството може да промени тази настройка.';

  @override
  String get adminDlnaDebugLog =>
      'Активиране на DLNA дневник за отстраняване на грешки';

  @override
  String get adminDlnaDebugLogHelp =>
      'Създава големи лог файлове. Включвайте го само при отстраняване на проблеми.';

  @override
  String get adminDrawerCameraUpload => 'Качване от камерата';

  @override
  String get adminPageDescCameraUpload =>
      'Къде се запазват снимките от телефоните';

  @override
  String get adminCameraUploadPath => 'Папка за качване от камерата';

  @override
  String get adminCameraUploadPathHelp =>
      'Оставете полето празно, за да се използва папката по подразбиране. Персонализираната папка също трябва да бъде добавена като библиотека.';

  @override
  String get adminCameraUploadSubfolders =>
      'Създаване на подпапка за всяко устройство';

  @override
  String get adminDrawerConversions => 'Преобразувания';

  @override
  String get adminPageDescConversions =>
      'Преобразувано съдържание и изтегляния';

  @override
  String get adminConversionsTempPath => 'Папка за временни файлове';

  @override
  String get adminConversionsTempPathHelp =>
      'Къде се съхранява съдържанието, докато се преобразува.';

  @override
  String get adminConversionsFullSpeed => 'Преобразуване на пълна скорост';

  @override
  String get adminConversionsFullSpeedHelp =>
      'По подразбиране преобразуванията се извършват бавно, за да не се натоварва системата.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Състояние и ключ на лиценза';

  @override
  String get adminPremiereActive => 'Premiere е активен на този сървър.';

  @override
  String get adminPremiereInactive => 'Този сървър няма ключ за Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Зададен е ключ, но не е активен. Възможно е да е въведен погрешно или да е изтекъл.';

  @override
  String get adminPremiereCurrentKey => 'Текущ ключ';

  @override
  String get adminPremiereNewKey => 'Нов ключ';

  @override
  String get adminPremiereNewKeyHint =>
      'Поставете ключа от имейла си за Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Запазване на ключа';

  @override
  String get adminPremiereRemoveKey => 'Премахване на ключа';

  @override
  String get adminPremiereKeyRejected => 'Emby запази ключа, но не го прие.';

  @override
  String get adminPremiereLoadFailed =>
      'Неуспешно зареждане на състоянието на Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Изисква се Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Това изисква активен абонамент за Emby Premiere на сървъра.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Това изисква активен абонамент за Emby Premiere. Emby ще запази настройката, но няма да я използва, докато Premiere не стане активен.';

  @override
  String get embyPremiereLearnMore => 'Научете повече';

  @override
  String get embyPremiereSaveAnyway => 'Запазване въпреки това';

  @override
  String get embyPremiereEnterKey => 'Въведете ключ';

  @override
  String get adminPremiereNote =>
      'Изисква Emby Premiere. Сървърът запазва тази настройка, но няма да я използва, докато Premiere не е активен.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID на $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Личност';

  @override
  String get adminExternalIdTypeArtist => 'Изпълнител';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Изпълнител на албума';

  @override
  String get adminExternalIdTypeOtherArtist => 'Друг изпълнител';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Група на изданието';

  @override
  String get adminExternalIdTypeBook => 'Книга';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Хардуерното ускорение може да е нестабилно на някои системи. Поддържайте операционната система и видеодрайверите актуални и върнете тази настройка на „Няма“, ако видеото спре да се възпроизвежда.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Промените в настройките на метаданните се прилагат за ново съдържание. За да актуализирате съществуващо съдържание, опреснете го от страницата с подробности или опреснете библиотеката.';

  @override
  String get adminLibFetcherSettings => 'Настройки за извличане';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Настройки на изображенията за $type';
  }

  @override
  String get adminLibFetchImages => 'Извличане на изображения';

  @override
  String get adminLibMaxBackdrops =>
      'Максимален брой фонови изображения за елемент';

  @override
  String get adminLibMinBackdropWidth =>
      'Минимална ширина за изтегляне на фоново изображение';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Кутия';

  @override
  String get adminImageTypeBoxRear => 'Кутия (гръб)';

  @override
  String get adminImageTypeDisc => 'Диск';

  @override
  String get adminImageTypeMenu => 'Меню';

  @override
  String get adminActivityMediaDetails => 'Подробности за медията';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'напр. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Оригинален език';

  @override
  String get adminMetadataFieldDateAdded => 'Дата на добавяне';

  @override
  String get adminMetadataFieldArtists => 'Изпълнители';

  @override
  String get adminMetadataFieldAlbumArtists => 'Изпълнители на албума';

  @override
  String get adminMetadataFieldAlbum => 'Албум';

  @override
  String get adminMetadataFieldSeriesName => 'Име на сериала';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Номер на епизода';

  @override
  String get adminMetadataFieldSeasonNumber => 'Номер на сезона';

  @override
  String get adminMetadataFieldTrackNumber => 'Номер на песента';

  @override
  String get adminMetadataFieldDiscNumber => 'Номер на диска';

  @override
  String get adminMetadataFieldAirTime => 'Час на излъчване';

  @override
  String get adminMetadataFieldRuntime => 'Продължителност в минути';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Място на раждане';

  @override
  String get adminMetadataFieldBirthDate => 'Дата на раждане';

  @override
  String get adminMetadataFieldBirthYear => 'Година на раждане';

  @override
  String get adminMetadataFieldDeathDate => 'Дата на смъртта';

  @override
  String get adminMetadataFieldAspectRatio =>
      'Оригинално съотношение на страните';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Излъчва се преди сезон';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Излъчва се след сезон';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Излъчва се преди епизод';

  @override
  String get adminMetadataNamesHelp =>
      'Разделяйте отделните имена с точка и запетая.';

  @override
  String get adminMetadataSectionRatings => 'Оценки';

  @override
  String get adminMetadataItemLocked =>
      'Метаданните на този елемент са заключени. Отключете ги, преди да го идентифицирате.';

  @override
  String get adminMetadataNameOrIdRequired => 'Въведете име или външен ID.';

  @override
  String get adminLibMetadataReaders => 'Четци на метаданни';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Доставчици на подобни елементи: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Доставчици на медийни сегменти';

  @override
  String get adminLibEnableLibrary => 'Активиране на библиотеката';

  @override
  String get adminLibEnableLibraryHelp =>
      'Деактивирането на библиотеката я скрива от всички потребителски изгледи.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Запазване на текстовете на песни в медийните папки';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Използване на персонализиран разделител за етикети';

  @override
  String get adminLibCustomTagDelimiters =>
      'Персонализиран разделител за етикети';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Символи, които да се считат за разделители на етикети.';

  @override
  String get adminLibDelimiterWhitelist => 'Бял списък с изключения';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Елементи, които да се пропускат при разделянето на етикети, по един на ред.';

  @override
  String get adminLibDownloadLanguages => 'Езици за изтегляне';

  @override
  String get adminLibraryFolderRequired =>
      'Добавете поне една папка към тази библиотека.';

  @override
  String get adminRenameLibraryWarning =>
      'Преименуването на библиотека води до загуба на всички нейни метаданни. Продължете внимателно.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Да се премахне ли библиотеката „$name“? Файловете на диска няма да бъдат изтрити.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Следните медийни местоположения ще бъдат премахнати от библиотеката:';

  @override
  String get adminRefreshMode => 'Режим на опресняване';

  @override
  String get adminRefreshModeScan =>
      'Сканиране за нови и актуализирани файлове';

  @override
  String get adminRefreshModeMissing => 'Търсене на липсващи метаданни';

  @override
  String get adminReplaceTrickplayImages =>
      'Замяна на съществуващите миниизображения за превъртане';

  @override
  String get adminRefreshDialogHelp =>
      'Метаданните се опресняват според настройките и интернет услугите, активирани в таблото за управление.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown от $total';
  }

  @override
  String get adminLiveTvTabSources => 'Тунери и ТВ програма';

  @override
  String get adminLiveTvTabRecordings => 'Записи';

  @override
  String get adminLiveTvAddTuner => 'Добавяне на тунер';

  @override
  String get adminLiveTvEditTuner => 'Редактиране на тунер';

  @override
  String get adminLiveTvTunerType => 'Тип тунер';

  @override
  String get adminLiveTvDetectDevices => 'Откриване на устройствата ми';

  @override
  String get adminLiveTvNoNewDevices => 'Не са открити нови устройства';

  @override
  String get adminLiveTvDrmNote => 'Каналите с DRM няма да бъдат импортирани.';

  @override
  String get adminLiveTvTunerSaved => 'Тунерът е запазен';

  @override
  String get adminLiveTvDeleteTuner => 'Изтриване на тунер';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Сигурни ли сте, че искате да изтриете този тунер?';

  @override
  String get adminLiveTvDeleteProvider =>
      'Изтриване на доставчик на ТВ програма';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Сигурни ли сте, че искате да изтриете този доставчик на ТВ програма?';

  @override
  String get adminLiveTvProviderSaved => 'Доставчикът на ТВ програма е запазен';

  @override
  String get adminLiveTvAddProvider => 'Добавяне на доставчик';

  @override
  String get adminLiveTvRefreshGuide =>
      'Опресняване на данните за ТВ програмата';

  @override
  String get adminLiveTvMapChannels => 'Съпоставяне на канали';

  @override
  String get adminLiveTvNoTunerChannels => 'Не са намерени канали от тунер';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Път или URL към XMLTV файл. Сървърът го чете и проверява за актуализации. Вие носите отговорност за създаването и актуализирането на файла.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Създайте акаунт в $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Вход';

  @override
  String get adminLiveTvSdLineup => 'Пакет канали';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Изберете пакет канали. Ако списъкът е празен, проверете потребителското си име, паролата и пощенския код.';

  @override
  String get adminLiveTvGuideDays =>
      'Брой дни, за които да се изтеглят данни за ТВ програмата';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Повече дни ви позволяват да насрочвате по-далеч напред и да виждате повече предавания, но изтеглянето отнема повече време. Автоматичният режим избира стойност според броя канали.';

  @override
  String get adminLiveTvRecordingPath => 'Път по подразбиране за записи';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Къде се запазват записите. Ако полето е празно, се използва папката с програмни данни на сървъра.';

  @override
  String get adminLiveTvStartWhenPossible => 'Започване при възможност';

  @override
  String get adminLiveTvStopWhenPossible => 'Спиране при възможност';

  @override
  String get adminLiveTvMinutesBefore => 'минути преди';

  @override
  String get adminLiveTvMinutesAfter => 'минути след';

  @override
  String get adminLiveTvSectionGuide => 'Данни за ТВ програмата';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Настройки по подразбиране за записи';

  @override
  String get adminLiveTvSectionMetadata => 'Метаданни на записите';

  @override
  String adminUserLastActivity(String time) {
    return 'Последна активност: $time';
  }

  @override
  String get adminCurrentPassword => 'Текуща парола';

  @override
  String get adminChannelAccess => 'Достъп до канали';

  @override
  String get adminDeviceAccess => 'Достъп до устройства';

  @override
  String get adminDeleteFromAllLibraries => 'Всички библиотеки';

  @override
  String get adminUserDisabledBanner =>
      'Този потребител е деактивиран. Изключете „Деактивиран“ в „Разрешения“, за да може да влезе отново.';

  @override
  String get adminNewPasswordEmpty => 'Новата парола не може да е празна';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Началният час трябва да е преди крайния час';

  @override
  String get adminDashboardAlerts => 'Известия';

  @override
  String get adminSessionGoHome => 'Към началния екран';

  @override
  String get adminPlayMethodRemux => 'Ремуксиране';

  @override
  String get adminPlayMethodDirectStream => 'Директен стрийминг';

  @override
  String get adminPlayMethodDirectPlay => 'Директно възпроизвеждане';

  @override
  String get adminLogLevelTrace => 'Проследяване';

  @override
  String get adminLogLevelDebug => 'Дебъгване';

  @override
  String get adminLogLevelInformation => 'Информация';

  @override
  String get adminLogLevelWarning => 'Предупреждение';

  @override
  String get adminLogLevelError => 'Грешка';

  @override
  String get adminLogLevelCritical => 'Критично';

  @override
  String get adminLogLevelNone => 'Без';

  @override
  String get adminActivityAllUsers => 'Всички потребители';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Последно изпълнение: $time, продължителност: $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Неуспешно';

  @override
  String get adminTaskResultCancelled => 'Отменено';

  @override
  String get adminTaskResultAborted =>
      'Прекъснато поради изключване на сървъра';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds с';
  }

  @override
  String get adminDeleteTaskTrigger => 'Изтриване на тригер за задача';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Сигурни ли сте, че искате да изтриете този тригер за задача?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'На всеки $minutes минути';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'На всеки $hours часа';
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
  String get adminTimeLimitHours => 'Времево ограничение (часове)';

  @override
  String get adminTranscodingDecodingFor =>
      'Активиране на хардуерно декодиране за';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Максималният брой нишки, които транскодирането може да използва. По-малко нишки намаляват натоварването на процесора, но може да не осигурят плавно възпроизвеждане.';

  @override
  String get adminTranscodingThreadMax => 'Максимум';

  @override
  String get adminTranscodingFfmpegPath => 'Път до FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Версията на FFmpeg, която сървърът използва. Задава се на сървъра, а не тук.';

  @override
  String get adminTranscodingAudioSeek => 'Стратегия за превъртане на аудиото';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Как сървърът обработва аудиото, когато превъртате в HLS поток.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Изрязване на копираното аудио';

  @override
  String get adminTranscodingTranscodeAudio => 'Транскодиране на аудиото';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Минимално време за продължаване на аудиокнига (минути)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Аудиокнигите, спрени преди това време, се отчитат като неизслушани.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Оставащи минути за продължаване на аудиокнига';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Аудиокнигите, спрени с по-малко от този брой оставащи минути, се отчитат като изслушани.';

  @override
  String get adminBrandingSplashSection => 'Начален екран';

  @override
  String get adminBrandingSectionWebClient => 'Уеб клиент';

  @override
  String get adminBrandingSplashSizeHint =>
      'Персонализираните изображения трябва да са със съотношение 16x9 и минимален размер 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Настройки на адреса на сървъра';

  @override
  String get adminNetworkingSectionHttps => 'Настройки на HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Настройки за отдалечен достъп';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP протоколи';

  @override
  String get adminNetworkingSectionDiscovery => 'Откриване в мрежата';

  @override
  String get adminNetworkingSectionFirewall =>
      'Настройки на защитната стена и проксито';

  @override
  String get adminNetworkingLocalHttpPort => 'Номер на локален HTTP порт';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Номерът на TCP порта за HTTP сървъра.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Приемане на връзки на HTTPS порта. За да влезе в сила, трябва да е зададен и валиден сертификат.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Номер на локален HTTPS порт';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Номерът на TCP порта за HTTPS сървъра.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Добавя поддиректория към URL адреса на сървъра, например https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Обвързване с локален мрежов адрес';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Заменя локалния IP адрес на HTTP сървъра. Оставете полето празно, за да се обвърже с всички адреси. Промяната изисква рестартиране.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP адреси или записи във формат IP/мрежова маска за мрежи, третирани като локални при ограниченията на трафика и отдалечения достъп. Оставете полето празно, за да се третират всички адреси по RFC1918 като локални.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP адреси или имена на хостове на прокситата пред този сървър. Необходими са за прочитане на заглавките X-Forwarded-For. Промяната изисква рестартиране.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Път до персонализиран SSL сертификат';

  @override
  String get adminNetworkingCertPathHelp =>
      'Път до файл PKCS #12 със сертификат и частен ключ за TLS на персонализиран домейн.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Въведете паролата, ако сертификатът Ви изисква такава.';

  @override
  String get adminNetworkingAllowRemote =>
      'Разрешаване на отдалечени връзки към този сървър';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Когато е изключено, всички отдалечени връзки са блокирани.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP адреси или записи във формат IP/мрежова маска за отдалечени мрежи. Оставете полето празно, за да разрешите всички отдалечени адреси.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Режим на филтриране на отдалечени IP адреси';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Публичният порт, пренасочен към локалния HTTP порт.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Публичният порт, пренасочен към локалния HTTPS порт.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Активиране на автоматичното откриване';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Позволява на приложенията да намират този сървър на UDP порт 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Използване на същия публикуван URI на сървъра за вътрешен и външен достъп';

  @override
  String get adminNetworkingPublishedUri => 'Публикуван URI на сървъра';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Заменя URI адреса, който сървърът предоставя, въз основа на интерфейса или IP адреса на клиента.';

  @override
  String get adminNetworkingInternalUri => 'Вътрешен URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Публикуван URI на сървъра за вътрешен достъп.';

  @override
  String get adminNetworkingExternalUri => 'Външен URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Публикуван URI на сървъра за външен достъп.';

  @override
  String get adminNetworkingOtherPublishedUris =>
      'Други публикувани URI адреси';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI адреси за една подмрежа или интерфейс, записани във формат subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'Създавайте и възстановявайте моментни снимки на сървъра си. Те могат да включват базата данни, метаданните, субтитрите и изображенията за преглед при превъртане.';

  @override
  String get adminBackupDisclaimer =>
      'В зависимост от размера на библиотеката Ви създаването на резервно копие може да отнеме известно време.';

  @override
  String get adminBackupTasksWarningTitle => 'Изпълняват се планирани задачи';

  @override
  String get adminBackupTasksWarning =>
      'Спрете тези задачи или изчакайте да завършат, преди да създадете резервно копие.';

  @override
  String get adminBackupArchiveNotFound =>
      'Сървърът не успя да намери този архив с резервно копие.';

  @override
  String get adminRestoreInProgress => 'Възстановяването е в ход';

  @override
  String get adminRestoreWaitingForServer =>
      'Изчакване сървърът да стане отново достъпен.';

  @override
  String get adminRestoreSucceeded => 'Възстановяването завърши';

  @override
  String get adminLogWatch => 'Гледай';

  @override
  String get adminLogStopWatching => 'Спиране на проследяването';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Потвърдете инсталирането на добавката';

  @override
  String get adminPluginInstallDisclaimer =>
      'Инсталирането на добавка от трета страна крие рискове. Тя може да съдържа нестабилен или злонамерен код и да се промени по всяко време. Инсталирайте само добавки от автори, на които имате доверие, и знайте какво могат да правят, например да изпращат заявки към външни услуги, да забавят сканирането на библиотеката или да добавят фонови процеси.';

  @override
  String get adminGroupOverview => 'Преглед';

  @override
  String get adminGroupLibrary => 'Библиотека';

  @override
  String get adminGroupPlayback => 'Възпроизвеждане';

  @override
  String get adminGroupPeople => 'хора';

  @override
  String get adminGroupSystem => 'Системен';

  @override
  String get adminAreasLabel => 'Административни раздели';

  @override
  String get adminPagesLabel => 'Страници';

  @override
  String get adminPageDescDashboard =>
      'Състояние на сървъра, сесии и скорошна активност';

  @override
  String get adminPageDescAnalytics =>
      'Размери на библиотеките, кодеци и формати';

  @override
  String get adminPageDescActivity => 'Всичко, което се е случило на сървъра';

  @override
  String get adminPageDescTasks =>
      'Сканирания, почиствания и условия за стартиране';

  @override
  String get adminPageDescLibraries =>
      'Папки, скенери и източници на метаданни';

  @override
  String get adminPageDescDisplay =>
      'Как се показват библиотеките на потребителите';

  @override
  String get adminPageDescMetadata =>
      'Език по подразбиране, държава и изображения';

  @override
  String get adminPageDescNfo => 'Четене и запазване на NFO файлове за Kodi';

  @override
  String get adminPageDescLiveTv => 'Тунери, данни за ТВ програмата и записи';

  @override
  String get adminPageDescTranscoding =>
      'Хардуерно ускорение, енкодери, тонално картографиране';

  @override
  String get adminPageDescResume =>
      'Кога елементите се отчитат като започнати или изгледани';

  @override
  String get adminPageDescStreaming =>
      'Ограничение на битрейта за отдалечен достъп';

  @override
  String get adminPageDescTrickplay =>
      'Миниизображения за преглед при превъртане';

  @override
  String get adminPageDescUsers => 'Акаунти, достъп и родителски контрол';

  @override
  String get adminPageDescDevices =>
      'Устройства с активен вход и техните имена';

  @override
  String get adminPageDescApiKeys => 'Ключове за приложения и скриптове';

  @override
  String get adminPageDescSettings =>
      'Име на сървъра, език, пътища, производителност';

  @override
  String get adminPageDescBranding =>
      'Съобщение при вход, персонализиран CSS, начален екран';

  @override
  String get adminPageDescNetworking =>
      'Портове, HTTPS, LAN и отдалечен достъп';

  @override
  String get adminPageDescPlugins => 'Инсталирани добавки и каталог';

  @override
  String get adminPageDescRepositories => 'Откъде идват добавките';

  @override
  String get adminPageDescBackups =>
      'Създаване и възстановяване на резервни копия на сървъра';

  @override
  String get adminPageDescLogs => 'Журнални файлове на сървъра';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Търсене в $count настройки';
  }

  @override
  String get adminSearchNoResults => 'Няма съвпадащи настройки';

  @override
  String get adminSearchClear => 'Изчистване на търсенето';

  @override
  String get adminUnsavedChanges => 'Незапазени промени';

  @override
  String get adminDiscard => 'Отхвърляне';

  @override
  String get adminLeaveTitle => 'Отхвърляне на незапазените промени?';

  @override
  String get adminLeaveMessage =>
      'Промените на тази страница все още не са запазени.';

  @override
  String get adminKeepEditing => 'Продължаване на редакцията';

  @override
  String get adminDashboardLoadFailed =>
      'Неуспешно зареждане на таблото за управление';

  @override
  String get adminMediaOverview => 'Преглед на медиите';

  @override
  String get adminMediaTotalsError =>
      'Неуспешно зареждане на сървърни мултимедийни суми.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Бързо четене на това колко съдържание има на този сървър.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Налични актуализации на добавки: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Приставки, изискващи рестартиране: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Неуспешни планирани задачи: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Медийно разпространение';

  @override
  String get analyticsVideoCodecs => 'Видео кодеци';

  @override
  String get analyticsAudioCodecs => 'Аудио кодеци';

  @override
  String get analyticsContainers => 'Контейнери';

  @override
  String get analyticsTopGenres => 'Топ жанрове';

  @override
  String get analyticsReleaseYears => 'Години на издаване';

  @override
  String get analyticsContentRatings => 'Оценки на съдържанието';

  @override
  String get analyticsRuntimeBuckets => 'Кофи за изпълнение';

  @override
  String get analyticsFileFormats => 'Файлови формати';

  @override
  String get analyticsNoData => 'Няма налични данни.';

  @override
  String get adminServerInfo => 'Информация за сървъра';

  @override
  String get adminRestartPending => 'Очаква се рестартиране';

  @override
  String get adminServerPaths => 'Пътища на сървъра';

  @override
  String get adminServerActions => 'Действия на сървъра';

  @override
  String get adminRestartServer => 'Рестартирайте сървъра';

  @override
  String get adminShutdownServer => 'Изключване на сървъра';

  @override
  String get adminLibraryScanStarted => 'Сканирането на библиотеката започна';

  @override
  String errorGeneric(String error) {
    return 'Грешка: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Извършва се рестартиране на сървъра';

  @override
  String get adminServerRebootMessage =>
      'Извършва се рестартиране на сървъра, моля, рестартирайте Moonfin';

  @override
  String get adminActiveSessions => 'Активни сесии';

  @override
  String get adminSessionsLoadFailed => 'Неуспешно зареждане на сесии';

  @override
  String get adminNoActiveSessions => 'Няма активни сесии';

  @override
  String get adminRecentActivity => 'Скорошна активност';

  @override
  String get adminNoRecentActivity => 'Няма скорошна активност';

  @override
  String adminCommandFailed(String error) {
    return 'Неуспешна команда: $error';
  }

  @override
  String get adminSendMessage => 'Изпратете съобщение';

  @override
  String get adminMessageTextHint => 'Текст на съобщението';

  @override
  String get adminSetVolume => 'Задайте сила на звука';

  @override
  String get sessionPrev => 'предишна';

  @override
  String get sessionRewind => 'Превъртане назад';

  @override
  String get sessionForward => 'Напред';

  @override
  String get sessionNext => 'Следващ';

  @override
  String get sessionVolumeDown => 'том –';

  @override
  String get sessionVolumeUp => 'Звук +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Сега се играе';

  @override
  String get volume => 'Сила на звука';

  @override
  String get actions => 'Действия';

  @override
  String get videoCodec => 'Видео кодек';

  @override
  String get audioCodec => 'Аудио кодек';

  @override
  String get hwAccel => 'Хард. ускорение';

  @override
  String get completion => 'Завършване';

  @override
  String get adminClearDates => 'Ясни дати';

  @override
  String get adminActivitySeverityAll => 'Всички нива';

  @override
  String get adminActivityDateRange => 'Период';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Неуспешно зареждане на регистъра на активността: $error';
  }

  @override
  String get adminNoActivityEntries => 'Няма записи за дейност';

  @override
  String get adminEditDeviceName => 'Редактиране на името на устройството';

  @override
  String get adminCustomName => 'Персонализирано име';

  @override
  String get adminDeviceNameUpdated => 'Името на устройството е актуализирано';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Неуспешно актуализиране на устройството: $error';
  }

  @override
  String get adminDeleteDevice => 'Изтриване на устройство';

  @override
  String get adminDeviceDeleted => 'Устройството е изтрито';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Неуспешно изтриване на устройство: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Да се премахне ли устройството „$name“? Потребителят ще трябва да влезе отново на това устройство.';
  }

  @override
  String get adminDeleteAllDevices => 'Изтриване на всички устройства';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Да се премахнат ли $count устройства? Засегнатите потребители ще трябва да влязат отново. Текущото ви устройство не е засегнато.';
  }

  @override
  String get adminDevicesDeletedAll => 'Устройствата са премахнати';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Някои устройства бяха премахнати; $count не можаха да бъдат премахнати.';
  }

  @override
  String get adminDevicesLoadFailed => 'Неуспешно зареждане на устройства';

  @override
  String get adminSearchDevices => 'Търсене на устройства';

  @override
  String get adminThisDevice => 'Това устройство';

  @override
  String get adminEditName => 'Редактиране на името';

  @override
  String get adminLibrariesLoadFailed => 'Неуспешно зареждане на библиотеки';

  @override
  String get adminNoLibraries => 'Няма конфигурирани библиотеки';

  @override
  String get adminScanAllLibraries => 'Сканирайте всички библиотеки';

  @override
  String get adminAddLibrary => 'Добавяне на библиотека';

  @override
  String adminScanFailed(String error) {
    return 'Неуспешно стартиране на сканирането: $error';
  }

  @override
  String get adminRenameLibrary => 'Преименуване на библиотека';

  @override
  String get adminNewName => 'Ново име';

  @override
  String adminLibraryRenamed(String name) {
    return 'Библиотеката е преименувана на „$name“';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Неуспешно преименуване: $error';
  }

  @override
  String get adminDeleteLibrary => 'Изтриване на библиотека';

  @override
  String adminLibraryDeleted(String name) {
    return 'Библиотеката „$name“ е изтрита';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Неуспешно изтриване на библиотека: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Неуспешно добавяне на път: $error';
  }

  @override
  String get adminRemovePath => 'Премахване на пътя';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Да се ​​премахне ли „$path“ от тази библиотека?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Неуспешно премахване на пътя: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Неуспешно зареждане на библиотеката';

  @override
  String get adminNoMediaPaths => 'Няма конфигурирани пътища за медии';

  @override
  String get adminAddPath => 'Добавяне на път';

  @override
  String get adminBrowseFilesystem =>
      'Преглед на файловата система на сървъра:';

  @override
  String get adminPreferredMetadataLanguage => 'Предпочитан език за метаданни';

  @override
  String get adminMetadataLanguageHint => 'напр. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Код на държавата с метаданни';

  @override
  String get adminMetadataCountryHint => 'напр. САЩ, Германия, Франция';

  @override
  String get adminLibraryTabPaths => 'Пътища';

  @override
  String get adminLibraryTabOptions => 'Опции';

  @override
  String get adminLibraryTabDownloaders => 'Модули за изтегляне';

  @override
  String get adminLibMetadataSavers => 'Модули за запис на метаданни';

  @override
  String get adminLibSubtitleDownloaders => 'Модули за изтегляне на субтитри';

  @override
  String get adminLibLyricDownloaders => 'Модули за изтегляне на текстове';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Модули за изтегляне на метаданни: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Модули за изображения: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Този сървър не предоставя модули за изтегляне за този тип библиотека.';

  @override
  String get adminLibrarySectionGeneral => 'Общи';

  @override
  String get adminLibrarySectionMetadata => 'Метаданни';

  @override
  String get adminLibrarySectionEmbedded => 'Вградена информация';

  @override
  String get adminLibrarySectionSubtitles => 'Субтитри';

  @override
  String get adminLibrarySectionImages => 'Изображения';

  @override
  String get adminLibrarySectionSeries => 'Сериали';

  @override
  String get adminLibrarySectionMusic => 'Музика';

  @override
  String get adminLibrarySectionMovies => 'Филми';

  @override
  String get adminLibRealtimeMonitor => 'Наблюдение в реално време';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Откриване на промени във файловете и автоматичната им обработка.';

  @override
  String get adminLibEnablePhotos => 'Показване на снимки';

  @override
  String get adminLibSaveLocalMetadata =>
      'Запазване на обложките в медийните папки';

  @override
  String get adminLibRefreshInterval => 'Автоматично обновяване на метаданните';

  @override
  String get adminLibRefreshNever => 'Никога';

  @override
  String get adminLibDefault => 'По подразбиране';

  @override
  String get adminLibDisplayTitle => 'Показване';

  @override
  String get adminLibDisplaySection => 'Показване на библиотеката';

  @override
  String get adminLibFolderView =>
      'Показване на изглед с папки за обикновените медийни папки';

  @override
  String get adminLibSpecialsInSeasons =>
      'Показване на специалните епизоди в сезоните, в които са излъчени';

  @override
  String get adminLibGroupMovies => 'Групиране на филмите в колекции';

  @override
  String get adminLibGroupShows => 'Групиране на сериалите в колекции';

  @override
  String get adminLibExternalSuggestions =>
      'Показване на външно съдържание в предложенията';

  @override
  String get adminLibDateAddedSection => 'Поведение на датата на добавяне';

  @override
  String get adminLibDateAddedLabel => 'Използване на дата на добавяне от';

  @override
  String get adminLibDateAddedImport => 'Датата на сканиране в библиотеката';

  @override
  String get adminLibDateAddedFile => 'Датата на създаване на файла';

  @override
  String get adminLibMetadataTitle => 'Метаданни и изображения';

  @override
  String get adminLibMetadataLangSection => 'Предпочитан език на метаданните';

  @override
  String get adminLibChaptersSection => 'Глави';

  @override
  String get adminLibDummyChapterDuration =>
      'Продължителност на фиктивните глави (секунди)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Дължина на главите, генерирани за медия, която няма такива. Задайте 0, за да изключите.';

  @override
  String get adminLibChapterImageResolution =>
      'Резолюция на изображенията за главите';

  @override
  String get adminLibNfoTitle => 'NFO настройки';

  @override
  String get adminLibNfoHelp =>
      'NFO метаданните са съвместими с Kodi и подобни клиенти. Настройките важат за всички библиотеки, които записват NFO метаданни.';

  @override
  String get adminLibKodiUser =>
      'Потребител, за когото да се записват данните за гледане в NFO файловете';

  @override
  String get adminLibSaveImagePaths =>
      'Запазване на пътищата към изображенията в NFO файловете';

  @override
  String get adminLibPathSubstitution =>
      'Заместване на пътищата за изображенията в NFO файловете';

  @override
  String get adminLibExtraThumbs =>
      'Копиране на extrafanart изображенията в папка extrathumbs';

  @override
  String get adminLibNone => 'Няма';

  @override
  String adminLibRefreshDays(int days) {
    return '$days дни';
  }

  @override
  String get adminLibEmbeddedTitles => 'Използване на вградените заглавия';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Използване на вградените заглавия за допълненията';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Използване на вградената информация за епизодите';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Разрешаване на вградените субтитри';

  @override
  String get adminLibEmbeddedAllowAll => 'Всички';

  @override
  String get adminLibEmbeddedAllowText => 'Само текст';

  @override
  String get adminLibEmbeddedAllowImage => 'Само изображения';

  @override
  String get adminLibEmbeddedAllowNone => 'Няма';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Пропускане на изтеглянето, ако има вградени субтитри';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Пропускане на изтеглянето, ако аудиозаписът съвпада с езика за изтегляне';

  @override
  String get adminLibRequirePerfectMatch =>
      'Изискване на пълно съвпадение на субтитрите';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Запазване на субтитрите в медийните папки';

  @override
  String get adminLibChapterImageExtraction =>
      'Извличане на изображения за главите';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Извличане на изображенията за главите по време на сканирането на библиотеката';

  @override
  String get adminLibTrickplayExtraction =>
      'Извличане на Trickplay изображения';

  @override
  String get adminLibTrickplayDuringScan =>
      'Извличане на Trickplay изображенията по време на сканирането на библиотеката';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Запазване на Trickplay изображенията в медийните папки';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Автоматично обединяване на сериалите, разпределени в няколко папки';

  @override
  String get adminLibSeasonZeroName => 'Име на нулевия сезон';

  @override
  String get adminLibLufsScan => 'LUFS сканиране за нормализиране на звука';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Предпочитане на нестандартния таг за изпълнител';

  @override
  String get adminLibAutoAddToCollection =>
      'Автоматично добавяне на филмите към колекции';

  @override
  String get adminLibraryNameRequired => 'Името на библиотеката е задължително';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Неуспешно създаване на библиотека: $error';
  }

  @override
  String get adminLibraryName => 'Име на библиотеката';

  @override
  String get adminSelectedPaths => 'Избрани пътища:';

  @override
  String get adminCreateLibrary => 'Създаване на библиотека';

  @override
  String get paths => 'Пътища:';

  @override
  String get adminDisableUser => 'Деактивиране на потребителя';

  @override
  String get adminEnableUser => 'Активиране на потребителя';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Да се ​​деактивира ли $name? Те няма да могат да влязат.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Активиране на $name? Те ще могат да влязат отново.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Потребителят „$name“ е деактивиран';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Потребителят „$name“ е активиран';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Неуспешно актуализиране на потребителските правила: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Неуспешно зареждане на потребители';

  @override
  String get adminSearchUsers => 'Търсете потребители';

  @override
  String get adminEditUser => 'Редактиране на потребител';

  @override
  String get adminAddUser => 'Добавяне на потребител';

  @override
  String adminUserCreateFailed(String error) {
    return 'Неуспешно създаване на потребител: $error';
  }

  @override
  String get adminCreateUser => 'Създаване на потребител';

  @override
  String get adminPasswordOptional => 'Парола (по избор)';

  @override
  String get adminUsernameRequired =>
      'Потребителското име не може да бъде празно';

  @override
  String adminSaveFailed(String error) {
    return 'Неуспешно запазване: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Паролите не съвпадат';

  @override
  String adminFailed(String error) {
    return 'Неуспешно: $error';
  }

  @override
  String get adminUserLoadFailed => 'Неуспешно зареждане на потребителя';

  @override
  String get adminDeleteUser => 'Изтриване на потребител';

  @override
  String get admin => 'Админ';

  @override
  String get adminFullAccessWarning =>
      'Администраторите имат пълен достъп до сървъра. Давайте с повишено внимание.';

  @override
  String get administrator => 'Администратор';

  @override
  String get adminHiddenUser => 'Скрит потребител';

  @override
  String get adminAllowMediaPlayback =>
      'Разрешете възпроизвеждане на мултимедия';

  @override
  String get adminAllowAudioTranscoding => 'Разрешаване на аудио транскодиране';

  @override
  String get adminAllowVideoTranscoding => 'Разрешете прекодиране на видео';

  @override
  String get adminAllowRemuxing => 'Разрешаване на повторното муксиране';

  @override
  String get adminForceRemoteTranscoding =>
      'Принудително транскодиране на отдалечен източник';

  @override
  String get adminAllowContentDownloading =>
      'Разрешаване на изтегляне на съдържание';

  @override
  String get adminAllowPublicSharing => 'Разрешете публично споделяне';

  @override
  String get adminAllowRemoteControl =>
      'Разрешаване на дистанционно управление на други потребители';

  @override
  String get adminAllowSharedDeviceControl =>
      'Разрешаване на споделен контрол на устройството';

  @override
  String get adminAllowRemoteAccess => 'Разрешете отдалечен достъп';

  @override
  String get adminLeaveEmptyNoLimit => 'Оставете празно за без ограничение';

  @override
  String get adminMaxActiveSessions => 'Макс. активни сесии';

  @override
  String get adminAllowLiveTvAccess => 'Разрешете достъп до телевизия на живо';

  @override
  String get adminAllowLiveTvManagement =>
      'Разрешете управление на телевизия на живо';

  @override
  String get adminAllowCollectionManagement =>
      'Разрешаване на управление на колекцията';

  @override
  String get adminAllowSubtitleManagement =>
      'Разрешаване на управление на субтитрите';

  @override
  String get adminAllowLyricManagement =>
      'Разрешаване на управление на текстове';

  @override
  String get adminEnableAllLibraryAccess =>
      'Разрешете достъп до всички библиотеки';

  @override
  String get adminChangePassword => 'Промяна на паролата';

  @override
  String get adminNewPassword => 'Нова парола';

  @override
  String get adminConfirmPassword => 'Потвърдете паролата';

  @override
  String get adminSetPassword => 'Задайте парола';

  @override
  String get adminResetPassword => 'Нулиране на парола';

  @override
  String get adminPasswordReset => 'Нулиране на парола';

  @override
  String get adminPasswordUpdated => 'Паролата е актуализирана';

  @override
  String get adminUserSettings => 'Потребителски настройки';

  @override
  String get adminLibraryAccess => 'Достъп до библиотеката';

  @override
  String get adminEnableAllDevices => 'Разрешете достъп до всички устройства';

  @override
  String get adminEnableAllChannels => 'Разрешете достъпа до всички канали';

  @override
  String get adminParentalControl => 'Родителски контрол';

  @override
  String get adminMaxParentalRating => 'Максимална разрешена родителска оценка';

  @override
  String get adminMaxParentalRatingHint =>
      'Съдържанието с по-висока оценка ще бъде скрито от този потребител.';

  @override
  String get adminParentalRatingNone => 'Няма';

  @override
  String get adminBlockUnratedItems =>
      'Блокиране на елементите без или с неразпозната информация за оценка';

  @override
  String get adminUnratedBook => 'Книги';

  @override
  String get adminUnratedChannelContent => 'Канали';

  @override
  String get adminUnratedLiveTvChannel => 'Телевизия на живо';

  @override
  String get adminUnratedMovie => 'Филми';

  @override
  String get adminUnratedMusic => 'Музика';

  @override
  String get adminUnratedTrailer => 'Трейлъри';

  @override
  String get adminUnratedSeries => 'Сериали';

  @override
  String get adminAccessSchedules => 'Графици за достъп';

  @override
  String get adminAccessSchedulesHint =>
      'Разрешаване на достъп само в посочените по-долу часове. Когато не е зададен график, достъпът е разрешен през целия ден.';

  @override
  String get adminAddSchedule => 'Добавяне на график';

  @override
  String get adminScheduleDay => 'Ден';

  @override
  String get adminScheduleStart => 'Начало';

  @override
  String get adminScheduleEnd => 'Край';

  @override
  String get adminDayEveryday => 'Всеки ден';

  @override
  String get adminDayWeekday => 'Делничен ден';

  @override
  String get adminDayWeekend => 'Уикенд';

  @override
  String get adminDaySunday => 'Неделя';

  @override
  String get adminDayMonday => 'Понеделник';

  @override
  String get adminDayTuesday => 'Вторник';

  @override
  String get adminDayWednesday => 'Сряда';

  @override
  String get adminDayThursday => 'Четвъртък';

  @override
  String get adminDayFriday => 'Петък';

  @override
  String get adminDaySaturday => 'Събота';

  @override
  String get adminAllowedTags => 'Разрешени тагове';

  @override
  String get adminAllowedTagsHint =>
      'Показва се само съдържание с тези тагове. Оставете празно, за да разрешите всички.';

  @override
  String get adminBlockedTags => 'Блокирани тагове';

  @override
  String get adminBlockedTagsHint =>
      'Съдържанието с тези тагове е скрито от този потребител.';

  @override
  String get adminAddTag => 'Добавяне на таг';

  @override
  String get adminAuthProvider => 'Доставчик на удостоверяване';

  @override
  String get adminPasswordResetProvider => 'Доставчик за нулиране на паролата';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Максимален брой неуспешни опити за вход преди заключване';

  @override
  String get adminLoginAttemptsHint =>
      'Задайте 0 за стойността по подразбиране или -1, за да изключите заключването.';

  @override
  String get adminSyncPlayAccess => 'Достъп до SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Разрешаване на създаване и присъединяване към групи';

  @override
  String get adminSyncPlayJoin => 'Разрешаване на присъединяване към групи';

  @override
  String get adminSyncPlayNone => 'Без достъп';

  @override
  String get adminContentDeletionFolders =>
      'Разрешаване на изтриване на съдържание от';

  @override
  String get adminResetPasswordWarning =>
      'Това ще премахне паролата. Потребителят ще може да влезе без парола.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Сървърът върна HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Сигурни ли сте, че искате да изтриете $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Потребителят „$name“ е изтрит';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Неуспешно изтриване на потребител: $error';
  }

  @override
  String get adminCreateApiKey => 'Създайте API ключ';

  @override
  String get adminAppName => 'Име на приложението';

  @override
  String get adminApiKeyCreated => 'Ключът за API е създаден';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ключът е създаден успешно. Сървърът не върна токена. Проверете ключовете за API на сървъра.';

  @override
  String get adminKeyCopied => 'Ключът е копиран в клипборда';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Неуспешно създаване на ключ: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Ключов токен липсва в отговора на сървъра';

  @override
  String get adminRevokeApiKey => 'Отмяна на API ключ';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Отмяна на ключа за $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API ключът е отменен';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Неуспешно отмяна на ключа: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Неуспешно зареждане на API ключове';

  @override
  String get adminApiKeysTitle => 'API ключове';

  @override
  String get adminCreateKey => 'Създаване на ключ';

  @override
  String get adminNoApiKeys => 'Няма намерени API ключове';

  @override
  String get adminUnknownApp => 'Неизвестно приложение';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Токен: $token\\nСъздаден: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Създаване на резервно копие';

  @override
  String get adminBackupDatabase => 'База данни';

  @override
  String get adminBackupDatabaseAlways => 'Винаги включена';

  @override
  String get adminBackupMetadata => 'Метаданни';

  @override
  String get adminBackupSubtitles => 'Субтитри';

  @override
  String get adminBackupTrickplay => 'Trickplay изображения';

  @override
  String get adminCreatingBackup => 'Създава се резервно копие...';

  @override
  String get adminBackupCreated => 'Архивирането е създадено успешно';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Неуспешно създаване на резервно копие: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'В отговора на сървъра липсва резервен път';

  @override
  String adminBackupManifest(String name) {
    return 'Манифест: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Неуспешно зареждане на манифеста: $error';
  }

  @override
  String get adminConfirmRestore => 'Потвърдете Възстановяване';

  @override
  String get adminRestoringBackup => 'Възстановява се резервно копие...';

  @override
  String adminRestoreFailed(String error) {
    return 'Неуспешно възстановяване на архива: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Неуспешно зареждане на резервни копия';

  @override
  String get adminCreateBackup => 'Създайте резервно копие';

  @override
  String get adminNoBackups => 'Няма намерени резервни копия';

  @override
  String get adminViewDetails => 'Вижте подробности';

  @override
  String get restore => 'Възстановяване';

  @override
  String get adminLogsLoadFailed =>
      'Неуспешно зареждане на регистрационни файлове на сървъра';

  @override
  String get adminNoLogFiles => 'Няма намерени регистрационни файлове';

  @override
  String get adminLogCopied => 'Дневникът е копиран в клипборда';

  @override
  String get adminSaveLogFile => 'Запазете лог файла';

  @override
  String adminSavedTo(String path) {
    return 'Запазено в $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Неуспешно запазване на файла: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Неуспешно зареждане на $fileName';
  }

  @override
  String get adminSearchInLog => 'Търсене в дневник';

  @override
  String get adminNoMatchingLines => 'Няма съответстващи редове';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Неуспешно зареждане на задачите: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Няма намерени планирани задачи';

  @override
  String get adminNoTasksMatchFilter =>
      'Няма задачи, които отговарят на текущия филтър';

  @override
  String adminTaskStartFailed(String error) {
    return 'Неуспешно стартиране на задача: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Неуспешно спиране на задачата: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Неуспешно зареждане на задача: $error';
  }

  @override
  String get adminRunNow => 'Бягай сега';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Неуспешно премахване на тригера: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Неуспешно добавяне на тригер: $error';
  }

  @override
  String get adminLastExecution => 'Последна екзекуция';

  @override
  String get adminTriggers => 'Тригери';

  @override
  String get adminAddTrigger => 'Добавете тригер';

  @override
  String get adminNoTriggers => 'Няма конфигурирани тригери';

  @override
  String get adminTriggerType => 'Тип тригер';

  @override
  String get adminNoLimit => 'Без ограничение';

  @override
  String adminHours(String hours) {
    return '$hours час(ове)';
  }

  @override
  String get adminDayOfWeek => 'Ден от седмицата';

  @override
  String get adminSearchPlugins => 'Търсене на добавки...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Неуспешно превключване на приставката: $error';
  }

  @override
  String get adminUninstallPlugin => 'Деинсталирайте приставката';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Сигурни ли сте, че искате да деинсталирате „$name“?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Неуспешно деинсталиране на приставката: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Неуспешно инсталиране на пакет: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Неуспешно инсталиране на актуализация: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Неуспешно зареждане на добавки: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Няма плъгини, отговарящи на вашето търсене';

  @override
  String get adminNoPluginsInstalled => 'Няма инсталирани добавки';

  @override
  String adminInstallUpdate(String version) {
    return 'Инсталиране на актуализация (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Неуспешно зареждане на каталога: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Няма пакети, отговарящи на вашето търсене';

  @override
  String get adminNoPackagesAvailable => 'Няма налични пакети';

  @override
  String get adminExperimentalIntegration => 'Експериментална интеграция';

  @override
  String get adminExperimentalWarning =>
      'Интегрирането на настройките на приставките все още е експериментално. Някои страници с настройки може да не се визуализират правилно.';

  @override
  String get continueAction => 'Продължи';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '„$name“ ще бъде премахнат след рестартиране на сървъра';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Неуспешно деинсталиране: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Актуализиране на „$name“ до v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Неуспешно зареждане на приставката: $error';
  }

  @override
  String get adminPluginNotFound => 'Приставката не е намерена';

  @override
  String adminPluginVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get adminEnablePlugin => 'Активиране на приставката';

  @override
  String get adminPluginSettingsPage => 'Страница с настройки на плъгина';

  @override
  String get adminRevisionHistory => 'История на ревизиите';

  @override
  String get adminNoChangelog => 'Няма наличен регистър на промените.';

  @override
  String get adminRemoveRepository => 'Премахване на хранилище';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Сигурни ли сте, че искате да премахнете „$name“?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Неуспешно запазване на хранилища: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Неуспешно зареждане на хранилища: $error';
  }

  @override
  String get adminRepositoryNameHint => 'напр. Jellyfin Стабилен';

  @override
  String get adminRepositoryUrl => 'URL адрес на хранилището';

  @override
  String get adminAddEntry => 'Добавете запис';

  @override
  String get adminInvalidUrl => 'Невалиден URL адрес';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Не могат да се заредят настройките на приставката: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Не може да се отвори $uri';
  }

  @override
  String get adminOpenInBrowser => 'Отворете в браузъра';

  @override
  String get adminOpenExternally => 'Отворен външно';

  @override
  String get adminGeneralSettings => 'Общи настройки';

  @override
  String get adminServerName => 'Име на сървъра';

  @override
  String get adminPreferredMetadataCountry =>
      'Предпочитана държава за метаданни';

  @override
  String get adminCachePath => 'Път на кеша';

  @override
  String get adminMetadataPath => 'Път на метаданни';

  @override
  String get adminLibraryScanConcurrency =>
      'Едновременност на сканиране на библиотека';

  @override
  String get adminParallelImageEncodingLimit =>
      'Ограничение за паралелно кодиране на изображения';

  @override
  String get adminSlowResponseThreshold => 'Праг на бавна реакция (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Неуспешно зареждане на настройките за брандиране';

  @override
  String get adminLoginDisclaimer => 'Отказ от отговорност при влизане';

  @override
  String get adminLoginDisclaimerHint => 'HTML, показан под формата за влизане';

  @override
  String get adminCustomCss => 'Персонализиран CSS';

  @override
  String get adminCustomCssHint =>
      'Персонализиран CSS, приложен към уеб интерфейса';

  @override
  String get adminEnableSplashScreen => 'Активиране на началния екран';

  @override
  String get adminStreamingLoadFailed =>
      'Неуспешно зареждане на настройките за поточно предаване';

  @override
  String get adminStreamingDescription =>
      'Задайте глобални ограничения за поточно предаване на битрейт за отдалечени връзки.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Ограничение за битрейт на отдалечен клиент (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Оставете празно или 0 за неограничено';

  @override
  String get adminPlaybackLoadFailed =>
      'Неуспешно зареждане на настройките за възпроизвеждане';

  @override
  String get adminHardwareAcceleration => 'Хардуерно ускорение';

  @override
  String get adminVaapiDevice => 'VA-API устройство';

  @override
  String get adminEnableHardwareEncoding => 'Активирайте хардуерното кодиране';

  @override
  String get adminEnableHardwareDecoding =>
      'Активирайте хардуерното декодиране за:';

  @override
  String get adminEncodingThreads => 'Кодиране на нишки';

  @override
  String get adminAutomatic => '0 = автоматично';

  @override
  String get adminTranscodingTempPath => 'Временен път на транскодиране';

  @override
  String get adminEnableFallbackFont => 'Активиране на резервен шрифт';

  @override
  String get adminFallbackFontPath => 'Резервен път на шрифта';

  @override
  String get adminAllowSegmentDeletion => 'Разрешете изтриването на сегмент';

  @override
  String get adminSegmentKeepSeconds => 'Запазване на сегмент (секунди)';

  @override
  String get adminThrottleBuffering => 'Буфериране на газта';

  @override
  String get adminTrickplayLoadFailed =>
      'Неуспешно зареждане на настройките за Trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Активирайте хардуерното ускорение';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Активирайте извличането само на ключови кадри';

  @override
  String get adminKeyFrameSubtitle => 'По-бързо, но с по-ниска точност';

  @override
  String get adminScanBehavior => 'Поведение при сканиране';

  @override
  String get adminProcessPriority => 'Приоритет на процеса';

  @override
  String get adminImageSettings => 'Настройки на изображението';

  @override
  String get adminIntervalMs => 'Интервал (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Колко често да се заснемат кадри';

  @override
  String get adminWidthResolutions => 'Резолюции по ширина';

  @override
  String get adminTileWidth => 'Ширина на плочката';

  @override
  String get adminTileHeight => 'Височина на плочката';

  @override
  String get adminQualitySubtitle =>
      'По-ниски стойности = по-добро качество, по-големи файлове';

  @override
  String get adminProcessThreads => 'Обработвайте нишки';

  @override
  String get adminResumeLoadFailed =>
      'Неуспешно зареждане на настройките за възобновяване';

  @override
  String get adminResumeDescription =>
      'Конфигурирайте кога съдържанието трябва да бъде маркирано като частично възпроизведено или напълно възпроизведено.';

  @override
  String get adminMinResumePercentage => 'Минимален процент на резюме';

  @override
  String get adminMinResumeSubtitle =>
      'Съдържанието трябва да бъде възпроизведено над този процент, за да се запази прогресът';

  @override
  String get adminMaxResumePercentage => 'Максимален процент на резюме';

  @override
  String get adminMaxResumeSubtitle =>
      'Съдържанието се счита за напълно възпроизведено след този процент';

  @override
  String get adminMinResumeDuration =>
      'Минимална продължителност на възобновяването (секунди)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Елементите, по-кратки от това, не могат да бъдат възобновени';

  @override
  String get adminMinAudiobookResume =>
      'Минимален процент възобновяване на аудиокнига';

  @override
  String get adminMaxAudiobookResume =>
      'Максимален процент възобновяване на аудиокнига';

  @override
  String get adminNetworkingLoadFailed =>
      'Неуспешно зареждане на мрежовите настройки';

  @override
  String get adminNetworkingWarning =>
      'Промените в мрежовите настройки може да изискват рестартиране на сървъра.';

  @override
  String get adminEnableRemoteAccess => 'Активиране на отдалечен достъп';

  @override
  String get ports => 'Портове';

  @override
  String get adminHttpPort => 'HTTP порт';

  @override
  String get adminHttpsPort => 'HTTPS порт';

  @override
  String get adminPublicHttpsPort => 'Обществен HTTPS порт';

  @override
  String get adminBaseUrl => 'Основен URL адрес';

  @override
  String get adminBaseUrlHint => 'напр. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Активирайте HTTPS';

  @override
  String get adminLocalNetwork => 'Локална мрежа';

  @override
  String get adminLocalNetworkAddresses => 'Адреси на локална мрежа';

  @override
  String get adminKnownProxies => 'Известни проксита';

  @override
  String get adminRemoteIpFilter => 'Отдалечен IP филтър';

  @override
  String get adminRemoteIpFilterEntries => 'Отдалечен IP филтър';

  @override
  String get adminCertificatePath => 'Път на сертификата';

  @override
  String get whitelist => 'Бял списък';

  @override
  String get blacklist => 'Черен списък';

  @override
  String get notSet => 'Не е зададено';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Неуспешно зареждане на метаданните: $error';
  }

  @override
  String get adminRefreshMetadata => 'Обновяване на метаданните';

  @override
  String get recursive => 'Рекурсивен';

  @override
  String get adminReplaceAllMetadata => 'Замяна на всички метаданни';

  @override
  String get adminMetadataRefreshRequested =>
      'Поискано е опресняване на метаданни';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Неуспешно опресняване на метаданните: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Няма открити отдалечени съвпадения';

  @override
  String get adminRemoteResults => 'Дистанционни резултати';

  @override
  String get adminRemoteMetadataApplied => 'Приложени са отдалечени метаданни';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Неуспешно отдалечено търсене: $error';
  }

  @override
  String get adminUpdateContentType => 'Актуализиране на типа съдържание';

  @override
  String get adminContentType => 'Тип съдържание';

  @override
  String get adminContentTypeUpdated => 'Актуализиран тип съдържание';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Неуспешно актуализиране на типа съдържание: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Неуспешно зареждане на редактора на метаданни';

  @override
  String get adminNoPeopleEntries => 'Без запис на хора';

  @override
  String get adminNoExternalIds => 'Няма налични външни идентификатори';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType изображението е актуализирано';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Неуспешно изтегляне на изображение: $error';
  }

  @override
  String get adminUnsupportedImageFormat =>
      'Неподдържан формат на изображението';

  @override
  String get adminImageReadFailed =>
      'Неуспешно четене на избраното изображение';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType изображението е качено';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Неуспешно качване на изображение: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Изтриване на $imageType изображение';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType изображението е изтрито';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Неуспешно изтриване на изображение: $error';
  }

  @override
  String get adminAllProviders => 'Всички доставчици';

  @override
  String get adminNoRemoteImages => 'Няма намерени отдалечени изображения';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Неуспешно откриване на тунер: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U тунер';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Файл или URL';

  @override
  String get adminTunerIpAddress => 'IP адрес на тунера';

  @override
  String get adminTunerFriendlyName => 'Показвано име';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Лимит на едновременните връзки';

  @override
  String get adminTunerCountHelp =>
      'Максималният брой потоци, които тунерът позволява едновременно. Задайте 0 за неограничено.';

  @override
  String get adminTunerFallbackBitrate =>
      'Резервен максимален битрейт за стрийминг';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Импортиране само на любимите канали';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Разрешаване на хардуерно прекодиране';

  @override
  String get adminTunerAllowFmp4 =>
      'Разрешаване на fMP4 контейнер за прекодиране';

  @override
  String get adminTunerAllowStreamSharing =>
      'Разрешаване на споделяне на потока';

  @override
  String get adminTunerEnableStreamLooping =>
      'Включване на зацикляне на потока';

  @override
  String get adminTunerIgnoreDts => 'Игнориране на DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Четене на входа с оригиналната честота на кадрите';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Файл или URL';

  @override
  String get adminXmltvMoviePrefix => 'Префикс за филми';

  @override
  String get adminXmltvMovieCategories => 'Категории за филми';

  @override
  String get adminXmltvCategoriesHelp =>
      'Разделяйте няколко категории с вертикална черта.';

  @override
  String get adminXmltvKidsCategories => 'Категории за деца';

  @override
  String get adminXmltvNewsCategories => 'Категории за новини';

  @override
  String get adminXmltvSportsCategories => 'Категории за спорт';

  @override
  String get adminSdUsername => 'Потребителско име';

  @override
  String get adminSdPassword => 'Парола';

  @override
  String get adminSdCountry => 'Държава';

  @override
  String get adminSdCountrySelect => 'Изберете държава';

  @override
  String get adminSdPostalCode => 'Пощенски код';

  @override
  String get adminEnableAllTuners => 'Включване на всички тунери';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Неуспешно премахване на тунера: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Неуспешно премахване на доставчик: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Път за запис на серия';

  @override
  String get adminMovieRecordingPath => 'Път за записите на филми';

  @override
  String get adminGuideDaysAuto => 'Автоматично';

  @override
  String get adminRecordingPostProcessor =>
      'Път до приложението за последваща обработка';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Аргументи за последващата обработка';

  @override
  String get adminSaveRecordingNfo => 'Запазване на NFO метаданни за записите';

  @override
  String get adminSaveRecordingImages => 'Запазване на изображения за записите';

  @override
  String get adminLiveTvSectionPaths => 'Пътища за записите';

  @override
  String get adminLiveTvSectionPostProcessing => 'Последваща обработка';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Неуспешно запазване на настройките: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Неуспешно зареждане на администрацията на телевизия на живо';

  @override
  String get adminTunerDevices => 'Тунер устройства';

  @override
  String get adminNoTunerHosts => 'Няма конфигурирани хостове за тунер';

  @override
  String get adminGuideProviders => 'Доставчици на ръководства';

  @override
  String get adminGuideRefreshStarted =>
      'Обновяването на данните за програмата започна';

  @override
  String get adminGuideRefreshUnavailable =>
      'Задачата за обновяване на програмата не е налична на този сървър.';

  @override
  String get adminNoListingProviders =>
      'Няма конфигурирани доставчици на обяви';

  @override
  String get adminSettingsSaved => 'Настройките са запазени';

  @override
  String get adminBackupsNotAvailable =>
      'Резервните копия не са налични на тази сървърна компилация.';

  @override
  String get adminRestoreWarning1 =>
      'Възстановяването ще замени ВСИЧКИ текущи данни на сървъра с резервните данни.';

  @override
  String get adminRestoreWarning2 =>
      'Текущите настройки на сървъра, потребителите и библиотечните данни ще бъдат презаписани.';

  @override
  String get adminRestoreWarning3 =>
      'Сървърът ще се рестартира след възстановяване.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Да се ​​възстанови ли резервното копие $name сега?';
  }

  @override
  String get adminBackupsTitle => 'Архивиране';

  @override
  String get adminUnknownDate => 'Неизвестна дата';

  @override
  String get adminUnnamedBackup => 'Резервно копие без име';

  @override
  String get adminApply => 'Прилагане';

  @override
  String get adminLogsTitle => 'Сървърни регистрационни файлове';

  @override
  String get adminLogsNewestFirst => 'Първо най-новите';

  @override
  String get adminLogsOldestFirst => 'Първо най-старите';

  @override
  String get adminLogsJustNow => 'Току-що';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes преди мин';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hoursпреди ч';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$daysпреди д';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Неуспешно зареждане на $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count съвпадения';
  }

  @override
  String get adminLogViewerNoMatches => 'Няма съответстващи редове';

  @override
  String get adminMetadataEditorTitle => 'Редактор на метаданни';

  @override
  String get adminMetadataIdentify => 'Идентифициране';

  @override
  String get adminMetadataType => 'Тип';

  @override
  String get adminMetadataDetails => 'Подробности';

  @override
  String get adminMetadataExternalIds => 'Външни идентификатори';

  @override
  String get adminMetadataImages => 'Изображения';

  @override
  String get adminMetadataFieldTitle => 'Заглавие';

  @override
  String get adminMetadataFieldSortTitle => 'Сортиране на заглавие';

  @override
  String get adminMetadataFieldOriginalTitle => 'Оригинално заглавие';

  @override
  String get adminMetadataFieldPremiereDate => 'Премиерна дата (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldEndDate => 'Крайна дата (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldProductionYear => 'Година на производство';

  @override
  String get adminMetadataFieldOfficialRating => 'Официален рейтинг';

  @override
  String get adminMetadataFieldCommunityRating => 'Рейтинг на общността';

  @override
  String get adminMetadataFieldCriticRating => 'Критичен рейтинг';

  @override
  String get adminMetadataFieldCustomRating => 'Персонализиран рейтинг';

  @override
  String get adminMetadataFieldTagline => 'Слоган';

  @override
  String get adminMetadataFieldOverview => 'Преглед';

  @override
  String get adminMetadataFieldDisplayOrder => 'Ред на показване';

  @override
  String get adminMetadataDisplayOrderAired => 'По излъчване';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Дата на първо излъчване';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Абсолютно';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Дигитално';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Сюжетна линия';

  @override
  String get adminMetadataDisplayOrderProduction => 'По продукция';

  @override
  String get adminMetadataDisplayOrderTv => 'телевизор';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Алтернативен';

  @override
  String get adminMetadataDisplayOrderRegional => 'Регионален';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Алтернативен DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Дата на промяна';

  @override
  String get adminMetadataDisplayOrderSortName => 'Име за сортиране';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Дата на излизане';

  @override
  String get adminMetadataSettings => 'Настройки на метаданните';

  @override
  String get adminMetadataDownloadLanguage => 'Предпочитан език за изтегляне';

  @override
  String get adminMetadataCountryRegion => 'Държава/регион';

  @override
  String get adminMetadataInheritHelp =>
      'Оставете на „По подразбиране“, за да се наследи настройката от родителския елемент или от зададената по подразбиране за сървъра.';

  @override
  String get adminMetadataField3DFormat => '3D формат';

  @override
  String get adminMetadataPersonKindActor => 'Актьор';

  @override
  String get adminMetadataPersonKindDirector => 'Режисьор';

  @override
  String get adminMetadataPersonKindComposer => 'Композитор';

  @override
  String get adminMetadataPersonKindWriter => 'Сценарист';

  @override
  String get adminMetadataPersonKindGuestStar => 'Гост-звезда';

  @override
  String get adminMetadataPersonKindProducer => 'Продуцент';

  @override
  String get adminMetadataPersonKindConductor => 'Диригент';

  @override
  String get adminMetadataPersonKindLyricist => 'Текстописец';

  @override
  String get adminMetadataPersonKindArranger => 'Аранжор';

  @override
  String get adminMetadataPersonKindEngineer => 'Звукоинженер';

  @override
  String get adminMetadataPersonKindMixer => 'Миксиране';

  @override
  String get adminMetadataPersonKindRemixer => 'Ремиксер';

  @override
  String get adminMetadataPersonKindCreator => 'Създател';

  @override
  String get adminMetadataPersonKindArtist => 'Изпълнител';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Изпълнител на албума';

  @override
  String get adminMetadataPersonKindAuthor => 'Автор';

  @override
  String get adminMetadataPersonKindIllustrator => 'Илюстратор';

  @override
  String get adminMetadataPersonKindPenciller => 'Художник (молив)';

  @override
  String get adminMetadataPersonKindInker => 'Художник (туш)';

  @override
  String get adminMetadataPersonKindColorist => 'Колорист';

  @override
  String get adminMetadataPersonKindLetterer => 'Художник (надписи)';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Художник на корицата';

  @override
  String get adminMetadataPersonKindEditor => 'Редактор';

  @override
  String get adminMetadataPersonKindTranslator => 'Преводач';

  @override
  String get adminMetadataPersonKindNarrator => 'Разказвач';

  @override
  String get adminMetadataAirDays => 'Дни на излъчване';

  @override
  String get adminMetadataLockItem =>
      'Заключете този елемент, за да предотвратите бъдещи промени в метаданните';

  @override
  String get adminMetadataEnabledFields => 'Активирани полета';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Премахнете отметката от дадено поле, за да го заключите и да предотвратите промяна на данните му.';

  @override
  String get adminMetadataLockFieldName => 'Име';

  @override
  String get adminMetadataLockFieldOverview => 'Преглед';

  @override
  String get adminMetadataLockFieldGenres => 'Жанрове';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Възрастов рейтинг';

  @override
  String get adminMetadataLockFieldCast => 'хора';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Места на продукцията';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Място на раждане';

  @override
  String get adminMetadataLockFieldRuntime => 'Време за изпълнение';

  @override
  String get adminMetadataLockFieldStudios => 'Студия';

  @override
  String get adminMetadataLockFieldTags => 'Етикети';

  @override
  String get adminMetadataGenres => 'Жанрове';

  @override
  String get adminMetadataTags => 'Етикети';

  @override
  String get adminMetadataStudios => 'Студия';

  @override
  String get adminMetadataPeople => 'хора';

  @override
  String get adminMetadataAddGenre => 'Добавяне на жанр';

  @override
  String get adminMetadataAddTag => 'Добавете етикет';

  @override
  String get adminMetadataAddStudio => 'Добавете студио';

  @override
  String get adminMetadataAddPerson => 'Добавяне на човек';

  @override
  String get adminMetadataEditPerson => 'Редактиране на човек';

  @override
  String get adminMetadataRole => 'Роля';

  @override
  String get adminMetadataImagePrimary => 'Първичен';

  @override
  String get adminMetadataImageBackdrop => 'фон';

  @override
  String get adminMetadataImageLogo => 'Лого';

  @override
  String get adminMetadataImageBanner => 'Банер';

  @override
  String get adminMetadataImageThumb => 'Палец';

  @override
  String get adminMetadataProvider => 'Доставчик';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType изображението е актуализирано';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType изображението е качено';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType изображението е изтрито';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Неуспешно изтегляне на изображение: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Неуспешно четене на избраното изображение';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Неуспешно качване на изображение: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Изтриване на $imageType изображение';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Това премахва текущото изображение от елемента.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Неуспешно изтриване на изображение: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Изберете $imageType изображение';
  }

  @override
  String get adminMetadataUpload => 'Качване';

  @override
  String get adminMetadataUpdate => 'Актуализация';

  @override
  String get adminMetadataRemoteImage => 'Дистанционно изображение';

  @override
  String get adminPluginsInstalled => 'Инсталиран';

  @override
  String get adminPluginsCatalog => 'Каталог';

  @override
  String get adminPluginsActive => 'Активен';

  @override
  String get adminPluginsRestart => 'Рестартирайте';

  @override
  String get adminPluginsRestartRequired => 'Изисква се рестартиране';

  @override
  String get adminPluginsNoSearchResults =>
      'Няма плъгини, отговарящи на вашето търсене';

  @override
  String get adminPluginsNoneInstalled => 'Няма инсталирани добавки';

  @override
  String get adminPluginsNoneActive => 'Няма активни добавки';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Няма добавки, които изискват рестартиране на сървъра';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Налична актуализация: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Налична актуализация';

  @override
  String get adminPluginsPendingRemoval =>
      'Очаква премахване след рестартиране';

  @override
  String get adminPluginsChangesPending => 'Промени в очакване на рестартиране';

  @override
  String get adminPluginsEnable => 'Активиране';

  @override
  String get adminPluginsDisable => 'Деактивиране';

  @override
  String get adminPluginsInstallUpdate => 'Инсталирайте актуализация';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Инсталиране на актуализация (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Няма пакети, отговарящи на вашето търсене';

  @override
  String get adminPluginsCatalogEmpty => 'Няма налични пакети';

  @override
  String adminPluginsInstalling(String name) {
    return '„$name“ се инсталира...';
  }

  @override
  String get adminPluginDetailExperimental => 'Експериментална интеграция';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Интегрирането на настройките на приставките все още е експериментално. Някои полета или оформления може все още да не се визуализират правилно.';

  @override
  String get adminPluginDetailToggle404 =>
      'Неуспешно превключване на приставката. Сървърът не можа да намери тази версия на приставката. Опитайте да опресните приставките, след което опитайте отново.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Неуспешно превключване на приставката. Моля, проверете регистрационните файлове на сървъра за подробности.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Настройки';
  }

  @override
  String get adminPluginDetailDetails => 'Подробности';

  @override
  String get adminPluginDetailDeveloper => 'Разработчик';

  @override
  String get adminPluginDetailRepository => 'Хранилище';

  @override
  String get adminPluginDetailBundled => 'В пакет';

  @override
  String get adminPluginDetailEnablePlugin => 'Активиране на приставката';

  @override
  String get adminPluginDetailRestartRequired =>
      'Необходимо е рестартиране на сървъра, за да влязат в сила промените.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Този плъгин ще бъде премахнат след рестартиране на сървъра.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Този плъгин работи неправилно и може да не работи правилно.';

  @override
  String get adminPluginDetailNotSupported =>
      'Този плъгин не се поддържа от текущата версия на сървъра.';

  @override
  String get adminPluginDetailSuperseded =>
      'Този плъгин е заменен от по-нова версия.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Неуспешно зареждане на хранилища: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Премахване на хранилище';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Сигурни ли сте, че искате да премахнете „$name“?';
  }

  @override
  String get adminReposRemove => 'Премахване';

  @override
  String adminReposSaveFailed(String error) {
    return 'Неуспешно запазване на хранилища: $error';
  }

  @override
  String get adminReposEmpty => 'Няма конфигурирани хранилища';

  @override
  String get adminReposEmptySubtitle =>
      'Добавете хранилище, за да разглеждате наличните добавки';

  @override
  String get adminReposUnnamed => '(неназован)';

  @override
  String get adminReposEditTitle => 'Редактиране на хранилище';

  @override
  String get adminReposAddTitle => 'Добавяне на хранилище';

  @override
  String get adminReposUrl => 'URL адрес на хранилището';

  @override
  String get adminReposNameHint => 'напр. Jellyfin Стабилен';

  @override
  String get adminPluginSettingsInvalidUrl => 'Невалиден URL адрес';

  @override
  String get adminGeneralSettingsTitle => 'Общи настройки';

  @override
  String get adminGeneralMetadataLanguage => 'Предпочитан език за метаданни';

  @override
  String get adminGeneralMetadataLanguageHint => 'напр. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Предпочитана държава за метаданни';

  @override
  String get adminGeneralMetadataCountryHint => 'напр. САЩ, Германия, Франция';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Едновременност на сканиране на библиотека';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Ограничение за паралелно кодиране на изображения';

  @override
  String get adminUnknownError => 'Неизвестна грешка';

  @override
  String get adminBrowse => 'Прегледайте';

  @override
  String get adminCloseBrowser => 'Затворете браузъра';

  @override
  String get adminNetworkingTitle => 'Работа в мрежа';

  @override
  String get adminNetworkingRestartWarning =>
      'Промените в мрежовите настройки може да изискват рестартиране на сървъра.';

  @override
  String get adminNetworkingEnableHttps => 'Активирайте HTTPS';

  @override
  String get adminNetworkingAddressHint => 'напр. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Известни проксита';

  @override
  String get adminNetworkingProxyHint => 'напр. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Бял списък';

  @override
  String get adminNetworkingBlacklist => 'Черен списък';

  @override
  String get adminNetworkingAddEntry => 'Добавете запис';

  @override
  String get adminBrandingTitle => 'Брандиране';

  @override
  String get adminBrandingLoginDisclaimer => 'Отказ от отговорност при влизане';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML, показан под формата за влизане';

  @override
  String get adminBrandingCustomCss => 'Персонализиран CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Персонализиран CSS, приложен към уеб интерфейса';

  @override
  String get adminBrandingEnableSplash => 'Активиране на началния екран';

  @override
  String get adminBrandingSplashUpload => 'Качване на изображение';

  @override
  String get adminBrandingSplashUploaded => 'Началният екран е обновен';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Неуспешно качване на началния екран';

  @override
  String get adminBrandingSplashDeleted => 'Началният екран е премахнат';

  @override
  String get adminBrandingNoSplash => 'Няма персонализиран начален екран';

  @override
  String get adminPlaybackHwAccel => 'Хардуерно ускорение';

  @override
  String get adminPlaybackHwAccelLabel => 'Хардуерно ускорение';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'Активирайте хардуерното кодиране';

  @override
  String get adminPlaybackQsvDevice => 'QSV устройство';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Включване на подобрения NVDEC декодер';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Предпочитане на системния хардуерен декодер';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-битово HEVC декодиране';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-битово VP9 декодиране';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-битово декодиране';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12-битово декодиране';

  @override
  String get adminPlaybackHwEncodingSection => 'Хардуерно кодиране';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Разрешаване на HEVC кодиране';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Разрешаване на AV1 кодиране';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Включване на Intel нискоенергийния H.264 кодер';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Включване на Intel нискоенергийния HEVC кодер';

  @override
  String get adminPlaybackToneMapping => 'Тонално преобразуване';

  @override
  String get adminPlaybackEnableTonemapping =>
      'Включване на тонално преобразуване';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Включване на VPP тонално преобразуване';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Включване на VideoToolbox тонално преобразуване';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Алгоритъм за тонално преобразуване';

  @override
  String get adminPlaybackTonemappingMode => 'Режим на тонално преобразуване';

  @override
  String get adminPlaybackTonemappingRange =>
      'Обхват на тоналното преобразуване';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Обезцветяване при тоналното преобразуване';

  @override
  String get adminPlaybackTonemappingPeak => 'Пик на тоналното преобразуване';

  @override
  String get adminPlaybackTonemappingParam =>
      'Параметър на тоналното преобразуване';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Яркост при VPP тонално преобразуване';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Контраст при VPP тонално преобразуване';

  @override
  String get adminPlaybackEncoderPreset => 'Профил на кодера';

  @override
  String get adminPlaybackH264Crf => 'CRF при H.264 кодиране';

  @override
  String get adminPlaybackH265Crf => 'CRF при H.265 (HEVC) кодиране';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Метод на деинтерлейсинг';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Удвояване на честотата на кадрите при деинтерлейсинг';

  @override
  String get adminPlaybackAudioSection => 'Звук';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'Включване на VBR кодиране на звука';

  @override
  String get adminPlaybackDownmixBoost => 'Усилване при смесване на звука';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Алгоритъм за стерео смесване';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Максимален размер на опашката за мултиплексиране';

  @override
  String get adminPlaybackAutoOption => 'Автоматично';

  @override
  String get adminPlaybackEncoding => 'Кодиране';

  @override
  String get adminPlaybackEncodingThreads => 'Кодиране на нишки';

  @override
  String get adminPlaybackFallbackFont => 'Активиране на резервен шрифт';

  @override
  String get adminPlaybackFallbackFontPath => 'Резервен път на шрифта';

  @override
  String get adminPlaybackStreaming => 'Поточно предаване';

  @override
  String get adminResumeVideo => 'видео';

  @override
  String get adminResumeAudiobooks => 'Аудиокниги';

  @override
  String get adminStreamingBitrateLimit =>
      'Ограничение за битрейт на отдалечен клиент (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Оставете празно или 0 за неограничено';

  @override
  String get adminTrickplayHwAccel => 'Активирайте хардуерното ускорение';

  @override
  String get adminTrickplayHwEncoding => 'Активирайте хардуерното кодиране';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Активирайте извличането само на ключови кадри';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'По-бързо, но с по-ниска точност';

  @override
  String get adminTrickplayNonBlocking => 'Неблокиращ';

  @override
  String get adminTrickplayBlocking => 'Блокиране';

  @override
  String get adminTrickplayPriorityHigh => 'високо';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Над нормалното';

  @override
  String get adminTrickplayPriorityNormal => 'нормално';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Под нормалното';

  @override
  String get adminTrickplayPriorityIdle => 'празен ход';

  @override
  String get adminTrickplayImageSettings => 'Настройки на изображението';

  @override
  String get adminTrickplayInterval => 'Интервал (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Колко често да се заснемат кадри';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Ширини на пиксели, разделени със запетаи (напр. 320)';

  @override
  String get adminTrickplayQuality => 'качество';

  @override
  String get adminTrickplayQScale => 'Качествена скала';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'По-ниски стойности = по-добро качество, по-големи файлове';

  @override
  String get adminTrickplayJpegQuality => 'JPEG качество';

  @override
  String get adminTrickplayProcessing => 'Обработка';

  @override
  String get adminTasksEmpty => 'Няма намерени планирани задачи';

  @override
  String get adminTasksNoFilterMatch =>
      'Няма задачи, които отговарят на текущия филтър';

  @override
  String get adminTaskCancelling => 'Отменя се...';

  @override
  String get adminTaskRunning => 'Работи...';

  @override
  String get adminTaskNeverRun => 'Никога не бягайте';

  @override
  String get adminTaskStop => 'Спри';

  @override
  String get adminRunningTasks => 'Изпълнявани задачи';

  @override
  String get adminTaskRun => 'Бягай';

  @override
  String get adminTaskDetailLastExecution => 'Последна екзекуция';

  @override
  String get adminTaskDetailStarted => 'започна';

  @override
  String get adminTaskDetailEnded => 'Приключи';

  @override
  String get adminTaskDetailDuration => 'Продължителност';

  @override
  String get adminTaskDetailErrorLabel => 'грешка:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Всеки ден в $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Всеки $day в $time';
  }

  @override
  String get adminTaskTriggerStartup => 'При стартиране на приложението';

  @override
  String get adminTaskTriggerTypeDaily => 'Ежедневно';

  @override
  String get adminTaskTriggerTypeWeekly => 'Ежеседмично';

  @override
  String get adminTaskTriggerTypeInterval => 'На интервал';

  @override
  String get adminTaskTriggerIntervalLabel => 'Интервал';

  @override
  String get adminTaskTriggerEveryHour => 'Всеки час';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часа',
      one: '1 час',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'време';

  @override
  String get adminActivityJustNow => 'Току-що';

  @override
  String get adminActivityLastHour => 'Последен час';

  @override
  String get adminActivityToday => 'Днес';

  @override
  String get adminActivityYesterday => 'Вчера';

  @override
  String get adminActivityOlder => 'По-стари';

  @override
  String adminActivityDaysAgo(int days) {
    return '$daysпреди д';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hoursпреди ч';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes преди мин';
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
      'Конфигурирайте генерирането на Trickplay изображения за миниатюрите при превъртане.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Обществен HTTPS порт';

  @override
  String get adminNetworkingBaseUrl => 'Основен URL адрес';

  @override
  String get adminNetworkingBaseUrlHint => 'напр. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Публичен HTTP порт';

  @override
  String get adminNetworkingRequireHttps => 'Изискване на HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Пренасочва всички отдалечени заявки към HTTPS. Няма ефект, ако сървърът няма валиден сертификат.';

  @override
  String get adminNetworkingCertPassword => 'Парола на сертификата';

  @override
  String get adminNetworkingEnableIpv4 => 'Включване на IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Включване на IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'LAN мрежи';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Отдалечен IP филтър';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API устройство';

  @override
  String get adminPlaybackAutomatic => '0 = автоматично';

  @override
  String get adminPlaybackTranscodeTempPath => 'Временен път на транскодиране';

  @override
  String get adminPlaybackSegmentDeletion => 'Разрешете изтриването на сегмент';

  @override
  String get adminPlaybackSegmentKeep => 'Запазване на сегмент (секунди)';

  @override
  String get adminPlaybackThrottleBuffering => 'Буфериране на газта';

  @override
  String get adminPlaybackThrottleDelay =>
      'Забавяне при ограничаване (секунди)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Разрешаване на извличане на субтитри в движение';

  @override
  String get adminResumeMinPct => 'Минимален процент на резюме';

  @override
  String get adminResumeMinPctSubtitle =>
      'Съдържанието трябва да бъде възпроизведено над този процент, за да се запази прогресът';

  @override
  String get adminResumeMaxPct => 'Максимален процент на резюме';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Съдържанието се счита за напълно възпроизведено след този процент';

  @override
  String get adminResumeMinDuration =>
      'Минимална продължителност на възобновяването (секунди)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Елементите, по-кратки от това, не могат да бъдат възобновени';

  @override
  String get adminTrickplayScanBehavior => 'Поведение при сканиране';

  @override
  String get adminTrickplayProcessPriority => 'Приоритет на процеса';

  @override
  String get adminTrickplayTileWidth => 'Ширина на плочката';

  @override
  String get adminTrickplayTileHeight => 'Височина на плочката';

  @override
  String get adminTrickplayProcessThreads => 'Обработвайте нишки';

  @override
  String get adminTrickplayWidthResolutions => 'Резолюции по ширина';

  @override
  String get adminMetadataDefault => 'По подразбиране';

  @override
  String get adminMetadataContentTypeUpdated => 'Актуализиран тип съдържание';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Неуспешно актуализиране на типа съдържание: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Праг на бавна реакция (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Включване на предупрежденията за бавен отговор';

  @override
  String get adminGeneralQuickConnect => 'Включване на Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Сървър';

  @override
  String get adminGeneralSectionMetadata => 'Метаданни';

  @override
  String get adminGeneralSectionPaths => 'Пътища';

  @override
  String get adminGeneralSectionPerformance => 'Производителност';

  @override
  String get adminGeneralCachePath => 'Път на кеша';

  @override
  String get adminGeneralMetadataPath => 'Път на метаданни';

  @override
  String get adminGeneralServerName => 'Име на сървъра';

  @override
  String get adminGeneralDisplayLanguage => 'Предпочитан език на показване';

  @override
  String get adminSettingsLoadFailed => 'Неуспешно зареждане на настройките';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Неуспешно актуализиране на съпоставянията: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Времево ограничение: $duration';
  }

  @override
  String get folders => 'Папки';

  @override
  String get libraries => 'Библиотеки';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay деактивиран';

  @override
  String get syncPlayDisabledMessage =>
      'Активирайте SyncPlay в Настройки, за да използвате синхронизирано възпроизвеждане.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Сървърът не се поддържа';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay изисква Jellyfin сървър. Текущият сървър не го поддържа.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Група';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay група';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# участници',
      one: '# участник',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Игнорирайте чакането';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Не задържайте групата, докато това устройство буферира';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Продължете локално, без да чакате бавни членове';

  @override
  String get syncPlayRepeat => 'Повторете';

  @override
  String get syncPlayRepeatSubtitle =>
      'Повтаряне на един елемент или на цялата опашка';

  @override
  String get syncPlayRepeatOne => 'един';

  @override
  String get syncPlayShuffleSubtitle =>
      'Възпроизвеждане на опашката по ред или разбъркано';

  @override
  String get syncPlayShuffleModeShuffled => 'Разбъркано';

  @override
  String get syncPlayShuffleModeSorted => 'Сортирани';

  @override
  String get syncPlayParticipantYou => 'Вие';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'все още няма нищо в опашката';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Другите могат да се присъединят от екрана си за SyncPlay, докато тази група съществува.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Синхронизиране на текущата опашка за възпроизвеждане';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Заменете груповата опашка с това, което се възпроизвежда локално';

  @override
  String get syncPlayLeaveGroup => 'Напускане на групата';

  @override
  String get syncPlayGroupQueue => 'Групова опашка';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Артикул $index';
  }

  @override
  String get syncPlayPlayNow => 'Играйте сега';

  @override
  String get syncPlayCreateNewGroup => 'Създайте нова група';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Гледайте заедно с всички, които се присъединят';

  @override
  String get syncPlayGroupName => 'Име на групата';

  @override
  String get syncPlayDefaultGroupName => 'Моята SyncPlay група';

  @override
  String get syncPlayCreateGroup => 'Създайте група';

  @override
  String get syncPlayAvailableGroups => 'Налични групи';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Налични групи · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Няма налични групи';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Тук ще се показват групите, създадени от други потребители на този сървър.';

  @override
  String get syncPlayJoinGroupQuestion => 'Присъединяване към SyncPlay група?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Присъединяването към SyncPlay група може да замени текущата ви опашка за възпроизвеждане. Продължаване?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Присъединяването към група може да замени текущата ви опашка за възпроизвеждане.';

  @override
  String get syncPlayJoin => 'Присъединете се';

  @override
  String get syncPlayStateIdle => 'празен ход';

  @override
  String get syncPlayStateWaiting => 'Чакане';

  @override
  String get syncPlayStatePaused => 'На пауза';

  @override
  String get syncPlayStatePlaying => 'Играя';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName се присъедини към групата SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName напусна SyncPlay групата';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay достъпът е отказан';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Нямате достъп до един или повече елементи в тази SyncPlay група. Помолете собственика на групата да потвърди разрешенията на библиотеката или да изберете друга опашка.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Възпроизвеждането се синхронизира към $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Гласовото търсене не е налично.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Неуспешна директна игра';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Директното възпроизвеждане не успя да започне за този Dolby Vision поток. Повторен опит с прекодиране на сървъра?';

  @override
  String get retryWithTranscode => 'Опитайте отново с прекодиране';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Не се поддържа';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Това устройство не може директно да декодира Dolby Vision съдържание. Използвайте HDR10 резервен вариант или поискайте прекодиране на сървъра.';

  @override
  String get rememberMyChoice => 'Запомни моя избор';

  @override
  String get playHdr10Fallback => 'Играйте HDR10 резервен вариант';

  @override
  String get requestTranscode => 'Заявка за прекодиране';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'открити # реда',
      one: 'открит # ред',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Вижте всички';

  @override
  String get noItems => 'Няма елементи';

  @override
  String get switchUser => 'Превключване на потребител';

  @override
  String get remoteControl => 'Дистанционно управление';

  @override
  String get mediaBarLoading => 'Медийната лента се зарежда...';

  @override
  String get mediaBarError => 'Медийната лента не успя да се зареди';

  @override
  String get offlineServerUnavailable =>
      'Свързан с интернет, но текущият сървър е недостъпен.';

  @override
  String get offlineNoInternet =>
      'Вие сте офлайн. Налично е само изтеглено съдържание.';

  @override
  String get offlineFileNotAvailable => 'Файлът не е наличен';

  @override
  String get offlineSwitchServer => 'Превключване на сървър';

  @override
  String get offlineSavedMedia => 'Запазени медии';

  @override
  String get offlineBannerTitle => 'Нямате връзка';

  @override
  String get offlineBannerSubtitle => 'Показват се изтеглянията ви';

  @override
  String get serverUnreachableBannerTitle => 'Сървърът не е достъпен';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Възпроизвеждане от изтеглянията, докато се възстанови';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Дистанционно възпроизвеждане';

  @override
  String castControlFailed(String error) {
    return 'Управлението на предаването е неуспешно: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Контроли';
  }

  @override
  String get castDeviceVolume => 'Сила на звука на устройството';

  @override
  String get castVolumeUnavailable => 'Недостъпен';

  @override
  String castStopKind(String kind) {
    return 'Спри $kind';
  }

  @override
  String get audioLabel => 'аудио';

  @override
  String get subtitlesLabel => 'субтитри';

  @override
  String get pinConfirmTitle => 'Потвърдете PIN';

  @override
  String get pinSetTitle => 'Задайте PIN';

  @override
  String get pinEnterTitle => 'Въведете PIN';

  @override
  String get pinReenterToConfirm => 'Въведете отново своя ПИН за потвърждение';

  @override
  String pinEnterNDigit(int length) {
    return 'Въведете $length-цифрен ПИН';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Въведете вашия $length-цифрен ПИН';
  }

  @override
  String get kidsMode => 'Детски режим';

  @override
  String get kidsModeSubtitle =>
      'Опростява приложението и заключва излизането с PIN';

  @override
  String get kidsModeExit => 'Изход от детски режим';

  @override
  String get kidsModeExitSubtitle =>
      'Въведете PIN кода си, за да възстановите пълния достъп до приложението';

  @override
  String get kidsModeNoPin =>
      'На това устройство няма зададен PIN за детския режим, затова той остава включен. Изчистването на данните на приложението ще го изключи.';

  @override
  String get kidsShowsTitle => 'Моите сериали';

  @override
  String get kidsShowsSayIt => 'Кажи го';

  @override
  String get kidsShowsSpellIt => 'Изпиши го';

  @override
  String get kidsShowsEmpty => 'Още няма сериали тук';

  @override
  String get kidsSpellPickLetter => 'Избери буква';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Няма нищо с име „$letters“';
  }

  @override
  String get kidsSpellTryAnother =>
      'Опитай с друга буква или избери някое от тези';

  @override
  String get kidsMoviesTitle => 'Моите филми';

  @override
  String get kidsMoviesEmpty => 'Още няма филми тук';

  @override
  String get kidsGamesTitle => 'Моите игри';

  @override
  String get kidsGamesEmpty => 'Още няма игри тук';

  @override
  String kidsHomeGreeting(String name) {
    return 'Здравей, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Попитай $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Изпраща им съобщение да изключат детския режим';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first или $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Чакаме отговор от $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title каза „да“';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title каза „не сега“';
  }

  @override
  String get kidsModeAskEnded =>
      'Никой не отговори. Можеш да попиташ отново по-късно.';

  @override
  String get kidsModeAskFailed => 'Съобщението не се изпрати. Опитай отново.';

  @override
  String kidsAskTitle(String name) {
    return '$name иска да излезе от детския режим';
  }

  @override
  String kidsAskBody(String name) {
    return 'Ако одобрите, детският режим на устройството, което $name използва, ще бъде изключен.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Детският режим се изключва за $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Детският режим остава включен за $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title вече отговори';
  }

  @override
  String get kidsAskGone => 'Тази молба вече не е активна';

  @override
  String get kidsAskInKidsMode =>
      'Това устройство е в детски режим, затова възрастен трябва да отговори от своето устройство.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Въведете PIN кода за детския режим, за да превключите към $name';
  }

  @override
  String get kidsPlayerWords => 'Думи на екрана';

  @override
  String get kidsPlayerAlmostDone => 'Почти готово!';

  @override
  String get pinIncorrect => 'Неправилен ПИН';

  @override
  String pinTryAgainIn(String wait) {
    return 'Твърде много опити. Опитайте отново след $wait.';
  }

  @override
  String get pinMismatch => 'ПИН кодовете не съвпадат';

  @override
  String get pinForgot => 'Забравен ПИН?';

  @override
  String get pinClear => 'Изчисти';

  @override
  String get pinBackspace => 'Изтриване';

  @override
  String get quickConnectAuthorized => 'Заявката за Quick Connect е одобрена.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Кодът за Quick Connect е невалиден или изтекъл.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect не се поддържа на този сървър.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Неуспешно одобряване на кода за Quick Connect.';

  @override
  String get quickConnectDisabled => 'Quick Connect е изключен на този сървър.';

  @override
  String get quickConnectForbidden =>
      'Вашият акаунт не може да одобри тази заявка за Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Кодът за Quick Connect не е намерен. Опитайте с нов код.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect беше неуспешен: $message';
  }

  @override
  String get quickConnectEnterCode => 'Въведете код';

  @override
  String get quickConnectAuthorize => 'Упълномощаване';

  @override
  String remoteCommandFailed(String error) {
    return 'Неуспешна команда: $error';
  }

  @override
  String get remoteControlTitle => 'Дистанционно управление';

  @override
  String get remoteFailedToLoadSessions => 'Неуспешно зареждане на сесии';

  @override
  String get remoteNoSessions => 'Няма контролируеми сесии';

  @override
  String get remoteStartPlayback =>
      'Стартирайте възпроизвеждането на друго устройство';

  @override
  String get unknownUser => 'Неизвестен';

  @override
  String get unknownItem => 'Неизвестен';

  @override
  String get remoteNothingPlaying => 'Нищо не се играе в тази сесия';

  @override
  String get castingStarted => 'Предаването започна на избраното устройство';

  @override
  String castingFailed(String error) {
    return 'Неуспешно стартиране на предаване: $error';
  }

  @override
  String get noRemoteDevices =>
      'Няма налични устройства за отдалечено възпроизвеждане.';

  @override
  String get noRemoteDevicesIos =>
      'Няма налични устройства за отдалечено възпроизвеждане.\n\nВ iOS целите AirPlay може да не са налични в симулатора.';

  @override
  String get trackActionPlayNext => 'Възпроизвеждане Следващ';

  @override
  String get trackActionViewDetails => 'Вижте подробности';

  @override
  String get trackActionAddToQueue => 'Добавяне към опашката';

  @override
  String get trackActionAddToPlaylist => 'Добавяне към плейлист';

  @override
  String get trackActionCancelDownload => 'Отказ от изтеглянето';

  @override
  String get trackActionDeleteFromPlaylist => 'Изтриване от плейлиста';

  @override
  String get trackActionMoveUp => 'Преместване нагоре';

  @override
  String get trackActionMoveDown => 'Преместване надолу';

  @override
  String get trackActionRemoveFromFavorites => 'Премахване от любими';

  @override
  String get trackActionAddToFavorites => 'Добавяне към любими';

  @override
  String get trackActionGoToAlbum => 'Отидете на Албум';

  @override
  String get trackActionGoToArtist => 'Отидете на Художник';

  @override
  String trackActionDownloading(String name) {
    return 'Изтегля се $name...';
  }

  @override
  String get trackActionDeletedFile => 'Изтегленият файл е изтрит';

  @override
  String get trackActionDeleteFileFailed =>
      'Неуспешно изтриване на изтегления файл';

  @override
  String get shuffleBy => 'Разбъркване по';

  @override
  String get shuffleLibrary => 'Библиотека';

  @override
  String get shuffleGenre => 'Жанр';

  @override
  String get posterDisplayTitle => 'Дисплей';

  @override
  String get posterImageType => 'Тип изображение';

  @override
  String get imageTypePoster => 'Плакат';

  @override
  String get imageTypeThumbnail => 'Миниатюра';

  @override
  String get imageTypeBanner => 'Банер';

  @override
  String get playlistAddFailed => 'Неуспешно добавяне към плейлиста';

  @override
  String get playlistCreateFailed => 'Неуспешно създаване на плейлист';

  @override
  String get playlistNew => 'Нов плейлист';

  @override
  String get playlistCreate => 'Създавайте';

  @override
  String get playlistCreateNew => 'Създайте нов плейлист';

  @override
  String get playlistNoneFound => 'Няма намерени плейлисти';

  @override
  String get addToPlaylist => 'Добавяне към плейлист';

  @override
  String get removeFromPlaylist => 'Премахване от плейлиста';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Искате ли да премахнете $item от $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Неуспешно премахване от плейлиста';

  @override
  String get lyricsNotAvailable => 'Няма налични текстове';

  @override
  String get upNext => 'Следва';

  @override
  String get playNext => 'Възпроизвеждане Следващ';

  @override
  String get stillWatchingContent =>
      'Възпроизвеждането е поставено на пауза. Гледате ли още?';

  @override
  String get stillWatchingStop => 'Спри';

  @override
  String get stillWatchingContinue => 'Продължи';

  @override
  String skipSegment(String segment) {
    return 'Пропускане на $segment';
  }

  @override
  String get liveTv => 'Телевизия на живо';

  @override
  String get continueWatchingAndNextUp =>
      'Продължаване на гледането и следващо';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Изтегля се $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Изтегля се $fileName';
  }

  @override
  String get nextEpisode => 'Следващ епизод';

  @override
  String get moreFromThisSeason => 'Още от този сезон';

  @override
  String get playerTooltipPlaybackSpeed => 'Скорост на възпроизвеждане';

  @override
  String get playerTooltipCastControls => 'Контроли за предаване';

  @override
  String get playerTooltipPlaybackQuality => 'Скорост на предаване';

  @override
  String get playerTooltipEnterFullscreen => 'Въведете цял екран';

  @override
  String get playerTooltipExitFullscreen => 'Изход от цял ​​екран';

  @override
  String get playerTooltipFloatOnTop => 'Поплавък отгоре';

  @override
  String get playerTooltipExitFloatOnTop => 'Деактивирайте плуването отгоре';

  @override
  String get playerTooltipPictureInPicture => 'Картина в картината';

  @override
  String get playerTooltipExitPictureInPicture =>
      'Изход от „Картина в картината“';

  @override
  String get playerPlayingInPictureInPicture =>
      'Възпроизвежда се в режим „Картина в картината“';

  @override
  String get playerTooltipLockLandscape => 'Заключи пейзаж';

  @override
  String get playerTooltipUnlockOrientation => 'Разрешете въртене';

  @override
  String get playerTooltipPrevious => 'Предишен';

  @override
  String get playerTooltipSeekBack => 'Търсене назад';

  @override
  String get playerTooltipSeekForward => 'Търсене напред';

  @override
  String get playerTooltipMinimize => 'Свиване на плейъра';

  @override
  String get miniPlayerOpenPlayer => 'Отваряне на плейъра';

  @override
  String get contextMenuMarkWatched => 'Маркирайте като гледани';

  @override
  String get contextMenuMarkUnwatched => 'Маркирайте като ненаблюдаван';

  @override
  String get contextMenuAddToFavorites => 'Добавяне към любими';

  @override
  String get contextMenuRemoveFromFavorites => 'Премахване от любими';

  @override
  String get contextMenuGoToSeason => 'Към сезона';

  @override
  String get contextMenuGoToSeries => 'Отидете на Серия';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Скриване от „Продължете да гледате“';

  @override
  String get contextMenuHideFromNextUp => 'Скриване от „Следва“';

  @override
  String get contextMenuAddToCollection => 'Добавяне към колекция';

  @override
  String get contextMenuRemoveFromCollection => 'Премахване от колекцията';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Искате ли да премахнете $item от $collection? Елементът остава във вашата библиотека.';
  }

  @override
  String get removeFromCollectionFailed => 'Неуспешно премахване от колекцията';

  @override
  String get settingsAdministrationSubtitle =>
      'Влезте в административния панел на сървъра';

  @override
  String get settingsDynamicContent => 'Динамично съдържание';

  @override
  String get settingsDynamicContentSubtitle =>
      'Медийна лента и визуални наслагвания';

  @override
  String get settingsAboutSubtitle =>
      'Версия на приложението, правна информация и кредити';

  @override
  String get settingsSortServersBy => 'Сортиране на сървъри по';

  @override
  String get settingsLastUsed => 'Последно използвано';

  @override
  String get settingsAlphabetical => 'Азбучен ред';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Разрешаване на самоподписани сертификати';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Доверявайте се на сървъри, използващи самоподписани TLS сертификати или такива от частен сертифициращ орган. Включвайте само за сървъри, които контролирате. Това изключва проверката на сертификатите за всички връзки.';

  @override
  String get untrustedServerCertificate =>
      'Сертификатът на този сървър не е надежден. Ако сървърът е ваш и използва самоподписан или частен сертификат, можете да го разрешите тук.';

  @override
  String get clientCertTitle => 'Клиентски сертификат';

  @override
  String clientCertHost(String host) {
    return 'Сертификат за $host';
  }

  @override
  String get clientCertChooseFile => 'Избор на файл';

  @override
  String get clientCertPassword => 'Парола на сертификата';

  @override
  String get clientCertStartUpload => 'Изпращане от телефон';

  @override
  String get clientCertUploadHint =>
      'Сканирайте този код с телефона си или отворете адреса в браузъра му, след което изберете файла и въведете паролата му.';

  @override
  String get clientCertStopUpload => 'Спиране на изчакването';

  @override
  String get clientCertNoFileData =>
      'Файлът не можа да бъде прочетен. Опитайте отново.';

  @override
  String get clientCertPickFailed =>
      'Прозорецът за избор на файл не можа да се отвори.';

  @override
  String get clientCertUploadFailed =>
      'Страницата за качване не можа да се стартира. Опитайте отново.';

  @override
  String get clientCertNoSecureStorage =>
      'Това устройство няма защитено хранилище, затова сертификатът не може да бъде запазен. Под Linux инсталирайте libsecret и опитайте отново.';

  @override
  String get clientCertDecodeFailed =>
      'Този файл не можа да бъде прочетен като сертификат. Уверете се, че е във формат .p12 или .pfx.';

  @override
  String get clientCertWrongPassword => 'Тази парола не отключва сертификата.';

  @override
  String get clientCertRequired =>
      'Този сървър изисква клиентски сертификат (mTLS). Добавете такъв за този хост, за да продължите.';

  @override
  String clientCertExpired(String date) {
    return 'Сертификатът за този сървър изтече на $date. Заменете го, за да продължите.';
  }

  @override
  String get clientCertAddButton => 'Добавяне на клиентски сертификат';

  @override
  String get settingsClientCertificates => 'Клиентски сертификати';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Сертификати, които приложението представя пред сървъри, изискващи клиентски сертификат (mTLS)';

  @override
  String get clientCertSubject => 'Субект';

  @override
  String clientCertExpires(String date) {
    return 'Изтича на $date';
  }

  @override
  String get clientCertReplace => 'Замяна';

  @override
  String get clientCertAdd => 'Добавяне на сертификат';

  @override
  String get clientCertAddHostPrompt =>
      'Кой хост на сървър изисква сертификат?';

  @override
  String get itemBlockedByParentalControls => 'Това не е налично';

  @override
  String get blockedRatingsCeilingHint =>
      'Блокирането на възрастов рейтинг блокира и всички по-високи от него.';

  @override
  String get blockedRatingsUnrankedSection => 'Блокира само себе си';

  @override
  String get settingsHomePage => 'Начална страница';

  @override
  String get settingsTwentyFourHourClock => '24-часов часовник';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Използвайте 24-часово форматиране на времето навсякъде, където се показва часовникът';

  @override
  String get settingsDateFormat => 'Формат на датата';

  @override
  String get settingsDateFormatDescription =>
      'Изберете формат месец-ден, ден-месец или по подразбиране за региона при календара и датите на излизане';

  @override
  String get dateFormatSystem => 'По подразбиране за региона';

  @override
  String get dateFormatMonthDay => 'Месец / ден (ноем. 10)';

  @override
  String get dateFormatDayMonth => 'Ден / месец (10 ноем.)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Показване на бутона за разбъркване в лентата за навигация';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Показване на бутона за жанрове в лентата за навигация';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Показване на бутона за любими в лентата за навигация';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Показване на бутона „Телевизия на живо“ в лентата за навигация, когато сървърът има библиотека за телевизия на живо';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Показване на бутона за библиотеки в лентата за навигация';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Показване на бутона Seerr в навигационната лента';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Винаги показване на текстовите надписи в горната навигационна лента';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Превключване на видимостта на началната страница за библиотека. Рестартирайте Moonfin, за да влязат в сила промените.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Медийна лента и локални визуализации';

  @override
  String get settingsVisualOverlays => 'Визуални наслагвания';

  @override
  String get settingsSeasonalSurprise => 'Сезонна изненада';

  @override
  String get useNativeEmulator => 'Нативна емулация';

  @override
  String get useNativeEmulatorSubtitle =>
      'Стартиране на игри с нативни ядра вместо чрез уеб плейъра EmulatorJS';

  @override
  String get emulatorCores => 'Ядра на емулатора';

  @override
  String get emulatorCoresSubtitle =>
      'Изтеглете системи, за да играете игри нативно';

  @override
  String get emulatorCoresDescription =>
      'Изберете кои системи да инсталирате. Ядрата се предоставят от проекта libretro и позволяват на игрите да се изпълняват нативно вместо в браузърен изглед.';

  @override
  String get emulatorCoreDownloading => 'Изтегля се';

  @override
  String get emulatorCoreUnavailable => 'Не е налично за това устройство';

  @override
  String get emulatorCoreDownloadFailed =>
      'Ядрото не можа да бъде изтеглено. Проверете връзката си и опитайте отново.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Възстановяване на настройките по подразбиране за $system';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Настройките са възстановени по подразбиране.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Настройките не можаха да бъдат възстановени. Проверете връзката си и опитайте отново.';

  @override
  String get downloadedGames => 'Изтеглени игри';

  @override
  String get downloadedGamesSubtitle =>
      'Освобождаване на място, заето от файлове с игри';

  @override
  String get downloadedGamesDescription =>
      'Игрите се копират на това устройство преди стартиране. Премахнете тези, които сте приключили, за да освободите място. Запазеният напредък остава на сървъра и не се изтрива.';

  @override
  String get downloadedGamesEmpty =>
      'Все още няма изтеглени игри на това устройство.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count игри, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Премахване на всички';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Искате ли да премахнете $title от това устройство? Играта ще се изтегли отново при следващото стартиране.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Искате ли да премахнете всички изтеглени игри от това устройство? Те ще се изтеглят отново при следващото стартиране.';

  @override
  String get settingsHigh => 'високо';

  @override
  String get settingsLow => 'ниско';

  @override
  String get settingsCustomPath => 'Персонализиран път';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Въведете пътя на папката за изтегляне';

  @override
  String get settingsConcurrentDownloads => 'Едновременни изтегляния';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Максимален брой елементи за изтегляне наведнъж.';

  @override
  String get settingsAppInfo => 'ИНФОРМАЦИЯ ЗА ПРИЛОЖЕНИЕТО';

  @override
  String get settingsReportAnIssue => 'Докладвайте за проблем';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Отворете програмата за проследяване на проблеми на GitHub';

  @override
  String get settingsJoinDiscord => 'Присъединете се към Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Разговаряйте с общността';

  @override
  String get settingsJoinTheDiscord => 'Присъединете се към Discord';

  @override
  String get settingsSupportMoonfin => 'Поддръжка Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Дарете кафе на разработчика';

  @override
  String get settingsLegal => 'ЗАКОННО';

  @override
  String get settingsLicenses => 'Лицензи';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Бележки за лиценз с отворен код';

  @override
  String get settingsPrivacyPolicy => 'Политика за поверителност';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Как Moonfin обработва вашите данни';

  @override
  String get settingsCheckForUpdates => 'Проверете за актуализации';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Проверете за най-новата Moonfin версия';

  @override
  String get settingsBoth => 'И двете';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Филтър за тип съдържание за разбъркване';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Аудио записи, обработка и опции за преминаване';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Автоматизирано възпроизвеждане и секвениране';

  @override
  String get settingsSyncplaySubtitle =>
      'Синхронизираща логика за групови сесии';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Пропускане на въведения и изключения?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Сегменти: $segment';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Обратно броене за медийните сегменти';

  @override
  String get settingsProgressBar => 'Лента за напредъка';

  @override
  String get settingsTimer => 'Таймер';

  @override
  String get settingsNone => 'Няма';

  @override
  String get settingsSkipButtonAutoHide =>
      'Автоматично скриване на бутона за пропускане';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Автоматично скриване на бутона за пропускане на интрото и финалните надписи след няколко секунди.';

  @override
  String get settingsPromptUser => 'Подкана на потребител';

  @override
  String get settingsSkip => 'Пропускане';

  @override
  String get settingsDoNothing => 'Не правете нищо';

  @override
  String get settingsMaxBitrateDescription =>
      'Ограничете битрейта на стрийминг. Съдържанието над този праг ще бъде прекодирано, за да се побере.';

  @override
  String get settingsMaxResolutionDescription =>
      'Ограничете максималната разделителна способност, която играчът ще поиска. Съдържанието с по-висока разделителна способност ще бъде транскодирано надолу.';

  @override
  String get settingsPlayerZoomDescription =>
      'Как видеото трябва да бъде мащабирано, за да пасне на екрана.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Механизъм за възпроизвеждане (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Изберете машината за възпроизвеждане по подразбиране на устройства с Android TV. Промените се прилагат към следващата сесия на възпроизвеждане.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (препоръчително)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (наследено)';

  @override
  String get settingsRedetectDisplay => 'Повторно разпознаване на дисплея';

  @override
  String get settingsRedetectDisplayDescription =>
      'Проверете отново кои HDR формати поддържа телевизорът. Използвайте тази опция, ако заглавия в Dolby Vision или HDR10 се транскодират, след като телевизорът или ресивърът е бил включен по-късно.';

  @override
  String get settingsDisplayIsSdr => 'Телевизорът ми не поддържа HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Спрете обявяването на поддръжка на HDR за този дисплей. Използвайте тази опция само ако разпознаването продължава да отчита HDR, който телевизорът ви реално не може да покаже.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Дисплеят е разпознат отново: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Не са открити HDR формати';

  @override
  String get settingsDisplayMarkedSdr => 'Дисплеят е запазен като SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Резервен вариант';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Поведение за Dolby Vision заглавия на устройства без Dolby Vision декодиране.';

  @override
  String get settingsAskEachTime => 'Питай всеки път';

  @override
  String get settingsPreferHdr10Fallback =>
      'Предпочитайте HDR10 резервен вариант';

  @override
  String get settingsPreferServerTranscode =>
      'Предпочитам прекодиране на сървъра';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Профил 7 Директна игра';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Контролира дали Dolby Vision потоците на слоя за подобрение на профил 7 трябва да насочват възпроизвеждането.';

  @override
  String get settingsAutoAftkrtEnabled => 'Автоматично';

  @override
  String get settingsEnabledOnThisDevice => 'Включено';

  @override
  String get settingsDisabledPreferTranscode => 'Изкл.';

  @override
  String get settingsResumeRewindDescription =>
      'При възобновяване на възпроизвеждането (от Продължаване на гледането или страница с медиен елемент), колко секунди трябва да се превъртят?';

  @override
  String get settingsUnpauseRewindDescription =>
      'При възобновяване на възпроизвеждането след натискане на бутона за пауза колко секунди трябва да се превъртят?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Колко секунди да се върнете назад след натискане на бутона за превъртане назад.';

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
      'Колко секунди да прескочите напред след натискане на бутона за бързо превъртане напред.';

  @override
  String get settingsHideControlsAfter => 'Скриване на контролите след';

  @override
  String get settingsHideControlsAfterDescription =>
      'Колко дълго контролите на плейъра остават на екрана след последното натискане на бутон, докосване или движение на мишката.';

  @override
  String get settingsHdrControlsDimming => 'Затъмняване на контролите при HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Белият цвят изглежда много по-ярък до HDR видео, затова контролите на плейъра се затъмняват с толкова по време на възпроизвеждане.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 към външен декодер';

  @override
  String get settingsCinemaMode => 'Режим Кино';

  @override
  String get settingsCinemaModeSubtitle =>
      'Пуснете трейлъри/предварителни видеоклипове преди основна функция';

  @override
  String get settingsCinemaModeEpisodes => 'Режим „Кино“ за епизоди';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Възпроизвеждане на въвеждащи клипове и преди епизоди';

  @override
  String get settingsNextUpDisplayDescription =>
      'Разширеното показва пълна карта с обложка и описание на епизода. Minimal показва компактно наслагване за обратно броене. Disabled скрива подканата изцяло.';

  @override
  String get settingsShort => 'Кратко';

  @override
  String get settingsLong => 'Дълги';

  @override
  String get settingsVeryLong => 'Много дълго';

  @override
  String get settingsVideoStartDelay => 'Забавяне на стартиране на видео';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value мс';
  }

  @override
  String get settingsLiveTvDirect => 'Директна телевизия на живо';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Активирайте директно възпроизвеждане за телевизия на живо';

  @override
  String get settingsOpenGroups => 'Отворете Групи';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Създавайте, присъединявайте се или управлявайте SyncPlay групи';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Активирано';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Активирайте функциите за групово гледане';

  @override
  String get settingsSyncplayButton => 'Бутон SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Показване на бутона SyncPlay на лентата за навигация';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Разширена корекция';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Активиране на фина синхронизираща логика';

  @override
  String get settingsSyncplaySyncCorrection => 'Синхронизирана корекция';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Автоматично регулирайте възпроизвеждането, за да останете в синхрон';

  @override
  String get settingsSyncplaySpeedToSync => 'Скорост на синхронизиране';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Използвайте настройка на скоростта на възпроизвеждане за синхронизиране';

  @override
  String get settingsSyncplaySkipToSync => 'Преминете към синхронизиране';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Използвайте търсене за синхронизиране';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Минимално забавяне на скоростта';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Максимално забавяне на скоростта';

  @override
  String get settingsSyncplaySpeedDuration => 'Продължителност на скоростта';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Минимално забавяне при пропускане';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Допълнително отместване';

  @override
  String get onNow => 'Включено сега';

  @override
  String get collections => 'Колекции';

  @override
  String get lastPlayed => 'Последно играно';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Последни $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Наскоро издадени $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Автоматично пускане на следващия епизод';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Автоматично пускане на следващия епизод, когато е наличен.';

  @override
  String get skipSilenceTitle => 'Пропуснете мълчанието';

  @override
  String get skipSilenceSubtitle =>
      'Автоматично пропускане на тихи аудио сегменти, когато се поддържа от потока.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Разрешаване на външни аудио ефекти';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Разрешете на приложенията за еквалайзер и ефекти (напр. Wavelet) да се прикачват към Media3 сесиите за възпроизвеждане.';

  @override
  String get disableTunnelingTitle => 'Деактивирайте тунелирането';

  @override
  String get disableTunnelingSubtitle =>
      'Принудително нетунелирано възпроизвеждане. Полезно за устройства с прекъсвания на аудио/видео при тунелиране.';

  @override
  String get enableTunnelingTitle => 'Включване на тунелиране';

  @override
  String get enableTunnelingSubtitle =>
      'За напреднали. Насочва звука и видеото през свързан хардуерен път. Изключено по подразбиране, защото причинява прекъсвания на звука/видеото на някои устройства.';

  @override
  String get mapDolbyVisionP7Title => 'Карта Dolby Vision профил 7 към HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Възпроизвеждане на Dolby Vision профил 7 потока като HDR10-съвместим HEVC на не-DV устройства.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Възпроизвеждане на Dolby Vision с HDR10+ като HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Премахване на слоя Dolby Vision от видеа, които съдържат и HDR10+. Включете тази опция, ако тези видеа се възпроизвеждат със звук, но с черен екран.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Използвайте вградени стилове на субтитри';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Прилагане на цветове, шрифтове и позициониране, вградени в пистата със субтитри. Деактивирайте, за да използвате вашите предпочитания за стил на надписи вместо това.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Използвайте размери на шрифта на вградените субтитри';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Прилагане на съвети за размера на шрифта, вградени в пистата със субтитри. Деактивирайте, за да използвате размера на субтитрите от вашите стилови предпочитания.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Показване на детайли за медията';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Показване на детайли за избрания елемент в горната част на страниците с библиотеки.';

  @override
  String get libraryCardTitles => 'Заглавия под постерите';

  @override
  String get libraryCardTitlesDescription =>
      'Показване на заглавието и подробностите за всеки елемент под изображението му в мрежите на библиотеката.';

  @override
  String get useDetailedSubHeadings => 'Използвайте подробни подзаглавия';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Показване на подробен или минимален подред на страниците на библиотеката.';

  @override
  String get savedThemesDeleteDialogTitle =>
      'Да се ​​изтрие ли запазената тема?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Да се ​​премахне ли „$themeName“ от кеша на това устройство?';
  }

  @override
  String get themeStore => 'Магазин за теми';

  @override
  String get themeStoreSubtitle =>
      'Разглеждайте и запазвайте теми от общността';

  @override
  String get themeStoreDescription =>
      'Запазете дадена тема, за да я използвате като другите си запазени теми.';

  @override
  String get themeStoreEmpty => 'В момента няма налични теми.';

  @override
  String get themeStoreLoadFailed =>
      'Магазинът за теми не можа да се зареди. Проверете връзката си и опитайте отново.';

  @override
  String get themeStoreSave => 'Запазване';

  @override
  String get themeStoreSaveAndApply => 'Запазване и прилагане';

  @override
  String get themeStoreSaved => 'Запазена';

  @override
  String get themeStoreInvalidMessage => 'Тази тема не можа да бъде заредена.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Неуспешно изтегляне на тази тема. Проверете връзката си и опитайте отново.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '„$themeName“ е запазена.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '„$themeName“ е изтрит от това устройство.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Не можа да се изтрие „$themeName“.';
  }

  @override
  String get savedThemesTitle => 'Запазени теми';

  @override
  String get savedThemesEmpty => 'Няма запазени теми за този сървър.';

  @override
  String get savedThemesListDescription =>
      'Теми от сървъра ви и тези, които сте запазили от магазина за теми. Тук могат да се изтриват само теми от магазина за теми.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Активен в момента';
  }

  @override
  String get savedThemesDeleteTooltip => 'Изтриване на запазена тема';

  @override
  String get savedThemesManageSubtitle =>
      'Управлявайте изтеглените теми на приставката на това устройство';

  @override
  String get themePreview => 'Преглед';

  @override
  String get themePreviewKeep => 'Запазете';

  @override
  String get themePreviewRevert => 'Връщане';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName има собствено оформление';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Искате ли да използвате оформлението ѝ и на това устройство? Променя: $settings.';
  }

  @override
  String get themeLayoutUse => 'Използване на оформлението ѝ';

  @override
  String get themeLayoutKeepMine => 'Запазване на моите';

  @override
  String get themeLayoutRestore => 'Възстановяване на предишното ми оформление';

  @override
  String get themeLayoutScreens => 'Оформление на страницата с подробности';

  @override
  String get themeLayoutMediaBar => 'Оформление на медийната лента';

  @override
  String get themeScreenLayouts => 'Използване на оформлението на темата';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName подрежда медийната лента по свой начин вместо режима по-горе';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName подрежда тази страница по свой начин вместо стила по-горе';
  }

  @override
  String get themeEditor => 'Редактор на теми';

  @override
  String get themeEditorSubtitle =>
      'Отворете Moonfin редактора на теми във вашия браузър';

  @override
  String get homeScreen => 'Начален екран';

  @override
  String get bottomBar => 'Долна лента';

  @override
  String get homeRowsStyleClassic => 'Класически';

  @override
  String get homeRowsStyleModern => 'Модерен';

  @override
  String get homeRowsStyleCarousel => 'Карусел';

  @override
  String get homeRowsSection => 'Домашни редове';

  @override
  String get rowsType => 'Тип редове';

  @override
  String get rowsTypeDescription =>
      'Classic запазва типа на изображението на ред и наслагването на информация. Modern използва редове от портрет към фон.';

  @override
  String get modernCardsOnMyMediaRow => 'Модерни карти в реда „Моята медия“';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Показване на персонализируеми постери, които се разширяват при фокус. Изключете, за да се показва винаги хоризонтално миниизображение.';

  @override
  String get homeRowsAllRows => 'Всички редове';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Редовете, зададени на „Следване на всички редове“, използват тази настройка';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Изображение на картата за редовете, следващи „Всички редове“';

  @override
  String get homeRowTypeCarouselDescription => 'Панел с подробности под реда';

  @override
  String get homeRowTypeModernDescription => 'Кратка информация под картата';

  @override
  String get homeRowTypeClassicDescription =>
      'Избор на тип изображение, подробности в горната част на „Начало“';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Картите запазват формата си, без подробности';

  @override
  String get homeRowFollowAllRows => 'Като „Всички редове“';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'В момента: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Като „Всички редове“ ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Подробности: включени';

  @override
  String get homeRowDetailsOff => 'Подробности: изключени';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Показване на подробностите за елемента на фокус в панела под реда';

  @override
  String get homeRowDetailsModernDescription =>
      'Показване на рейтингите и описанието на елемента на фокус под картата му';

  @override
  String get homeRowDetailsClassicDescription =>
      'Показване на подробностите за елемента на фокус в горната част на „Начало“';

  @override
  String get homeRowImageTypeDescription =>
      'Изображение на картата за този ред';

  @override
  String get homeRowOptions => 'Опции';

  @override
  String get homeRowShowOnHome => 'Показване в „Начало“';

  @override
  String get homeRowMusicNote =>
      'Музикалните редове запазват квадратните обложки и никога не показват подробности, затова „Карусел“, „Тип изображение“ и „Подробности“ не се предлагат тук.';

  @override
  String get homeRowMyMediaNote =>
      'Редът „Моите медии“ запазва плочките на библиотеките си и никога не показва подробности, затова „Карусел“, „Тип изображение“ и „Подробности“ не се предлагат тук.';

  @override
  String get homeRowMergedNextUpNote =>
      'Обединен с реда „Продължете гледането“, който определя външния му вид.';

  @override
  String get sortOrder => 'Ред на сортиране';

  @override
  String get ascending => 'Възходящо';

  @override
  String get descending => 'Низходящо';

  @override
  String get displayFavoritesRows => 'Показване на редове с предпочитани';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Показване на любими филми, сериали и други любими редове в началните секции.';

  @override
  String get favoritesRowSorting => 'Сортиране на любими редове';

  @override
  String get favoritesRowSortingDescription =>
      'Сортирайте редовете с предпочитани по дата на добавяне, дата на издаване, по азбучен ред и др.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Сортиране на редовете с любими във възходящ или низходящ ред.';

  @override
  String get displayCollectionsRows => 'Показване на редове за колекции';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Показване на редове с колекции в началните секции.';

  @override
  String get collectionsRowSorting => 'Колекции Сортиране на редове';

  @override
  String get collectionsRowSortingDescription =>
      'Сортирайте редовете на колекциите по дата на добавяне, дата на издаване, по азбучен ред и др.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Сортиране на редовете с колекции във възходящ или низходящ ред.';

  @override
  String get collectionsRowShowEpisodes => 'Показване на отделни епизоди';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Разгъване на сериалите, за да се показва всеки епизод поотделно.';

  @override
  String get displayGenresRows => 'Показване на редове за жанрове';

  @override
  String get displayGenresRowsSubtitle =>
      'Показване на редове с жанрове в началните секции.';

  @override
  String get genresRowSorting => 'Сортиране на редове по жанрове';

  @override
  String get genresRowSortingDescription =>
      'Сортирайте редовете на жанровете по дата на добавяне, дата на издаване, по азбучен ред и др.';

  @override
  String get genresRowSortOrderDescription =>
      'Сортиране на редовете с жанрове във възходящ или низходящ ред.';

  @override
  String get genresRowItems => 'Елементи от редове на жанрове';

  @override
  String get genresRowItemsDescription =>
      'Показване на филми, сериали или и двете в редовете за жанрове.';

  @override
  String get displayStudiosRows => 'Показване на реда със студиа';

  @override
  String get displayStudiosRowsSubtitle =>
      'Показване на реда „Студиа“ в секциите на „Начало“.';

  @override
  String get sinceYouWatched => 'Тъй като изгледахте';

  @override
  String get sinceYouWatchedRowTitle => 'Защото гледахте';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Тъй като изгледахте „$title“';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Ред „Тъй като изгледахте“ $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Показване на редовете „Тъй като изгледахте“';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Показване и персонализиране на редовете „Тъй като изгледахте“ в секциите на началния екран.';

  @override
  String get sinceYouWatchedSource => 'Източник на препоръки';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Изберете източник на препоръки (персонализиран локален алгоритъм „Препоръки от Moonfin“, „Препоръки от сървъра“ от вашия медиен сървър или показателите за сходство на TMDb. Забележка: онлайн препоръките изискват интеграция със Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Препоръки от сървъра';

  @override
  String get sinceYouWatchedSourceOnline => 'Сходство по TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Тип на източника';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Изберете типа елементи за препоръчване';

  @override
  String get sinceYouWatchedSourceItem => 'Изходен елемент';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Изберете на кой изходен елемент да се основават препоръките';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Наскоро изгледани';

  @override
  String get sinceYouWatchedNumRows => 'Брой редове за добавяне';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Изберете колко реда „Тъй като изгледахте“ да се показват (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Включване на вече изгледани';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Включване на изгледаните заглавия в препоръките';

  @override
  String get studiosRowSorting => 'Сортиране на реда „Студиа“';

  @override
  String get studiosRowSortingDescription =>
      'Ред със студиа по име, наскоро добавени и други.';

  @override
  String get studiosRowSortOrderDescription =>
      'Изберете възходящ или низходящ ред на сортиране.';

  @override
  String get selectStudiosToInclude => 'Изберете студиа за включване';

  @override
  String get selectStudiosToIncludeDescription =>
      'Изберете кои студиа да бъдат включени в началния ред.';

  @override
  String get selectAllStudios => 'Изберете Всички';

  @override
  String get deselectAllStudios => 'Изчистване на избора';

  @override
  String get tvStudiosFilter => 'ТВ студиа';

  @override
  String get movieStudiosFilter => 'Филмови студиа';

  @override
  String get selectedStudiosFilter => 'Избрани студиа';

  @override
  String get unselectedStudiosFilter => 'Неизбрани студиа';

  @override
  String get filtersHeader => 'Филтри';

  @override
  String get showHeader => 'Показване';

  @override
  String get displayPlaylistsRows => 'Показване на редовете с плейлисти';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Показване на редовете с плейлисти в началните секции.';

  @override
  String get playlistsRowSorting => 'Подреждане на редовете с плейлисти';

  @override
  String get playlistsRowSortingDescription =>
      'Подреждайте редовете с плейлисти по дата на добавяне, дата на издаване, по азбучен ред и други.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Сортиране на редовете с плейлисти във възходящ или низходящ ред.';

  @override
  String get playlistsRowShowEpisodes => 'Показване на отделни епизоди';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Разгъване на сериалите, за да се показва всеки епизод поотделно.';

  @override
  String get displayAudioRows => 'Показване на аудиоредовете';

  @override
  String get displayAudioRowsSubtitle =>
      'Показване на аудиоредовете в началните секции.';

  @override
  String get audioRowsSorting => 'Подреждане на аудиоредовете';

  @override
  String get audioRowsSortingDescription =>
      'Подреждайте аудиоредовете по дата на добавяне, дата на издаване, по азбучен ред и други.';

  @override
  String get audioRowsSortOrderDescription =>
      'Сортиране на редовете с аудио във възходящ или низходящ ред.';

  @override
  String get sorting => 'Сортиране';

  @override
  String get imdbRowsSorting => 'Сортиране на редовете от IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Сортиране на редовете от IMDb по име, дата на излизане, рейтинг и други.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Сортиране на редовете от IMDb във възходящ или низходящ ред.';

  @override
  String get tmdbRowsSorting => 'Сортиране на редовете от TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Сортиране на редовете от TMDB по име, дата на излизане, рейтинг и други.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Сортиране на редовете от TMDB във възходящ или низходящ ред.';

  @override
  String get seerrRowsSorting => 'Сортиране на редовете от Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Сортиране на редовете от Seerr по име, дата на излизане, рейтинг и други.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Сортиране на редовете от Seerr във възходящ или низходящ ред.';

  @override
  String get externalRowSortDefault => 'По подразбиране (ред на списъка)';

  @override
  String get externalRowSortName => 'Име';

  @override
  String get externalRowSortReleaseDate => 'Дата на издаване';

  @override
  String get externalRowSortRating => 'Оценка';

  @override
  String get externalRowSortPopularity => 'Популярност';

  @override
  String get externalRowSortShuffle => 'Разбъркай';

  @override
  String get audioPlaylists => 'Аудиоплейлисти';

  @override
  String get appearance => 'Външен вид';

  @override
  String get layout => 'Оформление';

  @override
  String get theme => 'Тема';

  @override
  String get keyboard => 'Клавиатура';

  @override
  String get navButtons => 'Бутони';

  @override
  String get rendering => 'Рендиране';

  @override
  String get mpvConfiguration => 'MPV конфигурация';

  @override
  String get cardSize => 'Размер на картата';

  @override
  String get externalPlayerApp => 'Приложение за външен плейър';

  @override
  String get externalPlayerAppDescription =>
      'Задайте външен плейър, за да включите опцията за възпроизвеждане при задържане';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Показване на инструмента за избор на приложение, когато възпроизвеждането започне.';

  @override
  String get loadingInstalledPlayers => 'Зареждат се инсталираните плейъри...';

  @override
  String get connection => 'Връзка';

  @override
  String get locallyDecodedCodecs => 'Локално декодирани кодеци';

  @override
  String get transcodeTargetCodecs => 'Целеви кодеци за транскодиране';

  @override
  String get passthrough => 'Преминаване';

  @override
  String get supportedOnThisDevice => 'Поддържа се на това устройство';

  @override
  String get notSupportedOnThisDevice => 'Не се поддържа на това устройство';

  @override
  String get mediaPlayerBehavior => 'Поведение на медийния плейър';

  @override
  String get playbackEnhancements => 'Подобрения при възпроизвеждане';

  @override
  String get alwaysOn => 'Винаги включен.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Заменете Skip Outro със Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Показване на наслагването Next Up вместо бутона Skip Outro.';

  @override
  String get playerRouting => 'Насочване на играчи';

  @override
  String get preferSoftwareDecoders => 'Предпочитайте софтуерни декодери';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Използвайте FFmpeg (аудио) и libgav1 (AV1) преди хардуерните декодери. Деактивирайте, ако преминаването на аудио HDMI прекъсва.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Директно възпроизвеждане на HEVC (софтуерно декодиране)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Възпроизвеждане на HEVC до 1080p от оригиналния файл вместо транскодиране от сървъра. Този Apple TV декодира формата софтуерно, затова тежките 10-битови файлове или файловете с висок битрейт може да накъсват.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Директно възпроизвеждане на 4K AV1 (софтуерно декодиране)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Възпроизвеждане на AV1 над 1080p, включително HDR10, от оригиналния файл вместо транскодиране от сървъра. Това устройство декодира AV1 софтуерно, затова тежките 4K файлове или файловете с висок битрейт може да накъсват.';

  @override
  String get cadenceSlowdown => 'Плавни 24 fps на 60 Hz телевизор';

  @override
  String get cadenceSlowdownSubtitle =>
      'Когато „Съответствие с кадровата честота“ е изключено, видеото с 24 fps се възпроизвежда с 0,1% по-бавно, за да съвпадне с телевизора без пропуснати кадри. Не се използва при директно аудиопредаване към ресивър.';

  @override
  String get upscaleLowResolutionVideo => 'Мащабиране на видео под 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Изостря SD и 720p видео според екрана ви. Изисква iOS, tvOS или macOS 26 и консумира повече енергия. HDR и Dolby Vision се възпроизвеждат както обикновено.';

  @override
  String get upscaleFullHdVideo => 'Мащабиране на 1080p видео';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Изостря 1080p видео на екрани над 1080p, например 4K телевизор. Изисква iOS, tvOS или macOS 26 и консумира повече енергия. На Apple TV звукът Dolby Atmos в Dolby Digital Plus се възпроизвежда като стандартен съраунд.';

  @override
  String get upscaleAnimationLineArt =>
      'Мащабиране на аниме с контурна графика';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Използва алгоритъм за мащабиране за рисувана анимация при анимационни сериали и всичко в жанра „Аниме“ до 1080p. Изисква iOS, tvOS или macOS 26 и консумира повече енергия.';

  @override
  String get hdrToneMapping => 'Тонално картографиране на HDR';

  @override
  String get hdrToneMappingDescription =>
      'Задайте пиковата яркост на екрана си и HDR10 заглавията с по-висока яркост ще бъдат тонално картографирани към нея от Moonfin вместо от екрана. Изисква tvOS или macOS 26. Dolby Vision и HDR10+ се възпроизвеждат както обикновено. На Apple TV звукът Dolby Atmos в Dolby Digital Plus се възпроизвежда като стандартен съраунд.';

  @override
  String get binauralHeadphones => 'Бинаурално аудио за слушалки';

  @override
  String get binauralHeadphonesSubtitle =>
      'Възпроизвежда 5.1 и 7.1 аудио като 3D стерео, така че съраунд звукът се усеща навсякъде около вас. Използва се само при свързани слушалки.';

  @override
  String get atmosSpeakerLayout =>
      'Конфигурация на високоговорителите за Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Запазва Dolby Atmos при видео, което Apple TV декодира самостоятелно, например AV1. Изберете конфигурацията на високоговорителите за вашия ресивър или саундбар, или оставете изключено, ако устройството не поддържа Atmos.';

  @override
  String get loudnessTarget => 'Целево ниво на звука';

  @override
  String get loudnessTargetDescription =>
      'Усилва тихо миксираните филми и сериали до равномерно ниво на звука. Никога не намалява звука. Когато е включено, Atmos се възпроизвежда като стандартен съраунд, а директното предаване е изключено.';

  @override
  String get loudnessTargetStandard => 'Стандартно (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Силно (-16 LUFS)';

  @override
  String get bufferAhead => 'Предварително буфериране';

  @override
  String get bufferAheadDescription =>
      'Колко напред да се зарежда видеото по време на възпроизвеждане. По-голямата стойност помага при слаба връзка, но заема повече място за съхранение. Телевизията на живо и транскодираното видео не се засягат.';

  @override
  String get bufferAheadWholeVideo => 'Цялото видео';

  @override
  String get cadenceTipTitle => 'Включете съответствие с кадровата честота';

  @override
  String get cadenceTipMessage =>
      'Това видео не може да се възпроизвежда плавно при текущата честота на опресняване на телевизора ви. На Apple TV отворете Настройки > Видео и аудио > Съответствие на съдържанието и включете Съответствие с кадровата честота.';

  @override
  String get cadenceTipSlowdownHint =>
      'Или включете „Плавни 24 fps на 60 Hz телевизор“ в Moonfin от Възпроизвеждане > Качество и декодиране.';

  @override
  String get useExternalPlayer => 'Използвайте външен плейър';

  @override
  String get useExternalPlayerSubtitle =>
      'Отворете възпроизвеждането на видео в избраното от вас външно приложение на Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Само телевизия на живо';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Използвайте външния плейър за телевизия на живо и оставете всичко останало във вградения плейър.';

  @override
  String get automaticQueuing => 'Автоматично опашка';

  @override
  String get preferSdhSubtitles => 'Предпочитам SDH субтитри';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Дайте приоритет на SDH/CC песните на субтитрите при автоматичен избор.';

  @override
  String get preferTextSubtitles => 'Предпочитане на текстови субтитри';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Дава приоритет на текстовите субтитри (SRT, VTT) пред графичните формати (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Предпочитане на външни субтитри';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Дава приоритет на външните файлове със субтитри пред вградените пътеки.';

  @override
  String get rewindSubtitles => 'Субтитри при кратко връщане';

  @override
  String get rewindSubtitlesDescription =>
      'Когато субтитрите са изключени, връщането с 30 секунди или по-малко ги показва, докато възпроизвеждането достигне до същия момент.';

  @override
  String get quickSubtitleToggle => 'Бързо превключване на субтитрите';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Натиснете „Нагоре“, докато контролите са скрити, или натиснете за кратко бутона CC на дистанционното, за да включите или изключите субтитрите. Задръжте CC, за да изберете пътека.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Докоснете бутона за субтитри, за да ги включите или изключите. Задръжте го, за да изберете пътека.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Натиснете C или кликнете върху бутона за субтитри, за да ги включите или изключите. Задръжте бутона, за да изберете пътека.';

  @override
  String get quickSubtitleToggleToast =>
      'Известие при превключване на субтитрите';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Показване на кратко известие при бързо превключване на субтитрите.';

  @override
  String get playerSubtitlesOff => 'Субтитри: изключени';

  @override
  String playerSubtitlesOn(String track) {
    return 'Субтитри: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Няма налични субтитри';

  @override
  String get webDiagnostics => 'Уеб диагностика';

  @override
  String get webDiagnosticsTitle => 'Moonfin Уеб диагностика';

  @override
  String get webDiagnosticsIntro =>
      'Използвайте тази страница, за да диагностицирате проблеми с връзката на браузъра (CORS, смесено съдържание и настройки за откриване).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Открита грешка със смесено съдържание';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Открита повреда на CORS/Предполет';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin откри HTTPS страница, която се опитва да извика URL адрес на HTTP сървър. Браузърите блокират тази заявка, преди да достигне вашия сървър.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin откри неуспешна заявка на ниво браузър, която обикновено се причинява от липсващ CORS или предполетни заглавки на медийния сървър.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Целеви URL адрес: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Подробности: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Текущ контекст на изпълнение';

  @override
  String get webDiagnosticsOrigin => 'Произход';

  @override
  String get webDiagnosticsScheme => 'Схема';

  @override
  String get webDiagnosticsPluginMode => 'Режим на приставки';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC сканиране';

  @override
  String get webDiagnosticsForcedServerUrl => 'Принуден URL адрес на сървъра';

  @override
  String get webDiagnosticsDefaultServerUrl =>
      'URL адрес на сървъра по подразбиране';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'URL адрес на прокси сървър за откриване';

  @override
  String get notConfigured => 'не е конфигуриран';

  @override
  String get webDiagnosticsMixedContent => 'Смесено съдържание';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Тази страница се зарежда през HTTPS, но един или повече конфигурирани URL адреси са HTTP. Браузърите блокират HTTPS страниците да извикват HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Поправка: обслужвайте вашия медиен сървър или прокси крайна точка чрез HTTPS или заредете Moonfin през HTTP само в надеждни локални мрежи.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Не е открита очевидна конфигурация със смесено съдържание от текущите настройки по време на изпълнение.';

  @override
  String get webDiagnosticsCorsChecklist => 'Контролен списък на CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Разрешете произхода на браузъра в Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Включете Authorization, X-Emby-Authorization и X-Emby-Token в Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Изложете Content-Range и Accept-Ranges за стрийминг и търсене.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Върнете 204 към OPTIONS предполетни заявки.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Примерен фрагмент от заглавката (в стил nginx)';

  @override
  String get note => 'Забележка';

  @override
  String get webDiagnosticsNonWebNote =>
      'Този път за диагностика е предназначен за уеб компилации. Ако виждате това на друга платформа, тези проверки може да не се прилагат.';

  @override
  String get backToServerSelect => 'Назад към сървъра Изберете';

  @override
  String get signOutAllUsers => 'Излезте от всички потребители';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Разрешението за микрофон е отказано за постоянно. Активирайте го в системните настройки.';

  @override
  String get voiceSearchPermissionRequired =>
      'За гласово търсене се изисква разрешение за микрофон.';

  @override
  String get voiceSearchNoMatch => 'Не разбрах това. Опитайте отново.';

  @override
  String get voiceSearchNoSpeechDetected => 'Не е открита реч.';

  @override
  String get voiceSearchMicrophoneError => 'Грешка в микрофона.';

  @override
  String get voiceSearchNeedsInternet =>
      'Гласовото търсене се нуждае от интернет.';

  @override
  String get voiceSearchServiceBusy =>
      'Гласовата услуга е заета. Опитайте отново.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Разрешението за микрофон е отказано за постоянно.';

  @override
  String get microphonePermissionDenied =>
      'Разрешението за микрофон е отказано.';

  @override
  String get speechRecognitionUnavailable =>
      'Разпознаването на говор не е налично на това устройство.';

  @override
  String get openIosRoutePicker =>
      'Отворете инструмента за избор на маршрут на iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay инструментът за избор на маршрут не е наличен на това устройство.';

  @override
  String get videos => 'Видеоклипове';

  @override
  String get programs => 'програми';

  @override
  String get songs => 'песни';

  @override
  String get photoAlbums => 'Фотоалбуми';

  @override
  String get photos => 'Снимки';

  @override
  String get people => 'хора';

  @override
  String get recentlyReleasedEpisodes => 'Наскоро излезли епизоди';

  @override
  String get watchAgain => 'Гледайте отново';

  @override
  String get guestAppearances => 'Гост изяви';

  @override
  String get appearancesSeerr => 'Изяви (Seerr)';

  @override
  String get crewContributionsSeerr => 'Участие на екипа (Seerr)';

  @override
  String get personWebsite => 'Официален уебсайт';

  @override
  String get watchWithGroup => 'Гледайте с група';

  @override
  String get watchPartyGroupSubtitles => 'Субтитри за всички';

  @override
  String get watchPartyOwnSubtitles => 'По избор на всеки';

  @override
  String get watchPartyLobby => 'В лобито';

  @override
  String get watchPartyUpNextLabel => 'Следващо';

  @override
  String get watchPartyRoomSettings => 'Настройки на стаята';

  @override
  String get watchPartyCodeOrLink => 'Код на стаята или връзка за покана';

  @override
  String get watchPartyCopyInvite => 'Копиране на връзка за покана';

  @override
  String get watchPartyInviteCopied => 'Връзката за покана е копирана';

  @override
  String get watchPartyLetEveryoneVote => 'Всеки може да гласува за филми';

  @override
  String get watchPartyVoteHelp =>
      'Добавете филми, за които всички да гласуват, след което възпроизведете желания. Епизодите от сериали остават по ваш избор.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Гласувайте за това, което искате да гледате. Домакинът ще стартира едно заглавие.';

  @override
  String get watchPartySearchMovies => 'Търсене на филми';

  @override
  String get watchPartyNoSuggestions => 'Все още няма филми за гласуване.';

  @override
  String get watchPartySuggested =>
      'Добавено към гласуването за съвместно гледане';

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
  String get watchParty => 'Съвместно гледане';

  @override
  String get watchPartyUnavailable =>
      'Този сървър не предлага съвместно гледане.';

  @override
  String get watchPartyRoomCode => 'Код на стаята';

  @override
  String get watchPartyStart => 'Започнете парти за гледане';

  @override
  String get watchPartyPickTitle =>
      'Отворете заглавие и изберете „Гледайте с групата“, за да определите какво да гледат всички.';

  @override
  String get watchPartyWaitingForHost => 'Изчаква се домакинът да избере нещо.';

  @override
  String get watchPartyShareCode =>
      'Другите се присъединяват с този код от своя екран за съвместно гледане.';

  @override
  String get watchPartyReconnecting => 'Повторно свързване...';

  @override
  String get watchPartyOffline => 'офлайн';

  @override
  String get watchPartyStartForEveryone => 'Стартиране за всички';

  @override
  String watchPartyResumeAt(String time) {
    return 'Продължете от $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Започнете отначало';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Мястото, където спря $name — най-ранната позиция, до която е стигнал някой тук.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Най-ранният момент, до който е стигнал някой тук.';

  @override
  String get watchPartyResumeYours =>
      'Откъдето спряхте. Всички започват оттам.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count души все още не са го започнали.',
      one: '$count човек все още не го е започнал.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Обратно в лобито';

  @override
  String get watchPartyGuestsCanPause =>
      'Гостите могат да възпроизвеждат и поставят на пауза';

  @override
  String get watchPartyEnd => 'Прекратяване за всички';

  @override
  String get watchPartyEnded => 'Съвместното гледане приключи.';

  @override
  String get watchPartyStaged => 'Избрано за съвместното гледане';

  @override
  String watchPartyUpNext(String title) {
    return 'Следва: $title';
  }

  @override
  String get watchParties => 'SyncPlay Активирано';

  @override
  String get watchPartyStartWith => 'Започване на партита с';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Чат, реакции и гласуване. Работи чрез Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Вградено в Jellyfin. Приятели с други приложения за Jellyfin могат да се присъединят.';

  @override
  String get watchPartyServiceNote =>
      'Можете да се присъединявате към стаи и от двата вида. Това избира само вида стая, която стартирате.';

  @override
  String get watchPartyDuringParty => 'По време на парти';

  @override
  String get watchPartyChatOverlay => 'Показване на чата върху видеото';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Новите съобщения се показват за няколко секунди';

  @override
  String get watchPartyAlerts => 'Известия за партита';

  @override
  String get watchPartyAlertsSubtitle =>
      'Уведомяване, когато някой на този сървър започне парти';

  @override
  String get watchPartyJoinWithCode => 'Присъединяване с код';

  @override
  String get watchPartyOnThisServer => 'На този сървър';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count на този сървър';
  }

  @override
  String get watchPartyRoomsHint =>
      'Нужен ви е достъп до заглавието, за да се присъедините. Стаята се затваря, когато последният участник я напусне.';

  @override
  String get watchPartyRoomsEmpty =>
      'Тук се показват партитата, които можете да гледате. Имате код от някого? Изберете „Присъединяване с код“.';

  @override
  String get watchPartyPasteHint =>
      'Тук можете да поставите и връзка за покана. На телефон връзката отваря Moonfin направо в партито.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гледат',
      one: '$count гледа',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Партито на $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Всички управляват';

  @override
  String get watchPartyVotingNow => 'Гласуване какво да се гледа';

  @override
  String get watchPartyNeedsMoonbase =>
      'Партитата за гледане изискват Moonbase на този сървър';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Помолете администратора на сървъра да инсталира плъгина Moonbase. SyncPlay в Jellyfin продължава да работи и без него.';

  @override
  String get watchPartyWrongPin => 'Този PIN не е правилен. Опитайте отново.';

  @override
  String get watchPartyTooManyTries => 'Твърде много опити. Изчакайте минута.';

  @override
  String get watchPartyFull => 'Това парти е пълно.';

  @override
  String get watchPartyNoSuchCode => 'Няма стая с този код.';

  @override
  String get watchPartyNoAccess => 'Нямате достъп до това, което гледат.';

  @override
  String get watchPartyRemoved => 'Домакинът ви премахна от партито.';

  @override
  String get watchPartyYours => 'Вашето парти за гледане';

  @override
  String get watchPartyInviteHint =>
      'Поставете я в произволен чат. Отваря страница на този сървър с бутон „Отваряне в Moonfin“.';

  @override
  String get watchPartySendInvite => 'Изпратете поканата';

  @override
  String get watchPartyScanInvite =>
      'Сканирайте с телефона си, за да получите връзката за поканата, и я изпратете оттам. Или просто споделете кода.';

  @override
  String get watchPartyStartsTogether =>
      'Възпроизвеждането изчаква плейъра на всеки участник най-много 10 секунди, след което отброява 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Синхронизиран';

  @override
  String get watchPartyStatusCatchingUp => 'Наваксване';

  @override
  String get watchPartyStatusBuffering => 'Буфериране';

  @override
  String get watchPartyStatusNotWatching => 'Не гледа';

  @override
  String get watchPartyStatusReady => 'Готов';

  @override
  String get watchPartyStatusJoining => 'Присъединява се';

  @override
  String get watchPartyHost => 'Домакин';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Изчакване на плеъра на $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изчакване на $count плейъра',
      one: 'Изчакване на $count плейър',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Започва въпреки това след $seconds с';
  }

  @override
  String get watchPartyStartingTogether => 'Започваме заедно';

  @override
  String watchPartyToastPaused(String name) {
    return '$name постави на пауза';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name продължи възпроизвеждането';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name превъртя до $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name се присъедини';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name напусна';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name превключи на $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Вече сте водещ';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name вече е водещ';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Вече всички могат да управляват възпроизвеждането';

  @override
  String get watchPartyToastHostControls =>
      'Вече само домакинът управлява възпроизвеждането';

  @override
  String get watchPartyOnlyHostControls =>
      'Само домакинът може да управлява възпроизвеждането.';

  @override
  String get watchPartyToastReconnecting => 'Повторно свързване с партито...';

  @override
  String get watchPartyToastReconnected => 'Отново сте в групата';

  @override
  String watchPartyToastEnded(String name) {
    return '$name прекрати партито';
  }

  @override
  String get watchPartyChat => 'Чат';

  @override
  String get watchPartySendToParty => 'Съобщение до партито';

  @override
  String get watchPartyBackToClose => '„Назад“ за затваряне';

  @override
  String get watchPartyType => 'Тип';

  @override
  String get watchPartyReplyHaha => 'Хаха';

  @override
  String get watchPartyReplyNoWay => 'Няма начин';

  @override
  String get watchPartyReplyPausePlease => 'Пауза, моля';

  @override
  String get watchPartyReplyBrb => 'Веднага се връщам';

  @override
  String get watchPartyReplyAgain => 'Още веднъж!';

  @override
  String get watchPartyReactionLove => 'Любов';

  @override
  String get watchPartyReactionHaha => 'Хаха';

  @override
  String get watchPartyReactionWow => 'Уау';

  @override
  String get watchPartyReactionSad => 'Тъжно';

  @override
  String get watchPartyReactionFire => 'Огън';

  @override
  String get watchPartyReactionPopcorn => 'Пуканки';

  @override
  String get watchPartyMakeHost => 'Назначаване за домакин';

  @override
  String get watchPartyEveryoneControls =>
      'Всички могат да управляват възпроизвеждането';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Всеки може да възпроизвежда, поставя на пауза и прескача';

  @override
  String get watchPartyRoomPin => 'PIN код на стаята';

  @override
  String get watchPartyRoomPinHint => 'Изискване на PIN преди присъединяване';

  @override
  String get watchPartyPinDigits => 'От 4 до 8 цифри';

  @override
  String get watchPartyLeave => 'Напускане';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Напускане · $name е домакин';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name започна парти за гледане';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count в лобито',
      one: '$title · $count в лобито',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'На първо място е в „Групово гледане“ в „Начало“';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Тази покана е за сървър, който все още не сте добавили: $address. Добавете го и влезте, за да се присъедините.';
  }

  @override
  String get disk => 'диск';

  @override
  String get openInBrowser => 'Отворете в браузъра';

  @override
  String get achievementBadges => 'Значки за постижения';

  @override
  String get achievementBadgesSubtitle =>
      'Значки, рангове и мисии, спечелени от това, което гледате';

  @override
  String get achievementsBadges => 'Значки';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked от $total значки';
  }

  @override
  String get achievementsUnlockToasts => 'Известия при отключване';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Показване на известие при отключване на значка';

  @override
  String get achievementsUnlockedNotification => 'Отключено постижение';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отключени постижения',
      one: '$count отключено постижение',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count още';
  }

  @override
  String get achievementsQuests => 'Мисии';

  @override
  String achievementsQuestCount(int count) {
    return '$count завършени';
  }

  @override
  String get achievementsLeaderboard => 'Класация';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Как се представяте спрямо другите потребители на този сървър';

  @override
  String get achievementsRecap => 'Обобщение';

  @override
  String get achievementsRecapSubtitle => 'Какво гледахте наскоро';

  @override
  String get achievementsLibraryCompletion => 'Завършеност на библиотеката';

  @override
  String achievementsLibraryCount(int count) {
    return '$count библиотеки';
  }

  @override
  String achievementsScore(int score) {
    return '$score точки';
  }

  @override
  String get achievementsScoreLabel => 'Точки';

  @override
  String get achievementsTopRank => 'Достигнат е най-високият ранг';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points точки до $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days-дневна поредица';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Най-добра: $days дни';
  }

  @override
  String get achievementsShowcase => 'Витрина';

  @override
  String get achievementsUnlocked => 'Отключени';

  @override
  String get achievementsLocked => 'Заключени';

  @override
  String get achievementsNothingHere => 'Тук все още няма нищо.';

  @override
  String get achievementsHiddenBadge => 'Скрито постижение';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Отключена на $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points точки';
  }

  @override
  String get achievementsDailyQuests => 'Ежедневно';

  @override
  String get achievementsWeeklyQuests => 'Ежеседмично';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Смяна на дневните мисии';

  @override
  String get achievementsRerollWeekly => 'Смяна на седмичните мисии';

  @override
  String get achievementsRerollOffer => 'Заменете този набор с друг';

  @override
  String get achievementsRerollSpentDaily =>
      'Използвано днес, налично отново в полунощ UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Използвано тази седмица, налично отново в понеделник UTC';

  @override
  String get achievementsRerollConfirm => 'Да се сменят ли тези мисии?';

  @override
  String get achievementsRerollConfirmBody =>
      'Имате една дневна и една седмична подмяна и това ще я изразходва.';

  @override
  String get achievementsRerollFailed => 'Неуспешна смяна на тези мисии.';

  @override
  String get achievementsSuggested => 'Предложени за гледане';

  @override
  String get achievementsNoSuggestions => 'Няма предложения за тази значка.';

  @override
  String get achievementsProgressLabel => 'Напредък';

  @override
  String get achievementsLoadout => 'Екипировка';

  @override
  String get achievementsLoadoutSubtitle =>
      'Точки за харчене и наличните ви бонуси';

  @override
  String get achievementsAppearance => 'Външен вид';

  @override
  String get achievementsAppearanceSubtitle =>
      'Аватарът и титлата на профила ви';

  @override
  String get achievementsAvatars => 'Аватари';

  @override
  String get achievementsTitles => 'Заглавия';

  @override
  String get achievementsEquipped => 'Използва се';

  @override
  String get achievementsOwned => 'Притежавано';

  @override
  String achievementsEarnedAt(int score) {
    return 'Печели се при $score общ резултат';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Този сървър няма налични аватари или титли.';

  @override
  String get achievementsAppearanceFailed =>
      'Неуспешна промяна на външния вид на профила.';

  @override
  String get achievementsPowerUps => 'Подсилвания';

  @override
  String get achievementsStats => 'Статистика';

  @override
  String get achievementsStatsSubtitle =>
      'Вашите рекорди и състоянието на сървъра';

  @override
  String get achievementsStatsWatched => 'Гледани';

  @override
  String get achievementsStatsBests => 'Рекорди';

  @override
  String get achievementsStatsHabits => 'Навици';

  @override
  String get achievementsStatsVariety => 'Разнообразие';

  @override
  String get achievementsStatsServer => 'Този сървър';

  @override
  String get achievementsStatsClock => 'Кога гледате';

  @override
  String get achievementsStatItems => 'Изгледани заглавия';

  @override
  String get achievementsStatMovies => 'Изгледани филми';

  @override
  String get achievementsStatSeries => 'Завършени сериали';

  @override
  String get achievementsStatHours => 'Изгледани часове';

  @override
  String get achievementsStatDays => 'Дни с гледане';

  @override
  String get achievementsStatRewatches => 'Повторни гледания';

  @override
  String get achievementsStatBestWatchStreak =>
      'Най-добра поредица от гледания';

  @override
  String get achievementsStatBestLoginStreak =>
      'Най-добра поредица от влизания';

  @override
  String get achievementsStatMostEpisodes => 'Най-много епизоди за един ден';

  @override
  String get achievementsStatMostMovies => 'Най-много филми за един ден';

  @override
  String get achievementsStatLongestItem => 'Най-дълъг отделен елемент';

  @override
  String get achievementsStatBestCombo => 'Най-добра комбинация';

  @override
  String get achievementsStatLateNight => 'Късни нощни сесии';

  @override
  String get achievementsStatEarlyMorning => 'Ранни сутрешни сесии';

  @override
  String get achievementsStatWeekend => 'Сесии през уикенда';

  @override
  String get achievementsStatDaysSignedIn => 'Дни с влизане';

  @override
  String get achievementsStatLibraries => 'Посетени библиотеки';

  @override
  String get achievementsStatGenres => 'Изгледани жанрове';

  @override
  String get achievementsStatDecades => 'Изгледани десетилетия';

  @override
  String get achievementsStatCountries => 'Изгледани държави';

  @override
  String get achievementsStatLanguages => 'Езици на гледаните заглавия';

  @override
  String get achievementsStatUsers => 'Потребители';

  @override
  String get achievementsStatBadgesUnlocked => 'Отключени значки';

  @override
  String get achievementsStatScoreEarned => 'Спечелени точки';

  @override
  String get achievementsStatCommonBadge => 'Най-разпространена значка';

  @override
  String get achievementsActivity => 'активност';

  @override
  String get achievementsActivitySubtitle =>
      'Какво е отключено напоследък на сървъра';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user отключи $badge';
  }

  @override
  String get achievementsShop => 'Магазин';

  @override
  String get achievementsShopSubtitle => 'Похарчете точки за още бонуси';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'В момента няма нищо за продажба.';

  @override
  String get achievementsBuyConfirm => 'Искате ли да купите това?';

  @override
  String get achievementsBuyConfirmBody =>
      'Приспада се директно от банката ви с точки.';

  @override
  String get achievementsBuyFailed => 'Неуспешна покупка.';

  @override
  String get achievementsScoreBank => 'Налични точки';

  @override
  String get achievementsBoost => 'XP бонус';

  @override
  String get achievementsBoostBody =>
      'Удвоява резултата за един час. Повторното използване започва часа отначало.';

  @override
  String get achievementsDoubleCredit => 'Двойно зачитане';

  @override
  String get achievementsDoubleCreditBody =>
      'Следващото, което завършите, се брои двойно за значките.';

  @override
  String get achievementsStreakFreeze => 'Замразяване на поредица';

  @override
  String get achievementsStreakFreezeBody =>
      'Покрива един пропуснат ден. Можете да пазите само едно в запас.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count налични',
      one: '$count налично',
      zero: 'Няма налични',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Действа в момента';

  @override
  String get achievementsUsePowerUp => 'Искате ли да използвате този бонус?';

  @override
  String get achievementsUsePowerUpBody =>
      'Изразходва се веднага щом потвърдите.';

  @override
  String get achievementsPowerUpFailed => 'Неуспешно използване на този бонус.';

  @override
  String get achievementsHours => 'Часове';

  @override
  String get achievementsStreak => 'Поредица';

  @override
  String get achievementsPeriodWeek => 'Седмица';

  @override
  String get achievementsPeriodMonth => 'Месец';

  @override
  String get achievementsPeriodYear => 'Година';

  @override
  String achievementsDaysWatched(int count) {
    return '$count дни гледане';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count спечелени значки';
  }

  @override
  String get achievementsTopDirectors => 'Най-гледани режисьори';

  @override
  String get achievementsTopActors => 'Най-гледани актьори';

  @override
  String get achievementsLoadFailed =>
      'Неуспешно зареждане на постиженията Ви.';

  @override
  String get friends => 'Приятели';

  @override
  String get friendsSubtitle =>
      'Вижте кой е на линия и чатете с хората на този сървър';

  @override
  String get friendsShowButton => 'Показване на бутона „Приятели“';

  @override
  String get friendsShowButtonSubtitle =>
      'Приятели и чат от приставката Achievement Badges';

  @override
  String get friendsMessages => 'Съобщения';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочетени съобщения',
      one: '$count непрочетено съобщение',
      zero: 'Няма непрочетени съобщения',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Покани за приятелство';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ви очакват',
      one: '$count ви очаква',
      zero: 'Няма чакащи',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Добавяне на приятели';

  @override
  String get friendsAddSubtitle => 'Намерете хора на този сървър';

  @override
  String get friendsPrivacy => 'Поверителност';

  @override
  String get friendsPrivacySubtitle => 'Какво могат да виждат приятелите ви';

  @override
  String get friendsOnline => 'На линия';

  @override
  String get friendsOffline => 'Офлайн';

  @override
  String get friendsNone =>
      'Все още нямате приятели. Добавете хора от този сървър, за да ги виждате тук.';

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
    return 'Последно на линия $time';
  }

  @override
  String get friendsLoadFailed =>
      'Неуспешно зареждане. Проверете връзката си и опитайте отново.';

  @override
  String get friendsActionFailed =>
      'Това не се получи. Опитайте отново след малко.';

  @override
  String get friendsIncoming => 'Очакват ви';

  @override
  String get friendsOutgoing => 'Изпратени от вас';

  @override
  String get friendsNoRequests => 'Няма покани за приятелство.';

  @override
  String get friendsAccept => 'Приемане';

  @override
  String get friendsDecline => 'Откажи';

  @override
  String get friendsCancelRequest => 'Отмяна на заявката';

  @override
  String friendsRequestFrom(String name) {
    return '$name иска да станете приятели';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Искате ли да оттеглите поканата, изпратена до $name?';
  }

  @override
  String get friendsSearchHint => 'Търсене на хора';

  @override
  String get friendsNoMatches => 'Няма никой с това име.';

  @override
  String friendsRequestSent(String name) {
    return 'Заявката е изпратена до $name';
  }

  @override
  String get friendsSendRequest => 'Добавяне като приятел';

  @override
  String get friendsSendMessage => 'Изпращане на съобщение';

  @override
  String friendsOpenItem(String title) {
    return 'Отваряне на $title';
  }

  @override
  String get friendsRemove => 'Премахване на приятел';

  @override
  String friendsRemoveBody(String name) {
    return 'Искате ли да премахнете $name от приятелите си? Можете да добавите потребителя отново по-късно.';
  }

  @override
  String get friendsBlock => 'Блокиране';

  @override
  String get friendsUnblock => 'Отблокиране';

  @override
  String friendsBlockBody(String name) {
    return 'Да блокирате ли $name? Никой от вас няма да може да изпраща директни съобщения на другия. Общите ви групови чатове остават отворени.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Да се отблокира ли $name?';
  }

  @override
  String get friendsBlocked => 'Блокирани потребители';

  @override
  String friendsProfileHidden(String name) {
    return 'Профилът на $name е частен.';
  }

  @override
  String get friendsAppearOffline => 'Показване като офлайн';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Приятелите винаги ви виждат офлайн';

  @override
  String get friendsHideNowPlaying => 'Скриване на това, което гледам';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Приятелите все още ви виждат онлайн, но не и какво гледате';

  @override
  String get friendsHideLastWatched => 'Скриване на последно гледаното';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Приятелите няма да виждат какво сте гледали последно, докато сте офлайн';

  @override
  String get friendsMessageNotifications => 'Известия за съобщения';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Показване на банер, когато приятел ви изпрати съобщение';

  @override
  String get friendsMuteDuringPlayback =>
      'Заглушаване по време на възпроизвеждане';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Без банери за съобщения по време на възпроизвеждане на видео или игра';

  @override
  String get friendsSaveFailed => 'Неуспешно запазване на настройките Ви.';

  @override
  String get chatNew => 'Ново съобщение';

  @override
  String get chatNewSubtitle => 'Започнете чат с приятел';

  @override
  String get chatNewGroup => 'Нова група';

  @override
  String get chatNewGroupSubtitle =>
      'Разговаряйте с няколко приятели едновременно';

  @override
  String get chatNone => 'Все още няма съобщения.';

  @override
  String get chatYou => 'Вие';

  @override
  String chatYouSaid(String text) {
    return 'Вие: $text';
  }

  @override
  String get chatPhoto => 'Снимка';

  @override
  String get chatEmoji => 'Емоджи';

  @override
  String get chatEmojiSearch => 'Търсене на емоджи';

  @override
  String get chatNoRecentEmoji => 'Няма скорошни емоджита';

  @override
  String get chatViewPhoto => 'Преглед на снимката';

  @override
  String get chatHint => 'Напишете съобщение';

  @override
  String get chatAttach => 'Изпращане на снимка';

  @override
  String get chatEdited => 'редактирано';

  @override
  String get chatSeen => 'Прочетено';

  @override
  String get chatSent => 'Изпратено';

  @override
  String get chatEditing => 'Редактиране на съобщение';

  @override
  String get chatMessageOptions => 'Опции за съобщението';

  @override
  String get chatDeleteBody => 'Да се изтрие ли това съобщение за всички?';

  @override
  String get chatClear => 'Изчистване на разговора';

  @override
  String get chatClearBody =>
      'Да се изтрият ли всички съобщения в този чат за всички участници?';

  @override
  String get chatGroupInfo => 'Информация за групата';

  @override
  String get chatGroupName => 'Име на групата';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участници',
      one: '$count участник',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Собственик';

  @override
  String get chatAdmin => 'Админ';

  @override
  String get chatMakeAdmin => 'Назначаване за администратор';

  @override
  String get chatRemoveAdmin => 'Премахване на администраторски права';

  @override
  String get chatRemoveMember => 'Премахване от групата';

  @override
  String get chatAddMember => 'Добавяне на хора';

  @override
  String get chatNobodyToAdd => 'Няма повече хора за добавяне.';

  @override
  String get chatLeave => 'Напускане на групата';

  @override
  String get chatLeaveBody =>
      'Да напуснете ли тази група? Някой ще трябва да ви добави отново, за да се присъедините.';

  @override
  String get chatCreate => 'Създайте група';

  @override
  String get chatPickMembers => 'Изберете поне двама приятели';

  @override
  String chatNewMessageFrom(String name) {
    return 'Ново съобщение от $name';
  }

  @override
  String get chatImageTooLarge => 'Това изображение е по-голямо от 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Могат да се изпращат само изображения във формат PNG, JPEG, GIF и WebP.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Вграденият браузър не е наличен на тази платформа.';

  @override
  String get adminRestartServerConfirmation =>
      'Сигурни ли сте, че искате да рестартирате сървъра?';

  @override
  String get adminShutdownServerConfirmation =>
      'Сигурни ли сте, че искате да изключите сървъра? Ще трябва да го рестартирате ръчно.';

  @override
  String get internal => 'Вътрешен';

  @override
  String get idle => 'празен ход';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Няма намерени потребители';

  @override
  String get adminNoUsersMatchSearch =>
      'Няма потребители, отговарящи на вашето търсене';

  @override
  String get adminNoDevicesFound => 'Няма намерени устройства';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Нито едно устройство не отговаря на текущите филтри';

  @override
  String get remoteAccess => 'Отдалечен достъп';

  @override
  String get localOnly => 'Само местно';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Неуспешно зареждане на медиен анализ';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Комбиниран анализ във всички медийни библиотеки.';

  @override
  String get analyticsTopArtists => 'Топ изпълнители';

  @override
  String get analyticsTopAuthors => 'Топ автори';

  @override
  String get analyticsTopContributors => 'Най-активни сътрудници';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Библиотеки',
      one: '1 Библиотека',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'За тази селекция все още няма налични индексирани общи медии.';

  @override
  String get analyticsLibraryDetails => 'Подробности за библиотеката';

  @override
  String get analyticsLibraryBreakdown => 'Разбивка на библиотеката';

  @override
  String get analyticsNoLibrariesAvailable => 'Няма налични библиотеки.';

  @override
  String get analyticsLibraryShare => 'Дял на заглавията по библиотека';

  @override
  String get analyticsTopRating => 'Най-чест рейтинг';

  @override
  String get analyticsTypicalRuntime => 'Типична продължителност';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% от заглавията';
  }

  @override
  String get adminServerAdministrationTitle => 'Сървърна администрация';

  @override
  String get adminServerPathData => 'данни';

  @override
  String get adminServerPathImageCache => 'Кеш изображения';

  @override
  String get adminServerPathCache => 'Кеш памет';

  @override
  String get adminServerPathLogs => 'трупи';

  @override
  String get adminServerPathMetadata => 'Метаданни';

  @override
  String get adminServerPathTranscode => 'Прекодиране';

  @override
  String get adminServerPathWeb => 'Мрежа';

  @override
  String get adminNoServerPathsReturned =>
      'Няма сървърни пътища, върнати от този сървър.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% използван';
  }

  @override
  String get userActivity => 'Потребителска активност';

  @override
  String get systemEvents => 'Системни събития';

  @override
  String get needsAttention => 'Нуждае се от внимание';

  @override
  String get homeVideos => 'Домашни видеоклипове';

  @override
  String get mixedContent => 'Смесено съдържание';

  @override
  String get homeVideosAndPhotos => 'Домашни видеоклипове и снимки';

  @override
  String get mixedMoviesAndShows => 'Смесени филми и предавания';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Няма намерени записи';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'В архива .$extension не са намерени страници с изображения.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Неуспешно вградено изобразяване ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Неуспешно изобразяване на EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Липсва локален файл за четец: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status при отваряне на данни за книги от $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Няма налична крайна точка за четима книга';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Неподдържан формат на комичен архив: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Плъгинът за извличане на CBR не е наличен на тази платформа.';

  @override
  String get failedToExtractCbrArchive => 'Неуспешно извличане на .cbr архив.';

  @override
  String get cb7ExtractionUnavailable =>
      'Извличането на CB7 не е налично на тази платформа.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Плъгинът за извличане на CB7 не е наличен на тази платформа.';

  @override
  String get autoHdrSwitching => 'Автоматично превключване на HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Автоматично активиране на HDR за възпроизвеждане на HDR видео и възстановяване на режима на показване при излизане.';

  @override
  String get whenFullscreen => 'Когато е на цял екран';

  @override
  String get changeArtwork => 'Смяна на изображението';

  @override
  String get missing => 'Липсва';

  @override
  String get clearAllArtworkButton => 'Изчистване на всички изображения?';

  @override
  String get clearAllArtworkWarning =>
      'Сигурни ли сте, че искате да изчистите всички изтеглени изображения?';

  @override
  String get confirmClear => 'Потвърдете изчистването';

  @override
  String confirmClearMessage(String itemType) {
    return 'Сигурни ли сте, че искате да изчистите $itemType?';
  }

  @override
  String get uploadButton => 'Качване?';

  @override
  String get resolutionLabel => 'Резолюция: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Показване само на изображения на езика на интерфейса';

  @override
  String get confirmClearAll => 'Потвърдете изчистването на всичко';

  @override
  String get imageUploadSuccess => 'Изображението е качено успешно!';

  @override
  String imageUploadFailed(String error) {
    return 'Неуспешно качване на изображението: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Неуспешно задаване на изображението: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Неуспешно изтриване на изображението: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Неуспешно изчистване на всички изображения: $error';
  }

  @override
  String get yes => 'Да';

  @override
  String get posterCategory => 'Постер';

  @override
  String get backdropsCategory => 'Фонове';

  @override
  String get bannerCategory => 'Банер';

  @override
  String get logoCategory => 'Лого';

  @override
  String get thumbnailCategory => 'Миниатюра';

  @override
  String get artCategory => 'Изображение';

  @override
  String get discArtCategory => 'Изображение на диска';

  @override
  String get screenshotCategory => 'Екранна снимка';

  @override
  String get boxCoverCategory => 'Предна корица';

  @override
  String get boxRearCoverCategory => 'Задна корица';

  @override
  String get menuArtCategory => 'Изображение на менюто';

  @override
  String get confirmItemPoster => 'постера';

  @override
  String get confirmItemBackdrop => 'фона';

  @override
  String get confirmItemBanner => 'банера';

  @override
  String get confirmItemLogo => 'логото';

  @override
  String get confirmItemThumbnail => 'миниатюрата';

  @override
  String get confirmItemArt => 'изображението';

  @override
  String get confirmItemDiscArt => 'изображението на диска';

  @override
  String get confirmItemScreenshot => 'екранната снимка';

  @override
  String get confirmItemBoxCover => 'предната корица';

  @override
  String get confirmItemBoxRearCover => 'задната корица';

  @override
  String get confirmItemMenuArt => 'изображението на менюто';

  @override
  String get resolutionAll => 'Всички';

  @override
  String get resolutionHigh => 'Висока (1080p+)';

  @override
  String get resolutionMedium => 'Средна (720p)';

  @override
  String get resolutionLow => 'Ниска (<720p)';

  @override
  String get sources => 'Източници';

  @override
  String get audiobookChapters => 'Глави';

  @override
  String get audiobookBookmarks => 'Отметки';

  @override
  String get audiobookNotes => 'Бележки';

  @override
  String get audiobookQueue => 'Опашка';

  @override
  String get audiobookTimeline => 'Хронология';

  @override
  String get audiobookTimelineEmpty => 'Хронологията е празна';

  @override
  String get audiobookFocusedTimeline => 'Фокусирана хронология';

  @override
  String get audiobookFullTimeline => 'Пълна хронология';

  @override
  String get audiobookExportBookmarks => 'Експортиране на отметките';

  @override
  String get audiobookExportNotes => 'Експортиране на бележките';

  @override
  String get audiobookExportAll => 'Експортиране на всичко';

  @override
  String audiobookExportSuccess(String path) {
    return 'Експортирано в $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Неуспешно експортиране: $error';
  }

  @override
  String get audiobookLyrics => 'Текст';

  @override
  String get audiobookAddBookmark => 'Добавяне на отметка';

  @override
  String get audiobookAddNote => 'Добавяне на бележка';

  @override
  String get audiobookEditNote => 'Редактиране на бележката';

  @override
  String get audiobookNoteHint => 'Напишете бележка за този момент';

  @override
  String get audiobookSleepTimer => 'Таймер за заспиване';

  @override
  String get audiobookSleepOff => 'Изкл.';

  @override
  String get audiobookSleepEndOfChapter => 'В края на главата';

  @override
  String get audiobookSleepCustom => 'Персонализиран';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'остават $remaining';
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
  String get audiobookPlaybackSpeed => 'Скорост на възпроизвеждане';

  @override
  String get audiobookRemainingTime => 'Оставащо';

  @override
  String get audiobookElapsedTime => 'Изминало';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Назад $secondsс';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Напред $secondsс';
  }

  @override
  String get audiobookPreviousChapter => 'Предишна глава';

  @override
  String get audiobookNextChapter => 'Следваща глава';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Глава $current от $total';
  }

  @override
  String get audiobookNoChapters => 'Няма глави';

  @override
  String get audiobookNoBookmarks => 'Все още няма отметки';

  @override
  String get audiobookNoNotes => 'Все още няма бележки';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Добавена е отметка на $position';
  }

  @override
  String get audiobookSpeedReset => 'Връщане на 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Запазване';

  @override
  String get audiobookCancel => 'Отказ';

  @override
  String get audiobookDelete => 'Изтриване';

  @override
  String get subtitlePreferencesDescription =>
      'Променете режимите на субтитрите, езиците по подразбиране, външния вид и опциите за изобразяване.';

  @override
  String get subtitleRendering => 'Изобразяване на субтитрите';

  @override
  String get displayOptions => 'Опции за показване';

  @override
  String get releaseDateAscending => 'Дата на издаване (възходящо)';

  @override
  String get releaseDateDescending => 'Дата на издаване (низходящо)';

  @override
  String get groupContributions => 'Групиране на участията';

  @override
  String get groupMultipleRoles => 'Групиране на няколко роли';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Предупреждение за достъп за запис в библиотеката';

  @override
  String get libraryWriteAccessHowToFix => 'Как да поправите това:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Дайте права за запис на потребителя на услугата Jellyfin (напр. jellyfin или Docker PUID/PGID) върху папките с медийната ви библиотека на сървъра.\n\n2. Или отидете в таблото за управление на Jellyfin -> Библиотеки, редактирайте тази библиотека и изключете „Запазване на обложките в медийните папки“, за да се съхраняват обложките във вътрешната база данни на Jellyfin.';

  @override
  String get dismiss => 'Отхвърляне';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Вашата библиотека „$libraryName“ е конфигурирана да запазва обложките директно в медийните папки (включено е „Запазване на обложките в медийните папки“). Jellyfin обаче провери достъпа за запис и няма права да записва файлове в тази директория:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Изглежда, че Jellyfin не успя да обнови обложката. Вашата библиотека е конфигурирана да запазва обложките директно в медийните папки (включено е „Запазване на обложките в медийните папки“). Тази грешка обикновено възниква, когато процесът на сървъра Jellyfin няма права да записва файлове в медийните ви директории.';

  @override
  String get replay => 'Възпроизвеждане отново';

  @override
  String get fileInformation => 'Информация за файла';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Размер: $size  •  Формат: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Дата на добавяне: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Показване на всички ($count) аудиозаписи';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Показване на всички ($count) субтитри';
  }

  @override
  String get checkingDirectPlay =>
      'Проверка на възможността за директно възпроизвеждане...';

  @override
  String get directPlayCapabilityLabel =>
      'Възможност за директно възпроизвеждане: ';

  @override
  String get forced => 'Принудителни';

  @override
  String get transcodeContainerNotSupported =>
      'Форматът на контейнера не се поддържа от плейъра.';

  @override
  String get transcodeVideoCodecNotSupported => 'Видеокодекът не се поддържа.';

  @override
  String get transcodeAudioCodecNotSupported => 'Аудиокодекът не се поддържа.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Форматът на субтитрите не се поддържа (изисква вграждане).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Аудиопрофилът не се поддържа.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Видеопрофилът не се поддържа.';

  @override
  String get transcodeVideoLevelNotSupported => 'Видеонивото не се поддържа.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Видеорезолюцията не се поддържа от това устройство.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Битовата дълбочина на видеото не се поддържа.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Честотата на кадрите не се поддържа.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Битрейтът на файла надвишава лимита за стрийминг на плейъра.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Битрейтът на видеото надвишава лимита за стрийминг.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Битрейтът на звука надвишава лимита за стрийминг.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Броят на аудиоканалите не се поддържа.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Аудиокодекът ($codec) не се поддържа директно.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Съвет: Ако вашият аудиоресивър или саундбар поддържа $codec, включете директно аудиопредаване в настройките за аудио.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Броят на аудиоканалите (${channels}ch) надвишава лимита на плейъра.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Съвет: Настройте „Максимален брой аудиоканали“ или многоканалното смесване в настройките за аудио.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Субтитрите ASS/SSA изискват транскодиране, защото директното възпроизвеждане е изключено.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Съвет: Включете „Директно възпроизвеждане на ASS/SSA“ в настройките за възпроизвеждане, за да възпроизвеждате директно без транскодиране.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Субтитрите PGS изискват транскодиране, тъй като директното възпроизвеждане е изключено.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Съвет: Включете „Директно възпроизвеждане на PGS“ в настройките за възпроизвеждане, за да възпроизвеждате директно без транскодиране.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Форматът на субтитрите ($codec) не се поддържа директно и трябва да се вгради в изображението.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Битрейтът на файла ($fileBitrate) надвишава зададеното ограничение за стрийминг ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Битрейтът на файла ($fileBitrate) надвишава ограничението за стрийминг, зададено на сървъра ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Съвет: Увеличете „Максимален битрейт за стрийминг“ в настройките за възпроизвеждане, за да разрешите директен стрийминг.';

  @override
  String get transcodeResolutionHint =>
      'Съвет: Увеличете „Максимална резолюция“ в настройките за възпроизвеждане, за да разрешите директен стрийминг.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Динамичният обхват на видеото (напр. Dolby Vision / HDR) не се поддържа от този дисплей.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Директното възпроизвеждане на слоя за подобрение на Dolby Vision Profile 7 е изключено.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Съвет: Включете „Директно възпроизвеждане на Dolby Vision Profile 7“ в настройките за възпроизвеждане, ако дисплеят ви го поддържа.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Според потребителските настройки се предпочита транскодиране като резервен вариант за Dolby Vision.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Съвет: Задайте „Резервен вариант за Dolby Vision“ на „Възпроизвеждане като HDR10“ в настройките за възпроизвеждане, за да избегнете транскодиране.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Свързаният дисплей не съобщава за поддръжка на HDR или Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Свързаният дисплей не поддържа HDR10, което е необходимо като резервен вариант за Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Честотата на дискретизация на аудиото не се поддържа.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Битовата дълбочина на аудиото не се поддържа.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Референтните кадри на видеото надвишават ограниченията на плеъра.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Анаморфното видео не се поддържа.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Презредовото видео не се поддържа.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Вторичният аудиопоток изисква транскодиране.';

  @override
  String get transcodeDirectPlayError =>
      'Директното възпроизвеждане не се поддържа за този медиен формат.';

  @override
  String get sortServerOrder => 'Ред на сървърите';

  @override
  String get sortAlphabetical => 'По азбучен ред';

  @override
  String get sortReleaseAscending => 'Ред на издаване (възходящо)';

  @override
  String get sortReleaseDescending => 'Ред на издаване (низходящо)';

  @override
  String get sortCustomDragDrop => 'Персонализиран (с плъзгане)';

  @override
  String sortCurrent(String option) {
    return 'Сортиране: $option';
  }

  @override
  String get playlistSortOptions => 'Опции за подреждане на плейлиста';

  @override
  String playlistSortPill(String sort) {
    return 'Сортиране: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Филтър: $filter';
  }

  @override
  String get resetSort => 'Нулиране на подреждането';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Гледай отново С$season:Е$episode';
  }

  @override
  String get rewatchPlaylist => 'Гледай отново плейлиста';

  @override
  String get noSubtitlesFound => 'Не са намерени субтитри.';

  @override
  String get adminControls => 'Административни контроли';

  @override
  String get impellerRendering => 'Двигател за изобразяване (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller е модерният GPU рендер на Flutter за по-плавни анимации и по-малко забавяния. На някои TV устройства и по-стари GPU може да причини дефекти или черно видео; изключете го, ако забележите такива. „Автоматично“ избира най-добрата настройка за вашето устройство. Рестартирайте Moonfin, за да приложите промяната.';

  @override
  String get impellerAuto => 'Автоматично';

  @override
  String get impellerOn => 'Вкл.';

  @override
  String get impellerOff => 'Изкл.';

  @override
  String get impellerRestartTitle => 'Изисква се рестартиране';

  @override
  String get impellerRestartMessage =>
      'Moonfin трябва да се рестартира, за да смени двигателя за изобразяване. Затворете приложението сега и след това го отворете отново, за да приложите промяната.';

  @override
  String get impellerCloseNow => 'Затвори приложението сега';

  @override
  String get adminRefreshLibrary => 'Обновяване на библиотеката';

  @override
  String get adminRefreshAllLibraries => 'Обновяване на всички библиотеки';

  @override
  String get adminRepoSortDateOldest => 'Дата на добавяне (първо най-старите)';

  @override
  String get adminRepoSortDateNewest => 'Дата на добавяне (първо най-новите)';

  @override
  String get adminRepoSortNameAsc => 'По азбучен ред (А до Я)';

  @override
  String get adminRepoSortNameDesc => 'По азбучен ред (Я до А)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Зареждане на анализите на сървъра... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Като източника';

  @override
  String get imdbTop250Movies => 'IMDb Топ 250 филми';

  @override
  String get imdbTop250TvShows => 'IMDb Топ 250 сериали';

  @override
  String get imdbMostPopularMovies => 'IMDb Най-популярни филми';

  @override
  String get imdbMostPopularTvShows => 'IMDb Най-популярни сериали';

  @override
  String get imdbLowestRatedMovies => 'IMDb Най-ниско оценени филми';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb Най-високо оценени филми на английски';

  @override
  String get addToWatchlist => 'Добавяне в списъка за гледане';

  @override
  String get removeFromWatchlist => 'Премахване от списъка за гледане';

  @override
  String get watchlistUpdateFailed =>
      'Неуспешно обновяване на списъка за гледане';

  @override
  String get adminSearchParameters => 'Параметри на търсене';

  @override
  String get adminCurrentMetadata => 'Текущи метаданни';

  @override
  String get adminLabelYear => 'Година';

  @override
  String get adminReplaceImages => 'Замяна на съществуващите изображения';

  @override
  String get adminBackToSearch => 'Назад към критериите за търсене';

  @override
  String get grouping => 'Групиране';

  @override
  String get groupByType => 'Групиране по тип';

  @override
  String get playlistTypes => 'Типове плейлисти';

  @override
  String get playlistTypeVideo => 'видео';

  @override
  String get playlistTypeMusicVideo => 'Музикален видеоклип';

  @override
  String get playlistTypeAudio => 'Аудио (музика)';

  @override
  String get playlistTypeAudiobook => 'Аудиокнига';

  @override
  String get playlistTypeBook => 'Книга';

  @override
  String get playlistTypePhoto => 'Снимка';

  @override
  String get playlistTypeMixed => 'Смесен';

  @override
  String get videoPlaylistsSection => 'Видеоплейлисти';

  @override
  String get musicVideoPlaylistsSection => 'Плейлисти с музикални видеоклипове';

  @override
  String get audioPlaylistsSection => 'Аудиоплейлисти';

  @override
  String get audiobookPlaylistsSection => 'Плейлисти с аудиокниги';

  @override
  String get bookPlaylistsSection => 'Плейлисти с книги';

  @override
  String get photoPlaylistsSection => 'Плейлисти със снимки';

  @override
  String get mixedPlaylistsSection => 'Смесени плейлисти';

  @override
  String get currentTime => 'Текущ час';

  @override
  String get playbackTimeDisplay => 'Време на лентата за напредък';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Изберете кои означения за време да се показват около лентата за напредък на възпроизвеждането.';

  @override
  String get playbackTimeTotal => 'Обща продължителност';

  @override
  String get playbackTimeRemaining => 'Оставащо време';

  @override
  String get playbackTimeEndsAt => 'Приключва в';

  @override
  String get playbackTimeElapsed => 'Изминало време';

  @override
  String get playbackTimeVideoSection => 'Видеоплейър';

  @override
  String get playbackTimeMusicSection => 'Музикален плейър';

  @override
  String get playbackTimeSlotDescription =>
      'Изберете какво да се показва тук или го скрийте.';

  @override
  String get playbackTimeAboveBarLeft => 'Над лентата, вляво';

  @override
  String get playbackTimeAboveBarCenter => 'Над лентата, в центъра';

  @override
  String get playbackTimeAboveBarRight => 'Над лентата, вдясно';

  @override
  String get playbackTimeBelowBarLeft => 'Под лентата, вляво';

  @override
  String get playbackTimeBelowBarCenter => 'Под лентата, в центъра';

  @override
  String get playbackTimeBelowBarRight => 'Под лентата, вдясно';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Изберете какво да се показва от дясната страна на лентата за напредък на музиката.';

  @override
  String get groupByTitle => 'Групиране по';

  @override
  String get groupByDecade => 'Десетилетие (година)';

  @override
  String get groupByParentalRating => 'Възрастов рейтинг';

  @override
  String get groupByStudio => 'Студио';

  @override
  String get showAlphabeticalFilters => 'Показване на азбуката';

  @override
  String get libraryFolderView => 'Изглед по папки';

  @override
  String get personalRatingStyle => 'Стил на личната оценка';

  @override
  String get personalRatingThumbs => 'Харесване / нехаресване';

  @override
  String get personalRatingStars => '5 звезди';

  @override
  String get personalRatingNumeric => 'Числова оценка от 10';

  @override
  String get personalRatingIntervals => 'Стъпки на оценката';

  @override
  String get personalRatingIntervalWhole => 'Цяло (1)';

  @override
  String get personalRatingIntervalHalf => 'Половин (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Четвърт (0,25)';

  @override
  String get rate => 'Оценяване';

  @override
  String get like => 'Харесване';

  @override
  String get dislike => 'Не ми харесва';

  @override
  String get personalRatingClear => 'Изчистване на оценката';

  @override
  String get personalRatingRated => 'Оценено';

  @override
  String get personalRatingMine => 'Моята оценка';

  @override
  String get personalRatingSaveFailed => 'Неуспешно запазване на оценката';

  @override
  String get increase => 'Увеличаване';

  @override
  String get decrease => 'Намаляване';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'В процес на гледане';

  @override
  String get filterUnreleased => 'Предстоящ';

  @override
  String get filterTrailers => 'Трейлъри';

  @override
  String get filterExtras => 'Допълнения';

  @override
  String get filterThemeSongs => 'Музикални теми';

  @override
  String get filterThemeVideos => 'Тематични видеа';

  @override
  String get source => 'Източник';

  @override
  String get years => 'Години';

  @override
  String get audioLanguage => 'Език на аудиото';

  @override
  String get subtitleLanguage => 'Език на субтитрите';

  @override
  String get clearFilters => 'Изчистване на филтрите';

  @override
  String get seerrShortcutsRow => 'Разглеждане в Seerr';

  @override
  String get seerrReleased => 'Дата на излизане';

  @override
  String get seerrMinRating => 'Минимален рейтинг';

  @override
  String get seerrMinVotes => 'Минимален брой гласове';

  @override
  String get seerrOriginalLanguage => 'Оригинален език';

  @override
  String get seerrRuntime => 'Време за изпълнение';

  @override
  String get seerrStatusReturning => 'Завръщащ се';

  @override
  String get seerrStatusPlanned => 'Планирано';

  @override
  String get seerrStatusInProduction => 'В продукция';

  @override
  String get seerrStatusCanceled => 'Отменено';

  @override
  String get seerrStatusPilot => 'Пилотен епизод';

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
  String get subtitleHdrSeparate => 'Отделен стил за HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Бялото е много по-ярко при HDR, отколкото при SDR, така че по-приглушеният стил тук предотвратява отблясъците';

  @override
  String get subtitleBold => 'Удебелен текст';

  @override
  String get subtitleStrokeWidth => 'Дебелина на контура на текста';

  @override
  String get subtitleFont => 'Шрифт';

  @override
  String get subtitleFontDescription =>
      'Шрифтовете се изтеглят от Google Fonts при първото им избиране';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Неуспешно изтегляне на $font';
  }

  @override
  String get subtitleShadow => 'Сянка на текста';

  @override
  String get subtitleShadowIntensity => 'Интензитет на сянката';

  @override
  String get subtitleShadowOffset => 'Отместване на сянката';

  @override
  String get subtitleShadowBlur => 'Размазване на сянката';

  @override
  String get scrollSensitivity => 'Чувствителност на превъртането';

  @override
  String get scrollSensitivitySubtitle =>
      'С колко да превърта една стъпка на колелцето на мишката';

  @override
  String get mediaDetailsAndSpoilers => 'Подробности за медията и спойлери';

  @override
  String get openTrailersExternally =>
      'Отваряне на трейлъри във външно приложение';

  @override
  String get openTrailersExternallySubtitle =>
      'Трейлърите се отварят в приложението YouTube или в браузъра вместо във вградения плейър';

  @override
  String get hideDetailsMediaDescription =>
      'Скриване на описанието на заглавието';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Скрива описанието на филма или епизода.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Превключване на видимостта на описанията';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Скрива описанията на съдържанието от различните страници с подробности.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'Видимост на описанията на съдържанието';

  @override
  String get hideMediaDescriptionMovie => 'Страници на филми';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Скрива описанията на страниците с подробности за филми';

  @override
  String get hideMediaDescriptionShow => 'Страници на сериали';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Скрива описанията на страниците с подробности за сериали';

  @override
  String get hideMediaDescriptionSeason => 'Страници на сезони';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Скрива описанията на страниците с подробности за сезони';

  @override
  String get hideMediaDescriptionEpisode => 'Страници на епизоди';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Скрива описанията на страниците с подробности за епизоди, списъците с епизоди в сезоните и панела на плейъра';

  @override
  String get hideMediaDescriptionBoxSet => 'Страници на колекции';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Скрива описанията на страниците на колекции и комплекти';

  @override
  String get detailUseSeriesThumbnails =>
      'Използване на миниизображения от сериала';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Замяна на всички миниизображения на класическата страница за подробности с миниизображението на сериала';

  @override
  String get minimalistEpisodeDetails =>
      'Подробности за епизодите в „Минималистичен“';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Показване на описанието, продължителността и напредъка на всеки епизод върху картите в стил „Минималистичен“.';

  @override
  String get hideHomeMediaDescription => 'Скриване на описанието на заглавието';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Скрива описанието на филма или епизода.';

  @override
  String get hideHomeWatchProgress => 'Скриване на напредъка на гледане';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Скрива лентата за напредък върху постерите, които сте започнали да гледате.';

  @override
  String get hideHomeUnwatchedCount => 'Скриване на броя неизгледани';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Скрива значката, показваща колко епизода остават за гледане.';

  @override
  String get continueWatchingAndNextUpHeader =>
      '„Продължете гледането“ и „Следващо“';

  @override
  String get setupSkip => 'Пропускане на настройката';

  @override
  String get setupNavbarQuestion => 'Къде да бъде разположена навигацията?';

  @override
  String get setupMediaBarQuestion =>
      'Как да изглежда горната част на началния ви екран?';

  @override
  String get setupHomeRowsQuestion => 'Как да изглеждат редовете ви?';

  @override
  String get setupDetailQuestion =>
      'Как да изглежда даден филм или сериал, когато го отворите?';

  @override
  String get setupTourQuestion =>
      'Всичко е готово. Ето какво още ще намерите тук.';

  @override
  String get setupPlaybackLanguages => 'Езици за възпроизвеждане';

  @override
  String get setupOptional => 'По избор';

  @override
  String get setupStyleClassic => 'Класически';

  @override
  String get setupStyleModern => 'Модерен';

  @override
  String get setupRowsClassicHint =>
      'Компактен. Повече редове на екрана едновременно.';

  @override
  String get setupRowsModernHint => 'По-големи карти със заглавия отдолу.';

  @override
  String get setupRowsCarouselHint =>
      'Постери с голям панел за подробности отдолу.';

  @override
  String get setupDetailClassicHint => 'Всичко е центрирано в една колона.';

  @override
  String get setupDetailModernHint =>
      'Кинематографичен, с раздели за актьорския състав и допълнителните материали.';

  @override
  String get setupStyleSpotlight => 'Акцент';

  @override
  String get setupDetailSpotlightHint =>
      'С акцент върху основното изображение и изскачащи карти за актьорския състав и бонус материалите.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'На цял екран, със секции една под друга вместо раздели.';

  @override
  String get setupStyleMinimalist => 'Минималистичен';

  @override
  String get setupDetailMinimalistHint =>
      'Изображение, един бутон за възпроизвеждане и епизодите.';

  @override
  String get setupStyleStage => 'Сцена';

  @override
  String get setupDetailStageHint =>
      'Постерът е на преден план, бутонът за възпроизвеждане е под него, а подробностите са отстрани.';

  @override
  String get setupStylePremiere => 'Премиера';

  @override
  String get setupDetailPremiereHint =>
      'Заглавието е центрирано върху фоново изображение на цял екран, а всичко останало е по-надолу в страницата.';

  @override
  String get setupStyleQuickLook => 'Бърз преглед';

  @override
  String get setupDetailQuickLookHint =>
      'Панел над текущия екран с бутон за възпроизвеждане и най-важното, а пълната страница е само на едно натискане.';

  @override
  String get setupStyleFrost => 'Скреж';

  @override
  String get setupDetailFrostHint =>
      'Заглавието е в стъклен прозорец върху размазаното си изображение, с раздели под бутоните.';

  @override
  String get setupStyleMarquee => 'Киноафиш';

  @override
  String get setupDetailMarqueeHint =>
      'Светещи раздели над заглавието, билет за възпроизвеждане и всяка част от страницата в собствен раздел.';

  @override
  String get marqueeNowShowing => 'Сега на екран';

  @override
  String get marqueeDirectorsWriters => 'Режисьори и сценаристи';

  @override
  String get marqueePartOf => 'Част от';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'Е$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'Е$first-$last';
  }

  @override
  String get marqueeDirectPlayYes =>
      'Директно възпроизвеждане на това устройство';

  @override
  String get marqueeEpisodeDetails => 'Подробности за епизода';

  @override
  String get marqueeOpenSeason => 'Отваряне на сезона';

  @override
  String get marqueeNowReading => 'Сега четете';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, книга $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Глава $number от $count';
  }

  @override
  String get marqueePerson => 'Личност';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В $count заглавия',
      one: 'В $count заглавие',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Очаквайте скоро';

  @override
  String get marqueeNotInLibrary => 'Не е във вашата библиотека';

  @override
  String marqueeRequestedOn(String date) {
    return 'Заявено на $date';
  }

  @override
  String get marqueeArtist => 'Изпълнител';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента',
      one: '$count елемент',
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
    return '$position от $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count в библиотеката ви';
  }

  @override
  String get marqueeDirectPlayNo => 'Транскодира се на това устройство';

  @override
  String get setupNavbarStyleQuestion => 'Как да изглежда долната лента?';

  @override
  String get setupTopNavbarStyleQuestion => 'Как да изглежда горната лента?';

  @override
  String get setupSidebarStyleQuestion => 'Как да изглежда страничната лента?';

  @override
  String get setupNavbarStyleDockHint =>
      'Плаваща капсула с етикети под всеки раздел.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Търсенето има собствен бутон, а лентата се свива при превъртане.';

  @override
  String get setupNavbarStyleStripHint =>
      'Лента по цялата ширина на долния ръб.';

  @override
  String get setupPickALook => 'Изберете визия';

  @override
  String get setupTourMoreHeader => 'Още ви очаква в „Настройки“';

  @override
  String get setupTourBulletRequests => 'Заявки в Seerr';

  @override
  String get setupTourBulletThemes => 'Персонализирани теми';

  @override
  String get setupTourBulletDownloads => 'Офлайн изтегляния';

  @override
  String get setupTourBulletMore => 'И още много';

  @override
  String setupStepOf(int current, int total) {
    return 'Стъпка $current от $total';
  }

  @override
  String get setupCurrent => 'Текущ';

  @override
  String get setupMoonbaseTitle => 'Добавете Moonbase към сървъра си';

  @override
  String get setupMoonbaseHint =>
      'Безплатен сървърен плъгин, който отключва още възможности в Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase е безплатна и работи на сървъра ви. С нея Moonfin получава:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Само администратор на сървъра може да го инсталира. Изпратете му тази връзка.';

  @override
  String get setupMoonbaseManualSteps =>
      'Инсталирането изисква няколко стъпки на сървъра ви. Всички те са описани на този линк.';

  @override
  String get setupMoonbaseInstalling => 'Инсталиране на Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase е инсталирана. Ще се активира след рестартиране на сървъра, което ще прекъсне текущото възпроизвеждане.';

  @override
  String get setupMoonbaseRestarting =>
      'Сървърът се рестартира. Moonbase ще се включи, щом отново е достъпен.';

  @override
  String get moonbaseFeatureSync =>
      'Синхронизирани настройки между устройствата ви';

  @override
  String get moonbaseFeatureRatings => 'Допълнителни оценки и отзиви от TMDB';

  @override
  String get moonbaseFeatureRows =>
      'Персонализирани редове от любимите Ви списъци';

  @override
  String get moonbaseFeatureGames => 'Ретро игри със синхронизиран напредък';

  @override
  String get moonbaseFeatureCalendar => 'Календар с предстоящи заглавия';

  @override
  String get moonbaseFeatureCollections => 'Собствен ред за всяка колекция';

  @override
  String get moonbaseFeatureMessages =>
      'Съобщения от администратора на сървъра';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase не можа да се инсталира. $error';
  }

  @override
  String get setupTvHint =>
      'Нагоре и надолу за преглед · OK за избор · Два пъти „Назад“ за пропускане';

  @override
  String get setupNavbarTopHint => 'Раздели в горната част на екрана.';

  @override
  String get setupNavbarLeftHint => 'Тясна лента с икони от лявата страна.';

  @override
  String get setupNavbarBottomHint =>
      'Раздели по долния ръб, леснодостъпни с палец.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Голямо изображение с насложени заглавие, подробности и описание.';

  @override
  String get setupMediaBarMakdHint =>
      'Голямо изображение с открояващо се лого на заглавието.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Заглавията са подредени като гърбове на книги, а избраното е с корицата напред.';

  @override
  String get setupMediaBarGalleryHint =>
      'Избраното заглавие е разгърнато, а следващите няколко са подредени до него.';

  @override
  String get setupMediaBarBannerHint =>
      'По-компактен банер над редовете Ви, за да се побират повече на екрана.';

  @override
  String get setupMediaBarAyaHint =>
      'Изображенията на преден план в рамкиран панел, а редовете Ви са точно под него.';

  @override
  String get setupMediaBarOffHint =>
      'Без зона с акценти. „Начало“ се отваря директно към редовете ви.';

  @override
  String get runSetupAgain => 'Повторно стартиране на настройката';

  @override
  String get serverMessages => 'Съобщения';

  @override
  String get serverMessagesEmpty => 'Все още няма съобщения от вашия сървър';

  @override
  String get serverMessagesMarkAllRead => 'Маркирайте всички като прочетени';

  @override
  String get serverMessagesShowButton => 'Показване на бутона „Съобщения“';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Добавя бутон в менюто за съобщения, изпратени от администратора на сървъра';

  @override
  String get showBookDiscoverTab =>
      'Показване на откриването в библиотеката с книги';

  @override
  String get showBookDiscoverTabDescription =>
      'Разглеждайте заглавия от Open Library и LibriVox в библиотеките си с книги и аудиокниги';

  @override
  String get bookFoldersAsSeries =>
      'Третиране на папките с книги като поредици';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Разглеждайте папките с книги като поредици, вместо да разчитате на метаданните на отделните книги';

  @override
  String get autoDownloadNewEpisodes => 'Автоматично изтегляне на нови епизоди';

  @override
  String get autoDownloadStop => 'Спиране на автоматичното изтегляне';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изтегля нови епизоди, до $count неизгледани наведнъж',
      one: 'Изтегля нови епизоди, до $count неизгледан наведнъж',
      zero: 'Изтегля всеки нов епизод',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Вкл. • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Версиите с транскодиране се изтеглят само докато Moonfin е отворен. Оригиналното качество се изтегля и във фонов режим.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Транскодираните изтегляния не се възобновяват след прекъсване и започват отначало. Оригиналното качество поддържа възобновяване.';

  @override
  String get autoDownloadForegroundOnly =>
      'Изтегля се само докато Moonfin е отворен';

  @override
  String get autoDownloadQualityTitle => 'Качество за автоматично изтегляне';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Автоматичното изтегляне е включено за $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Автоматичното изтегляне е спряно за $title';
  }

  @override
  String get smartDownloadsSection => 'Интелигентни изтегляния';

  @override
  String get smartDownloadsEnable => 'Изтегляне на следващи епизоди';

  @override
  String get smartDownloadsEnableDescription =>
      'Когато догледате епизод на което и да е устройство, Moonfin изтегля следващите. Изтеглените от него епизоди се изтриват, след като ги изгледате.';

  @override
  String get smartDownloadsKeepReady => 'Брой изтеглени епизоди за запазване';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Поддържа следващите $count епизода изтеглени',
      one: 'Поддържа следващия епизод изтеглен',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Вече изтеглените епизоди остават на устройството ви. Новият брой важи за бъдещи изтегляния.';

  @override
  String get autoDownloadSection => 'Автоматични изтегляния';

  @override
  String get autoDownloadEnable => 'Включване на автоматичните изтегляния';

  @override
  String get autoDownloadEnableSubtitle =>
      'Изтегля нови епизоди от сериалите, които следите. Съществуващите епизоди все още могат да се изтеглят ръчно.';

  @override
  String get autoDownloadKeepUnwatched =>
      'Брой неизгледани епизоди за запазване';

  @override
  String get autoDownloadKeepAll => 'Всички';

  @override
  String get autoDownloadDelete => 'Изтриване на изтеглените епизоди';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Кога да се премахват изтеглените епизоди от сериалите, които следите, след като ги изгледате';

  @override
  String get removeWatchedDownloads => 'Премахване на изгледаните изтегляния';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Кога да се премахват епизодите и филмите, които сте изтеглили сами. Премахват се само тези, които изгледате след включването на тази настройка';

  @override
  String get removeWatchedAsk => 'Питайте ме';

  @override
  String get deleteFinishedDownloadTitle => 'Изтриване на това изтегляне?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Изгледахте „$title“. Изтрийте изтеглянето, за да освободите място, или го запазете и повече няма да ви питаме.';
  }

  @override
  String get notNow => 'Не сега';

  @override
  String get keepDownloaded => 'Запазване като изтеглено';

  @override
  String get keepDownloadedSubtitle =>
      'Да не се премахва автоматично след гледане';

  @override
  String get autoDownloadDeleteNever => 'Никога';

  @override
  String get autoDownloadDeleteImmediately => 'Веднага след гледане';

  @override
  String get autoDownloadDeleteAfterDay => '1 ден след гледане';

  @override
  String get autoDownloadDeleteAfterWeek => '1 седмица след гледане';

  @override
  String get autoDownloadBackgroundRefresh => 'Проверка във фонов режим';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Позволете на системата периодично да проверява за нови епизоди, докато Moonfin е затворен';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Опресняването във фонов режим е изключено за Moonfin. Включете го в настройките на iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Фоновата работа е ограничена за Moonfin в настройките на Android.';

  @override
  String get autoDownloadCheckNow => 'Проверка сега';

  @override
  String get autoDownloadChecking => 'Проверка...';

  @override
  String get autoDownloadNeverChecked => 'Все още не е проверено';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued епизода в опашката',
      one: '$queued епизод в опашката',
      zero: 'нищо ново',
    );
    return 'Последна проверка $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Последната проверка ($when) беше неуспешна: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Следени сериали';

  @override
  String get autoDownloadNoSubscriptions =>
      'Отворете сериал и изберете „Автоматично изтегляне на нови епизоди“ от менюто му за изтегляне';

  @override
  String get autoDownloadRemove => 'Спиране на следенето';

  @override
  String get autoDownloadStorageFull => 'Недостатъчно свободно място';

  @override
  String get autoDownloadWaitingForWifi => 'Изчакване на Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Изтегля се';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Изтегляне ($done/$total)';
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
      other: 'Изтеглянията завършиха',
      one: 'Изтеглянето завърши',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name е запазено за офлайн';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента са запазени за офлайн достъп',
      one: '$count елемент е запазен за офлайн достъп',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епизода',
      one: '$count епизод',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Изтеглянето е неуспешно';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Отдалечено съобщение';

  @override
  String get serverMessagesNotificationReceived => 'Получено съобщение';

  @override
  String get downloadStorageLimitReached =>
      'Лимитът за съхранение е достигнат. Освободете място или увеличете лимита.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Недостатъчно свободно място: необходими са $needed, свободни са $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Недостатъчно свободно място за нови епизоди';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епизода изчакват свободно място.',
      one: '$name изисква $size.',
    );
    return '$_temp0 Освободете място или увеличете лимита за изтегляния.';
  }

  @override
  String get pageTransitions => 'Преходи между страници';

  @override
  String get pageTransitionsSubtitle =>
      'Регулира продължителността на избледняването при преминаване между страници';

  @override
  String get navigationSpeed => 'Скорост на навигация';

  @override
  String get navigationSpeedSubtitle =>
      'Регулира колко бързо фокусът се мести между елементи и редове';

  @override
  String get modernCardsTransitionSpeed =>
      'Скорост на прехода на модерните карти';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Регулира скоростта на анимацията при разширяване на фокусираните модерни карти';

  @override
  String get animationSpeedExtraSlow => 'Много бавно';

  @override
  String get animationSpeedSlow => 'Бавно';

  @override
  String get animationSpeedMedium => 'Среден';

  @override
  String get animationSpeedFast => 'Бърза';

  @override
  String get animationSpeedOff => 'Изкл.';

  @override
  String get pageTransitionFadeNone => 'Без избледняване';

  @override
  String get pageTransitionFadeShort => 'Кратко избледняване';

  @override
  String get pageTransitionFadeMedium => 'Средно избледняване';

  @override
  String get pageTransitionFadeLong => 'Дълго избледняване';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Чувствителност при плъзгане по тъчпада';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Колко далеч се мести фокусът при всяко плъзгане по тъчпада на Siri Remote';

  @override
  String get appleTvHomeScreen => 'Начален екран на Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Какво показва началният екран на Apple TV над иконата на Moonfin, когато е избрана. Тази настройка остава на това устройство.';

  @override
  String get topShelfLatestMedia => 'Най-ново съдържание';

  @override
  String get topShelfAppBanner => 'Банер на Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Без припокриване с Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'В хоризонтален режим прорезът за камерата покрива единия край на екрана. Тази настройка държи изображението извън него, което има ефект само при достатъчно широко видео.';

  @override
  String get bottomNavbarStyle => 'Стил на долната лента';

  @override
  String get bottomNavbarStyleDock => 'Док';

  @override
  String get bottomNavbarStyleSplit => 'Разделена';

  @override
  String get bottomNavbarStyleStrip => 'Пълна ширина';

  @override
  String get bottomNavbarTabs => 'Раздели в долната лента';

  @override
  String get bottomNavbarTabsDescription =>
      'Закачете до 3 раздела между „Начало“ и „Вие“. Всичко останало е в менюто на долната лента.';

  @override
  String get bottomNavbarTabsAutomatic => 'Автоматично';

  @override
  String get bottomNavbarTabsPinned => 'Закачени';

  @override
  String get bottomNavbarTabsAvailable => 'Наличен';

  @override
  String get bottomNavbarTabsReset => 'Връщане към автоматично';

  @override
  String get bottomNavbarTabsLimit =>
      'Можете да закачите до 3 раздела. Премахнете един, за да закачите друг.';

  @override
  String get bottomNavbarTabTurnedOff => 'Изключено от „Бутони“';

  @override
  String get bottomNavbarSplitSearchNote =>
      'В стил „Разделена“ търсенето винаги има собствен бутон.';

  @override
  String get bottomNavbarButtonsNote =>
      'Те определят какво се показва в менюто на долната лента и кои раздели можете да закачите в нея. Вече поставените в лентата раздели не са изброени тук.';

  @override
  String get navYou => 'Вие';

  @override
  String get cinemaSkipPrerolls => 'Бутон за пропускане в режим „Кино“';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Показване на бутон „Пропускане“ по време на трейлъри, реклами и други встъпителни клипове в режим „Кино“.';

  @override
  String get detailsPage => 'Страница с подробности';

  @override
  String get storageAndDownloads => 'Хранилище и изтегляния';

  @override
  String get integrations => 'Интеграции';

  @override
  String get settingsSync => 'Синхронизиране на настройките';

  @override
  String get settingsSyncSubtitle =>
      'Синхронизация с приставката Moonbase и профили за персонализиране';

  @override
  String get navigationBar => 'Лента за навигация';

  @override
  String get homeRows => 'Редове';

  @override
  String get arrangeRows => 'Подреждане на редовете';

  @override
  String get arrangeRowsSubtitle =>
      'Включвайте и изключвайте редове и ги премествайте с „Наляво“ и „Надясно“';

  @override
  String get homeRowsSubtitle =>
      'Включвайте или изключвайте редове и променяйте реда им';

  @override
  String get rowOptions => 'Опции за редовете';

  @override
  String get rowOptionsSubtitle => 'Сортиране и съдържание за всеки ред';

  @override
  String get imageTypePerRow => 'Тип изображение за всеки ред';

  @override
  String get externalSources => 'Външни източници';

  @override
  String get qualityAndDecoding => 'Качество и декодиране';

  @override
  String get qualityAndDecodingSubtitle =>
      'Битрейт, резолюция, декодиране, HDR и Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Пропускане и автоматично възпроизвеждане';

  @override
  String get advancedPlayback => 'Разширено възпроизвеждане';

  @override
  String get advancedPlaybackSubtitle =>
      'Насочване към плейър, външни плейъри и mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Отваряне във външен плейър';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Транскодиране на потока: високо качество (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Транскодиране на потока: средно качество (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Транскодиране на потока: ниско качество (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Вход, PIN код, детски режим, родителски контрол и синхронизация на настройките';

  @override
  String get settingsGeneralSubtitle =>
      'Език, часовник, въвеждане и производителност';

  @override
  String get settingsAppearanceSubtitle =>
      'Навигация, начален екран, библиотеки, страница с подробности и теми';

  @override
  String get settingsHomeScreenSubtitle =>
      'Редове, медийна лента, визия и външни източници';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Видимост, ред и страници на библиотеките';

  @override
  String get settingsDetailsPageSubtitle =>
      'Оформление, бутони, секции, оценки и музикална тема';

  @override
  String get settingsPlaybackSubtitle =>
      'Плейър, качество, аудио, субтитри, пропускане и съвместно гледане';

  @override
  String get settingsStorageSubtitle =>
      'Изтегляния, място за съхранение и кеш на изображенията';

  @override
  String get settingsServicesSubtitle => 'Seerr и значки за постижения';

  @override
  String get settingsSignInSection => 'Вход';

  @override
  String get settingsFamilySection => 'Семейство';

  @override
  String get settingsServersSection => 'Сървъри';

  @override
  String get settingsLanguageSection => 'Език';

  @override
  String get settingsInputSection => 'Въвеждане';

  @override
  String get settingsMotionSection => 'Движение';

  @override
  String get settingsContentsSection => 'Съдържание';

  @override
  String get settingsLooksSection => 'Външен вид';

  @override
  String get settingsAudioAndSubtitlesSection => 'Аудио и субтитри';

  @override
  String get settingsSkippingAndQueueSection => 'Пропускане и опашка';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay Активирано';

  @override
  String get settingsAdvancedSection => 'Разширено';

  @override
  String get settingsDecodingAndRenderingSection => 'Декодиране и рендиране';

  @override
  String get settingsAudioStreamSection => 'Аудиопоток';

  @override
  String get settingsAudioOutputSection => 'Аудиоизход';

  @override
  String get settingsPassthroughSettingsSection =>
      'Настройки за директно предаване';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Редове на Seerr на началната страница';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Запазени персонализирани редове за „Начало“';

  @override
  String get settingsRewatchSection => 'Повторно гледане';

  @override
  String get favoritesSwitchViewSection => 'Смяна на изгледа';

  @override
  String get playerSettingsSubtitle =>
      'Управление, превъртане, бутони на плейъра и преглед с миниизображения';

  @override
  String get siloPasswordChangeTitle => 'Изберете нова парола';

  @override
  String get siloPasswordChangeMessage =>
      'Този акаунт използва временна парола. Изберете нова, за да завършите входа.';

  @override
  String get siloPasswordChangeNew => 'Нова парола';

  @override
  String get siloPasswordChangeConfirm => 'Потвърдете новата парола';

  @override
  String get siloPasswordChangeSubmit => 'Смяна на паролата';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Използвайте поне $count символа',
      one: 'Използвайте поне $count символ',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Тази парола е твърде дълга';

  @override
  String get siloPasswordChangeMismatch => 'Паролите не съвпадат';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Изберете парола, различна от временната';

  @override
  String get siloPasswordChangeFailed =>
      'Паролата не можа да бъде сменена. Опитайте отново.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Този акаунт използва временна парола, а сървърът не позволява тя да бъде сменена тук. Сменете я в уеб приложението на Silo и след това влезте отново.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Паролата ви беше сменена. Влезте с новата парола.';

  @override
  String get siloServerRowSubtitle => 'От вашия сървър';

  @override
  String get playlistSortReleaseDate => 'Дата на издаване';

  @override
  String get playlistSortCriticRating => 'Оценка на критиците';

  @override
  String get playlistSortRuntime => 'Време за изпълнение';

  @override
  String get playlistSortLastPlayed => 'Последно играно';

  @override
  String get playlistSortPlayCount => 'Брой възпроизвеждания';

  @override
  String get playlistSortRandom => 'Случайни';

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
      'Няма записи, отговарящи на активните филтри';

  @override
  String get librarySortPlaylistOrder => 'Ред в плейлиста';

  @override
  String get librarySortDateAdded => 'Дата на добавяне';

  @override
  String get librarySortDateEpisodeAdded => 'Дата на добавяне на епизод';

  @override
  String get librarySortParentalRating => 'Възрастов рейтинг';

  @override
  String get librarySortMyRating => 'Моята оценка';

  @override
  String get librarySortAlbumArtist => 'Изпълнител на албума';

  @override
  String get librarySortAlbum => 'Албум';

  @override
  String get librarySortArtist => 'Изпълнител';

  @override
  String get librarySortTrackNumber => 'Номер на песен';

  @override
  String get librarySortGenre => 'Жанр';

  @override
  String get librarySortFoldersFirst => 'Първо папките';

  @override
  String get librarySortLength => 'Продължителност';

  @override
  String get homeScreenBackdrop => 'Фоново изображение на началния екран';

  @override
  String get homeScreenBackdropFullScreen => 'Цял екран';

  @override
  String get homeScreenBackdropCorner => 'Ъгъл';

  @override
  String get homeScreenBackdropTop => 'Горна част';

  @override
  String get detailsScreenBackdrop =>
      'Фоново изображение на екрана с подробности';

  @override
  String get shuffleBackdrops => 'Разбъркване на фоновите изображения';

  @override
  String get shuffleBackdropsDescription =>
      'Показване на фоновите изображения по реда от сървъра или в случаен ред';

  @override
  String get backdropDuration => 'Продължителност на фоновото изображение';

  @override
  String get detailsBackdropSize => 'Размер на фоновото изображение';

  @override
  String get detailsBackdropFullScreen => 'Цял екран';

  @override
  String get detailsBackdropFit => 'Fit';

  @override
  String get libraryBackdrops => 'Фонови изображения в библиотеките';

  @override
  String get playbackInfoChannel => 'Канал';

  @override
  String get playbackInfoProgram => 'Предаване';

  @override
  String get playbackInfoWhy => 'Причина';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Проверка за съвместимост на сървъра';

  @override
  String get playbackInfoBitrateUnavailable => 'Битрейтът е недостъпен';

  @override
  String get playbackInfoQualityLimit => 'Ограничение на качеството';

  @override
  String get playbackInfoFrameRate => 'Честота на кадрите';

  @override
  String get playbackInfoDelivery => 'Подаване';

  @override
  String get playbackInfoFile => 'Файл';

  @override
  String get playbackInfoTechnical => 'Технически данни';

  @override
  String get playbackInfoDevice => 'Устройство';

  @override
  String get playbackInfoAudioRoute => 'Аудиоизход';

  @override
  String get playbackInfoSurround51 => '5.1 съраунд';

  @override
  String get playbackInfoSurround71 => '7.1 съраунд';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count канала';
  }

  @override
  String get playbackInfoBurnedIn => 'Вградени от сървъра';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (оригинал: $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (преобразувано от $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, преобразувано от $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Възпроизвежда се оригиналният файл без промяна.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Сървърът преопакова файла, без да го преобразува.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Сървърът препредава канала без преобразуване.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'заглавка на потока';

  @override
  String get playbackInfoRateSourceMeasured => 'измерена';

  @override
  String get playbackInfoRateSourceServer => 'сървър';

  @override
  String get playbackInfoServerFrameRate => 'Кадрова честота от сървъра';

  @override
  String get playbackInfoScan => 'Сканиране';

  @override
  String get playbackInfoProgressive => 'Прогресивно';

  @override
  String get playbackInfoInterlaced => 'Презредово';

  @override
  String get playbackInfoRepeatedFields => 'Телекинирано (повтарящи се полета)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI изход';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Корекции на честотата';

  @override
  String get playbackInfoAudioOutput => 'Изход';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Директно предаване ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Декодирано ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Сървърът преобразува видеото, за да може това устройство да го възпроизведе.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Сървърът преобразува аудиото, за да може това устройство да го възпроизведе.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Сървърът преобразува видеото и аудиото, за да може това устройство да ги възпроизведе.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Сървърът преобразува този файл, за да може това устройство да го възпроизведе.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Сървърът конвертира видеото, за да не надвишава ограничението за стрийминг.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Сървърът конвертира аудиото, за да не надвишава ограничението за стрийминг.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Сървърът конвертира видеото и аудиото, за да не надвишава ограничението за стрийминг.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Сървърът конвертира този файл, за да не надвишава ограничението за стрийминг.';

  @override
  String get playbackInfoNoteOffline => 'Възпроизвежда се изтеглено копие.';

  @override
  String get playbackInfoWhyForced =>
      'Транскодирането е принудително включено в настройките';

  @override
  String get playbackInfoWhyBitrate =>
      'Битрейтът надвишава ограничението за стрийминг';

  @override
  String get playbackInfoWhyContainer =>
      'Това устройство не може да възпроизвежда този тип файлове';

  @override
  String get playbackInfoWhyVideo =>
      'Това устройство не може да възпроизвежда този видеоформат';

  @override
  String get playbackInfoWhyHdr =>
      'Това устройство не може да показва този HDR формат';

  @override
  String get playbackInfoWhyAudio =>
      'Това устройство не може да възпроизвежда този аудиоформат';

  @override
  String get playbackInfoWhySubtitles => 'Субтитрите се вграждат във видеото';

  @override
  String get playbackInfoWhyOther =>
      'Файлът не можа да бъде възпроизведен директно';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate надвишава ограничението за стрийминг от $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Това устройство не може да отваря файлове във формат $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Това устройство не може да възпроизвежда видео $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Сървърът не успя да провери профила на $codec за този поток.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Това устройство не може да възпроизвежда видео $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Това устройство не може да възпроизвежда видео $codec, ниво $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Това устройство не може да възпроизвежда $bits-битово видео';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Това устройство не може да възпроизвежда видео с резолюция $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Това устройство не може да възпроизвежда видео при $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Това устройство не може да възпроизвежда презредово видео';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Това устройство не може да възпроизвежда анаморфно видео';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Това устройство не може да показва $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Това устройство не може да възпроизвежда аудио $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Това устройство не може да възпроизвежда $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Това устройство не може да възпроизвежда аудио $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Това устройство не може да възпроизвежда аудио с честота $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Това устройство не може да възпроизвежда $bits-битово аудио';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'Аудиопътеката е в отделен файл';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Това устройство може да възпроизвежда само първата аудиопътека';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Субтитрите във формат $format се вграждат във видеото';
  }

  @override
  String get playbackInfoDroppedFrames => 'Пропуснати кадри';

  @override
  String get playFromServer => 'Възпроизвеждане от сървъра';

  @override
  String get settingsApplePlayerUi => 'Видеоплейър';

  @override
  String get settingsApplePlayerUiStandard => 'Стандартно';

  @override
  String get settingsApplePlayerUiNative => 'Системен стил на Apple';

  @override
  String get playerTransportPosition => 'Бутони за възпроизвеждане';

  @override
  String get playerTransportPositionDescription =>
      'Показване на бутоните за възпроизвеждане, пропускане и превъртане в средата на видеото или в долната лента';

  @override
  String get playerTransportOnScreen => 'На екрана';

  @override
  String get playerTransportDocked => 'Закачена';

  @override
  String get incompleteRecording => 'Незавършен';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded от $expected мин';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Насрочено е пълно излъчване за $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Записано е пълно копие на $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Не е намерено пълно излъчване';

  @override
  String get keepAsComplete => 'Запазване като завършен';

  @override
  String get keptAsComplete => 'Маркирано като завършено';

  @override
  String get unableToKeepAsComplete => 'Неуспешно маркиране като завършено';

  @override
  String recordPromptTitle(String name) {
    return 'Записване на $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Това излъчване започна преди $minutes минути, така че записът ще пропусне началото.',
      one:
          'Това излъчване започна преди $minutes минута, така че записът ще пропусне началото.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Да се запише ли и бъдещото излъчване, за да имате пълен запис?';

  @override
  String get recordPromptSearchLater =>
      'Да се запише ли автоматично и бъдещо излъчване, когато бъде открито, за да имате пълен запис?';

  @override
  String get recordPromptNow => 'Сега';

  @override
  String get recordPromptLater => 'Бъдещо излъчване';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes мин вече са излъчени',
      one: '$minutes мин вече е излъчена',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Съвпадение само по заглавие и описание. Проверете дали е същото предаване.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Описанията се различават, така че това може да е друго предаване.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Същият епизод (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Вече е насрочено за запис';

  @override
  String get recordPromptTomorrow => 'Утре';

  @override
  String get recordNowOnly => 'Записване само сега';

  @override
  String recordNowAnd(String when) {
    return 'Записване сега и за $when';
  }

  @override
  String get recordNowAndLater => 'Записване сега и на бъдещо излъчване';

  @override
  String recordOnlyLater(String when) {
    return 'Записване само за $when';
  }

  @override
  String get recordLaterShowingOnly => 'Записване само на бъдещо излъчване';

  @override
  String get laterShowingOnlyRequested =>
      'Бъдещото излъчване ще бъде записано.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Неуспешна заявка за бъдещото излъчване, затова нищо няма да бъде записано.';

  @override
  String get laterShowingRequested =>
      'Записът започна. Ще бъде записано и бъдещо излъчване.';

  @override
  String get unableToRequestLaterShowing =>
      'Записът започна, но заявяването на бъдещо излъчване не успя.';

  @override
  String get siloCodeSignIn => 'Вход с код';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Сканирайте QR кода с телефона си или отворете $address на всяко устройство, в което сте влезли, и въведете този код:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Въведете този код в Silo на устройство, в което сте влезли:';

  @override
  String get siloCodeSignInOpened =>
      'Кодът е намерен. Одобрете входа на другото си устройство.';

  @override
  String get siloCodeSignInDenied => 'Заявката за вход беше отхвърлена.';

  @override
  String get siloCodeSignInNewCode => 'Вземете нов код';

  @override
  String get siloCodeSignInOff => 'Входът с код е изключен на този сървър.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Този акаунт има временна парола. Влезте с паролата веднъж, за да я смените.';

  @override
  String get siloApproveSignIn => 'Одобряване на вход';

  @override
  String get siloApproveSignInHint => 'Код, показан на другото устройство';

  @override
  String get siloApproveSignInApprove => 'Одобряване';

  @override
  String get siloApproveSignInDone =>
      'Одобрено. Другото устройство влиза в акаунта.';

  @override
  String get siloApproveSignInNoRequest =>
      'Няма чакаща заявка за вход с този код. Проверете го или вземете нов код на другото устройство.';

  @override
  String get siloNativeOfferTitle => 'Директно свързване със Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Този адрес е съвместимата с Jellyfin услуга на $serverName. Moonfin може да се свърже директно със Silo на $address и да използва собствените му функции.';
  }

  @override
  String get siloNativeOfferUse => 'Използване на Silo';

  @override
  String get siloNativeOfferKeep => 'Запазване на Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Този сървър Silo изисква по-нова версия на Moonfin. Актуализирайте Moonfin, за да го използвате.';

  @override
  String get siloServerUpdateRequired =>
      'Този сървър Silo е твърде стар за тази версия на Moonfin. Актуализирайте Silo, за да го използвате.';

  @override
  String get siloTooManyAttempts =>
      'Твърде много опити. Опитайте отново по-късно.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Твърде много опити. Опитайте отново след $wait.';
  }

  @override
  String get siloServerBusy =>
      'Сървърът е зает или все още се стартира. Опитайте отново по-късно.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Сървърът е зает или все още се стартира. Опитайте отново след $wait.';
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
      'Възпроизвеждането не е налично на този сървър Silo.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Този сървър Silo изисква по-нова версия на Moonfin за възпроизвеждане.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Възпроизвеждането беше прекратено на сървъра Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Възпроизвеждането беше спряно на сървъра Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN за $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Отключване';

  @override
  String get siloPinRemember => 'Запомняне на PIN на това устройство';

  @override
  String get siloPinWrong => 'Този PIN е грешен.';

  @override
  String get siloPinLocked =>
      'Твърде много грешни PIN кодове. Опитайте отново по-късно.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Твърде много грешни PIN кодове. Опитайте отново след $wait.';
  }

  @override
  String get siloPinFailed =>
      'PIN кодът не можа да бъде проверен. Опитайте отново.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трейлъра',
      one: '$count трейлър',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Трейлър $number';
  }

  @override
  String get subtitled => 'Със субтитри';

  @override
  String get rommAccount => 'Акаунт в RomM';

  @override
  String get rommAccountIntro =>
      'Свържете акаунта си в RomM, за да играете от собствената си библиотека и да съхранявате запазените си игри в RomM.';

  @override
  String get rommLinkAccount => 'Свързване на акаунт в RomM';

  @override
  String get rommLinkInstructions =>
      'Влезте в RomM и въведете този код, за да свържете акаунта си.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Сканирайте QR кода с телефона си или отворете $url';
  }

  @override
  String get rommOpen => 'Отваряне на RomM';

  @override
  String get rommWaitingForApproval => 'Изчаква се да одобрите кода в RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Свързан като $username';
  }

  @override
  String get rommLinked => 'Акаунтът ви в RomM е свързан.';

  @override
  String get rommUnlinkNote =>
      'При прекъсване на връзката Moonfin ще спре да използва ключа ви за RomM. Ключът остава в RomM, докато не го премахнете от API токените си там.';

  @override
  String get rommUnlink => 'Прекъсване на връзката';

  @override
  String get rommLinkExpired =>
      'Кодът изтече, преди да бъде одобрен. Свържете акаунта отново, за да получите нов код.';

  @override
  String get rommLinkDenied => 'Връзката беше отхвърлена в RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin не успя да се свърже с RomM. Опитайте отново след малко.';

  @override
  String get rommNotAvailable => 'Този сървър няма библиотека за RomM.';

  @override
  String get rommAccountLoadFailed =>
      'Акаунтът ви в RomM не можа да бъде зареден.';

  @override
  String get reviews => 'Отзиви';

  @override
  String get detailSectionReviews => 'Отзиви';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отзива',
      one: '$count отзив',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Четене в TMDB';

  @override
  String get addServerButtonSubtitle =>
      'По адрес или с акаунт в Plex или Emby Connect';

  @override
  String get addServerChooseHow => 'Изберете как искате да се свържете.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby или Silo във вашата мрежа или онлайн';

  @override
  String get addServerPlexChoice =>
      'Използвайте акаунта си в Plex, за да намерите сървърите му';

  @override
  String get addServerAddressHelp =>
      'Същият адрес, който бихте отворили в браузър, включително портът.';

  @override
  String get addServerDetectNote =>
      'Работи с Jellyfin, Emby и Silo. Адрес на Plex отваря входа за Plex.';

  @override
  String addServerChecking(String address) {
    return 'Проверка на $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Проверете адреса и порта и се уверете, че сървърът работи.';

  @override
  String get addServerFound => 'Сървърът е намерен';

  @override
  String get addServerFoundNote => 'Продължете, за да изберете кой влиза.';

  @override
  String get addServerUseDifferentAddress => 'Използване на друг адрес';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count изпълнители',
      one: '$count изпълнител',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count песни',
      one: '$count песен',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count плейлиста',
      one: '$count плейлист',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count възпроизвеждания',
      one: '$count възпроизвеждане',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Всички изпълнители';

  @override
  String get libraryZToA => 'Z до A';

  @override
  String get musicSortYear => 'Година';

  @override
  String get musicFilter => 'Филтриране';

  @override
  String get musicGenreFilterTitle => 'Филтриране по жанр';

  @override
  String get openAlbum => 'Отваряне на албума';

  @override
  String get openPlaylist => 'Отваряне на плейлиста';

  @override
  String get allSongsAToZ => 'Всички песни от А до Я';

  @override
  String get musicMix => 'Микс';

  @override
  String get musicMixEverything => 'Всичко';

  @override
  String get musicMixEverythingSubtitle => '300 случайни песни';

  @override
  String get mostPlayed => 'Най-слушани';

  @override
  String get musicMixMostPlayedSubtitle => 'Вашият топ 100';

  @override
  String get musicMixFreshArrivals => 'Нови попълнения';

  @override
  String get musicMixFreshArrivalsSubtitle => 'Най-новите 100 песни';

  @override
  String get musicMixRediscover => 'Преоткриване';

  @override
  String get musicMixRediscoverSubtitle => 'Любими, които не сте слушали скоро';

  @override
  String get musicSortMostAlbums => 'Най-много албуми';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Книга $index от $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count любими',
      one: '$count любима',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z до A';

  @override
  String get bookSortMostTitles => 'Най-много заглавия';

  @override
  String get bookSurpriseMe => 'Изненадайте ме';

  @override
  String get bookShuffleAudiobooks => 'Разбъркване на аудиокниги';

  @override
  String get bookStartReading => 'Започнете четенето';

  @override
  String get bookOtherBooks => 'Други книги';

  @override
  String get bookDiscoverSearchBooks => 'Търсене в Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Търсене в LibriVox';

  @override
  String get bookDiscoverFeatured => 'На фокус';

  @override
  String get bookReaderControlsAutoHide => 'Контролите се скриват автоматично';

  @override
  String get bookReaderControlsStayVisible => 'Контролите остават видими';

  @override
  String get settingsLivePreview => 'Преглед на живо';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Показва се в прегледа на $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Не се показва в прегледа';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return '„Албуми“, „Изпълнители“ и „Аудиоплейлисти“ са изключени. За да покажете някой от тях, отидете в „Редове“, отворете $group под $disabled и го включете.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'За да виждате „Албуми“, „Изпълнители“ или „Аудиоплейлисти“ в „Начало“, първо включете $setting. След това отидете в „Редове“, отворете $group под $disabled и включете някой от тях.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Редът „Колекции“ е изключен. За да го покажете, отидете в „Редове“, отворете $group под $disabled и го включете.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'За да виждате реда „Колекции“ в „Начало“, първо включете $setting. След това отидете в „Редове“, отворете $group под $disabled и го включете.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Детският режим скрива тези редове от „Начало“, така че тези настройки не го променят.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Включете ред в „Редове“ под $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Включете $setting, след което включете ред в „Редове“';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Детският режим скрива това от „Начало“';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Няма музика за показване, затова „Начало“ пропуска тези редове.';

  @override
  String get settingsPreviewRowsEmpty =>
      'В тези редове няма какво да се покаже, затова „Начало“ ги пропуска.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Няма колекции за показване, затова „Начало“ пропуска този ред.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Това променя само редовете за отделна колекция, добавена в „Редове“. Редът „Колекции“ остава без промяна.';

  @override
  String get settingsPreviewSaved => 'Запазена';

  @override
  String get smartSearch => 'Интелигентно търсене';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Интелигентно търсене в $seerr';
  }

  @override
  String get calendar => 'Календар';

  @override
  String get showCalendarButton => 'Показване на бутона „Календар“';

  @override
  String get showCalendarButtonSubtitle =>
      'Показване на календара с предстоящи епизоди и филми в навигационната лента';

  @override
  String get calendarFullCalendar => 'Пълен календар';

  @override
  String get calendarUpcoming => 'Предстоящи';

  @override
  String get calendarRecentlyAired => 'Наскоро излъчени';

  @override
  String get calendarRemindMe => 'Напомнете ми';

  @override
  String get calendarReminderSet => 'Зададено напомняне';

  @override
  String get calendarReminderFailed => 'Напомнянето не можа да бъде запазено';

  @override
  String get calendarReadyToWatch => 'Готови за гледане';

  @override
  String get calendarComingUpThisWeek => 'Предстоящи тази седмица';

  @override
  String get calendarNothingUpcoming => 'Няма предстоящи';

  @override
  String get calendarNothingRecent => 'Няма скорошни излъчвания';

  @override
  String get calendarEmptyDay => 'Няма нищо за този ден';

  @override
  String get calendarStartsIn => 'Започва след';

  @override
  String get calendarUnitDays => 'дни';

  @override
  String get calendarUnitHours => 'ч';

  @override
  String get calendarUnitMinutes => 'мин';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day в $time';
  }

  @override
  String get calendarAllDay => 'Цял ден';

  @override
  String get calendarBadgeSeriesPremiere => 'Премиера на сериала';

  @override
  String get calendarBadgeSeasonPremiere => 'Нов сезон';

  @override
  String get calendarBadgeSeasonFinale => 'Финал';

  @override
  String get calendarBadgeMidseasonFinale => 'Междинен финал';

  @override
  String get calendarBadgeSeriesFinale => 'Финал на сериала';

  @override
  String get calendarBadgeNew => 'НОВО';

  @override
  String get calendarStatusInLibrary => 'В библиотеката';

  @override
  String get calendarNotMonitored => 'Не се следи';

  @override
  String get calendarMovieDetails => 'Подробности за филма';

  @override
  String get calendarProblemAdminsOnly =>
      'Календарът е достъпен само за администраторите на този сървър.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Администратор трябва да влезе в Seerr през Moonfin, за да се зареди календарът.';

  @override
  String get calendarProblemNotConfigured =>
      'Все още няма свързан сървър Sonarr или Radarr.';

  @override
  String get calendarProblemFailed => 'Неуспешно зареждане на календара.';

  @override
  String get calendarSettingsSubtitle => 'Стил, филтри и действия за календара';

  @override
  String get calendarSettingsView => 'Преглед';

  @override
  String get calendarSettingsStyle => 'Стил на календара';

  @override
  String get calendarSettingsStyleDescription =>
      'Какво отваря бутонът „Календар“. И в двата режима целият месец е на един бутон разстояние.';

  @override
  String get calendarSettingsStyleAgenda => 'Разписание';

  @override
  String get calendarSettingsStyleCountdown => 'Обратно броене';

  @override
  String get calendarSettingsWeekStart => 'Начало на седмицата';

  @override
  String get calendarSettingsWhatShows => 'Какво да се показва';

  @override
  String get calendarSettingsScope => 'Показване';

  @override
  String get calendarSettingsScopeDescription =>
      '„Моите сериали“ запазва сериалите, които сте добавили в „Любими“ или сте започнали да гледате';

  @override
  String get calendarSettingsScopeEverything => 'Всичко';

  @override
  String get calendarSettingsScopeMyShows => 'Моите сериали';

  @override
  String get calendarSettingsUnmonitored => 'Включване на ненаблюдаваните';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Показва също епизоди и филми, които Sonarr и Radarr не са настроени да изтеглят';

  @override
  String get calendarSettingsSpecials => 'Специални';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Епизоди от сезон 0, като допълнителни материали и празнични специални епизоди';

  @override
  String get calendarSettingsBadges => 'Етикети за премиера и финал';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Отбелязване на премиери, финали и нови сезони';

  @override
  String get calendarSettingsColorBy => 'Оцветяване по';

  @override
  String get calendarSettingsColorByDescription =>
      'Типът отличава епизодите от филмите. Състоянието показва кое е в библиотеката ви, предстои или липсва.';

  @override
  String get calendarSettingsColorByType => 'Тип';

  @override
  String get calendarSettingsImageType => 'Изображение на картата';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Изображенията в редовете с обратно броене';

  @override
  String get calendarSettingsSpoilerSafe => 'Без спойлери';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Скриване на заглавията и кадрите на епизодите от сериали, с които изоставате';

  @override
  String get calendarSettingsActions => 'Действия';

  @override
  String get calendarSettingsSelectAction => 'При избор на елемент';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Какво прави бутонът OK или докосването върху заглавие, което вече е във вашата библиотека';

  @override
  String get calendarSettingsSelectDetails => 'Отваряне на подробностите';

  @override
  String get calendarSettingsSelectPlay =>
      'Възпроизвеждане, когато е в библиотеката';

  @override
  String get calendarSettingsRequestButton => 'Бутон „Заявка“';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Показване на бутона за заявка в Seerr за липсващи филми и сезони';

  @override
  String get calendarSettingsReminders => 'Напомняния';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Показване на бутона „Напомнете ми“, който изпраща известие, когато заглавие се появи в библиотеката ви';

  @override
  String get calendarRowSeeAll => 'Карта „Вижте всички“';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Добавяне на карта в края на редовете с предстоящи заглавия, която отваря календара';

  @override
  String get showNextAirDate => 'Дата на следващото излъчване в края';

  @override
  String get showNextAirDateSubtitle =>
      'Когато следващият епизод все още не е във вашата библиотека, картата в края на епизода показва кога ще се излъчи';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'Отключихте After Hours';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Още $count натискания',
      one: 'Още $count натискане',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Още $count докосвания',
      one: 'Още $count докосване',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Пусни';

  @override
  String get afterHoursLeaderboards => 'Класации';

  @override
  String get afterHoursTop3 => 'Топ 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Резултати от $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Резултати на това устройство';

  @override
  String get afterHoursGameOver => 'Край на играта';

  @override
  String afterHoursNewRank(int rank) {
    return 'Ново #$rank място в класацията';
  }

  @override
  String get afterHoursPlayAgain => 'Играйте отново';

  @override
  String get afterHoursBackToArcade => 'Обратно в аркадата';

  @override
  String get afterHoursArcade => 'Аркада';

  @override
  String get afterHoursLandscapeNote =>
      'Завърта се хоризонтално по време на игра';

  @override
  String get afterHoursTouch => 'Докосване';

  @override
  String get afterHoursNewTag => 'НОВО';

  @override
  String get afterHoursNoScores => 'Все още няма резултати';

  @override
  String get afterHoursPerfect => 'ПЕРФЕКТНО';

  @override
  String get afterHoursBoxSet => 'БОКС СЕТ';

  @override
  String get afterHoursBufferRun => 'Буферен спринт';

  @override
  String get afterHoursBufferRunGenre =>
      'Безкрайно бягане с обръщане на гравитацията';

  @override
  String get afterHoursBufferRunPitch =>
      'Бегачът от екрана за зареждане най-после има къде да тича. При двоен скок гравитацията го обръща на тавана.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK скача, пак във въздуха сменя страна. Надолу плъзга. На тавана Нагоре/Надолу се сменят.';

  @override
  String get afterHoursBufferRunTouch =>
      'Докоснете за скок, пак във въздуха за обръщане. Плъзнете към страната си за приплъзване.';

  @override
  String get afterHoursFastForward => 'Бързо превъртане';

  @override
  String get afterHoursFastForwardGenre => 'Бягане в три ленти';

  @override
  String get afterHoursFastForwardPitch =>
      'Спринт по три пътеки във фоайето. Прескачайте ниските препятствия и помнете, че количките за пуканки не правят път на никого.';

  @override
  String get afterHoursFastForwardRemote =>
      'Нагоре и надолу сменят лентата. С OK скачате.';

  @override
  String get afterHoursFastForwardTouch =>
      'Плъзнете нагоре или надолу за смяна на пътеката. Докоснете за скок.';

  @override
  String get afterHoursCableCrawl => 'Пълзящ кабел';

  @override
  String get afterHoursCableCrawlGenre => 'Змия в мрежа';

  @override
  String get afterHoursCableCrawlPitch =>
      'Водете HDMI кабел зад шкафа на телевизора и го включете в сигнала. Всяка чертичка го удължава.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Стрелките завиват. Кабелът не спира.';

  @override
  String get afterHoursCableCrawlTouch => 'Плъзнете, за да завиете.';

  @override
  String get afterHoursCaseStack => 'Кула от кутии';

  @override
  String get afterHoursCaseStackGenre => 'Подреждане с един бутон';

  @override
  String get afterHoursCaseStackPitch =>
      'Постройте висока колкото рафт кула от Blu-ray кутии – всяка със заглавие от библиотеката ви. Всичко, което стърчи извън ръба, се отрязва, затова ги спускайте точно една върху друга.';

  @override
  String get afterHoursCaseStackRemote => 'OK пуска кутията.';

  @override
  String get afterHoursCaseStackTouch =>
      'Докоснете където и да е, за да спуснете.';

  @override
  String get afterHoursPixelPurge => 'Пикселна чистка';

  @override
  String get afterHoursPixelPurgeGenre => 'Разбиване на блокове с хилка';

  @override
  String get afterHoursPixelPurgePitch =>
      'Лошо кодиране е оставило картината пълна с квадратни артефакти, които слизат надолу всяка секунда. Отбивайте бутона за възпроизвеждане с лентата за превъртане, за да ги изчистите, преди да я достигнат.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Наляво и надясно движат плъзгача. Топчето се изстрелва само.';

  @override
  String get afterHoursPixelPurgeTouch => 'Плъзнете, за да движите плъзгача.';

  @override
  String get afterHoursHowToPlay => 'Как се играе';

  @override
  String get afterHoursStart => 'Начало';

  @override
  String get afterHoursBackToGame => 'Обратно в играта';

  @override
  String get afterHoursEnemies => 'Врагове';

  @override
  String get afterHoursObstacles => 'Препятствия';

  @override
  String get afterHoursPowerups => 'Бонуси';

  @override
  String get afterHoursCastShieldLine => 'Щит, който поема един удар.';

  @override
  String get afterHoursCastPointsLine => 'По 25 точки за брой.';

  @override
  String get afterHoursCastLagBat => 'Лаг-прилеп';

  @override
  String get afterHoursCastLagBatLine =>
      'Спуска се на височината на главата. Плъзнете се под него.';

  @override
  String get afterHoursCastGremlin => 'Шумов гремлин';

  @override
  String get afterHoursCastGremlinLine =>
      'Скача към вас по пода или тавана. Прескочете го.';

  @override
  String get afterHoursCastCable => 'Навит кабел';

  @override
  String get afterHoursCastCableLine =>
      'Ниско на пода или тавана. Прескочете го.';

  @override
  String get afterHoursCastBanner => 'Банер за буфериране';

  @override
  String get afterHoursCastBannerLine =>
      'Плъзнете се под табелата. Стълбът ѝ е стена отсреща.';

  @override
  String get afterHoursCastSkipIntro => 'Пропуснете интрото';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Три секунди спринт, който разбива всичко.';

  @override
  String get afterHoursCastPopcorn => 'Пуканки';

  @override
  String get afterHoursCastRollingReel => 'Изтървана ролка';

  @override
  String get afterHoursCastRollingReelLine =>
      'Търкаля се по лентата по-бързо от вас. Прескочете я.';

  @override
  String get afterHoursCastUsher => 'Разпоредител';

  @override
  String get afterHoursCastUsherLine => 'Върви към вас и веднъж сменя лентата.';

  @override
  String get afterHoursCastVelvetRope => 'Кадифено въже';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Ниско е. Прескочете го или сменете лентата.';

  @override
  String get afterHoursCastPopcornCart => 'Количка за пуканки';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Твърде висока за скок. Сменете лентата.';

  @override
  String get afterHoursCastFrontRowPass => 'Пропуск за първи ред';

  @override
  String get afterHoursCastMagnet => 'Магнит';

  @override
  String get afterHoursCastMagnetLine =>
      'Привлича билети от всички ленти за осем секунди.';

  @override
  String get afterHoursCastTicket => 'Билет';

  @override
  String get afterHoursCastBug => 'Смущаващ бъг';

  @override
  String get afterHoursCastBugLine => 'Броди наслуки.';

  @override
  String get afterHoursCastTangle => 'Плетеница';

  @override
  String get afterHoursCastTangleLine => 'Бавно преследва щепсела ви.';

  @override
  String get afterHoursCastStatic => 'Статичен';

  @override
  String get afterHoursCastStaticLine =>
      'Мъртва клетка. Появява се на всеки трети сигнал.';

  @override
  String get afterHoursCastBrick => 'Захранващ блок';

  @override
  String get afterHoursCastBrickLine => 'Блок 2×2 на всеки пети сигнал.';

  @override
  String get afterHoursCastGhost => 'Призрак';

  @override
  String get afterHoursCastGhostLine =>
      'Пет секунди минавате през всичко освен ръба.';

  @override
  String get afterHoursCastSnip => 'Срез';

  @override
  String get afterHoursCastSnipLine =>
      'Срязва кабела наполовина за бонус точки.';

  @override
  String get afterHoursCastSignal => 'Сигнал';

  @override
  String get afterHoursCastSignalLine => 'Точки и още два сегмента.';

  @override
  String get afterHoursCastShelfCat => 'Котка на рафта';

  @override
  String get afterHoursCastShelfCatLine =>
      'Бутва идваща кутия и тя се плъзга по-бързо.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray кутия';

  @override
  String get afterHoursCastBluCaseLine =>
      'Заглавие от библиотеката ви. Издадената част се изрязва.';

  @override
  String get afterHoursCastSteelbook => 'Метална кутия';

  @override
  String get afterHoursCastSteelbookLine =>
      'Всяка десета кутия. Плъзга се много по-бързо.';

  @override
  String get afterHoursCastPerfect => 'Перфектно пускане';

  @override
  String get afterHoursCastPerfectLine =>
      'Пуснете я точно и кулата става малко по-широка.';

  @override
  String get afterHoursCastBoxSet => 'Бокс сет';

  @override
  String get afterHoursCastBoxSetLine =>
      'Три перфектни пускания поред я разширяват значително.';

  @override
  String get afterHoursCastDeadPixel => 'Мъртъв пиксел';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Пада от изчистени блокове. Ако го хванете, свива плъзгача.';

  @override
  String get afterHoursCastMacroblock => 'Макроблок';

  @override
  String get afterHoursCastMacroblockLine => 'Изчиства се с един удар.';

  @override
  String get afterHoursCastKeyframe => 'Ключов кадър';

  @override
  String get afterHoursCastKeyframeLine => 'Издържа три удара и пуска бонус.';

  @override
  String get afterHoursCastHdrLine =>
      'Два пъти по-широк плъзгач за осем секунди.';

  @override
  String get afterHoursCastBufferNet => 'Буфер';

  @override
  String get afterHoursCastBufferNetLine =>
      'Мрежа под плъзгача, която спасява един пропуск.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Докоснете за скок, пак във въздуха за обръщане. Плъзнете към страната си за приплъзване.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Наляво и Надясно движат плъзгача.';

  @override
  String get remoteMediaNotificationTitle =>
      'Известие за отдалечено възпроизвеждане';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Показване на системните медийни контроли при гледане на друго устройство';

  @override
  String get remoteActivityWatching => 'Гледане в Moonfin';

  @override
  String get remoteActivityListening => 'Слушане в Moonfin';

  @override
  String get clickpadSeeking => 'Позволяване на превъртане с кликпада';

  @override
  String get clickpadSeekingDescription =>
      'Кога „Наляво“, „Надясно“ и плъзганията по тъчпада могат да превъртат. В противен случай първото действие само показва контролите.';

  @override
  String get clickpadSeekingControlsVisible => 'Когато контролите са видими';

  @override
  String get clickpadSeekingPausedOnly => 'Само на пауза';

  @override
  String get topNavbarStyle => 'Стил на горната лента';

  @override
  String get topNavbarStyleClassic => 'Класически';

  @override
  String get topNavbarStyleTabline => 'Подчертани раздели';

  @override
  String get topNavbarStyleAtlas => 'Атлас';

  @override
  String get topNavbarStyleClassicHint => 'Стандартната лента';

  @override
  String get topNavbarStyleTablineHint =>
      'Текстови раздели с подчертаване, без фон';

  @override
  String get topNavbarStyleAtlasHint =>
      'Разделите отварят панел с преки пътища и изображения';

  @override
  String get sidebarStyle => 'Стил на страничната лента';

  @override
  String get sidebarStyleClassic => 'Класически';

  @override
  String get sidebarStyleReel => 'Ролка';

  @override
  String get sidebarStyleMosaic => 'Мозайка';

  @override
  String get sidebarStyleClassicHint => 'Стандартната странична лента';

  @override
  String get sidebarStyleReelHint => 'Въртящо се колело с раздели';

  @override
  String get sidebarStyleMosaicHint =>
      'Панел от плочки с изображения от библиотеките';

  @override
  String navContinueIn(String section) {
    return 'Продължете в $section';
  }

  @override
  String navFeatured(String title) {
    return 'Акцент: $title';
  }

  @override
  String get navOpenMenu => 'Отваряне на менюто';

  @override
  String get navReelSwipeHint =>
      'Плъзнете, за да го завъртите, и докоснете средата за отваряне';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Защото харесвате $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Защото гледахте';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Защото гледахте $title';
  }

  @override
  String get siloSectionForYou => 'За вас';

  @override
  String get siloSectionHiddenGems => 'Скрити съкровища';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Високо оценени в библиотеката ви';

  @override
  String get siloSectionNextInYourSeries => 'Следващо във вашите сериали';

  @override
  String get siloSectionPickedFromYourHistory => 'Подбрано от историята ви';

  @override
  String get siloSectionPopularOnServer => 'Популярни на този сървър';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'Харесано от сходни профили';

  @override
  String get siloSectionRandomPicks => 'Случайни предложения';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Наскоро добавени аудиокниги';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Наскоро добавени е-книги';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Наскоро добавени в $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Наскоро добавена манга';

  @override
  String get siloSectionRecentlyAddedMovies => 'Наскоро добавени филми';

  @override
  String get siloSectionRecentlyAddedTv => 'Наскоро добавени сериали';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Наскоро издадени аудиокниги';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Наскоро издадени е-книги';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Наскоро излезли епизоди в $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Наскоро излезли в $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Наскоро издадена манга';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Наскоро излезли филми';

  @override
  String get siloSectionRecommendedForYou => 'Препоръчано за вас';

  @override
  String get siloSectionReturningShows => 'Завръщащи се сериали';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Коледни класики';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Коледни комедии';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Семейна Коледа';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Любими за Коледа';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Коледа в стил Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Коледни романтични комедии';

  @override
  String get siloSectionSeasonalEasterFaith => 'Великденски истории';

  @override
  String get siloSectionSeasonalEasterFamily => 'Великденски филми';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Любими за цялото семейство';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Семейна киновечер';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Анимационен Хелоуин';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Семеен Хелоуин';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Любими за Хелоуин';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Хелоуински ужаси';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Хелоуински сериали';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Новогодишни филми';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Съботни сутрешни анимации';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Любими за съботна сутрин';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Съботни сутрини от 90-те';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Ирландски филми';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Ирландска телевизия';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Летни блокбастъри';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Класически летни филми';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Лятна носталгия';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Филми за Деня на благодарността';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Любими за добро настроение';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Любими за Свети Валентин';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Класически любовни истории';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Романтични драми';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Романтични комедии за Свети Валентин';

  @override
  String get siloSectionSeasonalPicks => 'Сезонни предложения';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Топ $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Топ предложения за днес';

  @override
  String get siloSectionTopRated => 'Най-високо оценени';

  @override
  String get siloSectionTopRatedMovies => 'Най-високо оценени филми';

  @override
  String get siloSectionTopRatedTv => 'Най-високо оценени сериали';

  @override
  String get siloSectionTrendingOnServer => 'Популярни в сървъра';

  @override
  String get siloSectionTrendingThisWeek => 'Популярни тази седмица';

  @override
  String get recordingsScopeMine => 'Моите';

  @override
  String get recordingsScopeEveryone => 'Всички';

  @override
  String get myRecordings => 'Моите записи';

  @override
  String get myRecordingsEmpty =>
      'Записите, които насрочите, ще се появяват тук.';

  @override
  String get addToMyRecordings => 'Добавяне към моите записи';

  @override
  String get addedToMyRecordings => 'Добавено в „Моите записи“';

  @override
  String get addSeriesToMyRecordings => 'Добавяне на сериала към моите записи';

  @override
  String ownerRecordingOne(String name) {
    return '$name записва това';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first и $second записват това';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count други потребители записват това',
      one: '$count друг потребител записва това',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name също чака това';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first и $second също чакат това';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count други потребители също чакат това',
      one: '$count друг потребител също чака това',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name също има това в „Моите записи“. Отмяната ще го спре за всички.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first и $second също имат това в „Моите записи“. Отмяната ще го спре за всички.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count други потребители също имат това в „Моите записи“. Отмяната го спира за всички.',
      one:
          '$count друг потребител също има това в „Моите записи“. Отмяната го спира за всички.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name също има това в „Моите записи“. Изтриването ще го премахне за всички.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first и $second също имат това в „Моите записи“. Изтриването ще го премахне за всички.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count други потребители също имат това в „Моите записи“. Изтриването го премахва за всички.',
      one:
          '$count друг потребител също има това в „Моите записи“. Изтриването го премахва за всички.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Запазете';

  @override
  String get sharedCancelForEveryone => 'Отмяна за всички';

  @override
  String get sharedDeleteForEveryone => 'Изтриване за всички';

  @override
  String get sharedSeriesChange =>
      'Други потребители също записват този сериал. Промените важат за всички.';

  @override
  String get sharedKeepAsIs => 'Запазване без промяна';

  @override
  String get sharedChangeForEveryone => 'Промяна за всички';

  @override
  String get showOriginalTitle => 'Показване на оригиналното заглавие';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Показва оригиналното заглавие на страниците с подробности, когато се различава от локализираното';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Показва оригиналното заглавие при елементите в библиотеката, когато се различава от локализираното';

  @override
  String get originalTitleModeOff => 'Изкл.';

  @override
  String get originalTitleModeReplace => 'Показване на оригиналното заглавие';

  @override
  String get originalTitleModeSubtitle => 'Показване като подзаглавие';

  @override
  String get originalTitleModeParentheses => 'Показване в скоби';

  @override
  String get readerLayoutSingle => 'Една страница';

  @override
  String get readerLayoutTwoPage => 'Две страници';

  @override
  String get readerLayoutVertical => 'Вертикално';

  @override
  String get readerRightToLeft => 'Отдясно наляво (манга)';

  @override
  String get readerLeftToRight => 'Отляво надясно';

  @override
  String get readerThumbnails => 'Миниизображения';

  @override
  String get readerHighlight => 'Открояване';

  @override
  String get readerHighlightSaved => 'Открояването е запазено';

  @override
  String get readerTextSelected => 'Избран текст';

  @override
  String get readerSearchInDocument => 'Търсене в документа';

  @override
  String get readerContents => 'Съдържание';

  @override
  String get readerHighlights => 'Откроявания';

  @override
  String get readerNoHighlights => 'Все още няма откроявания';

  @override
  String get readerSettings => 'Настройки за четене';

  @override
  String get readerThemeOriginal => 'Оригинален';

  @override
  String get readerThemePaper => 'Хартия';

  @override
  String get readerThemeQuiet => 'Тишина';

  @override
  String get readerThemeCalm => 'Спокойно';

  @override
  String get readerThemeNight => 'Нощ';

  @override
  String get readerFontSystem => 'Системен';

  @override
  String get readerFontSerif => 'Серифен';

  @override
  String get readerFontSans => 'Безсерифен';

  @override
  String get readerFontMono => 'Моно';

  @override
  String get readerJustify => 'Двустранно подравняване';

  @override
  String get readerBold => 'Удебелен';

  @override
  String get readerScroll => 'Превъртане';

  @override
  String get readerInvertColors => 'Инвертиране на цветовете';

  @override
  String get readerMarkRead => 'Отбелязване като прочетено';

  @override
  String get readerReload => 'Презареждане';

  @override
  String get readerFontBook => 'Книга';

  @override
  String get readerLinkFailed => 'Тази връзка не можа да бъде отворена';

  @override
  String get readerFitPage => 'Цяла страница';

  @override
  String get readerFitWidth => 'По ширина';

  @override
  String get readerFitHeight => 'По височина';

  @override
  String get readerZoom => 'Мащабиране';

  @override
  String get readerReadNextIssue => 'Четене на следващия брой';

  @override
  String get readerPdfWrongPassword => 'Тази парола не отваря този PDF';

  @override
  String get shufflePickBadge => 'ПОМОГНЕТЕ МИ ДА ИЗБЕРА';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Въпрос $current от $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current от $total';
  }

  @override
  String get shufflePickYourAnswers => 'ВАШИТЕ ОТГОВОРИ';

  @override
  String get shufflePickChange => 'Промяна';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'ВЪПРОС $number';
  }

  @override
  String get shufflePickTypeTitle => 'Филм или сериал?';

  @override
  String get shufflePickTypeSub => 'Изберете едно или оставете без значение.';

  @override
  String get shufflePickMovie => 'Филм';

  @override
  String get shufflePickShow => 'Сериал';

  @override
  String get shufflePickEither => 'И двете';

  @override
  String get shufflePickAnythingGoes => 'Без предпочитания';

  @override
  String get shufflePickMovieOrShow => 'Филм или сериал';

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
      other: '$countString сериала',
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
      other: '$countString заглавия',
      one: '$countString заглавие',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Коя библиотека?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Показани са само библиотеките с филми.';

  @override
  String get shufflePickLibrarySubShows =>
      'Показани са само библиотеките със сериали.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Показани са само библиотеките с филми или сериали.';

  @override
  String get shufflePickAllLibraries => 'Всички библиотеки';

  @override
  String get shufflePickGenreTitle => 'Предпочитате ли конкретен жанр?';

  @override
  String get shufflePickGenreSub =>
      'Изберете жанр или оставете без ограничение.';

  @override
  String get shufflePickAnyGenre => 'Всеки жанр';

  @override
  String get shufflePickTimeTitle => 'С колко време разполагате?';

  @override
  String get shufflePickTimeSub =>
      'Ще подберем само подходящи по дължина филми.';

  @override
  String get shufflePickTimeShort => 'Под 90 минути';

  @override
  String get shufflePickTimeShortHint => 'Нещо кратко';

  @override
  String get shufflePickTimeNormal => 'Около 2 часа';

  @override
  String get shufflePickTimeNormalHint => 'Обичайна киновечер';

  @override
  String get shufflePickTimeLong => 'Епичен филм';

  @override
  String get shufflePickTimeLongHint => 'Дългите са добре дошли';

  @override
  String get shufflePickDoesntMatter => 'Без значение';

  @override
  String get shufflePickAnyLength => 'Всякаква дължина';

  @override
  String get shufflePickSeenTitle => 'Гледали ли сте го вече?';

  @override
  String get shufflePickSeenSub =>
      'Придържайте се към нови заглавия или се върнете към нещо любимо.';

  @override
  String get shufflePickSomethingNew => 'Нещо ново';

  @override
  String get shufflePickSomethingNewHint => 'Още не е гледано';

  @override
  String get shufflePickRewatch => 'Повторно гледане';

  @override
  String get shufflePickRewatchHint => 'Любимо заглавие';

  @override
  String get shufflePickSeenOrNot => 'Гледано или не';

  @override
  String get shufflePickProgressTitle => 'Нещо ново или да продължите?';

  @override
  String get shufflePickProgressSub =>
      'Започнете нов сериал или продължете вече започнат.';

  @override
  String get shufflePickStartNew => 'Започнете нещо ново';

  @override
  String get shufflePickStartNewHint => 'Сериали, които не сте започвали';

  @override
  String get shufflePickKeepWatching => 'Продължете гледането';

  @override
  String get shufflePickKeepWatchingHint =>
      'Продължете оттам, докъдето сте стигнали';

  @override
  String get shufflePickNewOrStarted => 'Ново или започнато';

  @override
  String get shufflePickSurprise => 'Изненадайте ме';

  @override
  String get shufflePickPicked => 'ИЗБРАНО ЗА ВАС';

  @override
  String get shufflePickClosest => 'НАЙ-БЛИЗКО СЪВПАДЕНИЕ';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Нищо не съвпадна с всички отговори, затова този избор игнорира отговорите ви за $answers.',
      one:
          'Нищо не съвпадна с всички отговори, затова този избор игнорира отговора ви за $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'гледано или не';

  @override
  String get shufflePickRelaxProgress => 'ново или започнато';

  @override
  String get shufflePickRelaxTime => 'време';

  @override
  String get shufflePickRelaxGenre => 'жанр';

  @override
  String get shufflePickRelaxLibrary => 'библиотека';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first и $second';
  }

  @override
  String get shufflePickMoreInfo => 'Повече информация';

  @override
  String get shufflePickNotThisOne => 'Не това';

  @override
  String get shufflePickShuffleAgain => 'Ново разбъркване';

  @override
  String get shufflePickStartOver => 'Отначало';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Избор $current от $totalString съвпадения',
      one: 'Избор $current от $totalString съвпадение',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'СЪЩО ПОДХОДЯЩИ';

  @override
  String get shufflePickInProgress => 'Започнато';

  @override
  String get shufflePickNothing => 'Няма от какво да изберем';

  @override
  String get shufflePickLoadFailed => 'Неуспешно зареждане от сървъра.';

  @override
  String get subtitleSyncTitle => 'Синхронизиране с аудиото';

  @override
  String get subtitleSyncAction => 'Синхронизиране';

  @override
  String get subtitleSyncReset => 'Нулиране на синхронизацията';

  @override
  String get subtitleSyncOriginalTiming => 'Оригинална синхронизация';

  @override
  String get subtitleSyncHint =>
      'Сървърът анализира аудиото и измества субтитрите така, че да съвпаднат. При дълго видео това може да отнеме няколко минути.';

  @override
  String get subtitleSyncQueued => 'Изчакване на сървъра';

  @override
  String get subtitleSyncAnalyzing => 'Прослушване на аудиото';

  @override
  String get subtitleSyncMatching => 'Напасване на субтитрите';

  @override
  String get subtitleSyncAlreadySynced => 'Субтитрите вече съвпадат с аудиото.';

  @override
  String get subtitleSyncNoMatch =>
      'Тези субтитри не съвпадат с аудиото. Вероятно са за друго издание.';

  @override
  String get subtitleSyncNoAudio =>
      'Сървърът не може да прочете аудиото на това видео.';

  @override
  String get subtitleSyncUnavailable =>
      'Сървърът не може да синхронизира субтитрите в момента. Опитайте отново по-късно.';

  @override
  String get subtitleSyncChanged =>
      'Субтитрите бяха променени по време на синхронизирането. Опитайте отново.';

  @override
  String get subtitleSyncFailed =>
      'Субтитрите не можаха да бъдат синхронизирани.';

  @override
  String get subtitleSyncResetDone =>
      'Оригиналната синхронизация е възстановена.';

  @override
  String get subtitleSyncError =>
      'Няма връзка със синхронизацията на субтитри на сървъра.';

  @override
  String get subtitleSyncForbidden =>
      'Този акаунт не може да синхронизира субтитри.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Синхронизирани ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Сървърът все още синхронизира. Новата синхронизация ще бъде приложена при следващото зареждане на субтитрите.';

  @override
  String get favoriteMoviesRow => 'Любими филми';

  @override
  String get favoriteSeriesRow => 'Любими сериали';

  @override
  String get favoriteEpisodesRow => 'Любими епизоди';

  @override
  String get favoritePeopleRow => 'Любими хора';

  @override
  String get favoriteArtistsRow => 'Любими изпълнители';

  @override
  String get favoriteMusicVideosRow => 'Любими музикални видеоклипове';

  @override
  String get favoriteAlbumsRow => 'Любими албуми';

  @override
  String get favoriteSongsRow => 'Любими песни';

  @override
  String get imdbListsTitle => 'Списъци в IMDb';

  @override
  String get imdbListsSubtitle => 'Сортирайте редовете с класации от IMDb.';

  @override
  String get tmdbListsTitle => 'Списъци от TMDB';

  @override
  String get tmdbListsSubtitle => 'Сортирайте редовете с класации от TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'За да използвате тази функция, в настройките на Moonbase трябва да е конфигуриран API ключ за TMDB.';

  @override
  String get seerrRowsTitle => 'Редове от Seerr';

  @override
  String get seerrRowsSubtitle =>
      'Настройване на редовете за откриване от Seerr.';

  @override
  String get customRowsTitle => 'Персонализирани редове';

  @override
  String get customRowsSubtitle =>
      'ЗА НАПРЕДНАЛИ: Настройте персонализирани редове на началния екран от различни източници.';

  @override
  String get mediaTypeBadgesTitle => 'Значки за тип медия';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Показване на етикети ФИЛМ / СЕРИАЛ върху картите от външните редове на началния екран';

  @override
  String get refreshCustomRowsTitle =>
      'Опресняване на персонализираните редове';

  @override
  String get refreshCustomRowsSubtitle =>
      'Принудително пълно актуализиране на кешовете за персонализираните редове.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'Опресняване на персонализираните редове';

  @override
  String get refreshCustomRowsProgressBody =>
      'Опресняване на персонализираните редове и актуализиране на кешовете им...';

  @override
  String get refreshCustomRowsDone => 'Персонализираните редове са опреснени.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Неуспешно опресняване на персонализираните редове: $detail';
  }

  @override
  String get rewatchRowTitle => 'Повторно гледане';

  @override
  String get displayRewatchRow => 'Показване на реда „Повторно гледане“';

  @override
  String get displayRewatchRowSubtitle =>
      'Показване на реда „За повторно гледане“ в секциите на „Начало“.';

  @override
  String get rewatchSortDescription =>
      'Изберете начин за сортиране на завършените елементи';

  @override
  String get rewatchSortRecentlyWatched => 'Наскоро изгледани';

  @override
  String get rewatchSortRandom => 'Случайни';

  @override
  String get rewatchIncludeMovies => 'Включване на филми';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Показване на изгледани филми в реда за повторно гледане';

  @override
  String get rewatchIncludeShows => 'Включване на сериали';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Показване на изгледани сериали в реда за повторно гледане';

  @override
  String get rewatchIncludeCollections => 'Включване на колекции';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Показване на изгледани колекции в реда за повторно гледане';

  @override
  String get homeRowKindCollections => 'Ред с колекции';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Ред с колекции от $server';
  }

  @override
  String get homeRowKindGenres => 'Ред с жанрове';

  @override
  String get homeRowKindPlaylists => 'Ред с плейлисти';

  @override
  String get homeRowKindAudio => 'Ред с аудиосъдържание';

  @override
  String get stillWatchingPromptDescription =>
      'Запитване за продължаване на гледането след X поредни епизода.';

  @override
  String get audioRedetectTitle =>
      'Повторно разпознаване и прилагане на препоръчаното';

  @override
  String get audioRedetectSubtitle =>
      'Повторно разпознаване на аудио и възстановяване на препоръчаните настройки.';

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
