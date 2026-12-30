// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Филлер';

  @override
  String get animeMarkerMixed => 'Смешанный';

  @override
  String get animeMarkerAnimeCanon => 'Аниме-канон';

  @override
  String get animeMarkerMangaCanon => 'Манга-канон';

  @override
  String get animeMarkerSubbed => 'Субтитры';

  @override
  String get animeMarkerDubbed => 'Озвучка';

  @override
  String get animeMarkerSubbedAndDubbed => 'Субтитры / Озвучка';

  @override
  String get animeMarkerSubbedShort => 'Суб.';

  @override
  String get animeMarkerDubbedShort => 'Озв.';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Суб./Озв.';

  @override
  String get animeMarkerPending => 'Ожидается';

  @override
  String get animeMarkerRecap => 'Рекап';

  @override
  String get interfaceLanguage => 'Язык интерфейса';

  @override
  String get systemLanguageDefault => 'Как в системе';

  @override
  String get signIn => 'Войти';

  @override
  String get signingIn => 'Вход...';

  @override
  String get empty => 'Пусто';

  @override
  String connectingToServer(String serverName) {
    return 'Подключение к $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Пароль';

  @override
  String get username => 'Имя пользователя';

  @override
  String get email => 'Электронная почта';

  @override
  String get quickConnectInstruction =>
      'Введите этот код в веб-интерфейсе вашего сервера:';

  @override
  String get quickConnectScanHint =>
      'Или отсканируйте код телефоном, на котором уже выполнен вход на сервер';

  @override
  String get quickConnectTapOrScanHint =>
      'Нажмите, чтобы подтвердить в браузере, или отсканируйте другим устройством';

  @override
  String get timesUpTitle => 'Время вышло';

  @override
  String get timesUpMessage => 'Эта учётная запись сейчас недоступна.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Учётная запись пользователя $name сейчас недоступна.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Снова доступно через $minutes минуты',
      many: 'Снова доступно через $minutes минут',
      few: 'Снова доступно через $minutes минуты',
      one: 'Снова доступно через $minutes минуту',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Доступ откроется снова сегодня в $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Доступ откроется снова завтра в $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Доступ откроется снова ($day) в $time.';
  }

  @override
  String get waitingForAuthorization => 'Ожидание авторизации...';

  @override
  String get back => 'Назад';

  @override
  String get serverUnavailable => 'Сервер недоступен';

  @override
  String get loginFailed => 'Ошибка входа';

  @override
  String get loginForbidden =>
      'Сейчас вход в эту учётную запись невозможен: возможно, действует ограничение по расписанию, аккаунт заблокирован или отключён. Повторите попытку позже или обратитесь к администратору.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Quick Connect недоступен: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Quick Connect недоступен ($status): $detail';
  }

  @override
  String get whosWatching => 'Кто смотрит?';

  @override
  String get signedInOnThisDevice => 'Вход выполнен на этом устройстве';

  @override
  String get pinRequired => 'Требуется PIN-код';

  @override
  String get passwordRequired => 'Требуется пароль';

  @override
  String continueAsUser(String name) {
    return 'Продолжить как $name';
  }

  @override
  String switchToUser(String name) {
    return 'Переключиться на $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Вы вошли как $user на сервере $server';
  }

  @override
  String get accountActive => 'Активен';

  @override
  String get profilePictureChange => 'Изменить фото';

  @override
  String get profilePictureRemove => 'Удалить фото';

  @override
  String get profilePictureEditHint => 'Изменить фото профиля';

  @override
  String profilePictureUnsupported(String server) {
    return 'Это изображение нельзя использовать как фото профиля на сервере $server';
  }

  @override
  String get profilePictureFailed => 'Не удалось обновить фото профиля';

  @override
  String get avatarPickerTitle => 'Выбрать аватар';

  @override
  String get avatarPickerSubtitle =>
      'Это изображение станет фото вашего профиля на этом сервере.';

  @override
  String get avatarPickerPeople => 'Люди';

  @override
  String get avatarPickerAnimals => 'Животные';

  @override
  String get avatarPickerUse => 'Использовать этот аватар';

  @override
  String get avatarPickerUpdated => 'Изображение профиля обновлено';

  @override
  String get avatarPickerUploadPhoto => 'Загрузить фото';

  @override
  String get avatarPickerNow => 'Сейчас';

  @override
  String get avatarPickerNew => 'Новый';

  @override
  String get avatarPickerYourPicture => 'Текущее изображение';

  @override
  String get avatarPickerKeepCurrent => 'Оставить текущее изображение';

  @override
  String get addUser => 'Добавить пользователя';

  @override
  String get selectServer => 'Выбрать сервер';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin версии $version';
  }

  @override
  String get savedServers => 'Сохранённые серверы';

  @override
  String get discoveredServers => 'Обнаруженные серверы';

  @override
  String get noneFound => 'Ничего не найдено';

  @override
  String get unableToConnectToServer => 'Не удалось подключиться к серверу';

  @override
  String get addServer => 'Добавить сервер';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'Удалить сервер';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Удалить «$serverName» из списка серверов?';
  }

  @override
  String get cancel => 'Отмена';

  @override
  String get remove => 'Удалить';

  @override
  String get connectToServer => 'Подключиться к серверу';

  @override
  String get serverAddress => 'Адрес сервера';

  @override
  String get serverAddressHint => 'https://ваш-сервер.example.com';

  @override
  String get connect => 'Подключиться';

  @override
  String get secureStorageUnavailable => 'Безопасное хранилище недоступно';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin не удалось получить доступ к системной связке ключей. Вход возможен, но безопасное хранение токенов будет недоступно до разблокировки связки ключей.';

  @override
  String get ok => 'ОК';

  @override
  String get settingsAppearanceTheme => 'Тема приложения';

  @override
  String get detailScreenStyle => 'Стиль экрана сведений';

  @override
  String get detailScreenStyleSubtitle =>
      '«Классический» — исходная центрированная компоновка Moonfin. «Современный» — адаптивная кинематографичная компоновка.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Используется для музыки, книг и плейлистов, пока включён макет темы «$themeName»';
  }

  @override
  String get detailScreenStyleMoonfin => 'Классический';

  @override
  String get detailScreenStyleModern => 'Современный';

  @override
  String get detailScreenStyleSpotlight => 'Spotlight';

  @override
  String get spotlightMoreActions => 'Другие действия';

  @override
  String get spotlightCastCrewStudios => 'Актёры, съёмочная группа и студии';

  @override
  String get spotlightChaptersExtras => 'Главы и дополнения';

  @override
  String get spotlightFileDetails => 'Сведения о файле';

  @override
  String get spotlightSimilarRecommendations => 'Похожее и рекомендации';

  @override
  String get spotlightSeasonsEpisodes => 'Сезоны и эпизоды';

  @override
  String get spotlightMoreEpisodes => 'Другие эпизоды';

  @override
  String get spotlightFilmography => 'Фильмография';

  @override
  String get spotlightCollectionsCard => 'Коллекции';

  @override
  String get spotlightPlaylistOrder => 'Порядок в плейлисте';

  @override
  String get spotlightMoviesAndShows => 'Фильмы и сериалы';

  @override
  String get spotlightSimilarSeerr => 'Похожее (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Рекомендации (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персоны',
      many: '$count персон',
      few: '$count персоны',
      one: '1 персона',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count факта',
      many: '$count фактов',
      few: '$count факта',
      one: '1 факт',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тега',
      many: '$count тегов',
      few: '$count тега',
      one: '1 тег',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count студии',
      many: '$count студий',
      few: '$count студии',
      one: '1 студия',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count главы',
      many: '$count глав',
      few: '$count главы',
      one: '1 глава',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дополнения',
      many: '$count дополнений',
      few: '$count дополнения',
      one: '1 дополнение',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сезона',
      many: '$count сезонов',
      few: '$count сезона',
      one: '1 сезон',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эпизода',
      many: '$count эпизодов',
      few: '$count эпизода',
      one: '1 эпизод',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фильма',
      many: '$count фильмов',
      few: '$count фильма',
      one: '1 фильм',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сериала',
      many: '$count сериалов',
      few: '$count сериала',
      one: '1 сериал',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трека',
      many: '$count треков',
      few: '$count трека',
      one: '1 трек',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '1 элемент',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count альбома',
      many: '$count альбомов',
      few: '$count альбома',
      one: '1 альбом',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count коллекции',
      many: '$count коллекций',
      few: '$count коллекции',
      one: '1 коллекция',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count названия',
      many: '$count названий',
      few: '$count названия',
      one: '1 название',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Минималистичный';

  @override
  String get detailScreenStyleStage => 'Сцена';

  @override
  String get detailScreenStylePremiere => 'Премьера';

  @override
  String get detailScreenStyleQuickLook => 'Быстрый просмотр';

  @override
  String get detailScreenStyleFrost => 'Иней';

  @override
  String get detailScreenStyleMarquee => 'Афиша';

  @override
  String get quickLookOpenFullPage => 'Открыть полную страницу';

  @override
  String get quickLookBackToClose => 'Назад — закрыть';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played из $total';
  }

  @override
  String get expandedTabs => 'Раскрывать вкладки автоматически';

  @override
  String get expandedTabsSubtitle =>
      'Сразу показывать содержимое вкладки при её выборе. Отключите, чтобы разворачивать вкладки вручную.';

  @override
  String get showTechnicalDetails => 'Показывать технические сведения?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Отображать кодек, разрешение и параметры потока в строке сведений';

  @override
  String get detailShowFullDate => 'Показывать полную дату';

  @override
  String get detailShowFullDateSubtitle =>
      'Отображать полную дату выхода или эфира на странице сведений вместо одного лишь года';

  @override
  String get recommendationSystem => 'Система рекомендаций';

  @override
  String get recommendationSystemSubtitle =>
      'Использовать алгоритм локальной библиотеки «Moonfin рекомендует» или онлайн-рекомендации TMDb (требуется интеграция с Seerr).';

  @override
  String get recommendationSystemMoonfin => 'Moonfin рекомендует';

  @override
  String get recommendationSystemJellyfin => 'Рекомендации сервера';

  @override
  String get recommendationSystemTmdb => 'Схожесть TMDb';

  @override
  String get recommendationSystemHybrid => 'Гибридный';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Учитывать возрастной рейтинг?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Ограничивать подборку «Moonfin рекомендует» возрастным рейтингом открытого контента';

  @override
  String get interfaceStyle => 'Стиль интерфейса';

  @override
  String get interfaceStyleSubtitle =>
      '«Автоматически» подстраивается под вашу платформу. Выберите Apple или Material, чтобы задать стиль принудительно.';

  @override
  String get appIcon => 'Иконка приложения';

  @override
  String get appIconClassic => 'Классический';

  @override
  String get appIconDeepSea => 'Глубокое море';

  @override
  String get appIconPearl => 'Жемчуг';

  @override
  String get appIconAurora => 'Северное сияние';

  @override
  String get appIconDusk => 'Сумерки';

  @override
  String get appIconEmber => 'Угли';

  @override
  String get appIconLagoon => 'Лагуна';

  @override
  String get appIconGilded => 'Позолота';

  @override
  String get appIconNeon => 'Неон';

  @override
  String get appIconGraphite => 'Графит';

  @override
  String get appIconBlossom => 'Цветение';

  @override
  String get appIconStarlight => 'Звёздный свет';

  @override
  String get appIconAndroidCloses =>
      'Moonfin закроется, чтобы сменить значок. Откройте его снова, нажав на новый значок.';

  @override
  String get interfaceStyleAutomatic => 'Автоматически';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Макет интерфейса';

  @override
  String get interfaceLayoutSubtitle =>
      'Принудительно выбрать тип интерфейса, если устройство определилось неверно. Перезапустите Moonfin для применения.';

  @override
  String get interfaceLayoutAutomatic => 'Автоматически';

  @override
  String get interfaceLayoutTv => 'ТВ';

  @override
  String get interfaceLayoutDesktop => 'Компьютер';

  @override
  String get interfaceLayoutPhone => 'Телефон';

  @override
  String get glassQuality => 'Качество эффекта стекла';

  @override
  String get oledMode => 'Режим OLED';

  @override
  String get oledModeSubtitle =>
      'Делает чёрный цвет максимально глубоким, а обложки — более насыщенными. Оптимально для OLED-экранов.';

  @override
  String get oledModeSubtle => 'Мягкий';

  @override
  String get oledModeVivid => 'Максимальный';

  @override
  String get glassQualitySubtitle =>
      '«Авто» подбирает оптимальный режим для устройства. «Полное» включает настоящее размытие фона, «Упрощённое» использует облегчённый эффект без нагрузки на GPU.';

  @override
  String get glassQualityAuto => 'Авто';

  @override
  String get glassQualityFull => 'Полное';

  @override
  String get glassQualityReduced => 'Упрощённое';

  @override
  String get performanceMode => 'Производительность';

  @override
  String get performanceModeSubtitle =>
      '«Авто» оценивает возможности устройства и экономит ресурсы на слабом железе: кэширует меньше обложек и показывает статичные постеры вместо трейлеров. Применяется после перезапуска.';

  @override
  String get performanceModeAuto => 'Авто';

  @override
  String get performanceModeStandard => 'Стандартный';

  @override
  String get performanceModeReduced => 'Облегчённый';

  @override
  String get rendererMode => 'Графический рендерер';

  @override
  String get rendererModeSubtitle =>
      '«Авто» использует Impeller на совместимых приставках и Skia на остальных. Выберите Skia при артефактах изображения или видео. Применяется после перезапуска.';

  @override
  String get rendererModeAuto => 'Авто';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Отключено, так как выбран облегчённый режим производительности';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Переключайтесь между темами Moonfin и Neon Pulse без перезапуска приложения.';

  @override
  String get customThemeTitle => 'Своя тема';

  @override
  String get customThemeSubtitle =>
      'Темы оформления меняют внешний вид всего приложения Moonfin. Выберите подходящий стиль.';

  @override
  String get keyboardStyle => 'Стиль клавиатуры';

  @override
  String get keyboardStyleDescription =>
      '«Системная» использует стандартную клавиатуру устройства. «Классическая» — исходная клавиатура Moonfin. «Стекло» — полупрозрачная панель с крупными клавишами. «Нижняя панель» занимает нижнюю часть экрана и показывает вводимый текст над клавишами.';

  @override
  String get keyboardStyleNative => 'Системная';

  @override
  String get keyboardStyleClassic => 'Классический';

  @override
  String get keyboardStyleGlass => 'Стекло';

  @override
  String get keyboardStyleDocked => 'Нижняя панель';

  @override
  String get keyboardSpace => 'пробел';

  @override
  String get keyboardHoldForAccents => 'удерживайте для диакритики';

  @override
  String get keyboardClose => 'закрыть';

  @override
  String get controller => 'Геймпад';

  @override
  String get gamepadNavigation => 'Управление геймпадом';

  @override
  String get gamepadNavigationDescription =>
      'Позволить подключённому геймпаду перемещать фокус и выбирать элементы';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Фирменный стиль Moonfin, который вам полюбился';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Оформление в стиле синтвейв с пурпурным свечением, бирюзовыми акцентами и выраженным контрастом.';

  @override
  String get themeGlass => 'Стекло';

  @override
  String get themeGlassSubtitle =>
      'Оформление в стиле жидкого стекла: плавающий градиентный фон, матовые панели и синий акцент Apple';

  @override
  String get theme8BitHero => '8-битный герой';

  @override
  String get theme8BitHeroSubtitle =>
      'Ретро-стиль пиксель-арта: контрастная палитра, блочные рамки, резкие тени и пиксельный шрифт';

  @override
  String get embyConnectSignInSubtitle =>
      'Войдите в свою учётную запись Emby Connect.';

  @override
  String get emailOrUsername => 'Электронная почта или имя пользователя';

  @override
  String get selectAServer => 'Выберите сервер';

  @override
  String get tryAgain => 'Повторить попытку';

  @override
  String get noLinkedServers =>
      'К этой учётной записи Emby Connect не привязано ни одного сервера.';

  @override
  String get invalidEmbyConnectCredentials =>
      'Неверные учётные данные Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Неверное имя пользователя или пароль Emby Connect.';

  @override
  String get embyConnectExchangeNotSupported =>
      'Сервер не поддерживает авторизацию через Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Ошибка сети при подключении к Emby Connect или выбранному серверу';

  @override
  String get signInWithPlex => 'Войти через Plex';

  @override
  String get plexLinkInstructions =>
      'Откройте plex.tv/link на любом устройстве и введите этот код';

  @override
  String get plexOpenLink => 'Открыть plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Ожидание подтверждения кода...';

  @override
  String get plexSignInWithPassword => 'Войти по паролю';

  @override
  String get plexVerificationCode => 'Код подтверждения';

  @override
  String get plexNoServers => 'На этой учётной записи не найдено серверов Plex';

  @override
  String get loadingLinkedServers => 'Загрузка связанных серверов...';

  @override
  String get connectingToServerEllipsis => 'Подключение к серверу...';

  @override
  String get noReachableAddress => 'Нет доступного адреса';

  @override
  String get invalidServerExchangeResponse =>
      'Некорректный ответ сервера при обмене данными авторизации';

  @override
  String unableToConnectTo(String target) {
    return 'Не удалось подключиться к $target';
  }

  @override
  String get exitApp => 'Выйти из Moonfin?';

  @override
  String get exitAppConfirmation => 'Вы уверены, что хотите выйти?';

  @override
  String get exit => 'Выйти';

  @override
  String get gameMenu => 'Меню';

  @override
  String get gamePaused => 'Пауза';

  @override
  String get gameSaveState => 'Сохранить состояние';

  @override
  String get games => 'Игры';

  @override
  String get gameLoadState => 'Загрузить состояние';

  @override
  String get gameFastForward => 'Ускорение';

  @override
  String get gameOrientation => 'Ориентация экрана в игре';

  @override
  String get gameOrientationSubtitle => 'Положение экрана во время запуска игр';

  @override
  String get landscape => 'Альбомная';

  @override
  String get portrait => 'Портретная';

  @override
  String get gameEmulatorSettings => 'Настройки эмулятора';

  @override
  String get gameNoCoreOptions => 'У этого ядра нет настраиваемых параметров.';

  @override
  String get gameHoldToOpenMenu => 'Удерживайте, чтобы открыть меню';

  @override
  String get gameKeepPlaying => 'Продолжить игру';

  @override
  String get gameSaveAndExit => 'Сохранить и выйти';

  @override
  String get gameExitGame => 'Выйти из игры';

  @override
  String get gameSavingBeforeExit => 'Сохранение…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Не удалось сохранить состояние. Игра продолжается.';

  @override
  String get gamePlaybackUnsupported =>
      'Запуск игр пока не поддерживается на этом устройстве.';

  @override
  String get noHomeRowsLoaded =>
      'Не удалось загрузить ни одного ряда на главной странице.';

  @override
  String get noHomeRowsHint =>
      'Попробуйте обновить экран или уменьшить количество активных разделов на главной.';

  @override
  String get retryHomeRows => 'Повторить загрузку рядов';

  @override
  String get guide => 'Телепрограмма';

  @override
  String get recordings => 'Записи';

  @override
  String get schedule => 'Расписание';

  @override
  String get series => 'Сериалы';

  @override
  String get noItemsFound => 'Ничего не найдено';

  @override
  String get home => 'Главная';

  @override
  String get browseAll => 'Показать все';

  @override
  String get genres => 'Жанры';

  @override
  String get collectionPlaceholder => 'Здесь появятся элементы коллекции';

  @override
  String get browseByLetter => 'По алфавиту';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Здесь появится список по алфавиту';

  @override
  String get suggestions => 'Рекомендации';

  @override
  String get suggestionsPlaceholder => 'Здесь появятся рекомендации.';

  @override
  String get failedToLoadLibraries => 'Не удалось загрузить библиотеки';

  @override
  String get noLibrariesFound => 'Библиотеки не найдены';

  @override
  String get library => 'Библиотека';

  @override
  String get displaySettings => 'Настройки отображения';

  @override
  String get allGenres => 'Все жанры';

  @override
  String get noGenresFound => 'Жанры не найдены';

  @override
  String failedToLoadFolderError(String error) {
    return 'Не удалось загрузить папку: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Эта папка пуста';

  @override
  String itemCountLabel(int count) {
    return 'Элементов: $count';
  }

  @override
  String get failedToLoadFavorites => 'Не удалось загрузить избранное';

  @override
  String get retry => 'Повторить';

  @override
  String get noFavoritesYet => 'В избранном пока пусто';

  @override
  String get favorites => 'Избранное';

  @override
  String totalCountItems(int count) {
    return 'Элементов: $count';
  }

  @override
  String get continuing => 'Выходит';

  @override
  String get ended => 'Завершён';

  @override
  String get seriesStatusUnreleased => 'Ещё не вышло';

  @override
  String get sortAndFilter => 'Сортировка и фильтры';

  @override
  String get type => 'Тип';

  @override
  String get sortBy => 'Сортировать по';

  @override
  String get display => 'Отображение';

  @override
  String get imageType => 'Тип изображения';

  @override
  String get posterSize => 'Размер постера';

  @override
  String get small => 'Маленький';

  @override
  String get medium => 'Средний';

  @override
  String get large => 'Большой';

  @override
  String get extraLarge => 'Очень большой';

  @override
  String get uiScaleGrandparents => 'Крупный (для старшего поколения)';

  @override
  String get uiScaleGreatGrandparents => 'Максимальный (сверхкрупный)';

  @override
  String get scrollDirection => 'Направление прокрутки';

  @override
  String get scrollDirectionVertical => 'Вертикально';

  @override
  String get scrollDirectionHorizontal => 'Горизонтально';

  @override
  String libraryGenresTitle(String name) {
    return '$name — жанры';
  }

  @override
  String get views => 'Разделы';

  @override
  String get albums => 'Альбомы';

  @override
  String get albumArtists => 'Исполнители альбомов';

  @override
  String get artists => 'Исполнители';

  @override
  String get bookmarks => 'Закладки';

  @override
  String get noSavedBookmarks =>
      'Для этого издания пока нет сохранённых закладок.';

  @override
  String get openBook => 'Открыть книгу';

  @override
  String get chapter => 'Глава';

  @override
  String get page => 'Страница';

  @override
  String get bookmark => 'Закладка';

  @override
  String get justNow => 'Только что';

  @override
  String minutesAgo(int count) {
    return '$count мин назад';
  }

  @override
  String hoursAgo(int count) {
    return '$count ч назад';
  }

  @override
  String daysAgo(int count) {
    return '$count дн. назад';
  }

  @override
  String get discoverySubjects => 'Темы подборок';

  @override
  String get apply => 'Применить';

  @override
  String get openLink => 'Открыть ссылку';

  @override
  String get scanWithYourPhone => 'Отсканируйте телефоном';

  @override
  String get audiobookGenres => 'Жанры аудиокниг';

  @override
  String get scrollLeft => 'Прокрутить влево';

  @override
  String get scrollRight => 'Прокрутить вправо';

  @override
  String get scrollToTop => 'Наверх';

  @override
  String get couldNotLoadGenre => 'Сейчас не удалось загрузить этот жанр.';

  @override
  String get continueReading => 'Продолжить чтение';

  @override
  String get savedHighlights => 'Сохранённые закладки';

  @override
  String get continueListening => 'Продолжить прослушивание';

  @override
  String get listen => 'Слушать';

  @override
  String get resume => 'Продолжить';

  @override
  String get failedToLoadLibrary => 'Не удалось загрузить библиотеку';

  @override
  String get popularNow => 'Популярно сейчас';

  @override
  String get savedForLater => 'Отложено на потом';

  @override
  String get topListens => 'Популярные аудиокниги';

  @override
  String get unreadDiscoveries => 'Непрочитанные новинки';

  @override
  String get pickUpAgain => 'Вернуться к чтению';

  @override
  String get bookHighlightsDescription =>
      'Ваши книги с закладками, избранным или прогрессом чтения.';

  @override
  String get handPickedFromLibrary => 'Подобрано из вашей библиотеки.';

  @override
  String get handPickedFromListeningQueue =>
      'Подобрано из вашей очереди прослушивания.';

  @override
  String get booksWithHighlights =>
      'Книги с закладками, избранным или прогрессом чтения.';

  @override
  String get jumpBackNarration =>
      'Продолжите прослушивание с того места, где остановились.';

  @override
  String get unreadBooksReady => 'Непрочитанные книги для свободного вечера.';

  @override
  String get quickAccessFavorites =>
      'Быстрый доступ к книгам, к которым вы часто возвращаетесь.';

  @override
  String get searchAudiobooks => 'Поиск аудиокниг';

  @override
  String get searchYourLibrary => 'Поиск по библиотеке';

  @override
  String get pickUpStory => 'Продолжите с того места, где остановились';

  @override
  String get savedPlacesChapters =>
      'Ваши сохранённые места и недочитанные главы';

  @override
  String authorsCount(int count) {
    return 'Авторов: $count';
  }

  @override
  String genresCount(int count) {
    return 'Жанров: $count';
  }

  @override
  String percentCompleted(int percent) {
    return 'Завершено: $percent%';
  }

  @override
  String get readyWhenYouAre => 'Всё готово к началу';

  @override
  String get details => 'Подробнее';

  @override
  String get listeningRoom => 'Аудиозал';

  @override
  String get bookmarksAndProgress => 'Закладки и прогресс';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'Библиотека из $count изданий, готовая к чтению.';
  }

  @override
  String get titles => 'Издания';

  @override
  String get allTitles => 'Все издания';

  @override
  String get authors => 'Авторы';

  @override
  String get browseByAuthor => 'По авторам';

  @override
  String get browseByGenre => 'По жанрам';

  @override
  String get discover => 'Обзор';

  @override
  String get noBookmarkedItems => 'В закладках пока ничего нет';

  @override
  String get nothingMatchesSection =>
      'В этом разделе пока ничего нет. Попробуйте другую вкладку или вернитесь после завершения синхронизации библиотеки.';

  @override
  String get audiobooks => 'Аудиокниги';

  @override
  String noLabelFound(String label) {
    return '$label: ничего не найдено';
  }

  @override
  String get folder => 'Папка';

  @override
  String get filters => 'Фильтры';

  @override
  String get readingStatus => 'Статус чтения';

  @override
  String get playedStatus => 'Статус просмотра';

  @override
  String get readStatus => 'Прочитано';

  @override
  String get watched => 'Просмотрено';

  @override
  String get unread => 'Не прочитано';

  @override
  String get unwatched => 'Не просмотрено';

  @override
  String get seriesStatus => 'Статус сериала';

  @override
  String get allLibraries => 'Все библиотеки';

  @override
  String get books => 'Книги';

  @override
  String get latestBooks => 'Новые книги';

  @override
  String get latestAudiobooks => 'Новые аудиокниги';

  @override
  String get latestComics => 'Новые комиксы';

  @override
  String get comics => 'Комиксы';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книги',
      many: '$count книг',
      few: '$count книги',
      one: '$count книга',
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
  String get noBooksFound => 'Книги этого автора не найдены.';

  @override
  String get noBooksFoundDescription =>
      'В этой библиотеке пока нет книг, аудиокниг или комиксов.';

  @override
  String bookPercentRead(int percent) {
    return 'Прочитано $percent%';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Осталось $time';
  }

  @override
  String get bookHeroRead => 'Читать';

  @override
  String get bookHeroListen => 'Слушать';

  @override
  String get author => 'Автор';

  @override
  String get unknownAuthor => 'Неизвестный автор';

  @override
  String get uncategorized => 'Без категории';

  @override
  String get overview => 'Описание';

  @override
  String get noLibrivoxDescription =>
      'LibriVox пока не добавил описание для этого издания.';

  @override
  String get readers => 'Чтецы';

  @override
  String get openLinks => 'Внешние ссылки';

  @override
  String get librivoxPage => 'Страница LibriVox';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'RSS-лента';

  @override
  String get downloadZip => 'Скачать ZIP';

  @override
  String sectionCountLabel(int count) {
    return 'Разделов: $count';
  }

  @override
  String firstPublished(int year) {
    return 'Первое издание: $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Для этого издания пока нет описания в Open Library.';

  @override
  String get subjects => 'Темы';

  @override
  String get all => 'Все';

  @override
  String booksCount(int count) {
    return 'Книг: $count';
  }

  @override
  String get couldNotLoadSubject => 'Сейчас не удалось загрузить эту подборку.';

  @override
  String get audiobookDetails => 'Об аудиокниге';

  @override
  String authorsCountTitle(int count) {
    return 'Авторов: $count';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аудиокниги',
      many: '$count аудиокниг',
      few: '$count аудиокниги',
      one: '$count аудиокнига',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Список треков';

  @override
  String get itemListPlaceholder => 'Здесь появится список элементов';

  @override
  String get failedToLoad => 'Не удалось загрузить';

  @override
  String get delete => 'Удалить';

  @override
  String get save => 'Сохранить';

  @override
  String get moreLikeThis => 'Похожее';

  @override
  String get castAndCrew => 'Актёры и съёмочная группа';

  @override
  String get collection => 'Коллекция';

  @override
  String get episodes => 'Эпизоды';

  @override
  String get nextUp => 'Далее';

  @override
  String get seasons => 'Сезоны';

  @override
  String get chapters => 'Главы';

  @override
  String get features => 'Дополнения';

  @override
  String get movies => 'Фильмы';

  @override
  String get musicVideos => 'Музыкальные клипы';

  @override
  String get other => 'Другое';

  @override
  String get discography => 'Дискография';

  @override
  String get similarArtists => 'Похожие исполнители';

  @override
  String get tableOfContents => 'Оглавление';

  @override
  String get tracklist => 'Треклист';

  @override
  String discNumber(int number) {
    return 'Диск $number';
  }

  @override
  String get biography => 'Биография';

  @override
  String get authorDetails => 'Об авторе';

  @override
  String get noOverviewAvailable => 'Для этого издания пока нет описания.';

  @override
  String get noBiographyAvailable => 'Биография этого автора отсутствует.';

  @override
  String get unableToLoadAuthorDetails =>
      'Сейчас не удалось загрузить сведения об авторе.';

  @override
  String published(int year) {
    return 'Издано в $year';
  }

  @override
  String get publicationDateUnknown => 'Дата публикации неизвестна';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сезона',
      many: '$count сезонов',
      few: '$count сезона',
      one: '$count сезон',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Закончится в $time';
  }

  @override
  String get items => 'Элементы';

  @override
  String get extras => 'Дополнения';

  @override
  String get additionalParts => 'Дополнительные части';

  @override
  String get behindTheScenes => 'За кадром';

  @override
  String get deletedScenes => 'Удалённые сцены';

  @override
  String get featurettes => 'Дополнительные материалы';

  @override
  String get interviews => 'Интервью';

  @override
  String get scenes => 'Сцены';

  @override
  String get shorts => 'Короткометражки';

  @override
  String get trailers => 'Трейлеры';

  @override
  String timeRemaining(String time) {
    return 'Осталось $time';
  }

  @override
  String endsIn(String time) {
    return 'Закончится через $time';
  }

  @override
  String get view => 'Просмотр';

  @override
  String get resumeReading => 'Продолжить чтение';

  @override
  String get read => 'Читать';

  @override
  String resumeFrom(String position) {
    return 'Продолжить с $position';
  }

  @override
  String get play => 'Воспроизвести';

  @override
  String get startOver => 'Начать сначала';

  @override
  String get restart => 'Начать сначала';

  @override
  String get readOffline => 'Читать офлайн';

  @override
  String get playOffline => 'Воспроизвести офлайн';

  @override
  String get audio => 'Звук';

  @override
  String get subtitles => 'Субтитры';

  @override
  String get version => 'Версия';

  @override
  String get cast => 'Транслировать';

  @override
  String get castMembers => 'Актёры';

  @override
  String get trailer => 'Трейлер';

  @override
  String get finished => 'Прочитано';

  @override
  String get favorited => 'В избранном';

  @override
  String get favorite => 'В избранное';

  @override
  String get playlist => 'Плейлист';

  @override
  String get downloaded => 'Скачано';

  @override
  String get finalizingDownload => 'Завершение…';

  @override
  String get queuedDownload => 'В очереди';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $count в очереди',
      many: 'Ещё $count в очереди',
      few: 'Ещё $count в очереди',
      one: 'Ещё 1 в очереди',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Скачать всё';

  @override
  String get download => 'Скачать';

  @override
  String get deleteDownloaded => 'Удалить скачанное';

  @override
  String get goToSeries => 'Перейти к сериалу';

  @override
  String get goToAlbum => 'Перейти к альбому';

  @override
  String get goToArtist => 'Перейти к исполнителю';

  @override
  String get goToAlbumOrArtist => 'Перейти к альбому или исполнителю';

  @override
  String get editMetadata => 'Изменить метаданные';

  @override
  String get less => 'Свернуть';

  @override
  String get more => 'Ещё';

  @override
  String get deleteItem => 'Удалить элемент';

  @override
  String get deletePlaylist => 'Удалить плейлист';

  @override
  String get deletePlaylistMessage => 'Удалить этот плейлист с сервера?';

  @override
  String get deleteItemMessage => 'Удалить этот элемент с сервера?';

  @override
  String get failedToDeletePlaylist => 'Не удалось удалить плейлист';

  @override
  String get failedToDeleteItem => 'Не удалось удалить элемент';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Не удалось удалить элемент: $error';
  }

  @override
  String get renamePlaylist => 'Переименовать плейлист';

  @override
  String get playlistName => 'Название плейлиста';

  @override
  String get deleteDownloadedAlbum => 'Удалить скачанный альбом';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Удалить скачанные треки альбома «$title»?';
  }

  @override
  String get downloadedTracksDeleted => 'Скачанные треки удалены.';

  @override
  String get downloadedTracksDeleteFailed =>
      'Не удалось удалить некоторые скачанные треки.';

  @override
  String get noTracksLoaded => 'Треки не загружены';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel: ничего не загружено';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Скачивание «$title» (элементов: $count)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Удалить «$name» с сервера? Это действие нельзя отменить.';
  }

  @override
  String get itemDeleted => 'Элемент удалён.';

  @override
  String get noPlayableTrailerFound =>
      'Подходящий трейлер для воспроизведения не найден.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Формат книги не поддерживается: .$extension';
  }

  @override
  String get audioTrack => 'Звуковая дорожка';

  @override
  String get noOtherAudioTracks => 'Других звуковых дорожек нет';

  @override
  String get subtitleTrack => 'Дорожка субтитров';

  @override
  String get none => 'Нет';

  @override
  String get downloadSubtitlesLabel => 'Скачать субтитры...';

  @override
  String get searchOpenSubtitlesPlugin => 'Поиск через плагин OpenSubtitles';

  @override
  String get downloadSubtitles => 'Скачать субтитры';

  @override
  String get searchingSubtitles => 'Поиск субтитров…';

  @override
  String get fetchingSubtitles => 'Загрузка субтитров';

  @override
  String get downloadingSubtitle => 'Скачивание субтитров…';

  @override
  String get selectedSubtitleInvalid => 'Выбранные субтитры некорректны.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Субтитры скачаны и выбраны: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Субтитры скачаны. Они появятся в списке после того, как Jellyfin обновит данные.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'В сети не найдено субтитров на языке: $language.';
  }

  @override
  String get selectVersion => 'Выберите версию';

  @override
  String versionNumber(int number) {
    return 'Версия $number';
  }

  @override
  String get downloadAllQuality => 'Скачать всё — качество';

  @override
  String get downloadQuality => 'Качество скачивания';

  @override
  String get downloadQualityHigh => 'Высокий';

  @override
  String get downloadQualityMedium => 'Средний';

  @override
  String get downloadQualityLow => 'Низкое';

  @override
  String get downloadQualityMobile => 'Мобильный';

  @override
  String get originalFileNoReencoding =>
      'Оригинальный файл без перекодирования';

  @override
  String get originalFilesNoReencoding =>
      'Оригинальные файлы без перекодирования';

  @override
  String get noEpisodesLoaded => 'Эпизоды не загружены';

  @override
  String get downloadScopeTitle => 'Что скачать';

  @override
  String get downloadAllEpisodes => 'Все эпизоды';

  @override
  String get downloadUnwatchedEpisodes => 'Все непросмотренные эпизоды';

  @override
  String get downloadAllMovies => 'Все фильмы';

  @override
  String get downloadUnwatchedMovies => 'Все непросмотренные фильмы';

  @override
  String get downloadAllItems => 'Все элементы';

  @override
  String get downloadUnwatchedItems => 'Все непросмотренные элементы';

  @override
  String get downloadScopeLoading => 'Загрузка списка элементов...';

  @override
  String get downloadScopeLoadFailed =>
      'Не удалось загрузить список элементов для скачивания';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size всего';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received из $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/с';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size всего';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return 'неизвестно: $count';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Скачивание $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Удалить скачанные файлы';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Удалить локальные файлы: $typeLabel?\n\nЭто освободит место на устройстве. При необходимости их можно скачать заново.';
  }

  @override
  String get downloadedFilesDeleted => 'Скачанные файлы удалены';

  @override
  String get failedToDeleteFiles => 'Не удалось удалить файлы';

  @override
  String get deleteFiles => 'Удалить файлы';

  @override
  String get director => 'РЕЖИССЁР';

  @override
  String get starring => 'В ГЛАВНЫХ РОЛЯХ';

  @override
  String get directors => 'РЕЖИССЁРЫ';

  @override
  String get writer => 'СЦЕНАРИСТ';

  @override
  String get writers => 'СЦЕНАРИСТЫ';

  @override
  String get episodeDirector => 'Режиссёр эпизода';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (режиссёр эпизода)';
  }

  @override
  String get episodeWriter => 'Сценарист эпизода';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (сценарист эпизода)';
  }

  @override
  String get guestStar => 'Приглашённая звезда';

  @override
  String guestStarWithRole(String role) {
    return '$role (приглашённая звезда)';
  }

  @override
  String get studio => 'СТУДИЯ';

  @override
  String studioMoreCount(int count) {
    return '+$count ещё';
  }

  @override
  String totalEpisodes(int count) {
    return 'Эпизодов: $count';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Эпизод $number';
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
      other: '$count трека',
      many: '$count треков',
      few: '$count трека',
      one: '$count трек',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count главы',
      many: '$count глав',
      few: '$count главы',
      one: '$count глава',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Дата рождения: $date';
  }

  @override
  String died(String date) {
    return 'Дата смерти: $date';
  }

  @override
  String age(int age) {
    return 'Возраст: $age';
  }

  @override
  String get showLess => 'Свернуть';

  @override
  String get readMore => 'Читать далее';

  @override
  String get shuffle => 'Перемешать';

  @override
  String get shuffleAll => 'Перемешать всё';

  @override
  String get shuffleAllMusic => 'Перемешать всю музыку';

  @override
  String get carSignInPrompt => 'Войдите в Moonfin на телефоне';

  @override
  String get carServerUnreachable => 'Сервер недоступен';

  @override
  String get carListenNow => 'Слушать сейчас';

  @override
  String get carRecentlyPlayed => 'Недавно прослушанное';

  @override
  String get carInstantMix => 'Быстрый микс';

  @override
  String downloadsCount(int count) {
    return 'Скачиваний: $count';
  }

  @override
  String get perfectMatch => 'Точное совпадение';

  @override
  String get aiTranslated => 'ИИ-перевод';

  @override
  String get machineTranslated => 'Машинный перевод';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate кадр/с';
  }

  @override
  String get mono => 'Моно';

  @override
  String get stereo => 'Стерео';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Для действия «$action» с внешними субтитрами пользователю требуются права на управление субтитрами в Jellyfin.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Элемент не найден на сервере для действия «$action» с внешними субтитрами.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Не удалось выполнить «$action» для внешних субтитров: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Не удалось выполнить «$action» для внешних субтитров (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Не удалось выполнить «$action» для внешних субтитров.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'все скачанные эпизоды «$name»';
  }

  @override
  String get deleteSeasonFiles => 'все скачанные эпизоды этого сезона';

  @override
  String get stillWatching => 'Вы ещё смотрите?';

  @override
  String get unableToLoadTrailerStream =>
      'Не удалось загрузить поток трейлера.';

  @override
  String get trailerTimedOut => 'Превышено время ожидания загрузки трейлера.';

  @override
  String get playbackFailedForTrailer =>
      'Не удалось воспроизвести этот трейлер.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Трансляция недоступна в автономном режиме.';

  @override
  String castActionFailed(String label, String error) {
    return 'Не удалось выполнить действие $label: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Не удалось изменить громкость трансляции: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Управление: $label';
  }

  @override
  String get deviceVolume => 'Громкость устройства';

  @override
  String get unavailable => 'Недоступно';

  @override
  String get pause => 'Пауза';

  @override
  String get syncPosition => 'Синхронизировать позицию';

  @override
  String stopCast(String label) {
    return 'Остановить $label';
  }

  @override
  String get playerQueue => 'Очередь воспроизведения';

  @override
  String get playerPreviousQueueItem => 'Предыдущий элемент очереди';

  @override
  String get playerNextQueueItem => 'Следующий элемент очереди';

  @override
  String get queueIsEmpty => 'Очередь пуста';

  @override
  String trackNumber(int number) {
    return 'Трек $number';
  }

  @override
  String get remotePlayback => 'Удалённое воспроизведение';

  @override
  String get castingToGoogleCast => 'Трансляция через Google Cast';

  @override
  String get castingViaAirPlay => 'Трансляция через AirPlay';

  @override
  String get castingViaDlna => 'Трансляция через DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds сек';
  }

  @override
  String get longPressToUnlock => 'Удерживайте для разблокировки';

  @override
  String get off => 'Выкл.';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Авто';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Мбит/с';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps Кбит/с';
  }

  @override
  String get audioDelay => 'Задержка звука';

  @override
  String delayMinusMs(int value) {
    return '-$value мс';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value мс';
  }

  @override
  String get subtitleDelay => 'Задержка субтитров';

  @override
  String get reset => 'Сбросить';

  @override
  String get unknown => 'Неизвестно';

  @override
  String get unknownSize => 'Неизвестный размер';

  @override
  String get unknownCodec => 'Неизвестный кодек';

  @override
  String get playbackInformation => 'Сведения о воспроизведении';

  @override
  String get showMpvStats => 'Показать статистику mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Скрыть статистику mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Показать статистику потока';

  @override
  String get hidePlaybackStats => 'Скрыть статистику потока';

  @override
  String get playbackStatsNetworkActivity => 'Сетевая активность';

  @override
  String get playbackStatsBufferHealth => 'Запас буфера';

  @override
  String get playbackStatsBufferMemory => 'Память буфера';

  @override
  String get playbackStatsRebuffers => 'Дозагрузки буфера';

  @override
  String get keyboardShortcutsTitle => 'Сочетания клавиш';

  @override
  String get keyboardShortcutsSubtitle =>
      'Горячие клавиши приложения, видеоплеера и читалки';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Нажмите ? или F1 во время воспроизведения видео, чтобы открыть эту подсказку, не выходя из плеера.';

  @override
  String get keyboardShortcutsSectionApp => 'Везде';

  @override
  String get keyboardShortcutsSectionAppScope => 'На любом экране';

  @override
  String get keyboardShortcutsSectionPlayer => 'Видеоплеер';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'При открытом, воспроизводимом или поставленном на паузу видео';

  @override
  String get keyboardShortcutsSectionReader => 'Читалка книг и комиксов';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'При чтении книги или комикса';

  @override
  String get keyNameArrowKeys => 'Клавиши со стрелками';

  @override
  String get keyNameSpace => 'Пробел';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Backspace';

  @override
  String get keyNameDelete => 'Удалить';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Домой';

  @override
  String get keyNameEnd => 'End';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Колёсико мыши';

  @override
  String get shortcutMoveFocus => 'Перемещение между элементами';

  @override
  String get shortcutActivate => 'Открыть выбранный элемент';

  @override
  String get shortcutGoBack => 'Назад';

  @override
  String get shortcutToggleFullscreen => 'Полноэкранный режим вкл./выкл.';

  @override
  String get shortcutQuit => 'Выйти из Moonfin';

  @override
  String get shortcutPlayPause => 'Воспроизведение или пауза';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Показать панель управления или пауза/пуск, если она уже открыта';

  @override
  String get shortcutSeekBack =>
      'Перемотка назад (удерживайте для большего шага)';

  @override
  String get shortcutSeekForward =>
      'Перемотка вперёд (удерживайте для большего шага)';

  @override
  String get shortcutVolumeUp => 'Увеличить громкость';

  @override
  String get shortcutVolumeDown => 'Уменьшить громкость';

  @override
  String get shortcutMute => 'Включить или выключить звук';

  @override
  String get shortcutToggleSubtitles => 'Включить или выключить субтитры';

  @override
  String get shortcutSlower => 'Замедлить воспроизведение';

  @override
  String get shortcutFaster => 'Ускорить воспроизведение';

  @override
  String get shortcutPlaybackInfo => 'Показать сведения о воспроизведении';

  @override
  String get shortcutMpvStats => 'Статистика mpv вкл./выкл.';

  @override
  String get shortcutRecropBlackBars => 'Переопределить обрезку чёрных полос';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Выйти из полноэкранного режима или остановить воспроизведение';

  @override
  String get shortcutHideControls => 'Скрыть элементы управления';

  @override
  String get shortcutStopPlayback => 'Остановить воспроизведение';

  @override
  String get shortcutNextItem => 'Следующий элемент';

  @override
  String get shortcutPreviousItem => 'Предыдущий элемент';

  @override
  String get shortcutSkipSegment =>
      'Пропустить заставку или титры, когда доступна кнопка';

  @override
  String get shortcutShowShortcuts => 'Показать этот список';

  @override
  String get shortcutNextPage => 'Следующая страница';

  @override
  String get shortcutPreviousPage => 'Предыдущая страница';

  @override
  String get shortcutScrollPage => 'Прокрутить страницу (электронные книги)';

  @override
  String get shortcutFirstPage => 'Первая страница или начало главы';

  @override
  String get shortcutLastPage => 'Последняя страница или конец главы';

  @override
  String get shortcutZoom => 'Увеличить или уменьшить масштаб (комиксы)';

  @override
  String get shortcutResetZoom => 'Сбросить масштаб (комиксы)';

  @override
  String get playback => 'Воспроизведение';

  @override
  String get playMethod => 'Способ воспроизведения';

  @override
  String get directPlay => 'Прямое воспроизведение';

  @override
  String get directStream => 'Прямой поток';

  @override
  String get transcoding => 'Транскодирование';

  @override
  String get transcodeReasons => 'Причины транскодирования';

  @override
  String get player => 'Плеер';

  @override
  String get container => 'Контейнер';

  @override
  String get bitrate => 'Битрейт';

  @override
  String get video => 'Видео';

  @override
  String get resolution => 'Разрешение';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Отрисовка видео';

  @override
  String get videoRendererDescription =>
      'Отдельное системное окно обеспечивает максимальную плавность и передаёт HDR на экран без изменений. Выберите другой вариант при проблемах с изображением.';

  @override
  String get videoRendererNativeWindow => 'Отдельное окно (рекомендуется)';

  @override
  String get videoRendererNativeHdrOnly => 'Отдельное окно только для HDR';

  @override
  String get videoRendererInApp => 'Внутри окна приложения (устаревший)';

  @override
  String get track => 'Дорожка';

  @override
  String get channels => 'Каналы';

  @override
  String get format => 'Формат';

  @override
  String get external => 'Внешние';

  @override
  String get embedded => 'Встроенные';

  @override
  String castSessionError(String protocol) {
    return 'Ошибка сеанса $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Не удалось загрузить сведения о книге: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Встроенная читалка EPUB пока недоступна на этой платформе.';

  @override
  String get bookReadingUnavailableTitle =>
      'Чтение книг недоступно на Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Откройте книгу в Moonfin на телефоне, планшете или компьютере. Аудиокниги по-прежнему доступны здесь.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Этот формат (.$extension) пока нельзя открыть в приложении.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Встроенное отображение документов недоступно на этой платформе.';

  @override
  String get couldNotOpenExternalViewer =>
      'Не удалось открыть во внешнем приложении.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Не удалось открыть встроенную читалку: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Закладка «$label» уже сохранена.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Закладка добавлена: $label';
  }

  @override
  String get noBookmarksYet =>
      'Закладок пока нет.\nНажмите на значок закладки во время чтения, чтобы сохранить позицию.';

  @override
  String get noTableOfContentsAvailable => 'Оглавление недоступно';

  @override
  String pageLabel(int number) {
    return 'Страница $number';
  }

  @override
  String get position => 'Позиция';

  @override
  String get bookReader => 'Читалка';

  @override
  String formatExtension(String extension) {
    return 'Формат: .$extension';
  }

  @override
  String percentRead(String percent) {
    return 'Прочитано $percent%';
  }

  @override
  String get updating => 'Обновление...';

  @override
  String get markUnread => 'Отметить как непрочитанное';

  @override
  String get markAsRead => 'Отметить как прочитанное';

  @override
  String get reloadReader => 'Перезагрузить читалку';

  @override
  String get noPagesFound => 'Страницы не найдены.';

  @override
  String get failedToDecodePageImage =>
      'Не удалось декодировать изображение страницы.';

  @override
  String resetZoom(String zoom) {
    return 'Сбросить масштаб (${zoom}x)';
  }

  @override
  String get singlePage => 'Одна страница';

  @override
  String get twoPageSpread => 'Двухстраничный разворот';

  @override
  String get addBookmark => 'Добавить закладку';

  @override
  String get bookmarksEllipsis => 'Закладки...';

  @override
  String get markedAsRead => 'Отмечено как прочитанное';

  @override
  String get markedAsUnread => 'Помечено как непрочитанное';

  @override
  String failedToUpdateReadState(String error) {
    return 'Не удалось изменить статус прочтения: $error';
  }

  @override
  String get themeSystem => 'Тема: системная';

  @override
  String get themeLight => 'Тема: светлая';

  @override
  String get themeDark => 'Тема: тёмная';

  @override
  String get themeSepia => 'Тема: сепия';

  @override
  String get invertColorsFixedLayout =>
      'Инвертировать цвета (фиксированная вёрстка)';

  @override
  String get invertColorsPdf => 'Инвертировать цвета (PDF)';

  @override
  String get preparingInAppReader => 'Подготовка встроенной читалки...';

  @override
  String get pdfDataNotAvailable => 'Данные PDF недоступны.';

  @override
  String get readerFallbackModeActive => 'Включён резервный режим чтения';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Эта платформа не поддерживает встроенный движок документов для файлов .$extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Нажмите «Перезагрузить читалку» после переключения на поддерживаемую платформу (Android, iOS, macOS).';

  @override
  String get openExternally => 'Открыть во внешнем приложении';

  @override
  String get noEpubChaptersFound => 'Главы EPUB не найдены.';

  @override
  String get readerNotReady => 'Читалка ещё не готова.';

  @override
  String get seriesRecordings => 'Записи сериалов';

  @override
  String get now => 'Сейчас';

  @override
  String get sports => 'Спорт';

  @override
  String get news => 'Новости';

  @override
  String get kids => 'Детям';

  @override
  String get premiere => 'Премьера';

  @override
  String get guideRepeatBadge => 'Повторить';

  @override
  String get guideTimeline => 'Шкала телепрограммы';

  @override
  String failedToLoadGuide(String error) {
    return 'Не удалось загрузить телепрограмму: $error';
  }

  @override
  String get noChannelsFound => 'Каналы не найдены';

  @override
  String get noProgramData => 'Нет данных телепрограммы';

  @override
  String get liveBadge => 'ЭФИР';

  @override
  String get liveTvJumpToLive => 'В прямой эфир';

  @override
  String guideNextProgram(String time, String title) {
    return 'Далее: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Осталось $minutes мин';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Осталось $hours ч';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Осталось $hours ч $minutes мин';
  }

  @override
  String get movie => 'Фильм';

  @override
  String get removedFromFavoriteChannels => 'Удалено из избранных каналов.';

  @override
  String get addedToFavoriteChannels => 'Добавлено в избранные каналы';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Не удалось обновить статус избранного канала.';

  @override
  String get unfavoriteChannel => 'Убрать из избранного';

  @override
  String get favoriteChannel => 'В избранное';

  @override
  String get record => 'Записать';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Следующая запись сериала: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Запись сериала запланирована, но в программе нет ближайших выпусков';

  @override
  String get seriesRecordingSkipsShowing =>
      'Этот показ будет пропущен правилом записи сериала';

  @override
  String get seriesRecordingEpisodesQuestion => 'Какие эпизоды записывать?';

  @override
  String get seriesRecordingAllEpisodes => 'Все эпизоды';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Все показы, включая повторы';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Только ещё не записанные эпизоды';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Пропускать эпизоды, уже имеющиеся в библиотеке, и записывать каждый выпуск один раз';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Только премьерные показы';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Только первые выходы в эфир, без повторов';

  @override
  String get seriesRecordingSettings => 'Параметры записи сериала';

  @override
  String get seriesRecordingUpdated => 'Параметры записи сериала обновлены';

  @override
  String get failedToUpdateSeriesRecording =>
      'Не удалось обновить параметры записи сериала';

  @override
  String get recordCurrentEpisode => 'Записать этот эпизод';

  @override
  String get recordCurrentProgram => 'Записать эту передачу';

  @override
  String get cancelCurrentRecording => 'Отменить эту запись';

  @override
  String get cancelRecordingAction => 'Отменить запись';

  @override
  String get programSetToRecord => 'Запись передачи запланирована';

  @override
  String get recordingCancelled => 'Запись отменена';

  @override
  String get unableToCreateRecording => 'Не удалось запланировать запись';

  @override
  String get recordSeries => 'Записывать сериал';

  @override
  String get seriesSetToRecord => 'Запись сериала запланирована';

  @override
  String get seriesRecordingCancelled => 'Запись сериала отменена';

  @override
  String get unableToCreateSeriesRecording =>
      'Не удалось запланировать запись сериала';

  @override
  String get watch => 'Смотреть';

  @override
  String get watchChannelLive => 'Смотреть канал в прямом эфире';

  @override
  String get liveTvWatchFromStart => 'Смотреть сначала';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Эта передача сейчас записывается — её можно посмотреть с самого начала.';

  @override
  String get close => 'Закрыть';

  @override
  String failedToPlayChannel(String name) {
    return 'Не удалось воспроизвести $name';
  }

  @override
  String get playbackStreamLost =>
      'Воспроизведение остановлено и не может быть восстановлено.';

  @override
  String get playbackVideoUnsupported =>
      'Это устройство не может воспроизвести данный формат видео. Попробуйте внешний плеер.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Переподключение… (попытка $attempt из $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Переключение частоты экрана на $fps кадр/с…';
  }

  @override
  String get playerLoadingStream => 'Загрузка потока...';

  @override
  String get playerStoppingPrevious =>
      'Остановка предыдущего воспроизведения...';

  @override
  String get playerRestoringPosition => 'Восстановление позиции...';

  @override
  String get failedToLoadRecordings => 'Не удалось загрузить записи.';

  @override
  String get scheduledInNext24Hours => 'Запланировано на ближайшие 24 часа';

  @override
  String get recentRecordings => 'Недавние записи';

  @override
  String get tvSeries => 'Сериалы';

  @override
  String get failedToLoadSchedule => 'Не удалось загрузить расписание.';

  @override
  String get noScheduledRecordings => 'Нет запланированных записей';

  @override
  String get cancelRecording => 'Отменить запись?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Отменить запланированную запись «$name»?';
  }

  @override
  String get no => 'Нет';

  @override
  String get yesCancel => 'Да, отменить';

  @override
  String get failedToCancelRecording => 'Не удалось отменить запись.';

  @override
  String get failedToLoadSeriesRecordings =>
      'Не удалось загрузить записи сериала.';

  @override
  String get noSeriesRecordings => 'Нет записей сериалов';

  @override
  String get cancelSeriesRecording => 'Отменить запись сериала';

  @override
  String get cancelSeriesRecordingQuestion => 'Отменить запись сериала?';

  @override
  String stopRecordingName(String name) {
    return 'Остановить запись «$name»?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Не удалось отменить запись сериала.';

  @override
  String get searchThisLibrary => 'Поиск в этой библиотеке...';

  @override
  String get searchEllipsis => 'Поиск...';

  @override
  String noResultsForQuery(String query) {
    return 'Нет результатов по запросу «$query»';
  }

  @override
  String searchFailedError(String error) {
    return 'Ошибка поиска: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Поиск продолжается: $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Тип учётной записи Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Локальная';

  @override
  String get savedMedia => 'Сохранённые медиа';

  @override
  String get tvShows => 'Сериалы';

  @override
  String get music => 'Музыка';

  @override
  String get musicAlbums => 'Музыкальные альбомы';

  @override
  String get noMediaInFilter => 'В этом фильтре нет медиафайлов';

  @override
  String get noDownloadedMediaYet => 'Скачанных медиафайлов пока нет';

  @override
  String get browseLibrary => 'Перейти в библиотеку';

  @override
  String get deleteDownload => 'Удалить загрузку';

  @override
  String removeItemAndFiles(String name) {
    return 'Удалить «$name» и связанные файлы?';
  }

  @override
  String tracksCount(int count) {
    return 'Треков: $count';
  }

  @override
  String get album => 'Альбом';

  @override
  String get playAlbum => 'Воспроизвести альбом';

  @override
  String failedToLoadAlbum(String error) {
    return 'Не удалось загрузить альбом: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Для «$name» нет скачанных треков.';
  }

  @override
  String get season => 'Сезон';

  @override
  String get errorLoadingEpisodes => 'Не удалось загрузить эпизоды.';

  @override
  String get noDownloadedEpisodes => 'Нет скачанных эпизодов';

  @override
  String get deleteEpisode => 'Удалить эпизод';

  @override
  String removeName(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'С$season Э$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'S$season:E$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Эпизод $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Серии $first-$last';
  }

  @override
  String get seriesNotFound => 'Сериал не найден';

  @override
  String get errorLoadingSeries => 'Ошибка загрузки сериала.';

  @override
  String get downloadedEpisodes => 'Скачанные эпизоды';

  @override
  String seasonNumber(int number) {
    return 'Сезон $number';
  }

  @override
  String seasonChip(int number) {
    return 'С$number';
  }

  @override
  String get specials => 'Спецвыпуски';

  @override
  String get deleteSeason => 'Удалить сезон';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Удалить все скачанные эпизоды сезона «$season»?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эпизода',
      many: '$count эпизодов',
      few: '$count эпизода',
      one: '$count эпизод',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Управление хранилищем';

  @override
  String get storageBreakdown => 'Занятое место';

  @override
  String get downloadedItems => 'Скачанные файлы';

  @override
  String get activeDownloads => 'Активные загрузки';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '1 элемент',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used из $limit';
  }

  @override
  String get savedMediaSelectItems => 'Выбрать элементы';

  @override
  String get savedMediaNoDownloads => 'Пока ничего не скачано';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Загруженные файлы появятся здесь — их можно смотреть без интернета.';

  @override
  String get savedMediaNoActiveDownloads => 'Сейчас ничего не скачивается';

  @override
  String get savedMediaNoResults => 'По вашему запросу загрузок не найдено';

  @override
  String get savedMediaPlayFromStart => 'Смотреть сначала';

  @override
  String get savedMediaGoToDetails => 'Перейти к описанию';

  @override
  String get savedMediaDeleteDownload => 'Удалить загрузку';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Удалить: $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалить $count эпизода',
      many: 'Удалить $count эпизодов',
      few: 'Удалить $count эпизода',
      one: 'Удалить 1 эпизод',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Открыть сериал';

  @override
  String get savedMediaPlayNextUnwatched => 'Следующий непросмотренный';

  @override
  String get savedMediaRead => 'Читать';

  @override
  String get savedMediaCancelDownload => 'Отменить загрузку';

  @override
  String get sortBySize => 'Размеру';

  @override
  String get sortByName => 'Названию';

  @override
  String get sortByDateAdded => 'Дате добавления';

  @override
  String get storageLimit => 'Лимит хранения';

  @override
  String get noLimit => 'Без ограничений';

  @override
  String get deleteAllDownloads => 'Удалить все загрузки';

  @override
  String get deleteAllDownloadsWarning =>
      'Все скачанные медиафайлы будут удалены. Это действие нельзя отменить.';

  @override
  String get deleteAll => 'Удалить всё';

  @override
  String get deleteSelected => 'Удалить выбранное';

  @override
  String deleteSelectedCount(int count) {
    return 'Удалить скачанные элементы ($count)?';
  }

  @override
  String get musicAndAudiobooks => 'Музыка и аудиокниги';

  @override
  String get images => 'Изображения';

  @override
  String get database => 'База данных';

  @override
  String ofStorageLimit(String limit) {
    return 'из $limit';
  }

  @override
  String get settings => 'Настройки';

  @override
  String get settingsSearchHint => 'Поиск по настройкам';

  @override
  String get authentication => 'Аутентификация';

  @override
  String get autoLoginServerManagement => 'Автовход, управление серверами';

  @override
  String get pinCode => 'PIN-код';

  @override
  String get setUpPinCodeProtection => 'Настроить защиту PIN-кодом';

  @override
  String get parentalControls => 'Родительский контроль';

  @override
  String get contentRatingRestrictions => 'Ограничения по возрастному рейтингу';

  @override
  String get bitRateResolutionBehavior =>
      'Битрейт, разрешение, поведение плеера';

  @override
  String get languageSizeAppearance => 'Язык, размер, оформление';

  @override
  String get qualityStorage => 'Качество, хранилище';

  @override
  String get mediaRequestIntegration => 'Интеграция запросов медиа';

  @override
  String get switchServer => 'Сменить сервер';

  @override
  String get signOut => 'Выйти';

  @override
  String get versionLicenses => 'Версия, лицензии';

  @override
  String get account => 'Аккаунт';

  @override
  String get signInAndSecurity => 'Вход и безопасность';

  @override
  String get administration => 'Администрирование';

  @override
  String get serverSettingsUsersLibraries =>
      'Настройки сервера, пользователи, библиотеки';

  @override
  String get customization => 'Персонализация';

  @override
  String get themeAndLayout => 'Тема и компоновка';

  @override
  String get videoAndSubtitles => 'Видео и субтитры';

  @override
  String get pluginAndRequests => 'Плагин и запросы';

  @override
  String get customizeAccountPlaybackInterface =>
      'Настройте аккаунт, воспроизведение и внешний вид интерфейса.';

  @override
  String optionsCount(int count) {
    return 'Параметров: $count';
  }

  @override
  String get themeAndAppearance => 'Тема и оформление';

  @override
  String get focusBorderColor => 'Цвет рамки фокуса';

  @override
  String get focusColorThemeDefault => 'По умолчанию для темы';

  @override
  String get watchedIndicators => 'Индикаторы просмотра';

  @override
  String get showPosterLabels => 'Метки на постерах';

  @override
  String get showPosterLabelsSubtitle =>
      'Показывать на постерах значки качества, например 4K или HDR.';

  @override
  String get always => 'Всегда';

  @override
  String get mixedRowsOnly => 'Только в смешанных рядах';

  @override
  String get hideUnwatched => 'Скрыть непросмотренные';

  @override
  String get episodesOnly => 'Только эпизоды';

  @override
  String get never => 'Никогда';

  @override
  String get focusExpansionAnimation => 'Анимация увеличения при фокусе';

  @override
  String get desktopUiScale => 'Масштаб интерфейса (ПК)';

  @override
  String get scaleFocusedCards =>
      'Увеличивать карточки и плитки при наведении или фокусе';

  @override
  String get seriesThumbnails => 'Миниатюры сериалов';

  @override
  String get seriesThumbnailsDescription =>
      'Только эпизоды: использовать обложку сериала в соответствии с типом изображения ряда.';

  @override
  String get homeRowInfoOverlay => 'Информация поверх рядов на главной';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Показывать название и метаданные при навигации по рядам на главной';

  @override
  String get clockDisplay => 'Отображение часов';

  @override
  String get inMenus => 'В меню';

  @override
  String get inVideo => 'В плеере';

  @override
  String get seasonalEffects => 'Сезонные эффекты';

  @override
  String get seasonalEffectsDescription =>
      'Визуальные эффекты и праздничные украшения';

  @override
  String get loadingAnimation => 'Анимация загрузки';

  @override
  String get loadingAnimationDescription =>
      'Настройте анимации загрузки в приложении Moonfin';

  @override
  String get loadingAnimationConfiguration => 'Параметры анимации загрузки';

  @override
  String get loadingAnimationImage => 'Изображение';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Логотип Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Индикатор вращения';

  @override
  String get loadingAnimationImageRunner => 'Бегущий силуэт';

  @override
  String get loadingAnimationImageMoonPhases => 'Фазы Луны';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Фазы Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Фазы Neonfin';

  @override
  String get loadingAnimationSize => 'Размер анимации';

  @override
  String get loadingAnimationSizeThumbnail => 'Миниатюра';

  @override
  String get loadingAnimationSizeSmall => 'Маленький';

  @override
  String get loadingAnimationSizeMedium => 'Средний';

  @override
  String get loadingAnimationSizeLarge => 'Большой';

  @override
  String get loadingAnimationPosition => 'Расположение анимации';

  @override
  String get loadingAnimationPositionTopLeft => 'Сверху слева';

  @override
  String get loadingAnimationPositionTopCenter => 'Сверху по центру';

  @override
  String get loadingAnimationPositionTopRight => 'Сверху справа';

  @override
  String get loadingAnimationPositionMiddleLeft => 'По центру слева';

  @override
  String get loadingAnimationPositionMiddle => 'По центру';

  @override
  String get loadingAnimationPositionMiddleRight => 'По центру справа';

  @override
  String get loadingAnimationPositionBottomLeft => 'Снизу слева';

  @override
  String get loadingAnimationPositionBottomCenter => 'Снизу по центру';

  @override
  String get loadingAnimationPositionBottomRight => 'Снизу справа';

  @override
  String get loadingAnimationPositionBouncing => 'Плавающая';

  @override
  String get loadingAnimationSpeed => 'Скорость анимации';

  @override
  String get loadingAnimationSpeedSlow => 'Медленная';

  @override
  String get loadingAnimationSpeedModerate => 'Умеренная';

  @override
  String get loadingAnimationSpeedFast => 'Быстрая';

  @override
  String get loadingAnimationSpeedUltra => 'Сверхбыстрая';

  @override
  String get showLoadingAnimationText => 'Показывать подпись';

  @override
  String get loadingAnimationPreview => 'Предпросмотр';

  @override
  String get snow => 'Снег';

  @override
  String get fireworks => 'Фейерверк';

  @override
  String get confetti => 'Конфетти';

  @override
  String get fallingLeaves => 'Листопад';

  @override
  String get seasonalChristmas => 'Рождество';

  @override
  String get seasonalPetals => 'Весенние лепестки';

  @override
  String get seasonalFireflies => 'Светлячки';

  @override
  String get seasonalHalloween => 'Хэллоуин';

  @override
  String get seasonalDensity => 'Интенсивность';

  @override
  String get seasonalDensityLight => 'Низкая';

  @override
  String get seasonalDensityNormal => 'Средняя';

  @override
  String get seasonalDensityHeavy => 'Высокая';

  @override
  String get seasonalFollower => 'Праздничный курсор';

  @override
  String get seasonalFollowerDescription =>
      'Праздничный значок (например, планшетка на Хэллоуин) следует за выбранным элементом на главном экране';

  @override
  String get seasonalFollowerPointerDescription =>
      'Праздничный значок (например, планшетка на Хэллоуин) заменяет курсор мыши на главном экране';

  @override
  String get seasonalRow => 'Праздничный ряд';

  @override
  String get seasonalRowDescription =>
      'Показывать подборку праздничных фильмов из вашей библиотеки с рекомендациями Seerr при их наличии.';

  @override
  String get seasonalRowSubtitle => 'Сезонное';

  @override
  String get seasonalRowCountry => 'Страна';

  @override
  String get seasonalRowCountryAuto => 'Автоматически';

  @override
  String get countryUnitedStates => 'США';

  @override
  String get countryCanada => 'Канада';

  @override
  String get seasonalRowCountryOther => 'Другая';

  @override
  String get seasonalRowHolidays => 'Праздники';

  @override
  String get seasonalRowHolidaysHint =>
      'Снимите отметку с праздника, чтобы скрыть его подборку.';

  @override
  String get seasonalRowAllYear => 'Показывать круглый год';

  @override
  String get seasonalRowAllYearDescription =>
      'Показывать праздничные подборки и вне дат праздников — каждый день разную из отмеченных.';

  @override
  String get holidayNewYear => 'Новый год';

  @override
  String get holidayValentines => 'День святого Валентина';

  @override
  String get holidayEaster => 'Пасха';

  @override
  String get holidayPride => 'Прайд';

  @override
  String get holidayHalloween => 'Хэллоуин';

  @override
  String get holidayThanksgiving => 'День благодарения';

  @override
  String get holidayChristmas => 'Рождественские фильмы';

  @override
  String get holidayLunarNewYear => 'Лунный Новый год';

  @override
  String get holidayDiwali => 'Дивали';

  @override
  String get themeMusic => 'Заглавная музыка';

  @override
  String get playThemeMusicOnDetailPages =>
      'Воспроизводить заглавную музыку на страницах сведений.';

  @override
  String get themeMusicVolume => 'Громкость заглавной музыки';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Заглавная музыка в рядах на главной';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Воспроизводить при просмотре главного экрана';

  @override
  String get loopThemeMusic => 'Зациклить заглавную музыку';

  @override
  String get loopThemeMusicSubtitle =>
      'Повторять трек по кругу, а не проигрывать его один раз';

  @override
  String get detailsBackgroundBlur => 'Размытие фона на экране сведений';

  @override
  String get detailsBackgroundOpacity => 'Непрозрачность фона';

  @override
  String pixelValue(int value) {
    return '$value пикс.';
  }

  @override
  String get browsingBackgroundBlur => 'Размытие фона при просмотре';

  @override
  String get maxStreamingBitrate => 'Максимальный битрейт потока';

  @override
  String get maxResolution => 'Максимальное разрешение';

  @override
  String get playerZoomMode => 'Масштабирование видео';

  @override
  String get settingsScrollWheelAction => 'Действие колёсика мыши';

  @override
  String get settingsScrollWheelActionDescription =>
      'Выберите действие при прокрутке колёсика мыши поверх видео во время воспроизведения.';

  @override
  String get scrollWheelActionOff => 'Выкл.';

  @override
  String get scrollWheelActionSeek => 'Перемотка (вперёд / назад)';

  @override
  String get scrollWheelActionVolume => 'Громкость';

  @override
  String get playerTooltipVolume => 'Громкость';

  @override
  String get fit => 'Вписать';

  @override
  String get autoCrop => 'Автообрезка';

  @override
  String get cropBlackBars => 'Обрезка чёрных полос';

  @override
  String get settingsCropBlackBarsDescription =>
      'Автоматически определять и обрезать чёрные полосы по краям кадра после запуска видео. Повторный анализ доступен в меню масштабирования плеера.';

  @override
  String get cropBlackBarsRecropInterval => 'Интервал проверки полос';

  @override
  String get cropBlackBarsOnce => 'Один раз при запуске';

  @override
  String get cropBlackBarsEverySecond => 'Каждую секунду';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Отслеживать изменение соотношения сторон во время воспроизведения.';

  @override
  String get playerRecroppingBlackBars => 'Повторный поиск чёрных полос';

  @override
  String get playerBlackBarsCropped => 'Чёрные полосы обрезаны';

  @override
  String get playerNoBlackBarsFound => 'Чёрные полосы не обнаружены';

  @override
  String get playerBlackBarsNotDetected =>
      'Не удалось распознать чёрные полосы. Попробуйте на более светлой сцене';

  @override
  String get stretch => 'Растянуть';

  @override
  String get refreshRateSwitching => 'Автосмена частоты кадров (AFR)';

  @override
  String get disabled => 'Отключено';

  @override
  String get manual => 'Вручную';

  @override
  String get autoDetect => 'Автоопределение';

  @override
  String get scaleOnTv => 'Масштабировать на ТВ';

  @override
  String get scaleOnDevice => 'Масштабировать на устройстве';

  @override
  String get trickPlay => 'Trickplay (превью при перемотке)';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Показывать миниатюры предпросмотра при перемотке';

  @override
  String get trickplayDisplayStyleSingle => 'Одна миниатюра';

  @override
  String get trickplayDisplayStyleStrip => 'Лента кадров';

  @override
  String get trickplayModeFull => 'На весь экран';

  @override
  String get trickplaySettingsPreviewHint =>
      'Перетащите ползунок для проверки предпросмотра';

  @override
  String get trickplayPreviewScale => 'Размер предпросмотра';

  @override
  String get trickplayVerticalOffset => 'Отступ от шкалы перемотки';

  @override
  String get trickplayFollowScrubPosition => 'Следовать за ползунком';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Окно предпросмотра движется вдоль шкалы перемотки вместо фиксации по центру';

  @override
  String get trickplayPauseWhileScrubbing => 'Пауза при перемотке';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Ставить видео на паузу во время перемотки и возобновлять по нажатию «Воспроизвести». Отключите, чтобы сразу переходить к выбранному моменту без паузы';

  @override
  String get showDescriptionOnPause => 'Показывать описание на паузе';

  @override
  String get dimVideoShowOverview =>
      'Затемнять видео и показывать описание во время паузы';

  @override
  String get showChapterMarkers => 'Метки глав';

  @override
  String get showChapterMarkersDescription =>
      'Отмечать начало каждой главы на шкале воспроизведения';

  @override
  String get osdLockButton => 'Кнопка блокировки экрана';

  @override
  String get osdLockButtonDescription =>
      'Показывать кнопку блокировки сенсорного экрана до долгого нажатия';

  @override
  String get playerSwipeGestures => 'Жесты громкости и яркости';

  @override
  String get playerSwipeGesturesDescription =>
      'Проводите вверх или вниз по экрану плеера для регулировки яркости слева и громкости справа';

  @override
  String get playerSwipeSeek => 'Перемотка свайпом';

  @override
  String get playerSwipeSeekDescription =>
      'Проводите влево или вправо по экрану при скрытой панели управления для перемотки назад или вперёд';

  @override
  String get invertGestureIndicators => 'Инвертировать индикаторы жестов';

  @override
  String get invertGestureIndicatorsDescription =>
      'Размещать индикаторы яркости и громкости на той же или противоположной стороне экрана относительно свайпа';

  @override
  String get gestureIndicatorSame => 'На той же стороне';

  @override
  String get gestureIndicatorInverted => 'На противоположной стороне';

  @override
  String get osdButtons => 'Кнопки плеера';

  @override
  String get osdButtonsDescription =>
      'Выберите, какие кнопки отображать в видеоплеере';

  @override
  String get osdButtonsSectionDescription =>
      'Кнопки управления воспроизведением отображаются всегда. Остальные можно настроить отдельно для каждого типа устройств.';

  @override
  String get detailButtons => 'Кнопки действий';

  @override
  String get detailButtonsDescription =>
      'Выберите, какие кнопки показывать на странице сведений';

  @override
  String get detailButtonsSectionDescription =>
      'Кнопка воспроизведения всегда идёт первой, а закреплённые кнопки нельзя скрыть. Остальные настраиваются отдельно для каждого типа устройств.';

  @override
  String get actionButtonsOnScreen => 'Кнопки действий на экране';

  @override
  String get actionButtonsOnScreenDescription =>
      'Сколько кнопок показывать сразу, прежде чем остальные скроются в меню «Другие действия».';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'В стиле Stage отображается не более 5 кнопок, в Quick Look — 6, а в Frost — 5 или 6 в зависимости от экрана. Остальные находятся в меню «Ещё».';

  @override
  String get actionButtonsOnScreenAuto => 'Авто (по умолчанию для темы)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (только воспроизведение)';

  @override
  String get actionButtonsOnScreenAll => 'Все (горизонтальная прокрутка)';

  @override
  String get detailMetadata => 'Строка метаданных';

  @override
  String get detailMetadataDescription =>
      'Выберите и упорядочите сведения, отображаемые на странице описания';

  @override
  String get detailMetadataSectionDescription =>
      'Включайте, отключайте и меняйте порядок элементов метаданных на экране сведений. Настройки сохраняются отдельно для каждого типа устройств.';

  @override
  String get detailMetadataYear => 'Год выхода';

  @override
  String get detailMetadataParentalRating => 'Возрастной рейтинг';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Длительность и сезоны';

  @override
  String get detailMetadataStatus => 'Статус серии';

  @override
  String get detailMetadataStatusSubtitle =>
      'Показывает статус сериала: выходит, завершён или возвращается';

  @override
  String get detailMetadataGenres => 'Жанры';

  @override
  String get detailMetadataSeerrAvailability => 'Статус в Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Показывает статус запроса и доступности из Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Ближайшие эпизоды';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Использует данные Sonarr и TMDB для показа даты выхода следующих серий';

  @override
  String get detailSections => 'Разделы экрана сведений';

  @override
  String get detailSectionsDescription =>
      'Выберите, какие блоки показывать на странице описания';

  @override
  String get detailSectionsScreenDescription =>
      'Здесь перечислены только разделы, поддерживаемые текущим стилем экрана сведений. Скрытие раздела отключает его во всех стилях, где он есть.';

  @override
  String get detailSectionGroupHeader => 'Заголовок';

  @override
  String get detailSectionGroupSections => 'Разделы';

  @override
  String get detailSectionGroupPerson => 'Страницы персон';

  @override
  String get detailSectionGroupCollection => 'Страницы коллекций';

  @override
  String get detailSectionGroupOther => 'Другой';

  @override
  String get detailSectionLogo => 'Логотип';

  @override
  String get detailSectionLogoSubtitle =>
      'При отключении название отображается текстом';

  @override
  String get detailSectionTagline => 'Слоган';

  @override
  String get detailSectionPoster => 'Постер';

  @override
  String get detailSectionVersionBadge => 'Значок версии';

  @override
  String get detailSectionUpNext => 'Далее';

  @override
  String get detailSectionLyrics => 'Текст';

  @override
  String get detailSectionCast => 'Актёры';

  @override
  String get detailSectionCastSubtitle => 'Также на страницах коллекций';

  @override
  String get detailSectionCrew => 'Режиссёры и сценаристы';

  @override
  String get detailSectionStudios => 'Студии';

  @override
  String get detailSectionChapters => 'Главы';

  @override
  String get detailSectionExtras => 'Дополнения';

  @override
  String get detailSectionCollections => 'Коллекции';

  @override
  String get detailSectionMoreLikeThis => 'Похожее';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Также похожие альбомы и исполнители';

  @override
  String get detailSectionMoreEpisodes => 'Другие эпизоды';

  @override
  String get detailSectionMoreEpisodesSubtitle =>
      'На страницах отдельных эпизодов';

  @override
  String get detailSectionMediaInfo => 'Сведения о медиа';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Файл, потоки и проверка прямого воспроизведения';

  @override
  String get detailSectionSeerrGenresTags => 'Жанры и теги';

  @override
  String get detailSectionSeerrStats => 'Статистика';

  @override
  String get detailSectionSeerrStreaming => 'Стриминговые сервисы';

  @override
  String get seerrStreamingOn => 'Доступно на';

  @override
  String get detailSectionSeerrRecommendations => 'Рекомендации';

  @override
  String get detailSectionSeerrSimilar => 'Похожие названия';

  @override
  String get detailSectionSeerrCollection => 'Баннер коллекции';

  @override
  String get detailSectionSeerrPersonAppearances => 'Участие в проектах';

  @override
  String get detailSectionSeerrPersonCrew => 'Работа в съёмочной группе';

  @override
  String get detailSectionPersonPagesSubtitle => 'На страницах персон';

  @override
  String get detailSectionBiography => 'Биография';

  @override
  String get detailSectionBirthplace => 'Место рождения';

  @override
  String get detailSectionPersonLinks => 'Ссылки';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB и соцсети';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Отображается на страницах, которые Minimalist передаёт в Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Гостевое участие';

  @override
  String get detailSectionMusicVideos => 'Музыкальные клипы';

  @override
  String get detailSectionPlaylistOrder => 'Порядок в плейлисте';

  @override
  String get detailSectionBookGenres => 'Жанры книги';

  @override
  String get detailSectionPhotoExif => 'Сведения о фото';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Следующий: $date (С$season:Э$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Сегодня';

  @override
  String get upcomingEpisodeTomorrow => 'Завтра';

  @override
  String get radarrCalendarRow => 'Ожидаемые фильмы (Radarr)';

  @override
  String get sonarrCalendarRow => 'Ожидаемые серии (Sonarr)';

  @override
  String get mergedCalendarRow => 'Ожидаемые релизы';

  @override
  String get arrCalendarsRowSubtitle => 'Календари Radarr и Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Календарь Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Календарь Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Через $days дня',
      many: 'Через $days дней',
      few: 'Через $days дня',
      one: 'Завтра',
      zero: 'Сегодня',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'В кино';

  @override
  String get calendarReleaseDigital => 'Цифровой релиз';

  @override
  String get calendarReleasePhysical => 'На носителях';

  @override
  String get upcomingCalendars => 'Календари релизов';

  @override
  String get upcomingCalendarsDescription =>
      'Настройте отображение рядов Radarr и Sonarr.';

  @override
  String get radarrCalendarShowCinema => 'Показывать кинотеатральные релизы';

  @override
  String get radarrCalendarShowDigital => 'Показывать цифровые релизы';

  @override
  String get radarrCalendarShowPhysical => 'Показывать релизы на дисках';

  @override
  String get calendarShowReleaseDate =>
      'Показывать дату выхода на главном экране';

  @override
  String get radarrCalendarHideDownloaded =>
      'Скрывать фильмы, уже добавленные на сервер';

  @override
  String get sonarrCalendarShowEpisodeInfo =>
      'Показывать номер сезона и эпизода';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Скрывать эпизоды, уже добавленные на сервер';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Объединить календари Sonarr и Radarr';

  @override
  String get moveUp => 'Переместить вверх';

  @override
  String get moveDown => 'Переместить вниз';

  @override
  String get buttonOrderHint =>
      'Используйте стрелки, чтобы изменить порядок. На пульте перемещайте выбранную кнопку влево и вправо. Отключённые кнопки переносятся в конец списка.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Отображается только во время совместного просмотра';

  @override
  String get orientationLock => 'Блокировка поворота';

  @override
  String get fullscreen => 'На весь экран';

  @override
  String get audioBehavior => 'Режим обработки звука';

  @override
  String get downmixToStereo => 'Сведение в стерео';

  @override
  String get defaultAudioLanguage => 'Язык аудио по умолчанию';

  @override
  String get fallbackAudioLanguage => 'Запасной язык звука';

  @override
  String get preferDefaultAudioTrack => 'Предпочитать дорожку по умолчанию';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Выбирать дорожку, отмеченную в файле как основная (default), до проверки языка.';

  @override
  String get preferAudioDescription => 'Предпочитать тифлокомментарии';

  @override
  String get preferAudioDescriptionDescription =>
      'Отдавать предпочтение дорожкам с тифлокомментариями.';

  @override
  String get autoServerDefault => 'Авто (по умолчанию для сервера)';

  @override
  String get english => 'Английский';

  @override
  String get spanish => 'Испанский';

  @override
  String get french => 'Французский';

  @override
  String get german => 'Немецкий';

  @override
  String get italian => 'Итальянский';

  @override
  String get portuguese => 'Португальский';

  @override
  String get japanese => 'Японский';

  @override
  String get korean => 'Корейский';

  @override
  String get chinese => 'Китайский';

  @override
  String get russian => 'Русский';

  @override
  String get arabic => 'Арабский';

  @override
  String get hindi => 'Хинди';

  @override
  String get dutch => 'Нидерландский';

  @override
  String get swedish => 'Шведский';

  @override
  String get norwegian => 'Норвежский';

  @override
  String get danish => 'Датский';

  @override
  String get finnish => 'Финский';

  @override
  String get polish => 'Польский';

  @override
  String get ac3Passthrough => 'AC3 Passthrough';

  @override
  String get dtsPassthrough => 'DTS Passthrough';

  @override
  String get trueHdSupport => 'Поддержка TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Передавать битовый поток DTS напрямую на ресивер; требуется поддержка ресивера и исходная дорожка DTS';

  @override
  String get settingsAudioFallbackCodec => 'Запасной аудиокодек';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Выберите формат для транскодирования многоканального звука, если исходную дорожку нельзя воспроизвести напрямую или передать через passthrough.';

  @override
  String get transcodeAudioCodecs => 'Транскодируемые аудиокодеки';

  @override
  String get transcodeAudioCodecsDescription =>
      'Сервер будет перекодировать звук в этих форматах вместо прямой передачи.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Автоопределение\n(рекомендуется)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(по умолчанию)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(только стерео)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(эффективный)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(без потерь)';

  @override
  String get settingsMaxAudioChannels => 'Максимум аудиоканалов';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Укажите максимальное число каналов вашей аудиосистемы. Дорожки с большим числом каналов будут сведены или транскодированы.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Автоопределение\n(по оборудованию)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 моно';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 стерео';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 объёмный';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 квадро';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 объёмный';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 объёмный';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 объёмный';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 объёмный';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (дополнительно)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough аудиокодеков';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Включайте только те форматы, которые поддерживает ваш AV-ресивер или звуковая панель по HDMI.';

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
      'Способ передачи многоканального звука на телевизор или AV-ресивер.';

  @override
  String get settingsAudioDelayDecoded => 'Задержка аудио (декодирование)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Применяется ко всем видео, когда аудио декодируется на этом устройстве. При отрицательном значении звук воспроизводится раньше.';

  @override
  String get settingsAudioDelayPassthrough => 'Задержка аудио (сквозной вывод)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Применяется ко всем видео, когда аудио передаётся на телевизор или ресивер в режиме сквозного вывода. При отрицательном значении звук воспроизводится раньше.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Отключено (всегда декодировать на устройстве)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Авто (по возможностям устройства)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Вручную (выбрать форматы ниже)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Ваше устройство Apple само определяет, какой звук передавать на ресивер без изменений. DTS и TrueHD всегда декодируются на устройстве.';

  @override
  String get settingsAudioPassthroughOutput => 'Способ вывода Passthrough';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Кто упаковывает битовый поток для передачи по HDMI. Выберите упаковщик приложения, если звук пропадает или прерывается.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Автоматически, системный упаковщик (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Упаковщик приложения (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Приложение (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Упаковщик приложения только для TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Приложение (только TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Подходит для большинства ТВ и ресиверов. Рекомендуется начать с этого режима.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Попробуйте этот вариант, если в автоматическом режиме нет звука или есть щелчки.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Попробуйте этот режим, если TrueHD воспроизводится без Atmos в автоматическом режиме, а другие форматы не запускаются с упаковщиком приложения.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Декодировать при отсутствии звука в Passthrough';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Если устройство вывода не воспроизводит passthrough-дорожку и звук пропадает, декодировать её локально.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Сводить весь декодированный звук в два канала (стерео).';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Передавать битовый поток E-AC-3, включая Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Передавать битовый поток DTS-HD, включая DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Передавать битовый поток TrueHD, включая Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD Passthrough';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Обнаруженные возможности звука';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Данные о возможностях аудиовыхода этого устройства пока недоступны.';

  @override
  String get settingsAudioRouteLabel => 'Маршрут вывода';

  @override
  String get settingsAudioDecodeLabel => 'Декодирование';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Поддержка HD-звука';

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
  String get settingsAudioRouteHeadphones => 'Наушники';

  @override
  String settingsAudioPcmChannels(int count) {
    return 'PCM, $count кан.';
  }

  @override
  String get nightMode => 'Ночной режим';

  @override
  String get compressDynamicRange => 'Сжимать динамический диапазон громкости';

  @override
  String get advancedMpv => 'Расширенные настройки mpv';

  @override
  String get enableCustomMpvConf => 'Использовать свой mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Применять пользовательский файл mpv.conf перед запуском воспроизведения.';

  @override
  String get unsafeAdvancedMpvOptions => 'Небезопасные параметры mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Разрешить расширенный набор параметров mpv. Может нарушить работу воспроизведения.';

  @override
  String get hardwareDecoding => 'Аппаратное декодирование';

  @override
  String get hardwareDecodingSubtitle =>
      'Повышает производительность, но на некоторых устройствах может вызывать сбои воспроизведения.';

  @override
  String get nextUpAndQueuing => 'Далее и очередь';

  @override
  String get nextUpDisplay => 'Вид окна «Далее»';

  @override
  String get extended => 'Расширенный';

  @override
  String get minimal => 'Компактный';

  @override
  String get nextUpTimeout => 'Таймер окна «Далее»';

  @override
  String secondsValue(int value) {
    return '$value с';
  }

  @override
  String get mediaQueuing => 'Очередь воспроизведения';

  @override
  String get autoQueueNextEpisodes =>
      'Автоматически добавлять следующие эпизоды в очередь';

  @override
  String get stillWatchingPrompt => 'Запрос «Вы ещё смотрите?»';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'После $episodes эпизодов / $hours ч';
  }

  @override
  String get resumeAndSkip => 'Возобновление и перемотка';

  @override
  String get resumeRewind => 'Откат при возобновлении';

  @override
  String get unpauseRewind => 'Откат после паузы';

  @override
  String get fiveSeconds => '5 секунд';

  @override
  String get tenSeconds => '10 секунд';

  @override
  String get fifteenSeconds => '15 секунд';

  @override
  String get thirtySeconds => '30 секунд';

  @override
  String get skipBackLength => 'Шаг перемотки назад';

  @override
  String get skipForwardLength => 'Шаг перемотки вперёд';

  @override
  String get customMpvConfPath => 'Путь к своему mpv.conf';

  @override
  String get notSetMpvConf =>
      'Не задано. Moonfin попытается использовать стандартный mpv.conf из папок данных приложения.';

  @override
  String get selectMpvConf => 'Выберите mpv.conf';

  @override
  String get pathToMpvConf => '/путь/к/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Настройки стиля (размер, цвет, смещение) применяются к текстовым субтитрам (SRT, VTT, TTML). Субтитры ASS/SSA используют собственное встроенное оформление, если не отключён параметр «Прямое воспроизведение ASS/SSA». Растровые субтитры (PGS, DVB, VobSub) изменить нельзя.';

  @override
  String get defaultSubtitleLanguage => 'Язык субтитров по умолчанию';

  @override
  String get subtitleDownloadLanguages => 'Языки поиска субтитров';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'До 5 языков для поиска субтитров. «Авто» ищет по языку субтитров по умолчанию или языку видео.';

  @override
  String get preferredSecondarySubtitleLanguage => 'Язык вторых субтитров';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Одновременно показывать вторую дорожку субтитров. В меню субтитров появится выбор основной и дополнительной дорожки';

  @override
  String get defaultToNoSubtitles => 'Отключать субтитры по умолчанию';

  @override
  String get turnOffSubtitlesByDefault => 'Выключать субтитры по умолчанию';

  @override
  String get subtitleSize => 'Размер субтитров';

  @override
  String get primarySubtitleSlot => 'Основная дорожка';

  @override
  String get secondarySubtitleSlot => 'Вторая дорожка';

  @override
  String get secondarySubtitleTrack => 'Вторые субтитры';

  @override
  String get secondaryDelayAdjustment => 'Задержка вторых субтитров';

  @override
  String decreaseValue(String setting) {
    return 'Уменьшить: $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Увеличить: $setting';
  }

  @override
  String get textFillColor => 'Цвет текста';

  @override
  String get backgroundColor => 'Цвет фона';

  @override
  String get textStrokeColor => 'Цвет обводки текста';

  @override
  String get subtitleCustomization => 'Оформление субтитров';

  @override
  String get subtitleCustomizationDescription =>
      'Настройте внешний вид субтитров';

  @override
  String get subtitleMode => 'Режим субтитров';

  @override
  String get subtitleModeFlagged => 'По флагу';

  @override
  String get subtitleModeAlways => 'Всегда';

  @override
  String get subtitleModeForeign => 'Иностранные';

  @override
  String get subtitleModeForced => 'Форсированные';

  @override
  String get subtitleModeFlaggedDescription =>
      'Воспроизводит дорожки, помеченные в файле флагами «default» или «forced».';

  @override
  String get subtitleModeAlwaysDescription =>
      'Автоматически загружает и показывает субтитры при каждом запуске видео.';

  @override
  String get subtitleModeForeignDescription =>
      'Автоматически включает субтитры, если звуковая дорожка по умолчанию на иностранном языке.';

  @override
  String get subtitleModeForcedDescription =>
      'Загружает только субтитры с явным флагом «forced».';

  @override
  String get subtitleModeNoneDescription =>
      'Полностью отключает автоматический выбор субтитров.';

  @override
  String get fallbackSubtitleLanguage => 'Запасной язык субтитров';

  @override
  String get subtitleStream => 'Поток субтитров';

  @override
  String get subtitlePreviewText =>
      'Съешь же ещё этих мягких французских булок да выпей чаю';

  @override
  String get verticalOffset => 'Смещение по вертикали';

  @override
  String get pgsDirectPlay => 'Прямое воспроизведение PGS';

  @override
  String get directPlayPgsSubtitles => 'Воспроизводить субтитры PGS напрямую';

  @override
  String get assSsaDirectPlay => 'Прямое воспроизведение ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Воспроизводить субтитры ASS/SSA напрямую';

  @override
  String get white => 'Белый';

  @override
  String get black => 'Чёрный';

  @override
  String get yellow => 'Жёлтый';

  @override
  String get green => 'Зелёный';

  @override
  String get cyan => 'Бирюзовый';

  @override
  String get red => 'Красный';

  @override
  String get transparent => 'Прозрачный';

  @override
  String get semiTransparentBlack => 'Полупрозрачный чёрный';

  @override
  String get semiTransparentWhite => 'Полупрозрачный белый';

  @override
  String get lightGray => 'Светло-серый';

  @override
  String get darkGray => 'Тёмно-серый';

  @override
  String get blue => 'Синий';

  @override
  String get magenta => 'Пурпурный';

  @override
  String get global => 'Глобальный';

  @override
  String get desktop => 'Компьютер';

  @override
  String get mobile => 'Мобильный';

  @override
  String get tv => 'ТВ';

  @override
  String loadedProfileSettings(String profile) {
    return 'Настройки профиля «$profile» загружены.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Не удалось загрузить настройки профиля «$profile».';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Локальные настройки синхронизированы с профилем «$profile».';
  }

  @override
  String get syncing => 'Синхронизация...';

  @override
  String resetProfileTitle(String profile) {
    return 'Сбросить профиль «$profile»?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Профиль «$profile» будет удалён с сервера, а все синхронизируемые настройки на этом устройстве вернутся к значениям по умолчанию.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Все сохранённые профили будут удалены с сервера, а все синхронизируемые настройки на этом устройстве вернутся к значениям по умолчанию.';

  @override
  String profileReset(String profile) {
    return 'Настройки профиля «$profile» сброшены по умолчанию.';
  }

  @override
  String get resetRatingsTitle => 'Сбросить настройки рейтингов?';

  @override
  String get resetRatingsDescription =>
      'Все параметры рейтингов вернутся к значениям по умолчанию, включая выбранные источники и их порядок.';

  @override
  String get ratingsReset => 'Настройки рейтингов сброшены по умолчанию.';

  @override
  String failedToResetProfile(String profile) {
    return 'Не удалось сбросить профиль «$profile».';
  }

  @override
  String get profileSyncHidden => 'Синхронизация профиля скрыта';

  @override
  String get enablePluginSyncDescription =>
      'Включите синхронизацию серверного плагина в настройках плагина, чтобы здесь появились элементы управления профилем.';

  @override
  String get quality => 'Качество';

  @override
  String get defaultDownloadQuality => 'Качество загрузки по умолчанию';

  @override
  String get network => 'Сеть';

  @override
  String get wifiOnlyDownloads => 'Скачивать только по Wi-Fi';

  @override
  String get tvOfflineDownloads => 'Разрешить офлайн-загрузки';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Показывать кнопки скачивания на страницах фильмов и сериалов';

  @override
  String get reportDownloadsActivity => 'Показывать загрузки на сервере';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Разрешить администратору сервера видеть ваши транскодированные загрузки на панели управления';

  @override
  String get onlyDownloadOnWifi =>
      'Загружать файлы только при подключении к Wi-Fi';

  @override
  String get storage => 'Хранилище';

  @override
  String get storageUsed => 'Занято места';

  @override
  String get manage => 'Управление';

  @override
  String get calculating => 'Подсчёт...';

  @override
  String get downloadLocation => 'Папка для скачивания';

  @override
  String get defaultLabel => 'По умолчанию';

  @override
  String get sdCard => 'SD-карта';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android разрешает Moonfin запись только в собственные папки, а съёмный накопитель не обнаружен. Включите «Сохранять в папку Загрузки» выше, чтобы файлы были доступны другим приложениям.';

  @override
  String get saveToDownloadsFolder => 'Сохранять в папку «Загрузки»';

  @override
  String get downloadsVisibleToOtherApps =>
      'Загрузки/Moonfin — видны другим приложениям';

  @override
  String get dangerZone => 'Опасная зона';

  @override
  String get clearAllDownloads => 'Очистить все загрузки';

  @override
  String get original => 'Оригинал';

  @override
  String get changeDownloadLocation => 'Изменить папку загрузки';

  @override
  String get changeDownloadLocationDescription =>
      'Новые загрузки будут сохраняться в выбранную папку. Уже скачанные файлы останутся на прежнем месте — управлять ими можно в настройках хранилища.';

  @override
  String get confirm => 'Подтвердить';

  @override
  String get cannotWriteToFolder =>
      'Нет прав на запись в выбранную папку. Выберите другое расположение или предоставьте приложению разрешение на доступ к хранилищу.';

  @override
  String get saveToDownloadsFolderQuestion => 'Сохранять в папку «Загрузки»?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Скачанные медиафайлы будут сохраняться в папку «Загрузки/Moonfin» на устройстве. Они станут видны другим приложениям, например галерее или музыкальному плееру.\n\nУже скачанные файлы останутся на прежнем месте.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Транскодирование: оставшееся время недоступно';

  @override
  String get enable => 'Включить';

  @override
  String get clearAllDownloadsWarning =>
      'Все скачанные медиафайлы будут удалены. Это действие нельзя отменить.';

  @override
  String get clearAll => 'Очистить все';

  @override
  String get navigationStyle => 'Стиль навигации';

  @override
  String get topBar => 'Верхняя панель';

  @override
  String get leftSidebar => 'Левая боковая панель';

  @override
  String get showShuffleButton => 'Показывать кнопку «Перемешать»';

  @override
  String get showGenresButton => 'Показывать кнопку «Жанры»';

  @override
  String get showFavoritesButton => 'Показывать кнопку «Избранное»';

  @override
  String get showLiveTvButton => 'Показывать кнопку «Прямой эфир»';

  @override
  String get showDownloadsButton => 'Показывать кнопку «Загрузки»';

  @override
  String get showLibrariesInButton =>
      'Показывать библиотеки на панели инструментов';

  @override
  String get showLibrariesIndividually => 'Показывать библиотеки отдельно';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Вынести каждую библиотеку отдельной кнопкой на панель навигации вместо общего меню «Библиотеки»';

  @override
  String get navbarAlwaysExpanded =>
      'Всегда показывать подписи в панели навигации';

  @override
  String get showSeerrButton => 'Показывать кнопку Seerr';

  @override
  String get navbarOpacity => 'Непрозрачность панели навигации';

  @override
  String get navbarColor => 'Цвет панели навигации';

  @override
  String get mediaBarOverlayColor => 'Цвет наложения';

  @override
  String get mediaBarOverlayOpacity => 'Непрозрачность наложения';

  @override
  String get gray => 'Серый';

  @override
  String get darkBlue => 'Тёмно-синий';

  @override
  String get purple => 'Фиолетовый';

  @override
  String get teal => 'Бирюзовый';

  @override
  String get navy => 'Глубокий синий';

  @override
  String get charcoal => 'Антрацитовый';

  @override
  String get brown => 'Коричневый';

  @override
  String get darkRed => 'Тёмно-красный';

  @override
  String get darkGreen => 'Тёмно-зелёный';

  @override
  String get slate => 'Грифельный';

  @override
  String get indigo => 'Индиго';

  @override
  String get libraryDisplay => 'Отображение библиотек';

  @override
  String get posterLabel => 'Постер';

  @override
  String get thumbnailLabel => 'Миниатюра';

  @override
  String get bannerLabel => 'Баннер';

  @override
  String get overridePerLibrarySettings =>
      'Переопределить настройки отдельных библиотек';

  @override
  String get applyImageTypeToAllLibraries =>
      'Применить выбранный тип изображения ко всем библиотекам';

  @override
  String get multiServerLibraries => 'Мультисерверные библиотеки';

  @override
  String get showLibrariesFromAllServers =>
      'Показывать библиотеки со всех подключённых серверов';

  @override
  String get mergeLibrariesByType => 'Объединять библиотеки фильмов и сериалов';

  @override
  String get mergeLibrariesByTypeDescription =>
      'При включённых мультисерверных библиотеках объединять все фильмы в один раздел «Фильмы», а сериалы — в «Сериалы». Дубликаты с разных серверов показываются один раз.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На # серверах',
      many: 'На # серверах',
      few: 'На # серверах',
      one: 'На # сервере',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Не изменено на серверах: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Недавно добавленное и вышедшее';

  @override
  String get hideWatchedInRecentRows => 'Скрывать просмотренное';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Скрывать просмотренные фильмы и эпизоды в рядах «Новинки» и «Недавно вышедшее».';

  @override
  String get mergeRecentRowsByType => 'Объединять ряды новинок по типу';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Объединять отдельные библиотеки одного типа в рядах «Новинки» и «Недавно вышедшее».';

  @override
  String get libraryView => 'Вид библиотек';

  @override
  String get libraryStyle => 'Стиль видеобиблиотеки';

  @override
  String get libraryStyleDescription =>
      '«Классический» — исходный заголовок со значками. «Современный» объединяет поиск, сортировку, группировку и фильтры в одну панель. «Боковая панель» выносит управление и алфавит в боковую колонку.';

  @override
  String get libraryStyleDescriptionPhone =>
      '«Классический» — исходный заголовок со значками. «Современный» добавляет кнопки сортировки, группировки и фильтров под строкой поиска. «Нижняя панель» размещает управление внизу экрана.';

  @override
  String get libraryStyleClassic => 'Классический';

  @override
  String get libraryStyleModern => 'Современный';

  @override
  String get libraryStyleDocked => 'Закреплённая панель';

  @override
  String get bookLibraryStyle => 'Стиль книжной библиотеки';

  @override
  String get bookLibraryStyleDescription =>
      '«Классический» — полки под рекомендуемой книгой. «Читальный зал» выделяет начатые книги крупными карточками. «Книжный магазин» открывает всю библиотеку сеткой.';

  @override
  String get bookLibraryStyleClassic => 'Классический';

  @override
  String get bookLibraryStyleReadingRoom => 'Читальный зал';

  @override
  String get bookLibraryStyleBookstore => 'Книжный магазин';

  @override
  String get musicLibraryStyle => 'Стиль музыкальной библиотеки';

  @override
  String get musicLibraryStyleDescription =>
      '«Классический» — ряды под карточкой «Вернуться к прослушиванию». «Быстрый доступ» начинается с сетки недавних альбомов и плейлистов. «Иммерсивный» выделяет текущий альбом крупным баннером.';

  @override
  String get musicLibraryStyleClassic => 'Классический';

  @override
  String get musicLibraryStyleQuickAccess => 'Быстрый доступ';

  @override
  String get musicLibraryStyleImmersive => 'Иммерсивный';

  @override
  String get jumpBackIn => 'Вернуться к прослушиванию';

  @override
  String get yourPlaylists => 'Ваши плейлисты';

  @override
  String get fromThisAlbum => 'Из этого альбома';

  @override
  String get searchMusic => 'Поиск музыки';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count серии',
      many: '$count серий',
      few: '$count серии',
      one: '1 серия',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return 'В процессе: $count';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показать все $count книги',
      many: 'Показать все $count книг',
      few: 'Показать все $count книги',
      one: 'Открыть 1 книгу',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Поиск книг';

  @override
  String get libraryShowLabel => 'Показать';

  @override
  String get libraryAToZ => 'Алфавит';

  @override
  String get libraryJumpToLetter => 'Перейти к букве';

  @override
  String get groupItemsIntoCollections => 'Группировать элементы в коллекции';

  @override
  String get hideCollectionAssociatedItems =>
      'Скрывать фильмы и сериалы, входящие в коллекции, при просмотре библиотек';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'О группировке в коллекции';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Для работы этой функции убедитесь, что параметры «Группировать фильмы в коллекции» и/или «Группировать сериалы в коллекции» включены в настройках отображения библиотеки на сервере Jellyfin или Emby.';

  @override
  String get libraryVisibility => 'Видимость библиотек';

  @override
  String get libraryVisibilityDescription =>
      'Настройте отображение каждой библиотеки на главной странице. Перезапустите Moonfin, чтобы изменения вступили в силу.';

  @override
  String get showInNavigation => 'Показывать в навигации';

  @override
  String get showInLatestMedia => 'Показывать в «Новинках»';

  @override
  String get libraryOrder => 'Порядок библиотек';

  @override
  String get libraryOrderSubtitle => 'Настройте порядок отображения библиотек';

  @override
  String get libraryOrderDescription =>
      'Библиотеки будут отображаться в этом порядке в разделе «Мои медиа», рядах новинок и панели навигации. Порядок сохраняется в учётной записи на сервере.';

  @override
  String get libraryOrderTvHint =>
      'Нажимайте влево или вправо, чтобы переместить выбранную библиотеку.';

  @override
  String get libraryOrderSaveFailed => 'Не удалось сохранить порядок библиотек';

  @override
  String get sourceLibraries => 'Исходные библиотеки';

  @override
  String get sourceCollections => 'Исходные коллекции';

  @override
  String get excludedGenres => 'Исключённые жанры';

  @override
  String get selectAll => 'Выбрать все';

  @override
  String itemsSelected(int count) {
    return 'Выбрано: $count';
  }

  @override
  String get mediaBar => 'Медиабар';

  @override
  String get mediaSources => 'Источники медиа';

  @override
  String get behavior => 'Поведение';

  @override
  String get seconds => 'сек.';

  @override
  String get mediaBarMode => 'Стиль медиабара';

  @override
  String get mediaBarModeDescription =>
      'Выберите стиль панели рекомендуемого контента или отключите её';

  @override
  String get peekHomeRows => 'Выглядывающий первый ряд';

  @override
  String get peekHomeRowsDescription =>
      'Показывать верхнюю часть первого ряда поверх нижней границы медиабара';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Выкл.';

  @override
  String get mediaBarModeBookshelf => 'Книжная полка';

  @override
  String get mediaBarModeGallery => 'Галерея';

  @override
  String get mediaBarModeBanner => 'Баннер';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Включить медиабар';

  @override
  String get showFeaturedContentSlideshow =>
      'Показывать слайд-шоу с подборкой контента на главной странице';

  @override
  String get contentType => 'Тип контента';

  @override
  String get mediaBarSourceType => 'Источник';

  @override
  String get mediaBarSourceRandom => 'Случайно';

  @override
  String get mediaBarSortOrder => 'Порядок сортировки';

  @override
  String get mediaBarSortOrderDescription =>
      'Порядок показа слайдов в медиабаре';

  @override
  String get mediaBarSortDefault => 'По умолчанию (из источника)';

  @override
  String get mediaBarSortRandom => 'Случайно';

  @override
  String get mediaBarSortDateAddedNewest => 'Дата добавления (сначала новые)';

  @override
  String get mediaBarSortDateAddedOldest => 'Дата добавления (сначала старые)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Дата выхода (сначала новые)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Дата выхода (сначала старые)';

  @override
  String get mediaBarNewReleaseBanner => 'Метка новинки';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Сколько дней после выхода в эфир эпизод считается новинкой.';

  @override
  String get mediaBarNewSeries => 'Новый сериал';

  @override
  String get mediaBarNewSeason => 'Новый сезон';

  @override
  String get mediaBarNewEpisode => 'Новая серия';

  @override
  String get mediaBarNewEpisodes => 'Новые эпизоды';

  @override
  String get mediaBarNewMovie => 'Новый фильм';

  @override
  String get mediaBarNewReleasesSection => 'Новинки';

  @override
  String get mediaBarSourceNewReleasesAll => 'Новинки';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Отмечать новые сериалы, сезоны, эпизоды и фильмы.';

  @override
  String get mediaBarNewReleaseKinds => 'Метки';

  @override
  String get mediaBarNewEpisodeDays => 'Окно новизны эпизодов';

  @override
  String get mediaBarNewMovieDays => 'Окно новизны фильмов';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Сколько дней после премьеры фильм считается новинкой. Фильмы из проката появляются на серверах позже, поэтому срок стоит задать больше, чем для сериалов.';

  @override
  String get mediaBarNewMovieDetail => 'Показывать слоган';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Показывать слоган фильма второй строкой под меткой «Новый фильм».';

  @override
  String get mediaBarFollowedFirst => 'Сначала отслеживаемые сериалы';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Показывать в начале медиабара сериалы, которые вы начали смотреть или добавили в избранное.';

  @override
  String get moviesAndTvShows => 'Фильмы и сериалы';

  @override
  String get moviesOnly => 'Только фильмы';

  @override
  String get tvShowsOnly => 'Только сериалы';

  @override
  String get itemCount => 'Количество элементов';

  @override
  String get noneSelected => 'Ничего не выбрано';

  @override
  String get noneExcluded => 'Ничего не исключено';

  @override
  String get autoAdvance => 'Автопереключение';

  @override
  String get autoAdvanceSlides => 'Автоматически переключать слайды';

  @override
  String get autoAdvanceInterval => 'Интервал автопереключения';

  @override
  String get trailerPreview => 'Предпросмотр трейлеров';

  @override
  String get autoPlayTrailers =>
      'Автоматически запускать трейлеры в медиабаре через 3 секунды.';

  @override
  String get trailerAudio => 'Звук трейлеров';

  @override
  String get enableTrailerAudio => 'Включить звук трейлеров в медиапанели';

  @override
  String get trailerVolume => 'Громкость трейлеров';

  @override
  String get trailerVolumeDescription =>
      'Громкость воспроизведения трейлеров в медиабаре';

  @override
  String get trailerCaptions => 'Субтитры в трейлерах';

  @override
  String get trailerCaptionsDescription =>
      'Показывать субтитры в трейлерах с YouTube';

  @override
  String get episodePreview => 'Предпросмотр эпизодов';

  @override
  String get mediaPreview => 'Предварительный просмотр мультимедиа';

  @override
  String get episodePreviewDescription =>
      'Воспроизводить 30-секундное превью при фокусе, наведении или долгом нажатии на карточку.';

  @override
  String get mediaPreviewDescription =>
      'Воспроизводить 30-секундное превью при фокусе, наведении или долгом нажатии на карточку.';

  @override
  String get previewAudio => 'Звук в превью';

  @override
  String get enablePreviewAudio =>
      'Включить звук при предпросмотре трейлеров и эпизодов';

  @override
  String get previewVolume => 'Громкость превью';

  @override
  String get previewVolumeDescription =>
      'Громкость предпросмотра при наведении на карточки';

  @override
  String get latestMedia => 'Новинки';

  @override
  String get recentlyReleased => 'Недавно вышедшее';

  @override
  String get recentlyReleasedSeriesType =>
      'Сортировка недавно вышедших сериалов';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Сортировать ряд «Недавно вышедшие сериалы» по дате сериала, последнего сезона или последнего эпизода';

  @override
  String get myMedia => 'Мои медиа';

  @override
  String get myMediaSmall => 'Мои медиа (компактно)';

  @override
  String get continueWatching => 'Продолжить просмотр';

  @override
  String get resumeAudio => 'Продолжить прослушивание';

  @override
  String get resumeBooks => 'Продолжить чтение';

  @override
  String get activeRecordings => 'Активные записи';

  @override
  String get playlists => 'Плейлисты';

  @override
  String get liveTV => 'Прямой эфир';

  @override
  String get favoriteChannels => 'Избранные каналы';

  @override
  String get resetToDefaults => 'Сбросить по умолчанию';

  @override
  String get homeRowPosterSize => 'Размер постеров в рядах на главной';

  @override
  String get configureImageTypeForEachRow =>
      'Настройте тип изображения для каждого активного ряда на главной';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Объединить «Продолжить просмотр» и «Далее»';

  @override
  String get combineBothRows => 'Объединить оба ряда в один раздел на главной.';

  @override
  String get continueWatchingDefaultAction => 'Действие при выборе';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Что происходит при нажатии на элемент в рядах «Продолжить просмотр» и «Далее»';

  @override
  String get goToDetailsScreen => 'Открыть страницу сведений';

  @override
  String get playImmediately => 'Сразу воспроизвести';

  @override
  String get nextUpMaxDays => 'Срок хранения в «Далее» (дней)';

  @override
  String get nextUpMaxDaysDescription =>
      'Сколько дней сериал остаётся в ряду «Далее» после последнего просмотра';

  @override
  String daysValue(int days) {
    return '$days дн.';
  }

  @override
  String get fullScreenRows => 'Полноэкранные ряды на главной';

  @override
  String get fullScreenRowsDescription =>
      'Показывать не более одного ряда на экране';

  @override
  String get homeRowsPadding => 'Отступ между рядами';

  @override
  String get homeRowsPaddingDescription =>
      'Настройте расстояние между рядами на главной странице';

  @override
  String get homeRowsPaddingClassic => 'Отступ рядов в стиле Classic';

  @override
  String get homeRowsPaddingModern => 'Отступ рядов в стиле Modern';

  @override
  String get homeRowsGenresAndStudios => 'Жанры и студии';

  @override
  String get homeRowsExternalLists => 'Внешние списки';

  @override
  String get homeRowsStreamingServices => 'Стриминговые сервисы';

  @override
  String get perRowSettings => 'Настройки по рядам';

  @override
  String get autoLogin => 'Автоматический вход';

  @override
  String get lastUser => 'Последний пользователь';

  @override
  String get currentUser => 'Текущий пользователь';

  @override
  String get alwaysAuthenticate => 'Всегда запрашивать пароль';

  @override
  String get requirePasswordWithToken =>
      'Требовать ввод пароля даже при наличии сохранённого токена';

  @override
  String get confirmExit => 'Подтверждать выход';

  @override
  String get showConfirmationBeforeExiting =>
      'Показывать диалог подтверждения перед выходом из приложения';

  @override
  String get blockContentWithRatings =>
      'Блокируйте контент со следующими рейтингами:';

  @override
  String get noContentRatingsFound =>
      'На этом сервере пока не найдено возрастных рейтингов.';

  @override
  String get couldNotLoadServerRatings =>
      'Не удалось загрузить рейтинги с сервера. Показаны только сохранённые значения.';

  @override
  String get couldNotRefreshRatings =>
      'Не удалось обновить рейтинги с сервера. Показаны сохранённые значения.';

  @override
  String get enablePinCode => 'Включить PIN-код';

  @override
  String get pinSynced => 'PIN-код синхронизирован';

  @override
  String get pinResetFailed =>
      'Не удалось сбросить PIN-код на сервере. Если он всё ещё активен, попросите администратора сервера удалить его.';

  @override
  String get requirePinToAccess =>
      'Запрашивать PIN-код для доступа к вашей учётной записи';

  @override
  String get changePin => 'Изменить PIN-код';

  @override
  String get setNewPinCode => 'Задать новый PIN-код';

  @override
  String get removePin => 'Удалить PIN-код';

  @override
  String get removePinProtection => 'Отключить защиту PIN-кодом';

  @override
  String get screensaver => 'Заставка';

  @override
  String get inAppScreensaver => 'Встроенная заставка';

  @override
  String get enableBuiltInScreensaver =>
      'Включить встроенную заставку приложения';

  @override
  String get mode => 'Режим';

  @override
  String get libraryArt => 'Обложки из библиотеки';

  @override
  String get logo => 'Логотип';

  @override
  String get clock => 'Часы';

  @override
  String get timeout => 'Время ожидания';

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get dimmingLevel => 'Уровень затемнения';

  @override
  String get screensaverDuringAudio => 'Заставка при воспроизведении аудио';

  @override
  String get screensaverDuringAudioDescription =>
      'Запускать заставку во время прослушивания музыки или аудиокниг, чтобы обложка не выгорала на экране.';

  @override
  String get sleepAfterIdle => 'Переводить ТВ в сон через';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Закрывать Moonfin после указанного времени бездействия, чтобы сработали системная заставка и таймер сна ТВ. Поставленное на паузу видео предварительно останавливается с сохранением позиции.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Передавать управление системной заставке и таймеру сна Apple TV после указанного времени бездействия. Moonfin останется открытым.';

  @override
  String get maxAgeRating => 'Максимальный возрастной рейтинг';

  @override
  String get any => 'Любой';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Требовать возрастной рейтинг';

  @override
  String get onlyShowRatedContent =>
      'Показывать только контент с указанным рейтингом';

  @override
  String get displayClockDuringScreensaver =>
      'Отображать часы во время работы заставки';

  @override
  String get clockModeStatic => 'Статичные';

  @override
  String get clockModeBouncing => 'Плавающие';

  @override
  String get screensaverGeneralSettings => 'Общие настройки';

  @override
  String get screensaverVisualComponents => 'Визуальные элементы';

  @override
  String get screensaverLibraryContent => 'Контент из библиотек';

  @override
  String get screensaverBackdrop => 'Фон заставки';

  @override
  String get screensaverBackdropBlack => 'Чёрный';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Спокойный';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

  @override
  String get screensaverBackdropAurora => 'Северное сияние';

  @override
  String get screensaverAdditionalComponent => 'Дополнительный элемент';

  @override
  String get screensaverComponentMoonfinLogo => 'Логотип Moonfin';

  @override
  String get screensaverComponentRunner => 'Бегущий силуэт';

  @override
  String get screensaverComponentMovement => 'Движение элемента';

  @override
  String get screensaverComponentPosition => 'Позиция элемента';

  @override
  String get screensaverComponentSize => 'Размер элемента';

  @override
  String get screensaverSourceLibrariesDefault => 'Все (по умолчанию)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (критики)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (зрители)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (пользователи)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Оценка сообщества';

  @override
  String get ratings => 'Рейтинги';

  @override
  String get additionalRatings => 'Дополнительные рейтинги';

  @override
  String get mdblistWatchingNow => 'Сейчас смотрят на MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return 'Смотрят: $count';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return 'Сейчас смотрят: $users · фильмов: $movies · сериалов: $shows';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return 'За сегодня смотрели: $users · фильмов: $movies · сериалов: $shows';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Показывать рейтинги MDBList и TMDB';

  @override
  String get ratingLabels => 'Подписи рейтингов';

  @override
  String get showLabelsNextToIcons =>
      'Показывать названия источников рядом со значками';

  @override
  String get ratingBadges => 'Подложки рейтингов';

  @override
  String get showDecorativeBadges =>
      'Показывать декоративные подложки под оценками';

  @override
  String get episodeRatings => 'Рейтинги эпизодов';

  @override
  String get showRatingsOnEpisodes => 'Показывать оценки отдельных эпизодов';

  @override
  String get ratingSources => 'Источники рейтингов';

  @override
  String get ratingSourcesDescription =>
      'Выберите и упорядочите источники рейтингов, отображаемые в приложении.';

  @override
  String get pluginDetected => 'Плагин обнаружен';

  @override
  String get pluginNotDetected => 'Плагин не обнаружен';

  @override
  String get pluginNotDetectedDescription =>
      'Серверный плагин сейчас не обнаружен. Локальные настройки используют сохранённые или стандартные значения.';

  @override
  String get moonbaseAddress => 'Адрес Moonbase';

  @override
  String get pluginConnected => 'Подключено';

  @override
  String pluginConnectedVersion(String version) {
    return 'Подключено, версия $version';
  }

  @override
  String get pluginSyncOn => 'Синхронизация включена';

  @override
  String get pluginSyncOff => 'Синхронизация отключена';

  @override
  String get syncProfileDescription =>
      'Это устройство синхронизируется с выбранным профилем, пока вы не выберете другой.';

  @override
  String get profileAppliesEverywhere => 'Применяется везде';

  @override
  String get profileOverridesGlobal => 'Переопределяет глобальный профиль';

  @override
  String get profileThisDevice => 'Это устройство';

  @override
  String get profileLoad => 'Загрузить';

  @override
  String get profileLoadSubtitle => 'С сервера на это устройство';

  @override
  String get profileSaveSubtitle => 'С этого устройства на сервер';

  @override
  String resetNamedProfile(String profile) {
    return 'Сбросить профиль «$profile»';
  }

  @override
  String get recentRequests => 'Недавние запросы';

  @override
  String get recentlyAdded => 'Недавно добавлено';

  @override
  String get trending => 'В тренде';

  @override
  String get popularMovies => 'Популярные фильмы';

  @override
  String get movieGenres => 'Жанры фильмов';

  @override
  String get upcomingMovies => 'Ожидаемые фильмы';

  @override
  String get studios => 'Студии';

  @override
  String get popularSeries => 'Популярные сериалы';

  @override
  String get seriesGenres => 'Жанры сериалов';

  @override
  String get upcomingSeries => 'Ожидаемые сериалы';

  @override
  String get networks => 'Телеканалы';

  @override
  String get tags => 'Теги';

  @override
  String get genresAndTags => 'Жанры и теги';

  @override
  String get seerrDiscoveryRows => 'Ряды подборок Seerr';

  @override
  String get seerrDiscoverSliders => 'Подборки обзора Seerr';

  @override
  String get yourWatchlist => 'Ваш список желаемого';

  @override
  String get resetRowsToDefaults => 'Сбросить ряды по умолчанию';

  @override
  String get enableSeerr => 'Включить Seerr';

  @override
  String get showSeerrInNavigation =>
      'Показывать Seerr в навигации (требуется серверный плагин)';

  @override
  String get seerrUnavailable =>
      'Недоступно, так как поддержка Seerr в серверном плагине отключена.';

  @override
  String get nsfwFilter => 'Фильтр 18+';

  @override
  String get hideAdultContent => 'Скрывать контент для взрослых из результатов';

  @override
  String get showMissingCollectionItems =>
      'Показывать отсутствующие элементы коллекций';

  @override
  String get showMissingCollectionItemsDesc =>
      'Отображать недостающие фильмы из Seerr на страницах коллекций';

  @override
  String get showSeerrAvailabilityBadges =>
      'Показывать значки доступности Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Отображать статус Seerr на постерах и сезонах по всему приложению';

  @override
  String get seerrBadgeStyle => 'Стиль значка Seerr';

  @override
  String get seerrBadgeStyleDescription =>
      '«Значок» ставит цветную точку в углу постера. «Лента» выводит полосу статуса вверху постера.';

  @override
  String get seerrBadgeStyleBadge => 'Значок';

  @override
  String get seerrNotificationsSection => 'Уведомления';

  @override
  String get seerrNotifyNewRequestsTitle => 'Уведомления о новых запросах';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Оповещать при отправке нового запроса';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Обновления по запросам';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Одобрено, отклонено или добавлено в библиотеку';

  @override
  String get seerrNotifyIssuesTitle => 'Обновления по жалобам';

  @override
  String get seerrNotifyIssuesSubtitle => 'Новые жалобы, ответы и решения';

  @override
  String get seerrNotifyNewMediaTitle => 'Новые поступления в библиотеку';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Уведомлять обо всех новых медиафайлах на сервере';

  @override
  String get seerrTestNotification => 'Отправить тестовое уведомление';

  @override
  String get seerrTestNotificationDesc =>
      'Проверить доставку уведомлений в приложении и в фоне';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправлено на $countString устройства.',
      many: 'Отправлено на $countString устройств.',
      few: 'Отправлено на $countString устройства.',
      one: 'Отправлено на 1 устройство.',
    );
    return '$_temp0';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Уведомление внутри приложения отправлено. Push-уведомления на сервере отключены.';

  @override
  String get seerrTestNotificationFailed =>
      'Не удалось отправить тестовое уведомление';

  @override
  String get seerrPushServerStatus => 'Push на сервере';

  @override
  String get seerrPushDeviceStatus => 'Push на устройстве';

  @override
  String get seerrPushDeviceRegistered => 'Зарегистрировано';

  @override
  String get seerrPushDeviceNotRegistered => 'Не зарегистрировано';

  @override
  String get notificationsTitle => 'Уведомления';

  @override
  String get notificationsSettingsSubtitle =>
      'Оповещения с сервера, тихие часы и история';

  @override
  String get notificationsSeerrLink =>
      'Выберите, какие оповещения о запросах, проблемах и библиотеке получать';

  @override
  String get notificationsLibrarySection => 'Библиотека';

  @override
  String get notificationsNewEpisodes => 'Новые эпизоды';

  @override
  String get notificationsNewEpisodesDescription =>
      'О фильмах уведомления приходят всегда. К сериалам, которые вы смотрите, относятся избранные и начатые.';

  @override
  String get notificationsNewEpisodesAll => 'Все сериалы';

  @override
  String get notificationsNewEpisodesWatching =>
      'Только сериалы, которые я смотрю';

  @override
  String get notificationsRecordings => 'Записи';

  @override
  String get notificationsRecordingsSubtitle =>
      'Когда запланированная запись завершается или происходит сбой';

  @override
  String get notificationsOtherSection => 'Другой';

  @override
  String get quietHours => 'Тихие часы';

  @override
  String get quietHoursSubtitle =>
      'Откладывать уведомления на телефоне и отправлять одну сводку после их окончания';

  @override
  String get quietHoursStart => 'Начало';

  @override
  String get quietHoursEnd => 'Окончание';

  @override
  String get notificationHistory => 'История уведомлений';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString непрочитанного',
      many: '$countString непрочитанных',
      few: '$countString непрочитанных',
      one: '$countString непрочитанное',
      zero: 'Нет непрочитанных',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Уведомлений пока нет';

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
      many: '$countString устройств',
      few: '$countString устройства',
      one: '$countString устройство',
    );
    return 'Отправлено на $_temp0.';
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
          '$countString устройства больше не зарегистрировано и было удалено.',
      many: '$countString устройств больше не зарегистрировано и было удалено.',
      few: '$countString устройства больше не зарегистрированы и были удалены.',
      one: '$countString устройство больше не зарегистрировано и было удалено.',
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
      other: 'Не удалось связаться с $countString устройства.',
      many: 'Не удалось связаться с $countString устройствами.',
      few: 'Не удалось связаться с $countString устройствами.',
      one: 'Не удалось связаться с $countString устройством.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Уведомление в приложении отправлено. Нет устройств, зарегистрированных для push-уведомлений.';

  @override
  String get notificationChannelGeneral => 'Общие';

  @override
  String get notificationChannelRequests => 'Новые запросы';

  @override
  String get notificationChannelRequestUpdates => 'Обновления запросов';

  @override
  String get notificationChannelIssues => 'Проблемы';

  @override
  String get notificationChannelNewMedia => 'Новые медиафайлы';

  @override
  String get notificationChannelReminders => 'Напоминания';

  @override
  String get notificationChannelMessages => 'Сообщения сервера';

  @override
  String get notificationChannelWatchParty => 'Совместные просмотры';

  @override
  String get notificationChannelRecordings => 'Записи';

  @override
  String loggedInAs(String username) {
    return 'Вы вошли как $username';
  }

  @override
  String get discoverRows => 'Ряды обзора Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Выберите ряды для главной страницы Seerr. Перетащите их, чтобы изменить порядок. Порядок синхронизируется с Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Выберите ряды для главной страницы Seerr. Перетащите их, чтобы изменить порядок. Порядок синхронизируется с Moonbase.';

  @override
  String get enabled => 'Включено';

  @override
  String get hidden => 'Скрыто';

  @override
  String get aboutTitle => 'О приложении';

  @override
  String versionValue(String version) {
    return 'Версия $version';
  }

  @override
  String get openSourceLicenses => 'Лицензии открытого ПО';

  @override
  String get sourceCode => 'Исходный код';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Проверить обновления сейчас';

  @override
  String get checksLatestDesktopRelease =>
      'Проверяет наличие последней версии для настольных систем.';

  @override
  String get youAreUpToDate => 'У вас установлена актуальная версия.';

  @override
  String get couldNotCheckForUpdates =>
      'Сейчас не удалось проверить наличие обновлений.';

  @override
  String get noCompatibleUpdate =>
      'Совместимый пакет обновления для этой платформы не найден.';

  @override
  String get updateChecksNotSupported =>
      'Проверка обновлений не поддерживается на этой платформе.';

  @override
  String get updateNotificationsDisabled =>
      'Уведомления об обновлениях отключены.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Пожалуйста, подождите немного перед повторной проверкой.';

  @override
  String get latestUpdateAlreadyShown =>
      'Уведомление о последнем обновлении уже было показано.';

  @override
  String get updateAvailable => 'Доступно обновление.';

  @override
  String updateAvailableVersion(String version) {
    return 'Доступно обновление: v$version';
  }

  @override
  String get updateNotifications => 'Уведомления об обновлениях';

  @override
  String get showWhenUpdatesAvailable => 'Уведомлять о выходе новых версий';

  @override
  String updateAvailableTitle(String version) {
    return 'Доступна версия v$version';
  }

  @override
  String get readReleaseNotes => 'Список изменений';

  @override
  String get downloadingUpdate => 'Загрузка обновления...';

  @override
  String get updateDownloadFailed =>
      'Не удалось скачать обновление. Попробуйте ещё раз.';

  @override
  String get openReleasesPage => 'Открыть страницу релизов';

  @override
  String get navigation => 'Навигация';

  @override
  String get watchedIndicatorsBackdrops => 'Индикаторы просмотра, фоны';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Цвет фокуса, индикаторы просмотра, фоны';

  @override
  String get navbarStyleToolbarAppearance =>
      'Стиль панели навигации, кнопки и внешний вид';

  @override
  String get featuredContentAppearance => 'Подборка контента, внешний вид';

  @override
  String gbValue(String value) {
    return '$value ГБ';
  }

  @override
  String mbValue(int value) {
    return '$value МБ';
  }

  @override
  String get imageCacheLimit => 'Лимит кэша изображений';

  @override
  String get clearImageCache => 'Очистить кэш изображений';

  @override
  String get imageCacheCleared => 'Кэш изображений очищен';

  @override
  String get clear => 'Очистить';

  @override
  String get browse => 'Обзор';

  @override
  String get noResults => 'Нет результатов';

  @override
  String get seerrAvailableStatus => 'Доступно';

  @override
  String get seerrRequestedStatus => 'Запрошено';

  @override
  String get seerrDownloading => 'Загрузка';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Скачивание · $done / $total';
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
    return 'Скачивание · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Импорт';

  @override
  String get seerrWaitingForImport => 'Скачано, ожидание импорта';

  @override
  String get seerrDownloadStalled => 'Загрузка зависла';

  @override
  String get seerrDownloadFailed => 'Ошибка загрузки';

  @override
  String get seerrImportBlocked => 'Импорт заблокирован';

  @override
  String get seerrNotFoundYet => 'Релиз пока не найден';

  @override
  String get seerrSearchingIndexers => 'Поиск по индексаторам';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Пока не найдено · проверка: $when';
  }

  @override
  String get seerrNotAvailableYet => 'Релиз ещё не вышел';

  @override
  String seerrAvailableOn(String date) {
    return 'Выход: $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Следующий эпизод: $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Найти другой релиз';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service удалит «$release» из загрузчика, заблокирует этот релиз от повторного скачивания и запустит поиск другого варианта.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Удалено. $service ищет другой релиз.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Не удалось удалить загрузку';

  @override
  String itemsCount(int count) {
    return 'Элементов: $count';
  }

  @override
  String get seerrSettings => 'Настройки Seerr';

  @override
  String get requestMore => 'Запросить ещё';

  @override
  String get requestMore4k => 'Запросить ещё в 4K';

  @override
  String get request => 'Запросить';

  @override
  String get request4k => 'Запросить в 4K';

  @override
  String get requested4k => '4K запрошено';

  @override
  String get cancelRequest => 'Отменить запрос';

  @override
  String get cancelRequest4k => 'Отменить 4K-запрос';

  @override
  String get playInMoonfin => 'Смотреть в Moonfin';

  @override
  String get requestedByLabel => 'Запросил';

  @override
  String requestedByName(String name) {
    return 'Запросил: $name';
  }

  @override
  String get manageRequests => 'Управление запросами';

  @override
  String get watchlist => 'В список желаемого';

  @override
  String get onWatchlist => 'В списке желаемого';

  @override
  String get approve => 'Одобрить';

  @override
  String get declineAction => 'Отклонить';

  @override
  String get similar => 'Похожее';

  @override
  String get recommendations => 'Рекомендации';

  @override
  String cancelRequestForTitle(String title) {
    return 'Отменить запрос на «$title»?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Отменить запросы ($count) на «$title»?';
  }

  @override
  String get keep => 'Оставить';

  @override
  String get removeRequest => 'Удалить запрос';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Неудачный запрос на «$title» будет удалён. Позже вы сможете отправить его снова.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Запрос не был удалён: он уже перезапущен или частично выполнен.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Неудачный запрос на «$title» от пользователя $name будет удалён. Пользователь сможет отправить его повторно.';
  }

  @override
  String get removeFailedRequestError =>
      'Не удалось удалить запрос. Попробуйте ещё раз.';

  @override
  String get itemNotFoundInLibrary =>
      'Элемент не найден в вашей библиотеке Moonfin.';

  @override
  String get errorSearchingLibrary => 'Ошибка поиска в библиотеке';

  @override
  String budgetAmount(String amount) {
    return 'Бюджет: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Сборы: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Запросить: $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Запросить в 4K: $type';
  }

  @override
  String get submitRequest => 'Отправить запрос';

  @override
  String get allSeasons => 'Все сезоны';

  @override
  String get seerrSeriesContinuing =>
      'Сериал продолжается · можно запросить будущие сезоны';

  @override
  String get seerrSeriesMatchDescription =>
      'Не удалось автоматически сопоставить сериал. Выберите нужный вариант ниже.';

  @override
  String get seerrSeriesNoMatch =>
      'Не удалось найти совпадение для этого сериала, поэтому запрос невозможен.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr не нашёл совпадений или недоступен. Попробуйте снова или проверьте сериал в Seerr.';

  @override
  String get advancedOptions => 'Дополнительные параметры';

  @override
  String get noServiceServersConfigured => 'Серверы загрузки не настроены';

  @override
  String get server => 'Сервер';

  @override
  String get qualityProfile => 'Профиль качества';

  @override
  String get rootFolder => 'Корневая папка';

  @override
  String get showMore => 'Показать ещё';

  @override
  String get appearances => 'Участие в проектах';

  @override
  String get crewSection => 'Съёмочная группа';

  @override
  String get noRequests => 'Запросов нет';

  @override
  String get pendingStatus => 'Ожидает';

  @override
  String get declinedStatus => 'Отклонён';

  @override
  String get partiallyAvailable => 'Частично доступно';

  @override
  String get downloadingStatus => 'Скачивается';

  @override
  String get approvedStatus => 'Одобрен';

  @override
  String get notRequestedStatus => 'Не запрашивалось';

  @override
  String get blocklistedStatus => 'В чёрном списке';

  @override
  String get deletedStatus => 'Удалено';

  @override
  String get failedStatus => 'Ошибка';

  @override
  String get processingStatus => 'В обработке';

  @override
  String modifiedByName(String name) {
    return 'Изменил: $name';
  }

  @override
  String get completedStatus => 'Завершено';

  @override
  String get requestErrorDuplicate => 'Такой запрос уже отправлен';

  @override
  String get requestErrorQuota => 'Достигнут лимит запросов';

  @override
  String get requestErrorBlocklisted =>
      'Этот контент находится в чёрном списке';

  @override
  String get requestErrorNoSeasons => 'Нет сезонов, доступных для запроса';

  @override
  String get requestErrorPermission =>
      'У вас нет прав на создание такого запроса';

  @override
  String get seerrRequestsTitle => 'Запросы';

  @override
  String get seerrIssuesTitle => 'Проблемы';

  @override
  String get sortNewest => 'Сначала новые';

  @override
  String get sortLastModified => 'По дате изменения';

  @override
  String get noIssues => 'Проблем не обнаружено';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Осталось запросов фильмов: $remaining из $limit';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Осталось запросов сезонов: $remaining из $limit';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Входит в коллекцию «$name»';
  }

  @override
  String get viewCollection => 'Открыть коллекцию';

  @override
  String get requestCollection => 'Запросить всю коллекцию';

  @override
  String requestMoviesCount(int count) {
    return 'Запросить фильмы ($count)';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Отправка запроса $current из $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Запрошено фильмов: $count';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Запрошено $ok из $total фильмов';
  }

  @override
  String get reportIssue => 'Сообщить о проблеме';

  @override
  String get issueTypeVideo => 'Видео';

  @override
  String get issueTypeAudio => 'Звук';

  @override
  String get issueTypeMetadata => 'Информация или оформление';

  @override
  String get issueTypeVersion => 'Неверная версия или издание';

  @override
  String get issueDetailsOptional => 'Подробности (необязательно)';

  @override
  String get issueDetailsRequiredHint =>
      'Опишите проблему, чтобы отправить её в категории «Другое».';

  @override
  String issueDetailsTooLong(int max) {
    return 'Введите не более $max символов.';
  }

  @override
  String get issueReportPrivate =>
      'Ваше сообщение видите только вы и администраторы.';

  @override
  String get issueReportSharedWithTracker =>
      'Ваше сообщение в Silo видите только вы и администраторы. Оно также отправляется вместе с вашим именем в трекер проблем, который используют администраторы.';

  @override
  String get issueReported => 'Сообщение о проблеме отправлено';

  @override
  String get issueStatusDismissed => 'Отклонено';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отчёта',
      many: '$count отчётов',
      few: '$count отчёта',
      one: '$count отчёт',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Сообщили: $name и ещё $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Комментарии также передаются в трекер проблем, которым пользуются администраторы вашего сервера.';

  @override
  String get withdrawIssueAction => 'Отозвать обращение';

  @override
  String get withdrawIssueConfirm =>
      'Отозвать это обращение? Ваше сообщение и комментарии будут удалены.';

  @override
  String get deleteSiloIssueConfirm =>
      'Удалить это обращение? Связанные сообщения и история будут удалены. Копия в трекере проблем останется.';

  @override
  String get issueReportDisabled =>
      'Сообщения о проблемах отключены на этом сервере.';

  @override
  String get issueReportUnavailable => 'Этот материал вам больше недоступен.';

  @override
  String get issueReportQuota =>
      'У вас слишком много открытых сообщений о проблемах. Новые можно будет отправить, когда часть из них будет решена.';

  @override
  String get issueReportLater =>
      'Сейчас вы не можете отправлять новые сообщения о проблемах. Попробуйте позже.';

  @override
  String get issueReportFailed =>
      'Не удалось отправить сообщение о проблеме. Попробуйте ещё раз.';

  @override
  String get issueActionFailed =>
      'Не удалось обновить сообщение о проблеме. Попробуйте ещё раз.';

  @override
  String get whatsWrong => 'Опишите проблему';

  @override
  String get allEpisodes => 'Все эпизоды';

  @override
  String get episode => 'Эпизод';

  @override
  String get openStatus => 'Открыта';

  @override
  String get resolvedStatus => 'Решена';

  @override
  String get resolveAction => 'Закрыть';

  @override
  String get reopenAction => 'Открыть заново';

  @override
  String reportedByName(String name) {
    return 'Сообщил: $name';
  }

  @override
  String commentsCount(int count) {
    return 'Комментариев: $count';
  }

  @override
  String get addComment => 'Добавить комментарий';

  @override
  String get deleteIssueConfirm => 'Удалить это сообщение о проблеме?';

  @override
  String get submitReport => 'Отправить';

  @override
  String get tmdbScore => 'Оценка TMDB';

  @override
  String get releaseDateLabel => 'Дата выпуска';

  @override
  String get firstAirDateLabel => 'Первый выход в эфир';

  @override
  String get revenueLabel => 'Сборы';

  @override
  String get runtimeLabel => 'Длительность';

  @override
  String get budgetLabel => 'Бюджет';

  @override
  String get originalLanguageLabel => 'Язык оригинала';

  @override
  String get seasonsLabel => 'Сезоны';

  @override
  String get episodesLabel => 'Эпизоды';

  @override
  String get access => 'Доступ';

  @override
  String get add => 'Добавить';

  @override
  String get address => 'Адрес';

  @override
  String get analytics => 'Аналитика';

  @override
  String get catalog => 'Каталог';

  @override
  String get content => 'Содержимое';

  @override
  String get copy => 'Копировать';

  @override
  String get create => 'Создать';

  @override
  String get disable => 'Отключить';

  @override
  String get done => 'Готово';

  @override
  String get edit => 'Изменить';

  @override
  String get encoding => 'Кодирование';

  @override
  String get error => 'Ошибка';

  @override
  String get forward => 'Вперёд';

  @override
  String get general => 'Общие';

  @override
  String get go => 'Перейти';

  @override
  String get install => 'Установить';

  @override
  String get installed => 'Установлено';

  @override
  String get interval => 'Интервал';

  @override
  String get name => 'Имя';

  @override
  String get networking => 'Сеть';

  @override
  String get next => 'Далее';

  @override
  String get path => 'Путь';

  @override
  String get paused => 'Приостановлено';

  @override
  String get permissions => 'Права доступа';

  @override
  String get processing => 'Обработка';

  @override
  String get profile => 'Профиль';

  @override
  String get provider => 'Поставщик';

  @override
  String get refresh => 'Обновить';

  @override
  String get remote => 'Пульт';

  @override
  String get rename => 'Переименовать';

  @override
  String get revoke => 'Отозвать';

  @override
  String get role => 'Роль';

  @override
  String get root => 'Корень';

  @override
  String get run => 'Запустить';

  @override
  String get search => 'Поиск';

  @override
  String get select => 'Выбрать';

  @override
  String get send => 'Отправить';

  @override
  String get sessions => 'Сеансы';

  @override
  String get set => 'Задать';

  @override
  String get status => 'Статус';

  @override
  String get stop => 'Остановить';

  @override
  String get streaming => 'Потоковая передача';

  @override
  String get time => 'Время';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Удалить';

  @override
  String get up => 'Вверх';

  @override
  String get update => 'Обновить';

  @override
  String get upload => 'Загрузить';

  @override
  String get unmute => 'Включить звук';

  @override
  String get mute => 'Выключить звук';

  @override
  String get branding => 'Оформление';

  @override
  String get adminDrawerDashboard => 'Панель управления';

  @override
  String get adminDrawerAnalytics => 'Аналитика';

  @override
  String get adminDrawerSettings => 'Настройки';

  @override
  String get adminDrawerBranding => 'Оформление';

  @override
  String get adminDrawerUsers => 'Пользователи';

  @override
  String get adminDrawerLibraries => 'Библиотеки';

  @override
  String get adminDrawerDisplay => 'Отображение';

  @override
  String get adminDrawerMetadata => 'Метаданные';

  @override
  String get adminDrawerNfo => 'Настройки NFO';

  @override
  String get adminDrawerTranscoding => 'Транскодирование';

  @override
  String get adminDrawerResume => 'Возобновление';

  @override
  String get adminDrawerStreaming => 'Потоковая передача';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Устройства';

  @override
  String get adminDrawerActivity => 'Активность';

  @override
  String get adminDrawerNetworking => 'Сеть';

  @override
  String get adminDrawerApiKeys => 'Ключи API';

  @override
  String get adminDrawerBackups => 'Резервные копии';

  @override
  String get adminDrawerLogs => 'Журналы';

  @override
  String get adminDrawerScheduledTasks => 'Запланированные задачи';

  @override
  String get adminDrawerPlugins => 'Плагины';

  @override
  String get adminDrawerRepositories => 'Репозитории';

  @override
  String get adminDrawerLiveTv => 'Прямой эфир';

  @override
  String get adminExitTooltip => 'Выйти из панели администратора';

  @override
  String get adminPremiereNoteLiveTv =>
      'Для работы прямого эфира требуется подписка Emby Premiere. Без неё сервер не импортирует каналы и не ведёт запись.';

  @override
  String get adminPremiereNoteBackups =>
      'После окончания пробного периода для резервного копирования и восстановления требуется Emby Premiere.';

  @override
  String get adminGeneralRunAtStartup => 'Запускать сервер при старте системы';

  @override
  String get adminGeneralLaunchWebApp =>
      'Открывать веб-интерфейс в браузере при запуске сервера';

  @override
  String get adminGeneralBannerText => 'Текст баннера на главном экране';

  @override
  String get adminGeneralBannerTextHelp =>
      'Отображается на главном экране у всех пользователей';

  @override
  String get adminGeneralSectionMaintenance => 'Режим обслуживания';

  @override
  String get adminGeneralMaintenanceMode =>
      'Перевести сервер в режим обслуживания';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Пользователям будет показано только сообщение об обслуживании.';

  @override
  String get adminGeneralMaintenanceMessage => 'Сообщение об обслуживании';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Оставьте пустым для стандартного сообщения на языке каждого пользователя.';

  @override
  String get adminGeneralSectionUpdates => 'Автоматические обновления';

  @override
  String get adminGeneralAutoUpdate => 'Автоматически обновлять сервер';

  @override
  String get adminGeneralAutoRestart =>
      'Автоматически перезапускать сервер после обновления';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Перезапуск выполняется только при отсутствии активных пользователей.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'После системного события ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'После 14-дневного пробного периода требуется Emby Premiere';

  @override
  String get adminEmbyBackupsHelp =>
      'Резервное копирование в Emby выполняется через плагин Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Плагин Backup & Restore не установлен. Установите его из каталога плагинов, чтобы создавать резервные копии сервера.';

  @override
  String get adminEmbyBackupNow => 'Создать копию сейчас';

  @override
  String get adminEmbyFullBackup => 'Полная резервная копия';

  @override
  String get adminEmbyLightBackups => 'Резервные копии базы данных';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Восстановить «$name»? Это заменит библиотеки, настройки, пользователей и пароли сервера, после чего сервер выключится. Возможно, его придётся запустить вручную.';
  }

  @override
  String get adminEmbyRestoreServerId =>
      'Восстановить идентификатор сервера (Server ID)';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Отключите этот параметр при восстановлении одной резервной копии на несколько серверов.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Восстановление завершено, сервер выключается. Запустите его вручную, если он не перезапустится автоматически.';

  @override
  String get adminHiddenRemotely =>
      'Скрывать на экране входа при удалённом подключении';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Скрывать на экране входа на устройствах, где пользователь ещё не входил';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Ограничивает число одновременных видеопотоков для этого пользователя.';

  @override
  String get adminUnlimited => 'Без ограничений';

  @override
  String get adminAutoRemoteQuality =>
      'Автокачество при удалённом доступе (Мбит/с)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Используется при удалённом подключении, если в плеере выбрано автокачество. Оставьте пустым для автоопределения.';

  @override
  String get adminAllowCameraUpload => 'Разрешить загрузку фото с камеры';

  @override
  String get adminAllowSubtitleDownloading => 'Разрешить скачивание субтитров';

  @override
  String get adminAllowMediaConversion => 'Разрешить конвертацию медиа';

  @override
  String get adminAllowSyncTranscoding =>
      'Разрешить скачивание с транскодированием';

  @override
  String get adminAllowSharingPersonalItems =>
      'Разрешить делиться плейлистами с другими пользователями';

  @override
  String get adminAllowPreferenceAccess =>
      'Разрешить менять собственный пароль и фото профиля';

  @override
  String get adminTagMode => 'Режим фильтрации по тегам';

  @override
  String get adminEmbyConnect => 'Emby Connect';

  @override
  String get adminEmbyConnectUser => 'Имя пользователя или email Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Позволяет пользователю входить из любого клиента Emby без ввода адреса сервера.';

  @override
  String get adminEmbyConnectLink => 'Привязать';

  @override
  String get adminEmbyConnectUnlink => 'Отвязать';

  @override
  String get adminEmbyConnectLinked => 'Привязано к Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Приглашение отправлено. Привязка завершится после его принятия.';

  @override
  String get adminEmbyConnectUnlinked => 'Привязка к Emby Connect удалена';

  @override
  String get adminEmbyConnectNotFound =>
      'Учётная запись Emby Connect с таким именем или email не найдена.';

  @override
  String get adminLibImportPlaylists => 'Импортировать файлы плейлистов';

  @override
  String get adminLibExcludeFromSearch => 'Исключить из глобального поиска';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Скачивать только форсированные субтитры';

  @override
  String get adminLibImportCollections =>
      'Импортировать коллекции из источников метаданных';

  @override
  String get adminLibThumbnailInterval =>
      'Интервал создания миниатюр предпросмотра';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Каждые $count сек.';
  }

  @override
  String get adminLibThumbnailAtChapters => 'По меткам глав';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Сохранять миниатюры предпросмотра в папки с медиа';

  @override
  String get adminLibrarySectionMarkers => 'Метки заставок';

  @override
  String get adminLibIntroDetection => 'Определять заставки';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Определять заставки при сканировании библиотеки';

  @override
  String get adminProviderEmbyGuide => 'Телепрограмма Emby Guide Data';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Выберите сетку вещания. Если список пуст, проверьте почтовый индекс. Для работы требуется Emby Premiere.';

  @override
  String get adminLiveTvWakeServer =>
      'Пробуждать сервер для записи по расписанию';

  @override
  String get adminDrawerLiveTvChannels => 'Телеканалы';

  @override
  String get adminPageDescLiveTvChannels =>
      'Включение, отключение и порядок телеканалов';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Каналов пока нет. Они появятся после настройки тюнера и импорта списка каналов.';

  @override
  String get adminTranscodingHwaAdvanced => 'Дополнительно';

  @override
  String get adminTranscodingHwaHelp =>
      'Расширенный режим позволяет выбрать и упорядочить аппаратные кодеки.';

  @override
  String get adminTranscodingHwDecoders => 'Предпочитаемые аппаратные декодеры';

  @override
  String get adminTranscodingHwEncoders =>
      'Предпочитаемые аппаратные кодировщики';

  @override
  String get adminTranscodingTempPathHelp =>
      'Папка для временных файлов транскодера. Оставьте пустой, чтобы использовать папку данных сервера.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Замедляет транскодирование при достаточном заполнении буфера для снижения нагрузки на CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Усиливает громкость при сведении многоканального звука. Значение 1 сохраняет исходную громкость.';

  @override
  String get adminTranscodingFontExtraction => 'Извлекать шрифты на лету';

  @override
  String get adminTranscodingMaxResolution =>
      'Максимальное разрешение транскодирования';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Жёсткий лимит разрешения для любого транскодирования независимо от настроек клиента.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Тональная компрессия при программном транскодировании';

  @override
  String get adminTranscodingToneMapHardware =>
      'Тональная компрессия при аппаратном транскодировании';

  @override
  String get adminTranscodingToneMapHelp =>
      'Не даёт HDR-видео выглядеть тусклым и блёклым при транскодировании.';

  @override
  String get adminNetworkingLocalAddress => 'Локальный IP-адрес';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Локальный адрес, который сервер передаёт приложениям. Оставьте пустым для автоопределения.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS обрабатывается обратным прокси';

  @override
  String get adminNetworkingExternalDomain => 'Внешний домен';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Доменное имя или DDNS для внешних подключений без протокола и порта. Необходимо для своего сертификата.';

  @override
  String get adminNetworkingUpnp => 'Автоматический проброс портов (UPnP)';

  @override
  String get adminNetworkingUpnpHelp =>
      'Пытается пробросить внешний порт на локальный через UPnP. Поддерживается не всеми роутерами.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Считывать адреса клиентов из заголовков прокси';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Использует заголовки вроде X-Forwarded-For для определения IP клиента. Включайте только при работе за обратным прокси.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Только если содержат внешние адреса';

  @override
  String get adminNetworkingIpv4Only =>
      'Использовать IPv4 для исходящих запросов';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Полезно, если источники метаданных и внешние сервисы недоступны по IPv6.';

  @override
  String get adminOnePerLine => 'По одному на строку';

  @override
  String get adminStreamingStreamLimit => 'Максимум одновременных видеопотоков';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Сколько видео может воспроизводиться одновременно на сервере. 0 — без ограничений.';

  @override
  String get adminSyncJobsConversions => 'Задачи конвертации';

  @override
  String get adminSyncJobsDownloads => 'Задачи загрузки';

  @override
  String get adminSyncJobsEmpty => 'Задач нет';

  @override
  String get adminSyncJobCancel => 'Отменить задачу';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Отменить «$name» и удалить из списка?';
  }

  @override
  String get adminSyncJobConverting => 'Конвертация';

  @override
  String get adminSyncJobReady => 'Готово к передаче';

  @override
  String get adminSyncJobTransferring => 'Передача';

  @override
  String get adminSyncJobCompletedWithError => 'Завершено с ошибками';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '1 элемент',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'База данных';

  @override
  String get adminPageDescDatabase => 'Размер кэша и обслуживание';

  @override
  String get adminDatabaseWarning =>
      'Это расширенные параметры. Не меняйте их без необходимости.';

  @override
  String get adminDatabaseCacheSize => 'Размер кэша базы данных (МБ)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Сколько данных каждого файла БД хранить в оперативной памяти. Увеличение ускоряет работу сервера. Применяется после перезапуска.';

  @override
  String get adminDatabaseOptimize =>
      'Оптимизировать базу данных при выключении сервера';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Периодически выполняет анализ индексов для ускорения запросов. Выключение сервера может занять больше времени.';

  @override
  String get adminDatabaseAnalysisLimit => 'Лимит строк при анализе';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Сколько строк каждого индекса проверять при оптимизации. Большее значение повышает точность, но замедляет выключение.';

  @override
  String get adminDatabaseVacuum =>
      'Сжать базу данных (Vacuum) при следующем запуске';

  @override
  String get adminDatabaseVacuumHelp =>
      'Перестраивает файл базы данных для уменьшения занимаемого места и ускорения работы. Во время выполнения сервер недоступен и не показывает прогресс — не прерывайте процесс принудительно. Параметр отключится автоматически после запуска.';

  @override
  String get adminDrawerCinemaIntros => 'Кинозаставки';

  @override
  String get adminPageDescCinemaIntros => 'Трейлеры и заставки перед фильмом';

  @override
  String get adminCinemaIntrosPlayBefore => 'Показывать заставки перед';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Включать трейлеры новых и ожидаемых фильмов';

  @override
  String get adminCinemaIntrosOlder => 'Включать трейлеры старых фильмов';

  @override
  String get adminCinemaIntrosLibrary =>
      'Включать трейлеры фильмов из моих библиотек';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Требуются локальные трейлеры в библиотеках.';

  @override
  String get adminCinemaIntrosCount => 'Количество трейлеров перед фильмом';

  @override
  String get adminCinemaIntrosParental => 'Умный родительский контроль';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Подбирает только трейлеры с возрастным рейтингом не выше, чем у выбранного фильма.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Показывать заставки только перед непросмотренным контентом';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Показывать только похожие трейлеры';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Подбор по общим жанрам, тегам, студиям и т. д.';

  @override
  String get adminCinemaIntrosCustom => 'Пользовательские заставки';

  @override
  String get adminCinemaIntrosCustomPath =>
      'Папка с пользовательскими заставками';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Папка с видеороликами. Один случайный ролик будет воспроизведён после трейлеров.';

  @override
  String get adminCinemaIntrosCodecPath => 'Папка заставок для кодеков';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Папка с видеороликами. Перед фильмом запустится ролик, имя файла которого совпадает с видеокодеком, аудиокодеком, профилем звука или тегом.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Функция Play To и DLNA-сервер';

  @override
  String get adminDlnaPlayTo => 'Включить DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Позволяет Emby находить DLNA-устройства в локальной сети и управлять ими.';

  @override
  String get adminDlnaServer => 'Включить DLNA-сервер';

  @override
  String get adminDlnaServerHelp =>
      'Позволяет серверу передавать медиафайлы на DLNA-устройства.';

  @override
  String get adminDlnaDefaultUser => 'Пользователь по умолчанию';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Библиотеки какого пользователя будут видны подключённым устройствам. Можно переопределить в профиле устройства.';

  @override
  String get adminDlnaDebugLog => 'Включить отладочный журнал DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Создаёт большие файлы журналов. Включайте только для диагностики проблем.';

  @override
  String get adminDrawerCameraUpload => 'Загрузка с камеры';

  @override
  String get adminPageDescCameraUpload => 'Куда сохраняются фото с телефонов';

  @override
  String get adminCameraUploadPath => 'Папка для загрузки с камеры';

  @override
  String get adminCameraUploadPathHelp =>
      'Оставьте пустой для папки по умолчанию. Пользовательскую папку также нужно добавить как библиотеку.';

  @override
  String get adminCameraUploadSubfolders =>
      'Создавать отдельную подпапку для каждого устройства';

  @override
  String get adminDrawerConversions => 'Конвертация';

  @override
  String get adminPageDescConversions => 'Конвертированные медиа и загрузки';

  @override
  String get adminConversionsTempPath => 'Папка для временных файлов';

  @override
  String get adminConversionsTempPathHelp =>
      'Где хранятся файлы во время конвертации.';

  @override
  String get adminConversionsFullSpeed => 'Конвертировать на полной скорости';

  @override
  String get adminConversionsFullSpeedHelp =>
      'По умолчанию скорость конвертации ограничена для снижения нагрузки на сервер.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Статус лицензии и ключ';

  @override
  String get adminPremiereActive =>
      'Подписка Emby Premiere активна на этом сервере.';

  @override
  String get adminPremiereInactive =>
      'На этом сервере не указан ключ Emby Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Ключ указан, но не активен. Возможно, он введён с ошибкой или истёк.';

  @override
  String get adminPremiereCurrentKey => 'Текущий ключ';

  @override
  String get adminPremiereNewKey => 'Новый ключ';

  @override
  String get adminPremiereNewKeyHint =>
      'Вставьте ключ из письма Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Сохранить ключ';

  @override
  String get adminPremiereRemoveKey => 'Удалить ключ';

  @override
  String get adminPremiereKeyRejected =>
      'Emby сохранил ключ, но не принял его.';

  @override
  String get adminPremiereLoadFailed =>
      'Не удалось загрузить статус Emby Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Требуется Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Для этой функции требуется активная подписка Emby Premiere на сервере.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Для работы этого параметра требуется активная подписка Emby Premiere. Сервер сохранит настройку, но применит её только при активном Premiere.';

  @override
  String get embyPremiereLearnMore => 'Подробнее';

  @override
  String get embyPremiereSaveAnyway => 'Всё равно сохранить';

  @override
  String get embyPremiereEnterKey => 'Ввести ключ';

  @override
  String get adminPremiereNote =>
      'Требуется Emby Premiere. Сервер сохранит настройку, но она заработает только после активации Premiere.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Персона';

  @override
  String get adminExternalIdTypeArtist => 'Исполнитель';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Исполнитель альбома';

  @override
  String get adminExternalIdTypeOtherArtist => 'Другой исполнитель';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Группа релизов';

  @override
  String get adminExternalIdTypeBook => 'Книга';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Аппаратное ускорение может работать нестабильно на некоторых системах. Обновляйте ОС и видеодрайверы и отключите этот параметр, если воспроизведение видео прерывается.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Изменения настроек метаданных применяются к новому контенту. Чтобы обновить существующий, обновите его на странице сведений или пересканируйте библиотеку.';

  @override
  String get adminLibFetcherSettings => 'Настройки источников';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Параметры изображений: $type';
  }

  @override
  String get adminLibFetchImages => 'Загружать изображения';

  @override
  String get adminLibMaxBackdrops => 'Максимум фоновых изображений на элемент';

  @override
  String get adminLibMinBackdropWidth =>
      'Минимальная ширина фонового изображения';

  @override
  String get adminImageTypeArt => 'ClearArt';

  @override
  String get adminImageTypeBox => 'Обложка коробки';

  @override
  String get adminImageTypeBoxRear => 'Задняя сторона коробки';

  @override
  String get adminImageTypeDisc => 'Изображение диска';

  @override
  String get adminImageTypeMenu => 'Меню';

  @override
  String get adminActivityMediaDetails => 'Сведения о медиа';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'например: 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Язык оригинала';

  @override
  String get adminMetadataFieldDateAdded => 'Дата добавления';

  @override
  String get adminMetadataFieldArtists => 'Исполнители';

  @override
  String get adminMetadataFieldAlbumArtists => 'Исполнители альбома';

  @override
  String get adminMetadataFieldAlbum => 'Альбом';

  @override
  String get adminMetadataFieldSeriesName => 'Название сериала';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Номер эпизода';

  @override
  String get adminMetadataFieldSeasonNumber => 'Номер сезона';

  @override
  String get adminMetadataFieldTrackNumber => 'Номер трека';

  @override
  String get adminMetadataFieldDiscNumber => 'Номер диска';

  @override
  String get adminMetadataFieldAirTime => 'Время эфира';

  @override
  String get adminMetadataFieldRuntime => 'Длительность (мин)';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Место рождения';

  @override
  String get adminMetadataFieldBirthDate => 'Дата рождения';

  @override
  String get adminMetadataFieldBirthYear => 'Год рождения';

  @override
  String get adminMetadataFieldDeathDate => 'Дата смерти';

  @override
  String get adminMetadataFieldAspectRatio => 'Исходное соотношение сторон';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Выходит перед сезоном';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Выходит после сезона';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Выходит перед эпизодом';

  @override
  String get adminMetadataNamesHelp =>
      'Разделяйте несколько имён точкой с запятой (;).';

  @override
  String get adminMetadataSectionRatings => 'Рейтинги';

  @override
  String get adminMetadataItemLocked =>
      'Метаданные этого элемента заблокированы. Разблокируйте их перед идентификацией.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Введите название или внешний идентификатор.';

  @override
  String get adminLibMetadataReaders => 'Чтение метаданных';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Источники рекомендаций: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Источники сегментов медиа';

  @override
  String get adminLibEnableLibrary => 'Включить библиотеку';

  @override
  String get adminLibEnableLibraryHelp =>
      'Отключение библиотеки скроет её для всех пользователей.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Сохранять тексты песен в папки с медиа';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Использовать свой разделитель тегов';

  @override
  String get adminLibCustomTagDelimiters => 'Разделитель тегов';

  @override
  String get adminLibCustomTagDelimitersHelp => 'Символы, разделяющие теги.';

  @override
  String get adminLibDelimiterWhitelist => 'Список исключений разделителя';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Строки, которые не нужно разбивать по разделителю (по одной на строку).';

  @override
  String get adminLibDownloadLanguages => 'Языки загрузки';

  @override
  String get adminLibraryFolderRequired =>
      'Добавьте в библиотеку хотя бы одну папку.';

  @override
  String get adminRenameLibraryWarning =>
      'При переименовании библиотеки все её метаданные будут сброшены. Продолжайте с осторожностью.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Удалить библиотеку «$name»? Файлы на диске затронуты не будут.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Из библиотеки будут удалены следующие папки:';

  @override
  String get adminRefreshMode => 'Режим обновления';

  @override
  String get adminRefreshModeScan => 'Поиск новых и изменённых файлов';

  @override
  String get adminRefreshModeMissing => 'Поиск недостающих метаданных';

  @override
  String get adminReplaceTrickplayImages =>
      'Заменить существующие изображения Trickplay';

  @override
  String get adminRefreshDialogHelp =>
      'Метаданные обновляются с учётом настроек и онлайн-источников, включённых в панели управления.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown из $total';
  }

  @override
  String get adminLiveTvTabSources => 'Тюнеры и телепрограмма';

  @override
  String get adminLiveTvTabRecordings => 'Записи';

  @override
  String get adminLiveTvAddTuner => 'Добавить тюнер';

  @override
  String get adminLiveTvEditTuner => 'Изменить тюнер';

  @override
  String get adminLiveTvTunerType => 'Тип тюнера';

  @override
  String get adminLiveTvDetectDevices => 'Найти устройства';

  @override
  String get adminLiveTvNoNewDevices => 'Новые устройства не найдены';

  @override
  String get adminLiveTvDrmNote =>
      'Каналы с DRM-защитой импортированы не будут.';

  @override
  String get adminLiveTvTunerSaved => 'Тюнер сохранён';

  @override
  String get adminLiveTvDeleteTuner => 'Удалить тюнер';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Вы уверены, что хотите удалить этот тюнер?';

  @override
  String get adminLiveTvDeleteProvider => 'Удалить источник телепрограммы';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Вы уверены, что хотите удалить этот источник телепрограммы?';

  @override
  String get adminLiveTvProviderSaved => 'Источник телепрограммы сохранён';

  @override
  String get adminLiveTvAddProvider => 'Добавить источник';

  @override
  String get adminLiveTvRefreshGuide => 'Обновить телепрограмму';

  @override
  String get adminLiveTvMapChannels => 'Сопоставить каналы';

  @override
  String get adminLiveTvNoTunerChannels => 'Каналы тюнера не найдены';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Путь или URL к файлу XMLTV. Сервер будет периодически проверять его обновления. Создание и обновление файла выполняется вами.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Создайте учётную запись на $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Войти';

  @override
  String get adminLiveTvSdLineup => 'Сетка каналов';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Выберите сетку каналов. Если список пуст, проверьте имя пользователя, пароль и почтовый индекс.';

  @override
  String get adminLiveTvGuideDays => 'На сколько дней загружать телепрограмму';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Большее количество дней позволяет планировать запись заранее, но загрузка занимает больше времени. В автоматическом режиме число дней выбирается по количеству каналов.';

  @override
  String get adminLiveTvRecordingPath => 'Папка для записей по умолчанию';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Куда сохранять записи. Если не указано, используется папка данных сервера.';

  @override
  String get adminLiveTvStartWhenPossible =>
      'Начинать запись при первой возможности';

  @override
  String get adminLiveTvStopWhenPossible =>
      'Останавливать запись при первой возможности';

  @override
  String get adminLiveTvMinutesBefore => 'мин. до начала';

  @override
  String get adminLiveTvMinutesAfter => 'мин. после окончания';

  @override
  String get adminLiveTvSectionGuide => 'Данные телепрограммы';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Параметры записи по умолчанию';

  @override
  String get adminLiveTvSectionMetadata => 'Метаданные записей';

  @override
  String adminUserLastActivity(String time) {
    return 'Последняя активность: $time';
  }

  @override
  String get adminCurrentPassword => 'Текущий пароль';

  @override
  String get adminChannelAccess => 'Доступ к каналам';

  @override
  String get adminDeviceAccess => 'Доступ к устройствам';

  @override
  String get adminDeleteFromAllLibraries => 'Все библиотеки';

  @override
  String get adminUserDisabledBanner =>
      'Этот пользователь отключён. Снимите отметку «Отключён» в разделе прав доступа, чтобы разрешить вход.';

  @override
  String get adminNewPasswordEmpty => 'Новый пароль не может быть пустым';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Время начала должно быть раньше времени окончания';

  @override
  String get adminDashboardAlerts => 'Уведомления';

  @override
  String get adminSessionGoHome => 'Перейти на главный экран';

  @override
  String get adminPlayMethodRemux => 'Ремуксинг';

  @override
  String get adminPlayMethodDirectStream => 'Прямой поток';

  @override
  String get adminPlayMethodDirectPlay => 'Прямое воспроизведение';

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
  String get adminLogLevelNone => 'Нет';

  @override
  String get adminActivityAllUsers => 'Все пользователи';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Последний запуск: $time, длительность: $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Ошибка';

  @override
  String get adminTaskResultCancelled => 'Отменено';

  @override
  String get adminTaskResultAborted => 'Прервано перезапуском сервера';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds с';
  }

  @override
  String get adminDeleteTaskTrigger => 'Удалить триггер задачи';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Вы уверены, что хотите удалить этот триггер?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Каждые $minutes мин.';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Каждые $hours ч.';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes мин.';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours ч.';
  }

  @override
  String get adminTimeLimitHours => 'Ограничение времени (ч)';

  @override
  String get adminTranscodingDecodingFor =>
      'Включить аппаратное декодирование для';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Максимальное число потоков для транскодера. Меньшее число снижает нагрузку на CPU, но может вызывать тормоза при воспроизведении.';

  @override
  String get adminTranscodingThreadMax => 'Макс.';

  @override
  String get adminTranscodingFfmpegPath => 'Путь к FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Исполняемый файл FFmpeg, используемый сервером. Задаётся в конфигурации сервера.';

  @override
  String get adminTranscodingAudioSeek => 'Стратегия перемотки звука';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Как сервер обрабатывает звуковую дорожку при перемотке потока HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Обрезать скопированный звук';

  @override
  String get adminTranscodingTranscodeAudio => 'Транскодировать звук';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Минимальное время для возобновления аудиокниг (мин)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Аудиокниги, остановленные раньше этого времени, считаются непрослушанными.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Остаток времени аудиокниги для завершения (мин)';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Аудиокниги, до конца которых осталось меньше указанного времени, считаются прослушанными.';

  @override
  String get adminBrandingSplashSection => 'Заставка при входе';

  @override
  String get adminBrandingSectionWebClient => 'Веб-клиент';

  @override
  String get adminBrandingSplashSizeHint =>
      'Рекомендуется изображение с соотношением сторон 16:9 и разрешением не ниже 1920×1080.';

  @override
  String get adminNetworkingSectionServerAddress => 'Настройки адреса сервера';

  @override
  String get adminNetworkingSectionHttps => 'Настройки HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Настройки удалённого доступа';

  @override
  String get adminNetworkingSectionIpProtocols => 'Протоколы IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Обнаружение в сети';

  @override
  String get adminNetworkingSectionFirewall => 'Межсетевой экран и прокси';

  @override
  String get adminNetworkingLocalHttpPort => 'Локальный порт HTTP';

  @override
  String get adminNetworkingLocalHttpPortHelp => 'TCP-порт для HTTP-сервера.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Принимать подключения на порту HTTPS. Требуется действующий сертификат.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Локальный порт HTTPS';

  @override
  String get adminNetworkingLocalHttpsPortHelp => 'TCP-порт для HTTPS-сервера.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Добавляет подкаталог к адресу сервера, например: https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Привязка к локальному IP-адресу';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Задаёт локальный IP-адрес HTTP-сервера. Оставьте пустым для прослушивания всех интерфейсов. Требуется перезапуск.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP-адреса или подсети (IP/маска), считающиеся локальными для лимитов скорости и доступа. Оставьте пустым, чтобы считать локальными все адреса RFC1918.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP-адреса или имена хостов прокси-серверов перед этим сервером. Необходимо для обработки заголовков X-Forwarded-For. Требуется перезапуск.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Путь к пользовательскому SSL-сертификату';

  @override
  String get adminNetworkingCertPathHelp =>
      'Путь к файлу PKCS #12 (.pfx/.p12) с сертификатом и закрытым ключом для TLS.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Введите пароль, если сертификат защищён паролем.';

  @override
  String get adminNetworkingAllowRemote =>
      'Разрешить удалённые подключения к серверу';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Если отключено, все внешние подключения блокируются.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP-адреса или подсети для фильтрации внешних подключений. Оставьте пустым, чтобы разрешить любые адреса.';

  @override
  String get adminNetworkingRemoteIpFilterMode => 'Режим фильтра удалённых IP';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Внешний порт, перенаправленный на локальный порт HTTP.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Внешний порт, перенаправленный на локальный порт HTTPS.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'Включить автообнаружение';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Позволяет клиентам находить сервер в локальной сети по UDP-порту 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Использовать один публичный URI для локального и внешнего доступа';

  @override
  String get adminNetworkingPublishedUri => 'Публичный URI сервера';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Переопределяет адрес, который сервер сообщает клиентам в зависимости от интерфейса или IP клиента.';

  @override
  String get adminNetworkingInternalUri => 'Внутренний URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Публичный URI сервера для локальной сети.';

  @override
  String get adminNetworkingExternalUri => 'Внешний URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Публичный URI сервера для внешнего доступа.';

  @override
  String get adminNetworkingOtherPublishedUris =>
      'Дополнительные публичные URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'Адреса для отдельных подсетей или интерфейсов в формате подсеть=URI.';

  @override
  String get adminBackupsHelp =>
      'Создание и восстановление снимков сервера, включая базу данных, метаданные, субтитры и изображения Trickplay.';

  @override
  String get adminBackupDisclaimer =>
      'В зависимости от размера библиотеки создание резервной копии может занять продолжительное время.';

  @override
  String get adminBackupTasksWarningTitle =>
      'Выполняются запланированные задачи';

  @override
  String get adminBackupTasksWarning =>
      'Остановите эти задачи или дождитесь их завершения перед созданием резервной копии.';

  @override
  String get adminBackupArchiveNotFound =>
      'Сервер не смог найти этот архив резервной копии.';

  @override
  String get adminRestoreInProgress => 'Идёт восстановление';

  @override
  String get adminRestoreWaitingForServer => 'Ожидание перезапуска сервера.';

  @override
  String get adminRestoreSucceeded => 'Восстановление завершено';

  @override
  String get adminLogWatch => 'Отслеживать';

  @override
  String get adminLogStopWatching => 'Остановить отслеживание';

  @override
  String get adminPluginInstallConfirmTitle => 'Подтвердите установку плагина';

  @override
  String get adminPluginInstallDisclaimer =>
      'Установка сторонних плагинов сопряжена с риском: они могут содержать нестабильный или небезопасный код. Устанавливайте плагины только из проверенных источников и учитывайте, что они могут обращаться к внешним сервисам или замедлять сканирование библиотек.';

  @override
  String get adminGroupOverview => 'Обзор';

  @override
  String get adminGroupLibrary => 'Библиотека';

  @override
  String get adminGroupPlayback => 'Воспроизведение';

  @override
  String get adminGroupPeople => 'Люди';

  @override
  String get adminGroupSystem => 'Система';

  @override
  String get adminAreasLabel => 'Разделы администрирования';

  @override
  String get adminPagesLabel => 'Страницы';

  @override
  String get adminPageDescDashboard =>
      'Состояние сервера, сеансы и недавняя активность';

  @override
  String get adminPageDescAnalytics => 'Размеры библиотек, кодеки и форматы';

  @override
  String get adminPageDescActivity => 'Журнал всех событий на сервере';

  @override
  String get adminPageDescTasks => 'Сканирование, очистка и расписание задач';

  @override
  String get adminPageDescLibraries => 'Папки, сканеры и источники метаданных';

  @override
  String get adminPageDescDisplay =>
      'Как библиотеки отображаются пользователям';

  @override
  String get adminPageDescMetadata => 'Язык, страна и изображения по умолчанию';

  @override
  String get adminPageDescNfo => 'Чтение и сохранение файлов Kodi NFO';

  @override
  String get adminPageDescLiveTv => 'Тюнеры, телепрограмма и записи';

  @override
  String get adminPageDescTranscoding =>
      'Аппаратное ускорение, кодеки и тональная компрессия';

  @override
  String get adminPageDescResume => 'Пороги начала и завершения просмотра';

  @override
  String get adminPageDescStreaming =>
      'Ограничение битрейта при удалённом доступе';

  @override
  String get adminPageDescTrickplay => 'Миниатюры предпросмотра при перемотке';

  @override
  String get adminPageDescUsers =>
      'Учётные записи, права доступа и родительский контроль';

  @override
  String get adminPageDescDevices => 'Подключённые устройства и их имена';

  @override
  String get adminPageDescApiKeys => 'Ключи доступа для приложений и скриптов';

  @override
  String get adminPageDescSettings =>
      'Имя сервера, язык, пути и производительность';

  @override
  String get adminPageDescBranding =>
      'Сообщение при входе, свой CSS и заставка';

  @override
  String get adminPageDescNetworking =>
      'Порты, HTTPS, локальная сеть и удалённый доступ';

  @override
  String get adminPageDescPlugins => 'Установленные плагины и каталог';

  @override
  String get adminPageDescRepositories => 'Источники установки плагинов';

  @override
  String get adminPageDescBackups =>
      'Создание и восстановление резервных копий';

  @override
  String get adminPageDescLogs => 'Файлы журналов сервера';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Поиск по $count параметрам';
  }

  @override
  String get adminSearchNoResults => 'Подходящих параметров не найдено';

  @override
  String get adminSearchClear => 'Очистить поиск';

  @override
  String get adminUnsavedChanges => 'Несохранённые изменения';

  @override
  String get adminDiscard => 'Отменить';

  @override
  String get adminLeaveTitle => 'Отменить несохранённые изменения?';

  @override
  String get adminLeaveMessage =>
      'Изменения на этой странице ещё не сохранены.';

  @override
  String get adminKeepEditing => 'Продолжить редактирование';

  @override
  String get adminDashboardLoadFailed =>
      'Не удалось загрузить панель управления.';

  @override
  String get adminMediaOverview => 'Сводка по медиа';

  @override
  String get adminMediaTotalsError =>
      'Не удалось загрузить статистику медиафайлов сервера.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Краткая статистика контента на этом сервере.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Доступно обновлений плагинов: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Плагинов, требующих перезапуска: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Неудачных запланированных задач: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Распределение медиа';

  @override
  String get analyticsVideoCodecs => 'Видеокодеки';

  @override
  String get analyticsAudioCodecs => 'Аудиокодеки';

  @override
  String get analyticsContainers => 'Контейнеры';

  @override
  String get analyticsTopGenres => 'Популярные жанры';

  @override
  String get analyticsReleaseYears => 'Годы выхода';

  @override
  String get analyticsContentRatings => 'Возрастные рейтинги';

  @override
  String get analyticsRuntimeBuckets => 'Распределение по длительности';

  @override
  String get analyticsFileFormats => 'Форматы файлов';

  @override
  String get analyticsNoData => 'Нет доступных данных.';

  @override
  String get adminServerInfo => 'Сведения о сервере';

  @override
  String get adminRestartPending => 'Требуется перезапуск';

  @override
  String get adminServerPaths => 'Пути сервера';

  @override
  String get adminServerActions => 'Действия с сервером';

  @override
  String get adminRestartServer => 'Перезапустить сервер';

  @override
  String get adminShutdownServer => 'Выключить сервер';

  @override
  String get adminLibraryScanStarted => 'Сканирование библиотек запущено.';

  @override
  String errorGeneric(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Идёт перезагрузка сервера';

  @override
  String get adminServerRebootMessage =>
      'Выполняется перезагрузка сервера, затем перезапустите Moonfin';

  @override
  String get adminActiveSessions => 'Активные сеансы';

  @override
  String get adminSessionsLoadFailed => 'Не удалось загрузить сеансы';

  @override
  String get adminNoActiveSessions => 'Нет активных сеансов';

  @override
  String get adminRecentActivity => 'Недавняя активность';

  @override
  String get adminNoRecentActivity => 'Нет недавней активности';

  @override
  String adminCommandFailed(String error) {
    return 'Не удалось выполнить команду: $error';
  }

  @override
  String get adminSendMessage => 'Отправить сообщение';

  @override
  String get adminMessageTextHint => 'Текст сообщения';

  @override
  String get adminSetVolume => 'Установить громкость';

  @override
  String get sessionPrev => 'Предыдущий';

  @override
  String get sessionRewind => 'Назад';

  @override
  String get sessionForward => 'Вперёд';

  @override
  String get sessionNext => 'Следующий';

  @override
  String get sessionVolumeDown => 'Громкость −';

  @override
  String get sessionVolumeUp => 'Громкость +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Сейчас воспроизводится';

  @override
  String get volume => 'Громкость';

  @override
  String get actions => 'Действия';

  @override
  String get videoCodec => 'Видеокодек';

  @override
  String get audioCodec => 'Аудиокодек';

  @override
  String get hwAccel => 'Аппаратное ускорение';

  @override
  String get completion => 'Прогресс';

  @override
  String get adminClearDates => 'Сбросить даты';

  @override
  String get adminActivitySeverityAll => 'Любой уровень';

  @override
  String get adminActivityDateRange => 'Диапазон дат';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Не удалось загрузить журнал активности: $error';
  }

  @override
  String get adminNoActivityEntries => 'Записей об активности нет';

  @override
  String get adminEditDeviceName => 'Изменить имя устройства';

  @override
  String get adminCustomName => 'Пользовательское имя';

  @override
  String get adminDeviceNameUpdated => 'Имя устройства обновлено.';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Не удалось обновить устройство: $error';
  }

  @override
  String get adminDeleteDevice => 'Удалить устройство';

  @override
  String get adminDeviceDeleted => 'Устройство удалено';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Не удалось удалить устройство: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Удалить устройство «$name»? Пользователю придётся войти на нём заново.';
  }

  @override
  String get adminDeleteAllDevices => 'Удалить все устройства';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Удалить устройства ($count)? Затронутым пользователям придётся войти заново. Текущее устройство удалено не будет.';
  }

  @override
  String get adminDevicesDeletedAll => 'Устройства удалены';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Часть устройств удалена; не удалось удалить: $count.';
  }

  @override
  String get adminDevicesLoadFailed => 'Не удалось загрузить список устройств.';

  @override
  String get adminSearchDevices => 'Поиск устройств';

  @override
  String get adminThisDevice => 'Это устройство';

  @override
  String get adminEditName => 'Переименовать';

  @override
  String get adminLibrariesLoadFailed => 'Не удалось загрузить библиотеки';

  @override
  String get adminNoLibraries => 'Библиотеки не настроены';

  @override
  String get adminScanAllLibraries => 'Сканировать все библиотеки';

  @override
  String get adminAddLibrary => 'Добавить библиотеку';

  @override
  String adminScanFailed(String error) {
    return 'Не удалось запустить сканирование: $error';
  }

  @override
  String get adminRenameLibrary => 'Переименовать библиотеку';

  @override
  String get adminNewName => 'Новое название';

  @override
  String adminLibraryRenamed(String name) {
    return 'Библиотека переименована в «$name»';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Не удалось переименовать: $error';
  }

  @override
  String get adminDeleteLibrary => 'Удалить библиотеку';

  @override
  String adminLibraryDeleted(String name) {
    return 'Библиотека «$name» удалена';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Не удалось удалить библиотеку: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Не удалось добавить путь: $error';
  }

  @override
  String get adminRemovePath => 'Удалить путь';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Удалить «$path» из этой библиотеки?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Не удалось удалить путь: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Не удалось загрузить библиотеку';

  @override
  String get adminNoMediaPaths => 'Пути к медиафайлам не настроены';

  @override
  String get adminAddPath => 'Добавить путь';

  @override
  String get adminBrowseFilesystem => 'Обзор файловой системы сервера:';

  @override
  String get adminPreferredMetadataLanguage => 'Предпочитаемый язык метаданных';

  @override
  String get adminMetadataLanguageHint => 'например: ru, en, de';

  @override
  String get adminMetadataCountryCode => 'Код страны метаданных';

  @override
  String get adminMetadataCountryHint => 'например: RU, US, DE';

  @override
  String get adminLibraryTabPaths => 'Пути';

  @override
  String get adminLibraryTabOptions => 'Параметры';

  @override
  String get adminLibraryTabDownloaders => 'Загрузчики';

  @override
  String get adminLibMetadataSavers => 'Сохранение метаданных';

  @override
  String get adminLibSubtitleDownloaders => 'Загрузчики субтитров';

  @override
  String get adminLibLyricDownloaders => 'Загрузчики текстов песен';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Источники метаданных: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Источники изображений: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Сервер не предоставляет загрузчиков для этого типа библиотеки.';

  @override
  String get adminLibrarySectionGeneral => 'Общие';

  @override
  String get adminLibrarySectionMetadata => 'Метаданные';

  @override
  String get adminLibrarySectionEmbedded => 'Встроенные данные';

  @override
  String get adminLibrarySectionSubtitles => 'Субтитры';

  @override
  String get adminLibrarySectionImages => 'Изображения';

  @override
  String get adminLibrarySectionSeries => 'Сериалы';

  @override
  String get adminLibrarySectionMusic => 'Музыка';

  @override
  String get adminLibrarySectionMovies => 'Фильмы';

  @override
  String get adminLibRealtimeMonitor => 'Мониторинг в реальном времени';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Автоматически отслеживать и обрабатывать изменения файлов.';

  @override
  String get adminLibEnablePhotos => 'Показывать фотографии';

  @override
  String get adminLibSaveLocalMetadata => 'Сохранять обложки в папки с медиа';

  @override
  String get adminLibRefreshInterval => 'Период автообновления метаданных';

  @override
  String get adminLibRefreshNever => 'Никогда';

  @override
  String get adminLibDefault => 'По умолчанию';

  @override
  String get adminLibDisplayTitle => 'Отображение';

  @override
  String get adminLibDisplaySection => 'Отображение библиотеки';

  @override
  String get adminLibFolderView =>
      'Показывать обычные папки с медиа в виде каталога';

  @override
  String get adminLibSpecialsInSeasons =>
      'Показывать спецвыпуски в сезонах, в которых они вышли';

  @override
  String get adminLibGroupMovies => 'Группировать фильмы в коллекции';

  @override
  String get adminLibGroupShows => 'Группировать сериалы в коллекции';

  @override
  String get adminLibExternalSuggestions =>
      'Показывать внешний контент в рекомендациях';

  @override
  String get adminLibDateAddedSection => 'Определение даты добавления';

  @override
  String get adminLibDateAddedLabel => 'Брать дату добавления из';

  @override
  String get adminLibDateAddedImport => 'Даты добавления в библиотеку';

  @override
  String get adminLibDateAddedFile => 'Даты создания файла';

  @override
  String get adminLibMetadataTitle => 'Метаданные и изображения';

  @override
  String get adminLibMetadataLangSection => 'Предпочитаемый язык метаданных';

  @override
  String get adminLibChaptersSection => 'Главы';

  @override
  String get adminLibDummyChapterDuration =>
      'Длительность автоматических глав (сек)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Интервал создания глав для файлов без разметки. 0 — отключить.';

  @override
  String get adminLibChapterImageResolution => 'Разрешение миниатюр глав';

  @override
  String get adminLibNfoTitle => 'Настройки NFO';

  @override
  String get adminLibNfoHelp =>
      'Метаданные NFO совместимы с Kodi и аналогичными медиаплеерами. Настройки применяются ко всем библиотекам с сохранением NFO.';

  @override
  String get adminLibKodiUser =>
      'Пользователь, чья история просмотра сохраняется в файлы NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Сохранять пути к изображениям в файлах NFO';

  @override
  String get adminLibPathSubstitution =>
      'Включить подстановку путей для изображений в NFO';

  @override
  String get adminLibExtraThumbs =>
      'Копировать изображения extrafanart в папку extrathumbs';

  @override
  String get adminLibNone => 'Нет';

  @override
  String adminLibRefreshDays(int days) {
    return '$days дн.';
  }

  @override
  String get adminLibEmbeddedTitles => 'Использовать встроенные названия';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Использовать встроенные названия для дополнений';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Использовать встроенные сведения об эпизодах';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Разрешить встроенные субтитры';

  @override
  String get adminLibEmbeddedAllowAll => 'Разрешить все';

  @override
  String get adminLibEmbeddedAllowText => 'Только текстовые';

  @override
  String get adminLibEmbeddedAllowImage => 'Только графические';

  @override
  String get adminLibEmbeddedAllowNone => 'Нет';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Не скачивать, если уже есть встроенные субтитры';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Не скачивать, если язык звука совпадает с языком субтитров';

  @override
  String get adminLibRequirePerfectMatch =>
      'Требовать точного совпадения (по хешу)';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Сохранять субтитры в папки с медиа';

  @override
  String get adminLibChapterImageExtraction => 'Извлекать миниатюры глав';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Извлекать миниатюры глав во время сканирования библиотеки';

  @override
  String get adminLibTrickplayExtraction => 'Создавать изображения Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Создавать изображения Trickplay во время сканирования библиотеки';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Сохранять изображения trickplay в папки с медиа';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Автоматически объединять сериалы из разных папок';

  @override
  String get adminLibSeasonZeroName =>
      'Название нулевого сезона (спецвыпусков)';

  @override
  String get adminLibLufsScan =>
      'Включить анализ LUFS для выравнивания громкости';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Предпочитать нестандартный тег исполнителя';

  @override
  String get adminLibAutoAddToCollection =>
      'Автоматически добавлять фильмы в коллекции';

  @override
  String get adminLibraryNameRequired => 'Укажите название библиотеки.';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Не удалось создать библиотеку: $error';
  }

  @override
  String get adminLibraryName => 'Название библиотеки';

  @override
  String get adminSelectedPaths => 'Выбранные пути:';

  @override
  String get adminCreateLibrary => 'Создать библиотеку';

  @override
  String get paths => 'Пути:';

  @override
  String get adminDisableUser => 'Отключить пользователя';

  @override
  String get adminEnableUser => 'Включить пользователя';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Отключить пользователя «$name»? Он не сможет войти в систему.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Включить пользователя «$name»? Он снова сможет входить в систему.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Пользователь «$name» отключён';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Пользователь «$name» включён';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Не удалось обновить политику пользователя: $error';
  }

  @override
  String get adminUsersLoadFailed =>
      'Не удалось загрузить список пользователей.';

  @override
  String get adminSearchUsers => 'Поиск пользователей';

  @override
  String get adminEditUser => 'Изменить пользователя';

  @override
  String get adminAddUser => 'Добавить пользователя';

  @override
  String adminUserCreateFailed(String error) {
    return 'Не удалось создать пользователя: $error';
  }

  @override
  String get adminCreateUser => 'Создать пользователя';

  @override
  String get adminPasswordOptional => 'Пароль (необязательно)';

  @override
  String get adminUsernameRequired => 'Имя пользователя не может быть пустым';

  @override
  String adminSaveFailed(String error) {
    return 'Не удалось сохранить: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Пароли не совпадают';

  @override
  String adminFailed(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get adminUserLoadFailed => 'Не удалось загрузить данные пользователя';

  @override
  String get adminDeleteUser => 'Удалить пользователя';

  @override
  String get admin => 'Админ';

  @override
  String get adminFullAccessWarning =>
      'Администраторы имеют полный доступ к серверу. Выдавайте эти права с осторожностью.';

  @override
  String get administrator => 'Администратор';

  @override
  String get adminHiddenUser => 'Скрытый пользователь';

  @override
  String get adminAllowMediaPlayback => 'Разрешить воспроизведение медиа';

  @override
  String get adminAllowAudioTranscoding => 'Разрешить транскодирование звука';

  @override
  String get adminAllowVideoTranscoding => 'Разрешить транскодирование видео';

  @override
  String get adminAllowRemuxing => 'Разрешить ремуксинг (смену контейнера)';

  @override
  String get adminForceRemoteTranscoding =>
      'Принудительно транскодировать удалённые источники';

  @override
  String get adminAllowContentDownloading => 'Разрешить загрузку контента';

  @override
  String get adminAllowPublicSharing => 'Разрешить общий доступ';

  @override
  String get adminAllowRemoteControl =>
      'Разрешить удалённое управление другими пользователями';

  @override
  String get adminAllowSharedDeviceControl =>
      'Разрешить управление общими устройствами';

  @override
  String get adminAllowRemoteAccess => 'Разрешить удалённый доступ';

  @override
  String get adminLeaveEmptyNoLimit =>
      'Оставьте пустым, чтобы снять ограничение';

  @override
  String get adminMaxActiveSessions => 'Максимум активных сеансов';

  @override
  String get adminAllowLiveTvAccess => 'Разрешить доступ к прямому эфиру';

  @override
  String get adminAllowLiveTvManagement => 'Разрешить управление прямым эфиром';

  @override
  String get adminAllowCollectionManagement =>
      'Разрешить управление коллекциями';

  @override
  String get adminAllowSubtitleManagement => 'Разрешить управление субтитрами';

  @override
  String get adminAllowLyricManagement => 'Разрешить управление текстами песен';

  @override
  String get adminEnableAllLibraryAccess =>
      'Разрешить доступ ко всем библиотекам';

  @override
  String get adminChangePassword => 'Изменить пароль';

  @override
  String get adminNewPassword => 'Новый пароль';

  @override
  String get adminConfirmPassword => 'Подтвердите пароль';

  @override
  String get adminSetPassword => 'Задать пароль';

  @override
  String get adminResetPassword => 'Сбросить пароль';

  @override
  String get adminPasswordReset => 'Сброс пароля';

  @override
  String get adminPasswordUpdated => 'Пароль обновлён';

  @override
  String get adminUserSettings => 'Настройки пользователя';

  @override
  String get adminLibraryAccess => 'Доступ к библиотекам';

  @override
  String get adminEnableAllDevices => 'Разрешить доступ ко всем устройствам';

  @override
  String get adminEnableAllChannels => 'Включить доступ ко всем каналам';

  @override
  String get adminParentalControl => 'Родительский контроль';

  @override
  String get adminMaxParentalRating =>
      'Максимальный разрешённый возрастной рейтинг';

  @override
  String get adminMaxParentalRatingHint =>
      'Контент с рейтингом выше выбранного будет скрыт от этого пользователя.';

  @override
  String get adminParentalRatingNone => 'Нет';

  @override
  String get adminBlockUnratedItems =>
      'Блокировать контент без рейтинга или с неизвестным рейтингом';

  @override
  String get adminUnratedBook => 'Книги';

  @override
  String get adminUnratedChannelContent => 'Передачи каналов';

  @override
  String get adminUnratedLiveTvChannel => 'Каналы прямого эфира';

  @override
  String get adminUnratedMovie => 'Фильмы';

  @override
  String get adminUnratedMusic => 'Музыка';

  @override
  String get adminUnratedTrailer => 'Трейлеры';

  @override
  String get adminUnratedSeries => 'Сериалы';

  @override
  String get adminAccessSchedules => 'Расписание доступа';

  @override
  String get adminAccessSchedulesHint =>
      'Разрешать доступ только в указанные интервалы. Если расписание не задано, доступ открыт круглосуточно.';

  @override
  String get adminAddSchedule => 'Добавить расписание';

  @override
  String get adminScheduleDay => 'День';

  @override
  String get adminScheduleStart => 'Начало';

  @override
  String get adminScheduleEnd => 'Окончание';

  @override
  String get adminDayEveryday => 'Ежедневно';

  @override
  String get adminDayWeekday => 'Будни';

  @override
  String get adminDayWeekend => 'Выходные';

  @override
  String get adminDaySunday => 'Воскресенье';

  @override
  String get adminDayMonday => 'Понедельник';

  @override
  String get adminDayTuesday => 'Вторник';

  @override
  String get adminDayWednesday => 'Среда';

  @override
  String get adminDayThursday => 'Четверг';

  @override
  String get adminDayFriday => 'Пятница';

  @override
  String get adminDaySaturday => 'Суббота';

  @override
  String get adminAllowedTags => 'Разрешённые теги';

  @override
  String get adminAllowedTagsHint =>
      'Показывать только контент с этими тегами. Оставьте пустым, чтобы разрешить весь контент.';

  @override
  String get adminBlockedTags => 'Заблокированные теги';

  @override
  String get adminBlockedTagsHint =>
      'Скрывать от пользователя контент с этими тегами.';

  @override
  String get adminAddTag => 'Добавить тег';

  @override
  String get adminAuthProvider => 'Провайдер аутентификации';

  @override
  String get adminPasswordResetProvider => 'Провайдер сброса пароля';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Максимум неудачных попыток входа до блокировки';

  @override
  String get adminLoginAttemptsHint =>
      '0 — по умолчанию, −1 — отключить блокировку.';

  @override
  String get adminSyncPlayAccess => 'Доступ к SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Разрешить создавать группы и присоединяться к ним';

  @override
  String get adminSyncPlayJoin => 'Разрешить только присоединяться к группам';

  @override
  String get adminSyncPlayNone => 'Нет доступа';

  @override
  String get adminContentDeletionFolders => 'Разрешить удаление контента из';

  @override
  String get adminResetPasswordWarning =>
      'Пароль будет удалён. Пользователь сможет входить без пароля.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Сервер вернул код HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Удалить пользователя «$name»?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Пользователь «$name» удалён';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Не удалось удалить пользователя: $error';
  }

  @override
  String get adminCreateApiKey => 'Создать ключ API';

  @override
  String get adminAppName => 'Название приложения';

  @override
  String get adminApiKeyCreated => 'Ключ API создан';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ключ создан, но сервер не вернул токен. Проверьте список ключей API на сервере.';

  @override
  String get adminKeyCopied => 'Ключ скопирован в буфер обмена';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Не удалось создать ключ: $error';
  }

  @override
  String get adminKeyTokenMissing => 'В ответе сервера отсутствует токен ключа';

  @override
  String get adminRevokeApiKey => 'Отозвать ключ API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Отозвать ключ для «$name»?';
  }

  @override
  String get adminApiKeyRevoked => 'Ключ API отозван';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Не удалось отозвать ключ: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Не удалось загрузить ключи API.';

  @override
  String get adminApiKeysTitle => 'Ключи API';

  @override
  String get adminCreateKey => 'Создать ключ';

  @override
  String get adminNoApiKeys => 'Ключи API не найдены';

  @override
  String get adminUnknownApp => 'Неизвестное приложение';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Токен: $token\\nСоздан: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Создать резервную копию';

  @override
  String get adminBackupDatabase => 'База данных';

  @override
  String get adminBackupDatabaseAlways => 'Включается всегда';

  @override
  String get adminBackupMetadata => 'Метаданные';

  @override
  String get adminBackupSubtitles => 'Субтитры';

  @override
  String get adminBackupTrickplay => 'Изображения Trickplay';

  @override
  String get adminCreatingBackup => 'Создание резервной копии...';

  @override
  String get adminBackupCreated => 'Резервная копия создана';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Не удалось создать резервную копию: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'В ответе сервера отсутствует путь к резервной копии';

  @override
  String adminBackupManifest(String name) {
    return 'Манифест: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Не удалось загрузить манифест: $error';
  }

  @override
  String get adminConfirmRestore => 'Подтвердить восстановление';

  @override
  String get adminRestoringBackup => 'Восстановление из резервной копии...';

  @override
  String adminRestoreFailed(String error) {
    return 'Не удалось восстановить резервную копию: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Не удалось загрузить резервные копии';

  @override
  String get adminCreateBackup => 'Создать резервную копию';

  @override
  String get adminNoBackups => 'Резервные копии не найдены';

  @override
  String get adminViewDetails => 'Подробнее';

  @override
  String get restore => 'Восстановить';

  @override
  String get adminLogsLoadFailed => 'Не удалось загрузить журналы сервера.';

  @override
  String get adminNoLogFiles => 'Файлы журналов не найдены';

  @override
  String get adminLogCopied => 'Журнал скопирован в буфер обмена';

  @override
  String get adminSaveLogFile => 'Сохранить файл журнала';

  @override
  String adminSavedTo(String path) {
    return 'Сохранено в $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Не удалось сохранить файл: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Не удалось загрузить $fileName';
  }

  @override
  String get adminSearchInLog => 'Поиск по журналу';

  @override
  String get adminNoMatchingLines => 'Совпадений не найдено';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Не удалось загрузить задачи: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Запланированные задачи не найдены';

  @override
  String get adminNoTasksMatchFilter =>
      'Нет задач, соответствующих текущему фильтру.';

  @override
  String adminTaskStartFailed(String error) {
    return 'Не удалось запустить задачу: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Не удалось остановить задачу: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Не удалось загрузить задачу: $error';
  }

  @override
  String get adminRunNow => 'Запустить сейчас';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Не удалось удалить триггер: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Не удалось добавить триггер: $error';
  }

  @override
  String get adminLastExecution => 'Последний запуск';

  @override
  String get adminTriggers => 'Триггеры';

  @override
  String get adminAddTrigger => 'Добавить триггер';

  @override
  String get adminNoTriggers => 'Триггеры не настроены';

  @override
  String get adminTriggerType => 'Тип триггера';

  @override
  String get adminNoLimit => 'Без ограничений';

  @override
  String adminHours(String hours) {
    return '$hours ч';
  }

  @override
  String get adminDayOfWeek => 'День недели';

  @override
  String get adminSearchPlugins => 'Поиск плагинов...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Не удалось переключить состояние плагина: $error';
  }

  @override
  String get adminUninstallPlugin => 'Удалить плагин';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Удалить плагин «$name»?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Не удалось удалить плагин: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Не удалось установить пакет: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Не удалось установить обновление: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Не удалось загрузить плагины: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Нет плагинов, соответствующих запросу';

  @override
  String get adminNoPluginsInstalled => 'Плагины не установлены';

  @override
  String adminInstallUpdate(String version) {
    return 'Установить обновление (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Не удалось загрузить каталог: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Нет пакетов, соответствующих запросу';

  @override
  String get adminNoPackagesAvailable => 'Нет доступных пакетов';

  @override
  String get adminExperimentalIntegration => 'Экспериментальная функция';

  @override
  String get adminExperimentalWarning =>
      'Интеграция настроек плагинов всё ещё экспериментальная. Некоторые страницы настроек могут отображаться некорректно.';

  @override
  String get continueAction => 'Продолжить';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'Плагин «$name» будет удалён после перезапуска сервера';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Не удалось удалить: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Обновление «$name» до v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Не удалось загрузить плагин: $error';
  }

  @override
  String get adminPluginNotFound => 'Плагин не найден';

  @override
  String adminPluginVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get adminEnablePlugin => 'Включить плагин';

  @override
  String get adminPluginSettingsPage => 'Страница настроек плагина';

  @override
  String get adminRevisionHistory => 'История изменений';

  @override
  String get adminNoChangelog => 'Список изменений недоступен.';

  @override
  String get adminRemoveRepository => 'Удалить репозиторий';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Не удалось сохранить репозитории: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Не удалось загрузить репозитории: $error';
  }

  @override
  String get adminRepositoryNameHint => 'например: Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'URL репозитория';

  @override
  String get adminAddEntry => 'Добавить запись';

  @override
  String get adminInvalidUrl => 'Некорректный URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Не удалось загрузить настройки плагина: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Не удалось открыть $uri';
  }

  @override
  String get adminOpenInBrowser => 'Открыть в браузере';

  @override
  String get adminOpenExternally => 'Открыть во внешнем приложении';

  @override
  String get adminGeneralSettings => 'Общие настройки';

  @override
  String get adminServerName => 'Имя сервера';

  @override
  String get adminPreferredMetadataCountry =>
      'Предпочтительная страна метаданных';

  @override
  String get adminCachePath => 'Путь к кэшу';

  @override
  String get adminMetadataPath => 'Путь метаданных';

  @override
  String get adminLibraryScanConcurrency => 'Потоки сканирования библиотек';

  @override
  String get adminParallelImageEncodingLimit =>
      'Лимит параллельной обработки изображений';

  @override
  String get adminSlowResponseThreshold => 'Порог медленного ответа (мс)';

  @override
  String get adminBrandingLoadFailed =>
      'Не удалось загрузить настройки оформления.';

  @override
  String get adminLoginDisclaimer => 'Текст на экране входа';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML-код, отображаемый под формой входа';

  @override
  String get adminCustomCss => 'Пользовательский CSS';

  @override
  String get adminCustomCssHint => 'Собственный CSS для веб-интерфейса';

  @override
  String get adminEnableSplashScreen => 'Включить заставку при входе';

  @override
  String get adminStreamingLoadFailed =>
      'Не удалось загрузить настройки потоковой передачи.';

  @override
  String get adminStreamingDescription =>
      'Задайте глобальное ограничение битрейта для удалённых подключений.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Лимит битрейта удалённого клиента (Мбит/с)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Оставьте пустым или укажите 0 для снятия ограничения';

  @override
  String get adminPlaybackLoadFailed =>
      'Не удалось загрузить настройки воспроизведения.';

  @override
  String get adminHardwareAcceleration => 'Аппаратное ускорение';

  @override
  String get adminVaapiDevice => 'Устройство VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Включить аппаратное кодирование';

  @override
  String get adminEnableHardwareDecoding =>
      'Включить аппаратное декодирование для:';

  @override
  String get adminEncodingThreads => 'Потоки кодирования';

  @override
  String get adminAutomatic => '0 = автоматически';

  @override
  String get adminTranscodingTempPath => 'Временная папка транскодирования';

  @override
  String get adminEnableFallbackFont => 'Включить резервный шрифт';

  @override
  String get adminFallbackFontPath => 'Путь к резервному шрифту';

  @override
  String get adminAllowSegmentDeletion => 'Разрешить удаление сегментов';

  @override
  String get adminSegmentKeepSeconds => 'Хранение сегментов (сек)';

  @override
  String get adminThrottleBuffering => 'Ограничивать буферизацию транскодера';

  @override
  String get adminTrickplayLoadFailed =>
      'Не удалось загрузить настройки Trickplay';

  @override
  String get adminEnableHardwareAcceleration => 'Включить аппаратное ускорение';

  @override
  String get adminEnableKeyFrameExtraction => 'Извлекать только ключевые кадры';

  @override
  String get adminKeyFrameSubtitle => 'Быстрее, но ниже точность перемотки';

  @override
  String get adminScanBehavior => 'Режим сканирования';

  @override
  String get adminProcessPriority => 'Приоритет процесса';

  @override
  String get adminImageSettings => 'Параметры изображений';

  @override
  String get adminIntervalMs => 'Интервал (мс)';

  @override
  String get adminCaptureFrameSubtitle => 'Как часто захватывать кадры';

  @override
  String get adminWidthResolutions => 'Ширина кадров';

  @override
  String get adminTileWidth => 'Ширина плитки';

  @override
  String get adminTileHeight => 'Высота плитки';

  @override
  String get adminQualitySubtitle =>
      'Меньшие значения = выше качество и больше размер файлов.';

  @override
  String get adminProcessThreads => 'Потоки обработки';

  @override
  String get adminResumeLoadFailed =>
      'Не удалось загрузить настройки возобновления.';

  @override
  String get adminResumeDescription =>
      'Укажите пороги, при которых контент считается начатым или полностью просмотренным.';

  @override
  String get adminMinResumePercentage =>
      'Минимальный процент для сохранения позиции';

  @override
  String get adminMinResumeSubtitle =>
      'Прогресс сохраняется только после просмотра указанного процента.';

  @override
  String get adminMaxResumePercentage =>
      'Максимальный процент для сохранения позиции';

  @override
  String get adminMaxResumeSubtitle =>
      'После этого порога контент считается полностью просмотренным.';

  @override
  String get adminMinResumeDuration =>
      'Минимальная длительность для возобновления (сек)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Файлы короче этого значения всегда запускаются сначала.';

  @override
  String get adminMinAudiobookResume =>
      'Минимальный процент возобновления аудиокниг';

  @override
  String get adminMaxAudiobookResume =>
      'Максимальный процент возобновления аудиокниг';

  @override
  String get adminNetworkingLoadFailed =>
      'Не удалось загрузить сетевые настройки.';

  @override
  String get adminNetworkingWarning =>
      'Изменение сетевых настроек может потребовать перезапуска сервера.';

  @override
  String get adminEnableRemoteAccess => 'Разрешить удалённый доступ';

  @override
  String get ports => 'Порты';

  @override
  String get adminHttpPort => 'Порт HTTP';

  @override
  String get adminHttpsPort => 'Порт HTTPS';

  @override
  String get adminPublicHttpsPort => 'Внешний порт HTTPS';

  @override
  String get adminBaseUrl => 'Базовый URL';

  @override
  String get adminBaseUrlHint => 'например: /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Включить HTTPS';

  @override
  String get adminLocalNetwork => 'Локальная сеть';

  @override
  String get adminLocalNetworkAddresses => 'Адреса локальной сети';

  @override
  String get adminKnownProxies => 'Доверенные прокси';

  @override
  String get adminRemoteIpFilter => 'Фильтр удалённых IP';

  @override
  String get adminRemoteIpFilterEntries => 'Фильтр удалённых IP';

  @override
  String get adminCertificatePath => 'Путь к сертификату';

  @override
  String get whitelist => 'Белый список';

  @override
  String get blacklist => 'Чёрный список';

  @override
  String get notSet => 'Не задано';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Не удалось загрузить метаданные: $error';
  }

  @override
  String get adminRefreshMetadata => 'Обновить метаданные';

  @override
  String get recursive => 'Рекурсивный';

  @override
  String get adminReplaceAllMetadata => 'Заменить все метаданные';

  @override
  String get adminMetadataRefreshRequested =>
      'Запрос на обновление метаданных отправлен';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Не удалось обновить метаданные: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Совпадений в сети не найдено';

  @override
  String get adminRemoteResults => 'Результаты поиска в сети';

  @override
  String get adminRemoteMetadataApplied => 'Метаданные из сети применены';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Ошибка поиска в сети: $error';
  }

  @override
  String get adminUpdateContentType => 'Изменить тип контента';

  @override
  String get adminContentType => 'Тип контента';

  @override
  String get adminContentTypeUpdated => 'Тип контента обновлён.';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Не удалось изменить тип контента: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Не удалось загрузить редактор метаданных.';

  @override
  String get adminNoPeopleEntries => 'Записей о людях нет';

  @override
  String get adminNoExternalIds => 'Внешние идентификаторы отсутствуют';

  @override
  String adminImageUpdated(String imageType) {
    return 'Изображение «$imageType» обновлено';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Не удалось скачать изображение: $error';
  }

  @override
  String get adminUnsupportedImageFormat =>
      'Неподдерживаемый формат изображения';

  @override
  String get adminImageReadFailed =>
      'Не удалось прочитать выбранное изображение.';

  @override
  String adminImageUploaded(String imageType) {
    return 'Изображение «$imageType» загружено';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Не удалось загрузить изображение: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Удалить изображение «$imageType»';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Изображение «$imageType» удалено';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Не удалось удалить изображение: $error';
  }

  @override
  String get adminAllProviders => 'Все источники';

  @override
  String get adminNoRemoteImages => 'Изображения в сети не найдены';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Не удалось найти тюнеры: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U-тюнер';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Файл или URL';

  @override
  String get adminTunerIpAddress => 'IP-адрес тюнера';

  @override
  String get adminTunerFriendlyName => 'Отображаемое имя';

  @override
  String get adminTunerUserAgent => 'User-Agent';

  @override
  String get adminTunerCount => 'Лимит одновременных потоков';

  @override
  String get adminTunerCountHelp =>
      'Максимальное количество потоков, которое тюнер поддерживает одновременно. 0 — без ограничений.';

  @override
  String get adminTunerFallbackBitrate =>
      'Запасной максимальный битрейт потока';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Импортировать только избранные каналы';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Разрешить аппаратное транскодирование';

  @override
  String get adminTunerAllowFmp4 =>
      'Разрешить контейнер fMP4 при транскодировании';

  @override
  String get adminTunerAllowStreamSharing =>
      'Разрешить совместное использование потока';

  @override
  String get adminTunerEnableStreamLooping => 'Включить зацикливание потока';

  @override
  String get adminTunerIgnoreDts => 'Игнорировать DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Считывать поток с исходной частотой кадров';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Файл или URL';

  @override
  String get adminXmltvMoviePrefix => 'Префикс фильмов';

  @override
  String get adminXmltvMovieCategories => 'Категории фильмов';

  @override
  String get adminXmltvCategoriesHelp =>
      'Разделяйте категории вертикальной чертой (|).';

  @override
  String get adminXmltvKidsCategories => 'Детские категории';

  @override
  String get adminXmltvNewsCategories => 'Новостные категории';

  @override
  String get adminXmltvSportsCategories => 'Спортивные категории';

  @override
  String get adminSdUsername => 'Имя пользователя';

  @override
  String get adminSdPassword => 'Пароль';

  @override
  String get adminSdCountry => 'Страна';

  @override
  String get adminSdCountrySelect => 'Выберите страну';

  @override
  String get adminSdPostalCode => 'Почтовый индекс';

  @override
  String get adminEnableAllTuners => 'Включить все тюнеры';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Не удалось удалить тюнер: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Не удалось удалить источник: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Папка для записей сериалов';

  @override
  String get adminMovieRecordingPath => 'Папка для записи фильмов';

  @override
  String get adminGuideDaysAuto => 'Автоматически';

  @override
  String get adminRecordingPostProcessor => 'Путь к скрипту постобработки';

  @override
  String get adminRecordingPostProcessorArgs => 'Аргументы постобработчика';

  @override
  String get adminSaveRecordingNfo => 'Сохранять NFO-файлы для записей';

  @override
  String get adminSaveRecordingImages => 'Сохранять изображения записей';

  @override
  String get adminLiveTvSectionPaths => 'Папки для записей';

  @override
  String get adminLiveTvSectionPostProcessing => 'Постобработка';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Не удалось сохранить настройки: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Не удалось загрузить раздел управления прямым эфиром.';

  @override
  String get adminTunerDevices => 'Устройства тюнеров';

  @override
  String get adminNoTunerHosts => 'Тюнеры не настроены';

  @override
  String get adminGuideProviders => 'Источники телепрограммы';

  @override
  String get adminGuideRefreshStarted => 'Обновление телепрограммы запущено';

  @override
  String get adminGuideRefreshUnavailable =>
      'Задача обновления телепрограммы недоступна на этом сервере.';

  @override
  String get adminNoListingProviders => 'Источники телепрограммы не настроены';

  @override
  String get adminSettingsSaved => 'Настройки сохранены.';

  @override
  String get adminBackupsNotAvailable =>
      'Резервное копирование недоступно в этой сборке сервера.';

  @override
  String get adminRestoreWarning1 =>
      'При восстановлении ВСЕ текущие данные сервера будут заменены данными из резервной копии.';

  @override
  String get adminRestoreWarning2 =>
      'Текущие настройки сервера, пользователи и данные библиотек будут перезаписаны.';

  @override
  String get adminRestoreWarning3 =>
      'После восстановления сервер перезагрузится.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Восстановить резервную копию «$name» сейчас?';
  }

  @override
  String get adminBackupsTitle => 'Резервные копии';

  @override
  String get adminUnknownDate => 'Дата неизвестна';

  @override
  String get adminUnnamedBackup => 'Резервная копия без названия';

  @override
  String get adminApply => 'Применить';

  @override
  String get adminLogsTitle => 'Журналы сервера';

  @override
  String get adminLogsNewestFirst => 'Новейшие сначала';

  @override
  String get adminLogsOldestFirst => 'Сначала старые';

  @override
  String get adminLogsJustNow => 'Только что';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes мин назад';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours ч назад';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days дн. назад';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Не удалось загрузить $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return 'Совпадений: $count';
  }

  @override
  String get adminLogViewerNoMatches => 'Совпадений не найдено';

  @override
  String get adminMetadataEditorTitle => 'Редактор метаданных';

  @override
  String get adminMetadataIdentify => 'Определить';

  @override
  String get adminMetadataType => 'Тип';

  @override
  String get adminMetadataDetails => 'Сведения';

  @override
  String get adminMetadataExternalIds => 'Внешние идентификаторы';

  @override
  String get adminMetadataImages => 'Изображения';

  @override
  String get adminMetadataFieldTitle => 'Название';

  @override
  String get adminMetadataFieldSortTitle => 'Название для сортировки';

  @override
  String get adminMetadataFieldOriginalTitle => 'Оригинальное название';

  @override
  String get adminMetadataFieldPremiereDate => 'Дата премьеры (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldEndDate => 'Дата окончания (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldProductionYear => 'Год выпуска';

  @override
  String get adminMetadataFieldOfficialRating => 'Возрастной рейтинг';

  @override
  String get adminMetadataFieldCommunityRating => 'Оценка сообщества';

  @override
  String get adminMetadataFieldCriticRating => 'Оценка критиков';

  @override
  String get adminMetadataFieldCustomRating => 'Пользовательский рейтинг';

  @override
  String get adminMetadataFieldTagline => 'Слоган';

  @override
  String get adminMetadataFieldOverview => 'Описание';

  @override
  String get adminMetadataFieldDisplayOrder => 'Порядок отображения';

  @override
  String get adminMetadataDisplayOrderAired => 'По дате эфира';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'По первой дате эфира';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Абсолютный';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Цифровой';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Сюжетная арка';

  @override
  String get adminMetadataDisplayOrderProduction => 'Производственный';

  @override
  String get adminMetadataDisplayOrderTv => 'ТВ (по сезонам)';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Альтернативный';

  @override
  String get adminMetadataDisplayOrderRegional => 'Региональный';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Альтернативный DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'По дате изменения';

  @override
  String get adminMetadataDisplayOrderSortName => 'По названию для сортировки';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'По дате выхода';

  @override
  String get adminMetadataSettings => 'Настройки метаданных';

  @override
  String get adminMetadataDownloadLanguage => 'Предпочитаемый язык загрузки';

  @override
  String get adminMetadataCountryRegion => 'Страна / регион';

  @override
  String get adminMetadataInheritHelp =>
      'Оставьте «По умолчанию», чтобы наследовать настройку от родительского элемента или сервера.';

  @override
  String get adminMetadataField3DFormat => 'Формат 3D';

  @override
  String get adminMetadataPersonKindActor => 'Актёр';

  @override
  String get adminMetadataPersonKindDirector => 'Режиссёр';

  @override
  String get adminMetadataPersonKindComposer => 'Композитор';

  @override
  String get adminMetadataPersonKindWriter => 'Сценарист';

  @override
  String get adminMetadataPersonKindGuestStar => 'Приглашённая звезда';

  @override
  String get adminMetadataPersonKindProducer => 'Продюсер';

  @override
  String get adminMetadataPersonKindConductor => 'Дирижёр';

  @override
  String get adminMetadataPersonKindLyricist => 'Автор текста';

  @override
  String get adminMetadataPersonKindArranger => 'Аранжировщик';

  @override
  String get adminMetadataPersonKindEngineer => 'Звукоинженер';

  @override
  String get adminMetadataPersonKindMixer => 'Инженер сведения';

  @override
  String get adminMetadataPersonKindRemixer => 'Ремиксер';

  @override
  String get adminMetadataPersonKindCreator => 'Создатель';

  @override
  String get adminMetadataPersonKindArtist => 'Исполнитель';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Исполнитель альбома';

  @override
  String get adminMetadataPersonKindAuthor => 'Автор';

  @override
  String get adminMetadataPersonKindIllustrator => 'Иллюстратор';

  @override
  String get adminMetadataPersonKindPenciller => 'Художник карандаша';

  @override
  String get adminMetadataPersonKindInker => 'Контуровщик';

  @override
  String get adminMetadataPersonKindColorist => 'Колорист';

  @override
  String get adminMetadataPersonKindLetterer => 'Шрифтовик';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Художник обложки';

  @override
  String get adminMetadataPersonKindEditor => 'Редактор';

  @override
  String get adminMetadataPersonKindTranslator => 'Переводчик';

  @override
  String get adminMetadataPersonKindNarrator => 'Чтец';

  @override
  String get adminMetadataAirDays => 'Дни выхода в эфир';

  @override
  String get adminMetadataLockItem =>
      'Заблокировать элемент от будущих изменений метаданных';

  @override
  String get adminMetadataEnabledFields => 'Разблокированные поля';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Снимите отметку с поля, чтобы защитить его от перезаписи.';

  @override
  String get adminMetadataLockFieldName => 'Название';

  @override
  String get adminMetadataLockFieldOverview => 'Обзор';

  @override
  String get adminMetadataLockFieldGenres => 'Жанры';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Возрастной рейтинг';

  @override
  String get adminMetadataLockFieldCast => 'Актёры';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Места съёмок';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Место рождения';

  @override
  String get adminMetadataLockFieldRuntime => 'Длительность';

  @override
  String get adminMetadataLockFieldStudios => 'Студии';

  @override
  String get adminMetadataLockFieldTags => 'Теги';

  @override
  String get adminMetadataGenres => 'Жанры';

  @override
  String get adminMetadataTags => 'Теги';

  @override
  String get adminMetadataStudios => 'Студии';

  @override
  String get adminMetadataPeople => 'Люди';

  @override
  String get adminMetadataAddGenre => 'Добавить жанр';

  @override
  String get adminMetadataAddTag => 'Добавить тег';

  @override
  String get adminMetadataAddStudio => 'Добавить студию';

  @override
  String get adminMetadataAddPerson => 'Добавить персону';

  @override
  String get adminMetadataEditPerson => 'Изменить персону';

  @override
  String get adminMetadataRole => 'Роль';

  @override
  String get adminMetadataImagePrimary => 'Основное';

  @override
  String get adminMetadataImageBackdrop => 'Фон';

  @override
  String get adminMetadataImageLogo => 'Логотип';

  @override
  String get adminMetadataImageBanner => 'Баннер';

  @override
  String get adminMetadataImageThumb => 'Миниатюра';

  @override
  String get adminMetadataProvider => 'Источник';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Изображение «$imageType» обновлено';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Изображение «$imageType» загружено';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Изображение «$imageType» удалено';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Не удалось скачать изображение: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Не удалось прочитать выбранное изображение.';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Не удалось загрузить изображение: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Удалить изображение «$imageType»';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Текущее изображение будет удалено у этого элемента.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Не удалось удалить изображение: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Выбрать изображение «$imageType»';
  }

  @override
  String get adminMetadataUpload => 'Загрузить';

  @override
  String get adminMetadataUpdate => 'Обновить';

  @override
  String get adminMetadataRemoteImage => 'Изображение из сети';

  @override
  String get adminPluginsInstalled => 'Установленные';

  @override
  String get adminPluginsCatalog => 'Каталог';

  @override
  String get adminPluginsActive => 'Активен';

  @override
  String get adminPluginsRestart => 'Перезапуск';

  @override
  String get adminPluginsRestartRequired => 'Требуется перезапуск';

  @override
  String get adminPluginsNoSearchResults =>
      'Нет плагинов, соответствующих запросу';

  @override
  String get adminPluginsNoneInstalled => 'Плагины не установлены';

  @override
  String get adminPluginsNoneActive => 'Нет активных плагинов';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Нет плагинов, ожидающих перезапуска сервера';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Доступно обновление: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Доступно обновление';

  @override
  String get adminPluginsPendingRemoval => 'Будет удалён после перезапуска';

  @override
  String get adminPluginsChangesPending =>
      'Изменения вступят в силу после перезапуска';

  @override
  String get adminPluginsEnable => 'Включить';

  @override
  String get adminPluginsDisable => 'Отключить';

  @override
  String get adminPluginsInstallUpdate => 'Установить обновление';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Установить обновление (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Нет пакетов, соответствующих запросу';

  @override
  String get adminPluginsCatalogEmpty => 'Нет доступных пакетов';

  @override
  String adminPluginsInstalling(String name) {
    return 'Установка «$name»...';
  }

  @override
  String get adminPluginDetailExperimental => 'Экспериментальная функция';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Поддержка страниц настроек плагинов всё ещё экспериментальная. Некоторые поля или элементы могут отображаться некорректно.';

  @override
  String get adminPluginDetailToggle404 =>
      'Не удалось переключить состояние плагина: сервер не нашёл эту версию плагина. Попробуйте обновить список плагинов и повторить попытку.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Не удалось переключить состояние плагина. Подробности смотрите в журналах сервера.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Настройки «$name»';
  }

  @override
  String get adminPluginDetailDetails => 'Сведения';

  @override
  String get adminPluginDetailDeveloper => 'Разработчик';

  @override
  String get adminPluginDetailRepository => 'Репозиторий';

  @override
  String get adminPluginDetailBundled => 'Встроенный';

  @override
  String get adminPluginDetailEnablePlugin => 'Включить плагин';

  @override
  String get adminPluginDetailRestartRequired =>
      'Для применения изменений требуется перезапуск сервера.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Этот плагин будет удалён после перезапуска сервера.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Этот плагин работает со сбоями и может функционировать некорректно.';

  @override
  String get adminPluginDetailNotSupported =>
      'Этот плагин не поддерживается текущей версией сервера.';

  @override
  String get adminPluginDetailSuperseded =>
      'Этот плагин заменён более новой версией.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Не удалось загрузить репозитории: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Удалить репозиторий';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get adminReposRemove => 'Удалить';

  @override
  String adminReposSaveFailed(String error) {
    return 'Не удалось сохранить репозитории: $error';
  }

  @override
  String get adminReposEmpty => 'Репозитории не настроены';

  @override
  String get adminReposEmptySubtitle =>
      'Добавьте репозиторий для просмотра доступных плагинов.';

  @override
  String get adminReposUnnamed => '(безымянный)';

  @override
  String get adminReposEditTitle => 'Изменить репозиторий';

  @override
  String get adminReposAddTitle => 'Добавить репозиторий';

  @override
  String get adminReposUrl => 'URL репозитория';

  @override
  String get adminReposNameHint => 'например: Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'Некорректный URL';

  @override
  String get adminGeneralSettingsTitle => 'Общие настройки';

  @override
  String get adminGeneralMetadataLanguage => 'Предпочитаемый язык метаданных';

  @override
  String get adminGeneralMetadataLanguageHint => 'например: ru, en, de';

  @override
  String get adminGeneralMetadataCountry =>
      'Предпочтительная страна метаданных';

  @override
  String get adminGeneralMetadataCountryHint => 'например: RU, US, DE';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Потоки сканирования библиотек';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Лимит параллельной обработки изображений';

  @override
  String get adminUnknownError => 'Неизвестная ошибка';

  @override
  String get adminBrowse => 'Обзор';

  @override
  String get adminCloseBrowser => 'Закрыть обзор';

  @override
  String get adminNetworkingTitle => 'Сеть';

  @override
  String get adminNetworkingRestartWarning =>
      'Изменение сетевых настроек может потребовать перезапуска сервера.';

  @override
  String get adminNetworkingEnableHttps => 'Включить HTTPS';

  @override
  String get adminNetworkingAddressHint => 'например: 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Доверенные прокси';

  @override
  String get adminNetworkingProxyHint => 'например: 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Белый список';

  @override
  String get adminNetworkingBlacklist => 'Чёрный список';

  @override
  String get adminNetworkingAddEntry => 'Добавить запись';

  @override
  String get adminBrandingTitle => 'Оформление';

  @override
  String get adminBrandingLoginDisclaimer => 'Текст на экране входа';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML-код, отображаемый под формой входа';

  @override
  String get adminBrandingCustomCss => 'Пользовательский CSS';

  @override
  String get adminBrandingCustomCssHint => 'Собственный CSS для веб-интерфейса';

  @override
  String get adminBrandingEnableSplash => 'Включить заставку при входе';

  @override
  String get adminBrandingSplashUpload => 'Загрузить изображение';

  @override
  String get adminBrandingSplashUploaded => 'Заставка обновлена';

  @override
  String get adminBrandingSplashUploadFailed => 'Не удалось загрузить заставку';

  @override
  String get adminBrandingSplashDeleted => 'Заставка удалена';

  @override
  String get adminBrandingNoSplash => 'Своя заставка не задана';

  @override
  String get adminPlaybackHwAccel => 'Аппаратное ускорение';

  @override
  String get adminPlaybackHwAccelLabel => 'Аппаратное ускорение';

  @override
  String get adminPlaybackEnableHwEncoding => 'Включить аппаратное кодирование';

  @override
  String get adminPlaybackQsvDevice => 'Устройство QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Включить расширенный декодер NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Предпочитать системный аппаратный декодер';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Декодирование HEVC 10 бит';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Декодирование VP9 10 бит';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'Декодирование HEVC RExt 8/10 бит';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'Декодирование HEVC RExt 12 бит';

  @override
  String get adminPlaybackHwEncodingSection => 'Аппаратное кодирование';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Разрешить кодирование в HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Разрешить кодирование в AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Включить энергоэффективный кодировщик Intel H.264';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Включить энергоэффективный кодировщик Intel HEVC';

  @override
  String get adminPlaybackToneMapping => 'Тональная компрессия (Tone Mapping)';

  @override
  String get adminPlaybackEnableTonemapping => 'Включить тональную компрессию';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Включить тональную компрессию VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Включить тональную компрессию VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Алгоритм тональной компрессии';

  @override
  String get adminPlaybackTonemappingMode => 'Режим тональной компрессии';

  @override
  String get adminPlaybackTonemappingRange => 'Диапазон тональной компрессии';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Десатурация при тональной компрессии';

  @override
  String get adminPlaybackTonemappingPeak =>
      'Пиковая яркость тональной компрессии';

  @override
  String get adminPlaybackTonemappingParam => 'Параметр тональной компрессии';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Яркость тональной компрессии VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Контраст тональной компрессии VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Пресет кодировщика';

  @override
  String get adminPlaybackH264Crf => 'Значение CRF для H.264';

  @override
  String get adminPlaybackH265Crf => 'Значение CRF для H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Метод деинтерлейсинга';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Удваивать частоту кадров при деинтерлейсинге';

  @override
  String get adminPlaybackAudioSection => 'Звук';

  @override
  String get adminPlaybackEnableAudioVbr => 'Включить VBR-кодирование звука';

  @override
  String get adminPlaybackDownmixBoost => 'Усиление при сведении каналов';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Алгоритм сведения в стерео';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Максимальный размер очереди мультиплексирования';

  @override
  String get adminPlaybackAutoOption => 'Авто';

  @override
  String get adminPlaybackEncoding => 'Кодирование';

  @override
  String get adminPlaybackEncodingThreads => 'Потоки кодирования';

  @override
  String get adminPlaybackFallbackFont => 'Включить резервный шрифт';

  @override
  String get adminPlaybackFallbackFontPath => 'Путь к резервному шрифту';

  @override
  String get adminPlaybackStreaming => 'Потоковая передача';

  @override
  String get adminResumeVideo => 'Видео';

  @override
  String get adminResumeAudiobooks => 'Аудиокниги';

  @override
  String get adminStreamingBitrateLimit =>
      'Лимит битрейта удалённого клиента (Мбит/с)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Оставьте пустым или укажите 0 для снятия ограничения';

  @override
  String get adminTrickplayHwAccel => 'Включить аппаратное ускорение';

  @override
  String get adminTrickplayHwEncoding => 'Включить аппаратное кодирование';

  @override
  String get adminTrickplayKeyFrameOnly => 'Извлекать только ключевые кадры';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Быстрее, но ниже точность перемотки';

  @override
  String get adminTrickplayNonBlocking => 'Неблокирующий';

  @override
  String get adminTrickplayBlocking => 'Блокирующий';

  @override
  String get adminTrickplayPriorityHigh => 'Высокий';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Выше среднего';

  @override
  String get adminTrickplayPriorityNormal => 'Обычный';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Ниже среднего';

  @override
  String get adminTrickplayPriorityIdle => 'Фоновый';

  @override
  String get adminTrickplayImageSettings => 'Параметры изображений';

  @override
  String get adminTrickplayInterval => 'Интервал (мс)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Как часто захватывать кадры';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Значения ширины в пикселях через запятую (например: 320).';

  @override
  String get adminTrickplayQuality => 'Качество';

  @override
  String get adminTrickplayQScale => 'Шкала качества (qscale)';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Меньшие значения = выше качество и больше размер файлов.';

  @override
  String get adminTrickplayJpegQuality => 'Качество JPEG';

  @override
  String get adminTrickplayProcessing => 'Обработка';

  @override
  String get adminTasksEmpty => 'Запланированные задачи не найдены';

  @override
  String get adminTasksNoFilterMatch =>
      'Нет задач, соответствующих текущему фильтру.';

  @override
  String get adminTaskCancelling => 'Отмена...';

  @override
  String get adminTaskRunning => 'Выполняется...';

  @override
  String get adminTaskNeverRun => 'Никогда не запускалась';

  @override
  String get adminTaskStop => 'Остановить';

  @override
  String get adminRunningTasks => 'Выполняемые задачи';

  @override
  String get adminTaskRun => 'Запустить';

  @override
  String get adminTaskDetailLastExecution => 'Последний запуск';

  @override
  String get adminTaskDetailStarted => 'Начало';

  @override
  String get adminTaskDetailEnded => 'Окончание';

  @override
  String get adminTaskDetailDuration => 'Длительность';

  @override
  String get adminTaskDetailErrorLabel => 'Ошибка:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Ежедневно в $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Еженедельно: $day в $time';
  }

  @override
  String get adminTaskTriggerStartup => 'При запуске сервера';

  @override
  String get adminTaskTriggerTypeDaily => 'Ежедневно';

  @override
  String get adminTaskTriggerTypeWeekly => 'Еженедельно';

  @override
  String get adminTaskTriggerTypeInterval => 'По интервалу';

  @override
  String get adminTaskTriggerIntervalLabel => 'Интервал';

  @override
  String get adminTaskTriggerEveryHour => 'Каждый час';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часа',
      many: '$count часов',
      few: '$count часа',
      one: '$count час',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Время';

  @override
  String get adminActivityJustNow => 'Прямо сейчас';

  @override
  String get adminActivityLastHour => 'Последний час';

  @override
  String get adminActivityToday => 'Сегодня';

  @override
  String get adminActivityYesterday => 'Вчера';

  @override
  String get adminActivityOlder => 'Старше';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days дн. назад';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours ч назад';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes мин назад';
  }

  @override
  String get adminActivityNow => 'сейчас';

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
    return '$days дн.';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day.$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Настройте генерацию изображений Trickplay для предпросмотра при перемотке.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Внешний порт HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'Базовый URL';

  @override
  String get adminNetworkingBaseUrlHint => 'например: /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Внешний порт HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Требовать HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Перенаправлять все внешние подключения на HTTPS. Игнорируется, если у сервера нет действующего сертификата.';

  @override
  String get adminNetworkingCertPassword => 'Пароль сертификата';

  @override
  String get adminNetworkingEnableIpv4 => 'Включить IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Включить IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Подсети локальной сети (LAN)';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Фильтр удалённых IP';

  @override
  String get adminPlaybackVaapiDevice => 'Устройство VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = автоматически';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Временная папка транскодирования';

  @override
  String get adminPlaybackSegmentDeletion => 'Разрешить удаление сегментов';

  @override
  String get adminPlaybackSegmentKeep => 'Хранение сегментов (сек)';

  @override
  String get adminPlaybackThrottleBuffering =>
      'Ограничивать буферизацию транскодера';

  @override
  String get adminPlaybackThrottleDelay =>
      'Задержка регулирования буфера (сек)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Извлекать субтитры на лету';

  @override
  String get adminResumeMinPct => 'Минимальный процент для сохранения позиции';

  @override
  String get adminResumeMinPctSubtitle =>
      'Прогресс сохраняется только после просмотра указанного процента.';

  @override
  String get adminResumeMaxPct => 'Максимальный процент для сохранения позиции';

  @override
  String get adminResumeMaxPctSubtitle =>
      'После этого порога контент считается полностью просмотренным.';

  @override
  String get adminResumeMinDuration =>
      'Минимальная длительность для возобновления (сек)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Файлы короче этого значения всегда запускаются сначала.';

  @override
  String get adminTrickplayScanBehavior => 'Режим сканирования';

  @override
  String get adminTrickplayProcessPriority => 'Приоритет процесса';

  @override
  String get adminTrickplayTileWidth => 'Ширина плитки';

  @override
  String get adminTrickplayTileHeight => 'Высота плитки';

  @override
  String get adminTrickplayProcessThreads => 'Потоки обработки';

  @override
  String get adminTrickplayWidthResolutions => 'Ширина кадров';

  @override
  String get adminMetadataDefault => 'По умолчанию';

  @override
  String get adminMetadataContentTypeUpdated => 'Тип контента обновлён.';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Не удалось изменить тип контента: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Порог медленного ответа (мс)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Включить предупреждения о медленных ответах';

  @override
  String get adminGeneralQuickConnect => 'Включить Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Сервер';

  @override
  String get adminGeneralSectionMetadata => 'Метаданные';

  @override
  String get adminGeneralSectionPaths => 'Пути';

  @override
  String get adminGeneralSectionPerformance => 'Производительность';

  @override
  String get adminGeneralCachePath => 'Путь к кэшу';

  @override
  String get adminGeneralMetadataPath => 'Путь метаданных';

  @override
  String get adminGeneralServerName => 'Имя сервера';

  @override
  String get adminGeneralDisplayLanguage => 'Предпочитаемый язык интерфейса';

  @override
  String get adminSettingsLoadFailed => 'Не удалось загрузить настройки';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Не удалось обновить привязку: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Ограничение времени: $duration';
  }

  @override
  String get folders => 'Папки';

  @override
  String get libraries => 'Библиотеки';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay отключён';

  @override
  String get syncPlayDisabledMessage =>
      'Включите SyncPlay в настройках, чтобы использовать совместный просмотр.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Сервер не поддерживается';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'Для SyncPlay требуется сервер Jellyfin. Текущий сервер не поддерживает эту функцию.';

  @override
  String get syncPlayGroupFallbackName => 'Группа SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Группа SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# участника',
      many: '# участников',
      few: '# участника',
      one: '# участник',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Не ждать буферизацию';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Не задерживать группу, пока это устройство буферизует видео.';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Продолжать локально, не ожидая медленных участников';

  @override
  String get syncPlayRepeat => 'Повтор';

  @override
  String get syncPlayRepeatSubtitle => 'Повторять один элемент или всю очередь';

  @override
  String get syncPlayRepeatOne => 'Повтор одного';

  @override
  String get syncPlayShuffleSubtitle =>
      'Воспроизводить очередь по порядку или вперемешку';

  @override
  String get syncPlayShuffleModeShuffled => 'Вперемешку';

  @override
  String get syncPlayShuffleModeSorted => 'По порядку';

  @override
  String get syncPlayParticipantYou => 'Вы';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'очередь пока пуста';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Другие участники могут подключиться через экран SyncPlay, пока существует эта группа.';

  @override
  String get syncPlaySyncCurrentQueue => 'Синхронизировать текущую очередь';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Заменить очередь группы вашей локальной очередью воспроизведения.';

  @override
  String get syncPlayLeaveGroup => 'Покинуть группу';

  @override
  String get syncPlayGroupQueue => 'Очередь группы';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Элемент $index';
  }

  @override
  String get syncPlayPlayNow => 'Воспроизвести сейчас';

  @override
  String get syncPlayCreateNewGroup => 'Создать новую группу';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Смотрите вместе со всеми, кто присоединится';

  @override
  String get syncPlayGroupName => 'Название группы';

  @override
  String get syncPlayDefaultGroupName => 'Моя группа SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Создать группу';

  @override
  String get syncPlayAvailableGroups => 'Доступные группы';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Доступные группы · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Нет доступных групп';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Здесь появятся группы, созданные другими пользователями на этом сервере.';

  @override
  String get syncPlayJoinGroupQuestion => 'Присоединиться к группе SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Присоединение к группе SyncPlay может заменить вашу текущую очередь воспроизведения. Продолжать?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Присоединение к группе может заменить вашу текущую очередь воспроизведения.';

  @override
  String get syncPlayJoin => 'Присоединиться';

  @override
  String get syncPlayStateIdle => 'Ожидание';

  @override
  String get syncPlayStateWaiting => 'Буферизация';

  @override
  String get syncPlayStatePaused => 'На паузе';

  @override
  String get syncPlayStatePlaying => 'Воспроизведение';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName присоединился к группе SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName покинул группу SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Доступ к SyncPlay запрещён';

  @override
  String get syncPlayAccessDeniedMessage =>
      'У вас нет доступа к одному или нескольким элементам в этой группе SyncPlay. Попросите владельца группы проверить права доступа к библиотеке или выбрать другую очередь.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Синхронизация воспроизведения с «$groupName»';
  }

  @override
  String get voiceSearchUnavailable => 'Голосовой поиск недоступен.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Сбой прямого воспроизведения Dolby Vision';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Не удалось запустить прямое воспроизведение потока Dolby Vision. Попробовать транскодирование на сервере?';

  @override
  String get retryWithTranscode => 'Повторить с транскодированием';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision не поддерживается';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Это устройство не поддерживает аппаратное декодирование Dolby Vision. Используйте запасной слой HDR10 или запросите транскодирование на сервере.';

  @override
  String get rememberMyChoice => 'Запомнить выбор';

  @override
  String get playHdr10Fallback => 'Воспроизвести как HDR10';

  @override
  String get requestTranscode => 'Запросить транскодирование';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'обнаружено # ряда',
      many: 'обнаружено # рядов',
      few: 'обнаружено # ряда',
      one: 'обнаружен # ряд',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Показать все';

  @override
  String get noItems => 'Нет элементов';

  @override
  String get switchUser => 'Сменить пользователя';

  @override
  String get remoteControl => 'Удалённое управление';

  @override
  String get mediaBarLoading => 'Загрузка медиабара...';

  @override
  String get mediaBarError => 'Не удалось загрузить медиабар';

  @override
  String get offlineServerUnavailable =>
      'Есть подключение к интернету, но текущий сервер недоступен.';

  @override
  String get offlineNoInternet =>
      'Нет подключения к сети. Доступен только скачанный контент.';

  @override
  String get offlineFileNotAvailable => 'Файл недоступен';

  @override
  String get offlineSwitchServer => 'Сменить сервер';

  @override
  String get offlineSavedMedia => 'Сохранённые медиа';

  @override
  String get offlineBannerTitle => 'Нет подключения к сети';

  @override
  String get offlineBannerSubtitle => 'Отображаются скачанные медиафайлы';

  @override
  String get serverUnreachableBannerTitle => 'Сервер недоступен';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Пока связь не восстановится, воспроизводятся скачанные файлы';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Удалённое воспроизведение';

  @override
  String castControlFailed(String error) {
    return 'Ошибка управления трансляцией: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Управление: $kind';
  }

  @override
  String get castDeviceVolume => 'Громкость устройства';

  @override
  String get castVolumeUnavailable => 'Недоступно';

  @override
  String castStopKind(String kind) {
    return 'Остановить $kind';
  }

  @override
  String get audioLabel => 'Звук';

  @override
  String get subtitlesLabel => 'Субтитры';

  @override
  String get pinConfirmTitle => 'Подтвердите PIN-код';

  @override
  String get pinSetTitle => 'Задайте PIN-код';

  @override
  String get pinEnterTitle => 'Введите PIN-код';

  @override
  String get pinReenterToConfirm =>
      'Введите PIN-код повторно для подтверждения.';

  @override
  String pinEnterNDigit(int length) {
    return 'Введите PIN-код из $length цифр';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Введите ваш PIN-код из $length цифр';
  }

  @override
  String get kidsMode => 'Детский режим';

  @override
  String get kidsModeSubtitle =>
      'Упростить интерфейс и защитить выход PIN-кодом';

  @override
  String get kidsModeExit => 'Выйти из детского режима';

  @override
  String get kidsModeExitSubtitle =>
      'Введите PIN-код, чтобы вернуть полный интерфейс';

  @override
  String get kidsModeNoPin =>
      'На этом устройстве не задан PIN для детского режима, поэтому он остаётся включён. Чтобы отключить его, очистите данные приложения.';

  @override
  String get kidsShowsTitle => 'Мои сериалы';

  @override
  String get kidsShowsSayIt => 'Скажи';

  @override
  String get kidsShowsSpellIt => 'По буквам';

  @override
  String get kidsShowsEmpty => 'Здесь пока нет сериалов';

  @override
  String get kidsSpellPickLetter => 'Выбери букву';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Ничего с названием «$letters»';
  }

  @override
  String get kidsSpellTryAnother =>
      'Попробуй другую букву или выбери что-нибудь отсюда';

  @override
  String get kidsMoviesTitle => 'Мои фильмы';

  @override
  String get kidsMoviesEmpty => 'Здесь пока нет фильмов';

  @override
  String get kidsGamesTitle => 'Мои игры';

  @override
  String get kidsGamesEmpty => 'Здесь пока нет игр';

  @override
  String kidsHomeGreeting(String name) {
    return 'Привет, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Спросить: $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Отправляет сообщение с просьбой выключить детский режим';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first или $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Ждём ответа: $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title говорит: можно';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title говорит: не сейчас';
  }

  @override
  String get kidsModeAskEnded =>
      'Никто не ответил. Можешь спросить ещё раз позже.';

  @override
  String get kidsModeAskFailed => 'Сообщение не отправилось. Попробуй ещё раз.';

  @override
  String kidsAskTitle(String name) {
    return '$name хочет выйти из детского режима';
  }

  @override
  String kidsAskBody(String name) {
    return 'После одобрения детский режим отключится на устройстве, которым пользуется $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Детский режим отключается для профиля $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Детский режим остаётся включённым для профиля $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title: ответ уже дан';
  }

  @override
  String get kidsAskGone => 'Этот запрос завершён';

  @override
  String get kidsAskInKidsMode =>
      'На этом устройстве включён детский режим, поэтому взрослый должен ответить со своего устройства.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Введите PIN-код детского режима для переключения на пользователя «$name»';
  }

  @override
  String get kidsPlayerWords => 'Слова на экране';

  @override
  String get kidsPlayerAlmostDone => 'Почти всё!';

  @override
  String get pinIncorrect => 'Неверный PIN-код';

  @override
  String pinTryAgainIn(String wait) {
    return 'Слишком много попыток. Повторите через $wait.';
  }

  @override
  String get pinMismatch => 'PIN-коды не совпадают';

  @override
  String get pinForgot => 'Забыли PIN-код?';

  @override
  String get pinClear => 'Очистить';

  @override
  String get pinBackspace => 'Стереть';

  @override
  String get quickConnectAuthorized => 'Запрос Quick Connect одобрен.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Код Quick Connect недействителен или устарел.';

  @override
  String get quickConnectNotSupported =>
      'Этот сервер не поддерживает Quick Connect.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Не удалось подтвердить код Quick Connect.';

  @override
  String get quickConnectDisabled => 'Quick Connect отключён на этом сервере.';

  @override
  String get quickConnectForbidden =>
      'Ваша учётная запись не может подтверждать запросы Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Код Quick Connect не найден. Запросите новый код.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Ошибка Quick Connect: $message';
  }

  @override
  String get quickConnectEnterCode => 'Введите код';

  @override
  String get quickConnectAuthorize => 'Подтвердить';

  @override
  String remoteCommandFailed(String error) {
    return 'Не удалось выполнить команду: $error';
  }

  @override
  String get remoteControlTitle => 'Удалённое управление';

  @override
  String get remoteFailedToLoadSessions => 'Не удалось загрузить сеансы';

  @override
  String get remoteNoSessions => 'Нет управляемых сеансов';

  @override
  String get remoteStartPlayback =>
      'Запустить воспроизведение на другом устройстве';

  @override
  String get unknownUser => 'Неизвестно';

  @override
  String get unknownItem => 'Неизвестно';

  @override
  String get remoteNothingPlaying => 'В этом сеансе ничего не воспроизводится';

  @override
  String get castingStarted => 'Трансляция запущена на выбранном устройстве';

  @override
  String castingFailed(String error) {
    return 'Не удалось начать трансляцию: $error';
  }

  @override
  String get noRemoteDevices =>
      'Устройства для удалённого воспроизведения не найдены.';

  @override
  String get noRemoteDevicesIos =>
      'Устройства для удалённого воспроизведения не найдены.\n\nНа iOS устройства AirPlay могут быть недоступны в симуляторе.';

  @override
  String get trackActionPlayNext => 'Воспроизвести следующим';

  @override
  String get trackActionViewDetails => 'Подробнее';

  @override
  String get trackActionAddToQueue => 'Добавить в очередь';

  @override
  String get trackActionAddToPlaylist => 'Добавить в плейлист';

  @override
  String get trackActionCancelDownload => 'Отменить загрузку';

  @override
  String get trackActionDeleteFromPlaylist => 'Удалить из плейлиста';

  @override
  String get trackActionMoveUp => 'Переместить вверх';

  @override
  String get trackActionMoveDown => 'Переместить вниз';

  @override
  String get trackActionRemoveFromFavorites => 'Удалить из избранного';

  @override
  String get trackActionAddToFavorites => 'Добавить в избранное';

  @override
  String get trackActionGoToAlbum => 'Перейти к альбому';

  @override
  String get trackActionGoToArtist => 'Перейти к исполнителю';

  @override
  String trackActionDownloading(String name) {
    return 'Скачивание $name...';
  }

  @override
  String get trackActionDeletedFile => 'Скачанный файл удалён';

  @override
  String get trackActionDeleteFileFailed => 'Не удалось удалить скачанный файл';

  @override
  String get shuffleBy => 'Перемешать по';

  @override
  String get shuffleLibrary => 'Библиотека';

  @override
  String get shuffleGenre => 'Жанр';

  @override
  String get posterDisplayTitle => 'Отображение';

  @override
  String get posterImageType => 'Тип изображения';

  @override
  String get imageTypePoster => 'Постер';

  @override
  String get imageTypeThumbnail => 'Миниатюра';

  @override
  String get imageTypeBanner => 'Баннер';

  @override
  String get playlistAddFailed => 'Не удалось добавить в плейлист';

  @override
  String get playlistCreateFailed => 'Не удалось создать плейлист';

  @override
  String get playlistNew => 'Новый плейлист';

  @override
  String get playlistCreate => 'Создать';

  @override
  String get playlistCreateNew => 'Создать новый плейлист';

  @override
  String get playlistNoneFound => 'Плейлисты не найдены';

  @override
  String get addToPlaylist => 'Добавить в плейлист';

  @override
  String get removeFromPlaylist => 'Удалить из плейлиста';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Удалить «$item» из плейлиста «$playlist»?';
  }

  @override
  String get removeFromPlaylistFailed => 'Не удалось удалить из плейлиста';

  @override
  String get lyricsNotAvailable => 'Текст песни недоступен';

  @override
  String get upNext => 'Далее';

  @override
  String get playNext => 'Воспроизвести следующим';

  @override
  String get stillWatchingContent =>
      'Воспроизведение приостановлено. Вы ещё смотрите?';

  @override
  String get stillWatchingStop => 'Остановить';

  @override
  String get stillWatchingContinue => 'Продолжить';

  @override
  String skipSegment(String segment) {
    return 'Пропустить: $segment';
  }

  @override
  String get liveTv => 'Прямой эфир';

  @override
  String get continueWatchingAndNextUp => 'Продолжить просмотр и «Далее»';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Скачивание $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Скачивание $fileName';
  }

  @override
  String get nextEpisode => 'Следующий эпизод';

  @override
  String get moreFromThisSeason => 'Другие эпизоды сезона';

  @override
  String get playerTooltipPlaybackSpeed => 'Скорость воспроизведения';

  @override
  String get playerTooltipCastControls => 'Управление трансляцией';

  @override
  String get playerTooltipPlaybackQuality => 'Битрейт';

  @override
  String get playerTooltipEnterFullscreen => 'На весь экран';

  @override
  String get playerTooltipExitFullscreen => 'Выйти из полноэкранного режима';

  @override
  String get playerTooltipFloatOnTop => 'Поверх всех окон';

  @override
  String get playerTooltipExitFloatOnTop =>
      'Отключить режим «Поверх всех окон»';

  @override
  String get playerTooltipPictureInPicture => 'Картинка в картинке';

  @override
  String get playerTooltipExitPictureInPicture =>
      'Выйти из режима «Картинка в картинке»';

  @override
  String get playerPlayingInPictureInPicture =>
      'Воспроизводится в режиме «Картинка в картинке»';

  @override
  String get playerTooltipLockLandscape => 'Зафиксировать альбомную ориентацию';

  @override
  String get playerTooltipUnlockOrientation => 'Разблокировать поворот экрана';

  @override
  String get playerTooltipPrevious => 'Предыдущий';

  @override
  String get playerTooltipSeekBack => 'Перемотать назад';

  @override
  String get playerTooltipSeekForward => 'Перемотать вперёд';

  @override
  String get playerTooltipMinimize => 'Свернуть плеер';

  @override
  String get miniPlayerOpenPlayer => 'Развернуть плеер';

  @override
  String get contextMenuMarkWatched => 'Отметить как просмотренное';

  @override
  String get contextMenuMarkUnwatched => 'Отметить как непросмотренное';

  @override
  String get contextMenuAddToFavorites => 'Добавить в избранное';

  @override
  String get contextMenuRemoveFromFavorites => 'Удалить из избранного';

  @override
  String get contextMenuGoToSeason => 'Перейти к сезону';

  @override
  String get contextMenuGoToSeries => 'Перейти к сериалу';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Скрыть из «Продолжить просмотр»';

  @override
  String get contextMenuHideFromNextUp => 'Скрыть из «Далее»';

  @override
  String get contextMenuAddToCollection => 'Добавить в коллекцию';

  @override
  String get contextMenuRemoveFromCollection => 'Удалить из коллекции';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Удалить «$item» из коллекции «$collection»? Сам файл останется в библиотеке.';
  }

  @override
  String get removeFromCollectionFailed => 'Не удалось удалить из коллекции';

  @override
  String get settingsAdministrationSubtitle =>
      'Доступ к панели администрирования сервера';

  @override
  String get settingsDynamicContent => 'Динамический контент';

  @override
  String get settingsDynamicContentSubtitle => 'Медиабар и визуальные эффекты';

  @override
  String get settingsAboutSubtitle =>
      'Версия приложения, правовая информация и благодарности';

  @override
  String get settingsSortServersBy => 'Сортировать серверы по';

  @override
  String get settingsLastUsed => 'Последнему использованию';

  @override
  String get settingsAlphabetical => 'Алфавиту';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Разрешить самоподписанные сертификаты';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Доверять серверам с самоподписанными или частными сертификатами TLS. Включайте только для собственных серверов — проверка сертификатов отключится для всех соединений.';

  @override
  String get untrustedServerCertificate =>
      'Сертификат этого сервера не является доверенным. Если это ваш собственный сервер с самоподписанным или локальным сертификатом, вы можете разрешить его здесь.';

  @override
  String get clientCertTitle => 'Клиентский сертификат';

  @override
  String clientCertHost(String host) {
    return 'Сертификат для $host';
  }

  @override
  String get clientCertChooseFile => 'Выбрать файл';

  @override
  String get clientCertPassword => 'Пароль сертификата';

  @override
  String get clientCertStartUpload => 'Отправить с телефона';

  @override
  String get clientCertUploadHint =>
      'Отсканируйте QR-код телефоном или откройте указанный адрес в браузере, затем выберите файл и введите пароль.';

  @override
  String get clientCertStopUpload => 'Остановить ожидание';

  @override
  String get clientCertNoFileData =>
      'Не удалось прочитать файл. Попробуйте ещё раз.';

  @override
  String get clientCertPickFailed => 'Не удалось открыть окно выбора файла.';

  @override
  String get clientCertUploadFailed =>
      'Не удалось запустить страницу загрузки. Попробуйте ещё раз.';

  @override
  String get clientCertNoSecureStorage =>
      'На этом устройстве недоступно безопасное хранилище, поэтому сертификат нельзя сохранить. В Linux установите libsecret и повторите попытку.';

  @override
  String get clientCertDecodeFailed =>
      'Не удалось прочитать файл как сертификат. Убедитесь, что это файл .p12 или .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Неверный пароль для этого сертификата.';

  @override
  String get clientCertRequired =>
      'Этот сервер требует клиентский сертификат (mTLS). Добавьте сертификат для этого хоста, чтобы продолжить.';

  @override
  String clientCertExpired(String date) {
    return 'Срок действия сертификата для этого сервера истёк $date. Замените его, чтобы продолжить.';
  }

  @override
  String get clientCertAddButton => 'Добавить клиентский сертификат';

  @override
  String get settingsClientCertificates => 'Клиентские сертификаты';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Сертификаты, передаваемые серверам с проверкой mTLS';

  @override
  String get clientCertSubject => 'Субъект';

  @override
  String clientCertExpires(String date) {
    return 'Действителен до $date';
  }

  @override
  String get clientCertReplace => 'Заменить';

  @override
  String get clientCertAdd => 'Добавить сертификат';

  @override
  String get clientCertAddHostPrompt =>
      'Для какого адреса сервера нужен сертификат?';

  @override
  String get itemBlockedByParentalControls => 'Контент недоступен';

  @override
  String get blockedRatingsCeilingHint =>
      'Блокировка рейтинга также скрывает весь контент с более высоким возрастным ограничением.';

  @override
  String get blockedRatingsUnrankedSection =>
      'Блокирует только точное совпадение';

  @override
  String get settingsHomePage => 'Домашняя страница';

  @override
  String get settingsTwentyFourHourClock => '24-часовой формат времени';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Использовать 24-часовой формат везде, где отображаются часы';

  @override
  String get settingsDateFormat => 'Формат даты';

  @override
  String get settingsDateFormatDescription =>
      'Выберите порядок отображения месяца и дня для календаря и дат выхода';

  @override
  String get dateFormatSystem => 'Как в системе';

  @override
  String get dateFormatMonthDay => 'Месяц / день (Nov 10)';

  @override
  String get dateFormatDayMonth => 'День / месяц (10 Nov)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Показывать кнопку «Перемешать» в навигации';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Показывать кнопку «Жанры» в навигации';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Показывать кнопку «Избранное» в навигации';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Показывать кнопку «Прямой эфир» на панели навигации, если на сервере есть ТВ';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Показывать кнопку «Библиотеки» в навигации';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Показывать кнопку Seerr в панели навигации';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Всегда показывать подписи в верхней панели навигации';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Настройте видимость библиотек на главной странице. Перезапустите Moonfin, чтобы изменения вступили в силу.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Медиабар и локальный предпросмотр';

  @override
  String get settingsVisualOverlays => 'Визуальные эффекты';

  @override
  String get settingsSeasonalSurprise => 'Сезонные эффекты';

  @override
  String get useNativeEmulator => 'Нативная эмуляция';

  @override
  String get useNativeEmulatorSubtitle =>
      'Запускать игры через нативные ядра libretro вместо браузерного эмулятора EmulatorJS';

  @override
  String get emulatorCores => 'Ядра эмуляторов';

  @override
  String get emulatorCoresSubtitle =>
      'Загрузка систем для нативного запуска игр';

  @override
  String get emulatorCoresDescription =>
      'Выберите игровые системы для установки. Ядра предоставляются проектом libretro и позволяют запускать игры напрямую без веб-просмотрщика.';

  @override
  String get emulatorCoreDownloading => 'Загрузка ядра...';

  @override
  String get emulatorCoreUnavailable => 'Недоступно для этого устройства';

  @override
  String get emulatorCoreDownloadFailed =>
      'Не удалось скачать ядро. Проверьте подключение к интернету и повторите попытку.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Сбросить настройки $system по умолчанию';
  }

  @override
  String get emulatorCoreSettingsReset => 'Настройки сброшены по умолчанию.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Не удалось сбросить настройки. Проверьте подключение и повторите попытку.';

  @override
  String get downloadedGames => 'Скачанные игры';

  @override
  String get downloadedGamesSubtitle => 'Освободить место, занятое файлами игр';

  @override
  String get downloadedGamesDescription =>
      'Игры загружаются на устройство перед запуском. Удалите пройденные игры, чтобы освободить память. Сохранения хранятся на сервере и не удаляются.';

  @override
  String get downloadedGamesEmpty =>
      'На этом устройстве пока нет скачанных игр.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return 'Игр: $count, занято: $size';
  }

  @override
  String get removeAllDownloadedGames => 'Удалить все';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Удалить «$title» с этого устройства? При следующем запуске игра скачается заново.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Удалить все скачанные игры с этого устройства? При следующем запуске они скачаются заново.';

  @override
  String get settingsHigh => 'Высокое';

  @override
  String get settingsLow => 'Низкое';

  @override
  String get settingsCustomPath => 'Пользовательский путь';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Введите путь к папке для загрузок';

  @override
  String get settingsConcurrentDownloads => 'Одновременные загрузки';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Максимальное количество элементов для загрузки одновременно.';

  @override
  String get settingsAppInfo => 'О ПРИЛОЖЕНИИ';

  @override
  String get settingsReportAnIssue => 'Сообщить о проблеме';

  @override
  String get settingsReportAnIssueSubtitle => 'Открыть трекер задач на GitHub';

  @override
  String get settingsJoinDiscord => 'Присоединиться к Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Пообщаться с сообществом';

  @override
  String get settingsJoinTheDiscord => 'Присоединиться к Discord';

  @override
  String get settingsSupportMoonfin => 'Поддержать Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Угостить разработчика чашкой кофе';

  @override
  String get settingsLegal => 'ПРАВОВАЯ ИНФОРМАЦИЯ';

  @override
  String get settingsLicenses => 'Лицензии';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Лицензии программного обеспечения с открытым исходным кодом';

  @override
  String get settingsPrivacyPolicy => 'Политика конфиденциальности';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Как Moonfin обрабатывает ваши данные';

  @override
  String get settingsCheckForUpdates => 'Проверить обновления';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Проверить наличие новой версии Moonfin';

  @override
  String get settingsBoth => 'Фильмы и сериалы';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Тип контента при перемешивании';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Выбор дорожек, обработка звука и passthrough';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Автовоспроизведение и порядок воспроизведения';

  @override
  String get settingsSyncplaySubtitle =>
      'Параметры синхронизации для совместного просмотра';

  @override
  String get settingsSkipIntrosAndOutros => 'Пропускать заставки и титры?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Сегменты: $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Обратный отсчёт сегментов';

  @override
  String get settingsProgressBar => 'Полоса прогресса';

  @override
  String get settingsTimer => 'Таймер';

  @override
  String get settingsNone => 'Нет';

  @override
  String get settingsSkipButtonAutoHide => 'Автоскрытие кнопки пропуска';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Автоматически скрывать кнопку пропуска заставки или титров через несколько секунд.';

  @override
  String get settingsPromptUser => 'Спрашивать';

  @override
  String get settingsSkip => 'Пропускать автоматически';

  @override
  String get settingsDoNothing => 'Ничего не делать';

  @override
  String get settingsMaxBitrateDescription =>
      'Ограничить битрейт потоковой передачи. Контент выше этого порога будет транскодироваться сервером.';

  @override
  String get settingsMaxResolutionDescription =>
      'Ограничить максимальное разрешение, запрашиваемое плеером. Контент с более высоким разрешением будет транскодироваться.';

  @override
  String get settingsPlayerZoomDescription =>
      'Способ масштабирования видео по размеру экрана.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Движок воспроизведения (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Выберите основной видеоплеер на устройствах Android TV. Изменения применятся при следующем запуске видео.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (рекомендуется)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (старый вариант)';

  @override
  String get settingsRedetectDisplay => 'Повторно определить экран';

  @override
  String get settingsRedetectDisplayDescription =>
      'Повторно запросить у телевизора список поддерживаемых форматов HDR. Полезно, если видео Dolby Vision или HDR10 транскодируется из-за того, что ТВ или ресивер включили позже приставки.';

  @override
  String get settingsDisplayIsSdr => 'Мой ТВ не поддерживает HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Отключить передачу поддержки HDR для этого экрана. Используйте только если система ошибочно сообщает о поддержке HDR.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Экран определён заново: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Форматы HDR не обнаружены';

  @override
  String get settingsDisplayMarkedSdr => 'Экран сохранён как SDR';

  @override
  String get settingsDolbyVisionFallback => 'Резервный режим Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Поведение при запуске видео Dolby Vision на устройствах без поддержки декодирования Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Спрашивать каждый раз';

  @override
  String get settingsPreferHdr10Fallback => 'Использовать базовый слой HDR10';

  @override
  String get settingsPreferServerTranscode =>
      'Запрашивать транскодирование на сервере';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Прямое воспроизведение Dolby Vision Profile 7';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Определяет, пытаться ли воспроизводить потоки Dolby Vision Profile 7 со слоем улучшения напрямую.';

  @override
  String get settingsAutoAftkrtEnabled => 'Авто';

  @override
  String get settingsEnabledOnThisDevice => 'Вкл.';

  @override
  String get settingsDisabledPreferTranscode => 'Выкл.';

  @override
  String get settingsResumeRewindDescription =>
      'На сколько секунд отматывать назад при возобновлении просмотра с экрана «Продолжить просмотр» или страницы медиа.';

  @override
  String get settingsUnpauseRewindDescription =>
      'На сколько секунд отматывать назад при снятии видео с паузы.';

  @override
  String get settingsSkipBackLengthDescription =>
      'На сколько секунд перематывать назад при нажатии кнопки «Назад».';

  @override
  String get settingsOneSecond => '1 секунда';

  @override
  String get settingsThreeSeconds => '3 секунды';

  @override
  String get settingsFortyFiveSeconds => '45 секунд';

  @override
  String get settingsSixtySeconds => '60 секунд';

  @override
  String get settingsSkipForwardLengthDescription =>
      'На сколько секунд перематывать вперёд при нажатии кнопки «Вперёд».';

  @override
  String get settingsHideControlsAfter => 'Скрывать панель управления через';

  @override
  String get settingsHideControlsAfterDescription =>
      'Через сколько секунд скрывать элементы управления плеера после последнего нажатия или движения курсора.';

  @override
  String get settingsHdrControlsDimming => 'Затемнение интерфейса в HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Белый интерфейс выглядит слишком ярким поверх HDR-видео — этот параметр снижает его яркость во время воспроизведения.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Передавать битовый поток AC3 на внешний декодер';

  @override
  String get settingsCinemaMode => 'Режим кинотеатра';

  @override
  String get settingsCinemaModeSubtitle =>
      'Показывать трейлеры и прероллы перед началом фильма';

  @override
  String get settingsCinemaModeEpisodes => 'Режим кинотеатра для сериалов';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Показывать прероллы также перед эпизодами сериалов';

  @override
  String get settingsNextUpDisplayDescription =>
      '«Расширенный» показывает полную карточку с обложкой и описанием эпизода. «Компактный» отображает миниатюрный таймер обратного отсчёта. «Отключено» полностью скрывает подсказку.';

  @override
  String get settingsShort => 'Короткий';

  @override
  String get settingsLong => 'Длинный';

  @override
  String get settingsVeryLong => 'Очень длинный';

  @override
  String get settingsVideoStartDelay => 'Задержка начала видео';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value мс';
  }

  @override
  String get settingsLiveTvDirect => 'Прямой поток ТВ';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Включить прямое воспроизведение для прямого эфира';

  @override
  String get settingsOpenGroups => 'Открыть группы';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Создавайте группы SyncPlay, присоединяйтесь к ним и управляйте ими';

  @override
  String get settingsSyncplayEnabled => 'Включить SyncPlay';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Включить функции группового просмотра';

  @override
  String get settingsSyncplayButton => 'Кнопка SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Показывать кнопку SyncPlay на панели навигации';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Расширенная коррекция';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Включить точную подстройку синхронизации';

  @override
  String get settingsSyncplaySyncCorrection => 'Коррекция синхронизации';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Автоматически подстраивать воспроизведение для сохранения синхронности';

  @override
  String get settingsSyncplaySpeedToSync => 'Синхронизация скоростью';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Использовать плавное изменение скорости воспроизведения для синхронизации';

  @override
  String get settingsSyncplaySkipToSync => 'Синхронизация перемоткой';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Использовать перемотку при сильном рассинхроне';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Минимальный порог скорости';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Максимальный порог скорости';

  @override
  String get settingsSyncplaySpeedDuration =>
      'Длительность коррекции скоростью';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Минимальный порог перемотки';

  @override
  String get settingsSyncplayExtraOffset => 'Дополнительное смещение SyncPlay';

  @override
  String get onNow => 'Сейчас в эфире';

  @override
  String get collections => 'Коллекции';

  @override
  String get lastPlayed => 'Последний просмотр';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Новинки: $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Недавно вышедшее: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Автозапуск следующего эпизода';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Автоматически запускать следующий эпизод, когда он доступен.';

  @override
  String get skipSilenceTitle => 'Пропуск тишины';

  @override
  String get skipSilenceSubtitle =>
      'Автоматически пропускать тихие фрагменты, если поток поддерживает эту функцию.';

  @override
  String get allowExternalAudioEffectsTitle => 'Разрешить внешние аудиоэффекты';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Разрешить эквалайзерам и аудиоулучшайзерам (например, Wavelet) подключаться к сеансам Media3.';

  @override
  String get disableTunnelingTitle => 'Отключить туннелирование';

  @override
  String get disableTunnelingSubtitle =>
      'Принудительно воспроизводить видео без туннелирования. Помогает на устройствах, где при туннелировании возникают выпадения звука или изображения.';

  @override
  String get enableTunnelingTitle => 'Включить туннелирование';

  @override
  String get enableTunnelingSubtitle =>
      'Для опытных пользователей. Передаёт звук и видео по связанному аппаратному тракту. Выключено по умолчанию, так как на некоторых устройствах вызывает рассинхрон и выпадения.';

  @override
  String get mapDolbyVisionP7Title =>
      'Преобразовывать Dolby Vision Profile 7 в HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Воспроизводить потоки Dolby Vision Profile 7 как HDR10-совместимый HEVC на устройствах без поддержки Dolby Vision.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Воспроизводить Dolby Vision + HDR10+ как HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Отбрасывать слой Dolby Vision у видеофайлов, содержащих одновременно Dolby Vision и HDR10+. Включите, если такие файлы идут со звуком, но с чёрным экраном.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Использовать встроенные стили субтитров';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Применять цвета, шрифты и расположение из самой дорожки субтитров. Отключите, чтобы использовать собственные настройки стиля.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Использовать встроенный размер шрифта субтитров';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Применять размер шрифта из дорожки субтитров. Отключите, чтобы использовать размер из ваших настроек.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Показывать сведения о медиа';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Показывать описание выбранного элемента в верхней части страницы библиотеки.';

  @override
  String get libraryCardTitles => 'Подписи под постерами';

  @override
  String get libraryCardTitlesDescription =>
      'Показывать название и сведения под обложкой в сетках библиотек.';

  @override
  String get useDetailedSubHeadings => 'Подробные подзаголовки';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Показывать подробную или компактную строку сведений на страницах библиотек.';

  @override
  String get savedThemesDeleteDialogTitle => 'Удалить сохранённую тему?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Удалить «$themeName» из кэша этого устройства?';
  }

  @override
  String get themeStore => 'Магазин тем';

  @override
  String get themeStoreSubtitle => 'Просмотр и загрузка тем сообщества';

  @override
  String get themeStoreDescription =>
      'Сохраните тему, чтобы пользоваться ей как остальными сохранёнными темами.';

  @override
  String get themeStoreEmpty => 'Доступных тем пока нет.';

  @override
  String get themeStoreLoadFailed =>
      'Не удалось загрузить магазин тем. Проверьте подключение и повторите попытку.';

  @override
  String get themeStoreSave => 'Сохранить';

  @override
  String get themeStoreSaveAndApply => 'Сохранить и применить';

  @override
  String get themeStoreSaved => 'Сохранено';

  @override
  String get themeStoreInvalidMessage => 'Не удалось загрузить эту тему.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Не удалось загрузить эту тему. Проверьте подключение и повторите попытку.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Тема «$themeName» сохранена.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Тема «$themeName» удалена с этого устройства.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Не удалось удалить «$themeName».';
  }

  @override
  String get savedThemesTitle => 'Сохранённые темы';

  @override
  String get savedThemesEmpty =>
      'Для этого сервера сохранённых тем не найдено.';

  @override
  String get savedThemesListDescription =>
      'Темы с вашего сервера и сохранённые из Магазина тем. Здесь можно удалить только темы из Магазина тем.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • активна сейчас';
  }

  @override
  String get savedThemesDeleteTooltip => 'Удалить сохранённую тему';

  @override
  String get savedThemesManageSubtitle =>
      'Управление темами плагина, скачанными на это устройство';

  @override
  String get themePreview => 'Предпросмотр';

  @override
  String get themePreviewKeep => 'Держать';

  @override
  String get themePreviewRevert => 'Вернуть';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'У темы «$themeName» собственный макет';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Использовать её макет и на этом устройстве? Будут изменены: $settings.';
  }

  @override
  String get themeLayoutUse => 'Применить макет темы';

  @override
  String get themeLayoutKeepMine => 'Оставить свой';

  @override
  String get themeLayoutRestore => 'Восстановить прежний макет';

  @override
  String get themeLayoutScreens => 'Макет страницы описания';

  @override
  String get themeLayoutMediaBar => 'Макет медиапанели';

  @override
  String get themeScreenLayouts => 'Использовать макет темы';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'Тема «$themeName» использует собственный макет медиапанели вместо режима выше';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'Тема «$themeName» использует собственный макет этой страницы вместо стиля выше';
  }

  @override
  String get themeEditor => 'Редактор тем';

  @override
  String get themeEditorSubtitle => 'Открыть редактор тем Moonfin в браузере';

  @override
  String get homeScreen => 'Главный экран';

  @override
  String get bottomBar => 'Нижняя панель';

  @override
  String get homeRowsStyleClassic => 'Классический';

  @override
  String get homeRowsStyleModern => 'Современный';

  @override
  String get homeRowsStyleCarousel => 'Карусель';

  @override
  String get homeRowsSection => 'Ряды на главной';

  @override
  String get rowsType => 'Стиль рядов';

  @override
  String get rowsTypeDescription =>
      '«Классический» сохраняет индивидуальный тип изображений для каждого ряда и информационный оверлей. «Современный» использует ряды с переходом от постера к фоновому кадру.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Современные карточки в ряду «Мои медиа»';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Показывать постеры, увеличивающиеся при фокусе. Отключите, чтобы всегда отображать горизонтальные миниатюры.';

  @override
  String get homeRowsAllRows => 'Все строки';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Используется для строк с параметром «Как для всех строк»';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Изображение карточки для строк с параметром «Как для всех строк»';

  @override
  String get homeRowTypeCarouselDescription =>
      'Панель с информацией под строкой';

  @override
  String get homeRowTypeModernDescription =>
      'Краткая строка с информацией под карточкой';

  @override
  String get homeRowTypeClassicDescription =>
      'Выбор типа изображения, подробности вверху Главной';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Карточки сохраняют форму, без подробностей';

  @override
  String get homeRowFollowAllRows => 'Как для всех рядов';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Сейчас: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Как для всех рядов ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Подробности показаны';

  @override
  String get homeRowDetailsOff => 'Подробности скрыты';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Показывать подробности о выбранном элементе на панели под рядом';

  @override
  String get homeRowDetailsModernDescription =>
      'Показывать рейтинги и описание выбранного элемента под карточкой';

  @override
  String get homeRowDetailsClassicDescription =>
      'Показывать подробности о выбранном элементе вверху Главной';

  @override
  String get homeRowImageTypeDescription =>
      'Изображение карточки для этого ряда';

  @override
  String get homeRowOptions => 'Параметры';

  @override
  String get homeRowShowOnHome => 'Показывать на Главной';

  @override
  String get homeRowMusicNote =>
      'Для музыкальных рядов используются квадратные обложки без подробностей, поэтому параметры «Карусель», «Тип изображения» и «Подробности» здесь недоступны.';

  @override
  String get homeRowMyMediaNote =>
      'В разделе «Мои медиа» используются плитки библиотек без подробностей, поэтому параметры «Карусель», «Тип изображения» и «Подробности» здесь недоступны.';

  @override
  String get homeRowMergedNextUpNote =>
      'Объединено с рядом «Продолжить просмотр», который задаёт оформление этого ряда.';

  @override
  String get sortOrder => 'Порядок сортировки';

  @override
  String get ascending => 'По возрастанию';

  @override
  String get descending => 'По убыванию';

  @override
  String get displayFavoritesRows => 'Показывать ряды избранного';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Показывать ряды с избранными фильмами, сериалами и другим в разделах главной.';

  @override
  String get favoritesRowSorting => 'Сортировка рядов избранного';

  @override
  String get favoritesRowSortingDescription =>
      'Сортировать ряды избранного по дате добавления, дате выхода, алфавиту и другим параметрам.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Сортировать ряды избранного по возрастанию или убыванию.';

  @override
  String get displayCollectionsRows => 'Показывать ряды коллекций';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Показывать ряды коллекций в разделах главной.';

  @override
  String get collectionsRowSorting => 'Сортировка рядов коллекций';

  @override
  String get collectionsRowSortingDescription =>
      'Сортировать ряды коллекций по дате добавления, дате выхода, алфавиту и другим параметрам.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Сортировать ряды коллекций по возрастанию или убыванию.';

  @override
  String get collectionsRowShowEpisodes => 'Показывать отдельные эпизоды';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Разворачивать сериалы, показывая каждый эпизод отдельно.';

  @override
  String get displayGenresRows => 'Показывать ряды жанров';

  @override
  String get displayGenresRowsSubtitle =>
      'Показывать ряды жанров в разделах главной.';

  @override
  String get genresRowSorting => 'Сортировка рядов жанров';

  @override
  String get genresRowSortingDescription =>
      'Сортировать ряды жанров по дате добавления, дате выхода, алфавиту и другим параметрам.';

  @override
  String get genresRowSortOrderDescription =>
      'Сортировать ряды жанров по возрастанию или убыванию.';

  @override
  String get genresRowItems => 'Содержимое рядов жанров';

  @override
  String get genresRowItemsDescription =>
      'Показывать в рядах жанров фильмы, сериалы или всё вместе.';

  @override
  String get displayStudiosRows => 'Показывать ряд студий';

  @override
  String get displayStudiosRowsSubtitle =>
      'Отображать ряд студий в разделах главной страницы.';

  @override
  String get sinceYouWatched => 'Поскольку вы смотрели';

  @override
  String get sinceYouWatchedRowTitle => 'Поскольку вы смотрели';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Поскольку вы смотрели «$title»';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Ряд «Поскольку вы смотрели» $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Показывать ряды «Поскольку вы смотрели»';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Отображать и настраивать ряды рекомендаций на основе просмотренного.';

  @override
  String get sinceYouWatchedSource => 'Источник рекомендаций';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Выберите источник рекомендаций («Moonfin рекомендует» — локальный алгоритм, «Рекомендации сервера» — от медиасервера, «Схожесть TMDb» — требует интеграцию с Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin рекомендует';

  @override
  String get sinceYouWatchedSourceServer => 'Рекомендации сервера';

  @override
  String get sinceYouWatchedSourceOnline => 'Схожесть TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Тип контента';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Выберите тип рекомендуемых элементов';

  @override
  String get sinceYouWatchedSourceItem => 'Исходный элемент';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Выберите фильм или сериал, на основе которого строить рекомендации';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Недавно просмотренное';

  @override
  String get sinceYouWatchedNumRows => 'Количество рядов';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Сколько рядов «Поскольку вы смотрели» отображать (1–5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Включать уже просмотренное';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Показывать в рекомендациях уже просмотренные фильмы и сериалы';

  @override
  String get studiosRowSorting => 'Сортировка ряда студий';

  @override
  String get studiosRowSortingDescription =>
      'Сортировать студии по названию, дате добавления и другим параметрам.';

  @override
  String get studiosRowSortOrderDescription =>
      'Выберите сортировку по возрастанию или убыванию.';

  @override
  String get selectStudiosToInclude => 'Выбор студий для показа';

  @override
  String get selectStudiosToIncludeDescription =>
      'Выберите студии, которые будут отображаться в ряду на главной.';

  @override
  String get selectAllStudios => 'Выбрать все';

  @override
  String get deselectAllStudios => 'Снять выделение';

  @override
  String get tvStudiosFilter => 'Телестудии';

  @override
  String get movieStudiosFilter => 'Киностудии';

  @override
  String get selectedStudiosFilter => 'Выбранные студии';

  @override
  String get unselectedStudiosFilter => 'Невыбранные студии';

  @override
  String get filtersHeader => 'Фильтры';

  @override
  String get showHeader => 'Показать';

  @override
  String get displayPlaylistsRows => 'Показывать ряды плейлистов';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Показывать ряды плейлистов в разделах главной.';

  @override
  String get playlistsRowSorting => 'Сортировка рядов плейлистов';

  @override
  String get playlistsRowSortingDescription =>
      'Сортировать ряды плейлистов по дате добавления, дате выхода, алфавиту и другим параметрам.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Сортировать ряды плейлистов по возрастанию или убыванию.';

  @override
  String get playlistsRowShowEpisodes => 'Показывать отдельные эпизоды';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Разворачивать сериалы, показывая каждый эпизод отдельно.';

  @override
  String get displayAudioRows => 'Показывать аудиоряды';

  @override
  String get displayAudioRowsSubtitle =>
      'Показывать аудиоряды в разделах главной.';

  @override
  String get audioRowsSorting => 'Сортировка аудиорядов';

  @override
  String get audioRowsSortingDescription =>
      'Сортировать аудиоряды по дате добавления, дате выхода, алфавиту и другим параметрам.';

  @override
  String get audioRowsSortOrderDescription =>
      'Сортировать аудиоряды по возрастанию или убыванию.';

  @override
  String get sorting => 'Сортировка';

  @override
  String get imdbRowsSorting => 'Сортировка рядов IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Сортировать ряды IMDb по названию, дате выхода, рейтингу и другим параметрам.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Сортировать ряды IMDb по возрастанию или убыванию.';

  @override
  String get tmdbRowsSorting => 'Сортировка рядов TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Сортировать ряды TMDB по названию, дате выхода, рейтингу и другим параметрам.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Сортировать ряды TMDB по возрастанию или убыванию.';

  @override
  String get seerrRowsSorting => 'Сортировка рядов Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Сортировать ряды Seerr по названию, дате выхода, рейтингу и другим параметрам.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Сортировать ряды Seerr по возрастанию или убыванию.';

  @override
  String get externalRowSortDefault => 'По умолчанию (порядок списка)';

  @override
  String get externalRowSortName => 'Названию';

  @override
  String get externalRowSortReleaseDate => 'Дате выхода';

  @override
  String get externalRowSortRating => 'Рейтингу';

  @override
  String get externalRowSortPopularity => 'Популярности';

  @override
  String get externalRowSortShuffle => 'Случайно';

  @override
  String get audioPlaylists => 'Аудиоплейлисты';

  @override
  String get appearance => 'Внешний вид';

  @override
  String get layout => 'Компоновка';

  @override
  String get theme => 'Тема';

  @override
  String get keyboard => 'Клавиатура';

  @override
  String get navButtons => 'Кнопки';

  @override
  String get rendering => 'Отрисовка';

  @override
  String get mpvConfiguration => 'Настройка mpv';

  @override
  String get cardSize => 'Размер карточек';

  @override
  String get externalPlayerApp => 'Внешний плеер';

  @override
  String get externalPlayerAppDescription =>
      'Выберите внешний плеер для запуска по долгому нажатию';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Предлагать выбор приложения при каждом запуске воспроизведения.';

  @override
  String get loadingInstalledPlayers => 'Поиск установленных плееров...';

  @override
  String get connection => 'Подключение';

  @override
  String get locallyDecodedCodecs => 'Кодеки локального декодирования';

  @override
  String get transcodeTargetCodecs => 'Целевые кодеки транскодирования';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Поддерживается на этом устройстве';

  @override
  String get notSupportedOnThisDevice => 'Не поддерживается на этом устройстве';

  @override
  String get mediaPlayerBehavior => 'Поведение плеера';

  @override
  String get playbackEnhancements => 'Улучшения воспроизведения';

  @override
  String get alwaysOn => 'Всегда включено.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Заменять кнопку «Пропустить титры» на «Далее»';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Показывать карточку «Далее» вместо кнопки пропуска титров.';

  @override
  String get playerRouting => 'Маршрутизация плеера';

  @override
  String get preferSoftwareDecoders => 'Предпочитать программные декодеры';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Использовать FFmpeg (звук) и libgav1 (AV1) вместо аппаратных декодеров. Отключите, если перестаёт работать passthrough звука по HDMI.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Прямое воспроизведение HEVC (программное декодирование)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Воспроизводить HEVC до 1080p напрямую без транскодирования на сервере. Эта модель Apple TV декодирует HEVC программно, поэтому тяжёлые 10-битные файлы с высоким битрейтом могут подтормаживать.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Прямое воспроизведение 4K AV1 (программное декодирование)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Воспроизводить AV1 выше 1080p (включая HDR10) напрямую без транскодирования. Это устройство декодирует AV1 программно, поэтому тяжёлые 4K-файлы с высоким битрейтом могут подтормаживать.';

  @override
  String get cadenceSlowdown => 'Плавные 24 кадр/с на ТВ 60 Гц';

  @override
  String get cadenceSlowdownSubtitle =>
      'Когда автосмена частоты кадров отключена, воспроизводить видео 24 кадр/с на 0,1% медленнее для устранения рывков на экране 60 Гц. Не работает при передаче звука по passthrough на ресивер.';

  @override
  String get upscaleLowResolutionVideo => 'Масштабировать видео ниже 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Повышает чёткость видео SD и 720p до разрешения экрана. Требуется iOS, tvOS или macOS 26 и увеличивает энергопотребление. HDR и Dolby Vision работают как обычно.';

  @override
  String get upscaleFullHdVideo => 'Масштабировать видео 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Повышает чёткость видео 1080p на экранах с более высоким разрешением, например 4K ТВ. Требуется iOS, tvOS или macOS 26 и увеличивает энергопотребление. На Apple TV звук Dolby Atmos в Dolby Digital Plus воспроизводится как обычный многоканальный звук.';

  @override
  String get upscaleAnimationLineArt =>
      'Масштабировать аниме и рисованную анимацию';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Использует алгоритм чётких контуров для мультсериалов и контента в жанре «Аниме» до 1080p. Требуется iOS, tvOS или macOS 26 и увеличивает энергопотребление.';

  @override
  String get hdrToneMapping => 'Тональная компрессия HDR';

  @override
  String get hdrToneMappingDescription =>
      'Укажите пиковую яркость вашего экрана, чтобы Moonfin адаптировал под неё более яркий контент HDR10. Требуется tvOS или macOS 26. Dolby Vision и HDR10+ работают как обычно. На Apple TV Dolby Atmos в Dolby Digital Plus воспроизводится как обычный многоканальный звук.';

  @override
  String get binauralHeadphones => 'Бинауральный звук для наушников';

  @override
  String get binauralHeadphonesSubtitle =>
      'Преобразует звук 5.1 и 7.1 в объёмное 3D-стерео. Работает только при подключённых наушниках.';

  @override
  String get atmosSpeakerLayout => 'Конфигурация динамиков Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Сохраняет Dolby Atmos в видео, которые Apple TV декодирует самостоятельно, например в формате AV1. Выберите конфигурацию динамиков ресивера или саундбара либо оставьте параметр выключенным, если Atmos не поддерживается.';

  @override
  String get loudnessTarget => 'Целевая громкость';

  @override
  String get loudnessTargetDescription =>
      'Выравнивает громкость тихих фильмов и сериалов, не приглушая громкие сцены. При включении Atmos воспроизводится как обычный объёмный звук, а passthrough отключается.';

  @override
  String get loudnessTargetStandard => 'Стандартная (−24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Высокая (−16 LUFS)';

  @override
  String get bufferAhead => 'Предзагрузка буфера';

  @override
  String get bufferAheadDescription =>
      'Насколько вперёд буферизовать видео при воспроизведении. Больший буфер помогает при слабом соединении, но занимает больше места. Не влияет на прямой эфир и транскодирование.';

  @override
  String get bufferAheadWholeVideo => 'Весь файл целиком';

  @override
  String get cadenceTipTitle => 'Включите согласование частоты кадров';

  @override
  String get cadenceTipMessage =>
      'Это видео не может воспроизводиться плавно при текущей частоте обновления телевизора. На Apple TV откройте Настройки > Видео и аудио > Согласование контента и включите «Согласование частоты кадров».';

  @override
  String get cadenceTipSlowdownHint =>
      'Либо включите «Плавные 24 кадр/с на ТВ 60 Гц» в Moonfin: Воспроизведение > Качество и декодирование.';

  @override
  String get useExternalPlayer => 'Использовать внешний плеер';

  @override
  String get useExternalPlayerSubtitle =>
      'Открывать видео в выбранном внешнем приложении на Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Только для прямого эфира';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Использовать внешний плеер только для телеканалов, а всё остальное открывать во встроенном плеере.';

  @override
  String get automaticQueuing => 'Автоматическая очередь';

  @override
  String get preferSdhSubtitles => 'Предпочитать субтитры SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Отдавать приоритет дорожкам SDH/CC при автоматическом выборе субтитров.';

  @override
  String get preferTextSubtitles => 'Предпочитать текстовые субтитры';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Отдавать приоритет текстовым субтитрам (SRT, VTT) перед графическими (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Предпочитать внешние субтитры';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Отдавать приоритет отдельным файлам субтитров перед встроенными дорожками.';

  @override
  String get rewindSubtitles => 'Субтитры при короткой перемотке назад';

  @override
  String get rewindSubtitlesDescription =>
      'Если субтитры выключены, при перемотке назад на 30 секунд или меньше они временно включатся, пока воспроизведение не дойдёт до прежнего места.';

  @override
  String get quickSubtitleToggle => 'Быстрое переключение субтитров';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Нажмите «Вверх», когда элементы управления скрыты, или коротко нажмите кнопку CC на пульте, чтобы включить или выключить субтитры. Удерживайте кнопку CC, чтобы выбрать дорожку.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Нажмите кнопку субтитров, чтобы включить или выключить их. Удерживайте её, чтобы выбрать дорожку.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Нажмите C или щёлкните кнопку субтитров, чтобы включить или выключить их. Удерживайте кнопку, чтобы выбрать дорожку.';

  @override
  String get quickSubtitleToggleToast => 'Уведомление о переключении субтитров';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Показывать краткое уведомление при быстром переключении субтитров.';

  @override
  String get playerSubtitlesOff => 'Субтитры: выключены';

  @override
  String playerSubtitlesOn(String track) {
    return 'Субтитры: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Нет доступных субтитров';

  @override
  String get webDiagnostics => 'Веб-диагностика';

  @override
  String get webDiagnosticsTitle => 'Веб-диагностика Moonfin';

  @override
  String get webDiagnosticsIntro =>
      'Эта страница помогает выявить проблемы подключения в браузере (CORS, смешанный контент и параметры обнаружения сервера).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Обнаружена ошибка смешанного контента (Mixed Content)';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Обнаружена ошибка CORS / preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin обнаружил, что страница по HTTPS обращается к серверу по HTTP. Браузеры блокируют такие запросы до их отправки на сервер.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin обнаружил блокировку запроса браузером. Обычно это связано с отсутствием заголовков CORS или обработки preflight-запросов на медиасервере.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Целевой URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Подробности: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Текущий контекст выполнения';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Схема';

  @override
  String get webDiagnosticsPluginMode => 'Режим плагина';

  @override
  String get webDiagnosticsWebRtcScan => 'Сканирование WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'Принудительный URL сервера';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL сервера по умолчанию';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL прокси обнаружения';

  @override
  String get notConfigured => 'не настроено';

  @override
  String get webDiagnosticsMixedContent => 'Смешанный контент';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Эта страница открыта по HTTPS, но один или несколько настроенных адресов используют HTTP. Браузеры блокируют обращения HTTPS-страниц к HTTP-API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Решение: используйте HTTPS для медиасервера или обратного прокси либо открывайте Moonfin по HTTP только в доверенной локальной сети.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'В текущих настройках явных проблем со смешанным контентом не обнаружено.';

  @override
  String get webDiagnosticsCorsChecklist => 'Чек-лист настройки CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Разрешите источник (origin) браузера в заголовке Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Добавьте Authorization, X-Emby-Authorization и X-Emby-Token в Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Откройте Content-Range и Accept-Ranges для потоковой передачи и перемотки.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Возвращайте код 204 на preflight-запросы OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Пример конфигурации заголовков (в стиле nginx)';

  @override
  String get note => 'Примечание';

  @override
  String get webDiagnosticsNonWebNote =>
      'Этот экран диагностики предназначен для веб-версии. На других платформах эти проверки неприменимы.';

  @override
  String get backToServerSelect => 'Назад к выбору сервера';

  @override
  String get signOutAllUsers => 'Выйти из всех аккаунтов';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Доступ к микрофону запрещён навсегда. Разрешите его в настройках устройства.';

  @override
  String get voiceSearchPermissionRequired =>
      'Для голосового поиска нужен доступ к микрофону.';

  @override
  String get voiceSearchNoMatch =>
      'Не удалось распознать запрос. Попробуйте ещё раз.';

  @override
  String get voiceSearchNoSpeechDetected => 'Речь не обнаружена.';

  @override
  String get voiceSearchMicrophoneError => 'Ошибка микрофона.';

  @override
  String get voiceSearchNeedsInternet =>
      'Для голосового поиска нужен интернет.';

  @override
  String get voiceSearchServiceBusy =>
      'Служба распознавания речи занята. Попробуйте позже.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Доступ к микрофону запрещён навсегда.';

  @override
  String get microphonePermissionDenied => 'Доступ к микрофону запрещён.';

  @override
  String get speechRecognitionUnavailable =>
      'Распознавание речи недоступно на этом устройстве.';

  @override
  String get openIosRoutePicker => 'Открыть выбор аудиовыхода iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Выбор устройства AirPlay недоступен на этом устройстве.';

  @override
  String get videos => 'Видео';

  @override
  String get programs => 'Передачи';

  @override
  String get songs => 'Треки';

  @override
  String get photoAlbums => 'Фотоальбомы';

  @override
  String get photos => 'Фотографии';

  @override
  String get people => 'Персоны';

  @override
  String get recentlyReleasedEpisodes => 'Недавно вышедшие эпизоды';

  @override
  String get watchAgain => 'Посмотреть снова';

  @override
  String get guestAppearances => 'Гостевое участие';

  @override
  String get appearancesSeerr => 'Участие в проектах (Seerr)';

  @override
  String get crewContributionsSeerr => 'Участие в съёмочной группе (Seerr)';

  @override
  String get personWebsite => 'Официальный сайт';

  @override
  String get watchWithGroup => 'Смотреть с группой';

  @override
  String get watchPartyGroupSubtitles => 'Субтитры для всех';

  @override
  String get watchPartyOwnSubtitles => 'На выбор каждого участника';

  @override
  String get watchPartyLobby => 'В лобби';

  @override
  String get watchPartyUpNextLabel => 'Далее';

  @override
  String get watchPartyRoomSettings => 'Настройки комнаты';

  @override
  String get watchPartyCodeOrLink => 'Код комнаты или ссылка-приглашение';

  @override
  String get watchPartyCopyInvite => 'Скопировать ссылку-приглашение';

  @override
  String get watchPartyInviteCopied => 'Ссылка-приглашение скопирована';

  @override
  String get watchPartyLetEveryoneVote => 'Разрешить всем голосовать за фильмы';

  @override
  String get watchPartyVoteHelp =>
      'Добавьте фильмы для общего голосования, а затем запустите выбранный. Серии сериалов по-прежнему выбираете только вы.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Проголосуйте за фильм, который хотите посмотреть. Организатор запустит один из вариантов.';

  @override
  String get watchPartySearchMovies => 'Поиск фильмов';

  @override
  String get watchPartyNoSuggestions => 'Фильмов для голосования пока нет.';

  @override
  String get watchPartySuggested => 'Добавлено в голосование';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count голоса',
      many: '$count голосов',
      few: '$count голоса',
      one: '$count голос',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Совместный просмотр';

  @override
  String get watchPartyUnavailable =>
      'Этот сервер не поддерживает совместный просмотр.';

  @override
  String get watchPartyRoomCode => 'Код комнаты';

  @override
  String get watchPartyStart => 'Начать совместный просмотр';

  @override
  String get watchPartyPickTitle =>
      'Откройте фильм или сериал и выберите «Смотреть с группой», чтобы запустить просмотр.';

  @override
  String get watchPartyWaitingForHost => 'Ожидание выбора организатора.';

  @override
  String get watchPartyShareCode =>
      'Другие участники могут подключиться по этому коду на экране совместного просмотра.';

  @override
  String get watchPartyReconnecting => 'Переподключение...';

  @override
  String get watchPartyOffline => 'не в сети';

  @override
  String get watchPartyStartForEveryone => 'Запустить для всех';

  @override
  String watchPartyResumeAt(String time) {
    return 'Продолжить с $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Начать сначала';

  @override
  String watchPartyResumeWhere(String name) {
    return 'С места, на котором остановился $name (самая ранняя позиция среди участников).';
  }

  @override
  String get watchPartyResumeEarliest =>
      'С самой ранней позиции, до которой дошёл кто-либо из участников.';

  @override
  String get watchPartyResumeYours =>
      'С места, где остановились вы. Все начнут с этой точки.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участника ещё не начинали просмотр.',
      many: '$count участников ещё не начинали просмотр.',
      few: '$count участника ещё не начинали просмотр.',
      one: '1 участник ещё не начинал просмотр.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Вернуться в лобби';

  @override
  String get watchPartyGuestsCanPause =>
      'Участники могут ставить на паузу и запускать';

  @override
  String get watchPartyEnd => 'Завершить для всех';

  @override
  String get watchPartyEnded => 'Совместный просмотр завершён.';

  @override
  String get watchPartyStaged => 'Выбрано для совместного просмотра';

  @override
  String watchPartyUpNext(String title) {
    return 'Далее: $title';
  }

  @override
  String get watchParties => 'Совместный просмотр';

  @override
  String get watchPartyStartWith => 'Создавать комнаты через';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Чат, реакции и голосование. Работает через Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Встроенная функция Jellyfin. Могут подключаться друзья из других клиентов Jellyfin.';

  @override
  String get watchPartyServiceNote =>
      'Вы можете подключаться к комнатам обоих типов. Эта настройка определяет только тип создаваемых вами комнат.';

  @override
  String get watchPartyDuringParty => 'Во время просмотра';

  @override
  String get watchPartyChatOverlay => 'Показывать чат поверх видео';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Новые сообщения отображаются поверх видео на несколько секунд';

  @override
  String get watchPartyAlerts => 'Уведомления о комнатах';

  @override
  String get watchPartyAlertsSubtitle =>
      'Сообщать, когда кто-то на сервере начинает совместный просмотр';

  @override
  String get watchPartyJoinWithCode => 'Войти по коду';

  @override
  String get watchPartyOnThisServer => 'На этом сервере';

  @override
  String watchPartyCountOnServer(int count) {
    return 'Активных комнат: $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'Для входа нужен доступ к контенту. Комната закрывается, когда её покидает последний участник.';

  @override
  String get watchPartyRoomsEmpty =>
      'Здесь появятся активные комнаты на сервере. Если у вас есть код, нажмите «Войти по коду».';

  @override
  String get watchPartyPasteHint =>
      'Сюда также можно вставить ссылку-приглашение. На телефоне ссылка сразу открывает комнату в Moonfin.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Смотрят $count',
      many: 'Смотрят $count',
      few: 'Смотрят $count',
      one: 'Смотрит $count',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Комната пользователя $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Общее управление';

  @override
  String get watchPartyVotingNow => 'Идёт голосование за фильм';

  @override
  String get watchPartyNeedsMoonbase =>
      'Для совместного просмотра нужен плагин Moonbase';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Попросите администратора сервера установить плагин Moonbase. На сервере Jellyfin можно использовать SyncPlay без плагина.';

  @override
  String get watchPartyWrongPin => 'Неверный PIN-код. Попробуйте ещё раз.';

  @override
  String get watchPartyTooManyTries =>
      'Слишком много попыток. Подождите минуту.';

  @override
  String get watchPartyFull => 'В этой комнате больше нет мест.';

  @override
  String get watchPartyNoSuchCode => 'Комната с таким кодом не найдена.';

  @override
  String get watchPartyNoAccess =>
      'У вас нет доступа к контенту, который сейчас смотрят в этой комнате.';

  @override
  String get watchPartyRemoved => 'Организатор исключил вас из комнаты.';

  @override
  String get watchPartyYours => 'Ваша комната';

  @override
  String get watchPartyInviteHint =>
      'Отправьте ссылку в любой мессенджер — она откроет страницу сервера с кнопкой перехода в Moonfin.';

  @override
  String get watchPartySendInvite => 'Отправить приглашение';

  @override
  String get watchPartyScanInvite =>
      'Отсканируйте QR-код телефоном, чтобы получить ссылку и переслать её, или просто поделитесь кодом.';

  @override
  String get watchPartyStartsTogether =>
      'Запуск ждёт готовности плееров всех участников (до 10 секунд), затем идёт отсчёт 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Синхронизировано';

  @override
  String get watchPartyStatusCatchingUp => 'Догоняет';

  @override
  String get watchPartyStatusBuffering => 'Буферизация';

  @override
  String get watchPartyStatusNotWatching => 'Не смотрит';

  @override
  String get watchPartyStatusReady => 'Готов';

  @override
  String get watchPartyStatusJoining => 'Подключается';

  @override
  String get watchPartyHost => 'Организатор';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Ожидание плеера: $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ожидание $count плееров',
      many: 'Ожидание $count плееров',
      few: 'Ожидание $count плееров',
      one: 'Ожидание $count плеера',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Запуск через $seconds с';
  }

  @override
  String get watchPartyStartingTogether => 'Синхронный запуск';

  @override
  String watchPartyToastPaused(String name) {
    return '$name поставил на паузу';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name возобновил просмотр';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name перемотал на $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name присоединился';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name вышел';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name включил «$title»';
  }

  @override
  String get watchPartyToastYouAreHost => 'Теперь вы организатор';

  @override
  String watchPartyToastNewHost(String name) {
    return 'Новый организатор: $name';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Теперь управлять воспроизведением могут все';

  @override
  String get watchPartyToastHostControls =>
      'Теперь управлять воспроизведением может только организатор';

  @override
  String get watchPartyOnlyHostControls =>
      'Управлять воспроизведением может только организатор.';

  @override
  String get watchPartyToastReconnecting => 'Переподключение к комнате...';

  @override
  String get watchPartyToastReconnected => 'Подключение восстановлено';

  @override
  String watchPartyToastEnded(String name) {
    return '$name завершил совместный просмотр';
  }

  @override
  String get watchPartyChat => 'Чат';

  @override
  String get watchPartySendToParty => 'Сообщение в комнату';

  @override
  String get watchPartyBackToClose => 'Назад — закрыть';

  @override
  String get watchPartyType => 'Написать';

  @override
  String get watchPartyReplyHaha => 'Ха-ха';

  @override
  String get watchPartyReplyNoWay => 'Да ладно!';

  @override
  String get watchPartyReplyPausePlease => 'Паузу, пожалуйста';

  @override
  String get watchPartyReplyBrb => 'Скоро вернусь';

  @override
  String get watchPartyReplyAgain => 'Ещё раз!';

  @override
  String get watchPartyReactionLove => 'Нравится';

  @override
  String get watchPartyReactionHaha => 'Смешно';

  @override
  String get watchPartyReactionWow => 'Ого';

  @override
  String get watchPartyReactionSad => 'Грустно';

  @override
  String get watchPartyReactionFire => 'Огонь';

  @override
  String get watchPartyReactionPopcorn => 'Попкорн';

  @override
  String get watchPartyMakeHost => 'Сделать организатором';

  @override
  String get watchPartyEveryoneControls => 'Общее управление воспроизведением';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Любой участник может ставить на паузу, запускать и перематывать';

  @override
  String get watchPartyRoomPin => 'PIN-код комнаты';

  @override
  String get watchPartyRoomPinHint => 'Запрашивать PIN-код при входе в комнату';

  @override
  String get watchPartyPinDigits => 'От 4 до 8 цифр';

  @override
  String get watchPartyLeave => 'Выйти';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Выйти · организатором станет $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name начал совместный просмотр';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count в лобби',
      many: '$title · $count в лобби',
      few: '$title · $count в лобби',
      one: '$title · $count в лобби',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Комната закреплена первой в разделе «Совместный просмотр» на главной';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Это приглашение с сервера $address, который ещё не добавлен. Добавить его и войти?';
  }

  @override
  String get disk => 'Диск';

  @override
  String get openInBrowser => 'Открыть в браузере';

  @override
  String get achievementBadges => 'Достижения и награды';

  @override
  String get achievementBadgesSubtitle =>
      'Значки, ранги и задания за просмотр контента';

  @override
  String get achievementsBadges => 'Значки';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return 'Открыто $unlocked из $total значков';
  }

  @override
  String get achievementsUnlockToasts => 'Уведомления о достижениях';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Показывать уведомление при получении нового значка';

  @override
  String get achievementsUnlockedNotification => 'Достижение получено';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Получено $count достижения',
      many: 'Получено $count достижений',
      few: 'Получено $count достижения',
      one: 'Получено $count достижение',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count ещё';
  }

  @override
  String get achievementsQuests => 'Задания';

  @override
  String achievementsQuestCount(int count) {
    return 'Выполнено: $count';
  }

  @override
  String get achievementsLeaderboard => 'Таблица лидеров';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Сравните свои успехи с другими пользователями сервера';

  @override
  String get achievementsRecap => 'Итоги';

  @override
  String get achievementsRecapSubtitle => 'Что вы смотрели за последнее время';

  @override
  String get achievementsLibraryCompletion => 'Прогресс по библиотекам';

  @override
  String achievementsLibraryCount(int count) {
    return 'Библиотек: $count';
  }

  @override
  String achievementsScore(int score) {
    return 'Очков: $score';
  }

  @override
  String get achievementsScoreLabel => 'Очки';

  @override
  String get achievementsTopRank => 'Достигнут максимальный ранг';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return 'До ранга «$tier» осталось очков: $points';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Серия: $days дн.';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Рекорд: $days дн.';
  }

  @override
  String get achievementsShowcase => 'Витрина значков';

  @override
  String get achievementsUnlocked => 'Открытые';

  @override
  String get achievementsLocked => 'Закрытые';

  @override
  String get achievementsNothingHere => 'Здесь пока пусто.';

  @override
  String get achievementsHiddenBadge => 'Скрытое достижение';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Получено: $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points очк.';
  }

  @override
  String get achievementsDailyQuests => 'Ежедневные';

  @override
  String get achievementsWeeklyQuests => 'Еженедельные';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Обновить ежедневные задания';

  @override
  String get achievementsRerollWeekly => 'Обновить еженедельные задания';

  @override
  String get achievementsRerollOffer =>
      'Заменить текущий набор заданий на новый';

  @override
  String get achievementsRerollSpentDaily =>
      'Использовано сегодня, обновится в полночь UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Использовано на этой неделе, обновится в понедельник UTC';

  @override
  String get achievementsRerollConfirm => 'Заменить эти задания?';

  @override
  String get achievementsRerollConfirmBody =>
      'Доступна одна замена в день и одна в неделю. Это действие потратит текущую попытку.';

  @override
  String get achievementsRerollFailed => 'Не удалось обновить задания.';

  @override
  String get achievementsSuggested => 'Что посмотреть для получения';

  @override
  String get achievementsNoSuggestions =>
      'Для этого значка пока нет рекомендаций.';

  @override
  String get achievementsProgressLabel => 'Прогресс';

  @override
  String get achievementsLoadout => 'Снаряжение';

  @override
  String get achievementsLoadoutSubtitle =>
      'Доступные очки и активные усилители';

  @override
  String get achievementsAppearance => 'Оформление профиля';

  @override
  String get achievementsAppearanceSubtitle => 'Аватар и титул в вашем профиле';

  @override
  String get achievementsAvatars => 'Аватары';

  @override
  String get achievementsTitles => 'Титулы';

  @override
  String get achievementsEquipped => 'Выбрано';

  @override
  String get achievementsOwned => 'В наличии';

  @override
  String achievementsEarnedAt(int score) {
    return 'Открывается при $score общих очках';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'На этом сервере нет доступных аватаров или титулов.';

  @override
  String get achievementsAppearanceFailed =>
      'Не удалось изменить оформление профиля.';

  @override
  String get achievementsPowerUps => 'Усилители';

  @override
  String get achievementsStats => 'Статистика';

  @override
  String get achievementsStatsSubtitle =>
      'Ваши рекорды и общая статистика сервера';

  @override
  String get achievementsStatsWatched => 'Просмотрено';

  @override
  String get achievementsStatsBests => 'Рекорды';

  @override
  String get achievementsStatsHabits => 'Привычки';

  @override
  String get achievementsStatsVariety => 'Разнообразие';

  @override
  String get achievementsStatsServer => 'Статистика сервера';

  @override
  String get achievementsStatsClock => 'Время просмотра';

  @override
  String get achievementsStatItems => 'Просмотрено элементов';

  @override
  String get achievementsStatMovies => 'Просмотрено фильмов';

  @override
  String get achievementsStatSeries => 'Завершено сериалов';

  @override
  String get achievementsStatHours => 'Часов просмотра';

  @override
  String get achievementsStatDays => 'Дней просмотра';

  @override
  String get achievementsStatRewatches => 'Повторных просмотров';

  @override
  String get achievementsStatBestWatchStreak => 'Лучшая серия просмотров';

  @override
  String get achievementsStatBestLoginStreak => 'Лучшая серия входов';

  @override
  String get achievementsStatMostEpisodes => 'Максимум серий за день';

  @override
  String get achievementsStatMostMovies => 'Максимум фильмов за день';

  @override
  String get achievementsStatLongestItem => 'Самый длинный просмотр';

  @override
  String get achievementsStatBestCombo => 'Лучшее комбо';

  @override
  String get achievementsStatLateNight => 'Ночных сеансов';

  @override
  String get achievementsStatEarlyMorning => 'Утренних сеансов';

  @override
  String get achievementsStatWeekend => 'Сеансов в выходные';

  @override
  String get achievementsStatDaysSignedIn => 'Дней в сети';

  @override
  String get achievementsStatLibraries => 'Посещено библиотек';

  @override
  String get achievementsStatGenres => 'Изучено жанров';

  @override
  String get achievementsStatDecades => 'Охвачено десятилетий';

  @override
  String get achievementsStatCountries => 'Стран производства';

  @override
  String get achievementsStatLanguages => 'Языков оригинала';

  @override
  String get achievementsStatUsers => 'Пользователи';

  @override
  String get achievementsStatBadgesUnlocked => 'Открыто значков';

  @override
  String get achievementsStatScoreEarned => 'Заработано очков';

  @override
  String get achievementsStatCommonBadge => 'Самый частый значок';

  @override
  String get achievementsActivity => 'Активность';

  @override
  String get achievementsActivitySubtitle =>
      'Недавние достижения пользователей сервера';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user получил значок «$badge»';
  }

  @override
  String get achievementsShop => 'Магазин';

  @override
  String get achievementsShopSubtitle => 'Обменяйте очки на усилители';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'В магазине сейчас ничего нет.';

  @override
  String get achievementsBuyConfirm => 'Купить этот предмет?';

  @override
  String get achievementsBuyConfirmBody =>
      'Очки будут списаны с вашего баланса.';

  @override
  String get achievementsBuyFailed => 'Не удалось совершить покупку.';

  @override
  String get achievementsScoreBank => 'Баланс очков';

  @override
  String get achievementsBoost => 'Удвоение очков';

  @override
  String get achievementsBoostBody =>
      'Удваивает получаемые очки на 1 час. Повторная активация перезапускает таймер.';

  @override
  String get achievementsDoubleCredit => 'Двойной зачёт';

  @override
  String get achievementsDoubleCreditBody =>
      'Следующий просмотренный фильм или серия засчитается вдвойне для значков.';

  @override
  String get achievementsStreakFreeze => 'Заморозка серии';

  @override
  String get achievementsStreakFreezeBody =>
      'Сохраняет серию при пропуске одного дня. В запасе можно держать только одну.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В наличии: $count',
      many: 'В наличии: $count',
      few: 'В наличии: $count',
      one: 'В наличии: 1',
      zero: 'Нет в наличии',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Активно';

  @override
  String get achievementsUsePowerUp => 'Активировать усилитель?';

  @override
  String get achievementsUsePowerUpBody =>
      'Усилитель будет потрачен сразу после подтверждения.';

  @override
  String get achievementsPowerUpFailed => 'Не удалось активировать усилитель.';

  @override
  String get achievementsHours => 'Часы';

  @override
  String get achievementsStreak => 'Серия';

  @override
  String get achievementsPeriodWeek => 'Неделя';

  @override
  String get achievementsPeriodMonth => 'Месяц';

  @override
  String get achievementsPeriodYear => 'Год';

  @override
  String achievementsDaysWatched(int count) {
    return 'Дней просмотра: $count';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'Получено значков: $count';
  }

  @override
  String get achievementsTopDirectors => 'Любимые режиссёры';

  @override
  String get achievementsTopActors => 'Любимые актёры';

  @override
  String get achievementsLoadFailed => 'Не удалось загрузить ваши достижения.';

  @override
  String get friends => 'Друзья';

  @override
  String get friendsSubtitle =>
      'Смотрите, кто в сети, и общайтесь с пользователями сервера';

  @override
  String get friendsShowButton => 'Показывать кнопку «Друзья»';

  @override
  String get friendsShowButtonSubtitle =>
      'Список друзей и чат из плагина достижений';

  @override
  String get friendsMessages => 'Сообщения';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочитанных сообщения',
      many: '$count непрочитанных сообщений',
      few: '$count непрочитанных сообщения',
      one: '1 непрочитанное сообщение',
      zero: 'Нет непрочитанных сообщений',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Запросы в друзья';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ожидают $count запроса',
      many: 'Ожидают $count запросов',
      few: 'Ожидают $count запроса',
      one: 'Ожидает 1 запрос',
      zero: 'Нет входящих запросов',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Добавить друзей';

  @override
  String get friendsAddSubtitle => 'Найти пользователей на этом сервере';

  @override
  String get friendsPrivacy => 'Приватность';

  @override
  String get friendsPrivacySubtitle => 'Что видят ваши друзья';

  @override
  String get friendsOnline => 'В сети';

  @override
  String get friendsOffline => 'Не в сети';

  @override
  String get friendsNone =>
      'Пока нет друзей. Добавьте пользователей с этого сервера, чтобы видеть их здесь.';

  @override
  String friendsWatching(String title) {
    return 'Смотрит «$title»';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Последний просмотр: «$title»';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Был(а) в сети $time';
  }

  @override
  String get friendsLoadFailed =>
      'Не удалось загрузить данные. Проверьте подключение и повторите попытку.';

  @override
  String get friendsActionFailed =>
      'Не удалось выполнить действие. Попробуйте ещё раз чуть позже.';

  @override
  String get friendsIncoming => 'Входящие заявки';

  @override
  String get friendsOutgoing => 'Исходящие заявки';

  @override
  String get friendsNoRequests => 'Нет заявок в друзья.';

  @override
  String get friendsAccept => 'Принять';

  @override
  String get friendsDecline => 'Отклонить';

  @override
  String get friendsCancelRequest => 'Отменить заявку';

  @override
  String friendsRequestFrom(String name) {
    return '$name хочет добавить вас в друзья';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Отозвать заявку в друзья для $name?';
  }

  @override
  String get friendsSearchHint => 'Поиск пользователей';

  @override
  String get friendsNoMatches => 'Пользователи с таким именем не найдены.';

  @override
  String friendsRequestSent(String name) {
    return 'Заявка отправлена пользователю $name';
  }

  @override
  String get friendsSendRequest => 'Добавить в друзья';

  @override
  String get friendsSendMessage => 'Написать сообщение';

  @override
  String friendsOpenItem(String title) {
    return 'Открыть «$title»';
  }

  @override
  String get friendsRemove => 'Удалить из друзей';

  @override
  String friendsRemoveBody(String name) {
    return 'Удалить $name из списка друзей? Вы сможете добавить пользователя снова позже.';
  }

  @override
  String get friendsBlock => 'Заблокировать';

  @override
  String get friendsUnblock => 'Разблокировать';

  @override
  String friendsBlockBody(String name) {
    return 'Заблокировать $name? Вы больше не сможете отправлять друг другу личные сообщения. Общие групповые чаты останутся доступными.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Разблокировать $name?';
  }

  @override
  String get friendsBlocked => 'Заблокированные пользователи';

  @override
  String friendsProfileHidden(String name) {
    return '$name скрывает свой профиль.';
  }

  @override
  String get friendsAppearOffline => 'Невидимка (не в сети)';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Друзья всегда видят вас не в сети';

  @override
  String get friendsHideNowPlaying => 'Скрывать, что я сейчас смотрю';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Друзья видят, что вы в сети, но не видят запущенный контент';

  @override
  String get friendsHideLastWatched => 'Скрывать последний просмотр';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Когда вы не в сети, друзья не увидят, что вы смотрели последним';

  @override
  String get friendsMessageNotifications => 'Уведомления о сообщениях';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Показывать баннер при получении нового сообщения от друга';

  @override
  String get friendsMuteDuringPlayback => 'Не беспокоить во время просмотра';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Скрывать уведомления о сообщениях во время воспроизведения видео или игры';

  @override
  String get friendsSaveFailed => 'Не удалось сохранить настройки приватности.';

  @override
  String get chatNew => 'Новое сообщение';

  @override
  String get chatNewSubtitle => 'Начать переписку с другом';

  @override
  String get chatNewGroup => 'Новая группа';

  @override
  String get chatNewGroupSubtitle => 'Общий чат с несколькими друзьями';

  @override
  String get chatNone => 'Сообщений пока нет.';

  @override
  String get chatYou => 'Вы';

  @override
  String chatYouSaid(String text) {
    return 'Вы: $text';
  }

  @override
  String get chatPhoto => 'Фотография';

  @override
  String get chatEmoji => 'Эмодзи';

  @override
  String get chatEmojiSearch => 'Поиск эмодзи';

  @override
  String get chatNoRecentEmoji => 'Нет недавних эмодзи';

  @override
  String get chatViewPhoto => 'Открыть фото';

  @override
  String get chatHint => 'Напишите сообщение';

  @override
  String get chatAttach => 'Отправить фото';

  @override
  String get chatEdited => 'изменено';

  @override
  String get chatSeen => 'Прочитано';

  @override
  String get chatSent => 'Отправлено';

  @override
  String get chatEditing => 'Редактирование сообщения';

  @override
  String get chatMessageOptions => 'Действия с сообщением';

  @override
  String get chatDeleteBody => 'Удалить это сообщение для всех участников?';

  @override
  String get chatClear => 'Очистить переписку';

  @override
  String get chatClearBody =>
      'Удалить все сообщения в этом чате для всех участников?';

  @override
  String get chatGroupInfo => 'О группе';

  @override
  String get chatGroupName => 'Название группы';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участника',
      many: '$count участников',
      few: '$count участника',
      one: '1 участник',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Владелец';

  @override
  String get chatAdmin => 'Админ';

  @override
  String get chatMakeAdmin => 'Назначить администратором';

  @override
  String get chatRemoveAdmin => 'Снять права администратора';

  @override
  String get chatRemoveMember => 'Удалить из группы';

  @override
  String get chatAddMember => 'Добавить участников';

  @override
  String get chatNobodyToAdd => 'Больше некого добавить.';

  @override
  String get chatLeave => 'Покинуть группу';

  @override
  String get chatLeaveBody =>
      'Покинуть эту группу? Вернуться можно будет только по повторному приглашению.';

  @override
  String get chatCreate => 'Создать группу';

  @override
  String get chatPickMembers => 'Выберите минимум двух друзей';

  @override
  String chatNewMessageFrom(String name) {
    return 'Новое сообщение от $name';
  }

  @override
  String get chatImageTooLarge => 'Размер изображения превышает 8 МБ.';

  @override
  String get chatImageUnsupported =>
      'Поддерживаются только изображения PNG, JPEG, GIF и WebP.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Встроенный браузер недоступен на этой платформе.';

  @override
  String get adminRestartServerConfirmation => 'Перезапустить сервер?';

  @override
  String get adminShutdownServerConfirmation =>
      'Выключить сервер? Включить его обратно можно будет только вручную.';

  @override
  String get internal => 'Внутренний';

  @override
  String get idle => 'Ожидание';

  @override
  String get os => 'ОС';

  @override
  String get adminNoUsersFound => 'Пользователи не найдены';

  @override
  String get adminNoUsersMatchSearch =>
      'Нет пользователей, соответствующих запросу';

  @override
  String get adminNoDevicesFound => 'Устройства не найдены';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Нет устройств, соответствующих выбранным фильтрам';

  @override
  String get remoteAccess => 'Удалённый доступ';

  @override
  String get localOnly => 'Только локально';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Не удалось загрузить аналитику медиа';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Сводная аналитика по всем медиабиблиотекам.';

  @override
  String get analyticsTopArtists => 'Популярные исполнители';

  @override
  String get analyticsTopAuthors => 'Популярные авторы';

  @override
  String get analyticsTopContributors => 'Частые участники';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count библиотеки',
      many: '$count библиотек',
      few: '$count библиотеки',
      one: '$count библиотека',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Для выбранных параметров пока нет проиндексированных данных.';

  @override
  String get analyticsLibraryDetails => 'Сведения о библиотеке';

  @override
  String get analyticsLibraryBreakdown => 'Статистика по библиотекам';

  @override
  String get analyticsNoLibrariesAvailable => 'Нет доступных библиотек.';

  @override
  String get analyticsLibraryShare => 'Доля элементов по библиотекам';

  @override
  String get analyticsTopRating => 'Самый частый рейтинг';

  @override
  String get analyticsTypicalRuntime => 'Типичная длительность';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% элементов';
  }

  @override
  String get adminServerAdministrationTitle => 'Администрирование сервера';

  @override
  String get adminServerPathData => 'Данные';

  @override
  String get adminServerPathImageCache => 'Кэш изображений';

  @override
  String get adminServerPathCache => 'Кэш';

  @override
  String get adminServerPathLogs => 'Журналы';

  @override
  String get adminServerPathMetadata => 'Метаданные';

  @override
  String get adminServerPathTranscode => 'Транскодирование';

  @override
  String get adminServerPathWeb => 'Веб-интерфейс';

  @override
  String get adminNoServerPathsReturned => 'Сервер не передал список путей.';

  @override
  String adminPercentUsed(int percent) {
    return 'Использовано $percent%';
  }

  @override
  String get userActivity => 'Активность пользователей';

  @override
  String get systemEvents => 'Системные события';

  @override
  String get needsAttention => 'Требует внимания';

  @override
  String get homeVideos => 'Домашнее видео';

  @override
  String get mixedContent => 'Смешанный контент';

  @override
  String get homeVideosAndPhotos => 'Домашнее видео и фото';

  @override
  String get mixedMoviesAndShows => 'Фильмы и сериалы вместе';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Записи не найдены';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'В архиве .$extension не найдено изображений страниц.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Ошибка встроенного просмотрщика ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Ошибка отображения EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Не найден локальный файл для читалки: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'Ошибка HTTP $status при загрузке книги из $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Нет доступного источника для открытия книги';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Формат архива комикса не поддерживается: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Модуль распаковки CBR недоступен на этой платформе.';

  @override
  String get failedToExtractCbrArchive => 'Не удалось распаковать архив .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Распаковка CB7 недоступна на этой платформе.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Модуль распаковки CB7 недоступен на этой платформе.';

  @override
  String get autoHdrSwitching => 'Автопереключение HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Автоматически включать режим HDR при запуске HDR-видео и возвращать исходный режим экрана после выхода.';

  @override
  String get whenFullscreen => 'В полноэкранном режиме';

  @override
  String get changeArtwork => 'Изменить обложку';

  @override
  String get missing => 'Отсутствует';

  @override
  String get clearAllArtworkButton => 'Очистить все обложки?';

  @override
  String get clearAllArtworkWarning => 'Удалить все скачанные обложки?';

  @override
  String get confirmClear => 'Подтвердите очистку';

  @override
  String confirmClearMessage(String itemType) {
    return 'Очистить: $itemType?';
  }

  @override
  String get uploadButton => 'Загрузить?';

  @override
  String get resolutionLabel => 'Разрешение: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Показывать обложки только на языке интерфейса';

  @override
  String get confirmClearAll => 'Подтвердите полную очистку';

  @override
  String get imageUploadSuccess => 'Изображение загружено!';

  @override
  String imageUploadFailed(String error) {
    return 'Не удалось загрузить изображение: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Не удалось установить изображение: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Не удалось удалить изображение: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Не удалось очистить все обложки: $error';
  }

  @override
  String get yes => 'Да';

  @override
  String get posterCategory => 'Постер';

  @override
  String get backdropsCategory => 'Фоны';

  @override
  String get bannerCategory => 'Баннер';

  @override
  String get logoCategory => 'Логотип';

  @override
  String get thumbnailCategory => 'Миниатюра';

  @override
  String get artCategory => 'Арт';

  @override
  String get discArtCategory => 'Арт диска';

  @override
  String get screenshotCategory => 'Скриншот';

  @override
  String get boxCoverCategory => 'Обложка коробки';

  @override
  String get boxRearCoverCategory => 'Задняя обложка коробки';

  @override
  String get menuArtCategory => 'Арт меню';

  @override
  String get confirmItemPoster => 'постер';

  @override
  String get confirmItemBackdrop => 'фон';

  @override
  String get confirmItemBanner => 'баннер';

  @override
  String get confirmItemLogo => 'логотип';

  @override
  String get confirmItemThumbnail => 'миниатюра';

  @override
  String get confirmItemArt => 'арт';

  @override
  String get confirmItemDiscArt => 'арт диска';

  @override
  String get confirmItemScreenshot => 'скриншот';

  @override
  String get confirmItemBoxCover => 'обложка коробки';

  @override
  String get confirmItemBoxRearCover => 'задняя обложка коробки';

  @override
  String get confirmItemMenuArt => 'арт меню';

  @override
  String get resolutionAll => 'Все';

  @override
  String get resolutionHigh => 'Высокое (1080p+)';

  @override
  String get resolutionMedium => 'Среднее (720p)';

  @override
  String get resolutionLow => 'Низкое (<720p)';

  @override
  String get sources => 'Источники';

  @override
  String get audiobookChapters => 'Главы';

  @override
  String get audiobookBookmarks => 'Закладки';

  @override
  String get audiobookNotes => 'Заметки';

  @override
  String get audiobookQueue => 'Очередь';

  @override
  String get audiobookTimeline => 'Хронология';

  @override
  String get audiobookTimelineEmpty => 'Хронология пуста';

  @override
  String get audiobookFocusedTimeline => 'Текущий фрагмент';

  @override
  String get audiobookFullTimeline => 'Полная хронология';

  @override
  String get audiobookExportBookmarks => 'Экспорт закладок';

  @override
  String get audiobookExportNotes => 'Экспорт заметок';

  @override
  String get audiobookExportAll => 'Экспорт всего';

  @override
  String audiobookExportSuccess(String path) {
    return 'Экспортировано в $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Ошибка экспорта: $error';
  }

  @override
  String get audiobookLyrics => 'Текст';

  @override
  String get audiobookAddBookmark => 'Добавить закладку';

  @override
  String get audiobookAddNote => 'Добавить заметку';

  @override
  String get audiobookEditNote => 'Изменить заметку';

  @override
  String get audiobookNoteHint => 'Напишите заметку к этому моменту';

  @override
  String get audiobookSleepTimer => 'Таймер сна';

  @override
  String get audiobookSleepOff => 'Выкл.';

  @override
  String get audiobookSleepEndOfChapter => 'Конец главы';

  @override
  String get audiobookSleepCustom => 'Задать вручную';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Осталось $remaining';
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
  String get audiobookPlaybackSpeed => 'Скорость воспроизведения';

  @override
  String get audiobookRemainingTime => 'Осталось';

  @override
  String get audiobookElapsedTime => 'Прошло';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Назад $seconds с';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Вперёд $seconds с';
  }

  @override
  String get audiobookPreviousChapter => 'Предыдущая глава';

  @override
  String get audiobookNextChapter => 'Следующая глава';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Глава $current из $total';
  }

  @override
  String get audiobookNoChapters => 'Глав нет';

  @override
  String get audiobookNoBookmarks => 'Закладок пока нет';

  @override
  String get audiobookNoNotes => 'Заметок пока нет';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Закладка добавлена на $position';
  }

  @override
  String get audiobookSpeedReset => 'Сбросить до 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Сохранить';

  @override
  String get audiobookCancel => 'Отмена';

  @override
  String get audiobookDelete => 'Удалить';

  @override
  String get subtitlePreferencesDescription =>
      'Настройте режим работы субтитров, языки по умолчанию, внешний вид и параметры отображения.';

  @override
  String get subtitleRendering => 'Отображение субтитров';

  @override
  String get displayOptions => 'Параметры отображения';

  @override
  String get releaseDateAscending => 'Дата выхода (по возрастанию)';

  @override
  String get releaseDateDescending => 'Дата выхода (по убыванию)';

  @override
  String get groupContributions => 'Группировка работ';

  @override
  String get groupMultipleRoles => 'Объединять несколько ролей';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Предупреждение о правах на запись';

  @override
  String get libraryWriteAccessHowToFix => 'Как это исправить:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Предоставьте пользователю службы Jellyfin (например, jellyfin или PUID/PGID в Docker) права на запись в папки вашей медиабиблиотеки на сервере.\n\n2. Либо откройте панель администратора Jellyfin → «Библиотеки», откройте настройки этой библиотеки и отключите параметр «Сохранять обложки в папки с медиа», чтобы изображения хранились во внутренней базе данных Jellyfin.';

  @override
  String get dismiss => 'Закрыть';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Библиотека «$libraryName» настроена на сохранение обложек прямо в папки с медиа (включён параметр «Сохранять обложки в папки с медиа»). Однако при проверке Jellyfin не смог записать файлы в этот каталог:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Похоже, Jellyfin не смог обновить обложку. Ваша библиотека настроена на сохранение обложек прямо в папки с медиа (включён параметр «Сохранять обложки в папки с медиа»). Обычно такая ошибка возникает, когда у процесса сервера Jellyfin нет прав на запись в медиакаталоги.';

  @override
  String get replay => 'Смотреть заново';

  @override
  String get fileInformation => 'Сведения о файле';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Размер: $size  •  Формат: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Добавлено: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Показать все звуковые дорожки ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Показать все дорожки субтитров ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Проверка возможности прямого воспроизведения...';

  @override
  String get directPlayCapabilityLabel => 'Прямое воспроизведение: ';

  @override
  String get forced => 'Форсированные';

  @override
  String get transcodeContainerNotSupported =>
      'Контейнер не поддерживается плеером.';

  @override
  String get transcodeVideoCodecNotSupported => 'Видеокодек не поддерживается.';

  @override
  String get transcodeAudioCodecNotSupported => 'Аудиокодек не поддерживается.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Формат субтитров не поддерживается (требуется вшивание в видео).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Профиль звука не поддерживается.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Профиль видео не поддерживается.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Уровень видео не поддерживается.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Разрешение видео не поддерживается этим устройством.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Битовая глубина видео не поддерживается.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Частота кадров видео не поддерживается.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Битрейт файла превышает установленный лимит.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Битрейт видео превышает установленный лимит.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Битрейт звука превышает установленный лимит.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Количество аудиоканалов не поддерживается.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Аудиокодек ($codec) не поддерживается напрямую.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Совет: если ваш ресивер или саундбар поддерживает $codec, включите Audio Passthrough в настройках звука.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Число аудиоканалов ($channels кан.) превышает ограничение плеера.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Совет: измените параметр «Максимум аудиоканалов» или включите сведение каналов в настройках звука.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Субтитры ASS/SSA требуют транскодирования, так как прямое воспроизведение отключено.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Совет: включите «Прямое воспроизведение ASS/SSA» в настройках субтитров, чтобы избежать транскодирования.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Субтитры PGS требуют транскодирования, так как прямое воспроизведение отключено.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Совет: включите «Прямое воспроизведение PGS» в настройках субтитров, чтобы избежать транскодирования.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Формат субтитров ($codec) не поддерживается напрямую и будет вшит в видео.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Битрейт файла ($fileBitrate) превышает установленный лимит ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Битрейт файла ($fileBitrate) превышает лимит потоковой передачи, заданный на сервере ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Совет: увеличьте «Максимальный битрейт потока» в настройках воспроизведения.';

  @override
  String get transcodeResolutionHint =>
      'Совет: увеличьте «Максимальное разрешение» в настройках воспроизведения.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Динамический диапазон видео (Dolby Vision / HDR) не поддерживается этим экраном.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Прямое воспроизведение слоя улучшения Dolby Vision Profile 7 отключено.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Совет: включите «Прямое воспроизведение Dolby Vision Profile 7» в настройках воспроизведения, если ваш экран его поддерживает.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'В настройках пользователя выбрано транскодирование в качестве резервного режима Dolby Vision.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Совет: выберите «Использовать базовый слой HDR10» в параметре «Резервный режим Dolby Vision», чтобы избежать транскодирования.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Подключённый экран не сообщает о поддержке HDR или Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Подключённый экран не поддерживает HDR10, необходимый для резервного режима Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Частота дискретизации звука не поддерживается.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Разрядность звука не поддерживается.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Число опорных кадров видео превышает возможности декодера.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Анаморфное видео не поддерживается.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Чересстрочное видео не поддерживается.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Дополнительная звуковая дорожка требует транскодирования.';

  @override
  String get transcodeDirectPlayError =>
      'Прямое воспроизведение не поддерживается для этого медиафайла.';

  @override
  String get sortServerOrder => 'Порядок сервера';

  @override
  String get sortAlphabetical => 'По алфавиту';

  @override
  String get sortReleaseAscending => 'Дата выхода (по возрастанию)';

  @override
  String get sortReleaseDescending => 'Дата выхода (по убыванию)';

  @override
  String get sortCustomDragDrop => 'Свой порядок (перетаскиванием)';

  @override
  String sortCurrent(String option) {
    return 'Сортировка: $option';
  }

  @override
  String get playlistSortOptions => 'Сортировка плейлиста';

  @override
  String playlistSortPill(String sort) {
    return 'Сортировка: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Фильтр: $filter';
  }

  @override
  String get resetSort => 'Сбросить сортировку';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Пересмотреть С$season:Э$episode';
  }

  @override
  String get rewatchPlaylist => 'Пересмотреть плейлист';

  @override
  String get noSubtitlesFound => 'Субтитры не найдены.';

  @override
  String get adminControls => 'Инструменты администратора';

  @override
  String get impellerRendering => 'Движок отрисовки (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller — современный GPU-рендерер Flutter: анимации плавнее, подтормаживаний меньше. На некоторых ТВ-приставках и старых GPU он может вызывать артефакты или чёрный экран при воспроизведении — в таком случае выберите «Выкл.». Режим «Автоматически» подбирает оптимальный вариант для устройства. Для применения требуется перезапуск Moonfin.';

  @override
  String get impellerAuto => 'Автоматически';

  @override
  String get impellerOn => 'Вкл.';

  @override
  String get impellerOff => 'Выкл.';

  @override
  String get impellerRestartTitle => 'Требуется перезапуск';

  @override
  String get impellerRestartMessage =>
      'Для смены движка отрисовки необходимо перезапустить Moonfin. Закройте приложение и откройте его заново.';

  @override
  String get impellerCloseNow => 'Закрыть приложение';

  @override
  String get adminRefreshLibrary => 'Обновить библиотеку';

  @override
  String get adminRefreshAllLibraries => 'Обновить все библиотеки';

  @override
  String get adminRepoSortDateOldest => 'Дата добавления (сначала старые)';

  @override
  String get adminRepoSortDateNewest => 'Дата добавления (сначала новые)';

  @override
  String get adminRepoSortNameAsc => 'По алфавиту (А–Я)';

  @override
  String get adminRepoSortNameDesc => 'По алфавиту (Я–А)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Загрузка аналитики сервера... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Как в источнике';

  @override
  String get imdbTop250Movies => 'IMDb: топ-250 фильмов';

  @override
  String get imdbTop250TvShows => 'IMDb: топ-250 сериалов';

  @override
  String get imdbMostPopularMovies => 'IMDb: самые популярные фильмы';

  @override
  String get imdbMostPopularTvShows => 'IMDb: самые популярные сериалы';

  @override
  String get imdbLowestRatedMovies => 'IMDb: фильмы с самым низким рейтингом';

  @override
  String get imdbTopEnglishMovies => 'IMDb: лучшие англоязычные фильмы';

  @override
  String get addToWatchlist => 'В список желаемого';

  @override
  String get removeFromWatchlist => 'Убрать из списка желаемого';

  @override
  String get watchlistUpdateFailed => 'Не удалось обновить список желаемого';

  @override
  String get adminSearchParameters => 'Параметры поиска';

  @override
  String get adminCurrentMetadata => 'Текущие метаданные';

  @override
  String get adminLabelYear => 'Год';

  @override
  String get adminReplaceImages => 'Заменить существующие изображения';

  @override
  String get adminBackToSearch => 'Назад к параметрам поиска';

  @override
  String get grouping => 'Группировка';

  @override
  String get groupByType => 'Группировать по типу';

  @override
  String get playlistTypes => 'Типы плейлистов';

  @override
  String get playlistTypeVideo => 'Видео';

  @override
  String get playlistTypeMusicVideo => 'Музыкальные клипы';

  @override
  String get playlistTypeAudio => 'Аудио (музыка)';

  @override
  String get playlistTypeAudiobook => 'Аудиокнига';

  @override
  String get playlistTypeBook => 'Книга';

  @override
  String get playlistTypePhoto => 'Фото';

  @override
  String get playlistTypeMixed => 'Смешанные';

  @override
  String get videoPlaylistsSection => 'Видеоплейлисты';

  @override
  String get musicVideoPlaylistsSection => 'Плейлисты музыкальных клипов';

  @override
  String get audioPlaylistsSection => 'Аудиоплейлисты';

  @override
  String get audiobookPlaylistsSection => 'Плейлисты аудиокниг';

  @override
  String get bookPlaylistsSection => 'Книжные плейлисты';

  @override
  String get photoPlaylistsSection => 'Фотоплейлисты';

  @override
  String get mixedPlaylistsSection => 'Смешанные плейлисты';

  @override
  String get currentTime => 'Текущее время';

  @override
  String get playbackTimeDisplay => 'Отображение времени на шкале';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Выберите, какие показатели времени показывать рядом со шкалой прогресса';

  @override
  String get playbackTimeTotal => 'Общая длительность';

  @override
  String get playbackTimeRemaining => 'Оставшееся время';

  @override
  String get playbackTimeEndsAt => 'Время окончания';

  @override
  String get playbackTimeElapsed => 'Прошедшее время';

  @override
  String get playbackTimeVideoSection => 'Видеоплеер';

  @override
  String get playbackTimeMusicSection => 'Музыкальный плеер';

  @override
  String get playbackTimeSlotDescription =>
      'Выберите, что отображать в этой позиции, или скройте.';

  @override
  String get playbackTimeAboveBarLeft => 'Над шкалой слева';

  @override
  String get playbackTimeAboveBarCenter => 'Над шкалой по центру';

  @override
  String get playbackTimeAboveBarRight => 'Над шкалой справа';

  @override
  String get playbackTimeBelowBarLeft => 'Под шкалой слева';

  @override
  String get playbackTimeBelowBarCenter => 'Под шкалой по центру';

  @override
  String get playbackTimeBelowBarRight => 'Под шкалой справа';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Отображается справа от шкалы воспроизведения музыки';

  @override
  String get groupByTitle => 'Группировать по';

  @override
  String get groupByDecade => 'Десятилетию (году)';

  @override
  String get groupByParentalRating => 'Возрастной категории';

  @override
  String get groupByStudio => 'Студия';

  @override
  String get showAlphabeticalFilters => 'Показывать алфавит';

  @override
  String get libraryFolderView => 'Просмотр по папкам';

  @override
  String get personalRatingStyle => 'Стиль личной оценки';

  @override
  String get personalRatingThumbs => 'Нравится / не нравится';

  @override
  String get personalRatingStars => '5 звёзд';

  @override
  String get personalRatingNumeric => 'Оценка по 10-балльной шкале';

  @override
  String get personalRatingIntervals => 'Шаг оценки';

  @override
  String get personalRatingIntervalWhole => 'Целые (1)';

  @override
  String get personalRatingIntervalHalf => 'Половины (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'Четверти (0.25)';

  @override
  String get rate => 'Оценить';

  @override
  String get like => 'Нравится';

  @override
  String get dislike => 'Не нравится';

  @override
  String get personalRatingClear => 'Удалить оценку';

  @override
  String get personalRatingRated => 'Оценено';

  @override
  String get personalRatingMine => 'Моя оценка';

  @override
  String get personalRatingSaveFailed => 'Не удалось сохранить оценку';

  @override
  String get increase => 'Увеличить';

  @override
  String get decrease => 'Уменьшить';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'В процессе';

  @override
  String get filterUnreleased => 'Ещё не вышло';

  @override
  String get filterTrailers => 'Трейлеры';

  @override
  String get filterExtras => 'Дополнения';

  @override
  String get filterThemeSongs => 'С заглавной музыкой';

  @override
  String get filterThemeVideos => 'С фоновым видео';

  @override
  String get source => 'Источник';

  @override
  String get years => 'Годы';

  @override
  String get audioLanguage => 'Язык звука';

  @override
  String get subtitleLanguage => 'Язык субтитров';

  @override
  String get clearFilters => 'Сбросить фильтры';

  @override
  String get seerrShortcutsRow => 'Навигация по Seerr';

  @override
  String get seerrReleased => 'Дата выхода';

  @override
  String get seerrMinRating => 'Минимальный рейтинг';

  @override
  String get seerrMinVotes => 'Минимум голосов';

  @override
  String get seerrOriginalLanguage => 'Язык оригинала';

  @override
  String get seerrRuntime => 'Длительность';

  @override
  String get seerrStatusReturning => 'Продолжается';

  @override
  String get seerrStatusPlanned => 'Запланировано';

  @override
  String get seerrStatusInProduction => 'В производстве';

  @override
  String get seerrStatusCanceled => 'Отменено';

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
  String get subtitleHdrSeparate => 'Отдельный стиль для HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'В HDR белый цвет выглядит намного ярче, чем в SDR — отдельный приглушённый стиль защитит от ослепления';

  @override
  String get subtitleBold => 'Полужирный шрифт';

  @override
  String get subtitleStrokeWidth => 'Толщина обводки текста';

  @override
  String get subtitleFont => 'Шрифт';

  @override
  String get subtitleFontDescription =>
      'Шрифты загружаются из Google Fonts при первом выборе';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Не удалось загрузить шрифт $font';
  }

  @override
  String get subtitleShadow => 'Тень текста';

  @override
  String get subtitleShadowIntensity => 'Непрозрачность тени';

  @override
  String get subtitleShadowOffset => 'Смещение тени';

  @override
  String get subtitleShadowBlur => 'Размытие тени';

  @override
  String get scrollSensitivity => 'Чувствительность прокрутки';

  @override
  String get scrollSensitivitySubtitle =>
      'Насколько далеко прокручивается список за один щелчок колёсика мыши';

  @override
  String get mediaDetailsAndSpoilers => 'Сведения и защита от спойлеров';

  @override
  String get openTrailersExternally =>
      'Открывать трейлеры во внешнем приложении';

  @override
  String get openTrailersExternallySubtitle =>
      'Запускать трейлеры в приложении YouTube или браузере вместо встроенного плеера';

  @override
  String get hideDetailsMediaDescription => 'Скрывать описание контента';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Скрывать сюжетное описание фильма или эпизода.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Видимость описаний по типам страниц';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Настройте скрытие описаний для отдельных типов страниц.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Видимость описаний';

  @override
  String get hideMediaDescriptionMovie => 'Страницы фильмов';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Скрывать описание на страницах фильмов';

  @override
  String get hideMediaDescriptionShow => 'Страницы сериалов';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Скрывать описание на страницах сериалов';

  @override
  String get hideMediaDescriptionSeason => 'Страницы сезонов';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Скрывать описание на страницах сезонов';

  @override
  String get hideMediaDescriptionEpisode => 'Страницы эпизодов';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Скрывать описание на страницах эпизодов, в списках серий и в меню плеера';

  @override
  String get hideMediaDescriptionBoxSet => 'Страницы коллекций';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Скрывать описание на страницах коллекций';

  @override
  String get detailUseSeriesThumbnails => 'Использовать обложки сериалов';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Заменять кадры эпизодов на обложку сериала на классическом экране сведений';

  @override
  String get minimalistEpisodeDetails =>
      'Подробности о сериях в стиле Minimalist';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Показывать описание, длительность и прогресс на карточках серий в стиле Minimalist.';

  @override
  String get hideHomeMediaDescription => 'Скрывать описание на главном экране';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Скрывать сюжетное описание фильма или серии на главном экране.';

  @override
  String get hideHomeWatchProgress => 'Скрывать полосу прогресса';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Скрывать индикатор прогресса просмотра на постерах.';

  @override
  String get hideHomeUnwatchedCount => 'Скрывать счётчик непросмотренных';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Скрывать значок с количеством непросмотренных серий на постерах.';

  @override
  String get continueWatchingAndNextUpHeader => 'Продолжить просмотр и «Далее»';

  @override
  String get setupSkip => 'Пропустить настройку';

  @override
  String get setupNavbarQuestion => 'Где расположить панель навигации?';

  @override
  String get setupMediaBarQuestion =>
      'Как оформить верхнюю часть главного экрана?';

  @override
  String get setupHomeRowsQuestion => 'Как должны выглядеть ряды контента?';

  @override
  String get setupDetailQuestion =>
      'Как оформлять страницу фильма или сериала?';

  @override
  String get setupTourQuestion => 'Готово! Вот что ещё есть в приложении.';

  @override
  String get setupPlaybackLanguages => 'Языки воспроизведения';

  @override
  String get setupOptional => 'Необязательно';

  @override
  String get setupStyleClassic => 'Классический';

  @override
  String get setupStyleModern => 'Современный';

  @override
  String get setupRowsClassicHint =>
      'Компактный вид — на экране помещается больше рядов.';

  @override
  String get setupRowsModernHint => 'Крупные карточки с подписями снизу.';

  @override
  String get setupRowsCarouselHint =>
      'Постеры с большой панелью описания под ними.';

  @override
  String get setupDetailClassicHint =>
      'Всё выровнено по центру в одну колонку.';

  @override
  String get setupDetailModernHint =>
      'Кинематографичный вид с вкладками для актёров и дополнений.';

  @override
  String get setupStyleSpotlight => 'Spotlight';

  @override
  String get setupDetailSpotlightHint =>
      'Акцент на обложке с всплывающими карточками актёров и дополнений.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Полноэкранный макет с последовательными разделами вместо вкладок.';

  @override
  String get setupStyleMinimalist => 'Минималистичный';

  @override
  String get setupDetailMinimalistHint =>
      'Обложка, кнопка воспроизведения и список эпизодов.';

  @override
  String get setupStyleStage => 'Сцена';

  @override
  String get setupDetailStageHint =>
      'Постер с кнопкой запуска слева и подробностями справа.';

  @override
  String get setupStylePremiere => 'Премьера';

  @override
  String get setupDetailPremiereHint =>
      'Название по центру поверх полноэкранного фона, остальные разделы ниже.';

  @override
  String get setupStyleQuickLook => 'Быстрый просмотр';

  @override
  String get setupDetailQuickLookHint =>
      'Всплывающая панель поверх текущего экрана с кнопкой запуска и базовой информацией.';

  @override
  String get setupStyleFrost => 'Иней';

  @override
  String get setupDetailFrostHint =>
      'Название в полупрозрачном окне поверх размытого фона с вкладками под кнопками.';

  @override
  String get setupStyleMarquee => 'Афиша';

  @override
  String get setupDetailMarqueeHint =>
      'Вкладки с подсветкой над названием, кнопка воспроизведения в виде билета и каждый раздел страницы на отдельной вкладке.';

  @override
  String get marqueeNowShowing => 'Сейчас в прокате';

  @override
  String get marqueeDirectorsWriters => 'Режиссёры и сценаристы';

  @override
  String get marqueePartOf => 'Входит в';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'Сер. $episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes =>
      'Прямое воспроизведение на этом устройстве';

  @override
  String get marqueeEpisodeDetails => 'Сведения о серии';

  @override
  String get marqueeOpenSeason => 'Открыть сезон';

  @override
  String get marqueeNowReading => 'Сейчас читают';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, книга $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Глава $number из $count';
  }

  @override
  String get marqueePerson => 'Персона';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В $count проекта',
      many: 'В $count проектах',
      few: 'В $count проектах',
      one: 'В $count проекте',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Скоро';

  @override
  String get marqueeNotInLibrary => 'Нет в вашей библиотеке';

  @override
  String marqueeRequestedOn(String date) {
    return 'Запрошено $date';
  }

  @override
  String get marqueeArtist => 'Исполнитель';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фильма',
      many: '$count фильмов',
      few: '$count фильма',
      one: '$count фильм',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position из $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return 'В библиотеке: $count';
  }

  @override
  String get marqueeDirectPlayNo => 'Транскодирование на этом устройстве';

  @override
  String get setupNavbarStyleQuestion =>
      'Как оформить нижнюю панель навигации?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Как должна выглядеть верхняя панель?';

  @override
  String get setupSidebarStyleQuestion =>
      'Как должна выглядеть боковая панель?';

  @override
  String get setupNavbarStyleDockHint =>
      'Плавающая панель с подписями под каждой вкладкой.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Отдельная кнопка поиска и сворачивание панели при прокрутке.';

  @override
  String get setupNavbarStyleStripHint =>
      'Полоса во всю ширину у нижнего края экрана.';

  @override
  String get setupPickALook => 'Выберите оформление';

  @override
  String get setupTourMoreHeader => 'Ещё больше возможностей в Настройках';

  @override
  String get setupTourBulletRequests => 'Запросы контента через Seerr';

  @override
  String get setupTourBulletThemes => 'Пользовательские темы оформления';

  @override
  String get setupTourBulletDownloads => 'Офлайн-загрузки на устройство';

  @override
  String get setupTourBulletMore => 'И многое другое';

  @override
  String setupStepOf(int current, int total) {
    return 'Шаг $current из $total';
  }

  @override
  String get setupCurrent => 'Текущий';

  @override
  String get setupMoonbaseTitle => 'Установить Moonbase на сервер';

  @override
  String get setupMoonbaseHint =>
      'Бесплатный серверный плагин, открывающий дополнительные функции Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase — бесплатный плагин для вашего сервера. С ним в Moonfin появляются:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Установить плагин может только администратор сервера. Отправьте ему эту ссылку.';

  @override
  String get setupMoonbaseManualSteps =>
      'Установка на ваш сервер выполняется в несколько шагов — инструкция доступна по этой ссылке.';

  @override
  String get setupMoonbaseInstalling => 'Установка Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Плагин Moonbase установлен. Он активируется после перезапуска сервера (текущее воспроизведение у пользователей прервётся).';

  @override
  String get setupMoonbaseRestarting =>
      'Сервер перезапускается. Moonbase заработает сразу после запуска.';

  @override
  String get moonbaseFeatureSync =>
      'Синхронизация настроек между всеми устройствами';

  @override
  String get moonbaseFeatureRatings =>
      'Дополнительные рейтинги и отзывы с TMDB';

  @override
  String get moonbaseFeatureRows =>
      'Подборки из списков Letterboxd, IMDb, TMDB и MDBList';

  @override
  String get moonbaseFeatureGames => 'Ретро-игры с синхронизацией сохранений';

  @override
  String get moonbaseFeatureCalendar => 'Календарь предстоящих серий и премьер';

  @override
  String get moonbaseFeatureCollections =>
      'Собственный порядок элементов в коллекциях';

  @override
  String get moonbaseFeatureMessages => 'Сообщения от администратора сервера';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Не удалось установить Moonbase: $error';
  }

  @override
  String get setupTvHint =>
      'Вверх/вниз — предпросмотр · OK — выбрать · Назад дважды — пропустить';

  @override
  String get setupNavbarTopHint => 'Вкладки в верхней части экрана.';

  @override
  String get setupNavbarLeftHint =>
      'Компактная боковая панель со значками слева.';

  @override
  String get setupNavbarBottomHint =>
      'Вкладки вдоль нижнего края экрана для удобного управления одной рукой.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Крупный фон с названием, метаданными и описанием поверх него.';

  @override
  String get setupMediaBarMakdHint =>
      'Крупный фон с большим логотипом фильма или сериала.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Элементы в виде книжных корешков с развёрнутой обложкой выбранного.';

  @override
  String get setupMediaBarGalleryHint =>
      'Активный элемент на первом плане и следующие карточки рядом с ним.';

  @override
  String get setupMediaBarBannerHint =>
      'Компактный баннер над рядами, чтобы на экране помещалось больше контента.';

  @override
  String get setupMediaBarAyaHint =>
      'Обложка в отдельной рамке сверху и ряды контента сразу под ней.';

  @override
  String get setupMediaBarOffHint =>
      'Без баннера — главный экран сразу открывается на рядах вашей библиотеки.';

  @override
  String get runSetupAgain => 'Запустить мастер настройки заново';

  @override
  String get serverMessages => 'Сообщения';

  @override
  String get serverMessagesEmpty => 'Сообщений от сервера пока нет';

  @override
  String get serverMessagesMarkAllRead => 'Отметить все как прочитанные';

  @override
  String get serverMessagesShowButton => 'Показывать кнопку «Сообщения»';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Добавляет в меню кнопку для просмотра сообщений от администратора сервера';

  @override
  String get showBookDiscoverTab => 'Показывать вкладку «Обзор» в книгах';

  @override
  String get showBookDiscoverTabDescription =>
      'Поиск и просмотр книг из Open Library и LibriVox в библиотеках книг и аудиокниг';

  @override
  String get bookFoldersAsSeries => 'Считать папки с книгами сериями';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Объединять книги в серии по папкам вместо метаданных отдельных файлов';

  @override
  String get autoDownloadNewEpisodes => 'Автозагрузка новых эпизодов';

  @override
  String get autoDownloadStop => 'Остановить автозагрузку';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скачивает новые эпизоды, храня до $count непросмотренных',
      many: 'Скачивает новые эпизоды, храня до $count непросмотренных',
      few: 'Скачивает новые эпизоды, храня до $count непросмотренных',
      one: 'Скачивает новые эпизоды, храня до 1 непросмотренного',
      zero: 'Скачивает каждый новый эпизод',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Вкл. • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Транскодированные версии скачиваются только при открытом приложении Moonfin. Оригинальное качество загружается и в фоновом режиме.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Транскодированные загрузки нельзя возобновить после обрыва — при сбое они начинаются заново. Оригинальное качество поддерживает докачку.';

  @override
  String get autoDownloadForegroundOnly =>
      'Скачивается только при открытом Moonfin';

  @override
  String get autoDownloadQualityTitle => 'Качество автозагрузки';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Автозагрузка включена для «$title»';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Автозагрузка отключена для «$title»';
  }

  @override
  String get smartDownloadsSection => 'Умные загрузки';

  @override
  String get smartDownloadsEnable => 'Скачивать следующие эпизоды';

  @override
  String get smartDownloadsEnableDescription =>
      'После просмотра скачанной серии на любом устройстве Moonfin загрузит следующие выпуски, а просмотренные удалит.';

  @override
  String get smartDownloadsKeepReady => 'Сколько серий держать скачанными';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Держать скачанными $count следующих эпизода',
      many: 'Держать скачанными $count следующих эпизодов',
      few: 'Держать скачанными $count следующих эпизода',
      one: 'Держать скачанным 1 следующий эпизод',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Уже скачанные серии останутся на устройстве. Новое ограничение применится к будущим загрузкам.';

  @override
  String get autoDownloadSection => 'Автоматические загрузки';

  @override
  String get autoDownloadEnable => 'Включить автозагрузку';

  @override
  String get autoDownloadEnableSubtitle =>
      'Автоматически скачивать новые серии отслеживаемых сериалов. Вышедшие ранее серии можно скачать вручную.';

  @override
  String get autoDownloadKeepUnwatched => 'Хранить непросмотренных серий';

  @override
  String get autoDownloadKeepAll => 'Все';

  @override
  String get autoDownloadDelete => 'Удалять скачанные серии';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Когда удалять автоматически скачанные серии отслеживаемых сериалов после просмотра';

  @override
  String get removeWatchedDownloads => 'Удалять просмотренные загрузки';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Когда удалять вручную скачанные фильмы и серии после просмотра (действует только для просмотренного после включения опции)';

  @override
  String get removeWatchedAsk => 'Спрашивать';

  @override
  String get deleteFinishedDownloadTitle => 'Удалить эту загрузку?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Вы досмотрели «$title». Удалить скачанный файл для освобождения места или оставить его и больше не спрашивать?';
  }

  @override
  String get notNow => 'Не сейчас';

  @override
  String get keepDownloaded => 'Не удалять автоматически';

  @override
  String get keepDownloadedSubtitle =>
      'Никогда не удалять этот файл автоматически после просмотра';

  @override
  String get autoDownloadDeleteNever => 'Никогда';

  @override
  String get autoDownloadDeleteImmediately => 'Сразу после просмотра';

  @override
  String get autoDownloadDeleteAfterDay => 'Через 1 день после просмотра';

  @override
  String get autoDownloadDeleteAfterWeek => 'Через 1 неделю после просмотра';

  @override
  String get autoDownloadBackgroundRefresh => 'Проверять в фоновом режиме';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Разрешить системе периодически проверять выход новых серий при закрытом Moonfin';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Фоновое обновление контента для Moonfin отключено. Включите его в настройках iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Фоновая работа Moonfin ограничена в настройках Android.';

  @override
  String get autoDownloadCheckNow => 'Проверить сейчас';

  @override
  String get autoDownloadChecking => 'Проверка...';

  @override
  String get autoDownloadNeverChecked => 'Проверка ещё не выполнялась';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: 'в очередь добавлено $queued эпизода',
      many: 'в очередь добавлено $queued эпизодов',
      few: 'в очередь добавлено $queued эпизода',
      one: 'в очередь добавлен 1 эпизод',
      zero: 'новинок нет',
    );
    return 'Последняя проверка ($when): $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Ошибка при проверке ($when): $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Отслеживаемые сериалы';

  @override
  String get autoDownloadNoSubscriptions =>
      'Откройте сериал и выберите «Автозагрузка новых эпизодов» в меню скачивания';

  @override
  String get autoDownloadRemove => 'Отменить подписку';

  @override
  String get autoDownloadStorageFull => 'Недостаточно места';

  @override
  String get autoDownloadWaitingForWifi => 'Ожидание подключения к Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Загрузка';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Скачивание ($done/$total)';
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
      other: 'Загрузки завершены',
      one: 'Загрузка завершена',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name сохранено для офлайн-просмотра';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента сохранено для офлайн-просмотра',
      many: '$count элементов сохранено для офлайн-просмотра',
      few: '$count элемента сохранено для офлайн-просмотра',
      one: '1 элемент сохранён для офлайн-просмотра',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эпизода',
      many: '$count эпизодов',
      few: '$count эпизода',
      one: '1 эпизод',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Ошибка загрузки';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Сообщение от сервера';

  @override
  String get serverMessagesNotificationReceived => 'Получено новое сообщение';

  @override
  String get downloadStorageLimitReached =>
      'Достигнут лимит хранилища. Освободите место или увеличьте лимит в настройках.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Недостаточно места: требуется $needed, свободно $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Недостаточно места для новых серий';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ожидают свободного места: $count серии.',
      many: 'Ожидают свободного места: $count серий.',
      few: 'Ожидают свободного места: $count серии.',
      one: 'Для «$name» требуется $size.',
    );
    return '$_temp0 Освободите память или увеличьте лимит загрузок.';
  }

  @override
  String get pageTransitions => 'Переходы между страницами';

  @override
  String get pageTransitionsSubtitle =>
      'Длительность плавного затухания при переходе между экранами';

  @override
  String get navigationSpeed => 'Скорость навигации';

  @override
  String get navigationSpeedSubtitle =>
      'Как быстро рамка фокуса перемещается между элементами и рядами';

  @override
  String get modernCardsTransitionSpeed => 'Скорость анимации карточек';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Скорость увеличения современных карточек при наведении фокуса';

  @override
  String get animationSpeedExtraSlow => 'Очень медленная';

  @override
  String get animationSpeedSlow => 'Медленная';

  @override
  String get animationSpeedMedium => 'Средняя';

  @override
  String get animationSpeedFast => 'Быстрая';

  @override
  String get animationSpeedOff => 'Выкл.';

  @override
  String get pageTransitionFadeNone => 'Без анимации';

  @override
  String get pageTransitionFadeShort => 'Быстрое затухание';

  @override
  String get pageTransitionFadeMedium => 'Среднее затухание';

  @override
  String get pageTransitionFadeLong => 'Плавное затухание';

  @override
  String get siriRemoteSwipeSensitivity => 'Чувствительность свайпов пульта';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Насколько далеко перемещается фокус при свайпе по сенсорной панели Siri Remote';

  @override
  String get appleTvHomeScreen => 'Главный экран Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Что отображается на главном экране Apple TV над значком Moonfin при его выборе. Настройка действует только на этом устройстве.';

  @override
  String get topShelfLatestMedia => 'Новинки из медиатеки';

  @override
  String get topShelfAppBanner => 'Баннер Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Не перекрывать видео вырезом Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'В альбомной ориентации вырез камеры закрывает край экрана. Этот параметр смещает изображение, чтобы оно не перекрывалось (актуально для сверхширокого видео).';

  @override
  String get bottomNavbarStyle => 'Стиль нижней панели';

  @override
  String get bottomNavbarStyleDock => 'Док-панель';

  @override
  String get bottomNavbarStyleSplit => 'Раздельная';

  @override
  String get bottomNavbarStyleStrip => 'Полоса';

  @override
  String get bottomNavbarTabs => 'Вкладки нижней панели';

  @override
  String get bottomNavbarTabsDescription =>
      'Закрепите до 3 вкладок между «Главной» и «Профилем». Остальные разделы доступны в общем меню.';

  @override
  String get bottomNavbarTabsAutomatic => 'Автоматически';

  @override
  String get bottomNavbarTabsPinned => 'Закреплённые';

  @override
  String get bottomNavbarTabsAvailable => 'Доступные вкладки';

  @override
  String get bottomNavbarTabsReset => 'Сбросить на автовыбор';

  @override
  String get bottomNavbarTabsLimit =>
      'Можно закрепить максимум 3 вкладки. Уберите одну, чтобы добавить другую.';

  @override
  String get bottomNavbarTabTurnedOff => 'Отключено в разделе «Кнопки»';

  @override
  String get bottomNavbarSplitSearchNote =>
      'В раздельном стиле кнопка поиска всегда отображается отдельно.';

  @override
  String get bottomNavbarButtonsNote =>
      'Эти переключатели определяют, какие разделы доступны в меню нижней панели и какие вкладки можно закрепить. Уже закреплённые вкладки здесь не показаны.';

  @override
  String get navYou => 'Вы';

  @override
  String get cinemaSkipPrerolls => 'Кнопка пропуска в режиме кинотеатра';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Показывать кнопку «Пропустить» во время трейлеров, рекламы и прероллов в режиме кинотеатра.';

  @override
  String get detailsPage => 'Экран сведений';

  @override
  String get storageAndDownloads => 'Хранилище и загрузки';

  @override
  String get integrations => 'Интеграции';

  @override
  String get settingsSync => 'Синхронизация настроек';

  @override
  String get settingsSyncSubtitle =>
      'Синхронизация с плагином Moonbase и профили настроек';

  @override
  String get navigationBar => 'Панель навигации';

  @override
  String get homeRows => 'Ряды на главной';

  @override
  String get arrangeRows => 'Порядок строк';

  @override
  String get arrangeRowsSubtitle =>
      'Включайте и выключайте строки, а также перемещайте их кнопками «Влево» и «Вправо»';

  @override
  String get homeRowsSubtitle => 'Включение, отключение и порядок рядов';

  @override
  String get rowOptions => 'Параметры рядов';

  @override
  String get rowOptionsSubtitle =>
      'Сортировка и состав контента для каждого ряда';

  @override
  String get imageTypePerRow => 'Тип изображения для рядов';

  @override
  String get externalSources => 'Внешние источники';

  @override
  String get qualityAndDecoding => 'Качество и декодирование';

  @override
  String get qualityAndDecodingSubtitle =>
      'Битрейт, разрешение, декодирование, HDR и Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Пропуск сегментов и автозапуск';

  @override
  String get advancedPlayback => 'Расширенные настройки плеера';

  @override
  String get advancedPlaybackSubtitle => 'Выбор движка, внешние плееры и mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Открыть во внешнем плеере';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Транскодирование потока: высокое качество (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Транскодирование потока: среднее качество (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Транскодирование потока: низкое качество (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Вход, PIN-код, детский режим, родительский контроль и синхронизация';

  @override
  String get settingsGeneralSubtitle =>
      'Язык, часы, управление и производительность';

  @override
  String get settingsAppearanceSubtitle =>
      'Навигация, главный экран, библиотеки, экран сведений и темы';

  @override
  String get settingsHomeScreenSubtitle =>
      'Ряды, медиабар, оформление и внешние источники';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Видимость, порядок и вид страниц библиотек';

  @override
  String get settingsDetailsPageSubtitle =>
      'Компоновка, кнопки, разделы, рейтинги и заглавная музыка';

  @override
  String get settingsPlaybackSubtitle =>
      'Плеер, качество, звук, субтитры, пропуск заставок и совместный просмотр';

  @override
  String get settingsStorageSubtitle =>
      'Загрузки, папка сохранения и кэш изображений';

  @override
  String get settingsServicesSubtitle => 'Seerr и достижения';

  @override
  String get settingsSignInSection => 'Вход в систему';

  @override
  String get settingsFamilySection => 'Семья и ограничения';

  @override
  String get settingsServersSection => 'Серверы';

  @override
  String get settingsLanguageSection => 'Язык';

  @override
  String get settingsInputSection => 'Управление и ввод';

  @override
  String get settingsMotionSection => 'Анимация';

  @override
  String get settingsContentsSection => 'Содержимое';

  @override
  String get settingsLooksSection => 'Оформление';

  @override
  String get settingsAudioAndSubtitlesSection => 'Звук и субтитры';

  @override
  String get settingsSkippingAndQueueSection => 'Пропуск и очередь';

  @override
  String get settingsWatchTogetherSection => 'Совместный просмотр';

  @override
  String get settingsAdvancedSection => 'Дополнительно';

  @override
  String get settingsDecodingAndRenderingSection => 'Декодирование и отрисовка';

  @override
  String get settingsAudioStreamSection => 'Звуковая дорожка';

  @override
  String get settingsAudioOutputSection => 'Вывод звука';

  @override
  String get settingsPassthroughSettingsSection => 'Параметры Passthrough';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Ряды Seerr на главной странице';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Сохранённые пользовательские ряды';

  @override
  String get settingsRewatchSection => 'Повторный просмотр';

  @override
  String get favoritesSwitchViewSection => 'Режим отображения';

  @override
  String get playerSettingsSubtitle =>
      'Управление, перемотка, кнопки плеера и Trickplay';

  @override
  String get siloPasswordChangeTitle => 'Задайте новый пароль';

  @override
  String get siloPasswordChangeMessage =>
      'Для этой учётной записи установлен временный пароль. Задайте новый пароль, чтобы завершить вход.';

  @override
  String get siloPasswordChangeNew => 'Новый пароль';

  @override
  String get siloPasswordChangeConfirm => 'Подтвердите новый пароль';

  @override
  String get siloPasswordChangeSubmit => 'Сменить пароль';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Используйте не менее $count символов',
      many: 'Используйте не менее $count символов',
      few: 'Используйте не менее $count символов',
      one: 'Используйте не менее 1 символа',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Слишком длинный пароль';

  @override
  String get siloPasswordChangeMismatch => 'Пароли не совпадают';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Новый пароль должен отличаться от временного';

  @override
  String get siloPasswordChangeFailed =>
      'Не удалось сменить пароль. Попробуйте ещё раз.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Для этой учётной записи задан временный пароль, но сервер запрещает его смену из клиента. Смените пароль в веб-интерфейсе Silo и войдите снова.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Пароль изменён. Войдите с новым паролем.';

  @override
  String get siloServerRowSubtitle => 'Подборка сервера';

  @override
  String get playlistSortReleaseDate => 'Дате выхода';

  @override
  String get playlistSortCriticRating => 'Оценке критиков';

  @override
  String get playlistSortRuntime => 'Длительности';

  @override
  String get playlistSortLastPlayed => 'Последнему просмотру';

  @override
  String get playlistSortPlayCount => 'Количеству воспроизведений';

  @override
  String get playlistSortRandom => 'Случайно';

  @override
  String playlistFilterActiveCount(int count) {
    return 'Активно: $count';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Нет треков, подходящих под выбранные фильтры';

  @override
  String get librarySortPlaylistOrder => 'Порядку в плейлисте';

  @override
  String get librarySortDateAdded => 'Дате добавления';

  @override
  String get librarySortDateEpisodeAdded => 'Дате добавления эпизода';

  @override
  String get librarySortParentalRating => 'Возрастной категории';

  @override
  String get librarySortMyRating => 'Моей оценке';

  @override
  String get librarySortAlbumArtist => 'Исполнителю альбома';

  @override
  String get librarySortAlbum => 'Альбому';

  @override
  String get librarySortArtist => 'Исполнителю';

  @override
  String get librarySortTrackNumber => 'Номеру трека';

  @override
  String get librarySortGenre => 'Жанру';

  @override
  String get librarySortFoldersFirst => 'Сначала папки';

  @override
  String get librarySortLength => 'Длительности';

  @override
  String get homeScreenBackdrop => 'Фон главного экрана';

  @override
  String get homeScreenBackdropFullScreen => 'На весь экран';

  @override
  String get homeScreenBackdropCorner => 'В углу экрана';

  @override
  String get homeScreenBackdropTop => 'В верхней части';

  @override
  String get detailsScreenBackdrop => 'Фон экрана сведений';

  @override
  String get shuffleBackdrops => 'Перемешивать фоны';

  @override
  String get shuffleBackdropsDescription =>
      'Показывать фоновые изображения в случайном порядке или в порядке сервера';

  @override
  String get backdropDuration => 'Длительность показа фона';

  @override
  String get detailsBackdropSize => 'Размер фонового изображения';

  @override
  String get detailsBackdropFullScreen => 'На весь экран';

  @override
  String get detailsBackdropFit => 'Вписать';

  @override
  String get libraryBackdrops => 'Фоны в библиотеках';

  @override
  String get playbackInfoChannel => 'Канал';

  @override
  String get playbackInfoProgram => 'Передача';

  @override
  String get playbackInfoWhy => 'Причина';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Проверка совместимости на сервере';

  @override
  String get playbackInfoBitrateUnavailable => 'Битрейт недоступен';

  @override
  String get playbackInfoQualityLimit => 'Ограничение качества';

  @override
  String get playbackInfoFrameRate => 'Частота кадров';

  @override
  String get playbackInfoDelivery => 'Способ передачи';

  @override
  String get playbackInfoFile => 'Файл';

  @override
  String get playbackInfoTechnical => 'Технические сведения';

  @override
  String get playbackInfoDevice => 'Устройство';

  @override
  String get playbackInfoAudioRoute => 'Маршрут звука';

  @override
  String get playbackInfoSurround51 => 'Объёмный звук 5.1';

  @override
  String get playbackInfoSurround71 => 'Объёмный звук 7.1';

  @override
  String playbackInfoChannelCount(int count) {
    return 'Каналов: $count';
  }

  @override
  String get playbackInfoBurnedIn => 'Вшиты сервером в видео';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (исходный: $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (преобразовано из $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, преобразовано из $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Воспроизводится исходный файл без изменений.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Сервер перепаковывает контейнер без перекодирования потоков.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Сервер ретранслирует поток канала без перекодирования.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate кадр/с ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'заголовок потока';

  @override
  String get playbackInfoRateSourceMeasured => 'измерено';

  @override
  String get playbackInfoRateSourceServer => 'данные сервера';

  @override
  String get playbackInfoServerFrameRate => 'Частота кадров (сервер)';

  @override
  String get playbackInfoScan => 'Развёртка';

  @override
  String get playbackInfoProgressive => 'Прогрессивная';

  @override
  String get playbackInfoInterlaced => 'Чересстрочная';

  @override
  String get playbackInfoRepeatedFields => 'Телекино (повторяющиеся поля)';

  @override
  String get playbackInfoHdmiOutput => 'Вывод HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Гц';
  }

  @override
  String get playbackInfoRateCorrections => 'Коррекций частоты кадров';

  @override
  String get playbackInfoAudioOutput => 'Вывод';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Passthrough ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Декодировано ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Сервер перекодирует видео для совместимости с этим устройством.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Сервер перекодирует звук для совместимости с этим устройством.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Сервер перекодирует видео и звук для совместимости с этим устройством.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Сервер перекодирует этот файл для воспроизведения на устройстве.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Сервер преобразует видео, чтобы не превышать лимит потоковой передачи.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Сервер преобразует аудио, чтобы не превышать лимит потоковой передачи.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Сервер преобразует видео и аудио, чтобы не превышать лимит потоковой передачи.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Сервер преобразует этот файл, чтобы не превышать лимит потоковой передачи.';

  @override
  String get playbackInfoNoteOffline =>
      'Воспроизводится локально скачанная копия.';

  @override
  String get playbackInfoWhyForced =>
      'Транскодирование принудительно включено в настройках';

  @override
  String get playbackInfoWhyBitrate =>
      'Битрейт файла превышает лимит потоковой передачи';

  @override
  String get playbackInfoWhyContainer =>
      'Устройство не поддерживает этот тип контейнера';

  @override
  String get playbackInfoWhyVideo =>
      'Устройство не поддерживает этот формат видео';

  @override
  String get playbackInfoWhyHdr => 'Экран не поддерживает этот формат HDR';

  @override
  String get playbackInfoWhyAudio =>
      'Устройство не поддерживает этот формат звука';

  @override
  String get playbackInfoWhySubtitles =>
      'Субтитры вшиваются в видеопоток сервером';

  @override
  String get playbackInfoWhyOther =>
      'Файл не может быть воспроизведён напрямую';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return 'Битрейт $bitrate превышает лимит $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Устройство не поддерживает контейнер $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Устройство не поддерживает видеокодек $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Серверу не удалось определить профиль $codec для этого потока.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Устройство не поддерживает профиль $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Устройство не поддерживает уровень $codec $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Устройство не поддерживает видео с глубиной цвета $bits бит';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Устройство не поддерживает разрешение $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Устройство не поддерживает частоту $fps кадр/с';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Чересстрочное видео не поддерживается';

  @override
  String get playbackInfoWhyAnamorphic => 'Анаморфное видео не поддерживается';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Экран не поддерживает формат $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Устройство не поддерживает аудиокодек $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Устройство не поддерживает формат $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Устройство не поддерживает конфигурацию каналов $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Устройство не поддерживает частоту дискретизации $rate кГц';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Устройство не поддерживает разрядность звука $bits бит';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Звуковая дорожка находится в отдельном файле';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Устройство может воспроизводить только первую звуковую дорожку';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Субтитры формата $format вшиваются в видео сервером';
  }

  @override
  String get playbackInfoDroppedFrames => 'Пропущено кадров';

  @override
  String get playFromServer => 'Воспроизвести с сервера';

  @override
  String get settingsApplePlayerUi => 'Видеоплеер';

  @override
  String get settingsApplePlayerUiStandard => 'Стандартный';

  @override
  String get settingsApplePlayerUiNative => 'Системный стиль Apple';

  @override
  String get playerTransportPosition => 'Кнопки воспроизведения';

  @override
  String get playerTransportPositionDescription =>
      'Размещать кнопки запуска и перемотки по центру экрана или в нижней панели';

  @override
  String get playerTransportOnScreen => 'По центру экрана';

  @override
  String get playerTransportDocked => 'В нижней панели';

  @override
  String get incompleteRecording => 'Неполная запись';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return 'Записано $recorded из $expected мин';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Полный повтор запланирован на $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Полная копия записана $dateTime';
  }

  @override
  String get noCompleteShowingFound =>
      'Полных повторов в телепрограмме не найдено';

  @override
  String get keepAsComplete => 'Отметить как полную';

  @override
  String get keptAsComplete => 'Отмечено как полная запись';

  @override
  String get unableToKeepAsComplete => 'Не удалось отметить запись как полную';

  @override
  String recordPromptTitle(String name) {
    return 'Записать «$name»';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Передача началась $minutes минуты назад, поэтому начало не попадёт в запись.',
      many:
          'Передача началась $minutes минут назад, поэтому начало не попадёт в запись.',
      few:
          'Передача началась $minutes минуты назад, поэтому начало не попадёт в запись.',
      one: 'Передача началась 1 минуту назад, поэтому начало не попадёт в запись.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Также записать будущий повтор, чтобы получить полную версию?';

  @override
  String get recordPromptSearchLater =>
      'Также автоматически записать будущий повтор, когда он появится в программе?';

  @override
  String get recordPromptNow => 'Сейчас';

  @override
  String get recordPromptLater => 'Будущий показ';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Уже идёт $minutes мин',
      many: 'Уже идёт $minutes мин',
      few: 'Уже идёт $minutes мин',
      one: 'Уже идёт 1 мин',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Совпадение только по названию и описанию. Проверьте, что это та же передача.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Описания различаются — возможно, это другая передача.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Тот же эпизод (С$seasonЭ$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Запись уже запланирована';

  @override
  String get recordPromptTomorrow => 'Завтра';

  @override
  String get recordNowOnly => 'Записать только сейчас';

  @override
  String recordNowAnd(String when) {
    return 'Записать сейчас и ($when)';
  }

  @override
  String get recordNowAndLater => 'Записать сейчас и будущий показ';

  @override
  String recordOnlyLater(String when) {
    return 'Записать только ($when)';
  }

  @override
  String get recordLaterShowingOnly => 'Записать только будущий показ';

  @override
  String get laterShowingOnlyRequested => 'Будет записан будущий показ.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Не удалось запланировать запись будущего показа.';

  @override
  String get laterShowingRequested =>
      'Запись начата. Будущий показ также будет записан.';

  @override
  String get unableToRequestLaterShowing =>
      'Запись начата, но запланировать будущий показ не удалось.';

  @override
  String get siloCodeSignIn => 'Войти по коду';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Отсканируйте QR-код телефоном или откройте $address на устройстве, где выполнен вход, и введите код:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Введите этот код в Silo на устройстве, где уже выполнен вход:';

  @override
  String get siloCodeSignInOpened =>
      'Код найден. Подтвердите вход на другом устройстве.';

  @override
  String get siloCodeSignInDenied => 'Запрос на вход отклонён.';

  @override
  String get siloCodeSignInNewCode => 'Получить новый код';

  @override
  String get siloCodeSignInOff => 'Вход по коду отключён на этом сервере.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Для этой учётной записи задан временный пароль. Войдите по паролю один раз, чтобы сменить его.';

  @override
  String get siloApproveSignIn => 'Подтвердить вход';

  @override
  String get siloApproveSignInHint => 'Код с другого устройства';

  @override
  String get siloApproveSignInApprove => 'Подтвердить';

  @override
  String get siloApproveSignInDone =>
      'Подтверждено. Выполняется вход на другом устройстве.';

  @override
  String get siloApproveSignInNoRequest =>
      'Запрос на вход с таким кодом не найден. Проверьте код или запросите новый на другом устройстве.';

  @override
  String get siloNativeOfferTitle => 'Подключиться к Silo напрямую?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Этот адрес ведёт на Jellyfin-совместимый сервис сервера $serverName. Moonfin может подключиться к Silo напрямую по адресу $address, чтобы открыть все возможности Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Использовать Silo';

  @override
  String get siloNativeOfferKeep => 'Оставить Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Этому серверу Silo требуется более новая версия Moonfin. Обновите приложение.';

  @override
  String get siloServerUpdateRequired =>
      'Этот сервер Silo устарел для текущей версии Moonfin. Обновите сервер Silo.';

  @override
  String get siloTooManyAttempts => 'Слишком много попыток. Повторите позже.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Слишком много попыток. Повторите через $wait.';
  }

  @override
  String get siloServerBusy =>
      'Сервер занят или ещё запускается. Повторите позже.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Сервер занят или ещё запускается. Повторите через $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунды',
      many: '$count секунд',
      few: '$count секунды',
      one: '1 секунду',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минуты',
      many: '$count минут',
      few: '$count минуты',
      one: '1 минуту',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Воспроизведение на этом сервере Silo недоступно.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Для воспроизведения с этого сервера Silo требуется более новая версия Moonfin.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Воспроизведение завершено сервером Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Воспроизведение остановлено сервером Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN-код для профиля «$name»';
  }

  @override
  String get siloPinHint => 'PIN-код';

  @override
  String get siloPinUnlock => 'Разблокировать';

  @override
  String get siloPinRemember => 'Запомнить PIN-код на этом устройстве';

  @override
  String get siloPinWrong => 'Неверный PIN-код.';

  @override
  String get siloPinLocked =>
      'Слишком много неверных попыток ввода PIN-кода. Повторите позже.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Слишком много неверных попыток ввода PIN-кода. Повторите через $wait.';
  }

  @override
  String get siloPinFailed =>
      'Не удалось проверить PIN-код. Попробуйте ещё раз.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трейлера',
      many: '$count трейлеров',
      few: '$count трейлера',
      one: '1 трейлер',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Трейлер $number';
  }

  @override
  String get subtitled => 'С субтитрами';

  @override
  String get rommAccount => 'Учётная запись RomM';

  @override
  String get rommAccountIntro =>
      'Привяжите учётную запись RomM, чтобы запускать игры из своей библиотеки RomM и синхронизировать сохранения.';

  @override
  String get rommLinkAccount => 'Привязать учётную запись RomM';

  @override
  String get rommLinkInstructions =>
      'Войдите в RomM и введите этот код для привязки учётной записи.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Отсканируйте QR-код телефоном или перейдите по адресу $url';
  }

  @override
  String get rommOpen => 'Открыть RomM';

  @override
  String get rommWaitingForApproval => 'Ожидание подтверждения кода в RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Привязано как $username';
  }

  @override
  String get rommLinked => 'Учётная запись RomM привязана.';

  @override
  String get rommUnlinkNote =>
      'Отвязка прекратит использование вашего ключа RomM в Moonfin. Сам ключ останется в RomM, пока вы не удалите его в разделе API-токенов.';

  @override
  String get rommUnlink => 'Отвязать';

  @override
  String get rommLinkExpired =>
      'Срок действия кода истёк до подтверждения. Повторите привязку, чтобы получить новый код.';

  @override
  String get rommLinkDenied => 'Запрос на привязку отклонён в RomM.';

  @override
  String get rommUnreachable =>
      'Не удалось подключиться к RomM. Повторите попытку позже.';

  @override
  String get rommNotAvailable => 'На этом сервере нет библиотеки RomM.';

  @override
  String get rommAccountLoadFailed =>
      'Не удалось загрузить данные учётной записи RomM.';

  @override
  String get reviews => 'Отзывы';

  @override
  String get detailSectionReviews => 'Отзывы';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отзыва',
      many: '$count отзывов',
      few: '$count отзыва',
      one: '1 отзыв',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Читать на TMDB';

  @override
  String get addServerButtonSubtitle =>
      'По адресу сервера или через аккаунт Plex / Emby Connect';

  @override
  String get addServerChooseHow => 'Выберите способ подключения.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby или Silo в локальной сети или интернете';

  @override
  String get addServerPlexChoice => 'Найти серверы через учётную запись Plex';

  @override
  String get addServerAddressHelp =>
      'Тот же адрес, который вы открываете в браузере, включая порт.';

  @override
  String get addServerDetectNote =>
      'Поддерживаются Jellyfin, Emby и Silo. При вводе адреса Plex откроется вход в Plex.';

  @override
  String addServerChecking(String address) {
    return 'Проверка $address...';
  }

  @override
  String get addServerUnreachableDetail =>
      'Проверьте адрес и порт, а также убедитесь, что сервер запущен.';

  @override
  String get addServerFound => 'Сервер найден';

  @override
  String get addServerFoundNote =>
      'Перейдите далее, чтобы выбрать пользователя для входа.';

  @override
  String get addServerUseDifferentAddress => 'Указать другой адрес';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count исполнителя',
      many: '$count исполнителей',
      few: '$count исполнителя',
      one: '1 исполнитель',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трека',
      many: '$count треков',
      few: '$count трека',
      one: '1 трек',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count плейлиста',
      many: '$count плейлистов',
      few: '$count плейлиста',
      one: '1 плейлист',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count прослушивания',
      many: '$count прослушиваний',
      few: '$count прослушивания',
      one: '1 прослушивание',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Все исполнители';

  @override
  String get libraryZToA => 'Я – А (по убыванию)';

  @override
  String get musicSortYear => 'Году выхода';

  @override
  String get musicFilter => 'Фильтр';

  @override
  String get musicGenreFilterTitle => 'Фильтр по жанрам';

  @override
  String get openAlbum => 'Открыть альбом';

  @override
  String get openPlaylist => 'Открыть плейлист';

  @override
  String get allSongsAToZ => 'Все треки (А – Я)';

  @override
  String get musicMix => 'Микс';

  @override
  String get musicMixEverything => 'Всё подряд';

  @override
  String get musicMixEverythingSubtitle => '300 случайных треков';

  @override
  String get mostPlayed => 'Часто слушаемые';

  @override
  String get musicMixMostPlayedSubtitle => 'Ваша сотня лучших';

  @override
  String get musicMixFreshArrivals => 'Свежие поступления';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 новейших треков';

  @override
  String get musicMixRediscover => 'Забытые хиты';

  @override
  String get musicMixRediscoverSubtitle =>
      'Избранное, которое вы давно не слушали';

  @override
  String get musicSortMostAlbums => 'Количеству альбомов';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Книга $index из $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count избранных',
      many: '$count избранных',
      few: '$count избранных',
      one: '1 избранное',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Я – А (по убыванию)';

  @override
  String get bookSortMostTitles => 'Количеству книг';

  @override
  String get bookSurpriseMe => 'Случайная книга';

  @override
  String get bookShuffleAudiobooks => 'Перемешать аудиокниги';

  @override
  String get bookStartReading => 'Начать чтение';

  @override
  String get bookOtherBooks => 'Другие книги';

  @override
  String get bookDiscoverSearchBooks => 'Поиск в Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Поиск в LibriVox';

  @override
  String get bookDiscoverFeatured => 'Рекомендуемое';

  @override
  String get bookReaderControlsAutoHide => 'Панель скрывается автоматически';

  @override
  String get bookReaderControlsStayVisible => 'Панель всегда на экране';

  @override
  String get settingsLivePreview => 'Предпросмотр';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Отображается на экране «$screen»';
  }

  @override
  String get settingsPreviewNotShown => 'Не отображается в предпросмотре';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Альбомы, исполнители и аудиоплейлисты отключены. Чтобы включить их, откройте «Ряды на главной», перейдите в «$group» в разделе «$disabled» и активируйте нужный ряд.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Чтобы альбомы, исполнители и аудиоплейлисты появились на главной, сначала включите «$setting». Затем откройте «Ряды на главной», перейдите в «$group» в разделе «$disabled» и включите нужный ряд.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Ряд коллекций отключён. Чтобы показать его, откройте «Ряды на главной», перейдите в «$group» в разделе «$disabled» и включите его.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Чтобы ряд коллекций появился на главной, сначала включите «$setting». Затем откройте «Ряды на главной», перейдите в «$group» в разделе «$disabled» и включите его.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'В детском режиме эти ряды скрыты с главного экрана, поэтому настройки не влияют на предпросмотр.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Включите ряд в разделе «Ряды на главной» ($disabled)';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Включите «$setting», затем активируйте ряд в разделе «Ряды на главной»';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Скрыто с главного экрана в детском режиме';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'В библиотеке нет музыки, поэтому эти ряды не отображаются на главной.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Для этих рядов нет подходящего контента, поэтому они скрыты на главной.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Коллекции не найдены, поэтому этот ряд не отображается на главной.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Этот параметр влияет только на отдельные ряды коллекций, добавленные в «Рядах на главной». Общий ряд коллекций выглядит так же.';

  @override
  String get settingsPreviewSaved => 'Сохранено';

  @override
  String get smartSearch => 'Умный поиск';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Умный поиск в $seerr';
  }

  @override
  String get calendar => 'Календарь';

  @override
  String get showCalendarButton => 'Показывать кнопку «Календарь»';

  @override
  String get showCalendarButtonSubtitle =>
      'Отображать календарь предстоящих серий и фильмов на панели навигации';

  @override
  String get calendarFullCalendar => 'Весь месяц';

  @override
  String get calendarUpcoming => 'Ожидается';

  @override
  String get calendarRecentlyAired => 'Недавно вышло';

  @override
  String get calendarRemindMe => 'Напомнить';

  @override
  String get calendarReminderSet => 'Напоминание включено';

  @override
  String get calendarReminderFailed => 'Не удалось сохранить напоминание';

  @override
  String get calendarReadyToWatch => 'Уже в библиотеке';

  @override
  String get calendarComingUpThisWeek => 'На этой неделе';

  @override
  String get calendarNothingUpcoming => 'Ничего не запланировано';

  @override
  String get calendarNothingRecent => 'За последние дни ничего не выходило';

  @override
  String get calendarEmptyDay => 'В этот день релизов нет';

  @override
  String get calendarStartsIn => 'До выхода';

  @override
  String get calendarUnitDays => 'дн.';

  @override
  String get calendarUnitHours => 'ч';

  @override
  String get calendarUnitMinutes => 'мин';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day в $time';
  }

  @override
  String get calendarAllDay => 'Весь день';

  @override
  String get calendarBadgeSeriesPremiere => 'Премьера сериала';

  @override
  String get calendarBadgeSeasonPremiere => 'Новый сезон';

  @override
  String get calendarBadgeSeasonFinale => 'Финал сезона';

  @override
  String get calendarBadgeMidseasonFinale => 'Финал полусезона';

  @override
  String get calendarBadgeSeriesFinale => 'Финал сериала';

  @override
  String get calendarBadgeNew => 'NEW';

  @override
  String get calendarStatusInLibrary => 'В библиотеке';

  @override
  String get calendarNotMonitored => 'Не отслеживается';

  @override
  String get calendarMovieDetails => 'О фильме';

  @override
  String get calendarProblemAdminsOnly =>
      'На этом сервере календарь доступен только администраторам.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Администратор должен войти в Seerr в Moonfin, чтобы загрузить календарь.';

  @override
  String get calendarProblemNotConfigured =>
      'Серверы Sonarr или Radarr ещё не подключены.';

  @override
  String get calendarProblemFailed => 'Не удалось загрузить календарь.';

  @override
  String get calendarSettingsSubtitle =>
      'Стиль, фильтры и действия для календаря';

  @override
  String get calendarSettingsView => 'Вид';

  @override
  String get calendarSettingsStyle => 'Вид календаря';

  @override
  String get calendarSettingsStyleDescription =>
      'Что открывается при нажатии на кнопку «Календарь». Полная сетка месяца доступна в один клик в обоих режимах.';

  @override
  String get calendarSettingsStyleAgenda => 'Расписание';

  @override
  String get calendarSettingsStyleCountdown => 'Обратный отсчёт';

  @override
  String get calendarSettingsWeekStart => 'Начало недели';

  @override
  String get calendarSettingsWhatShows => 'Что показывать';

  @override
  String get calendarSettingsScope => 'Показать';

  @override
  String get calendarSettingsScopeDescription =>
      '«Мои сериалы» оставляет только сериалы из избранного или начатые вами';

  @override
  String get calendarSettingsScopeEverything => 'Всё';

  @override
  String get calendarSettingsScopeMyShows => 'Мои сериалы';

  @override
  String get calendarSettingsUnmonitored => 'Включать неотслеживаемые';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Показывать также серии и фильмы, не отмеченные для загрузки в Sonarr и Radarr';

  @override
  String get calendarSettingsSpecials => 'Спецвыпуски';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Серии нулевого сезона: дополнения и праздничные спецвыпуски';

  @override
  String get calendarSettingsBadges => 'Метки премьер и финалов';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Отмечать премьеры, финалы и новые сезоны в календаре';

  @override
  String get calendarSettingsColorBy => 'Цветовая маркировка';

  @override
  String get calendarSettingsColorByDescription =>
      '«По типу» различает фильмы и сериалы. «По статусу» показывает наличие в библиотеке, ожидание или пропуск.';

  @override
  String get calendarSettingsColorByType => 'Тип';

  @override
  String get calendarSettingsImageType => 'Изображение карточек';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Тип обложек в рядах обратного отсчёта';

  @override
  String get calendarSettingsSpoilerSafe => 'Защита от спойлеров';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Скрывать названия и кадры серий для сериалов, которые вы ещё не догнали';

  @override
  String get calendarSettingsActions => 'Действия';

  @override
  String get calendarSettingsSelectAction => 'Действие при выборе';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Что происходит при нажатии на элемент, который уже есть в вашей библиотеке';

  @override
  String get calendarSettingsSelectDetails => 'Открыть сведения';

  @override
  String get calendarSettingsSelectPlay => 'Воспроизвести сразу';

  @override
  String get calendarSettingsRequestButton => 'Кнопка запроса';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Показывать кнопку запроса Seerr для отсутствующих фильмов и сезонов';

  @override
  String get calendarSettingsReminders => 'Напоминания';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Показывать кнопку «Напомнить», отправляющую уведомление при появлении релиза в библиотеке';

  @override
  String get calendarRowSeeAll => 'Карточка «Показать все»';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Добавлять в конце рядов ожидаемых релизов карточку перехода в календарь';

  @override
  String get showNextAirDate => 'Дата следующей серии в конце';

  @override
  String get showNextAirDateSubtitle =>
      'Если следующей серии ещё нет в библиотеке, показывать дату её выхода на финальной карточке';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'Режим After Hours разблокирован!';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count нажатия',
      many: 'Осталось $count нажатий',
      few: 'Осталось $count нажатия',
      one: 'Осталось 1 нажатие',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count касания',
      many: 'Осталось $count касаний',
      few: 'Осталось $count касания',
      one: 'Осталось 1 касание',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Играть';

  @override
  String get afterHoursLeaderboards => 'Рекорды';

  @override
  String get afterHoursTop3 => 'Топ-3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Рекорды сервера $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Локальные рекорды на этом устройстве';

  @override
  String get afterHoursGameOver => 'Игра окончена';

  @override
  String afterHoursNewRank(int rank) {
    return 'Новое место в рейтинге: #$rank';
  }

  @override
  String get afterHoursPlayAgain => 'Играть снова';

  @override
  String get afterHoursBackToArcade => 'В меню аркады';

  @override
  String get afterHoursArcade => 'Аркада';

  @override
  String get afterHoursLandscapeNote =>
      'Во время игры экран поворачивается горизонтально';

  @override
  String get afterHoursTouch => 'Сенсор';

  @override
  String get afterHoursNewTag => 'NEW';

  @override
  String get afterHoursNoScores => 'Рекордов пока нет';

  @override
  String get afterHoursPerfect => 'ИДЕАЛЬНО';

  @override
  String get afterHoursBoxSet => 'КОЛЛЕКЦИЯ';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre =>
      'Бесконечный раннер с переворотом гравитации';

  @override
  String get afterHoursBufferRunPitch =>
      'Бегущий человечек с экрана загрузки наконец-то вышел на трассу. Двойной прыжок переворачивает гравитацию прямо на потолок.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK — прыжок, повторно в воздухе — переворот. Вниз — подкат. На потолке Вверх и Вниз меняются.';

  @override
  String get afterHoursBufferRunTouch =>
      'Касание — прыжок, повторно в воздухе — переворот. Свайп к поверхности — подкат.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'Раннер по трём полосам';

  @override
  String get afterHoursFastForwardPitch =>
      'Забег по трём проходам кинотеатра. Перепрыгивайте низкие барьеры и объезжайте тележки с попкорном — они никому не уступают.';

  @override
  String get afterHoursFastForwardRemote =>
      'Вверх и Вниз — смена полосы. OK — прыжок.';

  @override
  String get afterHoursFastForwardTouch =>
      'Свайп вверх/вниз — смена полосы. Касание — прыжок.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Змейка по сетке';

  @override
  String get afterHoursCableCrawlPitch =>
      'Проведите HDMI-кабель за тумбой телевизора и собирайте деления сигнала. Каждое деление удлиняет кабель.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Стрелки — поворот. Кабель движется без остановки.';

  @override
  String get afterHoursCableCrawlTouch => 'Свайп — поворот.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'Аркадная башня одной кнопкой';

  @override
  String get afterHoursCaseStackPitch =>
      'Постройте башню до потолка из коробок Blu-ray с фильмами из вашей библиотеки. Выступающие края обрезаются, так что укладывайте точно.';

  @override
  String get afterHoursCaseStackRemote => 'OK — сбросить коробку.';

  @override
  String get afterHoursCaseStackTouch =>
      'Нажмите в любом месте, чтобы сбросить.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'Арканоид';

  @override
  String get afterHoursPixelPurgePitch =>
      'Кривой рип забил экран квадратными артефактами, и они сползают вниз каждую секунду. Отбивайте кнопку Play полосой перемотки и очистите кадр.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Влево и Вправо — двигать полосу перемотки. Мяч запускается сам.';

  @override
  String get afterHoursPixelPurgeTouch =>
      'Проведите пальцем, чтобы двигать полосу перемотки.';

  @override
  String get afterHoursHowToPlay => 'Как играть';

  @override
  String get afterHoursStart => 'Начать';

  @override
  String get afterHoursBackToGame => 'Вернуться в игру';

  @override
  String get afterHoursEnemies => 'Враги';

  @override
  String get afterHoursObstacles => 'Препятствия';

  @override
  String get afterHoursPowerups => 'Бонусы';

  @override
  String get afterHoursCastShieldLine =>
      'Щит, защищающий от одного столкновения.';

  @override
  String get afterHoursCastPointsLine => '+25 очков за каждый.';

  @override
  String get afterHoursCastLagBat => 'Лаг-мышь';

  @override
  String get afterHoursCastLagBatLine =>
      'Летит на уровне головы. Проскользните под ней.';

  @override
  String get afterHoursCastGremlin => 'Гремлин помех';

  @override
  String get afterHoursCastGremlinLine =>
      'Прыгает навстречу по полу или потолку. Перепрыгните.';

  @override
  String get afterHoursCastCable => 'Моток кабеля';

  @override
  String get afterHoursCastCableLine =>
      'Лежит на полу или потолке. Перепрыгните.';

  @override
  String get afterHoursCastBanner => 'Знак буферизации';

  @override
  String get afterHoursCastBannerLine =>
      'Проскользните снизу. Стойка сзади работает как стена.';

  @override
  String get afterHoursCastSkipIntro => 'Пропуск заставки';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Рывок на 3 секунды, сносящий всё на пути.';

  @override
  String get afterHoursCastPopcorn => 'Попкорн';

  @override
  String get afterHoursCastRollingReel => 'Катушка плёнки';

  @override
  String get afterHoursCastRollingReelLine =>
      'Катится навстречу быстрее вас. Перепрыгните.';

  @override
  String get afterHoursCastUsher => 'Билетёр';

  @override
  String get afterHoursCastUsherLine =>
      'Идёт навстречу и один раз меняет полосу.';

  @override
  String get afterHoursCastVelvetRope => 'Бархатный канат';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Низкий барьер. Перепрыгните или смените полосу.';

  @override
  String get afterHoursCastPopcornCart => 'Тележка с попкорном';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Слишком высокая для прыжка. Смените полосу.';

  @override
  String get afterHoursCastFrontRowPass => 'VIP-пропуск';

  @override
  String get afterHoursCastMagnet => 'Магнит';

  @override
  String get afterHoursCastMagnetLine =>
      'Притягивает билеты со всех полос 8 секунд.';

  @override
  String get afterHoursCastTicket => 'Билет';

  @override
  String get afterHoursCastBug => 'Жук помех';

  @override
  String get afterHoursCastBugLine => 'Блуждает в случайном направлении.';

  @override
  String get afterHoursCastTangle => 'Клубок проводов';

  @override
  String get afterHoursCastTangleLine => 'Медленно преследует ваш штекер.';

  @override
  String get afterHoursCastStatic => 'Помехи';

  @override
  String get afterHoursCastStaticLine =>
      'Битая ячейка. Появляется каждый третий сигнал.';

  @override
  String get afterHoursCastBrick => 'Блок питания';

  @override
  String get afterHoursCastBrickLine => 'Препятствие 2×2 каждый пятый сигнал.';

  @override
  String get afterHoursCastGhost => 'Призрак';

  @override
  String get afterHoursCastGhostLine =>
      '5 секунд прохождения сквозь всё, кроме краёв.';

  @override
  String get afterHoursCastSnip => 'Ножницы';

  @override
  String get afterHoursCastSnipLine =>
      'Укорачивают кабель вдвое и дают бонусные очки.';

  @override
  String get afterHoursCastSignal => 'Сигнал';

  @override
  String get afterHoursCastSignalLine => 'Очки и +2 сегмента к длине кабеля.';

  @override
  String get afterHoursCastShelfCat => 'Кот на полке';

  @override
  String get afterHoursCastShelfCatLine =>
      'Толкает коробку, заставляя её двигаться быстрее.';

  @override
  String get afterHoursCastBluCase => 'Коробка Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'Фильм из вашей библиотеки. Выступающий край обрезается.';

  @override
  String get afterHoursCastSteelbook => 'Стилбук';

  @override
  String get afterHoursCastSteelbookLine =>
      'Каждая десятая коробка. Двигается намного быстрее.';

  @override
  String get afterHoursCastPerfect => 'Точный бросок';

  @override
  String get afterHoursCastPerfectLine =>
      'Идеальное попадание немного расширяет башню.';

  @override
  String get afterHoursCastBoxSet => 'Бокс-сет';

  @override
  String get afterHoursCastBoxSetLine =>
      'Три точных броска подряд заметно расширяют башню.';

  @override
  String get afterHoursCastDeadPixel => 'Битый пиксель';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Падает из разбитых блоков и сужает полосу перемотки.';

  @override
  String get afterHoursCastMacroblock => 'Макроблок';

  @override
  String get afterHoursCastMacroblockLine => 'Разбивается с одного удара.';

  @override
  String get afterHoursCastKeyframe => 'Ключевой кадр';

  @override
  String get afterHoursCastKeyframeLine =>
      'Требует три удара и оставляет бонус.';

  @override
  String get afterHoursCastHdrLine =>
      'Расширяет полосу перемотки вдвое на 8 секунд.';

  @override
  String get afterHoursCastBufferNet => 'Буфер';

  @override
  String get afterHoursCastBufferNetLine =>
      'Страховочная сетка под полосой спасает от одного промаха.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Касание — прыжок, повторно в воздухе — переворот. Свайп к поверхности — подкат.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Влево и Вправо — двигать полосу перемотки.';

  @override
  String get remoteMediaNotificationTitle =>
      'Уведомление об удалённом воспроизведении';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Показывать системный медиаплеер в шторке, когда воспроизведение идёт на другом вашем устройстве';

  @override
  String get remoteActivityWatching => 'Смотрит в Moonfin';

  @override
  String get remoteActivityListening => 'Слушает в Moonfin';

  @override
  String get clickpadSeeking => 'Перемотка сенсорной панелью пульта';

  @override
  String get clickpadSeekingDescription =>
      'Когда нажатия влево/вправо и свайпы перематывают видео. В остальных случаях первое нажатие открывает панель управления.';

  @override
  String get clickpadSeekingControlsVisible =>
      'Когда открыта панель управления';

  @override
  String get clickpadSeekingPausedOnly => 'Только на паузе';

  @override
  String get topNavbarStyle => 'Стиль верхней панели';

  @override
  String get topNavbarStyleClassic => 'Классический';

  @override
  String get topNavbarStyleTabline => 'Подчёркивание';

  @override
  String get topNavbarStyleAtlas => 'Атлас';

  @override
  String get topNavbarStyleClassicHint => 'Стандартная верхняя панель';

  @override
  String get topNavbarStyleTablineHint =>
      'Текстовые вкладки с подчёркиванием без капсулы';

  @override
  String get topNavbarStyleAtlasHint =>
      'Вкладки открывают панель с быстрым доступом и обложками';

  @override
  String get sidebarStyle => 'Стиль боковой панели';

  @override
  String get sidebarStyleClassic => 'Классический';

  @override
  String get sidebarStyleReel => 'Колесо';

  @override
  String get sidebarStyleMosaic => 'Мозаика';

  @override
  String get sidebarStyleClassicHint => 'Стандартная боковая панель';

  @override
  String get sidebarStyleReelHint =>
      'Вращающийся список разделов с фиксированным фокусом';

  @override
  String get sidebarStyleMosaicHint => 'Панель плиток с обложками библиотек';

  @override
  String navContinueIn(String section) {
    return 'Продолжить: $section';
  }

  @override
  String navFeatured(String title) {
    return 'Рекомендуемое: $title';
  }

  @override
  String get navOpenMenu => 'Открыть меню';

  @override
  String get navReelSwipeHint =>
      'Проведите для прокрутки, нажмите по центру для перехода';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Потому что вам нравится: $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Поскольку вы смотрели';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Поскольку вы смотрели «$title»';
  }

  @override
  String get siloSectionForYou => 'Для вас';

  @override
  String get siloSectionHiddenGems => 'Недооценённые шедевры';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'С высоким рейтингом в библиотеке';

  @override
  String get siloSectionNextInYourSeries => 'Дальше в ваших сериалах';

  @override
  String get siloSectionPickedFromYourHistory =>
      'Подобрано по истории просмотра';

  @override
  String get siloSectionPopularOnServer => 'Популярно на этом сервере';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Пользователям с похожим вкусом понравилось';

  @override
  String get siloSectionRandomPicks => 'Случайная подборка';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'Новые аудиокниги';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Новые электронные книги';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Недавно добавлено: $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Новая манга';

  @override
  String get siloSectionRecentlyAddedMovies => 'Новые фильмы';

  @override
  String get siloSectionRecentlyAddedTv => 'Новые сериалы';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Недавно вышедшие аудиокниги';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Недавно вышедшие книги';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Недавно вышедшие эпизоды: $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Недавно вышедшее: $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Недавно вышедшая манга';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Недавно вышедшие фильмы';

  @override
  String get siloSectionRecommendedForYou => 'Рекомендовано для вас';

  @override
  String get siloSectionReturningShows => 'Возвращающиеся сериалы';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Рождественская классика';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Рождественские комедии';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Рождество для всей семьи';

  @override
  String get siloSectionSeasonalChristmasFavorites =>
      'Любимые рождественские фильмы';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Романтическое Рождество';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'Рождественские ромкомы';

  @override
  String get siloSectionSeasonalEasterFaith => 'Пасхальные истории';

  @override
  String get siloSectionSeasonalEasterFamily => 'Пасхальные фильмы';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites => 'Семейные хиты';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Семейный киновечер';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Мультфильмы на Хэллоуин';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Хэллоуин для всей семьи';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Лучшее на Хэллоуин';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Ужасы на Хэллоуин';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Сериалы на Хэллоуин';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Новогодние фильмы';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Субботние мультфильмы';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Любимые утренние мультфильмы';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties => 'Мультфильмы 90-х';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Ирландское кино';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Ирландские сериалы';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Летние блокбастеры';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Классика летнего кино';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Летняя ностальгия';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Фильмы ко Дню благодарения';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'Доброе кино';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Фильмы ко Дню святого Валентина';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Классические истории любви';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'Романтические драмы';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Ромкомы ко Дню влюблённых';

  @override
  String get siloSectionSeasonalPicks => 'Сезонная подборка';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Лучшее в жанре «$genre»';
  }

  @override
  String get siloSectionTopPicksToday => 'Выбор дня';

  @override
  String get siloSectionTopRated => 'С высоким рейтингом';

  @override
  String get siloSectionTopRatedMovies => 'Фильмы с высоким рейтингом';

  @override
  String get siloSectionTopRatedTv => 'Сериалы с высоким рейтингом';

  @override
  String get siloSectionTrendingOnServer => 'Популярно на сервере';

  @override
  String get siloSectionTrendingThisWeek => 'В тренде на этой неделе';

  @override
  String get recordingsScopeMine => 'Мои';

  @override
  String get recordingsScopeEveryone => 'Все';

  @override
  String get myRecordings => 'Мои записи';

  @override
  String get myRecordingsEmpty => 'Здесь появятся запланированные вами записи.';

  @override
  String get addToMyRecordings => 'Добавить в мои записи';

  @override
  String get addedToMyRecordings => 'Добавлено в мои записи';

  @override
  String get addSeriesToMyRecordings => 'Добавить сериал в мои записи';

  @override
  String ownerRecordingOne(String name) {
    return '$name тоже записывает это';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first и $second тоже записывают это';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $count пользователя записывают это',
      many: 'Ещё $count пользователей записывают это',
      few: 'Ещё $count пользователя записывают это',
      one: 'Ещё $count пользователь записывает это',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name тоже ожидает повторную запись';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first и $second тоже ожидают повторную запись';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $count пользователя ожидают повторную запись',
      many: 'Ещё $count пользователей ожидают повторную запись',
      few: 'Ещё $count пользователя ожидают повторную запись',
      one: 'Ещё $count пользователь ожидает повторную запись',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'Эта запись также есть в списке пользователя $name. Отмена остановит её для всех.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'Эта запись также есть у пользователей $first и $second. Отмена остановит её для всех.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Эта запись также есть ещё у $count пользователей. Отмена остановит её для всех.',
      many:
          'Эта запись также есть ещё у $count пользователей. Отмена остановит её для всех.',
      few:
          'Эта запись также есть ещё у $count пользователей. Отмена остановит её для всех.',
      one:
          'Эта запись также есть ещё у $count пользователя. Отмена остановит её для всех.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return 'Эта запись также есть в списке пользователя $name. Удаление сотрёт её для всех.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return 'Эта запись также есть у пользователей $first и $second. Удаление сотрёт её для всех.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Эта запись также есть ещё у $count пользователей. Удаление сотрёт её для всех.',
      many:
          'Эта запись также есть ещё у $count пользователей. Удаление сотрёт её для всех.',
      few:
          'Эта запись также есть ещё у $count пользователей. Удаление сотрёт её для всех.',
      one:
          'Эта запись также есть ещё у $count пользователя. Удаление сотрёт её для всех.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Оставить';

  @override
  String get sharedCancelForEveryone => 'Отменить для всех';

  @override
  String get sharedDeleteForEveryone => 'Удалить для всех';

  @override
  String get sharedSeriesChange =>
      'Другие пользователи также записывают этот сериал. Изменения применятся для всех.';

  @override
  String get sharedKeepAsIs => 'Оставить без изменений';

  @override
  String get sharedChangeForEveryone => 'Изменить для всех';

  @override
  String get showOriginalTitle => 'Оригинальное название';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Показывать оригинальное название на экране сведений, если оно отличается от локализованного';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Показывать оригинальное название в библиотеках, если оно отличается от локализованного';

  @override
  String get originalTitleModeOff => 'Выкл.';

  @override
  String get originalTitleModeReplace => 'Заменять локализованное название';

  @override
  String get originalTitleModeSubtitle => 'Показывать подзаголовком';

  @override
  String get originalTitleModeParentheses => 'Показывать в скобках';

  @override
  String get readerLayoutSingle => 'Одна страница';

  @override
  String get readerLayoutTwoPage => 'Две страницы';

  @override
  String get readerLayoutVertical => 'Вертикально';

  @override
  String get readerRightToLeft => 'Справа налево (манга)';

  @override
  String get readerLeftToRight => 'Слева направо';

  @override
  String get readerThumbnails => 'Миниатюры';

  @override
  String get readerHighlight => 'Выделить';

  @override
  String get readerHighlightSaved => 'Выделение сохранено';

  @override
  String get readerTextSelected => 'Текст выделен';

  @override
  String get readerSearchInDocument => 'Поиск в документе';

  @override
  String get readerContents => 'Содержимое';

  @override
  String get readerHighlights => 'Выделения';

  @override
  String get readerNoHighlights => 'Выделений пока нет';

  @override
  String get readerSettings => 'Настройки чтения';

  @override
  String get readerThemeOriginal => 'Оригинал';

  @override
  String get readerThemePaper => 'Бумага';

  @override
  String get readerThemeQuiet => 'Тихий';

  @override
  String get readerThemeCalm => 'Спокойный';

  @override
  String get readerThemeNight => 'Ночь';

  @override
  String get readerFontSystem => 'Система';

  @override
  String get readerFontSerif => 'С засечками';

  @override
  String get readerFontSans => 'Без засечек';

  @override
  String get readerFontMono => 'Моно';

  @override
  String get readerJustify => 'По ширине';

  @override
  String get readerBold => 'Жирный';

  @override
  String get readerScroll => 'Прокрутка';

  @override
  String get readerInvertColors => 'Инвертировать цвета';

  @override
  String get readerMarkRead => 'Отметить как прочитанную';

  @override
  String get readerReload => 'Перезагрузить';

  @override
  String get readerFontBook => 'Книга';

  @override
  String get readerLinkFailed => 'Не удалось открыть ссылку';

  @override
  String get readerFitPage => 'Вся страница';

  @override
  String get readerFitWidth => 'По ширине';

  @override
  String get readerFitHeight => 'По высоте';

  @override
  String get readerZoom => 'Масштаб';

  @override
  String get readerReadNextIssue => 'Читать следующий выпуск';

  @override
  String get readerPdfWrongPassword => 'Неверный пароль для этого PDF';

  @override
  String get shufflePickBadge => 'ПОМОЩЬ С ВЫБОРОМ';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Вопрос $current из $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current из $total';
  }

  @override
  String get shufflePickYourAnswers => 'ВАШИ ОТВЕТЫ';

  @override
  String get shufflePickChange => 'Изменить';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'ВОПРОС $number';
  }

  @override
  String get shufflePickTypeTitle => 'Фильм или сериал?';

  @override
  String get shufflePickTypeSub =>
      'Выберите один вариант или пусть подойдёт любой.';

  @override
  String get shufflePickMovie => 'Фильм';

  @override
  String get shufflePickShow => 'Сериал';

  @override
  String get shufflePickEither => 'Любой вариант';

  @override
  String get shufflePickAnythingGoes => 'Подойдёт всё';

  @override
  String get shufflePickMovieOrShow => 'Фильм или сериал';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString фильма',
      many: '$countString фильмов',
      few: '$countString фильма',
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
      other: '$countString сериала',
      many: '$countString сериалов',
      few: '$countString сериала',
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
      other: '$countString проекта',
      many: '$countString проектов',
      few: '$countString проекта',
      one: '$countString проект',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Какая библиотека?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Показаны только библиотеки с фильмами.';

  @override
  String get shufflePickLibrarySubShows =>
      'Показаны только библиотеки с сериалами.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Показаны только библиотеки с фильмами или сериалами.';

  @override
  String get shufflePickAllLibraries => 'Все библиотеки';

  @override
  String get shufflePickGenreTitle => 'Есть пожелания по жанру?';

  @override
  String get shufflePickGenreSub => 'Выберите один вариант или оставьте любой.';

  @override
  String get shufflePickAnyGenre => 'Любой жанр';

  @override
  String get shufflePickTimeTitle => 'Сколько у вас времени?';

  @override
  String get shufflePickTimeSub =>
      'Мы подберём только фильмы подходящей длительности.';

  @override
  String get shufflePickTimeShort => 'До 90 минут';

  @override
  String get shufflePickTimeShortHint => 'Что-нибудь покороче';

  @override
  String get shufflePickTimeNormal => 'Около 2 часов';

  @override
  String get shufflePickTimeNormalHint => 'Обычный киновечер';

  @override
  String get shufflePickTimeLong => 'Киноэпопея';

  @override
  String get shufflePickTimeLongHint => 'Можно и подлиннее';

  @override
  String get shufflePickDoesntMatter => 'Неважно';

  @override
  String get shufflePickAnyLength => 'Любая длительность';

  @override
  String get shufflePickSeenTitle => 'Уже смотрели?';

  @override
  String get shufflePickSeenSub =>
      'Выберите что-то новое или вернитесь к давно любимому.';

  @override
  String get shufflePickSomethingNew => 'Что-то новое';

  @override
  String get shufflePickSomethingNewHint => 'Ещё не смотрели';

  @override
  String get shufflePickRewatch => 'Повторный просмотр';

  @override
  String get shufflePickRewatchHint => 'Давно любимое';

  @override
  String get shufflePickSeenOrNot => 'Смотрели или нет';

  @override
  String get shufflePickProgressTitle => 'Что-то новое или продолжить?';

  @override
  String get shufflePickProgressSub =>
      'Начните новый сериал или вернитесь к начатому.';

  @override
  String get shufflePickStartNew => 'Начать что-то новое';

  @override
  String get shufflePickStartNewHint => 'Сериалы, которые вы ещё не начинали';

  @override
  String get shufflePickKeepWatching => 'Продолжить просмотр';

  @override
  String get shufflePickKeepWatchingHint => 'С того места, где остановились';

  @override
  String get shufflePickNewOrStarted => 'Новое или начатое';

  @override
  String get shufflePickSurprise => 'Удивите меня';

  @override
  String get shufflePickPicked => 'ПОДОБРАНО ДЛЯ ВАС';

  @override
  String get shufflePickClosest => 'БЛИЖАЙШЕЕ СОВПАДЕНИЕ';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'По всем ответам ничего не нашлось, поэтому этот вариант не учитывает ваши ответы ($answers).',
      many:
          'По всем ответам ничего не нашлось, поэтому этот вариант не учитывает ваши ответы ($answers).',
      few:
          'По всем ответам ничего не нашлось, поэтому этот вариант не учитывает ваши ответы ($answers).',
      one:
          'По всем ответам ничего не нашлось, поэтому этот вариант не учитывает ваши ответы ($answers).',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'статус просмотра';

  @override
  String get shufflePickRelaxProgress => 'новое или начатое';

  @override
  String get shufflePickRelaxTime => 'длительность';

  @override
  String get shufflePickRelaxGenre => 'жанр';

  @override
  String get shufflePickRelaxLibrary => 'библиотека';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first и $second';
  }

  @override
  String get shufflePickMoreInfo => 'Подробнее';

  @override
  String get shufflePickNotThisOne => 'Другой вариант';

  @override
  String get shufflePickShuffleAgain => 'Перемешать снова';

  @override
  String get shufflePickStartOver => 'Начать заново';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Вариант $current из $totalString совпадения',
      many: 'Вариант $current из $totalString совпадений',
      few: 'Вариант $current из $totalString совпадений',
      one: 'Вариант $current из $totalString совпадения',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ТАКЖЕ ПОДОЙДУТ';

  @override
  String get shufflePickInProgress => 'В процессе';

  @override
  String get shufflePickNothing => 'Не из чего выбрать';

  @override
  String get shufflePickLoadFailed => 'Не удалось загрузить данные с сервера.';

  @override
  String get subtitleSyncTitle => 'Синхронизация с аудио';

  @override
  String get subtitleSyncAction => 'Синхронизировать';

  @override
  String get subtitleSyncReset => 'Сбросить тайминг';

  @override
  String get subtitleSyncOriginalTiming => 'Исходный тайминг';

  @override
  String get subtitleSyncHint =>
      'Сервер анализирует аудиодорожку и сдвигает субтитры под неё. Для длинного видео это может занять несколько минут.';

  @override
  String get subtitleSyncQueued => 'Ожидание сервера';

  @override
  String get subtitleSyncAnalyzing => 'Анализ аудиодорожки';

  @override
  String get subtitleSyncMatching => 'Сопоставление субтитров';

  @override
  String get subtitleSyncAlreadySynced =>
      'Субтитры уже совпадают с аудиодорожкой.';

  @override
  String get subtitleSyncNoMatch =>
      'Эти субтитры не подходят к аудиодорожке. Возможно, они от другого релиза.';

  @override
  String get subtitleSyncNoAudio =>
      'Сервер не может прочитать аудиодорожку этого видео.';

  @override
  String get subtitleSyncUnavailable =>
      'Сервер сейчас не может синхронизировать субтитры. Попробуйте позже.';

  @override
  String get subtitleSyncChanged =>
      'Субтитры изменились во время синхронизации. Попробуйте снова.';

  @override
  String get subtitleSyncFailed => 'Не удалось синхронизировать субтитры.';

  @override
  String get subtitleSyncResetDone => 'Исходный тайминг восстановлен.';

  @override
  String get subtitleSyncError =>
      'Не удалось связаться с сервисом синхронизации субтитров на сервере.';

  @override
  String get subtitleSyncForbidden =>
      'Эта учётная запись не может синхронизировать субтитры.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Синхронизировано ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Сервер всё ещё выполняет синхронизацию. Новый тайминг появится при следующей загрузке субтитров.';

  @override
  String get favoriteMoviesRow => 'Любимые фильмы';

  @override
  String get favoriteSeriesRow => 'Любимые сериалы';

  @override
  String get favoriteEpisodesRow => 'Любимые серии';

  @override
  String get favoritePeopleRow => 'Любимые персоны';

  @override
  String get favoriteArtistsRow => 'Любимые исполнители';

  @override
  String get favoriteMusicVideosRow => 'Любимые клипы';

  @override
  String get favoriteAlbumsRow => 'Любимые альбомы';

  @override
  String get favoriteSongsRow => 'Любимые песни';

  @override
  String get imdbListsTitle => 'Списки IMDb';

  @override
  String get imdbListsSubtitle => 'Сортировка строк чартов IMDb.';

  @override
  String get tmdbListsTitle => 'Списки TMDB';

  @override
  String get tmdbListsSubtitle => 'Сортировка строк чартов TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Чтобы использовать эту функцию, укажите ключ TMDB API в настройках Moonbase.';

  @override
  String get seerrRowsTitle => 'Строки Seerr';

  @override
  String get seerrRowsSubtitle => 'Настройка рядов рекомендаций Seerr.';

  @override
  String get customRowsTitle => 'Пользовательские ряды';

  @override
  String get customRowsSubtitle =>
      'ДЛЯ ОПЫТНЫХ: настраивайте пользовательские строки на главной странице из разных источников.';

  @override
  String get mediaTypeBadgesTitle => 'Значки типа медиа';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Показывать метки ФИЛЬМ / СЕРИАЛ на карточках внешних рядов главного экрана';

  @override
  String get refreshCustomRowsTitle => 'Обновить пользовательские строки';

  @override
  String get refreshCustomRowsSubtitle =>
      'Принудительно выполнить полное обновление кэша пользовательских строк.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'Обновление пользовательских строк';

  @override
  String get refreshCustomRowsProgressBody =>
      'Обновление пользовательских строк и их кэша...';

  @override
  String get refreshCustomRowsDone => 'Пользовательские строки обновлены.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Не удалось обновить пользовательские строки: $detail';
  }

  @override
  String get rewatchRowTitle => 'Повторный просмотр';

  @override
  String get displayRewatchRow => 'Показывать ряд «Повторный просмотр»';

  @override
  String get displayRewatchRowSubtitle =>
      'Показывать ряд «Пересмотреть» в разделах главной страницы.';

  @override
  String get rewatchSortDescription =>
      'Выберите способ сортировки просмотренных элементов';

  @override
  String get rewatchSortRecentlyWatched => 'Недавно просмотренное';

  @override
  String get rewatchSortRandom => 'Случайно';

  @override
  String get rewatchIncludeMovies => 'Включать фильмы';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Показывать просмотренные фильмы в ряду «Пересмотреть»';

  @override
  String get rewatchIncludeShows => 'Включать сериалы';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Показывать просмотренные сериалы в ряду «Пересмотреть»';

  @override
  String get rewatchIncludeCollections => 'Включать коллекции';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Показывать просмотренные коллекции в ряду «Пересмотреть»';

  @override
  String get homeRowKindCollections => 'Ряд коллекций';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Ряд коллекций с сервера $server';
  }

  @override
  String get homeRowKindGenres => 'Ряд с жанром';

  @override
  String get homeRowKindPlaylists => 'Ряд плейлистов';

  @override
  String get homeRowKindAudio => 'Строка аудио';

  @override
  String get stillWatchingPromptDescription =>
      'Показывать запрос «Продолжить просмотр» после X серий подряд.';

  @override
  String get audioRedetectTitle =>
      'Определить заново и применить рекомендуемые';

  @override
  String get audioRedetectSubtitle =>
      'Повторно определить параметры аудио и сбросить настройки до рекомендуемых.';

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
