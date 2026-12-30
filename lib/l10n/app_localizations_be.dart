// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Belarusian (`be`).
class AppLocalizationsBe extends AppLocalizations {
  AppLocalizationsBe([String locale = 'be']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Філер';

  @override
  String get animeMarkerMixed => 'Змяшаны';

  @override
  String get animeMarkerAnimeCanon => 'Канон анімэ';

  @override
  String get animeMarkerMangaCanon => 'Канон мангі';

  @override
  String get animeMarkerSubbed => 'Субцітры';

  @override
  String get animeMarkerDubbed => 'Дубляж';

  @override
  String get animeMarkerSubbedAndDubbed => 'Субцітры/дубляж';

  @override
  String get animeMarkerSubbedShort => 'Суб';

  @override
  String get animeMarkerDubbedShort => 'Дубл';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Суб/Дубл';

  @override
  String get animeMarkerPending => 'У чаканні';

  @override
  String get animeMarkerRecap => 'Пераказ';

  @override
  String get interfaceLanguage => 'Мова інтэрфейсу';

  @override
  String get systemLanguageDefault => 'Як у сістэме';

  @override
  String get signIn => 'Увайдзіце';

  @override
  String get signingIn => 'Выконваецца ўваход...';

  @override
  String get empty => 'Пуста';

  @override
  String connectingToServer(String serverName) {
    return 'Падключэнне да $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Пароль';

  @override
  String get username => 'Імя карыстальніка';

  @override
  String get email => 'Электронная пошта';

  @override
  String get quickConnectInstruction =>
      'Увядзіце гэты код на вэб-панэлі вашага сервера:';

  @override
  String get quickConnectScanHint =>
      'Або адсканіруйце гэты код тэлефонам, на якім вы ўвайшлі на ваш сервер';

  @override
  String get quickConnectTapOrScanHint =>
      'Націсніце, каб пацвердзіць у браўзеры, або адскануйце гэты код іншай прыладай';

  @override
  String get timesUpTitle => 'Час выйшаў';

  @override
  String get timesUpMessage => 'Гэты акаўнт зараз недаступны.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Уліковы запіс ($name) зараз недаступны.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Зноў даступна праз $minutes хвіліны',
      many: 'Зноў даступна праз $minutes хвілін',
      few: 'Зноў даступна праз $minutes хвіліны',
      one: 'Зноў даступна праз $minutes хвіліну',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Вы зможаце зноў карыстацца праграмай сёння а $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Вы зможаце зноў карыстацца праграмай заўтра а $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Вы зможаце зноў карыстацца праграмай $day а $time.';
  }

  @override
  String get waitingForAuthorization => 'Чаканне аўтарызацыі...';

  @override
  String get back => 'Назад';

  @override
  String get serverUnavailable => 'Сервер недаступны';

  @override
  String get loginFailed => 'Не атрымалася ўвайсці';

  @override
  String get loginForbidden =>
      'Гэты ўліковы запіс зараз не можа ўвайсці. Магчыма, доступ абмежаваны па часе, запіс заблакіраваны або адключаны. Паўтарыце спробу пазней або звярніцеся да адміністратара.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect недаступны: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect недаступны ($status): $detail';
  }

  @override
  String get whosWatching => 'Хто глядзіць?';

  @override
  String get signedInOnThisDevice => 'Уваход выкананы на гэтай прыладзе';

  @override
  String get pinRequired => 'Патрэбны PIN';

  @override
  String get passwordRequired => 'Патрэбны пароль';

  @override
  String continueAsUser(String name) {
    return 'Працягнуць як $name';
  }

  @override
  String switchToUser(String name) {
    return 'Пераключыцца на $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Вы ўвайшлі як $user на $server';
  }

  @override
  String get accountActive => 'Актыўны';

  @override
  String get profilePictureChange => 'Змяніць выяву';

  @override
  String get profilePictureRemove => 'Выдаліць выяву';

  @override
  String get profilePictureEditHint => 'Змяніць выяву профілю';

  @override
  String profilePictureUnsupported(String server) {
    return 'Гэту выяву нельга выкарыстаць для профілю на $server';
  }

  @override
  String get profilePictureFailed => 'Не атрымалася абнавіць выяву профілю';

  @override
  String get avatarPickerTitle => 'Выберыце аватар';

  @override
  String get avatarPickerSubtitle =>
      'Яна стане выявай вашага профілю на гэтым серверы.';

  @override
  String get avatarPickerPeople => 'Людзі';

  @override
  String get avatarPickerAnimals => 'Жывёлы';

  @override
  String get avatarPickerUse => 'Выкарыстаць гэты аватар';

  @override
  String get avatarPickerUpdated => 'Выява профілю абноўлена';

  @override
  String get avatarPickerUploadPhoto => 'Загрузіць фота';

  @override
  String get avatarPickerNow => 'зараз';

  @override
  String get avatarPickerNew => 'Новы';

  @override
  String get avatarPickerYourPicture => 'Ваша цяперашняя выява';

  @override
  String get avatarPickerKeepCurrent => 'Пакінуць цяперашнюю выяву';

  @override
  String get addUser => 'Дадаць карыстальніка';

  @override
  String get selectServer => 'Выберыце Сервер';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin версія $version';
  }

  @override
  String get savedServers => 'Захаваныя серверы';

  @override
  String get discoveredServers => 'Выяўленыя серверы';

  @override
  String get noneFound => 'Нічога не знойдзена';

  @override
  String get unableToConnectToServer => 'Немагчыма падключыцца да сервера';

  @override
  String get addServer => 'Дадаць сервер';

  @override
  String get embyConnect => 'Emby Падключыцца';

  @override
  String get removeServer => 'Выдаліць сервер';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Выдаліць \"$serverName\" з вашых сервераў?';
  }

  @override
  String get cancel => 'Адмяніць';

  @override
  String get remove => 'Прыбраць';

  @override
  String get connectToServer => 'Падлучыцца да сервера';

  @override
  String get serverAddress => 'Адрас сервера';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Падключыць';

  @override
  String get secureStorageUnavailable => 'Бяспечнае сховішча недаступна';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin не можа атрымаць доступ да вашага сістэмнага бірулькі. Уваход можна працягваць, але бяспечнае сховішча токенаў можа быць недаступным, пакуль бірулька не будзе разблакіравана.';

  @override
  String get ok => 'добра';

  @override
  String get settingsAppearanceTheme => 'Тэма прыкладання';

  @override
  String get detailScreenStyle => 'Стыль экрана звестак';

  @override
  String get detailScreenStyleSubtitle =>
      '«Класічны» — арыгінальная цэнтраваная кампаноўка Moonfin. «Сучасны» — адаптыўная кінематаграфічная кампаноўка.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Выкарыстоўваецца для музыкі, кніг і плэйлістоў, пакуль уключаны макет тэмы $themeName';
  }

  @override
  String get detailScreenStyleMoonfin => 'Класічны';

  @override
  String get detailScreenStyleModern => 'Сучасны';

  @override
  String get detailScreenStyleSpotlight => 'Акцэнт';

  @override
  String get spotlightMoreActions => 'Іншыя дзеянні';

  @override
  String get spotlightCastCrewStudios => 'Акцёры, здымачная група і студыі';

  @override
  String get spotlightChaptersExtras => 'Раздзелы і дадатковыя матэрыялы';

  @override
  String get spotlightFileDetails => 'Звесткі пра файл';

  @override
  String get spotlightSimilarRecommendations => 'Падобнае і рэкамендацыі';

  @override
  String get spotlightSeasonsEpisodes => 'Сезоны і эпізоды';

  @override
  String get spotlightMoreEpisodes => 'Іншыя эпізоды';

  @override
  String get spotlightFilmography => 'Фільмаграфія';

  @override
  String get spotlightCollectionsCard => 'Зборнікі';

  @override
  String get spotlightPlaylistOrder => 'Парадак у плэйлісце';

  @override
  String get spotlightMoviesAndShows => 'Фільмы і серыялы';

  @override
  String get spotlightSimilarSeerr => 'Падобнае (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Рэкамендацыі (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чалавека',
      many: '$count чалавек',
      few: '$count чалавекі',
      one: '$count чалавек',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count факта',
      many: '$count фактаў',
      few: '$count факты',
      one: '$count факт',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тэга',
      many: '$count тэгаў',
      few: '$count тэгі',
      one: '$count тэг',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count студыі',
      many: '$count студый',
      few: '$count студыі',
      one: '$count студыя',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раздзела',
      many: '$count раздзелаў',
      few: '$count раздзелы',
      one: '$count раздзел',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дадатковага матэрыялу',
      many: '$count дадатковых матэрыялаў',
      few: '$count дадатковыя матэрыялы',
      one: '$count дадатковы матэрыял',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сезона',
      many: '$count сезонаў',
      few: '$count сезоны',
      one: '$count сезон',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эпізоду',
      many: '$count эпізодаў',
      few: '$count эпізоды',
      one: '$count эпізод',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фільма',
      many: '$count фільмаў',
      few: '$count фільмы',
      one: '$count фільм',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count серыяла',
      many: '$count серыялаў',
      few: '$count серыялы',
      one: '$count серыял',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трэка',
      many: '$count трэкаў',
      few: '$count трэкі',
      one: '$count трэк',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементаў',
      few: '$count элементы',
      one: '$count элемент',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count альбома',
      many: '$count альбомаў',
      few: '$count альбомы',
      one: '$count альбом',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count калекцыі',
      many: '$count калекцый',
      few: '$count калекцыі',
      one: '$count калекцыя',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count назвы',
      many: '$count назваў',
      few: '$count назвы',
      one: '$count назва',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Мінімалістычны';

  @override
  String get detailScreenStyleStage => 'Сцэна';

  @override
  String get detailScreenStylePremiere => 'Прэм\'ера';

  @override
  String get detailScreenStyleQuickLook => 'Хуткі прагляд';

  @override
  String get detailScreenStyleFrost => 'Іней';

  @override
  String get detailScreenStyleMarquee => 'Афіша';

  @override
  String get quickLookOpenFullPage => 'Адкрыць поўную старонку';

  @override
  String get quickLookBackToClose => '«Назад» — закрыць';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played з $total';
  }

  @override
  String get expandedTabs => 'Разгорнутыя ўкладкі';

  @override
  String get expandedTabsSubtitle =>
      'Аўтаматычна паказваць змесціва ўкладак пры пераглядзе. Выключыце, каб адкрываць і закрываць кожную ўкладку ўручную.';

  @override
  String get showTechnicalDetails => 'Паказваць тэхнічныя звесткі?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Паказваць кодэк, раздзяляльнасць і звесткі пра паток у кароткім апісанні банера';

  @override
  String get detailShowFullDate => 'Паказваць поўную дату';

  @override
  String get detailShowFullDateSubtitle =>
      'Паказваць поўную дату рэлізу або выхаду ў эфір замест толькі года на старонках з падрабязнасцямі';

  @override
  String get recommendationSystem => 'Сістэма рэкамендацый';

  @override
  String get recommendationSystemSubtitle =>
      'Выкарыстоўвайце алгарытм лакальнай бібліятэкі «Moonfin рэкамендуе» або сеціўныя метрыкі падабенства TMDb. Заўвага: сеціўныя рэкамендацыі патрабуюць інтэграцыі з Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin рэкамендуе';

  @override
  String get recommendationSystemJellyfin => 'Рэкамендацыі сервера';

  @override
  String get recommendationSystemTmdb => 'Падабенства TMDb';

  @override
  String get recommendationSystemHybrid => 'Гібрыдны';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Ужываць абмежаванне па ўзроставым рэйтынгу?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Абмяжоўваць прапановы «Moonfin рэкамендуе» паводле ўзроставага рэйтынгу выбранага медыя';

  @override
  String get interfaceStyle => 'Стыль інтэрфейсу';

  @override
  String get interfaceStyleSubtitle =>
      '«Аўтаматычна» адпавядае вашай прыладзе. Выберыце Apple або Material, каб задаць выгляд прымусова.';

  @override
  String get appIcon => 'Значок праграмы';

  @override
  String get appIconClassic => 'Класічны';

  @override
  String get appIconDeepSea => 'Глыбокае мора';

  @override
  String get appIconPearl => 'Жамчужына';

  @override
  String get appIconAurora => 'Аўрора';

  @override
  String get appIconDusk => 'Змярканне';

  @override
  String get appIconEmber => 'Жар';

  @override
  String get appIconLagoon => 'Лагуна';

  @override
  String get appIconGilded => 'Пазалочаны';

  @override
  String get appIconNeon => 'Неон';

  @override
  String get appIconGraphite => 'Графіт';

  @override
  String get appIconBlossom => 'Квецень';

  @override
  String get appIconStarlight => 'Зорнае святло';

  @override
  String get appIconAndroidCloses =>
      'Moonfin закрыецца, каб змяніць значок. Адкрыйце праграму зноў праз новы значок.';

  @override
  String get interfaceStyleAutomatic => 'Аўтаматычна';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Макет інтэрфейсу';

  @override
  String get interfaceLayoutSubtitle =>
      'Прымусова змяніць макет, калі тып прылады вызначаны няправільна. Перазапусціце Moonfin, каб змены набылі моц.';

  @override
  String get interfaceLayoutAutomatic => 'Аўтаматычна';

  @override
  String get interfaceLayoutTv => 'тэлевізар';

  @override
  String get interfaceLayoutDesktop => 'Працоўны стол';

  @override
  String get interfaceLayoutPhone => 'Тэлефон';

  @override
  String get glassQuality => 'Якасць шкла';

  @override
  String get oledMode => 'Рэжым OLED';

  @override
  String get oledModeSubtitle =>
      'Глыбейшы чорны колер і больш насычанае афармленне. Найлепш падыходзіць для дысплеяў OLED.';

  @override
  String get oledModeSubtle => 'Лёгкі';

  @override
  String get oledModeVivid => 'Насычаны';

  @override
  String get glassQualitySubtitle =>
      '«Аўта» выбірае найлепшы эфект шкла для гэтай прылады. «Поўная» уключае сапраўднае размыццё, «Зніжаная» выкарыстоўвае лёгкае шкло, якое эканоміць рэсурсы GPU.';

  @override
  String get glassQualityAuto => 'Аўта';

  @override
  String get glassQualityFull => 'Поўная';

  @override
  String get glassQualityReduced => 'Зніжаная';

  @override
  String get performanceMode => 'Прадукцыйнасць';

  @override
  String get performanceModeSubtitle =>
      'Рэжым «Аўта» ацэньвае магчымасці прылады і зніжае нагрузку пры недахопе памяці: у памяці захоўваецца менш выяў, а трэйлеры паказваюцца як статычныя кадры. Змены цалкам набудуць моц пры наступным запуску.';

  @override
  String get performanceModeAuto => 'Аўта';

  @override
  String get performanceModeStandard => 'Стандартны';

  @override
  String get performanceModeReduced => 'Зніжаная';

  @override
  String get rendererMode => 'Рухавік рэндэрынгу';

  @override
  String get rendererModeSubtitle =>
      'Рэжым «Аўта» выкарыстоўвае Impeller на прыстаўках, дзе графіка працуе з ім плаўна, і Skia на ўсіх астатніх. Выберыце Skia, калі анімацыі або відэа выглядаюць няправільна. Змены набудуць моц пры наступным запуску.';

  @override
  String get rendererModeAuto => 'Аўта';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Выключана, бо для гэтай прылады зададзены зніжаны ўзровень прадукцыйнасці';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Пераключайцеся паміж Moonfin і Neon Pulse без перазапуску праграмы';

  @override
  String get customThemeTitle => 'Уласная тэма';

  @override
  String get customThemeSubtitle =>
      'Уласныя тэмы змяняюць візуальныя элементы ва ўсім Moonfin. Выберыце адзін з варыянтаў пад свой густ.';

  @override
  String get keyboardStyle => 'Стыль клавіятуры';

  @override
  String get keyboardStyleDescription =>
      'Сістэмная выкарыстоўвае клавіятуру вашага тэлевізара. Класічная — арыгінальная клавіятура Moonfin. Шкляная — матавая панэль з буйнейшымі клавішамі. Замацаваная займае ніжнюю частку экрана і паказвае набраны тэкст над клавішамі.';

  @override
  String get keyboardStyleNative => 'Сістэмная';

  @override
  String get keyboardStyleClassic => 'Класічны';

  @override
  String get keyboardStyleGlass => 'Шкло';

  @override
  String get keyboardStyleDocked => 'Замацаваная';

  @override
  String get keyboardSpace => 'прабел';

  @override
  String get keyboardHoldForAccents => 'утрымлівайце для дыякрытыкі';

  @override
  String get keyboardClose => 'закрыць';

  @override
  String get controller => 'Кантролер';

  @override
  String get gamepadNavigation => 'Навігацыя геймпадам';

  @override
  String get gamepadNavigationDescription =>
      'Дазволіць падлучанаму геймпаду перамяшчаць фокус і выбіраць элементы';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Цяперашні Moonfin выгляд, які вам усім спадабаўся';

  @override
  String get themeNeonPulse => 'Неонавы імпульс';

  @override
  String get themeNeonPulseSubtitle =>
      'Стыль Synthwave з пурпурным ззяннем, блакітным тэкстам і больш моцным храмаваным кантрастам';

  @override
  String get themeGlass => 'Шкло';

  @override
  String get themeGlassSubtitle =>
      'Аздабленне ў стылі вадкага шкла з плыўным градыентным фонам, матавымі паверхнямі і сінім акцэнтам Apple';

  @override
  String get theme8BitHero => '8-бітны герой';

  @override
  String get theme8BitHeroSubtitle =>
      'Рэтра-аздабленне ў стылі піксель-арт з грубай палітрай, блочнымі рамкамі, рэзкімі ценямі і піксельным шрыфтом';

  @override
  String get embyConnectSignInSubtitle =>
      'Увайдзіце ў свой уліковы запіс Emby Connect';

  @override
  String get emailOrUsername => 'Электронная пошта або імя карыстальніка';

  @override
  String get selectAServer => 'Выберыце сервер';

  @override
  String get tryAgain => 'Паспрабуйце яшчэ раз';

  @override
  String get noLinkedServers =>
      'Няма сервераў, звязаных з гэтым уліковым запісам Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'Няправільныя ўліковыя даныя Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Няправільнае імя карыстальніка або пароль Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Сервер не падтрымлівае абмен Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Памылка сеткі пры звароце да Emby Connect або выбранага сервера';

  @override
  String get signInWithPlex => 'Увайсці праз Plex';

  @override
  String get plexLinkInstructions =>
      'Перайдзіце на plex.tv/link на любой прыладзе і ўвядзіце гэты код';

  @override
  String get plexOpenLink => 'Адкрыць plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Чакаем, пакуль вы пацвердзіце код...';

  @override
  String get plexSignInWithPassword => 'Увайсці з паролем';

  @override
  String get plexVerificationCode => 'Код пацвярджэння';

  @override
  String get plexNoServers =>
      'У гэтым уліковым запісе не знойдзена сервераў Plex';

  @override
  String get loadingLinkedServers => 'Загрузка звязаных сервераў...';

  @override
  String get connectingToServerEllipsis => 'Падключэнне да сервера...';

  @override
  String get noReachableAddress => 'Не пазначаны даступны адрас';

  @override
  String get invalidServerExchangeResponse =>
      'Няправільны адказ ад канчатковай кропкі абмену серверам';

  @override
  String unableToConnectTo(String target) {
    return 'Немагчыма падключыцца да $target';
  }

  @override
  String get exitApp => 'Выйсці з Moonfin?';

  @override
  String get exitAppConfirmation => 'Вы ўпэўнены, што хочаце выйсці?';

  @override
  String get exit => 'Выхад';

  @override
  String get gameMenu => 'Меню';

  @override
  String get gamePaused => 'Паўза';

  @override
  String get gameSaveState => 'Захаваць стан';

  @override
  String get games => 'Гульні';

  @override
  String get gameLoadState => 'Загрузіць стан';

  @override
  String get gameFastForward => 'Паскарэнне';

  @override
  String get gameOrientation => 'Арыентацыя ў гульні';

  @override
  String get gameOrientationSubtitle => 'Арыентацыя экрана падчас гульні';

  @override
  String get landscape => 'Альбомная';

  @override
  String get portrait => 'Кніжная';

  @override
  String get gameEmulatorSettings => 'Налады эмулятара';

  @override
  String get gameNoCoreOptions => 'Гэтае ядро не мае наладжвальных параметраў.';

  @override
  String get gameHoldToOpenMenu => 'Утрымлівайце, каб адкрыць меню';

  @override
  String get gameKeepPlaying => 'Працягнуць гульню';

  @override
  String get gameSaveAndExit => 'Захаваць і выйсці';

  @override
  String get gameExitGame => 'Выйсці з гульні';

  @override
  String get gameSavingBeforeExit => 'Захаванне…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Не ўдалося захаваць стан. Гульня працягваецца.';

  @override
  String get gamePlaybackUnsupported =>
      'Гульні пакуль не падтрымліваюцца на гэтай прыладзе.';

  @override
  String get noHomeRowsLoaded => 'Не ўдалося загрузіць хатнія радкі';

  @override
  String get noHomeRowsHint =>
      'Паспрабуйце абнавіць або паменшыць актыўныя хатнія раздзелы.';

  @override
  String get retryHomeRows => 'Паўтарыце хатнія радкі';

  @override
  String get guide => 'Кіраўніцтва';

  @override
  String get recordings => 'Запісы';

  @override
  String get schedule => 'Расклад';

  @override
  String get series => 'Серыялы';

  @override
  String get noItemsFound => 'Элементы не знойдзены';

  @override
  String get home => 'Галоўная';

  @override
  String get browseAll => 'Праглядзець усе';

  @override
  String get genres => 'Жанры';

  @override
  String get collectionPlaceholder => 'Элементы калекцыі з\'явяцца тут';

  @override
  String get browseByLetter => 'Прагляд па літарах';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Тут з\'явіцца прагляд у алфавітным парадку';

  @override
  String get suggestions => 'Прапановы';

  @override
  String get suggestionsPlaceholder => 'Тут з\'явяцца прапанаваныя элементы';

  @override
  String get failedToLoadLibraries => 'Не ўдалося загрузіць бібліятэкі';

  @override
  String get noLibrariesFound => 'Бібліятэкі не знойдзены';

  @override
  String get library => 'Бібліятэка';

  @override
  String get displaySettings => 'Налады дысплея';

  @override
  String get allGenres => 'Усе жанры';

  @override
  String get noGenresFound => 'Жанры не знойдзены';

  @override
  String failedToLoadFolderError(String error) {
    return 'Не ўдалося загрузіць папку: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Гэтая папка пустая';

  @override
  String itemCountLabel(int count) {
    return '$count элементы';
  }

  @override
  String get failedToLoadFavorites => 'Не ўдалося загрузіць абранае';

  @override
  String get retry => 'Паўтарыць';

  @override
  String get noFavoritesYet => 'Пакуль няма абраных';

  @override
  String get favorites => 'Выбранае';

  @override
  String totalCountItems(int count) {
    return '$count Элементы';
  }

  @override
  String get continuing => 'Працягваецца';

  @override
  String get ended => 'Скончылася';

  @override
  String get seriesStatusUnreleased => 'Яшчэ не выйшаў';

  @override
  String get sortAndFilter => 'Сартаваць і фільтраваць';

  @override
  String get type => 'Тып';

  @override
  String get sortBy => 'Сартаваць па';

  @override
  String get display => 'Дысплей';

  @override
  String get imageType => 'Тып выявы';

  @override
  String get posterSize => 'Памер плаката';

  @override
  String get small => 'Маленькі';

  @override
  String get medium => 'Сярэдні';

  @override
  String get large => 'Вялікі';

  @override
  String get extraLarge => 'Вельмі вялікі';

  @override
  String get uiScaleGrandparents => 'Для бабуль і дзядуляў';

  @override
  String get uiScaleGreatGrandparents => 'Прадзядулі і прабабулі';

  @override
  String get scrollDirection => 'Кірунак пракруткі';

  @override
  String get scrollDirectionVertical => 'Вертыкальна';

  @override
  String get scrollDirectionHorizontal => 'Гарызантальны';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Жанры';
  }

  @override
  String get views => 'Прагляды';

  @override
  String get albums => 'Альбомы';

  @override
  String get albumArtists => 'Выканаўцы альбома';

  @override
  String get artists => 'Выканаўцы';

  @override
  String get bookmarks => 'Закладкі';

  @override
  String get noSavedBookmarks =>
      'Пакуль няма захаваных закладак для гэтай назвы.';

  @override
  String get openBook => 'Адкрытая кніга';

  @override
  String get chapter => 'Кіраўнік';

  @override
  String get page => 'старонка';

  @override
  String get bookmark => 'Закладка';

  @override
  String get justNow => 'Толькі што';

  @override
  String minutesAgo(int count) {
    return '$countхв таму';
  }

  @override
  String hoursAgo(int count) {
    return '$countгадз таму';
  }

  @override
  String daysAgo(int count) {
    return '$countдзён таму';
  }

  @override
  String get discoverySubjects => 'Тэмы адкрыццяў';

  @override
  String get apply => 'Ужыць';

  @override
  String get openLink => 'Адкрыць спасылку';

  @override
  String get scanWithYourPhone => 'Сканаванне з дапамогай тэлефона';

  @override
  String get audiobookGenres => 'Жанры аўдыёкніжкі';

  @override
  String get scrollLeft => 'Пракрутка ўлева';

  @override
  String get scrollRight => 'Пракрутка ўправа';

  @override
  String get scrollToTop => 'Пракруціць уверх';

  @override
  String get couldNotLoadGenre => 'Не атрымалася загрузіць гэты жанр.';

  @override
  String get continueReading => 'Працягнуць чытанне';

  @override
  String get savedHighlights => 'Захаваныя моманты';

  @override
  String get continueListening => 'Працягвайце слухаць';

  @override
  String get listen => 'Слухай';

  @override
  String get resume => 'Працягнуць';

  @override
  String get failedToLoadLibrary => 'Не ўдалося загрузіць бібліятэку';

  @override
  String get popularNow => 'Папулярныя зараз';

  @override
  String get savedForLater => 'Захавана на потым';

  @override
  String get topListens => 'Лепшыя праслухоўванні';

  @override
  String get unreadDiscoveries => 'Непрачытаныя адкрыцці';

  @override
  String get pickUpAgain => 'Падбярыце зноў';

  @override
  String get bookHighlightsDescription =>
      'Вашы кнігі з адметнымі момантамі, абранымі або прагрэсам чытання.';

  @override
  String get handPickedFromLibrary => 'Падабранае ўручную з вашай бібліятэкі.';

  @override
  String get handPickedFromListeningQueue =>
      'Падабранае ўручную з вашай чаргі для праслухоўвання.';

  @override
  String get booksWithHighlights =>
      'Кнігі з адметнымі момантамі, абранымі або прагрэсам чытання.';

  @override
  String get jumpBackNarration => 'Вярніцеся да апавядання, не шукаючы месца.';

  @override
  String get unreadBooksReady =>
      'Непрачытаныя кнігі гатовыя да наступнай ціхай гадзіны.';

  @override
  String get quickAccessFavorites =>
      'Хуткі доступ да кніг, да якіх вы ўвесь час вяртаецеся.';

  @override
  String get searchAudiobooks => 'Пошук аўдыёкніг';

  @override
  String get searchYourLibrary => 'Пошук у вашай бібліятэцы';

  @override
  String get pickUpStory => 'Працягвайце гісторыю там, дзе вы спыніліся';

  @override
  String get savedPlacesChapters =>
      'Вашы захаваныя месцы і незавершаныя раздзелы';

  @override
  String authorsCount(int count) {
    return '$count аўтары';
  }

  @override
  String genresCount(int count) {
    return '$count жанры';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% выканана';
  }

  @override
  String get readyWhenYouAre => 'Гатовы, калі будзеце';

  @override
  String get details => 'Дэталі';

  @override
  String get listeningRoom => 'Пакой для праслухоўвання';

  @override
  String get bookmarksAndProgress => 'Закладкі і прагрэс';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count загалоўкі арганізаваны для прагляду спачатку для чытання.';
  }

  @override
  String get titles => 'Назвы';

  @override
  String get allTitles => 'Усе назвы';

  @override
  String get authors => 'Аўтары';

  @override
  String get browseByAuthor => 'Прагляд па аўтару';

  @override
  String get browseByGenre => 'Прагляд па жанры';

  @override
  String get discover => 'Адкрыйце для сябе';

  @override
  String get noBookmarkedItems => 'Пакуль няма закладак';

  @override
  String get nothingMatchesSection =>
      'Пакуль нічога не адпавядае гэтаму раздзелу. Паспрабуйце іншую ўкладку або вярніцеся пасля завяршэння сінхранізацыі бібліятэкі.';

  @override
  String get audiobooks => 'Аўдыёкніжкі';

  @override
  String noLabelFound(String label) {
    return '$label не знойдзены';
  }

  @override
  String get folder => 'Папка';

  @override
  String get filters => 'Фільтры';

  @override
  String get readingStatus => 'Статус чытання';

  @override
  String get playedStatus => 'Згуляны статус';

  @override
  String get readStatus => 'Прачытайце';

  @override
  String get watched => 'Прагледжана';

  @override
  String get unread => 'Непрачытанае';

  @override
  String get unwatched => 'Непрагледжана';

  @override
  String get seriesStatus => 'Статус серыі';

  @override
  String get allLibraries => 'Усе бібліятэкі';

  @override
  String get books => 'Кнігі';

  @override
  String get latestBooks => 'Апошнія кнігі';

  @override
  String get latestAudiobooks => 'Апошнія аўдыякнігі';

  @override
  String get latestComics => 'Апошнія коміксы';

  @override
  String get comics => 'Коміксы';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кнігі',
      many: '$count кніг',
      few: '$count кнігі',
      one: '$count кніга',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Кніга';

  @override
  String get bookFormatAudiobook => 'Аўдыякніга';

  @override
  String get bookFormatComic => 'Комікс';

  @override
  String get noBooksFound => 'Кнігі гэтага аўтара не знойдзены.';

  @override
  String get noBooksFoundDescription =>
      'У гэтай бібліятэцы пакуль няма кніг, аўдыякніг і коміксаў.';

  @override
  String bookPercentRead(int percent) {
    return 'Прачытана $percent%';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Засталося $time';
  }

  @override
  String get bookHeroRead => 'Чытаць';

  @override
  String get bookHeroListen => 'Слухаць';

  @override
  String get author => 'Аўтар';

  @override
  String get unknownAuthor => 'Невядомы аўтар';

  @override
  String get uncategorized => 'Без катэгорыі';

  @override
  String get overview => 'Агляд';

  @override
  String get noLibrivoxDescription =>
      'LibriVox яшчэ не даў апісання гэтай назвы.';

  @override
  String get readers => 'Чытачы';

  @override
  String get openLinks => 'Адкрыйце спасылкі';

  @override
  String get librivoxPage => 'LibriVox Старонка';

  @override
  String get internetArchive => 'Інтэрнэт-архіў';

  @override
  String get rssFeed => 'RSS-канал';

  @override
  String get downloadZip => 'Спампаваць Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count раздзелы';
  }

  @override
  String firstPublished(int year) {
    return 'Упершыню апублікавана $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Для гэтай назвы яшчэ няма даступнага агляду ад Open Library.';

  @override
  String get subjects => 'Суб\'екты';

  @override
  String get all => 'Усе';

  @override
  String booksCount(int count) {
    return '$count кнігі';
  }

  @override
  String get couldNotLoadSubject => 'Немагчыма загрузіць гэтую тэму зараз.';

  @override
  String get audiobookDetails => 'Падрабязнасці аўдыёкнігі';

  @override
  String authorsCountTitle(int count) {
    return '$count Аўтары';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аўдыякнігі',
      many: '$count аўдыякніг',
      few: '$count аўдыякнігі',
      one: '$count аўдыякніга',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Спіс трэкаў';

  @override
  String get itemListPlaceholder => 'Тут з\'явіцца спіс прадметаў';

  @override
  String get failedToLoad => 'Не ўдалося загрузіць';

  @override
  String get delete => 'Выдаліць';

  @override
  String get save => 'Захаваць';

  @override
  String get moreLikeThis => 'Яшчэ падобнае';

  @override
  String get castAndCrew => 'Акцёры і здымачная група';

  @override
  String get collection => 'Калекцыя';

  @override
  String get episodes => 'Эпізоды';

  @override
  String get nextUp => 'Далей';

  @override
  String get seasons => 'Сезоны';

  @override
  String get chapters => 'раздзелы';

  @override
  String get features => 'Асаблівасці';

  @override
  String get movies => 'Фільмы';

  @override
  String get musicVideos => 'Музычныя кліпы';

  @override
  String get other => 'Іншае';

  @override
  String get discography => 'Дыскаграфія';

  @override
  String get similarArtists => 'Падобныя выканаўцы';

  @override
  String get tableOfContents => 'Змест';

  @override
  String get tracklist => 'Трэк-ліст';

  @override
  String discNumber(int number) {
    return 'Дыск $number';
  }

  @override
  String get biography => 'Біяграфія';

  @override
  String get authorDetails => 'Даныя аб аўтары';

  @override
  String get noOverviewAvailable =>
      'Для гэтай назвы яшчэ няма даступнага агляду.';

  @override
  String get noBiographyAvailable => 'Біяграфія гэтага аўтара адсутнічае.';

  @override
  String get unableToLoadAuthorDetails =>
      'Зараз немагчыма загрузіць звесткі пра аўтара.';

  @override
  String published(int year) {
    return 'Апублікавана $year';
  }

  @override
  String get publicationDateUnknown => 'Дата публікацыі невядомая';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Сезона',
      many: '$count Сезонаў',
      few: '$count Сезоны',
      one: '$count Сезон',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Заканчваецца ў $time';
  }

  @override
  String get items => 'Элементы';

  @override
  String get extras => 'Дадаткі';

  @override
  String get additionalParts => 'Дадатковыя часткі';

  @override
  String get behindTheScenes => 'За кадрам';

  @override
  String get deletedScenes => 'Выдаленыя сцэны';

  @override
  String get featurettes => 'Кароткія сюжэты';

  @override
  String get interviews => 'Інтэрв\'ю';

  @override
  String get scenes => 'Сцэны';

  @override
  String get shorts => 'Кароткаметражкі';

  @override
  String get trailers => 'Трэйлеры';

  @override
  String timeRemaining(String time) {
    return 'Засталося $time';
  }

  @override
  String endsIn(String time) {
    return 'Скончыцца праз $time';
  }

  @override
  String get view => 'Выгляд';

  @override
  String get resumeReading => 'Аднавіць чытанне';

  @override
  String get read => 'Прачытайце';

  @override
  String resumeFrom(String position) {
    return 'Аднавіць ад $position';
  }

  @override
  String get play => 'Прайграць';

  @override
  String get startOver => 'Пачаць спачатку';

  @override
  String get restart => 'Перазапуск';

  @override
  String get readOffline => 'Чытаць у аўтаномным рэжыме';

  @override
  String get playOffline => 'Гуляць у аўтаномным рэжыме';

  @override
  String get audio => 'Аўдыё';

  @override
  String get subtitles => 'субтытры';

  @override
  String get version => 'Версія';

  @override
  String get cast => 'Трансляваць';

  @override
  String get castMembers => 'Трансляваць';

  @override
  String get trailer => 'Трэйлер';

  @override
  String get finished => 'Скончана';

  @override
  String get favorited => 'Выбраны';

  @override
  String get favorite => 'Любімая';

  @override
  String get playlist => 'Плэйліст';

  @override
  String get downloaded => 'Спампавана';

  @override
  String get finalizingDownload => 'Завяршэнне…';

  @override
  String get queuedDownload => 'У чарзе';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Яшчэ $count у чарзе',
      many: 'Яшчэ $count у чарзе',
      few: 'Яшчэ $count у чарзе',
      one: 'Яшчэ $count у чарзе',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Спампаваць усе';

  @override
  String get download => 'Спампаваць';

  @override
  String get deleteDownloaded => 'Выдаліць спампаванае';

  @override
  String get goToSeries => 'Перайсці да серыі';

  @override
  String get goToAlbum => 'Перайдзіце ў альбом';

  @override
  String get goToArtist => 'Перайсці да Выканаўца';

  @override
  String get goToAlbumOrArtist => 'Перайсці да альбома або выканаўцы';

  @override
  String get editMetadata => 'Рэдагаваць метаданыя';

  @override
  String get less => 'менш';

  @override
  String get more => 'больш';

  @override
  String get deleteItem => 'Выдаліць элемент';

  @override
  String get deletePlaylist => 'Выдаліць спіс прайгравання';

  @override
  String get deletePlaylistMessage => 'Выдаліць гэты плэйліст з сервера?';

  @override
  String get deleteItemMessage => 'Выдаліць гэты элемент з сервера?';

  @override
  String get failedToDeletePlaylist => 'Не ўдалося выдаліць спіс прайгравання';

  @override
  String get failedToDeleteItem => 'Не ўдалося выдаліць элемент';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Аперацыя выдалення завяршылася з памылкай: $error';
  }

  @override
  String get renamePlaylist => 'Перайменаваць спіс прайгравання';

  @override
  String get playlistName => 'Назва плэйліста';

  @override
  String get deleteDownloadedAlbum => 'Выдаліць спампаваны альбом';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Выдаліць спампаваныя трэкі для \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Спампаваныя трэкі выдалены';

  @override
  String get downloadedTracksDeleteFailed =>
      'Не ўдалося выдаліць некаторыя спампаваныя трэкі';

  @override
  String get noTracksLoaded => 'Няма загружаных трэкаў';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel не загружаны';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Спампоўка $title ($count элементаў)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Вы ўпэўнены, што хочаце выдаліць \"$name\" з сервера? Гэта дзеянне нельга адмяніць.';
  }

  @override
  String get itemDeleted => 'Элемент выдалены';

  @override
  String get noPlayableTrailerFound => 'Трэйлер для прайгравання не знойдзены.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Фармат кнігі не падтрымліваецца: .$extension';
  }

  @override
  String get audioTrack => 'Гукавая дарожка';

  @override
  String get noOtherAudioTracks => 'Іншых аўдыядарожак няма';

  @override
  String get subtitleTrack => 'Трэк субтытраў';

  @override
  String get none => 'Няма';

  @override
  String get downloadSubtitlesLabel => 'Спампаваць субтытры...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Шукайце з дапамогай плагіна OpenSubtitles';

  @override
  String get downloadSubtitles => 'Спампаваць субтытры';

  @override
  String get searchingSubtitles => 'Пошук субцітраў…';

  @override
  String get fetchingSubtitles => 'Атрыманне субцітраў';

  @override
  String get downloadingSubtitle => 'Спампоўванне субцітраў…';

  @override
  String get selectedSubtitleInvalid => 'Выбраны несапраўдны субтытр.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Субтытры спампаваны і выбраны: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Субтытры спампаваны. З\'яўленне можа заняць некаторы час, пакуль Jellyfin абнаўляе элемент.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Аддаленыя субтытры для $language не знойдзены.';
  }

  @override
  String get selectVersion => 'Выберыце Версія';

  @override
  String versionNumber(int number) {
    return 'Версія $number';
  }

  @override
  String get downloadAllQuality => 'Спампаваць усё — якасць';

  @override
  String get downloadQuality => 'Спампаваць якасць';

  @override
  String get downloadQualityHigh => 'Высокі';

  @override
  String get downloadQualityMedium => 'Сярэдні';

  @override
  String get downloadQualityLow => 'Нізкі';

  @override
  String get downloadQualityMobile => 'Мабільны';

  @override
  String get originalFileNoReencoding => 'Арыгінальны файл, без перакадзіроўкі';

  @override
  String get originalFilesNoReencoding =>
      'Арыгінальныя файлы, без перакадзіроўкі';

  @override
  String get noEpisodesLoaded => 'Няма загружаных серый';

  @override
  String get downloadScopeTitle => 'Што спампаваць';

  @override
  String get downloadAllEpisodes => 'Усе эпізоды';

  @override
  String get downloadUnwatchedEpisodes => 'Усе непрагледжаныя эпізоды';

  @override
  String get downloadAllMovies => 'Усе фільмы';

  @override
  String get downloadUnwatchedMovies => 'Усе непрагледжаныя фільмы';

  @override
  String get downloadAllItems => 'Усе элементы';

  @override
  String get downloadUnwatchedItems => 'Усе непрагледжаныя элементы';

  @override
  String get downloadScopeLoading => 'Загрузка элементаў...';

  @override
  String get downloadScopeLoadFailed =>
      'Не ўдалося загрузіць элементы для спампоўвання';

  @override
  String downloadEstimateTotal(String size) {
    return 'Усяго ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received з $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/с';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'Усяго $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count невядома';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Спампоўка $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Выдаліць спампаваныя файлы';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Выдаліць лакальныя файлы для $typeLabel?\n\nГэта вызваліць месца для захоўвання. Вы можаце паўторна спампаваць пазней.';
  }

  @override
  String get downloadedFilesDeleted => 'Спампаваныя файлы выдалены';

  @override
  String get failedToDeleteFiles => 'Не ўдалося выдаліць файлы';

  @override
  String get deleteFiles => 'Выдаліць файлы';

  @override
  String get director => 'ДЫРЭКТАР';

  @override
  String get starring => 'У РОЛЯХ';

  @override
  String get directors => 'РЭЖЫСЁРЫ';

  @override
  String get writer => 'СЦЭНАРЫСТ';

  @override
  String get writers => 'СЦЭНАРЫСТЫ';

  @override
  String get episodeDirector => 'Рэжысёр эпізоду';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (рэжысёр эпізоду)';
  }

  @override
  String get episodeWriter => 'Сцэнарыст эпізоду';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (сцэнарыст эпізоду)';
  }

  @override
  String get guestStar => 'Запрошаная зорка';

  @override
  String guestStarWithRole(String role) {
    return '$role (запрошаная зорка)';
  }

  @override
  String get studio => 'СТУДЫЯ';

  @override
  String studioMoreCount(int count) {
    return '+$count больш';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Эпізоды';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Эпізод $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Раздзел $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трэка',
      many: '$count трэкаў',
      few: '$count трэкі',
      one: '$count трэк',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раздзела',
      many: '$count раздзелаў',
      few: '$count раздзелы',
      one: '$count раздзел',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Нарадзіўся $date';
  }

  @override
  String died(String date) {
    return 'Памёр $date';
  }

  @override
  String age(int age) {
    return 'Узрост $age';
  }

  @override
  String get showLess => 'Паказаць менш';

  @override
  String get readMore => 'Больш падрабязна';

  @override
  String get shuffle => 'Перамяшаць';

  @override
  String get shuffleAll => 'Перамяшаць усё';

  @override
  String get shuffleAllMusic => 'Перамяшаць усю музыку';

  @override
  String get carSignInPrompt => 'Увайдзіце ў Moonfin на тэлефоне';

  @override
  String get carServerUnreachable => 'Не ўдаецца звязацца з серверам';

  @override
  String get carListenNow => 'Слухаць зараз';

  @override
  String get carRecentlyPlayed => 'Нядаўна праслуханае';

  @override
  String get carInstantMix => 'Імгненны мікс';

  @override
  String downloadsCount(int count) {
    return 'Спампоўкі $count';
  }

  @override
  String get perfectMatch => 'Ідэальны матч';

  @override
  String get aiTranslated => 'Перакладзена ШІ';

  @override
  String get machineTranslated => 'Машынны пераклад';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'Мона';

  @override
  String get stereo => 'Стэрэа';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Аддаленыя субцітры $action патрабуюць дазволу на кіраванне субтытрамі Jellyfin для гэтага карыстальніка.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Гэты элемент не можа быць знойдзены на серверы для аддаленых субтытраў $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Збой выдаленага субтытра $action: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Збой выдаленага субтытра $action (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Не атрымалася $action аддаленых субтытраў.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'усе спампаваныя серыі для \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'усе спампаваныя серыі ў гэтым сезоне';

  @override
  String get stillWatching => 'Усё яшчэ глядзіце?';

  @override
  String get unableToLoadTrailerStream => 'Немагчыма загрузіць паток трэйлера.';

  @override
  String get trailerTimedOut => 'Час загрузкі трэйлера скончыўся.';

  @override
  String get playbackFailedForTrailer =>
      'Не атрымалася прайграць гэты трэйлер.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Трансляцыя недаступная падчас пазасеткавага прайгравання.';

  @override
  String castActionFailed(String label, String error) {
    return '$label дзеянне не атрымалася: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Не ўдалося ўсталяваць гучнасць трансляцыі: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Элементы кіравання';
  }

  @override
  String get deviceVolume => 'Гучнасць прылады';

  @override
  String get unavailable => 'Недаступны';

  @override
  String get pause => 'Паўза';

  @override
  String get syncPosition => 'Сінхранізацыя пазіцыі';

  @override
  String stopCast(String label) {
    return 'Спыніць $label';
  }

  @override
  String get playerQueue => 'Чарга прайгравання';

  @override
  String get playerPreviousQueueItem => 'Папярэдні элемент чаргі';

  @override
  String get playerNextQueueItem => 'Наступны элемент чаргі';

  @override
  String get queueIsEmpty => 'Чарга пустая';

  @override
  String trackNumber(int number) {
    return 'Трэк $number';
  }

  @override
  String get remotePlayback => 'Аддаленае прайграванне';

  @override
  String get castingToGoogleCast => 'Трансляцыя на Google Cast';

  @override
  String get castingViaAirPlay => 'Трансляцыя праз AirPlay';

  @override
  String get castingViaDlna => 'Трансляцыя праз DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds секунд';
  }

  @override
  String get longPressToUnlock => 'Доўгі націск, каб разблакіраваць';

  @override
  String get off => 'Выкл.';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Аўто';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Мбіт/с';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps кбіт/с';
  }

  @override
  String get audioDelay => 'Затрымка гуку';

  @override
  String delayMinusMs(int value) {
    return '-$value мс';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value мс';
  }

  @override
  String get subtitleDelay => 'Затрымка субтытраў';

  @override
  String get reset => 'Скінуць';

  @override
  String get unknown => 'Невядомы';

  @override
  String get unknownSize => 'Невядомы памер';

  @override
  String get unknownCodec => 'Невядомы кодэк';

  @override
  String get playbackInformation => 'Інфармацыя аб прайграванні';

  @override
  String get showMpvStats => 'Паказаць статыстыку mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Схаваць статыстыку mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Паказаць статыстыку прайгравання';

  @override
  String get hidePlaybackStats => 'Схаваць статыстыку прайгравання';

  @override
  String get playbackStatsNetworkActivity => 'Сеткавая актыўнасць';

  @override
  String get playbackStatsBufferHealth => 'Стан буфера';

  @override
  String get playbackStatsBufferMemory => 'Памяць буфера';

  @override
  String get playbackStatsRebuffers => 'Паўторныя буферызацыі';

  @override
  String get keyboardShortcutsTitle => 'Спалучэнні клавіш';

  @override
  String get keyboardShortcutsSubtitle =>
      'Клавішы для праграмы, відэаплэера і рэжыму чытання';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Націсніце ? або F1 падчас прайгравання відэа, каб паглядзець гэты спіс, не выходзячы з плэера.';

  @override
  String get keyboardShortcutsSectionApp => 'Усюды';

  @override
  String get keyboardShortcutsSectionAppScope => 'На любым экране';

  @override
  String get keyboardShortcutsSectionPlayer => 'Відэаплэер';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Пакуль відэа адкрыта, прайграваецца або на паўзе';

  @override
  String get keyboardShortcutsSectionReader => 'Чытанне кніг і коміксаў';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Падчас чытання кнігі або комікса';

  @override
  String get keyNameArrowKeys => 'Стрэлкі';

  @override
  String get keyNameSpace => 'Прабел';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Выдаліць';

  @override
  String get keyNameDelete => 'Выдаліць';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Галоўная';

  @override
  String get keyNameEnd => 'Канец';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Кола прагорткі';

  @override
  String get shortcutMoveFocus => 'Перамяшчацца паміж элементамі';

  @override
  String get shortcutActivate => 'Адкрыць выбраны элемент';

  @override
  String get shortcutGoBack => 'Вярнуцца';

  @override
  String get shortcutToggleFullscreen =>
      'Уключыць або выключыць поўнаэкранны рэжым';

  @override
  String get shortcutQuit => 'Выйсці з Moonfin';

  @override
  String get shortcutPlayPause => 'Прайграць або прыпыніць';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Паказаць элементы кіравання або прайграць/прыпыніць, калі яны ўжо бачныя';

  @override
  String get shortcutSeekBack =>
      'Пераматаць назад (утрымлівайце для большага кроку)';

  @override
  String get shortcutSeekForward =>
      'Пераматаць наперад (утрымлівайце для большага кроку)';

  @override
  String get shortcutVolumeUp => 'Павялічыць гучнасць';

  @override
  String get shortcutVolumeDown => 'Зменшыць гучнасць';

  @override
  String get shortcutMute => 'Выключыць або ўключыць гук';

  @override
  String get shortcutToggleSubtitles => 'Уключыць або выключыць субцітры';

  @override
  String get shortcutSlower => 'Запаволіць';

  @override
  String get shortcutFaster => 'Паскорыць';

  @override
  String get shortcutPlaybackInfo => 'Паказаць інфармацыю пра прайграванне';

  @override
  String get shortcutMpvStats => 'Уключыць або выключыць статыстыку mpv';

  @override
  String get shortcutRecropBlackBars => 'Паўторна абрэзаць чорныя палосы';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Выйсці з поўнаэкраннага рэжыму, а калі ён выключаны — спыніць прайграванне';

  @override
  String get shortcutHideControls => 'Схаваць элементы кіравання';

  @override
  String get shortcutStopPlayback => 'Спыніць прайграванне';

  @override
  String get shortcutNextItem => 'Наступны элемент';

  @override
  String get shortcutPreviousItem => 'Папярэдні элемент';

  @override
  String get shortcutSkipSegment =>
      'Прапусціць уступ або цітры, калі прапануецца';

  @override
  String get shortcutShowShortcuts => 'Паказаць гэты спіс';

  @override
  String get shortcutNextPage => 'Наступная старонка';

  @override
  String get shortcutPreviousPage => 'Папярэдняя старонка';

  @override
  String get shortcutScrollPage => 'Прагортваць старонку (электронныя кнігі)';

  @override
  String get shortcutFirstPage => 'Першая старонка або пачатак раздзела';

  @override
  String get shortcutLastPage => 'Апошняя старонка або канец раздзела';

  @override
  String get shortcutZoom => 'Павялічыць або паменшыць маштаб (коміксы)';

  @override
  String get shortcutResetZoom => 'Скінуць маштаб (коміксы)';

  @override
  String get playback => 'Прайграванне';

  @override
  String get playMethod => 'Метад гульні';

  @override
  String get directPlay => 'Прамая гульня';

  @override
  String get directStream => 'Прамы паток';

  @override
  String get transcoding => 'Перакадзіроўка';

  @override
  String get transcodeReasons => 'Прычыны перакадзіравання';

  @override
  String get player => 'Прайгравальнік';

  @override
  String get container => 'Кантэйнер';

  @override
  String get bitrate => 'Бітрэйт';

  @override
  String get video => 'Відэа';

  @override
  String get resolution => 'дазвол';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Візуалізатар відэа';

  @override
  String get videoRendererDescription =>
      'Сістэмнае акно забяспечвае найбольш плаўны рух і перадае HDR на дысплей без змен. Калі з відэа ўзнікнуць праблемы, паспрабуйце іншы варыянт.';

  @override
  String get videoRendererNativeWindow => 'Сістэмнае акно (рэкамендуецца)';

  @override
  String get videoRendererNativeHdrOnly => 'Сістэмнае акно толькі для HDR';

  @override
  String get videoRendererInApp => 'У праграме (састарэлы рэжым)';

  @override
  String get track => 'Дарожка';

  @override
  String get channels => 'Каналы';

  @override
  String get format => 'фармат';

  @override
  String get external => 'Знешні';

  @override
  String get embedded => 'Убудаваны';

  @override
  String castSessionError(String protocol) {
    return '$protocol памылка сеанса';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Не ўдалося загрузіць звесткі пра кнігу: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Візуалізацыя EPUB у праграме пакуль недаступная на гэтай платформе.';

  @override
  String get bookReadingUnavailableTitle => 'На Apple TV нельга чытаць кнігі';

  @override
  String get bookReadingUnavailableMessage =>
      'Каб прачытаць, адкрыйце ў Moonfin на тэлефоне, планшэце або камп\'ютары. Аўдыякнігі тут па-ранейшаму прайграваюцца.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Гэты фармат (.$extension) пакуль што немагчыма адлюстраваць у праграме.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Убудаваная візуалізацыя дакументаў недаступная на гэтай платформе.';

  @override
  String get couldNotOpenExternalViewer =>
      'Немагчыма адкрыць знешнюю праграму прагляду.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Не ўдалося адкрыць праграму для чытання ў праграме: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Закладка ўжо захавана на $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Дададзена закладка: $label';
  }

  @override
  String get noBookmarksYet =>
      'Пакуль няма закладак.\nНацісніце на значок закладкі падчас чытання, каб захаваць сваю пазіцыю.';

  @override
  String get noTableOfContentsAvailable => 'Няма даступнага зместу';

  @override
  String pageLabel(int number) {
    return 'Старонка $number';
  }

  @override
  String get position => 'Пазіцыя';

  @override
  String get bookReader => 'Чытанка кніг';

  @override
  String formatExtension(String extension) {
    return 'Фармат: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% прачытана';
  }

  @override
  String get updating => 'Ідзе абнаўленне...';

  @override
  String get markUnread => 'Пазначыць як непрачытанае';

  @override
  String get markAsRead => 'Пазначыць як прачытанае';

  @override
  String get reloadReader => 'Перазагрузіць Reader';

  @override
  String get noPagesFound => 'Старонак не знойдзена.';

  @override
  String get failedToDecodePageImage =>
      'Не ўдалося дэкадаваць відарыс старонкі.';

  @override
  String resetZoom(String zoom) {
    return 'Скінуць маштаб (${zoom}x)';
  }

  @override
  String get singlePage => 'Адна старонка';

  @override
  String get twoPageSpread => 'Двухстаронкавы разварот';

  @override
  String get addBookmark => 'Дадаць закладку';

  @override
  String get bookmarksEllipsis => 'Закладкі...';

  @override
  String get markedAsRead => 'Пазначана як прачытанае';

  @override
  String get markedAsUnread => 'Пазначана як непрачытанае';

  @override
  String failedToUpdateReadState(String error) {
    return 'Не ўдалося абнавіць стан чытання: $error';
  }

  @override
  String get themeSystem => 'Тэма: Сістэма';

  @override
  String get themeLight => 'Тэма: Святло';

  @override
  String get themeDark => 'Тэма: Цёмны';

  @override
  String get themeSepia => 'Тэма: Сэпія';

  @override
  String get invertColorsFixedLayout => 'Інвертаваць колеры (фіксаваны макет)';

  @override
  String get invertColorsPdf => 'Інвертаваць колеры (PDF)';

  @override
  String get preparingInAppReader =>
      'Падрыхтоўка ўбудаванай праграмы для чытання...';

  @override
  String get pdfDataNotAvailable => 'PDF-даныя недаступныя.';

  @override
  String get readerFallbackModeActive => 'Уключаны рэзервовы рэжым чытання';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'На гэтай платформе не можа быць убудаваны механізм дакументаў для файлаў $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Выкарыстоўвайце Reload Reader пасля пераключэння на мэтавую платформу, якая падтрымліваецца (Android, iOS, macOS).';

  @override
  String get openExternally => 'Адкрыты звонку';

  @override
  String get noEpubChaptersFound => 'Раздзелы EPUB не знойдзены.';

  @override
  String get readerNotReady => 'Чытач не гатовы.';

  @override
  String get seriesRecordings => 'Запісы серыялаў';

  @override
  String get now => 'зараз';

  @override
  String get sports => 'Спорт';

  @override
  String get news => 'Навіны';

  @override
  String get kids => 'Дзеці';

  @override
  String get premiere => 'Прэм\'ера';

  @override
  String get guideRepeatBadge => 'Паўтарыць';

  @override
  String get guideTimeline => 'Храналогія кіраўніцтва';

  @override
  String failedToLoadGuide(String error) {
    return 'Не ўдалося загрузіць кіраўніцтва: $error';
  }

  @override
  String get noChannelsFound => 'Каналы не знойдзены';

  @override
  String get noProgramData => 'Няма даных праграмы';

  @override
  String get liveBadge => 'ЖЫВАЯ';

  @override
  String get liveTvJumpToLive => 'У прамы эфір';

  @override
  String guideNextProgram(String time, String title) {
    return 'Далей: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Засталося $minutes хв';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Засталося $hours гадз';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Засталося $hours гадз $minutes хв';
  }

  @override
  String get movie => 'Фільм';

  @override
  String get removedFromFavoriteChannels => 'Выдалены з любімых каналаў';

  @override
  String get addedToFavoriteChannels => 'Дададзены ў любімыя каналы';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Не ўдалося абнавіць любімы канал';

  @override
  String get unfavoriteChannel => 'Неабраны канал';

  @override
  String get favoriteChannel => 'Любімы канал';

  @override
  String get record => 'Запісаць';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Наступны запіс серыяла: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Запіс серыяла запланаваны, але ў тэлепраграме няма наступных эпізодаў';

  @override
  String get seriesRecordingSkipsShowing =>
      'Запіс серыяла прапусціць гэты паказ';

  @override
  String get seriesRecordingEpisodesQuestion => 'Якія эпізоды запісваць?';

  @override
  String get seriesRecordingAllEpisodes => 'Усе эпізоды';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Кожны паказ, у тым ліку паўторы';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Эпізоды, якія яшчэ не запісаны';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Прапускае эпізоды, якія ўжо ёсць у бібліятэцы, і запісвае кожны эпізод адзін раз';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Толькі новыя эпізоды';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Толькі першыя паказы, без паўтораў';

  @override
  String get seriesRecordingSettings => 'Налады запісу серыяла';

  @override
  String get seriesRecordingUpdated => 'Запіс серыяла абноўлены';

  @override
  String get failedToUpdateSeriesRecording =>
      'Не атрымалася абнавіць запіс серыяла';

  @override
  String get recordCurrentEpisode => 'Запісаць гэты эпізод';

  @override
  String get recordCurrentProgram => 'Запісаць гэтую праграму';

  @override
  String get cancelCurrentRecording => 'Скасаваць гэты запіс';

  @override
  String get cancelRecordingAction => 'Адмяніць запіс';

  @override
  String get programSetToRecord => 'Праграма настроена на запіс';

  @override
  String get recordingCancelled => 'Запіс адменены';

  @override
  String get unableToCreateRecording => 'Немагчыма стварыць запіс';

  @override
  String get recordSeries => 'Запісваць серыял';

  @override
  String get seriesSetToRecord => 'Запіс серыяла запланаваны';

  @override
  String get seriesRecordingCancelled => 'Запіс серыяла скасаваны';

  @override
  String get unableToCreateSeriesRecording =>
      'Не атрымалася стварыць запіс серыяла';

  @override
  String get watch => 'Глядзець';

  @override
  String get watchChannelLive => 'Глядзець канал у прамым эфіры';

  @override
  String get liveTvWatchFromStart => 'Глядзець з пачатку';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Гэтая праграма зараз запісваецца, таму яе можна паглядзець спачатку.';

  @override
  String get close => 'Закрыць';

  @override
  String failedToPlayChannel(String name) {
    return 'Не ўдалося прайграць $name';
  }

  @override
  String get playbackStreamLost =>
      'Прайграванне спынілася, і яго не ўдалося аднавіць.';

  @override
  String get playbackVideoUnsupported =>
      'Гэта прылада не падтрымлівае фармат відэа. Паспрабуйце знешні прайгравальнік.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Паўторнае падключэнне… ($attempt з $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Падстройка частаты дысплея пад $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Загрузка патоку...';

  @override
  String get playerStoppingPrevious => 'Спыненне папярэдняга прайгравання...';

  @override
  String get playerRestoringPosition => 'Аднаўленне пазіцыі...';

  @override
  String get failedToLoadRecordings => 'Не ўдалося загрузіць запісы';

  @override
  String get scheduledInNext24Hours => 'Запланавана на наступныя 24 гадзіны';

  @override
  String get recentRecordings => 'Апошнія запісы';

  @override
  String get tvSeries => 'серыял';

  @override
  String get failedToLoadSchedule => 'Не ўдалося загрузіць расклад';

  @override
  String get noScheduledRecordings => 'Няма запланаваных запісаў';

  @override
  String get cancelRecording => 'Адмяніць запіс?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Адмяніць запланаваны запіс \"$name\"?';
  }

  @override
  String get no => 'Не';

  @override
  String get yesCancel => 'Так, адмяніць';

  @override
  String get failedToCancelRecording => 'Не ўдалося адмяніць запіс';

  @override
  String get failedToLoadSeriesRecordings =>
      'Не ўдалося загрузіць запісы серыі';

  @override
  String get noSeriesRecordings => 'Няма запісаў серыялаў';

  @override
  String get cancelSeriesRecording => 'Адмяніць запіс серыі';

  @override
  String get cancelSeriesRecordingQuestion => 'Адмяніць запіс серыі?';

  @override
  String stopRecordingName(String name) {
    return 'Спыніць запіс \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording => 'Не ўдалося адмяніць запіс серыі';

  @override
  String get searchThisLibrary => 'Пошук у гэтай бібліятэцы...';

  @override
  String get searchEllipsis => 'Пошук...';

  @override
  String noResultsForQuery(String query) {
    return 'Няма вынікаў для \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Збой пошуку: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Яшчэ ідзе пошук: $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Тып уліковага запісу Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Мясцовы';

  @override
  String get savedMedia => 'Захаваныя носьбіты';

  @override
  String get tvShows => 'Тэлеперадачы';

  @override
  String get music => 'Музыка';

  @override
  String get musicAlbums => 'Музычныя альбомы';

  @override
  String get noMediaInFilter => 'У гэтым фільтры няма мультымедыя';

  @override
  String get noDownloadedMediaYet => 'Пакуль няма спампаваных мультымедыя';

  @override
  String get browseLibrary => 'Праглядзіце бібліятэку';

  @override
  String get deleteDownload => 'Выдаліць загрузку';

  @override
  String removeItemAndFiles(String name) {
    return 'Выдаліць \"$name\" і яго файлы?';
  }

  @override
  String tracksCount(int count) {
    return '$count трэкі';
  }

  @override
  String get album => 'Альбом';

  @override
  String get playAlbum => 'Прайграць альбом';

  @override
  String failedToLoadAlbum(String error) {
    return 'Не ўдалося загрузіць альбом: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Спампаваныя трэкі для $name не знойдзены.';
  }

  @override
  String get season => 'Сезон';

  @override
  String get errorLoadingEpisodes => 'Памылка загрузкі серый';

  @override
  String get noDownloadedEpisodes => 'Няма спампаваных серый';

  @override
  String get deleteEpisode => 'Выдаліць эпізод';

  @override
  String removeName(String name) {
    return 'Выдаліць \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes мін';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'С$season Э$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'С$season:Э$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Эпізод $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Эпізоды $first-$last';
  }

  @override
  String get seriesNotFound => 'Серыял не знойдзены';

  @override
  String get errorLoadingSeries => 'Памылка загрузкі серыі';

  @override
  String get downloadedEpisodes => 'Спампаваныя серыі';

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
  String get deleteSeason => 'Выдаліць сезон';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Выдаліць усе спампаваныя серыі ў $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эпізода',
      many: '$count эпізодаў',
      few: '$count эпізоды',
      one: '$count эпізод',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Кіраванне сховішчам';

  @override
  String get storageBreakdown => 'Паломка сховішча';

  @override
  String get downloadedItems => 'Спампаваныя элементы';

  @override
  String get activeDownloads => 'Актыўныя спампоўкі';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементаў',
      few: '$count элементы',
      one: '$count элемент',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used з $limit';
  }

  @override
  String get savedMediaSelectItems => 'Выбраць элементы';

  @override
  String get savedMediaNoDownloads => 'Пакуль нічога не захавана';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Спампоўкі, якія вы запусціце, з\'явяцца тут і будуць прайгравацца без падключэння.';

  @override
  String get savedMediaNoActiveDownloads => 'Зараз нічога не спампоўваецца';

  @override
  String get savedMediaNoResults =>
      'Ніводная спампоўка не адпавядае гэтаму пошуку';

  @override
  String get savedMediaPlayFromStart => 'Прайграць спачатку';

  @override
  String get savedMediaGoToDetails => 'Перайсці да падрабязнасцей';

  @override
  String get savedMediaDeleteDownload => 'Выдаліць спампоўку';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Выдаліць $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выдаліць $count эпізоду',
      many: 'Выдаліць $count эпізодаў',
      few: 'Выдаліць $count эпізоды',
      one: 'Выдаліць $count эпізод',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Адкрыць серыял';

  @override
  String get savedMediaPlayNextUnwatched =>
      'Прайграць наступны непрагледжаны эпізод';

  @override
  String get savedMediaRead => 'Прачытайце';

  @override
  String get savedMediaCancelDownload => 'Скасаваць спампоўку';

  @override
  String get sortBySize => 'Памер';

  @override
  String get sortByName => 'Імя';

  @override
  String get sortByDateAdded => 'Дата дадання';

  @override
  String get storageLimit => 'Ліміт захоўвання';

  @override
  String get noLimit => 'Няма абмежаванняў';

  @override
  String get deleteAllDownloads => 'Выдаліць усе спампоўкі';

  @override
  String get deleteAllDownloadsWarning =>
      'Гэта прывядзе да выдалення ўсіх спампаваных медыяфайлаў і не можа быць адменена.';

  @override
  String get deleteAll => 'Выдаліць усе';

  @override
  String get deleteSelected => 'Выдаліць выбранае';

  @override
  String deleteSelectedCount(int count) {
    return 'Выдаліць $count спампаваныя элементы?';
  }

  @override
  String get musicAndAudiobooks => 'Музыка і аўдыякнігі';

  @override
  String get images => 'Малюнкі';

  @override
  String get database => 'База дадзеных';

  @override
  String ofStorageLimit(String limit) {
    return 'ліміту $limit';
  }

  @override
  String get settings => 'Налады';

  @override
  String get settingsSearchHint => 'Пошук у наладах';

  @override
  String get authentication => 'Аўтэнтыфікацыя';

  @override
  String get autoLoginServerManagement =>
      'Аўтаматычны ўваход, кіраванне серверам';

  @override
  String get pinCode => 'ПІН-код';

  @override
  String get setUpPinCodeProtection => 'Наладзьце абарону PIN-кодам';

  @override
  String get parentalControls => 'Бацькоўскі кантроль';

  @override
  String get contentRatingRestrictions => 'Абмежаванні па рэйтынгу кантэнту';

  @override
  String get bitRateResolutionBehavior => 'Бітрэйт, дазвол, паводзіны';

  @override
  String get languageSizeAppearance => 'Мова, памер, знешні выгляд';

  @override
  String get qualityStorage => 'Якасць, захоўванне';

  @override
  String get mediaRequestIntegration => 'Інтэграцыя медыя-запытаў';

  @override
  String get switchServer => 'Пераключыць сервер';

  @override
  String get signOut => 'Выйсці';

  @override
  String get versionLicenses => 'Версія, ліцэнзіі';

  @override
  String get account => 'Рахунак';

  @override
  String get signInAndSecurity => 'Уваход і бяспека';

  @override
  String get administration => 'Адміністрацыя';

  @override
  String get serverSettingsUsersLibraries =>
      'Налады сервера, карыстальнікі, бібліятэкі';

  @override
  String get customization => 'Налада';

  @override
  String get themeAndLayout => 'Тэма і макет';

  @override
  String get videoAndSubtitles => 'Відэа і субтытры';

  @override
  String get pluginAndRequests => 'Убудова і запыты';

  @override
  String get customizeAccountPlaybackInterface =>
      'Наладзьце ўліковы запіс, прайграванне і паводзіны інтэрфейсу';

  @override
  String optionsCount(int count) {
    return 'Параметры $count';
  }

  @override
  String get themeAndAppearance => 'Тэма і знешні выгляд';

  @override
  String get focusBorderColor => 'Колер рамкі факусіроўкі';

  @override
  String get focusColorThemeDefault => 'Прадвызначаны колер тэмы';

  @override
  String get watchedIndicators => 'Глядзелі індыкатары';

  @override
  String get showPosterLabels => 'Пазнакі на постэрах';

  @override
  String get showPosterLabelsSubtitle =>
      'Паказваць пазнакі на постэрах, напрыклад 4K або HDR.';

  @override
  String get always => 'Заўсёды';

  @override
  String get mixedRowsOnly => 'Толькі ў змешаных радах';

  @override
  String get hideUnwatched => 'Схаваць неназіраныя';

  @override
  String get episodesOnly => 'Толькі эпізоды';

  @override
  String get never => 'ніколі';

  @override
  String get focusExpansionAnimation => 'Анімацыя пашырэння фокусу';

  @override
  String get desktopUiScale => 'Шкала працоўнага інтэрфейсу';

  @override
  String get scaleFocusedCards =>
      'Маштабуйце сфакусаваныя або наведзеныя карты і пліткі';

  @override
  String get seriesThumbnails => 'Эскізы серыі';

  @override
  String get seriesThumbnailsDescription =>
      'Толькі эпізоды: выкарыстоўвайце ілюстрацыі серыі, якія адпавядаюць кожнаму тыпу відарыса радка';

  @override
  String get homeRowInfoOverlay => 'Накладанне інфармацыі на хатні радок';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Паказваць загаловак і метаданыя пры праглядзе хатніх радкоў';

  @override
  String get clockDisplay => 'Дысплей гадзін';

  @override
  String get inMenus => 'У меню';

  @override
  String get inVideo => 'У відэа';

  @override
  String get seasonalEffects => 'Сезонныя эфекты';

  @override
  String get seasonalEffectsDescription =>
      'Візуальныя эфекты і сезонныя ўпрыгажэнні';

  @override
  String get loadingAnimation => 'Анімацыя загрузкі';

  @override
  String get loadingAnimationDescription =>
      'Наладзьце анімацыі загрузкі, якія выкарыстоўваюцца ў Moonfin';

  @override
  String get loadingAnimationConfiguration => 'Налады анімацыі загрузкі';

  @override
  String get loadingAnimationImage => 'Выява';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Лагатып Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Спінер';

  @override
  String get loadingAnimationImageRunner => 'Бягун';

  @override
  String get loadingAnimationImageMoonPhases => 'Фазы Месяца';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Фазы Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Фазы Neonfin';

  @override
  String get loadingAnimationSize => 'Памер анімацыі';

  @override
  String get loadingAnimationSizeThumbnail => 'Мініяцюра';

  @override
  String get loadingAnimationSizeSmall => 'Маленькі';

  @override
  String get loadingAnimationSizeMedium => 'Сярэдні';

  @override
  String get loadingAnimationSizeLarge => 'Вялікі';

  @override
  String get loadingAnimationPosition => 'Размяшчэнне анімацыі';

  @override
  String get loadingAnimationPositionTopLeft => 'Уверсе злева';

  @override
  String get loadingAnimationPositionTopCenter => 'Уверсе па цэнтры';

  @override
  String get loadingAnimationPositionTopRight => 'Уверсе справа';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Па цэнтры злева';

  @override
  String get loadingAnimationPositionMiddle => 'Па цэнтры';

  @override
  String get loadingAnimationPositionMiddleRight => 'Па цэнтры справа';

  @override
  String get loadingAnimationPositionBottomLeft => 'Унізе злева';

  @override
  String get loadingAnimationPositionBottomCenter => 'Унізе па цэнтры';

  @override
  String get loadingAnimationPositionBottomRight => 'Унізе справа';

  @override
  String get loadingAnimationPositionBouncing => 'Скачучы';

  @override
  String get loadingAnimationSpeed => 'Хуткасць анімацыі';

  @override
  String get loadingAnimationSpeedSlow => 'Павольна';

  @override
  String get loadingAnimationSpeedModerate => 'Умераная';

  @override
  String get loadingAnimationSpeedFast => 'Хуткая';

  @override
  String get loadingAnimationSpeedUltra => 'Ультра';

  @override
  String get showLoadingAnimationText => 'Паказваць тэкст';

  @override
  String get loadingAnimationPreview => 'Папярэдні прагляд';

  @override
  String get snow => 'Снег';

  @override
  String get fireworks => 'Феерверк';

  @override
  String get confetti => 'Канфеці';

  @override
  String get fallingLeaves => 'Ападае лісце';

  @override
  String get seasonalChristmas => 'Каляды';

  @override
  String get seasonalPetals => 'Вясновыя пялёсткі';

  @override
  String get seasonalFireflies => 'Светлячкі';

  @override
  String get seasonalHalloween => 'Хэлоўін';

  @override
  String get seasonalDensity => 'Шчыльнасць';

  @override
  String get seasonalDensityLight => 'Лёгкая';

  @override
  String get seasonalDensityNormal => 'Нармальны';

  @override
  String get seasonalDensityHeavy => 'Густы';

  @override
  String get seasonalFollower => 'Спадарожнік фокусу';

  @override
  String get seasonalFollowerDescription =>
      'Святочны элемент, напрыклад планшэтка на Хэлоўін, рухаецца за тым, што вы выбіраеце на галоўнай';

  @override
  String get seasonalFollowerPointerDescription =>
      'Святочны элемент, напрыклад планшэтка на Хэлоўін, замяняе курсор мышы на Галоўнай';

  @override
  String get seasonalRow => 'Сезонны радок';

  @override
  String get seasonalRowDescription =>
      'Паказваць радок святочных фільмаў з вашай бібліятэкі, а таксама прапановы з Seerr, калі яны даступныя.';

  @override
  String get seasonalRowSubtitle => 'Сезонны';

  @override
  String get seasonalRowCountry => 'Краіна';

  @override
  String get seasonalRowCountryAuto => 'Аўтаматычна';

  @override
  String get countryUnitedStates => 'Злучаныя Штаты';

  @override
  String get countryCanada => 'Канада';

  @override
  String get seasonalRowCountryOther => 'Іншае';

  @override
  String get seasonalRowHolidays => 'Святы';

  @override
  String get seasonalRowHolidaysHint =>
      'Зніміце пазнаку са свята, каб схаваць яго радок.';

  @override
  String get seasonalRowAllYear => 'Паказваць круглы год';

  @override
  String get seasonalRowAllYearDescription =>
      'Паказваць святочны радок і па-за датамі святаў — кожны дзень іншае адзначанае свята.';

  @override
  String get holidayNewYear => 'Новы год';

  @override
  String get holidayValentines => 'Дзень святога Валянціна';

  @override
  String get holidayEaster => 'Вялікдзень';

  @override
  String get holidayPride => 'Прайд';

  @override
  String get holidayHalloween => 'Хэлоўін';

  @override
  String get holidayThanksgiving => 'Дзень падзякі';

  @override
  String get holidayChristmas => 'Калядныя фільмы';

  @override
  String get holidayLunarNewYear => 'Месяцовы Новы год';

  @override
  String get holidayDiwali => 'Дзівалі';

  @override
  String get themeMusic => 'Тэматычная музыка';

  @override
  String get playThemeMusicOnDetailPages =>
      'Прайграйце тэматычную музыку на старонках падрабязных звестак';

  @override
  String get themeMusicVolume => 'Гучнасць тэматычнай музыкі';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Музычная тэма на Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Прайграванне падчас прагляду галоўнага экрана';

  @override
  String get loopThemeMusic => 'Паўтараць музычную тэму';

  @override
  String get loopThemeMusicSubtitle =>
      'Прайграваць трэк цыклічна, а не адзін раз';

  @override
  String get detailsBackgroundBlur => 'Размыццё фону дэталяў';

  @override
  String get detailsBackgroundOpacity => 'Непразрыстасць фону';

  @override
  String pixelValue(int value) {
    return '$value пкс';
  }

  @override
  String get browsingBackgroundBlur => 'Размыццё фону прагляду';

  @override
  String get maxStreamingBitrate => 'Максімальны бітрэйт струменевай перадачы';

  @override
  String get maxResolution => 'Максімальнае дазвол';

  @override
  String get playerZoomMode => 'Рэжым маштабавання прайгравальніка';

  @override
  String get settingsScrollWheelAction => 'Кола пракруткі мышы';

  @override
  String get settingsScrollWheelActionDescription =>
      'Выберыце, што робіць пракрутка кола мышы над відэа падчас прайгравання.';

  @override
  String get scrollWheelActionOff => 'Выкл.';

  @override
  String get scrollWheelActionSeek => 'Перамотка (наперад / назад)';

  @override
  String get scrollWheelActionVolume => 'Гучнасць';

  @override
  String get playerTooltipVolume => 'Гучнасць';

  @override
  String get fit => 'Прыстасаваны';

  @override
  String get autoCrop => 'Аўтаматычнае абрэзка';

  @override
  String get cropBlackBars => 'Абрэзка чорных палос';

  @override
  String get settingsCropBlackBarsDescription =>
      'Вызначаць чорныя палосы ў кадры пасля пачатку прайгравання, абразаць іх і запаўняць экран. Паўторную абрэзку можна запусціць кнопкай маштабу ў прайгравальніку.';

  @override
  String get cropBlackBarsRecropInterval => 'Інтэрвал паўторнай абрэзкі';

  @override
  String get cropBlackBarsOnce => 'Адзін раз на пачатку';

  @override
  String get cropBlackBarsEverySecond => 'Кожную секунду';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Сачыць за зменай суадносін бакоў падчас прайгравання.';

  @override
  String get playerRecroppingBlackBars => 'Паўторная абрэзка чорных палос';

  @override
  String get playerBlackBarsCropped => 'Чорныя палосы абрэзаны';

  @override
  String get playerNoBlackBarsFound => 'Чорныя палосы не знойдзены';

  @override
  String get playerBlackBarsNotDetected =>
      'Не ўдалося вызначыць чорныя палосы. Паспрабуйце яшчэ раз у больш светлай сцэне';

  @override
  String get stretch => 'Расцяжка';

  @override
  String get refreshRateSwitching => 'Пераключэнне частоты абнаўлення';

  @override
  String get disabled => 'Адключана';

  @override
  String get manual => 'Уручную';

  @override
  String get autoDetect => 'Аўтавызначэнне';

  @override
  String get scaleOnTv => 'Шкала на ТБ';

  @override
  String get scaleOnDevice => 'Маштаб на прыладзе';

  @override
  String get trickPlay => 'Гульня на трукі';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Паказваць мініяцюры папярэдняга прагляду пры пошуку';

  @override
  String get trickplayDisplayStyleSingle => 'Адна мініяцюра';

  @override
  String get trickplayDisplayStyleStrip => 'Кінастужка';

  @override
  String get trickplayModeFull => 'На ўвесь экран';

  @override
  String get trickplaySettingsPreviewHint =>
      'Перацягніце паўзунок, каб убачыць папярэдні прагляд перамоткі';

  @override
  String get trickplayPreviewScale => 'Памер папярэдняга прагляду';

  @override
  String get trickplayVerticalOffset => 'Адлегласць ад шкалы прайгравання';

  @override
  String get trickplayFollowScrubPosition => 'Сачыць за пазіцыяй перамоткі';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Папярэдні прагляд слізгае ўздоўж шкалы прайгравання падчас перамоткі, а не застаецца па цэнтры';

  @override
  String get trickplayPauseWhileScrubbing => 'Паўза пры перамотцы';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Прайграванне прыпыняецца падчас перамоткі і аднаўляецца, калі вы націснеце «Прайграць». Адключыце гэту наладу, каб не спыняць прагляд і адразу пераходзіць да новага моманту';

  @override
  String get showDescriptionOnPause => 'Паказаць апісанне на паўзе';

  @override
  String get dimVideoShowOverview =>
      'Прыглушыць відэа і паказаць аглядны тэкст падчас паўзы';

  @override
  String get showChapterMarkers => 'Пазнакі раздзелаў';

  @override
  String get showChapterMarkersDescription =>
      'Пазначаць пачатак кожнага раздзела на шкале пракруткі';

  @override
  String get osdLockButton => 'Кнопка блакіроўкі экраннага меню';

  @override
  String get osdLockButtonDescription =>
      'Паказаць кнопку блакіроўкі, якая блакуе сэнсарны ўвод, пакуль не будзе націснута доўга';

  @override
  String get playerSwipeGestures => 'Жэсты гучнасці і яркасці';

  @override
  String get playerSwipeGesturesDescription =>
      'Праводзьце ўверх або ўніз па прайгравальніку, каб змяняць яркасць злева і гучнасць справа';

  @override
  String get playerSwipeSeek => 'Перамотка жэстам';

  @override
  String get playerSwipeSeekDescription =>
      'Праводзьце ўлева або ўправа па прайгравальніку, каб пераматаць назад або наперад, калі элементы кіравання схаваныя';

  @override
  String get invertGestureIndicators => 'Інвертаваць індыкатары жэстаў';

  @override
  String get invertGestureIndicatorsDescription =>
      'Паказваць індыкатары яркасці і гучнасці на тым жа або процілеглым баку экрана адносна жэсту';

  @override
  String get gestureIndicatorSame => 'Той жа';

  @override
  String get gestureIndicatorInverted => 'Інвертаваны';

  @override
  String get osdButtons => 'Кнопкі плэера';

  @override
  String get osdButtonsDescription =>
      'Выберыце, якія кнопкі паказваць у плэеры';

  @override
  String get osdButtonsSectionDescription =>
      'Элементы кіравання прайграваннем паказваюцца заўсёды. Усё ніжэй — на ваш выбар, і кожны тып прылад захоўвае ўласны спіс.';

  @override
  String get detailButtons => 'Кнопкі дзеянняў';

  @override
  String get detailButtonsDescription =>
      'Выберыце, якія кнопкі паказваць на экране звестак';

  @override
  String get detailButtonsSectionDescription =>
      'Кнопка «Прайграць» заўсёды першая, а заблакіраваныя кнопкі паказваюцца заўсёды. Усё астатняе — на ваш выбар, і кожны тып прылад захоўвае ўласны спіс.';

  @override
  String get actionButtonsOnScreen => 'Кнопкі дзеянняў на экране';

  @override
  String get actionButtonsOnScreenDescription =>
      'Наладзьце, колькі кнопак дзеянняў паказваецца да іх пераносу ў меню «Іншыя дзеянні».';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage паказвае не больш за 5 кнопак, Quick Look — 6, а Frost — 5 або 6 у залежнасці ад экрана. Астатнія даступныя ў меню «Яшчэ».';

  @override
  String get actionButtonsOnScreenAuto => 'Аўта (прадвызначана тэмай)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (толькі «Прайграць»)';

  @override
  String get actionButtonsOnScreenAll => 'Усе (гарызантальная пракрутка)';

  @override
  String get detailMetadata => 'Радок метаданых';

  @override
  String get detailMetadataDescription =>
      'Выберыце, якія метаданыя паказваць на экране звестак, і задайце іх парадак';

  @override
  String get detailMetadataSectionDescription =>
      'Уключайце або выключайце элементы метаданых і наладжвайце іх парадак на экране падрабязнасцей. Кожны тып прылад захоўвае ўласны спіс.';

  @override
  String get detailMetadataYear => 'Год выхаду';

  @override
  String get detailMetadataParentalRating => 'Узроставы рэйтынг';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Працягласць і сезоны';

  @override
  String get detailMetadataStatus => 'Статус серыі';

  @override
  String get detailMetadataStatusSubtitle =>
      'Паказвае статус серыяла: працягваецца, завершаны або вяртаецца';

  @override
  String get detailMetadataGenres => 'Жанры';

  @override
  String get detailMetadataSeerrAvailability => 'Даступнасць у Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Паказвае статус запыту і даступнасці медыя з Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Будучыя эпізоды';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Выкарыстоўвае Sonarr і TMDB для паказу дат будучых рэлізаў';

  @override
  String get detailSections => 'Раздзелы';

  @override
  String get detailSectionsDescription =>
      'Выберыце, якія часткі паказваць на экране звестак';

  @override
  String get detailSectionsScreenDescription =>
      'Паказаны толькі тыя раздзелы, якія падтрымлівае бягучы стыль старонкі звестак. Калі схаваць раздзел, ён знікне ва ўсіх стылях, дзе ён ёсць.';

  @override
  String get detailSectionGroupHeader => 'Загаловак';

  @override
  String get detailSectionGroupSections => 'Раздзелы';

  @override
  String get detailSectionGroupPerson => 'Старонкі персон';

  @override
  String get detailSectionGroupCollection => 'Старонкі калекцый';

  @override
  String get detailSectionGroupOther => 'Іншае';

  @override
  String get detailSectionLogo => 'Лагатып';

  @override
  String get detailSectionLogoSubtitle =>
      'Калі выключана, назва паказваецца тэкстам';

  @override
  String get detailSectionTagline => 'Слоган';

  @override
  String get detailSectionPoster => 'Плакат';

  @override
  String get detailSectionVersionBadge => 'Значок версіі';

  @override
  String get detailSectionUpNext => 'Далей';

  @override
  String get detailSectionLyrics => 'Тэкст';

  @override
  String get detailSectionCast => 'Трансляваць';

  @override
  String get detailSectionCastSubtitle => 'Таксама на старонках калекцый';

  @override
  String get detailSectionCrew => 'Рэжысёры і сцэнарысты';

  @override
  String get detailSectionStudios => 'Студыі';

  @override
  String get detailSectionChapters => 'раздзелы';

  @override
  String get detailSectionExtras => 'Дадаткі';

  @override
  String get detailSectionCollections => 'Зборнікі';

  @override
  String get detailSectionMoreLikeThis => 'Яшчэ падобнае';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Таксама падобныя альбомы і выканаўцы';

  @override
  String get detailSectionMoreEpisodes => 'Яшчэ эпізоды';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'На старонках эпізодаў';

  @override
  String get detailSectionMediaInfo => 'Звесткі пра медыя';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Файл, патокі і праверка прамога прайгравання';

  @override
  String get detailSectionSeerrGenresTags => 'Жанры і тэгі';

  @override
  String get detailSectionSeerrStats => 'Статыстыка';

  @override
  String get detailSectionSeerrStreaming => 'Стрымінгавыя сэрвісы';

  @override
  String get seerrStreamingOn => 'Даступна на';

  @override
  String get detailSectionSeerrRecommendations => 'Рэкамендацыі';

  @override
  String get detailSectionSeerrSimilar => 'Падобнае';

  @override
  String get detailSectionSeerrCollection => 'Банер калекцыі';

  @override
  String get detailSectionSeerrPersonAppearances => 'Ролі';

  @override
  String get detailSectionSeerrPersonCrew => 'Удзел у здымачнай групе';

  @override
  String get detailSectionPersonPagesSubtitle => 'На старонках персон';

  @override
  String get detailSectionBiography => 'Біяграфія';

  @override
  String get detailSectionBirthplace => 'Месца нараджэння';

  @override
  String get detailSectionPersonLinks => 'Спасылкі';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB і сацыяльныя сеткі';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Паказваецца на старонках, якія стыль Minimalist перадае Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Гасцявы ўдзел';

  @override
  String get detailSectionMusicVideos => 'Музычныя відэа';

  @override
  String get detailSectionPlaylistOrder => 'Парадак у плэйлісце';

  @override
  String get detailSectionBookGenres => 'Жанры кнігі';

  @override
  String get detailSectionPhotoExif => 'Звесткі пра фота';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Далей: $date (С$season:Э$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'сёння';

  @override
  String get upcomingEpisodeTomorrow => 'Заўтра';

  @override
  String get radarrCalendarRow => 'Чаканыя фільмы (Radarr)';

  @override
  String get sonarrCalendarRow => 'Чаканыя серыялы (Sonarr)';

  @override
  String get mergedCalendarRow => 'Будучыя рэлізы';

  @override
  String get arrCalendarsRowSubtitle => 'Календары Radarr і Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Каляндар Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Каляндар Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Праз $days дня',
      many: 'Праз $days дзён',
      few: 'Праз $days дні',
      one: 'Праз $days дзень',
      zero: 'Сёння',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Кінатэатр';

  @override
  String get calendarReleaseDigital => 'Лічбавы';

  @override
  String get calendarReleasePhysical => 'Фізічны рэліз';

  @override
  String get upcomingCalendars => 'Календары будучых рэлізаў';

  @override
  String get upcomingCalendarsDescription =>
      'Выберыце, што паказваць у радках Radarr і Sonarr.';

  @override
  String get radarrCalendarShowCinema =>
      'Паказваць найбліжэйшыя рэлізы ў кінатэатрах';

  @override
  String get radarrCalendarShowDigital =>
      'Паказваць найбліжэйшыя лічбавыя рэлізы';

  @override
  String get radarrCalendarShowPhysical =>
      'Паказваць найбліжэйшыя рэлізы на носьбітах';

  @override
  String get calendarShowReleaseDate =>
      'Паказваць дату выхаду на галоўным экране';

  @override
  String get radarrCalendarHideDownloaded =>
      'Схаваць фільмы, якія ўжо ёсць на серверы';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Паказваць інфармацыю пра эпізод';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Схаваць эпізоды, якія ўжо ёсць на серверы';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Аб\'яднаць календары Sonarr і Radarr';

  @override
  String get moveUp => 'Рухацца ўверх';

  @override
  String get moveDown => 'Рухацца ўніз';

  @override
  String get buttonOrderHint =>
      'Выкарыстоўвайце стрэлкі, каб змяніць парадак. На пульце кнопкі ўлева і ўправа перамяшчаюць вылучаную кнопку. Калі выключыць кнопку, яна апусціцца ніжэй за астатнія.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Паказваецца толькі падчас сумеснага прагляду';

  @override
  String get orientationLock => 'Блакіроўка арыентацыі';

  @override
  String get fullscreen => 'Поўнаэкранны рэжым';

  @override
  String get audioBehavior => 'Аўдыё паводзіны';

  @override
  String get downmixToStereo => 'Звесці ў стэрэа';

  @override
  String get defaultAudioLanguage => 'Мова гуку па змаўчанні';

  @override
  String get fallbackAudioLanguage => 'Рэзервовая мова аўдыё';

  @override
  String get preferDefaultAudioTrack =>
      'Аддаваць перавагу стандартнай аўдыядарожцы';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Выбіраць дарожку, пазначаную ў файле як стандартную, перад падборам мовы.';

  @override
  String get preferAudioDescription =>
      'Аддаваць перавагу дарожкам з аўдыяапісаннем';

  @override
  String get preferAudioDescriptionDescription =>
      'Аддаваць перавагу дарожкам з аўдыяапісаннем замест звычайных.';

  @override
  String get autoServerDefault => 'Аўта (па змаўчанні сервера)';

  @override
  String get english => 'англійская';

  @override
  String get spanish => 'іспанскі';

  @override
  String get french => 'французскі';

  @override
  String get german => 'нямецкі';

  @override
  String get italian => 'італьянскі';

  @override
  String get portuguese => 'партугальская';

  @override
  String get japanese => 'Японскі';

  @override
  String get korean => 'карэйская';

  @override
  String get chinese => 'кітайскі';

  @override
  String get russian => 'рускі';

  @override
  String get arabic => 'арабская';

  @override
  String get hindi => 'хіндзі';

  @override
  String get dutch => 'галандскі';

  @override
  String get swedish => 'шведскі';

  @override
  String get norwegian => 'нарвежская';

  @override
  String get danish => 'дацкая';

  @override
  String get finnish => 'фінская';

  @override
  String get polish => 'польская';

  @override
  String get ac3Passthrough => 'AC3 скразны';

  @override
  String get dtsPassthrough => 'Праходжанне DTS';

  @override
  String get trueHdSupport => 'Падтрымка TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio to only to AVR; патрабуецца падтрымка прымача і зыходны трэк DTS';

  @override
  String get settingsAudioFallbackCodec => 'Аўдыязапасны кодэк';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Выберыце фармат для транскадавання шматканальнага гуку, калі зыходны паток нельга прайграць напрамую або перадаць транзітам.';

  @override
  String get transcodeAudioCodecs => 'Аўдыякодэкі для транскадзіравання';

  @override
  String get transcodeAudioCodecsDescription =>
      'Сервер пераўтварае аўдыя ў гэтых фарматах, а не адпраўляе яго без змен.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Аўтавызначэнне\n(рэкамендуецца)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(стандартна)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(толькі стэрэа)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(эканомны)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(без страт)';

  @override
  String get settingsMaxAudioChannels => 'Максімум аўдыяканалаў';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Задайце максімальную колькасць каналаў вашай аўдыясістэмы. Шматканальныя патокі звыш гэтага ліміту будуць зведзены або транскадаваны.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Аўтавызначэнне\n(стандарт абсталявання)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Мона';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Стэрэа';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Аб\'ёмны гук';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Квадрафанічны';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Аб\'ёмны гук';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Аб\'ёмны гук';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Аб\'ёмны гук';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Аб\'ёмны гук';

  @override
  String get settingsAudioPassthroughAdvanced => 'Праходжанне (пашыраны)';

  @override
  String get settingsAudioCodecPassthrough => 'Праходжанне кодэка';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Уключыце толькі тыя фарматы, якія падтрымлівае ваш AVR або HDMI.';

  @override
  String get settingsAudioEac3Passthrough => 'Праходжанне EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Транзіт ядра DTS';

  @override
  String get settingsAudioDtsHdPassthrough => 'Праходжанне DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'Прахадны';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Як сціснуты аб’ёмны гук перадаецца на тэлевізар або рэсівер.';

  @override
  String get settingsAudioDelayDecoded => 'Затрымка аўдыя (дэкадзіраванне)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Прымяняецца да кожнага відэа, калі аўдыя дэкадзіруецца на гэтай прыладзе. Пры адмоўным значэнні гук прайграваецца раней.';

  @override
  String get settingsAudioDelayPassthrough =>
      'Затрымка аўдыя (скразная перадача)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Прымяняецца да кожнага відэа, калі выкарыстоўваецца скразная перадача аўдыя на тэлевізар або рэсівер. Пры адмоўным значэнні гук прайграваецца раней.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Выключана (заўсёды дэкадаваць на гэтай прыладзе)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Аўта (з улікам падтрымкі прылады)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Уручную (выберыце фарматы ніжэй)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Ваша прылада Apple самастойна вызначае, якое аўдыя трапляе на рэсівер без змен. DTS і TrueHD заўсёды спачатку дэкадзіруюцца на прыладзе.';

  @override
  String get settingsAudioPassthroughOutput => 'Вывад скразной перадачы';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Спосаб упакоўкі бітавых патокаў для злучэння HDMI. Паспрабуйце ўпакоўшчык праграмы, калі скразная перадача на гэтай прыладзе працуе без гуку або са збоямі.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Аўтаматычна, сістэмны ўпакоўшчык (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Упакоўшчык праграмы (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Праграма (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Упакоўшчык праграмы толькі для TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Праграма (толькі TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Падыходзіць для большасці тэлевізараў і рэсівераў. Пачніце з гэтага.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Паспрабуйце гэты варыянт, калі ў аўтаматычным рэжыме скразная перадача працуе без гуку або са збоямі.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Паспрабуйце гэты варыянт, калі ў аўтаматычным рэжыме TrueHD прайграваецца без Atmos, а іншыя фарматы не запускаюцца з упакоўшчыкам праграмы.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Дэкадаваць скразную перадачу без гуку';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Калі выхад не можа прайграць дарожку са скразной перадачай і гук адсутнічае, дэкадаваць яе на гэтай прыладзе.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Зводзіць усё дэкадаванае аўдыя ў два каналы.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Скразная перадача E-AC-3, у тым ліку Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Скразная перадача DTS-HD, у тым ліку DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Скразная перадача TrueHD, у тым ліку Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'Праходжанне TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'Выяўленыя магчымасці гуку';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Пакуль няма даступнага здымка магчымасці выканання.';

  @override
  String get settingsAudioRouteLabel => 'Маршрут';

  @override
  String get settingsAudioDecodeLabel => 'Дэкадзіраваць';

  @override
  String get settingsAudioPassthroughLabel => 'Прахадны';

  @override
  String get settingsAudioHdRoute => 'Маршрут HD-аўдыё';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Дакладчык';

  @override
  String get settingsAudioRouteHeadphones => 'Навушнікі';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count кан. PCM';
  }

  @override
  String get nightMode => 'Начны рэжым';

  @override
  String get compressDynamicRange => 'Сціснуць дынамічны дыяпазон';

  @override
  String get advancedMpv => 'Пашыраны mpv';

  @override
  String get enableCustomMpvConf => 'Уключыць карыстальніцкі mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Ужыце зададзены карыстальнікам mpv.conf перад пачаткам прайгравання';

  @override
  String get unsafeAdvancedMpvOptions => 'Небяспечныя дадатковыя параметры mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Дазволіць больш шырокі набор опцый mpv. Можа парушыць паводзіны прайгравання.';

  @override
  String get hardwareDecoding => 'Апаратнае дэкадаванне';

  @override
  String get hardwareDecodingSubtitle =>
      'Можа палепшыць прадукцыйнасць, але можа выклікаць праблемы з прайграваннем на некаторых прыладах.';

  @override
  String get nextUpAndQueuing => 'Далей і ў чарзе';

  @override
  String get nextUpDisplay => 'Наступны дысплей';

  @override
  String get extended => 'Пашыраны';

  @override
  String get minimal => 'Мінімальны';

  @override
  String get nextUpTimeout => 'Наступны час чакання';

  @override
  String secondsValue(int value) {
    return '$value с';
  }

  @override
  String get mediaQueuing => 'Медыя чарга';

  @override
  String get autoQueueNextEpisodes => 'Аўтаматычная чарга наступных серый';

  @override
  String get stillWatchingPrompt => 'Усё яшчэ гляджу падказку';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Пасля $episodes эпізодаў / $hoursг';
  }

  @override
  String get resumeAndSkip => 'Узнавіць і прапусціць';

  @override
  String get resumeRewind => 'Перамотка рэзюмэ';

  @override
  String get unpauseRewind => 'Перамотка назад';

  @override
  String get fiveSeconds => '5 секунд';

  @override
  String get tenSeconds => '10 секунд';

  @override
  String get fifteenSeconds => '15 секунд';

  @override
  String get thirtySeconds => '30 секунд';

  @override
  String get skipBackLength => 'Прапусціць даўжыню спіны';

  @override
  String get skipForwardLength => 'Прапусціць даўжыню наперад';

  @override
  String get customMpvConfPath => 'Карыстальніцкі шлях mpv.conf';

  @override
  String get notSetMpvConf =>
      'Не ўстаноўлена. Moonfin паспрабуе стандартны mpv.conf у папках прыкладанняў/дадзеных.';

  @override
  String get selectMpvConf => 'Выберыце mpv.conf';

  @override
  String get pathToMpvConf => '/шлях/да/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Налады стылю (памер, колер, зрушэнне) прымяняюцца да тэкставых субтытраў (SRT, VTT, TTML). Субтытры ASS/SSA выкарыстоўваюць уласны ўбудаваны стыль, калі не выключана \"Прамое прайграванне ASS/SSA\". Растравыя субтытры (PGS, DVB, VobSub) не могуць быць перароблены.';

  @override
  String get defaultSubtitleLanguage => 'Мова субтытраў па змаўчанні';

  @override
  String get subtitleDownloadLanguages => 'Мовы загрузкі субцітраў';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Мовы для пошуку пры загрузцы субцітраў, да 5. Рэжым «Аўта» шукае адну мову, выбраную з прадвызначанай мовы субцітраў або з відэа.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Пераважная мова дадатковых субцітраў';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Паказваць адначасова другую дарожку субцітраў. Пасля гэтага меню субцітраў спачатку будзе запытваць асноўную або дадатковую дарожку';

  @override
  String get defaultToNoSubtitles => 'Па змаўчанні няма субтытраў';

  @override
  String get turnOffSubtitlesByDefault => 'Выключыць субтытры па змаўчанні';

  @override
  String get subtitleSize => 'Памер субтытраў';

  @override
  String get primarySubtitleSlot => 'Асноўная дарожка';

  @override
  String get secondarySubtitleSlot => 'Дадатковая дарожка';

  @override
  String get secondarySubtitleTrack => 'Дадатковыя субцітры';

  @override
  String get secondaryDelayAdjustment =>
      'Карэкцыя затрымкі дадатковых субцітраў';

  @override
  String decreaseValue(String setting) {
    return 'Паменшыць «$setting»';
  }

  @override
  String increaseValue(String setting) {
    return 'Павялічыць «$setting»';
  }

  @override
  String get textFillColor => 'Колер запаўнення тэкстам';

  @override
  String get backgroundColor => 'Колер фону';

  @override
  String get textStrokeColor => 'Колер абводкі тэксту';

  @override
  String get subtitleCustomization => 'Налада субтытраў';

  @override
  String get subtitleCustomizationDescription => 'Наладзьце выгляд субтытраў';

  @override
  String get subtitleMode => 'Рэжым субтытраў';

  @override
  String get subtitleModeFlagged => 'Пазначаныя';

  @override
  String get subtitleModeAlways => 'Заўсёды';

  @override
  String get subtitleModeForeign => 'Замежныя';

  @override
  String get subtitleModeForced => 'Прымусовыя';

  @override
  String get subtitleModeFlaggedDescription =>
      'Прайграе дарожкі, пазначаныя ў метаданых медыяфайла як «default» або «forced».';

  @override
  String get subtitleModeAlwaysDescription =>
      'Аўтаматычна загружае і паказвае субтытры пры кожным запуску відэа.';

  @override
  String get subtitleModeForeignDescription =>
      'Аўтаматычна ўключае субтытры, калі стандартная аўдыядарожка на замежнай мове.';

  @override
  String get subtitleModeForcedDescription =>
      'Загружае толькі субтытры з яўнай пазнакай forced у метаданых.';

  @override
  String get subtitleModeNoneDescription =>
      'Цалкам адключае аўтаматычную загрузку субтытраў.';

  @override
  String get fallbackSubtitleLanguage => 'Рэзервовая мова субтытраў';

  @override
  String get subtitleStream => 'Паток субтытраў';

  @override
  String get subtitlePreviewText =>
      'Хуткая бурая лісіца пераскоквае лянівага сабаку';

  @override
  String get verticalOffset => 'Вертыкальнае зрушэнне';

  @override
  String get pgsDirectPlay => 'Прамая гульня PGS';

  @override
  String get directPlayPgsSubtitles => 'Прамое прайграванне субтытраў PGS';

  @override
  String get assSsaDirectPlay => 'Прамая гульня ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Прамое прайграванне субтытраў ASS/SSA';

  @override
  String get white => 'Белы';

  @override
  String get black => 'Чорны';

  @override
  String get yellow => 'Жоўты';

  @override
  String get green => 'Зялёны';

  @override
  String get cyan => 'Блакітны';

  @override
  String get red => 'Чырвоны';

  @override
  String get transparent => 'Празрысты';

  @override
  String get semiTransparentBlack => 'Напаўпразрысты чорны';

  @override
  String get semiTransparentWhite => 'Паўпразрысты белы';

  @override
  String get lightGray => 'Светла-шэры';

  @override
  String get darkGray => 'Цёмна-шэры';

  @override
  String get blue => 'Сіні';

  @override
  String get magenta => 'Пурпурны';

  @override
  String get global => 'Глабальны';

  @override
  String get desktop => 'Працоўны стол';

  @override
  String get mobile => 'Мабільны';

  @override
  String get tv => 'тэлевізар';

  @override
  String loadedProfileSettings(String profile) {
    return 'Загружаны налады профілю $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Не ўдалося загрузіць налады профілю $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Лакальныя налады сінхранізаваны з профілем $profile.';
  }

  @override
  String get syncing => 'Сінхранізацыя...';

  @override
  String resetProfileTitle(String profile) {
    return 'Скінуць профіль «$profile»?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Гэта выдаліць профіль «$profile» з сервера і верне ўсе сінхранізаваныя налады на гэтай прыладзе да прадвызначаных значэнняў.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Гэта выдаліць усе захаваныя профілі з сервера і верне ўсе сінхранізаваныя налады на гэтай прыладзе да прадвызначаных значэнняў.';

  @override
  String profileReset(String profile) {
    return 'Профіль «$profile» скінуты да прадвызначаных значэнняў.';
  }

  @override
  String get resetRatingsTitle => 'Скінуць налады рэйтынгаў?';

  @override
  String get resetRatingsDescription =>
      'Гэта верне ўсе налады рэйтынгаў да прадвызначаных значэнняў, у тым ліку спіс крыніц і парадак іх паказу.';

  @override
  String get ratingsReset =>
      'Налады рэйтынгаў скінуты да прадвызначаных значэнняў.';

  @override
  String failedToResetProfile(String profile) {
    return 'Не ўдалося скінуць профіль «$profile».';
  }

  @override
  String get profileSyncHidden => 'Сінхранізацыя профілю схавана';

  @override
  String get enablePluginSyncDescription =>
      'Уключыце сінхранізацыю плагіна сервера ў наладах плагіна, каб паказаць тут элементы кіравання профілем.';

  @override
  String get quality => 'Якасць';

  @override
  String get defaultDownloadQuality => 'Якасць загрузкі па змаўчанні';

  @override
  String get network => 'Сетка';

  @override
  String get wifiOnlyDownloads => 'Спампоўкі толькі па Wi-Fi';

  @override
  String get tvOfflineDownloads => 'Уключыць афлайн-загрузкі';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Паказваць дзеянні загрузкі на старонках элементаў';

  @override
  String get reportDownloadsActivity => 'Паказваць спампоўкі на серверы';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Дазволіць адміністратару сервера бачыць вашы транскадаваныя спампоўкі на панэлі кіравання';

  @override
  String get onlyDownloadOnWifi =>
      'Спампоўвайце толькі пры падключэнні да Wi-Fi';

  @override
  String get storage => 'Захоўванне';

  @override
  String get storageUsed => 'Сховішча выкарыстоўваецца';

  @override
  String get manage => 'Кіраваць';

  @override
  String get calculating => 'Разлік...';

  @override
  String get downloadLocation => 'Месцазнаходжанне спампоўкі';

  @override
  String get defaultLabel => 'Па змаўчанні';

  @override
  String get sdCard => 'SD-карта';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android дазваляе Moonfin запісваць толькі ва ўласныя папкі, а на гэтай прыладзе няма здымнага назапашвальніка. Уключыце вышэй опцыю «Захоўваць у папку „Загрузкі“», каб іншыя праграмы мелі доступ да загрузак.';

  @override
  String get saveToDownloadsFolder => 'Захаваць у папку \"Спампоўкі\".';

  @override
  String get downloadsVisibleToOtherApps =>
      'Спампоўкі/Moonfin — бачныя іншым праграмам';

  @override
  String get dangerZone => 'Небяспечная зона';

  @override
  String get clearAllDownloads => 'Ачысціць усе спампоўкі';

  @override
  String get original => 'Арыгінал';

  @override
  String get changeDownloadLocation => 'Змяніць месца загрузкі';

  @override
  String get changeDownloadLocationDescription =>
      'Новыя спампоўкі будуць захаваны ў выбраную папку. Існуючыя спампоўкі застануцца ў іх бягучым месцы, і імі можна кіраваць у наладах сховішча.';

  @override
  String get confirm => 'Пацвердзіць';

  @override
  String get cannotWriteToFolder =>
      'Немагчыма запісаць у выбраную папку. Выберыце іншае месца або дайце дазвол на захоўванне.';

  @override
  String get saveToDownloadsFolderQuestion => 'Захаваць у папку \"Спампоўкі\"?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Спампаваныя мультымедыя будуць захаваны ў Downloads/Moonfin на вашай прыладзе. Гэтыя файлы будуць бачныя для іншых праграм, такіх як галерэя або музычны прайгравальнік.\n\nІснуючыя спампоўкі застануцца ў іх бягучым месцы.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Транскадзіраванне: час да завяршэння недаступны';

  @override
  String get enable => 'Уключыць';

  @override
  String get clearAllDownloadsWarning =>
      'Гэта прывядзе да выдалення ўсіх спампаваных мультымедыя, і дзеянне нельга адмяніць.';

  @override
  String get clearAll => 'Ачысціць усе';

  @override
  String get navigationStyle => 'Стыль навігацыі';

  @override
  String get topBar => 'Верхняя панэль';

  @override
  String get leftSidebar => 'Левая бакавая панэль';

  @override
  String get showShuffleButton => 'Паказаць кнопку перамешвання';

  @override
  String get showGenresButton => 'Паказаць кнопку жанраў';

  @override
  String get showFavoritesButton => 'Паказаць кнопку \"Выбранае\".';

  @override
  String get showLiveTvButton => 'Паказваць кнопку «Прамы эфір»';

  @override
  String get showDownloadsButton => 'Паказваць кнопку «Загрузкі»';

  @override
  String get showLibrariesInButton =>
      'Паказаць бібліятэкі на панэлі інструментаў';

  @override
  String get showLibrariesIndividually => 'Паказваць бібліятэкі асобна';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Паказваць кожную бібліятэку асобнай кнопкай на панэлі навігацыі замест меню «Бібліятэкі»';

  @override
  String get navbarAlwaysExpanded =>
      'Заўсёды паказваць подпісы панэлі навігацыі';

  @override
  String get showSeerrButton => 'Паказваць кнопку Seerr';

  @override
  String get navbarOpacity => 'Непразрыстасць панэлі навігацыі';

  @override
  String get navbarColor => 'Колер панэлі навігацыі';

  @override
  String get mediaBarOverlayColor => 'Колер накладання';

  @override
  String get mediaBarOverlayOpacity => 'Непразрыстасць накладання';

  @override
  String get gray => 'Шэры';

  @override
  String get darkBlue => 'Цёмна-сіні';

  @override
  String get purple => 'Фіялетавы';

  @override
  String get teal => 'Чыркаваты';

  @override
  String get navy => 'ваенна-марскі флот';

  @override
  String get charcoal => 'драўняны вугаль';

  @override
  String get brown => 'Карычневы';

  @override
  String get darkRed => 'Цёмна-чырвоны';

  @override
  String get darkGreen => 'Цёмна-зялёны';

  @override
  String get slate => 'Шыфер';

  @override
  String get indigo => 'Індыга';

  @override
  String get libraryDisplay => 'Дысплей бібліятэкі';

  @override
  String get posterLabel => 'Плакат';

  @override
  String get thumbnailLabel => 'Мініяцюра';

  @override
  String get bannerLabel => 'Расцяжка';

  @override
  String get overridePerLibrarySettings =>
      'Перавызначэнне налад для кожнай бібліятэкі';

  @override
  String get applyImageTypeToAllLibraries =>
      'Прымяніць тып выявы да ўсіх бібліятэк';

  @override
  String get multiServerLibraries => 'Мультысерверныя бібліятэкі';

  @override
  String get showLibrariesFromAllServers =>
      'Паказаць бібліятэкі з усіх падлучаных сервераў';

  @override
  String get mergeLibrariesByType =>
      'Аб\'ядноўваць бібліятэкі фільмаў і серыялаў';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Калі ўключаны бібліятэкі з некалькіх сервераў, паказваць адну бібліятэку «Фільмы» і адну «Серыялы» для ўсіх сервераў. Назва, якая ёсць на некалькіх серверах, паказваецца адзін раз.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На $count серверах',
      many: 'На $count серверах',
      few: 'На $count серверах',
      one: 'На $count серверы',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Не зменена на: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Нядаўна дададзенае і новыя рэлізы';

  @override
  String get hideWatchedInRecentRows => 'Схаваць прагледжанае';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Хаваць прагледжаны кантэнт з радкоў «Нядаўна дададзенае» і «Нядаўна выпушчанае» на галоўнай.';

  @override
  String get mergeRecentRowsByType => 'Аб’ядноўваць нядаўнія радкі па тыпе';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Аб’яднаць асобныя бібліятэкі аднаго тыпу для радкоў «Нядаўна дададзеныя» і «Нядаўнія рэлізы» на галоўнай старонцы.';

  @override
  String get libraryView => 'Выгляд бібліятэкі';

  @override
  String get libraryStyle => 'Стыль відэабібліятэкі';

  @override
  String get libraryStyleDescription =>
      '«Класічны» — зыходны загаловак з кнопкамі-значкамі. «Сучасны» аб\'ядноўвае пошук і падпісаныя кнопкі сартавання, групоўкі і фільтрацыі на адной панэлі. «Замацаваны» пераносіць элементы кіравання і літары на бакавую панэль.';

  @override
  String get libraryStyleDescriptionPhone =>
      '«Класічны» — зыходны загаловак з кнопкамі-значкамі. «Сучасны» дадае падпісаныя кнопкі сартавання, групоўкі і фільтрацыі пад пошукам. «Замацаваны» размяшчае элементы кіравання на панэлі ўнізе экрана.';

  @override
  String get libraryStyleClassic => 'Класічны';

  @override
  String get libraryStyleModern => 'Сучасны';

  @override
  String get libraryStyleDocked => 'Замацаваная';

  @override
  String get bookLibraryStyle => 'Стыль бібліятэкі кніг';

  @override
  String get bookLibraryStyleDescription =>
      '«Класічны» — арыгінальныя паліцы пад рэкамендаванай кнігай. «Чытальная зала» пачынаецца з буйных картак таго, што вы чытаеце. «Кнігарня» адлюстроўвае ўсю бібліятэку ў выглядзе сеткі.';

  @override
  String get bookLibraryStyleClassic => 'Класічны';

  @override
  String get bookLibraryStyleReadingRoom => 'Чытальная зала';

  @override
  String get bookLibraryStyleBookstore => 'Кнігарня';

  @override
  String get musicLibraryStyle => 'Стыль музычнай бібліятэкі';

  @override
  String get musicLibraryStyleDescription =>
      '«Класічны» — арыгінальныя радкі пад карткай «Вярнуцца да нядаўняга». «Хуткі доступ» пачынаецца з сеткі вашых нядаўніх альбомаў і плэйлістаў. «Імерсіўны» адкрываецца альбомам, які вы зараз слухаеце.';

  @override
  String get musicLibraryStyleClassic => 'Класічны';

  @override
  String get musicLibraryStyleQuickAccess => 'Хуткі доступ';

  @override
  String get musicLibraryStyleImmersive => 'Імерсіўны';

  @override
  String get jumpBackIn => 'Працягнуць праслухоўванне';

  @override
  String get yourPlaylists => 'Вашы плэйлісты';

  @override
  String get fromThisAlbum => 'З гэтага альбома';

  @override
  String get searchMusic => 'Пошук музыкі';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count серыі',
      many: '$count серый',
      few: '$count серыі',
      one: '$count серыя',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return 'У працэсе: $count';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Прагледзець усе назвы ($count)',
      many: 'Прагледзець усе назвы ($count)',
      few: 'Прагледзець усе назвы ($count)',
      one: 'Прагледзець усе назвы ($count)',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Пошук кніг';

  @override
  String get libraryShowLabel => 'Паказваць';

  @override
  String get libraryAToZ => 'А–Я';

  @override
  String get libraryJumpToLetter => 'Перайсці да літары';

  @override
  String get groupItemsIntoCollections => 'Групаваць элементы ў калекцыі';

  @override
  String get hideCollectionAssociatedItems =>
      'Хаваць элементы бібліятэкі, звязаныя з калекцыямі, пры праглядзе бібліятэк';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Заўвага пра групаванне бібліятэкі';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Каб выкарыстоўваць гэтую наладу, пераканайцеся, што ў наладах адлюстравання вашай бібліятэкі на серверы Jellyfin або Emby ўключаны параметры «Групаваць фільмы ў калекцыі» і/або «Групаваць серыялы ў калекцыі».';

  @override
  String get libraryVisibility => 'Бачнасць бібліятэкі';

  @override
  String get libraryVisibilityDescription =>
      'Пераключыць бачнасць хатняй старонкі для кожнай бібліятэкі. Перазапусціце Moonfin, каб змены ўступілі ў сілу.';

  @override
  String get showInNavigation => 'Паказаць у навігацыі';

  @override
  String get showInLatestMedia => 'Паказаць у апошніх СМІ';

  @override
  String get libraryOrder => 'Парадак бібліятэк';

  @override
  String get libraryOrderSubtitle => 'Выберыце парадак вашых бібліятэк';

  @override
  String get libraryOrderDescription =>
      'Вашы бібліятэкі адлюстроўваюцца ў гэтым парадку ў раздзеле «Мае медыя», у радках нядаўна дададзеных і на панэлі навігацыі. Парадак захоўваецца ў вашым уліковым запісе на серверы, таму яго выкарыстоўваюць і іншыя праграмы, у якія вы ўвойдзеце.';

  @override
  String get libraryOrderTvHint =>
      'Націскайце ўлева або ўправа, каб перамясціць вылучаную бібліятэку.';

  @override
  String get libraryOrderSaveFailed =>
      'Не атрымалася захаваць парадак бібліятэк';

  @override
  String get sourceLibraries => 'Бібліятэкі зыходных кодаў';

  @override
  String get sourceCollections => 'Калекцыі крыніц';

  @override
  String get excludedGenres => 'Выключаныя жанры';

  @override
  String get selectAll => 'Выбраць усе';

  @override
  String itemsSelected(int count) {
    return '$count выбраны';
  }

  @override
  String get mediaBar => 'Панэль медыя';

  @override
  String get mediaSources => 'Крыніцы СМІ';

  @override
  String get behavior => 'Паводзіны';

  @override
  String get seconds => 'секунд';

  @override
  String get mediaBarMode => 'Стыль медыябара';

  @override
  String get mediaBarModeDescription =>
      'Выбірайце паміж рознымі стылямі медыяпанэлі або адключайце медыяпанэль';

  @override
  String get peekHomeRows => 'Паказваць край радкоў «Галоўнай»';

  @override
  String get peekHomeRowsDescription =>
      'Паказваць верхнюю палову першага радка ўздоўж ніжняга краю медыяпанэлі';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'МакД';

  @override
  String get mediaBarModeOff => 'Выкл.';

  @override
  String get mediaBarModeBookshelf => 'Кніжная паліца';

  @override
  String get mediaBarModeGallery => 'Галерэя';

  @override
  String get mediaBarModeBanner => 'Расцяжка';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Уключыць медыяпанэль';

  @override
  String get showFeaturedContentSlideshow =>
      'Паказваць слайд-шоу абранага змесціва на галоўнай старонцы';

  @override
  String get contentType => 'Тып кантэнту';

  @override
  String get mediaBarSourceType => 'Крыніца';

  @override
  String get mediaBarSourceRandom => 'Выпадковае';

  @override
  String get mediaBarSortOrder => 'Парадак сартавання';

  @override
  String get mediaBarSortOrderDescription =>
      'Парадак паказу выбраных слайдаў у медыяпанэлі';

  @override
  String get mediaBarSortDefault => 'Парадак крыніцы';

  @override
  String get mediaBarSortRandom => 'Выпадковае';

  @override
  String get mediaBarSortDateAddedNewest => 'Дата дадання (спачатку новыя)';

  @override
  String get mediaBarSortDateAddedOldest => 'Дата дадання (спачатку старыя)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Дата выхаду (спачатку новыя)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Дата выхаду (спачатку старыя)';

  @override
  String get mediaBarNewReleaseBanner => 'Банер навінак';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Колькі часу пасля выхаду эпізод лічыцца новым.';

  @override
  String get mediaBarNewSeries => 'Новы серыял';

  @override
  String get mediaBarNewSeason => 'Новы сезон';

  @override
  String get mediaBarNewEpisode => 'Новы эпізод';

  @override
  String get mediaBarNewEpisodes => 'Новыя эпізоды';

  @override
  String get mediaBarNewMovie => 'Новы фільм';

  @override
  String get mediaBarNewReleasesSection => 'Новыя рэлізы';

  @override
  String get mediaBarSourceNewReleasesAll => 'Новыя рэлізы';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Пазначаць новыя серыялы, сезоны, эпізоды і фільмы.';

  @override
  String get mediaBarNewReleaseKinds => 'Пазнакі';

  @override
  String get mediaBarNewEpisodeDays => 'Перыяд навізны эпізода';

  @override
  String get mediaBarNewMovieDays => 'Перыяд навізны фільма';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Як доўга фільм лічыцца новым пасля выхаду. Кінатэатральныя фільмы часта трапляюць на серверы праз некаторы час пасля прэм\'еры, таму задайце большы тэрмін, чым для эпізодаў.';

  @override
  String get mediaBarNewMovieDetail => 'Паказваць слоган';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Пад пазнакай «Новы фільм» паказваць яго слоган. Калі слогана няма, паказваецца толькі пазнака.';

  @override
  String get mediaBarFollowedFirst => 'Спачатку пачатыя серыялы';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Спачатку паказваюцца серыялы, якія вы пачалі глядзець або дадалі ў абранае.';

  @override
  String get moviesAndTvShows => 'Фільмы і тэлеперадачы';

  @override
  String get moviesOnly => 'Толькі фільмы';

  @override
  String get tvShowsOnly => 'Толькі тэлеперадачы';

  @override
  String get itemCount => 'Колькасць прадметаў';

  @override
  String get noneSelected => 'Нічога не выбрана';

  @override
  String get noneExcluded => 'Нічога не выключана';

  @override
  String get autoAdvance => 'Аўтаматычнае прасоўванне';

  @override
  String get autoAdvanceSlides => 'Аўтаматычны пераход да наступнага слайда';

  @override
  String get autoAdvanceInterval => 'Інтэрвал аўтаматычнага прасоўвання';

  @override
  String get trailerPreview => 'Папярэдні прагляд трэйлера';

  @override
  String get autoPlayTrailers =>
      'Аўтаматычнае прайграванне трэйлераў на панэлі мультымедыя праз 3 секунды';

  @override
  String get trailerAudio => 'Гук трэйлераў';

  @override
  String get enableTrailerAudio => 'Уключыць гук трэйлераў у медыяпанэлі';

  @override
  String get trailerVolume => 'Гучнасць трэйлераў';

  @override
  String get trailerVolumeDescription =>
      'Гучнасць прайгравання трэйлераў на медыяпанэлі';

  @override
  String get trailerCaptions => 'Субцітры да трэйлераў';

  @override
  String get trailerCaptionsDescription =>
      'Паказваць субцітры ў трэйлерах YouTube';

  @override
  String get episodePreview => 'Папярэдні прагляд эпізоду';

  @override
  String get mediaPreview => 'Папярэдні прагляд мультымедыя';

  @override
  String get episodePreviewDescription =>
      'Прайграванне 30-секунднага ўбудаванага папярэдняга прагляду на картах у фокусе, пры навядзенні курсора або пры доўгім націску';

  @override
  String get mediaPreviewDescription =>
      'Прайграванне 30-секунднага ўбудаванага папярэдняга прагляду на картах у фокусе, пры навядзенні курсора або пры доўгім націску';

  @override
  String get previewAudio => 'Папярэдні прагляд аўдыя';

  @override
  String get enablePreviewAudio =>
      'Уключыце гук для папярэдняга прагляду трэйлераў і серый';

  @override
  String get previewVolume => 'Гучнасць папярэдняга прагляду';

  @override
  String get previewVolumeDescription =>
      'Наколькі гучна прайграваецца папярэдні прагляд на картках';

  @override
  String get latestMedia => 'Апошнія медыя';

  @override
  String get recentlyReleased => 'Нядаўна выпушчаны';

  @override
  String get recentlyReleasedSeriesType =>
      'Сартаванне нядаўна выпушчаных серыялаў';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Сартаваць радкі нядаўна выпушчаных серыялаў на галоўнай старонцы па даце выхаду серыяла, апошняга сезона або апошняга эпізоду';

  @override
  String get myMedia => 'Мае СМІ';

  @override
  String get myMediaSmall => 'Мае мультымедыя (маленькія)';

  @override
  String get continueWatching => 'Працягнуць прагляд';

  @override
  String get resumeAudio => 'Узнавіць гук';

  @override
  String get resumeBooks => 'Рэзюмэ Кнігі';

  @override
  String get activeRecordings => 'Актыўныя запісы';

  @override
  String get playlists => 'Плэйлісты';

  @override
  String get liveTV => 'Жывое тэлебачанне';

  @override
  String get favoriteChannels => 'Абраныя каналы';

  @override
  String get resetToDefaults => 'Скінуць налады па змаўчанні';

  @override
  String get homeRowPosterSize => 'Памер плаката Home Row';

  @override
  String get configureImageTypeForEachRow =>
      'Наладзьце тып выявы для кожнага ўключанага хатняга радка';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Аб\'яднаць Працягнуць прагляд і Далей';

  @override
  String get combineBothRows =>
      'Аб\'яднайце абодва шэрагу ў адну хатнюю секцыю';

  @override
  String get continueWatchingDefaultAction => 'Дзеянне па змаўчанні';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Што адбываецца пры выбары элемента з раздзелаў «Працягнуць прагляд» або «Далей»';

  @override
  String get goToDetailsScreen => 'Перайсці да падрабязнасцей';

  @override
  String get playImmediately => 'Прайграць адразу';

  @override
  String get nextUpMaxDays => 'Максімум дзён у радку «Далей»';

  @override
  String get nextUpMaxDaysDescription =>
      'Як доўга серыял застаецца ў «Далей» пасля апошняга прагляду';

  @override
  String daysValue(int days) {
    return '$days дзён';
  }

  @override
  String get fullScreenRows => 'Разгорнутыя радкі галоўнай';

  @override
  String get fullScreenRowsDescription =>
      'Паказваць не больш за адзін радок галоўнай на экран';

  @override
  String get homeRowsPadding => 'Водступ радкоў';

  @override
  String get homeRowsPaddingDescription =>
      'Наладзьце водступы паміж радкамі на галоўнай старонцы';

  @override
  String get homeRowsPaddingClassic => 'Водступ класічных радкоў';

  @override
  String get homeRowsPaddingModern => 'Водступ сучасных радкоў';

  @override
  String get homeRowsGenresAndStudios => 'Жанры і студыі';

  @override
  String get homeRowsExternalLists => 'Знешнія спісы';

  @override
  String get homeRowsStreamingServices => 'Стрымінгавыя сэрвісы';

  @override
  String get perRowSettings => 'Налады для кожнага радка';

  @override
  String get autoLogin => 'Аўтаматычны ўваход';

  @override
  String get lastUser => 'Апошні карыстальнік';

  @override
  String get currentUser => 'Бягучы карыстальнік';

  @override
  String get alwaysAuthenticate => 'Заўсёды правяраць сапраўднасць';

  @override
  String get requirePasswordWithToken =>
      'Патрабаваць пароль нават з захаваным маркерам';

  @override
  String get confirmExit => 'Пацвердзіце выхад';

  @override
  String get showConfirmationBeforeExiting =>
      'Паказаць пацвярджэнне перад выхадам';

  @override
  String get blockContentWithRatings =>
      'Блакіраваць кантэнт з наступнымі рэйтынгамі:';

  @override
  String get noContentRatingsFound =>
      'На гэтым серверы пакуль не знойдзены рэйтынгі кантэнту.';

  @override
  String get couldNotLoadServerRatings =>
      'Не атрымалася загрузіць рэйтынгі сервера. Паказваюцца толькі захаваныя ацэнкі.';

  @override
  String get couldNotRefreshRatings =>
      'Не ўдалося абнавіць рэйтынгі з сервера. Паказ захаваных рэйтынгаў.';

  @override
  String get enablePinCode => 'Уключыць PIN-код';

  @override
  String get pinSynced => 'PIN сінхранізаваны';

  @override
  String get pinResetFailed =>
      'Не ўдалося скінуць PIN-код на серверы. Калі ён усё яшчэ ўсталяваны, папрасіце адміністратара сервера выдаліць яго.';

  @override
  String get requirePinToAccess =>
      'Патрабуйце PIN-код для доступу да ўліковага запісу';

  @override
  String get changePin => 'Змяніць PIN-код';

  @override
  String get setNewPinCode => 'Усталюйце новы PIN-код';

  @override
  String get removePin => 'Выдаліць PIN-код';

  @override
  String get removePinProtection => 'Зняць абарону PIN-кодам';

  @override
  String get screensaver => 'Застаўка';

  @override
  String get inAppScreensaver => 'Застаўка ў праграме';

  @override
  String get enableBuiltInScreensaver => 'Уключыць убудаваную застаўку';

  @override
  String get mode => 'Рэжым';

  @override
  String get libraryArt => 'Бібліятэчнае мастацтва';

  @override
  String get logo => 'Лагатып';

  @override
  String get clock => 'Гадзіннік';

  @override
  String get timeout => 'Тайм-аўт';

  @override
  String minutesShort(int minutes) {
    return '$minutes мін';
  }

  @override
  String get dimmingLevel => 'Узровень зацямнення';

  @override
  String get screensaverDuringAudio => 'Паказваць падчас музыкі і аўдыякніг';

  @override
  String get screensaverDuringAudioDescription =>
      'Дазваляць запуск застаўкі падчас прайгравання аўдыя, каб вокладка не заставалася на экране гадзінамі.';

  @override
  String get sleepAfterIdle => 'Дазваляць ТБ засынаць праз';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Закрыць Moonfin праз гэты час без націскання кнопак, каб уключыліся ўласныя застаўка і таймер сну вашага ТБ. Усё, што стаіць на паўзе, спачатку спыняецца, каб захавалася пазіцыя прайгравання.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Праз гэты час без націскання кнопак экран пяройдзе да застаўкі і налад сну Apple TV. Moonfin застанецца адкрытым, таму вы працягнеце з таго ж месца, дзе спыніліся.';

  @override
  String get maxAgeRating => 'Максімальны ўзроставы рэйтынг';

  @override
  String get any => 'Любая';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Патрабаваць узроставы рэйтынг';

  @override
  String get onlyShowRatedContent => 'Паказваць толькі ацэнены кантэнт';

  @override
  String get displayClockDuringScreensaver =>
      'Паказаць гадзіннік падчас застаўкі';

  @override
  String get clockModeStatic => 'Нерухомы';

  @override
  String get clockModeBouncing => 'Скачучы';

  @override
  String get screensaverGeneralSettings => 'Агульныя налады';

  @override
  String get screensaverVisualComponents => 'Візуальныя кампаненты';

  @override
  String get screensaverLibraryContent => 'Змесціва бібліятэк';

  @override
  String get screensaverBackdrop => 'Фон';

  @override
  String get screensaverBackdropBlack => 'Чорны';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Спакойны';

  @override
  String get screensaverBackdropNeonPulse => 'Неонавы імпульс';

  @override
  String get screensaverBackdropAurora => 'Аўрора';

  @override
  String get screensaverAdditionalComponent => 'Дадатковы кампанент';

  @override
  String get screensaverComponentMoonfinLogo => 'Лагатып Moonfin';

  @override
  String get screensaverComponentRunner => 'Бягун';

  @override
  String get screensaverComponentMovement => 'Рух элемента';

  @override
  String get screensaverComponentPosition => 'Размяшчэнне элемента';

  @override
  String get screensaverComponentSize => 'Памер элемента';

  @override
  String get screensaverSourceLibrariesDefault => 'Усе (прадвызначана)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (крытыкі)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (аўдыторыя)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Метакрытыка';

  @override
  String get metacriticUser => 'Metacritic (Карыстальнік)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Рэйтынг супольнасці';

  @override
  String get ratings => 'Ацэнкі';

  @override
  String get additionalRatings => 'Дадатковыя рэйтынгі';

  @override
  String get mdblistWatchingNow => 'Глядзяць на MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return 'Глядзяць: $count';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return 'Зараз глядзяць: $users · фільмаў: $movies · серыялаў: $shows';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return 'Сёння глядзелі: $users · фільмаў: $movies · серыялаў: $shows';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Паказаць рэйтынгі MDBList і TMDB';

  @override
  String get ratingLabels => 'Рэйтынгавыя этыкеткі';

  @override
  String get showLabelsNextToIcons =>
      'Паказваць меткі побач са значкамі адзнак';

  @override
  String get ratingBadges => 'Рэйтынгавыя значкі';

  @override
  String get showDecorativeBadges =>
      'Паказваць дэкаратыўныя значкі за адзнакамі';

  @override
  String get episodeRatings => 'Рэйтынгі эпізодаў';

  @override
  String get showRatingsOnEpisodes => 'Паказваць рэйтынгі па асобных серыях';

  @override
  String get ratingSources => 'Крыніцы рэйтынгу';

  @override
  String get ratingSourcesDescription =>
      'Уключыце і змяніце парадак крыніц рэйтынгаў, паказаных ва ўсім дадатку';

  @override
  String get pluginDetected => 'Убудова выяўлены';

  @override
  String get pluginNotDetected => 'Плагін не выяўлены';

  @override
  String get pluginNotDetectedDescription =>
      'Серверны плагін зараз не выяўлены. Лакальныя налады па-ранейшаму выкарыстоўваюць свае захаваныя значэнні або ўбудаваныя значэнні па змаўчанні.';

  @override
  String get moonbaseAddress => 'Адрас Moonbase';

  @override
  String get pluginConnected => 'Падключана';

  @override
  String pluginConnectedVersion(String version) {
    return 'Падключана, версія $version';
  }

  @override
  String get pluginSyncOn => 'Сінхранізацыя ўключана';

  @override
  String get pluginSyncOff => 'Сінхранізацыя выключана';

  @override
  String get syncProfileDescription =>
      'Гэтая прылада сінхранізуецца з выбраным профілем, пакуль вы не выбераце іншы.';

  @override
  String get profileAppliesEverywhere => 'Ужываецца ўсюды';

  @override
  String get profileOverridesGlobal => 'Перавызначае агульныя';

  @override
  String get profileThisDevice => 'Гэтая прылада';

  @override
  String get profileLoad => 'Загрузіць';

  @override
  String get profileLoadSubtitle => 'З сервера на гэтую прыладу';

  @override
  String get profileSaveSubtitle => 'З гэтай прылады на сервер';

  @override
  String resetNamedProfile(String profile) {
    return 'Скінуць профіль «$profile»';
  }

  @override
  String get recentRequests => 'Апошнія запыты';

  @override
  String get recentlyAdded => 'Нядаўна дададзены';

  @override
  String get trending => 'У трэндзе';

  @override
  String get popularMovies => 'Папулярныя фільмы';

  @override
  String get movieGenres => 'Жанры фільмаў';

  @override
  String get upcomingMovies => 'Будучыя фільмы';

  @override
  String get studios => 'Студыі';

  @override
  String get popularSeries => 'Папулярныя серыялы';

  @override
  String get seriesGenres => 'Жанры серыялаў';

  @override
  String get upcomingSeries => 'Будучыя серыі';

  @override
  String get networks => 'Сеткі';

  @override
  String get tags => 'Тэгі';

  @override
  String get genresAndTags => 'Жанры і тэгі';

  @override
  String get seerrDiscoveryRows => 'Радкі агляду Seerr';

  @override
  String get seerrDiscoverSliders => 'Слайдары агляду Seerr';

  @override
  String get yourWatchlist => 'Ваш спіс прагляду';

  @override
  String get resetRowsToDefaults => 'Скінуць радкі да значэнняў па змаўчанні';

  @override
  String get enableSeerr => 'Уключыць Seerr';

  @override
  String get showSeerrInNavigation =>
      'Паказаць Seerr у навігацыі (патрабуецца плагін сервера)';

  @override
  String get seerrUnavailable =>
      'Недаступна, таму што падтрымка плагіна сервера Seerr адключана.';

  @override
  String get nsfwFilter => 'Фільтр NSFW';

  @override
  String get hideAdultContent => 'Схаваць змесціва для дарослых у выніках';

  @override
  String get showMissingCollectionItems =>
      'Паказваць адсутныя элементы калекцыі';

  @override
  String get showMissingCollectionItemsDesc =>
      'Уключаць адсутныя элементы на старонках калекцый';

  @override
  String get showSeerrAvailabilityBadges =>
      'Паказваць значкі даступнасці Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Паказваць статус Seerr на постэрах і сезонах па ўсёй праграме';

  @override
  String get seerrBadgeStyle => 'Стыль значкоў';

  @override
  String get seerrBadgeStyleDescription =>
      '«Значок» паказвае кропку Seerr у куце. «Банер» выводзіць статус уздоўж верхняга краю постэра.';

  @override
  String get seerrBadgeStyleBadge => 'Значок';

  @override
  String get seerrNotificationsSection => 'Апавяшчэнні';

  @override
  String get seerrNotifyNewRequestsTitle => 'Апавяшчэнні пра новыя запыты';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Паведамляць, калі хтосьці адпраўляе запыт';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Абнаўленні запытаў';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Ухвалена, адхілена і дададзена ў вашу бібліятэку';

  @override
  String get seerrNotifyIssuesTitle => 'Абнаўленні праблем';

  @override
  String get seerrNotifyIssuesSubtitle => 'Новыя праблемы, адказы і рашэнні';

  @override
  String get seerrNotifyNewMediaTitle => 'Дададзены новы кантэнт';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Усё новае, што дадаецца ў бібліятэку сервера';

  @override
  String get seerrTestNotification => 'Адправіць тэставае апавяшчэнне';

  @override
  String get seerrTestNotificationDesc =>
      'Праверыць дастаўку push-апавяшчэнняў у праграме і ў фонавым рэжыме';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString прылады',
      many: '$countString прылад',
      few: '$countString прылады',
      one: '$countString прыладу',
    );
    return 'Накіравана на $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Апавяшчэнне ў праграме адпраўлена. Push-апавяшчэнні на серверы не ўключаны.';

  @override
  String get seerrTestNotificationFailed =>
      'Не ўдалося адправіць тэставае апавяшчэнне';

  @override
  String get seerrPushServerStatus => 'Push на серверы';

  @override
  String get seerrPushDeviceStatus => 'Push на прыладзе';

  @override
  String get seerrPushDeviceRegistered => 'Зарэгістравана';

  @override
  String get seerrPushDeviceNotRegistered => 'Не зарэгістравана';

  @override
  String get notificationsTitle => 'Апавяшчэнні';

  @override
  String get notificationsSettingsSubtitle =>
      'Апавяшчэнні ад сервера, ціхія гадзіны і гісторыя';

  @override
  String get notificationsSeerrLink =>
      'Выберыце, якія апавяшчэнні пра запыты, праблемы і бібліятэку вы хочаце атрымліваць';

  @override
  String get notificationsLibrarySection => 'Бібліятэка';

  @override
  String get notificationsNewEpisodes => 'Новыя эпізоды';

  @override
  String get notificationsNewEpisodesDescription =>
      'Пра фільмы апавяшчэнні прыходзяць заўсёды. Серыялы, якія вы глядзіце, — гэта тыя, што вы дадалі ў «Абранае» або пачалі глядзець.';

  @override
  String get notificationsNewEpisodesAll => 'Усе серыялы';

  @override
  String get notificationsNewEpisodesWatching =>
      'Толькі серыялы, якія я гляджу';

  @override
  String get notificationsRecordings => 'Запісы';

  @override
  String get notificationsRecordingsSubtitle =>
      'Калі запланаваны вамі запіс завершыцца або не ўдасца';

  @override
  String get notificationsOtherSection => 'Іншае';

  @override
  String get quietHours => 'Ціхія гадзіны';

  @override
  String get quietHoursSubtitle =>
      'Прытрымліваць апавяшчэнні на тэлефоне і адпраўляць адну зводку пасля заканчэння';

  @override
  String get quietHoursStart => 'Пачатак';

  @override
  String get quietHoursEnd => 'Заканчэнне';

  @override
  String get notificationHistory => 'Гісторыя апавяшчэнняў';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString непрачытанага',
      many: '$countString непрачытаных',
      few: '$countString непрачытаныя',
      one: '$countString непрачытанае',
      zero: 'Няма непрачытаных',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Апавяшчэнняў пакуль няма';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString прылады',
      many: '$countString прылад',
      few: '$countString прылады',
      one: '$countString прыладу',
    );
    return 'Адпраўлена на $_temp0.';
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
      other: '$countString прылады больш не зарэгістравана і было выдалена.',
      many: '$countString прылад больш не зарэгістравана і было выдалена.',
      few: '$countString прылады больш не зарэгістраваны і былі выдалены.',
      one: '$countString прылада больш не зарэгістравана і была выдалена.',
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
      other: 'Не атрымалася звязацца з $countString прыладамі.',
      many: 'Не атрымалася звязацца з $countString прыладамі.',
      few: 'Не атрымалася звязацца з $countString прыладамі.',
      one: 'Не атрымалася звязацца з $countString прыладай.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Апавяшчэнне ў праграме адпраўлена. Няма прылад, зарэгістраваных для push-апавяшчэнняў.';

  @override
  String get notificationChannelGeneral => 'Агульныя';

  @override
  String get notificationChannelRequests => 'Новыя запыты';

  @override
  String get notificationChannelRequestUpdates => 'Абнаўленні запытаў';

  @override
  String get notificationChannelIssues => 'Праблемы';

  @override
  String get notificationChannelNewMedia => 'Новыя медыя';

  @override
  String get notificationChannelReminders => 'Напаміны';

  @override
  String get notificationChannelMessages => 'Паведамленні ад сервера';

  @override
  String get notificationChannelWatchParty => 'Сумесныя прагляды';

  @override
  String get notificationChannelRecordings => 'Запісы';

  @override
  String loggedInAs(String username) {
    return 'Вы ўвайшлі як: $username';
  }

  @override
  String get discoverRows => 'Старонка агляду Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Уключыце радкі, якія трэба паказваць на галоўнай старонцы Seerr. Перацягвайце, каб змяніць парадак. Уласны парадак сінхранізуецца з Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Уключыце радкі, якія трэба паказваць на галоўнай старонцы Seerr. Перацягвайце, каб змяніць парадак. Уласны парадак сінхранізуецца з Moonbase.';

  @override
  String get enabled => 'Уключана';

  @override
  String get hidden => 'Схаваны';

  @override
  String get aboutTitle => 'Аб';

  @override
  String versionValue(String version) {
    return 'Версія $version';
  }

  @override
  String get openSourceLicenses => 'Ліцэнзіі з адкрытым зыходным кодам';

  @override
  String get sourceCode => 'Зыходны код';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Праверце абнаўленні';

  @override
  String get checksLatestDesktopRelease =>
      'Правярае апошнюю версію настольнай версіі для гэтай платформы';

  @override
  String get youAreUpToDate => 'Вы ў курсе.';

  @override
  String get couldNotCheckForUpdates =>
      'Зараз немагчыма праверыць наяўнасць абнаўленняў.';

  @override
  String get noCompatibleUpdate =>
      'Для гэтай платформы не знойдзены сумяшчальны пакет абнаўленняў.';

  @override
  String get updateChecksNotSupported =>
      'Праверкі абнаўленняў не падтрымліваюцца на гэтай платформе.';

  @override
  String get updateNotificationsDisabled =>
      'Апавяшчэнні аб абнаўленнях адключаны.';

  @override
  String get pleaseWaitBeforeChecking => 'Пачакайце перад паўторнай праверкай.';

  @override
  String get latestUpdateAlreadyShown =>
      'Апошняе абнаўленне ўжо было паказана.';

  @override
  String get updateAvailable => 'Абнаўленне даступна.';

  @override
  String updateAvailableVersion(String version) {
    return 'Абнаўленне даступна: v$version';
  }

  @override
  String get updateNotifications => 'Апавяшчэнні аб абнаўленні';

  @override
  String get showWhenUpdatesAvailable => 'Паказаць, калі абнаўленні даступныя';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Даступны';
  }

  @override
  String get readReleaseNotes => 'Прачытайце заўвагі да выпуску';

  @override
  String get downloadingUpdate => 'Спампоўка абнаўлення...';

  @override
  String get updateDownloadFailed =>
      'Памылка спампоўкі абнаўлення. Калі ласка, паспрабуйце яшчэ раз.';

  @override
  String get openReleasesPage => 'Адкрыць старонку выпускаў';

  @override
  String get navigation => 'Навігацыя';

  @override
  String get watchedIndicatorsBackdrops => 'Глядзелі індыкатары, заднікі';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Колер фокусу, назіраныя індыкатары, фоны';

  @override
  String get navbarStyleToolbarAppearance =>
      'Стыль панэлі навігацыі, кнопкі панэлі інструментаў, знешні выгляд';

  @override
  String get featuredContentAppearance => 'Рэкамендаваны змест, знешні выгляд';

  @override
  String gbValue(String value) {
    return '$value ГБ';
  }

  @override
  String mbValue(int value) {
    return '$value МБ';
  }

  @override
  String get imageCacheLimit => 'Ліміт кэшу відарысаў';

  @override
  String get clearImageCache => 'Ачысціць кэш відарысаў';

  @override
  String get imageCacheCleared => 'Кэш відарысаў ачышчаны';

  @override
  String get clear => 'Ачысціць';

  @override
  String get browse => 'Праглядзіце';

  @override
  String get noResults => 'Няма вынікаў';

  @override
  String get seerrAvailableStatus => 'Даступны';

  @override
  String get seerrRequestedStatus => 'Запытаны';

  @override
  String get seerrDownloading => 'Ідзе загрузка';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Загрузка · $done / $total';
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
    return 'Спампоўванне · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Імпартаванне';

  @override
  String get seerrWaitingForImport => 'Спампавана, чакае імпарту';

  @override
  String get seerrDownloadStalled => 'Завісла';

  @override
  String get seerrDownloadFailed => 'Не атрымалася спампаваць';

  @override
  String get seerrImportBlocked => 'Імпарт заблакіраваны';

  @override
  String get seerrNotFoundYet => 'Пакуль не знойдзена';

  @override
  String get seerrSearchingIndexers => 'Пошук па індэксатарах';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Пакуль не знойдзена · пошук $when';
  }

  @override
  String get seerrNotAvailableYet => 'Пакуль недаступна';

  @override
  String seerrAvailableOn(String date) {
    return 'Даступна $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Наступны эпізод $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Знайсці іншы рэліз';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service выдаліць $release з кліента спампоўкі, заблакіруе яго, каб больш не падхапляць, і пачне пошук іншага рэлізу.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Выдалена. $service шукае іншы рэліз.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Не ўдалося выдаліць спампоўку';

  @override
  String itemsCount(int count) {
    return '$count Элементы';
  }

  @override
  String get seerrSettings => 'Налады Seerr';

  @override
  String get requestMore => 'Запытаць больш';

  @override
  String get requestMore4k => 'Запытаць яшчэ ў 4K';

  @override
  String get request => 'Запыт';

  @override
  String get request4k => 'Запытаць у 4K';

  @override
  String get requested4k => 'Запытана ў 4K';

  @override
  String get cancelRequest => 'Адмяніць запыт';

  @override
  String get cancelRequest4k => 'Скасаваць запыт 4K';

  @override
  String get playInMoonfin => 'Гуляць у Moonfin';

  @override
  String get requestedByLabel => 'Аўтар запыту';

  @override
  String requestedByName(String name) {
    return 'Запытаў $name';
  }

  @override
  String get manageRequests => 'Кіраваць запытамі';

  @override
  String get watchlist => 'Спіс прагляду';

  @override
  String get onWatchlist => 'У спісе прагляду';

  @override
  String get approve => 'Ухваліць';

  @override
  String get declineAction => 'адмовіцца';

  @override
  String get similar => 'Падобныя';

  @override
  String get recommendations => 'Рэкамендацыі';

  @override
  String cancelRequestForTitle(String title) {
    return 'Адмяніць запыт на \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Скасаваць запыты $count для «$title»?';
  }

  @override
  String get keep => 'Трымайце';

  @override
  String get removeRequest => 'Выдаліць запыт';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Ваш няўдалы запыт на «$title» будзе выдалены. Вы зможаце паўтарыць запыт пазней.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Запыт не выдалены. Ён быў паўтораны або частка яго ўжо паступіла.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Няўдалы запыт на «$title» ад карыстальніка $name будзе выдалены. Карыстальнік зможа паўтарыць запыт пазней.';
  }

  @override
  String get removeFailedRequestError =>
      'Не ўдалося выдаліць запыт. Паспрабуйце яшчэ раз.';

  @override
  String get itemNotFoundInLibrary =>
      'Элемент не знойдзены ў вашай бібліятэцы Moonfin';

  @override
  String get errorSearchingLibrary => 'Памылка пошуку ў бібліятэцы';

  @override
  String budgetAmount(String amount) {
    return 'Бюджэт: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Даход: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Запыт $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Запытаць у 4K: $type';
  }

  @override
  String get submitRequest => 'Адправіць запыт';

  @override
  String get allSeasons => 'Усе сезоны';

  @override
  String get seerrSeriesContinuing =>
      'Серыял працягваецца · Будучыя сезоны можна запытаць';

  @override
  String get seerrSeriesMatchDescription =>
      'Не ўдалося аўтаматычна падабраць супадзенне для гэтага серыяла. Выберыце патрэбны серыял ніжэй.';

  @override
  String get seerrSeriesNoMatch =>
      'Не ўдалося знайсці супадзенне для гэтага серыяла, таму яго нельга запытаць.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr не змог знайсці супадзенне для гэтага серыяла або недаступны. Паўтарыце спробу або праверце серыял на Seerr.';

  @override
  String get advancedOptions => 'Дадатковыя параметры';

  @override
  String get noServiceServersConfigured => 'Серверы службы не настроены';

  @override
  String get server => 'Сервер';

  @override
  String get qualityProfile => 'Профіль якасці';

  @override
  String get rootFolder => 'Каранёвая тэчка';

  @override
  String get showMore => 'Паказаць больш';

  @override
  String get appearances => 'Ролі';

  @override
  String get crewSection => 'Экіпаж';

  @override
  String get noRequests => 'Запытаў няма';

  @override
  String get pendingStatus => 'У чаканні';

  @override
  String get declinedStatus => 'Адхілена';

  @override
  String get partiallyAvailable => 'Часткова даступны';

  @override
  String get downloadingStatus => 'Ідзе загрузка';

  @override
  String get approvedStatus => 'Зацверджаны';

  @override
  String get notRequestedStatus => 'Не запытаны';

  @override
  String get blocklistedStatus => 'Заблакіраваны';

  @override
  String get deletedStatus => 'Выдалены';

  @override
  String get failedStatus => 'Не ўдалося';

  @override
  String get processingStatus => 'Апрацоўка';

  @override
  String modifiedByName(String name) {
    return 'Зменена: $name';
  }

  @override
  String get completedStatus => 'Завершана';

  @override
  String get requestErrorDuplicate => 'Гэтая назва ўжо запытана';

  @override
  String get requestErrorQuota => 'Дасягнуты ліміт запытаў';

  @override
  String get requestErrorBlocklisted => 'Гэтая назва ў чорным спісе';

  @override
  String get requestErrorNoSeasons => 'Не засталося сезонаў для запыту';

  @override
  String get requestErrorPermission => 'У вас няма дазволу на гэты запыт';

  @override
  String get seerrRequestsTitle => 'Запыты';

  @override
  String get seerrIssuesTitle => 'Праблемы';

  @override
  String get sortNewest => 'Найноўшыя';

  @override
  String get sortLastModified => 'Апошнія змены';

  @override
  String get noIssues => 'Няма праблем';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Засталося $remaining з $limit запытаў на фільмы';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Засталося $remaining з $limit запытаў на сезоны';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Уваходзіць у $name';
  }

  @override
  String get viewCollection => 'Адкрыць калекцыю';

  @override
  String get requestCollection => 'Запытаць калекцыю';

  @override
  String requestMoviesCount(int count) {
    return 'Запытаць $count фільмаў';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Запыт $current з $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Запытана $count фільмаў';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Запытана $ok з $total фільмаў';
  }

  @override
  String get reportIssue => 'Паведаміць пра праблему';

  @override
  String get issueTypeVideo => 'Відэа';

  @override
  String get issueTypeAudio => 'Аўдыё';

  @override
  String get issueTypeMetadata => 'Звесткі або выявы';

  @override
  String get issueTypeVersion => 'Няправільная версія або выданне';

  @override
  String get issueDetailsOptional => 'Падрабязнасці (неабавязкова)';

  @override
  String get issueDetailsRequiredHint =>
      'Апішыце праблему, каб адправіць яе ў катэгорыі «Іншае».';

  @override
  String issueDetailsTooLong(int max) {
    return 'Увядзіце не больш за $max сімвалаў.';
  }

  @override
  String get issueReportPrivate =>
      'Ваша паведамленне бачыце толькі вы і адміністратары.';

  @override
  String get issueReportSharedWithTracker =>
      'Ваша паведамленне ў Silo бачыце толькі вы і адміністратары. Яно таксама разам з вашым імем адпраўляецца ў сістэму адсочвання праблем, якой карыстаюцца адміністратары.';

  @override
  String get issueReported => 'Паведамленне пра праблему адпраўлена';

  @override
  String get issueStatusDismissed => 'Адхілена';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count справаздачы',
      many: '$count справаздач',
      few: '$count справаздачы',
      one: '$count справаздача',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Паведамілі: $name і яшчэ $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Каментарыі таксама адпраўляюцца ў сістэму адсочвання праблем, якой карыстаюцца адміністратары вашага сервера.';

  @override
  String get withdrawIssueAction => 'Адклікаць праблему';

  @override
  String get withdrawIssueConfirm =>
      'Адклікаць гэту праблему? Ваша паведамленне і каментарыі будуць выдалены.';

  @override
  String get deleteSiloIssueConfirm =>
      'Выдаліць гэту праблему? Усе звязаныя паведамленні і гісторыя падзей будуць выдалены. Копія ў сістэме адсочвання праблем захаваецца.';

  @override
  String get issueReportDisabled =>
      'Паведамленні пра праблемы на гэтым серверы адключаны.';

  @override
  String get issueReportUnavailable => 'Гэты матэрыял вам больш недаступны.';

  @override
  String get issueReportQuota =>
      'У вас занадта шмат адкрытых паведамленняў. Вы зможаце адправіць новыя пасля таго, як частка з іх будзе вырашана.';

  @override
  String get issueReportLater =>
      'Зараз вы не можаце адправіць новыя паведамленні пра праблемы. Паўтарыце спробу пазней.';

  @override
  String get issueReportFailed =>
      'Не ўдалося адправіць паведамленне пра праблему. Паўтарыце спробу.';

  @override
  String get issueActionFailed =>
      'Не ўдалося абнавіць паведамленне пра праблему. Паўтарыце спробу.';

  @override
  String get whatsWrong => 'Што не так?';

  @override
  String get allEpisodes => 'Усе эпізоды';

  @override
  String get episode => 'Эпізод';

  @override
  String get openStatus => 'Адкрыта';

  @override
  String get resolvedStatus => 'Вырашана';

  @override
  String get resolveAction => 'Вырашыць';

  @override
  String get reopenAction => 'Адкрыць зноў';

  @override
  String reportedByName(String name) {
    return 'Паведаміў $name';
  }

  @override
  String commentsCount(int count) {
    return '$count каментарыяў';
  }

  @override
  String get addComment => 'Дадаць каментарый';

  @override
  String get deleteIssueConfirm => 'Выдаліць гэтую праблему?';

  @override
  String get submitReport => 'Адправіць паведамленне';

  @override
  String get tmdbScore => 'Ацэнка TMDB';

  @override
  String get releaseDateLabel => 'Дата выпуску';

  @override
  String get firstAirDateLabel => 'Дата першага эфіру';

  @override
  String get revenueLabel => 'даход';

  @override
  String get runtimeLabel => 'Час выканання';

  @override
  String get budgetLabel => 'Бюджэт';

  @override
  String get originalLanguageLabel => 'Мова арыгінала';

  @override
  String get seasonsLabel => 'Сезоны';

  @override
  String get episodesLabel => 'Эпізоды';

  @override
  String get access => 'Доступ';

  @override
  String get add => 'Дадаць';

  @override
  String get address => 'Адрас';

  @override
  String get analytics => 'Аналітыка';

  @override
  String get catalog => 'Каталог';

  @override
  String get content => 'Змест';

  @override
  String get copy => 'Копія';

  @override
  String get create => 'Ствараць';

  @override
  String get disable => 'Адключыць';

  @override
  String get done => 'Гатова';

  @override
  String get edit => 'Рэдагаваць';

  @override
  String get encoding => 'Кадзіроўка';

  @override
  String get error => 'Памылка';

  @override
  String get forward => 'Наперад';

  @override
  String get general => 'Агульныя';

  @override
  String get go => 'Ідзі';

  @override
  String get install => 'Усталяваць';

  @override
  String get installed => 'Усталяваны';

  @override
  String get interval => 'Інтэрвал';

  @override
  String get name => 'Імя';

  @override
  String get networking => 'Сеткавыя сувязі';

  @override
  String get next => 'Далей';

  @override
  String get path => 'шлях';

  @override
  String get paused => 'Прыпынена';

  @override
  String get permissions => 'Дазволы';

  @override
  String get processing => 'Апрацоўка';

  @override
  String get profile => 'Профіль';

  @override
  String get provider => 'Правайдэр';

  @override
  String get refresh => 'Абнавіць';

  @override
  String get remote => 'Пульт';

  @override
  String get rename => 'Перайменаваць';

  @override
  String get revoke => 'Адклікаць';

  @override
  String get role => 'Роля';

  @override
  String get root => 'Корань';

  @override
  String get run => 'Бегчы';

  @override
  String get search => 'Пошук';

  @override
  String get select => 'Выберыце';

  @override
  String get send => 'Адправіць';

  @override
  String get sessions => 'Сесіі';

  @override
  String get set => 'Набор';

  @override
  String get status => 'Статус';

  @override
  String get stop => 'Спыніць';

  @override
  String get streaming => 'Паток';

  @override
  String get time => 'Час';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Выдаліць';

  @override
  String get up => 'Уверх';

  @override
  String get update => 'Абнаўленне';

  @override
  String get upload => 'Загрузіць';

  @override
  String get unmute => 'Уключыць гук';

  @override
  String get mute => 'Без гуку';

  @override
  String get branding => 'Брэндынг';

  @override
  String get adminDrawerDashboard => 'Прыборная панэль';

  @override
  String get adminDrawerAnalytics => 'Аналітыка';

  @override
  String get adminDrawerSettings => 'Налады';

  @override
  String get adminDrawerBranding => 'Брэндынг';

  @override
  String get adminDrawerUsers => 'Карыстальнікі';

  @override
  String get adminDrawerLibraries => 'Бібліятэкі';

  @override
  String get adminDrawerDisplay => 'Адлюстраванне';

  @override
  String get adminDrawerMetadata => 'Метаданыя';

  @override
  String get adminDrawerNfo => 'Налады NFO';

  @override
  String get adminDrawerTranscoding => 'Перакадзіроўка';

  @override
  String get adminDrawerResume => 'Працягнуць';

  @override
  String get adminDrawerStreaming => 'Паток';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'прылады';

  @override
  String get adminDrawerActivity => 'актыўнасць';

  @override
  String get adminDrawerNetworking => 'Сеткавыя сувязі';

  @override
  String get adminDrawerApiKeys => 'Ключы API';

  @override
  String get adminDrawerBackups => 'Рэзервовыя копіі';

  @override
  String get adminDrawerLogs => 'Лагі';

  @override
  String get adminDrawerScheduledTasks => 'Запланаваныя заданні';

  @override
  String get adminDrawerPlugins => 'Убудовы';

  @override
  String get adminDrawerRepositories => 'Сховішчы';

  @override
  String get adminDrawerLiveTv => 'Жывое тэлебачанне';

  @override
  String get adminExitTooltip => 'Выйсці з адміністратара';

  @override
  String get adminPremiereNoteLiveTv =>
      'Для ТБ у прамым эфіры патрэбен Emby Premiere. Без яго сервер не імпартуе каналы і не вядзе запіс.';

  @override
  String get adminPremiereNoteBackups =>
      'Для «Backup & Restore» пасля заканчэння пробнага перыяду патрэбен Emby Premiere.';

  @override
  String get adminGeneralRunAtStartup => 'Запускаць сервер пры старце';

  @override
  String get adminGeneralLaunchWebApp =>
      'Адкрываць вэб-праграму ў браўзеры пры запуску сервера';

  @override
  String get adminGeneralBannerText => 'Тэкст банера на галоўным экране';

  @override
  String get adminGeneralBannerTextHelp =>
      'Паказваецца ўсім карыстальнікам на галоўным экране';

  @override
  String get adminGeneralSectionMaintenance => 'Рэжым абслугоўвання';

  @override
  String get adminGeneralMaintenanceMode =>
      'Перавесці сервер у рэжым абслугоўвання';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Карыстальнікі бачаць толькі паведамленне пра абслугоўванне.';

  @override
  String get adminGeneralMaintenanceMessage => 'Паведамленне пра абслугоўванне';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Пакіньце поле пустым, каб паказвалася агульнае паведамленне на мове кожнага карыстальніка.';

  @override
  String get adminGeneralSectionUpdates => 'Аўтаматычныя абнаўленні';

  @override
  String get adminGeneralAutoUpdate => 'Абнаўляць сервер аўтаматычна';

  @override
  String get adminGeneralAutoRestart =>
      'Перазапускаць аўтаматычна, каб прымяніць абнаўленні';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Сервер перазапускаецца толькі тады, калі няма актыўных карыстальнікаў.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Пасля сістэмнай падзеі ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Пасля 14-дзённага бясплатнага пробнага перыяду патрэбен Emby Premiere';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby выконвае рэзервовае капіраванне праз плагін «Backup & Restore».';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Плагін «Backup & Restore» не ўсталяваны. Усталюйце яго з каталога плагінаў, каб ствараць рэзервовыя копіі гэтага сервера.';

  @override
  String get adminEmbyBackupNow => 'Стварыць рэзервовую копію зараз';

  @override
  String get adminEmbyFullBackup => 'Поўная рэзервовая копія';

  @override
  String get adminEmbyLightBackups => 'Рэзервовыя копіі базы даных';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Аднавіць «$name»? Гэта заменіць бібліятэкі, налады, карыстальнікаў і паролі гэтага сервера, пасля чаго сервер выключыцца. Магчыма, вам спатрэбіцца запусціць яго зноў самастойна.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Аднавіць ID сервера';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Выключыце гэты параметр, калі аднаўляеце адну і тую ж рэзервовую копію на некалькі сервераў.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Аднаўленне завершана, і сервер выключаецца. Запусціце яго зноў, калі ён не перазапусціцца сам.';

  @override
  String get adminHiddenRemotely =>
      'Хаваць на экранах уваходу пры аддаленым падключэнні';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Хаваць на экранах уваходу на прыладах, дзе карыстальнік яшчэ не ўваходзіў';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Абмяжоўвае колькасць відэа, якія гэты карыстальнік можа прайграваць адначасова.';

  @override
  String get adminUnlimited => 'Без абмежаванняў';

  @override
  String get adminAutoRemoteQuality =>
      'Аўтаякасць для аддаленага доступу (Мбіт/с)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Выкарыстоўваецца пры аддаленым падключэнні, калі ў прайгравальніку выбрана аўтаякасць. Пакіньце пустым для аўтаматычнага вызначэння.';

  @override
  String get adminAllowCameraUpload => 'Дазволіць загрузку з камеры';

  @override
  String get adminAllowSubtitleDownloading =>
      'Дазволіць спампоўванне субцітраў';

  @override
  String get adminAllowMediaConversion => 'Дазволіць канвертаванне медыяфайлаў';

  @override
  String get adminAllowSyncTranscoding =>
      'Дазволіць спампоўванне з транскадзіраваннем';

  @override
  String get adminAllowSharingPersonalItems =>
      'Дазволіць дзяліцца плэйлістамі з іншымі карыстальнікамі';

  @override
  String get adminAllowPreferenceAccess =>
      'Дазволіць змяняць уласны пароль і выяву профілю';

  @override
  String get adminTagMode => 'Рэжым тэгаў';

  @override
  String get adminEmbyConnect => 'Emby Падключыцца';

  @override
  String get adminEmbyConnectUser =>
      'Імя карыстальніка або электронная пошта Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Дазваляе гэтаму карыстальніку ўваходзіць з любой праграмы Emby, не ведаючы адраса сервера.';

  @override
  String get adminEmbyConnectLink => 'Прывязаць';

  @override
  String get adminEmbyConnectUnlink => 'Адвязаць';

  @override
  String get adminEmbyConnectLinked => 'Прывязана да Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Запрашэнне адпраўлена. Прывязка будзе створана пасля яго прыняцця.';

  @override
  String get adminEmbyConnectUnlinked => 'Прывязка да Emby Connect выдалена';

  @override
  String get adminEmbyConnectNotFound =>
      'Уліковы запіс Emby Connect з такім імем карыстальніка або электроннай поштай не знойдзены.';

  @override
  String get adminLibImportPlaylists => 'Імпартаваць файлы плэйлістоў';

  @override
  String get adminLibExcludeFromSearch => 'Выключыць з агульнага пошуку';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Спампоўваць толькі прымусовыя субцітры';

  @override
  String get adminLibImportCollections =>
      'Імпартаваць калекцыі з крыніц метаданых';

  @override
  String get adminLibThumbnailInterval =>
      'Інтэрвал мініяцюр папярэдняга прагляду';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Кожныя $count секунд';
  }

  @override
  String get adminLibThumbnailAtChapters => 'На маркерах раздзелаў';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Захоўваць мініяцюры папярэдняга прагляду ў папках з медыяфайламі';

  @override
  String get adminLibrarySectionMarkers => 'Маркеры ўступаў';

  @override
  String get adminLibIntroDetection => 'Вызначаць уступы';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Вызначаць уступы падчас сканавання бібліятэкі';

  @override
  String get adminProviderEmbyGuide => 'Даныя тэлепраграмы Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Выберыце сетку каналаў. Калі спіс пусты, праверце паштовы індэкс. Для сетак каналаў патрэбны Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Выводзіць сервер са сну для запісаў';

  @override
  String get adminDrawerLiveTvChannels => 'Каналы прамога эфіру';

  @override
  String get adminPageDescLiveTvChannels =>
      'Уключайце або выключайце каналы і задавайце іх парадак';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Каналаў пакуль няма. Яны з’явяцца тут, калі будзе наладжаны цюнер і сервер імпартуе яго каналы.';

  @override
  String get adminTranscodingHwaAdvanced => 'Пашыраны';

  @override
  String get adminTranscodingHwaHelp =>
      'У пашыраным рэжыме можна выбіраць апаратныя кодэкі і задаваць іх парадак.';

  @override
  String get adminTranscodingHwDecoders => 'Пераважныя апаратныя дэкодэры';

  @override
  String get adminTranscodingHwEncoders => 'Пераважныя апаратныя энкодэры';

  @override
  String get adminTranscodingTempPathHelp =>
      'Дзе захоўваюцца рабочыя файлы транскадзіравання. Пакіньце поле пустым, каб выкарыстоўваць папку даных сервера.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Запавольвае транскадзіраванне пасля дастатковай буферызацыі, каб знізіць нагрузку на працэсар.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Павышае гучнасць пры звядзенні аўдыяканалаў. Значэнне 1 захоўвае пачатковую гучнасць.';

  @override
  String get adminTranscodingFontExtraction =>
      'Дазволіць вымаць шрыфты падчас прайгравання';

  @override
  String get adminTranscodingMaxResolution =>
      'Максімальнае разрозненне транскадзіравання';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Абмежаванне для любога транскадзіравання незалежна ад якасці, якую запытвае праграма.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Тонавае адлюстраванне пры праграмным транскадзіраванні';

  @override
  String get adminTranscodingToneMapHardware =>
      'Тонавае адлюстраванне пры апаратным транскадзіраванні';

  @override
  String get adminTranscodingToneMapHelp =>
      'Не дае HDR-відэа выглядаць цьмяным і бляклым пры транскадзіраванні.';

  @override
  String get adminNetworkingLocalAddress => 'Лакальны IP-адрас';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Лакальны адрас, які сервер паведамляе праграмам. Пакіньце поле пустым для аўтаматычнага вызначэння.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS апрацоўваецца зваротным проксі';

  @override
  String get adminNetworkingExternalDomain => 'Знешні дамен';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Дамен або дынамічнае DNS-імя для аддаленых падключэнняў без пратакола і порта. Патрабуецца для ўласнага сертыфіката.';

  @override
  String get adminNetworkingUpnp =>
      'Уключыць аўтаматычнае перанакіраванне партоў';

  @override
  String get adminNetworkingUpnpHelp =>
      'Спрабуе перанакіраваць публічны порт на лакальны праз UPnP. Некаторыя маршрутызатары гэтага не падтрымліваюць.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Чытаць загалоўкі проксі для вызначэння адрасоў кліентаў';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Выкарыстоўвае загалоўкі накшталт X-Forwarded-For для вызначэння адраса кожнага кліента. Уключайце толькі за зваротным проксі.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Толькі калі яны ўтрымліваюць аддаленыя адрасы';

  @override
  String get adminNetworkingIpv4Only =>
      'Выкарыстоўваць IPv4 для выходных запытаў';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Калі пастаўшчыкі метаданых і іншыя сэрвісы недаступныя праз IPv6.';

  @override
  String get adminOnePerLine => 'Па адным на радок';

  @override
  String get adminStreamingStreamLimit =>
      'Максімальная колькасць адначасовых відэапатокаў';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Колькі відэа можа прайгравацца адначасова на серверы. 0 азначае адсутнасць абмежаванняў.';

  @override
  String get adminSyncJobsConversions => 'Заданні канвертавання';

  @override
  String get adminSyncJobsDownloads => 'Заданні спампоўвання';

  @override
  String get adminSyncJobsEmpty => 'Няма заданняў';

  @override
  String get adminSyncJobCancel => 'Скасаваць заданне';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Скасаваць «$name» і выдаліць са спіса?';
  }

  @override
  String get adminSyncJobConverting => 'Канвертаванне';

  @override
  String get adminSyncJobReady => 'Гатова да перадачы';

  @override
  String get adminSyncJobTransferring => 'Перадача';

  @override
  String get adminSyncJobCompletedWithError => 'Завершана з памылкамі';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементаў',
      few: '$count элементы',
      one: '$count элемент',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'База дадзеных';

  @override
  String get adminPageDescDatabase => 'Памер кэшу і абслугоўванне';

  @override
  String get adminDatabaseWarning =>
      'Гэта пашыраныя параметры. Пакіньце прадвызначаныя значэнні, калі няма патрэбы іх змяняць.';

  @override
  String get adminDatabaseCacheSize => 'Памер кэшу базы даных (МБ)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Якую частку кожнага файла базы даных сервер захоўвае ў памяці. Большае значэнне можа паскорыць працу сервера. Набывае моц пасля перазапуску.';

  @override
  String get adminDatabaseOptimize =>
      'Аптымізаваць базу даных пры завяршэнні працы сервера';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Звычайна гэта нічога не робіць, але час ад часу запускае аналіз, які паскарае запыты сервера. Завяршэнне працы можа займаць больш часу.';

  @override
  String get adminDatabaseAnalysisLimit => 'Ліміт радкоў для аналізу';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Прыблізная колькасць радкоў кожнага індэкса для чытання падчас аптымізацыі. Большая колькасць дае лепшы вынік, але можа запаволіць завяршэнне працы.';

  @override
  String get adminDatabaseVacuum => 'Сціснуць базу даных пры наступным запуску';

  @override
  String get adminDatabaseVacuumHelp =>
      'Перабудоўвае файл базы даных, каб ён займаў найменш месца, што можа палепшыць прадукцыйнасць. Падчас выканання сервер недаступны і не паказвае прагрэс, таму не закрывайце яго прымусова. Пасля гэтага запуску параметр выключыцца аўтаматычна.';

  @override
  String get adminDrawerCinemaIntros => 'Кінаўступы';

  @override
  String get adminPageDescCinemaIntros =>
      'Трэйлеры і ўступы перад прайграваннем';

  @override
  String get adminCinemaIntrosPlayBefore => 'Прайграваць уступы перад';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Уключаць трэйлеры новых і будучых фільмаў';

  @override
  String get adminCinemaIntrosOlder => 'Уключаць трэйлеры старых фільмаў';

  @override
  String get adminCinemaIntrosLibrary =>
      'Уключаць трэйлеры фільмаў з маіх бібліятэк';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Патрабуюцца наладжаныя лакальныя трэйлеры.';

  @override
  String get adminCinemaIntrosCount => 'Колькасць трэйлераў для прайгравання';

  @override
  String get adminCinemaIntrosParental => 'Разумны бацькоўскі кантроль';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Выбірае толькі трэйлеры з такім жа або ніжэйшым рэйтынгам, як у бягучага кантэнту.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Прайграваць уступы толькі перад непрагледжаным кантэнтам';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Прайграваць толькі трэйлеры, падобныя да бягучага кантэнту';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'На аснове агульных жанраў, тэгаў, студый і гэтак далей.';

  @override
  String get adminCinemaIntrosCustom => 'Уласныя ўступы';

  @override
  String get adminCinemaIntrosCustomPath => 'Папка ўласных уступаў';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Папка з відэафайламі. Адзін выбіраецца выпадкова і прайграецца пасля трэйлераў.';

  @override
  String get adminCinemaIntrosCodecPath => 'Папка ўступаў для кодэкаў';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Папка з відэафайламі. Перад асноўным фільмам прайграецца файл, назва якога адпавядае відэакодэку, аўдыякодэку, аўдыяпрофілю або тэгу.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To і сервер DLNA';

  @override
  String get adminDlnaPlayTo => 'Уключыць DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby можа знаходзіць прылады ў вашай сетцы і кіраваць імі дыстанцыйна.';

  @override
  String get adminDlnaServer => 'Уключыць сервер DLNA';

  @override
  String get adminDlnaServerHelp =>
      'Дазваляе серверу перадаваць медыяфайлы на прылады DLNA.';

  @override
  String get adminDlnaDefaultUser => 'Прадвызначаны карыстальнік';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Чые бібліятэкі бачаць падключаныя прылады. Профіль прылады можа перавызначыць гэта.';

  @override
  String get adminDlnaDebugLog => 'Уключыць журнал адладкі DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Стварае вялікія файлы журнала. Уключайце толькі падчас дыягностыкі непаладак.';

  @override
  String get adminDrawerCameraUpload => 'Загрузка з камеры';

  @override
  String get adminPageDescCameraUpload => 'Дзе захоўваюцца фота з тэлефонаў';

  @override
  String get adminCameraUploadPath => 'Папка для загрузкі з камеры';

  @override
  String get adminCameraUploadPathHelp =>
      'Пакіньце поле пустым, каб выкарыстоўваць прадвызначаную папку. Уласную папку таксама трэба дадаць як бібліятэку.';

  @override
  String get adminCameraUploadSubfolders =>
      'Ствараць падпапку для кожнай прылады';

  @override
  String get adminDrawerConversions => 'Канвертаванне';

  @override
  String get adminPageDescConversions =>
      'Сканвертаваныя медыяфайлы і спампоўкі';

  @override
  String get adminConversionsTempPath => 'Папка для часовых файлаў';

  @override
  String get adminConversionsTempPathHelp =>
      'Дзе захоўваюцца медыяфайлы падчас канвертавання.';

  @override
  String get adminConversionsFullSpeed => 'Канвертаваць на поўнай хуткасці';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Прадвызначана канвертаванне выконваецца павольна, каб знізіць нагрузку.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Статус і ключ ліцэнзіі';

  @override
  String get adminPremiereActive => 'Premiere актыўны на гэтым серверы.';

  @override
  String get adminPremiereInactive => 'На гэтым серверы няма ключа Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Ключ зададзены, але неактыўны. Магчыма, ён уведзены з памылкай або тэрмін яго дзеяння скончыўся.';

  @override
  String get adminPremiereCurrentKey => 'Бягучы ключ';

  @override
  String get adminPremiereNewKey => 'Новы ключ';

  @override
  String get adminPremiereNewKeyHint =>
      'Устаўце ключ з электроннага ліста Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Захаваць ключ';

  @override
  String get adminPremiereRemoveKey => 'Выдаліць ключ';

  @override
  String get adminPremiereKeyRejected =>
      'Emby захаваў ключ, але не прыняў яго.';

  @override
  String get adminPremiereLoadFailed =>
      'Не атрымалася загрузіць статус Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Патрабуецца Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Для гэтага на серверы патрэбна актыўная падпіска Emby Premiere.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Для гэтага патрэбна актыўная падпіска Emby Premiere. Emby захавае наладу, але не будзе яе выкарыстоўваць, пакуль падпіска Premiere не стане актыўнай.';

  @override
  String get embyPremiereLearnMore => 'Падрабязней';

  @override
  String get embyPremiereSaveAnyway => 'Усё адно захаваць';

  @override
  String get embyPremiereEnterKey => 'Увядзіце ключ';

  @override
  String get adminPremiereNote =>
      'Патрабуецца Emby Premiere. Сервер захавае гэту наладу, але не будзе яе выкарыстоўваць, пакуль падпіска Premiere не стане актыўнай.';

  @override
  String adminExternalIdLabel(String name) {
    return 'ID $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Асоба';

  @override
  String get adminExternalIdTypeArtist => 'Выканаўца';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Выканаўца альбома';

  @override
  String get adminExternalIdTypeOtherArtist => 'Іншы выканаўца';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Група рэлізу';

  @override
  String get adminExternalIdTypeBook => 'Кніга';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Апаратнае паскарэнне можа працаваць нестабільна ў некаторых сістэмах. Рэгулярна абнаўляйце аперацыйную сістэму і відэадрайверы, а калі відэа перастане прайгравацца, вярніце значэнне «Няма».';

  @override
  String get adminLibMetadataChangeHelp =>
      'Змены ў наладах метаданых прымяняюцца да новага кантэнту. Каб абнавіць наяўны кантэнт, абнавіце яго са старонкі падрабязнасцей або абнавіце бібліятэку.';

  @override
  String get adminLibFetcherSettings => 'Налады загрузчыка';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Параметры малюнкаў для $type';
  }

  @override
  String get adminLibFetchImages => 'Загружаць малюнкі';

  @override
  String get adminLibMaxBackdrops =>
      'Максімальная колькасць фонавых малюнкаў на элемент';

  @override
  String get adminLibMinBackdropWidth =>
      'Мінімальная шырыня фонавага малюнка для загрузкі';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Футляр';

  @override
  String get adminImageTypeBoxRear => 'Футляр (адваротны бок)';

  @override
  String get adminImageTypeDisc => 'Дыск';

  @override
  String get adminImageTypeMenu => 'Меню';

  @override
  String get adminActivityMediaDetails => 'Звесткі пра медыя';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'напр., 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Мова арыгінала';

  @override
  String get adminMetadataFieldDateAdded => 'Дата дадання';

  @override
  String get adminMetadataFieldArtists => 'Выканаўцы';

  @override
  String get adminMetadataFieldAlbumArtists => 'Выканаўцы альбома';

  @override
  String get adminMetadataFieldAlbum => 'Альбом';

  @override
  String get adminMetadataFieldSeriesName => 'Назва серыяла';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Нумар эпізода';

  @override
  String get adminMetadataFieldSeasonNumber => 'Нумар сезона';

  @override
  String get adminMetadataFieldTrackNumber => 'Нумар трэка';

  @override
  String get adminMetadataFieldDiscNumber => 'Нумар дыска';

  @override
  String get adminMetadataFieldAirTime => 'Час выхаду ў эфір';

  @override
  String get adminMetadataFieldRuntime => 'Працягласць у хвілінах';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Месца нараджэння';

  @override
  String get adminMetadataFieldBirthDate => 'Дата нараджэння';

  @override
  String get adminMetadataFieldBirthYear => 'Год нараджэння';

  @override
  String get adminMetadataFieldDeathDate => 'Дата смерці';

  @override
  String get adminMetadataFieldAspectRatio => 'Зыходныя суадносіны бакоў';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Выходзіць перад сезонам';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Выходзіць пасля сезона';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Выходзіць перад эпізодам';

  @override
  String get adminMetadataNamesHelp =>
      'Раздзяляйце некалькі значэнняў кропкай з коскай.';

  @override
  String get adminMetadataSectionRatings => 'Ацэнкі';

  @override
  String get adminMetadataItemLocked =>
      'Метаданыя гэтага элемента заблакіраваны. Разблакіруйце іх перад ідэнтыфікацыяй.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Увядзіце назву, імя або знешні ID.';

  @override
  String get adminLibMetadataReaders => 'Модулі чытання метаданых';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Пастаўшчыкі падобных элементаў: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Пастаўшчыкі медыясегментаў';

  @override
  String get adminLibEnableLibrary => 'Уключыць бібліятэку';

  @override
  String get adminLibEnableLibraryHelp =>
      'Адключэнне бібліятэкі схавае яе ва ўсіх раздзелах карыстальнікаў.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Захоўваць тэксты песень у папкі з медыя';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Выкарыстоўваць уласны раздзяляльнік тэгаў';

  @override
  String get adminLibCustomTagDelimiters => 'Уласны раздзяляльнік тэгаў';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Сімвалы, якія будуць лічыцца раздзяляльнікамі тэгаў.';

  @override
  String get adminLibDelimiterWhitelist => 'Белы спіс для раздзяляльніка';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Элементы, якія не трэба разбіваць па раздзяляльніку, па адным на радок.';

  @override
  String get adminLibDownloadLanguages => 'Мовы загрузкі';

  @override
  String get adminLibraryFolderRequired =>
      'Дадайце ў гэту бібліятэку хаця б адну папку.';

  @override
  String get adminRenameLibraryWarning =>
      'Перайменаванне бібліятэкі прывядзе да страты ўсіх яе метаданых. Будзьце асцярожныя.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Выдаліць бібліятэку «$name»? Файлы на дыску не будуць выдалены.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Гэтыя шляхі да медыя будуць выдалены з бібліятэкі:';

  @override
  String get adminRefreshMode => 'Рэжым абнаўлення';

  @override
  String get adminRefreshModeScan => 'Шукаць новыя і абноўленыя файлы';

  @override
  String get adminRefreshModeMissing => 'Шукаць адсутныя метаданыя';

  @override
  String get adminReplaceTrickplayImages => 'Замяняць наяўныя выявы trickplay';

  @override
  String get adminRefreshDialogHelp =>
      'Метаданыя абнаўляюцца згодна з наладамі і інтэрнэт-сэрвісамі, уключанымі ў панэлі кіравання.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown з $total';
  }

  @override
  String get adminLiveTvTabSources => 'Цюнеры і тэлепраграма';

  @override
  String get adminLiveTvTabRecordings => 'Запісы';

  @override
  String get adminLiveTvAddTuner => 'Дадаць цюнер';

  @override
  String get adminLiveTvEditTuner => 'Рэдагаваць цюнер';

  @override
  String get adminLiveTvTunerType => 'Тып цюнера';

  @override
  String get adminLiveTvDetectDevices => 'Знайсці мае прылады';

  @override
  String get adminLiveTvNoNewDevices => 'Новых прылад не знойдзена';

  @override
  String get adminLiveTvDrmNote => 'Каналы з DRM не будуць імпартаваны.';

  @override
  String get adminLiveTvTunerSaved => 'Цюнер захаваны';

  @override
  String get adminLiveTvDeleteTuner => 'Выдаліць цюнер';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Вы ўпэўнены, што хочаце выдаліць гэты цюнер?';

  @override
  String get adminLiveTvDeleteProvider => 'Выдаліць пастаўшчыка тэлепраграмы';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Вы ўпэўнены, што хочаце выдаліць гэтага пастаўшчыка тэлепраграмы?';

  @override
  String get adminLiveTvProviderSaved => 'Пастаўшчык тэлепраграмы захаваны';

  @override
  String get adminLiveTvAddProvider => 'Дадаць пастаўшчыка';

  @override
  String get adminLiveTvRefreshGuide => 'Абнавіць даныя тэлепраграмы';

  @override
  String get adminLiveTvMapChannels => 'Супаставіць каналы';

  @override
  String get adminLiveTvNoTunerChannels => 'Каналаў цюнера не знойдзена';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Шлях або URL да файла XMLTV. Сервер чытае яго і правярае наяўнасць абнаўленняў. За стварэнне і абнаўленне гэтага файла адказваеце вы.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Стварыце ўліковы запіс на $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Увайдзіце';

  @override
  String get adminLiveTvSdLineup => 'Спіс каналаў';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Выберыце спіс каналаў. Калі спіс пусты, праверце імя карыстальніка, пароль і паштовы індэкс.';

  @override
  String get adminLiveTvGuideDays => 'Колькасць дзён для загрузкі тэлепраграмы';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Большая колькасць дзён дазваляе планаваць на даўжэйшы тэрмін і бачыць больш перадач, але загрузка зойме больш часу. Аўтаматычны рэжым падбірае значэнне ў залежнасці ад колькасці каналаў.';

  @override
  String get adminLiveTvRecordingPath => 'Прадвызначаны шлях для запісаў';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Месца захавання запісаў. Калі поле пустое, выкарыстоўваецца папка з данымі праграмы сервера.';

  @override
  String get adminLiveTvStartWhenPossible => 'Пачынаць пры магчымасці';

  @override
  String get adminLiveTvStopWhenPossible => 'Спыняць пры магчымасці';

  @override
  String get adminLiveTvMinutesBefore => 'хвілін да пачатку';

  @override
  String get adminLiveTvMinutesAfter => 'хвілін пасля заканчэння';

  @override
  String get adminLiveTvSectionGuide => 'Даныя тэлепраграмы';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Прадвызначаныя налады запісу';

  @override
  String get adminLiveTvSectionMetadata => 'Метаданыя запісу';

  @override
  String adminUserLastActivity(String time) {
    return 'Апошняя актыўнасць: $time';
  }

  @override
  String get adminCurrentPassword => 'Бягучы пароль';

  @override
  String get adminChannelAccess => 'Доступ да каналаў';

  @override
  String get adminDeviceAccess => 'Доступ да прылад';

  @override
  String get adminDeleteFromAllLibraries => 'Усе бібліятэкі';

  @override
  String get adminUserDisabledBanner =>
      'Гэты карыстальнік адключаны. У раздзеле «Дазволы» выключыце параметр «Адключаны», каб дазволіць яму зноў увайсці.';

  @override
  String get adminNewPasswordEmpty => 'Новы пароль не можа быць пустым';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Час пачатку павінен быць раней за час заканчэння';

  @override
  String get adminDashboardAlerts => 'Абвесткі';

  @override
  String get adminSessionGoHome => 'Перайсці на галоўны экран';

  @override
  String get adminPlayMethodRemux => 'Рэмуксіраванне';

  @override
  String get adminPlayMethodDirectStream => 'Прамы паток';

  @override
  String get adminPlayMethodDirectPlay => 'Прамое прайграванне';

  @override
  String get adminLogLevelTrace => 'Трасіроўка';

  @override
  String get adminLogLevelDebug => 'Адладка';

  @override
  String get adminLogLevelInformation => 'Інфармацыя';

  @override
  String get adminLogLevelWarning => 'Папярэджанне';

  @override
  String get adminLogLevelError => 'Памылка';

  @override
  String get adminLogLevelCritical => 'Крытычна';

  @override
  String get adminLogLevelNone => 'Няма';

  @override
  String get adminActivityAllUsers => 'Усе карыстальнікі';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Апошні запуск: $time, заняло $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Не ўдалося';

  @override
  String get adminTaskResultCancelled => 'Скасавана';

  @override
  String get adminTaskResultAborted => 'Перапынена з-за выключэння сервера';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds с';
  }

  @override
  String get adminDeleteTaskTrigger => 'Выдаліць трыгер задачы';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Вы ўпэўнены, што хочаце выдаліць гэты трыгер задачы?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Кожныя $minutes хв';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Кожныя $hours гадз';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes хв';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours гадз';
  }

  @override
  String get adminTimeLimitHours => 'Ліміт часу (у гадзінах)';

  @override
  String get adminTranscodingDecodingFor =>
      'Уключыць апаратнае дэкадзіраванне для';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Максімальная колькасць патокаў для транскадзіравання. Меншая колькасць зніжае нагрузку на працэсар, але можа быць недастатковай для плаўнага прайгравання.';

  @override
  String get adminTranscodingThreadMax => 'Максімум';

  @override
  String get adminTranscodingFfmpegPath => 'Шлях да FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'FFmpeg, які запускае сервер. Задаецца на серверы, а не тут.';

  @override
  String get adminTranscodingAudioSeek => 'Стратэгія перамоткі аўдыя';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Як сервер апрацоўвае аўдыя пры перамотцы ў патоку HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Абразаць скапіраванае аўдыя';

  @override
  String get adminTranscodingTranscodeAudio => 'Транскадзіраваць аўдыя';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Мінімальны час для працягу аўдыякнігі (у хвілінах)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Аўдыякнігі, спыненыя раней за гэты час, лічацца непраслуханымі.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Рэшта хвілін аўдыякнігі для працягу';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Калі пры спыненні да канца аўдыякнігі засталося менш за гэтую колькасць хвілін, яна лічыцца праслуханай.';

  @override
  String get adminBrandingSplashSection => 'Экран загрузкі';

  @override
  String get adminBrandingSectionWebClient => 'Вэб-кліент';

  @override
  String get adminBrandingSplashSizeHint =>
      'Уласныя выявы павінны мець суадносіны бакоў 16x9 і мінімальны памер 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress => 'Налады адраса сервера';

  @override
  String get adminNetworkingSectionHttps => 'Налады HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess => 'Налады аддаленага доступу';

  @override
  String get adminNetworkingSectionIpProtocols => 'Пратаколы IP';

  @override
  String get adminNetworkingSectionDiscovery => 'Выяўленне ў сетцы';

  @override
  String get adminNetworkingSectionFirewall => 'Налады брандмаўэра і проксі';

  @override
  String get adminNetworkingLocalHttpPort => 'Нумар лакальнага порта HTTP';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Нумар порта TCP для сервера HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Прымаць злучэнні на порце HTTPS. Каб гэта запрацавала, таксама трэба задаць дзейсны сертыфікат.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Нумар лакальнага порта HTTPS';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Нумар порта TCP для сервера HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Дадае падкаталог да URL сервера, напрыклад, https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress =>
      'Прывязаць да адраса лакальнай сеткі';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Перавызначае лакальны IP-адрас сервера HTTP. Пакіньце поле пустым, каб прывязаць да ўсіх адрасоў. Пасля змены патрэбен перазапуск.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP-адрасы або запісы IP/маска сеткі для сетак, якія лічацца лакальнымі пры абмежаванні прапускной здольнасці і аддаленага доступу. Пакіньце поле пустым, каб усе адрасы RFC1918 лічыліся лакальнымі.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP-адрасы або імёны хастоў проксі перад гэтым серверам. Патрэбны для чытання загалоўкаў X-Forwarded-For. Пасля змены патрэбен перазапуск.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Шлях да ўласнага сертыфіката SSL';

  @override
  String get adminNetworkingCertPathHelp =>
      'Шлях да файла PKCS #12 з сертыфікатам і закрытым ключом для TLS на ўласным дамене.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Увядзіце пароль, калі ён патрэбен для вашага сертыфіката.';

  @override
  String get adminNetworkingAllowRemote =>
      'Дазволіць аддаленыя падключэнні да гэтага сервера';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Калі выключана, усе аддаленыя падключэнні блакіруюцца.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP-адрасы або запісы IP/маска сеткі для аддаленых сетак. Пакіньце поле пустым, каб дазволіць усе аддаленыя адрасы.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Рэжым фільтрацыі аддаленых IP-адрасоў';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Публічны порт, перанакіраваны на лакальны порт HTTP.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Публічны порт, перанакіраваны на лакальны порт HTTPS.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'Уключыць аўтавыяўленне';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Дазваляе праграмам знаходзіць гэты сервер праз порт UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Выкарыстоўваць адзін і той жа апублікаваны URI сервера для ўнутранага і знешняга доступу';

  @override
  String get adminNetworkingPublishedUri => 'Апублікаваны URI сервера';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Перавызначае URI, які выдае сервер, у залежнасці ад інтэрфейсу або IP-адраса кліента.';

  @override
  String get adminNetworkingInternalUri => 'Унутраны URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Апублікаваны URI сервера для ўнутранага доступу.';

  @override
  String get adminNetworkingExternalUri => 'Знешні URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Апублікаваны URI сервера для знешняга доступу.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Іншыя апублікаваныя URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI для адной падсеткі або інтэрфейсу ў фармаце падсетка=URI.';

  @override
  String get adminBackupsHelp =>
      'Стварайце і аднаўляйце здымкі стану сервера. Яны могуць уключаць базу даных, метаданыя, субцітры і выявы для прадпрагляду пры перамотцы.';

  @override
  String get adminBackupDisclaimer =>
      'У залежнасці ад памеру бібліятэкі рэзервовае капіраванне можа заняць пэўны час.';

  @override
  String get adminBackupTasksWarningTitle => 'Выконваюцца запланаваныя задачы';

  @override
  String get adminBackupTasksWarning =>
      'Спыніце гэтыя задачы або дачакайцеся іх завяршэння, перш чым ствараць рэзервовую копію.';

  @override
  String get adminBackupArchiveNotFound =>
      'Сервер не змог знайсці гэты архіў рэзервовай копіі.';

  @override
  String get adminRestoreInProgress => 'Выконваецца аднаўленне';

  @override
  String get adminRestoreWaitingForServer =>
      'Чаканне аднаўлення работы сервера.';

  @override
  String get adminRestoreSucceeded => 'Аднаўленне завершана';

  @override
  String get adminLogWatch => 'Глядзець';

  @override
  String get adminLogStopWatching => 'Спыніць прагляд';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Пацвердзіць усталяванне плагіна';

  @override
  String get adminPluginInstallDisclaimer =>
      'Усталяванне старонняга плагіна звязана з рызыкай. Ён можа змяшчаць нестабільны або шкоднасны код і змяняцца ў любы момант. Усталёўвайце плагіны толькі ад аўтараў, якім давяраеце, і ўсведамляйце, што яны могуць рабіць: напрыклад, звяртацца да знешніх сэрвісаў, запавольваць сканіраванне бібліятэкі або ствараць фонавую нагрузку.';

  @override
  String get adminGroupOverview => 'Агляд';

  @override
  String get adminGroupLibrary => 'Бібліятэка';

  @override
  String get adminGroupPlayback => 'Прайграванне';

  @override
  String get adminGroupPeople => 'Людзі';

  @override
  String get adminGroupSystem => 'Сістэмны';

  @override
  String get adminAreasLabel => 'Раздзелы адміністравання';

  @override
  String get adminPagesLabel => 'Старонкі';

  @override
  String get adminPageDescDashboard =>
      'Стан сервера, сеансы і нядаўняя актыўнасць';

  @override
  String get adminPageDescAnalytics => 'Памеры бібліятэк, кодэкі і фарматы';

  @override
  String get adminPageDescActivity => 'Усё, што адбывалася на серверы';

  @override
  String get adminPageDescTasks => 'Сканіраванне, ачыстка і іх трыгеры';

  @override
  String get adminPageDescLibraries => 'Папкі, сканеры і загрузчыкі метаданых';

  @override
  String get adminPageDescDisplay =>
      'Як бібліятэкі адлюстроўваюцца для карыстальнікаў';

  @override
  String get adminPageDescMetadata => 'Прадвызначаныя мова, краіна і выявы';

  @override
  String get adminPageDescNfo => 'Чытанне і захаванне NFO для Kodi';

  @override
  String get adminPageDescLiveTv => 'Цюнеры, даныя тэлепраграмы і запісы';

  @override
  String get adminPageDescTranscoding =>
      'Апаратнае паскарэнне, кадзіроўшчыкі, тонавая карэкцыя';

  @override
  String get adminPageDescResume =>
      'Калі элементы лічацца распачатымі або прагледжанымі';

  @override
  String get adminPageDescStreaming =>
      'Абмежаванне бітрэйту для аддаленага доступу';

  @override
  String get adminPageDescTrickplay => 'Мініяцюры прадпрагляду пры перамотцы';

  @override
  String get adminPageDescUsers =>
      'Уліковыя запісы, доступ і бацькоўскі кантроль';

  @override
  String get adminPageDescDevices => 'Аўтарызаваныя прылады і іх назвы';

  @override
  String get adminPageDescApiKeys => 'Ключы для праграм і скрыптоў';

  @override
  String get adminPageDescSettings =>
      'Назва сервера, мова, шляхі, прадукцыйнасць';

  @override
  String get adminPageDescBranding =>
      'Паведамленне пры ўваходзе, уласны CSS, экран загрузкі';

  @override
  String get adminPageDescNetworking => 'Парты, HTTPS, LAN і аддалены доступ';

  @override
  String get adminPageDescPlugins => 'Усталяваныя плагіны і каталог';

  @override
  String get adminPageDescRepositories => 'Крыніцы плагінаў';

  @override
  String get adminPageDescBackups =>
      'Стварэнне і аднаўленне рэзервовых копій сервера';

  @override
  String get adminPageDescLogs => 'Файлы журнала сервера';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Пошук у наладах ($count)';
  }

  @override
  String get adminSearchNoResults => 'Няма адпаведных налад';

  @override
  String get adminSearchClear => 'Ачысціць пошук';

  @override
  String get adminUnsavedChanges => 'Незахаваныя змены';

  @override
  String get adminDiscard => 'Скінуць';

  @override
  String get adminLeaveTitle => 'Скінуць незахаваныя змены?';

  @override
  String get adminLeaveMessage => 'Змены на гэтай старонцы яшчэ не захаваны.';

  @override
  String get adminKeepEditing => 'Працягнуць рэдагаванне';

  @override
  String get adminDashboardLoadFailed =>
      'Не ўдалося загрузіць прыборную панэль';

  @override
  String get adminMediaOverview => 'Агляд СМІ';

  @override
  String get adminMediaTotalsError =>
      'Немагчыма загрузіць агульныя вынікі мультымедыя сервера.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Кароткае чытанне таго, колькі кантэнту знаходзіцца на гэтым серверы.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Даступныя абнаўленні плагінаў: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Убудовы, якія патрабуюць перазапуску: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Няўдалыя запланаваныя задачы: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Распаўсюджванне СМІ';

  @override
  String get analyticsVideoCodecs => 'Відэа кодэкі';

  @override
  String get analyticsAudioCodecs => 'Аўдыё кодэкі';

  @override
  String get analyticsContainers => 'Кантэйнеры';

  @override
  String get analyticsTopGenres => 'Лепшыя жанры';

  @override
  String get analyticsReleaseYears => 'Гады выпуску';

  @override
  String get analyticsContentRatings => 'Рэйтынгі кантэнту';

  @override
  String get analyticsRuntimeBuckets => 'Кашыны часу выканання';

  @override
  String get analyticsFileFormats => 'Фарматы файлаў';

  @override
  String get analyticsNoData => 'Няма даступных даных.';

  @override
  String get adminServerInfo => 'Інфармацыя аб серверы';

  @override
  String get adminRestartPending => 'Чакаецца перазапуск';

  @override
  String get adminServerPaths => 'Шляхі да сервера';

  @override
  String get adminServerActions => 'Дзеянні сервера';

  @override
  String get adminRestartServer => 'Перазапусціце сервер';

  @override
  String get adminShutdownServer => 'Выключэнне сервера';

  @override
  String get adminLibraryScanStarted => 'Пачата сканаванне бібліятэкі';

  @override
  String errorGeneric(String error) {
    return 'Памылка: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Ідзе перазагрузка сервера';

  @override
  String get adminServerRebootMessage =>
      'Ідзе перазагрузка сервера, перазапусціце Moonfin';

  @override
  String get adminActiveSessions => 'Актыўныя сеансы';

  @override
  String get adminSessionsLoadFailed => 'Не ўдалося загрузіць сеансы';

  @override
  String get adminNoActiveSessions => 'Няма актыўных сеансаў';

  @override
  String get adminRecentActivity => 'Апошнія дзеянні';

  @override
  String get adminNoRecentActivity => 'Няма апошніх дзеянняў';

  @override
  String adminCommandFailed(String error) {
    return 'Збой каманды: $error';
  }

  @override
  String get adminSendMessage => 'Адправіць паведамленне';

  @override
  String get adminMessageTextHint => 'Тэкст паведамлення';

  @override
  String get adminSetVolume => 'Усталюйце гучнасць';

  @override
  String get sessionPrev => 'Папярэд';

  @override
  String get sessionRewind => 'Перамотка назад';

  @override
  String get sessionForward => 'Наперад';

  @override
  String get sessionNext => 'Далей';

  @override
  String get sessionVolumeDown => 'Том -';

  @override
  String get sessionVolumeUp => 'Аб\'ём +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Зараз іграе';

  @override
  String get volume => 'Гучнасць';

  @override
  String get actions => 'Дзеянні';

  @override
  String get videoCodec => 'Відэа кодэк';

  @override
  String get audioCodec => 'Аўдыё кодэк';

  @override
  String get hwAccel => 'Апаратнае паскарэнне';

  @override
  String get completion => 'Завяршэнне';

  @override
  String get adminClearDates => 'Выразныя даты';

  @override
  String get adminActivitySeverityAll => 'Усе ўзроўні';

  @override
  String get adminActivityDateRange => 'Дыяпазон дат';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Не ўдалося загрузіць журнал актыўнасці: $error';
  }

  @override
  String get adminNoActivityEntries => 'Няма запісаў аб дзейнасці';

  @override
  String get adminEditDeviceName => 'Рэдагаваць назву прылады';

  @override
  String get adminCustomName => 'Карыстальніцкае імя';

  @override
  String get adminDeviceNameUpdated => 'Назва прылады абноўлена';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Не ўдалося абнавіць прыладу: $error';
  }

  @override
  String get adminDeleteDevice => 'Выдаліць прыладу';

  @override
  String get adminDeviceDeleted => 'Прылада выдалена';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Не ўдалося выдаліць прыладу: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Выдаліць прыладу «$name»? Карыстальніку спатрэбіцца ўвайсці зноў на гэтай прыладзе.';
  }

  @override
  String get adminDeleteAllDevices => 'Выдаліць усе прылады';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Выдаліць $count прылад? Закранутым карыстальнікам спатрэбіцца ўвайсці зноў. Вашай бягучай прылады гэта не тычыцца.';
  }

  @override
  String get adminDevicesDeletedAll => 'Прылады выдалены';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Некаторыя прылады выдалены; $count выдаліць не ўдалося.';
  }

  @override
  String get adminDevicesLoadFailed => 'Не ўдалося загрузіць прылады';

  @override
  String get adminSearchDevices => 'Пошук прылад';

  @override
  String get adminThisDevice => 'Гэта прылада';

  @override
  String get adminEditName => 'Рэдагаваць імя';

  @override
  String get adminLibrariesLoadFailed => 'Не ўдалося загрузіць бібліятэкі';

  @override
  String get adminNoLibraries => 'Бібліятэкі не настроены';

  @override
  String get adminScanAllLibraries => 'Сканаваць усе бібліятэкі';

  @override
  String get adminAddLibrary => 'Дадаць бібліятэку';

  @override
  String adminScanFailed(String error) {
    return 'Не ўдалося пачаць сканаванне: $error';
  }

  @override
  String get adminRenameLibrary => 'Перайменаваць бібліятэку';

  @override
  String get adminNewName => 'Новая назва';

  @override
  String adminLibraryRenamed(String name) {
    return 'Бібліятэка перайменавана ў \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Не ўдалося перайменаваць: $error';
  }

  @override
  String get adminDeleteLibrary => 'Выдаліць бібліятэку';

  @override
  String adminLibraryDeleted(String name) {
    return 'Бібліятэка \"$name\" выдалена';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Не ўдалося выдаліць бібліятэку: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Не ўдалося дадаць шлях: $error';
  }

  @override
  String get adminRemovePath => 'Выдаліць шлях';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Выдаліць \"$path\" з гэтай бібліятэкі?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Не ўдалося выдаліць шлях: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Не ўдалося загрузіць бібліятэку';

  @override
  String get adminNoMediaPaths => 'Шляхі носьбітаў не настроены';

  @override
  String get adminAddPath => 'Дадаць шлях';

  @override
  String get adminBrowseFilesystem => 'Агляд файлавай сістэмы сервера:';

  @override
  String get adminPreferredMetadataLanguage => 'Пераважная мова метададзеных';

  @override
  String get adminMetadataLanguageHint => 'напр. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Метададзеныя код краіны';

  @override
  String get adminMetadataCountryHint => 'напр. ЗША, Германія, Францыя';

  @override
  String get adminLibraryTabPaths => 'Шляхі';

  @override
  String get adminLibraryTabOptions => 'Параметры';

  @override
  String get adminLibraryTabDownloaders => 'Спампоўшчыкі';

  @override
  String get adminLibMetadataSavers => 'Захавальнікі метаданых';

  @override
  String get adminLibSubtitleDownloaders => 'Спампоўшчыкі субтытраў';

  @override
  String get adminLibLyricDownloaders => 'Спампоўшчыкі тэкстаў песень';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Спампоўшчыкі метаданых: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Крыніцы відарысаў: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Гэты сервер не прапануе спампоўшчыкаў для гэтага тыпу бібліятэкі.';

  @override
  String get adminLibrarySectionGeneral => 'Агульныя';

  @override
  String get adminLibrarySectionMetadata => 'Метаданыя';

  @override
  String get adminLibrarySectionEmbedded => 'Убудаваныя звесткі';

  @override
  String get adminLibrarySectionSubtitles => 'Субтытры';

  @override
  String get adminLibrarySectionImages => 'Відарысы';

  @override
  String get adminLibrarySectionSeries => 'Серыялы';

  @override
  String get adminLibrarySectionMusic => 'Музыка';

  @override
  String get adminLibrarySectionMovies => 'Фільмы';

  @override
  String get adminLibRealtimeMonitor => 'Уключыць маніторынг у рэальным часе';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Выяўляць змены файлаў і апрацоўваць іх аўтаматычна.';

  @override
  String get adminLibEnablePhotos => 'Паказваць фота';

  @override
  String get adminLibSaveLocalMetadata => 'Захоўваць ілюстрацыі ў медыяпапках';

  @override
  String get adminLibRefreshInterval => 'Аўтаматычнае абнаўленне метаданых';

  @override
  String get adminLibRefreshNever => 'Ніколі';

  @override
  String get adminLibDefault => 'Стандартна';

  @override
  String get adminLibDisplayTitle => 'Адлюстраванне';

  @override
  String get adminLibDisplaySection => 'Адлюстраванне бібліятэкі';

  @override
  String get adminLibFolderView =>
      'Паказваць выгляд папак для звычайных медыяпапак';

  @override
  String get adminLibSpecialsInSeasons =>
      'Паказваць спецвыпускі ў сезонах, дзе яны выйшлі';

  @override
  String get adminLibGroupMovies => 'Групаваць фільмы ў калекцыі';

  @override
  String get adminLibGroupShows => 'Групаваць серыялы ў калекцыі';

  @override
  String get adminLibExternalSuggestions =>
      'Паказваць знешняе змесціва ў прапановах';

  @override
  String get adminLibDateAddedSection => 'Паводзіны даты дадання';

  @override
  String get adminLibDateAddedLabel => 'Браць дату дадання з';

  @override
  String get adminLibDateAddedImport => 'Дата сканавання ў бібліятэку';

  @override
  String get adminLibDateAddedFile => 'Дата стварэння файла';

  @override
  String get adminLibMetadataTitle => 'Метаданыя і відарысы';

  @override
  String get adminLibMetadataLangSection => 'Пажаданая мова метаданых';

  @override
  String get adminLibChaptersSection => 'Раздзелы';

  @override
  String get adminLibDummyChapterDuration =>
      'Працягласць фіктыўнага раздзела (секунды)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Даўжыня раздзелаў, якія ствараюцца для медыя без іх. Задайце 0, каб адключыць.';

  @override
  String get adminLibChapterImageResolution =>
      'Раздзяляльнасць відарысаў раздзелаў';

  @override
  String get adminLibNfoTitle => 'Налады NFO';

  @override
  String get adminLibNfoHelp =>
      'Метаданыя NFO сумяшчальныя з Kodi і падобнымі кліентамі. Налады прымяняюцца да ўсіх бібліятэк, якія захоўваюць метаданыя NFO.';

  @override
  String get adminLibKodiUser =>
      'Карыстальнік, чые звесткі пра прагляд захоўваюцца ў файлах NFO';

  @override
  String get adminLibSaveImagePaths => 'Захоўваць шляхі відарысаў у файлах NFO';

  @override
  String get adminLibPathSubstitution =>
      'Уключыць падмену шляхоў для відарысаў NFO';

  @override
  String get adminLibExtraThumbs =>
      'Капіраваць відарысы extrafanart у папку extrathumbs';

  @override
  String get adminLibNone => 'Няма';

  @override
  String adminLibRefreshDays(int days) {
    return '$days дзён';
  }

  @override
  String get adminLibEmbeddedTitles => 'Выкарыстоўваць убудаваныя назвы';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Выкарыстоўваць убудаваныя назвы для дадаткаў';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Выкарыстоўваць убудаваныя звесткі пра эпізоды';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Дазволіць убудаваныя субтытры';

  @override
  String get adminLibEmbeddedAllowAll => 'Дазволіць усе';

  @override
  String get adminLibEmbeddedAllowText => 'Толькі тэкставыя';

  @override
  String get adminLibEmbeddedAllowImage => 'Толькі відарысы';

  @override
  String get adminLibEmbeddedAllowNone => 'Няма';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Прапускаць спампоўку, калі ёсць убудаваныя субтытры';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Прапускаць спампоўку, калі аўдыядарожка адпавядае мове спампоўкі';

  @override
  String get adminLibRequirePerfectMatch =>
      'Патрабаваць дакладнае супадзенне субтытраў';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Захоўваць субтытры ў медыяпапках';

  @override
  String get adminLibChapterImageExtraction => 'Здабываць відарысы раздзелаў';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Здабываць відарысы раздзелаў падчас сканавання бібліятэкі';

  @override
  String get adminLibTrickplayExtraction =>
      'Уключыць здабыванне відарысаў trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Здабываць відарысы trickplay падчас сканавання бібліятэкі';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Захоўваць відарысы trickplay у медыяпапках';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Аўтаматычна аб\'ядноўваць серыялы, размеркаваныя па некалькіх папках';

  @override
  String get adminLibSeasonZeroName => 'Назва нулявога сезона';

  @override
  String get adminLibLufsScan =>
      'Уключыць сканаванне LUFS для нармалізацыі гуку';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Аддаваць перавагу нестандартнаму тэгу выканаўцаў';

  @override
  String get adminLibAutoAddToCollection =>
      'Аўтаматычна дадаваць фільмы ў калекцыі';

  @override
  String get adminLibraryNameRequired => 'Увядзіце назву бібліятэкі';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Не ўдалося стварыць бібліятэку: $error';
  }

  @override
  String get adminLibraryName => 'Назва бібліятэкі';

  @override
  String get adminSelectedPaths => 'Выбраныя шляхі:';

  @override
  String get adminCreateLibrary => 'Стварыць бібліятэку';

  @override
  String get paths => 'Шляхі:';

  @override
  String get adminDisableUser => 'Адключыць карыстальніка';

  @override
  String get adminEnableUser => 'Уключыць карыстальніка';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Адключыць $name? Яны не змогуць увайсці.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Уключыць $name? Яны змогуць увайсці зноў.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Карыстальнік \"$name\" адключаны';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Карыстальнік \"$name\" уключаны';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Не ўдалося абнавіць палітыку карыстальніка: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Не ўдалося загрузіць карыстальнікаў';

  @override
  String get adminSearchUsers => 'Пошук карыстальнікаў';

  @override
  String get adminEditUser => 'Рэдагаваць карыстальніка';

  @override
  String get adminAddUser => 'Дадаць карыстальніка';

  @override
  String adminUserCreateFailed(String error) {
    return 'Не ўдалося стварыць карыстальніка: $error';
  }

  @override
  String get adminCreateUser => 'Стварыць карыстальніка';

  @override
  String get adminPasswordOptional => 'Пароль (неабавязкова)';

  @override
  String get adminUsernameRequired => 'Імя карыстальніка не можа быць пустым';

  @override
  String adminSaveFailed(String error) {
    return 'Не ўдалося захаваць: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Паролі не супадаюць';

  @override
  String adminFailed(String error) {
    return 'Збой: $error';
  }

  @override
  String get adminUserLoadFailed => 'Не ўдалося загрузіць карыстальніка';

  @override
  String get adminDeleteUser => 'Выдаліць карыстальніка';

  @override
  String get admin => 'Адмін';

  @override
  String get adminFullAccessWarning =>
      'Адміністратары маюць поўны доступ да сервера. Грант з асцярожнасцю.';

  @override
  String get administrator => 'Адміністратар';

  @override
  String get adminHiddenUser => 'Схаваны карыстальнік';

  @override
  String get adminAllowMediaPlayback => 'Дазволіць прайграванне мультымедыя';

  @override
  String get adminAllowAudioTranscoding => 'Дазволіць перакадзіраванне аўдыя';

  @override
  String get adminAllowVideoTranscoding => 'Дазволіць перакадзіраванне відэа';

  @override
  String get adminAllowRemuxing => 'Дазволіць рэмуксінг';

  @override
  String get adminForceRemoteTranscoding =>
      'Прымусовае перакадзіраванне аддаленай крыніцы';

  @override
  String get adminAllowContentDownloading => 'Дазволіць спампоўку кантэнту';

  @override
  String get adminAllowPublicSharing => 'Дазволіць публічны доступ';

  @override
  String get adminAllowRemoteControl =>
      'Дазволіць дыстанцыйнае кіраванне іншымі карыстальнікамі';

  @override
  String get adminAllowSharedDeviceControl =>
      'Дазволіць агульнае кіраванне прыладай';

  @override
  String get adminAllowRemoteAccess => 'Дазволіць аддалены доступ';

  @override
  String get adminLeaveEmptyNoLimit =>
      'Пакіньце пустым, каб не было абмежаванняў';

  @override
  String get adminMaxActiveSessions => 'Максімальная колькасць актыўных сесій';

  @override
  String get adminAllowLiveTvAccess => 'Дазволіць доступ да ТБ у прамым эфіры';

  @override
  String get adminAllowLiveTvManagement =>
      'Дазволіць кіраванне ТБ у прамым эфіры';

  @override
  String get adminAllowCollectionManagement => 'Дазволіць кіраванне калекцыяй';

  @override
  String get adminAllowSubtitleManagement => 'Дазволіць кіраванне субтытрамі';

  @override
  String get adminAllowLyricManagement => 'Дазволіць кіраванне тэкстамі';

  @override
  String get adminEnableAllLibraryAccess =>
      'Дазволіць доступ да ўсіх бібліятэк';

  @override
  String get adminChangePassword => 'Змяніць пароль';

  @override
  String get adminNewPassword => 'Новы пароль';

  @override
  String get adminConfirmPassword => 'Пацвердзіце пароль';

  @override
  String get adminSetPassword => 'Усталюйце пароль';

  @override
  String get adminResetPassword => 'Скінуць пароль';

  @override
  String get adminPasswordReset => 'Скід пароля';

  @override
  String get adminPasswordUpdated => 'Пароль абноўлены';

  @override
  String get adminUserSettings => 'Налады карыстальніка';

  @override
  String get adminLibraryAccess => 'Доступ да бібліятэкі';

  @override
  String get adminEnableAllDevices => 'Уключыць доступ да ўсіх прылад';

  @override
  String get adminEnableAllChannels => 'Уключыць доступ да ўсіх каналаў';

  @override
  String get adminParentalControl => 'Бацькоўскі кантроль';

  @override
  String get adminMaxParentalRating =>
      'Максімальны дазволены ўзроставы рэйтынг';

  @override
  String get adminMaxParentalRatingHint =>
      'Змесціва з вышэйшым рэйтынгам будзе схавана ад гэтага карыстальніка.';

  @override
  String get adminParentalRatingNone => 'Няма';

  @override
  String get adminBlockUnratedItems =>
      'Блакаваць элементы без рэйтынгу або з нераспазнаным рэйтынгам';

  @override
  String get adminUnratedBook => 'Кнігі';

  @override
  String get adminUnratedChannelContent => 'Каналы';

  @override
  String get adminUnratedLiveTvChannel => 'Жывое тэлебачанне';

  @override
  String get adminUnratedMovie => 'Фільмы';

  @override
  String get adminUnratedMusic => 'Музыка';

  @override
  String get adminUnratedTrailer => 'Трэйлеры';

  @override
  String get adminUnratedSeries => 'Серыялы';

  @override
  String get adminAccessSchedules => 'Расклады доступу';

  @override
  String get adminAccessSchedulesHint =>
      'Дазваляць доступ толькі ў пазначаны ніжэй час. Калі расклад не зададзены, доступ дазволены цэлы дзень.';

  @override
  String get adminAddSchedule => 'Дадаць расклад';

  @override
  String get adminScheduleDay => 'Дзень';

  @override
  String get adminScheduleStart => 'Пачатак';

  @override
  String get adminScheduleEnd => 'Канец';

  @override
  String get adminDayEveryday => 'Кожны дзень';

  @override
  String get adminDayWeekday => 'Будні дзень';

  @override
  String get adminDayWeekend => 'Выхадныя';

  @override
  String get adminDaySunday => 'Нядзеля';

  @override
  String get adminDayMonday => 'Панядзелак';

  @override
  String get adminDayTuesday => 'Аўторак';

  @override
  String get adminDayWednesday => 'Серада';

  @override
  String get adminDayThursday => 'Чацвер';

  @override
  String get adminDayFriday => 'Пятніца';

  @override
  String get adminDaySaturday => 'Субота';

  @override
  String get adminAllowedTags => 'Дазволеныя тэгі';

  @override
  String get adminAllowedTagsHint =>
      'Паказваецца толькі змесціва з гэтымі тэгамі. Пакіньце пустым, каб дазволіць усё.';

  @override
  String get adminBlockedTags => 'Заблакаваныя тэгі';

  @override
  String get adminBlockedTagsHint =>
      'Змесціва з гэтымі тэгамі схавана ад гэтага карыстальніка.';

  @override
  String get adminAddTag => 'Дадаць тэг';

  @override
  String get adminAuthProvider => 'Пастаўшчык аўтэнтыфікацыі';

  @override
  String get adminPasswordResetProvider => 'Пастаўшчык скіду пароля';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Максімум няўдалых спроб уваходу да блакіроўкі';

  @override
  String get adminLoginAttemptsHint =>
      'Задайце 0 для стандартнага значэння або -1, каб адключыць блакіроўку.';

  @override
  String get adminSyncPlayAccess => 'Доступ да SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Дазволіць ствараць групы і далучацца да іх';

  @override
  String get adminSyncPlayJoin => 'Дазволіць далучацца да груп';

  @override
  String get adminSyncPlayNone => 'Няма доступу';

  @override
  String get adminContentDeletionFolders => 'Дазволіць выдаленне змесціва з';

  @override
  String get adminResetPasswordWarning =>
      'Гэта выдаліць пароль. Карыстальнік зможа ўвайсці без пароля.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Сервер вярнуў HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Вы ўпэўнены, што хочаце выдаліць $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Карыстальнік \"$name\" выдалены';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Не ўдалося выдаліць карыстальніка: $error';
  }

  @override
  String get adminCreateApiKey => 'Стварыць ключ API';

  @override
  String get adminAppName => 'Назва праграмы';

  @override
  String get adminApiKeyCreated => 'Ключ API створаны';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ключ створаны паспяхова. Сервер не вярнуў токен. Праверце ключы API сервера.';

  @override
  String get adminKeyCopied => 'Ключ скапіраваны ў буфер абмену';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Не ўдалося стварыць ключ: $error';
  }

  @override
  String get adminKeyTokenMissing => 'У адказе сервера адсутнічае токен ключа';

  @override
  String get adminRevokeApiKey => 'Адклікаць ключ API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Адклікаць ключ для $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Ключ API ануляваны';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Не ўдалося адклікаць ключ: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Не ўдалося загрузіць ключы API';

  @override
  String get adminApiKeysTitle => 'Ключы API';

  @override
  String get adminCreateKey => 'Стварыць ключ';

  @override
  String get adminNoApiKeys => 'Ключы API не знойдзены';

  @override
  String get adminUnknownApp => 'Невядомая праграма';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Маркер: $token\\nСтвораны: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Стварыць рэзервовую копію';

  @override
  String get adminBackupDatabase => 'База даных';

  @override
  String get adminBackupDatabaseAlways => 'Уключаецца заўсёды';

  @override
  String get adminBackupMetadata => 'Метаданыя';

  @override
  String get adminBackupSubtitles => 'Субтытры';

  @override
  String get adminBackupTrickplay => 'Відарысы Trickplay';

  @override
  String get adminCreatingBackup => 'Стварэнне рэзервовай копіі...';

  @override
  String get adminBackupCreated => 'Рэзервовае капіраванне паспяхова створана';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Не ўдалося стварыць рэзервовую копію: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Рэзервовы шлях адсутнічае ў адказе сервера';

  @override
  String adminBackupManifest(String name) {
    return 'Маніфест: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Не ўдалося загрузіць маніфест: $error';
  }

  @override
  String get adminConfirmRestore => 'Пацвердзіце аднаўленне';

  @override
  String get adminRestoringBackup => 'Аднаўленне рэзервовай копіі...';

  @override
  String adminRestoreFailed(String error) {
    return 'Не ўдалося аднавіць рэзервовую копію: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Не ўдалося загрузіць рэзервовыя копіі';

  @override
  String get adminCreateBackup => 'Стварыць рэзервовую копію';

  @override
  String get adminNoBackups => 'Рэзервовыя копіі не знойдзены';

  @override
  String get adminViewDetails => 'Глядзець падрабязнасці';

  @override
  String get restore => 'Аднавіць';

  @override
  String get adminLogsLoadFailed => 'Не ўдалося загрузіць журналы сервера';

  @override
  String get adminNoLogFiles => 'Файлы часопісаў не знойдзены';

  @override
  String get adminLogCopied => 'Журнал скапіраваны ў буфер абмену';

  @override
  String get adminSaveLogFile => 'Захаваць файл журнала';

  @override
  String adminSavedTo(String path) {
    return 'Захавана ў $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Не ўдалося захаваць файл: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Не ўдалося загрузіць $fileName';
  }

  @override
  String get adminSearchInLog => 'Пошук у журнале';

  @override
  String get adminNoMatchingLines => 'Няма адпаведных радкоў';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Не ўдалося загрузіць задачы: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Запланаваных заданняў не знойдзена';

  @override
  String get adminNoTasksMatchFilter =>
      'Няма задач, якія адпавядаюць бягучаму фільтру';

  @override
  String adminTaskStartFailed(String error) {
    return 'Не ўдалося пачаць заданне: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Не ўдалося спыніць задачу: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Не ўдалося загрузіць задачу: $error';
  }

  @override
  String get adminRunNow => 'Бяжы зараз';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Не ўдалося выдаліць трыгер: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Не атрымалася дадаць трыгер: $error';
  }

  @override
  String get adminLastExecution => 'Апошняе пакаранне';

  @override
  String get adminTriggers => 'Трыгеры';

  @override
  String get adminAddTrigger => 'Дадаць трыгер';

  @override
  String get adminNoTriggers => 'Трыгеры не настроены';

  @override
  String get adminTriggerType => 'Тып трыгера';

  @override
  String get adminNoLimit => 'Няма абмежаванняў';

  @override
  String adminHours(String hours) {
    return '$hours гадзін(ы)';
  }

  @override
  String get adminDayOfWeek => 'Дзень тыдня';

  @override
  String get adminSearchPlugins => 'Пошук плагінаў...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Не ўдалося пераключыць плагін: $error';
  }

  @override
  String get adminUninstallPlugin => 'Выдаліць плагін';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Вы ўпэўнены, што хочаце выдаліць \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Не ўдалося выдаліць плагін: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Не ўдалося ўсталяваць пакет: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Не ўдалося ўсталяваць абнаўленне: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Не ўдалося загрузіць плагіны: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Няма плагінаў, якія адпавядаюць вашаму пошуку';

  @override
  String get adminNoPluginsInstalled => 'Убудоў не ўстаноўлена';

  @override
  String adminInstallUpdate(String version) {
    return 'Усталяваць абнаўленне (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Не ўдалося загрузіць каталог: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Няма пакетаў, якія адпавядаюць вашаму пошуку';

  @override
  String get adminNoPackagesAvailable => 'Няма даступных пакетаў';

  @override
  String get adminExperimentalIntegration => 'Эксперыментальная інтэграцыя';

  @override
  String get adminExperimentalWarning =>
      'Інтэграцыя налад плагіна ўсё яшчэ эксперыментальная. Некаторыя старонкі налад могуць адлюстроўвацца няправільна.';

  @override
  String get continueAction => 'Працягнуць';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" будзе выдалены пасля перазапуску сервера';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Не ўдалося выдаліць: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Абнаўленне \"$name\" да v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Не ўдалося загрузіць плагін: $error';
  }

  @override
  String get adminPluginNotFound => 'Плагін не знойдзены';

  @override
  String adminPluginVersion(String version) {
    return 'Версія $version';
  }

  @override
  String get adminEnablePlugin => 'Уключыць убудову';

  @override
  String get adminPluginSettingsPage => 'Старонка налад плагіна';

  @override
  String get adminRevisionHistory => 'Гісторыя версій';

  @override
  String get adminNoChangelog => 'Журнал змяненняў адсутнічае.';

  @override
  String get adminRemoveRepository => 'Выдаліць рэпазітар';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Вы ўпэўнены, што хочаце выдаліць \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Не ўдалося захаваць рэпазітары: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Не ўдалося загрузіць рэпазітары: $error';
  }

  @override
  String get adminRepositoryNameHint => 'напр. Jellyfin Стабільны';

  @override
  String get adminRepositoryUrl => 'URL рэпазітара';

  @override
  String get adminAddEntry => 'Дадаць запіс';

  @override
  String get adminInvalidUrl => 'Няправільны URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Немагчыма загрузіць налады плагіна: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Немагчыма адкрыць $uri';
  }

  @override
  String get adminOpenInBrowser => 'Адкрыць у браўзеры';

  @override
  String get adminOpenExternally => 'Адкрыты звонку';

  @override
  String get adminGeneralSettings => 'Агульныя налады';

  @override
  String get adminServerName => 'Імя сервера';

  @override
  String get adminPreferredMetadataCountry => 'Пераважная краіна метаданых';

  @override
  String get adminCachePath => 'Шлях кэша';

  @override
  String get adminMetadataPath => 'Шлях метаданых';

  @override
  String get adminLibraryScanConcurrency => 'Паралельнае сканаванне бібліятэкі';

  @override
  String get adminParallelImageEncodingLimit =>
      'Ліміт паралельнага кадавання выявы';

  @override
  String get adminSlowResponseThreshold => 'Парог павольнай рэакцыі (мс)';

  @override
  String get adminBrandingLoadFailed => 'Не ўдалося загрузіць налады брэндынгу';

  @override
  String get adminLoginDisclaimer => 'Адмова ад ўваходу';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML, які адлюстроўваецца пад формай уваходу';

  @override
  String get adminCustomCss => 'Карыстальніцкі CSS';

  @override
  String get adminCustomCssHint =>
      'Карыстальніцкі CSS, ужыты да вэб-інтэрфейсу';

  @override
  String get adminEnableSplashScreen => 'Уключыць застаўку';

  @override
  String get adminStreamingLoadFailed =>
      'Не атрымалася загрузіць налады струменевай перадачы';

  @override
  String get adminStreamingDescription =>
      'Усталюйце глабальныя ліміты бітрэйту струменевай перадачы для аддаленых злучэнняў.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Ліміт бітрэйту аддаленага кліента (Мбіт/с)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Пакіньце пустым або 0 для неабмежаванага';

  @override
  String get adminPlaybackLoadFailed =>
      'Не ўдалося загрузіць налады прайгравання';

  @override
  String get adminHardwareAcceleration => 'Апаратнае паскарэнне';

  @override
  String get adminVaapiDevice => 'Прылада VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Уключыць апаратнае кадзіраванне';

  @override
  String get adminEnableHardwareDecoding =>
      'Уключыць апаратнае дэкадаванне для:';

  @override
  String get adminEncodingThreads => 'Кадзіроўка нітак';

  @override
  String get adminAutomatic => '0 = аўтаматычны';

  @override
  String get adminTranscodingTempPath => 'Часовы шлях перакадзіравання';

  @override
  String get adminEnableFallbackFont => 'Уключыць рэзервовы шрыфт';

  @override
  String get adminFallbackFontPath => 'Шлях рэзервовага шрыфта';

  @override
  String get adminAllowSegmentDeletion => 'Дазволіць выдаленне сегмента';

  @override
  String get adminSegmentKeepSeconds => 'Працягласць сегмента (секунды)';

  @override
  String get adminThrottleBuffering => 'Буферызацыя дросельнай засланкі';

  @override
  String get adminTrickplayLoadFailed =>
      'Не ўдалося загрузіць налады trickplay';

  @override
  String get adminEnableHardwareAcceleration => 'Уключыць апаратнае паскарэнне';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Уключыць выманне толькі ключавых кадраў';

  @override
  String get adminKeyFrameSubtitle => 'Хутчэй, але з меншай дакладнасцю';

  @override
  String get adminScanBehavior => 'Паводзіны сканавання';

  @override
  String get adminProcessPriority => 'Прыярытэт працэсу';

  @override
  String get adminImageSettings => 'Налады выявы';

  @override
  String get adminIntervalMs => 'Інтэрвал (мс)';

  @override
  String get adminCaptureFrameSubtitle => 'Як часта здымаць кадры';

  @override
  String get adminWidthResolutions => 'Раздзяленні па шырыні';

  @override
  String get adminTileWidth => 'Шырыня пліткі';

  @override
  String get adminTileHeight => 'Вышыня пліткі';

  @override
  String get adminQualitySubtitle =>
      'Больш нізкія значэнні = лепшая якасць, большыя файлы';

  @override
  String get adminProcessThreads => 'Апрацаваць ніткі';

  @override
  String get adminResumeLoadFailed => 'Не ўдалося загрузіць налады рэзюмэ';

  @override
  String get adminResumeDescription =>
      'Наладзьце, калі змесціва павінна быць пазначана як прайгранае часткова або прайгранае цалкам.';

  @override
  String get adminMinResumePercentage => 'Мінімальны працэнт рэзюмэ';

  @override
  String get adminMinResumeSubtitle =>
      'Змесціва павінна быць прайграна пасля гэтага адсотка, каб захаваць прагрэс';

  @override
  String get adminMaxResumePercentage => 'Максімальны працэнт рэзюмэ';

  @override
  String get adminMaxResumeSubtitle =>
      'Кантэнт лічыцца цалкам прайграным пасля гэтага працэнта';

  @override
  String get adminMinResumeDuration =>
      'Мінімальная працягласць аднаўлення (секунды)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Элементы, карацейшыя за гэты, нельга аднавіць';

  @override
  String get adminMinAudiobookResume => 'Мінімальны працэнт рэзюмэ аўдыякніг';

  @override
  String get adminMaxAudiobookResume => 'Максімальны працэнт рэзюмэ аўдыякніг';

  @override
  String get adminNetworkingLoadFailed => 'Не ўдалося загрузіць налады сеткі';

  @override
  String get adminNetworkingWarning =>
      'Змены налад сеткі могуць запатрабаваць перазагрузкі сервера.';

  @override
  String get adminEnableRemoteAccess => 'Уключыць аддалены доступ';

  @override
  String get ports => 'Парты';

  @override
  String get adminHttpPort => 'Порт HTTP';

  @override
  String get adminHttpsPort => 'Порт HTTPS';

  @override
  String get adminPublicHttpsPort => 'Публічны порт HTTPS';

  @override
  String get adminBaseUrl => 'Базавы URL';

  @override
  String get adminBaseUrlHint => 'напр. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Уключыць HTTPS';

  @override
  String get adminLocalNetwork => 'Лакальная сетка';

  @override
  String get adminLocalNetworkAddresses => 'Адрасы лакальнай сеткі';

  @override
  String get adminKnownProxies => 'Вядомыя проксі';

  @override
  String get adminRemoteIpFilter => 'Аддалены IP-фільтр';

  @override
  String get adminRemoteIpFilterEntries => 'Аддалены IP-фільтр';

  @override
  String get adminCertificatePath => 'Шлях сертыфіката';

  @override
  String get whitelist => 'Белы спіс';

  @override
  String get blacklist => 'Чорны спіс';

  @override
  String get notSet => 'Не ўстаноўлена';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Не ўдалося загрузіць метаданыя: $error';
  }

  @override
  String get adminRefreshMetadata => 'Абнавіць метаданыя';

  @override
  String get recursive => 'Рэкурсіўны';

  @override
  String get adminReplaceAllMetadata => 'Замяніць усе метаданыя';

  @override
  String get adminMetadataRefreshRequested => 'Запытана абнаўленне метаданых';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Не ўдалося абнавіць метаданыя: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Аддаленых супадзенняў не знойдзена';

  @override
  String get adminRemoteResults => 'Аддаленыя вынікі';

  @override
  String get adminRemoteMetadataApplied => 'Ужытыя аддаленыя метаданыя';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Збой аддаленага пошуку: $error';
  }

  @override
  String get adminUpdateContentType => 'Абнавіць тып кантэнту';

  @override
  String get adminContentType => 'Тып кантэнту';

  @override
  String get adminContentTypeUpdated => 'Тып кантэнту абноўлены';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Не ўдалося абнавіць тып кантэнту: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Не ўдалося загрузіць рэдактар ​​метададзеных';

  @override
  String get adminNoPeopleEntries => 'Няма запісаў людзей';

  @override
  String get adminNoExternalIds => 'Няма даступных знешніх ідэнтыфікатараў';

  @override
  String adminImageUpdated(String imageType) {
    return 'Відарыс $imageType абноўлены';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Не ўдалося спампаваць выяву: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Фармат выявы не падтрымліваецца';

  @override
  String get adminImageReadFailed => 'Не ўдалося прачытаць выбраную выяву';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType выява запампавана';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Не ўдалося загрузіць выяву: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Выдаліць выяву $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Выява $imageType выдалена';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Не ўдалося выдаліць выяву: $error';
  }

  @override
  String get adminAllProviders => 'Усе правайдэры';

  @override
  String get adminNoRemoteImages => 'Аддаленыя выявы не знойдзены';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Памылка выяўлення цюнэра: $error';
  }

  @override
  String get adminTunerTypeM3u => 'Цюнер M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Файл або URL';

  @override
  String get adminTunerIpAddress => 'IP-адрас цюнера';

  @override
  String get adminTunerFriendlyName => 'Зручная назва';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Ліміт адначасовых злучэнняў';

  @override
  String get adminTunerCountHelp =>
      'Максімальная колькасць патокаў, якія цюнер дазваляе адначасова. Задайце 0 для неабмежаванай колькасці.';

  @override
  String get adminTunerFallbackBitrate =>
      'Рэзервовы максімальны бітрэйт патоку';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Імпартаваць толькі выбраныя каналы';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Дазволіць апаратнае транскадаванне';

  @override
  String get adminTunerAllowFmp4 => 'Дазволіць кантэйнер транскадавання fMP4';

  @override
  String get adminTunerAllowStreamSharing =>
      'Дазволіць сумеснае выкарыстанне патоку';

  @override
  String get adminTunerEnableStreamLooping => 'Уключыць зацыкліванне патоку';

  @override
  String get adminTunerIgnoreDts => 'Ігнараваць DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Чытаць уваход з зыходнай частатой кадраў';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Файл або URL';

  @override
  String get adminXmltvMoviePrefix => 'Прэфікс фільмаў';

  @override
  String get adminXmltvMovieCategories => 'Катэгорыі фільмаў';

  @override
  String get adminXmltvCategoriesHelp =>
      'Раздзяляйце некалькі катэгорый вертыкальнай рыскай.';

  @override
  String get adminXmltvKidsCategories => 'Дзіцячыя катэгорыі';

  @override
  String get adminXmltvNewsCategories => 'Катэгорыі навін';

  @override
  String get adminXmltvSportsCategories => 'Спартыўныя катэгорыі';

  @override
  String get adminSdUsername => 'Імя карыстальніка';

  @override
  String get adminSdPassword => 'Пароль';

  @override
  String get adminSdCountry => 'Краіна';

  @override
  String get adminSdCountrySelect => 'Выберыце краіну';

  @override
  String get adminSdPostalCode => 'Паштовы індэкс';

  @override
  String get adminEnableAllTuners => 'Уключыць усе цюнеры';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Не ўдалося выдаліць цюнэр: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Не ўдалося выдаліць пастаўшчыка: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Шлях запісу серыі';

  @override
  String get adminMovieRecordingPath => 'Шлях для запісу фільмаў';

  @override
  String get adminGuideDaysAuto => 'Аўтаматычна';

  @override
  String get adminRecordingPostProcessor => 'Шлях да праграмы постапрацоўкі';

  @override
  String get adminRecordingPostProcessorArgs => 'Аргументы постапрацоўшчыка';

  @override
  String get adminSaveRecordingNfo => 'Захоўваць метаданыя NFO для запісаў';

  @override
  String get adminSaveRecordingImages => 'Захоўваць відарысы запісаў';

  @override
  String get adminLiveTvSectionPaths => 'Шляхі запісу';

  @override
  String get adminLiveTvSectionPostProcessing => 'Постапрацоўка';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Не ўдалося захаваць налады: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Не ўдалося загрузіць адміністраванне Live TV';

  @override
  String get adminTunerDevices => 'Цюнэры прылад';

  @override
  String get adminNoTunerHosts => 'Хасты цюнэра не настроены';

  @override
  String get adminGuideProviders => 'Пастаўшчыкі гідаў';

  @override
  String get adminGuideRefreshStarted => 'Абнаўленне даных праграмы пачалося';

  @override
  String get adminGuideRefreshUnavailable =>
      'Задача абнаўлення праграмы недаступная на гэтым серверы.';

  @override
  String get adminNoListingProviders => 'Пастаўшчыкі спісаў не настроены';

  @override
  String get adminSettingsSaved => 'Налады захаваны';

  @override
  String get adminBackupsNotAvailable =>
      'Рэзервовыя копіі недаступныя на гэтай зборцы сервера.';

  @override
  String get adminRestoreWarning1 =>
      'Пры аднаўленні УСЕ бягучыя даныя сервера будуць заменены дадзенымі рэзервовай копіі.';

  @override
  String get adminRestoreWarning2 =>
      'Бягучыя налады сервера, карыстальнікі і дадзеныя бібліятэкі будуць перазапісаны.';

  @override
  String get adminRestoreWarning3 => 'Пасля аднаўлення сервер перазапусціцца.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Аднавіць рэзервовую копію $name зараз?';
  }

  @override
  String get adminBackupsTitle => 'Рэзервовыя копіі';

  @override
  String get adminUnknownDate => 'Невядомая дата';

  @override
  String get adminUnnamedBackup => 'Рэзервовае капіраванне без назвы';

  @override
  String get adminApply => 'Ужыць';

  @override
  String get adminLogsTitle => 'Журналы сервера';

  @override
  String get adminLogsNewestFirst => 'Спачатку найноўшыя';

  @override
  String get adminLogsOldestFirst => 'Спачатку самыя старыя';

  @override
  String get adminLogsJustNow => 'Толькі што';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutesхв таму';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hoursгадз таму';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$daysдзён таму';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Не ўдалося загрузіць $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return 'Супадзенні $count';
  }

  @override
  String get adminLogViewerNoMatches => 'Няма адпаведных радкоў';

  @override
  String get adminMetadataEditorTitle => 'Рэдактар ​​метададзеных';

  @override
  String get adminMetadataIdentify => 'Апазнаць';

  @override
  String get adminMetadataType => 'Тып';

  @override
  String get adminMetadataDetails => 'Дэталі';

  @override
  String get adminMetadataExternalIds => 'Знешнія ідэнтыфікатары';

  @override
  String get adminMetadataImages => 'Малюнкі';

  @override
  String get adminMetadataFieldTitle => 'Назва';

  @override
  String get adminMetadataFieldSortTitle => 'Назва сартавання';

  @override
  String get adminMetadataFieldOriginalTitle => 'Арыгінальная назва';

  @override
  String get adminMetadataFieldPremiereDate => 'Дата прэм\'еры (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldEndDate => 'Дата заканчэння (ГГГГ-ММ-ДД)';

  @override
  String get adminMetadataFieldProductionYear => 'Год вытворчасці';

  @override
  String get adminMetadataFieldOfficialRating => 'Афіцыйны рэйтынг';

  @override
  String get adminMetadataFieldCommunityRating => 'Рэйтынг супольнасці';

  @override
  String get adminMetadataFieldCriticRating => 'Рэйтынг крытыкаў';

  @override
  String get adminMetadataFieldCustomRating => 'Уласны рэйтынг';

  @override
  String get adminMetadataFieldTagline => 'Слоган';

  @override
  String get adminMetadataFieldOverview => 'Агляд';

  @override
  String get adminMetadataFieldDisplayOrder => 'Парадак адлюстравання';

  @override
  String get adminMetadataDisplayOrderAired => 'У парадку эфіру';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Дата першага эфіру';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Абсалютнае';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Лічбавы';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Сюжэтная арка';

  @override
  String get adminMetadataDisplayOrderProduction => 'Вытворчы парадак';

  @override
  String get adminMetadataDisplayOrderTv => 'тэлевізар';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Альтэрнатыўны';

  @override
  String get adminMetadataDisplayOrderRegional => 'Рэгіянальны';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Альтэрнатыўны DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Дата змены';

  @override
  String get adminMetadataDisplayOrderSortName => 'Назва для сартавання';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Дата выхаду';

  @override
  String get adminMetadataSettings => 'Налады метаданых';

  @override
  String get adminMetadataDownloadLanguage => 'Пераважная мова спампоўкі';

  @override
  String get adminMetadataCountryRegion => 'Краіна/рэгіён';

  @override
  String get adminMetadataInheritHelp =>
      'Пакіньце значэнне «Па змаўчанні», каб успадкаваць наладу ад бацькоўскага элемента або прадвызначаную наладу сервера.';

  @override
  String get adminMetadataField3DFormat => '3D-фармат';

  @override
  String get adminMetadataPersonKindActor => 'Акцёр';

  @override
  String get adminMetadataPersonKindDirector => 'Рэжысёр';

  @override
  String get adminMetadataPersonKindComposer => 'Кампазітар';

  @override
  String get adminMetadataPersonKindWriter => 'Сцэнарыст';

  @override
  String get adminMetadataPersonKindGuestStar => 'Запрошаная зорка';

  @override
  String get adminMetadataPersonKindProducer => 'Прадзюсар';

  @override
  String get adminMetadataPersonKindConductor => 'Дырыжор';

  @override
  String get adminMetadataPersonKindLyricist => 'Аўтар тэксту';

  @override
  String get adminMetadataPersonKindArranger => 'Аранжыроўшчык';

  @override
  String get adminMetadataPersonKindEngineer => 'Інжынер';

  @override
  String get adminMetadataPersonKindMixer => 'Інжынер звядзення';

  @override
  String get adminMetadataPersonKindRemixer => 'Аўтар рэмікса';

  @override
  String get adminMetadataPersonKindCreator => 'Стваральнік';

  @override
  String get adminMetadataPersonKindArtist => 'Выканаўца';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Выканаўца альбома';

  @override
  String get adminMetadataPersonKindAuthor => 'Аўтар';

  @override
  String get adminMetadataPersonKindIllustrator => 'Ілюстратар';

  @override
  String get adminMetadataPersonKindPenciller => 'Мастак (аловак)';

  @override
  String get adminMetadataPersonKindInker => 'Мастак (туш)';

  @override
  String get adminMetadataPersonKindColorist => 'Каларыст';

  @override
  String get adminMetadataPersonKindLetterer => 'Мастак шрыфтоў';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Мастак вокладкі';

  @override
  String get adminMetadataPersonKindEditor => 'Рэдактар';

  @override
  String get adminMetadataPersonKindTranslator => 'Перакладчык';

  @override
  String get adminMetadataPersonKindNarrator => 'Апавядальнік';

  @override
  String get adminMetadataAirDays => 'Дні выхаду ў эфір';

  @override
  String get adminMetadataLockItem =>
      'Заблакіраваць гэты элемент, каб прадухіліць змяненне метаданых у будучыні';

  @override
  String get adminMetadataEnabledFields => 'Уключаныя палі';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Зніміце пазнаку з поля, каб заблакіраваць яго і прадухіліць змяненне даных.';

  @override
  String get adminMetadataLockFieldName => 'Імя';

  @override
  String get adminMetadataLockFieldOverview => 'Агляд';

  @override
  String get adminMetadataLockFieldGenres => 'Жанры';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Бацькоўскі рэйтынг';

  @override
  String get adminMetadataLockFieldCast => 'Людзі';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Месцы вытворчасці';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Месца нараджэння';

  @override
  String get adminMetadataLockFieldRuntime => 'Час выканання';

  @override
  String get adminMetadataLockFieldStudios => 'Студыі';

  @override
  String get adminMetadataLockFieldTags => 'Тэгі';

  @override
  String get adminMetadataGenres => 'Жанры';

  @override
  String get adminMetadataTags => 'Тэгі';

  @override
  String get adminMetadataStudios => 'Студыі';

  @override
  String get adminMetadataPeople => 'Людзі';

  @override
  String get adminMetadataAddGenre => 'Дадаць жанр';

  @override
  String get adminMetadataAddTag => 'Дадаць тэг';

  @override
  String get adminMetadataAddStudio => 'Дадаць студыю';

  @override
  String get adminMetadataAddPerson => 'Дадаць чалавека';

  @override
  String get adminMetadataEditPerson => 'Рэдагаваць асобу';

  @override
  String get adminMetadataRole => 'Роля';

  @override
  String get adminMetadataImagePrimary => 'Першасны';

  @override
  String get adminMetadataImageBackdrop => 'Фон';

  @override
  String get adminMetadataImageLogo => 'Лагатып';

  @override
  String get adminMetadataImageBanner => 'Расцяжка';

  @override
  String get adminMetadataImageThumb => 'Вялікі палец';

  @override
  String get adminMetadataProvider => 'Правайдэр';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Відарыс $imageType абноўлены';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType выява запампавана';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Выява $imageType выдалена';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Не ўдалося спампаваць выяву: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Не ўдалося прачытаць выбраную выяву';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Не ўдалося загрузіць выяву: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Выдаліць выяву $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Гэта выдаляе бягучую выяву з элемента.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Не ўдалося выдаліць выяву: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Выберыце выяву $imageType';
  }

  @override
  String get adminMetadataUpload => 'Загрузіць';

  @override
  String get adminMetadataUpdate => 'Абнаўленне';

  @override
  String get adminMetadataRemoteImage => 'Выдалены малюнак';

  @override
  String get adminPluginsInstalled => 'Усталяваны';

  @override
  String get adminPluginsCatalog => 'Каталог';

  @override
  String get adminPluginsActive => 'Актыўны';

  @override
  String get adminPluginsRestart => 'Перазапуск';

  @override
  String get adminPluginsRestartRequired => 'Патрэбны перазапуск';

  @override
  String get adminPluginsNoSearchResults =>
      'Няма плагінаў, якія адпавядаюць вашаму пошуку';

  @override
  String get adminPluginsNoneInstalled => 'Убудоў не ўстаноўлена';

  @override
  String get adminPluginsNoneActive => 'Няма актыўных плагінаў';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Няма плагінаў, якія патрабуюць перазапуску сервера';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Абнаўленне даступна: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Абнаўленне даступна';

  @override
  String get adminPluginsPendingRemoval => 'Чакае выдалення пасля перазапуску';

  @override
  String get adminPluginsChangesPending => 'Змены чакаюць перазапуску';

  @override
  String get adminPluginsEnable => 'Уключыць';

  @override
  String get adminPluginsDisable => 'Адключыць';

  @override
  String get adminPluginsInstallUpdate => 'Усталяваць абнаўленне';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Усталяваць абнаўленне (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Няма пакетаў, якія адпавядаюць вашаму пошуку';

  @override
  String get adminPluginsCatalogEmpty => 'Няма даступных пакетаў';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" усталёўваецца...';
  }

  @override
  String get adminPluginDetailExperimental => 'Эксперыментальная інтэграцыя';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Інтэграцыя налад плагіна ўсё яшчэ эксперыментальная. Некаторыя палі або макеты пакуль могуць адлюстроўвацца няправільна.';

  @override
  String get adminPluginDetailToggle404 =>
      'Не ўдалося пераключыць плагін. Сервер не можа знайсці гэту версію плагіна. Паспрабуйце абнавіць плагіны, а потым паўтарыце спробу.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Не ўдалося пераключыць плагін. Падрабязнасці праверце ў журналах сервера.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Налады';
  }

  @override
  String get adminPluginDetailDetails => 'Дэталі';

  @override
  String get adminPluginDetailDeveloper => 'Распрацоўшчык';

  @override
  String get adminPluginDetailRepository => 'Сховішча';

  @override
  String get adminPluginDetailBundled => 'У камплекце';

  @override
  String get adminPluginDetailEnablePlugin => 'Уключыць убудову';

  @override
  String get adminPluginDetailRestartRequired =>
      'Каб змены ўступілі ў сілу, патрабуецца перазапуск сервера.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Гэты плагін будзе выдалены пасля перазапуску сервера.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Гэты плагін працаваў няправільна і можа працаваць некарэктна.';

  @override
  String get adminPluginDetailNotSupported =>
      'Гэты плагін не падтрымліваецца бягучай версіяй сервера.';

  @override
  String get adminPluginDetailSuperseded =>
      'Гэты плагін быў заменены больш новай версіяй.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Не ўдалося загрузіць рэпазітары: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Выдаліць рэпазітар';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Вы ўпэўнены, што хочаце выдаліць \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Прыбраць';

  @override
  String adminReposSaveFailed(String error) {
    return 'Не ўдалося захаваць рэпазітары: $error';
  }

  @override
  String get adminReposEmpty => 'Рэпазітары не настроены';

  @override
  String get adminReposEmptySubtitle =>
      'Дадайце рэпазітар для прагляду даступных плагінаў';

  @override
  String get adminReposUnnamed => '(без назвы)';

  @override
  String get adminReposEditTitle => 'Рэдагаваць рэпазітар';

  @override
  String get adminReposAddTitle => 'Дадаць рэпазітар';

  @override
  String get adminReposUrl => 'URL рэпазітара';

  @override
  String get adminReposNameHint => 'напр. Jellyfin Стабільны';

  @override
  String get adminPluginSettingsInvalidUrl => 'Няправільны URL';

  @override
  String get adminGeneralSettingsTitle => 'Агульныя налады';

  @override
  String get adminGeneralMetadataLanguage => 'Пераважная мова метададзеных';

  @override
  String get adminGeneralMetadataLanguageHint => 'напр. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Пераважная краіна метаданых';

  @override
  String get adminGeneralMetadataCountryHint => 'напр. ЗША, Германія, Францыя';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Паралельнае сканаванне бібліятэкі';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Ліміт паралельнага кадавання выявы';

  @override
  String get adminUnknownError => 'Невядомая памылка';

  @override
  String get adminBrowse => 'Праглядзіце';

  @override
  String get adminCloseBrowser => 'Зачыніце браўзер';

  @override
  String get adminNetworkingTitle => 'Сеткавыя сувязі';

  @override
  String get adminNetworkingRestartWarning =>
      'Змены налад сеткі могуць запатрабаваць перазагрузкі сервера.';

  @override
  String get adminNetworkingEnableHttps => 'Уключыць HTTPS';

  @override
  String get adminNetworkingAddressHint => 'напр. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Вядомыя проксі';

  @override
  String get adminNetworkingProxyHint => 'напр. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Белы спіс';

  @override
  String get adminNetworkingBlacklist => 'Чорны спіс';

  @override
  String get adminNetworkingAddEntry => 'Дадаць запіс';

  @override
  String get adminBrandingTitle => 'Брэндынг';

  @override
  String get adminBrandingLoginDisclaimer => 'Адмова ад ўваходу';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML, які адлюстроўваецца пад формай уваходу';

  @override
  String get adminBrandingCustomCss => 'Карыстальніцкі CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Карыстальніцкі CSS, ужыты да вэб-інтэрфейсу';

  @override
  String get adminBrandingEnableSplash => 'Уключыць застаўку';

  @override
  String get adminBrandingSplashUpload => 'Загрузіць відарыс';

  @override
  String get adminBrandingSplashUploaded => 'Застаўка абноўлена';

  @override
  String get adminBrandingSplashUploadFailed => 'Не ўдалося загрузіць застаўку';

  @override
  String get adminBrandingSplashDeleted => 'Застаўка выдалена';

  @override
  String get adminBrandingNoSplash => 'Няма ўласнай застаўкі';

  @override
  String get adminPlaybackHwAccel => 'Апаратнае паскарэнне';

  @override
  String get adminPlaybackHwAccelLabel => 'Апаратнае паскарэнне';

  @override
  String get adminPlaybackEnableHwEncoding => 'Уключыць апаратнае кадзіраванне';

  @override
  String get adminPlaybackQsvDevice => 'Прылада QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Уключыць пашыраны дэкодэр NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Аддаваць перавагу сістэмнаму апаратнаму дэкодэру';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-бітнае дэкадаванне HEVC';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-бітнае дэкадаванне VP9';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      '8/10-бітнае дэкадаванне HEVC RExt';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      '12-бітнае дэкадаванне HEVC RExt';

  @override
  String get adminPlaybackHwEncodingSection => 'Апаратнае кадаванне';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Дазволіць кадаванне HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Дазволіць кадаванне AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Уключыць нізкаспажывальны кадавальнік Intel H.264';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Уключыць нізкаспажывальны кадавальнік Intel HEVC';

  @override
  String get adminPlaybackToneMapping => 'Танальнае адлюстраванне';

  @override
  String get adminPlaybackEnableTonemapping =>
      'Уключыць танальнае адлюстраванне';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Уключыць танальнае адлюстраванне VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Уключыць танальнае адлюстраванне VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Алгарытм танальнага адлюстравання';

  @override
  String get adminPlaybackTonemappingMode => 'Рэжым танальнага адлюстравання';

  @override
  String get adminPlaybackTonemappingRange =>
      'Дыяпазон танальнага адлюстравання';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Дэсатурацыя танальнага адлюстравання';

  @override
  String get adminPlaybackTonemappingPeak => 'Пік танальнага адлюстравання';

  @override
  String get adminPlaybackTonemappingParam =>
      'Параметр танальнага адлюстравання';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Яркасць танальнага адлюстравання VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Кантраст танальнага адлюстравання VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Прэсет кадавальніка';

  @override
  String get adminPlaybackH264Crf => 'CRF кадавання H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF кадавання H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Метад дэінтэрлейсінгу';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Падвойваць частату кадраў пры дэінтэрлейсінгу';

  @override
  String get adminPlaybackAudioSection => 'Аўдыё';

  @override
  String get adminPlaybackEnableAudioVbr => 'Уключыць кадаванне аўдыё VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Узмацненне пры звядзенні аўдыё';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Алгарытм звядзення ў стэрэа';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Максімальны памер чаргі мультыплексавання';

  @override
  String get adminPlaybackAutoOption => 'Аўта';

  @override
  String get adminPlaybackEncoding => 'Кадзіроўка';

  @override
  String get adminPlaybackEncodingThreads => 'Кадзіроўка нітак';

  @override
  String get adminPlaybackFallbackFont => 'Уключыць рэзервовы шрыфт';

  @override
  String get adminPlaybackFallbackFontPath => 'Шлях рэзервовага шрыфта';

  @override
  String get adminPlaybackStreaming => 'Паток';

  @override
  String get adminResumeVideo => 'Відэа';

  @override
  String get adminResumeAudiobooks => 'Аўдыёкніжкі';

  @override
  String get adminStreamingBitrateLimit =>
      'Ліміт бітрэйту аддаленага кліента (Мбіт/с)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Пакіньце пустым або 0 для неабмежаванага';

  @override
  String get adminTrickplayHwAccel => 'Уключыць апаратнае паскарэнне';

  @override
  String get adminTrickplayHwEncoding => 'Уключыць апаратнае кадзіраванне';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Уключыць выманне толькі ключавых кадраў';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Хутчэй, але з меншай дакладнасцю';

  @override
  String get adminTrickplayNonBlocking => 'Неблакіравальны';

  @override
  String get adminTrickplayBlocking => 'Блакаванне';

  @override
  String get adminTrickplayPriorityHigh => 'Высокі';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Вышэй за норму';

  @override
  String get adminTrickplayPriorityNormal => 'Нармальны';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Ніжэй нармальнага';

  @override
  String get adminTrickplayPriorityIdle => 'Бяздзейны';

  @override
  String get adminTrickplayImageSettings => 'Налады выявы';

  @override
  String get adminTrickplayInterval => 'Інтэрвал (мс)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Як часта здымаць кадры';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Шырыня пікселяў, падзеленыя коскамі (напрыклад, 320)';

  @override
  String get adminTrickplayQuality => 'Якасць';

  @override
  String get adminTrickplayQScale => 'Шкала якасці';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Больш нізкія значэнні = лепшая якасць, большыя файлы';

  @override
  String get adminTrickplayJpegQuality => 'Якасць JPEG';

  @override
  String get adminTrickplayProcessing => 'Апрацоўка';

  @override
  String get adminTasksEmpty => 'Запланаваных заданняў не знойдзена';

  @override
  String get adminTasksNoFilterMatch =>
      'Няма задач, якія адпавядаюць бягучаму фільтру';

  @override
  String get adminTaskCancelling => 'Адмена...';

  @override
  String get adminTaskRunning => 'Запуск...';

  @override
  String get adminTaskNeverRun => 'Ніколі не бегайце';

  @override
  String get adminTaskStop => 'Спыніць';

  @override
  String get adminRunningTasks => 'Задачы, што выконваюцца';

  @override
  String get adminTaskRun => 'Бегчы';

  @override
  String get adminTaskDetailLastExecution => 'Апошняе пакаранне';

  @override
  String get adminTaskDetailStarted => 'Пачалі';

  @override
  String get adminTaskDetailEnded => 'Скончылася';

  @override
  String get adminTaskDetailDuration => 'Працягласць';

  @override
  String get adminTaskDetailErrorLabel => 'Памылка:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Штодня ў $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Кожны $day у $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Пры запуску прыкладання';

  @override
  String get adminTaskTriggerTypeDaily => 'Штодня';

  @override
  String get adminTaskTriggerTypeWeekly => 'Штотыдзень';

  @override
  String get adminTaskTriggerTypeInterval => 'На інтэрвале';

  @override
  String get adminTaskTriggerIntervalLabel => 'Інтэрвал';

  @override
  String get adminTaskTriggerEveryHour => 'Кожную гадзіну';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гадзіны',
      many: '$count гадзін',
      few: '$count гадзіны',
      one: '$count гадзіна',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Час';

  @override
  String get adminActivityJustNow => 'Толькі што';

  @override
  String get adminActivityLastHour => 'Апошняя гадзіна';

  @override
  String get adminActivityToday => 'сёння';

  @override
  String get adminActivityYesterday => 'Учора';

  @override
  String get adminActivityOlder => 'Старэйшы';

  @override
  String adminActivityDaysAgo(int days) {
    return '$daysдзён таму';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hoursгадз таму';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutesхв таму';
  }

  @override
  String get adminActivityNow => 'зараз';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes хв';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours гадз';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days дз';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day.$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Наладзьце генерацыю відарысаў trickplay для эскізаў папярэдняга прагляду пры перамотцы.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Публічны порт HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'Базавы URL';

  @override
  String get adminNetworkingBaseUrlHint => 'напр. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Публічны порт HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Патрабаваць HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Перанакіроўваць усе аддаленыя запыты на HTTPS. Не дзейнічае, калі ў сервера няма сапраўднага сертыфіката.';

  @override
  String get adminNetworkingCertPassword => 'Пароль сертыфіката';

  @override
  String get adminNetworkingEnableIpv4 => 'Уключыць IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Уключыць IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Сеткі LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Аддалены IP-фільтр';

  @override
  String get adminPlaybackVaapiDevice => 'Прылада VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = аўтаматычны';

  @override
  String get adminPlaybackTranscodeTempPath => 'Часовы шлях перакадзіравання';

  @override
  String get adminPlaybackSegmentDeletion => 'Дазволіць выдаленне сегмента';

  @override
  String get adminPlaybackSegmentKeep => 'Працягласць сегмента (секунды)';

  @override
  String get adminPlaybackThrottleBuffering =>
      'Буферызацыя дросельнай засланкі';

  @override
  String get adminPlaybackThrottleDelay =>
      'Затрымка абмежавання патоку (секунды)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Дазволіць здабыванне субтытраў на ляту';

  @override
  String get adminResumeMinPct => 'Мінімальны працэнт рэзюмэ';

  @override
  String get adminResumeMinPctSubtitle =>
      'Змесціва павінна быць прайграна пасля гэтага адсотка, каб захаваць прагрэс';

  @override
  String get adminResumeMaxPct => 'Максімальны працэнт рэзюмэ';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Кантэнт лічыцца цалкам прайграным пасля гэтага працэнта';

  @override
  String get adminResumeMinDuration =>
      'Мінімальная працягласць аднаўлення (секунды)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Элементы, карацейшыя за гэты, нельга аднавіць';

  @override
  String get adminTrickplayScanBehavior => 'Паводзіны сканавання';

  @override
  String get adminTrickplayProcessPriority => 'Прыярытэт працэсу';

  @override
  String get adminTrickplayTileWidth => 'Шырыня пліткі';

  @override
  String get adminTrickplayTileHeight => 'Вышыня пліткі';

  @override
  String get adminTrickplayProcessThreads => 'Апрацаваць ніткі';

  @override
  String get adminTrickplayWidthResolutions => 'Раздзяленні па шырыні';

  @override
  String get adminMetadataDefault => 'Па змаўчанні';

  @override
  String get adminMetadataContentTypeUpdated => 'Тып кантэнту абноўлены';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Не ўдалося абнавіць тып кантэнту: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Парог павольнай рэакцыі (мс)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Уключыць папярэджанні пра павольны адказ';

  @override
  String get adminGeneralQuickConnect => 'Уключыць Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Сервер';

  @override
  String get adminGeneralSectionMetadata => 'Метаданыя';

  @override
  String get adminGeneralSectionPaths => 'Шляхі';

  @override
  String get adminGeneralSectionPerformance => 'Прадукцыйнасць';

  @override
  String get adminGeneralCachePath => 'Шлях кэша';

  @override
  String get adminGeneralMetadataPath => 'Шлях метаданых';

  @override
  String get adminGeneralServerName => 'Імя сервера';

  @override
  String get adminGeneralDisplayLanguage => 'Пажаданая мова адлюстравання';

  @override
  String get adminSettingsLoadFailed => 'Не ўдалося загрузіць налады';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Не ўдалося абнавіць супастаўленні: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Ліміт часу: $duration';
  }

  @override
  String get folders => 'Папкі';

  @override
  String get libraries => 'Бібліятэкі';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay адключана';

  @override
  String get syncPlayDisabledMessage =>
      'Каб выкарыстоўваць сінхранізаванае прайграванне, уключыце SyncPlay у наладах.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Сервер не падтрымліваецца';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'Для SyncPlay патрабуецца сервер Jellyfin. Бягучы сервер не падтрымлівае гэта.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Група';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay група';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# удзельніка',
      many: '# удзельнікаў',
      few: '# удзельнікі',
      one: '# удзельнік',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ігнараваць чаканне';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Не затрымлівайце групу падчас буферызацыі гэтай прылады';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Працягвайце лакальна, не чакаючы павольных удзельнікаў';

  @override
  String get syncPlayRepeat => 'Паўтарыць';

  @override
  String get syncPlayRepeatSubtitle => 'Паўтараць адзін элемент або ўсю чаргу';

  @override
  String get syncPlayRepeatOne => 'адзін';

  @override
  String get syncPlayShuffleSubtitle =>
      'Прайграваць чаргу паслядоўна або ў выпадковым парадку';

  @override
  String get syncPlayShuffleModeShuffled => 'Ператасавалі';

  @override
  String get syncPlayShuffleModeSorted => 'Адсартавана';

  @override
  String get syncPlayParticipantYou => 'Вы';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'чарга пакуль пустая';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Іншыя карыстальнікі могуць далучыцца са свайго экрана SyncPlay, пакуль існуе гэтая група.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Сінхранізаваць бягучую чаргу прайгравання';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Заменіце чаргу групы тым, што прайграваецца лакальна';

  @override
  String get syncPlayLeaveGroup => 'Пакінуць групу';

  @override
  String get syncPlayGroupQueue => 'Групавая чарга';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Элемент $index';
  }

  @override
  String get syncPlayPlayNow => 'Гуляць зараз';

  @override
  String get syncPlayCreateNewGroup => 'Стварыце новую групу';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Глядзіце разам з усімі, хто далучыцца';

  @override
  String get syncPlayGroupName => 'Назва групы';

  @override
  String get syncPlayDefaultGroupName => 'Мая група SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Стварыць групу';

  @override
  String get syncPlayAvailableGroups => 'Даступныя групы';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Даступныя групы · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Няма даступных груп';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Тут з\'явяцца групы, створаныя іншымі карыстальнікамі на гэтым серверы.';

  @override
  String get syncPlayJoinGroupQuestion => 'Далучыцца да групы SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Далучэнне да групы SyncPlay можа замяніць бягучую чаргу прайгравання. Працягнуць?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Далучэнне да групы можа замяніць вашу цяперашнюю чаргу прайгравання.';

  @override
  String get syncPlayJoin => 'Далучайцеся';

  @override
  String get syncPlayStateIdle => 'Бяздзейны';

  @override
  String get syncPlayStateWaiting => 'Чаканне';

  @override
  String get syncPlayStatePaused => 'Прыпынена';

  @override
  String get syncPlayStatePlaying => 'Гуляючы';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName далучыўся да групы SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName пакінуў групу SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay доступ забаронены';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Вы не маеце доступу да аднаго або некалькіх элементаў у гэтай SyncPlay групе. Папрасіце ўладальніка групы праверыць дазволы бібліятэкі або выбраць іншую чаргу.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Сінхранізацыя прайгравання з $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Галасавы пошук недаступны.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Прамая гульня не атрымалася';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Не ўдалося пачаць прамое прайграванне для гэтага патоку Dolby Vision. Паўтарыць з дапамогай перакадзіравання сервера?';

  @override
  String get retryWithTranscode => 'Паўтарыце спробу з перакадзіраваннем';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Не падтрымліваецца';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Гэта прылада не можа дэкадаваць змесціва Dolby Vision непасрэдна. Выкарыстоўвайце HDR10 рэзервовы варыянт або запытвайце перакадзіраванне сервера.';

  @override
  String get rememberMyChoice => 'Запомні мой выбар';

  @override
  String get playHdr10Fallback => 'Гуляць HDR10 запасны';

  @override
  String get requestTranscode => 'Запытаць перакадзіраванне';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'знойдзена # радка',
      many: 'знойдзена # радкоў',
      few: 'знойдзена # радкі',
      one: 'знойдзены # радок',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Глядзець усе';

  @override
  String get noItems => 'Няма элементаў';

  @override
  String get switchUser => 'Змяніць карыстальніка';

  @override
  String get remoteControl => 'Пульт дыстанцыйнага кіравання';

  @override
  String get mediaBarLoading => 'Загрузка медыяпанэлі...';

  @override
  String get mediaBarError => 'Не атрымалася загрузіць медыяпанэль';

  @override
  String get offlineServerUnavailable =>
      'Падключаны да Інтэрнэту, але бягучы сервер недаступны.';

  @override
  String get offlineNoInternet =>
      'Вы па-за сеткай. Даступны толькі спампаваны кантэнт.';

  @override
  String get offlineFileNotAvailable => 'Файл недаступны';

  @override
  String get offlineSwitchServer => 'Пераключыць сервер';

  @override
  String get offlineSavedMedia => 'Захаваныя носьбіты';

  @override
  String get offlineBannerTitle => 'Вы па-за сеткай';

  @override
  String get offlineBannerSubtitle => 'Паказваем вашы спампоўкі';

  @override
  String get serverUnreachableBannerTitle => 'Не ўдаецца звязацца з серверам';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Прайграванне са спамповак, пакуль ён не вернецца';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Аддаленае прайграванне';

  @override
  String castControlFailed(String error) {
    return 'Збой кіравання трансляцыяй: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Элементы кіравання';
  }

  @override
  String get castDeviceVolume => 'Гучнасць прылады';

  @override
  String get castVolumeUnavailable => 'Недаступны';

  @override
  String castStopKind(String kind) {
    return 'Спыніць $kind';
  }

  @override
  String get audioLabel => 'Аўдыё';

  @override
  String get subtitlesLabel => 'субтытры';

  @override
  String get pinConfirmTitle => 'Пацвердзіце PIN-код';

  @override
  String get pinSetTitle => 'Усталюйце PIN-код';

  @override
  String get pinEnterTitle => 'Увядзіце PIN-код';

  @override
  String get pinReenterToConfirm =>
      'Паўторна ўвядзіце PIN-код для пацверджання';

  @override
  String pinEnterNDigit(int length) {
    return 'Увядзіце $length-значны PIN-код';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Увядзіце свой $length-значны PIN-код';
  }

  @override
  String get kidsMode => 'Дзіцячы рэжым';

  @override
  String get kidsModeSubtitle =>
      'Спрасціць праграму і заблакіраваць выхад PIN-кодам';

  @override
  String get kidsModeExit => 'Выйсці з дзіцячага рэжыму';

  @override
  String get kidsModeExitSubtitle =>
      'Увядзіце свой PIN, каб вярнуць поўны доступ да праграмы';

  @override
  String get kidsModeNoPin =>
      'На гэтай прыладзе няма PIN-кода дзіцячага рэжыму, таму ён застаецца ўключаным. Каб выключыць яго, ачысціце даныя праграмы.';

  @override
  String get kidsShowsTitle => 'Мае серыялы';

  @override
  String get kidsShowsSayIt => 'Скажы';

  @override
  String get kidsShowsSpellIt => 'Па літарах';

  @override
  String get kidsShowsEmpty => 'Тут пакуль няма серыялаў';

  @override
  String get kidsSpellPickLetter => 'Выберы літару';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Нічога з назвай «$letters»';
  }

  @override
  String get kidsSpellTryAnother =>
      'Паспрабуй іншую літару або выберы што-небудзь з гэтага';

  @override
  String get kidsMoviesTitle => 'Мае фільмы';

  @override
  String get kidsMoviesEmpty => 'Тут пакуль няма фільмаў';

  @override
  String get kidsGamesTitle => 'Мае гульні';

  @override
  String get kidsGamesEmpty => 'Тут пакуль няма гульняў';

  @override
  String kidsHomeGreeting(String name) {
    return 'Прывітанне, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Папрасіць: $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Адправіць ім паведамленне з просьбай выключыць дзіцячы рэжым';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first або $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Чакаем, пакуль адкажа $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title кажа: так';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title кажа: не зараз';
  }

  @override
  String get kidsModeAskEnded =>
      'Ніхто не адказаў. Можаш папрасіць яшчэ раз пазней.';

  @override
  String get kidsModeAskFailed =>
      'Паведамленне не адправілася. Паспрабуй яшчэ раз.';

  @override
  String kidsAskTitle(String name) {
    return '$name хоча выйсці з дзіцячага рэжыму';
  }

  @override
  String kidsAskBody(String name) {
    return 'Ухваленне адключыць дзіцячы рэжым на прыладзе, якой карыстаецца $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Дзіцячы рэжым адключаецца для $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Дзіцячы рэжым застаецца ўключаным для $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title: адказ ужо атрыманы';
  }

  @override
  String get kidsAskGone => 'Гэты запыт завершаны';

  @override
  String get kidsAskInKidsMode =>
      'Гэтая прылада ў дзіцячым рэжыме, таму дарослы павінен адказаць на сваёй прыладзе.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Увядзіце PIN-код дзіцячага рэжыму, каб пераключыцца на $name';
  }

  @override
  String get kidsPlayerWords => 'Словы на экране';

  @override
  String get kidsPlayerAlmostDone => 'Амаль усё!';

  @override
  String get pinIncorrect => 'Няправільны PIN-код';

  @override
  String pinTryAgainIn(String wait) {
    return 'Занадта шмат спроб. Паўтарыце спробу праз $wait.';
  }

  @override
  String get pinMismatch => 'PIN-коды не супадаюць';

  @override
  String get pinForgot => 'Забыўся PIN-код?';

  @override
  String get pinClear => 'Ачысціць';

  @override
  String get pinBackspace => 'Выдаліць';

  @override
  String get quickConnectAuthorized => 'Запыт Quick Connect дазволены.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Код Quick Connect несапраўдны або пратэрмінаваны.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect не падтрымліваецца на гэтым серверы.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Не ўдалося аўтарызаваць код Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect адключаны на гэтым серверы.';

  @override
  String get quickConnectForbidden =>
      'Ваш уліковы запіс не можа аўтарызаваць гэты запыт Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Код Quick Connect не знойдзены. Паспрабуйце новы код.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Памылка Quick Connect: $message';
  }

  @override
  String get quickConnectEnterCode => 'Увядзіце код';

  @override
  String get quickConnectAuthorize => 'Аўтарызаваць';

  @override
  String remoteCommandFailed(String error) {
    return 'Збой каманды: $error';
  }

  @override
  String get remoteControlTitle => 'Пульт дыстанцыйнага кіравання';

  @override
  String get remoteFailedToLoadSessions => 'Не ўдалося загрузіць сеансы';

  @override
  String get remoteNoSessions => 'Няма кантраляваных сеансаў';

  @override
  String get remoteStartPlayback => 'Пачаць прайграванне на іншай прыладзе';

  @override
  String get unknownUser => 'Невядомы';

  @override
  String get unknownItem => 'Невядомы';

  @override
  String get remoteNothingPlaying => 'У гэтым сеансе нічога не прайграваецца';

  @override
  String get castingStarted => 'Трансляцыя пачалася на выбранай прыладзе';

  @override
  String castingFailed(String error) {
    return 'Не атрымалася пачаць трансляцыю: $error';
  }

  @override
  String get noRemoteDevices =>
      'Няма даступных прылад аддаленага прайгравання.';

  @override
  String get noRemoteDevicesIos =>
      'Няма даступных прылад аддаленага прайгравання.\n\nНа iOS мэты AirPlay могуць быць недаступныя ў сімулятары.';

  @override
  String get trackActionPlayNext => 'Гуляць далей';

  @override
  String get trackActionViewDetails => 'Глядзець падрабязнасці';

  @override
  String get trackActionAddToQueue => 'Дадаць у чаргу';

  @override
  String get trackActionAddToPlaylist => 'Дадаць у плэйліст';

  @override
  String get trackActionCancelDownload => 'Адмяніць загрузку';

  @override
  String get trackActionDeleteFromPlaylist => 'Выдаліць са спісу прайгравання';

  @override
  String get trackActionMoveUp => 'Рухацца ўверх';

  @override
  String get trackActionMoveDown => 'Рухацца ўніз';

  @override
  String get trackActionRemoveFromFavorites => 'Выдаліць з абранага';

  @override
  String get trackActionAddToFavorites => 'Дадаць у абранае';

  @override
  String get trackActionGoToAlbum => 'Перайдзіце ў альбом';

  @override
  String get trackActionGoToArtist => 'Перайсці да Выканаўца';

  @override
  String trackActionDownloading(String name) {
    return 'Спампоўка $name...';
  }

  @override
  String get trackActionDeletedFile => 'Спампаваны файл выдалены';

  @override
  String get trackActionDeleteFileFailed =>
      'Не атрымалася выдаліць спампаваны файл';

  @override
  String get shuffleBy => 'Ператасаваць па';

  @override
  String get shuffleLibrary => 'Бібліятэка';

  @override
  String get shuffleGenre => 'Жанр';

  @override
  String get posterDisplayTitle => 'Дысплей';

  @override
  String get posterImageType => 'Тып выявы';

  @override
  String get imageTypePoster => 'Плакат';

  @override
  String get imageTypeThumbnail => 'Мініяцюра';

  @override
  String get imageTypeBanner => 'Расцяжка';

  @override
  String get playlistAddFailed => 'Не атрымалася дадаць у плэйліст';

  @override
  String get playlistCreateFailed => 'Не ўдалося стварыць спіс прайгравання';

  @override
  String get playlistNew => 'Новы спіс прайгравання';

  @override
  String get playlistCreate => 'Ствараць';

  @override
  String get playlistCreateNew => 'Стварыць новы спіс прайгравання';

  @override
  String get playlistNoneFound => 'Плэйлісты не знойдзены';

  @override
  String get addToPlaylist => 'Дадаць у плэйліст';

  @override
  String get removeFromPlaylist => 'Выдаліць з плэйліста';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Выдаліць «$item» з плэйліста «$playlist»?';
  }

  @override
  String get removeFromPlaylistFailed => 'Не атрымалася выдаліць з плэйліста';

  @override
  String get lyricsNotAvailable => 'Тэксты песень адсутнічаюць';

  @override
  String get upNext => 'Далей';

  @override
  String get playNext => 'Гуляць далей';

  @override
  String get stillWatchingContent =>
      'Прайграванне прыпынена. Вы ўсё яшчэ глядзіце?';

  @override
  String get stillWatchingStop => 'Спыніць';

  @override
  String get stillWatchingContinue => 'Працягнуць';

  @override
  String skipSegment(String segment) {
    return 'Прапусціць $segment';
  }

  @override
  String get liveTv => 'Жывое тэлебачанне';

  @override
  String get continueWatchingAndNextUp => 'Працягнуць прагляд і далей';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Спампоўка $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Спампоўка $fileName';
  }

  @override
  String get nextEpisode => 'Наступны эпізод';

  @override
  String get moreFromThisSeason => 'Больш з гэтага сезона';

  @override
  String get playerTooltipPlaybackSpeed => 'Хуткасць прайгравання';

  @override
  String get playerTooltipCastControls => 'Элементы кіравання ролямі';

  @override
  String get playerTooltipPlaybackQuality => 'Бітрэйт';

  @override
  String get playerTooltipEnterFullscreen => 'Перайсці ў поўнаэкранны рэжым';

  @override
  String get playerTooltipExitFullscreen => 'Выйсці з поўнаэкраннага рэжыму';

  @override
  String get playerTooltipFloatOnTop => 'Паплавок зверху';

  @override
  String get playerTooltipExitFloatOnTop => 'Адключыць паплавок зверху';

  @override
  String get playerTooltipPictureInPicture => 'Карцінка ў карцінцы';

  @override
  String get playerTooltipExitPictureInPicture =>
      'Выйсці з рэжыму «Карцінка ў карцінцы»';

  @override
  String get playerPlayingInPictureInPicture =>
      'Прайграецца ў рэжыме «Карцінка ў карцінцы»';

  @override
  String get playerTooltipLockLandscape => 'Пейзаж замка';

  @override
  String get playerTooltipUnlockOrientation => 'Дазволіць кручэнне';

  @override
  String get playerTooltipPrevious => 'Папярэдні';

  @override
  String get playerTooltipSeekBack => 'Шукаць назад';

  @override
  String get playerTooltipSeekForward => 'Шукаць наперад';

  @override
  String get playerTooltipMinimize => 'Згарнуць прайгравальнік';

  @override
  String get miniPlayerOpenPlayer => 'Адкрыць прайгравальнік';

  @override
  String get contextMenuMarkWatched => 'Пазначыць як прагледжанае';

  @override
  String get contextMenuMarkUnwatched => 'Пазначыць як непрагледжанае';

  @override
  String get contextMenuAddToFavorites => 'Дадаць у абранае';

  @override
  String get contextMenuRemoveFromFavorites => 'Выдаліць з абранага';

  @override
  String get contextMenuGoToSeason => 'Перайсці да сезона';

  @override
  String get contextMenuGoToSeries => 'Перайсці да серыі';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Схаваць з «Працягнуць прагляд»';

  @override
  String get contextMenuHideFromNextUp => 'Схаваць з «Далей»';

  @override
  String get contextMenuAddToCollection => 'Дадаць у калекцыю';

  @override
  String get contextMenuRemoveFromCollection => 'Выдаліць з калекцыі';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Выдаліць «$item» з калекцыі «$collection»? Элемент застанецца ў вашай бібліятэцы.';
  }

  @override
  String get removeFromCollectionFailed => 'Не атрымалася выдаліць з калекцыі';

  @override
  String get settingsAdministrationSubtitle =>
      'Доступ да панэлі адміністравання сервера';

  @override
  String get settingsDynamicContent => 'Дынамічны кантэнт';

  @override
  String get settingsDynamicContentSubtitle =>
      'Медыяпанэль і візуальныя накладкі';

  @override
  String get settingsAboutSubtitle =>
      'Версія праграмы, юрыдычная інфармацыя і крэдыты';

  @override
  String get settingsSortServersBy => 'Сартаваць серверы па';

  @override
  String get settingsLastUsed => 'Апошняе выкарыстанне';

  @override
  String get settingsAlphabetical => 'Алфавітны';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Дазволіць самападпісаныя сертыфікаты';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Давяраць серверам з самападпісанымі сертыфікатамі TLS або сертыфікатамі прыватнага ЦС. Уключайце толькі для сервераў, якімі вы кіруеце. Гэта адключае праверку сертыфікатаў для ўсіх злучэнняў.';

  @override
  String get untrustedServerCertificate =>
      'Сертыфікат гэтага сервера не з\'яўляецца давераным. Калі гэта ваш уласны сервер і ён выкарыстоўвае самападпісаны або прыватны сертыфікат, вы можаце дазволіць яго тут.';

  @override
  String get clientCertTitle => 'Кліенцкі сертыфікат';

  @override
  String clientCertHost(String host) {
    return 'Сертыфікат для $host';
  }

  @override
  String get clientCertChooseFile => 'Выбраць файл';

  @override
  String get clientCertPassword => 'Пароль сертыфіката';

  @override
  String get clientCertStartUpload => 'Адправіць з тэлефона';

  @override
  String get clientCertUploadHint =>
      'Адскануйце гэты код тэлефонам або адкрыйце адрас у яго браўзеры, затым выберыце файл і ўвядзіце пароль ад яго.';

  @override
  String get clientCertStopUpload => 'Спыніць чаканне';

  @override
  String get clientCertNoFileData =>
      'Не ўдалося прачытаць файл. Паўтарыце спробу.';

  @override
  String get clientCertPickFailed => 'Не ўдалося адкрыць акно выбару файла.';

  @override
  String get clientCertUploadFailed =>
      'Не ўдалося запусціць старонку загрузкі. Паўтарыце спробу.';

  @override
  String get clientCertNoSecureStorage =>
      'На гэтай прыладзе няма абароненага сховішча, таму сертыфікат нельга захаваць. У Linux усталюйце libsecret і паўтарыце спробу.';

  @override
  String get clientCertDecodeFailed =>
      'Не ўдалося прачытаць гэты файл як сертыфікат. Пераканайцеся, што гэта файл .p12 або .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Гэты пароль не падыходзіць да сертыфіката.';

  @override
  String get clientCertRequired =>
      'Гэтаму серверу патрэбны кліенцкі сертыфікат (mTLS). Дадайце яго для гэтага хоста, каб працягнуць.';

  @override
  String clientCertExpired(String date) {
    return 'Тэрмін дзеяння сертыфіката для гэтага сервера скончыўся $date. Замяніце яго, каб працягнуць.';
  }

  @override
  String get clientCertAddButton => 'Дадаць кліенцкі сертыфікат';

  @override
  String get settingsClientCertificates => 'Кліенцкія сертыфікаты';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Сертыфікаты, якія праграма прад\'яўляе серверам, што патрабуюць іх (mTLS)';

  @override
  String get clientCertSubject => 'Суб\'ект';

  @override
  String clientCertExpires(String date) {
    return 'Дзейнічае да $date';
  }

  @override
  String get clientCertReplace => 'Замяніць';

  @override
  String get clientCertAdd => 'Дадаць сертыфікат';

  @override
  String get clientCertAddHostPrompt =>
      'Для якога хоста сервера патрэбны сертыфікат?';

  @override
  String get itemBlockedByParentalControls => 'Гэта недаступна';

  @override
  String get blockedRatingsCeilingHint =>
      'Блакіраванне рэйтынгу таксама блакіруе ўсе больш строгія рэйтынгі.';

  @override
  String get blockedRatingsUnrankedSection => 'Блакіруе толькі гэты рэйтынг';

  @override
  String get settingsHomePage => 'Галоўная старонка';

  @override
  String get settingsTwentyFourHourClock => '24-гадзінны фармат';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Выкарыстоўвайце 24-гадзіннае фарматаванне часу ўсюды, дзе паказаны гадзіннік';

  @override
  String get settingsDateFormat => 'Фармат даты';

  @override
  String get settingsDateFormatDescription =>
      'Выберыце фармат дат календара і выхаду: «месяц-дзень», «дзень-месяц» або па змаўчанні для рэгіёна';

  @override
  String get dateFormatSystem => 'Па змаўчанні (рэгіён)';

  @override
  String get dateFormatMonthDay => 'Месяц / дзень (ліст. 10)';

  @override
  String get dateFormatDayMonth => 'Дзень / месяц (10 ліст.)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Паказаць кнопку ператасавання на панэлі навігацыі';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Паказаць кнопку жанраў на панэлі навігацыі';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Паказаць кнопку абранага на панэлі навігацыі';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Паказваць кнопку «Прамы эфір» на панэлі навігацыі, калі на серверы ёсць бібліятэка прамога эфіру';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Паказаць кнопку бібліятэк на панэлі навігацыі';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Паказваць кнопку Seerr на панэлі навігацыі';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Заўсёды паказваць тэкставыя подпісы на верхняй панэлі навігацыі';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Пераключыць бачнасць хатняй старонкі для кожнай бібліятэкі. Перазапусціце Moonfin, каб змены ўступілі ў сілу.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Медыяпанэль і лакальны папярэдні прагляд';

  @override
  String get settingsVisualOverlays => 'Візуальныя накладкі';

  @override
  String get settingsSeasonalSurprise => 'Сезонны сюрпрыз';

  @override
  String get useNativeEmulator => 'Натыўная эмуляцыя';

  @override
  String get useNativeEmulatorSubtitle =>
      'Запускаць гульні праз натыўныя ядры замест вэб-прайгравальніка EmulatorJS';

  @override
  String get emulatorCores => 'Ядры эмулятара';

  @override
  String get emulatorCoresSubtitle =>
      'Спампуйце сістэмы, каб запускаць гульні натыўна';

  @override
  String get emulatorCoresDescription =>
      'Выберыце сістэмы для ўсталявання. Ядры пастаўляюцца праектам libretro і дазваляюць запускаць гульні натыўна, а не ў браўзеры.';

  @override
  String get emulatorCoreDownloading => 'Ідзе загрузка';

  @override
  String get emulatorCoreUnavailable => 'Недаступна для гэтай прылады';

  @override
  String get emulatorCoreDownloadFailed =>
      'Не ўдалося спампаваць ядро. Праверце злучэнне і паўтарыце спробу.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Скінуць налады $system да значэнняў па змаўчанні';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Налады скінуты да значэнняў па змаўчанні.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Не ўдалося скінуць налады. Праверце злучэнне і паўтарыце спробу.';

  @override
  String get downloadedGames => 'Спампаваныя гульні';

  @override
  String get downloadedGamesSubtitle =>
      'Вызваліць месца, занятае файламі гульняў';

  @override
  String get downloadedGamesDescription =>
      'Перад запускам гульні капіруюцца на гэтую прыладу. Выдаліце пройдзеныя, каб вызваліць месца. Файлы захаванняў застаюцца на серверы і не выдаляюцца.';

  @override
  String get downloadedGamesEmpty =>
      'На гэтую прыладу яшчэ не спампавана ніводнай гульні.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return 'Гульняў: $count, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Выдаліць усе';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Выдаліць «$title» з гэтай прылады? Пры наступным запуску гульня спампуецца зноў.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Выдаліць усе спампаваныя гульні з гэтай прылады? Пры наступным запуску яны спампуюцца зноў.';

  @override
  String get settingsHigh => 'Высокі';

  @override
  String get settingsLow => 'Нізкі';

  @override
  String get settingsCustomPath => 'Карыстальніцкі шлях';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Увядзіце шлях да папкі загрузкі';

  @override
  String get settingsConcurrentDownloads => 'Адначасовыя спампоўкі';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Максімальная колькасць элементаў для адначасовай загрузкі.';

  @override
  String get settingsAppInfo => 'ІНФАРМАЦЫЯ ПРАГРАМЫ';

  @override
  String get settingsReportAnIssue => 'Паведаміць аб праблеме';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Адкрыйце трэкер праблем на GitHub';

  @override
  String get settingsJoinDiscord => 'Далучайцеся да Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Чат з супольнасцю';

  @override
  String get settingsJoinTheDiscord => 'Далучайцеся да Discord';

  @override
  String get settingsSupportMoonfin => 'Падтрымка Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Ахвяруйце каву распрацоўніку';

  @override
  String get settingsLegal => 'ЗАКОННЫ';

  @override
  String get settingsLicenses => 'Ліцэнзіі';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Паведамленні аб ліцэнзіі з адкрытым зыходным кодам';

  @override
  String get settingsPrivacyPolicy => 'Палітыка прыватнасці';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Як Moonfin апрацоўвае вашы дадзеныя';

  @override
  String get settingsCheckForUpdates => 'Праверце наяўнасць абнаўленняў';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Праверце апошнюю версію Moonfin';

  @override
  String get settingsBoth => 'Абодва';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Ператасаваць фільтр тыпу змесціва';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Аўдыядарожкі, параметры апрацоўкі і перадачы';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Аўтаматызаванае прайграванне і паслядоўнасць';

  @override
  String get settingsSyncplaySubtitle =>
      'Логіка сінхранізацыі для групавых сеансаў';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Прапусціць уводныя і канчатковыя часткі?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Сегменты: $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Адлік медыясегмента';

  @override
  String get settingsProgressBar => 'Панэль прагрэсу';

  @override
  String get settingsTimer => 'Таймер';

  @override
  String get settingsNone => 'Няма';

  @override
  String get settingsSkipButtonAutoHide => 'Аўтахаванне кнопкі пропуску';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Аўтаматычна хаваць кнопку пропуску ўступу і канцоўкі праз некалькі секунд.';

  @override
  String get settingsPromptUser => 'Запрасіць карыстальніка';

  @override
  String get settingsSkip => 'Прапусціць';

  @override
  String get settingsDoNothing => 'Нічога не рабіць';

  @override
  String get settingsMaxBitrateDescription =>
      'Абмежаваць бітрэйт струменевай перадачы. Змесціва, якое перавышае гэты парог, будзе перакадзіравана ў адпаведнасці.';

  @override
  String get settingsMaxResolutionDescription =>
      'Абмяжуйце максімальную раздзяляльнасць, якую будзе запытваць гулец. Кантэнт больш высокай разрознасці будзе перакадзіраваны ўніз.';

  @override
  String get settingsPlayerZoomDescription =>
      'Як відэа павінна быць маштабавана, каб адпавядаць экрану.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Механізм прайгравання (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Выберыце механізм прайгравання па змаўчанні на прыладах Android TV. Змены прымяняюцца да наступнага сеансу прайгравання.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (рэкамендуецца)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (спадчына)';

  @override
  String get settingsRedetectDisplay => 'Паўторна вызначыць дысплэй';

  @override
  String get settingsRedetectDisplayDescription =>
      'Паўторна запытаць у тэлевізара, якія фарматы HDR ён падтрымлівае. Выкарыстоўвайце гэтую опцыю, калі кантэнт у Dolby Vision або HDR10 транскадзіруецца пасля позняга ўключэння тэлевізара або рэсівера.';

  @override
  String get settingsDisplayIsSdr => 'Мой тэлевізар не падтрымлівае HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Не паведамляць пра падтрымку HDR для гэтага дысплэя. Выкарыстоўвайце гэта толькі тады, калі сістэма ўсё роўна вызначае HDR, які ваш тэлевізар не можа паказаць.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Дысплэй паўторна вызначаны: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Фарматы HDR не вызначаны';

  @override
  String get settingsDisplayMarkedSdr => 'Дысплэй захаваны як SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Рэзервны варыянт';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Паводзіны загалоўкаў Dolby Vision на прыладах без дэкадавання Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Пытайцеся кожны раз';

  @override
  String get settingsPreferHdr10Fallback =>
      'Аддайце перавагу HDR10 рэзервовым варыянтам';

  @override
  String get settingsPreferServerTranscode =>
      'Аддаць перавагу перакадаванню сервера';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Профіль 7 Прамая гульня';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Кантралюе, ці павінны патокі ўзроўню паляпшэння профілю 7 Dolby Vision накіроўваць прайграванне.';

  @override
  String get settingsAutoAftkrtEnabled => 'Аўта';

  @override
  String get settingsEnabledOnThisDevice => 'Уключана';

  @override
  String get settingsDisabledPreferTranscode => 'Выкл.';

  @override
  String get settingsResumeRewindDescription =>
      'Пры аднаўленні прайгравання (са старонкі \"Працягнуць прагляд\" ці старонкі мультымедыя), на колькі секунд трэба пераматаць назад?';

  @override
  String get settingsUnpauseRewindDescription =>
      'На колькі секунд трэба пераматаць назад пры аднаўленні прайгравання пасля націску кнопкі паўзы?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Колькі секунд трэба перайсці назад пасля націску кнопкі перамоткі.';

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
      'На колькі секунд трэба перайсці наперад пасля націску кнопкі перамоткі наперад.';

  @override
  String get settingsHideControlsAfter => 'Хаваць элементы кіравання праз';

  @override
  String get settingsHideControlsAfterDescription =>
      'Як доўга элементы кіравання прайгравальнікам застаюцца на экране пасля апошняга націскання кнопкі, дотыку або руху мышы.';

  @override
  String get settingsHdrControlsDimming =>
      'Прыцямняць элементы кіравання ў HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Белы колер выглядае значна ярчэйшым побач з HDR-відэа, таму падчас яго прайгравання элементы кіравання прыцямняюцца на гэтую велічыню.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 на знешні дэкодэр';

  @override
  String get settingsCinemaMode => 'Рэжым кіно';

  @override
  String get settingsCinemaModeSubtitle =>
      'Прайграйце трэйлеры/пракат перад асноўнай функцыяй';

  @override
  String get settingsCinemaModeEpisodes => 'Рэжым кінатэатра для эпізодаў';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Таксама прайграваць уступныя ролікі перад эпізодамі серыялаў';

  @override
  String get settingsNextUpDisplayDescription =>
      'Пашыраны паказвае поўную картку з вокладкай эпізоду і апісаннем. Minimal паказвае кампактнае накладанне зваротнага адліку. Адключана цалкам хавае падказку.';

  @override
  String get settingsShort => 'Кароткі';

  @override
  String get settingsLong => 'Доўгі';

  @override
  String get settingsVeryLong => 'Вельмі доўга';

  @override
  String get settingsVideoStartDelay => 'Затрымка запуску відэа';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value мс';
  }

  @override
  String get settingsLiveTvDirect => 'ТБ у прамым эфіры';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Уключыць прамое прайграванне для Live TV';

  @override
  String get settingsOpenGroups => 'Адкрыйце Групы';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Стварайце, далучайцеся да SyncPlay груп або кіруйце імі';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Уключана';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Уключыць функцыі групавога прагляду';

  @override
  String get settingsSyncplayButton => 'SyncPlay Кнопка';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Паказаць кнопку SyncPlay на панэлі навігацыі';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Пашыраная карэкцыя';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Уключыць дэталёвую логіку сінхранізацыі';

  @override
  String get settingsSyncplaySyncCorrection => 'Выпраўленне сінхранізацыі';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Аўтаматычна наладжвайце прайграванне, каб заставацца сінхранізаваным';

  @override
  String get settingsSyncplaySpeedToSync => 'Хуткасць сінхранізацыі';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Для сінхранізацыі выкарыстоўвайце рэгуляванне хуткасці прайгравання';

  @override
  String get settingsSyncplaySkipToSync => 'Перайсці да сінхранізацыі';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Выкарыстоўвайце пошук для сінхранізацыі';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Затрымка мінімальнай хуткасці';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Затрымка максімальнай хуткасці';

  @override
  String get settingsSyncplaySpeedDuration => 'Хуткасць Працягласць';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Мінімальная затрымка пропуску';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Дадатковае зрушэнне';

  @override
  String get onNow => 'Зараз';

  @override
  String get collections => 'Зборнікі';

  @override
  String get lastPlayed => 'Апошняя гульня';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Апошні $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Нядаўна выйшлі: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Аўтапрайграванне наступнага эпізоду';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Аўтаматычна прайграваць наступны эпізод, калі ён даступны.';

  @override
  String get skipSilenceTitle => 'Прапусціць цішыню';

  @override
  String get skipSilenceSubtitle =>
      'Аўтаматычна прапускаць бясшумныя гукавыя сегменты, калі гэта падтрымліваецца патокам.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Дазволіць знешнія гукавыя эфекты';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Дазволіць праграмам эквалайзера і эфектаў (напрыклад, Wavelet) далучацца да сеансаў прайгравання Media3.';

  @override
  String get disableTunnelingTitle => 'Адключыць тунэляванне';

  @override
  String get disableTunnelingSubtitle =>
      'Прымусовае нетунэляванае прайграванне. Карысна на прыладах з разрывамі тунэлявання аўдыё/відэа.';

  @override
  String get enableTunnelingTitle => 'Уключыць тунэляванне';

  @override
  String get enableTunnelingSubtitle =>
      'Для дасведчаных. Накіроўвае аўдыё і відэа праз звязаны апаратны шлях. Стандартна выключана, бо на некаторых прыладах выклікае перапынкі гуку і відэа.';

  @override
  String get mapDolbyVisionP7Title =>
      'Адлюструйце Dolby Vision профіль 7 да HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Прайгравайце 7 патокаў профілю Dolby Vision як HDR10-сумяшчальны HEVC на прыладах без DV.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Прайграваць Dolby Vision з HDR10+ як HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Прыбраць пласт Dolby Vision з відэа, якія таксама маюць HDR10+. Уключыце гэтую опцыю, калі такія відэа прайграваюцца з гукам, але з чорным экранам.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Выкарыстоўвайце ўбудаваныя стылі субтытраў';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Ужывайце колеры, шрыфты і пазіцыянаванне, убудаваныя ў дарожку субтытраў. Адключыце, каб замест гэтага выкарыстоўваць свае налады стылю субцітраў.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Выкарыстоўвайце памеры шрыфтоў убудаваных субтытраў';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Прымяніць падказкі памеру шрыфта, убудаваныя ў дарожку субтытраў. Адключыце выкарыстанне памеру субтытраў з вашых налад стылю.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Паказваць звесткі пра медыя';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Паказваць звесткі пра выбраны элемент угары старонак бібліятэкі.';

  @override
  String get libraryCardTitles => 'Назвы пад постэрамі';

  @override
  String get libraryCardTitlesDescription =>
      'Паказваць назву і звесткі пра кожны элемент пад вокладкай у сетцы бібліятэкі.';

  @override
  String get useDetailedSubHeadings =>
      'Выкарыстоўвайце падрабязныя падзагалоўкі';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Паказаць падрабязны або мінімальны падрадок на старонках бібліятэкі.';

  @override
  String get savedThemesDeleteDialogTitle => 'Выдаліць захаваную тэму?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Выдаліць \"$themeName\" з кэша гэтай прылады?';
  }

  @override
  String get themeStore => 'Крама тэм';

  @override
  String get themeStoreSubtitle => 'Праглядайце і захоўвайце тэмы супольнасці';

  @override
  String get themeStoreDescription =>
      'Захавайце тэму, каб карыстацца ёй, як іншымі захаванымі тэмамі.';

  @override
  String get themeStoreEmpty => 'Зараз няма даступных тэм.';

  @override
  String get themeStoreLoadFailed =>
      'Не ўдалося загрузіць Краму тэм. Праверце злучэнне і паспрабуйце зноў.';

  @override
  String get themeStoreSave => 'Захаваць';

  @override
  String get themeStoreSaveAndApply => 'Захаваць і ўжыць';

  @override
  String get themeStoreSaved => 'Захавана';

  @override
  String get themeStoreInvalidMessage => 'Не ўдалося загрузіць гэтую тэму.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Не атрымалася спампаваць гэтую тэму. Праверце злучэнне і паспрабуйце яшчэ раз.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Захавана «$themeName».';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Выдалены \"$themeName\" з гэтай прылады.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Немагчыма выдаліць \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Захаваныя тэмы';

  @override
  String get savedThemesEmpty =>
      'Для гэтага сервера не знойдзена захаваных тэм.';

  @override
  String get savedThemesListDescription =>
      'Тэмы з вашага сервера і тэмы, захаваныя з Крамы тэм. Тут можна выдаляць толькі тэмы з Крамы тэм.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • У цяперашні час актыўны';
  }

  @override
  String get savedThemesDeleteTooltip => 'Выдаліць захаваную тэму';

  @override
  String get savedThemesManageSubtitle =>
      'Кіруйце спампаванымі тэмамі плагінаў на гэтай прыладзе';

  @override
  String get themePreview => 'Папярэдні прагляд';

  @override
  String get themePreviewKeep => 'Трымайце';

  @override
  String get themePreviewRevert => 'Вярнуць';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'Тэма «$themeName» мае ўласны макет';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Выкарыстоўваць яе макет і на гэтай прыладзе? Гэта зменіць: $settings.';
  }

  @override
  String get themeLayoutUse => 'Ужыць яе макет';

  @override
  String get themeLayoutKeepMine => 'Пакінуць мае';

  @override
  String get themeLayoutRestore => 'Аднавіць мой папярэдні макет';

  @override
  String get themeLayoutScreens => 'Макет старонкі падрабязнасцей';

  @override
  String get themeLayoutMediaBar => 'Макет панэлі медыя';

  @override
  String get themeScreenLayouts => 'Выкарыстоўваць макет тэмы';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'Тэма «$themeName» афармляе медыяпанэль па-свойму замест рэжыму вышэй';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'Тэма «$themeName» афармляе гэтую старонку па-свойму замест стылю вышэй';
  }

  @override
  String get themeEditor => 'Рэдактар ​​тэм';

  @override
  String get themeEditorSubtitle =>
      'Адкрыйце рэдактар ​​тэм Moonfin у сваім браўзеры';

  @override
  String get homeScreen => 'Галоўны экран';

  @override
  String get bottomBar => 'Ніжняя панэль';

  @override
  String get homeRowsStyleClassic => 'Класіка';

  @override
  String get homeRowsStyleModern => 'Сучасны';

  @override
  String get homeRowsStyleCarousel => 'Карусель';

  @override
  String get homeRowsSection => 'Хатнія шэрагі';

  @override
  String get rowsType => 'Тып радкоў';

  @override
  String get rowsTypeDescription =>
      'Classic захоўвае тып выявы і накладанне інфармацыі для кожнага радка. У Modern выкарыстоўваюцца радкі з партрэтам на фон.';

  @override
  String get modernCardsOnMyMediaRow => 'Сучасныя карткі ў радку «Мае медыя»';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Паказваць наладжвальныя постэры, якія павялічваюцца пры фокусе. Адключыце, каб заўсёды паказваць гарызантальныя мініяцюры.';

  @override
  String get homeRowsAllRows => 'Усе радкі';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Выкарыстоўваецца для радкоў з наладай «Як ва ўсіх радках»';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Выява карткі для радкоў з наладай «Як ва ўсіх радках»';

  @override
  String get homeRowTypeCarouselDescription =>
      'Панэль падрабязнасцяў пад радком';

  @override
  String get homeRowTypeModernDescription =>
      'Кароткі радок звестак пад карткай';

  @override
  String get homeRowTypeClassicDescription =>
      'Выберыце тып выявы, падрабязнасці ўверсе «Галоўнай»';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Карткі захоўваюць форму, без падрабязнасцяў';

  @override
  String get homeRowFollowAllRows => 'Як ва ўсіх радках';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Зараз: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Як ва ўсіх радках ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Падрабязнасці ўключаны';

  @override
  String get homeRowDetailsOff => 'Падрабязнасці выключаны';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Паказваць падрабязнасці вылучанага элемента на панэлі пад радком';

  @override
  String get homeRowDetailsModernDescription =>
      'Паказваць рэйтынгі і апісанне вылучанага элемента пад карткай';

  @override
  String get homeRowDetailsClassicDescription =>
      'Паказваць падрабязнасці вылучанага элемента ўверсе «Галоўнай»';

  @override
  String get homeRowImageTypeDescription => 'Выява карткі для гэтага радка';

  @override
  String get homeRowOptions => 'Параметры';

  @override
  String get homeRowShowOnHome => 'Паказваць на «Галоўнай»';

  @override
  String get homeRowMusicNote =>
      'Музычныя радкі захоўваюць квадратныя вокладкі і ніколі не паказваюць падрабязнасці, таму параметры «Карусель», «Тып выявы» і «Падрабязнасці» тут недаступныя.';

  @override
  String get homeRowMyMediaNote =>
      'Раздзел «Мае медыя» захоўвае пліткі бібліятэк і ніколі не паказвае падрабязнасці, таму параметры «Карусель», «Тып выявы» і «Падрабязнасці» тут недаступныя.';

  @override
  String get homeRowMergedNextUpNote =>
      'Аб’яднана з радком «Працягнуць прагляд», які вызначае выгляд гэтага радка.';

  @override
  String get sortOrder => 'Парадак сартавання';

  @override
  String get ascending => 'Па ўзрастанні';

  @override
  String get descending => 'Па спаданні';

  @override
  String get displayFavoritesRows => 'Адлюстраванне радкоў абранага';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Паказаць любімыя фільмы, серыялы і іншыя любімыя радкі ў галоўных раздзелах.';

  @override
  String get favoritesRowSorting => 'Сартаванне радкоў абранага';

  @override
  String get favoritesRowSortingDescription =>
      'Сартуйце радкі \"Выбранае\" па даце дадання, даце выпуску, у алфавітным парадку і іншым.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Сартаваць радкі «Абранае» па ўзрастанні або змяншэнні.';

  @override
  String get displayCollectionsRows => 'Адлюстраванне радкоў калекцый';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Паказваць радкі калекцый у галоўных раздзелах.';

  @override
  String get collectionsRowSorting => 'Сартаванне радкоў калекцый';

  @override
  String get collectionsRowSortingDescription =>
      'Сартуйце радкі калекцый па даце дадання, даце выпуску, у алфавітным парадку і іншым.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Сартаваць радкі «Калекцыі» па ўзрастанні або змяншэнні.';

  @override
  String get collectionsRowShowEpisodes => 'Паказваць асобныя эпізоды';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Разгарнуць серыялы, каб паказваць кожны эпізод асобна.';

  @override
  String get displayGenresRows => 'Адлюстраванне радкоў жанраў';

  @override
  String get displayGenresRowsSubtitle =>
      'Паказваць радкі жанраў у галоўных раздзелах.';

  @override
  String get genresRowSorting => 'Сартаванне радкоў па жанрах';

  @override
  String get genresRowSortingDescription =>
      'Сартуйце радкі жанраў па даце дадання, даце выпуску, у алфавітным парадку і г.д.';

  @override
  String get genresRowSortOrderDescription =>
      'Сартаваць радкі «Жанры» па ўзрастанні або змяншэнні.';

  @override
  String get genresRowItems => 'Элементы радка жанраў';

  @override
  String get genresRowItemsDescription =>
      'Паказаць фільмы, серыялы або абодва ў радках жанраў.';

  @override
  String get displayStudiosRows => 'Паказваць радок студый';

  @override
  String get displayStudiosRowsSubtitle =>
      'Паказваць рад студый у раздзелах галоўнай старонкі.';

  @override
  String get sinceYouWatched => 'Таму што вы глядзелі';

  @override
  String get sinceYouWatchedRowTitle => 'Таму што вы глядзелі';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Таму што вы глядзелі «$title»';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Радок «Таму што вы глядзелі» $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Паказваць радкі «Таму што вы глядзелі»';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Паказваць і наладжваць радкі «Таму што вы глядзелі» ў секцыях галоўнай старонкі.';

  @override
  String get sinceYouWatchedSource => 'Крыніца рэкамендацый';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Выберыце крыніцу рэкамендацый (уласны лакальны алгарытм «Moonfin рэкамендуе», «Сервер рэкамендуе» з вашага медыясервера або паказчыкі падабенства TMDb. Заўвага: анлайн-рэкамендацыі патрабуюць інтэграцыі з Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin рэкамендуе';

  @override
  String get sinceYouWatchedSourceServer => 'Рэкамендацыі сервера';

  @override
  String get sinceYouWatchedSourceOnline => 'Падабенства TMDb';

  @override
  String get sinceYouWatchedSourceType => 'Тып крыніцы';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Выберыце тып элементаў для рэкамендацый';

  @override
  String get sinceYouWatchedSourceItem => 'Зыходны элемент';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Выберыце зыходны элемент для падбору рэкамендацый';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Нядаўна прагледжаныя';

  @override
  String get sinceYouWatchedNumRows => 'Колькасць радкоў для дадання';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Выберыце, колькі радкоў «Таму што вы глядзелі» паказваць (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Уключаць раней прагледжаныя';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Уключаць прагледжаныя элементы ў рэкамендацыі';

  @override
  String get studiosRowSorting => 'Сартаванне радка студый';

  @override
  String get studiosRowSortingDescription =>
      'Радок студый: па назве, нядаўна дададзеныя і іншае.';

  @override
  String get studiosRowSortOrderDescription =>
      'Выберыце парадак сартавання: па ўзрастанні або па змяншэнні.';

  @override
  String get selectStudiosToInclude => 'Выберыце студыі для паказу';

  @override
  String get selectStudiosToIncludeDescription =>
      'Выберыце, якія студыі паказваць у радку на галоўнай старонцы.';

  @override
  String get selectAllStudios => 'Выбраць усе';

  @override
  String get deselectAllStudios => 'Зняць выбар з усіх';

  @override
  String get tvStudiosFilter => 'Тэлестудыі';

  @override
  String get movieStudiosFilter => 'Кінастудыі';

  @override
  String get selectedStudiosFilter => 'Выбраныя студыі';

  @override
  String get unselectedStudiosFilter => 'Невыбраныя студыі';

  @override
  String get filtersHeader => 'Фільтры';

  @override
  String get showHeader => 'Паказваць';

  @override
  String get displayPlaylistsRows => 'Паказваць радкі плэйлістоў';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Паказваць радкі плэйлістоў у раздзелах галоўнай.';

  @override
  String get playlistsRowSorting => 'Сартаванне радкоў плэйлістоў';

  @override
  String get playlistsRowSortingDescription =>
      'Сартуйце радкі плэйлістоў па даце дадання, даце выхаду, алфавіце і іншым.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Сартаваць радкі плэйлістоў па ўзрастанні або змяншэнні.';

  @override
  String get playlistsRowShowEpisodes => 'Паказваць асобныя эпізоды';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Разгарнуць серыялы, каб паказваць кожны эпізод асобна.';

  @override
  String get displayAudioRows => 'Паказваць радкі аўдыё';

  @override
  String get displayAudioRowsSubtitle =>
      'Паказваць радкі аўдыё ў раздзелах галоўнай.';

  @override
  String get audioRowsSorting => 'Сартаванне радкоў аўдыё';

  @override
  String get audioRowsSortingDescription =>
      'Сартуйце радкі аўдыё па даце дадання, даце выхаду, алфавіце і іншым.';

  @override
  String get audioRowsSortOrderDescription =>
      'Сартаваць радкі «Аўдыя» па ўзрастанні або змяншэнні.';

  @override
  String get sorting => 'Сартаванне';

  @override
  String get imdbRowsSorting => 'Сартаванне радоў IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'Сартуйце рады IMDb па назве, даце выхаду, рэйтынгу і іншых параметрах.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Сартуйце рады IMDb па ўзрастанні або па змяншэнні.';

  @override
  String get tmdbRowsSorting => 'Сартаванне радкоў TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Сартуйце радкі TMDB па назве, даце выхаду, рэйтынгу і іншых параметрах.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Сартуйце радкі TMDB па ўзрастанні або па спаданні.';

  @override
  String get seerrRowsSorting => 'Сартаванне радоў Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'Сартуйце рады Seerr па назве, даце выхаду, рэйтынгу і іншых параметрах.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Сартуйце рады Seerr па ўзрастанні або па змяншэнні.';

  @override
  String get externalRowSortDefault => 'Па змаўчанні (парадак спіса)';

  @override
  String get externalRowSortName => 'Імя';

  @override
  String get externalRowSortReleaseDate => 'Дата выпуску';

  @override
  String get externalRowSortRating => 'Рэйтынг';

  @override
  String get externalRowSortPopularity => 'Папулярнасць';

  @override
  String get externalRowSortShuffle => 'Перамяшаць';

  @override
  String get audioPlaylists => 'Аўдыяплэйлісты';

  @override
  String get appearance => 'Знешні выгляд';

  @override
  String get layout => 'Кампаноўка';

  @override
  String get theme => 'Тэма';

  @override
  String get keyboard => 'Клавіятура';

  @override
  String get navButtons => 'Кнопкі';

  @override
  String get rendering => 'Рэндэрынг';

  @override
  String get mpvConfiguration => 'Канфігурацыя MPV';

  @override
  String get cardSize => 'Памер карты';

  @override
  String get externalPlayerApp => 'Прыкладанне для вонкавага прайгравальніка';

  @override
  String get externalPlayerAppDescription =>
      'Задайце знешні плэер, каб уключыць прайграванне праз доўгае націсканне';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Паказваць сродак выбару праграм, калі пачынаецца прайграванне.';

  @override
  String get loadingInstalledPlayers =>
      'Загрузка ўсталяваных прайгравальнікаў...';

  @override
  String get connection => 'Злучэнне';

  @override
  String get locallyDecodedCodecs => 'Кодэкі з лакальным дэкадзіраваннем';

  @override
  String get transcodeTargetCodecs => 'Мэтавыя кодэкі для транскадзіравання';

  @override
  String get passthrough => 'Прахадны';

  @override
  String get supportedOnThisDevice => 'Падтрымліваецца на гэтай прыладзе';

  @override
  String get notSupportedOnThisDevice => 'Не падтрымліваецца на гэтай прыладзе';

  @override
  String get mediaPlayerBehavior => 'Паводзіны медыяплэера';

  @override
  String get playbackEnhancements => 'Паляпшэнні прайгравання';

  @override
  String get alwaysOn => 'Заўсёды ўключаны.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Заменіце Skip Outro на Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Паказваць накладанне Next Up замест кнопкі Skip Outro.';

  @override
  String get playerRouting => 'Маршрутызацыя гульцоў';

  @override
  String get preferSoftwareDecoders => 'Аддайце перавагу праграмным дэкодэрам';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Выкарыстоўвайце FFmpeg (аўдыё) і libgav1 (AV1) перад апаратнымі дэкодэрамі. Адключыць, калі парушаецца праходжанне гуку HDMI.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Прамое прайграванне HEVC (праграмнае дэкадзіраванне)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Прайграваць HEVC да 1080p з арыгінальнага файла замест запыту транскадзіравання на серверы. Гэты Apple TV дэкадзіруе яго праграмна, таму цяжкія 10-бітныя файлы або файлы з высокім бітрэйтам могуць прайгравацца з рыўкамі.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Прамое прайграванне 4K AV1 (праграмнае дэкадзіраванне)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Прайграваць AV1 з разрозненнем вышэй за 1080p, у тым ліку HDR10, з арыгінальнага файла замест запыту транскадзіравання на серверы. Гэтая прылада дэкадзіруе AV1 праграмна, таму цяжкія файлы 4K або файлы з высокім бітрэйтам могуць прайгравацца з рыўкамі.';

  @override
  String get cadenceSlowdown => 'Плыўныя 24 fps на тэлевізары 60 Гц';

  @override
  String get cadenceSlowdownSubtitle =>
      'Калі функцыя «Адпаведнасць частаты кадраў» выключана, прайграваць відэа 24 fps на 0,1% павольней, каб яно плыўна адлюстроўвалася на тэлевізары без пропуску кадраў. Не выкарыстоўваецца пры скразной перадачы аўдыя на рэсівер.';

  @override
  String get upscaleLowResolutionVideo => 'Маштабаванне відэа ніжэй за 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Павышае рэзкасць відэа SD і 720p пад памер вашага экрана. Патрабуе iOS, tvOS або macOS 26 і спажывае больш энергіі. HDR і Dolby Vision прайграваюцца як звычайна.';

  @override
  String get upscaleFullHdVideo => 'Маштабаванне відэа 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Павышае рэзкасць відэа 1080p на экранах з разрозненнем вышэй за 1080p, напрыклад на тэлевізары 4K. Патрабуе iOS, tvOS або macOS 26 і спажывае больш энергіі. На Apple TV аўдыя Dolby Atmos у фармаце Dolby Digital Plus прайграваецца як звычайны аб’ёмны гук.';

  @override
  String get upscaleAnimationLineArt => 'Маштабаванне анімэ (лінейная графіка)';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Выкарыстоўвае алгарытм маштабавання для маляванай анімацыі ў мультсерыялах і ўсім, што належыць да жанру «Анімэ», да 1080p. Патрабуе iOS, tvOS або macOS 26 і спажывае больш энергіі.';

  @override
  String get hdrToneMapping => 'Танальнае адлюстраванне HDR';

  @override
  String get hdrToneMappingDescription =>
      'Задайце пікавую яркасць вашага экрана, і кантэнт HDR10, створаны з вышэйшай яркасцю, будзе праходзіць танальнае адлюстраванне ў Moonfin, а не на самім экране. Патрабуе tvOS або macOS 26. Dolby Vision і HDR10+ прайграваюцца як звычайна. На Apple TV аўдыя Dolby Atmos у фармаце Dolby Digital Plus прайграваецца як звычайны аб’ёмны гук.';

  @override
  String get binauralHeadphones => 'Бінаўральнае аўдыя для навушнікаў';

  @override
  String get binauralHeadphonesSubtitle =>
      'Прайгравае аўдыя 5.1 і 7.1 як 3D-стэрэа, таму аб’ёмны гук адчуваецца вакол вас. Выкарыстоўваецца толькі пры падключаных навушніках.';

  @override
  String get atmosSpeakerLayout => 'Схема дынамікаў Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Захоўвае Dolby Atmos для відэа, якія Apple TV дэкадзіруе самастойна, напрыклад AV1. Выберыце схему дынамікаў вашага рэсівера або саўндбара ці пакіньце опцыю выключанай, калі Atmos не падтрымліваецца.';

  @override
  String get loudnessTarget => 'Мэтавы ўзровень гучнасці';

  @override
  String get loudnessTargetDescription =>
      'Павышае гучнасць ціхіх фільмаў і серыялаў да роўнага ўзроўню. Нічога не прыглушвае. Калі опцыя ўключана, Atmos прайграваецца як звычайны аб’ёмны гук, а скразная перадача выключана.';

  @override
  String get loudnessTargetStandard => 'Стандартны (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Гучны (-16 LUFS)';

  @override
  String get bufferAhead => 'Буферызацыя наперад';

  @override
  String get bufferAheadDescription =>
      'Наколькі наперад загружаецца відэа падчас прайгравання. Большае значэнне дапамагае пры слабым злучэнні, але займае больш месца ў сховішчы. Не ўплывае на прамы эфір і транскадзіраванае відэа.';

  @override
  String get bufferAheadWholeVideo => 'Усё відэа';

  @override
  String get cadenceTipTitle => 'Уключыце адпаведнасць частаты кадраў';

  @override
  String get cadenceTipMessage =>
      'Гэтае відэа не можа прайгравацца плыўна пры бягучай частаце абнаўлення вашага тэлевізара. На Apple TV адкрыйце «Налады» > «Відэа і аўдыя» > «Адпаведнасць кантэнту» і ўключыце «Адпаведнасць частаты кадраў».';

  @override
  String get cadenceTipSlowdownHint =>
      'Або ўключыце «Плыўныя 24 fps на тэлевізары 60 Гц» у Moonfin у раздзеле «Прайграванне» > «Якасць і дэкадзіраванне».';

  @override
  String get useExternalPlayer => 'Выкарыстоўвайце знешні прайгравальнік';

  @override
  String get useExternalPlayerSubtitle =>
      'Адкрыйце прайграванне відэа ў абраным знешнім дадатку на Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Толькі прамы эфір';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Выкарыстоўваць знешні плэер для прамога эфіру, а ўсё астатняе адкрываць ва ўбудаваным плэеры.';

  @override
  String get automaticQueuing => 'Аўтаматычная чарга';

  @override
  String get preferSdhSubtitles => 'Аддайце перавагу субтытрам SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Прыярытэзуйце дарожкі субтытраў SDH/CC пры аўтаматычным выбары.';

  @override
  String get preferTextSubtitles => 'Аддаваць перавагу тэкставым субцітрам';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Аддаваць перавагу тэкставым субцітрам (SRT, VTT) перад графічнымі фарматамі (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Аддаваць перавагу знешнім субцітрам';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Аддаваць перавагу знешнім файлам субцітраў перад убудаванымі дарожкамі.';

  @override
  String get rewindSubtitles => 'Субцітры пры кароткай перамотцы';

  @override
  String get rewindSubtitlesDescription =>
      'Калі субцітры выключаны, пры перамотцы назад да 30 секунд яны паказваюцца, пакуль прайграванне не вернецца да папярэдняга месца.';

  @override
  String get quickSubtitleToggle => 'Хуткае пераключэнне субцітраў';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Націсніце «Уверх», калі элементы кіравання схаваныя, або коратка націсніце кнопку CC на пульце, каб уключыць ці выключыць субцітры. Каб выбраць дарожку, утрымлівайце кнопку CC.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Націсніце кнопку субцітраў, каб уключыць ці выключыць субцітры. Каб выбраць дарожку, утрымлівайце яе.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Націсніце C або пстрыкніце па кнопцы субцітраў, каб уключыць ці выключыць субцітры. Каб выбраць дарожку, утрымлівайце кнопку.';

  @override
  String get quickSubtitleToggleToast =>
      'Апавяшчэнне пры пераключэнні субцітраў';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Паказваць кароткае апавяшчэнне пры хуткім пераключэнні субцітраў.';

  @override
  String get playerSubtitlesOff => 'Субцітры: выключаны';

  @override
  String playerSubtitlesOn(String track) {
    return 'Субцітры: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Субцітры недаступныя';

  @override
  String get webDiagnostics => 'Вэб дыягностыка';

  @override
  String get webDiagnosticsTitle => 'Moonfin Вэб-дыягностыка';

  @override
  String get webDiagnosticsIntro =>
      'Выкарыстоўвайце гэтую старонку для дыягностыкі праблем з падключэннем браўзера (CORS, змешаны кантэнт і налады выяўлення).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Выяўлены збой са змешаным зместам';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Выяўлены збой CORS/Preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin выявіў старонку HTTPS, якая спрабуе выклікаць URL-адрас сервера HTTP. Браўзеры блакіруюць гэты запыт, перш чым ён дасягне вашага сервера.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin выявіў памылку запыту на ўзроўні браўзера, якая звычайна ўзнікае з-за адсутнасці CORS або перадпалётных загалоўкаў на медыясерверы.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Мэтавы URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Падрабязнасці: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Бягучы кантэкст выканання';

  @override
  String get webDiagnosticsOrigin => 'Паходжанне';

  @override
  String get webDiagnosticsScheme => 'Схема';

  @override
  String get webDiagnosticsPluginMode => 'Рэжым плагіна';

  @override
  String get webDiagnosticsWebRtcScan => 'Сканаванне WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'Прымусовы URL-адрас сервера';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL-адрас сервера па змаўчанні';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'URL-адрас проксі-сервера выяўлення';

  @override
  String get notConfigured => 'не наладжана';

  @override
  String get webDiagnosticsMixedContent => 'Змешаны кантэнт';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Гэта старонка загружаецца праз HTTPS, але адзін або некалькі настроеных URL-адрасоў з\'яўляюцца HTTP. Браўзеры блакуюць HTTPS-старонкі ад выкліку HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Выпраўленне: абслугоўванне вашага медыясервера або канчатковай кропкі проксі праз HTTPS або загрузка Moonfin праз HTTP толькі ў надзейных лакальных сетках.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'У бягучых наладах выканання не выяўлена відавочнай канфігурацыі змешанага змесціва.';

  @override
  String get webDiagnosticsCorsChecklist => 'Кантрольны спіс CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Дазволіць паходжанне браўзера ў Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Уключыце аўтарызацыю, X-Emby-аўтарызацыю і X-Emby-токен у Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Адкрываць Content-Range і Accept-Ranges для трансляцыі і пошуку.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Вярніце 204 да OPTIONS перадпалётных запытаў.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Прыклад фрагмента загалоўка (стыль nginx)';

  @override
  String get note => 'Заўвага';

  @override
  String get webDiagnosticsNonWebNote =>
      'Гэты маршрут дыягностыкі прызначаны для вэб-зборак. Калі вы бачыце гэта на іншай платформе, гэтыя праверкі могуць не прымяняцца.';

  @override
  String get backToServerSelect => 'Назад да выбару сервера';

  @override
  String get signOutAllUsers => 'Выйсці ўсіх карыстальнікаў';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Дазвол мікрафона забаронены назаўжды. Уключыце яго ў наладах сістэмы.';

  @override
  String get voiceSearchPermissionRequired =>
      'Для галасавога пошуку патрабуецца доступ да мікрафона.';

  @override
  String get voiceSearchNoMatch => 'Не зразумеў. Паспрабуйце яшчэ раз.';

  @override
  String get voiceSearchNoSpeechDetected => 'Гаворка не выяўлена.';

  @override
  String get voiceSearchMicrophoneError => 'Памылка мікрафона.';

  @override
  String get voiceSearchNeedsInternet =>
      'Для галасавога пошуку патрэбны інтэрнэт.';

  @override
  String get voiceSearchServiceBusy =>
      'Галасавы сэрвіс заняты. Паспрабуйце яшчэ раз.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Дазвол мікрафона забаронены назаўжды.';

  @override
  String get microphonePermissionDenied =>
      'У дазволе на выкарыстанне мікрафона адмоўлена.';

  @override
  String get speechRecognitionUnavailable =>
      'Распазнаванне маўлення недаступнае на гэтай прыладзе.';

  @override
  String get openIosRoutePicker => 'Адкрыйце сродак выбару маршруту iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay інструмент выбару маршруту недаступны на гэтай прыладзе.';

  @override
  String get videos => 'Відэа';

  @override
  String get programs => 'Праграмы';

  @override
  String get songs => 'песні';

  @override
  String get photoAlbums => 'Фотаальбомы';

  @override
  String get photos => 'Фатаграфіі';

  @override
  String get people => 'Людзі';

  @override
  String get recentlyReleasedEpisodes => 'Нядаўна выпушчаныя эпізоды';

  @override
  String get watchAgain => 'Глядзець яшчэ раз';

  @override
  String get guestAppearances => 'Выступленні гасцей';

  @override
  String get appearancesSeerr => 'З\'яўленне (Seerr)';

  @override
  String get crewContributionsSeerr => 'Удзел здымачнай групы (Seerr)';

  @override
  String get personWebsite => 'Афіцыйны сайт';

  @override
  String get watchWithGroup => 'Глядзіце з групай';

  @override
  String get watchPartyGroupSubtitles => 'Субцітры для ўсіх';

  @override
  String get watchPartyOwnSubtitles => 'На выбар кожнага';

  @override
  String get watchPartyLobby => 'У лобі';

  @override
  String get watchPartyUpNextLabel => 'Далей';

  @override
  String get watchPartyRoomSettings => 'Налады пакоя';

  @override
  String get watchPartyCodeOrLink => 'Код пакоя або спасылка-запрашэнне';

  @override
  String get watchPartyCopyInvite => 'Скапіяваць спасылку-запрашэнне';

  @override
  String get watchPartyInviteCopied => 'Спасылка-запрашэнне скапіявана';

  @override
  String get watchPartyLetEveryoneVote => 'Дазволіць усім галасаваць за фільмы';

  @override
  String get watchPartyVoteHelp =>
      'Дадайце фільмы для агульнага галасавання, а потым уключыце той, які захочаце. Эпізоды серыялаў вы па-ранейшаму выбіраеце самі.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Галасуйце за тое, што хочаце паглядзець. Арганізатар уключыць адзін з варыянтаў.';

  @override
  String get watchPartySearchMovies => 'Пошук фільмаў';

  @override
  String get watchPartyNoSuggestions => 'Пакуль няма фільмаў для галасавання.';

  @override
  String get watchPartySuggested =>
      'Дададзена ў галасаванне сумеснага прагляду';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count голасу',
      many: '$count галасоў',
      few: '$count галасы',
      one: '$count голас',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Сумесны прагляд';

  @override
  String get watchPartyUnavailable =>
      'Гэты сервер не падтрымлівае сумесны прагляд.';

  @override
  String get watchPartyRoomCode => 'Код пакоя';

  @override
  String get watchPartyStart => 'Пачаць сумесны прагляд';

  @override
  String get watchPartyPickTitle =>
      'Адкрыйце фільм ці серыял і націсніце «Глядзець разам», каб выбраць, што будуць глядзець усе.';

  @override
  String get watchPartyWaitingForHost => 'Чакаем выбару арганізатара.';

  @override
  String get watchPartyShareCode =>
      'Іншыя могуць далучыцца па гэтым кодзе на экране сумеснага прагляду.';

  @override
  String get watchPartyReconnecting => 'Паўторнае падключэнне...';

  @override
  String get watchPartyOffline => 'не ў сетцы';

  @override
  String get watchPartyStartForEveryone => 'Запусціць для ўсіх';

  @override
  String watchPartyResumeAt(String time) {
    return 'Працягнуць з $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Пачаць спачатку';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Пазіцыя $name — самая ранняя сярод усіх удзельнікаў.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Самы ранні момант, да якога дайшоў хтосьці з удзельнікаў.';

  @override
  String get watchPartyResumeYours =>
      'Месца, дзе вы спыніліся. Усе пачнуць адтуль.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чалавека яшчэ не пачало прагляд.',
      many: '$count чалавек яшчэ не пачалі прагляд.',
      few: '$count чалавекі яшчэ не пачалі прагляд.',
      one: '$count чалавек яшчэ не пачаў прагляд.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Назад у лобі';

  @override
  String get watchPartyGuestsCanPause =>
      'Госці могуць запускаць і ставіць на паўзу';

  @override
  String get watchPartyEnd => 'Завяршыць для ўсіх';

  @override
  String get watchPartyEnded => 'Сумесны прагляд завершаны.';

  @override
  String get watchPartyStaged => 'Выбрана для сумеснага прагляду';

  @override
  String watchPartyUpNext(String title) {
    return 'Далей: $title';
  }

  @override
  String get watchParties => 'SyncPlay Уключана';

  @override
  String get watchPartyStartWith => 'Пачынаць сумесныя прагляды праз';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Чат, рэакцыі і галасаванне. Працуе на Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Уласная функцыя Jellyfin. Могуць далучыцца сябры з іншых праграм Jellyfin.';

  @override
  String get watchPartyServiceNote =>
      'Вы можаце далучацца да пакояў абодвух тыпаў. Гэтая налада вызначае толькі тып, які запускаеце вы.';

  @override
  String get watchPartyDuringParty => 'Падчас сумеснага прагляду';

  @override
  String get watchPartyChatOverlay => 'Паказваць чат паверх відэа';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Новыя паведамленні з\'яўляюцца на некалькі секунд';

  @override
  String get watchPartyAlerts => 'Апавяшчэнні пра сумесныя прагляды';

  @override
  String get watchPartyAlertsSubtitle =>
      'Паведамляць, калі хтосьці на гэтым серверы запускае сумесны прагляд';

  @override
  String get watchPartyJoinWithCode => 'Далучыцца па кодзе';

  @override
  String get watchPartyOnThisServer => 'На гэтым серверы';

  @override
  String watchPartyCountOnServer(int count) {
    return 'На гэтым серверы: $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'Каб далучыцца, патрэбны доступ да элемента. Пакой закрываецца, калі выходзіць апошні ўдзельнік.';

  @override
  String get watchPartyRoomsEmpty =>
      'Тут будуць паказвацца даступныя сумесныя прагляды. Атрымалі код ад кагосьці? Выберыце «Далучыцца па кодзе».';

  @override
  String get watchPartyPasteHint =>
      'Сюды таксама можна ўставіць спасылку-запрашэнне. На тэлефоне яна адкрые Moonfin адразу ў пакоі сумеснага прагляду.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count глядзяць',
      many: '$count глядзяць',
      few: '$count глядзяць',
      one: '$count глядзіць',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Сумесны прагляд · $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Агульнае кіраванне';

  @override
  String get watchPartyVotingNow => 'Галасаванне: што паглядзець';

  @override
  String get watchPartyNeedsMoonbase =>
      'Для сумесных праглядаў на гэтым серверы патрэбны Moonbase';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Папрасіце таго, хто кіруе серверам, усталяваць плагін Moonbase. На Jellyfin SyncPlay працуе і без яго.';

  @override
  String get watchPartyWrongPin => 'Няправільны PIN-код. Паспрабуйце яшчэ раз.';

  @override
  String get watchPartyTooManyTries => 'Занадта шмат спроб. Пачакайце хвіліну.';

  @override
  String get watchPartyFull => 'У гэтым сумесным праглядзе больш няма месца.';

  @override
  String get watchPartyNoSuchCode => 'Пакоя з такім кодам няма.';

  @override
  String get watchPartyNoAccess =>
      'У вас няма доступу да таго, што яны глядзяць.';

  @override
  String get watchPartyRemoved =>
      'Арганізатар выдаліў вас з сумеснага прагляду.';

  @override
  String get watchPartyYours => 'Ваш сумесны прагляд';

  @override
  String get watchPartyInviteHint =>
      'Устаўце яе ў любы чат. Адкрыецца старонка на гэтым серверы з кнопкай «Адкрыць у Moonfin».';

  @override
  String get watchPartySendInvite => 'Адпраўце запрашэнне';

  @override
  String get watchPartyScanInvite =>
      'Адскануйце тэлефонам, каб атрымаць спасылку-запрашэнне, і адпраўце яе адтуль. Або проста падзяліцеся кодам.';

  @override
  String get watchPartyStartsTogether =>
      'Прайграванне чакае, пакуль усе прайгравальнікі будуць гатовыя (да 10 секунд), потым пачынаецца адлік: 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Сінхранізавана';

  @override
  String get watchPartyStatusCatchingUp => 'Даганяе';

  @override
  String get watchPartyStatusBuffering => 'Буферызацыя';

  @override
  String get watchPartyStatusNotWatching => 'Не глядзіць';

  @override
  String get watchPartyStatusReady => 'Гатовы';

  @override
  String get watchPartyStatusJoining => 'Далучаецца';

  @override
  String get watchPartyHost => 'Арганізатар';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Чаканне прайгравальніка ($name)';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Чаканне $count прайгравальніка',
      many: 'Чаканне $count прайгравальнікаў',
      few: 'Чаканне $count прайгравальнікаў',
      one: 'Чаканне $count прайгравальніка',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Запуск усё роўна праз $seconds с';
  }

  @override
  String get watchPartyStartingTogether => 'Пачынаем разам';

  @override
  String watchPartyToastPaused(String name) {
    return '$name: паўза';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name: працягнута';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name: перамотка да $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name цяпер у пакоі';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name пакідае пакой';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name: пераключэнне на «$title»';
  }

  @override
  String get watchPartyToastYouAreHost => 'Цяпер вы арганізатар';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name цяпер арганізатар';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Цяпер усе могуць кіраваць прайграваннем';

  @override
  String get watchPartyToastHostControls =>
      'Цяпер прайграваннем кіруе толькі арганізатар';

  @override
  String get watchPartyOnlyHostControls =>
      'Кіраваць прайграваннем можа толькі арганізатар.';

  @override
  String get watchPartyToastReconnecting =>
      'Паўторнае падключэнне да супольнага прагляду...';

  @override
  String get watchPartyToastReconnected => 'Зноў у пакоі';

  @override
  String watchPartyToastEnded(String name) {
    return '$name: сумесны прагляд завершаны';
  }

  @override
  String get watchPartyChat => 'Чат';

  @override
  String get watchPartySendToParty => 'Адправіць удзельнікам';

  @override
  String get watchPartyBackToClose => '«Назад» — закрыць';

  @override
  String get watchPartyType => 'Тып';

  @override
  String get watchPartyReplyHaha => 'Ха-ха';

  @override
  String get watchPartyReplyNoWay => 'Не можа быць';

  @override
  String get watchPartyReplyPausePlease => 'Паўзу, калі ласка';

  @override
  String get watchPartyReplyBrb => 'Хутка вярнуся';

  @override
  String get watchPartyReplyAgain => 'Яшчэ раз!';

  @override
  String get watchPartyReactionLove => 'Люблю';

  @override
  String get watchPartyReactionHaha => 'Ха-ха';

  @override
  String get watchPartyReactionWow => 'Ого';

  @override
  String get watchPartyReactionSad => 'Сумна';

  @override
  String get watchPartyReactionFire => 'Агонь';

  @override
  String get watchPartyReactionPopcorn => 'Папкорн';

  @override
  String get watchPartyMakeHost => 'Прызначыць арганізатарам';

  @override
  String get watchPartyEveryoneControls => 'Усе могуць кіраваць прайграваннем';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Кожны можа запускаць прайграванне, ставіць на паўзу і прапускаць';

  @override
  String get watchPartyRoomPin => 'PIN-код пакоя';

  @override
  String get watchPartyRoomPinHint => 'Запытваць PIN-код перад далучэннем';

  @override
  String get watchPartyPinDigits => 'Ад 4 да 8 лічбаў';

  @override
  String get watchPartyLeave => 'Выйсці';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Выйсці · вядзе $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return 'Новы сумесны прагляд ад $name';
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
      'У самым пачатку раздзела «Сумесныя прагляды» на Галоўнай';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Гэта запрашэнне на сервер, які вы яшчэ не дадалі: $address. Дадайце яго і ўвайдзіце, каб далучыцца.';
  }

  @override
  String get disk => 'Дыск';

  @override
  String get openInBrowser => 'Адкрыць у браўзеры';

  @override
  String get achievementBadges => 'Значкі дасягненняў';

  @override
  String get achievementBadgesSubtitle =>
      'Значкі, рангі і заданні за тое, што вы глядзіце';

  @override
  String get achievementsBadges => 'Значкі';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return 'Адкрыта значкоў: $unlocked з $total';
  }

  @override
  String get achievementsUnlockToasts => 'Апавяшчэнні пра атрыманне значкоў';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Паказваць апавяшчэнне, калі вы адкрываеце значок';

  @override
  String get achievementsUnlockedNotification => 'Дасягненне адкрыта';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Разблакіравана $count дасягнення',
      many: 'Разблакіравана $count дасягненняў',
      few: 'Разблакіраваны $count дасягненні',
      one: 'Разблакіравана $count дасягненне',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count больш';
  }

  @override
  String get achievementsQuests => 'Заданні';

  @override
  String achievementsQuestCount(int count) {
    return 'Выканана: $count';
  }

  @override
  String get achievementsLeaderboard => 'Табліца лідараў';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Вашы вынікі ў параўнанні з іншымі карыстальнікамі на гэтым серверы';

  @override
  String get achievementsRecap => 'Пераказ';

  @override
  String get achievementsRecapSubtitle => 'Што вы нядаўна глядзелі';

  @override
  String get achievementsLibraryCompletion => 'Прагрэс па бібліятэцы';

  @override
  String achievementsLibraryCount(int count) {
    return 'Бібліятэк: $count';
  }

  @override
  String achievementsScore(int score) {
    return '$score балаў';
  }

  @override
  String get achievementsScoreLabel => 'Балы';

  @override
  String get achievementsTopRank => 'Дасягнуты найвышэйшы ранг';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points балаў да рангу $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'Серыя дзён: $days';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Найлепшая: $days дзён';
  }

  @override
  String get achievementsShowcase => 'Вітрына';

  @override
  String get achievementsUnlocked => 'Разблакіраваныя';

  @override
  String get achievementsLocked => 'Заблакіраваныя';

  @override
  String get achievementsNothingHere => 'Тут пакуль нічога няма.';

  @override
  String get achievementsHiddenBadge => 'Схаванае дасягненне';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Адкрыта $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points балаў';
  }

  @override
  String get achievementsDailyQuests => 'Штодня';

  @override
  String get achievementsWeeklyQuests => 'Штотыдзень';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Замяніць штодзённыя заданні';

  @override
  String get achievementsRerollWeekly => 'Замяніць штотыднёвыя заданні';

  @override
  String get achievementsRerollOffer => 'Замяніць гэты набор на іншы';

  @override
  String get achievementsRerollSpentDaily =>
      'Выкарыстана сёння, адновіцца апоўначы па UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Выкарыстана на гэтым тыдні, адновіцца ў панядзелак па UTC';

  @override
  String get achievementsRerollConfirm => 'Замяніць гэтыя заданні?';

  @override
  String get achievementsRerollConfirmBody =>
      'Вам даступна па адной замене ў дзень і ў тыдзень, і гэтае дзеянне выкарыстае адну з іх.';

  @override
  String get achievementsRerollFailed =>
      'Не атрымалася замяніць гэтыя заданні.';

  @override
  String get achievementsSuggested => 'Рэкамендавана для прагляду';

  @override
  String get achievementsNoSuggestions =>
      'Для гэтага значка няма чаго прапанаваць.';

  @override
  String get achievementsProgressLabel => 'Прагрэс';

  @override
  String get achievementsLoadout => 'Рыштунак';

  @override
  String get achievementsLoadoutSubtitle =>
      'Балы, якія можна патраціць, і вашы ўзмацняльнікі';

  @override
  String get achievementsAppearance => 'Знешні выгляд';

  @override
  String get achievementsAppearanceSubtitle => 'Аватар і тытул у вашым профілі';

  @override
  String get achievementsAvatars => 'Аватары';

  @override
  String get achievementsTitles => 'Назвы';

  @override
  String get achievementsEquipped => 'Ужываецца';

  @override
  String get achievementsOwned => 'Набыта';

  @override
  String achievementsEarnedAt(int score) {
    return 'Выдаецца пры суме балаў за ўвесь час: $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'На гэтым серверы няма даступных аватараў або тытулаў.';

  @override
  String get achievementsAppearanceFailed =>
      'Не атрымалася змяніць выгляд профілю.';

  @override
  String get achievementsPowerUps => 'Узмацняльнікі';

  @override
  String get achievementsStats => 'Статыстыка';

  @override
  String get achievementsStatsSubtitle => 'Вашы рэкорды і статыстыка сервера';

  @override
  String get achievementsStatsWatched => 'Прагледжана';

  @override
  String get achievementsStatsBests => 'Рэкорды';

  @override
  String get achievementsStatsHabits => 'Звычкі';

  @override
  String get achievementsStatsVariety => 'Разнастайнасць';

  @override
  String get achievementsStatsServer => 'Гэты сервер';

  @override
  String get achievementsStatsClock => 'Калі вы глядзіце';

  @override
  String get achievementsStatItems => 'Прагледжана элементаў';

  @override
  String get achievementsStatMovies => 'Прагледжана фільмаў';

  @override
  String get achievementsStatSeries => 'Завершаныя серыялы';

  @override
  String get achievementsStatHours => 'Прагледжана гадзін';

  @override
  String get achievementsStatDays => 'Дзён прагляду';

  @override
  String get achievementsStatRewatches => 'Паўторныя прагляды';

  @override
  String get achievementsStatBestWatchStreak => 'Найлепшая серыя праглядаў';

  @override
  String get achievementsStatBestLoginStreak => 'Найлепшая серыя ўваходаў';

  @override
  String get achievementsStatMostEpisodes => 'Найбольш эпізодаў за дзень';

  @override
  String get achievementsStatMostMovies => 'Найбольш фільмаў за дзень';

  @override
  String get achievementsStatLongestItem => 'Найдаўжэйшы элемент';

  @override
  String get achievementsStatBestCombo => 'Найлепшая серыя';

  @override
  String get achievementsStatLateNight => 'Начныя сеансы';

  @override
  String get achievementsStatEarlyMorning => 'Ранішнія сеансы';

  @override
  String get achievementsStatWeekend => 'Сеансы на выхадных';

  @override
  String get achievementsStatDaysSignedIn => 'Дзён уваходу';

  @override
  String get achievementsStatLibraries => 'Наведана бібліятэк';

  @override
  String get achievementsStatGenres => 'Прагледжана жанраў';

  @override
  String get achievementsStatDecades => 'Прагледжана дзесяцігоддзяў';

  @override
  String get achievementsStatCountries => 'Прагледжана краін';

  @override
  String get achievementsStatLanguages => 'Прагледжана моў';

  @override
  String get achievementsStatUsers => 'Карыстальнікі';

  @override
  String get achievementsStatBadgesUnlocked => 'Адкрыта значкоў';

  @override
  String get achievementsStatScoreEarned => 'Набраныя балы';

  @override
  String get achievementsStatCommonBadge => 'Самы распаўсюджаны значок';

  @override
  String get achievementsActivity => 'актыўнасць';

  @override
  String get achievementsActivitySubtitle => 'Што нядаўна адкрылі на серверы';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user адкрывае $badge';
  }

  @override
  String get achievementsShop => 'Крама';

  @override
  String get achievementsShopSubtitle =>
      'Абмяняйце балы на дадатковыя ўзмацняльнікі';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Зараз нічога няма ў продажы.';

  @override
  String get achievementsBuyConfirm => 'Набыць гэта?';

  @override
  String get achievementsBuyConfirmBody =>
      'Сума адразу спісваецца з вашага балансу балаў.';

  @override
  String get achievementsBuyFailed => 'Не атрымалася гэта купіць.';

  @override
  String get achievementsScoreBank => 'Банк балаў';

  @override
  String get achievementsBoost => 'Бонус XP';

  @override
  String get achievementsBoostBody =>
      'Падвойвае балы на гадзіну. Паўторнае выкарыстанне перазапускае адлік гадзіны.';

  @override
  String get achievementsDoubleCredit => 'Двайны залік';

  @override
  String get achievementsDoubleCreditBody =>
      'Наступнае, што вы завершыце, залічыцца двойчы для значкоў.';

  @override
  String get achievementsStreakFreeze => 'Замарозка серыі';

  @override
  String get achievementsStreakFreezeBody =>
      'Абараняе серыю пры прапуску аднаго дня. У запасе можна захоўваць толькі 1.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У вас ёсць: $count',
      many: 'У вас ёсць: $count',
      few: 'У вас ёсць: $count',
      one: 'У вас ёсць: $count',
      zero: 'У вас няма',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Зараз дзейнічае';

  @override
  String get achievementsUsePowerUp => 'Выкарыстаць гэты бонус?';

  @override
  String get achievementsUsePowerUpBody =>
      'Будзе выдаткавана адразу пасля пацвярджэння.';

  @override
  String get achievementsPowerUpFailed =>
      'Не атрымалася выкарыстаць гэтае ўзмацненне.';

  @override
  String get achievementsHours => 'Гадзіны';

  @override
  String get achievementsStreak => 'Серыя';

  @override
  String get achievementsPeriodWeek => 'Тыдзень';

  @override
  String get achievementsPeriodMonth => 'Месяц';

  @override
  String get achievementsPeriodYear => 'Год';

  @override
  String achievementsDaysWatched(int count) {
    return 'Дзён прагляду: $count';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'Атрымана значкоў: $count';
  }

  @override
  String get achievementsTopDirectors => 'Топ рэжысёраў';

  @override
  String get achievementsTopActors => 'Топ акцёраў';

  @override
  String get achievementsLoadFailed =>
      'Не атрымалася загрузіць вашы дасягненні.';

  @override
  String get friends => 'Сябры';

  @override
  String get friendsSubtitle =>
      'Глядзіце, хто ў сетцы, і размаўляйце з людзьмі на гэтым серверы';

  @override
  String get friendsShowButton => 'Паказваць кнопку «Сябры»';

  @override
  String get friendsShowButtonSubtitle =>
      'Сябры і чат з плагіна Achievement Badges';

  @override
  String get friendsMessages => 'Паведамленні';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрачытанага паведамлення',
      many: '$count непрачытаных паведамленняў',
      few: '$count непрачытаныя паведамленні',
      one: '$count непрачытанае паведамленне',
      zero: 'Няма непрачытаных паведамленняў',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Запыты ў сябры';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чакаюць вас',
      many: '$count чакаюць вас',
      few: '$count чакаюць вас',
      one: '$count чакае вас',
      zero: 'Нічога не чакае',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Дадаць сяброў';

  @override
  String get friendsAddSubtitle => 'Знайсці людзей на гэтым серверы';

  @override
  String get friendsPrivacy => 'Прыватнасць';

  @override
  String get friendsPrivacySubtitle => 'Што бачаць вашы сябры';

  @override
  String get friendsOnline => 'У сетцы';

  @override
  String get friendsOffline => 'Не ў сетцы';

  @override
  String get friendsNone =>
      'Сяброў пакуль няма. Дадайце людзей з гэтага сервера, каб бачыць іх тут.';

  @override
  String friendsWatching(String title) {
    return 'Глядзіць «$title»';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Апошні прагляд: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Апошні раз у сетцы $time';
  }

  @override
  String get friendsLoadFailed =>
      'Не атрымалася гэта загрузіць. Праверце злучэнне і паспрабуйце яшчэ раз.';

  @override
  String get friendsActionFailed => 'Не атрымалася. Паспрабуйце крыху пазней.';

  @override
  String get friendsIncoming => 'Чакаюць вас';

  @override
  String get friendsOutgoing => 'Адпраўленыя вамі';

  @override
  String get friendsNoRequests => 'Няма запытаў у сябры.';

  @override
  String get friendsAccept => 'Прыняць';

  @override
  String get friendsDecline => 'адмовіцца';

  @override
  String get friendsCancelRequest => 'Скасаваць запыт';

  @override
  String friendsRequestFrom(String name) {
    return '$name хоча дадацца ў сябры';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Адклікаць запыт, адпраўлены карыстальніку $name?';
  }

  @override
  String get friendsSearchHint => 'Пошук людзей';

  @override
  String get friendsNoMatches => 'Нікога не знойдзена з такім імем.';

  @override
  String friendsRequestSent(String name) {
    return 'Запыт адпраўлены карыстальніку $name';
  }

  @override
  String get friendsSendRequest => 'Дадаць у сябры';

  @override
  String get friendsSendMessage => 'Напісаць паведамленне';

  @override
  String friendsOpenItem(String title) {
    return 'Адкрыць $title';
  }

  @override
  String get friendsRemove => 'Выдаліць з сяброў';

  @override
  String friendsRemoveBody(String name) {
    return 'Выдаліць карыстальніка $name з сяброў? Пазней вы зможаце дадаць яго зноў.';
  }

  @override
  String get friendsBlock => 'Заблакіраваць';

  @override
  String get friendsUnblock => 'Разблакіраваць';

  @override
  String friendsBlockBody(String name) {
    return 'Заблакіраваць $name? Вы не зможаце пісаць адно аднаму напрамую. Агульныя групавыя чаты застануцца адкрытымі.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Разблакіраваць карыстальніка $name?';
  }

  @override
  String get friendsBlocked => 'Заблакіраваныя карыстальнікі';

  @override
  String friendsProfileHidden(String name) {
    return 'Профіль карыстальніка $name прыватны.';
  }

  @override
  String get friendsAppearOffline => 'Статус «Не ў сетцы»';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Сябры заўсёды бачаць вас па-за сеткай';

  @override
  String get friendsHideNowPlaying => 'Схаваць, што я гляджу';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Сябры ўсё роўна бачаць вас у сетцы, але не бачаць, што прайграваецца';

  @override
  String get friendsHideLastWatched => 'Схаваць апошні прагляд';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Сябры не ўбачаць ваш апошні прагляд, пакуль вы па-за сеткай';

  @override
  String get friendsMessageNotifications => 'Апавяшчэнні пра паведамленні';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Паказваць банер, калі сябар дасылае вам паведамленне';

  @override
  String get friendsMuteDuringPlayback =>
      'Без апавяшчэнняў падчас прайгравання';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Без банераў паведамленняў, пакуль прайграваецца відэа ці гульня';

  @override
  String get friendsSaveFailed => 'Не атрымалася захаваць вашы налады.';

  @override
  String get chatNew => 'Новае паведамленне';

  @override
  String get chatNewSubtitle => 'Пачаць чат з сябрам';

  @override
  String get chatNewGroup => 'Новая група';

  @override
  String get chatNewGroupSubtitle =>
      'Перапісвайцеся з некалькімі сябрамі адначасова';

  @override
  String get chatNone => 'Паведамленняў пакуль няма.';

  @override
  String get chatYou => 'Вы';

  @override
  String chatYouSaid(String text) {
    return 'Вы: $text';
  }

  @override
  String get chatPhoto => 'Фота';

  @override
  String get chatEmoji => 'Эмодзі';

  @override
  String get chatEmojiSearch => 'Пошук эмодзі';

  @override
  String get chatNoRecentEmoji => 'Няма нядаўніх эмодзі';

  @override
  String get chatViewPhoto => 'Праглядзець фота';

  @override
  String get chatHint => 'Напішыце паведамленне';

  @override
  String get chatAttach => 'Даслаць фота';

  @override
  String get chatEdited => 'зменена';

  @override
  String get chatSeen => 'Прачытана';

  @override
  String get chatSent => 'Адпраўлена';

  @override
  String get chatEditing => 'Рэдагаванне паведамлення';

  @override
  String get chatMessageOptions => 'Дзеянні з паведамленнем';

  @override
  String get chatDeleteBody => 'Выдаліць гэтае паведамленне для ўсіх?';

  @override
  String get chatClear => 'Ачысціць чат';

  @override
  String get chatClearBody =>
      'Выдаліць усе паведамленні ў гэтым чаце для ўсіх удзельнікаў?';

  @override
  String get chatGroupInfo => 'Інфармацыя пра групу';

  @override
  String get chatGroupName => 'Назва групы';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count удзельніка',
      many: '$count удзельнікаў',
      few: '$count удзельнікі',
      one: '$count удзельнік',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Уладальнік';

  @override
  String get chatAdmin => 'Адмін';

  @override
  String get chatMakeAdmin => 'Прызначыць адміністратарам';

  @override
  String get chatRemoveAdmin => 'Зняць правы адміністратара';

  @override
  String get chatRemoveMember => 'Выдаліць з групы';

  @override
  String get chatAddMember => 'Дадаць людзей';

  @override
  String get chatNobodyToAdd => 'Больш няма каго дадаць.';

  @override
  String get chatLeave => 'Пакінуць групу';

  @override
  String get chatLeaveBody =>
      'Выйсці з гэтай групы? Каб вярнуцца, камусьці давядзецца дадаць вас зноў.';

  @override
  String get chatCreate => 'Стварыць групу';

  @override
  String get chatPickMembers => 'Выберыце прынамсі двух сяброў';

  @override
  String chatNewMessageFrom(String name) {
    return 'Новае паведамленне ад $name';
  }

  @override
  String get chatImageTooLarge => 'Памер гэтай выявы перавышае 8 МБ.';

  @override
  String get chatImageUnsupported =>
      'Можна дасылаць толькі выявы ў фармаце PNG, JPEG, GIF і WebP.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Убудаваны браўзер недаступны на гэтай платформе.';

  @override
  String get adminRestartServerConfirmation =>
      'Вы ўпэўнены, што хочаце перазапусціць сервер?';

  @override
  String get adminShutdownServerConfirmation =>
      'Вы ўпэўнены, што хочаце закрыць сервер? Вам трэба будзе перазапусціць яго ўручную.';

  @override
  String get internal => 'Унутраны';

  @override
  String get idle => 'Бяздзейны';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Карыстальнікі не знойдзены';

  @override
  String get adminNoUsersMatchSearch =>
      'Няма карыстальнікаў, якія адпавядаюць вашаму пошуку';

  @override
  String get adminNoDevicesFound => 'Прылады не знойдзены';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Няма прылад, якія адпавядаюць бягучым фільтрам';

  @override
  String get remoteAccess => 'Аддалены доступ';

  @override
  String get localOnly => 'Толькі мясцовыя';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Не ўдалося загрузіць медыяаналітыку';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Камбінаваная аналітыка па ўсіх медыятэках.';

  @override
  String get analyticsTopArtists => 'Лепшыя выканаўцы';

  @override
  String get analyticsTopAuthors => 'Лепшыя аўтары';

  @override
  String get analyticsTopContributors => 'Лепшыя ўдзельнікі';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Бібліятэкі',
      many: '$count Бібліятэк',
      few: '$count Бібліятэкі',
      one: '$count Бібліятэка',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Для гэтага выбару пакуль няма даступных праіндэксаваных медыя.';

  @override
  String get analyticsLibraryDetails => 'Падрабязнасці бібліятэкі';

  @override
  String get analyticsLibraryBreakdown => 'Разбіўка бібліятэкі';

  @override
  String get analyticsNoLibrariesAvailable => 'Няма даступных бібліятэк.';

  @override
  String get analyticsLibraryShare => 'Доля элементаў па бібліятэках';

  @override
  String get analyticsTopRating => 'Найбольш часты рэйтынг';

  @override
  String get analyticsTypicalRuntime => 'Тыповая працягласць';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% элементаў';
  }

  @override
  String get adminServerAdministrationTitle => 'Адміністраванне сервера';

  @override
  String get adminServerPathData => 'даныя';

  @override
  String get adminServerPathImageCache => 'Кэш малюнкаў';

  @override
  String get adminServerPathCache => 'Кэш';

  @override
  String get adminServerPathLogs => 'Лагі';

  @override
  String get adminServerPathMetadata => 'Метададзеныя';

  @override
  String get adminServerPathTranscode => 'Перакадзіраваць';

  @override
  String get adminServerPathWeb => 'Інтэрнэт';

  @override
  String get adminNoServerPathsReturned =>
      'Гэты сервер не вяртае шляхі да сервера.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% выкарыстана';
  }

  @override
  String get userActivity => 'Актыўнасць карыстальніка';

  @override
  String get systemEvents => 'Сістэмныя падзеі';

  @override
  String get needsAttention => 'Патрабуе ўвагі';

  @override
  String get homeVideos => 'Хатняе відэа';

  @override
  String get mixedContent => 'Змешаны кантэнт';

  @override
  String get homeVideosAndPhotos => 'Хатнія відэа і фота';

  @override
  String get mixedMoviesAndShows => 'Змешаныя фільмы і шоу';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Запісы не знойдзены';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'У архіве .$extension не знойдзена старонак малюнкаў.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Памылка ўбудаванага візуалізатара ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Памылка візуалізацыі EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Адсутнічае лакальны файл для чытача: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status падчас адкрыцця дадзеных кнігі з $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Няма даступнай канчатковай кропкі чытальнай кнігі';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Фармат архіва коміксаў не падтрымліваецца: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Убудова для здабывання CBR недаступны на гэтай платформе.';

  @override
  String get failedToExtractCbrArchive => 'Не ўдалося распакаваць архіў .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Здабыча CB7 недаступная на гэтай платформе.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Убудова для здабывання CB7 недаступны на гэтай платформе.';

  @override
  String get autoHdrSwitching => 'Аўтаматычнае пераключэнне HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Аўтаматычна ўключыць HDR для прайгравання HDR-відэа і аднавіць рэжым адлюстравання пры выхадзе.';

  @override
  String get whenFullscreen => 'У поўнаэкранным рэжыме';

  @override
  String get changeArtwork => 'Змяніць ілюстрацыю';

  @override
  String get missing => 'Адсутнічае';

  @override
  String get clearAllArtworkButton => 'Ачысціць усе ілюстрацыі?';

  @override
  String get clearAllArtworkWarning =>
      'Вы сапраўды хочаце ачысціць усе спампаваныя ілюстрацыі?';

  @override
  String get confirmClear => 'Пацвердзіць ачыстку';

  @override
  String confirmClearMessage(String itemType) {
    return 'Вы сапраўды хочаце ачысціць элемент «$itemType»?';
  }

  @override
  String get uploadButton => 'Загрузіць?';

  @override
  String get resolutionLabel => 'Раздзяляльнасць: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Паказваць ілюстрацыі толькі на мове інтэрфейсу';

  @override
  String get confirmClearAll => 'Пацвердзіць ачыстку ўсяго';

  @override
  String get imageUploadSuccess => 'Відарыс паспяхова загружаны!';

  @override
  String imageUploadFailed(String error) {
    return 'Не ўдалося загрузіць відарыс: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Не ўдалося задаць відарыс: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Не ўдалося выдаліць відарыс: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Не ўдалося ачысціць усе ілюстрацыі: $error';
  }

  @override
  String get yes => 'Так';

  @override
  String get posterCategory => 'Плакат';

  @override
  String get backdropsCategory => 'Фонавыя відарысы';

  @override
  String get bannerCategory => 'Банер';

  @override
  String get logoCategory => 'Лагатып';

  @override
  String get thumbnailCategory => 'Эскіз';

  @override
  String get artCategory => 'Ілюстрацыя';

  @override
  String get discArtCategory => 'Ілюстрацыя дыска';

  @override
  String get screenshotCategory => 'Здымак экрана';

  @override
  String get boxCoverCategory => 'Вокладка';

  @override
  String get boxRearCoverCategory => 'Задняя вокладка';

  @override
  String get menuArtCategory => 'Ілюстрацыя меню';

  @override
  String get confirmItemPoster => 'плакат';

  @override
  String get confirmItemBackdrop => 'фонавы відарыс';

  @override
  String get confirmItemBanner => 'банер';

  @override
  String get confirmItemLogo => 'лагатып';

  @override
  String get confirmItemThumbnail => 'эскіз';

  @override
  String get confirmItemArt => 'ілюстрацыя';

  @override
  String get confirmItemDiscArt => 'ілюстрацыя дыска';

  @override
  String get confirmItemScreenshot => 'здымак экрана';

  @override
  String get confirmItemBoxCover => 'вокладка';

  @override
  String get confirmItemBoxRearCover => 'задняя вокладка';

  @override
  String get confirmItemMenuArt => 'ілюстрацыя меню';

  @override
  String get resolutionAll => 'Усе';

  @override
  String get resolutionHigh => 'Высокая (1080p+)';

  @override
  String get resolutionMedium => 'Сярэдняя (720p)';

  @override
  String get resolutionLow => 'Нізкая (<720p)';

  @override
  String get sources => 'Крыніцы';

  @override
  String get audiobookChapters => 'Раздзелы';

  @override
  String get audiobookBookmarks => 'Закладкі';

  @override
  String get audiobookNotes => 'Нататкі';

  @override
  String get audiobookQueue => 'Чарга';

  @override
  String get audiobookTimeline => 'Шкала часу';

  @override
  String get audiobookTimelineEmpty => 'Шкала часу пустая';

  @override
  String get audiobookFocusedTimeline => 'Сфакусаваная шкала';

  @override
  String get audiobookFullTimeline => 'Поўная шкала часу';

  @override
  String get audiobookExportBookmarks => 'Экспартаваць закладкі';

  @override
  String get audiobookExportNotes => 'Экспартаваць нататкі';

  @override
  String get audiobookExportAll => 'Экспартаваць усё';

  @override
  String audiobookExportSuccess(String path) {
    return 'Экспартавана ў $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Не ўдалося экспартаваць: $error';
  }

  @override
  String get audiobookLyrics => 'Тэкст';

  @override
  String get audiobookAddBookmark => 'Дадаць закладку';

  @override
  String get audiobookAddNote => 'Дадаць нататку';

  @override
  String get audiobookEditNote => 'Змяніць нататку';

  @override
  String get audiobookNoteHint => 'Напішыце нататку для гэтага моманту';

  @override
  String get audiobookSleepTimer => 'Таймер сну';

  @override
  String get audiobookSleepOff => 'Выкл.';

  @override
  String get audiobookSleepEndOfChapter => 'Канец раздзела';

  @override
  String get audiobookSleepCustom => 'Свой';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Засталося $remaining';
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
  String get audiobookPlaybackSpeed => 'Хуткасць прайгравання';

  @override
  String get audiobookRemainingTime => 'Засталося';

  @override
  String get audiobookElapsedTime => 'Прайшло';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Назад $seconds с';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Наперад $seconds с';
  }

  @override
  String get audiobookPreviousChapter => 'Папярэдні раздзел';

  @override
  String get audiobookNextChapter => 'Наступны раздзел';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Раздзел $current з $total';
  }

  @override
  String get audiobookNoChapters => 'Няма раздзелаў';

  @override
  String get audiobookNoBookmarks => 'Пакуль няма закладак';

  @override
  String get audiobookNoNotes => 'Пакуль няма нататак';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Закладка дададзена на $position';
  }

  @override
  String get audiobookSpeedReset => 'Скінуць да 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Захаваць';

  @override
  String get audiobookCancel => 'Адмяніць';

  @override
  String get audiobookDelete => 'Выдаліць';

  @override
  String get subtitlePreferencesDescription =>
      'Змяніце рэжымы субтытраў, стандартныя мовы, выгляд і параметры адлюстравання.';

  @override
  String get subtitleRendering => 'Адлюстраванне субтытраў';

  @override
  String get displayOptions => 'Параметры адлюстравання';

  @override
  String get releaseDateAscending => 'Дата выхаду (па ўзрастанні)';

  @override
  String get releaseDateDescending => 'Дата выхаду (па спаданні)';

  @override
  String get groupContributions => 'Групаваць удзел';

  @override
  String get groupMultipleRoles => 'Групаваць некалькі роляў';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Папярэджанне пра доступ на запіс у бібліятэку';

  @override
  String get libraryWriteAccessHowToFix => 'Як гэта выправіць:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Дайце дазвол на запіс службоваму карыстальніку Jellyfin (напр., jellyfin або Docker PUID/PGID) для папак вашай медыябібліятэкі на серверы.\n\n2. Або перайдзіце ў Панэль кіравання Jellyfin -> Бібліятэкі, адрэдагуйце гэтую бібліятэку і адключыце «Захоўваць ілюстрацыі ў медыяпапках», каб захоўваць ілюстрацыі ва ўнутранай базе даных Jellyfin.';

  @override
  String get dismiss => 'Закрыць';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Ваша бібліятэка «$libraryName» настроена захоўваць ілюстрацыі непасрэдна ў медыяпапках (уключана «Захоўваць ілюстрацыі ў медыяпапках»). Аднак Jellyfin праверыў доступ на запіс і не мае дазволу запісваць файлы ў гэты каталог:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Здаецца, Jellyfin не змог абнавіць ілюстрацыю. Ваша бібліятэка настроена захоўваць ілюстрацыі непасрэдна ў медыяпапках (уключана «Захоўваць ілюстрацыі ў медыяпапках»). Гэтая памылка звычайна ўзнікае, калі працэс сервера Jellyfin не мае дазволу запісваць файлы ў вашы медыякаталогі.';

  @override
  String get replay => 'Прайграць зноў';

  @override
  String get fileInformation => 'Звесткі пра файл';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Памер: $size  •  Фармат: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Дата дадання: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Паказаць усе аўдыядарожкі ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Паказаць усе дарожкі субтытраў ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Праверка магчымасці прамога прайгравання...';

  @override
  String get directPlayCapabilityLabel => 'Магчымасць прамога прайгравання: ';

  @override
  String get forced => 'Прымусовыя';

  @override
  String get transcodeContainerNotSupported =>
      'Фармат кантэйнера не падтрымліваецца плэерам.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Відэакодэк не падтрымліваецца.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Аўдыякодэк не падтрымліваецца.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Фармат субтытраў не падтрымліваецца (патрабуе ўпальвання).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Аўдыяпрофіль не падтрымліваецца.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Відэапрофіль не падтрымліваецца.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Узровень відэа не падтрымліваецца.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Раздзяляльнасць відэа не падтрымліваецца гэтай прыладай.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Глыбіня колеру відэа не падтрымліваецца.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Частата кадраў відэа не падтрымліваецца.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Бітрэйт файла перавышае ліміт патоку плэера.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Бітрэйт відэа перавышае ліміт патоку.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Бітрэйт аўдыё перавышае ліміт патоку.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Колькасць аўдыяканалаў не падтрымліваецца.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Аўдыякодэк ($codec) не падтрымліваецца напрамую.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Парада: калі ваш аўдыярэсівер або саўндбар падтрымлівае $codec, у наладах аўдыя ўключыце опцыю «Скразная перадача аўдыя».';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Колькасць аўдыяканалаў ($channels кан.) перавышае ліміт прайгравальніка.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Парада: змяніце «Максімум аўдыяканалаў» або шматканальнае звядзенне ў наладах аўдыя.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Для субцітраў ASS/SSA патрабуецца транскадзіраванне, бо прамое прайграванне выключана.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Парада: у наладах прайгравання ўключыце «Прамое прайграванне ASS/SSA», каб прайграваць наўпрост без транскадзіравання.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'Субцітры PGS патрабуюць транскадзіравання, бо прамое прайграванне выключана.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Парада: у наладах прайгравання ўключыце «Прамое прайграванне PGS», каб прайграваць наўпрост без транскадзіравання.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Фармат субцітраў ($codec) не падтрымліваецца напрамую, таму субцітры трэба ўбудаваць у відэа.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Бітрэйт файла ($fileBitrate) перавышае зададзены ліміт струменевай перадачы ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Бітрэйт файла ($fileBitrate) перавышае ліміт трансляцыі, зададзены на серверы ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Парада: у наладах прайгравання павялічце «Максімальны бітрэйт патоку», каб дазволіць прамы паток.';

  @override
  String get transcodeResolutionHint =>
      'Парада: у наладах прайгравання павялічце «Максімальнае разрозненне», каб дазволіць прамы паток.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Гэты дысплей не падтрымлівае дынамічны дыяпазон відэа (напр., Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Прамое прайграванне слоя паляпшэння Dolby Vision Profile 7 выключана.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Парада: у наладах прайгравання ўключыце «Прамое прайграванне Dolby Vision Profile 7», калі ваш дысплей яго падтрымлівае.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Паводле налад карыстальніка, для рэзервовага рэжыму Dolby Vision аддаецца перавага транскадзіраванню.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Парада: у наладах прайгравання ўсталюйце для параметра «Рэзервовы рэжым Dolby Vision» значэнне «Прайграваць як HDR10», каб пазбегнуць транскадзіравання.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Падключаны дысплей не паведамляе пра падтрымку HDR або Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Падключаны дысплей не падтрымлівае HDR10, неабходны для рэзервовага рэжыму Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Частата дыскрэтызацыі аўдыя не падтрымліваецца.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Бітавая глыбіня аўдыя не падтрымліваецца.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Колькасць апорных кадраў відэа перавышае абмежаванні прайгравальніка.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Анаморфнае відэа не падтрымліваецца.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Відэа з празрадковай разгорткай не падтрымліваецца.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Дадатковы аўдыяпаток патрабуе транскадзіравання.';

  @override
  String get transcodeDirectPlayError =>
      'Прамое прайграванне не падтрымліваецца для гэтага медыяфармату.';

  @override
  String get sortServerOrder => 'Парадак сервераў';

  @override
  String get sortAlphabetical => 'Па алфавіце';

  @override
  String get sortReleaseAscending => 'Парадак выхаду (па ўзрастанні)';

  @override
  String get sortReleaseDescending => 'Парадак выхаду (па спаданні)';

  @override
  String get sortCustomDragDrop => 'Уласны (перацягванне)';

  @override
  String sortCurrent(String option) {
    return 'Сартаванне: $option';
  }

  @override
  String get playlistSortOptions => 'Параметры сартавання плэйліста';

  @override
  String playlistSortPill(String sort) {
    return 'Сартаванне: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Фільтр: $filter';
  }

  @override
  String get resetSort => 'Скінуць сартаванне';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Перагледзець С$season:Э$episode';
  }

  @override
  String get rewatchPlaylist => 'Перагледзець плэйліст';

  @override
  String get noSubtitlesFound => 'Субтытры не знойдзены.';

  @override
  String get adminControls => 'Кіраванне адміністратара';

  @override
  String get impellerRendering => 'Рухавік рэндэрынгу (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller — сучасны GPU-рэндэрар Flutter для плаўнейшых анімацый і меншых падтармажванняў. На некаторых ТБ-прыстаўках і старых GPU ён можа выклікаць артэфакты або чорнае відэа; выключыце яго, калі бачыце такое. «Аўтаматычна» выбірае найлепшы варыянт для вашай прылады. Перазапусціце Moonfin, каб ужыць.';

  @override
  String get impellerAuto => 'Аўтаматычна';

  @override
  String get impellerOn => 'Укл.';

  @override
  String get impellerOff => 'Выкл.';

  @override
  String get impellerRestartTitle => 'Патрэбны перазапуск';

  @override
  String get impellerRestartMessage =>
      'Каб змяніць рухавік рэндэрынгу, Moonfin трэба перазапусціць. Закрыйце праграму, а потым адкрыйце яе зноў, каб ужыць змены.';

  @override
  String get impellerCloseNow => 'Закрыць праграму зараз';

  @override
  String get adminRefreshLibrary => 'Абнавіць бібліятэку';

  @override
  String get adminRefreshAllLibraries => 'Абнавіць усе бібліятэкі';

  @override
  String get adminRepoSortDateOldest => 'Дата дадання (спачатку старыя)';

  @override
  String get adminRepoSortDateNewest => 'Дата дадання (спачатку новыя)';

  @override
  String get adminRepoSortNameAsc => 'Па алфавіце (ад А да Я)';

  @override
  String get adminRepoSortNameDesc => 'Па алфавіце (ад Я да А)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Загрузка аналітыкі сервера... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Як у крыніцы';

  @override
  String get imdbTop250Movies => 'IMDb Топ-250 фільмаў';

  @override
  String get imdbTop250TvShows => 'IMDb Топ-250 серыялаў';

  @override
  String get imdbMostPopularMovies => 'Самыя папулярныя фільмы IMDb';

  @override
  String get imdbMostPopularTvShows => 'Самыя папулярныя серыялы IMDb';

  @override
  String get imdbLowestRatedMovies => 'Фільмы з найніжэйшым рэйтынгам IMDb';

  @override
  String get imdbTopEnglishMovies => 'Найлепшыя англамоўныя фільмы IMDb';

  @override
  String get addToWatchlist => 'Дадаць у спіс прагляду';

  @override
  String get removeFromWatchlist => 'Выдаліць са спіса прагляду';

  @override
  String get watchlistUpdateFailed => 'Не атрымалася абнавіць спіс прагляду';

  @override
  String get adminSearchParameters => 'Параметры пошуку';

  @override
  String get adminCurrentMetadata => 'Бягучыя метаданыя';

  @override
  String get adminLabelYear => 'Год';

  @override
  String get adminReplaceImages => 'Замяніць наяўныя выявы';

  @override
  String get adminBackToSearch => 'Назад да крытэрыяў пошуку';

  @override
  String get grouping => 'Групаванне';

  @override
  String get groupByType => 'Групаваць па тыпе';

  @override
  String get playlistTypes => 'Тыпы плэйлістоў';

  @override
  String get playlistTypeVideo => 'Відэа';

  @override
  String get playlistTypeMusicVideo => 'Музычнае відэа';

  @override
  String get playlistTypeAudio => 'Аўдыя (музыка)';

  @override
  String get playlistTypeAudiobook => 'Аўдыякніга';

  @override
  String get playlistTypeBook => 'Кніга';

  @override
  String get playlistTypePhoto => 'Фота';

  @override
  String get playlistTypeMixed => 'Змяшаны';

  @override
  String get videoPlaylistsSection => 'Відэаплэйлісты';

  @override
  String get musicVideoPlaylistsSection => 'Плэйлісты музычных відэа';

  @override
  String get audioPlaylistsSection => 'Аўдыяплэйлісты';

  @override
  String get audiobookPlaylistsSection => 'Плэйлісты аўдыякніг';

  @override
  String get bookPlaylistsSection => 'Плэйлісты кніг';

  @override
  String get photoPlaylistsSection => 'Плэйлісты фота';

  @override
  String get mixedPlaylistsSection => 'Змешаныя плэйлісты';

  @override
  String get currentTime => 'Бягучы час';

  @override
  String get playbackTimeDisplay => 'Час на шкале прагрэсу';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Выберыце, якія пазнакі часу паказваць каля шкалы прагрэсу прайгравання.';

  @override
  String get playbackTimeTotal => 'Агульная працягласць';

  @override
  String get playbackTimeRemaining => 'Засталося часу';

  @override
  String get playbackTimeEndsAt => 'Заканчваецца ў';

  @override
  String get playbackTimeElapsed => 'Прайшло часу';

  @override
  String get playbackTimeVideoSection => 'Відэапрайгравальнік';

  @override
  String get playbackTimeMusicSection => 'Музычны плэер';

  @override
  String get playbackTimeSlotDescription =>
      'Выберыце, што тут паказваць, або схавайце гэты элемент.';

  @override
  String get playbackTimeAboveBarLeft => 'Над паласой, злева';

  @override
  String get playbackTimeAboveBarCenter => 'Над паласой, па цэнтры';

  @override
  String get playbackTimeAboveBarRight => 'Над паласой, справа';

  @override
  String get playbackTimeBelowBarLeft => 'Пад паласой, злева';

  @override
  String get playbackTimeBelowBarCenter => 'Пад паласой, па цэнтры';

  @override
  String get playbackTimeBelowBarRight => 'Пад паласой, справа';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Выберыце, што паказваць справа на шкале прагрэсу музыкі.';

  @override
  String get groupByTitle => 'Групаваць па';

  @override
  String get groupByDecade => 'Дзесяцігоддзе (год)';

  @override
  String get groupByParentalRating => 'Узроставы рэйтынг';

  @override
  String get groupByStudio => 'Студыя';

  @override
  String get showAlphabeticalFilters => 'Паказваць алфавіт';

  @override
  String get libraryFolderView => 'Прагляд па папках';

  @override
  String get personalRatingStyle => 'Стыль асабістага рэйтынгу';

  @override
  String get personalRatingThumbs => 'Падабаецца / не падабаецца';

  @override
  String get personalRatingStars => '5 зорак';

  @override
  String get personalRatingNumeric => 'Лікавая ацэнка па 10-бальнай шкале';

  @override
  String get personalRatingIntervals => 'Крок рэйтынгу';

  @override
  String get personalRatingIntervalWhole => 'Цэлы (1)';

  @override
  String get personalRatingIntervalHalf => 'Палова (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Чвэрць (0,25)';

  @override
  String get rate => 'Ацаніць';

  @override
  String get like => 'Падабаецца';

  @override
  String get dislike => 'Не падабаецца';

  @override
  String get personalRatingClear => 'Скінуць рэйтынг';

  @override
  String get personalRatingRated => 'Ацэнена';

  @override
  String get personalRatingMine => 'Мой рэйтынг';

  @override
  String get personalRatingSaveFailed => 'Не атрымалася захаваць рэйтынг';

  @override
  String get increase => 'Павялічыць';

  @override
  String get decrease => 'Паменшыць';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'У працэсе';

  @override
  String get filterUnreleased => 'Яшчэ не выйшаў';

  @override
  String get filterTrailers => 'Трэйлеры';

  @override
  String get filterExtras => 'Дадаткі';

  @override
  String get filterThemeSongs => 'Музычныя тэмы';

  @override
  String get filterThemeVideos => 'Відэатэмы';

  @override
  String get source => 'Крыніца';

  @override
  String get years => 'Гады';

  @override
  String get audioLanguage => 'Мова аўдыя';

  @override
  String get subtitleLanguage => 'Мова субцітраў';

  @override
  String get clearFilters => 'Скінуць фільтры';

  @override
  String get seerrShortcutsRow => 'Агляд Seerr';

  @override
  String get seerrReleased => 'Дата выхаду';

  @override
  String get seerrMinRating => 'Мінімальны рэйтынг';

  @override
  String get seerrMinVotes => 'Мінімум галасоў';

  @override
  String get seerrOriginalLanguage => 'Мова арыгінала';

  @override
  String get seerrRuntime => 'Час выканання';

  @override
  String get seerrStatusReturning => 'Вяртаецца';

  @override
  String get seerrStatusPlanned => 'Запланавана';

  @override
  String get seerrStatusInProduction => 'У вытворчасці';

  @override
  String get seerrStatusCanceled => 'Скасавана';

  @override
  String get seerrStatusPilot => 'Пілот';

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
  String get subtitleHdrSeparate => 'Асобны стыль для HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'У HDR белы колер значна ярчэйшы, чым у SDR, таму больш прыглушаны стыль дапаможа пазбегнуць асляпляльнай яркасці';

  @override
  String get subtitleBold => 'Тлусты тэкст';

  @override
  String get subtitleStrokeWidth => 'Таўшчыня абводкі тэксту';

  @override
  String get subtitleFont => 'Шрыфт';

  @override
  String get subtitleFontDescription =>
      'Шрыфты спампоўваюцца з Google Fonts пры першым выбары';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Не ўдалося спампаваць $font';
  }

  @override
  String get subtitleShadow => 'Цень тэксту';

  @override
  String get subtitleShadowIntensity => 'Інтэнсіўнасць ценю';

  @override
  String get subtitleShadowOffset => 'Зрушэнне ценю';

  @override
  String get subtitleShadowBlur => 'Размыццё ценю';

  @override
  String get scrollSensitivity => 'Адчувальнасць прагорткі';

  @override
  String get scrollSensitivitySubtitle =>
      'Наколькі пракручваецца змесціва за адзін шчаўчок кола мышы';

  @override
  String get mediaDetailsAndSpoilers => 'Звесткі пра медыя і спойлеры';

  @override
  String get openTrailersExternally => 'Адкрываць трэйлеры ў знешняй праграме';

  @override
  String get openTrailersExternallySubtitle =>
      'Трэйлеры адкрываюцца ў праграме YouTube або браўзеры замест убудаванага прайгравальніка';

  @override
  String get hideDetailsMediaDescription => 'Схаваць апісанне медыя';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Схаваць апісанне фільма або эпізода.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Пераключыць бачнасць апісання медыя';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Хаваць апісанні медыя на розных старонках з падрабязнасцямі.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Бачнасць апісання медыя';

  @override
  String get hideMediaDescriptionMovie => 'Старонкі фільмаў';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Хаваць апісанні на старонках фільмаў';

  @override
  String get hideMediaDescriptionShow => 'Старонкі серыялаў';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Хаваць апісанні на старонках серыялаў';

  @override
  String get hideMediaDescriptionSeason => 'Старонкі сезонаў';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Хаваць апісанні на старонках сезонаў';

  @override
  String get hideMediaDescriptionEpisode => 'Старонкі эпізодаў';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Хаваць апісанні на старонках эпізодаў, у спісах эпізодаў сезона і на панэлі прайгравальніка';

  @override
  String get hideMediaDescriptionBoxSet => 'Старонкі калекцый';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Хаваць апісанні на старонках калекцый і зборнікаў';

  @override
  String get detailUseSeriesThumbnails => 'Выкарыстоўваць мініяцюры серыялаў';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Замяняць усе мініяцюры на класічнай старонцы звестак мініяцюрай серыяла';

  @override
  String get minimalistEpisodeDetails =>
      'Падрабязнасці эпізодаў у стылі «Мінімалістычны»';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Паказваць апісанне, працягласць і прагрэс кожнага эпізода на картках эпізодаў у стылі «Мінімалістычны».';

  @override
  String get hideHomeMediaDescription => 'Схаваць апісанне медыя';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Схаваць апісанне фільма або эпізода.';

  @override
  String get hideHomeWatchProgress => 'Хаваць прагрэс прагляду';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Хаваць паласу прагрэсу на постэрах таго, што вы пачалі глядзець.';

  @override
  String get hideHomeUnwatchedCount => 'Схаваць колькасць непрагледжаных';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Хаваць значок з колькасцю эпізодаў, якія засталося паглядзець.';

  @override
  String get continueWatchingAndNextUpHeader =>
      '«Працягнуць прагляд» і «Далей»';

  @override
  String get setupSkip => 'Прапусціць наладжванне';

  @override
  String get setupNavbarQuestion => 'Дзе размясціць навігацыю?';

  @override
  String get setupMediaBarQuestion =>
      'Як павінна выглядаць верхняя частка галоўнага экрана?';

  @override
  String get setupHomeRowsQuestion => 'Як павінны выглядаць вашы радкі?';

  @override
  String get setupDetailQuestion =>
      'Як павінен выглядаць фільм або серыял, калі вы яго адкрываеце?';

  @override
  String get setupTourQuestion => 'Усё гатова. Вось што яшчэ тут ёсць.';

  @override
  String get setupPlaybackLanguages => 'Мовы прайгравання';

  @override
  String get setupOptional => 'Неабавязкова';

  @override
  String get setupStyleClassic => 'Класічны';

  @override
  String get setupStyleModern => 'Сучасны';

  @override
  String get setupRowsClassicHint =>
      'Кампактны. Больш радкоў на экране адначасова.';

  @override
  String get setupRowsModernHint => 'Буйнейшыя карткі з назвамі знізу.';

  @override
  String get setupRowsCarouselHint =>
      'Постэры з вялікай панэллю звестак унізе.';

  @override
  String get setupDetailClassicHint =>
      'Усё размешчана па цэнтры ў адным слупку.';

  @override
  String get setupDetailModernHint =>
      'Кінематаграфічны стыль з укладкамі для акцёрскага складу і дадатковых матэрыялаў.';

  @override
  String get setupStyleSpotlight => 'Акцэнт';

  @override
  String get setupDetailSpotlightHint =>
      'Акцэнт на галоўным кадры, з усплывальнымі карткамі для акцёрскага складу і дадатковых матэрыялаў.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'На ўвесь экран: раздзелы ідуць адзін за адным замест укладак.';

  @override
  String get setupStyleMinimalist => 'Мінімалістычны';

  @override
  String get setupDetailMinimalistHint =>
      'Выява, адна кнопка прайгравання і эпізоды.';

  @override
  String get setupStyleStage => 'Сцэна';

  @override
  String get setupDetailStageHint =>
      'Постэр на пярэднім плане, кнопка прайгравання пад ім, а падрабязнасці побач.';

  @override
  String get setupStylePremiere => 'Прэм\'ера';

  @override
  String get setupDetailPremiereHint =>
      'Назва па цэнтры паверх поўнаэкраннага фону, а ўсё астатняе — ніжэй на старонцы.';

  @override
  String get setupStyleQuickLook => 'Хуткі прагляд';

  @override
  String get setupDetailQuickLookHint =>
      'Высоўная панэль паверх адкрытага экрана з кнопкай прайгравання і асноўнай інфармацыяй, а поўная старонка адкрываецца адным націскам.';

  @override
  String get setupStyleFrost => 'Іней';

  @override
  String get setupDetailFrostHint =>
      'Назва ў шкляным акне паверх размытай вокладкі, а ўкладкі — пад кнопкамі.';

  @override
  String get setupStyleMarquee => 'Афіша';

  @override
  String get setupDetailMarqueeHint =>
      'Падсвечаныя ўкладкі над назвай, квіток для прайгравання і асобная ўкладка для кожнай часткі старонкі.';

  @override
  String get marqueeNowShowing => 'Зараз на экране';

  @override
  String get marqueeDirectorsWriters => 'Рэжысёры і сцэнарысты';

  @override
  String get marqueePartOf => 'Уваходзіць у';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'Э$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'Э$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Прамое прайграванне на гэтай прыладзе';

  @override
  String get marqueeEpisodeDetails => 'Падрабязнасці эпізода';

  @override
  String get marqueeOpenSeason => 'Адкрыць сезон';

  @override
  String get marqueeNowReading => 'Зараз чытаеце';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, кніга $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Раздзел $number з $count';
  }

  @override
  String get marqueePerson => 'Асоба';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У $count назвах',
      many: 'У $count назвах',
      few: 'У $count назвах',
      one: 'У $count назве',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Хутка';

  @override
  String get marqueeNotInLibrary => 'Няма ў вашай бібліятэцы';

  @override
  String marqueeRequestedOn(String date) {
    return 'Запытана $date';
  }

  @override
  String get marqueeArtist => 'Выканаўца';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементаў',
      few: '$count элементы',
      one: '$count элемент',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фільма',
      many: '$count фільмаў',
      few: '$count фільмы',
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
    return '$count у вашай бібліятэцы';
  }

  @override
  String get marqueeDirectPlayNo => 'Транскадзіраванне на гэтай прыладзе';

  @override
  String get setupNavbarStyleQuestion => 'Як павінна выглядаць ніжняя панэль?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Як павінна выглядаць верхняя панэль?';

  @override
  String get setupSidebarStyleQuestion =>
      'Як павінна выглядаць бакавая панэль?';

  @override
  String get setupNavbarStyleDockHint =>
      'Капсула над ніжнім краем з подпісамі пад кожнай укладкай.';

  @override
  String get setupNavbarStyleSplitHint =>
      '«Пошук» мае асобную кнопку, а панэль змяншаецца падчас пракруткі.';

  @override
  String get setupNavbarStyleStripHint =>
      'Панэль на ўсю шырыню ўздоўж ніжняга краю.';

  @override
  String get setupPickALook => 'Выберыце афармленне';

  @override
  String get setupTourMoreHeader => 'У «Наладах» ёсць яшчэ больш магчымасцей';

  @override
  String get setupTourBulletRequests => 'Запыты Seerr';

  @override
  String get setupTourBulletThemes => 'Уласныя тэмы';

  @override
  String get setupTourBulletDownloads => 'Афлайн-спампоўкі';

  @override
  String get setupTourBulletMore => 'І яшчэ шмат чаго';

  @override
  String setupStepOf(int current, int total) {
    return 'Крок $current з $total';
  }

  @override
  String get setupCurrent => 'Бягучы';

  @override
  String get setupMoonbaseTitle => 'Дадаць Moonbase на сервер';

  @override
  String get setupMoonbaseHint =>
      'Бясплатны серверны плагін, які адкрывае больш магчымасцей Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase бясплатны і працуе на вашым серверы. З ім у Moonfin з\'яўляюцца:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Усталяваць яго можа толькі адміністратар сервера. Адпраўце яму гэту спасылку.';

  @override
  String get setupMoonbaseManualSteps =>
      'Каб усталяваць плагін, трэба выканаць некалькі крокаў на серверы. Усе інструкцыі — па гэтай спасылцы.';

  @override
  String get setupMoonbaseInstalling => 'Усталяванне Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase усталяваны. Ён уключыцца пасля перазапуску сервера, і ўсё, што цяпер прайграваецца, спыніцца.';

  @override
  String get setupMoonbaseRestarting =>
      'Сервер перазапускаецца. Moonbase уключыцца, як толькі ён зноў запрацуе.';

  @override
  String get moonbaseFeatureSync =>
      'Сінхранізацыя налад паміж вашымі прыладамі';

  @override
  String get moonbaseFeatureRatings => 'Дадатковыя рэйтынгі і водгукі TMDB';

  @override
  String get moonbaseFeatureRows => 'Уласныя радкі з вашых любімых спісаў';

  @override
  String get moonbaseFeatureGames => 'Рэтрагульні з сінхранізацыяй захаванняў';

  @override
  String get moonbaseFeatureCalendar => 'Каляндар таго, што хутка выйдзе';

  @override
  String get moonbaseFeatureCollections => 'Уласны парадак для кожнай калекцыі';

  @override
  String get moonbaseFeatureMessages =>
      'Паведамленні ад адміністратара сервера';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Не атрымалася ўсталяваць Moonbase. $error';
  }

  @override
  String get setupTvHint =>
      'Уверх і ўніз — папярэдні прагляд · OK — выбраць · «Назад» двойчы — прапусціць';

  @override
  String get setupNavbarTopHint => 'Укладкі ўздоўж верхняга краю экрана.';

  @override
  String get setupNavbarLeftHint => 'Вузкая панэль са значкамі злева.';

  @override
  String get setupNavbarBottomHint =>
      'Укладкі ўздоўж ніжняга краю — лёгка дацягнуцца вялікім пальцам.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Вялікі фонавы малюнак з назвай, падрабязнасцямі і апісаннем паверх яго.';

  @override
  String get setupMediaBarMakdHint =>
      'Вялікі фонавы малюнак з буйным лагатыпам назвы.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Карткі стаяць як кніжныя карэньчыкі, а вылучаная павернута вокладкай да вас.';

  @override
  String get setupMediaBarGalleryHint =>
      'Галоўная картка раскрываецца цалкам, а некалькі наступных размешчаны побач.';

  @override
  String get setupMediaBarBannerHint =>
      'Кампактны банер над радамі, каб іх больш змяшчалася на экране.';

  @override
  String get setupMediaBarAyaHint =>
      'Спачатку выява ў панэлі з рамкай, а адразу пад ёй — вашы радкі.';

  @override
  String get setupMediaBarOffHint =>
      'Без вітрыны. «Галоўная» адразу адкрывае вашы радкі.';

  @override
  String get runSetupAgain => 'Запусціць наладку зноў';

  @override
  String get serverMessages => 'Паведамленні';

  @override
  String get serverMessagesEmpty =>
      'Ад вашага сервера пакуль няма паведамленняў';

  @override
  String get serverMessagesMarkAllRead => 'Пазначыць усе як прачытаныя';

  @override
  String get serverMessagesShowButton => 'Паказваць кнопку «Паведамленні»';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Дадае ў меню кнопку для паведамленняў ад адміністратара сервера';

  @override
  String get showBookDiscoverTab => 'Паказваць «Агляд» у кніжнай бібліятэцы';

  @override
  String get showBookDiscoverTabDescription =>
      'Прагляд выданняў з Open Library і LibriVox у вашых бібліятэках кніг і аўдыякніг';

  @override
  String get bookFoldersAsSeries => 'Лічыць папкі з кнігамі серыямі';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Лічыць папкі з кнігамі серыямі, а не абапірацца на метаданыя асобных кніг';

  @override
  String get autoDownloadNewEpisodes => 'Аўтаспампоўка новых эпізодаў';

  @override
  String get autoDownloadStop => 'Спыніць аўтаспампоўку';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Спампоўвае новыя эпізоды, да $count непрагледжанага адначасова',
      many: 'Спампоўвае новыя эпізоды, да $count непрагледжаных адначасова',
      few: 'Спампоўвае новыя эпізоды, да $count непрагледжаных адначасова',
      one: 'Спампоўвае новыя эпізоды, да $count непрагледжанага адначасова',
      zero: 'Спампоўвае кожны новы эпізод',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Уключана • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Спампоўка з транскадзіраваннем адбываецца толькі тады, калі Moonfin адкрыты. Арыгінальная якасць спампоўваецца і ў фоне.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Спампоўкі з транскадзіраваннем нельга аднавіць пасля перапынення — яны пачынаюцца спачатку. Арыгінальную якасць можна аднавіць.';

  @override
  String get autoDownloadForegroundOnly =>
      'Спампоўваецца толькі пакуль Moonfin адкрыты';

  @override
  String get autoDownloadQualityTitle => 'Якасць аўтаспампоўкі';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Аўтаспампоўка ўключана для $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Аўтаспампоўка спынена для $title';
  }

  @override
  String get smartDownloadsSection => 'Разумныя спампоўкі';

  @override
  String get smartDownloadsEnable => 'Спампоўваць наступныя эпізоды';

  @override
  String get smartDownloadsEnableDescription =>
      'Калі вы дагледзіце эпізод на любой прыладзе, Moonfin спампуе наступныя. Спампаваныя ім эпізоды выдаляюцца пасля прагляду.';

  @override
  String get smartDownloadsKeepReady => 'Колькі эпізодаў захоўваць';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Захоўвае наступныя $count эпізоду спампаванымі',
      many: 'Захоўвае наступныя $count эпізодаў спампаванымі',
      few: 'Захоўвае наступныя $count эпізоды спампаванымі',
      one: 'Захоўвае наступны $count эпізод спампаваным',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Ужо спампаваныя эпізоды застануцца на прыладзе. Новае значэнне будзе дзейнічаць для будучых спамповак.';

  @override
  String get autoDownloadSection => 'Аўтаматычныя спампоўкі';

  @override
  String get autoDownloadEnable => 'Уключыць аўтаматычныя спампоўкі';

  @override
  String get autoDownloadEnableSubtitle =>
      'Спампоўвае новыя эпізоды серыялаў, за якімі вы сочыце. Эпізоды, якія ўжо выйшлі, па-ранейшаму можна спампоўваць уручную.';

  @override
  String get autoDownloadKeepUnwatched => 'Захоўваць непрагледжаныя эпізоды';

  @override
  String get autoDownloadKeepAll => 'Усе';

  @override
  String get autoDownloadDelete => 'Выдаляць спампаваныя эпізоды';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Калі выдаляць пасля прагляду спампаваныя эпізоды серыялаў, за якімі вы сочыце';

  @override
  String get removeWatchedDownloads => 'Выдаляць прагледжаныя спампоўкі';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Калі выдаляць эпізоды і фільмы, спампаваныя вамі ўручную. Выдаляюцца толькі тыя, якія вы прагледзіце пасля ўключэння гэтай налады';

  @override
  String get removeWatchedAsk => 'Пытацца ў мяне';

  @override
  String get deleteFinishedDownloadTitle => 'Выдаліць гэту спампоўку?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Вы дагледзелі $title. Выдаліце спампоўку, каб вызваліць месца, або пакіньце яе, і мы больш не будзем пытацца.';
  }

  @override
  String get notNow => 'Не зараз';

  @override
  String get keepDownloaded => 'Пакідаць на прыладзе';

  @override
  String get keepDownloadedSubtitle =>
      'Ніколі не выдаляць аўтаматычна пасля прагляду';

  @override
  String get autoDownloadDeleteNever => 'ніколі';

  @override
  String get autoDownloadDeleteImmediately => 'Адразу пасля прагляду';

  @override
  String get autoDownloadDeleteAfterDay => 'Праз 1 дзень пасля прагляду';

  @override
  String get autoDownloadDeleteAfterWeek => 'Праз 1 тыдзень пасля прагляду';

  @override
  String get autoDownloadBackgroundRefresh => 'Правяраць у фоне';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Дазволіць сістэме перыядычна правяраць наяўнасць новых эпізодаў, пакуль Moonfin закрыты';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Фонавае абнаўленне праграм для Moonfin адключана. Уключыце яго ў наладах iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Фонавая праца Moonfin абмежавана ў наладах Android.';

  @override
  String get autoDownloadCheckNow => 'Праверыць зараз';

  @override
  String get autoDownloadChecking => 'Праверка...';

  @override
  String get autoDownloadNeverChecked => 'Яшчэ не правяралася';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued эпізоду ў чарзе',
      many: '$queued эпізодаў у чарзе',
      few: '$queued эпізоды ў чарзе',
      one: '$queued эпізод у чарзе',
      zero: 'нічога новага',
    );
    return 'Апошняя праверка $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Апошняя праверка $when завяршылася памылкай: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Адсочваныя серыялы';

  @override
  String get autoDownloadNoSubscriptions =>
      'Адкрыйце серыял і выберыце «Аўтаспампоўка новых эпізодаў» у меню спампоўкі';

  @override
  String get autoDownloadRemove => 'Спыніць адсочванне';

  @override
  String get autoDownloadStorageFull => 'Недастаткова месца';

  @override
  String get autoDownloadWaitingForWifi => 'Чаканне Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Ідзе загрузка';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Спампоўка ($done/$total)';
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
      other: 'Спампоўванні завершаны',
      many: 'Спампоўванні завершаны',
      few: 'Спампоўванні завершаны',
      one: 'Спампоўванні завершаны',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name захавана для афлайн-прагляду';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента захавана афлайн',
      many: '$count элементаў захавана афлайн',
      few: '$count элементы захаваны афлайн',
      one: '$count элемент захаваны афлайн',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эпізоду',
      many: '$count эпізодаў',
      few: '$count эпізоды',
      one: '$count эпізод',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Не атрымалася спампаваць';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Паведамленне з сервера';

  @override
  String get serverMessagesNotificationReceived => 'Атрымана паведамленне';

  @override
  String get downloadStorageLimitReached =>
      'Дасягнуты ліміт сховішча. Вызваліце месца або павялічце ліміт.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Недастаткова месца: патрабуецца $needed, вольна $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Недастаткова месца для новых эпізодаў';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эпізоду чакае вольнага месца.',
      many: '$count эпізодаў чакаюць вольнага месца.',
      few: '$count эпізоды чакаюць вольнага месца.',
      one: '$count эпізод чакае вольнага месца.',
    );
    return '$_temp0 Вызваліце месца або павялічце ліміт спампоўвання.';
  }

  @override
  String get pageTransitions => 'Пераходы паміж старонкамі';

  @override
  String get pageTransitionsSubtitle =>
      'Наладжвае час згасання пры пераходзе паміж старонкамі';

  @override
  String get navigationSpeed => 'Хуткасць навігацыі';

  @override
  String get navigationSpeedSubtitle =>
      'Наладжвае хуткасць перамяшчэння індыкатара фокусу паміж элементамі і радкамі';

  @override
  String get modernCardsTransitionSpeed => 'Хуткасць пераходу сучасных картак';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Рэгулюе хуткасць анімацыі пры разгортванні сучасных картак у фокусе';

  @override
  String get animationSpeedExtraSlow => 'Вельмі павольна';

  @override
  String get animationSpeedSlow => 'Павольна';

  @override
  String get animationSpeedMedium => 'Сярэдні';

  @override
  String get animationSpeedFast => 'Хуткая';

  @override
  String get animationSpeedOff => 'Выкл.';

  @override
  String get pageTransitionFadeNone => 'Без згасання';

  @override
  String get pageTransitionFadeShort => 'Кароткае згасанне';

  @override
  String get pageTransitionFadeMedium => 'Сярэдняе згасанне';

  @override
  String get pageTransitionFadeLong => 'Доўгае згасанне';

  @override
  String get siriRemoteSwipeSensitivity =>
      'Адчувальнасць жэстаў на сэнсарнай панэлі';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Наколькі перамяшчаецца фокус пры кожным правядзенні па сэнсарнай панэлі пульта Siri Remote';

  @override
  String get appleTvHomeScreen => 'Галоўны экран Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Што галоўны экран Apple TV паказвае над значком Moonfin, калі ён выбраны. Налада захоўваецца толькі на гэтай прыладзе.';

  @override
  String get topShelfLatestMedia => 'Апошнія матэрыялы';

  @override
  String get topShelfAppBanner => 'Банер Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Пакідаць Dynamic Island па-за кадрам';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'У гарызантальным рэжыме выраз камеры закрывае адзін край экрана. Гэтая налада адсоўвае выяву ад яго, што ўплывае толькі на відэа, якое даходзіць да гэтага краю.';

  @override
  String get bottomNavbarStyle => 'Стыль ніжняй панэлі';

  @override
  String get bottomNavbarStyleDock => 'Док';

  @override
  String get bottomNavbarStyleSplit => 'Падзелены';

  @override
  String get bottomNavbarStyleStrip => 'Стужка';

  @override
  String get bottomNavbarTabs => 'Укладкі ніжняй панэлі';

  @override
  String get bottomNavbarTabsDescription =>
      'Замацуйце да 3 укладак паміж пунктамі «Галоўная» і «Вы». Усё астатняе знаходзіцца ў меню ніжняй панэлі.';

  @override
  String get bottomNavbarTabsAutomatic => 'Аўтаматычна';

  @override
  String get bottomNavbarTabsPinned => 'Замацаваныя';

  @override
  String get bottomNavbarTabsAvailable => 'Даступны';

  @override
  String get bottomNavbarTabsReset => 'Вярнуць аўтаматычны выбар';

  @override
  String get bottomNavbarTabsLimit =>
      'Можна замацаваць да 3 укладак. Прыбярыце адну, каб замацаваць іншую.';

  @override
  String get bottomNavbarTabTurnedOff => 'Выключана ў раздзеле «Кнопкі»';

  @override
  String get bottomNavbarSplitSearchNote =>
      'У стылі «Падзелены» Пошук заўсёды мае асобную кнопку.';

  @override
  String get bottomNavbarButtonsNote =>
      'Гэтыя налады вызначаюць, што паказваецца ў меню ніжняй панэлі і якія ўкладкі можна замацаваць на самой панэлі. Укладкі, якія ўжо ёсць на панэлі, тут не паказаны.';

  @override
  String get navYou => 'Вы';

  @override
  String get cinemaSkipPrerolls => 'Кнопка пропуску ў рэжыме кінатэатра';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Паказваць кнопку «Прапусціць» падчас трэйлераў, рэкламы і іншых уставак перад паказам у рэжыме «Кінатэатр».';

  @override
  String get detailsPage => 'Старонка падрабязнасцей';

  @override
  String get storageAndDownloads => 'Сховішча і спампоўкі';

  @override
  String get integrations => 'Інтэграцыі';

  @override
  String get settingsSync => 'Сінхранізацыя налад';

  @override
  String get settingsSyncSubtitle =>
      'Сінхранізацыя плагіна Moonbase і профілі персаналізацыі';

  @override
  String get navigationBar => 'Панэль навігацыі';

  @override
  String get homeRows => 'Радкі';

  @override
  String get arrangeRows => 'Упарадкаваць радкі';

  @override
  String get arrangeRowsSubtitle =>
      'Уключайце і выключайце радкі, а таксама перамяшчайце іх кнопкамі «Улева» і «Управа»';

  @override
  String get homeRowsSubtitle =>
      'Уключайце або выключайце радкі і змяняйце іх парадак';

  @override
  String get rowOptions => 'Параметры радкоў';

  @override
  String get rowOptionsSubtitle => 'Сартаванне і змесціва для кожнага радка';

  @override
  String get imageTypePerRow => 'Тып выявы для кожнага радка';

  @override
  String get externalSources => 'Знешнія крыніцы';

  @override
  String get qualityAndDecoding => 'Якасць і дэкадзіраванне';

  @override
  String get qualityAndDecodingSubtitle =>
      'Бітрэйт, разрозненне, дэкадзіраванне, HDR і Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Пропуск і аўтапрайграванне';

  @override
  String get advancedPlayback => 'Пашыранае прайграванне';

  @override
  String get advancedPlaybackSubtitle =>
      'Выбар прайгравальніка, знешнія прайгравальнікі і mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Адкрыць у знешнім прайгравальніку';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Транскадзіраванне патоку: высокая якасць (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Транскадзіраванне патоку: сярэдняя якасць (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Транскадзіраванне патоку: нізкая якасць (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Уваход, PIN-код, дзіцячы рэжым, бацькоўскі кантроль і сінхранізацыя налад';

  @override
  String get settingsGeneralSubtitle =>
      'Мова, гадзіннік, увод і прадукцыйнасць';

  @override
  String get settingsAppearanceSubtitle =>
      'Навігацыя, галоўны экран, бібліятэкі, старонка звестак і тэмы';

  @override
  String get settingsHomeScreenSubtitle =>
      'Радкі, медыяпанэль, выгляд і знешнія крыніцы';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Бачнасць, парадак і старонкі бібліятэк';

  @override
  String get settingsDetailsPageSubtitle =>
      'Макет, кнопкі, раздзелы, рэйтынгі і музычная тэма';

  @override
  String get settingsPlaybackSubtitle =>
      'Прайгравальнік, якасць, аўдыя, субцітры, пропуск уступаў і цітраў, супольны прагляд';

  @override
  String get settingsStorageSubtitle =>
      'Спампоўкі, месца захоўвання і кэш выяў';

  @override
  String get settingsServicesSubtitle => 'Seerr і значкі дасягненняў';

  @override
  String get settingsSignInSection => 'Уваход';

  @override
  String get settingsFamilySection => 'Сям’я';

  @override
  String get settingsServersSection => 'Серверы';

  @override
  String get settingsLanguageSection => 'Мова';

  @override
  String get settingsInputSection => 'Увод';

  @override
  String get settingsMotionSection => 'Рух';

  @override
  String get settingsContentsSection => 'Змесціва';

  @override
  String get settingsLooksSection => 'Выгляд';

  @override
  String get settingsAudioAndSubtitlesSection => 'Аўдыя і субцітры';

  @override
  String get settingsSkippingAndQueueSection => 'Пропуск і чарга';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay Уключана';

  @override
  String get settingsAdvancedSection => 'Пашыраны';

  @override
  String get settingsDecodingAndRenderingSection => 'Дэкадаванне і рэндэрынг';

  @override
  String get settingsAudioStreamSection => 'Аўдыяпаток';

  @override
  String get settingsAudioOutputSection => 'Аўдыявыхад';

  @override
  String get settingsPassthroughSettingsSection => 'Налады скразной перадачы';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Радкі Seerr на галоўнай старонцы';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Захаваныя ўласныя радкі галоўнай старонкі';

  @override
  String get settingsRewatchSection => 'Паўторны прагляд';

  @override
  String get favoritesSwitchViewSection => 'Пераключыць выгляд';

  @override
  String get playerSettingsSubtitle =>
      'Кіраванне, перамотка, кнопкі прайгравальніка і перадпрагляд кадраў';

  @override
  String get siloPasswordChangeTitle => 'Выберыце новы пароль';

  @override
  String get siloPasswordChangeMessage =>
      'У гэтага ўліковага запісу часовы пароль. Выберыце новы, каб завяршыць уваход.';

  @override
  String get siloPasswordChangeNew => 'Новы пароль';

  @override
  String get siloPasswordChangeConfirm => 'Пацвердзіце новы пароль';

  @override
  String get siloPasswordChangeSubmit => 'Змяніць пароль';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выкарыстоўвайце не менш за $count сімвала',
      many: 'Выкарыстоўвайце не менш за $count сімвалаў',
      few: 'Выкарыстоўвайце не менш за $count сімвалы',
      one: 'Выкарыстоўвайце не менш за $count сімвал',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Пароль занадта доўгі';

  @override
  String get siloPasswordChangeMismatch => 'Паролі не супадаюць';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Выберыце пароль, які адрозніваецца ад часовага';

  @override
  String get siloPasswordChangeFailed =>
      'Не атрымалася змяніць пароль. Паўтарыце спробу.';

  @override
  String get siloPasswordChangeUnavailable =>
      'У гэтага ўліковага запісу часовы пароль, і гэты сервер не дазваляе змяніць яго тут. Змяніце пароль у вэб-праграме Silo, а потым увайдзіце зноў.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Пароль зменены. Увайдзіце з новым паролем.';

  @override
  String get siloServerRowSubtitle => 'З вашага сервера';

  @override
  String get playlistSortReleaseDate => 'Дата выпуску';

  @override
  String get playlistSortCriticRating => 'Рэйтынг крытыкаў';

  @override
  String get playlistSortRuntime => 'Час выканання';

  @override
  String get playlistSortLastPlayed => 'Апошняя гульня';

  @override
  String get playlistSortPlayCount => 'Колькасць прайграванняў';

  @override
  String get playlistSortRandom => 'Выпадковае';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count актыўнага',
      many: '$count актыўных',
      few: '$count актыўныя',
      one: '$count актыўны',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Няма трэкаў, якія адпавядаюць актыўным фільтрам';

  @override
  String get librarySortPlaylistOrder => 'Парадак у плэйлісце';

  @override
  String get librarySortDateAdded => 'Дата дадавання';

  @override
  String get librarySortDateEpisodeAdded => 'Дата дадавання эпізоду';

  @override
  String get librarySortParentalRating => 'Узроставы рэйтынг';

  @override
  String get librarySortMyRating => 'Мой рэйтынг';

  @override
  String get librarySortAlbumArtist => 'Выканаўца альбома';

  @override
  String get librarySortAlbum => 'Альбом';

  @override
  String get librarySortArtist => 'Выканаўца';

  @override
  String get librarySortTrackNumber => 'Нумар трэка';

  @override
  String get librarySortGenre => 'Жанр';

  @override
  String get librarySortFoldersFirst => 'Спачатку папкі';

  @override
  String get librarySortLength => 'Працягласць';

  @override
  String get homeScreenBackdrop => 'Фон галоўнага экрана';

  @override
  String get homeScreenBackdropFullScreen => 'На ўвесь экран';

  @override
  String get homeScreenBackdropCorner => 'У куце';

  @override
  String get homeScreenBackdropTop => 'Уверсе';

  @override
  String get detailsScreenBackdrop => 'Фон экрана звестак';

  @override
  String get shuffleBackdrops => 'Перамяшаць фонавыя малюнкі';

  @override
  String get shuffleBackdropsDescription =>
      'Паказваць фонавыя малюнкі ў парадку сервера або ў выпадковым парадку';

  @override
  String get backdropDuration => 'Працягласць паказу фону';

  @override
  String get detailsBackdropSize => 'Памер фону';

  @override
  String get detailsBackdropFullScreen => 'На ўвесь экран';

  @override
  String get detailsBackdropFit => 'Прыстасаваны';

  @override
  String get libraryBackdrops => 'Фонавыя малюнкі бібліятэк';

  @override
  String get playbackInfoChannel => 'Канал';

  @override
  String get playbackInfoProgram => 'Праграма';

  @override
  String get playbackInfoWhy => 'Прычына';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Праверка сумяшчальнасці сервера';

  @override
  String get playbackInfoBitrateUnavailable => 'Бітрэйт недаступны';

  @override
  String get playbackInfoQualityLimit => 'Абмежаванне якасці';

  @override
  String get playbackInfoFrameRate => 'Частата кадраў';

  @override
  String get playbackInfoDelivery => 'Спосаб падачы';

  @override
  String get playbackInfoFile => 'Файл';

  @override
  String get playbackInfoTechnical => 'Тэхнічныя звесткі';

  @override
  String get playbackInfoDevice => 'Прылада';

  @override
  String get playbackInfoAudioRoute => 'Аўдыявыхад';

  @override
  String get playbackInfoSurround51 => 'Аб’ёмны гук 5.1';

  @override
  String get playbackInfoSurround71 => 'Аб’ёмны гук 7.1';

  @override
  String playbackInfoChannelCount(int count) {
    return 'Каналаў: $count';
  }

  @override
  String get playbackInfoBurnedIn => 'Ушытыя серверам';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (арыгінал: $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (пераўтворана з $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, пераўтворана з $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Прайграванне арыгінальнага файла без змяненняў.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Сервер перапакоўвае файл без канвертавання.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Сервер рэтранслюе канал без канвертацыі.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'загаловак патоку';

  @override
  String get playbackInfoRateSourceMeasured => 'вымерана';

  @override
  String get playbackInfoRateSourceServer => 'сервер';

  @override
  String get playbackInfoServerFrameRate => 'Частата кадраў сервера';

  @override
  String get playbackInfoScan => 'Разгортка';

  @override
  String get playbackInfoProgressive => 'Прагрэсіўная';

  @override
  String get playbackInfoInterlaced => 'Празрадковая';

  @override
  String get playbackInfoRepeatedFields => 'Тэлекінапраекцыя (паўтор палёў)';

  @override
  String get playbackInfoHdmiOutput => 'Выхад HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Гц';
  }

  @override
  String get playbackInfoRateCorrections => 'Карэкцыі частаты';

  @override
  String get playbackInfoAudioOutput => 'Выхад';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Скразная перадача ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Дэкадавана ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Сервер канвертуе відэа, каб гэта прылада магла яго прайграць.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Сервер канвертуе аўдыя, каб гэта прылада магла яго прайграць.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Сервер канвертуе відэа і аўдыя, каб гэта прылада магла іх прайграць.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Сервер канвертуе гэты файл, каб гэта прылада магла яго прайграць.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Сервер канвертуе відэа, каб не перавысіць ліміт трансляцыі.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Сервер канвертуе аўдыя, каб не перавысіць ліміт трансляцыі.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Сервер канвертуе відэа і аўдыя, каб не перавысіць ліміт трансляцыі.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Сервер канвертуе гэты файл, каб не перавысіць ліміт трансляцыі.';

  @override
  String get playbackInfoNoteOffline => 'Прайграваецца спампаваная копія.';

  @override
  String get playbackInfoWhyForced =>
      'У наладах уключана прымусовае транскадзіраванне';

  @override
  String get playbackInfoWhyBitrate =>
      'Бітрэйт перавышае ліміт струменевай перадачы';

  @override
  String get playbackInfoWhyContainer =>
      'Гэтая прылада не можа прайграваць гэты тып файла';

  @override
  String get playbackInfoWhyVideo =>
      'Гэтая прылада не можа прайграваць гэты відэафармат';

  @override
  String get playbackInfoWhyHdr =>
      'Гэта прылада не можа адлюстраваць гэты фармат HDR';

  @override
  String get playbackInfoWhyAudio =>
      'Гэтая прылада не можа прайграваць гэты аўдыяфармат';

  @override
  String get playbackInfoWhySubtitles => 'Субцітры ўшываюцца ў відэа';

  @override
  String get playbackInfoWhyOther => 'Не атрымалася прайграць файл напрамую';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate перавышае ліміт трансляцыі ($limit)';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Гэта прылада не можа адкрыць файлы $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Гэтая прылада не можа прайграваць відэа $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Сервер не змог праверыць профіль $codec гэтага патоку.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Гэтая прылада не можа прайграваць відэа $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Гэтая прылада не можа прайграваць відэа $codec узроўню $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Гэтая прылада не можа прайграваць $bits-бітнае відэа';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Гэтая прылада не можа прайграваць відэа $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Гэтая прылада не можа прайграваць відэа $fps FPS';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Гэтая прылада не можа прайграваць празрадковае відэа';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Гэта прылада не можа прайграваць анаморфнае відэа';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Гэта прылада не можа адлюстраваць $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Гэтая прылада не можа прайграваць аўдыя $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Гэтая прылада не можа прайграваць $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Гэтая прылада не можа прайграваць аўдыя $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Гэтая прылада не можа прайграваць аўдыя $rate кГц';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Гэтая прылада не можа прайграваць $bits-бітнае аўдыя';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Аўдыядарожка знаходзіцца ў асобным файле';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Гэта прылада можа прайграваць толькі першую аўдыядарожку';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Субцітры $format ушываюцца ў відэа';
  }

  @override
  String get playbackInfoDroppedFrames => 'Прапушчаныя кадры';

  @override
  String get playFromServer => 'Прайграць з сервера';

  @override
  String get settingsApplePlayerUi => 'Відэаплэер';

  @override
  String get settingsApplePlayerUiStandard => 'Стандартны';

  @override
  String get settingsApplePlayerUiNative => 'Натыўны стыль Apple';

  @override
  String get playerTransportPosition => 'Кнопкі прайгравання';

  @override
  String get playerTransportPositionDescription =>
      'Паказваць кнопкі прайгравання, пропуску і перамоткі па цэнтры відэа або ў ніжняй панэлі';

  @override
  String get playerTransportOnScreen => 'На экране';

  @override
  String get playerTransportDocked => 'Замацаваная';

  @override
  String get incompleteRecording => 'Няпоўны';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return 'Запісана $recorded з $expected хв';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Поўны паказ запланаваны на $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Поўная копія запісана $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Поўны паказ не знойдзены';

  @override
  String get keepAsComplete => 'Пакінуць як поўны';

  @override
  String get keptAsComplete => 'Пазначана як завершанае';

  @override
  String get unableToKeepAsComplete => 'Не атрымалася пазначыць як завершанае';

  @override
  String recordPromptTitle(String name) {
    return 'Запісаць «$name»';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Гэты паказ пачаўся $minutes хвіліны таму — пачатак не трапіць у запіс.',
      many:
          'Гэты паказ пачаўся $minutes хвілін таму — пачатак не трапіць у запіс.',
      few:
          'Гэты паказ пачаўся $minutes хвіліны таму — пачатак не трапіць у запіс.',
      one:
          'Гэты паказ пачаўся $minutes хвіліну таму — пачатак не трапіць у запіс.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Запісаць таксама наступны паказ, каб атрымаць поўны запіс?';

  @override
  String get recordPromptSearchLater =>
      'Таксама аўтаматычна запісаць будучы паказ, як толькі ён знойдзецца, каб атрымаць поўны запіс?';

  @override
  String get recordPromptNow => 'зараз';

  @override
  String get recordPromptLater => 'Будучы паказ';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Ужо прайшло $minutes хв',
      many: 'Ужо прайшло $minutes хв',
      few: 'Ужо прайшлі $minutes хв',
      one: 'Ужо прайшла $minutes хв',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Супастаўлена толькі па назве і апісанні. Праверце, што гэта тая самая перадача.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Апісанні адрозніваюцца, таму гэта можа быць іншая праграма.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Той жа эпізод (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Запіс ужо запланаваны';

  @override
  String get recordPromptTomorrow => 'Заўтра';

  @override
  String get recordNowOnly => 'Запісаць толькі цяпер';

  @override
  String recordNowAnd(String when) {
    return 'Запісаць цяпер і $when';
  }

  @override
  String get recordNowAndLater => 'Запісаць цяпер і будучы паказ';

  @override
  String recordOnlyLater(String when) {
    return 'Запісаць толькі $when';
  }

  @override
  String get recordLaterShowingOnly => 'Запісаць толькі будучы паказ';

  @override
  String get laterShowingOnlyRequested => 'Будучы паказ будзе запісаны.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Не атрымалася запытаць будучы паказ, таму нічога не будзе запісана.';

  @override
  String get laterShowingRequested =>
      'Запіс пачаўся. Будучы паказ таксама будзе запісаны.';

  @override
  String get unableToRequestLaterShowing =>
      'Запіс пачаўся, але не атрымалася запытаць будучы паказ.';

  @override
  String get siloCodeSignIn => 'Уваход па кодзе';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Адсканіруйце QR-код тэлефонам або адкрыйце $address на любой прыладзе, дзе вы ўжо ўвайшлі, і ўвядзіце гэты код:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Увядзіце гэты код у Silo на прыладзе, дзе вы ўжо ўвайшлі:';

  @override
  String get siloCodeSignInOpened =>
      'Код знойдзены. Пацвердзіце ўваход на іншай прыладзе.';

  @override
  String get siloCodeSignInDenied => 'Спроба ўваходу адхілена.';

  @override
  String get siloCodeSignInNewCode => 'Атрымаць новы код';

  @override
  String get siloCodeSignInOff => 'Уваход па кодзе выключаны на гэтым серверы.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'У гэтага ўліковага запісу часовы пароль. Увайдзіце з паролем адзін раз, каб замяніць яго.';

  @override
  String get siloApproveSignIn => 'Пацвердзіце ўваход';

  @override
  String get siloApproveSignInHint => 'Код на іншай прыладзе';

  @override
  String get siloApproveSignInApprove => 'Ухваліць';

  @override
  String get siloApproveSignInDone =>
      'Пацверджана. Іншая прылада выконвае ўваход.';

  @override
  String get siloApproveSignInNoRequest =>
      'З гэтым кодам няма актыўнага ўваходу. Праверце код або атрымайце новы на іншай прыладзе.';

  @override
  String get siloNativeOfferTitle => 'Падключыцца да Silo напрамую?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Гэты адрас вядзе да сервісу $serverName, сумяшчальнага з Jellyfin. Moonfin можа падключыцца да Silo напрамую па адрасе $address, каб даць доступ да ўласных функцый Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Выкарыстоўваць Silo';

  @override
  String get siloNativeOfferKeep => 'Пакінуць Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Гэты сервер Silo патрабуе больш новай версіі Moonfin. Абнавіце Moonfin, каб карыстацца ім.';

  @override
  String get siloServerUpdateRequired =>
      'Гэты сервер Silo занадта стары для гэтай версіі Moonfin. Абнавіце Silo, каб карыстацца ім.';

  @override
  String get siloTooManyAttempts => 'Занадта шмат спроб. Паўтарыце пазней.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Занадта шмат спроб. Паўтарыце спробу праз $wait.';
  }

  @override
  String get siloServerBusy =>
      'Сервер заняты або яшчэ запускаецца. Паўтарыце спробу пазней.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Сервер заняты або яшчэ запускаецца. Паўтарыце спробу праз $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунды',
      many: '$count секунд',
      few: '$count секунды',
      one: '$count секунду',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвіліны',
      many: '$count хвілін',
      few: '$count хвіліны',
      one: '$count хвіліну',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Прайграванне недаступнае на гэтым серверы Silo.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Для прайгравання на гэтым серверы Silo патрэбна больш новая версія Moonfin.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Прайграванне завершана на серверы Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Прайграванне было спынена на серверы Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN для $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Разблакіраваць';

  @override
  String get siloPinRemember => 'Запомніць PIN на гэтай прыладзе';

  @override
  String get siloPinWrong => 'Няправільны PIN.';

  @override
  String get siloPinLocked =>
      'Занадта шмат няправільных уводаў PIN. Паўтарыце пазней.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Занадта шмат няправільных уводаў PIN. Паўтарыце праз $wait.';
  }

  @override
  String get siloPinFailed => 'Не атрымалася праверыць PIN. Паўтарыце спробу.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трэйлера',
      many: '$count трэйлераў',
      few: '$count трэйлеры',
      one: '$count трэйлер',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Трэйлер $number';
  }

  @override
  String get subtitled => 'З субцітрамі';

  @override
  String get rommAccount => 'Уліковы запіс RomM';

  @override
  String get rommAccountIntro =>
      'Прывяжыце свой уліковы запіс RomM, каб гуляць з уласнай бібліятэкі RomM і захоўваць прагрэс у RomM.';

  @override
  String get rommLinkAccount => 'Прывязаць уліковы запіс RomM';

  @override
  String get rommLinkInstructions =>
      'Увайдзіце ў RomM і ўвядзіце гэты код, каб прывязаць уліковы запіс.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Адсканіруйце QR-код тэлефонам або адкрыйце $url';
  }

  @override
  String get rommOpen => 'Адкрыць RomM';

  @override
  String get rommWaitingForApproval => 'Чакаем пацвярджэння кода ў RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Прывязана як $username';
  }

  @override
  String get rommLinked => 'Ваш уліковы запіс RomM прывязаны.';

  @override
  String get rommUnlinkNote =>
      'Пасля адвязвання Moonfin перастане выкарыстоўваць ваш ключ RomM. Ён застанецца ў RomM, пакуль вы не выдаліце яго там са сваіх токенаў API.';

  @override
  String get rommUnlink => 'Адвязаць';

  @override
  String get rommLinkExpired =>
      'Тэрмін дзеяння кода скончыўся да яго пацвярджэння. Пачніце прывязку зноў, каб атрымаць новы.';

  @override
  String get rommLinkDenied => 'Запыт на прывязку адхілены ў RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin не змог звязацца з RomM. Паўтарыце спробу праз хвіліну.';

  @override
  String get rommNotAvailable => 'На гэтым серверы няма бібліятэкі RomM.';

  @override
  String get rommAccountLoadFailed =>
      'Не атрымалася загрузіць ваш уліковы запіс RomM.';

  @override
  String get reviews => 'Водгукі';

  @override
  String get detailSectionReviews => 'Водгукі';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count водгуку',
      many: '$count водгукаў',
      few: '$count водгукі',
      one: '$count водгук',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Чытаць на TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Па адрасе або з уліковым запісам Plex ці Emby Connect';

  @override
  String get addServerChooseHow => 'Выберыце спосаб падключэння.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby або Silo у вашай сетцы ці ў інтэрнэце';

  @override
  String get addServerPlexChoice =>
      'Выкарыстоўвайце свой уліковы запіс Plex для пошуку яго сервераў';

  @override
  String get addServerAddressHelp =>
      'Той жа адрас, які вы адкрываеце ў браўзеры, уключаючы порт.';

  @override
  String get addServerDetectNote =>
      'Працуе з Jellyfin, Emby і Silo. Адрас Plex адкрые ўваход у Plex.';

  @override
  String addServerChecking(String address) {
    return 'Праверка $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Праверце адрас і порт, а таксама пераканайцеся, што сервер працуе.';

  @override
  String get addServerFound => 'Сервер знойдзены';

  @override
  String get addServerFoundNote => 'Працягніце, каб выбраць, хто ўваходзіць.';

  @override
  String get addServerUseDifferentAddress => 'Указаць іншы адрас';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count выканаўцы',
      many: '$count выканаўцаў',
      few: '$count выканаўцы',
      one: '$count выканаўца',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count песні',
      many: '$count песень',
      few: '$count песні',
      one: '$count песня',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count плэйліста',
      many: '$count плэйлістаў',
      few: '$count плэйлісты',
      one: '$count плэйліст',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count прайгравання',
      many: '$count прайграванняў',
      few: '$count прайграванні',
      one: '$count прайграванне',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Усе выканаўцы';

  @override
  String get libraryZToA => 'Ад Я да А';

  @override
  String get musicSortYear => 'Год';

  @override
  String get musicFilter => 'Фільтр';

  @override
  String get musicGenreFilterTitle => 'Фільтр па жанры';

  @override
  String get openAlbum => 'Адкрыць альбом';

  @override
  String get openPlaylist => 'Адкрыць плэйліст';

  @override
  String get allSongsAToZ => 'Усе песні ад А да Я';

  @override
  String get musicMix => 'Мікс';

  @override
  String get musicMixEverything => 'Усё';

  @override
  String get musicMixEverythingSubtitle => '300 выпадковых песень';

  @override
  String get mostPlayed => 'Найчасцей прайграваныя';

  @override
  String get musicMixMostPlayedSubtitle => 'Ваш топ-100';

  @override
  String get musicMixFreshArrivals => 'Свежыя навінкі';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 найноўшых песень';

  @override
  String get musicMixRediscover => 'Адкрыць нанова';

  @override
  String get musicMixRediscoverSubtitle =>
      'Абранае, якое вы даўно не прайгравалі';

  @override
  String get musicSortMostAlbums => 'Найбольш альбомаў';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Кніга $index з $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count у абраным',
      many: '$count у абраным',
      few: '$count у абраным',
      one: '$count у абраным',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Ад Я да А';

  @override
  String get bookSortMostTitles => 'Найбольш выданняў';

  @override
  String get bookSurpriseMe => 'Здзівіце мяне';

  @override
  String get bookShuffleAudiobooks => 'Перамяшаць аўдыякнігі';

  @override
  String get bookStartReading => 'Пачаць чытаць';

  @override
  String get bookOtherBooks => 'Іншыя кнігі';

  @override
  String get bookDiscoverSearchBooks => 'Пошук у Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Пошук у LibriVox';

  @override
  String get bookDiscoverFeatured => 'Рэкамендаванае';

  @override
  String get bookReaderControlsAutoHide =>
      'Элементы кіравання хаваюцца аўтаматычна';

  @override
  String get bookReaderControlsStayVisible =>
      'Элементы кіравання застаюцца бачнымі';

  @override
  String get settingsLivePreview => 'Жывы перадпрагляд';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Адлюстроўваецца ў перадпраглядзе «$screen»';
  }

  @override
  String get settingsPreviewNotShown => 'Не паказваецца ў перадпраглядзе';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Альбомы, выканаўцы і аўдыяплэйлісты выключаны. Каб паказаць адзін з іх, перайдзіце ў «Радкі», адкрыйце «$group» у раздзеле «$disabled» і ўключыце яго.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Каб бачыць альбомы, выканаўцаў або аўдыяплэйлісты на Галоўнай, спачатку ўключыце «$setting». Потым перайдзіце ў «Радкі», адкрыйце «$group» у раздзеле «$disabled» і ўключыце адзін з іх.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Радок «Калекцыі» выключаны. Каб яго паказаць, перайдзіце ў «Радкі», адкрыйце $group у раздзеле $disabled і ўключыце яго.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Каб бачыць радок «Калекцыі» на Галоўнай, спачатку ўключыце $setting. Затым перайдзіце ў «Радкі», адкрыйце $group у раздзеле $disabled і ўключыце яго.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'У дзіцячым рэжыме гэтыя рады схаваны з Галоўнай, таму гэтыя налады на яе не ўплываюць.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Уключыце радок у раздзеле «Радкі», пад «$disabled»';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Уключыце «$setting», а затым уключыце радок у раздзеле «Радкі»';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'У дзіцячым рэжыме схавана з Галоўнай';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Няма музыкі, якую можна паказаць, таму на Галоўнай гэтыя радкі не выводзяцца.';

  @override
  String get settingsPreviewRowsEmpty =>
      'У гэтых радках няма чаго паказваць, таму на Галоўнай яны не адлюстроўваюцца.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Няма калекцый, якія можна паказаць, таму на Галоўнай гэты радок не выводзіцца.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Гэта ўплывае толькі на радкі асобнай калекцыі, дададзенай у раздзеле «Радкі». Радок «Калекцыі» выглядае гэтак жа.';

  @override
  String get settingsPreviewSaved => 'Захавана';

  @override
  String get smartSearch => 'Разумны пошук';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Разумны пошук у $seerr';
  }

  @override
  String get calendar => 'Каляндар';

  @override
  String get showCalendarButton => 'Паказваць кнопку «Каляндар»';

  @override
  String get showCalendarButtonSubtitle =>
      'Паказваць каляндар найбліжэйшых эпізодаў і фільмаў на панэлі навігацыі';

  @override
  String get calendarFullCalendar => 'Поўны каляндар';

  @override
  String get calendarUpcoming => 'Неўзабаве';

  @override
  String get calendarRecentlyAired => 'Нядаўна выйшлі';

  @override
  String get calendarRemindMe => 'Нагадаць мне';

  @override
  String get calendarReminderSet => 'Напамін усталяваны';

  @override
  String get calendarReminderFailed => 'Не атрымалася захаваць напамін';

  @override
  String get calendarReadyToWatch => 'Гатова да прагляду';

  @override
  String get calendarComingUpThisWeek => 'Чакаецца на гэтым тыдні';

  @override
  String get calendarNothingUpcoming => 'Нічога не запланавана';

  @override
  String get calendarNothingRecent => 'Нядаўна нічога не выходзіла';

  @override
  String get calendarEmptyDay => 'У гэты дзень нічога няма';

  @override
  String get calendarStartsIn => 'Пачнецца праз';

  @override
  String get calendarUnitDays => 'дзён';

  @override
  String get calendarUnitHours => 'гадз';

  @override
  String get calendarUnitMinutes => 'хв';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day а $time';
  }

  @override
  String get calendarAllDay => 'Увесь дзень';

  @override
  String get calendarBadgeSeriesPremiere => 'Прэм\'ера серыяла';

  @override
  String get calendarBadgeSeasonPremiere => 'Новы сезон';

  @override
  String get calendarBadgeSeasonFinale => 'Фінал';

  @override
  String get calendarBadgeMidseasonFinale => 'Фінал паловы сезона';

  @override
  String get calendarBadgeSeriesFinale => 'Фінал серыяла';

  @override
  String get calendarBadgeNew => 'НОВАЕ';

  @override
  String get calendarStatusInLibrary => 'У бібліятэцы';

  @override
  String get calendarNotMonitored => 'Не адсочваецца';

  @override
  String get calendarMovieDetails => 'Падрабязнасці пра фільм';

  @override
  String get calendarProblemAdminsOnly =>
      'На гэтым серверы каляндар даступны толькі адміністратарам.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Адміністратару трэба ўвайсці ў Seerr у Moonfin, каб каляндар мог загрузіцца.';

  @override
  String get calendarProblemNotConfigured =>
      'Сервер Sonarr або Radarr пакуль не падключаны.';

  @override
  String get calendarProblemFailed => 'Не атрымалася загрузіць каляндар.';

  @override
  String get calendarSettingsSubtitle =>
      'Стыль, фільтры і дзеянні для календара';

  @override
  String get calendarSettingsView => 'Выгляд';

  @override
  String get calendarSettingsStyle => 'Стыль календара';

  @override
  String get calendarSettingsStyleDescription =>
      'Што адкрывае кнопка «Каляндар». У абодвух варыянтах поўны месяц адкрываецца адной кнопкай.';

  @override
  String get calendarSettingsStyleAgenda => 'Расклад';

  @override
  String get calendarSettingsStyleCountdown => 'Зваротны адлік';

  @override
  String get calendarSettingsWeekStart => 'Першы дзень тыдня';

  @override
  String get calendarSettingsWhatShows => 'Што паказваць';

  @override
  String get calendarSettingsScope => 'Паказваць';

  @override
  String get calendarSettingsScopeDescription =>
      '«Мае серыялы» паказвае толькі серыялы, якія вы дадалі ў абранае ці пачалі глядзець';

  @override
  String get calendarSettingsScopeEverything => 'Усё';

  @override
  String get calendarSettingsScopeMyShows => 'Мае серыялы';

  @override
  String get calendarSettingsUnmonitored => 'Уключаць неадсочваныя';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Таксама паказваць эпізоды і фільмы, для якіх у Sonarr і Radarr не ўключана загрузка';

  @override
  String get calendarSettingsSpecials => 'Спец';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Эпізоды 0-га сезона, такія як дадатковыя матэрыялы і святочныя спецвыпускі';

  @override
  String get calendarSettingsBadges => 'Пазнакі прэм\'ер і фіналаў';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Пазначаць прэм’еры, фіналы і новыя сезоны';

  @override
  String get calendarSettingsColorBy => 'Колер паводле';

  @override
  String get calendarSettingsColorByDescription =>
      'Тып адрознівае эпізоды ад фільмаў. Статус паказвае, што ёсць у вашай бібліятэцы, што хутка выйдзе або чаго не хапае.';

  @override
  String get calendarSettingsColorByType => 'Тып';

  @override
  String get calendarSettingsImageType => 'Выява карткі';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Выява ў радках зваротнага адліку';

  @override
  String get calendarSettingsSpoilerSafe => 'Без спойлераў';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Схаваць назвы і кадры эпізодаў серыялаў, якія вы яшчэ не дагледзелі';

  @override
  String get calendarSettingsActions => 'Дзеянні';

  @override
  String get calendarSettingsSelectAction => 'Выбар элемента';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Што адбываецца пры націсканні OK або дотыку да элемента, які ўжо ёсць у вашай бібліятэцы';

  @override
  String get calendarSettingsSelectDetails => 'Адкрыць падрабязнасці';

  @override
  String get calendarSettingsSelectPlay =>
      'Прайграваць, калі ёсць у бібліятэцы';

  @override
  String get calendarSettingsRequestButton => 'Кнопка запыту';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Паказваць кнопку запыту Seerr для адсутных фільмаў і сезонаў';

  @override
  String get calendarSettingsReminders => 'Напаміны';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Паказваць кнопку «Нагадаць мне», якая дасылае апавяшчэнне, калі рэліз з\'явіцца ў вашай бібліятэцы';

  @override
  String get calendarRowSeeAll => 'Картка «Паказаць усе»';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Завяршаць радкі чаканых рэлізаў карткай, якая адкрывае каляндар';

  @override
  String get showNextAirDate => 'Дата наступнага эпізоду ў канцы';

  @override
  String get showNextAirDateSubtitle =>
      'Калі наступнага эпізоду яшчэ няма ў вашай бібліятэцы, картка ў канцы эпізоду паказвае дату выхаду';

  @override
  String get afterHoursTitle => 'Пасля сеанса';

  @override
  String get afterHoursUnlocked => '«Пасля сеанса» разблакіравана';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Яшчэ $count націскання',
      many: 'Яшчэ $count націсканняў',
      few: 'Яшчэ $count націсканні',
      one: 'Яшчэ $count націсканне',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Яшчэ $count дотыку',
      many: 'Яшчэ $count дотыкаў',
      few: 'Яшчэ $count дотыкі',
      one: 'Яшчэ $count дотык',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Прайграць';

  @override
  String get afterHoursLeaderboards => 'Табліцы лідараў';

  @override
  String get afterHoursTop3 => 'Топ-3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Вынікі з сервера $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Вынікі на гэтай прыладзе';

  @override
  String get afterHoursGameOver => 'Гульня скончана';

  @override
  String afterHoursNewRank(int rank) {
    return 'Новае $rank-е месца ў табліцы';
  }

  @override
  String get afterHoursPlayAgain => 'Гуляць зноў';

  @override
  String get afterHoursBackToArcade => 'Назад у аркаду';

  @override
  String get afterHoursArcade => 'Аркада';

  @override
  String get afterHoursLandscapeNote =>
      'Падчас гульні паварочваецца гарызантальна';

  @override
  String get afterHoursTouch => 'Сэнсар';

  @override
  String get afterHoursNewTag => 'НОВАЕ';

  @override
  String get afterHoursNoScores => 'Пакуль няма вынікаў';

  @override
  String get afterHoursPerfect => 'ІДЭАЛЬНА';

  @override
  String get afterHoursBoxSet => 'БОКС-СЭТ';

  @override
  String get afterHoursBufferRun => 'Буферны забег';

  @override
  String get afterHoursBufferRunGenre => 'Бясконцы забег са зменай гравітацыі';

  @override
  String get afterHoursBufferRunPitch =>
      'Бягун з экрана загрузкі нарэшце мае куды бегчы. Падвойны скачок і гравітацыя перакідваюць яго на столь.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK — скачок, другі раз — пераварот. Уніз — падкат. На столі «Уверх» і «Уніз» мяняюцца.';

  @override
  String get afterHoursBufferRunTouch =>
      'Дотык — скачок, яшчэ раз у паветры — пераварот. Правядзіце ў свой бок — падкат.';

  @override
  String get afterHoursFastForward => 'Перамотка наперад';

  @override
  String get afterHoursFastForwardGenre => 'Забег па трох дарожках';

  @override
  String get afterHoursFastForwardPitch =>
      'Спрынт па трох праходах фае. Пераскоквайце нізкія перашкоды і памятайце: каляскі з папкорнам ні перад кім не спыняюцца.';

  @override
  String get afterHoursFastForwardRemote =>
      'Уверх і ўніз — змена дарожкі. OK — скачок.';

  @override
  String get afterHoursFastForwardTouch =>
      'Правядзіце ўверх ці ўніз, каб змяніць паласу. Націсніце, каб скокнуць.';

  @override
  String get afterHoursCableCrawl => 'Кабельная змейка';

  @override
  String get afterHoursCableCrawlGenre => 'Змейка па сетцы';

  @override
  String get afterHoursCableCrawlPitch =>
      'Кіруйце кабелем HDMI за тумбай тэлевізара і падключайцеся да сігналу. Кожная палоска робіць яго даўжэйшым.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Стрэлкі — паварот. Кабель не спыняецца.';

  @override
  String get afterHoursCableCrawlTouch => 'Правядзіце, каб павярнуць.';

  @override
  String get afterHoursCaseStack => 'Вежа з футляраў';

  @override
  String get afterHoursCaseStackGenre => 'Вежа адной кнопкай';

  @override
  String get afterHoursCaseStackPitch =>
      'Складзіце вежу з каробак Blu-ray да самай паліцы — кожная прадстаўляе фільм або серыял з вашай бібліятэкі. Усё, што звісае за край, зразаецца, таму кладзіце іх дакладна.';

  @override
  String get afterHoursCaseStackRemote => 'OK скідае футляр.';

  @override
  String get afterHoursCaseStackTouch =>
      'Націсніце ў любым месцы, каб скінуць.';

  @override
  String get afterHoursPixelPurge => 'Чыстка пікселяў';

  @override
  String get afterHoursPixelPurgeGenre => 'Разбуральнік блокаў';

  @override
  String get afterHoursPixelPurgePitch =>
      'Праз дрэннае кадзіраванне выява поўная квадратных артэфактаў, і штосекунду яны спаўзаюць ніжэй. Адбівайце кнопку прайгравання паласой перамоткі, каб прыбраць іх, пакуль яны да яе не дабраліся.';

  @override
  String get afterHoursPixelPurgeRemote =>
      '«Улева» і «Управа» рухаюць паласу перамоткі. Мяч запускаецца сам.';

  @override
  String get afterHoursPixelPurgeTouch =>
      'Перацягвайце, каб рухаць паласу перамоткі.';

  @override
  String get afterHoursHowToPlay => 'Як гуляць';

  @override
  String get afterHoursStart => 'Пачатак';

  @override
  String get afterHoursBackToGame => 'Назад у гульню';

  @override
  String get afterHoursEnemies => 'Ворагі';

  @override
  String get afterHoursObstacles => 'Перашкоды';

  @override
  String get afterHoursPowerups => 'Узмацненні';

  @override
  String get afterHoursCastShieldLine => 'Шчыт, які вытрымлівае адзін удар.';

  @override
  String get afterHoursCastPointsLine => 'Па 25 балаў за кожны прадмет.';

  @override
  String get afterHoursCastLagBat => 'Лаг-кажан';

  @override
  String get afterHoursCastLagBatLine =>
      'Ляціць на ўзроўні галавы. Праслізніце пад ім.';

  @override
  String get afterHoursCastGremlin => 'Грэмлін перашкод';

  @override
  String get afterHoursCastGremlinLine =>
      'Скача па падлозе ці столі насустрач. Пераскочце.';

  @override
  String get afterHoursCastCable => 'Маток кабелю';

  @override
  String get afterHoursCastCableLine =>
      'Нізка на падлозе ці столі. Пераскочце.';

  @override
  String get afterHoursCastBanner => 'Банер буферызацыі';

  @override
  String get afterHoursCastBannerLine =>
      'Праслізніце пад банерам. Яго слуп — сцяна з іншага боку.';

  @override
  String get afterHoursCastSkipIntro => 'Прапусціць уступ';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Тры секунды рыўка — зносіць усё на шляху.';

  @override
  String get afterHoursCastPopcorn => 'Папкорн';

  @override
  String get afterHoursCastRollingReel => 'Сарваная бабіна';

  @override
  String get afterHoursCastRollingReelLine =>
      'Коціцца па дарожцы хутчэй за ваш бег. Пераскочце яе.';

  @override
  String get afterHoursCastUsher => 'Білецёр';

  @override
  String get afterHoursCastUsherLine =>
      'Ідзе насустрач і адзін раз мяняе дарожку.';

  @override
  String get afterHoursCastVelvetRope => 'Аксамітны шнур';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Нізкі. Пераскочце або змяніце дарожку.';

  @override
  String get afterHoursCastPopcornCart => 'Вазок з папкорнам';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Завысокі, каб пераскочыць. Змяніце дарожку.';

  @override
  String get afterHoursCastFrontRowPass => 'Пропуск у першы рад';

  @override
  String get afterHoursCastMagnet => 'Магніт';

  @override
  String get afterHoursCastMagnetLine =>
      'Прыцягвае білеты з усіх дарожак восем секунд.';

  @override
  String get afterHoursCastTicket => 'Білет';

  @override
  String get afterHoursCastBug => 'Жук перашкод';

  @override
  String get afterHoursCastBugLine => 'Блукае наўздагад.';

  @override
  String get afterHoursCastTangle => 'Клубок';

  @override
  String get afterHoursCastTangleLine => 'Павольна гоніцца за вашай вілкай.';

  @override
  String get afterHoursCastStatic => 'Нерухомы';

  @override
  String get afterHoursCastStaticLine =>
      'Мёртвая клетка. Па адной на кожны трэці сігнал.';

  @override
  String get afterHoursCastBrick => 'Блок сілкавання';

  @override
  String get afterHoursCastBrickLine => 'Блок 2×2 на кожны пяты сігнал.';

  @override
  String get afterHoursCastGhost => 'Прывід';

  @override
  String get afterHoursCastGhostLine =>
      'Пяць секунд можна праходзіць скрозь усё, акрамя краю.';

  @override
  String get afterHoursCastSnip => 'Разрэз';

  @override
  String get afterHoursCastSnipLine =>
      'Разразае кабель напалам і дае бонусныя ачкі.';

  @override
  String get afterHoursCastSignal => 'Сігнал';

  @override
  String get afterHoursCastSignalLine => 'Ачкі і яшчэ два сегменты.';

  @override
  String get afterHoursCastShelfCat => 'Кот на паліцы';

  @override
  String get afterHoursCastShelfCatLine =>
      'Падбівае футляр пры з\'яўленні — той слізгае хутчэй.';

  @override
  String get afterHoursCastBluCase => 'Футляр Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'Назва з вашай бібліятэкі. Лішні край абрэжацца.';

  @override
  String get afterHoursCastSteelbook => 'Стылбук';

  @override
  String get afterHoursCastSteelbookLine =>
      'Кожны дзясяты футляр. Слізгае значна хутчэй.';

  @override
  String get afterHoursCastPerfect => 'Ідэальны скід';

  @override
  String get afterHoursCastPerfectLine =>
      'Пакладзіце роўна — і стос стане крыху шырэйшым.';

  @override
  String get afterHoursCastBoxSet => 'Бокс-сэт';

  @override
  String get afterHoursCastBoxSetLine =>
      'Тры ідэальныя скіды запар робяць стос значна шырэйшым.';

  @override
  String get afterHoursCastDeadPixel => 'Біты піксель';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Падае са збітых блокаў. Зловіце — паўзунок зменшыцца.';

  @override
  String get afterHoursCastMacroblock => 'Макраблок';

  @override
  String get afterHoursCastMacroblockLine => 'Разбіваецца адным ударам.';

  @override
  String get afterHoursCastKeyframe => 'Ключавы кадр';

  @override
  String get afterHoursCastKeyframeLine =>
      'Вытрымлівае тры ўдары і пакідае ўзмацненне.';

  @override
  String get afterHoursCastHdrLine => 'Паўзунок удвая шырэйшы на восем секунд.';

  @override
  String get afterHoursCastBufferNet => 'Буфер';

  @override
  String get afterHoursCastBufferNetLine =>
      'Сетка пад паўзунком: ратуе ад аднаго промаху.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Дотык — скачок, яшчэ ў паветры — пераварот. Правядзіце ў свой бок — падкат.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      '«Улева» і «Управа» ссоўваюць паўзунок.';

  @override
  String get remoteMediaNotificationTitle =>
      'Апавяшчэнне пра аддаленае прайграванне';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Паказваць сістэмныя элементы кіравання медыя падчас прагляду на іншай прыладзе';

  @override
  String get remoteActivityWatching => 'Прагляд у Moonfin';

  @override
  String get remoteActivityListening => 'Праслухоўванне ў Moonfin';

  @override
  String get clickpadSeeking => 'Дазволіць перамотку праз Clickpad';

  @override
  String get clickpadSeekingDescription =>
      'Калі «Улева», «Управа» і правядзенні па сэнсарнай панэлі выконваюць перамотку. Інакш першае дзеянне паказвае элементы кіравання.';

  @override
  String get clickpadSeekingControlsVisible =>
      'Калі паказаны элементы кіравання';

  @override
  String get clickpadSeekingPausedOnly => 'Толькі на паўзе';

  @override
  String get topNavbarStyle => 'Стыль верхняй панэлі';

  @override
  String get topNavbarStyleClassic => 'Класічны';

  @override
  String get topNavbarStyleTabline => 'Лінія ўкладак';

  @override
  String get topNavbarStyleAtlas => 'Атлас';

  @override
  String get topNavbarStyleClassicHint => 'Стандартная верхняя панэль';

  @override
  String get topNavbarStyleTablineHint =>
      'Тэкставыя ўкладкі з падкрэсліваннем, без фону';

  @override
  String get topNavbarStyleAtlasHint =>
      'Укладкі адкрываюць панэль з хуткімі спасылкамі і вокладкамі';

  @override
  String get sidebarStyle => 'Стыль бакавой панэлі';

  @override
  String get sidebarStyleClassic => 'Класічны';

  @override
  String get sidebarStyleReel => 'Барабан';

  @override
  String get sidebarStyleMosaic => 'Мазаіка';

  @override
  String get sidebarStyleClassicHint => 'Стандартная бакавая панэль';

  @override
  String get sidebarStyleReelHint => 'Кола, якое пракручваецца па раздзелах';

  @override
  String get sidebarStyleMosaicHint => 'Панэль плітак з вокладкамі бібліятэк';

  @override
  String navContinueIn(String section) {
    return 'Працягнуць у «$section»';
  }

  @override
  String navFeatured(String title) {
    return 'У цэнтры ўвагі: $title';
  }

  @override
  String get navOpenMenu => 'Адкрыць меню';

  @override
  String get navReelSwipeHint =>
      'Правядзіце, каб павярнуць, націсніце па цэнтры, каб перайсці';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Таму што вам падабаецца: $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Таму што вы глядзелі';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Таму што вы глядзелі «$title»';
  }

  @override
  String get siloSectionForYou => 'Для вас';

  @override
  String get siloSectionHiddenGems => 'Схаваныя жамчужыны';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'З высокім рэйтынгам у вашай бібліятэцы';

  @override
  String get siloSectionNextInYourSeries => 'Далей у вашых серыялах';

  @override
  String get siloSectionPickedFromYourHistory =>
      'Падабрана на аснове вашай гісторыі';

  @override
  String get siloSectionPopularOnServer => 'Папулярнае на гэтым серверы';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Спадабалася падобным профілям';

  @override
  String get siloSectionRandomPicks => 'Выпадковая падборка';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Нядаўна дададзеныя аўдыякнігі';

  @override
  String get siloSectionRecentlyAddedEbooks =>
      'Нядаўна дададзеныя электронныя кнігі';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Нядаўна дададзенае ў «$library»';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Нядаўна дададзеная манга';

  @override
  String get siloSectionRecentlyAddedMovies => 'Нядаўна дададзеныя фільмы';

  @override
  String get siloSectionRecentlyAddedTv => 'Нядаўна дададзеныя серыялы';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Нядаўна выпушчаныя аўдыякнігі';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'Нядаўна выпушчаныя электронныя кнігі';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Нядаўна выпушчаныя эпізоды ў «$library»';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Нядаўна выпушчанае ў «$library»';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Нядаўна выпушчаная манга';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Нядаўна выпушчаныя фільмы';

  @override
  String get siloSectionRecommendedForYou => 'Рэкамендавана вам';

  @override
  String get siloSectionReturningShows => 'Серыялы, якія вяртаюцца';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Калядная класіка';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Калядныя камедыі';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Сямейныя Каляды';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Абранае на Каляды';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Каляды з Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Калядныя рамантычныя камедыі';

  @override
  String get siloSectionSeasonalEasterFaith => 'Велікодныя гісторыі';

  @override
  String get siloSectionSeasonalEasterFamily => 'Велікодныя фільмы';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Абранае для сям\'і';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Сямейны кінавечар';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Анімацыйны Хэлоўін';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Сямейны Хэлоўін';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Абранае на Хэлоўін';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Жахі на Хэлоўін';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Серыялы на Хэлоўін';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Навагоднія фільмы';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Суботнія ранішнія мультфільмы';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Абранае на суботнюю раніцу';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Суботнія раніцы 90-х';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Ірландскае кіно';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Ірландскае ТБ';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Летнія блокбастары';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Класічныя летнія фільмы';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Летняя настальгія';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Фільмы да Дня падзякі';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Абранае для добрага настрою';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Абранае да Дня святога Валянціна';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Класічныя гісторыі кахання';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Рамантычныя драмы';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Рамантычныя камедыі да Дня святога Валянціна';

  @override
  String get siloSectionSeasonalPicks => 'Сезонная падборка';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Найлепшае: $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Выбар дня';

  @override
  String get siloSectionTopRated => 'Найвышэйшы рэйтынг';

  @override
  String get siloSectionTopRatedMovies => 'Фільмы з найвышэйшым рэйтынгам';

  @override
  String get siloSectionTopRatedTv => 'Серыялы з найвышэйшым рэйтынгам';

  @override
  String get siloSectionTrendingOnServer => 'Папулярнае на серверы';

  @override
  String get siloSectionTrendingThisWeek => 'Папулярнае на гэтым тыдні';

  @override
  String get recordingsScopeMine => 'Мае';

  @override
  String get recordingsScopeEveryone => 'Усе';

  @override
  String get myRecordings => 'Мае запісы';

  @override
  String get myRecordingsEmpty => 'Запланаваныя вамі запісы з’явяцца тут.';

  @override
  String get addToMyRecordings => 'Дадаць у мае запісы';

  @override
  String get addedToMyRecordings => 'Дададзена ў мае запісы';

  @override
  String get addSeriesToMyRecordings => 'Дадаць серыял у мае запісы';

  @override
  String ownerRecordingOne(String name) {
    return '$name запісвае гэта';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first і $second запісваюць гэта';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Яшчэ $count карыстальніка запісвае гэта',
      many: 'Яшчэ $count карыстальнікаў запісваюць гэта',
      few: 'Яшчэ $count карыстальнікі запісваюць гэта',
      one: 'Яшчэ $count карыстальнік запісвае гэта',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name таксама чакае гэтага';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first і $second таксама чакаюць гэтага';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count іншага карыстальніка таксама чакае гэтага',
      many: '$count іншых карыстальнікаў таксама чакаюць гэтага',
      few: '$count іншыя карыстальнікі таксама чакаюць гэтага',
      one: '$count іншы карыстальнік таксама чакае гэтага',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name таксама мае гэты запіс у «Маіх запісах». Скасаванне спыніць яго для ўсіх.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first і $second таксама маюць гэты запіс у «Маіх запісах». Скасаванне спыніць яго для ўсіх.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'У $count іншага карыстальніка гэта таксама ёсць у раздзеле «Мае запісы». Скасаванне спыніць запіс для ўсіх.',
      many:
          'У $count іншых карыстальнікаў гэта таксама ёсць у раздзеле «Мае запісы». Скасаванне спыніць запіс для ўсіх.',
      few:
          'У $count іншых карыстальнікаў гэта таксама ёсць у раздзеле «Мае запісы». Скасаванне спыніць запіс для ўсіх.',
      one:
          'У $count іншага карыстальніка гэта таксама ёсць у раздзеле «Мае запісы». Скасаванне спыніць запіс для ўсіх.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name таксама мае гэта ў спісе «Мае запісы». Выдаленне прыбярэ запіс для ўсіх.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first і $second таксама маюць гэта ў спісе «Мае запісы». Выдаленне прыбярэ запіс для ўсіх.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'У $count іншага карыстальніка гэта таксама ёсць у раздзеле «Мае запісы». Пры выдаленні запіс знікне ва ўсіх.',
      many:
          'У $count іншых карыстальнікаў гэта таксама ёсць у раздзеле «Мае запісы». Пры выдаленні запіс знікне ва ўсіх.',
      few:
          'У $count іншых карыстальнікаў гэта таксама ёсць у раздзеле «Мае запісы». Пры выдаленні запіс знікне ва ўсіх.',
      one:
          'У $count іншага карыстальніка гэта таксама ёсць у раздзеле «Мае запісы». Пры выдаленні запіс знікне ва ўсіх.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Трымайце';

  @override
  String get sharedCancelForEveryone => 'Скасаваць для ўсіх';

  @override
  String get sharedDeleteForEveryone => 'Выдаліць для ўсіх';

  @override
  String get sharedSeriesChange =>
      'Іншыя карыстальнікі таксама запісваюць гэты серыял. Змены будуць дзейнічаць для ўсіх.';

  @override
  String get sharedKeepAsIs => 'Пакінуць як ёсць';

  @override
  String get sharedChangeForEveryone => 'Змяніць для ўсіх';

  @override
  String get showOriginalTitle => 'Паказваць арыгінальную назву';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Паказваць арыгінальную назву на старонках з падрабязнасцямі, калі яна адрозніваецца ад лакалізаванай';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Паказваць арыгінальную назву для элементаў бібліятэкі, калі яна адрозніваецца ад лакалізаванай';

  @override
  String get originalTitleModeOff => 'Выкл.';

  @override
  String get originalTitleModeReplace => 'Паказваць арыгінальную назву';

  @override
  String get originalTitleModeSubtitle => 'Паказваць як падзагаловак';

  @override
  String get originalTitleModeParentheses => 'Паказваць у дужках';

  @override
  String get readerLayoutSingle => 'Адна старонка';

  @override
  String get readerLayoutTwoPage => 'Дзве старонкі';

  @override
  String get readerLayoutVertical => 'Вертыкальна';

  @override
  String get readerRightToLeft => 'Справа налева (манга)';

  @override
  String get readerLeftToRight => 'Злева направа';

  @override
  String get readerThumbnails => 'Мініяцюры';

  @override
  String get readerHighlight => 'Вылучыць';

  @override
  String get readerHighlightSaved => 'Вылучэнне захавана';

  @override
  String get readerTextSelected => 'Тэкст вылучаны';

  @override
  String get readerSearchInDocument => 'Пошук у дакуменце';

  @override
  String get readerContents => 'Змесціва';

  @override
  String get readerHighlights => 'Вылучэнні';

  @override
  String get readerNoHighlights => 'Вылучэнняў пакуль няма';

  @override
  String get readerSettings => 'Налады чытання';

  @override
  String get readerThemeOriginal => 'Арыгінал';

  @override
  String get readerThemePaper => 'Папера';

  @override
  String get readerThemeQuiet => 'Прыглушаны';

  @override
  String get readerThemeCalm => 'Спакойны';

  @override
  String get readerThemeNight => 'Ноч';

  @override
  String get readerFontSystem => 'Сістэмны';

  @override
  String get readerFontSerif => 'З засечкамі';

  @override
  String get readerFontSans => 'Без засечак';

  @override
  String get readerFontMono => 'Мона';

  @override
  String get readerJustify => 'Па шырыні';

  @override
  String get readerBold => 'Паўтлусты';

  @override
  String get readerScroll => 'Пракрутка';

  @override
  String get readerInvertColors => 'Інвертаваць колеры';

  @override
  String get readerMarkRead => 'Пазначыць як прачытанае';

  @override
  String get readerReload => 'Перазагрузіць';

  @override
  String get readerFontBook => 'Кніга';

  @override
  String get readerLinkFailed => 'Не атрымалася адкрыць гэтую спасылку';

  @override
  String get readerFitPage => 'Па памеры старонкі';

  @override
  String get readerFitWidth => 'Па шырыні';

  @override
  String get readerFitHeight => 'Па вышыні';

  @override
  String get readerZoom => 'Маштаб';

  @override
  String get readerReadNextIssue => 'Чытаць наступны выпуск';

  @override
  String get readerPdfWrongPassword => 'Пароль не падыходзіць да гэтага PDF';

  @override
  String get shufflePickBadge => 'ДАПАМАЖЫЦЕ ВЫБРАЦЬ';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Пытанне $current з $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current з $total';
  }

  @override
  String get shufflePickYourAnswers => 'ВАШЫ АДКАЗЫ';

  @override
  String get shufflePickChange => 'Змяніць';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'ПЫТАННЕ $number';
  }

  @override
  String get shufflePickTypeTitle => 'Фільм ці серыял?';

  @override
  String get shufflePickTypeSub => 'Выберыце адно або пакіньце любы варыянт.';

  @override
  String get shufflePickMovie => 'Фільм';

  @override
  String get shufflePickShow => 'Серыял';

  @override
  String get shufflePickEither => 'Усё адно';

  @override
  String get shufflePickAnythingGoes => 'Падыдзе што заўгодна';

  @override
  String get shufflePickMovieOrShow => 'Фільм ці серыял';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString фільма',
      many: '$countString фільмаў',
      few: '$countString фільмы',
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
      other: '$countString серыяла',
      many: '$countString серыялаў',
      few: '$countString серыялы',
      one: '$countString серыял',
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
      other: '$countString назвы',
      many: '$countString назваў',
      few: '$countString назвы',
      one: '$countString назва',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Якая бібліятэка?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Паказаны толькі бібліятэкі з фільмамі.';

  @override
  String get shufflePickLibrarySubShows =>
      'Паказаны толькі бібліятэкі з серыяламі.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Паказаны толькі бібліятэкі з фільмамі або серыяламі.';

  @override
  String get shufflePickAllLibraries => 'Усе бібліятэкі';

  @override
  String get shufflePickGenreTitle => 'Ёсць пажаданні па жанры?';

  @override
  String get shufflePickGenreSub => 'Выберыце адзін або пакіньце любы.';

  @override
  String get shufflePickAnyGenre => 'Любы жанр';

  @override
  String get shufflePickTimeTitle => 'Колькі ў вас часу?';

  @override
  String get shufflePickTimeSub =>
      'Мы падбяром толькі фільмы, якія падыдуць па часе.';

  @override
  String get shufflePickTimeShort => 'Менш за 90 хвілін';

  @override
  String get shufflePickTimeShortHint => 'Нешта хуткае';

  @override
  String get shufflePickTimeNormal => 'Каля 2 гадзін';

  @override
  String get shufflePickTimeNormalHint => 'Звычайны кінавечар';

  @override
  String get shufflePickTimeLong => 'Эпічнае кіно';

  @override
  String get shufflePickTimeLongHint => 'Можна і доўгі';

  @override
  String get shufflePickDoesntMatter => 'Не мае значэння';

  @override
  String get shufflePickAnyLength => 'Любая працягласць';

  @override
  String get shufflePickSeenTitle => 'Ужо глядзелі?';

  @override
  String get shufflePickSeenSub =>
      'Выберыце новае або вярніцеся да даўно любімага.';

  @override
  String get shufflePickSomethingNew => 'Нешта новае';

  @override
  String get shufflePickSomethingNewHint => 'Яшчэ не глядзелі';

  @override
  String get shufflePickRewatch => 'Паўторны прагляд';

  @override
  String get shufflePickRewatchHint => 'Даўно любімае';

  @override
  String get shufflePickSeenOrNot => 'Глядзелі ці не';

  @override
  String get shufflePickProgressTitle => 'Нешта новае ці працягнуць прагляд?';

  @override
  String get shufflePickProgressSub =>
      'Пачніце новы серыял або працягніце пачаты.';

  @override
  String get shufflePickStartNew => 'Пачаць нешта новае';

  @override
  String get shufflePickStartNewHint => 'Серыялы, якія вы яшчэ не пачалі';

  @override
  String get shufflePickKeepWatching => 'Працягнуць прагляд';

  @override
  String get shufflePickKeepWatchingHint => 'З таго месца, дзе спыніліся';

  @override
  String get shufflePickNewOrStarted => 'Новае ці пачатае';

  @override
  String get shufflePickSurprise => 'Здзівіце мяне';

  @override
  String get shufflePickPicked => 'ПАДАБРАНА ДЛЯ ВАС';

  @override
  String get shufflePickClosest => 'НАЙБЛІЖЭЙШАЕ СУПАДЗЕННЕ';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Нічога не падышло пад усе адказы, таму гэты варыянт ігнаруе вашы адказы: $answers.',
      many:
          'Нічога не падышло пад усе адказы, таму гэты варыянт ігнаруе вашы адказы: $answers.',
      few:
          'Нічога не падышло пад усе адказы, таму гэты варыянт ігнаруе вашы адказы: $answers.',
      one:
          'Нічога не падышло пад усе адказы, таму гэты варыянт ігнаруе вашы адказы: $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'прагляд';

  @override
  String get shufflePickRelaxProgress => 'новае ці пачатае';

  @override
  String get shufflePickRelaxTime => 'час';

  @override
  String get shufflePickRelaxGenre => 'жанр';

  @override
  String get shufflePickRelaxLibrary => 'бібліятэка';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first і $second';
  }

  @override
  String get shufflePickMoreInfo => 'Падрабязней';

  @override
  String get shufflePickNotThisOne => 'Не гэта';

  @override
  String get shufflePickShuffleAgain => 'Перамяшаць зноў';

  @override
  String get shufflePickStartOver => 'Пачаць спачатку';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Варыянт $current з $totalString супадзення',
      many: 'Варыянт $current з $totalString супадзенняў',
      few: 'Варыянт $current з $totalString супадзенняў',
      one: 'Варыянт $current з $totalString супадзення',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ТАКСАМА ПАДЫХОДЗІЦЬ';

  @override
  String get shufflePickInProgress => 'Пачата';

  @override
  String get shufflePickNothing => 'Няма з чаго выбраць';

  @override
  String get shufflePickLoadFailed =>
      'Не атрымалася загрузіць даныя з сервера.';

  @override
  String get subtitleSyncTitle => 'Сінхранізаваць з аўдыя';

  @override
  String get subtitleSyncAction => 'Сінхранізаваць';

  @override
  String get subtitleSyncReset => 'Скінуць таймінг';

  @override
  String get subtitleSyncOriginalTiming => 'Арыгінальны таймінг';

  @override
  String get subtitleSyncHint =>
      'Сервер аналізуе аўдыя і падганяе час субцітраў. Для доўгага відэа гэта можа заняць некалькі хвілін.';

  @override
  String get subtitleSyncQueued => 'Чаканне сервера';

  @override
  String get subtitleSyncAnalyzing => 'Праслухоўванне аўдыя';

  @override
  String get subtitleSyncMatching => 'Супастаўленне субцітраў';

  @override
  String get subtitleSyncAlreadySynced => 'Субцітры ўжо супадаюць з аўдыя.';

  @override
  String get subtitleSyncNoMatch =>
      'Гэтыя субцітры не супадаюць з аўдыя. Магчыма, яны ад іншага рэлізу.';

  @override
  String get subtitleSyncNoAudio =>
      'Сервер не можа прачытаць аўдыя ў гэтым відэа.';

  @override
  String get subtitleSyncUnavailable =>
      'Сервер зараз не можа сінхранізаваць субцітры. Паспрабуйце пазней.';

  @override
  String get subtitleSyncChanged =>
      'Падчас сінхранізацыі субцітры змяніліся. Паспрабуйце яшчэ раз.';

  @override
  String get subtitleSyncFailed => 'Не атрымалася сінхранізаваць субцітры.';

  @override
  String get subtitleSyncResetDone => 'Арыгінальны таймінг адноўлены.';

  @override
  String get subtitleSyncError =>
      'Не атрымалася падключыцца да сінхранізацыі субцітраў на серверы.';

  @override
  String get subtitleSyncForbidden =>
      'Для гэтага акаўнта сінхранізацыя субцітраў недаступная.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Сінхранізавана ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Сервер усё яшчэ выконвае сінхранізацыю. Новыя таймкоды з’явяцца пры наступнай загрузцы субцітраў.';

  @override
  String get favoriteMoviesRow => 'Абраныя фільмы';

  @override
  String get favoriteSeriesRow => 'Абраныя серыялы';

  @override
  String get favoriteEpisodesRow => 'Абраныя эпізоды';

  @override
  String get favoritePeopleRow => 'Абраныя персоны';

  @override
  String get favoriteArtistsRow => 'Абраныя выканаўцы';

  @override
  String get favoriteMusicVideosRow => 'Абраныя музычныя відэа';

  @override
  String get favoriteAlbumsRow => 'Абраныя альбомы';

  @override
  String get favoriteSongsRow => 'Абраныя песні';

  @override
  String get imdbListsTitle => 'Спісы IMDb';

  @override
  String get imdbListsSubtitle => 'Сартуйце радкі рэйтынгаў IMDb.';

  @override
  String get tmdbListsTitle => 'Спісы TMDB';

  @override
  String get tmdbListsSubtitle => 'Сартуйце радкі рэйтынгаў TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Каб карыстацца гэтай функцыяй, у наладах Moonbase трэба задаць ключ TMDB API.';

  @override
  String get seerrRowsTitle => 'Радкі Seerr';

  @override
  String get seerrRowsSubtitle => 'Наладзьце радкі агляду Seerr.';

  @override
  String get customRowsTitle => 'Уласныя радкі';

  @override
  String get customRowsSubtitle =>
      'ДЛЯ ДАСВЕДЧАНЫХ: Наладзьце ўласныя радкі з розных крыніц для галоўнай старонкі.';

  @override
  String get mediaTypeBadgesTitle => 'Значкі тыпу медыя';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Паказваць пазнакі «ФІЛЬМ» / «СЕРЫЯЛ» на картках знешніх радкоў галоўнай старонкі';

  @override
  String get refreshCustomRowsTitle => 'Абнавіць уласныя радкі';

  @override
  String get refreshCustomRowsSubtitle =>
      'Прымусовае поўнае абнаўленне кэшаў уласных радкоў.';

  @override
  String get refreshCustomRowsProgressTitle => 'Абнаўленне ўласных радкоў';

  @override
  String get refreshCustomRowsProgressBody =>
      'Абнаўляем вашы ўласныя радкі і іх кэшы...';

  @override
  String get refreshCustomRowsDone => 'Вашы ўласныя радкі абноўлены.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Не атрымалася абнавіць уласныя радкі: $detail';
  }

  @override
  String get rewatchRowTitle => 'Паўторны прагляд';

  @override
  String get displayRewatchRow => 'Паказваць радок паўторнага прагляду';

  @override
  String get displayRewatchRowSubtitle =>
      'Паказваць рад «Паўторны прагляд» у раздзелах галоўнай старонкі.';

  @override
  String get rewatchSortDescription =>
      'Выберыце спосаб сартавання для завершаных элементаў';

  @override
  String get rewatchSortRecentlyWatched => 'Нядаўна прагледжаныя';

  @override
  String get rewatchSortRandom => 'Выпадковае';

  @override
  String get rewatchIncludeMovies => 'Уключаць фільмы';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Паказваць прагледжаныя фільмы ў радзе «Паўторны прагляд»';

  @override
  String get rewatchIncludeShows => 'Уключаць серыялы';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Паказваць прагледжаныя серыялы ў радзе «Паўторны прагляд»';

  @override
  String get rewatchIncludeCollections => 'Уключаць калекцыі';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Паказваць прагледжаныя калекцыі ў радзе «Паўторны прагляд»';

  @override
  String get homeRowKindCollections => 'Радок калекцый';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Радок калекцый з $server';
  }

  @override
  String get homeRowKindGenres => 'Радок жанраў';

  @override
  String get homeRowKindPlaylists => 'Радок плэйлістоў';

  @override
  String get homeRowKindAudio => 'Аўдыярадок';

  @override
  String get stillWatchingPromptDescription =>
      'Прапаноўваць працягнуць прагляд пасля X эпізодаў запар.';

  @override
  String get audioRedetectTitle =>
      'Паўторна вызначыць і ўжыць рэкамендаваныя налады';

  @override
  String get audioRedetectSubtitle =>
      'Паўторна запусціць вызначэнне аўдыяпараметраў і скінуць налады да рэкамендаваных.';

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
