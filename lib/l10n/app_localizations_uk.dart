// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Філер';

  @override
  String get animeMarkerMixed => 'Змішаний';

  @override
  String get animeMarkerAnimeCanon => 'Канон аніме';

  @override
  String get animeMarkerMangaCanon => 'Канон манги';

  @override
  String get animeMarkerSubbed => 'Із субтитрами';

  @override
  String get animeMarkerDubbed => 'З дубляжем';

  @override
  String get animeMarkerSubbedAndDubbed => 'Із субтитрами/дубляжем';

  @override
  String get animeMarkerSubbedShort => 'Субтитри';

  @override
  String get animeMarkerDubbedShort => 'Дубляж';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Субтитри/Дубляж';

  @override
  String get animeMarkerPending => 'В очікуванні';

  @override
  String get animeMarkerRecap => 'Короткий зміст';

  @override
  String get interfaceLanguage => 'Мова інтерфейсу';

  @override
  String get systemLanguageDefault => 'Як у системі';

  @override
  String get signIn => 'Увійти';

  @override
  String get signingIn => 'Вхід...';

  @override
  String get empty => 'Порожньо';

  @override
  String connectingToServer(String serverName) {
    return 'Підключення до $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Пароль';

  @override
  String get username => 'Ім\'я користувача';

  @override
  String get email => 'Електронна пошта';

  @override
  String get quickConnectInstruction =>
      'Введіть цей код на веб-панелі вашого сервера:';

  @override
  String get quickConnectScanHint =>
      'Або відскануйте код телефоном, на якому виконано вхід на сервер';

  @override
  String get quickConnectTapOrScanHint =>
      'Торкніться, щоб підтвердити в браузері, або відскануйте іншим пристроєм';

  @override
  String get timesUpTitle => 'Час вийшов';

  @override
  String get timesUpMessage => 'Цей обліковий запис зараз недоступний.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Обліковий запис користувача $name зараз недоступний.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Знову доступно через $minutes хвилини',
      many: 'Знову доступно через $minutes хвилин',
      few: 'Знову доступно через $minutes хвилини',
      one: 'Знову доступно через $minutes хвилину',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Доступ відновиться сьогодні о $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Доступ відновиться завтра о $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Доступ відновиться: $day о $time.';
  }

  @override
  String get waitingForAuthorization => 'Очікування авторизації...';

  @override
  String get back => 'Назад';

  @override
  String get serverUnavailable => 'Сервер недоступний';

  @override
  String get loginFailed => 'Помилка входу';

  @override
  String get loginForbidden =>
      'Зараз неможливо увійти в цей обліковий запис. Можливо, доступ обмежено за розкладом або обліковий запис заблоковано чи вимкнено. Спробуйте пізніше або зверніться до адміністратора.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect недоступний: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect недоступний ($status): $detail';
  }

  @override
  String get whosWatching => 'Хто дивиться?';

  @override
  String get signedInOnThisDevice => 'Вхід виконано на цьому пристрої';

  @override
  String get pinRequired => 'Потрібен PIN';

  @override
  String get passwordRequired => 'Потрібен пароль';

  @override
  String continueAsUser(String name) {
    return 'Продовжити як $name';
  }

  @override
  String switchToUser(String name) {
    return 'Перемкнутися на профіль $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Ви увійшли як $user на $server';
  }

  @override
  String get accountActive => 'Активний';

  @override
  String get profilePictureChange => 'Змінити зображення';

  @override
  String get profilePictureRemove => 'Прибрати зображення';

  @override
  String get profilePictureEditHint => 'Змінити зображення профілю';

  @override
  String profilePictureUnsupported(String server) {
    return 'Це зображення не можна встановити для профілю на $server';
  }

  @override
  String get profilePictureFailed => 'Не вдалося оновити зображення профілю';

  @override
  String get avatarPickerTitle => 'Вибрати аватар';

  @override
  String get avatarPickerSubtitle =>
      'Це буде зображення вашого профілю на цьому сервері.';

  @override
  String get avatarPickerPeople => 'люди';

  @override
  String get avatarPickerAnimals => 'Тварини';

  @override
  String get avatarPickerUse => 'Встановити цей аватар';

  @override
  String get avatarPickerUpdated => 'Зображення профілю оновлено';

  @override
  String get avatarPickerUploadPhoto => 'Завантажити фото';

  @override
  String get avatarPickerNow => 'Зараз';

  @override
  String get avatarPickerNew => 'Новий';

  @override
  String get avatarPickerYourPicture => 'Поточне зображення';

  @override
  String get avatarPickerKeepCurrent => 'Залишити поточне зображення';

  @override
  String get addUser => 'Додати користувача';

  @override
  String get selectServer => 'Виберіть Сервер';

  @override
  String appVersionFooter(String version) {
    return 'Версія Moonfin $version';
  }

  @override
  String get savedServers => 'Збережені сервери';

  @override
  String get discoveredServers => 'Виявлені сервери';

  @override
  String get noneFound => 'Не знайдено';

  @override
  String get unableToConnectToServer => 'Не вдалося підключитися до сервера';

  @override
  String get addServer => 'Додати сервер';

  @override
  String get embyConnect => 'Emby Підключитися';

  @override
  String get removeServer => 'Видалити сервер';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Видалити «$serverName» зі списку ваших серверів?';
  }

  @override
  String get cancel => 'Скасувати';

  @override
  String get remove => 'Прибрати';

  @override
  String get connectToServer => 'Підключитися до сервера';

  @override
  String get serverAddress => 'Адреса сервера';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Підключитися';

  @override
  String get secureStorageUnavailable => 'Захищене сховище недоступне';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin не може отримати доступ до вашого системного брелока. Вхід можна продовжити, але безпечне зберігання токенів може бути недоступним, доки брелок не буде розблоковано.';

  @override
  String get ok => 'добре';

  @override
  String get settingsAppearanceTheme => 'Тема програми';

  @override
  String get detailScreenStyle => 'Стиль екрана деталей';

  @override
  String get detailScreenStyleSubtitle =>
      '«Класичний» — це початковий центрований макет moonfin. «Сучасний» — адаптивний кінематографічний макет.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Використовується для музики, книг і плейлістів, поки активний макет теми $themeName';
  }

  @override
  String get detailScreenStyleMoonfin => 'Класичний';

  @override
  String get detailScreenStyleModern => 'Сучасний';

  @override
  String get detailScreenStyleSpotlight => 'Прожектор';

  @override
  String get spotlightMoreActions => 'Більше дій';

  @override
  String get spotlightCastCrewStudios =>
      'Акторський склад, знімальна група та студії';

  @override
  String get spotlightChaptersExtras => 'Розділи та додаткові матеріали';

  @override
  String get spotlightFileDetails => 'Відомості про файл';

  @override
  String get spotlightSimilarRecommendations => 'Схожі та рекомендації';

  @override
  String get spotlightSeasonsEpisodes => 'Сезони й епізоди';

  @override
  String get spotlightMoreEpisodes => 'Інші епізоди';

  @override
  String get spotlightFilmography => 'Фільмографія';

  @override
  String get spotlightCollectionsCard => 'Колекції';

  @override
  String get spotlightPlaylistOrder => 'Порядок у плейлісті';

  @override
  String get spotlightMoviesAndShows => 'Фільми та серіали';

  @override
  String get spotlightSimilarSeerr => 'Схожі (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Рекомендації (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count людини',
      many: '$count людей',
      few: '$count людини',
      one: '$count людина',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count факту',
      many: '$count фактів',
      few: '$count факти',
      one: '$count факт',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тегу',
      many: '$count тегів',
      few: '$count теги',
      one: '$count тег',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count студії',
      many: '$count студій',
      few: '$count студії',
      one: '$count студія',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count розділу',
      many: '$count розділів',
      few: '$count розділи',
      one: '$count розділ',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count додаткового матеріалу',
      many: '$count додаткових матеріалів',
      few: '$count додаткові матеріали',
      one: '$count додатковий матеріал',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сезону',
      many: '$count сезонів',
      few: '$count сезони',
      one: '$count сезон',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епізоду',
      many: '$count епізодів',
      few: '$count епізоди',
      one: '$count епізод',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фільму',
      many: '$count фільмів',
      few: '$count фільми',
      one: '$count фільм',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count серіалу',
      many: '$count серіалів',
      few: '$count серіали',
      one: '$count серіал',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count треку',
      many: '$count треків',
      few: '$count треки',
      one: '$count трек',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента',
      many: '$count елементів',
      few: '$count елементи',
      one: '$count елемент',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count альбому',
      many: '$count альбомів',
      few: '$count альбоми',
      one: '$count альбом',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count колекції',
      many: '$count колекцій',
      few: '$count колекції',
      one: '$count колекція',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count назви',
      many: '$count назв',
      few: '$count назви',
      one: '$count назва',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Мінімалістичний';

  @override
  String get detailScreenStyleStage => 'Сцена';

  @override
  String get detailScreenStylePremiere => 'Прем\'єра';

  @override
  String get detailScreenStyleQuickLook => 'Швидкий перегляд';

  @override
  String get detailScreenStyleFrost => 'Матове скло';

  @override
  String get detailScreenStyleMarquee => 'Афіша';

  @override
  String get quickLookOpenFullPage => 'Відкрити повну сторінку';

  @override
  String get quickLookBackToClose => '«Назад» — закрити';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played з $total';
  }

  @override
  String get expandedTabs => 'Розгорнуті вкладки';

  @override
  String get expandedTabsSubtitle =>
      'Автоматично показувати вміст вкладки під час її перегляду. Вимкніть, щоб відкривати й закривати кожну вкладку вручну.';

  @override
  String get showTechnicalDetails => 'Показувати технічні деталі?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Показувати кодек, роздільну здатність і відомості про потік у зведенні банера';

  @override
  String get detailShowFullDate => 'Показувати повну дату';

  @override
  String get detailShowFullDateSubtitle =>
      'Показувати повну дату виходу або ефіру, а не лише рік, на сторінках деталей';

  @override
  String get recommendationSystem => 'Система рекомендацій';

  @override
  String get recommendationSystemSubtitle =>
      'Використовуйте локальний алгоритм «Moonfin рекомендує» або онлайн-метрики схожості TMDb. Примітка: онлайн-рекомендації потребують інтеграції з Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin рекомендує';

  @override
  String get recommendationSystemJellyfin => 'Рекомендації сервера';

  @override
  String get recommendationSystemTmdb => 'Схожість TMDb';

  @override
  String get recommendationSystemHybrid => 'Гібридний';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Обмежувати за віковим рейтингом?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Обмежувати пропозиції «Moonfin рекомендує» за віковим рейтингом цільового медіа';

  @override
  String get interfaceStyle => 'Стиль інтерфейсу';

  @override
  String get interfaceStyleSubtitle =>
      '«Автоматично» відповідає вашому пристрою. Виберіть Apple або Material, щоб задати вигляд примусово.';

  @override
  String get appIcon => 'Іконка застосунку';

  @override
  String get appIconClassic => 'Класичний';

  @override
  String get appIconDeepSea => 'Морська глибина';

  @override
  String get appIconPearl => 'Перлина';

  @override
  String get appIconAurora => 'Північне сяйво';

  @override
  String get appIconDusk => 'Сутінки';

  @override
  String get appIconEmber => 'Жар';

  @override
  String get appIconLagoon => 'Лагуна';

  @override
  String get appIconGilded => 'Позолота';

  @override
  String get appIconNeon => 'Неон';

  @override
  String get appIconGraphite => 'Графіт';

  @override
  String get appIconBlossom => 'Цвіт';

  @override
  String get appIconStarlight => 'Зоряне світло';

  @override
  String get appIconAndroidCloses =>
      'Moonfin закриється, щоб змінити іконку. Відкрийте його знову з нової іконки.';

  @override
  String get interfaceStyleAutomatic => 'Автоматично';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Макет інтерфейсу';

  @override
  String get interfaceLayoutSubtitle =>
      'Змініть виявлений макет, якщо пристрій розпізнано неправильно. Перезапустіть Moonfin, щоб зміни набули чинності.';

  @override
  String get interfaceLayoutAutomatic => 'Автоматично';

  @override
  String get interfaceLayoutTv => 'телевізор';

  @override
  String get interfaceLayoutDesktop => 'Робочий стіл';

  @override
  String get interfaceLayoutPhone => 'Телефон';

  @override
  String get glassQuality => 'Якість скла';

  @override
  String get oledMode => 'Режим OLED';

  @override
  String get oledModeSubtitle =>
      'Глибший чорний колір і насиченіше оформлення. Найкраще для екранів OLED.';

  @override
  String get oledModeSubtle => 'М\'який';

  @override
  String get oledModeVivid => 'Насичений';

  @override
  String get glassQualitySubtitle =>
      '«Авто» добирає найкращий ефект скла для цього пристрою. «Повна» вмикає справжнє розмиття; «Знижена» використовує полегшене скло, що заощаджує ресурс GPU.';

  @override
  String get glassQualityAuto => 'Авто';

  @override
  String get glassQualityFull => 'Повна';

  @override
  String get glassQualityReduced => 'Знижена';

  @override
  String get performanceMode => 'Продуктивність';

  @override
  String get performanceModeSubtitle =>
      'Режим «Авто» оцінює пристрій і зменшує навантаження, якщо бракує пам\'яті: кешує менше зображень і залишає трейлери статичними кадрами. Повністю застосовується після наступного запуску.';

  @override
  String get performanceModeAuto => 'Авто';

  @override
  String get performanceModeStandard => 'Стандартна';

  @override
  String get performanceModeReduced => 'Знижена';

  @override
  String get rendererMode => 'Рендерер';

  @override
  String get rendererModeSubtitle =>
      'Режим «Авто» використовує Impeller на приставках, де графіка забезпечує плавну роботу, а на решті — Skia. Виберіть Skia, якщо анімації чи відео відображаються некоректно. Застосовується після наступного запуску.';

  @override
  String get rendererModeAuto => 'Авто';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Вимкнено, оскільки в параметрі «Продуктивність» для цього пристрою вибрано «Знижена»';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Перемикайтеся між Moonfin і Neon Pulse без перезапуску програми';

  @override
  String get customThemeTitle => 'Власна тема';

  @override
  String get customThemeSubtitle =>
      'Власні теми змінюють візуальні елементи в усьому Moonfin. Виберіть один із варіантів на свій смак.';

  @override
  String get keyboardStyle => 'Стиль клавіатури';

  @override
  String get keyboardStyleDescription =>
      '«Системна» використовує власну клавіатуру телевізора. «Класична» — оригінальна клавіатура Moonfin. «Скляна» — матова панель зі збільшеними клавішами. «Закріплена» займає нижню частину екрана й показує введений текст над клавішами.';

  @override
  String get keyboardStyleNative => 'Системна';

  @override
  String get keyboardStyleClassic => 'Класичний';

  @override
  String get keyboardStyleGlass => 'Скло';

  @override
  String get keyboardStyleDocked => 'Закріплена';

  @override
  String get keyboardSpace => 'пробіл';

  @override
  String get keyboardHoldForAccents => 'утримуйте для варіантів літери';

  @override
  String get keyboardClose => 'закрити';

  @override
  String get controller => 'Контролер';

  @override
  String get gamepadNavigation => 'Навігація геймпадом';

  @override
  String get gamepadNavigationDescription =>
      'Дозволити підключеному ігровому контролеру переміщувати фокус і вибирати елементи';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Поточний Moonfin вигляд, який вам усім сподобався';

  @override
  String get themeNeonPulse => 'Неоновий пульс';

  @override
  String get themeNeonPulseSubtitle =>
      'Стиль Synthwave із пурпуровим сяйвом, блакитним текстом і сильнішим хромованим контрастом';

  @override
  String get themeGlass => 'Скло';

  @override
  String get themeGlassSubtitle =>
      'Стиль рідкого скла з плинним градієнтним тлом, матовими поверхнями та синім акцентом Apple';

  @override
  String get theme8BitHero => '8-бітний герой';

  @override
  String get theme8BitHeroSubtitle =>
      'Ретростиль піксель-арту з насиченою палітрою, масивними рамками, різкими тінями та піксельним шрифтом';

  @override
  String get embyConnectSignInSubtitle =>
      'Увійдіть за допомогою облікового запису Emby Connect';

  @override
  String get emailOrUsername => 'Електронна пошта або ім\'я користувача';

  @override
  String get selectAServer => 'Виберіть сервер';

  @override
  String get tryAgain => 'Спробуйте знову';

  @override
  String get noLinkedServers =>
      'Немає серверів, пов’язаних із цим обліковим записом Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'Недійсні облікові дані Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Недійсне ім’я користувача або пароль Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Сервер не підтримує обмін Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Помилка мережі під час підключення до Emby Connect або вибраного сервера';

  @override
  String get signInWithPlex => 'Увійти через Plex';

  @override
  String get plexLinkInstructions =>
      'Перейдіть на plex.tv/link на будь-якому пристрої та введіть цей код';

  @override
  String get plexOpenLink => 'Відкрити plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Очікуємо, поки ви підтвердите код...';

  @override
  String get plexSignInWithPassword => 'Увійти з паролем';

  @override
  String get plexVerificationCode => 'Код підтвердження';

  @override
  String get plexNoServers =>
      'У цьому обліковому записі не знайдено серверів Plex';

  @override
  String get loadingLinkedServers => 'Завантаження зв\'язаних серверів...';

  @override
  String get connectingToServerEllipsis => 'Підключення до сервера...';

  @override
  String get noReachableAddress => 'Не вказано доступну адресу';

  @override
  String get invalidServerExchangeResponse =>
      'Недійсна відповідь від кінцевої точки обміну сервером';

  @override
  String unableToConnectTo(String target) {
    return 'Не вдалося підключитися до $target';
  }

  @override
  String get exitApp => 'Вийти з Moonfin?';

  @override
  String get exitAppConfirmation => 'Ви впевнені, що бажаєте вийти?';

  @override
  String get exit => 'Вихід';

  @override
  String get gameMenu => 'Меню';

  @override
  String get gamePaused => 'Призупинено';

  @override
  String get gameSaveState => 'Зберегти стан';

  @override
  String get games => 'Ігри';

  @override
  String get gameLoadState => 'Завантажити стан';

  @override
  String get gameFastForward => 'Перемотування вперед';

  @override
  String get gameOrientation => 'Орієнтація у грі';

  @override
  String get gameOrientationSubtitle => 'Орієнтація екрана під час ігор';

  @override
  String get landscape => 'Альбомна';

  @override
  String get portrait => 'Книжкова';

  @override
  String get gameEmulatorSettings => 'Налаштування емулятора';

  @override
  String get gameNoCoreOptions => 'Це ядро не має налаштовуваних параметрів.';

  @override
  String get gameHoldToOpenMenu => 'Утримуйте, щоб відкрити меню';

  @override
  String get gameKeepPlaying => 'Продовжити гру';

  @override
  String get gameSaveAndExit => 'Зберегти й вийти';

  @override
  String get gameExitGame => 'Вийти з гри';

  @override
  String get gameSavingBeforeExit => 'Збереження…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Не вдалося зберегти стан. Гра триває.';

  @override
  String get gamePlaybackUnsupported =>
      'Запуск ігор поки що не підтримується на цьому пристрої.';

  @override
  String get noHomeRowsLoaded => 'Не вдалося завантажити домашні рядки';

  @override
  String get noHomeRowsHint =>
      'Спробуйте оновити або зменшити кількість активних розділів домашньої сторінки.';

  @override
  String get retryHomeRows => 'Повторити домашні рядки';

  @override
  String get guide => 'Гід';

  @override
  String get recordings => 'Записи';

  @override
  String get schedule => 'розклад';

  @override
  String get series => 'Серіали';

  @override
  String get noItemsFound => 'Елементів не знайдено';

  @override
  String get home => 'Головна';

  @override
  String get browseAll => 'Переглянути все';

  @override
  String get genres => 'Жанри';

  @override
  String get collectionPlaceholder => 'Тут з’являться елементи колекції';

  @override
  String get browseByLetter => 'Перегляд за літерою';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Тут з’явиться перегляд в алфавітному порядку';

  @override
  String get suggestions => 'Пропозиції';

  @override
  String get suggestionsPlaceholder => 'Тут з’являться запропоновані елементи';

  @override
  String get failedToLoadLibraries => 'Не вдалося завантажити бібліотеки';

  @override
  String get noLibrariesFound => 'Бібліотеки не знайдено';

  @override
  String get library => 'Медіатека';

  @override
  String get displaySettings => 'Налаштування дисплея';

  @override
  String get allGenres => 'Всі жанри';

  @override
  String get noGenresFound => 'Жанри не знайдено';

  @override
  String failedToLoadFolderError(String error) {
    return 'Не вдалося завантажити теку: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Ця папка порожня';

  @override
  String itemCountLabel(int count) {
    return '$count елементів';
  }

  @override
  String get failedToLoadFavorites => 'Не вдалося завантажити вибране';

  @override
  String get retry => 'Повторіть спробу';

  @override
  String get noFavoritesYet => 'Вибраних ще немає';

  @override
  String get favorites => 'Вибране';

  @override
  String totalCountItems(int count) {
    return '$count елементів';
  }

  @override
  String get continuing => 'Продовження';

  @override
  String get ended => 'Закінчився';

  @override
  String get seriesStatusUnreleased => 'Не випущено';

  @override
  String get sortAndFilter => 'Сортування та фільтр';

  @override
  String get type => 'Тип';

  @override
  String get sortBy => 'Сортувати за';

  @override
  String get display => 'Дисплей';

  @override
  String get imageType => 'Тип зображення';

  @override
  String get posterSize => 'Розмір плаката';

  @override
  String get small => 'Маленький';

  @override
  String get medium => 'Середній';

  @override
  String get large => 'великий';

  @override
  String get extraLarge => 'Дуже великий';

  @override
  String get uiScaleGrandparents => 'Для бабусь і дідусів';

  @override
  String get uiScaleGreatGrandparents => 'Прадідусі й прабабусі';

  @override
  String get scrollDirection => 'Напрямок прокручування';

  @override
  String get scrollDirectionVertical => 'Вертикально';

  @override
  String get scrollDirectionHorizontal => 'Горизонтальний';

  @override
  String libraryGenresTitle(String name) {
    return '$name — жанри';
  }

  @override
  String get views => 'Перегляди';

  @override
  String get albums => 'Альбоми';

  @override
  String get albumArtists => 'Виконавці альбому';

  @override
  String get artists => 'Виконавці';

  @override
  String get bookmarks => 'Закладки';

  @override
  String get noSavedBookmarks =>
      'Для цього заголовка ще немає збережених закладок.';

  @override
  String get openBook => 'Відкрита книга';

  @override
  String get chapter => 'Розділ';

  @override
  String get page => 'Сторінка';

  @override
  String get bookmark => 'Закладка';

  @override
  String get justNow => 'Просто зараз';

  @override
  String minutesAgo(int count) {
    return '$count хв тому';
  }

  @override
  String hoursAgo(int count) {
    return '$count год тому';
  }

  @override
  String daysAgo(int count) {
    return '$count дн тому';
  }

  @override
  String get discoverySubjects => 'Предмети відкриття';

  @override
  String get apply => 'Застосувати';

  @override
  String get openLink => 'Відкрити посилання';

  @override
  String get scanWithYourPhone => 'Скануйте за допомогою телефону';

  @override
  String get audiobookGenres => 'Жанри аудіокниг';

  @override
  String get scrollLeft => 'Прокрутіть вліво';

  @override
  String get scrollRight => 'Прокрутіть праворуч';

  @override
  String get scrollToTop => 'Прокрутити вгору';

  @override
  String get couldNotLoadGenre => 'Зараз не вдалося завантажити цей жанр.';

  @override
  String get continueReading => 'Продовжити читання';

  @override
  String get savedHighlights => 'Збережені основні моменти';

  @override
  String get continueListening => 'Продовжуйте слухати';

  @override
  String get listen => 'Слухай';

  @override
  String get resume => 'Продовжити';

  @override
  String get failedToLoadLibrary => 'Не вдалося завантажити бібліотеку';

  @override
  String get popularNow => 'Популярні зараз';

  @override
  String get savedForLater => 'Збережено на потім';

  @override
  String get topListens => 'Найкращі прослуховування';

  @override
  String get unreadDiscoveries => 'Непрочитані відкриття';

  @override
  String get pickUpAgain => 'Підніміть ще раз';

  @override
  String get bookHighlightsDescription =>
      'Ваші книги з найкращими моментами, вибраними або прогресом читання.';

  @override
  String get handPickedFromLibrary => 'Вибране вручну з вашої бібліотеки.';

  @override
  String get handPickedFromListeningQueue =>
      'Вибране вручну з вашої черги прослуховування.';

  @override
  String get booksWithHighlights =>
      'Книги з найкращими моментами, вибраними або прогресом читання.';

  @override
  String get jumpBackNarration =>
      'Поверніться до розповіді, не шукаючи свого місця.';

  @override
  String get unreadBooksReady =>
      'Непрочитані книги готові до наступної тихої години.';

  @override
  String get quickAccessFavorites =>
      'Швидкий доступ до книг, до яких ви постійно повертаєтеся.';

  @override
  String get searchAudiobooks => 'Пошук аудіокниг';

  @override
  String get searchYourLibrary => 'Пошук у вашій бібліотеці';

  @override
  String get pickUpStory => 'Продовжуйте історію з того місця, де зупинилися';

  @override
  String get savedPlacesChapters =>
      'Ваші збережені місця та незакінчені розділи';

  @override
  String authorsCount(int count) {
    return '$count авторів';
  }

  @override
  String genresCount(int count) {
    return '$count жанрів';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% завершено';
  }

  @override
  String get readyWhenYouAre => 'Готові, коли будете';

  @override
  String get details => 'Подробиці';

  @override
  String get listeningRoom => 'Кімната для прослуховування';

  @override
  String get bookmarksAndProgress => 'Закладки та прогрес';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count назв, упорядкованих для перегляду з фокусом на читанні.';
  }

  @override
  String get titles => 'Назви';

  @override
  String get allTitles => 'Усі назви';

  @override
  String get authors => 'Автори';

  @override
  String get browseByAuthor => 'Пошук за автором';

  @override
  String get browseByGenre => 'Перегляд за жанром';

  @override
  String get discover => 'Відкрийте для себе';

  @override
  String get noBookmarkedItems => 'Ще немає закладок';

  @override
  String get nothingMatchesSection =>
      'Ще нічого не відповідає цьому розділу. Спробуйте іншу вкладку або поверніться після завершення синхронізації бібліотеки.';

  @override
  String get audiobooks => 'Аудіокниги';

  @override
  String noLabelFound(String label) {
    return '$label не знайдено';
  }

  @override
  String get folder => 'Папка';

  @override
  String get filters => 'Фільтри';

  @override
  String get readingStatus => 'Статус читання';

  @override
  String get playedStatus => 'Статус зіграно';

  @override
  String get readStatus => 'Прочитайте';

  @override
  String get watched => 'Переглянуто';

  @override
  String get unread => 'Непрочитаний';

  @override
  String get unwatched => 'Не переглянуто';

  @override
  String get seriesStatus => 'Статус серії';

  @override
  String get allLibraries => 'Усі бібліотеки';

  @override
  String get books => 'Книги';

  @override
  String get latestBooks => 'Найновіші книги';

  @override
  String get latestAudiobooks => 'Найновіші аудіокниги';

  @override
  String get latestComics => 'Нові комікси';

  @override
  String get comics => 'Комікси';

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
  String get bookFormatAudiobook => 'Аудіокнига';

  @override
  String get bookFormatComic => 'Комікс';

  @override
  String get noBooksFound => 'Книг цього автора не знайдено.';

  @override
  String get noBooksFoundDescription =>
      'У цій медіатеці ще немає книг, аудіокниг або коміксів.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% прочитано';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Залишилось $time';
  }

  @override
  String get bookHeroRead => 'Читати';

  @override
  String get bookHeroListen => 'Слухати';

  @override
  String get author => 'Автор';

  @override
  String get unknownAuthor => 'Невідомий автор';

  @override
  String get uncategorized => 'Без категорії';

  @override
  String get overview => 'Огляд';

  @override
  String get noLibrivoxDescription => 'LibriVox ще не надав опису цієї назви.';

  @override
  String get readers => 'Читачі';

  @override
  String get openLinks => 'Відкрийте посилання';

  @override
  String get librivoxPage => 'Сторінка LibriVox';

  @override
  String get internetArchive => 'Інтернет-архів';

  @override
  String get rssFeed => 'RSS-канал';

  @override
  String get downloadZip => 'Завантажити Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count розділів';
  }

  @override
  String firstPublished(int year) {
    return 'Перше видання: $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'У Open Library ще немає огляду для цієї назви.';

  @override
  String get subjects => 'Предмети';

  @override
  String get all => 'всі';

  @override
  String booksCount(int count) {
    return '$count книг';
  }

  @override
  String get couldNotLoadSubject => 'Зараз не вдалося завантажити цю тему.';

  @override
  String get audiobookDetails => 'Деталі аудіокниги';

  @override
  String authorsCountTitle(int count) {
    return '$count авторів';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аудіокниги',
      many: '$count аудіокниг',
      few: '$count аудіокниги',
      one: '$count аудіокнига',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Список треків';

  @override
  String get itemListPlaceholder => 'Тут з’явиться список елементів';

  @override
  String get failedToLoad => 'Не вдалося завантажити';

  @override
  String get delete => 'Видалити';

  @override
  String get save => 'Зберегти';

  @override
  String get moreLikeThis => 'Більше подібного';

  @override
  String get castAndCrew => 'Актори та знімальна група';

  @override
  String get collection => 'Колекція';

  @override
  String get episodes => 'Епізоди';

  @override
  String get nextUp => 'Далі';

  @override
  String get seasons => 'Сезони';

  @override
  String get chapters => 'Розділи';

  @override
  String get features => 'особливості';

  @override
  String get movies => 'фільми';

  @override
  String get musicVideos => 'Музичні відео';

  @override
  String get other => 'інше';

  @override
  String get discography => 'Дискографія';

  @override
  String get similarArtists => 'Схожі виконавці';

  @override
  String get tableOfContents => 'Зміст';

  @override
  String get tracklist => 'Список треків';

  @override
  String discNumber(int number) {
    return 'Диск $number';
  }

  @override
  String get biography => 'біографія';

  @override
  String get authorDetails => 'Відомості про автора';

  @override
  String get noOverviewAvailable => 'Для цієї назви ще немає огляду.';

  @override
  String get noBiographyAvailable => 'Немає доступної біографії цього автора.';

  @override
  String get unableToLoadAuthorDetails =>
      'Зараз неможливо завантажити відомості про автора.';

  @override
  String published(int year) {
    return 'Видано $year';
  }

  @override
  String get publicationDateUnknown => 'Дата публікації невідома';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сезону',
      many: '$count сезонів',
      few: '$count сезони',
      one: '$count сезон',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Закінчиться о $time';
  }

  @override
  String get items => 'Елементи';

  @override
  String get extras => 'Додаткові матеріали';

  @override
  String get additionalParts => 'Додаткові частини';

  @override
  String get behindTheScenes => 'За лаштунками';

  @override
  String get deletedScenes => 'Вилучені сцени';

  @override
  String get featurettes => 'Мініфільми';

  @override
  String get interviews => 'Інтерв\'ю';

  @override
  String get scenes => 'Сцени';

  @override
  String get shorts => 'Короткометражки';

  @override
  String get trailers => 'Трейлери';

  @override
  String timeRemaining(String time) {
    return 'Залишилось $time';
  }

  @override
  String endsIn(String time) {
    return 'Завершиться через $time';
  }

  @override
  String get view => 'Переглянути';

  @override
  String get resumeReading => 'Відновити читання';

  @override
  String get read => 'Прочитайте';

  @override
  String resumeFrom(String position) {
    return 'Продовжити з $position';
  }

  @override
  String get play => 'Відтворити';

  @override
  String get startOver => 'Почніть спочатку';

  @override
  String get restart => 'Перезапустіть';

  @override
  String get readOffline => 'Читайте офлайн';

  @override
  String get playOffline => 'Грати офлайн';

  @override
  String get audio => 'Аудіо';

  @override
  String get subtitles => 'Субтитри';

  @override
  String get version => 'Версія';

  @override
  String get cast => 'Транслювати';

  @override
  String get castMembers => 'Транслювати';

  @override
  String get trailer => 'Трейлер';

  @override
  String get finished => 'Готово';

  @override
  String get favorited => 'Вибране';

  @override
  String get favorite => 'улюблений';

  @override
  String get playlist => 'Список відтворення';

  @override
  String get downloaded => 'Завантажено';

  @override
  String get finalizingDownload => 'Завершення…';

  @override
  String get queuedDownload => 'У черзі';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ще $count у черзі',
      many: 'Ще $count у черзі',
      few: 'Ще $count у черзі',
      one: 'Ще $count у черзі',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Завантажити все';

  @override
  String get download => 'Завантажити';

  @override
  String get deleteDownloaded => 'Видалити завантажене';

  @override
  String get goToSeries => 'Перейдіть до серії';

  @override
  String get goToAlbum => 'Перейдіть до альбому';

  @override
  String get goToArtist => 'Перейдіть до Виконавця';

  @override
  String get goToAlbumOrArtist => 'Перейти до альбому або виконавця';

  @override
  String get editMetadata => 'Редагувати метадані';

  @override
  String get less => 'менше';

  @override
  String get more => 'більше';

  @override
  String get deleteItem => 'Видалити елемент';

  @override
  String get deletePlaylist => 'Видалити список відтворення';

  @override
  String get deletePlaylistMessage =>
      'Видалити цей список відтворення з сервера?';

  @override
  String get deleteItemMessage => 'Видалити цей елемент із сервера?';

  @override
  String get failedToDeletePlaylist => 'Не вдалося видалити список відтворення';

  @override
  String get failedToDeleteItem => 'Не вдалося видалити елемент';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Не вдалося видалити через помилку: $error';
  }

  @override
  String get renamePlaylist => 'Перейменувати список відтворення';

  @override
  String get playlistName => 'Назва списку відтворення';

  @override
  String get deleteDownloadedAlbum => 'Видалити завантажений альбом';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Видалити завантажені треки для «$title»?';
  }

  @override
  String get downloadedTracksDeleted => 'Завантажені треки видалено';

  @override
  String get downloadedTracksDeleteFailed =>
      'Деякі завантажені композиції не вдалося видалити';

  @override
  String get noTracksLoaded => 'Треків не завантажено';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel не завантажено';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Завантаження $title ($count елементів)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Ви впевнені, що хочете видалити «$name» із сервера? Цю дію неможливо скасувати.';
  }

  @override
  String get itemDeleted => 'Пункт видалено';

  @override
  String get noPlayableTrailerFound =>
      'Не знайдено трейлера, який можна відтворити.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Непідтримуваний формат книги: .$extension';
  }

  @override
  String get audioTrack => 'Аудіодоріжка';

  @override
  String get noOtherAudioTracks => 'Інших аудіодоріжок немає';

  @override
  String get subtitleTrack => 'Доріжка субтитрів';

  @override
  String get none => 'Немає';

  @override
  String get downloadSubtitlesLabel => 'Завантажити субтитри...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Шукайте за допомогою плагіна OpenSubtitles';

  @override
  String get downloadSubtitles => 'Завантажити субтитри';

  @override
  String get searchingSubtitles => 'Пошук субтитрів…';

  @override
  String get fetchingSubtitles => 'Завантаження субтитрів';

  @override
  String get downloadingSubtitle => 'Завантаження субтитрів…';

  @override
  String get selectedSubtitleInvalid => 'Вибрані субтитри недійсні.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Субтитри завантажено та вибрано: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Субтитри завантажено. Може знадобитися деякий час, поки Jellyfin оновить елемент.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Віддалених субтитрів для мови $language не знайдено.';
  }

  @override
  String get selectVersion => 'Виберіть Версія';

  @override
  String versionNumber(int number) {
    return 'Версія $number';
  }

  @override
  String get downloadAllQuality => 'Завантажити все — якість';

  @override
  String get downloadQuality => 'Якість завантаження';

  @override
  String get downloadQualityHigh => 'Високий';

  @override
  String get downloadQualityMedium => 'Середній';

  @override
  String get downloadQualityLow => 'Низький';

  @override
  String get downloadQualityMobile => 'Мобільний';

  @override
  String get originalFileNoReencoding => 'Оригінальний файл, без перекодування';

  @override
  String get originalFilesNoReencoding =>
      'Оригінальні файли, без перекодування';

  @override
  String get noEpisodesLoaded => 'Немає завантажених епізодів';

  @override
  String get downloadScopeTitle => 'Що завантажити';

  @override
  String get downloadAllEpisodes => 'Усі епізоди';

  @override
  String get downloadUnwatchedEpisodes => 'Усі непереглянуті епізоди';

  @override
  String get downloadAllMovies => 'Усі фільми';

  @override
  String get downloadUnwatchedMovies => 'Усі непереглянуті фільми';

  @override
  String get downloadAllItems => 'Усі елементи';

  @override
  String get downloadUnwatchedItems => 'Усі непереглянуті елементи';

  @override
  String get downloadScopeLoading => 'Завантаження елементів...';

  @override
  String get downloadScopeLoadFailed =>
      'Не вдалося отримати список елементів для завантаження';

  @override
  String downloadEstimateTotal(String size) {
    return 'Усього ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received із $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/с';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'Усього $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return 'невідомо: $count';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Завантаження $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Видалити завантажені файли';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Видалити локальні файли для $typeLabel?\n\nЦе звільнить місце у сховищі. Ви зможете завантажити їх знову пізніше.';
  }

  @override
  String get downloadedFilesDeleted => 'Завантажені файли видалено';

  @override
  String get failedToDeleteFiles => 'Не вдалося видалити файли';

  @override
  String get deleteFiles => 'Видалити файли';

  @override
  String get director => 'ДИРЕКТОР';

  @override
  String get starring => 'У РОЛЯХ';

  @override
  String get directors => 'РЕЖИСЕРИ';

  @override
  String get writer => 'СЦЕНАРИСТ';

  @override
  String get writers => 'СЦЕНАРИСТИ';

  @override
  String get episodeDirector => 'Режисер епізоду';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (режисер епізоду)';
  }

  @override
  String get episodeWriter => 'Сценарист епізоду';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (сценарист епізоду)';
  }

  @override
  String get guestStar => 'Запрошена зірка';

  @override
  String guestStarWithRole(String role) {
    return '$role (запрошена зірка)';
  }

  @override
  String get studio => 'СТУДІЯ';

  @override
  String studioMoreCount(int count) {
    return '+ще $count';
  }

  @override
  String totalEpisodes(int count) {
    return '$count епізодів';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Епізод $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Розділ $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count треку',
      many: '$count треків',
      few: '$count треки',
      one: '$count трек',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count розділу',
      many: '$count розділів',
      few: '$count розділи',
      one: '$count розділ',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Народження: $date';
  }

  @override
  String died(String date) {
    return 'Смерть: $date';
  }

  @override
  String age(int age) {
    return 'Вік: $age';
  }

  @override
  String get showLess => 'Показати менше';

  @override
  String get readMore => 'Детальніше';

  @override
  String get shuffle => 'Перемішати';

  @override
  String get shuffleAll => 'Перемішати все';

  @override
  String get shuffleAllMusic => 'Перемішати всю музику';

  @override
  String get carSignInPrompt => 'Увійдіть у Moonfin на телефоні';

  @override
  String get carServerUnreachable => 'Не вдається зв\'язатися з вашим сервером';

  @override
  String get carListenNow => 'Слухати зараз';

  @override
  String get carRecentlyPlayed => 'Нещодавно прослухане';

  @override
  String get carInstantMix => 'Миттєвий мікс';

  @override
  String downloadsCount(int count) {
    return '$count завантажень';
  }

  @override
  String get perfectMatch => 'Ідеальний матч';

  @override
  String get aiTranslated => 'Перекладено ШІ';

  @override
  String get machineTranslated => 'Машинний переклад';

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
    return 'Для дії «$action» з віддаленими субтитрами цьому користувачеві потрібен дозвіл Jellyfin на керування субтитрами.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Не вдалося знайти цей елемент на сервері для дії «$action» з віддаленими субтитрами.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Не вдалося виконати дію «$action» з віддаленими субтитрами: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Не вдалося виконати дію «$action» з віддаленими субтитрами (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Не вдалося виконати дію «$action» з віддаленими субтитрами.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'усі завантажені епізоди для «$name»';
  }

  @override
  String get deleteSeasonFiles => 'усі завантажені серії цього сезону';

  @override
  String get stillWatching => 'Все ще дивитесь?';

  @override
  String get unableToLoadTrailerStream =>
      'Не вдалося завантажити потік трейлера.';

  @override
  String get trailerTimedOut =>
      'Під час завантаження трейлера минув час очікування.';

  @override
  String get playbackFailedForTrailer => 'Не вдалося відтворити цей трейлер.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Трансляція недоступна під час відтворення в автономному режимі.';

  @override
  String castActionFailed(String label, String error) {
    return 'Не вдалося виконати дію $label: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Не вдалося встановити гучність трансляції: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Керування $label';
  }

  @override
  String get deviceVolume => 'Гучність пристрою';

  @override
  String get unavailable => 'Недоступний';

  @override
  String get pause => 'Пауза';

  @override
  String get syncPosition => 'Позиція синхронізації';

  @override
  String stopCast(String label) {
    return 'Зупинити $label';
  }

  @override
  String get playerQueue => 'Черга відтворення';

  @override
  String get playerPreviousQueueItem => 'Попередній елемент черги';

  @override
  String get playerNextQueueItem => 'Наступний елемент черги';

  @override
  String get queueIsEmpty => 'Черга порожня';

  @override
  String trackNumber(int number) {
    return 'Трек $number';
  }

  @override
  String get remotePlayback => 'Віддалене відтворення';

  @override
  String get castingToGoogleCast => 'Трансляція в Google Cast';

  @override
  String get castingViaAirPlay => 'Трансляція через AirPlay';

  @override
  String get castingViaDlna => 'Трансляція через DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds секунд';
  }

  @override
  String get longPressToUnlock => 'Натисніть і утримуйте, щоб розблокувати';

  @override
  String get off => 'Вимкнено';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Авто';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Мбіт/с';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps кбіт/с';
  }

  @override
  String get audioDelay => 'Затримка звуку';

  @override
  String delayMinusMs(int value) {
    return '-$value мс';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value мс';
  }

  @override
  String get subtitleDelay => 'Затримка субтитрів';

  @override
  String get reset => 'Скинути';

  @override
  String get unknown => 'Невідомий';

  @override
  String get unknownSize => 'Невідомий розмір';

  @override
  String get unknownCodec => 'Невідомий кодек';

  @override
  String get playbackInformation => 'Інформація про відтворення';

  @override
  String get showMpvStats => 'Показати статистику mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Приховати статистику mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Показати статистику відтворення';

  @override
  String get hidePlaybackStats => 'Приховати статистику відтворення';

  @override
  String get playbackStatsNetworkActivity => 'Активність мережі';

  @override
  String get playbackStatsBufferHealth => 'Стан буфера';

  @override
  String get playbackStatsBufferMemory => 'Пам\'ять буфера';

  @override
  String get playbackStatsRebuffers => 'Повторні буферизації';

  @override
  String get keyboardShortcutsTitle => 'Комбінації клавіш';

  @override
  String get keyboardShortcutsSubtitle =>
      'Клавіші для застосунку, відеоплеєра та режиму читання';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Натисніть ? або F1 під час відтворення відео, щоб переглянути цей список, не виходячи з плеєра.';

  @override
  String get keyboardShortcutsSectionApp => 'Усюди';

  @override
  String get keyboardShortcutsSectionAppScope => 'На будь-якому екрані';

  @override
  String get keyboardShortcutsSectionPlayer => 'Відеоплеєр';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Коли відео відкрито: під час відтворення або паузи';

  @override
  String get keyboardShortcutsSectionReader => 'Читання книг і коміксів';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Під час читання книги чи коміксу';

  @override
  String get keyNameArrowKeys => 'Клавіші зі стрілками';

  @override
  String get keyNameSpace => 'Пробіл';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Стерти';

  @override
  String get keyNameDelete => 'Видалити';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Головна';

  @override
  String get keyNameEnd => 'Кінець';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Коліщатко миші';

  @override
  String get shortcutMoveFocus => 'Перехід між елементами';

  @override
  String get shortcutActivate => 'Відкрити вибраний елемент';

  @override
  String get shortcutGoBack => 'Повернутися назад';

  @override
  String get shortcutToggleFullscreen =>
      'Увімкнути або вимкнути повноекранний режим';

  @override
  String get shortcutQuit => 'Вийти з Moonfin';

  @override
  String get shortcutPlayPause => 'Відтворити або призупинити';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Показати елементи керування або відтворити/призупинити, якщо їх видно';

  @override
  String get shortcutSeekBack =>
      'Перемотати назад (утримуйте для більшого кроку)';

  @override
  String get shortcutSeekForward =>
      'Перемотати вперед (утримуйте для більшого кроку)';

  @override
  String get shortcutVolumeUp => 'Збільшити гучність';

  @override
  String get shortcutVolumeDown => 'Зменшити гучність';

  @override
  String get shortcutMute => 'Вимкнути або ввімкнути звук';

  @override
  String get shortcutToggleSubtitles => 'Увімкнути або вимкнути субтитри';

  @override
  String get shortcutSlower => 'Уповільнити';

  @override
  String get shortcutFaster => 'Прискорити';

  @override
  String get shortcutPlaybackInfo => 'Показати інформацію про відтворення';

  @override
  String get shortcutMpvStats => 'Увімкнути або вимкнути статистику mpv';

  @override
  String get shortcutRecropBlackBars => 'Повторно обрізати чорні смуги';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Вийти з повноекранного режиму або зупинити, якщо він вимкнений';

  @override
  String get shortcutHideControls => 'Сховати елементи керування';

  @override
  String get shortcutStopPlayback => 'Зупинити відтворення';

  @override
  String get shortcutNextItem => 'Наступний елемент';

  @override
  String get shortcutPreviousItem => 'Попередній елемент';

  @override
  String get shortcutSkipSegment =>
      'Пропустити вступ або титри, коли з\'явиться кнопка';

  @override
  String get shortcutShowShortcuts => 'Показати цей список';

  @override
  String get shortcutNextPage => 'Наступна сторінка';

  @override
  String get shortcutPreviousPage => 'Попередня сторінка';

  @override
  String get shortcutScrollPage => 'Прокрутити сторінку (електронні книги)';

  @override
  String get shortcutFirstPage => 'Перша сторінка або початок розділу';

  @override
  String get shortcutLastPage => 'Остання сторінка або кінець розділу';

  @override
  String get shortcutZoom => 'Збільшити або зменшити масштаб (комікси)';

  @override
  String get shortcutResetZoom => 'Скинути масштаб (комікси)';

  @override
  String get playback => 'Відтворення';

  @override
  String get playMethod => 'Метод гри';

  @override
  String get directPlay => 'Пряма гра';

  @override
  String get directStream => 'Прямий потік';

  @override
  String get transcoding => 'Перекодування';

  @override
  String get transcodeReasons => 'Причини перекодування';

  @override
  String get player => 'Програвач';

  @override
  String get container => 'Контейнер';

  @override
  String get bitrate => 'Бітрейт';

  @override
  String get video => 'відео';

  @override
  String get resolution => 'роздільна здатність';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Рендерер відео';

  @override
  String get videoRendererDescription =>
      'Системне вікно забезпечує найплавніше відтворення й передає HDR на екран без змін. Якщо з відео виникнуть проблеми, спробуйте інший варіант.';

  @override
  String get videoRendererNativeWindow => 'Системне вікно (рекомендовано)';

  @override
  String get videoRendererNativeHdrOnly => 'Системне вікно лише для HDR';

  @override
  String get videoRendererInApp => 'У застосунку (застарілий)';

  @override
  String get track => 'Доріжка';

  @override
  String get channels => 'Канали';

  @override
  String get format => 'Формат';

  @override
  String get external => 'зовнішній';

  @override
  String get embedded => 'Вбудований';

  @override
  String castSessionError(String protocol) {
    return 'Помилка сеансу $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Не вдалося завантажити відомості про книгу: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Відтворення EPUB у додатку ще не доступне на цій платформі.';

  @override
  String get bookReadingUnavailableTitle =>
      'Читання книг недоступне на Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Щоб прочитати, відкрийте в Moonfin на телефоні, планшеті або комп\'ютері. Аудіокниги тут і далі відтворюються.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Цей формат (.$extension) поки що не можна відобразити у програмі.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Вбудоване відтворення документів недоступне на цій платформі.';

  @override
  String get couldNotOpenExternalViewer =>
      'Не вдалося відкрити зовнішній засіб перегляду.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Не вдалося відкрити вбудовану читалку: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Закладку вже збережено на $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Закладку додано: $label';
  }

  @override
  String get noBookmarksYet =>
      'Закладок ще немає.\nТоркніться значка закладки під час читання, щоб зберегти свою позицію.';

  @override
  String get noTableOfContentsAvailable => 'Немає змісту';

  @override
  String pageLabel(int number) {
    return 'Сторінка $number';
  }

  @override
  String get position => 'Позиція';

  @override
  String get bookReader => 'Читачка книг';

  @override
  String formatExtension(String extension) {
    return 'Формат: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% прочитано';
  }

  @override
  String get updating => 'Оновлення...';

  @override
  String get markUnread => 'Позначити як непрочитане';

  @override
  String get markAsRead => 'Позначити як прочитане';

  @override
  String get reloadReader => 'Перезавантажити Reader';

  @override
  String get noPagesFound => 'Сторінок не знайдено.';

  @override
  String get failedToDecodePageImage =>
      'Не вдалося декодувати зображення сторінки.';

  @override
  String resetZoom(String zoom) {
    return 'Скинути масштаб (${zoom}x)';
  }

  @override
  String get singlePage => 'Одна сторінка';

  @override
  String get twoPageSpread => 'Двосторінковий розворот';

  @override
  String get addBookmark => 'Додати закладку';

  @override
  String get bookmarksEllipsis => 'Закладки...';

  @override
  String get markedAsRead => 'Позначено як прочитане';

  @override
  String get markedAsUnread => 'Позначено як непрочитане';

  @override
  String failedToUpdateReadState(String error) {
    return 'Не вдалося оновити стан прочитання: $error';
  }

  @override
  String get themeSystem => 'Тема: Система';

  @override
  String get themeLight => 'Тема: Світло';

  @override
  String get themeDark => 'Тема: Темний';

  @override
  String get themeSepia => 'Тема: сепія';

  @override
  String get invertColorsFixedLayout =>
      'Інвертувати кольори (фіксований макет)';

  @override
  String get invertColorsPdf => 'Інвертувати кольори (PDF)';

  @override
  String get preparingInAppReader =>
      'Підготовка програми для читання в програмі...';

  @override
  String get pdfDataNotAvailable => 'PDF-дані недоступні.';

  @override
  String get readerFallbackModeActive => 'Резервний режим Reader активний';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ця платформа не підтримує вбудований рушій документів для файлів $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Використовуйте Reload Reader після переходу на підтримувану цільову платформу (Android, iOS, macOS).';

  @override
  String get openExternally => 'Відкрити ззовні';

  @override
  String get noEpubChaptersFound => 'Розділи EPUB не знайдено.';

  @override
  String get readerNotReady => 'Читач не готовий.';

  @override
  String get seriesRecordings => 'Записи серіалів';

  @override
  String get now => 'Зараз';

  @override
  String get sports => 'спорт';

  @override
  String get news => 'Новини';

  @override
  String get kids => 'діти';

  @override
  String get premiere => 'Прем\'єра';

  @override
  String get guideRepeatBadge => 'Повторіть';

  @override
  String get guideTimeline => 'Хронологія керівництва';

  @override
  String failedToLoadGuide(String error) {
    return 'Не вдалося завантажити телепрограму: $error';
  }

  @override
  String get noChannelsFound => 'Канали не знайдено';

  @override
  String get noProgramData => 'Немає даних про програму';

  @override
  String get liveBadge => 'НАЖИВО';

  @override
  String get liveTvJumpToLive => 'До прямого ефіру';

  @override
  String guideNextProgram(String time, String title) {
    return 'Далі: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Залишилось $minutes хв';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Залишилось $hours год';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Залишилось $hours год $minutes хв';
  }

  @override
  String get movie => 'фільм';

  @override
  String get removedFromFavoriteChannels => 'Видалено з улюблених каналів';

  @override
  String get addedToFavoriteChannels => 'Додано до улюблених каналів';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Не вдалося оновити улюблений канал';

  @override
  String get unfavoriteChannel => 'Невибраний канал';

  @override
  String get favoriteChannel => 'Улюблений канал';

  @override
  String get record => 'Записати';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Наступний запис серіалу: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Запис серіалу заплановано, але в телегіді немає найближчих епізодів';

  @override
  String get seriesRecordingSkipsShowing =>
      'Запис серіалу пропустить цей показ';

  @override
  String get seriesRecordingEpisodesQuestion => 'Які епізоди записувати?';

  @override
  String get seriesRecordingAllEpisodes => 'Усі епізоди';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Усі покази, включно з повторами';

  @override
  String get seriesRecordingNotRecordedEpisodes => 'Ще не записані епізоди';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Пропускає епізоди, що вже є у вашій медіатеці, та записує кожен епізод один раз';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Лише нові епізоди';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Лише прем\'єрні покази, без повторів';

  @override
  String get seriesRecordingSettings => 'Налаштування запису серіалу';

  @override
  String get seriesRecordingUpdated => 'Запис серіалу оновлено';

  @override
  String get failedToUpdateSeriesRecording =>
      'Не вдалося оновити запис серіалу';

  @override
  String get recordCurrentEpisode => 'Записати цей епізод';

  @override
  String get recordCurrentProgram => 'Записати цю програму';

  @override
  String get cancelCurrentRecording => 'Скасувати цей запис';

  @override
  String get cancelRecordingAction => 'Скасувати запис';

  @override
  String get programSetToRecord => 'Програму поставлено на запис';

  @override
  String get recordingCancelled => 'Запис скасовано';

  @override
  String get unableToCreateRecording => 'Не вдалося створити запис';

  @override
  String get recordSeries => 'Записувати серіал';

  @override
  String get seriesSetToRecord => 'Запис серіалу заплановано';

  @override
  String get seriesRecordingCancelled => 'Запис серіалу скасовано';

  @override
  String get unableToCreateSeriesRecording =>
      'Не вдалося створити запис серіалу';

  @override
  String get watch => 'Дивитися';

  @override
  String get watchChannelLive => 'Дивитися канал наживо';

  @override
  String get liveTvWatchFromStart => 'Дивитися з початку';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Цю програму зараз записують, тож ви можете подивитися її з початку.';

  @override
  String get close => 'Закрити';

  @override
  String failedToPlayChannel(String name) {
    return 'Не вдалося відтворити $name';
  }

  @override
  String get playbackStreamLost =>
      'Відтворення зупинилося, і його не вдалося відновити.';

  @override
  String get playbackVideoUnsupported =>
      'Пристрій не підтримує формат цього відео. Спробуйте зовнішній програвач.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Повторне підключення… ($attempt із $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Узгодження частоти екрана з $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Завантаження потоку...';

  @override
  String get playerStoppingPrevious => 'Зупинення попереднього відтворення...';

  @override
  String get playerRestoringPosition => 'Відновлення позиції...';

  @override
  String get failedToLoadRecordings => 'Не вдалося завантажити записи';

  @override
  String get scheduledInNext24Hours =>
      'Заплановано протягом наступних 24 годин';

  @override
  String get recentRecordings => 'Останні записи';

  @override
  String get tvSeries => 'серіал';

  @override
  String get failedToLoadSchedule => 'Не вдалося завантажити розклад';

  @override
  String get noScheduledRecordings => 'Немає запланованих записів';

  @override
  String get cancelRecording => 'Скасувати запис?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Скасувати запланований запис «$name»?';
  }

  @override
  String get no => 'Ні';

  @override
  String get yesCancel => 'Так, скасувати';

  @override
  String get failedToCancelRecording => 'Не вдалося скасувати запис';

  @override
  String get failedToLoadSeriesRecordings =>
      'Не вдалося завантажити записи серії';

  @override
  String get noSeriesRecordings => 'Записів серіалів немає';

  @override
  String get cancelSeriesRecording => 'Скасувати запис серії';

  @override
  String get cancelSeriesRecordingQuestion => 'Скасувати запис серії?';

  @override
  String stopRecordingName(String name) {
    return 'Зупинити запис «$name»?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Не вдалося скасувати запис серії';

  @override
  String get searchThisLibrary => 'Пошук у цій бібліотеці...';

  @override
  String get searchEllipsis => 'пошук...';

  @override
  String noResultsForQuery(String query) {
    return 'Немає результатів за запитом «$query»';
  }

  @override
  String searchFailedError(String error) {
    return 'Помилка пошуку: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Ще шукаємо: $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Тип облікового запису Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Місцевий';

  @override
  String get savedMedia => 'Збережені медіа';

  @override
  String get tvShows => 'Телешоу';

  @override
  String get music => 'музика';

  @override
  String get musicAlbums => 'Музичні альбоми';

  @override
  String get noMediaInFilter => 'У цьому фільтрі немає медіа';

  @override
  String get noDownloadedMediaYet => 'Ще немає завантажених медіафайлів';

  @override
  String get browseLibrary => 'Огляд бібліотеки';

  @override
  String get deleteDownload => 'Видалити завантаження';

  @override
  String removeItemAndFiles(String name) {
    return 'Видалити «$name» та його файли?';
  }

  @override
  String tracksCount(int count) {
    return '$count треків';
  }

  @override
  String get album => 'Альбом';

  @override
  String get playAlbum => 'Відтворити альбом';

  @override
  String failedToLoadAlbum(String error) {
    return 'Не вдалося завантажити альбом: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Для $name не знайдено завантажених треків.';
  }

  @override
  String get season => 'Сезон';

  @override
  String get errorLoadingEpisodes => 'Помилка завантаження серій';

  @override
  String get noDownloadedEpisodes => 'Немає завантажених серій';

  @override
  String get deleteEpisode => 'Видалити епізод';

  @override
  String removeName(String name) {
    return 'Видалити «$name»?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes хв';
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
    return 'Епізод $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Епізоди $first-$last';
  }

  @override
  String get seriesNotFound => 'Серія не знайдена';

  @override
  String get errorLoadingSeries => 'Помилка завантаження серії';

  @override
  String get downloadedEpisodes => 'Завантажені епізоди';

  @override
  String seasonNumber(int number) {
    return 'Сезон $number';
  }

  @override
  String seasonChip(int number) {
    return 'С$number';
  }

  @override
  String get specials => 'Спец';

  @override
  String get deleteSeason => 'Видалити сезон';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Видалити всі завантажені епізоди в $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епізоду',
      many: '$count епізодів',
      few: '$count епізоди',
      one: '$count епізод',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Управління зберіганням';

  @override
  String get storageBreakdown => 'Поломка зберігання';

  @override
  String get downloadedItems => 'Завантажені елементи';

  @override
  String get activeDownloads => 'Активні завантаження';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента',
      many: '$count елементів',
      few: '$count елементи',
      one: '$count елемент',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used із $limit';
  }

  @override
  String get savedMediaSelectItems => 'Вибрати елементи';

  @override
  String get savedMediaNoDownloads => 'Ще нічого не збережено';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Ваші завантаження з\'являться тут і відтворюватимуться без підключення.';

  @override
  String get savedMediaNoActiveDownloads => 'Зараз нічого не завантажується';

  @override
  String get savedMediaNoResults => 'За вашим запитом завантажень не знайдено';

  @override
  String get savedMediaPlayFromStart => 'Відтворити з початку';

  @override
  String get savedMediaGoToDetails => 'Перейти до подробиць';

  @override
  String get savedMediaDeleteDownload => 'Видалити завантаження';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Видалити $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалити $count епізоду',
      many: 'Видалити $count епізодів',
      few: 'Видалити $count епізоди',
      one: 'Видалити $count епізод',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Відкрити серіал';

  @override
  String get savedMediaPlayNextUnwatched =>
      'Відтворити наступний непереглянутий';

  @override
  String get savedMediaRead => 'Прочитайте';

  @override
  String get savedMediaCancelDownload => 'Скасувати завантаження';

  @override
  String get sortBySize => 'Розмір';

  @override
  String get sortByName => 'Ім\'я';

  @override
  String get sortByDateAdded => 'Дата додавання';

  @override
  String get storageLimit => 'Ліміт зберігання';

  @override
  String get noLimit => 'Без обмежень';

  @override
  String get deleteAllDownloads => 'Видалити всі завантаження';

  @override
  String get deleteAllDownloadsWarning =>
      'Це призведе до видалення всіх завантажених мультимедійних файлів, і цю дію неможливо скасувати.';

  @override
  String get deleteAll => 'Видалити все';

  @override
  String get deleteSelected => 'Видалити вибране';

  @override
  String deleteSelectedCount(int count) {
    return 'Видалити $count завантажених елементів?';
  }

  @override
  String get musicAndAudiobooks => 'Музика та аудіокниги';

  @override
  String get images => 'Зображення';

  @override
  String get database => 'База даних';

  @override
  String ofStorageLimit(String limit) {
    return 'з ліміту $limit';
  }

  @override
  String get settings => 'Налаштування';

  @override
  String get settingsSearchHint => 'Пошук налаштувань';

  @override
  String get authentication => 'Автентифікація';

  @override
  String get autoLoginServerManagement =>
      'Автоматичний вхід, керування сервером';

  @override
  String get pinCode => 'ПІН-код';

  @override
  String get setUpPinCodeProtection => 'Налаштувати захист PIN-кодом';

  @override
  String get parentalControls => 'Батьківський контроль';

  @override
  String get contentRatingRestrictions => 'Обмеження рейтингу вмісту';

  @override
  String get bitRateResolutionBehavior =>
      'Бітрейт, роздільна здатність, поведінка';

  @override
  String get languageSizeAppearance => 'Мова, розмір, зовнішній вигляд';

  @override
  String get qualityStorage => 'Якість, зберігання';

  @override
  String get mediaRequestIntegration => 'Інтеграція медіа-запитів';

  @override
  String get switchServer => 'Змінити сервер';

  @override
  String get signOut => 'Вийти';

  @override
  String get versionLicenses => 'Версія, ліцензії';

  @override
  String get account => 'Обліковий запис';

  @override
  String get signInAndSecurity => 'Вхід і безпека';

  @override
  String get administration => 'Адміністрація';

  @override
  String get serverSettingsUsersLibraries =>
      'Налаштування сервера, користувачі, бібліотеки';

  @override
  String get customization => 'Налаштування';

  @override
  String get themeAndLayout => 'Тема і макет';

  @override
  String get videoAndSubtitles => 'Відео та субтитри';

  @override
  String get pluginAndRequests => 'Плагін і запити';

  @override
  String get customizeAccountPlaybackInterface =>
      'Налаштуйте поведінку облікового запису, відтворення та інтерфейсу';

  @override
  String optionsCount(int count) {
    return '$count параметрів';
  }

  @override
  String get themeAndAppearance => 'Тема та зовнішній вигляд';

  @override
  String get focusBorderColor => 'Колір межі фокуса';

  @override
  String get focusColorThemeDefault => 'Типовий для теми';

  @override
  String get watchedIndicators => 'Переглянуті індикатори';

  @override
  String get showPosterLabels => 'Мітки на постерах';

  @override
  String get showPosterLabelsSubtitle =>
      'Показувати позначки на постерах, наприклад 4K або HDR.';

  @override
  String get always => 'Завжди';

  @override
  String get mixedRowsOnly => 'Лише у змішаних рядах';

  @override
  String get hideUnwatched => 'Приховати непереглянуті';

  @override
  String get episodesOnly => 'Тільки епізоди';

  @override
  String get never => 'Ніколи';

  @override
  String get focusExpansionAnimation => 'Анімація розширення фокусу';

  @override
  String get desktopUiScale => 'Шкала робочого інтерфейсу';

  @override
  String get scaleFocusedCards =>
      'Масштабування сфокусованих або наведених карток і плиток';

  @override
  String get seriesThumbnails => 'Мініатюри серії';

  @override
  String get seriesThumbnailsDescription =>
      'Лише епізоди: використовуйте зображення серії, яке відповідає кожному типу зображення рядка';

  @override
  String get homeRowInfoOverlay => 'Накладення інформації про домашній рядок';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Показувати заголовок і метадані під час перегляду домашніх рядків';

  @override
  String get clockDisplay => 'Дисплей годинника';

  @override
  String get inMenus => 'У меню';

  @override
  String get inVideo => 'У відео';

  @override
  String get seasonalEffects => 'Сезонні ефекти';

  @override
  String get seasonalEffectsDescription =>
      'Візуальні ефекти та сезонні прикраси';

  @override
  String get loadingAnimation => 'Анімація завантаження';

  @override
  String get loadingAnimationDescription =>
      'Налаштуйте анімації завантаження в Moonfin';

  @override
  String get loadingAnimationConfiguration =>
      'Налаштування анімації завантаження';

  @override
  String get loadingAnimationImage => 'Зображення';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Логотип Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Спінер';

  @override
  String get loadingAnimationImageRunner => 'Бігун';

  @override
  String get loadingAnimationImageMoonPhases => 'Фази Місяця';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Фази Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Фази Neonfin';

  @override
  String get loadingAnimationSize => 'Розмір анімації';

  @override
  String get loadingAnimationSizeThumbnail => 'Мініатюра';

  @override
  String get loadingAnimationSizeSmall => 'Маленький';

  @override
  String get loadingAnimationSizeMedium => 'Середній';

  @override
  String get loadingAnimationSizeLarge => 'великий';

  @override
  String get loadingAnimationPosition => 'Розташування анімації';

  @override
  String get loadingAnimationPositionTopLeft => 'Угорі ліворуч';

  @override
  String get loadingAnimationPositionTopCenter => 'Угорі по центру';

  @override
  String get loadingAnimationPositionTopRight => 'Угорі праворуч';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Ліворуч по центру';

  @override
  String get loadingAnimationPositionMiddle => 'По центру';

  @override
  String get loadingAnimationPositionMiddleRight => 'Праворуч по центру';

  @override
  String get loadingAnimationPositionBottomLeft => 'Знизу ліворуч';

  @override
  String get loadingAnimationPositionBottomCenter => 'Знизу по центру';

  @override
  String get loadingAnimationPositionBottomRight => 'Знизу праворуч';

  @override
  String get loadingAnimationPositionBouncing => 'Рухомий';

  @override
  String get loadingAnimationSpeed => 'Швидкість анімації';

  @override
  String get loadingAnimationSpeedSlow => 'Повільна';

  @override
  String get loadingAnimationSpeedModerate => 'Помірна';

  @override
  String get loadingAnimationSpeedFast => 'Швидка';

  @override
  String get loadingAnimationSpeedUltra => 'Ультра';

  @override
  String get showLoadingAnimationText => 'Показувати текст';

  @override
  String get loadingAnimationPreview => 'Попередній перегляд';

  @override
  String get snow => 'сніг';

  @override
  String get fireworks => 'Феєрверк';

  @override
  String get confetti => 'Конфетті';

  @override
  String get fallingLeaves => 'Падаюче листя';

  @override
  String get seasonalChristmas => 'Різдво';

  @override
  String get seasonalPetals => 'Весняні пелюстки';

  @override
  String get seasonalFireflies => 'Світлячки';

  @override
  String get seasonalHalloween => 'Гелловін';

  @override
  String get seasonalDensity => 'Щільність';

  @override
  String get seasonalDensityLight => 'Легкий';

  @override
  String get seasonalDensityNormal => 'нормальний';

  @override
  String get seasonalDensityHeavy => 'Висока';

  @override
  String get seasonalFollower => 'Індикатор фокусу';

  @override
  String get seasonalFollowerDescription =>
      'Святкова фігурка, як-от планшетка на Гелловін, рухається за вибраним елементом на Головній';

  @override
  String get seasonalFollowerPointerDescription =>
      'Святковий символ, як-от гелловінська планшетка, замінює вказівник миші на екрані «Головна»';

  @override
  String get seasonalRow => 'Сезонний рядок';

  @override
  String get seasonalRowDescription =>
      'Показувати рядок святкових фільмів із вашої медіатеки та пропозиції від Seerr, коли вони доступні.';

  @override
  String get seasonalRowSubtitle => 'Сезонне';

  @override
  String get seasonalRowCountry => 'Країна';

  @override
  String get seasonalRowCountryAuto => 'Автоматично';

  @override
  String get countryUnitedStates => 'Сполучені Штати';

  @override
  String get countryCanada => 'Канада';

  @override
  String get seasonalRowCountryOther => 'інше';

  @override
  String get seasonalRowHolidays => 'Свята';

  @override
  String get seasonalRowHolidaysHint =>
      'Зніміть позначку біля свята, щоб приховати його рядок.';

  @override
  String get seasonalRowAllYear => 'Показувати цілий рік';

  @override
  String get seasonalRowAllYearDescription =>
      'Показувати святковий рядок і поза датами свят — щодня інше позначене свято.';

  @override
  String get holidayNewYear => 'Новий рік';

  @override
  String get holidayValentines => 'День закоханих';

  @override
  String get holidayEaster => 'Великдень';

  @override
  String get holidayPride => 'Прайд';

  @override
  String get holidayHalloween => 'Гелловін';

  @override
  String get holidayThanksgiving => 'День подяки';

  @override
  String get holidayChristmas => 'Різдвяні фільми';

  @override
  String get holidayLunarNewYear => 'Місячний Новий рік';

  @override
  String get holidayDiwali => 'Дівалі';

  @override
  String get themeMusic => 'Тематична музика';

  @override
  String get playThemeMusicOnDetailPages =>
      'Увімкніть тематичну музику на сторінках інформації';

  @override
  String get themeMusicVolume => 'Гучність тематичної музики';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Тематична музика на Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Грайте під час перегляду головного екрана';

  @override
  String get loopThemeMusic => 'Зациклити музичну тему';

  @override
  String get loopThemeMusicSubtitle =>
      'Повторювати трек, а не відтворювати його лише раз';

  @override
  String get detailsBackgroundBlur => 'Розмиття фону деталей';

  @override
  String get detailsBackgroundOpacity => 'Непрозорість тла';

  @override
  String pixelValue(int value) {
    return '$value пкс';
  }

  @override
  String get browsingBackgroundBlur => 'Перегляд розмиття фону';

  @override
  String get maxStreamingBitrate => 'Макс. потоковий бітрейт';

  @override
  String get maxResolution => 'Максимальна роздільна здатність';

  @override
  String get playerZoomMode => 'Режим масштабування гравця';

  @override
  String get settingsScrollWheelAction => 'Коліщатко миші';

  @override
  String get settingsScrollWheelActionDescription =>
      'Виберіть, що робитиме прокручування коліщатком миші над відео під час відтворення.';

  @override
  String get scrollWheelActionOff => 'Вимкнено';

  @override
  String get scrollWheelActionSeek => 'Перемотування (вперед / назад)';

  @override
  String get scrollWheelActionVolume => 'Гучність';

  @override
  String get playerTooltipVolume => 'Гучність';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Автоматичне обрізання';

  @override
  String get cropBlackBars => 'Обрізання чорних смуг';

  @override
  String get settingsCropBlackBarsDescription =>
      'Визначає вбудовані чорні смуги після початку відтворення, обрізає їх і заповнює екран зображенням. Повторно обрізати можна кнопкою масштабування в програвачі.';

  @override
  String get cropBlackBarsRecropInterval => 'Інтервал повторного обрізання';

  @override
  String get cropBlackBarsOnce => 'Один раз на початку';

  @override
  String get cropBlackBarsEverySecond => 'Щосекунди';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Відстежувати зміни співвідношення сторін під час відтворення.';

  @override
  String get playerRecroppingBlackBars => 'Повторне обрізання чорних смуг';

  @override
  String get playerBlackBarsCropped => 'Чорні смуги обрізано';

  @override
  String get playerNoBlackBarsFound => 'Чорних смуг не знайдено';

  @override
  String get playerBlackBarsNotDetected =>
      'Не вдалося виявити чорні смуги. Спробуйте ще раз у світлішій сцені';

  @override
  String get stretch => 'Розтягнути';

  @override
  String get refreshRateSwitching => 'Перемикання частоти оновлення';

  @override
  String get disabled => 'Вимкнено';

  @override
  String get manual => 'Вручну';

  @override
  String get autoDetect => 'Автовизначення';

  @override
  String get scaleOnTv => 'Шкала на ТБ';

  @override
  String get scaleOnDevice => 'Масштаб на пристрої';

  @override
  String get trickPlay => 'Трик Гра';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Показувати мініатюри попереднього перегляду під час пошуку';

  @override
  String get trickplayDisplayStyleSingle => 'Одна мініатюра';

  @override
  String get trickplayDisplayStyleStrip => 'Кінострічка';

  @override
  String get trickplayModeFull => 'На весь екран';

  @override
  String get trickplaySettingsPreviewHint =>
      'Перетягніть повзунок для попереднього перегляду перемотування';

  @override
  String get trickplayPreviewScale => 'Розмір попереднього перегляду';

  @override
  String get trickplayVerticalOffset => 'Відстань від смуги перемотування';

  @override
  String get trickplayFollowScrubPosition =>
      'Рухатися за позицією перемотування';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Попередній перегляд рухається вздовж смуги перемотування, а не залишається по центру';

  @override
  String get trickplayPauseWhileScrubbing => 'Пауза під час перемотування';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Відтворення призупиняється під час перемотування і продовжується після натискання кнопки «Відтворити». Вимкніть цей параметр, щоб відтворення не переривалося під час переходу до нового моменту';

  @override
  String get showDescriptionOnPause => 'Показати опис на паузі';

  @override
  String get dimVideoShowOverview =>
      'Зменшити відео та показати оглядовий текст під час паузи';

  @override
  String get showChapterMarkers => 'Позначки розділів';

  @override
  String get showChapterMarkersDescription =>
      'Позначати початок кожного розділу на шкалі перемотування';

  @override
  String get osdLockButton => 'Кнопка блокування OSD';

  @override
  String get osdLockButtonDescription =>
      'Показати кнопку блокування, яка блокує сенсорне введення, поки не буде натиснуто довго';

  @override
  String get playerSwipeGestures => 'Жести гучності та яскравості';

  @override
  String get playerSwipeGesturesDescription =>
      'Проводьте вгору або вниз у програвачі, щоб регулювати яскравість зліва та гучність справа';

  @override
  String get playerSwipeSeek => 'Перемотування жестом';

  @override
  String get playerSwipeSeekDescription =>
      'Проводьте вліво або вправо в програвачі, щоб перемотувати назад чи вперед, коли елементи керування приховано';

  @override
  String get invertGestureIndicators => 'Інвертувати індикатори жестів';

  @override
  String get invertGestureIndicatorsDescription =>
      'Розташовувати індикатори яскравості та гучності з того самого чи протилежного боку екрана відносно жесту';

  @override
  String get gestureIndicatorSame => 'З того самого боку';

  @override
  String get gestureIndicatorInverted => 'З протилежного боку';

  @override
  String get osdButtons => 'Кнопки плеєра';

  @override
  String get osdButtonsDescription =>
      'Виберіть, які кнопки показувати в програвачі';

  @override
  String get osdButtonsSectionDescription =>
      'Елементи керування відтворенням показуються завжди. Усе наведене нижче можна налаштувати — кожен тип пристроїв має власний список.';

  @override
  String get detailButtons => 'Кнопки дій';

  @override
  String get detailButtonsDescription =>
      'Виберіть, які кнопки показувати на екрані деталей';

  @override
  String get detailButtonsSectionDescription =>
      'Кнопка «Відтворити» завжди перша, а закріплені кнопки залишаються видимими. Решту можна налаштувати — кожен тип пристроїв має власний список.';

  @override
  String get actionButtonsOnScreen => 'Кнопки дій на екрані';

  @override
  String get actionButtonsOnScreenDescription =>
      'Налаштуйте, скільки кнопок дій відображатиметься, перш ніж решта перейде до меню «Інші дії».';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'У стилі Stage показується щонайбільше 5 кнопок, у Quick Look — 6, а у Frost — 5 або 6 залежно від екрана. Решта ховається в меню «Ще».';

  @override
  String get actionButtonsOnScreenAuto => 'Авто (типово для теми)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (лише «Відтворити»)';

  @override
  String get actionButtonsOnScreenAll => 'Усі (горизонтальне прокручування)';

  @override
  String get detailMetadata => 'Рядок метаданих';

  @override
  String get detailMetadataDescription =>
      'Виберіть, які метадані показувати на екрані деталей, і змініть їхній порядок';

  @override
  String get detailMetadataSectionDescription =>
      'Вмикайте або вимикайте елементи метаданих і змінюйте їхній порядок на екрані подробиць. Кожен тип пристроїв має власний список.';

  @override
  String get detailMetadataYear => 'Рік виходу';

  @override
  String get detailMetadataParentalRating => 'Віковий рейтинг';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Тривалість і сезони';

  @override
  String get detailMetadataStatus => 'Статус серії';

  @override
  String get detailMetadataStatusSubtitle =>
      'Показує статус серіалу: триває, завершився чи повертається';

  @override
  String get detailMetadataGenres => 'Жанри';

  @override
  String get detailMetadataSeerrAvailability => 'Доступність у Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Показує статус запиту та доступності медіа з Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Майбутні епізоди';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Використовує Sonarr і TMDB, щоб показувати дати майбутніх прем\'єр';

  @override
  String get detailSections => 'Розділи';

  @override
  String get detailSectionsDescription =>
      'Виберіть, які блоки показувати на екрані деталей';

  @override
  String get detailSectionsScreenDescription =>
      'Показано лише розділи, які підтримує поточний стиль екрана деталей. Якщо приховати розділ, він зникне в усіх стилях, що його підтримують.';

  @override
  String get detailSectionGroupHeader => 'Заголовок';

  @override
  String get detailSectionGroupSections => 'Розділи';

  @override
  String get detailSectionGroupPerson => 'Сторінки людей';

  @override
  String get detailSectionGroupCollection => 'Сторінки колекцій';

  @override
  String get detailSectionGroupOther => 'інше';

  @override
  String get detailSectionLogo => 'логотип';

  @override
  String get detailSectionLogoSubtitle =>
      'Якщо вимкнено, назва відображається текстом';

  @override
  String get detailSectionTagline => 'Слоган';

  @override
  String get detailSectionPoster => 'Плакат';

  @override
  String get detailSectionVersionBadge => 'Значок версії';

  @override
  String get detailSectionUpNext => 'Далі';

  @override
  String get detailSectionLyrics => 'Текст';

  @override
  String get detailSectionCast => 'Транслювати';

  @override
  String get detailSectionCastSubtitle => 'Також на сторінках колекцій';

  @override
  String get detailSectionCrew => 'Режисери та сценаристи';

  @override
  String get detailSectionStudios => 'Студії';

  @override
  String get detailSectionChapters => 'Розділи';

  @override
  String get detailSectionExtras => 'Додаткові матеріали';

  @override
  String get detailSectionCollections => 'Колекції';

  @override
  String get detailSectionMoreLikeThis => 'Більше подібного';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Також схожі альбоми та виконавці';

  @override
  String get detailSectionMoreEpisodes => 'Інші епізоди';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'На сторінках епізодів';

  @override
  String get detailSectionMediaInfo => 'Інформація про медіа';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Файл, потоки та перевірка прямого відтворення';

  @override
  String get detailSectionSeerrGenresTags => 'Жанри й теги';

  @override
  String get detailSectionSeerrStats => 'Статистика';

  @override
  String get detailSectionSeerrStreaming => 'Стримінгові сервіси';

  @override
  String get seerrStreamingOn => 'Доступно на';

  @override
  String get detailSectionSeerrRecommendations => 'Рекомендації';

  @override
  String get detailSectionSeerrSimilar => 'Схожі фільми та серіали';

  @override
  String get detailSectionSeerrCollection => 'Банер колекції';

  @override
  String get detailSectionSeerrPersonAppearances => 'Фільмографія';

  @override
  String get detailSectionSeerrPersonCrew => 'У знімальній групі';

  @override
  String get detailSectionPersonPagesSubtitle => 'На сторінках людей';

  @override
  String get detailSectionBiography => 'біографія';

  @override
  String get detailSectionBirthplace => 'Місце народження';

  @override
  String get detailSectionPersonLinks => 'Посилання';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB та соцмережі';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Показується на сторінках, які стиль Minimalist передає стилю Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Гостьові появи';

  @override
  String get detailSectionMusicVideos => 'Музичні відео';

  @override
  String get detailSectionPlaylistOrder => 'Порядок плейліста';

  @override
  String get detailSectionBookGenres => 'Жанри книги';

  @override
  String get detailSectionPhotoExif => 'Відомості про фото';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Наступний: $date (С$season:Е$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Сьогодні';

  @override
  String get upcomingEpisodeTomorrow => 'Завтра';

  @override
  String get radarrCalendarRow => 'Очікувані фільми (Radarr)';

  @override
  String get sonarrCalendarRow => 'Очікувані серіали (Sonarr)';

  @override
  String get mergedCalendarRow => 'Майбутні прем\'єри';

  @override
  String get arrCalendarsRowSubtitle => 'Календарі Radarr та Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Календар Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Календар Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Через $days дня',
      many: 'Через $days днів',
      few: 'Через $days дні',
      one: 'Через $days день',
      zero: 'Сьогодні',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'У кіно';

  @override
  String get calendarReleaseDigital => 'Цифровий реліз';

  @override
  String get calendarReleasePhysical => 'Фізичний реліз';

  @override
  String get upcomingCalendars => 'Календарі прем\'єр';

  @override
  String get upcomingCalendarsDescription =>
      'Виберіть, що показувати в рядках Radarr і Sonarr.';

  @override
  String get radarrCalendarShowCinema =>
      'Показувати майбутні релізи в кінотеатрах';

  @override
  String get radarrCalendarShowDigital => 'Показувати майбутні цифрові релізи';

  @override
  String get radarrCalendarShowPhysical =>
      'Показувати майбутні релізи на фізичних носіях';

  @override
  String get calendarShowReleaseDate =>
      'Показувати дату виходу на екрані «Головна»';

  @override
  String get radarrCalendarHideDownloaded =>
      'Приховувати фільми, які вже є на сервері';

  @override
  String get sonarrCalendarShowEpisodeInfo =>
      'Показувати інформацію про епізод';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Приховувати епізоди, які вже є на сервері';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Об\'єднати календарі Sonarr і Radarr';

  @override
  String get moveUp => 'Рух вгору';

  @override
  String get moveDown => 'Рух вниз';

  @override
  String get buttonOrderHint =>
      'Використовуйте стрілки, щоб змінити порядок. На пульті кнопки вліво та вправо переміщують вибрану кнопку. Вимкнена кнопка переміщується в кінець списку.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Показується лише під час спільного перегляду';

  @override
  String get orientationLock => 'Блокування орієнтації';

  @override
  String get fullscreen => 'На весь екран';

  @override
  String get audioBehavior => 'Аудіо поведінка';

  @override
  String get downmixToStereo => 'Зведення до стерео';

  @override
  String get defaultAudioLanguage => 'Мова аудіо за замовчуванням';

  @override
  String get fallbackAudioLanguage => 'Резервна мова аудіо';

  @override
  String get preferDefaultAudioTrack =>
      'Віддавати перевагу типовій аудіодоріжці';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Вибирати доріжку, позначену у файлі за замовчуванням, ще до підбору за мовою.';

  @override
  String get preferAudioDescription => 'Віддавати перевагу доріжкам аудіоопису';

  @override
  String get preferAudioDescriptionDescription =>
      'Віддавати перевагу доріжкам аудіоопису замість звичайних доріжок.';

  @override
  String get autoServerDefault => 'Автоматично (за умовчанням для сервера)';

  @override
  String get english => 'англійська';

  @override
  String get spanish => 'Іспанська';

  @override
  String get french => 'французька';

  @override
  String get german => 'Німецький';

  @override
  String get italian => 'італійська';

  @override
  String get portuguese => 'португальська';

  @override
  String get japanese => 'Японський';

  @override
  String get korean => 'корейська';

  @override
  String get chinese => 'китайський';

  @override
  String get russian => 'російська';

  @override
  String get arabic => 'арабська';

  @override
  String get hindi => 'Хінді';

  @override
  String get dutch => 'голландська';

  @override
  String get swedish => 'шведська';

  @override
  String get norwegian => 'норвезька';

  @override
  String get danish => 'датська';

  @override
  String get finnish => 'фінська';

  @override
  String get polish => 'польський';

  @override
  String get ac3Passthrough => 'Прохід AC3';

  @override
  String get dtsPassthrough => 'Передача DTS';

  @override
  String get trueHdSupport => 'Підтримка TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio тільки до AVR; вимагає підтримки приймача та вихідної доріжки DTS';

  @override
  String get settingsAudioFallbackCodec => 'Резервний аудіокодек';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Виберіть цільовий формат для транскодування багатоканального звуку, коли вихідний потік не можна відтворити напряму або передати без обробки.';

  @override
  String get transcodeAudioCodecs => 'Аудіокодеки для транскодування';

  @override
  String get transcodeAudioCodecsDescription =>
      'Сервер конвертує аудіо в цих форматах, а не передає його без змін.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Автовизначення\n(рекомендовано)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(типово)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(лише стерео)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(ефективний)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(без втрат)';

  @override
  String get settingsMaxAudioChannels => 'Максимум аудіоканалів';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Налаштуйте максимальну кількість каналів вашої аудіосистеми. Багатоканальні потоки, що перевищують цей ліміт, буде змікшовано або транскодовано.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Автовизначення\n(типово для обладнання)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 моно';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 стерео';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 об\'ємний';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 квадрофонія';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 об\'ємний';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 об\'ємний';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 об\'ємний';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 об\'ємний';

  @override
  String get settingsAudioPassthroughAdvanced => 'Пряма передача (додатково)';

  @override
  String get settingsAudioCodecPassthrough => 'Пряма передача кодеків';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Вмикайте лише формати, які підтримує ваш AVR або HDMI-приймач.';

  @override
  String get settingsAudioEac3Passthrough => 'Пряма передача EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Пряма передача DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'Пряма передача DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'Пряма передача';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Як стиснутий об\'ємний звук передається на ваш телевізор або ресивер.';

  @override
  String get settingsAudioDelayDecoded => 'Затримка аудіо (декодування)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Застосовується до всіх відео, коли цей пристрій декодує аудіо. Від\'ємне значення відтворює звук раніше.';

  @override
  String get settingsAudioDelayPassthrough =>
      'Затримка аудіо (наскрізна передача)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Застосовується до всіх відео під час наскрізної передачі аудіо на телевізор або ресивер. Від\'ємне значення відтворює звук раніше.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Вимкнено (завжди декодувати на цьому пристрої)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Авто (за визначеною підтримкою пристрою)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Вручну (виберіть формати нижче)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Ваш пристрій Apple самостійно визначає, яке аудіо надходить на ресивер без змін. DTS і TrueHD завжди спочатку декодуються на пристрої.';

  @override
  String get settingsAudioPassthroughOutput => 'Виведення наскрізної передачі';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Хто пакує бітові потоки для передавання через HDMI. Спробуйте пакувальник застосунку, якщо наскрізна передача на цьому пристрої працює без звуку або зі збоями.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Автоматично, системний пакувальник (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Пакувальник застосунку (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Застосунок (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Пакувальник застосунку лише для TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Застосунок (лише TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Працює з більшістю телевізорів і ресиверів. Почніть із цього варіанта.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Спробуйте, якщо з варіантом «Автоматично» наскрізна передача працює без звуку або зі збоями.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Спробуйте, якщо з варіантом «Автоматично» TrueHD відтворюється без Atmos, а інші формати не запускаються з пакувальником застосунку.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Декодувати беззвучну наскрізну передачу';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Якщо аудіовихід не може відтворити доріжку з наскрізною передачею та звуку немає, декодувати її на цьому пристрої.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Зводити весь декодований звук до двох каналів.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Наскрізна передача E-AC-3, включно з Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Наскрізна передача DTS-HD, включно з DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Наскрізна передача TrueHD, включно з Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'Пряма передача TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'Виявлені аудіоможливості';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Знімок можливостей середовища ще недоступний.';

  @override
  String get settingsAudioRouteLabel => 'Маршрут';

  @override
  String get settingsAudioDecodeLabel => 'Декодування';

  @override
  String get settingsAudioPassthroughLabel => 'Пряма передача';

  @override
  String get settingsAudioHdRoute => 'Маршрут HD-аудіо';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Динамік';

  @override
  String get settingsAudioRouteHeadphones => 'Навушники';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count кан. PCM';
  }

  @override
  String get nightMode => 'Нічний режим';

  @override
  String get compressDynamicRange => 'Стиснути динамічний діапазон';

  @override
  String get advancedMpv => 'Розширений mpv';

  @override
  String get enableCustomMpvConf => 'Увімкнути Custom mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Застосуйте вказаний користувачем mpv.conf перед початком відтворення';

  @override
  String get unsafeAdvancedMpvOptions => 'Небезпечні додаткові параметри mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Дозволити ширший набір параметрів mpv. Може порушити поведінку відтворення.';

  @override
  String get hardwareDecoding => 'Апаратне декодування';

  @override
  String get hardwareDecodingSubtitle =>
      'Може покращити продуктивність, але може викликати проблеми з відтворенням на деяких пристроях.';

  @override
  String get nextUpAndQueuing => 'Далі та в черзі';

  @override
  String get nextUpDisplay => 'Наступний дисплей';

  @override
  String get extended => 'Розширений';

  @override
  String get minimal => 'Мінімальний';

  @override
  String get nextUpTimeout => 'Час очікування наступного';

  @override
  String secondsValue(int value) {
    return '$value с';
  }

  @override
  String get mediaQueuing => 'Черга носіїв';

  @override
  String get autoQueueNextEpisodes =>
      'Автоматичне чергування наступних епізодів';

  @override
  String get stillWatchingPrompt => 'Все ще дивлюся підказку';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Після $episodes епізодів / $hours год';
  }

  @override
  String get resumeAndSkip => 'Відновити та пропустити';

  @override
  String get resumeRewind => 'Відновити перемотування';

  @override
  String get unpauseRewind => 'Відновити перемотування назад';

  @override
  String get fiveSeconds => '5 секунд';

  @override
  String get tenSeconds => '10 секунд';

  @override
  String get fifteenSeconds => '15 секунд';

  @override
  String get thirtySeconds => '30 секунд';

  @override
  String get skipBackLength => 'Пропустити довжину назад';

  @override
  String get skipForwardLength => 'Пропустити довжину вперед';

  @override
  String get customMpvConfPath => 'Користувацький шлях mpv.conf';

  @override
  String get notSetMpvConf =>
      'Не встановлено. Moonfin спробує стандартний mpv.conf у папках app/data.';

  @override
  String get selectMpvConf => 'Виберіть mpv.conf';

  @override
  String get pathToMpvConf => '/шлях/до/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Параметри стилю (розмір, колір, зсув) застосовуються до текстових субтитрів (SRT, VTT, TTML). Субтитри ASS/SSA використовують власний вбудований стиль, якщо не вимкнено «ASS/SSA Direct Play». Растрові субтитри (PGS, DVB, VobSub) не можна змінювати.';

  @override
  String get defaultSubtitleLanguage => 'Мова субтитрів за замовчуванням';

  @override
  String get subtitleDownloadLanguages => 'Мови завантаження субтитрів';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Мови для пошуку під час завантаження субтитрів (до 5). У режимі «Авто» пошук виконується однією мовою — за вашою типовою мовою субтитрів або мовою відео.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Бажана додаткова мова субтитрів';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Показувати другу доріжку субтитрів одночасно. У меню субтитрів спершу потрібно буде вибрати основну або додаткову доріжку';

  @override
  String get defaultToNoSubtitles => 'За замовчуванням субтитрів немає';

  @override
  String get turnOffSubtitlesByDefault => 'Вимкніть субтитри за замовчуванням';

  @override
  String get subtitleSize => 'Розмір субтитрів';

  @override
  String get primarySubtitleSlot => 'Основна доріжка';

  @override
  String get secondarySubtitleSlot => 'Додаткова доріжка';

  @override
  String get secondarySubtitleTrack => 'Додаткові субтитри';

  @override
  String get secondaryDelayAdjustment =>
      'Коригування затримки додаткової доріжки';

  @override
  String decreaseValue(String setting) {
    return 'Зменшити параметр «$setting»';
  }

  @override
  String increaseValue(String setting) {
    return 'Збільшити параметр «$setting»';
  }

  @override
  String get textFillColor => 'Колір заливки тексту';

  @override
  String get backgroundColor => 'Колір фону';

  @override
  String get textStrokeColor => 'Колір обведення тексту';

  @override
  String get subtitleCustomization => 'Налаштування субтитрів';

  @override
  String get subtitleCustomizationDescription => 'Налаштувати вигляд субтитрів';

  @override
  String get subtitleMode => 'Режим субтитрів';

  @override
  String get subtitleModeFlagged => 'Позначені';

  @override
  String get subtitleModeAlways => 'Завжди';

  @override
  String get subtitleModeForeign => 'Іншомовні';

  @override
  String get subtitleModeForced => 'Примусові';

  @override
  String get subtitleModeFlaggedDescription =>
      'Відтворює доріжки, позначені в метаданих медіафайлу як «default» або «forced».';

  @override
  String get subtitleModeAlwaysDescription =>
      'Автоматично завантажує й показує субтитри щоразу під час запуску відео.';

  @override
  String get subtitleModeForeignDescription =>
      'Автоматично вмикає субтитри, якщо типова аудіодоріжка іншою мовою.';

  @override
  String get subtitleModeForcedDescription =>
      'Завантажує лише субтитри з явною позначкою «forced» у метаданих.';

  @override
  String get subtitleModeNoneDescription =>
      'Повністю вимикає автоматичне завантаження субтитрів.';

  @override
  String get fallbackSubtitleLanguage => 'Резервна мова субтитрів';

  @override
  String get subtitleStream => 'Потік субтитрів';

  @override
  String get subtitlePreviewText =>
      'Швидка бура лисиця перестрибує ледачого пса';

  @override
  String get verticalOffset => 'Вертикальне зміщення';

  @override
  String get pgsDirectPlay => 'Пряме відтворення PGS';

  @override
  String get directPlayPgsSubtitles => 'Пряме відтворення субтитрів PGS';

  @override
  String get assSsaDirectPlay => 'Пряма гра ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles => 'Пряме відтворення субтитрів ASS/SSA';

  @override
  String get white => 'Білий';

  @override
  String get black => 'чорний';

  @override
  String get yellow => 'Жовтий';

  @override
  String get green => 'Зелений';

  @override
  String get cyan => 'Блакитний';

  @override
  String get red => 'Червоний';

  @override
  String get transparent => 'Прозорий';

  @override
  String get semiTransparentBlack => 'Напівпрозорий чорний';

  @override
  String get semiTransparentWhite => 'Напівпрозорий білий';

  @override
  String get lightGray => 'Світло-сірий';

  @override
  String get darkGray => 'Темно-сірий';

  @override
  String get blue => 'Синій';

  @override
  String get magenta => 'Пурпуровий';

  @override
  String get global => 'Глобальний';

  @override
  String get desktop => 'Робочий стіл';

  @override
  String get mobile => 'Мобільний';

  @override
  String get tv => 'телевізор';

  @override
  String loadedProfileSettings(String profile) {
    return 'Завантажено налаштування профілю $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Не вдалося завантажити налаштування профілю $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Локальні налаштування синхронізовано з профілем $profile.';
  }

  @override
  String get syncing => 'Синхронізація...';

  @override
  String resetProfileTitle(String profile) {
    return 'Скинути профіль «$profile»?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Профіль «$profile» буде видалено із сервера, а всі синхронізовані налаштування на цьому пристрої — скинуто до типових значень.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Усі збережені профілі буде видалено із сервера, а всі синхронізовані налаштування на цьому пристрої — скинуто до типових значень.';

  @override
  String profileReset(String profile) {
    return 'Профіль «$profile» скинуто до типових значень.';
  }

  @override
  String get resetRatingsTitle => 'Скинути налаштування оцінок?';

  @override
  String get resetRatingsDescription =>
      'Усі налаштування оцінок буде скинуто до типових значень, зокрема вибрані джерела та порядок їх відображення.';

  @override
  String get ratingsReset => 'Налаштування оцінок скинуто до типових значень.';

  @override
  String failedToResetProfile(String profile) {
    return 'Не вдалося скинути профіль «$profile».';
  }

  @override
  String get profileSyncHidden => 'Синхронізація профілю прихована';

  @override
  String get enablePluginSyncDescription =>
      'Увімкніть синхронізацію плагіна сервера в налаштуваннях плагіна, щоб тут відобразити елементи керування профілем.';

  @override
  String get quality => 'якість';

  @override
  String get defaultDownloadQuality => 'Якість завантаження за умовчанням';

  @override
  String get network => 'Мережа';

  @override
  String get wifiOnlyDownloads => 'Завантаження лише через Wi-Fi';

  @override
  String get tvOfflineDownloads => 'Увімкнути офлайн-завантаження';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Показувати кнопки завантаження на сторінках контенту';

  @override
  String get reportDownloadsActivity => 'Показувати завантаження на сервері';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Дозволити адміністратору сервера бачити ваші транскодовані завантаження на панелі керування';

  @override
  String get onlyDownloadOnWifi =>
      'Завантажуйте лише під час підключення до Wi-Fi';

  @override
  String get storage => 'Зберігання';

  @override
  String get storageUsed => 'Пам\'ять використано';

  @override
  String get manage => 'Керувати';

  @override
  String get calculating => 'Розрахунок...';

  @override
  String get downloadLocation => 'Місце завантаження';

  @override
  String get defaultLabel => 'За замовчуванням';

  @override
  String get sdCard => 'SD-карта';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android дозволяє Moonfin записувати дані лише у власні теки, а знімного накопичувача на цьому пристрої немає. Увімкніть параметр «Зберігати в теку завантажень» вище, щоб інші застосунки мали доступ до завантажень.';

  @override
  String get saveToDownloadsFolder => 'Зберегти в папку \"Завантаження\".';

  @override
  String get downloadsVisibleToOtherApps =>
      'Завантаження/Moonfin — видимі для інших програм';

  @override
  String get dangerZone => 'НЕБЕЗПЕЧНА ЗОНА';

  @override
  String get clearAllDownloads => 'Очистити всі завантаження';

  @override
  String get original => 'Оригінал';

  @override
  String get changeDownloadLocation => 'Змінити місце завантаження';

  @override
  String get changeDownloadLocationDescription =>
      'Нові завантаження будуть збережені у вибраній папці. Існуючі завантаження залишатимуться в поточному місці, і ними можна керувати в налаштуваннях пам’яті.';

  @override
  String get confirm => 'Підтвердити';

  @override
  String get cannotWriteToFolder =>
      'Неможливо записати у вибрану папку. Виберіть інше розташування або надайте дозвіл на зберігання.';

  @override
  String get saveToDownloadsFolderQuestion => 'Зберегти в папку завантажень?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Завантажені мультимедійні файли будуть збережені в розділі Downloads/Moonfin на вашому пристрої. Ці файли будуть видимі для інших програм, наприклад для вашої галереї чи музичного плеєра.\n\nІснуючі завантаження залишаться в поточному місці.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Транскодування: залишок часу недоступний';

  @override
  String get enable => 'Увімкнути';

  @override
  String get clearAllDownloadsWarning =>
      'Це призведе до видалення всіх завантажених медіафайлів, і цю дію неможливо скасувати.';

  @override
  String get clearAll => 'Очистити все';

  @override
  String get navigationStyle => 'Стиль навігації';

  @override
  String get topBar => 'Верхня панель';

  @override
  String get leftSidebar => 'Ліва бічна панель';

  @override
  String get showShuffleButton => 'Показати кнопку перемішування';

  @override
  String get showGenresButton => 'Показати кнопку жанрів';

  @override
  String get showFavoritesButton => 'Показати кнопку «Вибране».';

  @override
  String get showLiveTvButton => 'Показувати кнопку «ТБ наживо»';

  @override
  String get showDownloadsButton => 'Показувати кнопку завантажень';

  @override
  String get showLibrariesInButton =>
      'Показати бібліотеки на панелі інструментів';

  @override
  String get showLibrariesIndividually => 'Показувати медіатеки окремо';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Показувати кожну медіатеку окремою кнопкою на панелі навігації замість меню «Медіатеки»';

  @override
  String get navbarAlwaysExpanded => 'Завжди показувати підписи в навігації';

  @override
  String get showSeerrButton => 'Показувати кнопку Seerr';

  @override
  String get navbarOpacity => 'Непрозорість навігаційної панелі';

  @override
  String get navbarColor => 'Колір панелі навігації';

  @override
  String get mediaBarOverlayColor => 'Колір накладання';

  @override
  String get mediaBarOverlayOpacity => 'Непрозорість накладання';

  @override
  String get gray => 'Сірий';

  @override
  String get darkBlue => 'Темно-синій';

  @override
  String get purple => 'Фіолетовий';

  @override
  String get teal => 'Чирок';

  @override
  String get navy => 'флот';

  @override
  String get charcoal => 'Деревне вугілля';

  @override
  String get brown => 'Коричневий';

  @override
  String get darkRed => 'Темно-червоний';

  @override
  String get darkGreen => 'Темно-зелений';

  @override
  String get slate => 'Шифер';

  @override
  String get indigo => 'Індиго';

  @override
  String get libraryDisplay => 'Дисплей бібліотеки';

  @override
  String get posterLabel => 'Плакат';

  @override
  String get thumbnailLabel => 'Мініатюра';

  @override
  String get bannerLabel => 'банер';

  @override
  String get overridePerLibrarySettings =>
      'Перевизначити налаштування окремої бібліотеки';

  @override
  String get applyImageTypeToAllLibraries =>
      'Застосувати тип зображення до всіх бібліотек';

  @override
  String get multiServerLibraries => 'Багатосерверні бібліотеки';

  @override
  String get showLibrariesFromAllServers =>
      'Показати бібліотеки з усіх підключених серверів';

  @override
  String get mergeLibrariesByType => 'Об\'єднати медіатеки фільмів і серіалів';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Якщо ввімкнено медіатеки з кількох серверів, для всіх серверів показується одна медіатека «Фільми» та одна — «Серіали». Якщо контент є на кількох серверах, він відображається лише один раз.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На $count серверах',
      many: 'На $count серверах',
      few: 'На $count серверах',
      one: 'На $count сервері',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Не змінено на: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Нещодавно додане та нові релізи';

  @override
  String get hideWatchedInRecentRows => 'Приховувати переглянуте';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Приховувати переглянутий контент у рядках «Нещодавно додане» та «Нещодавно випущене» на головній сторінці.';

  @override
  String get mergeRecentRowsByType => 'Об\'єднувати нещодавні ряди за типом';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Об\'єднувати окремі медіатеки одного типу в рядках «Нещодавно додане» та «Нещодавні релізи» на головній сторінці.';

  @override
  String get libraryView => 'Вигляд медіатеки';

  @override
  String get libraryStyle => 'Стиль медіатеки відео';

  @override
  String get libraryStyleDescription =>
      '«Класичний» — початковий заголовок із кнопками-піктограмами. «Сучасний» об\'єднує пошук і кнопки сортування, групування та фільтрації з підписами в одну панель. «Закріплений» переносить елементи керування та літери на бічну панель.';

  @override
  String get libraryStyleDescriptionPhone =>
      '«Класичний» — початковий заголовок із кнопками-піктограмами. «Сучасний» додає під пошуком підписані кнопки сортування, групування та фільтрації. «Закріплений» розміщує елементи керування на панелі внизу екрана.';

  @override
  String get libraryStyleClassic => 'Класичний';

  @override
  String get libraryStyleModern => 'Сучасний';

  @override
  String get libraryStyleDocked => 'Закріплена';

  @override
  String get bookLibraryStyle => 'Стиль книжкової медіатеки';

  @override
  String get bookLibraryStyleDescription =>
      '«Класичний» — оригінальні полиці під рекомендованим виданням. «Читальня» на початку показує великі картки з тим, що ви читаєте. «Книгарня» відображає всю медіатеку сіткою.';

  @override
  String get bookLibraryStyleClassic => 'Класичний';

  @override
  String get bookLibraryStyleReadingRoom => 'Читальня';

  @override
  String get bookLibraryStyleBookstore => 'Книгарня';

  @override
  String get musicLibraryStyle => 'Стиль музичної медіатеки';

  @override
  String get musicLibraryStyleDescription =>
      '«Класичний» — оригінальні рядки під карткою «Повернутися до прослуховування». «Швидкий доступ» починається із сітки ваших нещодавніх альбомів і плейлістів. «Імерсивний» відкривається альбомом, який ви зараз слухаєте.';

  @override
  String get musicLibraryStyleClassic => 'Класичний';

  @override
  String get musicLibraryStyleQuickAccess => 'Швидкий доступ';

  @override
  String get musicLibraryStyleImmersive => 'Імерсивний';

  @override
  String get jumpBackIn => 'Повернутися до прослуховування';

  @override
  String get yourPlaylists => 'Ваші плейлісти';

  @override
  String get fromThisAlbum => 'З цього альбому';

  @override
  String get searchMusic => 'Пошук музики';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count серії',
      many: '$count серій',
      few: '$count серії',
      one: '$count серія',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return 'У процесі: $count';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переглянути всі назви ($count)',
      many: 'Переглянути всі $count назв',
      few: 'Переглянути всі $count назви',
      one: 'Переглянути всі назви ($count)',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Шукати книги';

  @override
  String get libraryShowLabel => 'Показувати';

  @override
  String get libraryAToZ => 'Від А до Я';

  @override
  String get libraryJumpToLetter => 'Перейти до літери';

  @override
  String get groupItemsIntoCollections => 'Групувати елементи в колекції';

  @override
  String get hideCollectionAssociatedItems =>
      'Приховувати елементи бібліотеки, що входять до колекцій, під час перегляду бібліотек';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Примітка щодо групування бібліотеки';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Щоб скористатися цим налаштуванням, переконайтеся, що параметри «Group movies into collections» та/або «Group shows into collections» увімкнено в налаштуваннях відображення вашої бібліотеки на сервері Jellyfin або Emby.';

  @override
  String get libraryVisibility => 'Видимість бібліотеки';

  @override
  String get libraryVisibilityDescription =>
      'Перемикання видимості домашньої сторінки для кожної бібліотеки. Перезапустіть Moonfin, щоб зміни набули чинності.';

  @override
  String get showInNavigation => 'Показати в навігації';

  @override
  String get showInLatestMedia => 'Показати в останніх ЗМІ';

  @override
  String get libraryOrder => 'Порядок медіатек';

  @override
  String get libraryOrderSubtitle => 'Виберіть порядок медіатек';

  @override
  String get libraryOrderDescription =>
      'Ваші медіатеки відображаються в цьому порядку в розділі «Мої медіа», у рядках «Нещодавно додане» та на панелі навігації. Порядок зберігається у вашому обліковому записі на сервері, тож інші застосунки, у які ви ввійшли, також його використовують.';

  @override
  String get libraryOrderTvHint =>
      'Натискайте «Вліво» або «Вправо», щоб перемістити виділену медіатеку.';

  @override
  String get libraryOrderSaveFailed => 'Не вдалося зберегти порядок медіатек';

  @override
  String get sourceLibraries => 'Бібліотеки вихідних кодів';

  @override
  String get sourceCollections => 'Колекції джерел';

  @override
  String get excludedGenres => 'Виключені жанри';

  @override
  String get selectAll => 'Виберіть усі';

  @override
  String itemsSelected(int count) {
    return 'Вибрано: $count';
  }

  @override
  String get mediaBar => 'Панель медіа';

  @override
  String get mediaSources => 'Джерела ЗМІ';

  @override
  String get behavior => 'Поведінка';

  @override
  String get seconds => 'секунд';

  @override
  String get mediaBarMode => 'Стиль панелі медіа';

  @override
  String get mediaBarModeDescription =>
      'Виберіть Moonfin, MakD або вимкніть медіа-панель';

  @override
  String get peekHomeRows => 'Показувати край рядків Головної';

  @override
  String get peekHomeRowsDescription =>
      'Показувати верхню половину першого рядка внизу медіапанелі';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'МакД';

  @override
  String get mediaBarModeOff => 'Вимкнено';

  @override
  String get mediaBarModeBookshelf => 'Книжкова полиця';

  @override
  String get mediaBarModeGallery => 'Галерея';

  @override
  String get mediaBarModeBanner => 'банер';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Увімкнути мультимедійну панель';

  @override
  String get showFeaturedContentSlideshow =>
      'Показати слайд-шоу рекомендованого вмісту на головній сторінці';

  @override
  String get contentType => 'Тип вмісту';

  @override
  String get mediaBarSourceType => 'Джерело';

  @override
  String get mediaBarSourceRandom => 'Випадкове';

  @override
  String get mediaBarSortOrder => 'Порядок сортування';

  @override
  String get mediaBarSortOrderDescription =>
      'Порядок показу вибраних слайдів медіапанелі';

  @override
  String get mediaBarSortDefault => 'Типовий порядок джерела';

  @override
  String get mediaBarSortRandom => 'Випадкове';

  @override
  String get mediaBarSortDateAddedNewest => 'Дата додавання (спочатку нові)';

  @override
  String get mediaBarSortDateAddedOldest => 'Дата додавання (спочатку старі)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Дата виходу (спочатку новіші)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Дата виходу (спочатку старіші)';

  @override
  String get mediaBarNewReleaseBanner => 'Банер нового релізу';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Скільки часу після виходу епізод вважається новинкою.';

  @override
  String get mediaBarNewSeries => 'Новий серіал';

  @override
  String get mediaBarNewSeason => 'Новий сезон';

  @override
  String get mediaBarNewEpisode => 'Новий епізод';

  @override
  String get mediaBarNewEpisodes => 'Нові епізоди';

  @override
  String get mediaBarNewMovie => 'Новий фільм';

  @override
  String get mediaBarNewReleasesSection => 'Нові релізи';

  @override
  String get mediaBarSourceNewReleasesAll => 'Нові релізи';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Позначати нові серіали, сезони, епізоди та фільми.';

  @override
  String get mediaBarNewReleaseKinds => 'Позначки';

  @override
  String get mediaBarNewEpisodeDays => 'Період новизни епізоду';

  @override
  String get mediaBarNewMovieDays => 'Період новизни фільму';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Як довго фільм вважається новим після виходу. Кінотеатральні фільми часто потрапляють на сервери через певний час після прем\'єри, тому варто задати довший період, ніж для епізодів.';

  @override
  String get mediaBarNewMovieDetail => 'Показувати слоган';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Показувати слоган фільму під позначкою «Новий фільм». Якщо слогана немає, відображатиметься лише сама позначка.';

  @override
  String get mediaBarFollowedFirst => 'Спочатку відстежувані серіали';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Серіали, які ви почали дивитися або позначили як улюблені, відображаються першими.';

  @override
  String get moviesAndTvShows => 'Фільми та телешоу';

  @override
  String get moviesOnly => 'Тільки фільми';

  @override
  String get tvShowsOnly => 'Тільки телешоу';

  @override
  String get itemCount => 'Кількість предметів';

  @override
  String get noneSelected => 'Не вибрано';

  @override
  String get noneExcluded => 'Нічого не виключено';

  @override
  String get autoAdvance => 'Автоматичний аванс';

  @override
  String get autoAdvanceSlides => 'Автоматичний перехід до наступного слайда';

  @override
  String get autoAdvanceInterval => 'Інтервал автоматичного просування';

  @override
  String get trailerPreview => 'Попередній перегляд трейлера';

  @override
  String get autoPlayTrailers =>
      'Автоматичне відтворення трейлерів на медіа-панелі через 3 секунди';

  @override
  String get trailerAudio => 'Звук трейлера';

  @override
  String get enableTrailerAudio => 'Увімкнути звук для трейлерів у медіапанелі';

  @override
  String get trailerVolume => 'Гучність трейлерів';

  @override
  String get trailerVolumeDescription => 'Гучність трейлерів на медіапанелі';

  @override
  String get trailerCaptions => 'Субтитри для трейлерів';

  @override
  String get trailerCaptionsDescription =>
      'Показувати субтитри для трейлерів на YouTube';

  @override
  String get episodePreview => 'Попередній перегляд епізоду';

  @override
  String get mediaPreview => 'Попередній перегляд медіа';

  @override
  String get episodePreviewDescription =>
      'Відтворюйте 30-секундний вбудований попередній перегляд карток у фокусі, наведених курсором або натиснутих упродовж тривалого часу';

  @override
  String get mediaPreviewDescription =>
      'Відтворюйте 30-секундний вбудований попередній перегляд карток у фокусі, наведених курсором або натиснутих упродовж тривалого часу';

  @override
  String get previewAudio => 'Попередній перегляд аудіо';

  @override
  String get enablePreviewAudio =>
      'Увімкніть аудіо для попереднього перегляду трейлерів і епізодів';

  @override
  String get previewVolume => 'Гучність попереднього перегляду';

  @override
  String get previewVolumeDescription =>
      'Наскільки гучно відтворюється попередній перегляд на картках';

  @override
  String get latestMedia => 'Останні ЗМІ';

  @override
  String get recentlyReleased => 'Нещодавно випущений';

  @override
  String get recentlyReleasedSeriesType =>
      'Сортування нещодавно випущених серіалів';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Сортувати рядки «Нещодавно випущені серіали» на Головній за датою виходу серіалу, останнього сезону чи останнього епізоду';

  @override
  String get myMedia => 'Мої медіа';

  @override
  String get myMediaSmall => 'Мої медіа (малі)';

  @override
  String get continueWatching => 'Продовжити перегляд';

  @override
  String get resumeAudio => 'Відновити аудіо';

  @override
  String get resumeBooks => 'Резюме Книги';

  @override
  String get activeRecordings => 'Активні записи';

  @override
  String get playlists => 'Списки відтворення';

  @override
  String get liveTV => 'Пряме телебачення';

  @override
  String get favoriteChannels => 'Улюблені канали';

  @override
  String get resetToDefaults => 'Відновити налаштування за замовчуванням';

  @override
  String get homeRowPosterSize => 'Розмір плаката домашнього ряду';

  @override
  String get configureImageTypeForEachRow =>
      'Налаштуйте тип зображення для кожного ввімкненого домашнього рядка';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Об’єднати «Продовжити перегляд» і «Далі».';

  @override
  String get combineBothRows => 'Об’єднайте обидва ряди в одну домашню секцію';

  @override
  String get continueWatchingDefaultAction => 'Дія за замовчуванням';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Дія під час вибору елемента в «Продовжити перегляд» або «Далі до перегляду»';

  @override
  String get goToDetailsScreen => 'Перейти до деталей';

  @override
  String get playImmediately => 'Відтворити одразу';

  @override
  String get nextUpMaxDays => 'Максимум днів у «Далі до перегляду»';

  @override
  String get nextUpMaxDaysDescription =>
      'Як довго серіал залишається в розділі «Далі до перегляду» після останнього перегляду';

  @override
  String daysValue(int days) {
    return '$days днів';
  }

  @override
  String get fullScreenRows => 'Розгорнуті рядки головної';

  @override
  String get fullScreenRowsDescription =>
      'Обмежити головну до 1 рядка на екран';

  @override
  String get homeRowsPadding => 'Відступи рядків';

  @override
  String get homeRowsPaddingDescription =>
      'Налаштуйте відступи між рядками на головній сторінці';

  @override
  String get homeRowsPaddingClassic => 'Відступи класичних рядків';

  @override
  String get homeRowsPaddingModern => 'Відступи сучасних рядків';

  @override
  String get homeRowsGenresAndStudios => 'Жанри та студії';

  @override
  String get homeRowsExternalLists => 'Зовнішні списки';

  @override
  String get homeRowsStreamingServices => 'Стримінгові сервіси';

  @override
  String get perRowSettings => 'Параметри для кожного рядка';

  @override
  String get autoLogin => 'Автоматичний вхід';

  @override
  String get lastUser => 'Останній користувач';

  @override
  String get currentUser => 'Поточний користувач';

  @override
  String get alwaysAuthenticate => 'Завжди автентифікувати';

  @override
  String get requirePasswordWithToken =>
      'Вимагати пароль навіть із збереженим маркером';

  @override
  String get confirmExit => 'Підтвердити вихід';

  @override
  String get showConfirmationBeforeExiting =>
      'Показати підтвердження перед виходом';

  @override
  String get blockContentWithRatings => 'Блокувати вміст із такими рейтингами:';

  @override
  String get noContentRatingsFound =>
      'Рейтинг вмісту на цьому сервері ще не знайдено.';

  @override
  String get couldNotLoadServerRatings =>
      'Не вдалося завантажити рейтинги сервера. Показано лише збережені оцінки.';

  @override
  String get couldNotRefreshRatings =>
      'Не вдалося оновити оцінки з сервера. Показ збережених оцінок.';

  @override
  String get enablePinCode => 'Увімкнути PIN-код';

  @override
  String get pinSynced => 'PIN синхронізовано';

  @override
  String get pinResetFailed =>
      'Не вдалося скинути PIN-код на сервері. Якщо його досі встановлено, попросіть адміністратора сервера видалити його.';

  @override
  String get requirePinToAccess =>
      'Вимагати PIN-код для доступу до облікового запису';

  @override
  String get changePin => 'Змінити PIN-код';

  @override
  String get setNewPinCode => 'Встановіть новий PIN-код';

  @override
  String get removePin => 'Видалити PIN-код';

  @override
  String get removePinProtection => 'Зняти захист PIN-кодом';

  @override
  String get screensaver => 'Заставка';

  @override
  String get inAppScreensaver => 'Внутрішня заставка';

  @override
  String get enableBuiltInScreensaver => 'Увімкніть вбудовану заставку';

  @override
  String get mode => 'Режим';

  @override
  String get libraryArt => 'Бібліотечне мистецтво';

  @override
  String get logo => 'логотип';

  @override
  String get clock => 'Годинник';

  @override
  String get timeout => 'Час очікування';

  @override
  String minutesShort(int minutes) {
    return '$minutes хв';
  }

  @override
  String get dimmingLevel => 'Рівень затемнення';

  @override
  String get screensaverDuringAudio => 'Показувати під час музики й аудіокниг';

  @override
  String get screensaverDuringAudioDescription =>
      'Дозволити запуск заставки під час відтворення аудіо, щоб обкладинка не залишалася на екрані годинами.';

  @override
  String get sleepAfterIdle => 'Дозволяти режим сну телевізора через';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Закривати Moonfin після вказаного часу без натискань кнопок, щоб запрацювали заставка й таймер сну телевізора. Відтворення на паузі спершу зупиняється, щоб зберегти позицію для продовження.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Після цього часу без натискання кнопок керування екраном повернеться до заставки та режиму сну вашого Apple TV. Moonfin залишиться відкритим, тож ви продовжите саме з того місця, де зупинилися.';

  @override
  String get maxAgeRating => 'Максимальний віковий рейтинг';

  @override
  String get any => 'Будь-який';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Потрібен віковий рейтинг';

  @override
  String get onlyShowRatedContent => 'Показувати лише оцінений вміст';

  @override
  String get displayClockDuringScreensaver =>
      'Відображення годинника під час заставки';

  @override
  String get clockModeStatic => 'Статичний';

  @override
  String get clockModeBouncing => 'Рухомий';

  @override
  String get screensaverGeneralSettings => 'Загальні налаштування';

  @override
  String get screensaverVisualComponents => 'Візуальні компоненти';

  @override
  String get screensaverLibraryContent => 'Вміст медіатеки';

  @override
  String get screensaverBackdrop => 'Задник';

  @override
  String get screensaverBackdropBlack => 'чорний';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Спокій';

  @override
  String get screensaverBackdropNeonPulse => 'Неоновий пульс';

  @override
  String get screensaverBackdropAurora => 'Північне сяйво';

  @override
  String get screensaverAdditionalComponent => 'Додатковий компонент';

  @override
  String get screensaverComponentMoonfinLogo => 'Логотип Moonfin';

  @override
  String get screensaverComponentRunner => 'Бігун';

  @override
  String get screensaverComponentMovement => 'Рух елементів';

  @override
  String get screensaverComponentPosition => 'Розташування елементів';

  @override
  String get screensaverComponentSize => 'Розмір елементів';

  @override
  String get screensaverSourceLibrariesDefault => 'Усі (за замовчуванням)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Критики)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Аудиторія)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Метакритика';

  @override
  String get metacriticUser => 'Metacritic (користувач)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Рейтинг спільноти';

  @override
  String get ratings => 'Рейтинги';

  @override
  String get additionalRatings => 'Додаткові рейтинги';

  @override
  String get mdblistWatchingNow => 'Зараз дивляться на MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return 'Дивляться: $count';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return 'Зараз дивляться: $users · фільмів: $movies · серіалів: $shows';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return 'Дивилися сьогодні: $users · фільмів: $movies · серіалів: $shows';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Показати рейтинги MDBList і TMDB';

  @override
  String get ratingLabels => 'Рейтингові мітки';

  @override
  String get showLabelsNextToIcons =>
      'Показувати мітки поруч із значками оцінок';

  @override
  String get ratingBadges => 'Рейтингові значки';

  @override
  String get showDecorativeBadges =>
      'Показувати декоративні значки за оцінками';

  @override
  String get episodeRatings => 'Рейтинги епізодів';

  @override
  String get showRatingsOnEpisodes => 'Показати оцінки окремих епізодів';

  @override
  String get ratingSources => 'Джерела рейтингу';

  @override
  String get ratingSourcesDescription =>
      'Увімкніть і змініть порядок джерел рейтингів, які відображаються в додатку';

  @override
  String get pluginDetected => 'Плагін виявлено';

  @override
  String get pluginNotDetected => 'Плагін не виявлено';

  @override
  String get pluginNotDetectedDescription =>
      'Плагін сервера наразі не виявлено. Локальні налаштування все ще використовують свої збережені значення або вбудовані параметри за замовчуванням.';

  @override
  String get moonbaseAddress => 'Адреса Moonbase';

  @override
  String get pluginConnected => 'Підключено';

  @override
  String pluginConnectedVersion(String version) {
    return 'Підключено, версія $version';
  }

  @override
  String get pluginSyncOn => 'Синхронізацію ввімкнено';

  @override
  String get pluginSyncOff => 'Синхронізацію вимкнено';

  @override
  String get syncProfileDescription =>
      'Цей пристрій синхронізується з вибраним профілем, доки ви не виберете інший.';

  @override
  String get profileAppliesEverywhere => 'Застосовується всюди';

  @override
  String get profileOverridesGlobal => 'Перевизначає глобальні налаштування';

  @override
  String get profileThisDevice => 'Цей пристрій';

  @override
  String get profileLoad => 'Завантажити';

  @override
  String get profileLoadSubtitle => 'Із сервера на цей пристрій';

  @override
  String get profileSaveSubtitle => 'Із цього пристрою на сервер';

  @override
  String resetNamedProfile(String profile) {
    return 'Скинути профіль «$profile»';
  }

  @override
  String get recentRequests => 'Останні запити';

  @override
  String get recentlyAdded => 'Нещодавно додані';

  @override
  String get trending => 'В тренді';

  @override
  String get popularMovies => 'Популярні фільми';

  @override
  String get movieGenres => 'Жанри кіно';

  @override
  String get upcomingMovies => 'Майбутні фільми';

  @override
  String get studios => 'Студії';

  @override
  String get popularSeries => 'Популярні серіали';

  @override
  String get seriesGenres => 'Жанри серіалу';

  @override
  String get upcomingSeries => 'Майбутня серія';

  @override
  String get networks => 'мережі';

  @override
  String get tags => 'Теги';

  @override
  String get genresAndTags => 'Жанри та теги';

  @override
  String get seerrDiscoveryRows => 'Рядки відкриттів Seerr';

  @override
  String get seerrDiscoverSliders => 'Слайдери огляду Seerr';

  @override
  String get yourWatchlist => 'Ваш список перегляду';

  @override
  String get resetRowsToDefaults => 'Скинути рядки до значень за замовчуванням';

  @override
  String get enableSeerr => 'Увімкнути Seerr';

  @override
  String get showSeerrInNavigation =>
      'Показати Seerr у навігації (потрібен серверний плагін)';

  @override
  String get seerrUnavailable =>
      'Недоступно, оскільки підтримку плагіна сервера Seerr вимкнено.';

  @override
  String get nsfwFilter => 'Фільтр NSFW';

  @override
  String get hideAdultContent => 'Приховати вміст для дорослих у результатах';

  @override
  String get showMissingCollectionItems =>
      'Показувати відсутні елементи колекції';

  @override
  String get showMissingCollectionItemsDesc =>
      'Показувати відсутні елементи на сторінках колекцій';

  @override
  String get showSeerrAvailabilityBadges =>
      'Показувати значки доступності Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Показувати статус Seerr на постерах і сезонах у всьому застосунку';

  @override
  String get seerrBadgeStyle => 'Стиль значка';

  @override
  String get seerrBadgeStyleDescription =>
      '«Значок» додає крапку Seerr у куток. «Банер» показує статус уздовж верхнього краю постера.';

  @override
  String get seerrBadgeStyleBadge => 'Значок';

  @override
  String get seerrNotificationsSection => 'Сповіщення';

  @override
  String get seerrNotifyNewRequestsTitle => 'Сповіщення про нові запити';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Повідомляти мене, коли хтось надсилає запит';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Оновлення запитів';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Схвалено, відхилено та додано до вашої бібліотеки';

  @override
  String get seerrNotifyIssuesTitle => 'Оновлення проблем';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Нові проблеми, відповіді та розв\'язання';

  @override
  String get seerrNotifyNewMediaTitle => 'Додано новий контент';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Усе нове, що додається до медіатеки сервера';

  @override
  String get seerrTestNotification => 'Надіслати тестове сповіщення';

  @override
  String get seerrTestNotificationDesc =>
      'Перевірити доставлення push-сповіщень у застосунку та фоновому режимі';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString пристрою',
      many: '$countString пристроїв',
      few: '$countString пристрої',
      one: '$countString пристрій',
    );
    return 'Надіслано на $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Сповіщення в застосунку надіслано. Push-сповіщення на сервері вимкнено.';

  @override
  String get seerrTestNotificationFailed =>
      'Не вдалося надіслати тестове сповіщення';

  @override
  String get seerrPushServerStatus => 'Push-сповіщення сервера';

  @override
  String get seerrPushDeviceStatus => 'Push-сповіщення пристрою';

  @override
  String get seerrPushDeviceRegistered => 'Зареєстровано';

  @override
  String get seerrPushDeviceNotRegistered => 'Не зареєстровано';

  @override
  String get notificationsTitle => 'Сповіщення';

  @override
  String get notificationsSettingsSubtitle =>
      'Сповіщення від сервера, тихі години та історія';

  @override
  String get notificationsSeerrLink =>
      'Виберіть, які сповіщення про запити, проблеми та медіатеку отримувати';

  @override
  String get notificationsLibrarySection => 'Медіатека';

  @override
  String get notificationsNewEpisodes => 'Нові епізоди';

  @override
  String get notificationsNewEpisodesDescription =>
      'Про фільми сповіщення надходять завжди. Серіали, які ви дивитеся, — це ті, що ви додали до «Улюбленого» або вже почали.';

  @override
  String get notificationsNewEpisodesAll => 'Усі серіали';

  @override
  String get notificationsNewEpisodesWatching => 'Лише серіали, які я дивлюся';

  @override
  String get notificationsRecordings => 'Записи';

  @override
  String get notificationsRecordingsSubtitle =>
      'Коли запланований запис завершується або виникає помилка';

  @override
  String get notificationsOtherSection => 'інше';

  @override
  String get quietHours => 'Тихі години';

  @override
  String get quietHoursSubtitle =>
      'Відкладати сповіщення на телефоні й надсилати одне зведення після їх завершення';

  @override
  String get quietHoursStart => 'Початок';

  @override
  String get quietHoursEnd => 'Завершення';

  @override
  String get notificationHistory => 'Історія сповіщень';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString непрочитаного',
      many: '$countString непрочитаних',
      few: '$countString непрочитані',
      one: '$countString непрочитане',
      zero: 'Немає непрочитаних',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Сповіщень поки немає';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString пристрою',
      many: '$countString пристроїв',
      few: '$countString пристрої',
      one: '$countString пристрій',
    );
    return 'Надіслано на $_temp0.';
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
      other: '$countString пристрою більше не зареєстровано, і їх видалено.',
      many: '$countString пристроїв більше не зареєстровано, і їх видалено.',
      few: '$countString пристрої більше не зареєстровані, і їх видалено.',
      one: '$countString пристрій більше не зареєстрований, і його видалено.',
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
      other: 'Не вдалося зв\'язатися з $countString пристроями.',
      many: 'Не вдалося зв\'язатися з $countString пристроями.',
      few: 'Не вдалося зв\'язатися з $countString пристроями.',
      one: 'Не вдалося зв\'язатися з $countString пристроєм.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Сповіщення в застосунку надіслано. Жоден пристрій не зареєстровано для push-сповіщень.';

  @override
  String get notificationChannelGeneral => 'Загальні';

  @override
  String get notificationChannelRequests => 'Нові запити';

  @override
  String get notificationChannelRequestUpdates => 'Оновлення запитів';

  @override
  String get notificationChannelIssues => 'Проблеми';

  @override
  String get notificationChannelNewMedia => 'Новий контент';

  @override
  String get notificationChannelReminders => 'Нагадування';

  @override
  String get notificationChannelMessages => 'Повідомлення від сервера';

  @override
  String get notificationChannelWatchParty => 'Спільні перегляди';

  @override
  String get notificationChannelRecordings => 'Записи';

  @override
  String loggedInAs(String username) {
    return 'Вхід виконано як: $username';
  }

  @override
  String get discoverRows => 'Сторінка огляду Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Увімкніть рядки, які будуть показані на головній сторінці Seerr. Перетягніть, щоб змінити порядок. Власний порядок синхронізується з Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Увімкніть рядки, які будуть показані на головній сторінці Seerr. Перетягніть, щоб змінити порядок. Власний порядок синхронізується з Moonbase.';

  @override
  String get enabled => 'Увімкнено';

  @override
  String get hidden => 'Прихований';

  @override
  String get aboutTitle => 'про';

  @override
  String versionValue(String version) {
    return 'Версія $version';
  }

  @override
  String get openSourceLicenses => 'Ліцензії з відкритим кодом';

  @override
  String get sourceCode => 'Вихідний код';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Перевірте наявність оновлень зараз';

  @override
  String get checksLatestDesktopRelease =>
      'Перевіряє останню версію настільного ПК для цієї платформи';

  @override
  String get youAreUpToDate => 'Ви в курсі подій.';

  @override
  String get couldNotCheckForUpdates =>
      'Зараз не вдалося перевірити наявність оновлень.';

  @override
  String get noCompatibleUpdate =>
      'Для цієї платформи не знайдено сумісного пакета оновлень.';

  @override
  String get updateChecksNotSupported =>
      'Перевірки оновлень не підтримуються на цій платформі.';

  @override
  String get updateNotificationsDisabled =>
      'Сповіщення про оновлення вимкнено.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Зачекайте перед повторною перевіркою.';

  @override
  String get latestUpdateAlreadyShown => 'Останнє оновлення вже показано.';

  @override
  String get updateAvailable => 'Доступне оновлення.';

  @override
  String updateAvailableVersion(String version) {
    return 'Доступне оновлення: v$version';
  }

  @override
  String get updateNotifications => 'Сповіщення про оновлення';

  @override
  String get showWhenUpdatesAvailable => 'Показувати, коли доступні оновлення';

  @override
  String updateAvailableTitle(String version) {
    return 'Доступна v$version';
  }

  @override
  String get readReleaseNotes => 'Прочитайте примітки до випуску';

  @override
  String get downloadingUpdate => 'Завантаження оновлення...';

  @override
  String get updateDownloadFailed =>
      'Не вдалося завантажити оновлення. Спробуйте ще раз.';

  @override
  String get openReleasesPage => 'Відкрийте сторінку випусків';

  @override
  String get navigation => 'Навігація';

  @override
  String get watchedIndicatorsBackdrops => 'Дивилися індикатори, задники';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Колір фокусування, контрольовані індикатори, фони';

  @override
  String get navbarStyleToolbarAppearance =>
      'Стиль навігаційної панелі, кнопки панелі інструментів, зовнішній вигляд';

  @override
  String get featuredContentAppearance =>
      'Рекомендований вміст, зовнішній вигляд';

  @override
  String gbValue(String value) {
    return '$value ГБ';
  }

  @override
  String mbValue(int value) {
    return '$value МБ';
  }

  @override
  String get imageCacheLimit => 'Ліміт кешу зображень';

  @override
  String get clearImageCache => 'Очистити кеш зображень';

  @override
  String get imageCacheCleared => 'Кеш зображень очищено';

  @override
  String get clear => 'Очистити';

  @override
  String get browse => 'переглядати';

  @override
  String get noResults => 'Результатів немає';

  @override
  String get seerrAvailableStatus => 'в наявності';

  @override
  String get seerrRequestedStatus => 'Просив';

  @override
  String get seerrDownloading => 'Завантаження';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Завантаження · $done / $total';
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
    return 'Завантаження · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Імпортування';

  @override
  String get seerrWaitingForImport => 'Завантажено, очікує імпорту';

  @override
  String get seerrDownloadStalled => 'Без прогресу';

  @override
  String get seerrDownloadFailed => 'Помилка завантаження';

  @override
  String get seerrImportBlocked => 'Імпорт заблоковано';

  @override
  String get seerrNotFoundYet => 'Поки не знайдено';

  @override
  String get seerrSearchingIndexers => 'Пошук в індексаторах';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Ще не знайдено · пошук $when';
  }

  @override
  String get seerrNotAvailableYet => 'Ще недоступно';

  @override
  String seerrAvailableOn(String date) {
    return 'Доступно з $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Наступний епізод: $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Знайти інший реліз';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service видалить $release із клієнта завантажень, заблокує цей реліз, щоб не завантажувати його повторно, і розпочне пошук іншого.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Видалено. $service шукає інший реліз.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Не вдалося видалити завантаження';

  @override
  String itemsCount(int count) {
    return '$count елементів';
  }

  @override
  String get seerrSettings => 'Налаштування Seerr';

  @override
  String get requestMore => 'Запит більше';

  @override
  String get requestMore4k => 'Запит на додаткові сезони в 4K';

  @override
  String get request => 'запит';

  @override
  String get request4k => 'Надіслати запит на 4K';

  @override
  String get requested4k => 'Запитано 4K';

  @override
  String get cancelRequest => 'Скасувати запит';

  @override
  String get cancelRequest4k => 'Скасувати запит на 4K';

  @override
  String get playInMoonfin => 'Грайте в Moonfin';

  @override
  String get requestedByLabel => 'Запит від';

  @override
  String requestedByName(String name) {
    return 'Запит від $name';
  }

  @override
  String get manageRequests => 'Керувати запитами';

  @override
  String get watchlist => 'Список перегляду';

  @override
  String get onWatchlist => 'У списку перегляду';

  @override
  String get approve => 'Затвердити';

  @override
  String get declineAction => 'відхилити';

  @override
  String get similar => 'Схожі';

  @override
  String get recommendations => 'Рекомендації';

  @override
  String cancelRequestForTitle(String title) {
    return 'Скасувати запит на «$title»?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Скасувати $count запитів на «$title»?';
  }

  @override
  String get keep => 'Тримайте';

  @override
  String get removeRequest => 'Видалити запит';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Ваш невдалий запит на «$title» буде видалено. Ви зможете надіслати його знову пізніше.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Запит не прибрано. Його повторено або частину вже отримано.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Невдалий запит користувача $name на «$title» буде видалено. Його можна буде надіслати повторно пізніше.';
  }

  @override
  String get removeFailedRequestError =>
      'Не вдалося прибрати запит. Спробуйте ще раз.';

  @override
  String get itemNotFoundInLibrary =>
      'Предмет не знайдено у вашій бібліотеці Moonfin';

  @override
  String get errorSearchingLibrary => 'Помилка пошуку в бібліотеці';

  @override
  String budgetAmount(String amount) {
    return 'Бюджет: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Збори: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Запитати $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Запит у 4K: $type';
  }

  @override
  String get submitRequest => 'Надіслати запит';

  @override
  String get allSeasons => 'Всі сезони';

  @override
  String get seerrSeriesContinuing =>
      'Серіал триває · Можна надіслати запит на майбутні сезони';

  @override
  String get seerrSeriesMatchDescription =>
      'Не вдалося зіставити цей серіал автоматично. Виберіть потрібний нижче.';

  @override
  String get seerrSeriesNoMatch =>
      'Не вдалося знайти відповідник для цього серіалу, тому надіслати запит неможливо.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr не знайшов відповідника для цього серіалу або недоступний. Спробуйте ще раз або перевірте серіал у Seerr.';

  @override
  String get advancedOptions => 'Додаткові параметри';

  @override
  String get noServiceServersConfigured =>
      'Немає налаштованих сервісних серверів';

  @override
  String get server => 'Сервер';

  @override
  String get qualityProfile => 'Профіль якості';

  @override
  String get rootFolder => 'Коренева папка';

  @override
  String get showMore => 'Показати більше';

  @override
  String get appearances => 'Фільмографія';

  @override
  String get crewSection => 'Екіпаж';

  @override
  String get noRequests => 'Жодних запитів';

  @override
  String get pendingStatus => 'В очікуванні';

  @override
  String get declinedStatus => 'Відхилено';

  @override
  String get partiallyAvailable => 'Частково в наявності';

  @override
  String get downloadingStatus => 'Завантаження';

  @override
  String get approvedStatus => 'Затверджено';

  @override
  String get notRequestedStatus => 'Не запитувано';

  @override
  String get blocklistedStatus => 'Заблокований';

  @override
  String get deletedStatus => 'Видалено';

  @override
  String get failedStatus => 'Не вдалося';

  @override
  String get processingStatus => 'Обробляється';

  @override
  String modifiedByName(String name) {
    return 'Змінив $name';
  }

  @override
  String get completedStatus => 'Завершено';

  @override
  String get requestErrorDuplicate => 'Цю назву вже запитано';

  @override
  String get requestErrorQuota => 'Досягнуто ліміту запитів';

  @override
  String get requestErrorBlocklisted => 'Цю назву заблоковано';

  @override
  String get requestErrorNoSeasons => 'Не залишилось сезонів для запиту';

  @override
  String get requestErrorPermission =>
      'У вас немає дозволу надсилати цей запит';

  @override
  String get seerrRequestsTitle => 'Запити';

  @override
  String get seerrIssuesTitle => 'Проблеми';

  @override
  String get sortNewest => 'Найновіші';

  @override
  String get sortLastModified => 'Останні зміни';

  @override
  String get noIssues => 'Немає проблем';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Залишилось $remaining із $limit запитів на фільми';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Залишилось $remaining із $limit запитів на сезони';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Частина $name';
  }

  @override
  String get viewCollection => 'Переглянути колекцію';

  @override
  String get requestCollection => 'Запитати колекцію';

  @override
  String requestMoviesCount(int count) {
    return 'Запитати $count фільмів';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Надсилання запиту $current з $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Запитано $count фільмів';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Запитано $ok із $total фільмів';
  }

  @override
  String get reportIssue => 'Повідомити про проблему';

  @override
  String get issueTypeVideo => 'Відео';

  @override
  String get issueTypeAudio => 'Аудіо';

  @override
  String get issueTypeMetadata => 'Деталі або оформлення';

  @override
  String get issueTypeVersion => 'Неправильна версія або видання';

  @override
  String get issueDetailsOptional => 'Подробиці (необов\'язково)';

  @override
  String get issueDetailsRequiredHint =>
      'Опишіть проблему, щоб надіслати її в категорії «Інше».';

  @override
  String issueDetailsTooLong(int max) {
    return 'Введіть не більше ніж $max символів.';
  }

  @override
  String get issueReportPrivate => 'Ваш звіт бачите лише ви й адміністратори.';

  @override
  String get issueReportSharedWithTracker =>
      'Ваш звіт у Silo бачите лише ви й адміністратори. Він також надсилається разом із вашим іменем до системи відстеження проблем, якою користуються адміністратори.';

  @override
  String get issueReported => 'Звіт про проблему надіслано';

  @override
  String get issueStatusDismissed => 'Відхилено';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count звіту',
      many: '$count звітів',
      few: '$count звіти',
      one: '$count звіт',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Повідомили: $name та ще $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Коментарі також надсилаються до системи відстеження проблем, якою користуються адміністратори вашого сервера.';

  @override
  String get withdrawIssueAction => 'Відкликати звернення';

  @override
  String get withdrawIssueConfirm =>
      'Відкликати це звернення? Ваше повідомлення та коментарі буде видалено.';

  @override
  String get deleteSiloIssueConfirm =>
      'Видалити це звернення? Усі повідомлення та його історію буде видалено. Копія в системі відстеження проблем залишиться.';

  @override
  String get issueReportDisabled =>
      'Повідомлення про проблеми на цьому сервері вимкнено.';

  @override
  String get issueReportUnavailable => 'Цей контент вам більше недоступний.';

  @override
  String get issueReportQuota =>
      'У вас забагато відкритих звітів про проблеми. Ви зможете надіслати нові, коли частину буде вирішено.';

  @override
  String get issueReportLater =>
      'Зараз ви не можете повідомляти про нові проблеми. Спробуйте пізніше.';

  @override
  String get issueReportFailed =>
      'Не вдалося повідомити про цю проблему. Спробуйте ще раз.';

  @override
  String get issueActionFailed =>
      'Не вдалося оновити цю проблему. Спробуйте ще раз.';

  @override
  String get whatsWrong => 'Що не так?';

  @override
  String get allEpisodes => 'Усі епізоди';

  @override
  String get episode => 'Епізод';

  @override
  String get openStatus => 'Відкрито';

  @override
  String get resolvedStatus => 'Розв\'язано';

  @override
  String get resolveAction => 'Розв\'язати';

  @override
  String get reopenAction => 'Відкрити знову';

  @override
  String reportedByName(String name) {
    return 'Повідомив $name';
  }

  @override
  String commentsCount(int count) {
    return '$count коментарів';
  }

  @override
  String get addComment => 'Додати коментар';

  @override
  String get deleteIssueConfirm => 'Видалити цю проблему?';

  @override
  String get submitReport => 'Надіслати звіт';

  @override
  String get tmdbScore => 'Оцінка TMDB';

  @override
  String get releaseDateLabel => 'Дата випуску';

  @override
  String get firstAirDateLabel => 'Дата першого ефіру';

  @override
  String get revenueLabel => 'Дохід';

  @override
  String get runtimeLabel => 'Час виконання';

  @override
  String get budgetLabel => 'Бюджет';

  @override
  String get originalLanguageLabel => 'Мова оригіналу';

  @override
  String get seasonsLabel => 'Сезони';

  @override
  String get episodesLabel => 'Епізоди';

  @override
  String get access => 'Доступ';

  @override
  String get add => 'Додати';

  @override
  String get address => 'Адреса';

  @override
  String get analytics => 'Аналітика';

  @override
  String get catalog => 'Каталог';

  @override
  String get content => 'Зміст';

  @override
  String get copy => 'Копія';

  @override
  String get create => 'Створити';

  @override
  String get disable => 'Вимкнути';

  @override
  String get done => 'Готово';

  @override
  String get edit => 'Редагувати';

  @override
  String get encoding => 'Кодування';

  @override
  String get error => 'Помилка';

  @override
  String get forward => 'Вперед';

  @override
  String get general => 'Загальні';

  @override
  String get go => 'Іди';

  @override
  String get install => 'встановити';

  @override
  String get installed => 'встановлено';

  @override
  String get interval => 'Інтервал';

  @override
  String get name => 'Ім\'я';

  @override
  String get networking => 'Мережа';

  @override
  String get next => 'Далі';

  @override
  String get path => 'шлях';

  @override
  String get paused => 'Призупинено';

  @override
  String get permissions => 'Дозволи';

  @override
  String get processing => 'Обробка';

  @override
  String get profile => 'Профіль';

  @override
  String get provider => 'Провайдер';

  @override
  String get refresh => 'Оновити';

  @override
  String get remote => 'Пульт';

  @override
  String get rename => 'Перейменувати';

  @override
  String get revoke => 'Відкликати';

  @override
  String get role => 'Роль';

  @override
  String get root => 'Корінь';

  @override
  String get run => 'бігти';

  @override
  String get search => 'Пошук';

  @override
  String get select => 'Виберіть';

  @override
  String get send => 'Надіслати';

  @override
  String get sessions => 'Сесії';

  @override
  String get set => 'встановити';

  @override
  String get status => 'Статус';

  @override
  String get stop => 'Зупинити';

  @override
  String get streaming => 'Потокове передавання';

  @override
  String get time => 'час';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Видалити';

  @override
  String get up => 'вгору';

  @override
  String get update => 'оновлення';

  @override
  String get upload => 'Завантажити';

  @override
  String get unmute => 'Увімкнути звук';

  @override
  String get mute => 'Вимкнути звук';

  @override
  String get branding => 'брендинг';

  @override
  String get adminDrawerDashboard => 'Приладова панель';

  @override
  String get adminDrawerAnalytics => 'Аналітика';

  @override
  String get adminDrawerSettings => 'Налаштування';

  @override
  String get adminDrawerBranding => 'брендинг';

  @override
  String get adminDrawerUsers => 'Користувачі';

  @override
  String get adminDrawerLibraries => 'Медіатеки';

  @override
  String get adminDrawerDisplay => 'Відображення';

  @override
  String get adminDrawerMetadata => 'Метадані';

  @override
  String get adminDrawerNfo => 'Налаштування NFO';

  @override
  String get adminDrawerTranscoding => 'Перекодування';

  @override
  String get adminDrawerResume => 'Відновлення';

  @override
  String get adminDrawerStreaming => 'Потокове передавання';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Пристрої';

  @override
  String get adminDrawerActivity => 'діяльність';

  @override
  String get adminDrawerNetworking => 'Мережа';

  @override
  String get adminDrawerApiKeys => 'Ключі API';

  @override
  String get adminDrawerBackups => 'Резервні копії';

  @override
  String get adminDrawerLogs => 'Журнали';

  @override
  String get adminDrawerScheduledTasks => 'Заплановані завдання';

  @override
  String get adminDrawerPlugins => 'Плагіни';

  @override
  String get adminDrawerRepositories => 'Репозиторії';

  @override
  String get adminDrawerLiveTv => 'Пряме телебачення';

  @override
  String get adminExitTooltip => 'Вийти з адміністратора';

  @override
  String get adminPremiereNoteLiveTv =>
      'Для «ТБ наживо» потрібна підписка Emby Premiere. Без неї сервер не імпортує канали та нічого не записує.';

  @override
  String get adminPremiereNoteBackups =>
      'Для Backup & Restore після закінчення пробного періоду потрібна підписка Emby Premiere.';

  @override
  String get adminGeneralRunAtStartup =>
      'Запускати сервер під час запуску системи';

  @override
  String get adminGeneralLaunchWebApp =>
      'Відкривати вебзастосунок у браузері під час запуску сервера';

  @override
  String get adminGeneralBannerText => 'Текст банера на головному екрані';

  @override
  String get adminGeneralBannerTextHelp =>
      'Показується всім користувачам на головному екрані';

  @override
  String get adminGeneralSectionMaintenance => 'Режим обслуговування';

  @override
  String get adminGeneralMaintenanceMode =>
      'Перевести сервер у режим обслуговування';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Користувачі бачитимуть лише повідомлення про обслуговування.';

  @override
  String get adminGeneralMaintenanceMessage =>
      'Повідомлення про обслуговування';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Залиште поле порожнім, щоб показувати стандартне повідомлення мовою кожного користувача.';

  @override
  String get adminGeneralSectionUpdates => 'Автоматичні оновлення';

  @override
  String get adminGeneralAutoUpdate => 'Оновлювати сервер автоматично';

  @override
  String get adminGeneralAutoRestart =>
      'Перезапускати автоматично, щоб застосувати оновлення';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Сервер перезапускається, лише коли немає активних користувачів.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Після системної події ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Після 14-денного безкоштовного пробного періоду потрібна підписка Emby Premiere';

  @override
  String get adminEmbyBackupsHelp =>
      'Резервне копіювання в Emby виконується за допомогою плагіна Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Плагін Backup & Restore не встановлено. Установіть його з каталогу плагінів, щоб створювати резервні копії цього сервера.';

  @override
  String get adminEmbyBackupNow => 'Створити резервну копію';

  @override
  String get adminEmbyFullBackup => 'Повна резервна копія';

  @override
  String get adminEmbyLightBackups => 'Резервні копії бази даних';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Відновити «$name»? Це замінить медіатеки, налаштування, користувачів і паролі цього сервера, після чого сервер вимкнеться. Можливо, вам знадобиться запустити його знову вручну.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Відновити ID сервера';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Вимкніть цей параметр, якщо відновлюєте ту саму резервну копію на кількох серверах.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Відновлення завершено, сервер вимикається. Запустіть його знову, якщо він не перезапуститься автоматично.';

  @override
  String get adminHiddenRemotely =>
      'Приховувати на екранах входу під час віддаленого підключення';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Приховувати на екранах входу для пристроїв, де користувач ніколи не входив';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Обмежує кількість відео, які цей користувач може відтворювати одночасно.';

  @override
  String get adminUnlimited => 'Без обмежень';

  @override
  String get adminAutoRemoteQuality =>
      'Автоякість для віддаленого доступу (Мбіт/с)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Використовується для віддаленого доступу, коли в плеєрі вибрано автоматичну якість. Залиште поле порожнім, щоб визначати її автоматично.';

  @override
  String get adminAllowCameraUpload => 'Дозволити завантаження з камери';

  @override
  String get adminAllowSubtitleDownloading =>
      'Дозволити завантаження субтитрів';

  @override
  String get adminAllowMediaConversion => 'Дозволити конвертування медіа';

  @override
  String get adminAllowSyncTranscoding =>
      'Дозволити завантаження, які потребують транскодування';

  @override
  String get adminAllowSharingPersonalItems =>
      'Дозволити ділитися плейлістами з іншими користувачами';

  @override
  String get adminAllowPreferenceAccess =>
      'Дозволити змінювати власний пароль і зображення профілю';

  @override
  String get adminTagMode => 'Режим тегів';

  @override
  String get adminEmbyConnect => 'Emby Підключитися';

  @override
  String get adminEmbyConnectUser =>
      'Ім\'я користувача або електронна пошта Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Дозволяє цьому користувачу входити з будь-якого застосунку Emby, не знаючи адреси сервера.';

  @override
  String get adminEmbyConnectLink => 'Прив\'язати';

  @override
  String get adminEmbyConnectUnlink => 'Від\'єднати';

  @override
  String get adminEmbyConnectLinked => 'Прив\'язано до Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Запрошення надіслано. Прив\'язку буде створено, щойно користувач його прийме.';

  @override
  String get adminEmbyConnectUnlinked => 'Прив\'язку до Emby Connect прибрано';

  @override
  String get adminEmbyConnectNotFound =>
      'Немає облікового запису Emby Connect з таким іменем користувача або електронною поштою.';

  @override
  String get adminLibImportPlaylists => 'Імпортувати файли плейлістів';

  @override
  String get adminLibExcludeFromSearch => 'Не показувати в глобальному пошуку';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Завантажувати лише примусові субтитри';

  @override
  String get adminLibImportCollections =>
      'Імпортувати колекції із завантажувачів метаданих';

  @override
  String get adminLibThumbnailInterval =>
      'Інтервал мініатюр попереднього перегляду';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Кожні $count с';
  }

  @override
  String get adminLibThumbnailAtChapters => 'За мітками розділів';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Зберігати мініатюри попереднього перегляду в теки з медіа';

  @override
  String get adminLibrarySectionMarkers => 'Мітки вступу';

  @override
  String get adminLibIntroDetection => 'Виявляти вступи';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Виявляти вступи під час сканування медіатеки';

  @override
  String get adminProviderEmbyGuide => 'Дані телегіда Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Виберіть пакет каналів. Якщо список порожній, перевірте поштовий індекс. Для пакетів каналів потрібен Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Пробуджувати сервер для записів';

  @override
  String get adminDrawerLiveTvChannels => 'Канали ТБ наживо';

  @override
  String get adminPageDescLiveTvChannels =>
      'Увімкнення й вимкнення каналів і зміна їхнього порядку';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Каналів ще немає. Вони з\'являться тут після налаштування тюнера й імпорту каналів сервером.';

  @override
  String get adminTranscodingHwaAdvanced => 'Просунутий';

  @override
  String get adminTranscodingHwaHelp =>
      'Розширений режим дозволяє вибрати й упорядкувати апаратні кодеки.';

  @override
  String get adminTranscodingHwDecoders => 'Бажані апаратні декодери';

  @override
  String get adminTranscodingHwEncoders => 'Бажані апаратні енкодери';

  @override
  String get adminTranscodingTempPathHelp =>
      'Місце, де транскодер зберігає робочі файли. Залиште поле порожнім, щоб використовувати теку даних сервера.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Уповільнює транскодування, коли буфер достатньо заповнений, щоб зменшити навантаження на процесор.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Підвищує гучність під час зведення каналів аудіо. Значення 1 зберігає початкову гучність.';

  @override
  String get adminTranscodingFontExtraction =>
      'Дозволити видобування шрифтів під час відтворення';

  @override
  String get adminTranscodingMaxResolution =>
      'Макс. роздільна здатність транскодування';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Обмеження для кожного транскодування незалежно від якості, яку запитує застосунок.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Тональне відображення під час програмного транскодування';

  @override
  String get adminTranscodingToneMapHardware =>
      'Тональне відображення під час апаратного транскодування';

  @override
  String get adminTranscodingToneMapHelp =>
      'Не дає відео HDR виглядати тьмяним і бляклим під час транскодування.';

  @override
  String get adminNetworkingLocalAddress => 'Локальна IP-адреса';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Локальна адреса, яку сервер передає застосункам. Залиште поле порожнім для автоматичного визначення.';

  @override
  String get adminNetworkingBehindProxy => 'HTTPS обробляє зворотний проксі';

  @override
  String get adminNetworkingExternalDomain => 'Зовнішній домен';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Домен або динамічне DNS-ім\'я для віддалених підключень, без протоколу й порту. Це потрібно для власного сертифіката.';

  @override
  String get adminNetworkingUpnp => 'Увімкнути автоматичне зіставлення портів';

  @override
  String get adminNetworkingUpnpHelp =>
      'Намагається зіставити публічний порт із локальним через UPnP. Деякі маршрутизатори цього не підтримують.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Зчитувати заголовки проксі для визначення адрес клієнтів';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Використовує заголовки на кшталт X-Forwarded-For, щоб визначати адресу кожного клієнта. Умикайте лише за зворотним проксі.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Лише коли вони містять віддалені адреси';

  @override
  String get adminNetworkingIpv4Only =>
      'Використовувати IPv4 для вихідних запитів';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Якщо постачальники метаданих та інші сервіси недоступні через IPv6.';

  @override
  String get adminOnePerLine => 'По одному на рядок';

  @override
  String get adminStreamingStreamLimit => 'Максимум одночасних відеопотоків';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Скільки відео може одночасно відтворюватися на сервері. 0 — без обмежень.';

  @override
  String get adminSyncJobsConversions => 'Завдання конвертування';

  @override
  String get adminSyncJobsDownloads => 'Завдання завантаження';

  @override
  String get adminSyncJobsEmpty => 'Немає завдань';

  @override
  String get adminSyncJobCancel => 'Скасувати завдання';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Скасувати $name і прибрати зі списку?';
  }

  @override
  String get adminSyncJobConverting => 'Конвертування';

  @override
  String get adminSyncJobReady => 'Готово до передавання';

  @override
  String get adminSyncJobTransferring => 'Передавання';

  @override
  String get adminSyncJobCompletedWithError => 'Завершено з помилками';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента',
      many: '$count елементів',
      few: '$count елементи',
      one: '$count елемент',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'База даних';

  @override
  String get adminPageDescDatabase => 'Розмір кешу й обслуговування';

  @override
  String get adminDatabaseWarning =>
      'Це розширені параметри. Залиште типові значення, якщо немає потреби їх змінювати.';

  @override
  String get adminDatabaseCacheSize => 'Розмір кешу бази даних (МБ)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Який обсяг кожного файлу бази даних сервер тримає в пам\'яті. Більше значення може прискорити роботу сервера. Набуде чинності після перезапуску.';

  @override
  String get adminDatabaseOptimize =>
      'Оптимізувати базу даних під час завершення роботи сервера';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Зазвичай ця опція нічого не робить, але час від часу запускає аналіз для прискорення запитів сервера. Завершення роботи може тривати довше.';

  @override
  String get adminDatabaseAnalysisLimit => 'Ліміт рядків для аналізу';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Приблизна кількість рядків кожного індексу, яку зчитує оптимізація. Більше значення підвищує точність, але може уповільнити завершення роботи.';

  @override
  String get adminDatabaseVacuum =>
      'Ущільнити базу даних під час наступного запуску';

  @override
  String get adminDatabaseVacuumHelp =>
      'Перебудовує файл бази даних, щоб він займав якомога менше місця, що може підвищити продуктивність. Під час цього сервер недоступний і не показує прогрес, тож не завершуйте його роботу примусово. Після цього запуску параметр вимкнеться автоматично.';

  @override
  String get adminDrawerCinemaIntros => 'Кіновступи';

  @override
  String get adminPageDescCinemaIntros =>
      'Трейлери та вступи перед відтворенням';

  @override
  String get adminCinemaIntrosPlayBefore => 'Відтворювати вступи перед';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Додавати трейлери нових і майбутніх фільмів';

  @override
  String get adminCinemaIntrosOlder => 'Додавати трейлери старіших фільмів';

  @override
  String get adminCinemaIntrosLibrary =>
      'Додавати трейлери фільмів із моїх медіатек';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Потрібно налаштувати локальні трейлери.';

  @override
  String get adminCinemaIntrosCount => 'Кількість трейлерів для відтворення';

  @override
  String get adminCinemaIntrosParental => 'Розумний батьківський контроль';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Добирає лише трейлери з таким самим або нижчим віковим рейтингом, ніж у контенту, що відтворюється.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Відтворювати вступи лише перед непереглянутим контентом';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Відтворювати лише трейлери, схожі на те, що відтворюється';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'На основі спільних жанрів, тегів, студій тощо.';

  @override
  String get adminCinemaIntrosCustom => 'Власні вступи';

  @override
  String get adminCinemaIntrosCustomPath => 'Тека власних вступів';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Тека з відео. Одне відео вибирається випадково й відтворюється після трейлерів.';

  @override
  String get adminCinemaIntrosCodecPath => 'Тека вступів для кодеків';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Тека з відео. Перед основним відео відтворюється файл, назва якого збігається з відеокодеком, аудіокодеком, аудіопрофілем або тегом.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To і сервер DLNA';

  @override
  String get adminDlnaPlayTo => 'Увімкнути DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby може знаходити пристрої у вашій мережі й керувати ними віддалено.';

  @override
  String get adminDlnaServer => 'Увімкнути сервер DLNA';

  @override
  String get adminDlnaServerHelp =>
      'Дозволяє серверу транслювати медіа на пристрої DLNA.';

  @override
  String get adminDlnaDefaultUser => 'Користувач за замовчуванням';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Чиї медіатеки бачитимуть підключені пристрої. Профіль пристрою може перевизначити це значення.';

  @override
  String get adminDlnaDebugLog => 'Увімкнути журнал налагодження DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Створює великі файли журналу. Умикайте лише під час усунення несправностей.';

  @override
  String get adminDrawerCameraUpload => 'Завантаження з камери';

  @override
  String get adminPageDescCameraUpload => 'Місце збереження фото з телефонів';

  @override
  String get adminCameraUploadPath => 'Тека завантаження з камери';

  @override
  String get adminCameraUploadPathHelp =>
      'Залиште поле порожнім, щоб використовувати типову теку. Власну теку також потрібно додати як медіатеку.';

  @override
  String get adminCameraUploadSubfolders =>
      'Створювати підтеку для кожного пристрою';

  @override
  String get adminDrawerConversions => 'Конвертування';

  @override
  String get adminPageDescConversions => 'Конвертовані медіа та завантаження';

  @override
  String get adminConversionsTempPath => 'Тека тимчасових файлів';

  @override
  String get adminConversionsTempPathHelp =>
      'Місце, де зберігаються медіа під час конвертування.';

  @override
  String get adminConversionsFullSpeed => 'Конвертувати на повній швидкості';

  @override
  String get adminConversionsFullSpeedHelp =>
      'За замовчуванням конвертування відбувається повільно, щоб зменшити навантаження.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Стан ліцензії та ключ';

  @override
  String get adminPremiereActive => 'На цьому сервері активовано Premiere.';

  @override
  String get adminPremiereInactive =>
      'Для цього сервера не вказано ключ Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Ключ указано, але він неактивний. Можливо, його введено з помилкою або строк дії закінчився.';

  @override
  String get adminPremiereCurrentKey => 'Поточний ключ';

  @override
  String get adminPremiereNewKey => 'Новий ключ';

  @override
  String get adminPremiereNewKeyHint => 'Вставте ключ із листа Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Зберегти ключ';

  @override
  String get adminPremiereRemoveKey => 'Прибрати ключ';

  @override
  String get adminPremiereKeyRejected =>
      'Emby зберіг ключ, але не прийняв його.';

  @override
  String get adminPremiereLoadFailed =>
      'Не вдалося завантажити статус Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Потрібен Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Для цього на сервері потрібна активна підписка Emby Premiere.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Для цього потрібна активна підписка Emby Premiere. Emby збереже це налаштування, але не використовуватиме його, доки Premiere не стане активним.';

  @override
  String get embyPremiereLearnMore => 'Докладніше';

  @override
  String get embyPremiereSaveAnyway => 'Усе одно зберегти';

  @override
  String get embyPremiereEnterKey => 'Введіть ключ';

  @override
  String get adminPremiereNote =>
      'Потрібен Emby Premiere. Сервер збереже це налаштування, але не використовуватиме його, доки Premiere не стане активним.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Персона';

  @override
  String get adminExternalIdTypeArtist => 'Виконавець';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Виконавець альбому';

  @override
  String get adminExternalIdTypeOtherArtist => 'Інший виконавець';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Реліз-група';

  @override
  String get adminExternalIdTypeBook => 'Книга';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Апаратне прискорення може працювати нестабільно на деяких системах. Оновлюйте операційну систему та відеодрайвери, а якщо відео перестане відтворюватися, поверніть значення «Немає».';

  @override
  String get adminLibMetadataChangeHelp =>
      'Зміни налаштувань метаданих застосовуються до нового вмісту. Щоб оновити наявний вміст, оновіть його зі сторінки відомостей або оновіть медіатеку.';

  @override
  String get adminLibFetcherSettings => 'Налаштування завантажувачів';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Параметри зображень: $type';
  }

  @override
  String get adminLibFetchImages => 'Завантажувати зображення';

  @override
  String get adminLibMaxBackdrops =>
      'Максимальна кількість фонових зображень на елемент';

  @override
  String get adminLibMinBackdropWidth =>
      'Мінімальна ширина фонового зображення для завантаження';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Коробка';

  @override
  String get adminImageTypeBoxRear => 'Коробка (зворот)';

  @override
  String get adminImageTypeDisc => 'Диск';

  @override
  String get adminImageTypeMenu => 'Меню';

  @override
  String get adminActivityMediaDetails => 'Відомості про медіа';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'напр., 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Мова оригіналу';

  @override
  String get adminMetadataFieldDateAdded => 'Дата додавання';

  @override
  String get adminMetadataFieldArtists => 'Виконавці';

  @override
  String get adminMetadataFieldAlbumArtists => 'Виконавці альбому';

  @override
  String get adminMetadataFieldAlbum => 'Альбом';

  @override
  String get adminMetadataFieldSeriesName => 'Назва серіалу';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Номер епізоду';

  @override
  String get adminMetadataFieldSeasonNumber => 'Номер сезону';

  @override
  String get adminMetadataFieldTrackNumber => 'Номер треку';

  @override
  String get adminMetadataFieldDiscNumber => 'Номер диска';

  @override
  String get adminMetadataFieldAirTime => 'Час виходу в ефір';

  @override
  String get adminMetadataFieldRuntime => 'Тривалість у хвилинах';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Місце народження';

  @override
  String get adminMetadataFieldBirthDate => 'Дата народження';

  @override
  String get adminMetadataFieldBirthYear => 'Рік народження';

  @override
  String get adminMetadataFieldDeathDate => 'Дата смерті';

  @override
  String get adminMetadataFieldAspectRatio =>
      'Оригінальне співвідношення сторін';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Виходить перед сезоном';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Виходить після сезону';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Виходить перед епізодом';

  @override
  String get adminMetadataNamesHelp =>
      'Розділяйте кілька значень крапкою з комою.';

  @override
  String get adminMetadataSectionRatings => 'Рейтинги';

  @override
  String get adminMetadataItemLocked =>
      'Метадані цього елемента заблоковано. Розблокуйте їх перед ідентифікацією.';

  @override
  String get adminMetadataNameOrIdRequired => 'Введіть назву або зовнішній ID.';

  @override
  String get adminLibMetadataReaders => 'Зчитувачі метаданих';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Постачальники схожих елементів: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Постачальники сегментів медіа';

  @override
  String get adminLibEnableLibrary => 'Увімкнути медіатеку';

  @override
  String get adminLibEnableLibraryHelp =>
      'Якщо вимкнути медіатеку, її буде приховано з усіх подань користувачів.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Зберігати тексти пісень у теках медіа';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Використовувати власний роздільник тегів';

  @override
  String get adminLibCustomTagDelimiters => 'Власний роздільник тегів';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Символи, які вважатимуться роздільниками тегів.';

  @override
  String get adminLibDelimiterWhitelist => 'Білий список роздільників';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Елементи, які не слід розділяти як теги, по одному в рядку.';

  @override
  String get adminLibDownloadLanguages => 'Мови для завантаження';

  @override
  String get adminLibraryFolderRequired =>
      'Додайте до цієї медіатеки щонайменше одну теку.';

  @override
  String get adminRenameLibraryWarning =>
      'Перейменування медіатеки призведе до втрати всіх її метаданих. Будьте обережні.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Прибрати медіатеку «$name»? Файли на диску не видаляються.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Ці розташування медіа буде прибрано з медіатеки:';

  @override
  String get adminRefreshMode => 'Режим оновлення';

  @override
  String get adminRefreshModeScan => 'Шукати нові й оновлені файли';

  @override
  String get adminRefreshModeMissing => 'Шукати відсутні метадані';

  @override
  String get adminReplaceTrickplayImages =>
      'Замінити наявні зображення trickplay';

  @override
  String get adminRefreshDialogHelp =>
      'Метадані оновлюються відповідно до налаштувань та інтернет-сервісів, увімкнених на панелі керування.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown з $total';
  }

  @override
  String get adminLiveTvTabSources => 'Тюнери та телегід';

  @override
  String get adminLiveTvTabRecordings => 'Записи';

  @override
  String get adminLiveTvAddTuner => 'Додати тюнер';

  @override
  String get adminLiveTvEditTuner => 'Редагувати тюнер';

  @override
  String get adminLiveTvTunerType => 'Тип тюнера';

  @override
  String get adminLiveTvDetectDevices => 'Знайти мої пристрої';

  @override
  String get adminLiveTvNoNewDevices => 'Нових пристроїв не знайдено';

  @override
  String get adminLiveTvDrmNote => 'Канали з DRM не імпортуватимуться.';

  @override
  String get adminLiveTvTunerSaved => 'Тюнер збережено';

  @override
  String get adminLiveTvDeleteTuner => 'Видалити тюнер';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Ви впевнені, що хочете видалити цей тюнер?';

  @override
  String get adminLiveTvDeleteProvider => 'Видалити постачальника телегіда';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Ви впевнені, що хочете видалити цього постачальника телегіда?';

  @override
  String get adminLiveTvProviderSaved => 'Постачальника телегіда збережено';

  @override
  String get adminLiveTvAddProvider => 'Додати постачальника';

  @override
  String get adminLiveTvRefreshGuide => 'Оновити дані телегіда';

  @override
  String get adminLiveTvMapChannels => 'Зіставити канали';

  @override
  String get adminLiveTvNoTunerChannels => 'Каналів тюнера не знайдено';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Шлях або URL до файлу XMLTV. Сервер читає його й перевіряє наявність оновлень. За створення та оновлення цього файлу відповідаєте ви.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Створіть обліковий запис на сайті $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Увійти';

  @override
  String get adminLiveTvSdLineup => 'Пакет каналів';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Виберіть пакет каналів. Якщо список порожній, перевірте ім\'я користувача, пароль і поштовий індекс.';

  @override
  String get adminLiveTvGuideDays =>
      'Кількість днів для завантаження даних телегіда';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Більша кількість днів дає змогу планувати наперед і бачити більше передач, але завантаження триватиме довше. Режим «Автоматично» підбирає значення залежно від кількості каналів.';

  @override
  String get adminLiveTvRecordingPath => 'Типовий шлях для записів';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Місце збереження записів. Якщо поле порожнє, використовується тека даних програми сервера.';

  @override
  String get adminLiveTvStartWhenPossible => 'Починати за можливості';

  @override
  String get adminLiveTvStopWhenPossible => 'Зупиняти за можливості';

  @override
  String get adminLiveTvMinutesBefore => 'хвилин до';

  @override
  String get adminLiveTvMinutesAfter => 'хвилин після';

  @override
  String get adminLiveTvSectionGuide => 'Дані телегіда';

  @override
  String get adminLiveTvSectionDefaultRecording => 'Типові налаштування запису';

  @override
  String get adminLiveTvSectionMetadata => 'Метадані запису';

  @override
  String adminUserLastActivity(String time) {
    return 'Остання активність: $time';
  }

  @override
  String get adminCurrentPassword => 'Поточний пароль';

  @override
  String get adminChannelAccess => 'Доступ до каналів';

  @override
  String get adminDeviceAccess => 'Доступ до пристроїв';

  @override
  String get adminDeleteFromAllLibraries => 'Усі медіатеки';

  @override
  String get adminUserDisabledBanner =>
      'Цього користувача вимкнено. Вимкніть параметр «Вимкнено» в розділі «Дозволи», щоб знову дозволити вхід.';

  @override
  String get adminNewPasswordEmpty => 'Новий пароль не може бути порожнім';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Час початку має бути ранішим за час завершення';

  @override
  String get adminDashboardAlerts => 'Сповіщення';

  @override
  String get adminSessionGoHome => 'Перейти на головний екран';

  @override
  String get adminPlayMethodRemux => 'Ремуксування';

  @override
  String get adminPlayMethodDirectStream => 'Прямий потік';

  @override
  String get adminPlayMethodDirectPlay => 'Пряме відтворення';

  @override
  String get adminLogLevelTrace => 'Трасування';

  @override
  String get adminLogLevelDebug => 'Налагодження';

  @override
  String get adminLogLevelInformation => 'Інформація';

  @override
  String get adminLogLevelWarning => 'Попередження';

  @override
  String get adminLogLevelError => 'Помилка';

  @override
  String get adminLogLevelCritical => 'Критично';

  @override
  String get adminLogLevelNone => 'Немає';

  @override
  String get adminActivityAllUsers => 'Усі користувачі';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Востаннє запущено: $time, тривалість — $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Не вдалося';

  @override
  String get adminTaskResultCancelled => 'Скасовано';

  @override
  String get adminTaskResultAborted => 'Перервано через вимкнення сервера';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds с';
  }

  @override
  String get adminDeleteTaskTrigger => 'Видалити тригер завдання';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Ви впевнені, що хочете видалити цей тригер завдання?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Кожні $minutes хв';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Кожні $hours год';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes хв';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours год';
  }

  @override
  String get adminTimeLimitHours => 'Обмеження часу (год)';

  @override
  String get adminTranscodingDecodingFor =>
      'Увімкнути апаратне декодування для';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Максимальна кількість потоків для транскодування. Менша кількість знижує навантаження на CPU, проте транскодування може бути заповільним для плавного відтворення.';

  @override
  String get adminTranscodingThreadMax => 'Максимум';

  @override
  String get adminTranscodingFfmpegPath => 'Шлях до FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Файл FFmpeg, який запускає сервер. Його задають на сервері, а не тут.';

  @override
  String get adminTranscodingAudioSeek => 'Стратегія перемотування аудіо';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Як сервер обробляє аудіо під час перемотування в потоці HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Обрізати скопійоване аудіо';

  @override
  String get adminTranscodingTranscodeAudio => 'Транскодувати аудіо';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Мінімум часу для продовження аудіокниги (хв)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Аудіокниги, зупинені до цього часу, вважаються непрослуханими.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Залишок часу для продовження аудіокниги (хв)';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Аудіокниги, зупинені з меншим залишком часу, вважаються прослуханими.';

  @override
  String get adminBrandingSplashSection => 'Заставка';

  @override
  String get adminBrandingSectionWebClient => 'Вебклієнт';

  @override
  String get adminBrandingSplashSizeHint =>
      'Власні зображення повинні мати співвідношення сторін 16:9 і мінімальний розмір 1920×1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Налаштування адреси сервера';

  @override
  String get adminNetworkingSectionHttps => 'Налаштування HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Налаштування віддаленого доступу';

  @override
  String get adminNetworkingSectionIpProtocols => 'Протоколи IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Виявлення в мережі';

  @override
  String get adminNetworkingSectionFirewall =>
      'Налаштування брандмауера та проксі';

  @override
  String get adminNetworkingLocalHttpPort => 'Номер локального порту HTTP';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Номер порту TCP для сервера HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Прослуховувати порт HTTPS. Щоб це набуло чинності, також потрібно задати дійсний сертифікат.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Номер локального порту HTTPS';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Номер порту TCP для сервера HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Додає підкаталог до URL сервера, наприклад https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress =>
      'Прив\'язати до локальної мережевої адреси';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Перевизначає локальну IP-адресу сервера HTTP. Залиште порожнім, щоб прив\'язати до всіх адрес. Після зміни потрібен перезапуск.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP-адреси або записи IP/маска підмережі для мереж, які вважаються локальними для обмежень пропускної здатності та віддаленого доступу. Залиште порожнім, щоб вважати локальними всі адреси RFC1918.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP-адреси або імена хостів проксі-серверів перед цим сервером. Потрібно для читання заголовків X-Forwarded-For. Після зміни потрібен перезапуск.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Шлях до власного SSL-сертифіката';

  @override
  String get adminNetworkingCertPathHelp =>
      'Шлях до файлу PKCS #12 із сертифікатом і приватним ключем для TLS на власному домені.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Введіть пароль, якщо він потрібен для вашого сертифіката.';

  @override
  String get adminNetworkingAllowRemote =>
      'Дозволити віддалені підключення до цього сервера';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Якщо вимкнено, усі віддалені підключення блокуються.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP-адреси або записи IP/маска підмережі для віддалених мереж. Залиште порожнім, щоб дозволити всі віддалені адреси.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Режим фільтрування віддалених IP-адрес';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Публічний порт, зіставлений із локальним портом HTTP.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Публічний порт, зіставлений із локальним портом HTTPS.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'Увімкнути автовиявлення';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Дозволяє застосункам знаходити цей сервер на порту UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Використовувати однаковий опублікований URI сервера для внутрішнього та зовнішнього доступу';

  @override
  String get adminNetworkingPublishedUri => 'Опублікований URI сервера';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Перевизначає URI, який надає сервер, залежно від інтерфейсу або IP-адреси клієнта.';

  @override
  String get adminNetworkingInternalUri => 'Внутрішній URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Опублікований URI сервера для внутрішнього доступу.';

  @override
  String get adminNetworkingExternalUri => 'Зовнішній URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Опублікований URI сервера для зовнішнього доступу.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Інші опубліковані URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI для однієї підмережі або інтерфейсу у форматі підмережа=URI.';

  @override
  String get adminBackupsHelp =>
      'Створюйте та відновлюйте знімки вашого сервера. Вони можуть містити базу даних, метадані, субтитри та зображення швидкого перемотування.';

  @override
  String get adminBackupDisclaimer =>
      'Залежно від розміру вашої медіатеки створення резервної копії може тривати певний час.';

  @override
  String get adminBackupTasksWarningTitle => 'Виконуються заплановані завдання';

  @override
  String get adminBackupTasksWarning =>
      'Зупиніть ці завдання або дочекайтеся їхнього завершення, перш ніж створювати резервну копію.';

  @override
  String get adminBackupArchiveNotFound =>
      'Серверу не вдалося знайти цей архів резервної копії.';

  @override
  String get adminRestoreInProgress => 'Триває відновлення';

  @override
  String get adminRestoreWaitingForServer =>
      'Очікування відновлення роботи сервера.';

  @override
  String get adminRestoreSucceeded => 'Відновлення завершено';

  @override
  String get adminLogWatch => 'Дивитися';

  @override
  String get adminLogStopWatching => 'Припинити перегляд';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Підтвердження встановлення плагіна';

  @override
  String get adminPluginInstallDisclaimer =>
      'Встановлення стороннього плагіна пов\'язане з ризиками. Він може містити нестабільний або шкідливий код і змінитися будь-якої миті. Встановлюйте плагіни лише від авторів, яким довіряєте, та зважайте на їхні можливості: вони можуть звертатися до зовнішніх сервісів, сповільнювати сканування медіатеки або додавати фонові завдання.';

  @override
  String get adminGroupOverview => 'Огляд';

  @override
  String get adminGroupLibrary => 'Медіатека';

  @override
  String get adminGroupPlayback => 'Відтворення';

  @override
  String get adminGroupPeople => 'люди';

  @override
  String get adminGroupSystem => 'Системний';

  @override
  String get adminAreasLabel => 'Розділи адміністрування';

  @override
  String get adminPagesLabel => 'Сторінки';

  @override
  String get adminPageDescDashboard =>
      'Стан сервера, сеанси та остання активність';

  @override
  String get adminPageDescAnalytics => 'Розміри медіатек, кодеки та формати';

  @override
  String get adminPageDescActivity => 'Усе, що відбувалося на сервері';

  @override
  String get adminPageDescTasks => 'Сканування, очищення та їхні тригери';

  @override
  String get adminPageDescLibraries =>
      'Папки, сканери та завантажувачі метаданих';

  @override
  String get adminPageDescDisplay => 'Як користувачі бачать медіатеки';

  @override
  String get adminPageDescMetadata =>
      'Мова, країна та зображення за замовчуванням';

  @override
  String get adminPageDescNfo => 'Читання та збереження NFO для Kodi';

  @override
  String get adminPageDescLiveTv => 'Тюнери, дані телегіду та записи';

  @override
  String get adminPageDescTranscoding =>
      'Апаратне прискорення, кодувальники, перетворення тонів';

  @override
  String get adminPageDescResume =>
      'Коли елементи вважаються розпочатими або переглянутими';

  @override
  String get adminPageDescStreaming => 'Обмеження віддаленого бітрейту';

  @override
  String get adminPageDescTrickplay => 'Мініатюри під час перемотування';

  @override
  String get adminPageDescUsers =>
      'Облікові записи, доступ і батьківський контроль';

  @override
  String get adminPageDescDevices => 'Авторизовані пристрої та їхні назви';

  @override
  String get adminPageDescApiKeys => 'Ключі для застосунків і скриптів';

  @override
  String get adminPageDescSettings =>
      'Назва сервера, мова, шляхи, продуктивність';

  @override
  String get adminPageDescBranding =>
      'Повідомлення під час входу, власний CSS, заставка';

  @override
  String get adminPageDescNetworking => 'Порти, HTTPS, LAN і віддалений доступ';

  @override
  String get adminPageDescPlugins => 'Встановлені плагіни та каталог';

  @override
  String get adminPageDescRepositories => 'Звідки завантажуються плагіни';

  @override
  String get adminPageDescBackups =>
      'Створення та відновлення резервних копій сервера';

  @override
  String get adminPageDescLogs => 'Файли журналів сервера';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Пошук серед $count налаштувань';
  }

  @override
  String get adminSearchNoResults => 'Налаштувань не знайдено';

  @override
  String get adminSearchClear => 'Очистити пошук';

  @override
  String get adminUnsavedChanges => 'Незбережені зміни';

  @override
  String get adminDiscard => 'Відхилити';

  @override
  String get adminLeaveTitle => 'Відхилити незбережені зміни?';

  @override
  String get adminLeaveMessage => 'Зміни на цій сторінці ще не збережено.';

  @override
  String get adminKeepEditing => 'Продовжити редагування';

  @override
  String get adminDashboardLoadFailed =>
      'Не вдалося завантажити інформаційну панель';

  @override
  String get adminMediaOverview => 'Огляд ЗМІ';

  @override
  String get adminMediaTotalsError =>
      'Не вдалося завантажити загальні дані сервера.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Короткий огляд того, скільки вмісту розміщено на цьому сервері.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Доступні оновлення плагінів: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Плагіни, що потребують перезапуску: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Невдалі заплановані завдання: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Розповсюдження ЗМІ';

  @override
  String get analyticsVideoCodecs => 'Відеокодеки';

  @override
  String get analyticsAudioCodecs => 'Аудіокодеки';

  @override
  String get analyticsContainers => 'Контейнери';

  @override
  String get analyticsTopGenres => 'Найкращі жанри';

  @override
  String get analyticsReleaseYears => 'Роки випуску';

  @override
  String get analyticsContentRatings => 'Рейтинги вмісту';

  @override
  String get analyticsRuntimeBuckets => 'Відра часу виконання';

  @override
  String get analyticsFileFormats => 'Формати файлів';

  @override
  String get analyticsNoData => 'Немає даних.';

  @override
  String get adminServerInfo => 'Інформація про сервер';

  @override
  String get adminRestartPending => 'Очікується перезапуск';

  @override
  String get adminServerPaths => 'Шляхи до сервера';

  @override
  String get adminServerActions => 'Дії сервера';

  @override
  String get adminRestartServer => 'Перезапустіть сервер';

  @override
  String get adminShutdownServer => 'Вимкнути сервер';

  @override
  String get adminLibraryScanStarted => 'Розпочато сканування бібліотеки';

  @override
  String errorGeneric(String error) {
    return 'Помилка: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Триває перезавантаження сервера';

  @override
  String get adminServerRebootMessage =>
      'Триває перезавантаження сервера, перезапустіть Moonfin';

  @override
  String get adminActiveSessions => 'Активні сесії';

  @override
  String get adminSessionsLoadFailed => 'Не вдалося завантажити сеанси';

  @override
  String get adminNoActiveSessions => 'Немає активних сеансів';

  @override
  String get adminRecentActivity => 'Останні дії';

  @override
  String get adminNoRecentActivity => 'Немає останніх дій';

  @override
  String adminCommandFailed(String error) {
    return 'Не вдалося виконати команду: $error';
  }

  @override
  String get adminSendMessage => 'Надіслати повідомлення';

  @override
  String get adminMessageTextHint => 'Текст повідомлення';

  @override
  String get adminSetVolume => 'Встановити гучність';

  @override
  String get sessionPrev => 'попередня';

  @override
  String get sessionRewind => 'Перемотати назад';

  @override
  String get sessionForward => 'Вперед';

  @override
  String get sessionNext => 'Далі';

  @override
  String get sessionVolumeDown => 'том –';

  @override
  String get sessionVolumeUp => 'Гучність +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Зараз грає';

  @override
  String get volume => 'Гучність';

  @override
  String get actions => 'Дії';

  @override
  String get videoCodec => 'Відеокодек';

  @override
  String get audioCodec => 'Аудіокодек';

  @override
  String get hwAccel => 'Апаратне прискорення';

  @override
  String get completion => 'Завершення';

  @override
  String get adminClearDates => 'Чіткі дати';

  @override
  String get adminActivitySeverityAll => 'Усі рівні';

  @override
  String get adminActivityDateRange => 'Діапазон дат';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Не вдалося завантажити журнал активності: $error';
  }

  @override
  String get adminNoActivityEntries => 'Немає записів про діяльність';

  @override
  String get adminEditDeviceName => 'Змінити назву пристрою';

  @override
  String get adminCustomName => 'Спеціальна назва';

  @override
  String get adminDeviceNameUpdated => 'Назву пристрою оновлено';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Не вдалося оновити пристрій: $error';
  }

  @override
  String get adminDeleteDevice => 'Видалити пристрій';

  @override
  String get adminDeviceDeleted => 'Пристрій видалено';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Не вдалося видалити пристрій: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Видалити пристрій «$name»? Користувачеві доведеться знову увійти на цьому пристрої.';
  }

  @override
  String get adminDeleteAllDevices => 'Видалити всі пристрої';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Видалити $count пристроїв? Відповідним користувачам доведеться увійти знову. Вашого поточного пристрою це не стосується.';
  }

  @override
  String get adminDevicesDeletedAll => 'Пристрої видалено';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Деякі пристрої видалено; $count видалити не вдалося.';
  }

  @override
  String get adminDevicesLoadFailed => 'Не вдалося завантажити пристрої';

  @override
  String get adminSearchDevices => 'Пошук пристроїв';

  @override
  String get adminThisDevice => 'Цей пристрій';

  @override
  String get adminEditName => 'Редагувати назву';

  @override
  String get adminLibrariesLoadFailed => 'Не вдалося завантажити бібліотеки';

  @override
  String get adminNoLibraries => 'Бібліотеки не налаштовано';

  @override
  String get adminScanAllLibraries => 'Сканувати всі бібліотеки';

  @override
  String get adminAddLibrary => 'Додати бібліотеку';

  @override
  String adminScanFailed(String error) {
    return 'Не вдалося почати сканування: $error';
  }

  @override
  String get adminRenameLibrary => 'Перейменувати бібліотеку';

  @override
  String get adminNewName => 'Нова назва';

  @override
  String adminLibraryRenamed(String name) {
    return 'Бібліотеку перейменовано на «$name»';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Не вдалося перейменувати: $error';
  }

  @override
  String get adminDeleteLibrary => 'Видалити бібліотеку';

  @override
  String adminLibraryDeleted(String name) {
    return 'Бібліотеку «$name» видалено';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Не вдалося видалити бібліотеку: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Не вдалося додати шлях: $error';
  }

  @override
  String get adminRemovePath => 'Видалити шлях';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Видалити «$path» з цієї бібліотеки?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Не вдалося видалити шлях: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Не вдалося завантажити бібліотеку';

  @override
  String get adminNoMediaPaths => 'Шляхи носіїв не налаштовано';

  @override
  String get adminAddPath => 'Додати шлях';

  @override
  String get adminBrowseFilesystem => 'Огляд файлової системи сервера:';

  @override
  String get adminPreferredMetadataLanguage => 'Бажана мова метаданих';

  @override
  String get adminMetadataLanguageHint => 'напр. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Код країни метаданих';

  @override
  String get adminMetadataCountryHint => 'напр. США, Німеччина, Франція';

  @override
  String get adminLibraryTabPaths => 'Шляхи';

  @override
  String get adminLibraryTabOptions => 'Параметри';

  @override
  String get adminLibraryTabDownloaders => 'Завантажувачі';

  @override
  String get adminLibMetadataSavers => 'Збереження метаданих';

  @override
  String get adminLibSubtitleDownloaders => 'Завантажувачі субтитрів';

  @override
  String get adminLibLyricDownloaders => 'Завантажувачі текстів пісень';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Завантажувачі метаданих: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Джерела зображень: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Цей сервер не надає завантажувачів для цього типу бібліотеки.';

  @override
  String get adminLibrarySectionGeneral => 'Загальні';

  @override
  String get adminLibrarySectionMetadata => 'Метадані';

  @override
  String get adminLibrarySectionEmbedded => 'Вбудована інформація';

  @override
  String get adminLibrarySectionSubtitles => 'Субтитри';

  @override
  String get adminLibrarySectionImages => 'Зображення';

  @override
  String get adminLibrarySectionSeries => 'Серіали';

  @override
  String get adminLibrarySectionMusic => 'Музика';

  @override
  String get adminLibrarySectionMovies => 'Фільми';

  @override
  String get adminLibRealtimeMonitor => 'Увімкнути моніторинг у реальному часі';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Виявляти зміни файлів і обробляти їх автоматично.';

  @override
  String get adminLibEnablePhotos => 'Показувати фотографії';

  @override
  String get adminLibSaveLocalMetadata => 'Зберігати обкладинки в теках медіа';

  @override
  String get adminLibRefreshInterval => 'Автоматичне оновлення метаданих';

  @override
  String get adminLibRefreshNever => 'Ніколи';

  @override
  String get adminLibDefault => 'Типово';

  @override
  String get adminLibDisplayTitle => 'Відображення';

  @override
  String get adminLibDisplaySection => 'Відображення бібліотеки';

  @override
  String get adminLibFolderView =>
      'Показувати вигляд тек для звичайних медіатек';

  @override
  String get adminLibSpecialsInSeasons =>
      'Показувати спецвипуски в сезонах, у яких вони виходили';

  @override
  String get adminLibGroupMovies => 'Групувати фільми в колекції';

  @override
  String get adminLibGroupShows => 'Групувати серіали в колекції';

  @override
  String get adminLibExternalSuggestions =>
      'Показувати зовнішній вміст у пропозиціях';

  @override
  String get adminLibDateAddedSection => 'Поведінка дати додавання';

  @override
  String get adminLibDateAddedLabel => 'Використовувати дату додавання з';

  @override
  String get adminLibDateAddedImport => 'Дата сканування до бібліотеки';

  @override
  String get adminLibDateAddedFile => 'Дата створення файлу';

  @override
  String get adminLibMetadataTitle => 'Метадані та зображення';

  @override
  String get adminLibMetadataLangSection => 'Бажана мова метаданих';

  @override
  String get adminLibChaptersSection => 'Розділи';

  @override
  String get adminLibDummyChapterDuration =>
      'Тривалість фіктивних розділів (секунди)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Довжина розділів, що генеруються для медіа без них. Установіть 0, щоб вимкнути.';

  @override
  String get adminLibChapterImageResolution =>
      'Роздільна здатність зображень розділів';

  @override
  String get adminLibNfoTitle => 'Налаштування NFO';

  @override
  String get adminLibNfoHelp =>
      'Метадані NFO сумісні з Kodi та подібними клієнтами. Налаштування застосовуються до всіх бібліотек, які зберігають метадані NFO.';

  @override
  String get adminLibKodiUser =>
      'Користувач, для якого зберігати дані перегляду у файлах NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Зберігати шляхи до зображень у файлах NFO';

  @override
  String get adminLibPathSubstitution =>
      'Увімкнути заміну шляхів для шляхів зображень NFO';

  @override
  String get adminLibExtraThumbs =>
      'Копіювати зображення extrafanart до теки extrathumbs';

  @override
  String get adminLibNone => 'Немає';

  @override
  String adminLibRefreshDays(int days) {
    return '$days днів';
  }

  @override
  String get adminLibEmbeddedTitles => 'Використовувати вбудовані назви';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Використовувати вбудовані назви для додаткових матеріалів';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Використовувати вбудовану інформацію про епізоди';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Дозволити вбудовані субтитри';

  @override
  String get adminLibEmbeddedAllowAll => 'Дозволити всі';

  @override
  String get adminLibEmbeddedAllowText => 'Лише текстові';

  @override
  String get adminLibEmbeddedAllowImage => 'Лише графічні';

  @override
  String get adminLibEmbeddedAllowNone => 'Немає';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Пропускати завантаження, якщо є вбудовані субтитри';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Пропускати завантаження, якщо аудіодоріжка збігається з мовою завантаження';

  @override
  String get adminLibRequirePerfectMatch => 'Вимагати точний збіг субтитрів';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Зберігати субтитри в теках медіа';

  @override
  String get adminLibChapterImageExtraction => 'Витягувати зображення розділів';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Витягувати зображення розділів під час сканування бібліотеки';

  @override
  String get adminLibTrickplayExtraction =>
      'Увімкнути витягування зображень trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Витягувати зображення trickplay під час сканування бібліотеки';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Зберігати зображення trickplay у теках медіа';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Автоматично об\'єднувати серіали, розподілені між кількома теками';

  @override
  String get adminLibSeasonZeroName => 'Назва нульового сезону';

  @override
  String get adminLibLufsScan =>
      'Увімкнути сканування LUFS для нормалізації гучності';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Віддавати перевагу нестандартному тегу виконавців';

  @override
  String get adminLibAutoAddToCollection =>
      'Автоматично додавати фільми до колекцій';

  @override
  String get adminLibraryNameRequired => 'Потрібно вказати назву бібліотеки';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Не вдалося створити бібліотеку: $error';
  }

  @override
  String get adminLibraryName => 'Назва бібліотеки';

  @override
  String get adminSelectedPaths => 'Вибрані шляхи:';

  @override
  String get adminCreateLibrary => 'Створити бібліотеку';

  @override
  String get paths => 'Шляхи:';

  @override
  String get adminDisableUser => 'Вимкнути користувача';

  @override
  String get adminEnableUser => 'Увімкнути користувача';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Вимкнути $name? Користувач не зможе увійти.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Увімкнути $name? Користувач знову зможе увійти.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Користувача «$name» вимкнено';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Користувача «$name» увімкнено';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Не вдалося оновити політику користувача: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Не вдалося завантажити користувачів';

  @override
  String get adminSearchUsers => 'Пошук користувачів';

  @override
  String get adminEditUser => 'Редагувати користувача';

  @override
  String get adminAddUser => 'Додати користувача';

  @override
  String adminUserCreateFailed(String error) {
    return 'Не вдалося створити користувача: $error';
  }

  @override
  String get adminCreateUser => 'Створити користувача';

  @override
  String get adminPasswordOptional => 'Пароль (необов\'язково)';

  @override
  String get adminUsernameRequired => 'Ім\'я користувача не може бути пустим';

  @override
  String adminSaveFailed(String error) {
    return 'Не вдалося зберегти: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Паролі не збігаються';

  @override
  String adminFailed(String error) {
    return 'Помилка: $error';
  }

  @override
  String get adminUserLoadFailed => 'Не вдалося завантажити користувача';

  @override
  String get adminDeleteUser => 'Видалити користувача';

  @override
  String get admin => 'адмін';

  @override
  String get adminFullAccessWarning =>
      'Адміністратори мають повний доступ до сервера. Даруйте з обережністю.';

  @override
  String get administrator => 'Адміністратор';

  @override
  String get adminHiddenUser => 'Прихований користувач';

  @override
  String get adminAllowMediaPlayback => 'Дозволити відтворення медіа';

  @override
  String get adminAllowAudioTranscoding => 'Дозволити перекодування аудіо';

  @override
  String get adminAllowVideoTranscoding => 'Дозволити перекодування відео';

  @override
  String get adminAllowRemuxing => 'Дозволити повторне мультиплексування';

  @override
  String get adminForceRemoteTranscoding =>
      'Примусове перекодування віддаленого джерела';

  @override
  String get adminAllowContentDownloading => 'Дозволити завантаження вмісту';

  @override
  String get adminAllowPublicSharing => 'Дозволити публічний доступ';

  @override
  String get adminAllowRemoteControl =>
      'Дозволити дистанційне керування іншими користувачами';

  @override
  String get adminAllowSharedDeviceControl =>
      'Дозволити спільне керування пристроєм';

  @override
  String get adminAllowRemoteAccess => 'Дозволити віддалений доступ';

  @override
  String get adminLeaveEmptyNoLimit => 'Залиште порожнім, щоб не було обмежень';

  @override
  String get adminMaxActiveSessions => 'Максимальна кількість активних сесій';

  @override
  String get adminAllowLiveTvAccess =>
      'Дозволити доступ до прямого телебачення';

  @override
  String get adminAllowLiveTvManagement =>
      'Дозволити керування ТБ у прямому ефірі';

  @override
  String get adminAllowCollectionManagement => 'Дозволити керування колекцією';

  @override
  String get adminAllowSubtitleManagement => 'Дозволити керування субтитрами';

  @override
  String get adminAllowLyricManagement => 'Дозволити керування текстами';

  @override
  String get adminEnableAllLibraryAccess =>
      'Увімкнути доступ до всіх бібліотек';

  @override
  String get adminChangePassword => 'Змінити пароль';

  @override
  String get adminNewPassword => 'Новий пароль';

  @override
  String get adminConfirmPassword => 'Підтвердьте пароль';

  @override
  String get adminSetPassword => 'Встановити пароль';

  @override
  String get adminResetPassword => 'Скинути пароль';

  @override
  String get adminPasswordReset => 'Скидання пароля';

  @override
  String get adminPasswordUpdated => 'Пароль оновлено';

  @override
  String get adminUserSettings => 'Налаштування користувача';

  @override
  String get adminLibraryAccess => 'Доступ до бібліотеки';

  @override
  String get adminEnableAllDevices => 'Увімкніть доступ до всіх пристроїв';

  @override
  String get adminEnableAllChannels => 'Увімкнути доступ до всіх каналів';

  @override
  String get adminParentalControl => 'Батьківський контроль';

  @override
  String get adminMaxParentalRating =>
      'Максимальний дозволений віковий рейтинг';

  @override
  String get adminMaxParentalRatingHint =>
      'Вміст із вищим рейтингом буде приховано від цього користувача.';

  @override
  String get adminParentalRatingNone => 'Немає';

  @override
  String get adminBlockUnratedItems =>
      'Блокувати елементи без рейтингу або з нерозпізнаним рейтингом';

  @override
  String get adminUnratedBook => 'Книги';

  @override
  String get adminUnratedChannelContent => 'Канали';

  @override
  String get adminUnratedLiveTvChannel => 'Пряме телебачення';

  @override
  String get adminUnratedMovie => 'Фільми';

  @override
  String get adminUnratedMusic => 'Музика';

  @override
  String get adminUnratedTrailer => 'Трейлери';

  @override
  String get adminUnratedSeries => 'Серіали';

  @override
  String get adminAccessSchedules => 'Розклади доступу';

  @override
  String get adminAccessSchedulesHint =>
      'Дозволяти доступ лише в зазначені нижче години. Якщо розклад не задано, доступ дозволено цілодобово.';

  @override
  String get adminAddSchedule => 'Додати розклад';

  @override
  String get adminScheduleDay => 'День';

  @override
  String get adminScheduleStart => 'Початок';

  @override
  String get adminScheduleEnd => 'Кінець';

  @override
  String get adminDayEveryday => 'Щодня';

  @override
  String get adminDayWeekday => 'Будній день';

  @override
  String get adminDayWeekend => 'Вихідні';

  @override
  String get adminDaySunday => 'Неділя';

  @override
  String get adminDayMonday => 'Понеділок';

  @override
  String get adminDayTuesday => 'Вівторок';

  @override
  String get adminDayWednesday => 'Середа';

  @override
  String get adminDayThursday => 'Четвер';

  @override
  String get adminDayFriday => 'П\'ятниця';

  @override
  String get adminDaySaturday => 'Субота';

  @override
  String get adminAllowedTags => 'Дозволені теги';

  @override
  String get adminAllowedTagsHint =>
      'Показується лише вміст із цими тегами. Залиште порожнім, щоб дозволити все.';

  @override
  String get adminBlockedTags => 'Заблоковані теги';

  @override
  String get adminBlockedTagsHint =>
      'Вміст із цими тегами приховано від цього користувача.';

  @override
  String get adminAddTag => 'Додати тег';

  @override
  String get adminAuthProvider => 'Постачальник автентифікації';

  @override
  String get adminPasswordResetProvider => 'Постачальник скидання пароля';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Максимум невдалих спроб входу до блокування';

  @override
  String get adminLoginAttemptsHint =>
      'Установіть 0 для типового значення або -1, щоб вимкнути блокування.';

  @override
  String get adminSyncPlayAccess => 'Доступ до SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Дозволити створювати групи та приєднуватися до них';

  @override
  String get adminSyncPlayJoin => 'Дозволити приєднуватися до груп';

  @override
  String get adminSyncPlayNone => 'Без доступу';

  @override
  String get adminContentDeletionFolders => 'Дозволити видалення вмісту з';

  @override
  String get adminResetPasswordWarning =>
      'Це видалить пароль. Користувач зможе увійти без пароля.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Сервер повернув HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Ви впевнені, що хочете видалити $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Користувача «$name» видалено';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Не вдалося видалити користувача: $error';
  }

  @override
  String get adminCreateApiKey => 'Створити ключ API';

  @override
  String get adminAppName => 'Назва програми';

  @override
  String get adminApiKeyCreated => 'Ключ API створено';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ключ успішно створено. Сервер не повернув маркер. Перевірте ключі API сервера.';

  @override
  String get adminKeyCopied => 'Ключ скопійовано в буфер обміну';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Не вдалося створити ключ: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'У відповіді сервера відсутній маркер ключа';

  @override
  String get adminRevokeApiKey => 'Відкликати ключ API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Відкликати ключ для $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Ключ API відкликано';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Не вдалося відкликати ключ: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Не вдалося завантажити ключі API';

  @override
  String get adminApiKeysTitle => 'Ключі API';

  @override
  String get adminCreateKey => 'Створити ключ';

  @override
  String get adminNoApiKeys => 'Ключі API не знайдено';

  @override
  String get adminUnknownApp => 'Невідомий додаток';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Токен: $token\\nСтворено: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Створити резервну копію';

  @override
  String get adminBackupDatabase => 'База даних';

  @override
  String get adminBackupDatabaseAlways => 'Завжди включено';

  @override
  String get adminBackupMetadata => 'Метадані';

  @override
  String get adminBackupSubtitles => 'Субтитри';

  @override
  String get adminBackupTrickplay => 'Зображення trickplay';

  @override
  String get adminCreatingBackup => 'Створення резервної копії...';

  @override
  String get adminBackupCreated => 'Резервну копію створено успішно';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Не вдалося створити резервну копію: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Резервний шлях відсутній у відповіді сервера';

  @override
  String adminBackupManifest(String name) {
    return 'Маніфест: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Не вдалося завантажити маніфест: $error';
  }

  @override
  String get adminConfirmRestore => 'Підтвердити відновлення';

  @override
  String get adminRestoringBackup => 'Відновлення резервної копії...';

  @override
  String adminRestoreFailed(String error) {
    return 'Не вдалося відновити з резервної копії: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Не вдалося завантажити резервні копії';

  @override
  String get adminCreateBackup => 'Створити резервну копію';

  @override
  String get adminNoBackups => 'Резервні копії не знайдено';

  @override
  String get adminViewDetails => 'Переглянути деталі';

  @override
  String get restore => 'Відновити';

  @override
  String get adminLogsLoadFailed => 'Не вдалося завантажити журнали сервера';

  @override
  String get adminNoLogFiles => 'Файли журналів не знайдено';

  @override
  String get adminLogCopied => 'Журнал скопійовано в буфер обміну';

  @override
  String get adminSaveLogFile => 'Зберегти файл журналу';

  @override
  String adminSavedTo(String path) {
    return 'Збережено до $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Не вдалося зберегти файл: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Не вдалося завантажити $fileName';
  }

  @override
  String get adminSearchInLog => 'Пошук в журналі';

  @override
  String get adminNoMatchingLines => 'Немає відповідних рядків';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Не вдалося завантажити завдання: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Запланованих завдань не знайдено';

  @override
  String get adminNoTasksMatchFilter =>
      'Жодне завдання не відповідає поточному фільтру';

  @override
  String adminTaskStartFailed(String error) {
    return 'Не вдалося запустити завдання: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Не вдалося зупинити завдання: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Не вдалося завантажити завдання: $error';
  }

  @override
  String get adminRunNow => 'Біжи зараз';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Не вдалося видалити тригер: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Не вдалося додати тригер: $error';
  }

  @override
  String get adminLastExecution => 'Остання страта';

  @override
  String get adminTriggers => 'Тригери';

  @override
  String get adminAddTrigger => 'Додати тригер';

  @override
  String get adminNoTriggers => 'Тригери не налаштовано';

  @override
  String get adminTriggerType => 'Тип тригера';

  @override
  String get adminNoLimit => 'Без обмежень';

  @override
  String adminHours(String hours) {
    return '$hours год';
  }

  @override
  String get adminDayOfWeek => 'День тижня';

  @override
  String get adminSearchPlugins => 'Пошук плагінів...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Не вдалося перемкнути плагін: $error';
  }

  @override
  String get adminUninstallPlugin => 'Видалити плагін';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Ви впевнені, що хочете видалити «$name»?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Не вдалося видалити плагін: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Не вдалося встановити пакет: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Не вдалося встановити оновлення: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Не вдалося завантажити плагіни: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Жоден плагін не відповідає вашому пошуку';

  @override
  String get adminNoPluginsInstalled => 'Плагіни не встановлено';

  @override
  String adminInstallUpdate(String version) {
    return 'Встановити оновлення (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Не вдалося завантажити каталог: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Немає пакетів, що відповідають вашому запиту';

  @override
  String get adminNoPackagesAvailable => 'Немає доступних пакетів';

  @override
  String get adminExperimentalIntegration => 'Експериментальна інтеграція';

  @override
  String get adminExperimentalWarning =>
      'Інтеграція налаштувань плагіна все ще експериментальна. Деякі сторінки налаштувань можуть не відображатися належним чином.';

  @override
  String get continueAction => 'Продовжити';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '«$name» буде видалено після перезапуску сервера';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Не вдалося видалити: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Оновлення «$name» до v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Не вдалося завантажити плагін: $error';
  }

  @override
  String get adminPluginNotFound => 'Плагін не знайдено';

  @override
  String adminPluginVersion(String version) {
    return 'Версія $version';
  }

  @override
  String get adminEnablePlugin => 'Увімкнути плагін';

  @override
  String get adminPluginSettingsPage => 'Сторінка налаштувань плагіна';

  @override
  String get adminRevisionHistory => 'Історія версій';

  @override
  String get adminNoChangelog => 'Немає журналу змін.';

  @override
  String get adminRemoveRepository => 'Видалити репозиторій';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Ви впевнені, що хочете видалити «$name»?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Не вдалося зберегти репозиторії: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Не вдалося завантажити репозиторії: $error';
  }

  @override
  String get adminRepositoryNameHint => 'напр. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'URL-адреса сховища';

  @override
  String get adminAddEntry => 'Додати запис';

  @override
  String get adminInvalidUrl => 'Недійсний URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Не вдалося завантажити налаштування плагіна: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Не вдалося відкрити $uri';
  }

  @override
  String get adminOpenInBrowser => 'Відкрити в браузері';

  @override
  String get adminOpenExternally => 'Відкритий зовні';

  @override
  String get adminGeneralSettings => 'Загальні налаштування';

  @override
  String get adminServerName => 'Ім\'я сервера';

  @override
  String get adminPreferredMetadataCountry => 'Бажана країна метаданих';

  @override
  String get adminCachePath => 'Шлях до кешу';

  @override
  String get adminMetadataPath => 'Шлях метаданих';

  @override
  String get adminLibraryScanConcurrency =>
      'Паралельність сканування бібліотеки';

  @override
  String get adminParallelImageEncodingLimit =>
      'Ліміт паралельного кодування зображень';

  @override
  String get adminSlowResponseThreshold => 'Поріг повільної реакції (мс)';

  @override
  String get adminBrandingLoadFailed =>
      'Не вдалося завантажити налаштування брендингу';

  @override
  String get adminLoginDisclaimer => 'Відмова від входу';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML, що відображається під формою входу';

  @override
  String get adminCustomCss => 'Спеціальний CSS';

  @override
  String get adminCustomCssHint =>
      'Спеціальний CSS, застосований до веб-інтерфейсу';

  @override
  String get adminEnableSplashScreen => 'Увімкнути заставку';

  @override
  String get adminStreamingLoadFailed =>
      'Не вдалося завантажити налаштування потокового передавання';

  @override
  String get adminStreamingDescription =>
      'Встановіть глобальні обмеження потокової швидкості для віддалених з’єднань.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Ліміт бітрейту віддаленого клієнта (Мбіт/с)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Залиште порожнім або 0 для необмеженого';

  @override
  String get adminPlaybackLoadFailed =>
      'Не вдалося завантажити налаштування відтворення';

  @override
  String get adminHardwareAcceleration => 'Апаратне прискорення';

  @override
  String get adminVaapiDevice => 'Пристрій VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Увімкнути апаратне кодування';

  @override
  String get adminEnableHardwareDecoding =>
      'Увімкнути апаратне декодування для:';

  @override
  String get adminEncodingThreads => 'Кодування потоків';

  @override
  String get adminAutomatic => '0 = автоматичний';

  @override
  String get adminTranscodingTempPath => 'Тимчасовий шлях перекодування';

  @override
  String get adminEnableFallbackFont => 'Увімкнути резервний шрифт';

  @override
  String get adminFallbackFontPath => 'Резервний шлях шрифту';

  @override
  String get adminAllowSegmentDeletion => 'Дозволити видалення сегмента';

  @override
  String get adminSegmentKeepSeconds => 'Тримання сегмента (секунди)';

  @override
  String get adminThrottleBuffering => 'Буферізація дросельної заслінки';

  @override
  String get adminTrickplayLoadFailed =>
      'Не вдалося завантажити налаштування Trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Увімкніть апаратне прискорення';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Увімкнути вилучення лише ключових кадрів';

  @override
  String get adminKeyFrameSubtitle => 'Швидше, але нижча точність';

  @override
  String get adminScanBehavior => 'Поведінка сканування';

  @override
  String get adminProcessPriority => 'Пріоритет процесу';

  @override
  String get adminImageSettings => 'Налаштування зображення';

  @override
  String get adminIntervalMs => 'Інтервал (мс)';

  @override
  String get adminCaptureFrameSubtitle => 'Як часто знімати кадри';

  @override
  String get adminWidthResolutions => 'Роздільна здатність по ширині';

  @override
  String get adminTileWidth => 'Ширина плитки';

  @override
  String get adminTileHeight => 'Висота плитки';

  @override
  String get adminQualitySubtitle =>
      'Менші значення = краща якість, більші файли';

  @override
  String get adminProcessThreads => 'Обробляти потоки';

  @override
  String get adminResumeLoadFailed =>
      'Не вдалося завантажити налаштування відновлення';

  @override
  String get adminResumeDescription =>
      'Налаштуйте, коли вміст слід позначати як частково або повністю відтворений.';

  @override
  String get adminMinResumePercentage => 'Мінімальний відсоток резюме';

  @override
  String get adminMinResumeSubtitle =>
      'Вміст має бути відтворено понад цей відсоток, щоб зберегти прогрес';

  @override
  String get adminMaxResumePercentage => 'Максимальний відсоток резюме';

  @override
  String get adminMaxResumeSubtitle =>
      'Вміст вважається повністю відтвореним після цього відсотка';

  @override
  String get adminMinResumeDuration =>
      'Мінімальна тривалість відновлення (секунди)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Елементи, коротші за цей, не можна відновити';

  @override
  String get adminMinAudiobookResume =>
      'Мінімальний відсоток резюме аудіокниги';

  @override
  String get adminMaxAudiobookResume =>
      'Максимальний відсоток відновлення аудіокниги';

  @override
  String get adminNetworkingLoadFailed =>
      'Не вдалося завантажити налаштування мережі';

  @override
  String get adminNetworkingWarning =>
      'Зміни мережевих налаштувань можуть потребувати перезапуску сервера.';

  @override
  String get adminEnableRemoteAccess => 'Увімкнути віддалений доступ';

  @override
  String get ports => 'Порти';

  @override
  String get adminHttpPort => 'порт HTTP';

  @override
  String get adminHttpsPort => 'Порт HTTPS';

  @override
  String get adminPublicHttpsPort => 'Загальнодоступний порт HTTPS';

  @override
  String get adminBaseUrl => 'Базовий URL';

  @override
  String get adminBaseUrlHint => 'напр. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Увімкніть HTTPS';

  @override
  String get adminLocalNetwork => 'Локальна мережа';

  @override
  String get adminLocalNetworkAddresses => 'Адреси локальної мережі';

  @override
  String get adminKnownProxies => 'Відомі проксі';

  @override
  String get adminRemoteIpFilter => 'Віддалений IP-фільтр';

  @override
  String get adminRemoteIpFilterEntries => 'Віддалений IP-фільтр';

  @override
  String get adminCertificatePath => 'Шлях сертифіката';

  @override
  String get whitelist => 'Білий список';

  @override
  String get blacklist => 'Чорний список';

  @override
  String get notSet => 'Не встановлено';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Не вдалося завантажити метадані: $error';
  }

  @override
  String get adminRefreshMetadata => 'Оновити метадані';

  @override
  String get recursive => 'рекурсивний';

  @override
  String get adminReplaceAllMetadata => 'Замінити всі метадані';

  @override
  String get adminMetadataRefreshRequested =>
      'Надіслано запит на оновлення метаданих';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Не вдалося оновити метадані: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Віддалених збігів не знайдено';

  @override
  String get adminRemoteResults => 'Віддалені результати';

  @override
  String get adminRemoteMetadataApplied => 'Застосовано віддалені метадані';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Помилка віддаленого пошуку: $error';
  }

  @override
  String get adminUpdateContentType => 'Оновити тип вмісту';

  @override
  String get adminContentType => 'Тип вмісту';

  @override
  String get adminContentTypeUpdated => 'Оновлено тип вмісту';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Не вдалося оновити тип вмісту: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Не вдалося завантажити редактор метаданих';

  @override
  String get adminNoPeopleEntries => 'Немає записів людей';

  @override
  String get adminNoExternalIds => 'Немає зовнішніх ідентифікаторів';

  @override
  String adminImageUpdated(String imageType) {
    return 'Зображення $imageType оновлено';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Не вдалося завантажити зображення: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Непідтримуваний формат зображення';

  @override
  String get adminImageReadFailed => 'Не вдалося прочитати вибране зображення';

  @override
  String adminImageUploaded(String imageType) {
    return 'Зображення $imageType вивантажено';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Не вдалося вивантажити зображення: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Видалити зображення $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Зображення $imageType видалено';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Не вдалося видалити зображення: $error';
  }

  @override
  String get adminAllProviders => 'Всі провайдери';

  @override
  String get adminNoRemoteImages => 'Віддалених зображень не знайдено';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Не вдалося виявити тюнери: $error';
  }

  @override
  String get adminTunerTypeM3u => 'Тюнер M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Файл або URL';

  @override
  String get adminTunerIpAddress => 'IP-адреса тюнера';

  @override
  String get adminTunerFriendlyName => 'Зрозуміла назва';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Ліміт одночасних підключень';

  @override
  String get adminTunerCountHelp =>
      'Максимальна кількість потоків, які тюнер дозволяє одночасно. Установіть 0 для необмеженої кількості.';

  @override
  String get adminTunerFallbackBitrate =>
      'Резервний максимальний бітрейт потоку';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Імпортувати лише улюблені канали';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Дозволити апаратне транскодування';

  @override
  String get adminTunerAllowFmp4 => 'Дозволити контейнер транскодування fMP4';

  @override
  String get adminTunerAllowStreamSharing =>
      'Дозволити спільне використання потоку';

  @override
  String get adminTunerEnableStreamLooping => 'Увімкнути зациклення потоку';

  @override
  String get adminTunerIgnoreDts => 'Ігнорувати DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Читати вхідний потік із власною частотою кадрів';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Файл або URL';

  @override
  String get adminXmltvMoviePrefix => 'Префікс фільмів';

  @override
  String get adminXmltvMovieCategories => 'Категорії фільмів';

  @override
  String get adminXmltvCategoriesHelp =>
      'Розділяйте кілька категорій вертикальною рискою.';

  @override
  String get adminXmltvKidsCategories => 'Дитячі категорії';

  @override
  String get adminXmltvNewsCategories => 'Категорії новин';

  @override
  String get adminXmltvSportsCategories => 'Спортивні категорії';

  @override
  String get adminSdUsername => 'Ім\'я користувача';

  @override
  String get adminSdPassword => 'Пароль';

  @override
  String get adminSdCountry => 'Країна';

  @override
  String get adminSdCountrySelect => 'Виберіть країну';

  @override
  String get adminSdPostalCode => 'Поштовий індекс';

  @override
  String get adminEnableAllTuners => 'Увімкнути всі тюнери';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Не вдалося видалити тюнер: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Не вдалося видалити постачальника: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Шлях запису серії';

  @override
  String get adminMovieRecordingPath => 'Шлях для запису фільмів';

  @override
  String get adminGuideDaysAuto => 'Автоматично';

  @override
  String get adminRecordingPostProcessor => 'Шлях до програми постобробки';

  @override
  String get adminRecordingPostProcessorArgs => 'Аргументи постобробника';

  @override
  String get adminSaveRecordingNfo => 'Зберігати метадані NFO для записів';

  @override
  String get adminSaveRecordingImages => 'Зберігати зображення записів';

  @override
  String get adminLiveTvSectionPaths => 'Шляхи для записів';

  @override
  String get adminLiveTvSectionPostProcessing => 'Постобробка';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Не вдалося зберегти налаштування: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Не вдалося завантажити адміністрування Live TV';

  @override
  String get adminTunerDevices => 'Пристрої тюнера';

  @override
  String get adminNoTunerHosts => 'Немає налаштованих хостів тюнера';

  @override
  String get adminGuideProviders => 'Постачальники посібників';

  @override
  String get adminGuideRefreshStarted =>
      'Оновлення даних телепрограми розпочато';

  @override
  String get adminGuideRefreshUnavailable =>
      'Завдання оновлення телепрограми недоступне на цьому сервері.';

  @override
  String get adminNoListingProviders =>
      'Немає налаштованих постачальників лістингу';

  @override
  String get adminSettingsSaved => 'Налаштування збережено';

  @override
  String get adminBackupsNotAvailable =>
      'Резервне копіювання недоступне на цій версії сервера.';

  @override
  String get adminRestoreWarning1 =>
      'Під час відновлення ВСІ поточні дані сервера буде замінено даними резервної копії.';

  @override
  String get adminRestoreWarning2 =>
      'Поточні налаштування сервера, дані користувачів і бібліотеки буде перезаписано.';

  @override
  String get adminRestoreWarning3 =>
      'Після відновлення сервер перезавантажиться.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Відновити резервну копію $name зараз?';
  }

  @override
  String get adminBackupsTitle => 'Резервні копії';

  @override
  String get adminUnknownDate => 'Невідома дата';

  @override
  String get adminUnnamedBackup => 'Безіменна резервна копія';

  @override
  String get adminApply => 'Застосувати';

  @override
  String get adminLogsTitle => 'Журнали сервера';

  @override
  String get adminLogsNewestFirst => 'Спочатку найновіші';

  @override
  String get adminLogsOldestFirst => 'Спочатку найстаріший';

  @override
  String get adminLogsJustNow => 'Просто зараз';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes хв тому';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours год тому';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days дн тому';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Не вдалося завантажити $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count збігів';
  }

  @override
  String get adminLogViewerNoMatches => 'Немає відповідних рядків';

  @override
  String get adminMetadataEditorTitle => 'Редактор метаданих';

  @override
  String get adminMetadataIdentify => 'Ідентифікувати';

  @override
  String get adminMetadataType => 'Тип';

  @override
  String get adminMetadataDetails => 'Подробиці';

  @override
  String get adminMetadataExternalIds => 'Зовнішні ідентифікатори';

  @override
  String get adminMetadataImages => 'Зображення';

  @override
  String get adminMetadataFieldTitle => 'Назва';

  @override
  String get adminMetadataFieldSortTitle => 'Назва сортування';

  @override
  String get adminMetadataFieldOriginalTitle => 'Оригінальна назва';

  @override
  String get adminMetadataFieldPremiereDate => 'Дата прем\'єри (РРРР-ММ-ДД)';

  @override
  String get adminMetadataFieldEndDate => 'Дата завершення (РРРР-ММ-ДД)';

  @override
  String get adminMetadataFieldProductionYear => 'Рік випуску';

  @override
  String get adminMetadataFieldOfficialRating => 'Офіційний рейтинг';

  @override
  String get adminMetadataFieldCommunityRating => 'Рейтинг спільноти';

  @override
  String get adminMetadataFieldCriticRating => 'Рейтинг критиків';

  @override
  String get adminMetadataFieldCustomRating => 'Власний рейтинг';

  @override
  String get adminMetadataFieldTagline => 'Слоган';

  @override
  String get adminMetadataFieldOverview => 'Огляд';

  @override
  String get adminMetadataFieldDisplayOrder => 'Порядок відображення';

  @override
  String get adminMetadataDisplayOrderAired => 'Ефірний';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Дата першого показу';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Абсолютний';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Цифровий реліз';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Сюжетна арка';

  @override
  String get adminMetadataDisplayOrderProduction => 'Виробничий';

  @override
  String get adminMetadataDisplayOrderTv => 'телевізор';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Альтернативний';

  @override
  String get adminMetadataDisplayOrderRegional => 'Регіональний';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Альтернативний DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Дата зміни';

  @override
  String get adminMetadataDisplayOrderSortName => 'Назва для сортування';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Дата виходу';

  @override
  String get adminMetadataSettings => 'Налаштування метаданих';

  @override
  String get adminMetadataDownloadLanguage => 'Бажана мова завантаження';

  @override
  String get adminMetadataCountryRegion => 'Країна/регіон';

  @override
  String get adminMetadataInheritHelp =>
      'Залиште «За замовчуванням», щоб успадкувати налаштування батьківського елемента або стандартне значення сервера.';

  @override
  String get adminMetadataField3DFormat => 'Формат 3D';

  @override
  String get adminMetadataPersonKindActor => 'Актор';

  @override
  String get adminMetadataPersonKindDirector => 'Режисер';

  @override
  String get adminMetadataPersonKindComposer => 'Композитор';

  @override
  String get adminMetadataPersonKindWriter => 'Сценарист';

  @override
  String get adminMetadataPersonKindGuestStar => 'Запрошена зірка';

  @override
  String get adminMetadataPersonKindProducer => 'Продюсер';

  @override
  String get adminMetadataPersonKindConductor => 'Диригент';

  @override
  String get adminMetadataPersonKindLyricist => 'Автор слів';

  @override
  String get adminMetadataPersonKindArranger => 'Аранжувальник';

  @override
  String get adminMetadataPersonKindEngineer => 'Інженер';

  @override
  String get adminMetadataPersonKindMixer => 'Звукорежисер зведення';

  @override
  String get adminMetadataPersonKindRemixer => 'Реміксер';

  @override
  String get adminMetadataPersonKindCreator => 'Творець';

  @override
  String get adminMetadataPersonKindArtist => 'Виконавець';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Виконавець альбому';

  @override
  String get adminMetadataPersonKindAuthor => 'Автор';

  @override
  String get adminMetadataPersonKindIllustrator => 'Ілюстратор';

  @override
  String get adminMetadataPersonKindPenciller => 'Художник (олівець)';

  @override
  String get adminMetadataPersonKindInker => 'Художник (туш)';

  @override
  String get adminMetadataPersonKindColorist => 'Колорист';

  @override
  String get adminMetadataPersonKindLetterer => 'Шрифтовик';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Художник обкладинки';

  @override
  String get adminMetadataPersonKindEditor => 'Редактор';

  @override
  String get adminMetadataPersonKindTranslator => 'Перекладач';

  @override
  String get adminMetadataPersonKindNarrator => 'Оповідач';

  @override
  String get adminMetadataAirDays => 'Дні показу';

  @override
  String get adminMetadataLockItem =>
      'Заблокувати цей елемент, щоб запобігти подальшим змінам метаданих';

  @override
  String get adminMetadataEnabledFields => 'Увімкнені поля';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Зніміть позначку з поля, щоб заблокувати його та заборонити зміну даних.';

  @override
  String get adminMetadataLockFieldName => 'Ім\'я';

  @override
  String get adminMetadataLockFieldOverview => 'Огляд';

  @override
  String get adminMetadataLockFieldGenres => 'Жанри';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Віковий рейтинг';

  @override
  String get adminMetadataLockFieldCast => 'люди';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Місця виробництва';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Місце народження';

  @override
  String get adminMetadataLockFieldRuntime => 'Час виконання';

  @override
  String get adminMetadataLockFieldStudios => 'Студії';

  @override
  String get adminMetadataLockFieldTags => 'Теги';

  @override
  String get adminMetadataGenres => 'Жанри';

  @override
  String get adminMetadataTags => 'Теги';

  @override
  String get adminMetadataStudios => 'Студії';

  @override
  String get adminMetadataPeople => 'люди';

  @override
  String get adminMetadataAddGenre => 'Додати жанр';

  @override
  String get adminMetadataAddTag => 'Додати тег';

  @override
  String get adminMetadataAddStudio => 'Додати студію';

  @override
  String get adminMetadataAddPerson => 'Додати особу';

  @override
  String get adminMetadataEditPerson => 'Редагувати особу';

  @override
  String get adminMetadataRole => 'Роль';

  @override
  String get adminMetadataImagePrimary => 'Первинний';

  @override
  String get adminMetadataImageBackdrop => 'Задник';

  @override
  String get adminMetadataImageLogo => 'логотип';

  @override
  String get adminMetadataImageBanner => 'банер';

  @override
  String get adminMetadataImageThumb => 'Великий палець';

  @override
  String get adminMetadataProvider => 'Провайдер';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Зображення $imageType оновлено';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Зображення $imageType вивантажено';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Зображення $imageType видалено';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Не вдалося завантажити зображення: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Не вдалося прочитати вибране зображення';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Не вдалося вивантажити зображення: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Видалити зображення $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Це видаляє поточне зображення з елемента.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Не вдалося видалити зображення: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Виберіть зображення $imageType';
  }

  @override
  String get adminMetadataUpload => 'Завантажити';

  @override
  String get adminMetadataUpdate => 'оновлення';

  @override
  String get adminMetadataRemoteImage => 'Віддалене зображення';

  @override
  String get adminPluginsInstalled => 'встановлено';

  @override
  String get adminPluginsCatalog => 'Каталог';

  @override
  String get adminPluginsActive => 'Активний';

  @override
  String get adminPluginsRestart => 'Перезапустіть';

  @override
  String get adminPluginsRestartRequired => 'Потрібен перезапуск';

  @override
  String get adminPluginsNoSearchResults =>
      'Жоден плагін не відповідає вашому пошуку';

  @override
  String get adminPluginsNoneInstalled => 'Плагіни не встановлено';

  @override
  String get adminPluginsNoneActive => 'Немає активних плагінів';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Немає плагінів, що потребують перезапуску сервера';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Доступне оновлення: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Доступне оновлення';

  @override
  String get adminPluginsPendingRemoval =>
      'Очікує на видалення після перезапуску';

  @override
  String get adminPluginsChangesPending => 'Зміни очікують на перезапуск';

  @override
  String get adminPluginsEnable => 'Увімкнути';

  @override
  String get adminPluginsDisable => 'Вимкнути';

  @override
  String get adminPluginsInstallUpdate => 'Встановити оновлення';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Встановити оновлення (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Немає пакетів, що відповідають вашому запиту';

  @override
  String get adminPluginsCatalogEmpty => 'Немає доступних пакетів';

  @override
  String adminPluginsInstalling(String name) {
    return '«$name» встановлюється...';
  }

  @override
  String get adminPluginDetailExperimental => 'Експериментальна інтеграція';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Інтеграція налаштувань плагіна все ще експериментальна. Деякі поля чи макети можуть ще не відображатися належним чином.';

  @override
  String get adminPluginDetailToggle404 =>
      'Не вдалося перемкнути плагін. Сервер не може знайти цю версію плагіна. Спробуйте оновити плагіни, а потім повторіть спробу.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Не вдалося перемкнути плагін. Подробиці перевірте в журналах сервера.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Налаштування $name';
  }

  @override
  String get adminPluginDetailDetails => 'Подробиці';

  @override
  String get adminPluginDetailDeveloper => 'Розробник';

  @override
  String get adminPluginDetailRepository => 'Репозиторій';

  @override
  String get adminPluginDetailBundled => 'В комплекті';

  @override
  String get adminPluginDetailEnablePlugin => 'Увімкнути плагін';

  @override
  String get adminPluginDetailRestartRequired =>
      'Щоб зміни набули чинності, потрібно перезапустити сервер.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Цей плагін буде видалено після перезапуску сервера.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Цей плагін несправний і може не працювати належним чином.';

  @override
  String get adminPluginDetailNotSupported =>
      'Цей плагін не підтримується поточною версією сервера.';

  @override
  String get adminPluginDetailSuperseded =>
      'Цей плагін було замінено новішою версією.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Не вдалося завантажити репозиторії: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Видалити репозиторій';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Ви впевнені, що хочете видалити «$name»?';
  }

  @override
  String get adminReposRemove => 'Прибрати';

  @override
  String adminReposSaveFailed(String error) {
    return 'Не вдалося зберегти репозиторії: $error';
  }

  @override
  String get adminReposEmpty => 'Немає налаштованих репозиторіїв';

  @override
  String get adminReposEmptySubtitle =>
      'Додайте репозиторій для перегляду доступних плагінів';

  @override
  String get adminReposUnnamed => '(без імені)';

  @override
  String get adminReposEditTitle => 'Редагувати сховище';

  @override
  String get adminReposAddTitle => 'Додати репозиторій';

  @override
  String get adminReposUrl => 'URL-адреса сховища';

  @override
  String get adminReposNameHint => 'напр. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'Недійсний URL';

  @override
  String get adminGeneralSettingsTitle => 'Загальні налаштування';

  @override
  String get adminGeneralMetadataLanguage => 'Бажана мова метаданих';

  @override
  String get adminGeneralMetadataLanguageHint => 'напр. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Бажана країна метаданих';

  @override
  String get adminGeneralMetadataCountryHint => 'напр. США, Німеччина, Франція';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Паралельність сканування бібліотеки';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Ліміт паралельного кодування зображень';

  @override
  String get adminUnknownError => 'Невідома помилка';

  @override
  String get adminBrowse => 'переглядати';

  @override
  String get adminCloseBrowser => 'Закрити браузер';

  @override
  String get adminNetworkingTitle => 'Мережа';

  @override
  String get adminNetworkingRestartWarning =>
      'Зміни мережевих налаштувань можуть потребувати перезапуску сервера.';

  @override
  String get adminNetworkingEnableHttps => 'Увімкніть HTTPS';

  @override
  String get adminNetworkingAddressHint => 'напр. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Відомі проксі';

  @override
  String get adminNetworkingProxyHint => 'напр. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Білий список';

  @override
  String get adminNetworkingBlacklist => 'Чорний список';

  @override
  String get adminNetworkingAddEntry => 'Додати запис';

  @override
  String get adminBrandingTitle => 'брендинг';

  @override
  String get adminBrandingLoginDisclaimer => 'Відмова від входу';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML, що відображається під формою входу';

  @override
  String get adminBrandingCustomCss => 'Спеціальний CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Спеціальний CSS, застосований до веб-інтерфейсу';

  @override
  String get adminBrandingEnableSplash => 'Увімкнути заставку';

  @override
  String get adminBrandingSplashUpload => 'Вивантажити зображення';

  @override
  String get adminBrandingSplashUploaded => 'Заставку оновлено';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Не вдалося вивантажити заставку';

  @override
  String get adminBrandingSplashDeleted => 'Заставку видалено';

  @override
  String get adminBrandingNoSplash => 'Немає власної заставки';

  @override
  String get adminPlaybackHwAccel => 'Апаратне прискорення';

  @override
  String get adminPlaybackHwAccelLabel => 'Апаратне прискорення';

  @override
  String get adminPlaybackEnableHwEncoding => 'Увімкнути апаратне кодування';

  @override
  String get adminPlaybackQsvDevice => 'Пристрій QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Увімкнути покращений декодер NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Віддавати перевагу системному апаратному декодеру';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-бітне декодування HEVC';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-бітне декодування VP9';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      '8/10-бітне декодування HEVC RExt';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      '12-бітне декодування HEVC RExt';

  @override
  String get adminPlaybackHwEncodingSection => 'Апаратне кодування';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Дозволити кодування HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Дозволити кодування AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Увімкнути енергоощадний кодер Intel H.264';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Увімкнути енергоощадний кодер Intel HEVC';

  @override
  String get adminPlaybackToneMapping => 'Тональне відображення';

  @override
  String get adminPlaybackEnableTonemapping =>
      'Увімкнути тональне відображення';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Увімкнути тональне відображення VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Увімкнути тональне відображення VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Алгоритм тонального відображення';

  @override
  String get adminPlaybackTonemappingMode => 'Режим тонального відображення';

  @override
  String get adminPlaybackTonemappingRange =>
      'Діапазон тонального відображення';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Знебарвлення тонального відображення';

  @override
  String get adminPlaybackTonemappingPeak => 'Пік тонального відображення';

  @override
  String get adminPlaybackTonemappingParam =>
      'Параметр тонального відображення';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Яскравість тонального відображення VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Контрастність тонального відображення VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Пресет кодера';

  @override
  String get adminPlaybackH264Crf => 'CRF кодування H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF кодування H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Метод деінтерлейсингу';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Подвоювати частоту кадрів під час деінтерлейсингу';

  @override
  String get adminPlaybackAudioSection => 'Аудіо';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'Увімкнути кодування аудіо зі змінним бітрейтом (VBR)';

  @override
  String get adminPlaybackDownmixBoost => 'Підсилення при мікшуванні аудіо';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Алгоритм мікшування в стерео';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Максимальний розмір черги мультиплексування';

  @override
  String get adminPlaybackAutoOption => 'Авто';

  @override
  String get adminPlaybackEncoding => 'Кодування';

  @override
  String get adminPlaybackEncodingThreads => 'Кодування потоків';

  @override
  String get adminPlaybackFallbackFont => 'Увімкнути резервний шрифт';

  @override
  String get adminPlaybackFallbackFontPath => 'Резервний шлях шрифту';

  @override
  String get adminPlaybackStreaming => 'Потокове передавання';

  @override
  String get adminResumeVideo => 'відео';

  @override
  String get adminResumeAudiobooks => 'Аудіокниги';

  @override
  String get adminStreamingBitrateLimit =>
      'Ліміт бітрейту віддаленого клієнта (Мбіт/с)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Залиште порожнім або 0 для необмеженого';

  @override
  String get adminTrickplayHwAccel => 'Увімкніть апаратне прискорення';

  @override
  String get adminTrickplayHwEncoding => 'Увімкнути апаратне кодування';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Увімкнути вилучення лише ключових кадрів';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'Швидше, але нижча точність';

  @override
  String get adminTrickplayNonBlocking => 'Неблокування';

  @override
  String get adminTrickplayBlocking => 'Блокування';

  @override
  String get adminTrickplayPriorityHigh => 'Високий';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Вище норми';

  @override
  String get adminTrickplayPriorityNormal => 'нормальний';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Нижче норми';

  @override
  String get adminTrickplayPriorityIdle => 'Бездіяльність';

  @override
  String get adminTrickplayImageSettings => 'Налаштування зображення';

  @override
  String get adminTrickplayInterval => 'Інтервал (мс)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Як часто знімати кадри';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Ширина пікселів, розділених комами (наприклад, 320)';

  @override
  String get adminTrickplayQuality => 'якість';

  @override
  String get adminTrickplayQScale => 'Шкала якості';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Менші значення = краща якість, більші файли';

  @override
  String get adminTrickplayJpegQuality => 'Якість JPEG';

  @override
  String get adminTrickplayProcessing => 'Обробка';

  @override
  String get adminTasksEmpty => 'Запланованих завдань не знайдено';

  @override
  String get adminTasksNoFilterMatch =>
      'Жодне завдання не відповідає поточному фільтру';

  @override
  String get adminTaskCancelling => 'Скасування...';

  @override
  String get adminTaskRunning => 'Біг...';

  @override
  String get adminTaskNeverRun => 'Ніколи не бігайте';

  @override
  String get adminTaskStop => 'Зупинити';

  @override
  String get adminRunningTasks => 'Активні завдання';

  @override
  String get adminTaskRun => 'бігти';

  @override
  String get adminTaskDetailLastExecution => 'Остання страта';

  @override
  String get adminTaskDetailStarted => 'розпочато';

  @override
  String get adminTaskDetailEnded => 'Завершено';

  @override
  String get adminTaskDetailDuration => 'Тривалість';

  @override
  String get adminTaskDetailErrorLabel => 'Помилка:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Щодня в $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Кожен $day о $time';
  }

  @override
  String get adminTaskTriggerStartup => 'При запуску програми';

  @override
  String get adminTaskTriggerTypeDaily => 'Щодня';

  @override
  String get adminTaskTriggerTypeWeekly => 'Щотижня';

  @override
  String get adminTaskTriggerTypeInterval => 'На інтервалі';

  @override
  String get adminTaskTriggerIntervalLabel => 'Інтервал';

  @override
  String get adminTaskTriggerEveryHour => 'Щогодини';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count години',
      many: '$count годин',
      few: '$count години',
      one: '$count година',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'час';

  @override
  String get adminActivityJustNow => 'Просто зараз';

  @override
  String get adminActivityLastHour => 'Остання година';

  @override
  String get adminActivityToday => 'Сьогодні';

  @override
  String get adminActivityYesterday => 'вчора';

  @override
  String get adminActivityOlder => 'Старший';

  @override
  String adminActivityDaysAgo(int days) {
    return '$daysдн. тому';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hoursгод тому';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutesхв тому';
  }

  @override
  String get adminActivityNow => 'тепер';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes хв';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours год';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days дн';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day.$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Налаштуйте створення зображень Trickplay для ескізів попереднього перегляду під час перемотування.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Загальнодоступний порт HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'Базовий URL';

  @override
  String get adminNetworkingBaseUrlHint => 'напр. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Публічний порт HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Вимагати HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Перенаправляти всі віддалені запити на HTTPS. Не діє, якщо сервер не має дійсного сертифіката.';

  @override
  String get adminNetworkingCertPassword => 'Пароль сертифіката';

  @override
  String get adminNetworkingEnableIpv4 => 'Увімкнути IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Увімкнути IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Мережі LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Віддалений IP-фільтр';

  @override
  String get adminPlaybackVaapiDevice => 'Пристрій VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = автоматичний';

  @override
  String get adminPlaybackTranscodeTempPath => 'Тимчасовий шлях перекодування';

  @override
  String get adminPlaybackSegmentDeletion => 'Дозволити видалення сегмента';

  @override
  String get adminPlaybackSegmentKeep => 'Тримання сегмента (секунди)';

  @override
  String get adminPlaybackThrottleBuffering =>
      'Буферізація дросельної заслінки';

  @override
  String get adminPlaybackThrottleDelay => 'Затримка тротлінгу (секунди)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Дозволити витягування субтитрів на льоту';

  @override
  String get adminResumeMinPct => 'Мінімальний відсоток резюме';

  @override
  String get adminResumeMinPctSubtitle =>
      'Вміст має бути відтворено понад цей відсоток, щоб зберегти прогрес';

  @override
  String get adminResumeMaxPct => 'Максимальний відсоток резюме';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Вміст вважається повністю відтвореним після цього відсотка';

  @override
  String get adminResumeMinDuration =>
      'Мінімальна тривалість відновлення (секунди)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Елементи, коротші за цей, не можна відновити';

  @override
  String get adminTrickplayScanBehavior => 'Поведінка сканування';

  @override
  String get adminTrickplayProcessPriority => 'Пріоритет процесу';

  @override
  String get adminTrickplayTileWidth => 'Ширина плитки';

  @override
  String get adminTrickplayTileHeight => 'Висота плитки';

  @override
  String get adminTrickplayProcessThreads => 'Обробляти потоки';

  @override
  String get adminTrickplayWidthResolutions => 'Роздільна здатність по ширині';

  @override
  String get adminMetadataDefault => 'За замовчуванням';

  @override
  String get adminMetadataContentTypeUpdated => 'Оновлено тип вмісту';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Не вдалося оновити тип вмісту: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Поріг повільної реакції (мс)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Увімкнути попередження про повільну відповідь';

  @override
  String get adminGeneralQuickConnect => 'Увімкнути Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Сервер';

  @override
  String get adminGeneralSectionMetadata => 'Метадані';

  @override
  String get adminGeneralSectionPaths => 'Шляхи';

  @override
  String get adminGeneralSectionPerformance => 'Продуктивність';

  @override
  String get adminGeneralCachePath => 'Шлях до кешу';

  @override
  String get adminGeneralMetadataPath => 'Шлях метаданих';

  @override
  String get adminGeneralServerName => 'Ім\'я сервера';

  @override
  String get adminGeneralDisplayLanguage => 'Бажана мова відображення';

  @override
  String get adminSettingsLoadFailed => 'Не вдалося завантажити налаштування';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Не вдалося оновити зіставлення: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Ліміт часу: $duration';
  }

  @override
  String get folders => 'Папки';

  @override
  String get libraries => 'Медіатеки';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay вимкнено';

  @override
  String get syncPlayDisabledMessage =>
      'Увімкніть SyncPlay у налаштуваннях, щоб використовувати синхронізоване відтворення.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Сервер не підтримується';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'Для SyncPlay потрібен сервер Jellyfin. Поточний сервер не підтримує це.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Група';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay група';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# учасника',
      many: '# учасників',
      few: '# учасники',
      one: '# учасник',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ігнорувати очікування';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Не затримуйте групу, поки цей пристрій буферизується';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Продовжуйте локально, не чекаючи повільних учасників';

  @override
  String get syncPlayRepeat => 'Повторіть';

  @override
  String get syncPlayRepeatSubtitle => 'Повторювати один елемент або всю чергу';

  @override
  String get syncPlayRepeatOne => 'Один';

  @override
  String get syncPlayShuffleSubtitle =>
      'Відтворювати чергу послідовно або у випадковому порядку';

  @override
  String get syncPlayShuffleModeShuffled => 'Перетасували';

  @override
  String get syncPlayShuffleModeSorted => 'Відсортовано';

  @override
  String get syncPlayParticipantYou => 'Ви';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'у черзі поки нічого немає';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Інші користувачі зможуть приєднатися зі свого екрана SyncPlay, поки існує ця група.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Синхронізувати поточну чергу відтворення';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Замініть групову чергу тим, що відтворюється локально';

  @override
  String get syncPlayLeaveGroup => 'Вийти з групи';

  @override
  String get syncPlayGroupQueue => 'Групова черга';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Товар $index';
  }

  @override
  String get syncPlayPlayNow => 'Грайте зараз';

  @override
  String get syncPlayCreateNewGroup => 'Створіть нову групу';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Дивіться разом з усіма, хто приєднається';

  @override
  String get syncPlayGroupName => 'Назва групи';

  @override
  String get syncPlayDefaultGroupName => 'Моя SyncPlay група';

  @override
  String get syncPlayCreateGroup => 'Створити групу';

  @override
  String get syncPlayAvailableGroups => 'Доступні групи';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Доступні групи · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Немає доступних груп';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Тут з\'являтимуться групи, створені іншими користувачами на цьому сервері.';

  @override
  String get syncPlayJoinGroupQuestion => 'Приєднатися до групи SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Приєднання до групи SyncPlay може замінити вашу поточну чергу відтворення. Продовжити?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Приєднання до групи може замінити вашу поточну чергу відтворення.';

  @override
  String get syncPlayJoin => 'Приєднуйтесь';

  @override
  String get syncPlayStateIdle => 'Бездіяльність';

  @override
  String get syncPlayStateWaiting => 'Очікування';

  @override
  String get syncPlayStatePaused => 'Призупинено';

  @override
  String get syncPlayStatePlaying => 'Граючи';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName приєднався до групи SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName залишив групу SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay доступ заборонено';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Ви не маєте доступу до одного або кількох елементів у цій SyncPlay групі. Попросіть власника групи перевірити дозволи бібліотеки або вибрати іншу чергу.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Синхронізація відтворення з $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Голосовий пошук недоступний.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Помилка прямого відтворення';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Не вдалося розпочати пряме відтворення для цього потоку Dolby Vision. Повторити спробу за допомогою перекодування сервера?';

  @override
  String get retryWithTranscode => 'Повторіть спробу з перекодуванням';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Не підтримується';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Цей пристрій не може безпосередньо декодувати вміст Dolby Vision. Використовуйте HDR10 резервний варіант або надсилайте запит на перекодування сервера.';

  @override
  String get rememberMyChoice => 'Запам\'ятай мій вибір';

  @override
  String get playHdr10Fallback => 'Відтворити HDR10 запасний варіант';

  @override
  String get requestTranscode => 'Запит на перекодування';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'виявлено # рядка',
      many: 'виявлено # рядків',
      few: 'виявлено # рядки',
      one: 'виявлено # рядок',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Переглянути всі';

  @override
  String get noItems => 'Немає елементів';

  @override
  String get switchUser => 'Змінити користувача';

  @override
  String get remoteControl => 'Пульт дистанційного керування';

  @override
  String get mediaBarLoading => 'Завантаження мультимедійної панелі...';

  @override
  String get mediaBarError => 'Не вдалося завантажити мультимедійну панель';

  @override
  String get offlineServerUnavailable =>
      'Підключено до Інтернету, але поточний сервер недоступний.';

  @override
  String get offlineNoInternet =>
      'Ви офлайн. Доступний лише завантажений вміст.';

  @override
  String get offlineFileNotAvailable => 'Файл недоступний';

  @override
  String get offlineSwitchServer => 'Змінити сервер';

  @override
  String get offlineSavedMedia => 'Збережені медіа';

  @override
  String get offlineBannerTitle => 'Ви офлайн';

  @override
  String get offlineBannerSubtitle => 'Показуємо ваші завантаження';

  @override
  String get serverUnreachableBannerTitle =>
      'Не вдається зв\'язатися з вашим сервером';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Відтворюємо із завантажень, доки він не повернеться';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Віддалене відтворення';

  @override
  String castControlFailed(String error) {
    return 'Помилка керування трансляцією: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Елементи керування';
  }

  @override
  String get castDeviceVolume => 'Гучність пристрою';

  @override
  String get castVolumeUnavailable => 'Недоступний';

  @override
  String castStopKind(String kind) {
    return 'Зупинити $kind';
  }

  @override
  String get audioLabel => 'Аудіо';

  @override
  String get subtitlesLabel => 'Субтитри';

  @override
  String get pinConfirmTitle => 'Підтвердьте PIN-код';

  @override
  String get pinSetTitle => 'Встановити PIN-код';

  @override
  String get pinEnterTitle => 'Введіть PIN-код';

  @override
  String get pinReenterToConfirm =>
      'Повторно введіть PIN-код для підтвердження';

  @override
  String pinEnterNDigit(int length) {
    return 'Введіть $length-значний PIN-код';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Введіть свій $length-значний PIN-код';
  }

  @override
  String get kidsMode => 'Дитячий режим';

  @override
  String get kidsModeSubtitle => 'Спрощує застосунок і блокує вихід PIN-кодом';

  @override
  String get kidsModeExit => 'Вийти з дитячого режиму';

  @override
  String get kidsModeExitSubtitle =>
      'Введіть PIN, щоб відновити повний доступ до застосунку';

  @override
  String get kidsModeNoPin =>
      'На цьому пристрої не задано PIN для дитячого режиму, тому він залишається ввімкненим. Щоб вимкнути його, очистіть дані застосунку.';

  @override
  String get kidsShowsTitle => 'Мої серіали';

  @override
  String get kidsShowsSayIt => 'Сказати';

  @override
  String get kidsShowsSpellIt => 'По літерах';

  @override
  String get kidsShowsEmpty => 'Тут поки немає серіалів';

  @override
  String get kidsSpellPickLetter => 'Виберіть літеру';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Нічого з назвою «$letters»';
  }

  @override
  String get kidsSpellTryAnother =>
      'Спробуйте іншу літеру або виберіть щось із цього';

  @override
  String get kidsMoviesTitle => 'Мої фільми';

  @override
  String get kidsMoviesEmpty => 'Тут поки немає фільмів';

  @override
  String get kidsGamesTitle => 'Мої ігри';

  @override
  String get kidsGamesEmpty => 'Тут поки немає ігор';

  @override
  String kidsHomeGreeting(String name) {
    return 'Привіт, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Запитати: $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Надсилає повідомлення з проханням вимкнути дитячий режим';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first або $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Чекаємо на відповідь ($names)';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title каже «так»';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title каже «не зараз»';
  }

  @override
  String get kidsModeAskEnded =>
      'Ніхто не відповів. Можна запитати ще раз пізніше.';

  @override
  String get kidsModeAskFailed => 'Повідомлення не дійшло. Спробуйте ще раз.';

  @override
  String kidsAskTitle(String name) {
    return '$name хоче вийти з дитячого режиму';
  }

  @override
  String kidsAskBody(String name) {
    return 'Якщо схвалити, дитячий режим вимкнеться на пристрої, яким користується $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Дитячий режим вимикається для $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Дитячий режим залишається увімкненим для $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title: відповідь уже надано';
  }

  @override
  String get kidsAskGone => 'Цей запит завершено';

  @override
  String get kidsAskInKidsMode =>
      'Цей пристрій у дитячому режимі, тому дорослий має відповісти зі свого пристрою.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Введіть PIN-код дитячого режиму, щоб перемкнутися на $name';
  }

  @override
  String get kidsPlayerWords => 'Слова на екрані';

  @override
  String get kidsPlayerAlmostDone => 'Майже все!';

  @override
  String get pinIncorrect => 'Неправильний PIN-код';

  @override
  String pinTryAgainIn(String wait) {
    return 'Забагато спроб. Спробуйте знову через $wait.';
  }

  @override
  String get pinMismatch => 'PIN-коди не збігаються';

  @override
  String get pinForgot => 'Забули PIN-код?';

  @override
  String get pinClear => 'Очистити';

  @override
  String get pinBackspace => 'Стерти';

  @override
  String get quickConnectAuthorized => 'Запит Quick Connect авторизовано.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Код Quick Connect недійсний або термін його дії минув.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect не підтримується на цьому сервері.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Не вдалося авторизувати код Quick Connect.';

  @override
  String get quickConnectDisabled => 'Quick Connect вимкнено на цьому сервері.';

  @override
  String get quickConnectForbidden =>
      'Ваш обліковий запис не може авторизувати цей запит Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Код Quick Connect не знайдено. Спробуйте новий код.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Помилка Quick Connect: $message';
  }

  @override
  String get quickConnectEnterCode => 'Введіть код';

  @override
  String get quickConnectAuthorize => 'Авторизувати';

  @override
  String remoteCommandFailed(String error) {
    return 'Помилка команди: $error';
  }

  @override
  String get remoteControlTitle => 'Пульт дистанційного керування';

  @override
  String get remoteFailedToLoadSessions => 'Не вдалося завантажити сеанси';

  @override
  String get remoteNoSessions => 'Немає контрольованих сеансів';

  @override
  String get remoteStartPlayback => 'Почніть відтворення на іншому пристрої';

  @override
  String get unknownUser => 'Невідомий';

  @override
  String get unknownItem => 'Невідомий';

  @override
  String get remoteNothingPlaying => 'У цьому сеансі нічого не відтворюється';

  @override
  String get castingStarted => 'Трансляцію розпочато на вибраному пристрої';

  @override
  String castingFailed(String error) {
    return 'Не вдалося почати трансляцію: $error';
  }

  @override
  String get noRemoteDevices =>
      'Немає доступних віддалених пристроїв для відтворення.';

  @override
  String get noRemoteDevicesIos =>
      'Немає доступних віддалених пристроїв для відтворення.\n\nВ iOS цілі AirPlay можуть бути недоступні в симуляторі.';

  @override
  String get trackActionPlayNext => 'Грати далі';

  @override
  String get trackActionViewDetails => 'Переглянути деталі';

  @override
  String get trackActionAddToQueue => 'Додати в чергу';

  @override
  String get trackActionAddToPlaylist => 'Додати до списку відтворення';

  @override
  String get trackActionCancelDownload => 'Скасувати завантаження';

  @override
  String get trackActionDeleteFromPlaylist => 'Видалити зі списку відтворення';

  @override
  String get trackActionMoveUp => 'Рух вгору';

  @override
  String get trackActionMoveDown => 'Рух вниз';

  @override
  String get trackActionRemoveFromFavorites => 'Видалити з вибраного';

  @override
  String get trackActionAddToFavorites => 'Додати в обране';

  @override
  String get trackActionGoToAlbum => 'Перейдіть до альбому';

  @override
  String get trackActionGoToArtist => 'Перейдіть до Виконавця';

  @override
  String trackActionDownloading(String name) {
    return 'Завантаження $name...';
  }

  @override
  String get trackActionDeletedFile => 'Завантажений файл видалено';

  @override
  String get trackActionDeleteFileFailed =>
      'Не вдалося видалити завантажений файл';

  @override
  String get shuffleBy => 'Перемішати за';

  @override
  String get shuffleLibrary => 'Медіатека';

  @override
  String get shuffleGenre => 'Жанр';

  @override
  String get posterDisplayTitle => 'Дисплей';

  @override
  String get posterImageType => 'Тип зображення';

  @override
  String get imageTypePoster => 'Плакат';

  @override
  String get imageTypeThumbnail => 'Мініатюра';

  @override
  String get imageTypeBanner => 'банер';

  @override
  String get playlistAddFailed => 'Не вдалося додати до списку відтворення';

  @override
  String get playlistCreateFailed => 'Не вдалося створити список відтворення';

  @override
  String get playlistNew => 'Новий список відтворення';

  @override
  String get playlistCreate => 'Створити';

  @override
  String get playlistCreateNew => 'Створити новий список відтворення';

  @override
  String get playlistNoneFound => 'Списків відтворення не знайдено';

  @override
  String get addToPlaylist => 'Додати до списку відтворення';

  @override
  String get removeFromPlaylist => 'Прибрати з плейліста';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Прибрати $item з плейліста $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Не вдалося прибрати з плейліста';

  @override
  String get lyricsNotAvailable => 'Тексти пісень відсутні';

  @override
  String get upNext => 'Далі';

  @override
  String get playNext => 'Грати далі';

  @override
  String get stillWatchingContent =>
      'Відтворення призупинено. Ви все ще дивитесь?';

  @override
  String get stillWatchingStop => 'Зупинити';

  @override
  String get stillWatchingContinue => 'Продовжити';

  @override
  String skipSegment(String segment) {
    return 'Пропустити $segment';
  }

  @override
  String get liveTv => 'Пряме телебачення';

  @override
  String get continueWatchingAndNextUp => 'Продовжити перегляд і далі';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Завантаження $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Завантаження $fileName';
  }

  @override
  String get nextEpisode => 'Наступний епізод';

  @override
  String get moreFromThisSeason => 'Більше з цього сезону';

  @override
  String get playerTooltipPlaybackSpeed => 'Швидкість відтворення';

  @override
  String get playerTooltipCastControls => 'Елементи керування трансляцією';

  @override
  String get playerTooltipPlaybackQuality => 'Бітрейт';

  @override
  String get playerTooltipEnterFullscreen => 'Перейти в повноекранний режим';

  @override
  String get playerTooltipExitFullscreen => 'Вийти з повноекранного режиму';

  @override
  String get playerTooltipFloatOnTop => 'Поплавок зверху';

  @override
  String get playerTooltipExitFloatOnTop => 'Вимкнути плаваючу поверхню';

  @override
  String get playerTooltipPictureInPicture => 'Картинка в картинці';

  @override
  String get playerTooltipExitPictureInPicture =>
      'Вийти з режиму «Картинка в картинці»';

  @override
  String get playerPlayingInPictureInPicture =>
      'Відтворюється в режимі «Картинка в картинці»';

  @override
  String get playerTooltipLockLandscape => 'Замок пейзаж';

  @override
  String get playerTooltipUnlockOrientation => 'Дозволити обертання';

  @override
  String get playerTooltipPrevious => 'Попередній';

  @override
  String get playerTooltipSeekBack => 'Шукати назад';

  @override
  String get playerTooltipSeekForward => 'Шукати вперед';

  @override
  String get playerTooltipMinimize => 'Згорнути плеєр';

  @override
  String get miniPlayerOpenPlayer => 'Відкрити плеєр';

  @override
  String get contextMenuMarkWatched => 'Позначити як переглянуте';

  @override
  String get contextMenuMarkUnwatched => 'Позначити як непереглянуте';

  @override
  String get contextMenuAddToFavorites => 'Додати в обране';

  @override
  String get contextMenuRemoveFromFavorites => 'Видалити з вибраного';

  @override
  String get contextMenuGoToSeason => 'Перейти до сезону';

  @override
  String get contextMenuGoToSeries => 'Перейдіть до серії';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Приховати з «Продовжити перегляд»';

  @override
  String get contextMenuHideFromNextUp => 'Приховати з «Далі»';

  @override
  String get contextMenuAddToCollection => 'Додати до колекції';

  @override
  String get contextMenuRemoveFromCollection => 'Прибрати з колекції';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Прибрати «$item» з колекції «$collection»? Елемент залишиться у вашій медіатеці.';
  }

  @override
  String get removeFromCollectionFailed => 'Не вдалося прибрати з колекції';

  @override
  String get settingsAdministrationSubtitle =>
      'Доступ до панелі адміністрування сервера';

  @override
  String get settingsDynamicContent => 'Динамічний вміст';

  @override
  String get settingsDynamicContentSubtitle =>
      'Медіапанель і візуальні накладки';

  @override
  String get settingsAboutSubtitle =>
      'Версія програми, юридична інформація та кредити';

  @override
  String get settingsSortServersBy => 'Сортувати сервери за';

  @override
  String get settingsLastUsed => 'Останнє використання';

  @override
  String get settingsAlphabetical => 'Алфавітний';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Дозволити самопідписані сертифікати';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Довіряти серверам із самопідписаними сертифікатами TLS або сертифікатами приватного ЦС. Вмикайте лише для серверів, які ви контролюєте. Це вимикає перевірку сертифікатів для всіх підключень.';

  @override
  String get untrustedServerCertificate =>
      'Сертифікат цього сервера не є довіреним. Якщо це ваш власний сервер із самопідписаним або приватним сертифікатом, ви можете дозволити його тут.';

  @override
  String get clientCertTitle => 'Клієнтський сертифікат';

  @override
  String clientCertHost(String host) {
    return 'Сертифікат для $host';
  }

  @override
  String get clientCertChooseFile => 'Вибрати файл';

  @override
  String get clientCertPassword => 'Пароль сертифіката';

  @override
  String get clientCertStartUpload => 'Надіслати з телефона';

  @override
  String get clientCertUploadHint =>
      'Відскануйте цей код телефоном або відкрийте адресу в браузері телефона, потім виберіть файл і введіть його пароль.';

  @override
  String get clientCertStopUpload => 'Припинити очікування';

  @override
  String get clientCertNoFileData =>
      'Не вдалося прочитати файл. Спробуйте ще раз.';

  @override
  String get clientCertPickFailed => 'Не вдалося відкрити вікно вибору файлу.';

  @override
  String get clientCertUploadFailed =>
      'Не вдалося запустити сторінку завантаження. Спробуйте ще раз.';

  @override
  String get clientCertNoSecureStorage =>
      'На цьому пристрої немає захищеного сховища, тому сертифікат не вдасться зберегти. У Linux установіть libsecret і спробуйте ще раз.';

  @override
  String get clientCertDecodeFailed =>
      'Не вдалося прочитати цей файл як сертифікат. Переконайтеся, що це .p12 або .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Цей пароль не підходить до сертифіката.';

  @override
  String get clientCertRequired =>
      'Для цього сервера потрібен клієнтський сертифікат (mTLS). Додайте сертифікат для цього хоста, щоб продовжити.';

  @override
  String clientCertExpired(String date) {
    return 'Термін дії сертифіката для цього сервера минув $date. Замініть його, щоб продовжити.';
  }

  @override
  String get clientCertAddButton => 'Додати клієнтський сертифікат';

  @override
  String get settingsClientCertificates => 'Клієнтські сертифікати';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Сертифікати, які застосунок надає серверам, що вимагають клієнтський сертифікат (mTLS)';

  @override
  String get clientCertSubject => 'Суб\'єкт';

  @override
  String clientCertExpires(String date) {
    return 'Дійсний до $date';
  }

  @override
  String get clientCertReplace => 'Замінити';

  @override
  String get clientCertAdd => 'Додати сертифікат';

  @override
  String get clientCertAddHostPrompt =>
      'Для якого хоста сервера потрібен сертифікат?';

  @override
  String get itemBlockedByParentalControls => 'Це недоступно';

  @override
  String get blockedRatingsCeilingHint =>
      'Блокування рейтингу також блокує всі суворіші за нього.';

  @override
  String get blockedRatingsUnrankedSection => 'Блокує лише конкретний рейтинг';

  @override
  String get settingsHomePage => 'Домашня сторінка';

  @override
  String get settingsTwentyFourHourClock => '24-годинний формат';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Використовуйте 24-годинний формат часу всюди, де відображається годинник';

  @override
  String get settingsDateFormat => 'Формат дати';

  @override
  String get settingsDateFormatDescription =>
      'Виберіть порядок «місяць–день», «день–місяць» або стандартний для мови в календарі та датах виходу';

  @override
  String get dateFormatSystem => 'Стандартний для мови';

  @override
  String get dateFormatMonthDay => 'Місяць / день (лист. 10)';

  @override
  String get dateFormatDayMonth => 'День / місяць (10 лист.)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Показати кнопку перемішування на панелі навігації';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Показати кнопку жанрів на панелі навігації';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Показати кнопку вибраного на панелі навігації';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Показувати кнопку «ТБ наживо» на панелі навігації, якщо на сервері є медіатека ТБ наживо';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Показати кнопку бібліотек на панелі навігації';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Показувати кнопку Seerr на панелі навігації';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Завжди показувати текстові підписи у верхній панелі навігації';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Перемикання видимості домашньої сторінки для кожної бібліотеки. Перезапустіть Moonfin, щоб зміни набули чинності.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Медіапанель і локальні попередній перегляд';

  @override
  String get settingsVisualOverlays => 'Візуальні накладення';

  @override
  String get settingsSeasonalSurprise => 'Сезонний сюрприз';

  @override
  String get useNativeEmulator => 'Нативна емуляція';

  @override
  String get useNativeEmulatorSubtitle =>
      'Запускати ігри за допомогою нативних ядер замість вебплеєра EmulatorJS';

  @override
  String get emulatorCores => 'Ядра емулятора';

  @override
  String get emulatorCoresSubtitle =>
      'Завантажуйте системи, щоб запускати ігри нативно';

  @override
  String get emulatorCoresDescription =>
      'Виберіть системи для встановлення. Ядра надає проєкт libretro — вони дають змогу запускати ігри нативно, а не у вікні браузера.';

  @override
  String get emulatorCoreDownloading => 'Завантаження';

  @override
  String get emulatorCoreUnavailable => 'Недоступно для цього пристрою';

  @override
  String get emulatorCoreDownloadFailed =>
      'Не вдалося завантажити ядро. Перевірте з\'єднання та спробуйте ще раз.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Скинути налаштування $system до стандартних';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Налаштування скинуто до стандартних.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Не вдалося скинути налаштування. Перевірте з\'єднання та спробуйте ще раз.';

  @override
  String get downloadedGames => 'Завантажені ігри';

  @override
  String get downloadedGamesSubtitle => 'Звільнити місце, зайняте файлами ігор';

  @override
  String get downloadedGamesDescription =>
      'Ігри копіюються на цей пристрій перед запуском. Приберіть пройдені ігри, щоб звільнити місце. Збереження залишаються на сервері й не видаляються.';

  @override
  String get downloadedGamesEmpty =>
      'На цей пристрій ще не завантажено жодної гри.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return 'Ігор: $count, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Прибрати всі';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Прибрати $title з цього пристрою? Наступного разу під час запуску гра завантажиться знову.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Прибрати всі завантажені ігри з цього пристрою? Наступного разу під час запуску вони завантажаться знову.';

  @override
  String get settingsHigh => 'Високий';

  @override
  String get settingsLow => 'Низький';

  @override
  String get settingsCustomPath => 'Спеціальний шлях';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Введіть шлях до папки для завантаження';

  @override
  String get settingsConcurrentDownloads => 'Паралельні завантаження';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Максимальна кількість елементів для одночасного завантаження.';

  @override
  String get settingsAppInfo => 'ІНФОРМАЦІЯ ПРО ДОДАТОК';

  @override
  String get settingsReportAnIssue => 'Повідомити про проблему';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Відкрийте програму відстеження проблем на GitHub';

  @override
  String get settingsJoinDiscord => 'Приєднуйтесь до Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Спілкуйтеся зі спільнотою';

  @override
  String get settingsJoinTheDiscord => 'Приєднуйтесь до Discord';

  @override
  String get settingsSupportMoonfin => 'Підтримка Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Пригостіть розробника кавою';

  @override
  String get settingsLegal => 'ЮРИДИЧНИЙ';

  @override
  String get settingsLicenses => 'Ліцензії';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Повідомлення про ліцензію на відкрите програмне забезпечення';

  @override
  String get settingsPrivacyPolicy => 'Політика конфіденційності';

  @override
  String get settingsPrivacyPolicySubtitle => 'Як Moonfin обробляє ваші дані';

  @override
  String get settingsCheckForUpdates => 'Перевірте наявність оновлень';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Перевірте останню версію Moonfin';

  @override
  String get settingsBoth => 'Обидва';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Перемішати фільтр типу вмісту';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Параметри звукових доріжок, обробки та пропуску';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Автоматичне відтворення та секвенування';

  @override
  String get settingsSyncplaySubtitle =>
      'Логіка синхронізації для групових сеансів';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Пропустити введення та завершення?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Сегменти: $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Відлік медіасегментів';

  @override
  String get settingsProgressBar => 'Смуга прогресу';

  @override
  String get settingsTimer => 'Таймер';

  @override
  String get settingsNone => 'Немає';

  @override
  String get settingsSkipButtonAutoHide => 'Автоприховування кнопки пропуску';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Автоматично приховувати кнопку пропуску вступу й титрів через кілька секунд.';

  @override
  String get settingsPromptUser => 'Підказка користувача';

  @override
  String get settingsSkip => 'Пропустити';

  @override
  String get settingsDoNothing => 'Нічого не робити';

  @override
  String get settingsMaxBitrateDescription =>
      'Обмежте бітрейт потокової передачі. Вміст, що перевищує цей поріг, буде перекодовано відповідно до розміру.';

  @override
  String get settingsMaxResolutionDescription =>
      'Обмежте максимальну роздільну здатність, яку запитує гравець. Вміст із вищою роздільною здатністю буде перекодовано вниз.';

  @override
  String get settingsPlayerZoomDescription =>
      'Як масштабувати відео, щоб воно відповідало розміру екрана.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Система відтворення (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Виберіть механізм відтворення за умовчанням на пристроях Android TV. Зміни застосовуються до наступного сеансу відтворення.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (рекомендовано)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (застаріле)';

  @override
  String get settingsRedetectDisplay => 'Повторно визначити дисплей';

  @override
  String get settingsRedetectDisplayDescription =>
      'Повторно запитати в телевізора, які формати HDR він підтримує. Скористайтеся цією опцією, якщо відео в Dolby Vision або HDR10 транскодуються, коли телевізор або ресивер увімкнули пізніше.';

  @override
  String get settingsDisplayIsSdr => 'Мій телевізор не підтримує HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Не повідомляти про підтримку HDR для цього дисплея. Використовуйте лише тоді, коли система постійно визначає HDR, який ваш телевізор насправді не підтримує.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Дисплей визначено повторно: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Форматів HDR не виявлено';

  @override
  String get settingsDisplayMarkedSdr => 'Дисплей збережено як SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Запасний варіант';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Поведінка заголовків Dolby Vision на пристроях без декодування Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Запитуйте кожного разу';

  @override
  String get settingsPreferHdr10Fallback =>
      'Віддайте перевагу резервному варіанту HDR10';

  @override
  String get settingsPreferServerTranscode =>
      'Віддати перевагу перекодування сервера';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Профіль 7 Пряма гра';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Контролює, чи повинні потоки рівня покращення Dolby Vision направляти відтворення.';

  @override
  String get settingsAutoAftkrtEnabled => 'Авто';

  @override
  String get settingsEnabledOnThisDevice => 'Увімкнено';

  @override
  String get settingsDisabledPreferTranscode => 'Вимкнено';

  @override
  String get settingsResumeRewindDescription =>
      'На скільки секунд слід перемотати назад під час відновлення відтворення (зі сторінки «Продовжити перегляд» або сторінки медіафайлу)?';

  @override
  String get settingsUnpauseRewindDescription =>
      'На скільки секунд потрібно перемотати назад при відновленні відтворення після натискання кнопки паузи?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Через скільки секунд повернутися назад після натискання кнопки перемотування.';

  @override
  String get settingsOneSecond => '1 секунда';

  @override
  String get settingsThreeSeconds => '3 секунди';

  @override
  String get settingsFortyFiveSeconds => '45 секунд';

  @override
  String get settingsSixtySeconds => '60 секунд';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Скільки секунд потрібно перейти вперед після натискання кнопки швидкого переходу вперед.';

  @override
  String get settingsHideControlsAfter =>
      'Приховувати елементи керування через';

  @override
  String get settingsHideControlsAfterDescription =>
      'Скільки часу елементи керування плеєром залишаються на екрані після останнього натискання кнопки, дотику або руху миші.';

  @override
  String get settingsHdrControlsDimming =>
      'Затемнювати елементи керування в HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Поряд із відео HDR білий колір здається значно яскравішим, тому під час відтворення елементи керування плеєра затемнюються на вказане значення.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 на зовнішній декодер';

  @override
  String get settingsCinemaMode => 'Режим кіно';

  @override
  String get settingsCinemaModeSubtitle =>
      'Відтворюйте трейлери/попередні ролики перед головною функцією';

  @override
  String get settingsCinemaModeEpisodes => 'Режим кінотеатру для епізодів';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Також відтворювати вступні ролики перед епізодами серіалів';

  @override
  String get settingsNextUpDisplayDescription =>
      'Розширено показує повну картку з обкладинкою епізоду та описом. Мінімальний показує компактне накладання зворотного відліку. Вимкнено повністю приховує підказку.';

  @override
  String get settingsShort => 'Короткий';

  @override
  String get settingsLong => 'довгий';

  @override
  String get settingsVeryLong => 'Дуже довго';

  @override
  String get settingsVideoStartDelay => 'Затримка запуску відео';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value мс';
  }

  @override
  String get settingsLiveTvDirect => 'Пряме ТБ';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Увімкніть пряме відтворення для прямого телебачення';

  @override
  String get settingsOpenGroups => 'Відкрийте групи';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Створюйте SyncPlay групи, приєднуйтеся до них або керуйте ними';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Увімкнено';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Увімкнути функції групового перегляду';

  @override
  String get settingsSyncplayButton => 'SyncPlay Кнопка';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Показати кнопку SyncPlay на панелі навігації';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Розширене виправлення';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Увімкнути детальну логіку синхронізації';

  @override
  String get settingsSyncplaySyncCorrection => 'Корекція синхронізації';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Автоматично налаштовуйте відтворення, щоб підтримувати синхронізацію';

  @override
  String get settingsSyncplaySpeedToSync => 'Швидкість синхронізації';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Використовуйте регулювання швидкості відтворення для синхронізації';

  @override
  String get settingsSyncplaySkipToSync => 'Перейти до синхронізації';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Використовуйте пошук для синхронізації';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Мінімальна затримка швидкості';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Затримка максимальної швидкості';

  @override
  String get settingsSyncplaySpeedDuration => 'Швидкість Тривалість';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Мінімальна затримка пропуску';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Додаткове зміщення';

  @override
  String get onNow => 'Зараз';

  @override
  String get collections => 'Колекції';

  @override
  String get lastPlayed => 'Остання гра';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Останні $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Нещодавно вийшло: $libraryName';
  }

  @override
  String get autoplayNextEpisode =>
      'Автоматичне відтворення наступного епізоду';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Автоматично відтворювати наступний епізод, коли він доступний.';

  @override
  String get skipSilenceTitle => 'Пропустити тишу';

  @override
  String get skipSilenceSubtitle =>
      'Автоматично пропускати тихі сегменти аудіо, якщо це підтримується потоком.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Дозволити зовнішні звукові ефекти';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Дозволити програмам еквалайзера та ефектів (наприклад, Wavelet) приєднуватися до Media3 сеансів відтворення.';

  @override
  String get disableTunnelingTitle => 'Вимкнути тунелювання';

  @override
  String get disableTunnelingSubtitle =>
      'Примусове нетунельоване відтворення. Корисно на пристроях з розривами аудіо/відео тунелювання.';

  @override
  String get enableTunnelingTitle => 'Увімкнути тунелювання';

  @override
  String get enableTunnelingSubtitle =>
      'Для досвідчених. Спрямовує аудіо та відео через спарений апаратний шлях. Типово вимкнено, бо на деяких пристроях спричиняє випадання аудіо/відео.';

  @override
  String get mapDolbyVisionP7Title => 'Зіставте Dolby Vision профіль 7 із HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Відтворюйте Dolby Vision потоки профілю 7 як HDR10-сумісний HEVC на пристроях, які не підтримують DV.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Відтворювати Dolby Vision із HDR10+ як HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Відкидати шар Dolby Vision у відео, які також містять HDR10+. Увімкніть, якщо такі відео відтворюються зі звуком, але з чорним екраном.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Використовуйте вбудовані стилі субтитрів';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Застосуйте кольори, шрифти та позиціонування, вбудовані в доріжку субтитрів. Вимкніть, щоб замість цього використовувати ваші налаштування стилю підписів.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Використовуйте розміри вбудованих субтитрів';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Застосуйте підказки щодо розміру шрифту, вбудовані в доріжку субтитрів. Вимкніть використання розміру субтитрів у ваших налаштуваннях стилю.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Показувати деталі медіа';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Показувати деталі вибраного елемента вгорі сторінок бібліотеки.';

  @override
  String get libraryCardTitles => 'Назви під постерами';

  @override
  String get libraryCardTitlesDescription =>
      'Показувати назву та деталі кожного елемента під зображенням у сітці медіатеки.';

  @override
  String get useDetailedSubHeadings => 'Використовуйте детальні підзаголовки';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Показати детальний або мінімальний підрядок на сторінках бібліотеки.';

  @override
  String get savedThemesDeleteDialogTitle => 'Видалити збережену тему?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Видалити \"$themeName\" з кешу цього пристрою?';
  }

  @override
  String get themeStore => 'Магазин тем';

  @override
  String get themeStoreSubtitle => 'Переглядайте та зберігайте теми спільноти';

  @override
  String get themeStoreDescription =>
      'Збережіть тему, щоб користуватися нею, як іншими збереженими темами.';

  @override
  String get themeStoreEmpty => 'Наразі немає доступних тем.';

  @override
  String get themeStoreLoadFailed =>
      'Не вдалося завантажити Магазин тем. Перевірте підключення та спробуйте ще раз.';

  @override
  String get themeStoreSave => 'Зберегти';

  @override
  String get themeStoreSaveAndApply => 'Зберегти й застосувати';

  @override
  String get themeStoreSaved => 'Збережено';

  @override
  String get themeStoreInvalidMessage => 'Не вдалося завантажити цю тему.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Не вдалося завантажити цю тему. Перевірте з\'єднання й спробуйте ще раз.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Збережено «$themeName».';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Видалено \"$themeName\" з цього пристрою.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Не вдалося видалити \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Збережені теми';

  @override
  String get savedThemesEmpty =>
      'Для цього сервера не знайдено збережених тем.';

  @override
  String get savedThemesListDescription =>
      'Теми з вашого сервера та теми, збережені з магазину тем. Тут можна видалити лише теми з магазину тем.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Наразі активний';
  }

  @override
  String get savedThemesDeleteTooltip => 'Видалити збережену тему';

  @override
  String get savedThemesManageSubtitle =>
      'Керуйте завантаженими темами плагінів на цьому пристрої';

  @override
  String get themePreview => 'Попередній перегляд';

  @override
  String get themePreviewKeep => 'Тримайте';

  @override
  String get themePreviewRevert => 'Повернути';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName має власний макет';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Використовувати її макет і на цьому пристрої? Буде змінено: $settings.';
  }

  @override
  String get themeLayoutUse => 'Використати макет теми';

  @override
  String get themeLayoutKeepMine => 'Залишити мої';

  @override
  String get themeLayoutRestore => 'Відновити мій попередній макет';

  @override
  String get themeLayoutScreens => 'Макет сторінки деталей';

  @override
  String get themeLayoutMediaBar => 'Макет медіапанелі';

  @override
  String get themeScreenLayouts => 'Використовувати макет теми';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName визначає вигляд медіапанелі по-своєму замість режиму вище';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName визначає вигляд цієї сторінки по-своєму замість стилю вище';
  }

  @override
  String get themeEditor => 'Редактор тем';

  @override
  String get themeEditorSubtitle =>
      'Відкрийте редактор тем Moonfin у своєму браузері';

  @override
  String get homeScreen => 'Головний екран';

  @override
  String get bottomBar => 'Нижня панель';

  @override
  String get homeRowsStyleClassic => 'класичний';

  @override
  String get homeRowsStyleModern => 'Сучасний';

  @override
  String get homeRowsStyleCarousel => 'Карусель';

  @override
  String get homeRowsSection => 'Домашні ряди';

  @override
  String get rowsType => 'Тип рядків';

  @override
  String get rowsTypeDescription =>
      'Classic зберігає тип зображення та накладення інформації для кожного рядка. У Modern використовуються рядки з портретом на фон.';

  @override
  String get modernCardsOnMyMediaRow => 'Сучасні картки в рядку «Мої медіа»';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Показувати налаштовувані постери, що розгортаються у фокусі. Вимкніть, щоб завжди показувати горизонтальну мініатюру.';

  @override
  String get homeRowsAllRows => 'Усі рядки';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Застосовується до рядків, де вибрано «Як у всіх рядках»';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Зображення картки для рядків, де вибрано «Як у всіх рядках»';

  @override
  String get homeRowTypeCarouselDescription => 'Панель із деталями під рядком';

  @override
  String get homeRowTypeModernDescription =>
      'Короткий рядок інформації під карткою';

  @override
  String get homeRowTypeClassicDescription =>
      'Вибір типу зображення, деталі вгорі Головної';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Картки зберігають форму, без деталей';

  @override
  String get homeRowFollowAllRows => 'Як у всіх рядках';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Зараз: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Як у всіх рядках ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Деталі увімкнено';

  @override
  String get homeRowDetailsOff => 'Деталі вимкнено';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Показувати деталі вибраного елемента на панелі під рядком';

  @override
  String get homeRowDetailsModernDescription =>
      'Показувати оцінки та опис вибраного елемента під карткою';

  @override
  String get homeRowDetailsClassicDescription =>
      'Показувати деталі вибраного елемента вгорі Головної';

  @override
  String get homeRowImageTypeDescription => 'Зображення картки для цього рядка';

  @override
  String get homeRowOptions => 'Параметри';

  @override
  String get homeRowShowOnHome => 'Показувати на Головній';

  @override
  String get homeRowMusicNote =>
      'Музичні рядки зберігають квадратні обкладинки й не показують деталей, тому параметри «Карусель», «Тип зображення» та «Деталі» тут недоступні.';

  @override
  String get homeRowMyMediaNote =>
      'Рядок «Мої медіа» зберігає плитки медіатек і не показує деталей, тому параметри «Карусель», «Тип зображення» та «Деталі» тут недоступні.';

  @override
  String get homeRowMergedNextUpNote =>
      'Об\'єднано з рядком «Продовжити перегляд», що визначає його вигляд.';

  @override
  String get sortOrder => 'Порядок сортування';

  @override
  String get ascending => 'За зростанням';

  @override
  String get descending => 'За спаданням';

  @override
  String get displayFavoritesRows => 'Відображення рядків уподобань';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Показати улюблені фільми, серіали та інші улюблені рядки в головних розділах.';

  @override
  String get favoritesRowSorting => 'Сортування рядків вибраного';

  @override
  String get favoritesRowSortingDescription =>
      'Сортуйте рядки вибраного за датою додавання, датою випуску, за алфавітом тощо.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Сортувати рядки «Улюблене» за зростанням або спаданням.';

  @override
  String get displayCollectionsRows => 'Відображення рядків колекцій';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Показувати рядки колекцій у розділах «Домашня сторінка».';

  @override
  String get collectionsRowSorting => 'Сортування рядків колекцій';

  @override
  String get collectionsRowSortingDescription =>
      'Сортуйте рядки колекцій за датою додавання, датою випуску, за алфавітом тощо.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Сортувати рядки «Колекції» за зростанням або спаданням.';

  @override
  String get collectionsRowShowEpisodes => 'Показувати окремі епізоди';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Розгортати серіали, щоб показувати кожен епізод окремо.';

  @override
  String get displayGenresRows => 'Відображення рядків жанрів';

  @override
  String get displayGenresRowsSubtitle =>
      'Показати рядки жанрів у головних розділах.';

  @override
  String get genresRowSorting => 'Сортування рядків жанрів';

  @override
  String get genresRowSortingDescription =>
      'Сортуйте рядки жанрів за датою додавання, датою випуску, за алфавітом тощо.';

  @override
  String get genresRowSortOrderDescription =>
      'Сортувати рядки «Жанри» за зростанням або спаданням.';

  @override
  String get genresRowItems => 'Елементи рядка жанрів';

  @override
  String get genresRowItemsDescription =>
      'Показувати фільми, серіали або обидва в рядках жанрів.';

  @override
  String get displayStudiosRows => 'Показувати рядок студій';

  @override
  String get displayStudiosRowsSubtitle =>
      'Показувати рядок студій у розділах «Головної».';

  @override
  String get sinceYouWatched => 'Оскільки ви дивилися';

  @override
  String get sinceYouWatchedRowTitle => 'Оскільки ви переглянули';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Оскільки ви дивилися «$title»';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Рядок «Оскільки ви дивилися» $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Показувати рядки «Оскільки ви дивилися»';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Показ і налаштування рядків «Оскільки ви дивилися» у секціях Головної.';

  @override
  String get sinceYouWatchedSource => 'Джерело рекомендацій';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Виберіть джерело рекомендацій («Рекомендації Moonfin» — локальний алгоритм, «Рекомендації сервера» — від вашого медіасервера або метрики подібності TMDb. Примітка: для онлайн-рекомендацій потрібна інтеграція з Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin рекомендує';

  @override
  String get sinceYouWatchedSourceServer => 'Рекомендації сервера';

  @override
  String get sinceYouWatchedSourceOnline => 'Схожість TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Тип джерела';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Виберіть тип елементів для рекомендацій';

  @override
  String get sinceYouWatchedSourceItem => 'Елемент-джерело';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Виберіть елемент, на основі якого формувати рекомендації';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Нещодавно переглянуті';

  @override
  String get sinceYouWatchedNumRows => 'Кількість рядків для додавання';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Виберіть, скільки рядків «Оскільки ви дивилися» показувати (1–5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Показувати раніше переглянуте';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Показувати переглянуті елементи в рекомендаціях';

  @override
  String get studiosRowSorting => 'Сортування рядка студій';

  @override
  String get studiosRowSortingDescription =>
      'Рядок студій за назвою, нещодавно доданими та іншими критеріями.';

  @override
  String get studiosRowSortOrderDescription =>
      'Виберіть порядок сортування: за зростанням або за спаданням.';

  @override
  String get selectStudiosToInclude => 'Виберіть студії для показу';

  @override
  String get selectStudiosToIncludeDescription =>
      'Виберіть, які студії показувати в рядку на Головній.';

  @override
  String get selectAllStudios => 'Виберіть усі';

  @override
  String get deselectAllStudios => 'Зняти вибір з усіх';

  @override
  String get tvStudiosFilter => 'Телестудії';

  @override
  String get movieStudiosFilter => 'Кіностудії';

  @override
  String get selectedStudiosFilter => 'Вибрані студії';

  @override
  String get unselectedStudiosFilter => 'Невибрані студії';

  @override
  String get filtersHeader => 'Фільтри';

  @override
  String get showHeader => 'Показувати';

  @override
  String get displayPlaylistsRows => 'Показувати рядки списків відтворення';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Показувати рядки списків відтворення в розділах головної.';

  @override
  String get playlistsRowSorting => 'Сортування рядків списків відтворення';

  @override
  String get playlistsRowSortingDescription =>
      'Сортуйте рядки списків відтворення за датою додавання, датою випуску, за алфавітом тощо.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Сортувати рядки «Плейліст» за зростанням або спаданням.';

  @override
  String get playlistsRowShowEpisodes => 'Показувати окремі епізоди';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Розгортати серіали, щоб показувати кожен епізод окремо.';

  @override
  String get displayAudioRows => 'Показувати аудіорядки';

  @override
  String get displayAudioRowsSubtitle =>
      'Показувати аудіорядки в розділах головної.';

  @override
  String get audioRowsSorting => 'Сортування аудіорядків';

  @override
  String get audioRowsSortingDescription =>
      'Сортуйте аудіорядки за датою додавання, датою випуску, за алфавітом тощо.';

  @override
  String get audioRowsSortOrderDescription =>
      'Сортувати рядки «Аудіо» за зростанням або спаданням.';

  @override
  String get sorting => 'Сортування';

  @override
  String get imdbRowsSorting => 'Сортування рядків IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Сортувати рядки IMDb за назвою, датою виходу, оцінкою тощо.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Сортувати рядки IMDb за зростанням або спаданням.';

  @override
  String get tmdbRowsSorting => 'Сортування рядків TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Сортуйте рядки TMDB за назвою, датою виходу, рейтингом тощо.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Сортуйте рядки TMDB за зростанням або спаданням.';

  @override
  String get seerrRowsSorting => 'Сортування рядків Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Сортувати рядки Seerr за назвою, датою виходу, оцінкою тощо.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Сортувати рядки Seerr за зростанням або спаданням.';

  @override
  String get externalRowSortDefault => 'Типово (порядок списку)';

  @override
  String get externalRowSortName => 'Ім\'я';

  @override
  String get externalRowSortReleaseDate => 'Дата випуску';

  @override
  String get externalRowSortRating => 'Оцінка';

  @override
  String get externalRowSortPopularity => 'Популярність';

  @override
  String get externalRowSortShuffle => 'Перемішати';

  @override
  String get audioPlaylists => 'Аудіосписки відтворення';

  @override
  String get appearance => 'Зовнішній вигляд';

  @override
  String get layout => 'Макет';

  @override
  String get theme => 'Тема';

  @override
  String get keyboard => 'Клавіатура';

  @override
  String get navButtons => 'Кнопки';

  @override
  String get rendering => 'Рендеринг';

  @override
  String get mpvConfiguration => 'Конфігурація MPV';

  @override
  String get cardSize => 'Розмір картки';

  @override
  String get externalPlayerApp => 'Додаток зовнішнього плеєра';

  @override
  String get externalPlayerAppDescription =>
      'Установіть зовнішній програвач, щоб увімкнути відтворення довгим натисканням';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Показувати засіб вибору програм, коли починається відтворення.';

  @override
  String get loadingInstalledPlayers => 'Завантаження встановлених плеєрів...';

  @override
  String get connection => 'Підключення';

  @override
  String get locallyDecodedCodecs => 'Кодеки з локальним декодуванням';

  @override
  String get transcodeTargetCodecs => 'Цільові кодеки транскодування';

  @override
  String get passthrough => 'Прохідний';

  @override
  String get supportedOnThisDevice => 'Підтримується на цьому пристрої';

  @override
  String get notSupportedOnThisDevice => 'Не підтримується на цьому пристрої';

  @override
  String get mediaPlayerBehavior => 'Поведінка медіаплеєра';

  @override
  String get playbackEnhancements => 'Покращення відтворення';

  @override
  String get alwaysOn => 'Завжди ввімкнено.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Замініть Skip Outro на Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Показати накладення Next Up замість кнопки Skip Outro.';

  @override
  String get playerRouting => 'Маршрутизація гравців';

  @override
  String get preferSoftwareDecoders =>
      'Віддавайте перевагу програмним декодерам';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Використовуйте FFmpeg (аудіо) і libgav1 (AV1) перед апаратними декодерами. Вимкніть, якщо порушується передача аудіо HDMI.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Пряме відтворення HEVC (програмне декодування)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Відтворювати HEVC до 1080p з оригінального файлу замість запиту на транскодування на сервері. Цей Apple TV декодує його програмно, тому важкі 10-бітні файли чи відео з високим бітрейтом можуть відтворюватися з ривками.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Пряме відтворення 4K AV1 (програмне декодування)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Відтворювати AV1 понад 1080p, зокрема HDR10, з оригінального файлу замість запиту на транскодування на сервері. Цей пристрій декодує AV1 програмно, тому важкі файли 4K чи відео з високим бітрейтом можуть відтворюватися з ривками.';

  @override
  String get cadenceSlowdown => 'Плавні 24 fps на телевізорі 60 Гц';

  @override
  String get cadenceSlowdownSubtitle =>
      'Коли узгодження частоти кадрів вимкнено, відео 24 fps відтворюється на 0,1% повільніше, щоб відповідати частоті телевізора без пропуску кадрів. Не використовується, коли увімкнено наскрізну передачу аудіо на ресивер.';

  @override
  String get upscaleLowResolutionVideo => 'Масштабування відео нижче 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Підвищує чіткість відео SD і 720p під роздільну здатність вашого екрана. Потрібна iOS, tvOS або macOS 26; споживає більше енергії. HDR і Dolby Vision відтворюються як зазвичай.';

  @override
  String get upscaleFullHdVideo => 'Масштабування відео 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Підвищує чіткість відео 1080p на екранах із роздільною здатністю вище 1080p, як-от телевізор 4K. Потрібна iOS, tvOS або macOS 26; споживає більше енергії. На Apple TV звук Dolby Atmos у форматі Dolby Digital Plus відтворюється як звичайний об\'ємний.';

  @override
  String get upscaleAnimationLineArt => 'Контурне масштабування аніме';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Використовує алгоритм масштабування для мальованої анімації в анімаційних серіалах і контенті жанру «Аніме» (до 1080p). Потрібна iOS, tvOS або macOS 26; споживає більше енергії.';

  @override
  String get hdrToneMapping => 'Тональне відображення HDR';

  @override
  String get hdrToneMappingDescription =>
      'Укажіть пікову яскравість вашого екрана — тоді Moonfin самостійно виконуватиме тональне відображення яскравішого контенту HDR10 замість екрана. Потрібна tvOS або macOS 26. Dolby Vision і HDR10+ відтворюються як зазвичай. На Apple TV звук Dolby Atmos у форматі Dolby Digital Plus відтворюється як звичайний об\'ємний.';

  @override
  String get binauralHeadphones => 'Бінауральне аудіо для навушників';

  @override
  String get binauralHeadphonesSubtitle =>
      'Відтворює аудіо 5.1 і 7.1 як 3D-стерео, тож об\'ємний звук відчувається навколо вас. Працює лише за підключених навушників.';

  @override
  String get atmosSpeakerLayout => 'Конфігурація динаміків Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Зберігає Dolby Atmos для відео, які Apple TV декодує самостійно, як-от AV1. Виберіть конфігурацію динаміків вашого ресивера або саундбара чи залиште вимкненим, якщо підтримки Atmos немає.';

  @override
  String get loudnessTarget => 'Цільовий рівень гучності';

  @override
  String get loudnessTargetDescription =>
      'Підвищує гучність тихих фільмів і серіалів до єдиного рівня. Ніколи не робить звук тихішим. Коли параметр увімкнено, Atmos відтворюється як звичайний об\'ємний звук, а наскрізна передача вимкнена.';

  @override
  String get loudnessTargetStandard => 'Стандартний (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Гучний (-16 LUFS)';

  @override
  String get bufferAhead => 'Попередня буферизація';

  @override
  String get bufferAheadDescription =>
      'Який обсяг відео завантажується наперед під час відтворення. Більше значення допомагає за слабкого з\'єднання, але займає більше пам\'яті. Не стосується ТБ наживо та транскодованого відео.';

  @override
  String get bufferAheadWholeVideo => 'Усе відео';

  @override
  String get cadenceTipTitle => 'Увімкнути узгодження частоти кадрів';

  @override
  String get cadenceTipMessage =>
      'Це відео не може відтворюватися плавно за поточної частоти оновлення телевізора. На Apple TV відкрийте Налаштування > Відео та аудіо > Узгодження контенту й увімкніть «Узгодження частоти кадрів».';

  @override
  String get cadenceTipSlowdownHint =>
      'Або увімкніть «Плавні 24 fps на телевізорі 60 Гц» у Moonfin: Відтворення > Якість і декодування.';

  @override
  String get useExternalPlayer => 'Використовуйте зовнішній плеєр';

  @override
  String get useExternalPlayerSubtitle =>
      'Відкрийте відтворення відео у вибраній зовнішній програмі на Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Лише ТБ наживо';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Використовувати зовнішній плеєр для ТБ наживо, а все інше відтворювати у вбудованому.';

  @override
  String get automaticQueuing => 'Автоматична черга';

  @override
  String get preferSdhSubtitles => 'Віддавайте перевагу субтитрам SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Пріоритезуйте доріжки субтитрів SDH/CC під час автоматичного вибору.';

  @override
  String get preferTextSubtitles => 'Віддавати перевагу текстовим субтитрам';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Надавати пріоритет текстовим субтитрам (SRT, VTT) перед растровими форматами (PGS, VobSub).';

  @override
  String get preferExternalSubtitles =>
      'Віддавати перевагу зовнішнім субтитрам';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Надавати пріоритет зовнішнім файлам субтитрів перед вбудованими доріжками.';

  @override
  String get rewindSubtitles =>
      'Субтитри під час короткого перемотування назад';

  @override
  String get rewindSubtitlesDescription =>
      'Коли субтитри вимкнено, перемотування назад на 30 секунд або менше тимчасово вмикає їх, доки відтворення не дійде до попереднього моменту.';

  @override
  String get quickSubtitleToggle => 'Швидке перемикання субтитрів';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Натисніть «Вгору», коли елементи керування приховані, або коротко натисніть кнопку CC на пульті, щоб увімкнути чи вимкнути субтитри. Утримуйте CC, щоб вибрати доріжку.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Торкніться кнопки субтитрів, щоб увімкнути чи вимкнути їх. Утримуйте її, щоб вибрати доріжку.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Натисніть C або клацніть кнопку субтитрів, щоб увімкнути чи вимкнути їх. Утримуйте кнопку, щоб вибрати доріжку.';

  @override
  String get quickSubtitleToggleToast => 'Сповіщення про перемикання субтитрів';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Показувати коротке сповіщення під час швидкого перемикання субтитрів.';

  @override
  String get playerSubtitlesOff => 'Субтитри: вимкнено';

  @override
  String playerSubtitlesOn(String track) {
    return 'Субтитри: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Субтитри недоступні';

  @override
  String get webDiagnostics => 'Веб-діагностика';

  @override
  String get webDiagnosticsTitle => 'Moonfin Веб-діагностика';

  @override
  String get webDiagnosticsIntro =>
      'Використовуйте цю сторінку, щоб діагностувати проблеми з підключенням браузера (CORS, змішаний вміст і налаштування виявлення).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Виявлена ​​помилка зі змішаним вмістом';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Виявлено збій CORS/Preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin виявив сторінку HTTPS, яка намагається викликати URL-адресу сервера HTTP. Браузери блокують цей запит до того, як він досягне вашого сервера.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin виявлено помилку запиту на рівні браузера, яка зазвичай спричинена відсутністю CORS або заголовків попередньої перевірки на медіа-сервері.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Цільова URL-адреса: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Деталі: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Поточний контекст виконання';

  @override
  String get webDiagnosticsOrigin => 'Походження';

  @override
  String get webDiagnosticsScheme => 'схема';

  @override
  String get webDiagnosticsPluginMode => 'Режим плагіна';

  @override
  String get webDiagnosticsWebRtcScan => 'Сканування WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'Примусова URL-адреса сервера';

  @override
  String get webDiagnosticsDefaultServerUrl =>
      'URL-адреса сервера за замовчуванням';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'URL-адреса проксі-сервера виявлення';

  @override
  String get notConfigured => 'не налаштовано';

  @override
  String get webDiagnosticsMixedContent => 'Змішаний вміст';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Ця сторінка завантажується через HTTPS, але одна або кілька налаштованих URL-адрес є HTTP. Браузери блокують HTTPS-сторінки від викликів HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Виправлення: обслуговуйте свій медіа-сервер або кінцеву точку проксі через HTTPS або завантажуйте Moonfin через HTTP лише в надійних локальних мережах.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'З поточних налаштувань середовища виконання не виявлено явної конфігурації змішаного вмісту.';

  @override
  String get webDiagnosticsCorsChecklist => 'Контрольний список CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Дозволити джерело браузера в Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Додайте авторизацію, X-Emby-авторизацію та X-Emby-токен у Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Відкрийте Content-Range і Accept-Ranges для потокової передачі та поведінки пошуку.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Повернути 204 до OPTIONS запитів перед друком.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Приклад фрагмента заголовка (стиль nginx)';

  @override
  String get note => 'Примітка';

  @override
  String get webDiagnosticsNonWebNote =>
      'Цей маршрут діагностики призначений для веб-складання. Якщо ви бачите це на іншій платформі, ці перевірки можуть не застосовуватися.';

  @override
  String get backToServerSelect => 'Назад до сервера Виберіть';

  @override
  String get signOutAllUsers => 'Вийти з усіх користувачів';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Дозвіл на мікрофон назавжди заборонено. Увімкніть його в налаштуваннях системи.';

  @override
  String get voiceSearchPermissionRequired =>
      'Для голосового пошуку потрібен доступ до мікрофона.';

  @override
  String get voiceSearchNoMatch => 'Не зрозумів. Спробуйте знову.';

  @override
  String get voiceSearchNoSpeechDetected => 'Мовлення не виявлено.';

  @override
  String get voiceSearchMicrophoneError => 'Помилка мікрофона.';

  @override
  String get voiceSearchNeedsInternet =>
      'Для голосового пошуку потрібен Інтернет.';

  @override
  String get voiceSearchServiceBusy =>
      'Голосовий сервіс зайнятий. Спробуйте знову.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Дозвіл на мікрофон назавжди заборонено.';

  @override
  String get microphonePermissionDenied => 'У дозволі на мікрофон відмовлено.';

  @override
  String get speechRecognitionUnavailable =>
      'Розпізнавання мовлення недоступне на цьому пристрої.';

  @override
  String get openIosRoutePicker => 'Відкрийте засіб вибору маршруту iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay засіб вибору маршруту недоступний на цьому пристрої.';

  @override
  String get videos => 'Відео';

  @override
  String get programs => 'Програми';

  @override
  String get songs => 'Пісні';

  @override
  String get photoAlbums => 'Фотоальбоми';

  @override
  String get photos => 'Фотографії';

  @override
  String get people => 'люди';

  @override
  String get recentlyReleasedEpisodes => 'Нещодавно випущені епізоди';

  @override
  String get watchAgain => 'Дивіться ще раз';

  @override
  String get guestAppearances => 'Виступ гостей';

  @override
  String get appearancesSeerr => 'Поява (Seerr)';

  @override
  String get crewContributionsSeerr => 'Внесок знімальної групи (Seerr)';

  @override
  String get personWebsite => 'Офіційний вебсайт';

  @override
  String get watchWithGroup => 'Дивіться з групою';

  @override
  String get watchPartyGroupSubtitles => 'Субтитри для всіх';

  @override
  String get watchPartyOwnSubtitles => 'На вибір кожного';

  @override
  String get watchPartyLobby => 'У лобі';

  @override
  String get watchPartyUpNextLabel => 'Далі до перегляду';

  @override
  String get watchPartyRoomSettings => 'Налаштування кімнати';

  @override
  String get watchPartyCodeOrLink => 'Код кімнати або посилання-запрошення';

  @override
  String get watchPartyCopyInvite => 'Скопіювати посилання-запрошення';

  @override
  String get watchPartyInviteCopied => 'Посилання-запрошення скопійовано';

  @override
  String get watchPartyLetEveryoneVote => 'Дозволити всім голосувати за фільми';

  @override
  String get watchPartyVoteHelp =>
      'Додайте фільми для голосування, а потім відтворіть потрібний. Епізоди серіалів, як і раніше, вибираєте ви.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Голосуйте за те, що хочете переглянути. Організатор запустить один із варіантів.';

  @override
  String get watchPartySearchMovies => 'Пошук фільмів';

  @override
  String get watchPartyNoSuggestions =>
      'Поки що немає фільмів для голосування.';

  @override
  String get watchPartySuggested => 'Додано до голосування спільного перегляду';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count голосу',
      many: '$count голосів',
      few: '$count голоси',
      one: '$count голос',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Спільний перегляд';

  @override
  String get watchPartyUnavailable =>
      'Цей сервер не підтримує спільний перегляд.';

  @override
  String get watchPartyRoomCode => 'Код кімнати';

  @override
  String get watchPartyStart => 'Почати спільний перегляд';

  @override
  String get watchPartyPickTitle =>
      'Відкрийте фільм або серіал і виберіть «Дивитися разом», щоб обрати, що дивитимуться всі.';

  @override
  String get watchPartyWaitingForHost => 'Очікуємо вибору організатора.';

  @override
  String get watchPartyShareCode =>
      'Інші учасники можуть приєднатися за цим кодом на екрані «Спільний перегляд».';

  @override
  String get watchPartyReconnecting => 'Повторне підключення...';

  @override
  String get watchPartyOffline => 'не в мережі';

  @override
  String get watchPartyStartForEveryone => 'Запустити для всіх';

  @override
  String watchPartyResumeAt(String time) {
    return 'Продовжити з $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Почати спочатку';

  @override
  String watchPartyResumeWhere(String name) {
    return 'З місця зупинки користувача $name — це найраніша позиція серед усіх тут.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Найраніший момент, до якого дійшов хтось з учасників.';

  @override
  String get watchPartyResumeYours =>
      'Де ви зупинилися. Усі почнуть із цього моменту.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count людини ще не почали перегляд.',
      many: '$count людей ще не почали перегляд.',
      few: '$count людини ще не почали перегляд.',
      one: '$count людина ще не почала перегляд.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Повернутися до лобі';

  @override
  String get watchPartyGuestsCanPause =>
      'Гості можуть відтворювати й призупиняти';

  @override
  String get watchPartyEnd => 'Завершити для всіх';

  @override
  String get watchPartyEnded => 'Спільний перегляд завершено.';

  @override
  String get watchPartyStaged => 'Вибрано для спільного перегляду';

  @override
  String watchPartyUpNext(String title) {
    return 'На черзі: $title';
  }

  @override
  String get watchParties => 'SyncPlay Увімкнено';

  @override
  String get watchPartyStartWith => 'Починати спільний перегляд через';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Чат, реакції та голосування. Працює на Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Власна функція Jellyfin. Друзі з інших застосунків Jellyfin можуть приєднатися.';

  @override
  String get watchPartyServiceNote =>
      'Ви можете приєднуватися до кімнат обох типів. Це впливає лише на ті, які створюєте ви.';

  @override
  String get watchPartyDuringParty => 'Під час вечірки';

  @override
  String get watchPartyChatOverlay => 'Показувати чат поверх відео';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Нові повідомлення з\'являються на кілька секунд';

  @override
  String get watchPartyAlerts => 'Сповіщення про спільні перегляди';

  @override
  String get watchPartyAlertsSubtitle =>
      'Повідомляти, коли хтось на цьому сервері створює вечірку';

  @override
  String get watchPartyJoinWithCode => 'Приєднатися за кодом';

  @override
  String get watchPartyOnThisServer => 'На цьому сервері';

  @override
  String watchPartyCountOnServer(int count) {
    return 'На цьому сервері: $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'Щоб приєднатися, потрібен доступ до елемента. Кімната закривається, коли з неї виходить останній учасник.';

  @override
  String get watchPartyRoomsEmpty =>
      'Тут з\'являються спільні перегляди, до яких можна приєднатися. Отримали від когось код? Виберіть «Приєднатися за кодом».';

  @override
  String get watchPartyPasteHint =>
      'Сюди також можна вставити посилання-запрошення. На телефоні воно відкриє Moonfin одразу в кімнаті вечірки.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дивляться',
      many: '$count дивляться',
      few: '$count дивляться',
      one: '$count дивиться',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Вечірка $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Керують усі';

  @override
  String get watchPartyVotingNow => 'Голосування за те, що дивитися';

  @override
  String get watchPartyNeedsMoonbase =>
      'Для спільних переглядів на цьому сервері потрібен Moonbase';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Попросіть адміністратора сервера встановити плагін Moonbase. У Jellyfin SyncPlay усе одно працює без нього.';

  @override
  String get watchPartyWrongPin => 'Цей PIN-код не підійшов. Спробуйте ще раз.';

  @override
  String get watchPartyTooManyTries => 'Забагато спроб. Зачекайте хвилину.';

  @override
  String get watchPartyFull =>
      'У цьому спільному перегляді немає вільних місць.';

  @override
  String get watchPartyNoSuchCode => 'Кімнати з таким кодом немає.';

  @override
  String get watchPartyNoAccess =>
      'У вас немає доступу до контенту, який вони дивляться.';

  @override
  String get watchPartyRemoved =>
      'Організатор вилучив вас зі спільного перегляду.';

  @override
  String get watchPartyYours => 'Ваш спільний перегляд';

  @override
  String get watchPartyInviteHint =>
      'Вставте посилання в будь-який чат. Воно відкриє сторінку на цьому сервері з кнопкою «Відкрити в Moonfin».';

  @override
  String get watchPartySendInvite => 'Надішліть запрошення';

  @override
  String get watchPartyScanInvite =>
      'Відскануйте з телефона, щоб отримати посилання для запрошення, і надішліть його звідти. Або просто поділіться кодом.';

  @override
  String get watchPartyStartsTogether =>
      'Відтворення чекає на плеєри всіх учасників (до 10 секунд), а потім запускає відлік: 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Синхронізовано';

  @override
  String get watchPartyStatusCatchingUp => 'Наздоганяє';

  @override
  String get watchPartyStatusBuffering => 'Буферизація';

  @override
  String get watchPartyStatusNotWatching => 'Не дивиться';

  @override
  String get watchPartyStatusReady => 'Готово';

  @override
  String get watchPartyStatusJoining => 'Приєднується';

  @override
  String get watchPartyHost => 'Організатор';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Очікування плеєра: $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Очікування $count плеєра',
      many: 'Очікування $count плеєрів',
      few: 'Очікування $count плеєрів',
      one: 'Очікування $count плеєра',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Починаємо без очікування через $seconds с';
  }

  @override
  String get watchPartyStartingTogether => 'Починаємо разом';

  @override
  String watchPartyToastPaused(String name) {
    return '$name ставить на паузу';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name продовжує перегляд';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name перемотує до $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name приєднується';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name залишає кімнату';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name перемикає на «$title»';
  }

  @override
  String get watchPartyToastYouAreHost => 'Тепер ви організатор';

  @override
  String watchPartyToastNewHost(String name) {
    return 'Тепер організатор — $name';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Тепер усі можуть керувати відтворенням';

  @override
  String get watchPartyToastHostControls =>
      'Тепер відтворенням керує лише організатор';

  @override
  String get watchPartyOnlyHostControls =>
      'Керувати відтворенням може лише організатор.';

  @override
  String get watchPartyToastReconnecting =>
      'Повторне підключення до кімнати...';

  @override
  String get watchPartyToastReconnected => 'Знову в спільному перегляді';

  @override
  String watchPartyToastEnded(String name) {
    return 'Вечірку $name завершено';
  }

  @override
  String get watchPartyChat => 'Чат';

  @override
  String get watchPartySendToParty => 'Надіслати учасникам';

  @override
  String get watchPartyBackToClose => '«Назад» — закрити';

  @override
  String get watchPartyType => 'Тип';

  @override
  String get watchPartyReplyHaha => 'Ха-ха';

  @override
  String get watchPartyReplyNoWay => 'Та ну';

  @override
  String get watchPartyReplyPausePlease => 'Пауза, будь ласка';

  @override
  String get watchPartyReplyBrb => 'Скоро повернуся';

  @override
  String get watchPartyReplyAgain => 'Ще раз!';

  @override
  String get watchPartyReactionLove => 'Обожнюю';

  @override
  String get watchPartyReactionHaha => 'Ха-ха';

  @override
  String get watchPartyReactionWow => 'Вау';

  @override
  String get watchPartyReactionSad => 'Сумно';

  @override
  String get watchPartyReactionFire => 'Вогонь';

  @override
  String get watchPartyReactionPopcorn => 'Попкорн';

  @override
  String get watchPartyMakeHost => 'Зробити організатором';

  @override
  String get watchPartyEveryoneControls => 'Усі можуть керувати відтворенням';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Будь-хто може відтворювати, призупиняти та пропускати';

  @override
  String get watchPartyRoomPin => 'PIN-код кімнати';

  @override
  String get watchPartyRoomPinHint => 'Запитувати PIN перед приєднанням';

  @override
  String get watchPartyPinDigits => 'Від 4 до 8 цифр';

  @override
  String get watchPartyLeave => 'Вийти';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Вийти · організатор: $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name розпочинає спільний перегляд';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count у лобі',
      many: '$title · $count у лобі',
      few: '$title · $count у лобі',
      one: '$title · $count у лобі',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'На першому місці у «Спільних переглядах» на «Головній»';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Це запрошення на сервер, який ви ще не додали: $address. Додайте його та увійдіть, щоб приєднатися.';
  }

  @override
  String get disk => 'диск';

  @override
  String get openInBrowser => 'Відкрити в браузері';

  @override
  String get achievementBadges => 'Значки досягнень';

  @override
  String get achievementBadgesSubtitle =>
      'Значки, ранги й завдання за ваші перегляди';

  @override
  String get achievementsBadges => 'Значки';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return 'Розблоковано значків: $unlocked із $total';
  }

  @override
  String get achievementsUnlockToasts => 'Сповіщення про розблокування';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Показувати сповіщення, коли ви відкриваєте значок';

  @override
  String get achievementsUnlockedNotification => 'Досягнення розблоковано';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Розблоковано $count досягнення',
      many: 'Розблоковано $count досягнень',
      few: 'Розблоковано $count досягнення',
      one: 'Розблоковано $count досягнення',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+ще $count';
  }

  @override
  String get achievementsQuests => 'Завдання';

  @override
  String achievementsQuestCount(int count) {
    return 'Виконано: $count';
  }

  @override
  String get achievementsLeaderboard => 'Таблиця лідерів';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Порівняння з іншими користувачами цього сервера';

  @override
  String get achievementsRecap => 'Короткий зміст';

  @override
  String get achievementsRecapSubtitle => 'Що ви нещодавно дивилися';

  @override
  String get achievementsLibraryCompletion => 'Завершеність медіатеки';

  @override
  String achievementsLibraryCount(int count) {
    return 'Медіатек: $count';
  }

  @override
  String achievementsScore(int score) {
    return 'Бали: $score';
  }

  @override
  String get achievementsScoreLabel => 'Бали';

  @override
  String get achievementsTopRank => 'Досягнуто найвищого рангу';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return 'Балів до рангу $tier: $points';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Серія днів: $days';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Рекорд: $days днів';
  }

  @override
  String get achievementsShowcase => 'Вітрина';

  @override
  String get achievementsUnlocked => 'Розблоковано';

  @override
  String get achievementsLocked => 'Заблоковано';

  @override
  String get achievementsNothingHere => 'Тут поки що нічого немає.';

  @override
  String get achievementsHiddenBadge => 'Приховане досягнення';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Розблоковано $date';
  }

  @override
  String achievementsPoints(int points) {
    return 'Балів: $points';
  }

  @override
  String get achievementsDailyQuests => 'Щодня';

  @override
  String get achievementsWeeklyQuests => 'Щотижня';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Замінити щоденні завдання';

  @override
  String get achievementsRerollWeekly => 'Замінити щотижневі завдання';

  @override
  String get achievementsRerollOffer => 'Замінити цей набір на інший';

  @override
  String get achievementsRerollSpentDaily =>
      'Використано сьогодні, відновиться опівночі (UTC)';

  @override
  String get achievementsRerollSpentWeekly =>
      'Використано цього тижня, відновиться в понеділок (UTC)';

  @override
  String get achievementsRerollConfirm => 'Замінити ці завдання?';

  @override
  String get achievementsRerollConfirmBody =>
      'Ви отримуєте одну щоденну та одну щотижневу заміну завдання, і ця дія її використає.';

  @override
  String get achievementsRerollFailed => 'Не вдалося замінити ці завдання.';

  @override
  String get achievementsSuggested => 'Рекомендовано до перегляду';

  @override
  String get achievementsNoSuggestions =>
      'Для цього значка немає рекомендацій.';

  @override
  String get achievementsProgressLabel => 'Прогрес';

  @override
  String get achievementsLoadout => 'Спорядження';

  @override
  String get achievementsLoadoutSubtitle => 'Доступні бали та ваші підсилення';

  @override
  String get achievementsAppearance => 'Зовнішній вигляд';

  @override
  String get achievementsAppearanceSubtitle =>
      'Аватар і титул у вашому профілі';

  @override
  String get achievementsAvatars => 'Аватари';

  @override
  String get achievementsTitles => 'Назви';

  @override
  String get achievementsEquipped => 'Застосовано';

  @override
  String get achievementsOwned => 'У власності';

  @override
  String achievementsEarnedAt(int score) {
    return 'Відкривається за загального рахунку $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'На цьому сервері немає доступних аватарів чи титулів.';

  @override
  String get achievementsAppearanceFailed =>
      'Не вдалося змінити вигляд профілю.';

  @override
  String get achievementsPowerUps => 'Підсилювачі';

  @override
  String get achievementsStats => 'Статистика';

  @override
  String get achievementsStatsSubtitle =>
      'Ваші рекорди та показники роботи сервера';

  @override
  String get achievementsStatsWatched => 'Переглянуто';

  @override
  String get achievementsStatsBests => 'Рекорди';

  @override
  String get achievementsStatsHabits => 'Звички';

  @override
  String get achievementsStatsVariety => 'Різноманіття';

  @override
  String get achievementsStatsServer => 'Цей сервер';

  @override
  String get achievementsStatsClock => 'Коли ви дивитеся';

  @override
  String get achievementsStatItems => 'Переглянуто елементів';

  @override
  String get achievementsStatMovies => 'Переглянуто фільмів';

  @override
  String get achievementsStatSeries => 'Завершено серіалів';

  @override
  String get achievementsStatHours => 'Переглянуто годин';

  @override
  String get achievementsStatDays => 'Днів перегляду';

  @override
  String get achievementsStatRewatches => 'Повторні перегляди';

  @override
  String get achievementsStatBestWatchStreak => 'Найкраща серія переглядів';

  @override
  String get achievementsStatBestLoginStreak => 'Найкраща серія входів';

  @override
  String get achievementsStatMostEpisodes => 'Найбільше епізодів за день';

  @override
  String get achievementsStatMostMovies => 'Найбільше фільмів за день';

  @override
  String get achievementsStatLongestItem => 'Найдовший елемент';

  @override
  String get achievementsStatBestCombo => 'Найкраще комбо';

  @override
  String get achievementsStatLateNight => 'Пізні нічні перегляди';

  @override
  String get achievementsStatEarlyMorning => 'Ранкових сеансів';

  @override
  String get achievementsStatWeekend => 'Сеанси у вихідні';

  @override
  String get achievementsStatDaysSignedIn => 'Днів входу';

  @override
  String get achievementsStatLibraries => 'Відвідано медіатек';

  @override
  String get achievementsStatGenres => 'Переглянуто жанрів';

  @override
  String get achievementsStatDecades => 'Переглянуто десятиліть';

  @override
  String get achievementsStatCountries => 'Переглянуто країн';

  @override
  String get achievementsStatLanguages => 'Переглянуто мов';

  @override
  String get achievementsStatUsers => 'Користувачі';

  @override
  String get achievementsStatBadgesUnlocked => 'Розблоковано значків';

  @override
  String get achievementsStatScoreEarned => 'Набрано балів';

  @override
  String get achievementsStatCommonBadge => 'Найпоширеніший значок';

  @override
  String get achievementsActivity => 'діяльність';

  @override
  String get achievementsActivitySubtitle =>
      'Що останнім часом розблоковано на сервері';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user: розблоковано «$badge»';
  }

  @override
  String get achievementsShop => 'Крамниця';

  @override
  String get achievementsShopSubtitle =>
      'Витрачайте бали на додаткові підсилення';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Зараз у продажу нічого немає.';

  @override
  String get achievementsBuyConfirm => 'Придбати це?';

  @override
  String get achievementsBuyConfirmBody =>
      'Це одразу спишеться з вашого запасу балів.';

  @override
  String get achievementsBuyFailed => 'Не вдалося здійснити покупку.';

  @override
  String get achievementsScoreBank => 'Баланс балів';

  @override
  String get achievementsBoost => 'Підсилення XP';

  @override
  String get achievementsBoostBody =>
      'Подвоює бали на годину. Повторна активація перезапускає відлік.';

  @override
  String get achievementsDoubleCredit => 'Подвійний залік';

  @override
  String get achievementsDoubleCreditBody =>
      'Наступний завершений перегляд зарахується для значків двічі.';

  @override
  String get achievementsStreakFreeze => 'Замороження серії';

  @override
  String get achievementsStreakFreezeBody =>
      'Перекриває один пропущений день. У запасі можна зберігати лише 1.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У вас $count',
      many: 'У вас $count',
      few: 'У вас $count',
      one: 'У вас $count',
      zero: 'Немає',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Діє зараз';

  @override
  String get achievementsUsePowerUp => 'Використати це підсилення?';

  @override
  String get achievementsUsePowerUpBody =>
      'Буде використано одразу після підтвердження.';

  @override
  String get achievementsPowerUpFailed =>
      'Не вдалося використати це підсилення.';

  @override
  String get achievementsHours => 'Години';

  @override
  String get achievementsStreak => 'Серія';

  @override
  String get achievementsPeriodWeek => 'Тиждень';

  @override
  String get achievementsPeriodMonth => 'Місяць';

  @override
  String get achievementsPeriodYear => 'Рік';

  @override
  String achievementsDaysWatched(int count) {
    return 'Днів перегляду: $count';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'Отримано значків: $count';
  }

  @override
  String get achievementsTopDirectors => 'Топ режисерів';

  @override
  String get achievementsTopActors => 'Топ акторів';

  @override
  String get achievementsLoadFailed =>
      'Не вдалося завантажити ваші досягнення.';

  @override
  String get friends => 'Друзі';

  @override
  String get friendsSubtitle =>
      'Дивіться, хто в мережі, та спілкуйтеся з іншими на цьому сервері';

  @override
  String get friendsShowButton => 'Показувати кнопку «Друзі»';

  @override
  String get friendsShowButtonSubtitle =>
      'Друзі та чат із плагіна Achievement Badges';

  @override
  String get friendsMessages => 'Повідомлення';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочитаного повідомлення',
      many: '$count непрочитаних повідомлень',
      few: '$count непрочитані повідомлення',
      one: '$count непрочитане повідомлення',
      zero: 'Немає непрочитаних повідомлень',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Запити в друзі';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count очікує на вас',
      many: '$count очікують на вас',
      few: '$count очікують на вас',
      one: '$count очікує на вас',
      zero: 'Немає запитів',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Додати друзів';

  @override
  String get friendsAddSubtitle => 'Знайти людей на цьому сервері';

  @override
  String get friendsPrivacy => 'Конфіденційність';

  @override
  String get friendsPrivacySubtitle => 'Що бачать ваші друзі';

  @override
  String get friendsOnline => 'У мережі';

  @override
  String get friendsOffline => 'Не в мережі';

  @override
  String get friendsNone =>
      'Друзів ще немає. Додайте людей із цього сервера, щоб бачити їх тут.';

  @override
  String friendsWatching(String title) {
    return 'Дивиться «$title»';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Останній перегляд: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Останній візит: $time';
  }

  @override
  String get friendsLoadFailed =>
      'Не вдалося завантажити вміст. Перевірте з\'єднання та спробуйте ще раз.';

  @override
  String get friendsActionFailed =>
      'Не вдалося виконати дію. Спробуйте знову трохи згодом.';

  @override
  String get friendsIncoming => 'Очікують на вас';

  @override
  String get friendsOutgoing => 'Надіслані вами';

  @override
  String get friendsNoRequests => 'Немає запитів у друзі.';

  @override
  String get friendsAccept => 'Прийняти';

  @override
  String get friendsDecline => 'відхилити';

  @override
  String get friendsCancelRequest => 'Скасувати запит';

  @override
  String friendsRequestFrom(String name) {
    return '$name хоче додати вас у друзі';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Відкликати запит, надісланий користувачеві $name?';
  }

  @override
  String get friendsSearchHint => 'Пошук людей';

  @override
  String get friendsNoMatches => 'Нікого з таким ім\'ям не знайдено.';

  @override
  String friendsRequestSent(String name) {
    return 'Запит надіслано для $name';
  }

  @override
  String get friendsSendRequest => 'Додати в друзі';

  @override
  String get friendsSendMessage => 'Надіслати повідомлення';

  @override
  String friendsOpenItem(String title) {
    return 'Відкрити $title';
  }

  @override
  String get friendsRemove => 'Прибрати з друзів';

  @override
  String friendsRemoveBody(String name) {
    return 'Прибрати $name зі списку друзів? Ви зможете знову додати цю людину пізніше.';
  }

  @override
  String get friendsBlock => 'Заблокувати';

  @override
  String get friendsUnblock => 'Розблокувати';

  @override
  String friendsBlockBody(String name) {
    return 'Заблокувати $name? Ви не зможете надсилати одне одному особисті повідомлення. Спільні групові чати залишаться відкритими.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Розблокувати користувача $name?';
  }

  @override
  String get friendsBlocked => 'Заблоковані користувачі';

  @override
  String friendsProfileHidden(String name) {
    return '$name приховує свій профіль.';
  }

  @override
  String get friendsAppearOffline => 'Показувати «Не в мережі»';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Друзі завжди бачитимуть вас не в мережі';

  @override
  String get friendsHideNowPlaying => 'Приховувати, що я дивлюся';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Друзі й надалі бачитимуть, що ви в мережі, але не те, що відтворюється';

  @override
  String get friendsHideLastWatched => 'Приховувати останній перегляд';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Друзі не бачитимуть, що ви дивилися востаннє, поки ви не в мережі';

  @override
  String get friendsMessageNotifications => 'Сповіщення про повідомлення';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Показувати банер, коли друг надсилає вам повідомлення';

  @override
  String get friendsMuteDuringPlayback => 'Без сповіщень під час відтворення';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Без банерів повідомлень під час відтворення відео чи гри';

  @override
  String get friendsSaveFailed => 'Не вдалося зберегти ваші налаштування.';

  @override
  String get chatNew => 'Нове повідомлення';

  @override
  String get chatNewSubtitle => 'Почати чат із другом';

  @override
  String get chatNewGroup => 'Нова група';

  @override
  String get chatNewGroupSubtitle => 'Спілкуйтеся з кількома друзями одночасно';

  @override
  String get chatNone => 'Повідомлень ще немає.';

  @override
  String get chatYou => 'Ви';

  @override
  String chatYouSaid(String text) {
    return 'Ви: $text';
  }

  @override
  String get chatPhoto => 'Фото';

  @override
  String get chatEmoji => 'Емодзі';

  @override
  String get chatEmojiSearch => 'Пошук емодзі';

  @override
  String get chatNoRecentEmoji => 'Немає нещодавніх емодзі';

  @override
  String get chatViewPhoto => 'Переглянути фото';

  @override
  String get chatHint => 'Напишіть повідомлення';

  @override
  String get chatAttach => 'Надіслати фото';

  @override
  String get chatEdited => 'змінено';

  @override
  String get chatSeen => 'Прочитано';

  @override
  String get chatSent => 'Надіслано';

  @override
  String get chatEditing => 'Редагування повідомлення';

  @override
  String get chatMessageOptions => 'Дії з повідомленням';

  @override
  String get chatDeleteBody => 'Видалити це повідомлення для всіх?';

  @override
  String get chatClear => 'Очистити розмову';

  @override
  String get chatClearBody =>
      'Видалити всі повідомлення в цьому чаті для всіх учасників?';

  @override
  String get chatGroupInfo => 'Інформація про групу';

  @override
  String get chatGroupName => 'Назва групи';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count учасника',
      many: '$count учасників',
      few: '$count учасники',
      one: '$count учасник',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Власник';

  @override
  String get chatAdmin => 'адмін';

  @override
  String get chatMakeAdmin => 'Зробити адміністратором';

  @override
  String get chatRemoveAdmin => 'Забрати права адміністратора';

  @override
  String get chatRemoveMember => 'Прибрати з групи';

  @override
  String get chatAddMember => 'Додати людей';

  @override
  String get chatNobodyToAdd => 'Більше нікого додавати.';

  @override
  String get chatLeave => 'Вийти з групи';

  @override
  String get chatLeaveBody =>
      'Вийти з цієї групи? Щоб повернутися, хтось має додати вас знову.';

  @override
  String get chatCreate => 'Створити групу';

  @override
  String get chatPickMembers => 'Виберіть щонайменше двох друзів';

  @override
  String chatNewMessageFrom(String name) {
    return 'Нове повідомлення від $name';
  }

  @override
  String get chatImageTooLarge => 'Розмір зображення перевищує 8 МБ.';

  @override
  String get chatImageUnsupported =>
      'Можна надсилати лише зображення у форматах PNG, JPEG, GIF і WebP.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Вбудований браузер недоступний на цій платформі.';

  @override
  String get adminRestartServerConfirmation =>
      'Ви впевнені, що бажаєте перезапустити сервер?';

  @override
  String get adminShutdownServerConfirmation =>
      'Ви впевнені, що хочете вимкнути сервер? Вам потрібно буде перезапустити його вручну.';

  @override
  String get internal => 'внутрішній';

  @override
  String get idle => 'Бездіяльність';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Користувачів не знайдено';

  @override
  String get adminNoUsersMatchSearch =>
      'Жоден користувач не відповідає вашому запиту';

  @override
  String get adminNoDevicesFound => 'Пристроїв не знайдено';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Жоден пристрій не відповідає поточним фільтрам';

  @override
  String get remoteAccess => 'Віддалений доступ';

  @override
  String get localOnly => 'Тільки місцеві';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Не вдалося завантажити медіааналітику';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Об’єднана аналітика для всіх медіабібліотек.';

  @override
  String get analyticsTopArtists => 'Найкращі виконавці';

  @override
  String get analyticsTopAuthors => 'Найкращі автори';

  @override
  String get analyticsTopContributors => 'Найкращі учасники';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бібліотеки',
      many: '$count бібліотек',
      few: '$count бібліотеки',
      one: '$count бібліотека',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Для цього вибору ще немає доступних проіндексованих медіа-сум.';

  @override
  String get analyticsLibraryDetails => 'Відомості про бібліотеку';

  @override
  String get analyticsLibraryBreakdown => 'Розбивка бібліотеки';

  @override
  String get analyticsNoLibrariesAvailable => 'Немає доступних бібліотек.';

  @override
  String get analyticsLibraryShare => 'Частка елементів за медіатеками';

  @override
  String get analyticsTopRating => 'Найпоширеніший рейтинг';

  @override
  String get analyticsTypicalRuntime => 'Типова тривалість';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% елементів';
  }

  @override
  String get adminServerAdministrationTitle => 'Адміністрування сервера';

  @override
  String get adminServerPathData => 'дані';

  @override
  String get adminServerPathImageCache => 'Кеш зображень';

  @override
  String get adminServerPathCache => 'Кеш';

  @override
  String get adminServerPathLogs => 'Журнали';

  @override
  String get adminServerPathMetadata => 'Метадані';

  @override
  String get adminServerPathTranscode => 'Перекодувати';

  @override
  String get adminServerPathWeb => 'Інтернет';

  @override
  String get adminNoServerPathsReturned =>
      'Цей сервер не повертає шляхи до сервера.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% використано';
  }

  @override
  String get userActivity => 'Активність користувача';

  @override
  String get systemEvents => 'Системні події';

  @override
  String get needsAttention => 'Потребує уваги';

  @override
  String get homeVideos => 'Домашнє відео';

  @override
  String get mixedContent => 'Змішаний вміст';

  @override
  String get homeVideosAndPhotos => 'Домашнє відео та фото';

  @override
  String get mixedMoviesAndShows => 'Змішані фільми та шоу';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Записів не знайдено';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'В архіві .$extension не знайдено сторінок із зображеннями.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Помилка вбудованого рендерера ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Помилка візуалізації EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Відсутній локальний файл для читача: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status під час відкриття даних книги з $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Немає доступної кінцевої точки читаної книги';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Непідтримуваний формат архіву коміксів: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Плагін вилучення CBR недоступний на цій платформі.';

  @override
  String get failedToExtractCbrArchive => 'Не вдалося розпакувати архів .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Видобуток CB7 недоступний на цій платформі.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Плагін вилучення CB7 недоступний на цій платформі.';

  @override
  String get autoHdrSwitching => 'Автоматичне перемикання HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Автоматично вмикайте HDR для відтворення відео HDR і відновлюйте режим відображення після виходу.';

  @override
  String get whenFullscreen => 'У повноекранному режимі';

  @override
  String get changeArtwork => 'Змінити обкладинку';

  @override
  String get missing => 'Відсутнє';

  @override
  String get clearAllArtworkButton => 'Очистити всі обкладинки?';

  @override
  String get clearAllArtworkWarning =>
      'Ви впевнені, що хочете очистити всі завантажені обкладинки?';

  @override
  String get confirmClear => 'Підтвердити очищення';

  @override
  String confirmClearMessage(String itemType) {
    return 'Ви впевнені, що хочете очистити це зображення ($itemType)?';
  }

  @override
  String get uploadButton => 'Вивантажити?';

  @override
  String get resolutionLabel => 'Роздільна здатність: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Показувати лише обкладинки мовою інтерфейсу';

  @override
  String get confirmClearAll => 'Підтвердити очищення всього';

  @override
  String get imageUploadSuccess => 'Зображення успішно вивантажено!';

  @override
  String imageUploadFailed(String error) {
    return 'Не вдалося вивантажити зображення: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Не вдалося встановити зображення: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Не вдалося видалити зображення: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Не вдалося очистити всі обкладинки: $error';
  }

  @override
  String get yes => 'Так';

  @override
  String get posterCategory => 'Постер';

  @override
  String get backdropsCategory => 'Тла';

  @override
  String get bannerCategory => 'Банер';

  @override
  String get logoCategory => 'Логотип';

  @override
  String get thumbnailCategory => 'Мініатюра';

  @override
  String get artCategory => 'Ілюстрація';

  @override
  String get discArtCategory => 'Зображення диска';

  @override
  String get screenshotCategory => 'Знімок екрана';

  @override
  String get boxCoverCategory => 'Обкладинка коробки';

  @override
  String get boxRearCoverCategory => 'Задня обкладинка коробки';

  @override
  String get menuArtCategory => 'Ілюстрація меню';

  @override
  String get confirmItemPoster => 'постер';

  @override
  String get confirmItemBackdrop => 'тло';

  @override
  String get confirmItemBanner => 'банер';

  @override
  String get confirmItemLogo => 'логотип';

  @override
  String get confirmItemThumbnail => 'мініатюра';

  @override
  String get confirmItemArt => 'ілюстрація';

  @override
  String get confirmItemDiscArt => 'зображення диска';

  @override
  String get confirmItemScreenshot => 'знімок екрана';

  @override
  String get confirmItemBoxCover => 'обкладинка коробки';

  @override
  String get confirmItemBoxRearCover => 'задня обкладинка коробки';

  @override
  String get confirmItemMenuArt => 'ілюстрація меню';

  @override
  String get resolutionAll => 'Усі';

  @override
  String get resolutionHigh => 'Висока (1080p+)';

  @override
  String get resolutionMedium => 'Середня (720p)';

  @override
  String get resolutionLow => 'Низька (<720p)';

  @override
  String get sources => 'Джерела';

  @override
  String get audiobookChapters => 'Розділи';

  @override
  String get audiobookBookmarks => 'Закладки';

  @override
  String get audiobookNotes => 'Нотатки';

  @override
  String get audiobookQueue => 'Черга';

  @override
  String get audiobookTimeline => 'Хронологія';

  @override
  String get audiobookTimelineEmpty => 'Хронологія порожня';

  @override
  String get audiobookFocusedTimeline => 'Сфокусована хронологія';

  @override
  String get audiobookFullTimeline => 'Повна хронологія';

  @override
  String get audiobookExportBookmarks => 'Експортувати закладки';

  @override
  String get audiobookExportNotes => 'Експортувати нотатки';

  @override
  String get audiobookExportAll => 'Експортувати все';

  @override
  String audiobookExportSuccess(String path) {
    return 'Експортовано до $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Помилка експорту: $error';
  }

  @override
  String get audiobookLyrics => 'Текст';

  @override
  String get audiobookAddBookmark => 'Додати закладку';

  @override
  String get audiobookAddNote => 'Додати нотатку';

  @override
  String get audiobookEditNote => 'Редагувати нотатку';

  @override
  String get audiobookNoteHint => 'Напишіть нотатку для цього моменту';

  @override
  String get audiobookSleepTimer => 'Таймер сну';

  @override
  String get audiobookSleepOff => 'Вимкнено';

  @override
  String get audiobookSleepEndOfChapter => 'Кінець розділу';

  @override
  String get audiobookSleepCustom => 'Власний';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Залишилось $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хв',
      one: '1 хв',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Швидкість відтворення';

  @override
  String get audiobookRemainingTime => 'Залишилось';

  @override
  String get audiobookElapsedTime => 'Минуло';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Назад $seconds с';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Вперед $seconds с';
  }

  @override
  String get audiobookPreviousChapter => 'Попередній розділ';

  @override
  String get audiobookNextChapter => 'Наступний розділ';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Розділ $current з $total';
  }

  @override
  String get audiobookNoChapters => 'Немає розділів';

  @override
  String get audiobookNoBookmarks => 'Поки що немає закладок';

  @override
  String get audiobookNoNotes => 'Поки що немає нотаток';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Закладку додано на $position';
  }

  @override
  String get audiobookSpeedReset => 'Скинути до 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Зберегти';

  @override
  String get audiobookCancel => 'Скасувати';

  @override
  String get audiobookDelete => 'Видалити';

  @override
  String get subtitlePreferencesDescription =>
      'Змініть режими субтитрів, типові мови, вигляд і параметри рендерингу.';

  @override
  String get subtitleRendering => 'Рендеринг субтитрів';

  @override
  String get displayOptions => 'Параметри відображення';

  @override
  String get releaseDateAscending => 'Дата виходу (за зростанням)';

  @override
  String get releaseDateDescending => 'Дата виходу (за спаданням)';

  @override
  String get groupContributions => 'Групувати внески';

  @override
  String get groupMultipleRoles => 'Групувати кілька ролей';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Попередження про доступ на запис до бібліотеки';

  @override
  String get libraryWriteAccessHowToFix => 'Як це виправити:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Надайте службовому користувачу Jellyfin (напр., jellyfin або PUID/PGID у Docker) права на запис до тек вашої медіабібліотеки на сервері.\n\n2. Або відкрийте Jellyfin Dashboard -> Libraries, відредагуйте цю бібліотеку та вимкніть параметр «Save artwork into media folders», щоб зберігати обкладинки у внутрішній базі даних Jellyfin.';

  @override
  String get dismiss => 'Закрити';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Вашу бібліотеку «$libraryName» налаштовано зберігати обкладинки безпосередньо в теках медіа (параметр «Save artwork into media folders» увімкнено). Проте Jellyfin перевірив доступ на запис і не має дозволу записувати файли до цього каталогу:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Схоже, Jellyfin не вдалося оновити обкладинку. Вашу бібліотеку налаштовано зберігати обкладинки безпосередньо в теках медіа (параметр «Save artwork into media folders» увімкнено). Ця помилка зазвичай виникає, коли процес сервера Jellyfin не має дозволу записувати файли до ваших каталогів медіа.';

  @override
  String get replay => 'Відтворити знову';

  @override
  String get fileInformation => 'Інформація про файл';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Розмір: $size  •  Формат: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Дата додавання: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Показати всі аудіодоріжки ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Показати всі доріжки субтитрів ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Перевірка можливості прямого відтворення...';

  @override
  String get directPlayCapabilityLabel => 'Можливість прямого відтворення: ';

  @override
  String get forced => 'Примусові';

  @override
  String get transcodeContainerNotSupported =>
      'Формат контейнера не підтримується програвачем.';

  @override
  String get transcodeVideoCodecNotSupported => 'Відеокодек не підтримується.';

  @override
  String get transcodeAudioCodecNotSupported => 'Аудіокодек не підтримується.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Формат субтитрів не підтримується (потребує вшивання).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Аудіопрофіль не підтримується.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Відеопрофіль не підтримується.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Рівень відео не підтримується.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Роздільна здатність відео не підтримується цим пристроєм.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Глибина кольору відео не підтримується.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Частота кадрів відео не підтримується.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Бітрейт файлу перевищує ліміт потоку програвача.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Бітрейт відео перевищує ліміт потоку.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Бітрейт аудіо перевищує ліміт потоку.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Кількість аудіоканалів не підтримується.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Аудіокодек ($codec) не підтримується напряму.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Порада: якщо ваш аудіоресивер або саундбар підтримує $codec, увімкніть наскрізну передачу аудіо в налаштуваннях аудіо.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Кількість аудіоканалів ($channels кан.) перевищує обмеження програвача.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Порада: змініть параметр «Макс. кількість аудіоканалів» або налаштування багатоканального зведення в налаштуваннях аудіо.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Субтитри ASS/SSA потребують транскодування, оскільки пряме відтворення вимкнено.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Порада: увімкніть «Пряме відтворення ASS/SSA» у налаштуваннях відтворення, щоб відтворювати напряму без транскодування.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Для субтитрів PGS потрібне транскодування, оскільки пряме відтворення вимкнено.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Порада: увімкніть «Пряме відтворення PGS» у налаштуваннях відтворення, щоб відтворювати напряму без транскодування.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Формат субтитрів ($codec) не підтримується напряму, тому їх потрібно вшити у відео.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Бітрейт файлу ($fileBitrate) перевищує встановлений ліміт потокового відтворення ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Бітрейт файлу ($fileBitrate) перевищує ліміт потокового відтворення, заданий на сервері ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Порада: збільште «Макс. бітрейт потоку» у налаштуваннях відтворення, щоб дозволити пряму передачу.';

  @override
  String get transcodeResolutionHint =>
      'Порада: збільште значення параметра «Максимальна роздільна здатність» у налаштуваннях відтворення, щоб дозволити пряму передачу.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Динамічний діапазон відео (наприклад, Dolby Vision / HDR) не підтримується цим дисплеєм.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Пряме відтворення шару покращення Dolby Vision Profile 7 вимкнено.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Порада: увімкніть «Пряме відтворення Dolby Vision Profile 7» у налаштуваннях відтворення, якщо ваш дисплей підтримує цей режим.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Згідно з налаштуваннями користувача для резервного відтворення Dolby Vision вибрано транскодування.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Порада: встановіть для параметра «Резервний режим Dolby Vision» значення «Відтворювати як HDR10» у налаштуваннях відтворення, щоб уникнути транскодування.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Підключений дисплей не повідомляє про підтримку HDR або Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Підключений дисплей не підтримує HDR10, потрібний для резервного відтворення Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Частота дискретизації аудіо не підтримується.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Розрядність аудіо не підтримується.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Кількість опорних кадрів відео перевищує обмеження плеєра.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Анаморфне відео не підтримується.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Черезрядкове відео не підтримується.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Додаткова аудіодоріжка потребує транскодування.';

  @override
  String get transcodeDirectPlayError =>
      'Пряме відтворення не підтримується для цього медіаформату.';

  @override
  String get sortServerOrder => 'Порядок на сервері';

  @override
  String get sortAlphabetical => 'За алфавітом';

  @override
  String get sortReleaseAscending => 'Порядок виходу (за зростанням)';

  @override
  String get sortReleaseDescending => 'Порядок виходу (за спаданням)';

  @override
  String get sortCustomDragDrop => 'Власний (перетягуванням)';

  @override
  String sortCurrent(String option) {
    return 'Сортування: $option';
  }

  @override
  String get playlistSortOptions => 'Параметри сортування списку відтворення';

  @override
  String playlistSortPill(String sort) {
    return 'Сортування: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Фільтр: $filter';
  }

  @override
  String get resetSort => 'Скинути сортування';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Переглянути знову С$season:Е$episode';
  }

  @override
  String get rewatchPlaylist => 'Переглянути список відтворення знову';

  @override
  String get noSubtitlesFound => 'Субтитрів не знайдено.';

  @override
  String get adminControls => 'Керування адміністратора';

  @override
  String get impellerRendering => 'Рушій рендерингу (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller — це сучасний GPU-рендерер Flutter для плавніших анімацій і меншого підгальмовування. На деяких ТВ-боксах і старих GPU він може спричиняти артефакти або чорне відео; вимкніть його, якщо це помітите. «Автоматично» добирає найкраще значення для вашого пристрою. Перезапустіть Moonfin, щоб застосувати.';

  @override
  String get impellerAuto => 'Автоматично';

  @override
  String get impellerOn => 'Увімкнено';

  @override
  String get impellerOff => 'Вимкнено';

  @override
  String get impellerRestartTitle => 'Потрібен перезапуск';

  @override
  String get impellerRestartMessage =>
      'Moonfin потрібно перезапустити, щоб змінити рушій рендерингу. Закрийте програму зараз, а потім відкрийте її знову, щоб застосувати зміни.';

  @override
  String get impellerCloseNow => 'Закрити програму зараз';

  @override
  String get adminRefreshLibrary => 'Оновити бібліотеку';

  @override
  String get adminRefreshAllLibraries => 'Оновити всі бібліотеки';

  @override
  String get adminRepoSortDateOldest => 'Дата додавання (спочатку старі)';

  @override
  String get adminRepoSortDateNewest => 'Дата додавання (спочатку нові)';

  @override
  String get adminRepoSortNameAsc => 'За алфавітом (А–Я)';

  @override
  String get adminRepoSortNameDesc => 'За алфавітом (Я–А)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Завантаження аналітики сервера... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Як у джерелі';

  @override
  String get imdbTop250Movies => 'IMDb Топ-250 фільмів';

  @override
  String get imdbTop250TvShows => 'IMDb Топ-250 серіалів';

  @override
  String get imdbMostPopularMovies => 'IMDb Найпопулярніші фільми';

  @override
  String get imdbMostPopularTvShows => 'IMDb Найпопулярніші серіали';

  @override
  String get imdbLowestRatedMovies => 'IMDb Фільми з найнижчим рейтингом';

  @override
  String get imdbTopEnglishMovies => 'IMDb Найкращі англомовні фільми';

  @override
  String get addToWatchlist => 'Додати до списку перегляду';

  @override
  String get removeFromWatchlist => 'Прибрати зі списку перегляду';

  @override
  String get watchlistUpdateFailed => 'Не вдалося оновити список перегляду';

  @override
  String get adminSearchParameters => 'Параметри пошуку';

  @override
  String get adminCurrentMetadata => 'Поточні метадані';

  @override
  String get adminLabelYear => 'Рік';

  @override
  String get adminReplaceImages => 'Замінити наявні зображення';

  @override
  String get adminBackToSearch => 'Назад до критеріїв пошуку';

  @override
  String get grouping => 'Групування';

  @override
  String get groupByType => 'Групувати за типом';

  @override
  String get playlistTypes => 'Типи плейлістів';

  @override
  String get playlistTypeVideo => 'відео';

  @override
  String get playlistTypeMusicVideo => 'Музичне відео';

  @override
  String get playlistTypeAudio => 'Аудіо (музика)';

  @override
  String get playlistTypeAudiobook => 'Аудіокнига';

  @override
  String get playlistTypeBook => 'Книга';

  @override
  String get playlistTypePhoto => 'Фото';

  @override
  String get playlistTypeMixed => 'Змішаний';

  @override
  String get videoPlaylistsSection => 'Відеоплейлісти';

  @override
  String get musicVideoPlaylistsSection => 'Плейлісти музичних відео';

  @override
  String get audioPlaylistsSection => 'Аудіосписки відтворення';

  @override
  String get audiobookPlaylistsSection => 'Плейлісти аудіокниг';

  @override
  String get bookPlaylistsSection => 'Плейлісти книг';

  @override
  String get photoPlaylistsSection => 'Плейлісти з фото';

  @override
  String get mixedPlaylistsSection => 'Змішані плейлісти';

  @override
  String get currentTime => 'Поточний час';

  @override
  String get playbackTimeDisplay => 'Час біля шкали прогресу';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Виберіть, які позначки часу показувати біля смуги відтворення.';

  @override
  String get playbackTimeTotal => 'Загальна тривалість';

  @override
  String get playbackTimeRemaining => 'Час, що залишився';

  @override
  String get playbackTimeEndsAt => 'Завершується о';

  @override
  String get playbackTimeElapsed => 'Час, що минув';

  @override
  String get playbackTimeVideoSection => 'Відеоплеєр';

  @override
  String get playbackTimeMusicSection => 'Музичний плеєр';

  @override
  String get playbackTimeSlotDescription =>
      'Виберіть, що тут показувати, або приховайте цей елемент.';

  @override
  String get playbackTimeAboveBarLeft => 'Над смужкою, ліворуч';

  @override
  String get playbackTimeAboveBarCenter => 'Над смужкою, у центрі';

  @override
  String get playbackTimeAboveBarRight => 'Над смужкою, праворуч';

  @override
  String get playbackTimeBelowBarLeft => 'Під смужкою, ліворуч';

  @override
  String get playbackTimeBelowBarCenter => 'Під смужкою, у центрі';

  @override
  String get playbackTimeBelowBarRight => 'Під смужкою, праворуч';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Виберіть, що показувати праворуч на смузі відтворення музики.';

  @override
  String get groupByTitle => 'Групувати за';

  @override
  String get groupByDecade => 'Десятиліття (рік)';

  @override
  String get groupByParentalRating => 'Віковий рейтинг';

  @override
  String get groupByStudio => 'Студія';

  @override
  String get showAlphabeticalFilters => 'Показувати алфавіт';

  @override
  String get libraryFolderView => 'Перегляд за папками';

  @override
  String get personalRatingStyle => 'Стиль особистих оцінок';

  @override
  String get personalRatingThumbs => 'Подобається / не подобається';

  @override
  String get personalRatingStars => '5 зірок';

  @override
  String get personalRatingNumeric => 'Числова оцінка за 10-бальною шкалою';

  @override
  String get personalRatingIntervals => 'Крок оцінювання';

  @override
  String get personalRatingIntervalWhole => 'Ціле (1)';

  @override
  String get personalRatingIntervalHalf => 'Половина (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Чверть (0,25)';

  @override
  String get rate => 'Оцінити';

  @override
  String get like => 'Подобається';

  @override
  String get dislike => 'Не подобається';

  @override
  String get personalRatingClear => 'Скинути оцінку';

  @override
  String get personalRatingRated => 'Оцінено';

  @override
  String get personalRatingMine => 'Моя оцінка';

  @override
  String get personalRatingSaveFailed => 'Не вдалося зберегти оцінку';

  @override
  String get increase => 'Збільшити';

  @override
  String get decrease => 'Зменшити';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Розпочато';

  @override
  String get filterUnreleased => 'Не випущено';

  @override
  String get filterTrailers => 'Трейлери';

  @override
  String get filterExtras => 'Додаткові матеріали';

  @override
  String get filterThemeSongs => 'Музичні теми';

  @override
  String get filterThemeVideos => 'Фонові відео';

  @override
  String get source => 'Джерело';

  @override
  String get years => 'Роки';

  @override
  String get audioLanguage => 'Мова аудіо';

  @override
  String get subtitleLanguage => 'Мова субтитрів';

  @override
  String get clearFilters => 'Скинути фільтри';

  @override
  String get seerrShortcutsRow => 'Огляд Seerr';

  @override
  String get seerrReleased => 'Випущено';

  @override
  String get seerrMinRating => 'Мінімальна оцінка';

  @override
  String get seerrMinVotes => 'Мінімум голосів';

  @override
  String get seerrOriginalLanguage => 'Мова оригіналу';

  @override
  String get seerrRuntime => 'Час виконання';

  @override
  String get seerrStatusReturning => 'Триває';

  @override
  String get seerrStatusPlanned => 'Заплановано';

  @override
  String get seerrStatusInProduction => 'У виробництві';

  @override
  String get seerrStatusCanceled => 'Скасовано';

  @override
  String get seerrStatusPilot => 'Пілотний епізод';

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
  String get subtitleHdrSeparate => 'Окремий стиль для HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Білий колір значно яскравіший в HDR, ніж в SDR, тож приглушений стиль тут допоможе уникнути засліплення';

  @override
  String get subtitleBold => 'Жирний текст';

  @override
  String get subtitleStrokeWidth => 'Товщина обведення тексту';

  @override
  String get subtitleFont => 'Шрифт';

  @override
  String get subtitleFontDescription =>
      'Шрифти завантажуються з Google Fonts під час першого вибору';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Не вдалося завантажити $font';
  }

  @override
  String get subtitleShadow => 'Тінь тексту';

  @override
  String get subtitleShadowIntensity => 'Інтенсивність тіні';

  @override
  String get subtitleShadowOffset => 'Зміщення тіні';

  @override
  String get subtitleShadowBlur => 'Розмиття тіні';

  @override
  String get scrollSensitivity => 'Чутливість прокручування';

  @override
  String get scrollSensitivitySubtitle =>
      'На скільки прокручується вміст за один крок коліщатка миші';

  @override
  String get mediaDetailsAndSpoilers => 'Деталі медіа та спойлери';

  @override
  String get openTrailersExternally =>
      'Відкривати трейлери в зовнішньому застосунку';

  @override
  String get openTrailersExternallySubtitle =>
      'Трейлери відкриваються в застосунку YouTube або в браузері замість вбудованого програвача';

  @override
  String get hideDetailsMediaDescription => 'Приховувати опис медіа';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Приховувати опис фільму або епізоду.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Налаштувати видимість описів медіа';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Приховувати описи медіа на різних сторінках деталей.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Видимість описів медіа';

  @override
  String get hideMediaDescriptionMovie => 'Сторінки фільмів';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Приховувати описи на сторінках фільмів';

  @override
  String get hideMediaDescriptionShow => 'Сторінки серіалів';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Приховувати описи на сторінках серіалів';

  @override
  String get hideMediaDescriptionSeason => 'Сторінки сезонів';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Приховувати описи на сторінках сезонів';

  @override
  String get hideMediaDescriptionEpisode => 'Сторінки епізодів';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Приховувати описи на сторінках епізодів, у списках епізодів сезону та в панелі програвача';

  @override
  String get hideMediaDescriptionBoxSet => 'Сторінки колекцій';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Приховувати описи на сторінках колекцій і бокс-сетів';

  @override
  String get detailUseSeriesThumbnails => 'Використовувати мініатюри серіалу';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Замінювати всі мініатюри на класичній сторінці деталей мініатюрою серіалу';

  @override
  String get minimalistEpisodeDetails =>
      'Деталі епізодів у мінімалістичному стилі';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Показувати опис, тривалість і прогрес кожного епізоду на картках у мінімалістичному стилі.';

  @override
  String get hideHomeMediaDescription => 'Приховувати опис медіа';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Приховувати опис фільму або епізоду.';

  @override
  String get hideHomeWatchProgress => 'Приховувати прогрес перегляду';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Приховувати індикатор прогресу на постерах, де вже розпочато перегляд.';

  @override
  String get hideHomeUnwatchedCount => 'Приховувати кількість непереглянутих';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Приховувати значок із кількістю епізодів, які залишилося переглянути.';

  @override
  String get continueWatchingAndNextUpHeader =>
      '«Продовжити перегляд» і «Далі до перегляду»';

  @override
  String get setupSkip => 'Пропустити налаштування';

  @override
  String get setupNavbarQuestion => 'Де розмістити навігацію?';

  @override
  String get setupMediaBarQuestion =>
      'Як має виглядати верхня частина головного екрана?';

  @override
  String get setupHomeRowsQuestion => 'Як мають виглядати рядки?';

  @override
  String get setupDetailQuestion =>
      'Як має виглядати фільм або серіал, коли ви його відкриваєте?';

  @override
  String get setupTourQuestion => 'Усе готово. Ось що ще тут є.';

  @override
  String get setupPlaybackLanguages => 'Мови відтворення';

  @override
  String get setupOptional => 'Необов\'язково';

  @override
  String get setupStyleClassic => 'Класичний';

  @override
  String get setupStyleModern => 'Сучасний';

  @override
  String get setupRowsClassicHint =>
      'Компактний. Більше рядків на екрані одночасно.';

  @override
  String get setupRowsModernHint => 'Більші картки з назвами під ними.';

  @override
  String get setupRowsCarouselHint =>
      'Постери з великою панеллю деталей знизу.';

  @override
  String get setupDetailClassicHint =>
      'Усе розташовано по центру в одному стовпці.';

  @override
  String get setupDetailModernHint =>
      'Кінематографічний стиль із вкладками для акторського складу та додаткових матеріалів.';

  @override
  String get setupStyleSpotlight => 'Прожектор';

  @override
  String get setupDetailSpotlightHint =>
      'Головний банер на першому плані зі спливними картками акторського складу та додаткових матеріалів.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Повноекранний вигляд із розділами один під одним замість вкладок.';

  @override
  String get setupStyleMinimalist => 'Мінімалістичний';

  @override
  String get setupDetailMinimalistHint =>
      'Оформлення, одна кнопка відтворення та епізоди.';

  @override
  String get setupStyleStage => 'Сцена';

  @override
  String get setupDetailStageHint =>
      'Постер на передньому плані, кнопка «Відтворити» під ним і деталі поруч.';

  @override
  String get setupStylePremiere => 'Прем\'єра';

  @override
  String get setupDetailPremiereHint =>
      'Назва по центру повноекранного тла, а решта елементів — нижче на сторінці.';

  @override
  String get setupStyleQuickLook => 'Швидкий перегляд';

  @override
  String get setupDetailQuickLookHint =>
      'Висувна панель поверх поточного екрана з кнопкою «Відтворити» й основною інформацією; повна сторінка відкривається одним натисканням.';

  @override
  String get setupStyleFrost => 'Матове скло';

  @override
  String get setupDetailFrostHint =>
      'Назва у скляному вікні поверх розмитого зображення, а вкладки — під кнопками.';

  @override
  String get setupStyleMarquee => 'Афіша';

  @override
  String get setupDetailMarqueeHint =>
      'Підсвічені вкладки над назвою, кнопка відтворення у формі квитка та окрема вкладка для кожного розділу сторінки.';

  @override
  String get marqueeNowShowing => 'Зараз у прокаті';

  @override
  String get marqueeDirectorsWriters => 'Режисери та сценаристи';

  @override
  String get marqueePartOf => 'Входить до';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'Е$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'Е$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Пряме відтворення на цьому пристрої';

  @override
  String get marqueeEpisodeDetails => 'Деталі епізоду';

  @override
  String get marqueeOpenSeason => 'Відкрити сезон';

  @override
  String get marqueeNowReading => 'Зараз читаєте';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, книга $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Розділ $number з $count';
  }

  @override
  String get marqueePerson => 'Персона';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У $count роботах',
      many: 'У $count роботах',
      few: 'У $count роботах',
      one: 'У $count роботі',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Незабаром';

  @override
  String get marqueeNotInLibrary => 'Немає у вашій медіатеці';

  @override
  String marqueeRequestedOn(String date) {
    return 'Запит від $date';
  }

  @override
  String get marqueeArtist => 'Виконавець';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента',
      many: '$count елементів',
      few: '$count елементи',
      one: '$count елемент',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фільму',
      many: '$count фільмів',
      few: '$count фільми',
      one: '$count фільм',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position з $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count у вашій медіатеці';
  }

  @override
  String get marqueeDirectPlayNo => 'Транскодується на цьому пристрої';

  @override
  String get setupNavbarStyleQuestion => 'Як має виглядати нижня панель?';

  @override
  String get setupTopNavbarStyleQuestion => 'Як має виглядати верхня панель?';

  @override
  String get setupSidebarStyleQuestion => 'Як має виглядати бічна панель?';

  @override
  String get setupNavbarStyleDockHint =>
      'Капсула поверх вмісту з підписами під кожною вкладкою.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Пошук має окрему кнопку, а панель зменшується під час прокручування.';

  @override
  String get setupNavbarStyleStripHint =>
      'Панель на всю ширину вздовж нижнього краю.';

  @override
  String get setupPickALook => 'Виберіть оформлення';

  @override
  String get setupTourMoreHeader => 'Ще більше — у «Налаштуваннях»';

  @override
  String get setupTourBulletRequests => 'Запити Seerr';

  @override
  String get setupTourBulletThemes => 'Власні теми';

  @override
  String get setupTourBulletDownloads => 'Офлайн-завантаження';

  @override
  String get setupTourBulletMore => 'І ще багато іншого';

  @override
  String setupStepOf(int current, int total) {
    return 'Крок $current з $total';
  }

  @override
  String get setupCurrent => 'Поточний';

  @override
  String get setupMoonbaseTitle => 'Додати Moonbase на сервер';

  @override
  String get setupMoonbaseHint =>
      'Безкоштовний плагін для сервера, який відкриває додаткові можливості Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase безплатний і працює на вашому сервері. З ним Moonfin отримує:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Встановити плагін може лише адміністратор сервера. Надішліть йому це посилання.';

  @override
  String get setupMoonbaseManualSteps =>
      'Для встановлення потрібно виконати кілька кроків на сервері. Усі інструкції за цим посиланням.';

  @override
  String get setupMoonbaseInstalling => 'Встановлення Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase встановлено. Плагін запрацює після перезапуску сервера — усе, що зараз відтворюється, зупиниться.';

  @override
  String get setupMoonbaseRestarting =>
      'Сервер перезапускається. Moonbase увімкнеться, щойно він знову запрацює.';

  @override
  String get moonbaseFeatureSync =>
      'Синхронізовані налаштування на ваших пристроях';

  @override
  String get moonbaseFeatureRatings => 'Додаткові оцінки та відгуки TMDB';

  @override
  String get moonbaseFeatureRows => 'Власні рядки з ваших улюблених списків';

  @override
  String get moonbaseFeatureGames =>
      'Ретроігри із синхронізованими збереженнями';

  @override
  String get moonbaseFeatureCalendar => 'Календар того, що скоро вийде';

  @override
  String get moonbaseFeatureCollections =>
      'Власний порядок для кожної колекції';

  @override
  String get moonbaseFeatureMessages =>
      'Повідомлення від адміністратора сервера';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Не вдалося встановити Moonbase. $error';
  }

  @override
  String get setupTvHint =>
      'Вгору та вниз — попередній перегляд · OK — вибрати · Двічі «Назад» — пропустити';

  @override
  String get setupNavbarTopHint => 'Вкладки у верхній частині екрана.';

  @override
  String get setupNavbarLeftHint =>
      'Вузька вертикальна панель зі значками ліворуч.';

  @override
  String get setupNavbarBottomHint =>
      'Вкладки вздовж нижнього краю — зручно діставати великим пальцем.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Велике зображення з назвою, деталями та описом поверх нього.';

  @override
  String get setupMediaBarMakdHint =>
      'Велике зображення з акцентом на логотипі назви.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Елементи стоять на полиці, мов корінці книг, а вибраний — обкладинкою до вас.';

  @override
  String get setupMediaBarGalleryHint =>
      'Вибраний елемент розгорнуто, а кілька наступних розташовані поруч.';

  @override
  String get setupMediaBarBannerHint =>
      'Компактніший банер над рядами, щоб на екрані вміщалося більше контенту.';

  @override
  String get setupMediaBarAyaHint =>
      'Оформлення на першому плані в обрамленій панелі, а ваші рядки — одразу під нею.';

  @override
  String get setupMediaBarOffHint =>
      'Без блоку вибраного. Головна одразу відкриває ваші рядки.';

  @override
  String get runSetupAgain => 'Запустити налаштування ще раз';

  @override
  String get serverMessages => 'Повідомлення';

  @override
  String get serverMessagesEmpty =>
      'Поки що немає повідомлень від вашого сервера';

  @override
  String get serverMessagesMarkAllRead => 'Позначити всі як прочитані';

  @override
  String get serverMessagesShowButton => 'Показувати кнопку «Повідомлення»';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Додає до меню кнопку для повідомлень від адміністратора сервера';

  @override
  String get showBookDiscoverTab =>
      'Показувати вкладку «Огляд» у медіатеках книг та аудіокниг';

  @override
  String get showBookDiscoverTabDescription =>
      'Переглядайте твори з Open Library та LibriVox у медіатеках книг і аудіокниг';

  @override
  String get bookFoldersAsSeries => 'Сприймати теки з книгами як серії';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Вважати теки з книгами серіями замість використання метаданих окремих книг';

  @override
  String get autoDownloadNewEpisodes => 'Автозавантаження нових епізодів';

  @override
  String get autoDownloadStop => 'Зупинити автозавантаження';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Завантажує нові епізоди, до $count непереглянутого одночасно',
      many: 'Завантажує нові епізоди, до $count непереглянутих одночасно',
      few: 'Завантажує нові епізоди, до $count непереглянутих одночасно',
      one: 'Завантажує нові епізоди, до $count непереглянутого одночасно',
      zero: 'Завантажує кожен новий епізод',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Увімкнено • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Транскодовані варіанти якості завантажуються, лише поки Moonfin відкрито. Оригінальна якість також завантажується у фоновому режимі.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Транскодовані завантаження неможливо відновити після переривання — вони починаються спочатку. Завантаження в оригінальній якості можна відновити.';

  @override
  String get autoDownloadForegroundOnly =>
      'Завантажується, лише поки Moonfin відкрито';

  @override
  String get autoDownloadQualityTitle => 'Якість автозавантаження';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Автозавантаження ввімкнено для $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Автозавантаження зупинено для $title';
  }

  @override
  String get smartDownloadsSection => 'Розумне завантаження';

  @override
  String get smartDownloadsEnable => 'Завантажувати наступні епізоди';

  @override
  String get smartDownloadsEnableDescription =>
      'Коли ви додивляєтеся епізод на будь-якому пристрої, Moonfin завантажує наступні. Завантажені таким чином епізоди видаляються після перегляду.';

  @override
  String get smartDownloadsKeepReady =>
      'Скільки епізодів зберігати завантаженими';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Зберігає наступні епізоди завантаженими ($count)',
      many: 'Зберігає наступні $count епізодів завантаженими',
      few: 'Зберігає наступні $count епізоди завантаженими',
      one: 'Зберігає наступні епізоди завантаженими ($count)',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Уже завантажені епізоди залишаться на пристрої. Нове значення стосується майбутніх завантажень.';

  @override
  String get autoDownloadSection => 'Автоматичне завантаження';

  @override
  String get autoDownloadEnable => 'Увімкнути автоматичне завантаження';

  @override
  String get autoDownloadEnableSubtitle =>
      'Завантажує нові епізоди серіалів, за якими ви стежите. Наявні епізоди все одно можна завантажити вручну.';

  @override
  String get autoDownloadKeepUnwatched =>
      'Скільки непереглянутих епізодів зберігати';

  @override
  String get autoDownloadKeepAll => 'всі';

  @override
  String get autoDownloadDelete => 'Видаляти завантажені епізоди';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Коли видаляти завантажені епізоди відстежуваних серіалів після перегляду';

  @override
  String get removeWatchedDownloads => 'Видаляти переглянуті завантаження';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Коли видаляти епізоди та фільми, завантажені вручну. Видалятимуться лише ті, які ви переглянете після ввімкнення цієї опції';

  @override
  String get removeWatchedAsk => 'Запитувати';

  @override
  String get deleteFinishedDownloadTitle => 'Видалити це завантаження?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Ви додивилися $title. Видаліть завантаження, щоб звільнити місце, або залиште його — більше не питатимемо.';
  }

  @override
  String get notNow => 'Не зараз';

  @override
  String get keepDownloaded => 'Зберігати на пристрої';

  @override
  String get keepDownloadedSubtitle =>
      'Ніколи не видаляти автоматично після перегляду';

  @override
  String get autoDownloadDeleteNever => 'Ніколи';

  @override
  String get autoDownloadDeleteImmediately => 'Одразу після перегляду';

  @override
  String get autoDownloadDeleteAfterDay => 'Через 1 день після перегляду';

  @override
  String get autoDownloadDeleteAfterWeek => 'Через 1 тиждень після перегляду';

  @override
  String get autoDownloadBackgroundRefresh => 'Перевіряти у фоновому режимі';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Дозволити системі періодично перевіряти наявність нових епізодів, поки Moonfin закрито';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Фонове оновлення для Moonfin вимкнено. Увімкніть його в налаштуваннях iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Фонову роботу Moonfin обмежено в налаштуваннях Android.';

  @override
  String get autoDownloadCheckNow => 'Перевірити зараз';

  @override
  String get autoDownloadChecking => 'Перевірка...';

  @override
  String get autoDownloadNeverChecked => 'Ще не перевірено';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued епізоду в черзі',
      many: '$queued епізодів у черзі',
      few: '$queued епізоди в черзі',
      one: '$queued епізод у черзі',
      zero: 'нічого нового',
    );
    return 'Остання перевірка $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Остання перевірка ($when) не вдалася: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Відстежувані серіали';

  @override
  String get autoDownloadNoSubscriptions =>
      'Відкрийте серіал і виберіть «Автозавантаження нових епізодів» у меню завантажень';

  @override
  String get autoDownloadRemove => 'Припинити відстеження';

  @override
  String get autoDownloadStorageFull => 'Недостатньо місця у сховищі';

  @override
  String get autoDownloadWaitingForWifi => 'Очікування Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Завантаження';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Завантаження ($done/$total)';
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
      other: 'Завантаження завершено',
      many: 'Завантаження завершено',
      few: 'Завантаження завершено',
      one: 'Завантаження завершено',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name збережено офлайн';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count елемента збережено для офлайн-доступу',
      many: '$count елементів збережено для офлайн-доступу',
      few: '$count елементи збережено для офлайн-доступу',
      one: '$count елемент збережено для офлайн-доступу',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епізоду',
      many: '$count епізодів',
      few: '$count епізоди',
      one: '$count епізод',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Помилка завантаження';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Повідомлення від сервера';

  @override
  String get serverMessagesNotificationReceived => 'Отримано повідомлення';

  @override
  String get downloadStorageLimitReached =>
      'Досягнуто ліміту сховища. Звільніть місце або збільште ліміт.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Недостатньо місця: потрібно $needed, вільно $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Недостатньо місця для нових епізодів';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count епізоду очікує на вільне місце.',
      many: '$count епізодів очікує на вільне місце.',
      few: '$count епізоди очікують на вільне місце.',
      one: '$count епізод очікує на вільне місце.',
    );
    return '$_temp0 Звільніть місце або збільште ліміт завантажень.';
  }

  @override
  String get pageTransitions => 'Переходи між сторінками';

  @override
  String get pageTransitionsSubtitle =>
      'Регулює тривалість згасання під час переходу між сторінками';

  @override
  String get navigationSpeed => 'Швидкість навігації';

  @override
  String get navigationSpeedSubtitle =>
      'Регулює швидкість переміщення індикатора фокуса між елементами та рядками';

  @override
  String get modernCardsTransitionSpeed => 'Швидкість переходу сучасних карток';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Регулює швидкість анімації розгортання сучасних карток у фокусі';

  @override
  String get animationSpeedExtraSlow => 'Дуже повільно';

  @override
  String get animationSpeedSlow => 'Повільна';

  @override
  String get animationSpeedMedium => 'Середній';

  @override
  String get animationSpeedFast => 'Швидка';

  @override
  String get animationSpeedOff => 'Вимкнено';

  @override
  String get pageTransitionFadeNone => 'Без згасання';

  @override
  String get pageTransitionFadeShort => 'Коротке згасання';

  @override
  String get pageTransitionFadeMedium => 'Середнє згасання';

  @override
  String get pageTransitionFadeLong => 'Тривале згасання';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Чутливість змахів на сенсорній панелі';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Наскільки далеко переміщується фокус за один змах на сенсорній панелі Siri Remote';

  @override
  String get appleTvHomeScreen => 'Головний екран Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Що показує головний екран Apple TV над іконкою Moonfin, коли її вибрано. Це налаштування зберігається на цьому пристрої.';

  @override
  String get topShelfLatestMedia => 'Останні надходження';

  @override
  String get topShelfAppBanner => 'Банер Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Не перекривати відео зоною Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'У горизонтальній орієнтації виріз камери закриває один край екрана. Ця опція зміщує зображення подалі від нього — це помітно лише для достатньо широких відео.';

  @override
  String get bottomNavbarStyle => 'Стиль нижньої панелі';

  @override
  String get bottomNavbarStyleDock => 'Док';

  @override
  String get bottomNavbarStyleSplit => 'Розділена';

  @override
  String get bottomNavbarStyleStrip => 'Смуга';

  @override
  String get bottomNavbarTabs => 'Вкладки нижньої панелі';

  @override
  String get bottomNavbarTabsDescription =>
      'Закріпіть до 3 вкладок між розділами «Головна» та «Ви». Усе інше — у меню нижньої панелі.';

  @override
  String get bottomNavbarTabsAutomatic => 'Автоматично';

  @override
  String get bottomNavbarTabsPinned => 'Закріплені';

  @override
  String get bottomNavbarTabsAvailable => 'в наявності';

  @override
  String get bottomNavbarTabsReset => 'Скинути до автоматичного вибору';

  @override
  String get bottomNavbarTabsLimit =>
      'Можна закріпити до 3 вкладок. Приберіть одну, щоб закріпити іншу.';

  @override
  String get bottomNavbarTabTurnedOff => 'Вимкнено в розділі «Кнопки»';

  @override
  String get bottomNavbarSplitSearchNote =>
      'У стилі «Розділена» пошук завжди має окрему кнопку.';

  @override
  String get bottomNavbarButtonsNote =>
      'Ці параметри визначають, що є в меню нижньої панелі та які вкладки можна на ній закріпити. Вкладки, що вже на панелі, тут не наведено.';

  @override
  String get navYou => 'Ви';

  @override
  String get cinemaSkipPrerolls => 'Кнопка пропуску в режимі кінотеатру';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Показувати кнопку «Пропустити» під час трейлерів, реклами та інших вступних роликів у режимі кінотеатру.';

  @override
  String get detailsPage => 'Сторінка деталей';

  @override
  String get storageAndDownloads => 'Сховище та завантаження';

  @override
  String get integrations => 'Інтеграції';

  @override
  String get settingsSync => 'Синхронізація налаштувань';

  @override
  String get settingsSyncSubtitle =>
      'Синхронізація плагіна Moonbase та профілі персоналізації';

  @override
  String get navigationBar => 'Панель навігації';

  @override
  String get homeRows => 'Рядки';

  @override
  String get arrangeRows => 'Упорядкувати рядки';

  @override
  String get arrangeRowsSubtitle =>
      'Умикайте й вимикайте рядки та переміщуйте їх кнопками «Вліво» і «Вправо»';

  @override
  String get homeRowsSubtitle =>
      'Умикайте або вимикайте рядки та змінюйте їхній порядок';

  @override
  String get rowOptions => 'Параметри рядків';

  @override
  String get rowOptionsSubtitle => 'Сортування та вміст кожного рядка';

  @override
  String get imageTypePerRow => 'Тип зображень для кожного рядка';

  @override
  String get externalSources => 'Зовнішні джерела';

  @override
  String get qualityAndDecoding => 'Якість і декодування';

  @override
  String get qualityAndDecodingSubtitle =>
      'Бітрейт, роздільна здатність, декодування, HDR і Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Пропуск та автовідтворення';

  @override
  String get advancedPlayback => 'Розширені параметри відтворення';

  @override
  String get advancedPlaybackSubtitle =>
      'Маршрутизація відтворення, зовнішні програвачі та mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Відкрити в зовнішньому програвачі';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Транскодування потоку: висока якість (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Транскодування потоку: середня якість (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Транскодування потоку: низька якість (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Вхід, PIN-код, дитячий режим, батьківський контроль і синхронізація налаштувань';

  @override
  String get settingsGeneralSubtitle =>
      'Мова, годинник, введення та продуктивність';

  @override
  String get settingsAppearanceSubtitle =>
      'Навігація, головний екран, медіатеки, сторінка деталей і теми';

  @override
  String get settingsHomeScreenSubtitle =>
      'Рядки, медіапанель, вигляд і зовнішні джерела';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Видимість, порядок і сторінки медіатек';

  @override
  String get settingsDetailsPageSubtitle =>
      'Макет, кнопки, розділи, оцінки та музична тема';

  @override
  String get settingsPlaybackSubtitle =>
      'Програвач, якість, аудіо, субтитри, пропуск фрагментів і спільний перегляд';

  @override
  String get settingsStorageSubtitle =>
      'Завантаження, місце зберігання та кеш зображень';

  @override
  String get settingsServicesSubtitle => 'Seerr і значки досягнень';

  @override
  String get settingsSignInSection => 'Вхід';

  @override
  String get settingsFamilySection => 'Сім\'я';

  @override
  String get settingsServersSection => 'Сервери';

  @override
  String get settingsLanguageSection => 'Мова';

  @override
  String get settingsInputSection => 'Введення';

  @override
  String get settingsMotionSection => 'Анімація';

  @override
  String get settingsContentsSection => 'Вміст';

  @override
  String get settingsLooksSection => 'Вигляд';

  @override
  String get settingsAudioAndSubtitlesSection => 'Аудіо та субтитри';

  @override
  String get settingsSkippingAndQueueSection => 'Пропуск і черга';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay Увімкнено';

  @override
  String get settingsAdvancedSection => 'Просунутий';

  @override
  String get settingsDecodingAndRenderingSection => 'Декодування та рендеринг';

  @override
  String get settingsAudioStreamSection => 'Аудіодоріжка';

  @override
  String get settingsAudioOutputSection => 'Виведення звуку';

  @override
  String get settingsPassthroughSettingsSection =>
      'Налаштування наскрізної передачі';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Рядки Seerr на головній сторінці';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Збережені власні рядки головної сторінки';

  @override
  String get settingsRewatchSection => 'Повторний перегляд';

  @override
  String get favoritesSwitchViewSection => 'Змінити вигляд';

  @override
  String get playerSettingsSubtitle =>
      'Керування, перемотування, кнопки програвача та мініатюри кадрів';

  @override
  String get siloPasswordChangeTitle => 'Задайте новий пароль';

  @override
  String get siloPasswordChangeMessage =>
      'Для цього облікового запису встановлено тимчасовий пароль. Задайте новий, щоб завершити вхід.';

  @override
  String get siloPasswordChangeNew => 'Новий пароль';

  @override
  String get siloPasswordChangeConfirm => 'Підтвердження нового пароля';

  @override
  String get siloPasswordChangeSubmit => 'Змінити пароль';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Використайте щонайменше $count символу',
      many: 'Використайте щонайменше $count символів',
      few: 'Використайте щонайменше $count символи',
      one: 'Використайте щонайменше $count символ',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Цей пароль занадто довгий';

  @override
  String get siloPasswordChangeMismatch => 'Паролі не збігаються';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Задайте пароль, відмінний від тимчасового';

  @override
  String get siloPasswordChangeFailed =>
      'Не вдалося змінити пароль. Спробуйте ще раз.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Для цього облікового запису встановлено тимчасовий пароль, але цей сервер не дозволяє змінити його тут. Змініть пароль у вебзастосунку Silo, а потім увійдіть знову.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Ваш пароль змінено. Увійдіть із новим паролем.';

  @override
  String get siloServerRowSubtitle => 'З вашого сервера';

  @override
  String get playlistSortReleaseDate => 'Дата випуску';

  @override
  String get playlistSortCriticRating => 'Оцінка критиків';

  @override
  String get playlistSortRuntime => 'Час виконання';

  @override
  String get playlistSortLastPlayed => 'Остання гра';

  @override
  String get playlistSortPlayCount => 'Кількість відтворень';

  @override
  String get playlistSortRandom => 'Випадкове';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активного',
      many: '$count активних',
      few: '$count активні',
      one: '$count активний',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Жоден трек не відповідає активним фільтрам';

  @override
  String get librarySortPlaylistOrder => 'Порядок у плейлісті';

  @override
  String get librarySortDateAdded => 'Дата додавання';

  @override
  String get librarySortDateEpisodeAdded => 'Дата додавання епізоду';

  @override
  String get librarySortParentalRating => 'Віковий рейтинг';

  @override
  String get librarySortMyRating => 'Моя оцінка';

  @override
  String get librarySortAlbumArtist => 'Виконавець альбому';

  @override
  String get librarySortAlbum => 'Альбом';

  @override
  String get librarySortArtist => 'Виконавець';

  @override
  String get librarySortTrackNumber => 'Номер треку';

  @override
  String get librarySortGenre => 'Жанр';

  @override
  String get librarySortFoldersFirst => 'Спочатку папки';

  @override
  String get librarySortLength => 'Тривалість';

  @override
  String get homeScreenBackdrop => 'Тло головного екрана';

  @override
  String get homeScreenBackdropFullScreen => 'На весь екран';

  @override
  String get homeScreenBackdropCorner => 'У кутку';

  @override
  String get homeScreenBackdropTop => 'Угорі';

  @override
  String get detailsScreenBackdrop => 'Тло екрана відомостей';

  @override
  String get shuffleBackdrops => 'Перемішувати фонові зображення';

  @override
  String get shuffleBackdropsDescription =>
      'Показувати фонові зображення у встановленому сервером або випадковому порядку';

  @override
  String get backdropDuration => 'Тривалість показу тла';

  @override
  String get detailsBackdropSize => 'Розмір тла';

  @override
  String get detailsBackdropFullScreen => 'На весь екран';

  @override
  String get detailsBackdropFit => 'Fit';

  @override
  String get libraryBackdrops => 'Тло медіатеки';

  @override
  String get playbackInfoChannel => 'Канал';

  @override
  String get playbackInfoProgram => 'Програма';

  @override
  String get playbackInfoWhy => 'Причина';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Перевірка сумісності сервера';

  @override
  String get playbackInfoBitrateUnavailable => 'Бітрейт недоступний';

  @override
  String get playbackInfoQualityLimit => 'Обмеження якості';

  @override
  String get playbackInfoFrameRate => 'Частота кадрів';

  @override
  String get playbackInfoDelivery => 'Спосіб виведення';

  @override
  String get playbackInfoFile => 'Файл';

  @override
  String get playbackInfoTechnical => 'Технічні дані';

  @override
  String get playbackInfoDevice => 'Пристрій';

  @override
  String get playbackInfoAudioRoute => 'Аудіовихід';

  @override
  String get playbackInfoSurround51 => 'Об\'ємний звук 5.1';

  @override
  String get playbackInfoSurround71 => 'Об\'ємний звук 7.1';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count каналів';
  }

  @override
  String get playbackInfoBurnedIn => 'Накладено сервером';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (оригінал: $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (перетворено з $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, перетворено з $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Відтворення оригінального файлу без змін.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Сервер перепаковує файл без конвертації.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Сервер передає канал без перетворення.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'заголовок потоку';

  @override
  String get playbackInfoRateSourceMeasured => 'виміряно';

  @override
  String get playbackInfoRateSourceServer => 'сервер';

  @override
  String get playbackInfoServerFrameRate => 'Частота кадрів сервера';

  @override
  String get playbackInfoScan => 'Розгортка';

  @override
  String get playbackInfoProgressive => 'Прогресивна';

  @override
  String get playbackInfoInterlaced => 'Черезрядкова';

  @override
  String get playbackInfoRepeatedFields => 'Телекіно (повторені поля)';

  @override
  String get playbackInfoHdmiOutput => 'Вихід HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Гц';
  }

  @override
  String get playbackInfoRateCorrections => 'Корекції частоти';

  @override
  String get playbackInfoAudioOutput => 'Виведення';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Наскрізна передача ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Декодовано ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Сервер конвертує відео, щоб цей пристрій міг його відтворити.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Сервер конвертує аудіо, щоб цей пристрій міг його відтворити.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Сервер конвертує відео та аудіо, щоб цей пристрій міг їх відтворити.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Сервер конвертує цей файл, щоб пристрій міг його відтворити.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Сервер конвертує відео, щоб не перевищувати ліміт потокового відтворення.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Сервер конвертує аудіо, щоб не перевищувати ліміт потокового відтворення.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Сервер конвертує відео й аудіо, щоб не перевищувати ліміт потокового відтворення.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Сервер конвертує цей файл, щоб не перевищувати ліміт потокового відтворення.';

  @override
  String get playbackInfoNoteOffline => 'Відтворюється завантажена копія.';

  @override
  String get playbackInfoWhyForced =>
      'У налаштуваннях увімкнено примусове транскодування';

  @override
  String get playbackInfoWhyBitrate =>
      'Бітрейт перевищує обмеження потокової передачі';

  @override
  String get playbackInfoWhyContainer =>
      'Цей пристрій не може відтворювати цей тип файлів';

  @override
  String get playbackInfoWhyVideo =>
      'Цей пристрій не може відтворювати цей відеоформат';

  @override
  String get playbackInfoWhyHdr => 'Пристрій не підтримує цей формат HDR';

  @override
  String get playbackInfoWhyAudio =>
      'Цей пристрій не може відтворювати цей аудіоформат';

  @override
  String get playbackInfoWhySubtitles =>
      'Субтитри накладаються безпосередньо на відео';

  @override
  String get playbackInfoWhyOther => 'Не вдалося відтворити файл напряму';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return 'Бітрейт $bitrate перевищує обмеження потокового відтворення ($limit)';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Цей пристрій не може відкривати файли $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Цей пристрій не може відтворювати відео $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Сервер не зміг перевірити профіль $codec цього потоку.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Цей пристрій не може відтворювати відео $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Цей пристрій не може відтворювати відео $codec рівня $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Цей пристрій не може відтворювати відео ($bits біт)';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Цей пристрій не може відтворювати відео $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Цей пристрій не може відтворювати відео $fps FPS';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Цей пристрій не може відтворювати черезрядкове відео';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Цей пристрій не може відтворювати анаморфне відео';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Цей пристрій не підтримує $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Цей пристрій не може відтворювати аудіо $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Цей пристрій не може відтворювати $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Цей пристрій не може відтворювати аудіо ($channels)';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Цей пристрій не може відтворювати аудіо $rate кГц';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Цей пристрій не може відтворювати аудіо ($bits біт)';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'Аудіодоріжка в окремому файлі';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Цей пристрій може відтворювати лише першу аудіодоріжку';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Субтитри $format вшиваються у відео';
  }

  @override
  String get playbackInfoDroppedFrames => 'Пропущені кадри';

  @override
  String get playFromServer => 'Відтворити із сервера';

  @override
  String get settingsApplePlayerUi => 'Відеоплеєр';

  @override
  String get settingsApplePlayerUiStandard => 'Стандартна';

  @override
  String get settingsApplePlayerUiNative => 'Нативний стиль Apple';

  @override
  String get playerTransportPosition => 'Кнопки відтворення';

  @override
  String get playerTransportPositionDescription =>
      'Показувати кнопки відтворення, пропуску й перемотування посередині відео або на нижній панелі';

  @override
  String get playerTransportOnScreen => 'На екрані';

  @override
  String get playerTransportDocked => 'Закріплена';

  @override
  String get incompleteRecording => 'Неповний';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded із $expected хв';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Повний показ заплановано на $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Повну копію записано $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Повного показу не знайдено';

  @override
  String get keepAsComplete => 'Позначити як повний';

  @override
  String get keptAsComplete => 'Позначено як завершене';

  @override
  String get unableToKeepAsComplete => 'Не вдалося позначити як завершене';

  @override
  String recordPromptTitle(String name) {
    return 'Записати «$name»';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Цей показ розпочався $minutes хвилини тому, тож початок запису буде пропущено.',
      many:
          'Цей показ розпочався $minutes хвилин тому, тож початок запису буде пропущено.',
      few:
          'Цей показ розпочався $minutes хвилини тому, тож початок запису буде пропущено.',
      one:
          'Цей показ розпочався $minutes хвилину тому, тож початок запису буде пропущено.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Також записати наступний показ, щоб отримати повний запис?';

  @override
  String get recordPromptSearchLater =>
      'Також автоматично записати майбутній показ, щойно такий знайдеться, щоб отримати повний запис?';

  @override
  String get recordPromptNow => 'Зараз';

  @override
  String get recordPromptLater => 'Майбутній показ';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Уже показано $minutes хв',
      many: 'Уже показано $minutes хв',
      few: 'Уже показано $minutes хв',
      one: 'Уже показано $minutes хв',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Збіг лише за назвою та описом. Перевірте, чи це та сама програма.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Описи відрізняються, тож це може бути інша програма.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Той самий епізод (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Запис уже заплановано';

  @override
  String get recordPromptTomorrow => 'Завтра';

  @override
  String get recordNowOnly => 'Записати лише зараз';

  @override
  String recordNowAnd(String when) {
    return 'Записати зараз і $when';
  }

  @override
  String get recordNowAndLater => 'Записати зараз і майбутній показ';

  @override
  String recordOnlyLater(String when) {
    return 'Записати лише $when';
  }

  @override
  String get recordLaterShowingOnly => 'Записати лише майбутній показ';

  @override
  String get laterShowingOnlyRequested => 'Майбутній показ буде записано.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Не вдалося надіслати запит на майбутній показ, тому нічого не буде записано.';

  @override
  String get laterShowingRequested =>
      'Запис розпочато. Майбутній показ також буде записано.';

  @override
  String get unableToRequestLaterShowing =>
      'Запис розпочато, але не вдалося запланувати майбутній показ.';

  @override
  String get siloCodeSignIn => 'Увійти за кодом';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Відскануйте QR-код телефоном або перейдіть за адресою $address на будь-якому пристрої, де виконано вхід, і введіть цей код:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Введіть цей код у Silo на пристрої, де виконано вхід:';

  @override
  String get siloCodeSignInOpened =>
      'Код знайдено. Підтвердьте вхід на іншому пристрої.';

  @override
  String get siloCodeSignInDenied => 'Цей запит на вхід відхилено.';

  @override
  String get siloCodeSignInNewCode => 'Отримати новий код';

  @override
  String get siloCodeSignInOff => 'Вхід за кодом вимкнено на цьому сервері.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Для цього облікового запису встановлено тимчасовий пароль. Увійдіть за паролем один раз, щоб замінити його.';

  @override
  String get siloApproveSignIn => 'Підтвердити вхід';

  @override
  String get siloApproveSignInHint => 'Код з іншого пристрою';

  @override
  String get siloApproveSignInApprove => 'Затвердити';

  @override
  String get siloApproveSignInDone =>
      'Підтверджено. На іншому пристрої виконується вхід.';

  @override
  String get siloApproveSignInNoRequest =>
      'Немає запитів на вхід із таким кодом. Перевірте його або отримайте новий код на іншому пристрої.';

  @override
  String get siloNativeOfferTitle => 'Підключитися до Silo напряму?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Ця адреса належить Jellyfin-сумісному сервісу сервера $serverName. Moonfin може підключитися до Silo напряму за адресою $address, щоб використовувати власні функції Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Використовувати Silo';

  @override
  String get siloNativeOfferKeep => 'Залишити Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Цей сервер Silo потребує новішої версії Moonfin. Оновіть Moonfin, щоб користуватися ним.';

  @override
  String get siloServerUpdateRequired =>
      'Цей сервер Silo застарий для цієї версії Moonfin. Оновіть Silo, щоб користуватися ним.';

  @override
  String get siloTooManyAttempts => 'Забагато спроб. Спробуйте пізніше.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Забагато спроб. Спробуйте знову через $wait.';
  }

  @override
  String get siloServerBusy =>
      'Сервер зайнятий або ще запускається. Спробуйте пізніше.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Сервер зайнятий або ще запускається. Спробуйте ще раз через $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунди',
      many: '$count секунд',
      few: '$count секунди',
      one: '$count секунду',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвилини',
      many: '$count хвилин',
      few: '$count хвилини',
      one: '$count хвилину',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Відтворення недоступне на цьому сервері Silo.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Для відтворення на цьому сервері Silo потрібна новіша версія Moonfin.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Відтворення завершено на сервері Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Відтворення зупинено на сервері Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN-код для $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Розблокувати';

  @override
  String get siloPinRemember => 'Запам\'ятати PIN на цьому пристрої';

  @override
  String get siloPinWrong => 'Неправильний PIN-код.';

  @override
  String get siloPinLocked =>
      'Забагато неправильних PIN-кодів. Спробуйте пізніше.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Забагато неправильних PIN-кодів. Спробуйте ще раз через $wait.';
  }

  @override
  String get siloPinFailed =>
      'Не вдалося перевірити PIN-код. Спробуйте ще раз.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трейлера',
      many: '$count трейлерів',
      few: '$count трейлери',
      one: '$count трейлер',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Трейлер $number';
  }

  @override
  String get subtitled => 'Із субтитрами';

  @override
  String get rommAccount => 'Обліковий запис RomM';

  @override
  String get rommAccountIntro =>
      'Прив\'яжіть обліковий запис RomM, щоб грати з власної медіатеки RomM і тримати збереження в RomM.';

  @override
  String get rommLinkAccount => 'Прив\'язати обліковий запис RomM';

  @override
  String get rommLinkInstructions =>
      'Увійдіть у RomM і введіть цей код, щоб прив\'язати обліковий запис.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Відскануйте QR-код телефоном або перейдіть за адресою $url';
  }

  @override
  String get rommOpen => 'Відкрити RomM';

  @override
  String get rommWaitingForApproval =>
      'Очікування підтвердження коду в RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Прив\'язано як $username';
  }

  @override
  String get rommLinked => 'Обліковий запис RomM прив\'язано.';

  @override
  String get rommUnlinkNote =>
      'Після відв\'язування Moonfin припинить використовувати ваш ключ RomM. Сам ключ залишиться в RomM, доки ви не видалите його з токенів API у RomM.';

  @override
  String get rommUnlink => 'Від\'єднати';

  @override
  String get rommLinkExpired =>
      'Строк дії коду минув до підтвердження. Повторіть прив\'язування, щоб отримати новий.';

  @override
  String get rommLinkDenied => 'Запит на прив\'язку відхилено в RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin не зміг підключитися до RomM. Спробуйте ще раз за хвилину.';

  @override
  String get rommNotAvailable => 'На цьому сервері немає медіатеки RomM.';

  @override
  String get rommAccountLoadFailed =>
      'Не вдалося завантажити дані облікового запису RomM.';

  @override
  String get reviews => 'Відгуки';

  @override
  String get detailSectionReviews => 'Відгуки';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count відгуку',
      many: '$count відгуків',
      few: '$count відгуки',
      one: '$count відгук',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Читати на TMDB';

  @override
  String get addServerButtonSubtitle =>
      'За адресою або через обліковий запис Plex чи Emby Connect';

  @override
  String get addServerChooseHow => 'Виберіть спосіб підключення.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby або Silo у вашій мережі чи онлайн';

  @override
  String get addServerPlexChoice =>
      'Використовуйте обліковий запис Plex, щоб знайти його сервери';

  @override
  String get addServerAddressHelp =>
      'Та сама адреса, яку ви відкриваєте в браузері, разом із портом.';

  @override
  String get addServerDetectNote =>
      'Працює з Jellyfin, Emby та Silo. Адреса Plex відкриває вхід до Plex.';

  @override
  String addServerChecking(String address) {
    return 'Перевірка $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Перевірте адресу та порт, а також переконайтеся, що сервер запущено.';

  @override
  String get addServerFound => 'Сервер знайдено';

  @override
  String get addServerFoundNote =>
      'Продовжте, щоб вибрати користувача для входу.';

  @override
  String get addServerUseDifferentAddress => 'Вказати іншу адресу';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count виконавця',
      many: '$count виконавців',
      few: '$count виконавці',
      one: '$count виконавець',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пісні',
      many: '$count пісень',
      few: '$count пісні',
      one: '$count пісня',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count плейлісту',
      many: '$count плейлістів',
      few: '$count плейлісти',
      one: '$count плейліст',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count відтворення',
      many: '$count відтворень',
      few: '$count відтворення',
      one: '$count відтворення',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Усі виконавці';

  @override
  String get libraryZToA => 'Від Я до А';

  @override
  String get musicSortYear => 'Рік';

  @override
  String get musicFilter => 'Фільтр';

  @override
  String get musicGenreFilterTitle => 'Фільтр за жанром';

  @override
  String get openAlbum => 'Відкрити альбом';

  @override
  String get openPlaylist => 'Відкрити плейліст';

  @override
  String get allSongsAToZ => 'Усі пісні від А до Я';

  @override
  String get musicMix => 'Мікс';

  @override
  String get musicMixEverything => 'Усе';

  @override
  String get musicMixEverythingSubtitle => '300 пісень у випадковому порядку';

  @override
  String get mostPlayed => 'Найбільше відтворень';

  @override
  String get musicMixMostPlayedSubtitle => 'Ваш топ-100';

  @override
  String get musicMixFreshArrivals => 'Свіжі надходження';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 найновіших пісень';

  @override
  String get musicMixRediscover => 'Відкрийте заново';

  @override
  String get musicMixRediscoverSubtitle => 'Улюблене, яке ви давно не слухали';

  @override
  String get musicSortMostAlbums => 'Найбільше альбомів';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Книга $index з $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count в улюбленому',
      many: '$count в улюбленому',
      few: '$count в улюбленому',
      one: '$count в улюбленому',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Від Я до А';

  @override
  String get bookSortMostTitles => 'Найбільше книг';

  @override
  String get bookSurpriseMe => 'Здивуйте мене';

  @override
  String get bookShuffleAudiobooks => 'Перемішати аудіокниги';

  @override
  String get bookStartReading => 'Почати читання';

  @override
  String get bookOtherBooks => 'Інші книги';

  @override
  String get bookDiscoverSearchBooks => 'Пошук в Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Пошук у LibriVox';

  @override
  String get bookDiscoverFeatured => 'Вибране';

  @override
  String get bookReaderControlsAutoHide =>
      'Елементи керування ховаються автоматично';

  @override
  String get bookReaderControlsStayVisible =>
      'Елементи керування залишаються видимими';

  @override
  String get settingsLivePreview => 'Перегляд наживо';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Показується в перегляді «$screen»';
  }

  @override
  String get settingsPreviewNotShown => 'Не показується в перегляді';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Розділи «Альбоми», «Виконавці» та «Аудіоплейлісти» вимкнено. Щоб показати один із них, перейдіть у «Рядки», відкрийте «$group» у розділі «$disabled» і ввімкніть його.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Щоб бачити «Альбоми», «Виконавці» або «Аудіоплейлісти» на Головній, спочатку ввімкніть «$setting». Потім перейдіть у «Рядки», відкрийте «$group» у розділі «$disabled» і ввімкніть потрібний.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Рядок «Колекції» вимкнено. Щоб показати його, перейдіть у «Рядки», відкрийте $group у розділі $disabled та увімкніть його.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Щоб на сторінці «Головна» показувався рядок «Колекції», спочатку увімкніть параметр $setting. Потім перейдіть у «Рядки», відкрийте $group у розділі $disabled та увімкніть його.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Дитячий режим приховує ці рядки на сторінці «Головна», тому ці налаштування на неї не впливають.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Увімкніть рядок у розділі «Рядки» під «$disabled»';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Увімкніть «$setting», а потім увімкніть рядок у розділі «Рядки»';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Дитячий режим приховує це на «Головній»';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Немає музики для показу, тому на сторінці «Головна» ці рядки не відображаються.';

  @override
  String get settingsPreviewRowsEmpty =>
      'У цих рядках нічого показувати, тому Головна їх пропускає.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Немає колекцій для показу, тому на сторінці «Головна» цей рядок не відображається.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Це змінює лише рядки для окремої колекції, доданої в розділі «Рядки». Рядок «Колекції» залишиться без змін.';

  @override
  String get settingsPreviewSaved => 'Збережено';

  @override
  String get smartSearch => 'Розумний пошук';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Розумний пошук у $seerr';
  }

  @override
  String get calendar => 'Календар';

  @override
  String get showCalendarButton => 'Показувати кнопку «Календар»';

  @override
  String get showCalendarButtonSubtitle =>
      'Показувати календар майбутніх епізодів і фільмів на панелі навігації';

  @override
  String get calendarFullCalendar => 'Повний календар';

  @override
  String get calendarUpcoming => 'Незабаром';

  @override
  String get calendarRecentlyAired => 'Нещодавно в ефірі';

  @override
  String get calendarRemindMe => 'Нагадати';

  @override
  String get calendarReminderSet => 'Нагадування встановлено';

  @override
  String get calendarReminderFailed => 'Не вдалося зберегти нагадування';

  @override
  String get calendarReadyToWatch => 'Готово до перегляду';

  @override
  String get calendarComingUpThisWeek => 'Виходить цього тижня';

  @override
  String get calendarNothingUpcoming =>
      'Найближчим часом нічого не заплановано';

  @override
  String get calendarNothingRecent => 'Останнім часом нічого не виходило';

  @override
  String get calendarEmptyDay => 'Цього дня нічого немає';

  @override
  String get calendarStartsIn => 'Початок через';

  @override
  String get calendarUnitDays => 'днів';

  @override
  String get calendarUnitHours => 'год';

  @override
  String get calendarUnitMinutes => 'хв';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day о $time';
  }

  @override
  String get calendarAllDay => 'Увесь день';

  @override
  String get calendarBadgeSeriesPremiere => 'Прем\'єра серіалу';

  @override
  String get calendarBadgeSeasonPremiere => 'Новий сезон';

  @override
  String get calendarBadgeSeasonFinale => 'Фінал';

  @override
  String get calendarBadgeMidseasonFinale => 'Проміжний фінал';

  @override
  String get calendarBadgeSeriesFinale => 'Фінал серіалу';

  @override
  String get calendarBadgeNew => 'НОВЕ';

  @override
  String get calendarStatusInLibrary => 'У медіатеці';

  @override
  String get calendarNotMonitored => 'Не відстежується';

  @override
  String get calendarMovieDetails => 'Деталі фільму';

  @override
  String get calendarProblemAdminsOnly =>
      'На цьому сервері календар доступний лише адміністраторам.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Перед завантаженням календаря адміністратор має ввійти в Seerr у застосунку Moonfin.';

  @override
  String get calendarProblemNotConfigured =>
      'Сервер Sonarr або Radarr ще не підключено.';

  @override
  String get calendarProblemFailed => 'Не вдалося завантажити календар.';

  @override
  String get calendarSettingsSubtitle => 'Стиль, фільтри та дії для календаря';

  @override
  String get calendarSettingsView => 'Переглянути';

  @override
  String get calendarSettingsStyle => 'Стиль календаря';

  @override
  String get calendarSettingsStyleDescription =>
      'Що відкриває кнопка «Календар». Повний місяць доступний за одне натискання в обох варіантах.';

  @override
  String get calendarSettingsStyleAgenda => 'Розклад';

  @override
  String get calendarSettingsStyleCountdown => 'Зворотний відлік';

  @override
  String get calendarSettingsWeekStart => 'Перший день тижня';

  @override
  String get calendarSettingsWhatShows => 'Що показувати';

  @override
  String get calendarSettingsScope => 'Показувати';

  @override
  String get calendarSettingsScopeDescription =>
      '«Мої серіали» залишає лише серіали, які ви додали до улюбленого або почали дивитися';

  @override
  String get calendarSettingsScopeEverything => 'Усе';

  @override
  String get calendarSettingsScopeMyShows => 'Мої серіали';

  @override
  String get calendarSettingsUnmonitored => 'Показувати невідстежувані';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Також показувати епізоди й фільми, для яких у Sonarr і Radarr не ввімкнено завантаження';

  @override
  String get calendarSettingsSpecials => 'Спец';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Епізоди сезону 0, як-от додаткові матеріали та святкові спецвипуски';

  @override
  String get calendarSettingsBadges => 'Позначки прем\'єр і фіналів';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Позначати прем\'єри, фінали та нові сезони';

  @override
  String get calendarSettingsColorBy => 'Колір за';

  @override
  String get calendarSettingsColorByDescription =>
      '«Тип» відрізняє епізоди від фільмів. «Статус» показує, що є в медіатеці, що очікується, а чого бракує.';

  @override
  String get calendarSettingsColorByType => 'Тип';

  @override
  String get calendarSettingsImageType => 'Зображення картки';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Зображення в рядках зворотного відліку';

  @override
  String get calendarSettingsSpoilerSafe => 'Без спойлерів';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Приховувати назви й кадри епізодів серіалів, які ви ще не додивилися';

  @override
  String get calendarSettingsActions => 'Дії';

  @override
  String get calendarSettingsSelectAction => 'Вибір елемента';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Дія для кнопки OK або дотику до елемента, який уже є в медіатеці';

  @override
  String get calendarSettingsSelectDetails => 'Відкрити деталі';

  @override
  String get calendarSettingsSelectPlay => 'Відтворювати, якщо є в медіатеці';

  @override
  String get calendarSettingsRequestButton => 'Кнопка запиту';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Показувати кнопку запиту Seerr для відсутніх фільмів і сезонів';

  @override
  String get calendarSettingsReminders => 'Нагадування';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Показувати кнопку «Нагадати», яка надсилає сповіщення, коли фільм або епізод з\'явиться в медіатеці';

  @override
  String get calendarRowSeeAll => 'Картка «Показати все»';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Завершувати рядки майбутніх релізів карткою переходу до календаря';

  @override
  String get showNextAirDate => 'Дата виходу наступного епізоду в кінці';

  @override
  String get showNextAirDateSubtitle =>
      'Якщо наступного епізоду ще немає в медіатеці, картка наприкінці епізоду покаже дату його виходу';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours розблоковано';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ще $count натискання',
      many: 'Ще $count натискань',
      few: 'Ще $count натискання',
      one: 'Ще $count натискання',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ще $count дотику',
      many: 'Ще $count дотиків',
      few: 'Ще $count дотики',
      one: 'Ще $count дотик',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Відтворити';

  @override
  String get afterHoursLeaderboards => 'Таблиці лідерів';

  @override
  String get afterHoursTop3 => 'Топ-3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Рекорди із сервера $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Рекорди на цьому пристрої';

  @override
  String get afterHoursGameOver => 'Гру завершено';

  @override
  String afterHoursNewRank(int rank) {
    return 'Нове місце №$rank у таблиці';
  }

  @override
  String get afterHoursPlayAgain => 'Грати знову';

  @override
  String get afterHoursBackToArcade => 'Повернутися до аркади';

  @override
  String get afterHoursArcade => 'Аркада';

  @override
  String get afterHoursLandscapeNote =>
      'Під час гри екран повертається горизонтально';

  @override
  String get afterHoursTouch => 'Сенсор';

  @override
  String get afterHoursNewTag => 'НОВЕ';

  @override
  String get afterHoursNoScores => 'Рекордів ще немає';

  @override
  String get afterHoursPerfect => 'ІДЕАЛЬНО';

  @override
  String get afterHoursBoxSet => 'БОКС-СЕТ';

  @override
  String get afterHoursBufferRun => 'Забіг буфера';

  @override
  String get afterHoursBufferRunGenre =>
      'Нескінченний ранер зі зміною гравітації';

  @override
  String get afterHoursBufferRunPitch =>
      'Бігун з екрана завантаження нарешті має куди бігти. Подвійний стрибок і гравітація перекидають його на стелю.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK: стрибок (у повітрі — на інший бік). Вниз: підкат. На стелі Вгору та Вниз міняються.';

  @override
  String get afterHoursBufferRunTouch =>
      'Торкніться: стрибок, ще раз у повітрі — переворот. Проведіть у свій бік — підкат.';

  @override
  String get afterHoursFastForward => 'Швидке перемотування';

  @override
  String get afterHoursFastForwardGenre => 'Трисмуговий ранер';

  @override
  String get afterHoursFastForwardPitch =>
      'Спринт трьома проходами фоє кінотеатру. Перестрибуйте низькі перешкоди й пам\'ятайте: візки з попкорном нікому не поступляться дорогою.';

  @override
  String get afterHoursFastForwardRemote =>
      'Вгору й униз — зміна смуги. OK — стрибок.';

  @override
  String get afterHoursFastForwardTouch =>
      'Проведіть угору чи вниз, щоб змінити смугу. Торкніться, щоб стрибнути.';

  @override
  String get afterHoursCableCrawl => 'Кабельна змійка';

  @override
  String get afterHoursCableCrawlGenre => 'Змійка на сітці';

  @override
  String get afterHoursCableCrawlPitch =>
      'Керуйте кабелем HDMI за тумбою телевізора й підключайтеся до сигналу. Кожна поділка робить його довшим.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Стрілки повертають. Кабель не зупиняється.';

  @override
  String get afterHoursCableCrawlTouch => 'Проведіть, щоб повернути.';

  @override
  String get afterHoursCaseStack => 'Стос футлярів';

  @override
  String get afterHoursCaseStackGenre => 'Вежа однією кнопкою';

  @override
  String get afterHoursCaseStackPitch =>
      'Збудуйте вежу з коробок Blu-ray заввишки з полицю — кожна з вашої медіатеки. Усе, що виступає за край, зрізається, тож кладіть їх ідеально рівно.';

  @override
  String get afterHoursCaseStackRemote => 'OK скидає футляр.';

  @override
  String get afterHoursCaseStackTouch => 'Торкніться будь-де, щоб скинути.';

  @override
  String get afterHoursPixelPurge => 'Піксельна зачистка';

  @override
  String get afterHoursPixelPurgeGenre => 'Арканоїд із платформою';

  @override
  String get afterHoursPixelPurgePitch =>
      'Через невдале кодування кадр укрився квадратними артефактами, які щосекунди сповзають дедалі нижче. Відбивайте кнопку відтворення від смуги перемотування, щоб прибрати їх раніше, ніж вони до неї дійдуть.';

  @override
  String get afterHoursPixelPurgeRemote =>
      '«Ліворуч» і «Праворуч» рухають повзунок. М\'яч запускається сам.';

  @override
  String get afterHoursPixelPurgeTouch => 'Перетягуйте, щоб рухати повзунок.';

  @override
  String get afterHoursHowToPlay => 'Як грати';

  @override
  String get afterHoursStart => 'Початок';

  @override
  String get afterHoursBackToGame => 'Назад до гри';

  @override
  String get afterHoursEnemies => 'Вороги';

  @override
  String get afterHoursObstacles => 'Перешкоди';

  @override
  String get afterHoursPowerups => 'Бонуси';

  @override
  String get afterHoursCastShieldLine => 'Щит, що витримує один удар.';

  @override
  String get afterHoursCastPointsLine => 'По 25 очок за штуку.';

  @override
  String get afterHoursCastLagBat => 'Лаг-кажан';

  @override
  String get afterHoursCastLagBatLine =>
      'Налітає на рівні голови. Прослизніть під ним.';

  @override
  String get afterHoursCastGremlin => 'Шумовий гремлін';

  @override
  String get afterHoursCastGremlinLine =>
      'Стрибає назустріч підлогою чи стелею. Перестрибніть.';

  @override
  String get afterHoursCastCable => 'Моток кабелю';

  @override
  String get afterHoursCastCableLine =>
      'Низько на підлозі чи стелі. Перестрибніть.';

  @override
  String get afterHoursCastBanner => 'Банер буферизації';

  @override
  String get afterHoursCastBannerLine =>
      'Прослизніть під знаком. Його стовп — стіна з іншого боку.';

  @override
  String get afterHoursCastSkipIntro => 'Пропустити вступ';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Три секунди ривка, що розбиває все на шляху.';

  @override
  String get afterHoursCastPopcorn => 'Попкорн';

  @override
  String get afterHoursCastRollingReel => 'Зірвана бобіна';

  @override
  String get afterHoursCastRollingReelLine =>
      'Котиться доріжкою швидше за вас. Перестрибніть її.';

  @override
  String get afterHoursCastUsher => 'Білетер';

  @override
  String get afterHoursCastUsherLine =>
      'Йде назустріч і один раз змінює доріжку.';

  @override
  String get afterHoursCastVelvetRope => 'Оксамитовий канат';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Низький. Перестрибніть або змініть доріжку.';

  @override
  String get afterHoursCastPopcornCart => 'Візок із попкорном';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Зависокий для стрибка. Змініть доріжку.';

  @override
  String get afterHoursCastFrontRowPass => 'Перепустка в перший ряд';

  @override
  String get afterHoursCastMagnet => 'Магніт';

  @override
  String get afterHoursCastMagnetLine =>
      'Притягує квитки з усіх доріжок вісім секунд.';

  @override
  String get afterHoursCastTicket => 'Квиток';

  @override
  String get afterHoursCastBug => 'Жук завад';

  @override
  String get afterHoursCastBugLine => 'Блукає навмання.';

  @override
  String get afterHoursCastTangle => 'Клубок кабелю';

  @override
  String get afterHoursCastTangleLine => 'Повільно переслідує ваш штекер.';

  @override
  String get afterHoursCastStatic => 'Статичний';

  @override
  String get afterHoursCastStaticLine =>
      'Мертва клітинка. Одна на кожен третій сигнал.';

  @override
  String get afterHoursCastBrick => 'Блок живлення';

  @override
  String get afterHoursCastBrickLine => 'Блок 2×2 на кожен п\'ятий сигнал.';

  @override
  String get afterHoursCastGhost => 'Привид';

  @override
  String get afterHoursCastGhostLine =>
      'П\'ять секунд проходження крізь усе, крім краю.';

  @override
  String get afterHoursCastSnip => 'Чик';

  @override
  String get afterHoursCastSnipLine => 'Ріже кабель навпіл і дає бонусні очки.';

  @override
  String get afterHoursCastSignal => 'Сигнал';

  @override
  String get afterHoursCastSignalLine => 'Очки та ще два сегменти.';

  @override
  String get afterHoursCastShelfCat => 'Кіт на полиці';

  @override
  String get afterHoursCastShelfCatLine =>
      'Підбиває футляр на підході — той ковзає швидше.';

  @override
  String get afterHoursCastBluCase => 'Футляр Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'Назва з вашої медіатеки. Зайвий край обрізається.';

  @override
  String get afterHoursCastSteelbook => 'Стілбук';

  @override
  String get afterHoursCastSteelbookLine =>
      'Кожен десятий футляр. Ковзає набагато швидше.';

  @override
  String get afterHoursCastPerfect => 'Ідеальне скидання';

  @override
  String get afterHoursCastPerfectLine =>
      'Влучте точно — стос стане трохи ширшим.';

  @override
  String get afterHoursCastBoxSet => 'Бокс-сет';

  @override
  String get afterHoursCastBoxSetLine =>
      'Три ідеальні скидання поспіль значно розширюють стос.';

  @override
  String get afterHoursCastDeadPixel => 'Битий піксель';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Падає з розбитих блоків. Зловите — повзунок звузиться.';

  @override
  String get afterHoursCastMacroblock => 'Макроблок';

  @override
  String get afterHoursCastMacroblockLine => 'Зникає з одного удару.';

  @override
  String get afterHoursCastKeyframe => 'Ключовий кадр';

  @override
  String get afterHoursCastKeyframeLine =>
      'Розбивається з трьох ударів і скидає бонус.';

  @override
  String get afterHoursCastHdrLine =>
      'Робить повзунок удвічі ширшим на вісім секунд.';

  @override
  String get afterHoursCastBufferNet => 'Буфер';

  @override
  String get afterHoursCastBufferNetLine =>
      'Сітка під повзунком, що рятує від одного промаху.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Дотик — стрибок, ще раз у повітрі — переворот. Проведіть у свій бік — підкат.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Вліво та Вправо рухають повзунок.';

  @override
  String get remoteMediaNotificationTitle =>
      'Сповіщення про віддалене відтворення';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Показувати системні елементи керування під час перегляду на іншому пристрої';

  @override
  String get remoteActivityWatching => 'Перегляд у Moonfin';

  @override
  String get remoteActivityListening => 'Прослуховування в Moonfin';

  @override
  String get clickpadSeeking => 'Дозволити перемотування клікпадом';

  @override
  String get clickpadSeekingDescription =>
      'Коли кнопки «Ліворуч», «Праворуч» і жести на сенсорній панелі перемотують відео. Інакше перше натискання чи жест лише показує елементи керування.';

  @override
  String get clickpadSeekingControlsVisible =>
      'Коли елементи керування на екрані';

  @override
  String get clickpadSeekingPausedOnly => 'Лише на паузі';

  @override
  String get topNavbarStyle => 'Стиль верхньої панелі';

  @override
  String get topNavbarStyleClassic => 'Класичний';

  @override
  String get topNavbarStyleTabline => 'Лінія вкладок';

  @override
  String get topNavbarStyleAtlas => 'Атлас';

  @override
  String get topNavbarStyleClassicHint => 'Стандартна панель';

  @override
  String get topNavbarStyleTablineHint =>
      'Текстові вкладки з підкресленням, без фону';

  @override
  String get topNavbarStyleAtlasHint =>
      'Вкладки відкривають панель зі швидкими переходами та обкладинками';

  @override
  String get sidebarStyle => 'Стиль бічної панелі';

  @override
  String get sidebarStyleClassic => 'Класичний';

  @override
  String get sidebarStyleReel => 'Барабан';

  @override
  String get sidebarStyleMosaic => 'Мозаїка';

  @override
  String get sidebarStyleClassicHint => 'Стандартна бічна панель';

  @override
  String get sidebarStyleReelHint => 'Колесо для переходу між розділами';

  @override
  String get sidebarStyleMosaicHint => 'Панель плиток з обкладинками медіатек';

  @override
  String navContinueIn(String section) {
    return 'Продовжити в розділі «$section»';
  }

  @override
  String navFeatured(String title) {
    return 'Вибране: $title';
  }

  @override
  String get navOpenMenu => 'Відкрити меню';

  @override
  String get navReelSwipeHint =>
      'Проведіть, щоб прокрутити; торкніться центру, щоб перейти';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Оскільки вам до вподоби: $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Оскільки ви дивилися';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Оскільки ви дивилися «$title»';
  }

  @override
  String get siloSectionForYou => 'Для вас';

  @override
  String get siloSectionHiddenGems => 'Приховані перлини';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Високо оцінене у вашій медіатеці';

  @override
  String get siloSectionNextInYourSeries => 'Далі у ваших серіалах';

  @override
  String get siloSectionPickedFromYourHistory => 'Підібрано за вашою історією';

  @override
  String get siloSectionPopularOnServer => 'Популярне на цьому сервері';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'Сподобалося схожим профілям';

  @override
  String get siloSectionRandomPicks => 'Випадкова добірка';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Нещодавно додані аудіокниги';

  @override
  String get siloSectionRecentlyAddedEbooks =>
      'Нещодавно додані електронні книги';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Нещодавно додано в «$library»';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Нещодавно додана манґа';

  @override
  String get siloSectionRecentlyAddedMovies => 'Нещодавно додані фільми';

  @override
  String get siloSectionRecentlyAddedTv => 'Нещодавно додані серіали';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Нещодавно випущені аудіокниги';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'Нещодавно випущені електронні книги';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Нещодавно випущені епізоди в «$library»';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Нещодавно випущено в «$library»';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Нещодавно випущена манґа';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Нещодавно випущені фільми';

  @override
  String get siloSectionRecommendedForYou => 'Рекомендовано для вас';

  @override
  String get siloSectionReturningShows => 'Повернення серіалів';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Різдвяна класика';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Різдвяні комедії';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Сімейне Різдво';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Улюблене на Різдво';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Різдво від Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Різдвяні романтичні комедії';

  @override
  String get siloSectionSeasonalEasterFaith => 'Великодні історії';

  @override
  String get siloSectionSeasonalEasterFamily => 'Великодні фільми';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Улюблене для всієї сім\'ї';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Сімейний кіновечір';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Гелловінська анімація';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Сімейний Гелловін';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Улюблене на Геловін';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Жахи на Геловін';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Серіали на Геловін';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Новорічні фільми';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Мультфільми суботнього ранку';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Улюблене на суботній ранок';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties => 'Суботні ранки 90-х';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Ірландське кіно';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Ірландське ТБ';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Літні блокбастери';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Класичні літні фільми';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Літня ностальгія';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'Фільми до Дня подяки';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Улюблене для гарного настрою';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Улюблене до Дня закоханих';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Класичні історії кохання';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Романтичні драми';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Романтичні комедії до Дня закоханих';

  @override
  String get siloSectionSeasonalPicks => 'Сезонна добірка';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Найкраще: $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Найкращий вибір сьогодні';

  @override
  String get siloSectionTopRated => 'Найвищий рейтинг';

  @override
  String get siloSectionTopRatedMovies => 'Фільми з найвищим рейтингом';

  @override
  String get siloSectionTopRatedTv => 'Серіали з найвищим рейтингом';

  @override
  String get siloSectionTrendingOnServer => 'У тренді на сервері';

  @override
  String get siloSectionTrendingThisWeek => 'У тренді цього тижня';

  @override
  String get recordingsScopeMine => 'Мої';

  @override
  String get recordingsScopeEveryone => 'Усі';

  @override
  String get myRecordings => 'Мої записи';

  @override
  String get myRecordingsEmpty => 'Тут з\'являться заплановані вами записи.';

  @override
  String get addToMyRecordings => 'Додати до моїх записів';

  @override
  String get addedToMyRecordings => 'Додано до моїх записів';

  @override
  String get addSeriesToMyRecordings => 'Додати серіал до моїх записів';

  @override
  String ownerRecordingOne(String name) {
    return 'Це записує $name';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return 'Це записують $first та $second';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ще $count користувача записує це',
      many: 'Ще $count користувачів записують це',
      few: 'Ще $count користувачі записують це',
      one: 'Ще $count користувач записує це',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name також чекає на це';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first і $second також чекають на це';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ще $count користувача також очікує на це',
      many: 'Ще $count користувачів також очікують на це',
      few: 'Ще $count користувачі також очікують на це',
      one: 'Ще $count користувач також очікує на це',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name також має це в розділі «Мої записи». Скасування зупинить запис для всіх.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first і $second також мають це в розділі «Мої записи». Скасування зупинить запис для всіх.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ще $count користувача також має це в розділі «Мої записи». Скасування зупинить запис для всіх.',
      many:
          'Ще $count користувачів також мають це в розділі «Мої записи». Скасування зупинить запис для всіх.',
      few:
          'Ще $count користувачі також мають це в розділі «Мої записи». Скасування зупинить запис для всіх.',
      one:
          'Ще $count користувач також має це в розділі «Мої записи». Скасування зупинить запис для всіх.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name також має це в «Моїх записах». Видалення прибере запис для всіх.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first та $second також мають це в «Моїх записах». Видалення прибере запис для всіх.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ще $count користувача також має це в розділі «Мої записи». Видалення прибере запис для всіх.',
      many:
          'Ще $count користувачів також мають це в розділі «Мої записи». Видалення прибере запис для всіх.',
      few:
          'Ще $count користувачі також мають це в розділі «Мої записи». Видалення прибере запис для всіх.',
      one:
          'Ще $count користувач також має це в розділі «Мої записи». Видалення прибере запис для всіх.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Тримайте';

  @override
  String get sharedCancelForEveryone => 'Скасувати для всіх';

  @override
  String get sharedDeleteForEveryone => 'Видалити для всіх';

  @override
  String get sharedSeriesChange =>
      'Інші користувачі також записують цей серіал. Зміни стосуватимуться всіх.';

  @override
  String get sharedKeepAsIs => 'Залишити як є';

  @override
  String get sharedChangeForEveryone => 'Змінити для всіх';

  @override
  String get showOriginalTitle => 'Показувати оригінальну назву';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Показувати оригінальну назву на сторінках деталей, якщо вона відрізняється від локалізованої';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Показувати оригінальну назву для елементів медіатеки, якщо вона відрізняється від локалізованої';

  @override
  String get originalTitleModeOff => 'Вимкнено';

  @override
  String get originalTitleModeReplace => 'Показувати оригінальну назву';

  @override
  String get originalTitleModeSubtitle => 'Показувати як підзаголовок';

  @override
  String get originalTitleModeParentheses => 'Показувати в дужках';

  @override
  String get readerLayoutSingle => 'Одна сторінка';

  @override
  String get readerLayoutTwoPage => 'Дві сторінки';

  @override
  String get readerLayoutVertical => 'Вертикально';

  @override
  String get readerRightToLeft => 'Справа наліво (манґа)';

  @override
  String get readerLeftToRight => 'Зліва направо';

  @override
  String get readerThumbnails => 'Мініатюри';

  @override
  String get readerHighlight => 'Виділити';

  @override
  String get readerHighlightSaved => 'Виділення збережено';

  @override
  String get readerTextSelected => 'Текст виділено';

  @override
  String get readerSearchInDocument => 'Пошук у документі';

  @override
  String get readerContents => 'Вміст';

  @override
  String get readerHighlights => 'Виділення';

  @override
  String get readerNoHighlights => 'Ще немає виділень';

  @override
  String get readerSettings => 'Налаштування читання';

  @override
  String get readerThemeOriginal => 'Оригінал';

  @override
  String get readerThemePaper => 'Папір';

  @override
  String get readerThemeQuiet => 'Спокійний';

  @override
  String get readerThemeCalm => 'Спокій';

  @override
  String get readerThemeNight => 'Ніч';

  @override
  String get readerFontSystem => 'Системний';

  @override
  String get readerFontSerif => 'Із засічками';

  @override
  String get readerFontSans => 'Без засічок';

  @override
  String get readerFontMono => 'Моно';

  @override
  String get readerJustify => 'За шириною';

  @override
  String get readerBold => 'Жирний';

  @override
  String get readerScroll => 'Прокручування';

  @override
  String get readerInvertColors => 'Інвертувати кольори';

  @override
  String get readerMarkRead => 'Позначити як прочитане';

  @override
  String get readerReload => 'Перезавантажити';

  @override
  String get readerFontBook => 'Книга';

  @override
  String get readerLinkFailed => 'Не вдалося відкрити це посилання';

  @override
  String get readerFitPage => 'Вмістити сторінку';

  @override
  String get readerFitWidth => 'За шириною';

  @override
  String get readerFitHeight => 'За висотою';

  @override
  String get readerZoom => 'Масштаб';

  @override
  String get readerReadNextIssue => 'Читати наступний випуск';

  @override
  String get readerPdfWrongPassword => 'Цей пароль не підходить до PDF';

  @override
  String get shufflePickBadge => 'ДОПОМОЖІТЬ ВИБРАТИ';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Запитання $current з $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current з $total';
  }

  @override
  String get shufflePickYourAnswers => 'ВАШІ ВІДПОВІДІ';

  @override
  String get shufflePickChange => 'Змінити';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'ЗАПИТАННЯ $number';
  }

  @override
  String get shufflePickTypeTitle => 'Фільм чи серіал?';

  @override
  String get shufflePickTypeSub =>
      'Виберіть один варіант або залиште будь-який.';

  @override
  String get shufflePickMovie => 'Фільм';

  @override
  String get shufflePickShow => 'Серіал';

  @override
  String get shufflePickEither => 'Будь-що';

  @override
  String get shufflePickAnythingGoes => 'Підійде будь-який варіант';

  @override
  String get shufflePickMovieOrShow => 'Фільм чи серіал';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString фільму',
      many: '$countString фільмів',
      few: '$countString фільми',
      one: '$countString фільм',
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
      other: '$countString серіалу',
      many: '$countString серіалів',
      few: '$countString серіали',
      one: '$countString серіал',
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
      other: '$countString назви',
      many: '$countString назв',
      few: '$countString назви',
      one: '$countString назва',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Яка медіатека?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Показано лише медіатеки з фільмами.';

  @override
  String get shufflePickLibrarySubShows =>
      'Показано лише медіатеки із серіалами.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Показано лише медіатеки з фільмами або серіалами.';

  @override
  String get shufflePickAllLibraries => 'Усі медіатеки';

  @override
  String get shufflePickGenreTitle => 'Який жанр до вподоби?';

  @override
  String get shufflePickGenreSub => 'Виберіть один або залиште будь-який.';

  @override
  String get shufflePickAnyGenre => 'Будь-який жанр';

  @override
  String get shufflePickTimeTitle => 'Скільки у вас часу?';

  @override
  String get shufflePickTimeSub => 'Доберемо лише фільми потрібної тривалості.';

  @override
  String get shufflePickTimeShort => 'До 90 хвилин';

  @override
  String get shufflePickTimeShortHint => 'Щось коротке';

  @override
  String get shufflePickTimeNormal => 'Близько 2 годин';

  @override
  String get shufflePickTimeNormalHint => 'Для звичайного кіновечора';

  @override
  String get shufflePickTimeLong => 'Епічне кіно';

  @override
  String get shufflePickTimeLongHint => 'Довгі фільми теж підійдуть';

  @override
  String get shufflePickDoesntMatter => 'Не має значення';

  @override
  String get shufflePickAnyLength => 'Будь-яка тривалість';

  @override
  String get shufflePickSeenTitle => 'Дивилися раніше?';

  @override
  String get shufflePickSeenSub =>
      'Виберіть нове або поверніться до того, що вже сподобалося.';

  @override
  String get shufflePickSomethingNew => 'Щось нове';

  @override
  String get shufflePickSomethingNewHint => 'Ще не дивилися';

  @override
  String get shufflePickRewatch => 'Повторний перегляд';

  @override
  String get shufflePickRewatchHint => 'Знайоме й улюблене';

  @override
  String get shufflePickSeenOrNot => 'Нове чи переглянуте';

  @override
  String get shufflePickProgressTitle => 'Щось нове чи продовжити?';

  @override
  String get shufflePickProgressSub =>
      'Почніть новий серіал або продовжте розпочатий.';

  @override
  String get shufflePickStartNew => 'Почати щось нове';

  @override
  String get shufflePickStartNewHint => 'Серіали, які ви ще не починали';

  @override
  String get shufflePickKeepWatching => 'Продовжити перегляд';

  @override
  String get shufflePickKeepWatchingHint => 'З того місця, де зупинилися';

  @override
  String get shufflePickNewOrStarted => 'Новий чи розпочатий';

  @override
  String get shufflePickSurprise => 'Здивуйте мене';

  @override
  String get shufflePickPicked => 'ДІБРАНО ДЛЯ ВАС';

  @override
  String get shufflePickClosest => 'НАЙБЛИЖЧИЙ ЗБІГ';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Нічого не підійшло за всіма відповідями, тож цей вибір не враховує ваші відповіді: $answers.',
      many:
          'Нічого не підійшло за всіма відповідями, тож цей вибір не враховує ваші відповіді: $answers.',
      few:
          'Нічого не підійшло за всіма відповідями, тож цей вибір не враховує ваші відповіді: $answers.',
      one:
          'Нічого не підійшло за всіма відповідями, тож цей вибір не враховує ваші відповіді: $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'статус перегляду';

  @override
  String get shufflePickRelaxProgress => 'прогрес перегляду';

  @override
  String get shufflePickRelaxTime => 'тривалість';

  @override
  String get shufflePickRelaxGenre => 'жанр';

  @override
  String get shufflePickRelaxLibrary => 'медіатека';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first та $second';
  }

  @override
  String get shufflePickMoreInfo => 'Докладніше';

  @override
  String get shufflePickNotThisOne => 'Не цей варіант';

  @override
  String get shufflePickShuffleAgain => 'Перемішати ще раз';

  @override
  String get shufflePickStartOver => 'Почати спочатку';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Варіант $current з $totalString збігу',
      many: 'Варіант $current з $totalString збігів',
      few: 'Варіант $current з $totalString збігів',
      one: 'Варіант $current з $totalString збігу',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ТАКОЖ ПІДІЙДЕ';

  @override
  String get shufflePickInProgress => 'Розпочато';

  @override
  String get shufflePickNothing => 'Немає з чого вибрати';

  @override
  String get shufflePickLoadFailed => 'Не вдалося завантажити дані із сервера.';

  @override
  String get subtitleSyncTitle => 'Синхронізувати з аудіо';

  @override
  String get subtitleSyncAction => 'Синхронізувати';

  @override
  String get subtitleSyncReset => 'Скинути таймінг';

  @override
  String get subtitleSyncOriginalTiming => 'Оригінальний таймінг';

  @override
  String get subtitleSyncHint =>
      'Сервер аналізує аудіо й зміщує субтитри, щоб вони збігалися. Для довгого відео це може тривати кілька хвилин.';

  @override
  String get subtitleSyncQueued => 'Очікування сервера';

  @override
  String get subtitleSyncAnalyzing => 'Прослуховування аудіо';

  @override
  String get subtitleSyncMatching => 'Зіставлення субтитрів';

  @override
  String get subtitleSyncAlreadySynced => 'Субтитри вже збігаються з аудіо.';

  @override
  String get subtitleSyncNoMatch =>
      'Ці субтитри не збігаються з аудіо. Ймовірно, вони призначені для іншого релізу.';

  @override
  String get subtitleSyncNoAudio =>
      'Сервер не може прочитати аудіодоріжку цього відео.';

  @override
  String get subtitleSyncUnavailable =>
      'Сервер зараз не може синхронізувати субтитри. Спробуйте пізніше.';

  @override
  String get subtitleSyncChanged =>
      'Субтитри змінилися під час синхронізації. Спробуйте ще раз.';

  @override
  String get subtitleSyncFailed => 'Не вдалося синхронізувати субтитри.';

  @override
  String get subtitleSyncResetDone => 'Оригінальний таймінг відновлено.';

  @override
  String get subtitleSyncError =>
      'Не вдалося отримати доступ до синхронізації субтитрів на сервері.';

  @override
  String get subtitleSyncForbidden =>
      'Цей обліковий запис не може синхронізувати субтитри.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Синхронізовано ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Сервер усе ще синхронізує субтитри. Нові позначки часу з\'являться під час наступного завантаження.';

  @override
  String get favoriteMoviesRow => 'Улюблені фільми';

  @override
  String get favoriteSeriesRow => 'Улюблені серіали';

  @override
  String get favoriteEpisodesRow => 'Улюблені епізоди';

  @override
  String get favoritePeopleRow => 'Улюблені люди';

  @override
  String get favoriteArtistsRow => 'Улюблені виконавці';

  @override
  String get favoriteMusicVideosRow => 'Улюблені музичні відео';

  @override
  String get favoriteAlbumsRow => 'Улюблені альбоми';

  @override
  String get favoriteSongsRow => 'Улюблені пісні';

  @override
  String get imdbListsTitle => 'Списки IMDb';

  @override
  String get imdbListsSubtitle => 'Сортування рядків чартів IMDb.';

  @override
  String get tmdbListsTitle => 'Списки TMDB';

  @override
  String get tmdbListsSubtitle => 'Сортування рядків чартів TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Щоб користуватися цією функцією, потрібно вказати API-ключ TMDB у налаштуваннях Moonbase.';

  @override
  String get seerrRowsTitle => 'Рядки Seerr';

  @override
  String get seerrRowsSubtitle => 'Налаштуйте рядки огляду Seerr.';

  @override
  String get customRowsTitle => 'Власні рядки';

  @override
  String get customRowsSubtitle =>
      'ДЛЯ ДОСВІДЧЕНИХ: налаштуйте власні рядки на головній із різних джерел.';

  @override
  String get mediaTypeBadgesTitle => 'Значки типу медіа';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Показувати позначки ФІЛЬМ / СЕРІАЛ на картках зовнішніх рядів на Головній';

  @override
  String get refreshCustomRowsTitle => 'Оновити власні рядки';

  @override
  String get refreshCustomRowsSubtitle =>
      'Примусово оновити весь кеш власних рядків.';

  @override
  String get refreshCustomRowsProgressTitle => 'Оновлення власних рядків';

  @override
  String get refreshCustomRowsProgressBody =>
      'Оновлюємо власні рядки та їхній кеш...';

  @override
  String get refreshCustomRowsDone => 'Власні рядки оновлено.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Не вдалося оновити власні рядки: $detail';
  }

  @override
  String get rewatchRowTitle => 'Повторний перегляд';

  @override
  String get displayRewatchRow => 'Показувати рядок «Переглянути знову»';

  @override
  String get displayRewatchRowSubtitle =>
      'Показувати рядок «Переглянути ще раз» у розділах «Головної».';

  @override
  String get rewatchSortDescription =>
      'Виберіть спосіб сортування завершених елементів';

  @override
  String get rewatchSortRecentlyWatched => 'Нещодавно переглянуті';

  @override
  String get rewatchSortRandom => 'Випадкове';

  @override
  String get rewatchIncludeMovies => 'Показувати фільми';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Показувати переглянуті фільми в рядку «Переглянути ще раз»';

  @override
  String get rewatchIncludeShows => 'Показувати серіали';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Показувати переглянуті серіали в рядку «Переглянути ще раз»';

  @override
  String get rewatchIncludeCollections => 'Показувати колекції';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Показувати переглянуті колекції в рядку «Переглянути ще раз»';

  @override
  String get homeRowKindCollections => 'Рядок колекцій';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Рядок колекцій з $server';
  }

  @override
  String get homeRowKindGenres => 'Рядок жанрів';

  @override
  String get homeRowKindPlaylists => 'Рядок плейлістів';

  @override
  String get homeRowKindAudio => 'Аудіорядок';

  @override
  String get stillWatchingPromptDescription =>
      'Пропонувати продовжити перегляд після X епізодів поспіль.';

  @override
  String get audioRedetectTitle =>
      'Визначити знову й застосувати рекомендовані';

  @override
  String get audioRedetectSubtitle =>
      'Повторно визначити параметри звуку та скинути налаштування до рекомендованих.';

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
