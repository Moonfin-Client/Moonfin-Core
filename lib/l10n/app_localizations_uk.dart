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
  String get animeMarkerFiller => 'Filler';

  @override
  String get animeMarkerMixed => 'Mixed';

  @override
  String get animeMarkerAnimeCanon => 'Anime Canon';

  @override
  String get animeMarkerMangaCanon => 'Manga Canon';

  @override
  String get animeMarkerSubbed => 'Subbed';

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
  String get animeMarkerPending => 'В очікуванні';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'Мова інтерфейсу';

  @override
  String get systemLanguageDefault => 'Як у системі';

  @override
  String get signIn => 'Увійти';

  @override
  String get signingIn => 'Signing in...';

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
      'Or scan this with a phone that\'s signed in to your server';

  @override
  String get quickConnectTapOrScanHint =>
      'Tap to approve in your browser, or scan this with another device';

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
      other: 'Back in $minutes minutes',
      one: 'Back in 1 minute',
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
  String get waitingForAuthorization => 'Очікування авторизації...';

  @override
  String get back => 'Назад';

  @override
  String get serverUnavailable => 'Сервер недоступний';

  @override
  String get loginFailed => 'Помилка входу';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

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
  String get signedInOnThisDevice => 'Signed in on this device';

  @override
  String get pinRequired => 'PIN required';

  @override
  String get passwordRequired => 'Password required';

  @override
  String continueAsUser(String name) {
    return 'Continue as $name';
  }

  @override
  String switchToUser(String name) {
    return 'Switch to $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Signed in as $user on $server';
  }

  @override
  String get accountActive => 'Активний';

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
  String get profilePictureFailed => 'Couldn\'t update the profile picture';

  @override
  String get avatarPickerTitle => 'Choose an avatar';

  @override
  String get avatarPickerSubtitle =>
      'This becomes your profile picture on this server.';

  @override
  String get avatarPickerPeople => 'люди';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'Зараз';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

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
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'Класичний';

  @override
  String get detailScreenStyleModern => 'Сучасний';

  @override
  String get detailScreenStyleSpotlight => 'Spotlight';

  @override
  String get spotlightMoreActions => 'More Actions';

  @override
  String get spotlightCastCrewStudios => 'Cast, Crew, and Studios';

  @override
  String get spotlightChaptersExtras => 'Chapters and Extras';

  @override
  String get spotlightFileDetails => 'File Details';

  @override
  String get spotlightSimilarRecommendations => 'Similar and Recommendations';

  @override
  String get spotlightSeasonsEpisodes => 'Seasons and Episodes';

  @override
  String get spotlightMoreEpisodes => 'More Episodes';

  @override
  String get spotlightFilmography => 'Filmography';

  @override
  String get spotlightCollectionsCard => 'Колекції';

  @override
  String get spotlightPlaylistOrder => 'Playlist Order';

  @override
  String get spotlightMoviesAndShows => 'Movies & Shows';

  @override
  String get spotlightSimilarSeerr => 'Similar (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Recommendations (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count facts',
      one: '1 fact',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tags',
      one: '1 tag',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count studios',
      one: '1 studio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapters',
      one: '1 chapter',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extras',
      one: '1 extra',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seasons',
      one: '1 season',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movies',
      one: '1 movie',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shows',
      one: '1 show',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tracks',
      one: '1 track',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albums',
      one: '1 album',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count collections',
      one: '1 collection',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titles',
      one: '1 title',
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
  String get detailScreenStylePremiere => 'Прем\'єра';

  @override
  String get detailScreenStyleQuickLook => 'Quick Look';

  @override
  String get detailScreenStyleFrost => 'Frost';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Open full page';

  @override
  String get quickLookBackToClose => 'Back to close';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played of $total';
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
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'Система рекомендацій';

  @override
  String get recommendationSystemSubtitle =>
      'Використовуйте локальний алгоритм «Moonfin рекомендує» або онлайн-метрики схожості TMDb. Примітка: онлайн-рекомендації потребують інтеграції з Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin рекомендує';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'Схожість TMDb';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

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
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'Класичний';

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
      'Moonfin will close to change its icon. Open it again from the new icon.';

  @override
  String get interfaceStyleAutomatic => 'Автоматично';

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
  String get interfaceLayoutAutomatic => 'Автоматично';

  @override
  String get interfaceLayoutTv => 'телевізор';

  @override
  String get interfaceLayoutDesktop => 'Робочий стіл';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Якість скла';

  @override
  String get oledMode => 'OLED Mode';

  @override
  String get oledModeSubtitle =>
      'Deepen blacks and enrich artwork. Best on OLED displays.';

  @override
  String get oledModeSubtle => 'Subtle';

  @override
  String get oledModeVivid => 'Vivid';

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
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'Авто';

  @override
  String get performanceModeStandard => 'Standard';

  @override
  String get performanceModeReduced => 'Reduced';

  @override
  String get rendererMode => 'Renderer';

  @override
  String get rendererModeSubtitle =>
      'Auto uses Impeller on boxes whose graphics run it smoothly and Skia everywhere else. Pick Skia if animations or video look wrong. Takes effect on the next launch.';

  @override
  String get rendererModeAuto => 'Авто';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Перемикайтеся між Moonfin і Neon Pulse без перезапуску програми';

  @override
  String get customThemeTitle => 'Власна тема';

  @override
  String get customThemeSubtitle =>
      'Власні теми змінюють візуальні елементи в усьому Moonfin. Виберіть один із варіантів на свій смак.';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'Класичний';

  @override
  String get keyboardStyleGlass => 'Скло';

  @override
  String get keyboardStyleDocked => 'Docked';

  @override
  String get keyboardSpace => 'space';

  @override
  String get keyboardHoldForAccents => 'hold for accents';

  @override
  String get keyboardClose => 'close';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad Navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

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
  String get signInWithPlex => 'Sign in with Plex';

  @override
  String get plexLinkInstructions =>
      'Go to plex.tv/link on any device and enter this code';

  @override
  String get plexOpenLink => 'Open plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Waiting for you to approve the code...';

  @override
  String get plexSignInWithPassword => 'Sign in with a password';

  @override
  String get plexVerificationCode => 'Verification code';

  @override
  String get plexNoServers => 'No Plex servers found on this account';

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
  String get gameOrientation => 'Game orientation';

  @override
  String get gameOrientationSubtitle =>
      'Screen orientation while playing games';

  @override
  String get landscape => 'Landscape';

  @override
  String get portrait => 'Portrait';

  @override
  String get gameEmulatorSettings => 'Налаштування емулятора';

  @override
  String get gameNoCoreOptions => 'Це ядро не має налаштовуваних параметрів.';

  @override
  String get gameHoldToOpenMenu => 'Утримуйте, щоб відкрити меню';

  @override
  String get gameKeepPlaying => 'Keep playing';

  @override
  String get gameSaveAndExit => 'Save & exit';

  @override
  String get gameExitGame => 'Exit game';

  @override
  String get gameSavingBeforeExit => 'Saving…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Could not save state. Still playing.';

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
  String get seriesStatusUnreleased => 'Unreleased';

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
  String get uiScaleGrandparents => 'Grandparents';

  @override
  String get uiScaleGreatGrandparents => 'Great-Grandparents';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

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
  String get scrollToTop => 'Scroll to top';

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
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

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
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'Книг цього автора не знайдено.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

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
  String get additionalParts => 'Additional Parts';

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
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more queued',
      one: '1 more queued',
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
  String get goToAlbumOrArtist => 'Go to Album or Artist';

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
    return 'Deletion operation failed with the following error: $error';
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
  String get noOtherAudioTracks => 'No other audio tracks';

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
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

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
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'Середній';

  @override
  String get downloadQualityLow => 'Low';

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
  String get downloadScopeTitle => 'What to download';

  @override
  String get downloadAllEpisodes => 'All episodes';

  @override
  String get downloadUnwatchedEpisodes => 'All unwatched episodes';

  @override
  String get downloadAllMovies => 'All movies';

  @override
  String get downloadUnwatchedMovies => 'All unwatched movies';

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
    return '~$size total';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received of $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size total';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count unknown';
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
  String get starring => 'STARRING';

  @override
  String get directors => 'РЕЖИСЕРИ';

  @override
  String get writer => 'СЦЕНАРИСТ';

  @override
  String get writers => 'СЦЕНАРИСТИ';

  @override
  String get episodeDirector => 'Episode Director';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Episode Director)';
  }

  @override
  String get episodeWriter => 'Episode Writer';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Episode Writer)';
  }

  @override
  String get guestStar => 'Guest Star';

  @override
  String guestStarWithRole(String role) {
    return '$role (Guest Star)';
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
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Перемішати всю музику';

  @override
  String get carSignInPrompt => 'Увійдіть у Moonfin на телефоні';

  @override
  String get carServerUnreachable => 'Не вдається зв\'язатися з вашим сервером';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count завантажень';
  }

  @override
  String get perfectMatch => 'Ідеальний матч';

  @override
  String get aiTranslated => 'AI Translated';

  @override
  String get machineTranslated => 'Machine Translated';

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
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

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
    return '$kbps kbps';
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
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'Інформація про відтворення';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get showPlaybackStats => 'Show Playback Stats';

  @override
  String get hidePlaybackStats => 'Hide Playback Stats';

  @override
  String get playbackStatsNetworkActivity => 'Network Activity';

  @override
  String get playbackStatsBufferHealth => 'Buffer Health';

  @override
  String get playbackStatsBufferMemory => 'Buffer Memory';

  @override
  String get playbackStatsRebuffers => 'Rebuffers';

  @override
  String get keyboardShortcutsTitle => 'Keyboard shortcuts';

  @override
  String get keyboardShortcutsSubtitle =>
      'Keys for the app, video player and reader';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Press ? or F1 while a video plays to see this list without leaving the player.';

  @override
  String get keyboardShortcutsSectionApp => 'Everywhere';

  @override
  String get keyboardShortcutsSectionAppScope => 'On any screen';

  @override
  String get keyboardShortcutsSectionPlayer => 'Video player';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'While a video is open, playing or paused';

  @override
  String get keyboardShortcutsSectionReader => 'Book and comic reader';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'While reading a book or comic';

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
  String get keyNameDelete => 'Видалити';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Головна';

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
  String get shortcutMoveFocus => 'Move between items';

  @override
  String get shortcutActivate => 'Open the selected item';

  @override
  String get shortcutGoBack => 'Go back';

  @override
  String get shortcutToggleFullscreen => 'Fullscreen on or off';

  @override
  String get shortcutQuit => 'Quit Moonfin';

  @override
  String get shortcutPlayPause => 'Play or pause';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Show controls, or play/pause if shown';

  @override
  String get shortcutSeekBack => 'Seek back (hold for bigger jumps)';

  @override
  String get shortcutSeekForward => 'Seek forward (hold for bigger jumps)';

  @override
  String get shortcutVolumeUp => 'Volume up';

  @override
  String get shortcutVolumeDown => 'Volume down';

  @override
  String get shortcutMute => 'Mute or unmute';

  @override
  String get shortcutToggleSubtitles => 'Subtitles on or off';

  @override
  String get shortcutSlower => 'Slow down';

  @override
  String get shortcutFaster => 'Speed up';

  @override
  String get shortcutPlaybackInfo => 'Show playback information';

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
  String get shortcutStopPlayback => 'Stop playback';

  @override
  String get shortcutNextItem => 'Next item';

  @override
  String get shortcutPreviousItem => 'Previous item';

  @override
  String get shortcutSkipSegment => 'Skip intro or credits when offered';

  @override
  String get shortcutShowShortcuts => 'Show this list';

  @override
  String get shortcutNextPage => 'Next page';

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
  String get videoRenderer => 'Video Renderer';

  @override
  String get videoRendererDescription =>
      'Native window gives the smoothest motion and sends HDR to the display untouched. Try another option if video misbehaves.';

  @override
  String get videoRendererNativeWindow => 'Native window (recommended)';

  @override
  String get videoRendererNativeHdrOnly => 'Native window for HDR only';

  @override
  String get videoRendererInApp => 'In-app (legacy)';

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
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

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
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'НАЖИВО';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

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
    return 'Next series recording: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Series recording is scheduled, but the guide has no upcoming episodes';

  @override
  String get seriesRecordingSkipsShowing =>
      'The series recording will skip this showing';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Which episodes should be recorded?';

  @override
  String get seriesRecordingAllEpisodes => 'Усі епізоди';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Every showing, including repeats';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Episodes Not Already Recorded';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Skips episodes already in your library and records each episode once';

  @override
  String get seriesRecordingNewEpisodesOnly => 'New Episodes Only';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'First airings only, no repeats';

  @override
  String get seriesRecordingSettings => 'Series Settings';

  @override
  String get seriesRecordingUpdated => 'Series recording updated';

  @override
  String get failedToUpdateSeriesRecording =>
      'Unable to update series recording';

  @override
  String get recordCurrentEpisode => 'Record This Episode';

  @override
  String get recordCurrentProgram => 'Record This Program';

  @override
  String get cancelCurrentRecording => 'Cancel This Recording';

  @override
  String get cancelRecordingAction => 'Скасувати запис';

  @override
  String get programSetToRecord => 'Програму поставлено на запис';

  @override
  String get recordingCancelled => 'Запис скасовано';

  @override
  String get unableToCreateRecording => 'Не вдалося створити запис';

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
  String get watch => 'Дивитися';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'Закрити';

  @override
  String failedToPlayChannel(String name) {
    return 'Не вдалося відтворити $name';
  }

  @override
  String get playbackStreamLost =>
      'Playback stopped and could not be recovered.';

  @override
  String get playbackVideoUnsupported =>
      'This device can\'t play this video\'s format. Try an external player.';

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
    return 'Still searching $sources';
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
    return 'S$season:E$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Епізод $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episode $first-$last';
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
  String get activeDownloads => 'Active Downloads';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used of $limit';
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
    return 'Delete $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count episodes',
      one: 'Delete 1 episode',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Open show';

  @override
  String get savedMediaPlayNextUnwatched => 'Play next unwatched';

  @override
  String get savedMediaRead => 'Прочитайте';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'Ім\'я';

  @override
  String get sortByDateAdded => 'Date added';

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
  String get settingsSearchHint => 'Search settings';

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
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'Переглянуті індикатори';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'Завжди';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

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
  String get loadingAnimation => 'Loading Animation';

  @override
  String get loadingAnimationDescription =>
      'Customize the loading animations used throughout Moonfin';

  @override
  String get loadingAnimationConfiguration => 'Loading Animation Configuration';

  @override
  String get loadingAnimationImage => 'Image';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin Logo';

  @override
  String get loadingAnimationImageSpinner => 'Spinner';

  @override
  String get loadingAnimationImageRunner => 'Runner';

  @override
  String get loadingAnimationImageMoonPhases => 'Moon Phases';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin Phases';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin Phases';

  @override
  String get loadingAnimationSize => 'Animation Size';

  @override
  String get loadingAnimationSizeThumbnail => 'Мініатюра';

  @override
  String get loadingAnimationSizeSmall => 'Маленький';

  @override
  String get loadingAnimationSizeMedium => 'Середній';

  @override
  String get loadingAnimationSizeLarge => 'великий';

  @override
  String get loadingAnimationPosition => 'Animation Position';

  @override
  String get loadingAnimationPositionTopLeft => 'Top-Left';

  @override
  String get loadingAnimationPositionTopCenter => 'Top-Center';

  @override
  String get loadingAnimationPositionTopRight => 'Top-Right';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Middle-Left';

  @override
  String get loadingAnimationPositionMiddle => 'Middle';

  @override
  String get loadingAnimationPositionMiddleRight => 'Middle-Right';

  @override
  String get loadingAnimationPositionBottomLeft => 'Bottom-Left';

  @override
  String get loadingAnimationPositionBottomCenter => 'Bottom-Center';

  @override
  String get loadingAnimationPositionBottomRight => 'Bottom-Right';

  @override
  String get loadingAnimationPositionBouncing => 'Рухомий';

  @override
  String get loadingAnimationSpeed => 'Animation Speed';

  @override
  String get loadingAnimationSpeedSlow => 'Slow';

  @override
  String get loadingAnimationSpeedModerate => 'Moderate';

  @override
  String get loadingAnimationSpeedFast => 'Fast';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Show Text';

  @override
  String get loadingAnimationPreview => 'Preview';

  @override
  String get snow => 'сніг';

  @override
  String get fireworks => 'Феєрверк';

  @override
  String get confetti => 'Конфетті';

  @override
  String get fallingLeaves => 'Падаюче листя';

  @override
  String get seasonalChristmas => 'Christmas';

  @override
  String get seasonalPetals => 'Spring Petals';

  @override
  String get seasonalFireflies => 'Fireflies';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Density';

  @override
  String get seasonalDensityLight => 'Light';

  @override
  String get seasonalDensityNormal => 'нормальний';

  @override
  String get seasonalDensityHeavy => 'Heavy';

  @override
  String get seasonalFollower => 'Focus Follower';

  @override
  String get seasonalFollowerDescription =>
      'A holiday piece, like Halloween\'s planchette, follows what you select on Home';

  @override
  String get seasonalFollowerPointerDescription =>
      'A holiday piece, like Halloween\'s planchette, replaces the mouse pointer on Home';

  @override
  String get seasonalRow => 'Seasonal Row';

  @override
  String get seasonalRowDescription =>
      'Show a row of holiday movies from your library, with Seerr suggestions when available.';

  @override
  String get seasonalRowSubtitle => 'Seasonal';

  @override
  String get seasonalRowCountry => 'Країна';

  @override
  String get seasonalRowCountryAuto => 'Автоматично';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'інше';

  @override
  String get seasonalRowHolidays => 'Holidays';

  @override
  String get seasonalRowHolidaysHint => 'Untick a holiday to hide its row.';

  @override
  String get seasonalRowAllYear => 'Show All Year';

  @override
  String get seasonalRowAllYearDescription =>
      'Show a holiday row outside the holiday dates too, a different ticked holiday each day.';

  @override
  String get holidayNewYear => 'New Year\'s';

  @override
  String get holidayValentines => 'Valentine\'s Day';

  @override
  String get holidayEaster => 'Easter';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Thanksgiving';

  @override
  String get holidayChristmas => 'Christmas Movies';

  @override
  String get holidayLunarNewYear => 'Lunar New Year';

  @override
  String get holidayDiwali => 'Diwali';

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
  String get detailsBackgroundOpacity => 'Background Opacity';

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
  String get cropBlackBars => 'Crop Black Bars';

  @override
  String get settingsCropBlackBarsDescription =>
      'Detect encoded letterbox bars after playback starts, crop them, then fill the screen. Recrop from the player zoom button.';

  @override
  String get cropBlackBarsRecropInterval => 'Recrop Interval';

  @override
  String get cropBlackBarsOnce => 'Once at start';

  @override
  String get cropBlackBarsEverySecond => 'Every second';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Follow aspect ratio changes during playback.';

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
  String get stretch => 'Розтягнути';

  @override
  String get refreshRateSwitching => 'Перемикання частоти оновлення';

  @override
  String get disabled => 'Вимкнено';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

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
  String get trickplayDisplayStyleSingle => 'Single Thumbnail';

  @override
  String get trickplayDisplayStyleStrip => 'Filmstrip';

  @override
  String get trickplayModeFull => 'Full Screen';

  @override
  String get trickplaySettingsPreviewHint =>
      'Drag the slider to preview scrubbing';

  @override
  String get trickplayPreviewScale => 'Preview Size';

  @override
  String get trickplayVerticalOffset => 'Distance From Seekbar';

  @override
  String get trickplayFollowScrubPosition => 'Follow Scrub Position';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Preview slides along the seekbar as you scrub, instead of staying centered';

  @override
  String get trickplayPauseWhileScrubbing => 'Pause While Scrubbing';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Playback pauses while you seek and resumes when you press play. Turn this off to keep playing and jump straight to the new spot';

  @override
  String get showDescriptionOnPause => 'Показати опис на паузі';

  @override
  String get dimVideoShowOverview =>
      'Зменшити відео та показати оглядовий текст під час паузи';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'Кнопка блокування OSD';

  @override
  String get osdLockButtonDescription =>
      'Показати кнопку блокування, яка блокує сенсорне введення, поки не буде натиснуто довго';

  @override
  String get playerSwipeGestures => 'Volume and Brightness Swipes';

  @override
  String get playerSwipeGesturesDescription =>
      'Slide up or down on the player to change brightness on the left and volume on the right';

  @override
  String get playerSwipeSeek => 'Swipe to Seek';

  @override
  String get playerSwipeSeekDescription =>
      'Slide left or right on the player to go back or ahead while the controls are hidden';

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
  String get osdButtons => 'Player Buttons';

  @override
  String get osdButtonsDescription => 'Choose which buttons the player shows';

  @override
  String get osdButtonsSectionDescription =>
      'Playback controls are always shown. Everything below is up to you, and each kind of device keeps its own list.';

  @override
  String get detailButtons => 'Action Buttons';

  @override
  String get detailButtonsDescription =>
      'Choose which buttons the details screen shows';

  @override
  String get detailButtonsSectionDescription =>
      'Play is always first and the locked buttons are always shown. Everything else is up to you, and each kind of device keeps its own list.';

  @override
  String get actionButtonsOnScreen => 'Action Buttons on Screen';

  @override
  String get actionButtonsOnScreenDescription =>
      'Customize how many action buttons appear before folding into the More Actions menu.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage shows at most 5 buttons, Quick Look 6, and Frost 5 or 6 depending on the screen. The rest are under More.';

  @override
  String get actionButtonsOnScreenAuto => 'Auto (Theme Default)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (Play only)';

  @override
  String get actionButtonsOnScreenAll => 'All (Horizontal Scroll)';

  @override
  String get detailMetadata => 'Metadata Row';

  @override
  String get detailMetadataDescription =>
      'Choose and reorder what metadata the details screen shows';

  @override
  String get detailMetadataSectionDescription =>
      'Turn metadata items on or off, and arrange the order they appear on the details screen. Each kind of device keeps its own list.';

  @override
  String get detailMetadataYear => 'Release Year';

  @override
  String get detailMetadataParentalRating => 'Parental Rating';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Runtime & Seasons';

  @override
  String get detailMetadataStatus => 'Статус серії';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'Жанри';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr Availability';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Shows request and media availability status from Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Upcoming Episodes';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Uses Sonarr and TMDB to show upcoming release dates';

  @override
  String get detailSections => 'Sections';

  @override
  String get detailSectionsDescription =>
      'Choose which parts of the Details screen to show';

  @override
  String get detailSectionsScreenDescription =>
      'Only the sections the current Details screen style can show are listed. Hiding one hides it in every style that has it.';

  @override
  String get detailSectionGroupHeader => 'Header';

  @override
  String get detailSectionGroupSections => 'Sections';

  @override
  String get detailSectionGroupPerson => 'Person pages';

  @override
  String get detailSectionGroupCollection => 'Collection pages';

  @override
  String get detailSectionGroupOther => 'інше';

  @override
  String get detailSectionLogo => 'логотип';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'Слоган';

  @override
  String get detailSectionPoster => 'Плакат';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'Далі';

  @override
  String get detailSectionLyrics => 'Текст';

  @override
  String get detailSectionCast => 'Транслювати';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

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
      'Also similar albums and artists';

  @override
  String get detailSectionMoreEpisodes => 'More episodes';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'On episode pages';

  @override
  String get detailSectionMediaInfo => 'Media info';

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
  String get detailSectionSeerrRecommendations => 'Рекомендації';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Фільмографія';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'біографія';

  @override
  String get detailSectionBirthplace => 'Birthplace';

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
    return 'Next: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Сьогодні';

  @override
  String get upcomingEpisodeTomorrow => 'Tomorrow';

  @override
  String get radarrCalendarRow => 'Upcoming Movies (Radarr)';

  @override
  String get sonarrCalendarRow => 'Upcoming TV Shows (Sonarr)';

  @override
  String get mergedCalendarRow => 'Upcoming Releases';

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
      other: 'In $days days',
      one: 'Tomorrow',
      zero: 'Today',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Cinema';

  @override
  String get calendarReleaseDigital => 'Digital';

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
  String get calendarShowReleaseDate => 'Show Release Date on Home Screen';

  @override
  String get radarrCalendarHideDownloaded =>
      'Hide Movies Already on the Server';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Display Episode Information';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Hide Episodes Already on the Server';

  @override
  String get mergeRadarrSonarrCalendars => 'Merge Sonarr and Radarr Calendars';

  @override
  String get moveUp => 'Рух вгору';

  @override
  String get moveDown => 'Рух вниз';

  @override
  String get buttonOrderHint =>
      'Use the arrows to change the order. On a remote, left and right move the highlighted button. Switching one off drops it below the rest.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Only shows while you\'re in a watch party';

  @override
  String get orientationLock => 'Orientation Lock';

  @override
  String get fullscreen => 'Fullscreen';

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
      'Pick the track the file marks as default before matching languages.';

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
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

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
      'Auto (match detected device support)';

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
      'Bitstream E-AC-3, including Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Bitstream DTS-HD, including DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitstream TrueHD, including Dolby Atmos.';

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
  String get defaultToNoSubtitles => 'За замовчуванням субтитрів немає';

  @override
  String get turnOffSubtitlesByDefault => 'Вимкніть субтитри за замовчуванням';

  @override
  String get subtitleSize => 'Розмір субтитрів';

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
    return 'Decrease $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Increase $setting';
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
  String get semiTransparentWhite => 'Semi-transparent White';

  @override
  String get lightGray => 'Light Gray';

  @override
  String get darkGray => 'Dark Gray';

  @override
  String get blue => 'Blue';

  @override
  String get magenta => 'Magenta';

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
    return 'Reset $profile?';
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
    return 'Reset $profile profile to defaults.';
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
    return 'Failed to reset $profile profile.';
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
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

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
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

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
      'Transcoding: Time Remaining Unavailable';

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
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton =>
      'Показати бібліотеки на панелі інструментів';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'Завжди показувати підписи в навігації';

  @override
  String get showSeerrButton => 'Показувати кнопку Seerr';

  @override
  String get navbarOpacity => 'Непрозорість навігаційної панелі';

  @override
  String get navbarColor => 'Колір панелі навігації';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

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
  String get mergeLibrariesByType => 'Merge Movie and TV Show Libraries';

  @override
  String get mergeLibrariesByTypeDescription =>
      'With multi-server libraries on, show one Movies library and one TV Shows library for all servers. A title several servers hold is listed once.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'On $count servers',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Not changed on $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Recently Added and Released';

  @override
  String get hideWatchedInRecentRows => 'Hide Watched';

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
  String get libraryStyle => 'Video Library Style';

  @override
  String get libraryStyleDescription =>
      'Classic is the original header with icon buttons. Modern puts search and labeled sort, group and filter buttons in one bar. Docked moves the controls and the letters into a side panel.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Classic is the original header with icon buttons. Modern adds labeled sort, group and filter chips under the search. Docked keeps the controls in a bar at the bottom of the screen.';

  @override
  String get libraryStyleClassic => 'Класичний';

  @override
  String get libraryStyleModern => 'Сучасний';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'Класичний';

  @override
  String get bookLibraryStyleReadingRoom => 'Reading Room';

  @override
  String get bookLibraryStyleBookstore => 'Bookstore';

  @override
  String get musicLibraryStyle => 'Music Library Style';

  @override
  String get musicLibraryStyleDescription =>
      'Classic is the original rows under a Jump Back In card. Quick Access starts with a grid of your recent albums and playlists. Immersive leads with the album you\'re listening to.';

  @override
  String get musicLibraryStyleClassic => 'Класичний';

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
      other: '$count series',
      one: '1 series',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count in progress';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Browse all $count titles',
      one: 'Browse 1 title',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Search books';

  @override
  String get libraryShowLabel => 'Show';

  @override
  String get libraryAToZ => 'A to Z';

  @override
  String get libraryJumpToLetter => 'Jump to letter';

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
  String get peekHomeRows => 'Peek Home Rows';

  @override
  String get peekHomeRowsDescription =>
      'Show the top half of the first row along the bottom of the media bar';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'МакД';

  @override
  String get mediaBarModeOff => 'Вимкнено';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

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
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get mediaBarSortOrder => 'Sort Order';

  @override
  String get mediaBarSortOrderDescription =>
      'Order in which selected media bar slides are displayed';

  @override
  String get mediaBarSortDefault => 'Source Default';

  @override
  String get mediaBarSortRandom => 'Random';

  @override
  String get mediaBarSortDateAddedNewest => 'Дата додавання (спочатку нові)';

  @override
  String get mediaBarSortDateAddedOldest => 'Дата додавання (спочатку старі)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Release Date (Newest First)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Release Date (Oldest First)';

  @override
  String get mediaBarNewReleaseBanner => 'New Release Banner';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'How long after an episode airs it still counts as new.';

  @override
  String get mediaBarNewSeries => 'New Series';

  @override
  String get mediaBarNewSeason => 'New Season';

  @override
  String get mediaBarNewEpisode => 'New Episode';

  @override
  String get mediaBarNewEpisodes => 'New Episodes';

  @override
  String get mediaBarNewMovie => 'New Movie';

  @override
  String get mediaBarNewReleasesSection => 'New Releases';

  @override
  String get mediaBarSourceNewReleasesAll => 'New Releases';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Flag new series, seasons, episodes and movies.';

  @override
  String get mediaBarNewReleaseKinds => 'Labels';

  @override
  String get mediaBarNewEpisodeDays => 'New Episode Window';

  @override
  String get mediaBarNewMovieDays => 'New Movie Window';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'How long a movie stays new after it comes out. Theatrical movies often reach servers a while after their release, so give it longer than for episodes.';

  @override
  String get mediaBarNewMovieDetail => 'Show Tagline';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Under New Movie, show the movie\'s tagline. With none, the label stays on its own.';

  @override
  String get mediaBarFollowedFirst => 'Followed Series First';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Series you\'ve started or marked as favorite come first.';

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
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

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
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'Останні ЗМІ';

  @override
  String get recentlyReleased => 'Нещодавно випущений';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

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
  String get favoriteChannels => 'Favorite Channels';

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
  String get continueWatchingDefaultAction => 'Default Action';

  @override
  String get continueWatchingDefaultActionDescription =>
      'What selecting a Continue Watching or Next Up item does';

  @override
  String get goToDetailsScreen => 'Go to Details';

  @override
  String get playImmediately => 'Play immediately';

  @override
  String get nextUpMaxDays => 'Max days in Next Up';

  @override
  String get nextUpMaxDaysDescription =>
      'How long a show stays in Next Up after you last watched it';

  @override
  String daysValue(int days) {
    return '$days days';
  }

  @override
  String get fullScreenRows => 'Розгорнуті рядки головної';

  @override
  String get fullScreenRowsDescription =>
      'Обмежити головну до 1 рядка на екран';

  @override
  String get homeRowsPadding => 'Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get homeRowsPaddingClassic => 'Classic Row Padding';

  @override
  String get homeRowsPaddingModern => 'Modern Row Padding';

  @override
  String get homeRowsGenresAndStudios => 'Genres and Studios';

  @override
  String get homeRowsExternalLists => 'Зовнішні списки';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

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
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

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
  String get screensaverDuringAudio => 'Show During Music and Audiobooks';

  @override
  String get screensaverDuringAudioDescription =>
      'Let the screensaver start while audio plays, so cover art doesn\'t sit on screen for hours.';

  @override
  String get sleepAfterIdle => 'Let TV Sleep After';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Close Moonfin after this long without a button press so your TV\'s own screensaver and sleep timer can take over. Anything paused is stopped first, so it keeps its resume point.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'After this long without a button press, hand the screen back to your Apple TV\'s own screensaver and sleep setting. Moonfin stays open, so you pick up right where you left off.';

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
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'Задник';

  @override
  String get screensaverBackdropBlack => 'чорний';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'Неоновий пульс';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Additional Component';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin Logo';

  @override
  String get screensaverComponentRunner => 'Runner';

  @override
  String get screensaverComponentMovement => 'Component Movement';

  @override
  String get screensaverComponentPosition => 'Component Position';

  @override
  String get screensaverComponentSize => 'Component Size';

  @override
  String get screensaverSourceLibrariesDefault => 'All (Default)';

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
  String get mdblistWatchingNow => 'Watching on MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count watching';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users watching now · $movies movies · $shows shows';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users watched today · $movies movies · $shows shows';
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
  String get moonbaseAddress => 'Moonbase Address';

  @override
  String get pluginConnected => 'Connected';

  @override
  String pluginConnectedVersion(String version) {
    return 'Connected, version $version';
  }

  @override
  String get pluginSyncOn => 'Sync on';

  @override
  String get pluginSyncOff => 'Sync off';

  @override
  String get syncProfileDescription =>
      'This device syncs with the profile you pick until you pick another.';

  @override
  String get profileAppliesEverywhere => 'Applies everywhere';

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
    return 'Reset $profile Profile';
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
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Рядки відкриттів Seerr';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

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
  String get seerrBadgeStyleBadge => 'Badge';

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
  String get seerrNotifyNewMediaTitle => 'New Media Added';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Anything new added to the server library';

  @override
  String get seerrTestNotification => 'Send Test Notification';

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
      other: '$countString devices',
      one: '1 device',
    );
    return 'Dispatched to $_temp0.';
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
  String get notificationsTitle => 'Сповіщення';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'Медіатека';

  @override
  String get notificationsNewEpisodes => 'New Episodes';

  @override
  String get notificationsNewEpisodesDescription =>
      'Movies always notify. Shows you watch are ones you favorited or have started.';

  @override
  String get notificationsNewEpisodesAll => 'All shows';

  @override
  String get notificationsNewEpisodesWatching => 'Only shows I watch';

  @override
  String get notificationsRecordings => 'Записи';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'інше';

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
  String get notificationHistory => 'Notification History';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString unread',
      one: '1 unread',
      zero: 'Nothing unread',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'No notifications yet';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString devices',
      one: '1 device',
    );
    return 'Sent to $_temp0.';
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
      other: '$countString devices are no longer registered and were removed.',
      one: '1 device is no longer registered and was removed.',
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
      other: '$countString devices couldn\'t be reached.',
      one: '1 device couldn\'t be reached.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'In-app notification sent. No devices are registered for push.';

  @override
  String get notificationChannelGeneral => 'Загальні';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'Проблеми';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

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
    return 'Downloading · $done / $total';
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
  String get seerrNotAvailableYet => 'Not available yet';

  @override
  String seerrAvailableOn(String date) {
    return 'Available $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Next episode $date';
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
    return '$count елементів';
  }

  @override
  String get seerrSettings => 'Налаштування Seerr';

  @override
  String get requestMore => 'Запит більше';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'запит';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Скасувати запит';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Грайте в Moonfin';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return 'Запит від $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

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
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Надіслати запит';

  @override
  String get allSeasons => 'Всі сезони';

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
  String get issueTypeMetadata => 'Details or artwork';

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
  String get issueReported => 'Issue reported';

  @override
  String get issueStatusDismissed => 'Dismissed';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reports',
      one: '1 report',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Reported by $name and $count more';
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
      'Shown to every user on their home screen';

  @override
  String get adminGeneralSectionMaintenance => 'Maintenance mode';

  @override
  String get adminGeneralMaintenanceMode =>
      'Put the server into maintenance mode';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Users only see the maintenance message.';

  @override
  String get adminGeneralMaintenanceMessage => 'Maintenance message';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Leave it blank for a general message in each user\'s language.';

  @override
  String get adminGeneralSectionUpdates => 'Automatic updates';

  @override
  String get adminGeneralAutoUpdate => 'Update the server automatically';

  @override
  String get adminGeneralAutoRestart =>
      'Restart automatically to apply updates';

  @override
  String get adminGeneralAutoRestartHelp =>
      'The server only restarts while no users are active.';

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
    return 'Restore $name? It replaces this server\'s libraries, settings, users and passwords, and the server shuts down when it\'s done. You may need to start it again yourself.';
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
      'Limits how many videos this user can play at once.';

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
      'Allow sharing playlists with other users';

  @override
  String get adminAllowPreferenceAccess =>
      'Allow changing their own password and profile image';

  @override
  String get adminTagMode => 'Tag mode';

  @override
  String get adminEmbyConnect => 'Emby Підключитися';

  @override
  String get adminEmbyConnectUser => 'Emby Connect username or email';

  @override
  String get adminEmbyConnectHelp =>
      'Lets this user sign in from any Emby app without knowing the server address.';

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
      'No Emby Connect account has that username or email.';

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
  String get adminTranscodingHwaAdvanced => 'Просунутий';

  @override
  String get adminTranscodingHwaHelp =>
      'Advanced lets you pick and order the hardware codecs.';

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
      'Allow font extraction on the fly';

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
      'A domain or dynamic DNS name for remote connections, without the protocol or port. A custom certificate needs it.';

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
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Database';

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
  String get adminDatabaseVacuum => 'Vacuum the database on the next startup';

  @override
  String get adminDatabaseVacuumHelp =>
      'Rebuilds the database file so it takes up the least space, which can help performance. The server can\'t be used while it runs and shows no progress, so don\'t force it closed. It turns itself back off after that startup.';

  @override
  String get adminDrawerCinemaIntros => 'Cinema Intros';

  @override
  String get adminPageDescCinemaIntros => 'Trailers and intros before playback';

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
  String get adminCinemaIntrosCustom => 'Custom intros';

  @override
  String get adminCinemaIntrosCustomPath => 'Custom intros folder';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'A folder of videos. One is picked at random and plays after the trailers.';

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
  String get adminDlnaDefaultUser => 'Default user';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Whose libraries connected devices see. A device profile can override it.';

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
      'Leave it blank to use the default folder. A custom folder also has to be added as a library.';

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
  String get adminPremiereNewKey => 'New key';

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
    return '$name Id';
  }

  @override
  String get adminExternalIdTypePerson => 'Person';

  @override
  String get adminExternalIdTypeArtist => 'Artist';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Album Artist';

  @override
  String get adminExternalIdTypeOtherArtist => 'Other Artist';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Release Group';

  @override
  String get adminExternalIdTypeBook => 'Книга';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Hardware acceleration can be unstable on some systems. Keep the operating system and video drivers up to date, and set this back to None if video stops playing.';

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
  String get adminImageTypeMenu => 'Меню';

  @override
  String get adminActivityMediaDetails => 'Media details';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'e.g. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Original language';

  @override
  String get adminMetadataFieldDateAdded => 'Date added';

  @override
  String get adminMetadataFieldArtists => 'Виконавці';

  @override
  String get adminMetadataFieldAlbumArtists => 'Album artists';

  @override
  String get adminMetadataFieldAlbum => 'Альбом';

  @override
  String get adminMetadataFieldSeriesName => 'Series name';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Episode number';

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
  String get adminMetadataFieldAirsBeforeEpisode => 'Airs before episode';

  @override
  String get adminMetadataNamesHelp =>
      'Separate several names with a semicolon.';

  @override
  String get adminMetadataSectionRatings => 'Рейтинги';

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
      'Disabling the library hides it from all user views.';

  @override
  String get adminLibSaveLyricsWithMedia => 'Save lyrics into media folders';

  @override
  String get adminLibUseCustomTagDelimiters => 'Use custom tag delimiter';

  @override
  String get adminLibCustomTagDelimiters => 'Custom tag delimiter';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Characters to treat as delimiters that separate tags.';

  @override
  String get adminLibDelimiterWhitelist => 'Delimiter whitelist';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Items to leave out of tag splitting, one per line.';

  @override
  String get adminLibDownloadLanguages => 'Download languages';

  @override
  String get adminLibraryFolderRequired =>
      'Add at least one folder to this library.';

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
    return '$shown of $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tuners and guide';

  @override
  String get adminLiveTvTabRecordings => 'Записи';

  @override
  String get adminLiveTvAddTuner => 'Add tuner device';

  @override
  String get adminLiveTvEditTuner => 'Edit tuner device';

  @override
  String get adminLiveTvTunerType => 'Tuner type';

  @override
  String get adminLiveTvDetectDevices => 'Detect my devices';

  @override
  String get adminLiveTvNoNewDevices => 'No new devices found';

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
  String get adminLiveTvAddProvider => 'Add provider';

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
      'Select a lineup. If none are listed, check your username, password and postal code.';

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
    return 'Last activity $time';
  }

  @override
  String get adminCurrentPassword => 'Current password';

  @override
  String get adminChannelAccess => 'Channel access';

  @override
  String get adminDeviceAccess => 'Device access';

  @override
  String get adminDeleteFromAllLibraries => 'All libraries';

  @override
  String get adminUserDisabledBanner =>
      'This user is disabled. Turn off Disabled under Permissions to let them sign in again.';

  @override
  String get adminNewPasswordEmpty => 'New password cannot be empty';

  @override
  String get adminScheduleStartBeforeEnd =>
      'The start time must be before the end time';

  @override
  String get adminDashboardAlerts => 'Alerts';

  @override
  String get adminSessionGoHome => 'Go to home screen';

  @override
  String get adminPlayMethodRemux => 'Remuxing';

  @override
  String get adminPlayMethodDirectStream => 'Direct streaming';

  @override
  String get adminPlayMethodDirectPlay => 'Direct playing';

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
  String get adminLogLevelNone => 'Немає';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Не вдалося';

  @override
  String get adminTaskResultCancelled => 'Cancelled';

  @override
  String get adminTaskResultAborted => 'Aborted by server shutdown';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '${seconds}s';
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
    return '$minutes minutes';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours hours';
  }

  @override
  String get adminTimeLimitHours => 'Time limit (hours)';

  @override
  String get adminTranscodingDecodingFor => 'Enable hardware decoding for';

  @override
  String get adminTranscodingThreadCountHelp =>
      'The most threads a transcode can use. Fewer threads lower CPU use but may be too slow for smooth playback.';

  @override
  String get adminTranscodingThreadMax => 'Max';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg path';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'The FFmpeg the server runs. It is set on the server, not here.';

  @override
  String get adminTranscodingAudioSeek => 'Audio seek strategy';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'How the server handles audio when you seek in an HLS stream.';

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
      'Custom images should be in a 16x9 aspect ratio at a minimum size of 1920x1080.';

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
  String get adminNetworkingCustomCertPath => 'Custom SSL certificate path';

  @override
  String get adminNetworkingCertPathHelp =>
      'Path to a PKCS #12 file with a certificate and private key, for TLS on a custom domain.';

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
  String get adminRestoreInProgress => 'Restore in progress';

  @override
  String get adminRestoreWaitingForServer =>
      'Waiting for the server to come back.';

  @override
  String get adminRestoreSucceeded => 'Restore completed';

  @override
  String get adminLogWatch => 'Дивитися';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'Огляд';

  @override
  String get adminGroupLibrary => 'Медіатека';

  @override
  String get adminGroupPlayback => 'Відтворення';

  @override
  String get adminGroupPeople => 'люди';

  @override
  String get adminGroupSystem => 'System';

  @override
  String get adminAreasLabel => 'Admin areas';

  @override
  String get adminPagesLabel => 'Pages';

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
  String get adminPageDescDisplay => 'How libraries show to users';

  @override
  String get adminPageDescMetadata => 'Default language, country and images';

  @override
  String get adminPageDescNfo => 'Kodi NFO reading and saving';

  @override
  String get adminPageDescLiveTv => 'Tuners, guide data and recordings';

  @override
  String get adminPageDescTranscoding =>
      'Hardware acceleration, encoders, tone mapping';

  @override
  String get adminPageDescResume => 'When items count as started or played';

  @override
  String get adminPageDescStreaming => 'Remote bitrate limit';

  @override
  String get adminPageDescTrickplay => 'Seek preview thumbnails';

  @override
  String get adminPageDescUsers => 'Accounts, access and parental control';

  @override
  String get adminPageDescDevices => 'Signed in devices and their names';

  @override
  String get adminPageDescApiKeys => 'Keys for apps and scripts';

  @override
  String get adminPageDescSettings =>
      'Server name, language, paths, performance';

  @override
  String get adminPageDescBranding =>
      'Login message, custom CSS, splash screen';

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
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Слоган';

  @override
  String get adminMetadataFieldOverview => 'Огляд';

  @override
  String get adminMetadataFieldDisplayOrder => 'Display order';

  @override
  String get adminMetadataDisplayOrderAired => 'Aired';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Original air date';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolute';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digital';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Story arc';

  @override
  String get adminMetadataDisplayOrderProduction => 'Production';

  @override
  String get adminMetadataDisplayOrderTv => 'телевізор';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternate';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regional';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternate DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Date modified';

  @override
  String get adminMetadataDisplayOrderSortName => 'Sort name';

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
  String get adminMetadataField3DFormat => '3D format';

  @override
  String get adminMetadataPersonKindActor => 'Actor';

  @override
  String get adminMetadataPersonKindDirector => 'Director';

  @override
  String get adminMetadataPersonKindComposer => 'Composer';

  @override
  String get adminMetadataPersonKindWriter => 'Writer';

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
  String get adminMetadataPersonKindArtist => 'Artist';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Album artist';

  @override
  String get adminMetadataPersonKindAuthor => 'Автор';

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
  String get adminMetadataLockFieldName => 'Ім\'я';

  @override
  String get adminMetadataLockFieldOverview => 'Огляд';

  @override
  String get adminMetadataLockFieldGenres => 'Жанри';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'люди';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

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
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Жоден плагін не відповідає вашому пошуку';

  @override
  String get adminPluginsNoneInstalled => 'Плагіни не встановлено';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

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
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'Один';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'Перетасували';

  @override
  String get syncPlayShuffleModeSorted => 'Відсортовано';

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
      'Watch together with everyone who joins';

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
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Немає доступних груп';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'Приєднатися до групи SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Приєднання до групи SyncPlay може замінити вашу поточну чергу відтворення. Продовжити?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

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
  String get kidsShowsTitle => 'My Shows';

  @override
  String get kidsShowsSayIt => 'Say it';

  @override
  String get kidsShowsSpellIt => 'Spell it';

  @override
  String get kidsShowsEmpty => 'No shows here yet';

  @override
  String get kidsSpellPickLetter => 'Pick a letter';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Nothing called “$letters”';
  }

  @override
  String get kidsSpellTryAnother => 'Try another letter, or pick one of these';

  @override
  String get kidsMoviesTitle => 'My Movies';

  @override
  String get kidsMoviesEmpty => 'No movies here yet';

  @override
  String get kidsGamesTitle => 'My Games';

  @override
  String get kidsGamesEmpty => 'No games here yet';

  @override
  String kidsHomeGreeting(String name) {
    return 'Hi, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Ask $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Sends them a message to turn off Kids Mode';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first or $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Waiting for $names to answer';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title said yes';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title said not now';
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
    return 'Enter the Kids Mode PIN to switch to $name';
  }

  @override
  String get kidsPlayerWords => 'Words on screen';

  @override
  String get kidsPlayerAlmostDone => 'Almost done!';

  @override
  String get pinIncorrect => 'Неправильний PIN-код';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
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
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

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
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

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
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'Позначити як переглянуте';

  @override
  String get contextMenuMarkUnwatched => 'Позначити як непереглянуте';

  @override
  String get contextMenuAddToFavorites => 'Додати в обране';

  @override
  String get contextMenuRemoveFromFavorites => 'Видалити з вибраного';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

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
  String get contextMenuRemoveFromCollection => 'Remove from Collection';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Remove $item from $collection? The item stays in your library.';
  }

  @override
  String get removeFromCollectionFailed => 'Failed to remove from collection';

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
      'This device has no secure storage, so the certificate can\'t be saved. On Linux, install libsecret and try again.';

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
  String get clientCertAddButton => 'Add client certificate';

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
  String get clientCertAdd => 'Add certificate';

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
  String get settingsHomePage => 'Домашня сторінка';

  @override
  String get settingsTwentyFourHourClock => '24-годинний формат';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Використовуйте 24-годинний формат часу всюди, де відображається годинник';

  @override
  String get settingsDateFormat => 'Date Format';

  @override
  String get settingsDateFormatDescription =>
      'Choose between month-day, day-month, or locale default for calendar and release dates';

  @override
  String get dateFormatSystem => 'Locale Default';

  @override
  String get dateFormatMonthDay => 'Month / Day (Nov 10)';

  @override
  String get dateFormatDayMonth => 'Day / Month (10 Nov)';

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
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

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
  String get useNativeEmulator => 'Native Emulation';

  @override
  String get useNativeEmulatorSubtitle =>
      'Play games with native cores instead of the EmulatorJS web player';

  @override
  String get emulatorCores => 'Emulator Cores';

  @override
  String get emulatorCoresSubtitle => 'Download systems to play games natively';

  @override
  String get emulatorCoresDescription =>
      'Choose which systems to install. Cores are provided by the libretro project and let games run natively instead of in a browser view.';

  @override
  String get emulatorCoreDownloading => 'Завантаження';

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
  String get downloadedGames => 'Downloaded Games';

  @override
  String get downloadedGamesSubtitle => 'Free up space used by game files';

  @override
  String get downloadedGamesDescription =>
      'Games are copied to this device before they play. Remove the ones you have finished to free up space. Saves are kept on the server and are not deleted.';

  @override
  String get downloadedGamesEmpty =>
      'No games have been downloaded to this device yet.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count games, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Remove All';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Remove $title from this device? It will download again the next time you play it.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Remove all downloaded games from this device? They will download again the next time you play them.';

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
    return '$segment Segments';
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
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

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
  String get settingsHideControlsAfter => 'Hide Controls After';

  @override
  String get settingsHideControlsAfterDescription =>
      'How long the player controls stay on screen after your last button press, tap or mouse move.';

  @override
  String get settingsHdrControlsDimming => 'Dim Controls in HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'White looks far brighter next to HDR video, so the player controls dim by this much while it plays.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 на зовнішній декодер';

  @override
  String get settingsCinemaMode => 'Режим кіно';

  @override
  String get settingsCinemaModeSubtitle =>
      'Відтворюйте трейлери/попередні ролики перед головною функцією';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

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
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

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
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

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
      'Couldn\'t download this theme. Check your connection and try again.';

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
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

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
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'Тримайте';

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
  String get themeLayoutMediaBar => 'Media Bar Layout';

  @override
  String get themeScreenLayouts => 'Use the Theme\'s Layout';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName lays out the media bar its own way, in place of the mode above';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName lays out this page its own way, in place of the style above';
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
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'Домашні ряди';

  @override
  String get rowsType => 'Тип рядків';

  @override
  String get rowsTypeDescription =>
      'Classic зберігає тип зображення та накладення інформації для кожного рядка. У Modern використовуються рядки з портретом на фон.';

  @override
  String get modernCardsOnMyMediaRow => 'Modern cards on My Media row';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Display customizable posters that expand on focus. Disable to always show landscape thumbnail.';

  @override
  String get homeRowsAllRows => 'All rows';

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
  String get homeRowOptions => 'Параметри';

  @override
  String get homeRowShowOnHome => 'Show on Home';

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
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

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
      'Sort Favorites rows in ascending or descending order.';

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
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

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
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Елементи рядка жанрів';

  @override
  String get genresRowItemsDescription =>
      'Показувати фільми, серіали або обидва в рядках жанрів.';

  @override
  String get displayStudiosRows => 'Display Studio Row';

  @override
  String get displayStudiosRowsSubtitle => 'Show Studio row in Home Sections.';

  @override
  String get sinceYouWatched => 'Since You Watched';

  @override
  String get sinceYouWatchedRowTitle => 'Since you watched';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Since you watched \"$title\"';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Since You Watched Row $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Display Since You Watched Rows';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Show and customize Since You Watched rows in Home Sections.';

  @override
  String get sinceYouWatchedSource => 'Recommendation Source';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Choose recommendation source (Moonfin Recommends custom local algorithm, Server Recommends from your media server, or TMDb\'s similarity metrics. Note: Online recommendations require Seerr integration).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin рекомендує';

  @override
  String get sinceYouWatchedSourceServer => 'Server Recommends';

  @override
  String get sinceYouWatchedSourceOnline => 'Схожість TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Source Type';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Choose type of items to recommend';

  @override
  String get sinceYouWatchedSourceItem => 'Source Item';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Choose which source item to base recommendations on';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Recently Watched';

  @override
  String get sinceYouWatchedNumRows => 'Number of Rows to Add';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Choose how many Since You Watched rows to display (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Include Previously Watched';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Include watched items in recommendations';

  @override
  String get studiosRowSorting => 'Studio Row Sorting';

  @override
  String get studiosRowSortingDescription =>
      'Studio row by name, recently added, and more.';

  @override
  String get studiosRowSortOrderDescription =>
      'Choose Ascending or Descending sort order.';

  @override
  String get selectStudiosToInclude => 'Select Studios to Include';

  @override
  String get selectStudiosToIncludeDescription =>
      'Select which studios should be included on the home row.';

  @override
  String get selectAllStudios => 'Виберіть усі';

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
  String get filtersHeader => 'Фільтри';

  @override
  String get showHeader => 'Show';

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
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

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
      'Sort Audio rows in ascending or descending order.';

  @override
  String get sorting => 'Sorting';

  @override
  String get imdbRowsSorting => 'IMDb Row Sorting';

  @override
  String get imdbRowsSortingDescription =>
      'Sort IMDb rows by name, release date, rating, and more.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Sort IMDb rows in ascending or descending order.';

  @override
  String get tmdbRowsSorting => 'TMDB Row Sorting';

  @override
  String get tmdbRowsSortingDescription =>
      'Sort TMDB rows by name, release date, rating, and more.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Sort TMDB rows in ascending or descending order.';

  @override
  String get seerrRowsSorting => 'Seerr Row Sorting';

  @override
  String get seerrRowsSortingDescription =>
      'Sort Seerr rows by name, release date, rating, and more.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Sort Seerr rows in ascending or descending order.';

  @override
  String get externalRowSortDefault => 'Default (List Order)';

  @override
  String get externalRowSortName => 'Ім\'я';

  @override
  String get externalRowSortReleaseDate => 'Дата випуску';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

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
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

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
  String get cadenceSlowdown => 'Smooth 24 fps on a 60 Hz TV';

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
      'How far ahead a video loads while it plays. More helps on a weak connection but uses more storage. Live TV and transcoded videos aren\'t affected.';

  @override
  String get bufferAheadWholeVideo => 'Whole video';

  @override
  String get cadenceTipTitle => 'Turn On Match Frame Rate';

  @override
  String get cadenceTipMessage =>
      'This video can\'t play smoothly at your TV\'s current refresh rate. On your Apple TV, open Settings > Video and Audio > Match Content and turn on Match Frame Rate.';

  @override
  String get cadenceTipSlowdownHint =>
      'Or turn on Smooth 24 fps on a 60 Hz TV in Moonfin under Playback > Quality & Decoding.';

  @override
  String get useExternalPlayer => 'Використовуйте зовнішній плеєр';

  @override
  String get useExternalPlayerSubtitle =>
      'Відкрийте відтворення відео у вибраній зовнішній програмі на Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'Автоматична черга';

  @override
  String get preferSdhSubtitles => 'Віддавайте перевагу субтитрам SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Пріоритезуйте доріжки субтитрів SDH/CC під час автоматичного вибору.';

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
  String get quickSubtitleToggle => 'Quick Subtitle Toggle';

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
  String get playerSubtitlesOff => 'Subtitles: Off';

  @override
  String playerSubtitlesOn(String track) {
    return 'Subtitles: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'No subtitles available';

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
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'Дивіться з групою';

  @override
  String get watchPartyGroupSubtitles => 'Subtitles for everyone';

  @override
  String get watchPartyOwnSubtitles => 'Each person\'s choice';

  @override
  String get watchPartyLobby => 'In the lobby';

  @override
  String get watchPartyUpNextLabel => 'Up next';

  @override
  String get watchPartyRoomSettings => 'Room settings';

  @override
  String get watchPartyCodeOrLink => 'Room code or invite link';

  @override
  String get watchPartyCopyInvite => 'Copy invite link';

  @override
  String get watchPartyInviteCopied => 'Invite link copied';

  @override
  String get watchPartyLetEveryoneVote => 'Let everyone vote on movies';

  @override
  String get watchPartyVoteHelp =>
      'Add movies for everyone to vote on, then play the one you want. TV episodes are still your pick.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Vote for what you want to watch. The host plays one.';

  @override
  String get watchPartySearchMovies => 'Search movies';

  @override
  String get watchPartyNoSuggestions => 'No movies to vote on yet.';

  @override
  String get watchPartySuggested => 'Added to the Watch Party vote';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votes',
      one: '$count vote',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Watch Party';

  @override
  String get watchPartyUnavailable => 'This server doesn\'t offer Watch Party.';

  @override
  String get watchPartyRoomCode => 'Room code';

  @override
  String get watchPartyStart => 'Start a watch party';

  @override
  String get watchPartyPickTitle =>
      'Open a title and choose Watch with group to pick what everyone watches.';

  @override
  String get watchPartyWaitingForHost =>
      'Waiting for the host to pick something.';

  @override
  String get watchPartyShareCode =>
      'Others join with this code from their Watch Party screen.';

  @override
  String get watchPartyReconnecting => 'Reconnecting...';

  @override
  String get watchPartyOffline => 'offline';

  @override
  String get watchPartyStartForEveryone => 'Start for everyone';

  @override
  String watchPartyResumeAt(String time) {
    return 'Resume at $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Start from the beginning';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Where $name left off, the earliest anyone here has reached.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'The earliest point anyone here has reached.';

  @override
  String get watchPartyResumeYours =>
      'Where you left off. Everyone starts from there.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people haven\'t started it yet.',
      one: '1 person hasn\'t started it yet.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Back to the lobby';

  @override
  String get watchPartyGuestsCanPause => 'Guests can play and pause';

  @override
  String get watchPartyEnd => 'End for everyone';

  @override
  String get watchPartyEnded => 'The Watch Party has ended.';

  @override
  String get watchPartyStaged => 'Picked for the Watch Party';

  @override
  String watchPartyUpNext(String title) {
    return 'Up next: $title';
  }

  @override
  String get watchParties => 'Watch Parties';

  @override
  String get watchPartyStartWith => 'Start parties with';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Chat, reactions and voting. Runs on Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin\'s own. Friends on other Jellyfin apps can join.';

  @override
  String get watchPartyServiceNote =>
      'You can join rooms of both kinds. This only picks what you start.';

  @override
  String get watchPartyDuringParty => 'During a party';

  @override
  String get watchPartyChatOverlay => 'Show chat over the video';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'New messages show for a few seconds';

  @override
  String get watchPartyAlerts => 'Party alerts';

  @override
  String get watchPartyAlertsSubtitle =>
      'Tell me when someone on this server starts one';

  @override
  String get watchPartyJoinWithCode => 'Join with a code';

  @override
  String get watchPartyOnThisServer => 'On this server';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count on this server';
  }

  @override
  String get watchPartyRoomsHint =>
      'You need access to the item to join. A room closes when its last person leaves.';

  @override
  String get watchPartyRoomsEmpty =>
      'Parties you can watch show up here. Got a code from someone? Pick Join with a code.';

  @override
  String get watchPartyPasteHint =>
      'Pasting an invite link here works too. On a phone, the link opens Moonfin straight into the party.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count watching',
      one: '$count watching',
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
      'Ask whoever runs the server to install the Moonbase plugin. On Jellyfin, SyncPlay still works without it.';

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
  String get watchPartyStatusBuffering => 'Buffering';

  @override
  String get watchPartyStatusNotWatching => 'Not watching';

  @override
  String get watchPartyStatusReady => 'Ready';

  @override
  String get watchPartyStatusJoining => 'Joining';

  @override
  String get watchPartyHost => 'Host';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Waiting for $name\'s player';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Waiting for $count players',
      one: 'Waiting for $count player',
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
    return '$name paused';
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
  String get watchPartyBackToClose => 'Back to close';

  @override
  String get watchPartyType => 'Тип';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'No way';

  @override
  String get watchPartyReplyPausePlease => 'Pause please';

  @override
  String get watchPartyReplyBrb => 'Brb';

  @override
  String get watchPartyReplyAgain => 'Again!';

  @override
  String get watchPartyReactionLove => 'Love';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Wow';

  @override
  String get watchPartyReactionSad => 'Sad';

  @override
  String get watchPartyReactionFire => 'Fire';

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
  String get watchPartyPinDigits => '4 to 8 digits';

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
      other: '$title · $count in the lobby',
      one: '$title · $count in the lobby',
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
  String get disk => 'диск';

  @override
  String get openInBrowser => 'Відкрити в браузері';

  @override
  String get achievementBadges => 'Achievement Badges';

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
  String get achievementsUnlockedNotification => 'Achievement unlocked';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count achievements unlocked',
      one: '$count achievement unlocked',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+ще $count';
  }

  @override
  String get achievementsQuests => 'Quests';

  @override
  String achievementsQuestCount(int count) {
    return '$count completed';
  }

  @override
  String get achievementsLeaderboard => 'Leaderboard';

  @override
  String get achievementsLeaderboardSubtitle =>
      'How you compare with other users on this server';

  @override
  String get achievementsRecap => 'Recap';

  @override
  String get achievementsRecapSubtitle => 'What you watched recently';

  @override
  String get achievementsLibraryCompletion => 'Library completion';

  @override
  String achievementsLibraryCount(int count) {
    return '$count libraries';
  }

  @override
  String achievementsScore(int score) {
    return '$score points';
  }

  @override
  String get achievementsScoreLabel => 'Score';

  @override
  String get achievementsTopRank => 'Top rank reached';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points points to $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days day streak';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Best: $days days';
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
    return 'Unlocked $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points pts';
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
  String get achievementsProgressLabel => 'Progress';

  @override
  String get achievementsLoadout => 'Loadout';

  @override
  String get achievementsLoadoutSubtitle =>
      'Score to spend and the boosts you hold';

  @override
  String get achievementsAppearance => 'Зовнішній вигляд';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'Назви';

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
  String get achievementsStatsWatched => 'Переглянуто';

  @override
  String get achievementsStatsBests => 'Bests';

  @override
  String get achievementsStatsHabits => 'Habits';

  @override
  String get achievementsStatsVariety => 'Variety';

  @override
  String get achievementsStatsServer => 'This server';

  @override
  String get achievementsStatsClock => 'When you watch';

  @override
  String get achievementsStatItems => 'Items watched';

  @override
  String get achievementsStatMovies => 'Films watched';

  @override
  String get achievementsStatSeries => 'Series finished';

  @override
  String get achievementsStatHours => 'Hours watched';

  @override
  String get achievementsStatDays => 'Days watched';

  @override
  String get achievementsStatRewatches => 'Rewatches';

  @override
  String get achievementsStatBestWatchStreak => 'Best watch streak';

  @override
  String get achievementsStatBestLoginStreak => 'Best login streak';

  @override
  String get achievementsStatMostEpisodes => 'Most episodes in a day';

  @override
  String get achievementsStatMostMovies => 'Most films in a day';

  @override
  String get achievementsStatLongestItem => 'Longest single item';

  @override
  String get achievementsStatBestCombo => 'Best combo';

  @override
  String get achievementsStatLateNight => 'Late night sessions';

  @override
  String get achievementsStatEarlyMorning => 'Early morning sessions';

  @override
  String get achievementsStatWeekend => 'Weekend sessions';

  @override
  String get achievementsStatDaysSignedIn => 'Days signed in';

  @override
  String get achievementsStatLibraries => 'Libraries visited';

  @override
  String get achievementsStatGenres => 'Genres watched';

  @override
  String get achievementsStatDecades => 'Decades watched';

  @override
  String get achievementsStatCountries => 'Countries watched';

  @override
  String get achievementsStatLanguages => 'Languages watched';

  @override
  String get achievementsStatUsers => 'Користувачі';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'діяльність';

  @override
  String get achievementsActivitySubtitle =>
      'What the server has unlocked lately';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user unlocked $badge';
  }

  @override
  String get achievementsShop => 'Shop';

  @override
  String get achievementsShopSubtitle => 'Spend score on more boosts';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Nothing for sale right now.';

  @override
  String get achievementsBuyConfirm => 'Buy this?';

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
      'The next thing you finish counts twice towards badges.';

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
      other: '$count held',
      one: '1 held',
      zero: 'None held',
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
  String get achievementsPeriodYear => 'Year';

  @override
  String achievementsDaysWatched(int count) {
    return '$count days watched';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count badges earned';
  }

  @override
  String get achievementsTopDirectors => 'Top directors';

  @override
  String get achievementsTopActors => 'Top actors';

  @override
  String get achievementsLoadFailed => 'Could not load your achievements.';

  @override
  String get friends => 'Friends';

  @override
  String get friendsSubtitle =>
      'See who\'s online and chat with people on this server';

  @override
  String get friendsShowButton => 'Show Friends Button';

  @override
  String get friendsShowButtonSubtitle =>
      'Friends and chat from the Achievement Badges plugin';

  @override
  String get friendsMessages => 'Messages';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread messages',
      one: '1 unread message',
      zero: 'No unread messages',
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
      other: '$count waiting for you',
      one: '1 waiting for you',
      zero: 'Nothing waiting',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Add friends';

  @override
  String get friendsAddSubtitle => 'Find people on this server';

  @override
  String get friendsPrivacy => 'Privacy';

  @override
  String get friendsPrivacySubtitle => 'What your friends can see';

  @override
  String get friendsOnline => 'Online';

  @override
  String get friendsOffline => 'Offline';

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
  String get friendsAccept => 'Accept';

  @override
  String get friendsDecline => 'відхилити';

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
  String get friendsSendRequest => 'Add as friend';

  @override
  String get friendsSendMessage => 'Send message';

  @override
  String friendsOpenItem(String title) {
    return 'Open $title';
  }

  @override
  String get friendsRemove => 'Remove friend';

  @override
  String friendsRemoveBody(String name) {
    return 'Remove $name from your friends? You can add them again later.';
  }

  @override
  String get friendsBlock => 'Block';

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
  String get friendsBlocked => 'Blocked users';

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
      'Show a banner when a friend messages you';

  @override
  String get friendsMuteDuringPlayback => 'Mute During Playback';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'No message banners while a video or game is playing';

  @override
  String get friendsSaveFailed => 'Could not save your settings.';

  @override
  String get chatNew => 'New message';

  @override
  String get chatNewSubtitle => 'Start a chat with a friend';

  @override
  String get chatNewGroup => 'New group';

  @override
  String get chatNewGroupSubtitle => 'Chat with several friends at once';

  @override
  String get chatNone => 'No messages yet.';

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
  String get chatGroupName => 'Назва групи';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Owner';

  @override
  String get chatAdmin => 'адмін';

  @override
  String get chatMakeAdmin => 'Make admin';

  @override
  String get chatRemoveAdmin => 'Remove admin';

  @override
  String get chatRemoveMember => 'Remove from group';

  @override
  String get chatAddMember => 'Add people';

  @override
  String get chatNobodyToAdd => 'No one left to add.';

  @override
  String get chatLeave => 'Вийти з групи';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'Створити групу';

  @override
  String get chatPickMembers => 'Pick at least two friends';

  @override
  String chatNewMessageFrom(String name) {
    return 'New message from $name';
  }

  @override
  String get chatImageTooLarge => 'That image is over 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Only PNG, JPEG, GIF and WebP images can be sent.';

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
  String get audiobookFullTimeline => 'Full Timeline';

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
    return 'Date Added: $date';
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
    return 'Audio codec ($codec) is not supported directly.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Tip: If your audio receiver or soundbar supports $codec, enable Audio Passthrough in Audio settings.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Audio channel count (${channels}ch) exceeds the player limit.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Tip: Adjust \'Max Audio Channels\' or multichannel downmixing in Audio settings.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ASS/SSA subtitles require transcoding because direct play is turned off.';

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
      'Transcoding is preferred for Dolby Vision fallback per user settings.';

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
      'Audio sample rate is not supported.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Audio bit depth is not supported.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Video reference frames exceed player limits.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorphic video is not supported.';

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
  String get sortAlphabetical => 'За алфавітом';

  @override
  String get sortReleaseAscending => 'Порядок виходу (за зростанням)';

  @override
  String get sortReleaseDescending => 'Порядок виходу (за спаданням)';

  @override
  String get sortCustomDragDrop => 'Власний (перетягуванням)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'Параметри сортування списку відтворення';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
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
  String get addToWatchlist => 'Add to Watchlist';

  @override
  String get removeFromWatchlist => 'Remove from Watchlist';

  @override
  String get watchlistUpdateFailed => 'Couldn\'t update watchlist';

  @override
  String get adminSearchParameters => 'Search Parameters';

  @override
  String get adminCurrentMetadata => 'Current Metadata';

  @override
  String get adminLabelYear => 'Year';

  @override
  String get adminReplaceImages => 'Replace existing images';

  @override
  String get adminBackToSearch => 'Back to Search Criteria';

  @override
  String get grouping => 'Grouping';

  @override
  String get groupByType => 'Group by Type';

  @override
  String get playlistTypes => 'Playlist Types';

  @override
  String get playlistTypeVideo => 'відео';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Audio (Music)';

  @override
  String get playlistTypeAudiobook => 'Аудіокнига';

  @override
  String get playlistTypeBook => 'Книга';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'Аудіосписки відтворення';

  @override
  String get audiobookPlaylistsSection => 'Audiobook Playlists';

  @override
  String get bookPlaylistsSection => 'Book Playlists';

  @override
  String get photoPlaylistsSection => 'Photo Playlists';

  @override
  String get mixedPlaylistsSection => 'Mixed Playlists';

  @override
  String get currentTime => 'Current Time';

  @override
  String get playbackTimeDisplay => 'Progress Bar Time';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Choose which time labels appear around the playback progress bar.';

  @override
  String get playbackTimeTotal => 'Total duration';

  @override
  String get playbackTimeRemaining => 'Time remaining';

  @override
  String get playbackTimeEndsAt => 'Ends at';

  @override
  String get playbackTimeElapsed => 'Time elapsed';

  @override
  String get playbackTimeVideoSection => 'Video Player';

  @override
  String get playbackTimeMusicSection => 'Music Player';

  @override
  String get playbackTimeSlotDescription =>
      'Choose what is shown here, or hide it.';

  @override
  String get playbackTimeAboveBarLeft => 'Above bar, left';

  @override
  String get playbackTimeAboveBarCenter => 'Above bar, center';

  @override
  String get playbackTimeAboveBarRight => 'Above bar, right';

  @override
  String get playbackTimeBelowBarLeft => 'Below bar, left';

  @override
  String get playbackTimeBelowBarCenter => 'Below bar, center';

  @override
  String get playbackTimeBelowBarRight => 'Below bar, right';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Choose what is shown on the right side of the music progress bar.';

  @override
  String get groupByTitle => 'Group By';

  @override
  String get groupByDecade => 'Decade (Year)';

  @override
  String get groupByParentalRating => 'Parental Rating';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Show Alphabet';

  @override
  String get libraryFolderView => 'Folder View';

  @override
  String get personalRatingStyle => 'Personal Rating Style';

  @override
  String get personalRatingThumbs => 'Like / dislike';

  @override
  String get personalRatingStars => '5 stars';

  @override
  String get personalRatingNumeric => 'Numeric score out of 10';

  @override
  String get personalRatingIntervals => 'Rating Intervals';

  @override
  String get personalRatingIntervalWhole => 'Whole (1)';

  @override
  String get personalRatingIntervalHalf => 'Half (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'Quarter (0.25)';

  @override
  String get rate => 'Rate';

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
  String get filterInProgress => 'In Progress';

  @override
  String get filterUnreleased => 'Unreleased';

  @override
  String get filterTrailers => 'Трейлери';

  @override
  String get filterExtras => 'Додаткові матеріали';

  @override
  String get filterThemeSongs => 'Theme Songs';

  @override
  String get filterThemeVideos => 'Theme Videos';

  @override
  String get source => 'Source';

  @override
  String get years => 'Years';

  @override
  String get audioLanguage => 'Audio Language';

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
  String get seerrOriginalLanguage => 'Мова оригіналу';

  @override
  String get seerrRuntime => 'Час виконання';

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
  String get subtitleFont => 'Font';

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
  String get hideDetailsMediaDescription => 'Hide Media Description';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Hide the movie or episode descriptive text.';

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
  String get hideMediaDescriptionEpisode => 'Episode Pages';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Hide descriptions on episode detail pages, season episode lists, and player drawer';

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
      'Show each episode\'s description, runtime and progress on Minimalist\'s episode cards.';

  @override
  String get hideHomeMediaDescription => 'Hide Media Description';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Hide the movie or episode descriptive text.';

  @override
  String get hideHomeWatchProgress => 'Hide Watch Progress';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Hide the progress bar on posters you\'ve started watching.';

  @override
  String get hideHomeUnwatchedCount => 'Hide Unwatched Count';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Hide the badge showing how many episodes are left to watch.';

  @override
  String get continueWatchingAndNextUpHeader => 'Continue Watching and Next Up';

  @override
  String get setupSkip => 'Skip setup';

  @override
  String get setupNavbarQuestion => 'Where should navigation go?';

  @override
  String get setupMediaBarQuestion =>
      'How should the top of your Home screen look?';

  @override
  String get setupHomeRowsQuestion => 'How should your rows look?';

  @override
  String get setupDetailQuestion =>
      'How should a movie or show look when you open it?';

  @override
  String get setupTourQuestion => 'You\'re set. Here\'s what else is in here.';

  @override
  String get setupPlaybackLanguages => 'Playback languages';

  @override
  String get setupOptional => 'Optional';

  @override
  String get setupStyleClassic => 'Класичний';

  @override
  String get setupStyleModern => 'Сучасний';

  @override
  String get setupRowsClassicHint => 'Compact. More rows on screen at once.';

  @override
  String get setupRowsModernHint => 'Larger cards with titles underneath.';

  @override
  String get setupRowsCarouselHint =>
      'Posters with a large details panel underneath.';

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
      'Artwork, one play button and the episodes.';

  @override
  String get setupStyleStage => 'Stage';

  @override
  String get setupDetailStageHint =>
      'The poster up front, with play under it and the details beside it.';

  @override
  String get setupStylePremiere => 'Прем\'єра';

  @override
  String get setupDetailPremiereHint =>
      'The title centered over a full screen backdrop, with everything else down the page.';

  @override
  String get setupStyleQuickLook => 'Quick Look';

  @override
  String get setupDetailQuickLookHint =>
      'A drawer over the screen you were on, with play and the basics, and the full page a press away.';

  @override
  String get setupStyleFrost => 'Frost';

  @override
  String get setupDetailFrostHint =>
      'The title in a glass window over its blurred art, with tabs under the buttons.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Lit tabs over the title, a ticket to play, and each part of the page behind its own tab.';

  @override
  String get marqueeNowShowing => 'Now showing';

  @override
  String get marqueeDirectorsWriters => 'Directors and writers';

  @override
  String get marqueePartOf => 'Part of';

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
  String get marqueeEpisodeDetails => 'Episode details';

  @override
  String get marqueeOpenSeason => 'Open season';

  @override
  String get marqueeNowReading => 'Now reading';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, book $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Chapter $number of $count';
  }

  @override
  String get marqueePerson => 'Person';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count titles',
      one: 'In 1 title',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Coming soon';

  @override
  String get marqueeNotInLibrary => 'Not in your library';

  @override
  String marqueeRequestedOn(String date) {
    return 'Requested $date';
  }

  @override
  String get marqueeArtist => 'Artist';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count films',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position of $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count in your library';
  }

  @override
  String get marqueeDirectPlayNo => 'Transcodes on this device';

  @override
  String get setupNavbarStyleQuestion => 'How should the bottom bar look?';

  @override
  String get setupTopNavbarStyleQuestion => 'How should the top bar look?';

  @override
  String get setupSidebarStyleQuestion => 'How should the sidebar look?';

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
  String get setupTourBulletThemes => 'Custom themes';

  @override
  String get setupTourBulletDownloads => 'Offline downloads';

  @override
  String get setupTourBulletMore => 'And plenty more';

  @override
  String setupStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get setupCurrent => 'Current';

  @override
  String get setupMoonbaseTitle => 'Add Moonbase to your server';

  @override
  String get setupMoonbaseHint =>
      'A free server plugin that unlocks more of Moonfin';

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
  String get moonbaseFeatureRows => 'Custom rows from your favorite lists';

  @override
  String get moonbaseFeatureGames => 'Retro games with synced saves';

  @override
  String get moonbaseFeatureCalendar => 'A calendar of what\'s coming up';

  @override
  String get moonbaseFeatureCollections => 'Your own order for each collection';

  @override
  String get moonbaseFeatureMessages => 'Messages from your server admin';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase couldn\'t be installed. $error';
  }

  @override
  String get setupTvHint =>
      'Up and down to preview · OK to choose · Back twice to skip';

  @override
  String get setupNavbarTopHint => 'Tabs across the top of the screen.';

  @override
  String get setupNavbarLeftHint => 'A slim rail of icons down the left side.';

  @override
  String get setupNavbarBottomHint =>
      'Tabs along the bottom edge, in easy reach of your thumb.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Large artwork with the title, details and overview laid over it.';

  @override
  String get setupMediaBarMakdHint => 'Large artwork led by a big title logo.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Titles shelved as book spines, with the featured one face out.';

  @override
  String get setupMediaBarGalleryHint =>
      'The featured title opened up, with the next few lined up beside it.';

  @override
  String get setupMediaBarBannerHint =>
      'A shorter banner above your rows, so more of them fit on screen.';

  @override
  String get setupMediaBarAyaHint =>
      'Artwork first in a framed panel, with your rows right underneath.';

  @override
  String get setupMediaBarOffHint =>
      'No featured area. Home opens straight onto your rows.';

  @override
  String get runSetupAgain => 'Run setup again';

  @override
  String get serverMessages => 'Messages';

  @override
  String get serverMessagesEmpty => 'No messages from your server yet';

  @override
  String get serverMessagesMarkAllRead => 'Mark all as read';

  @override
  String get serverMessagesShowButton => 'Show Messages Button';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Adds a button to the menu for messages sent by your server admin';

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
  String get autoDownloadNewEpisodes => 'Auto-download new episodes';

  @override
  String get autoDownloadStop => 'Stop auto-download';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Downloads new episodes, up to $count unwatched at a time',
      one: 'Downloads new episodes, up to 1 unwatched at a time',
      zero: 'Downloads every new episode',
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
  String get smartDownloadsEnable => 'Download Next Episodes';

  @override
  String get smartDownloadsEnableDescription =>
      'When you finish an episode on any device, Moonfin downloads the next ones. Episodes it downloads are deleted once watched.';

  @override
  String get smartDownloadsKeepReady => 'Episodes to Keep Downloaded';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Keeps the next $count episodes downloaded',
      one: 'Keeps the next episode downloaded',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Episodes already downloaded stay on your device. The new number applies to future downloads.';

  @override
  String get autoDownloadSection => 'Automatic downloads';

  @override
  String get autoDownloadEnable => 'Enable Automatic Downloads';

  @override
  String get autoDownloadEnableSubtitle =>
      'Downloads new episodes of the series you follow. Existing episodes can still be downloaded manually.';

  @override
  String get autoDownloadKeepUnwatched => 'Keep Unwatched Episodes';

  @override
  String get autoDownloadKeepAll => 'всі';

  @override
  String get autoDownloadDelete => 'Delete Downloaded Episodes';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'When to remove episodes downloaded for series you follow, after you watch them';

  @override
  String get removeWatchedDownloads => 'Remove Watched Downloads';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'When to remove episodes and movies you downloaded yourself. Only those you watch after turning this on are removed';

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
  String get autoDownloadDeleteNever => 'Ніколи';

  @override
  String get autoDownloadDeleteImmediately => 'Right after watching';

  @override
  String get autoDownloadDeleteAfterDay => '1 day after watching';

  @override
  String get autoDownloadDeleteAfterWeek => '1 week after watching';

  @override
  String get autoDownloadBackgroundRefresh => 'Check in the Background';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Allow the system to check for new episodes periodically while Moonfin is closed';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Background App Refresh is disabled for Moonfin. Enable it in iOS Settings.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Background usage is restricted for Moonfin in Android Settings.';

  @override
  String get autoDownloadCheckNow => 'Check Now';

  @override
  String get autoDownloadChecking => 'Checking...';

  @override
  String get autoDownloadNeverChecked => 'Not checked yet';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued episodes queued',
      one: '1 episode queued',
      zero: 'nothing new',
    );
    return 'Last check $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Last check $when failed: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Followed series';

  @override
  String get autoDownloadNoSubscriptions =>
      'Open a series and choose \"Auto-download new episodes\" from its download menu';

  @override
  String get autoDownloadRemove => 'Stop following';

  @override
  String get autoDownloadStorageFull => 'Not enough storage';

  @override
  String get autoDownloadWaitingForWifi => 'Waiting for WiFi';

  @override
  String get downloadNotificationRunning => 'Завантаження';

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
      other: 'Downloads complete',
      one: 'Download complete',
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
      other: '$count items saved for offline',
      one: '1 item saved for offline',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes',
      one: '1 episode',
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
  String get serverMessagesNotificationTitle => 'Remote message';

  @override
  String get serverMessagesNotificationReceived => 'Message received';

  @override
  String get downloadStorageLimitReached =>
      'Storage limit reached. Free up space or increase the limit.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Not enough storage: $needed needed, $free free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Not enough storage for new episodes';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes are waiting for space.',
      one: '$name needs $size.',
    );
    return '$_temp0 Free up space or raise the download limit.';
  }

  @override
  String get pageTransitions => 'Page Transitions';

  @override
  String get pageTransitionsSubtitle =>
      'Adjusts fade time when navigating between pages';

  @override
  String get navigationSpeed => 'Navigation Speed';

  @override
  String get navigationSpeedSubtitle =>
      'Adjusts how quickly the focus indicator moves between items and rows';

  @override
  String get modernCardsTransitionSpeed => 'Modern Cards Transition Speed';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Adjusts animation speed when expanding focused modern cards';

  @override
  String get animationSpeedExtraSlow => 'Extra Slow';

  @override
  String get animationSpeedSlow => 'Slow';

  @override
  String get animationSpeedMedium => 'Середній';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'Вимкнено';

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
  String get appleTvHomeScreen => 'Apple TV home screen';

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
  String get bottomNavbarStyle => 'Bottom Bar Style';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Split';

  @override
  String get bottomNavbarStyleStrip => 'Strip';

  @override
  String get bottomNavbarTabs => 'Bottom Bar Tabs';

  @override
  String get bottomNavbarTabsDescription =>
      'Pin up to 3 tabs between Home and You. Everything else is in the bottom navbar hub.';

  @override
  String get bottomNavbarTabsAutomatic => 'Автоматично';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'в наявності';

  @override
  String get bottomNavbarTabsReset => 'Reset to Automatic';

  @override
  String get bottomNavbarTabsLimit =>
      'You can pin up to 3 tabs. Remove one to pin another.';

  @override
  String get bottomNavbarTabTurnedOff => 'Turned off under Buttons';

  @override
  String get bottomNavbarSplitSearchNote =>
      'In the Split style, Search always has its own button.';

  @override
  String get bottomNavbarButtonsNote =>
      'These decide what shows in the bottom navbar hub and which tabs you can pin to the bottom bar. Tabs already on the bar aren\'t listed here.';

  @override
  String get navYou => 'You';

  @override
  String get cinemaSkipPrerolls => 'Cinema Mode Skip Button';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Show a Skip button during Cinema Mode trailers, commercials, and other pre-rolls.';

  @override
  String get detailsPage => 'Details Page';

  @override
  String get storageAndDownloads => 'Storage & Downloads';

  @override
  String get integrations => 'Інтеграції';

  @override
  String get settingsSync => 'Settings Sync';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase plugin sync and customization profiles';

  @override
  String get navigationBar => 'Navigation Bar';

  @override
  String get homeRows => 'Rows';

  @override
  String get arrangeRows => 'Arrange Rows';

  @override
  String get arrangeRowsSubtitle =>
      'Turn rows on and off and move them with Left and Right';

  @override
  String get homeRowsSubtitle => 'Turn rows on or off and change their order';

  @override
  String get rowOptions => 'Row Options';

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
  String get advancedPlayback => 'Advanced Playback';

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
      'Downloads, storage location, and the image cache';

  @override
  String get settingsServicesSubtitle => 'Seerr and Achievement Badges';

  @override
  String get settingsSignInSection => 'Sign-in';

  @override
  String get settingsFamilySection => 'Family';

  @override
  String get settingsServersSection => 'Servers';

  @override
  String get settingsLanguageSection => 'Language';

  @override
  String get settingsInputSection => 'Input';

  @override
  String get settingsMotionSection => 'Motion';

  @override
  String get settingsContentsSection => 'Contents';

  @override
  String get settingsLooksSection => 'Looks';

  @override
  String get settingsAudioAndSubtitlesSection => 'Audio & Subtitles';

  @override
  String get settingsSkippingAndQueueSection => 'Skipping & Queue';

  @override
  String get settingsWatchTogetherSection => 'Watch Parties';

  @override
  String get settingsAdvancedSection => 'Просунутий';

  @override
  String get settingsDecodingAndRenderingSection => 'Decoding & Rendering';

  @override
  String get settingsAudioStreamSection => 'Audio Stream';

  @override
  String get settingsAudioOutputSection => 'Audio Output';

  @override
  String get settingsPassthroughSettingsSection => 'Passthrough Settings';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr Home Page Rows';

  @override
  String get settingsSavedCustomHomeRowsSection => 'Saved Custom Home Rows';

  @override
  String get settingsRewatchSection => 'Rewatch';

  @override
  String get favoritesSwitchViewSection => 'Switch View';

  @override
  String get playerSettingsSubtitle =>
      'Controls, seeking, player buttons, and trick play';

  @override
  String get siloPasswordChangeTitle => 'Choose a new password';

  @override
  String get siloPasswordChangeMessage =>
      'This account has a temporary password. Choose a new one to finish signing in.';

  @override
  String get siloPasswordChangeNew => 'New password';

  @override
  String get siloPasswordChangeConfirm => 'Confirm new password';

  @override
  String get siloPasswordChangeSubmit => 'Change password';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Use at least $count characters',
      one: 'Use at least 1 character',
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
  String get playlistSortReleaseDate => 'Дата випуску';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'Час виконання';

  @override
  String get playlistSortLastPlayed => 'Остання гра';

  @override
  String get playlistSortPlayCount => 'Play Count';

  @override
  String get playlistSortRandom => 'Random';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active',
      one: '1 active',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks => 'No tracks match the active filters';

  @override
  String get librarySortPlaylistOrder => 'Playlist Order';

  @override
  String get librarySortDateAdded => 'Date Added';

  @override
  String get librarySortDateEpisodeAdded => 'Date Episode Added';

  @override
  String get librarySortParentalRating => 'Parental Rating';

  @override
  String get librarySortMyRating => 'My Rating';

  @override
  String get librarySortAlbumArtist => 'Album Artist';

  @override
  String get librarySortAlbum => 'Альбом';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'Жанр';

  @override
  String get librarySortFoldersFirst => 'Folders First';

  @override
  String get librarySortLength => 'Length';

  @override
  String get homeScreenBackdrop => 'Home Screen Backdrop';

  @override
  String get homeScreenBackdropFullScreen => 'Full Screen';

  @override
  String get homeScreenBackdropCorner => 'Corner';

  @override
  String get homeScreenBackdropTop => 'Top';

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
  String get detailsBackdropFullScreen => 'Full Screen';

  @override
  String get detailsBackdropFit => 'Fit';

  @override
  String get libraryBackdrops => 'Library Backdrops';

  @override
  String get playbackInfoChannel => 'Channel';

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
  String get playbackInfoFile => 'File';

  @override
  String get playbackInfoTechnical => 'Technical';

  @override
  String get playbackInfoDevice => 'Device';

  @override
  String get playbackInfoAudioRoute => 'Audio Route';

  @override
  String get playbackInfoSurround51 => '5.1 surround';

  @override
  String get playbackInfoSurround71 => '7.1 surround';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count channels';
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
    return '$rate fps ($source)';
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
  String get playbackInfoProgressive => 'Progressive';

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
      'This device can\'t play anamorphic video';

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
  String get settingsApplePlayerUi => 'Video player';

  @override
  String get settingsApplePlayerUiStandard => 'Standard';

  @override
  String get settingsApplePlayerUiNative => 'Native Apple style';

  @override
  String get playerTransportPosition => 'Play buttons';

  @override
  String get playerTransportPositionDescription =>
      'Show play, skip and seek in the middle of the video or docked in the bottom bar';

  @override
  String get playerTransportOnScreen => 'On screen';

  @override
  String get playerTransportDocked => 'Docked';

  @override
  String get incompleteRecording => 'Incomplete';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded of $expected min';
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
          'This showing started $minutes minutes ago, so the recording will miss the start.',
      one: 'This showing started 1 minute ago, so the recording will miss the start.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Also record the future showing to get a complete recording?';

  @override
  String get recordPromptSearchLater =>
      'Also record a future showing automatically once one is found, to get a complete recording?';

  @override
  String get recordPromptNow => 'Зараз';

  @override
  String get recordPromptLater => 'Future showing';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min already aired',
      one: '1 min already aired',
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
    return 'Same episode (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Already set to record';

  @override
  String get recordPromptTomorrow => 'Tomorrow';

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
  String get siloApproveSignInApprove => 'Затвердити';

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
      'This Silo server needs a newer version of Moonfin. Update Moonfin to use it.';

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
      other: '$count seconds',
      one: '1 second',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Playback isn\'t available on this Silo server.';

  @override
  String get siloPlaybackUpdateRequired =>
      'This Silo server needs a newer version of Moonfin to play.';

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
      other: '$count trailers',
      one: '1 trailer',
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
    return 'Linked as $username';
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
  String get reviews => 'Reviews';

  @override
  String get detailSectionReviews => 'Reviews';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Read on TMDB';

  @override
  String get addServerButtonSubtitle =>
      'By address, or with a Plex or Emby Connect account';

  @override
  String get addServerChooseHow => 'Choose how you\'d like to connect.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby or Silo on your network or online';

  @override
  String get addServerPlexChoice => 'Use your Plex account to find its servers';

  @override
  String get addServerAddressHelp =>
      'The same address you\'d open in a browser, including the port.';

  @override
  String get addServerDetectNote =>
      'Works with Jellyfin, Emby and Silo. A Plex address opens the Plex sign-in.';

  @override
  String addServerChecking(String address) {
    return 'Checking $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Check the address and port, and that the server is running.';

  @override
  String get addServerFound => 'Server found';

  @override
  String get addServerFoundNote => 'Continue to choose who\'s signing in.';

  @override
  String get addServerUseDifferentAddress => 'Use a different address';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artists',
      one: '1 artist',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count songs',
      one: '1 song',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count playlists',
      one: '1 playlist',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plays',
      one: '1 play',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'All Artists';

  @override
  String get libraryZToA => 'Z to A';

  @override
  String get musicSortYear => 'Year';

  @override
  String get musicFilter => 'Filter';

  @override
  String get musicGenreFilterTitle => 'Filter by Genre';

  @override
  String get openAlbum => 'Open Album';

  @override
  String get openPlaylist => 'Open Playlist';

  @override
  String get allSongsAToZ => 'All Songs A to Z';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Everything';

  @override
  String get musicMixEverythingSubtitle => '300 songs at random';

  @override
  String get mostPlayed => 'Most Played';

  @override
  String get musicMixMostPlayedSubtitle => 'Your top 100';

  @override
  String get musicMixFreshArrivals => 'Fresh Arrivals';

  @override
  String get musicMixFreshArrivalsSubtitle => 'The newest 100 songs';

  @override
  String get musicMixRediscover => 'Rediscover';

  @override
  String get musicMixRediscoverSubtitle =>
      'Favorites you haven\'t played lately';

  @override
  String get musicSortMostAlbums => 'Most Albums';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Book $index of $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favorites',
      one: '1 favorite',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z to A';

  @override
  String get bookSortMostTitles => 'Most Titles';

  @override
  String get bookSurpriseMe => 'Surprise Me';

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
    return 'Shows on the $screen preview';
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
      'This only changes rows for a single collection added in Rows. The Collections row looks the same.';

  @override
  String get settingsPreviewSaved => 'Saved';

  @override
  String get smartSearch => 'Smart Search';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Smart Search on $seerr';
  }

  @override
  String get calendar => 'Calendar';

  @override
  String get showCalendarButton => 'Show Calendar Button';

  @override
  String get showCalendarButtonSubtitle =>
      'Show the calendar of upcoming episodes and movies in the navigation bar';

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
  String get calendarUnitDays => 'days';

  @override
  String get calendarUnitHours => 'hr';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day at $time';
  }

  @override
  String get calendarAllDay => 'All day';

  @override
  String get calendarBadgeSeriesPremiere => 'Series premiere';

  @override
  String get calendarBadgeSeasonPremiere => 'New season';

  @override
  String get calendarBadgeSeasonFinale => 'Finale';

  @override
  String get calendarBadgeMidseasonFinale => 'Midseason finale';

  @override
  String get calendarBadgeSeriesFinale => 'Series finale';

  @override
  String get calendarBadgeNew => 'NEW';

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
  String get calendarSettingsView => 'Переглянути';

  @override
  String get calendarSettingsStyle => 'Calendar style';

  @override
  String get calendarSettingsStyleDescription =>
      'What the Calendar button opens. The full month is one button away in both.';

  @override
  String get calendarSettingsStyleAgenda => 'Agenda';

  @override
  String get calendarSettingsStyleCountdown => 'Countdown';

  @override
  String get calendarSettingsWeekStart => 'Week starts on';

  @override
  String get calendarSettingsWhatShows => 'What shows';

  @override
  String get calendarSettingsScope => 'Show';

  @override
  String get calendarSettingsScopeDescription =>
      'My shows keeps the series you favorited or started watching';

  @override
  String get calendarSettingsScopeEverything => 'Everything';

  @override
  String get calendarSettingsScopeMyShows => 'My shows';

  @override
  String get calendarSettingsUnmonitored => 'Include unmonitored';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Also list episodes and movies Sonarr and Radarr aren\'t set to download';

  @override
  String get calendarSettingsSpecials => 'Спец';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Season 0 episodes, like extras and holiday specials';

  @override
  String get calendarSettingsBadges => 'Premiere and finale tags';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Mark premieres, finales and new seasons';

  @override
  String get calendarSettingsColorBy => 'Color by';

  @override
  String get calendarSettingsColorByDescription =>
      'Type tells episodes from movies. Status shows what\'s in your library, coming up or missing.';

  @override
  String get calendarSettingsColorByType => 'Тип';

  @override
  String get calendarSettingsImageType => 'Card image';

  @override
  String get calendarSettingsImageTypeDescription =>
      'The artwork on the Countdown rows';

  @override
  String get calendarSettingsSpoilerSafe => 'Spoiler safe';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Hide episode titles and stills for shows you\'re behind on';

  @override
  String get calendarSettingsActions => 'Дії';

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
      'Show the Seerr request button on missing movies and seasons';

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
  String get showNextAirDate => 'Next air date at the end';

  @override
  String get showNextAirDateSubtitle =>
      'When the next episode isn\'t in your library yet, the end of episode card says when it airs';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours unlocked';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more presses',
      one: '1 more press',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more taps',
      one: '1 more tap',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Відтворити';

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
  String get afterHoursGameOver => 'Game over';

  @override
  String afterHoursNewRank(int rank) {
    return 'New #$rank on the board';
  }

  @override
  String get afterHoursPlayAgain => 'Play again';

  @override
  String get afterHoursBackToArcade => 'Back to the arcade';

  @override
  String get afterHoursArcade => 'Arcade';

  @override
  String get afterHoursLandscapeNote => 'Turns to landscape while you play';

  @override
  String get afterHoursTouch => 'Touch';

  @override
  String get afterHoursNewTag => 'NEW';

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
      'A bad encode left the picture full of blocky artifacts, and they creep down a little every second. Bounce the play button off the seek bar to clear them before they reach it.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Left and Right slide the scrubber. The ball launches on its own.';

  @override
  String get afterHoursPixelPurgeTouch => 'Drag to slide the scrubber.';

  @override
  String get afterHoursHowToPlay => 'How to play';

  @override
  String get afterHoursStart => 'Початок';

  @override
  String get afterHoursBackToGame => 'Back to the game';

  @override
  String get afterHoursEnemies => 'Enemies';

  @override
  String get afterHoursObstacles => 'Obstacles';

  @override
  String get afterHoursPowerups => 'Powerups';

  @override
  String get afterHoursCastShieldLine => 'A shield that takes one hit.';

  @override
  String get afterHoursCastPointsLine => '25 points a piece.';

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
  String get afterHoursCastStatic => 'Статичний';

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
  String get clickpadSeeking => 'Allow Clickpad Seeking';

  @override
  String get clickpadSeekingDescription =>
      'When Left, Right and touchpad swipes can seek. Otherwise the first one brings up the controls.';

  @override
  String get clickpadSeekingControlsVisible => 'When controls are showing';

  @override
  String get clickpadSeekingPausedOnly => 'Only while paused';

  @override
  String get topNavbarStyle => 'Top Bar Style';

  @override
  String get topNavbarStyleClassic => 'Класичний';

  @override
  String get topNavbarStyleTabline => 'Tabline';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'The standard bar';

  @override
  String get topNavbarStyleTablineHint =>
      'Text tabs with an underline, no pill';

  @override
  String get topNavbarStyleAtlasHint =>
      'Tabs open a panel with shortcuts and artwork';

  @override
  String get sidebarStyle => 'Sidebar Style';

  @override
  String get sidebarStyleClassic => 'Класичний';

  @override
  String get sidebarStyleReel => 'Reel';

  @override
  String get sidebarStyleMosaic => 'Mosaic';

  @override
  String get sidebarStyleClassicHint => 'The standard sidebar';

  @override
  String get sidebarStyleReelHint =>
      'A wheel that turns through the destinations';

  @override
  String get sidebarStyleMosaicHint => 'A panel of tiles with library artwork';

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
  String get siloSectionNextInYourSeries => 'Next in Your Series';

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
    return 'Recently Released Episodes in $library';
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
  String get siloSectionSeasonalChristmasClassics => 'Christmas Classics';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Christmas Comedies';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Family Christmas';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Christmas Favorites';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark Christmas';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'Christmas Rom-Coms';

  @override
  String get siloSectionSeasonalEasterFaith => 'Easter Stories';

  @override
  String get siloSectionSeasonalEasterFamily => 'Easter Movies';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites => 'Family Favorites';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Family Movie Night';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animated Halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Family Halloween';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Halloween Favorites';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Halloween Horror';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Halloween TV';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'New Year\'s Movies';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Saturday Morning Cartoons';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Saturday Morning Favorites';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90s Saturday Mornings';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Irish Film';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Irish TV';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Summer Blockbusters';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Classic Summer Movies';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Summer Nostalgia';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'Thanksgiving Movies';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'Feel-Good Favorites';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'Valentine\'s Favorites';

  @override
  String get siloSectionSeasonalValentinesLoveStories => 'Classic Love Stories';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Romantic Dramas';

  @override
  String get siloSectionSeasonalValentinesRomcoms => 'Valentine\'s Rom-Coms';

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
  String get myRecordings => 'My Recordings';

  @override
  String get myRecordingsEmpty => 'Recordings you schedule will show up here.';

  @override
  String get addToMyRecordings => 'Add to My Recordings';

  @override
  String get addedToMyRecordings => 'Added to My Recordings';

  @override
  String get addSeriesToMyRecordings => 'Add Series to My Recordings';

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
      other: '$count other users are recording this',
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
      other: '$count other users are also waiting for this',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name also has this in My Recordings. Cancelling stops it for everyone.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first and $second also have this in My Recordings. Cancelling stops it for everyone.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count other users also have this in My Recordings. Cancelling stops it for everyone.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name also has this in My Recordings. Deleting removes it for everyone.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first and $second also have this in My Recordings. Deleting removes it for everyone.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count other users also have this in My Recordings. Deleting removes it for everyone.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Тримайте';

  @override
  String get sharedCancelForEveryone => 'Cancel for Everyone';

  @override
  String get sharedDeleteForEveryone => 'Delete for Everyone';

  @override
  String get sharedSeriesChange =>
      'Other users also record this series. Changes apply to everyone.';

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
  String get originalTitleModeOff => 'Вимкнено';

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
  String get readerLayoutVertical => 'Vertical';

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
  String get readerContents => 'Contents';

  @override
  String get readerHighlights => 'Highlights';

  @override
  String get readerNoHighlights => 'No highlights yet';

  @override
  String get readerSettings => 'Reading settings';

  @override
  String get readerThemeOriginal => 'Оригінал';

  @override
  String get readerThemePaper => 'Paper';

  @override
  String get readerThemeQuiet => 'Quiet';

  @override
  String get readerThemeCalm => 'Calm';

  @override
  String get readerThemeNight => 'Night';

  @override
  String get readerFontSystem => 'System';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Моно';

  @override
  String get readerJustify => 'Justify';

  @override
  String get readerBold => 'Bold';

  @override
  String get readerScroll => 'Scroll';

  @override
  String get readerInvertColors => 'Invert colors';

  @override
  String get readerMarkRead => 'Mark read';

  @override
  String get readerReload => 'Reload';

  @override
  String get readerFontBook => 'Книга';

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
    return 'Question $current of $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current of $total';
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
  String get shufflePickTypeTitle => 'Movie or a show?';

  @override
  String get shufflePickTypeSub => 'Pick one, or let it be either.';

  @override
  String get shufflePickMovie => 'A movie';

  @override
  String get shufflePickShow => 'A show';

  @override
  String get shufflePickEither => 'Either';

  @override
  String get shufflePickAnythingGoes => 'Anything goes';

  @override
  String get shufflePickMovieOrShow => 'Movie or show';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString movies',
      one: '1 movie',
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
      other: '$countString shows',
      one: '1 show',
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
      other: '$countString titles',
      one: '1 title',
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
  String get shufflePickAllLibraries => 'All libraries';

  @override
  String get shufflePickGenreTitle => 'Any genre in mind?';

  @override
  String get shufflePickGenreSub => 'Pick one, or leave it open.';

  @override
  String get shufflePickAnyGenre => 'Any genre';

  @override
  String get shufflePickTimeTitle => 'How much time do you have?';

  @override
  String get shufflePickTimeSub => 'We\'ll only pick movies that fit.';

  @override
  String get shufflePickTimeShort => 'Under 90 minutes';

  @override
  String get shufflePickTimeShortHint => 'Something quick';

  @override
  String get shufflePickTimeNormal => 'About 2 hours';

  @override
  String get shufflePickTimeNormalHint => 'A normal movie night';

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
      'Stick to new ones, or go back to an old favorite.';

  @override
  String get shufflePickSomethingNew => 'Something new';

  @override
  String get shufflePickSomethingNewHint => 'Haven\'t watched it';

  @override
  String get shufflePickRewatch => 'A rewatch';

  @override
  String get shufflePickRewatchHint => 'An old favorite';

  @override
  String get shufflePickSeenOrNot => 'Seen or not';

  @override
  String get shufflePickProgressTitle => 'Something new or keep watching?';

  @override
  String get shufflePickProgressSub => 'Start a new show or pick one back up.';

  @override
  String get shufflePickStartNew => 'Start something new';

  @override
  String get shufflePickStartNewHint => 'Shows you haven\'t started';

  @override
  String get shufflePickKeepWatching => 'Keep watching';

  @override
  String get shufflePickKeepWatchingHint => 'Pick up where you left off';

  @override
  String get shufflePickNewOrStarted => 'New or started';

  @override
  String get shufflePickSurprise => 'Surprise me';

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
          'Nothing matched every answer, so this pick ignores your $answers answers.',
      one:
          'Nothing matched every answer, so this pick ignores your $answers answer.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'seen it';

  @override
  String get shufflePickRelaxProgress => 'new or started';

  @override
  String get shufflePickRelaxTime => 'time';

  @override
  String get shufflePickRelaxGenre => 'genre';

  @override
  String get shufflePickRelaxLibrary => 'library';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first and $second';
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
      other: 'Pick $current of $totalString matches',
      one: 'Pick $current of 1 match',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ALSO FITS';

  @override
  String get shufflePickInProgress => 'In progress';

  @override
  String get shufflePickNothing => 'Nothing to pick from';

  @override
  String get shufflePickLoadFailed => 'Couldn\'t load from the server.';

  @override
  String get subtitleSyncTitle => 'Sync to audio';

  @override
  String get subtitleSyncAction => 'Sync';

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
      'The server is still syncing. The new timing shows the next time the subtitles load.';

  @override
  String get favoriteMoviesRow => 'Favorite Movies';

  @override
  String get favoriteSeriesRow => 'Favorite Series';

  @override
  String get favoriteEpisodesRow => 'Favorite Episodes';

  @override
  String get favoritePeopleRow => 'Favorite People';

  @override
  String get favoriteArtistsRow => 'Favorite Artists';

  @override
  String get favoriteMusicVideosRow => 'Favorite Music Videos';

  @override
  String get favoriteAlbumsRow => 'Favorite Albums';

  @override
  String get favoriteSongsRow => 'Favorite Songs';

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
