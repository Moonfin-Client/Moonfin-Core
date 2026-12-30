// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'فیلر';

  @override
  String get animeMarkerMixed => 'ترکیبی';

  @override
  String get animeMarkerAnimeCanon => 'کانن انیمه';

  @override
  String get animeMarkerMangaCanon => 'کانن مانگا';

  @override
  String get animeMarkerSubbed => 'زیرنویس‌شده';

  @override
  String get animeMarkerDubbed => 'دوبله‌شده';

  @override
  String get animeMarkerSubbedAndDubbed => 'زیرنویس‌شده/دوبله‌شده';

  @override
  String get animeMarkerSubbedShort => 'زیرنویس';

  @override
  String get animeMarkerDubbedShort => 'دوبله';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'زیرنویس/دوبله';

  @override
  String get animeMarkerPending => 'در انتظار';

  @override
  String get animeMarkerRecap => 'مرور';

  @override
  String get interfaceLanguage => 'زبان رابط کاربری';

  @override
  String get systemLanguageDefault => 'پیش‌فرض سیستم';

  @override
  String get signIn => 'وارد شوید';

  @override
  String get signingIn => 'در حال ورود...';

  @override
  String get empty => 'خالی';

  @override
  String connectingToServer(String serverName) {
    return 'در حال اتصال به $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'رمز عبور';

  @override
  String get username => 'نام کاربری';

  @override
  String get email => 'ایمیل';

  @override
  String get quickConnectInstruction =>
      'این کد را در داشبورد وب سرور خود وارد کنید:';

  @override
  String get quickConnectScanHint =>
      'یا این کد را با گوشی‌ای که به سرورتان وارد شده است اسکن کنید';

  @override
  String get quickConnectTapOrScanHint =>
      'برای تأیید در مرورگر ضربه بزنید، یا این کد را با دستگاه دیگری اسکن کنید';

  @override
  String get timesUpTitle => 'زمان به پایان رسید';

  @override
  String get timesUpMessage => 'این حساب در حال حاضر در دسترس نیست.';

  @override
  String timesUpMessageNamed(String name) {
    return 'حساب $name در حال حاضر در دسترس نیست.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'بازگشت تا $minutes دقیقه دیگر',
      one: 'بازگشت تا 1 دقیقه دیگر',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'امروز ساعت $time دوباره می‌توانید از آن استفاده کنید.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'فردا ساعت $time دوباره می‌توانید از آن استفاده کنید.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'از $day ساعت $time دوباره می‌توانید از آن استفاده کنید.';
  }

  @override
  String get waitingForAuthorization => 'در انتظار مجوز...';

  @override
  String get back => 'بازگشت';

  @override
  String get serverUnavailable => 'سرور در دسترس نیست';

  @override
  String get loginFailed => 'ورود ناموفق بود';

  @override
  String get loginForbidden =>
      'در حال حاضر امکان ورود با این حساب وجود ندارد. ممکن است خارج از ساعات مجاز، قفل یا غیرفعال باشد. بعداً دوباره تلاش کنید یا با مدیر تماس بگیرید.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect در دسترس نیست: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect در دسترس نیست ($status): $detail';
  }

  @override
  String get whosWatching => 'چه کسی تماشا می کند؟';

  @override
  String get signedInOnThisDevice => 'واردشده در این دستگاه';

  @override
  String get pinRequired => 'نیاز به PIN';

  @override
  String get passwordRequired => 'نیاز به رمز عبور';

  @override
  String continueAsUser(String name) {
    return 'ادامه به‌عنوان $name';
  }

  @override
  String switchToUser(String name) {
    return 'تغییر به $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'واردشده با حساب $user در $server';
  }

  @override
  String get accountActive => 'فعال';

  @override
  String get profilePictureChange => 'تغییر تصویر';

  @override
  String get profilePictureRemove => 'حذف تصویر';

  @override
  String get profilePictureEditHint => 'تغییر تصویر پروفایل';

  @override
  String profilePictureUnsupported(String server) {
    return 'از این تصویر نمی‌توان به‌عنوان تصویر پروفایل در $server استفاده کرد';
  }

  @override
  String get profilePictureFailed => 'به‌روزرسانی تصویر پروفایل انجام نشد';

  @override
  String get avatarPickerTitle => 'انتخاب آواتار';

  @override
  String get avatarPickerSubtitle =>
      'این تصویر به‌عنوان تصویر پروفایل شما روی این سرور تنظیم می‌شود.';

  @override
  String get avatarPickerPeople => 'مردم';

  @override
  String get avatarPickerAnimals => 'حیوانات';

  @override
  String get avatarPickerUse => 'استفاده از این آواتار';

  @override
  String get avatarPickerUpdated => 'تصویر پروفایل به‌روزرسانی شد';

  @override
  String get avatarPickerUploadPhoto => 'آپلود عکس';

  @override
  String get avatarPickerNow => 'در حال حاضر';

  @override
  String get avatarPickerNew => 'جدید';

  @override
  String get avatarPickerYourPicture => 'تصویر فعلی شما';

  @override
  String get avatarPickerKeepCurrent => 'نگه‌داشتن تصویر فعلی';

  @override
  String get addUser => 'افزودن کاربر';

  @override
  String get selectServer => 'سرور را انتخاب کنید';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin نسخه $version';
  }

  @override
  String get savedServers => 'سرورهای ذخیره شده';

  @override
  String get discoveredServers => 'سرورهای کشف شده';

  @override
  String get noneFound => 'هیچ کدام پیدا نشد';

  @override
  String get unableToConnectToServer => 'امکان اتصال به سرور وجود ندارد';

  @override
  String get addServer => 'افزودن سرور';

  @override
  String get embyConnect => 'Emby وصل شوید';

  @override
  String get removeServer => 'سرور را حذف کنید';

  @override
  String removeServerConfirmation(String serverName) {
    return '\"$serverName\" از سرورهای شما حذف شود؟';
  }

  @override
  String get cancel => 'لغو کنید';

  @override
  String get remove => 'حذف';

  @override
  String get connectToServer => 'به سرور متصل شوید';

  @override
  String get serverAddress => 'آدرس سرور';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'اتصال';

  @override
  String get secureStorageUnavailable => 'فضای ذخیره‌سازی امن در دسترس نیست';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin نمی‌تواند به کلید سیستم شما دسترسی پیدا کند. ورود به سیستم می‌تواند ادامه یابد، اما ذخیره رمز ایمن ممکن است تا زمانی که قفل کلید باز نشود، در دسترس نباشد.';

  @override
  String get ok => 'باشه';

  @override
  String get settingsAppearanceTheme => 'تم برنامه';

  @override
  String get detailScreenStyle => 'سبک صفحه جزئیات';

  @override
  String get detailScreenStyleSubtitle =>
      'کلاسیک همان چیدمان وسط‌چین اصلی Moonfin است. مدرن یک چیدمان سینمایی واکنش‌گراست.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'هنگام فعال بودن چیدمان $themeName برای موسیقی، کتاب‌ها و فهرست‌های پخش استفاده می‌شود';
  }

  @override
  String get detailScreenStyleMoonfin => 'کلاسیک';

  @override
  String get detailScreenStyleModern => 'مدرن';

  @override
  String get detailScreenStyleSpotlight => 'کانون';

  @override
  String get spotlightMoreActions => 'اقدام‌های بیشتر';

  @override
  String get spotlightCastCrewStudios => 'بازیگران، عوامل و استودیوها';

  @override
  String get spotlightChaptersExtras => 'بخش‌ها و محتوای ویژه';

  @override
  String get spotlightFileDetails => 'جزئیات فایل';

  @override
  String get spotlightSimilarRecommendations => 'مشابه و پیشنهادها';

  @override
  String get spotlightSeasonsEpisodes => 'فصل‌ها و قسمت‌ها';

  @override
  String get spotlightMoreEpisodes => 'قسمت‌های بیشتر';

  @override
  String get spotlightFilmography => 'فیلم‌شناسی';

  @override
  String get spotlightCollectionsCard => 'مجموعه ها';

  @override
  String get spotlightPlaylistOrder => 'ترتیب فهرست پخش';

  @override
  String get spotlightMoviesAndShows => 'فیلم‌ها و سریال‌ها';

  @override
  String get spotlightSimilarSeerr => 'مشابه (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'پیشنهادها (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نفر',
      one: '1 نفر',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نکته',
      one: '1 نکته',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count برچسب',
      one: '1 برچسب',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count استودیو',
      one: '1 استودیو',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بخش',
      one: '1 بخش',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محتوای ویژه',
      one: '1 محتوای ویژه',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فصل',
      one: '1 فصل',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قسمت',
      one: '1 قسمت',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فیلم',
      one: '1 فیلم',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سریال',
      one: '1 سریال',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطعه',
      one: '1 قطعه',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد',
      one: '1 مورد',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آلبوم',
      one: '1 آلبوم',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجموعه',
      one: '1 مجموعه',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنوان',
      one: '1 عنوان',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'مینیمال';

  @override
  String get detailScreenStyleStage => 'صحنه';

  @override
  String get detailScreenStylePremiere => 'اولین نمایش';

  @override
  String get detailScreenStyleQuickLook => 'نگاه سریع';

  @override
  String get detailScreenStyleFrost => 'شیشه مات';

  @override
  String get detailScreenStyleMarquee => 'سردر';

  @override
  String get quickLookOpenFullPage => 'باز کردن صفحه کامل';

  @override
  String get quickLookBackToClose => 'بازگشت برای بستن';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played از $total';
  }

  @override
  String get expandedTabs => 'برگه‌های گسترده';

  @override
  String get expandedTabsSubtitle =>
      'محتوای هر برگه هنگام مرور برگه‌ها به‌طور خودکار نمایش داده می‌شود. برای باز و بستن دستی هر برگه، این گزینه را خاموش کنید.';

  @override
  String get showTechnicalDetails => 'نمایش جزئیات فنی؟';

  @override
  String get showTechnicalDetailsSubtitle =>
      'نمایش کدک، وضوح و اطلاعات جریان در خلاصه بنر';

  @override
  String get detailShowFullDate => 'نمایش تاریخ کامل';

  @override
  String get detailShowFullDateSubtitle =>
      'نمایش تاریخ کامل انتشار یا پخش به‌جای صرفاً سال در صفحات جزئیات';

  @override
  String get recommendationSystem => 'سیستم پیشنهاد';

  @override
  String get recommendationSystemSubtitle =>
      'از الگوریتم کتابخانه محلی Moonfin Recommends یا سنجه‌های شباهت آنلاین TMDb استفاده کنید. توجه: پیشنهادهای آنلاین به یکپارچه‌سازی Seerr نیاز دارند.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'پیشنهادهای سرور';

  @override
  String get recommendationSystemTmdb => 'شباهت TMDb';

  @override
  String get recommendationSystemHybrid => 'ترکیبی';

  @override
  String get recommendationsApplyParentalRatingCap => 'اعمال سقف رده‌بندی سنی؟';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'محدود کردن پیشنهادهای Moonfin Recommends بر اساس رده‌بندی سنی رسانه هدف';

  @override
  String get interfaceStyle => 'سبک رابط کاربری';

  @override
  String get interfaceStyleSubtitle =>
      'خودکار با دستگاه شما هماهنگ می‌شود. برای اعمال اجباری یک ظاهر، Apple یا Material را انتخاب کنید.';

  @override
  String get appIcon => 'آیکون برنامه';

  @override
  String get appIconClassic => 'کلاسیک';

  @override
  String get appIconDeepSea => 'دریای عمیق';

  @override
  String get appIconPearl => 'مروارید';

  @override
  String get appIconAurora => 'شفق قطبی';

  @override
  String get appIconDusk => 'گرگ‌ومیش';

  @override
  String get appIconEmber => 'اخگر';

  @override
  String get appIconLagoon => 'تالاب';

  @override
  String get appIconGilded => 'زرین';

  @override
  String get appIconNeon => 'نئون';

  @override
  String get appIconGraphite => 'گرافیت';

  @override
  String get appIconBlossom => 'شکوفه';

  @override
  String get appIconStarlight => 'نور ستاره';

  @override
  String get appIconAndroidCloses =>
      'Moonfin برای تغییر آیکون خود بسته می‌شود. آن را دوباره از طریق آیکون جدید باز کنید.';

  @override
  String get interfaceStyleAutomatic => 'خودکار';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'چیدمان رابط کاربری';

  @override
  String get interfaceLayoutSubtitle =>
      'اگر نوع این دستگاه اشتباه تشخیص داده شد، چیدمان شناسایی‌شده را تغییر دهید. برای اعمال تغییرات، Moonfin را مجدداً راه‌اندازی کنید.';

  @override
  String get interfaceLayoutAutomatic => 'خودکار';

  @override
  String get interfaceLayoutTv => 'تلویزیون';

  @override
  String get interfaceLayoutDesktop => 'دسکتاپ';

  @override
  String get interfaceLayoutPhone => 'گوشی';

  @override
  String get glassQuality => 'کیفیت شیشه';

  @override
  String get oledMode => 'حالت OLED';

  @override
  String get oledModeSubtitle =>
      'رنگ مشکی را عمیق‌تر و تصاویر را غنی‌تر می‌کند. مناسب‌ترین گزینه برای نمایشگرهای OLED.';

  @override
  String get oledModeSubtle => 'ملایم';

  @override
  String get oledModeVivid => 'زنده';

  @override
  String get glassQualitySubtitle =>
      'خودکار بهترین جلوه شیشه‌ای را برای این دستگاه انتخاب می‌کند. کامل محوشدگی واقعی را اعمال می‌کند؛ کاهش‌یافته از شیشه‌ای سبک استفاده می‌کند که در مصرف GPU صرفه‌جویی می‌کند.';

  @override
  String get glassQualityAuto => 'خودکار';

  @override
  String get glassQualityFull => 'کامل';

  @override
  String get glassQualityReduced => 'کاهش‌یافته';

  @override
  String get performanceMode => 'کارایی';

  @override
  String get performanceModeSubtitle =>
      'حالت خودکار توان این دستگاه را می‌سنجد و روی دستگاه‌هایی با حافظه کم، مصرف را محدود می‌کند؛ یعنی تصاویر کمتری در حافظه نگه می‌دارد و تریلرها را به‌صورت تصویر ثابت نمایش می‌دهد. اثر کامل آن در اجرای بعدی اعمال می‌شود.';

  @override
  String get performanceModeAuto => 'خودکار';

  @override
  String get performanceModeStandard => 'استاندارد';

  @override
  String get performanceModeReduced => 'کاهش‌یافته';

  @override
  String get rendererMode => 'موتور رندر';

  @override
  String get rendererModeSubtitle =>
      'حالت خودکار از Impeller روی دستگاه‌هایی که گرافیکشان آن را روان اجرا می‌کند و در سایر موارد از Skia استفاده می‌کند. اگر انیمیشن‌ها یا ویدیو درست نمایش داده نمی‌شوند، Skia را انتخاب کنید. در اجرای بعدی اعمال می‌شود.';

  @override
  String get rendererModeAuto => 'خودکار';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'به‌دلیل قرار داشتن عملکرد این دستگاه روی حالت کاهش‌یافته، خاموش است';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'جابه‌جایی بین Moonfin و Neon Pulse بدون راه‌اندازی مجدد برنامه';

  @override
  String get customThemeTitle => 'تم سفارشی';

  @override
  String get customThemeSubtitle =>
      'تم‌های سفارشی عناصر بصری را در سراسر Moonfin تغییر می‌دهند. یکی از این گزینه‌ها را متناسب با سلیقه خود انتخاب کنید.';

  @override
  String get keyboardStyle => 'سبک صفحه‌کلید';

  @override
  String get keyboardStyleDescription =>
      'گزینه «بومی» از صفحه‌کلید خود تلویزیون استفاده می‌کند. «کلاسیک» صفحه‌کلید اصلی Moonfin است. «شیشه‌ای» پنلی مات با کلیدهای بزرگ‌تر است. «متصل به پایین» پایین صفحه را پر می‌کند و متن تایپ‌شده را بالای کلیدها نمایش می‌دهد.';

  @override
  String get keyboardStyleNative => 'بومی';

  @override
  String get keyboardStyleClassic => 'کلاسیک';

  @override
  String get keyboardStyleGlass => 'شیشه';

  @override
  String get keyboardStyleDocked => 'ثابت در پایین';

  @override
  String get keyboardSpace => 'فاصله';

  @override
  String get keyboardHoldForAccents => 'برای حروف آکسان‌دار نگه دارید';

  @override
  String get keyboardClose => 'بستن';

  @override
  String get controller => 'کنترلر';

  @override
  String get gamepadNavigation => 'پیمایش با کنترلر';

  @override
  String get gamepadNavigationDescription =>
      'امکان جابه‌جایی فوکوس و انتخاب موارد با کنترلر متصل را فراهم می‌کند';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'ظاهر Moonfin کنونی که همه شما عاشق آن شده اید';

  @override
  String get themeNeonPulse => 'نئون پالس';

  @override
  String get themeNeonPulseSubtitle =>
      'استایل سینت ویو با درخشش سرخابی، متن فیروزه‌ای و کنتراست کروم قوی‌تر';

  @override
  String get themeGlass => 'شیشه';

  @override
  String get themeGlassSubtitle =>
      'استایل شیشه مایع با پس‌زمینه گرادیانی متحرک، سطوح مات و رنگ تأکیدی آبی Apple';

  @override
  String get theme8BitHero => 'قهرمان 8-بیتی';

  @override
  String get theme8BitHeroSubtitle =>
      'استایل پیکسل‌آرت رترو با پالت درشت، حاشیه‌های بلوکی، سایه‌های تیز و فونت پیکسلی';

  @override
  String get embyConnectSignInSubtitle => 'با اکانت Connect Emby خود وارد شوید';

  @override
  String get emailOrUsername => 'ایمیل یا نام کاربری';

  @override
  String get selectAServer => 'یک سرور را انتخاب کنید';

  @override
  String get tryAgain => 'دوباره امتحان کنید';

  @override
  String get noLinkedServers =>
      'هیچ سروری به این حساب Emby پیوند داده نشده است';

  @override
  String get invalidEmbyConnectCredentials => 'نامعتبر Emby اعتبارنامه اتصال';

  @override
  String get invalidEmbyConnectLogin =>
      'نام کاربری یا رمز عبور Emby نامعتبر است';

  @override
  String get embyConnectExchangeNotSupported =>
      'سرور Emby تبادل تبادل را پشتیبانی نمی‌کند';

  @override
  String get embyConnectNetworkError =>
      'خطای شبکه هنگام تماس با Emby اتصال یا سرور انتخابی';

  @override
  String get signInWithPlex => 'ورود با Plex';

  @override
  String get plexLinkInstructions =>
      'در هر دستگاهی به plex.tv/link بروید و این کد را وارد کنید';

  @override
  String get plexOpenLink => 'باز کردن plex.tv/link';

  @override
  String get plexWaitingForApproval => 'در انتظار تأیید کد توسط شما...';

  @override
  String get plexSignInWithPassword => 'ورود با رمز عبور';

  @override
  String get plexVerificationCode => 'کد تأیید';

  @override
  String get plexNoServers => 'هیچ سرور Plex در این حساب یافت نشد';

  @override
  String get loadingLinkedServers => 'در حال بارگیری سرورهای مرتبط...';

  @override
  String get connectingToServerEllipsis => 'در حال اتصال به سرور...';

  @override
  String get noReachableAddress => 'آدرس قابل دسترسی ارائه نشده است';

  @override
  String get invalidServerExchangeResponse =>
      'پاسخ نامعتبر از نقطه پایانی تبادل سرور';

  @override
  String unableToConnectTo(String target) {
    return 'اتصال به $target ممکن نیست';
  }

  @override
  String get exitApp => 'از Moonfin خارج شوید؟';

  @override
  String get exitAppConfirmation => 'آیا مطمئن هستید که می خواهید خارج شوید؟';

  @override
  String get exit => 'خارج شوید';

  @override
  String get gameMenu => 'منو';

  @override
  String get gamePaused => 'متوقف شده';

  @override
  String get gameSaveState => 'ذخیره وضعیت';

  @override
  String get games => 'بازی‌ها';

  @override
  String get gameLoadState => 'بارگذاری وضعیت';

  @override
  String get gameFastForward => 'جلو بردن سریع';

  @override
  String get gameOrientation => 'جهت صفحه بازی';

  @override
  String get gameOrientationSubtitle => 'جهت صفحه هنگام بازی';

  @override
  String get landscape => 'افقی';

  @override
  String get portrait => 'عمودی';

  @override
  String get gameEmulatorSettings => 'تنظیمات شبیه‌ساز';

  @override
  String get gameNoCoreOptions => 'این هسته گزینه قابل تنظیمی ندارد.';

  @override
  String get gameHoldToOpenMenu => 'برای باز کردن منو نگه دارید';

  @override
  String get gameKeepPlaying => 'ادامه بازی';

  @override
  String get gameSaveAndExit => 'ذخیره و خروج';

  @override
  String get gameExitGame => 'خروج از بازی';

  @override
  String get gameSavingBeforeExit => 'در حال ذخیره…';

  @override
  String get gameSaveFailedStillPlaying =>
      'وضعیت بازی ذخیره نشد. بازی ادامه دارد.';

  @override
  String get gamePlaybackUnsupported =>
      'اجرای بازی هنوز روی این دستگاه پشتیبانی نمی‌شود.';

  @override
  String get noHomeRowsLoaded => 'هیچ ردیف خانه بارگیری نشد';

  @override
  String get noHomeRowsHint =>
      'سعی کنید بخش‌های فعال خانه را به‌روزرسانی یا کاهش دهید.';

  @override
  String get retryHomeRows => 'سطرهای صفحه اصلی را دوباره امتحان کنید';

  @override
  String get guide => 'راهنما';

  @override
  String get recordings => 'ضبط‌ها';

  @override
  String get schedule => 'برنامه ریزی کنید';

  @override
  String get series => 'سریال‌ها';

  @override
  String get noItemsFound => 'هیچ موردی یافت نشد';

  @override
  String get home => 'صفحه اصلی';

  @override
  String get browseAll => 'مرور همه';

  @override
  String get genres => 'ژانرها';

  @override
  String get collectionPlaceholder => 'موارد مجموعه در اینجا ظاهر می شوند';

  @override
  String get browseByLetter => 'مرور بر اساس نامه';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'مرور بر اساس حروف الفبا در اینجا ظاهر می شود';

  @override
  String get suggestions => 'پیشنهادات';

  @override
  String get suggestionsPlaceholder => 'موارد پیشنهادی در اینجا ظاهر می شوند';

  @override
  String get failedToLoadLibraries => 'کتابخانه ها بارگیری نشد';

  @override
  String get noLibrariesFound => 'هیچ کتابخانه ای یافت نشد';

  @override
  String get library => 'کتابخانه';

  @override
  String get displaySettings => 'تنظیمات نمایش';

  @override
  String get allGenres => 'همه ژانرها';

  @override
  String get noGenresFound => 'هیچ ژانری پیدا نشد';

  @override
  String failedToLoadFolderError(String error) {
    return 'پوشه بارگیری نشد: $error';
  }

  @override
  String get thisFolderIsEmpty => 'این پوشه خالی است';

  @override
  String itemCountLabel(int count) {
    return '$count موارد';
  }

  @override
  String get failedToLoadFavorites => 'موارد دلخواه بارگیری نشد';

  @override
  String get retry => 'دوباره امتحان کنید';

  @override
  String get noFavoritesYet => 'هنوز موارد دلخواه وجود ندارد';

  @override
  String get favorites => 'موارد دلخواه';

  @override
  String totalCountItems(int count) {
    return '$count موارد';
  }

  @override
  String get continuing => 'ادامه دارد';

  @override
  String get ended => 'پایان یافت';

  @override
  String get seriesStatusUnreleased => 'منتشرنشده';

  @override
  String get sortAndFilter => 'مرتب سازی و فیلتر کردن';

  @override
  String get type => 'تایپ کنید';

  @override
  String get sortBy => 'مرتب سازی بر اساس';

  @override
  String get display => 'نمایش';

  @override
  String get imageType => 'نوع تصویر';

  @override
  String get posterSize => 'اندازه پوستر';

  @override
  String get small => 'کوچک';

  @override
  String get medium => 'متوسط';

  @override
  String get large => 'بزرگ';

  @override
  String get extraLarge => 'فوق العاده بزرگ';

  @override
  String get uiScaleGrandparents => 'سالمندان';

  @override
  String get uiScaleGreatGrandparents => 'جد بزرگ';

  @override
  String get scrollDirection => 'جهت پیمایش';

  @override
  String get scrollDirectionVertical => 'عمودی';

  @override
  String get scrollDirectionHorizontal => 'افقی';

  @override
  String libraryGenresTitle(String name) {
    return '$name - ​​ژانرها';
  }

  @override
  String get views => 'بازدیدها';

  @override
  String get albums => 'آلبوم ها';

  @override
  String get albumArtists => 'هنرمندان آلبوم';

  @override
  String get artists => 'هنرمندان';

  @override
  String get bookmarks => 'نشانک ها';

  @override
  String get noSavedBookmarks =>
      'هنوز هیچ نشانک ذخیره ای برای این عنوان وجود ندارد.';

  @override
  String get openBook => 'کتاب را باز کنید';

  @override
  String get chapter => 'فصل';

  @override
  String get page => 'صفحه';

  @override
  String get bookmark => 'نشانک';

  @override
  String get justNow => 'همین الان';

  @override
  String minutesAgo(int count) {
    return '$count دقیقه پیش';
  }

  @override
  String hoursAgo(int count) {
    return '$count ساعت قبل';
  }

  @override
  String daysAgo(int count) {
    return '$count روز قبل';
  }

  @override
  String get discoverySubjects => 'موضوعات کشفی';

  @override
  String get apply => 'اعمال';

  @override
  String get openLink => 'پیوند را باز کنید';

  @override
  String get scanWithYourPhone => 'با گوشی خود اسکن کنید';

  @override
  String get audiobookGenres => 'ژانرهای کتاب صوتی';

  @override
  String get scrollLeft => 'به سمت چپ حرکت کنید';

  @override
  String get scrollRight => 'به سمت راست پیمایش کنید';

  @override
  String get scrollToTop => 'بازگشت به بالا';

  @override
  String get couldNotLoadGenre => 'در حال حاضر این ژانر بارگیری نشد.';

  @override
  String get continueReading => 'به خواندن ادامه دهید';

  @override
  String get savedHighlights => 'نکات برجسته ذخیره شده';

  @override
  String get continueListening => 'به گوش دادن ادامه دهید';

  @override
  String get listen => 'گوش کن';

  @override
  String get resume => 'ادامه';

  @override
  String get failedToLoadLibrary => 'کتابخانه بارگیری نشد';

  @override
  String get popularNow => 'محبوب در حال حاضر';

  @override
  String get savedForLater => 'ذخیره شده برای بعد';

  @override
  String get topListens => 'برترین ها';

  @override
  String get unreadDiscoveries => 'اکتشافات خوانده نشده';

  @override
  String get pickUpAgain => 'دوباره انتخاب کنید';

  @override
  String get bookHighlightsDescription =>
      'کتاب‌های شما با نکات برجسته، موارد دلخواه یا پیشرفت خواندن.';

  @override
  String get handPickedFromLibrary => 'دستچین شده از کتابخانه شما.';

  @override
  String get handPickedFromListeningQueue =>
      'به صورت دستی از صف شنیداری شما انتخاب شده است.';

  @override
  String get booksWithHighlights =>
      'کتاب هایی با نکات برجسته، موارد دلخواه یا پیشرفت خواندن.';

  @override
  String get jumpBackNarration => 'بدون شکار مکان خود به روایت برگردید.';

  @override
  String get unreadBooksReady =>
      'کتاب های خوانده نشده آماده برای ساعت آرام بعدی.';

  @override
  String get quickAccessFavorites =>
      'دسترسی سریع به کتاب‌هایی که مدام به آنها سر می‌زنید.';

  @override
  String get searchAudiobooks => 'جستجوی کتاب های صوتی';

  @override
  String get searchYourLibrary => 'کتابخانه خود را جستجو کنید';

  @override
  String get pickUpStory => 'داستان را از جایی که متوقف کردید ادامه دهید';

  @override
  String get savedPlacesChapters => 'مکان های ذخیره شده و فصل های ناتمام شما';

  @override
  String authorsCount(int count) {
    return '$count نویسندگان';
  }

  @override
  String genresCount(int count) {
    return 'ژانرهای $count';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% تکمیل شد';
  }

  @override
  String get readyWhenYouAre => 'آماده وقتی که هستید';

  @override
  String get details => 'جزئیات';

  @override
  String get listeningRoom => 'اتاق گوش دادن';

  @override
  String get bookmarksAndProgress => 'نشانک‌ها و پیشرفت';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'عناوین $count برای خواندن در ابتدا مرتب شده اند.';
  }

  @override
  String get titles => 'عناوین';

  @override
  String get allTitles => 'همه عناوین';

  @override
  String get authors => 'نویسندگان';

  @override
  String get browseByAuthor => 'مرور بر اساس نویسنده';

  @override
  String get browseByGenre => 'مرور بر اساس ژانر';

  @override
  String get discover => 'کشف کنید';

  @override
  String get noBookmarkedItems => 'هنوز هیچ مورد نشانک گذاری شده ای وجود ندارد';

  @override
  String get nothingMatchesSection =>
      'هنوز چیزی با این بخش مطابقت ندارد. برگه دیگری را امتحان کنید یا پس از پایان همگام سازی کتابخانه برگردید.';

  @override
  String get audiobooks => 'کتاب های صوتی';

  @override
  String noLabelFound(String label) {
    return '$label یافت نشد';
  }

  @override
  String get folder => 'پوشه';

  @override
  String get filters => 'فیلترها';

  @override
  String get readingStatus => 'وضعیت خواندن';

  @override
  String get playedStatus => 'وضعیت پخش شده';

  @override
  String get readStatus => 'بخوانید';

  @override
  String get watched => 'تماشا شده';

  @override
  String get unread => 'خوانده نشده';

  @override
  String get unwatched => 'تماشا نشده';

  @override
  String get seriesStatus => 'وضعیت سریال';

  @override
  String get allLibraries => 'همه کتابخانه ها';

  @override
  String get books => 'کتاب ها';

  @override
  String get latestBooks => 'جدیدترین کتاب‌ها';

  @override
  String get latestAudiobooks => 'جدیدترین کتاب‌های صوتی';

  @override
  String get latestComics => 'جدیدترین کمیک‌ها';

  @override
  String get comics => 'کمیک‌ها';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کتاب',
      one: '1 کتاب',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'کتاب';

  @override
  String get bookFormatAudiobook => 'کتاب صوتی';

  @override
  String get bookFormatComic => 'کمیک';

  @override
  String get noBooksFound => 'هیچ کتابی برای این نویسنده یافت نشد.';

  @override
  String get noBooksFoundDescription =>
      'این کتابخانه هنوز هیچ کتاب، کتاب صوتی یا کمیکی ندارد.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% خوانده شده';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time باقی‌مانده';
  }

  @override
  String get bookHeroRead => 'خواندن';

  @override
  String get bookHeroListen => 'شنیدن';

  @override
  String get author => 'نویسنده';

  @override
  String get unknownAuthor => 'نویسنده ناشناس';

  @override
  String get uncategorized => 'دسته بندی نشده';

  @override
  String get overview => 'نمای کلی';

  @override
  String get noLibrivoxDescription =>
      'هنوز هیچ توضیحی توسط LibriVox برای این عنوان ارائه نشده است.';

  @override
  String get readers => 'خوانندگان';

  @override
  String get openLinks => 'پیوندها را باز کنید';

  @override
  String get librivoxPage => 'صفحه LibriVox';

  @override
  String get internetArchive => 'آرشیو اینترنت';

  @override
  String get rssFeed => 'فید RSS';

  @override
  String get downloadZip => 'زیپ را دانلود کنید';

  @override
  String sectionCountLabel(int count) {
    return 'بخش‌های $count';
  }

  @override
  String firstPublished(int year) {
    return 'اولین بار منتشر شد $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'هنوز نمای کلی از Open Library برای این عنوان موجود نیست.';

  @override
  String get subjects => 'موضوعات';

  @override
  String get all => 'همه';

  @override
  String booksCount(int count) {
    return '$count کتاب';
  }

  @override
  String get couldNotLoadSubject =>
      'در حال حاضر نمی توان این موضوع را بارگیری کرد.';

  @override
  String get audiobookDetails => 'جزئیات کتاب صوتی';

  @override
  String authorsCountTitle(int count) {
    return '$count نویسندگان';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کتاب صوتی',
      one: '1 کتاب صوتی',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'فهرست آهنگ';

  @override
  String get itemListPlaceholder => 'لیست موارد در اینجا ظاهر می شود';

  @override
  String get failedToLoad => 'بارگیری نشد';

  @override
  String get delete => 'حذف';

  @override
  String get save => 'ذخیره';

  @override
  String get moreLikeThis => 'بیشتر شبیه این';

  @override
  String get castAndCrew => 'بازیگران و خدمه';

  @override
  String get collection => 'مجموعه';

  @override
  String get episodes => 'اپیزودها';

  @override
  String get nextUp => 'بعدی بالا';

  @override
  String get seasons => 'فصل‌ها';

  @override
  String get chapters => 'فصل ها';

  @override
  String get features => 'ویژگی ها';

  @override
  String get movies => 'فیلم ها';

  @override
  String get musicVideos => 'موزیک ویدیوها';

  @override
  String get other => 'دیگر';

  @override
  String get discography => 'دیسکوگرافی';

  @override
  String get similarArtists => 'هنرمندان مشابه';

  @override
  String get tableOfContents => 'فهرست مطالب';

  @override
  String get tracklist => 'فهرست آهنگ';

  @override
  String discNumber(int number) {
    return 'دیسک $number';
  }

  @override
  String get biography => 'بیوگرافی';

  @override
  String get authorDetails => 'مشخصات نویسنده';

  @override
  String get noOverviewAvailable =>
      'هنوز نمای کلی برای این عنوان در دسترس نیست.';

  @override
  String get noBiographyAvailable => 'بیوگرافی برای این نویسنده موجود نیست.';

  @override
  String get unableToLoadAuthorDetails =>
      'بارگیری جزئیات نویسنده در حال حاضر ممکن نیست.';

  @override
  String published(int year) {
    return 'منتشر شده $year';
  }

  @override
  String get publicationDateUnknown => 'تاریخ انتشار نامعلوم';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فصل',
      one: '1 فصل',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'پایان در $time';
  }

  @override
  String get items => 'موارد';

  @override
  String get extras => 'موارد اضافی';

  @override
  String get additionalParts => 'بخش‌های اضافی';

  @override
  String get behindTheScenes => 'پشت صحنه';

  @override
  String get deletedScenes => 'صحنه‌های حذف‌شده';

  @override
  String get featurettes => 'ویژه‌برنامه‌ها';

  @override
  String get interviews => 'مصاحبه‌ها';

  @override
  String get scenes => 'صحنه‌ها';

  @override
  String get shorts => 'فیلم‌های کوتاه';

  @override
  String get trailers => 'تریلرها';

  @override
  String timeRemaining(String time) {
    return '$time باقی‌مانده';
  }

  @override
  String endsIn(String time) {
    return '$time تا پایان';
  }

  @override
  String get view => 'مشاهده کنید';

  @override
  String get resumeReading => 'ادامه خواندن';

  @override
  String get read => 'بخوانید';

  @override
  String resumeFrom(String position) {
    return 'رزومه از $position';
  }

  @override
  String get play => 'پخش';

  @override
  String get startOver => 'شروع دوباره';

  @override
  String get restart => 'راه اندازی مجدد';

  @override
  String get readOffline => 'آفلاین بخوانید';

  @override
  String get playOffline => 'بازی آفلاین';

  @override
  String get audio => 'صوتی';

  @override
  String get subtitles => 'زیرنویس';

  @override
  String get version => 'نسخه';

  @override
  String get cast => 'ارسال به دستگاه';

  @override
  String get castMembers => 'ارسال به دستگاه';

  @override
  String get trailer => 'تریلر';

  @override
  String get finished => 'تمام شد';

  @override
  String get favorited => 'مورد علاقه';

  @override
  String get favorite => 'مورد علاقه';

  @override
  String get playlist => 'لیست پخش';

  @override
  String get downloaded => 'دانلود شد';

  @override
  String get finalizingDownload => 'در حال نهایی‌سازی…';

  @override
  String get queuedDownload => 'در صف';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد دیگر در صف',
      one: '1 مورد دیگر در صف',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'دانلود همه';

  @override
  String get download => 'دانلود کنید';

  @override
  String get deleteDownloaded => 'حذف دانلود شده';

  @override
  String get goToSeries => 'به سریال بروید';

  @override
  String get goToAlbum => 'به آلبوم بروید';

  @override
  String get goToArtist => 'به هنرمند بروید';

  @override
  String get goToAlbumOrArtist => 'رفتن به آلبوم یا هنرمند';

  @override
  String get editMetadata => 'ویرایش متادیتا';

  @override
  String get less => 'کمتر';

  @override
  String get more => 'بیشتر';

  @override
  String get deleteItem => 'حذف مورد';

  @override
  String get deletePlaylist => 'حذف لیست پخش';

  @override
  String get deletePlaylistMessage => 'این لیست پخش از سرور حذف شود؟';

  @override
  String get deleteItemMessage => 'این مورد از سرور حذف شود؟';

  @override
  String get failedToDeletePlaylist => 'لیست پخش حذف نشد';

  @override
  String get failedToDeleteItem => 'مورد حذف نشد';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'عملیات حذف با خطای زیر ناموفق بود: $error';
  }

  @override
  String get renamePlaylist => 'تغییر نام لیست پخش';

  @override
  String get playlistName => 'نام لیست پخش';

  @override
  String get deleteDownloadedAlbum => 'حذف آلبوم دانلود شده';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'آهنگ های دانلود شده برای \"$title\" حذف شود؟';
  }

  @override
  String get downloadedTracksDeleted => 'آهنگ های دانلود شده حذف شدند';

  @override
  String get downloadedTracksDeleteFailed =>
      'برخی از آهنگ های دانلود شده حذف نشدند';

  @override
  String get noTracksLoaded => 'هیچ آهنگی بارگیری نشده است';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'هیچ $itemLabel بارگیری نشده است';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'در حال دانلود $title ($count موارد)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'آیا مطمئن هستید که می خواهید \"$name\" را از سرور حذف کنید؟ این عمل قابل لغو نیست.';
  }

  @override
  String get itemDeleted => 'مورد حذف شد';

  @override
  String get noPlayableTrailerFound => 'تریلر قابل پخش یافت نشد.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'قالب کتاب پشتیبانی نشده: .$extension';
  }

  @override
  String get audioTrack => 'آهنگ صوتی';

  @override
  String get noOtherAudioTracks => 'مسیر صوتی دیگری وجود ندارد';

  @override
  String get subtitleTrack => 'آهنگ زیرنویس';

  @override
  String get none => 'هیچ‌کدام';

  @override
  String get downloadSubtitlesLabel => 'دانلود زیرنویس ...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'با استفاده از افزونه OpenSubtitles جستجو کنید';

  @override
  String get downloadSubtitles => 'دانلود زیرنویس';

  @override
  String get searchingSubtitles => 'در حال جستجوی زیرنویس…';

  @override
  String get fetchingSubtitles => 'در حال دریافت زیرنویس';

  @override
  String get downloadingSubtitle => 'در حال دانلود زیرنویس…';

  @override
  String get selectedSubtitleInvalid => 'زیرنویس انتخاب شده نامعتبر است.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'زیرنویس دانلود و انتخاب شد: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'زیرنویس دانلود شد ممکن است زمانی که Jellyfin مورد را تازه می‌کند ظاهر شود.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'هیچ زیرنویس از راه دور برای $language یافت نشد.';
  }

  @override
  String get selectVersion => 'نسخه را انتخاب کنید';

  @override
  String versionNumber(int number) {
    return 'نسخه $number';
  }

  @override
  String get downloadAllQuality => 'دانلود همه - با کیفیت';

  @override
  String get downloadQuality => 'کیفیت دانلود';

  @override
  String get downloadQualityHigh => 'بالا';

  @override
  String get downloadQualityMedium => 'متوسط';

  @override
  String get downloadQualityLow => 'کم';

  @override
  String get downloadQualityMobile => 'موبایل';

  @override
  String get originalFileNoReencoding => 'فایل اصلی، بدون رمزگذاری مجدد';

  @override
  String get originalFilesNoReencoding => 'فایل های اصلی، بدون رمزگذاری مجدد';

  @override
  String get noEpisodesLoaded => 'هیچ قسمتی بارگذاری نشده است';

  @override
  String get downloadScopeTitle => 'انتخاب موارد برای دانلود';

  @override
  String get downloadAllEpisodes => 'همه قسمت‌ها';

  @override
  String get downloadUnwatchedEpisodes => 'همه قسمت‌های تماشانشده';

  @override
  String get downloadAllMovies => 'همه فیلم‌ها';

  @override
  String get downloadUnwatchedMovies => 'همه فیلم‌های تماشانشده';

  @override
  String get downloadAllItems => 'همه موارد';

  @override
  String get downloadUnwatchedItems => 'همه موارد تماشانشده';

  @override
  String get downloadScopeLoading => 'در حال بارگذاری موارد...';

  @override
  String get downloadScopeLoadFailed => 'بارگذاری موارد برای دانلود ناموفق بود';

  @override
  String downloadEstimateTotal(String size) {
    return 'در مجموع ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received از $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'در مجموع $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count نامشخص';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'در حال دانلود $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'حذف فایل های دانلود شده';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'فایل‌های محلی برای $typeLabel حذف شود؟\n\nبا این کار فضای ذخیره سازی آزاد می شود. بعدا می توانید دوباره دانلود کنید.';
  }

  @override
  String get downloadedFilesDeleted => 'فایل های دانلود شده حذف شدند';

  @override
  String get failedToDeleteFiles => 'فایل ها حذف نشد';

  @override
  String get deleteFiles => 'حذف فایل ها';

  @override
  String get director => 'کارگردان';

  @override
  String get starring => 'با هنرنمایی';

  @override
  String get directors => 'کارگردانان';

  @override
  String get writer => 'نویسنده';

  @override
  String get writers => 'نویسندگان';

  @override
  String get episodeDirector => 'کارگردان قسمت';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (کارگردان قسمت)';
  }

  @override
  String get episodeWriter => 'نویسنده قسمت';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (نویسنده قسمت)';
  }

  @override
  String get guestStar => 'بازیگر مهمان';

  @override
  String guestStarWithRole(String role) {
    return '$role (بازیگر مهمان)';
  }

  @override
  String get studio => 'استودیو';

  @override
  String studioMoreCount(int count) {
    return '+$count بیشتر';
  }

  @override
  String totalEpisodes(int count) {
    return '$count قسمت‌ها';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'قسمت $number';
  }

  @override
  String chapterNumber(int number) {
    return 'فصل $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطعه',
      one: '1 قطعه',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فصل',
      one: '1 فصل',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'متولد $date';
  }

  @override
  String died(String date) {
    return 'درگذشت $date';
  }

  @override
  String age(int age) {
    return 'سن $age';
  }

  @override
  String get showLess => 'نمایش کمتر';

  @override
  String get readMore => 'ادامه مطلب';

  @override
  String get shuffle => 'پخش تصادفی';

  @override
  String get shuffleAll => 'پخش تصادفی همه';

  @override
  String get shuffleAllMusic => 'پخش تصادفی همه موسیقی‌ها';

  @override
  String get carSignInPrompt => 'در گوشی خود وارد Moonfin شوید';

  @override
  String get carServerUnreachable => 'دسترسی به سرور شما ممکن نیست';

  @override
  String get carListenNow => 'هم‌اکنون بشنوید';

  @override
  String get carRecentlyPlayed => 'پخش‌های اخیر';

  @override
  String get carInstantMix => 'میکس فوری';

  @override
  String downloadsCount(int count) {
    return '$count دانلودها';
  }

  @override
  String get perfectMatch => 'تطابق کامل';

  @override
  String get aiTranslated => 'ترجمه‌شده با هوش مصنوعی';

  @override
  String get machineTranslated => 'ترجمه ماشینی';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'مونو';

  @override
  String get stereo => 'استریو';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'زیرنویس از راه دور $action به مجوز مدیریت زیرنویس Jellyfin برای این کاربر نیاز دارد.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'این مورد در سرور زیرنویس از راه دور $action یافت نشد.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'زیرنویس از راه دور $action ناموفق بود: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'زیرنویس از راه دور $action ناموفق بود (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'زیرنویس‌های راه دور $action انجام نشد.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'همه قسمت های دانلود شده برای \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'تمام قسمت های دانلود شده در این فصل';

  @override
  String get stillWatching => 'هنوز در حال تماشای؟';

  @override
  String get unableToLoadTrailerStream => 'بارگیری جریان تریلر ممکن نیست.';

  @override
  String get trailerTimedOut => 'مهلت تریلر هنگام بارگیری تمام شد.';

  @override
  String get playbackFailedForTrailer => 'پخش این تریلر ناموفق بود.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'ارسال محتوا در حین پخش آفلاین در دسترس نیست.';

  @override
  String castActionFailed(String label, String error) {
    return '$label اقدام انجام نشد: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'تنظیم صدا پخش انجام نشد: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label کنترل‌ها';
  }

  @override
  String get deviceVolume => 'میزان صدای دستگاه';

  @override
  String get unavailable => 'در دسترس نیست';

  @override
  String get pause => 'مکث';

  @override
  String get syncPosition => 'موقعیت همگام سازی';

  @override
  String stopCast(String label) {
    return 'توقف $label';
  }

  @override
  String get playerQueue => 'صف پخش';

  @override
  String get playerPreviousQueueItem => 'مورد قبلی در صف پخش';

  @override
  String get playerNextQueueItem => 'مورد بعدی در صف پخش';

  @override
  String get queueIsEmpty => 'صف خالی است';

  @override
  String trackNumber(int number) {
    return 'پیگیری $number';
  }

  @override
  String get remotePlayback => 'پخش از راه دور';

  @override
  String get castingToGoogleCast => 'ارسال به Google Cast';

  @override
  String get castingViaAirPlay => 'ارسال از طریق AirPlay';

  @override
  String get castingViaDlna => 'ارسال از طریق DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds ثانیه';
  }

  @override
  String get longPressToUnlock => 'برای باز کردن قفل، طولانی فشار دهید';

  @override
  String get off => 'خاموش';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'خودکار';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps مگابیت بر ثانیه';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'تاخیر صوتی';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'تاخیر در زیرنویس';

  @override
  String get reset => 'بازنشانی';

  @override
  String get unknown => 'ناشناس';

  @override
  String get unknownSize => 'حجم نامشخص';

  @override
  String get unknownCodec => 'کدک ناشناخته';

  @override
  String get playbackInformation => 'اطلاعات پخش';

  @override
  String get showMpvStats => 'نمایش آمار mpv (Shift+I)';

  @override
  String get hideMpvStats => 'پنهان کردن آمار mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'نمایش آمار پخش';

  @override
  String get hidePlaybackStats => 'پنهان کردن آمار پخش';

  @override
  String get playbackStatsNetworkActivity => 'فعالیت شبکه';

  @override
  String get playbackStatsBufferHealth => 'وضعیت بافر';

  @override
  String get playbackStatsBufferMemory => 'حافظه بافر';

  @override
  String get playbackStatsRebuffers => 'دفعات بافر مجدد';

  @override
  String get keyboardShortcutsTitle => 'میانبرهای صفحه‌کلید';

  @override
  String get keyboardShortcutsSubtitle =>
      'کلیدهای برنامه، پخش‌کننده ویدیو و کتاب‌خوان';

  @override
  String get keyboardShortcutsPlayerHint =>
      'برای مشاهده این فهرست بدون خروج از پخش‌کننده، هنگام پخش ویدیو کلید ? یا F1 را فشار دهید.';

  @override
  String get keyboardShortcutsSectionApp => 'همه‌جا';

  @override
  String get keyboardShortcutsSectionAppScope => 'در همه صفحه‌ها';

  @override
  String get keyboardShortcutsSectionPlayer => 'پخش‌کننده ویدیو';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'هنگام باز بودن ویدیو، در حال پخش یا در حالت مکث';

  @override
  String get keyboardShortcutsSectionReader => 'کتاب‌خوان و کمیک‌خوان';

  @override
  String get keyboardShortcutsSectionReaderScope => 'هنگام خواندن کتاب یا کمیک';

  @override
  String get keyNameArrowKeys => 'کلیدهای جهت‌نما';

  @override
  String get keyNameSpace => 'فاصله';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'بک اسپیس';

  @override
  String get keyNameDelete => 'حذف';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'صفحه اصلی';

  @override
  String get keyNameEnd => 'پایان';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'چرخ ماوس';

  @override
  String get shortcutMoveFocus => 'جابه‌جایی بین موارد';

  @override
  String get shortcutActivate => 'باز کردن مورد انتخاب‌شده';

  @override
  String get shortcutGoBack => 'بازگشت';

  @override
  String get shortcutToggleFullscreen => 'فعال یا غیرفعال کردن تمام‌صفحه';

  @override
  String get shortcutQuit => 'خروج از Moonfin';

  @override
  String get shortcutPlayPause => 'پخش یا مکث';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'نمایش کنترل‌ها، یا پخش/مکث در صورت نمایش';

  @override
  String get shortcutSeekBack => 'عقب بردن (نگه داشتن برای پرش بیشتر)';

  @override
  String get shortcutSeekForward => 'جلو بردن (نگه داشتن برای پرش بیشتر)';

  @override
  String get shortcutVolumeUp => 'افزایش صدا';

  @override
  String get shortcutVolumeDown => 'کاهش صدا';

  @override
  String get shortcutMute => 'قطع یا وصل صدا';

  @override
  String get shortcutToggleSubtitles => 'فعال یا غیرفعال کردن زیرنویس';

  @override
  String get shortcutSlower => 'کاهش سرعت';

  @override
  String get shortcutFaster => 'افزایش سرعت';

  @override
  String get shortcutPlaybackInfo => 'نمایش اطلاعات پخش';

  @override
  String get shortcutMpvStats => 'نمایش یا پنهان کردن آمار mpv';

  @override
  String get shortcutRecropBlackBars => 'برش مجدد نوارهای سیاه';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'خروج از تمام‌صفحه، یا توقف در حالت عادی';

  @override
  String get shortcutHideControls => 'پنهان کردن کنترل‌ها';

  @override
  String get shortcutStopPlayback => 'توقف پخش';

  @override
  String get shortcutNextItem => 'مورد بعدی';

  @override
  String get shortcutPreviousItem => 'مورد قبلی';

  @override
  String get shortcutSkipSegment =>
      'رد کردن تیتراژ آغازین یا پایانی هنگام نمایش';

  @override
  String get shortcutShowShortcuts => 'نمایش این فهرست';

  @override
  String get shortcutNextPage => 'صفحه بعدی';

  @override
  String get shortcutPreviousPage => 'صفحه قبلی';

  @override
  String get shortcutScrollPage => 'پیمایش صفحه (کتاب‌های الکترونیکی)';

  @override
  String get shortcutFirstPage => 'صفحه اول، یا شروع بخش';

  @override
  String get shortcutLastPage => 'صفحه آخر، یا پایان بخش';

  @override
  String get shortcutZoom => 'بزرگ‌نمایی یا کوچک‌نمایی (کمیک‌ها)';

  @override
  String get shortcutResetZoom => 'بازنشانی بزرگ‌نمایی (کمیک‌ها)';

  @override
  String get playback => 'پخش';

  @override
  String get playMethod => 'روش بازی';

  @override
  String get directPlay => 'پخش مستقیم';

  @override
  String get directStream => 'جریان مستقیم';

  @override
  String get transcoding => 'رمزگذاری';

  @override
  String get transcodeReasons => 'دلایل Transcode';

  @override
  String get player => 'پخش‌کننده';

  @override
  String get container => 'ظرف';

  @override
  String get bitrate => 'میزان بیت';

  @override
  String get video => 'ویدئو';

  @override
  String get resolution => 'قطعنامه';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'رندرکننده ویدیو';

  @override
  String get videoRendererDescription =>
      'پنجره بومی روان‌ترین حرکت را ارائه می‌دهد و HDR را بدون تغییر به نمایشگر می‌فرستد. اگر ویدیو درست پخش نشد، گزینه دیگری را امتحان کنید.';

  @override
  String get videoRendererNativeWindow => 'پنجره بومی (پیشنهادی)';

  @override
  String get videoRendererNativeHdrOnly => 'پنجره بومی فقط برای HDR';

  @override
  String get videoRendererInApp => 'درون‌برنامه‌ای (قدیمی)';

  @override
  String get track => 'قطعه';

  @override
  String get channels => 'کانال ها';

  @override
  String get format => 'قالب';

  @override
  String get external => 'خارجی';

  @override
  String get embedded => 'تعبیه شده است';

  @override
  String castSessionError(String protocol) {
    return 'خطای جلسه $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'جزئیات کتاب بارگیری نشد: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'رندر درون‌برنامه‌ای EPUB هنوز در این پلتفرم در دسترس نیست.';

  @override
  String get bookReadingUnavailableTitle => 'در Apple TV نمی‌توان کتاب خواند';

  @override
  String get bookReadingUnavailableMessage =>
      'برای خواندن، آن را در Moonfin روی گوشی، تبلت یا کامپیوتر باز کنید. کتاب‌های صوتی همچنان در اینجا پخش می‌شوند.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'این قالب ($extension) را نمی‌توان در برنامه ارائه کرد.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'ارائه سند جاسازی شده در این پلت فرم در دسترس نیست.';

  @override
  String get couldNotOpenExternalViewer => 'نمایشگر خارجی باز نشد.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'خواننده درون برنامه باز نشد: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'نشانک قبلاً در $label ذخیره شده است.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'نشانک اضافه شد: $label';
  }

  @override
  String get noBookmarksYet =>
      'هنوز هیچ نشانکی وجود ندارد.\nهنگام خواندن روی نماد نشانک ضربه بزنید تا موقعیت خود را ذخیره کنید.';

  @override
  String get noTableOfContentsAvailable => 'فهرست مطالب موجود نیست';

  @override
  String pageLabel(int number) {
    return 'صفحه $number';
  }

  @override
  String get position => 'موقعیت';

  @override
  String get bookReader => 'کتابخوان';

  @override
  String formatExtension(String extension) {
    return 'قالب: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% خوانده شده است';
  }

  @override
  String get updating => 'در حال به روز رسانی...';

  @override
  String get markUnread => 'علامت گذاری به عنوان خوانده نشده';

  @override
  String get markAsRead => 'علامت گذاری به عنوان خوانده شده';

  @override
  String get reloadReader => 'بارگذاری مجدد کتاب‌خوان';

  @override
  String get noPagesFound => 'هیچ صفحه ای یافت نشد';

  @override
  String get failedToDecodePageImage => 'رمزگشایی تصویر صفحه انجام نشد.';

  @override
  String resetZoom(String zoom) {
    return 'بازنشانی بزرگنمایی (${zoom}x)';
  }

  @override
  String get singlePage => 'صفحه تک';

  @override
  String get twoPageSpread => 'پخش دو صفحه ای';

  @override
  String get addBookmark => 'اضافه کردن نشانک';

  @override
  String get bookmarksEllipsis => 'نشانک ها...';

  @override
  String get markedAsRead => 'به عنوان خوانده شده علامت گذاری شد';

  @override
  String get markedAsUnread => 'به عنوان خوانده نشده علامت گذاری شد';

  @override
  String failedToUpdateReadState(String error) {
    return 'وضعیت خواندن به‌روزرسانی نشد: $error';
  }

  @override
  String get themeSystem => 'موضوع: سیستم';

  @override
  String get themeLight => 'موضوع: نور';

  @override
  String get themeDark => 'موضوع: تاریک';

  @override
  String get themeSepia => 'موضوع: سپیا';

  @override
  String get invertColorsFixedLayout => 'معکوس کردن رنگ ها (طرح بندی ثابت)';

  @override
  String get invertColorsPdf => 'معکوس کردن رنگ ها (PDF)';

  @override
  String get preparingInAppReader => 'در حال آماده سازی خواننده درون برنامه...';

  @override
  String get pdfDataNotAvailable => 'داده های PDF در دسترس نیست.';

  @override
  String get readerFallbackModeActive => 'حالت بازگشتی خواننده فعال است';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'این پلتفرم نمی‌تواند موتور سند جاسازی شده را برای فایل‌های $extension میزبانی کند.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'پس از جابجایی به هدف پلتفرم پشتیبانی شده (Android، iOS، macOS) از Reload Reader استفاده کنید.';

  @override
  String get openExternally => 'به صورت خارجی باز کنید';

  @override
  String get noEpubChaptersFound => 'هیچ فصل EPUB یافت نشد.';

  @override
  String get readerNotReady => 'خواننده آماده نیست';

  @override
  String get seriesRecordings => 'ضبط های سریال';

  @override
  String get now => 'در حال حاضر';

  @override
  String get sports => 'ورزش';

  @override
  String get news => 'اخبار';

  @override
  String get kids => 'بچه ها';

  @override
  String get premiere => 'اولین نمایش';

  @override
  String get guideRepeatBadge => 'تکرار کنید';

  @override
  String get guideTimeline => 'راهنمای جدول زمانی';

  @override
  String failedToLoadGuide(String error) {
    return 'راهنما بارگیری نشد: $error';
  }

  @override
  String get noChannelsFound => 'کانالی پیدا نشد';

  @override
  String get noProgramData => 'بدون اطلاعات برنامه';

  @override
  String get liveBadge => 'زنده';

  @override
  String get liveTvJumpToLive => 'رفتن به پخش زنده';

  @override
  String guideNextProgram(String time, String title) {
    return 'بعدی: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes دقیقه باقی‌مانده';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours ساعت باقی‌مانده';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours ساعت و $minutes دقیقه باقی‌مانده';
  }

  @override
  String get movie => 'فیلم';

  @override
  String get removedFromFavoriteChannels => 'از کانال های مورد علاقه حذف شد';

  @override
  String get addedToFavoriteChannels => 'به کانال های مورد علاقه اضافه شد';

  @override
  String get failedToUpdateFavoriteChannel => 'کانال دلخواه به‌روزرسانی نشد';

  @override
  String get unfavoriteChannel => 'کانال مورد علاقه';

  @override
  String get favoriteChannel => 'کانال مورد علاقه';

  @override
  String get record => 'ضبط';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'ضبط بعدی سریال: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'ضبط سریال زمان‌بندی شده است، اما در راهنمای پخش قسمت آینده‌ای وجود ندارد';

  @override
  String get seriesRecordingSkipsShowing =>
      'ضبط سریال این پخش را نادیده می‌گیرد';

  @override
  String get seriesRecordingEpisodesQuestion => 'کدام قسمت‌ها ضبط شوند؟';

  @override
  String get seriesRecordingAllEpisodes => 'همه قسمت‌ها';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'هر بار پخش، از جمله تکرارها';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'قسمت‌هایی که قبلاً ضبط نشده‌اند';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'از قسمت‌های موجود در کتابخانه شما صرف‌نظر می‌کند و هر قسمت را یک‌بار ضبط می‌کند';

  @override
  String get seriesRecordingNewEpisodesOnly => 'فقط قسمت‌های جدید';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'فقط پخش اول، بدون تکرار';

  @override
  String get seriesRecordingSettings => 'تنظیمات ضبط سریال';

  @override
  String get seriesRecordingUpdated => 'ضبط سریال به‌روزرسانی شد';

  @override
  String get failedToUpdateSeriesRecording =>
      'امکان به‌روزرسانی ضبط سریال وجود ندارد';

  @override
  String get recordCurrentEpisode => 'ضبط این قسمت';

  @override
  String get recordCurrentProgram => 'ضبط این برنامه';

  @override
  String get cancelCurrentRecording => 'لغو این ضبط';

  @override
  String get cancelRecordingAction => 'لغو ضبط';

  @override
  String get programSetToRecord => 'برنامه تنظیم شده برای ضبط';

  @override
  String get recordingCancelled => 'ضبط لغو شد';

  @override
  String get unableToCreateRecording => 'امکان ایجاد ضبط وجود ندارد';

  @override
  String get recordSeries => 'ضبط سریال';

  @override
  String get seriesSetToRecord => 'ضبط سریال زمان‌بندی شد';

  @override
  String get seriesRecordingCancelled => 'ضبط سریال لغو شد';

  @override
  String get unableToCreateSeriesRecording =>
      'امکان ایجاد ضبط سریال وجود ندارد';

  @override
  String get watch => 'تماشا';

  @override
  String get watchChannelLive => 'تماشای زنده کانال';

  @override
  String get liveTvWatchFromStart => 'تماشا از ابتدا';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'این برنامه در حال ضبط است، بنابراین می‌توانید آن را از ابتدا تماشا کنید.';

  @override
  String get close => 'بستن';

  @override
  String failedToPlayChannel(String name) {
    return '$name پخش نشد';
  }

  @override
  String get playbackStreamLost => 'پخش متوقف شد و امکان بازیابی وجود نداشت.';

  @override
  String get playbackVideoUnsupported =>
      'این دستگاه قادر به پخش فرمت این ویدیو نیست. پخش‌کننده خارجی را امتحان کنید.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'در حال اتصال مجدد… ($attempt از $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'در حال تطبیق نمایشگر با $fps fps…';
  }

  @override
  String get playerLoadingStream => 'در حال بارگذاری استریم...';

  @override
  String get playerStoppingPrevious => 'در حال توقف پخش قبلی...';

  @override
  String get playerRestoringPosition => 'در حال بازیابی موقعیت پخش...';

  @override
  String get failedToLoadRecordings => 'موارد ضبط شده بارگیری نشد';

  @override
  String get scheduledInNext24Hours => 'در 24 ساعت آینده برنامه ریزی شده است';

  @override
  String get recentRecordings => 'ضبط های اخیر';

  @override
  String get tvSeries => 'سریال های تلویزیونی';

  @override
  String get failedToLoadSchedule => 'برنامه بارگیری نشد';

  @override
  String get noScheduledRecordings => 'هیچ ضبط برنامه ریزی شده ای وجود ندارد';

  @override
  String get cancelRecording => 'ضبط لغو شود؟';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'ضبط برنامه ریزی شده «$name» لغو شود؟';
  }

  @override
  String get no => 'خیر';

  @override
  String get yesCancel => 'بله، لغو';

  @override
  String get failedToCancelRecording => 'ضبط لغو نشد';

  @override
  String get failedToLoadSeriesRecordings => 'ضبط های سری بارگیری نشد';

  @override
  String get noSeriesRecordings => 'بدون ضبط سریال';

  @override
  String get cancelSeriesRecording => 'لغو ضبط سریال';

  @override
  String get cancelSeriesRecordingQuestion => 'ضبط سریال لغو شود؟';

  @override
  String stopRecordingName(String name) {
    return 'ضبط \"$name\" متوقف شود؟';
  }

  @override
  String get failedToCancelSeriesRecording => 'ضبط سریال لغو نشد';

  @override
  String get searchThisLibrary => 'جستجو در این کتابخانه...';

  @override
  String get searchEllipsis => 'جستجو...';

  @override
  String noResultsForQuery(String query) {
    return 'هیچ نتیجه ای برای \"$query\" وجود ندارد';
  }

  @override
  String searchFailedError(String error) {
    return 'جستجو ناموفق بود: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'همچنان در حال جستجو در $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'نوع حساب Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'محلی';

  @override
  String get savedMedia => 'رسانه ذخیره شده';

  @override
  String get tvShows => 'برنامه های تلویزیونی';

  @override
  String get music => 'موسیقی';

  @override
  String get musicAlbums => 'آلبوم های موسیقی';

  @override
  String get noMediaInFilter => 'هیچ رسانه ای در این فیلتر وجود ندارد';

  @override
  String get noDownloadedMediaYet => 'هنوز رسانه دانلود شده ای وجود ندارد';

  @override
  String get browseLibrary => 'مرور کتابخانه';

  @override
  String get deleteDownload => 'حذف دانلود';

  @override
  String removeItemAndFiles(String name) {
    return '«$name» و فایل‌های آن حذف شود؟';
  }

  @override
  String tracksCount(int count) {
    return 'آهنگ‌های $count';
  }

  @override
  String get album => 'آلبوم';

  @override
  String get playAlbum => 'پخش آلبوم';

  @override
  String failedToLoadAlbum(String error) {
    return 'آلبوم بارگیری نشد: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'هیچ آهنگ بارگیری شده ای برای $name یافت نشد.';
  }

  @override
  String get season => 'فصل';

  @override
  String get errorLoadingEpisodes => 'خطا در بارگیری قسمت ها';

  @override
  String get noDownloadedEpisodes => 'هیچ قسمت دانلود شده ای وجود ندارد';

  @override
  String get deleteEpisode => 'حذف قسمت';

  @override
  String removeName(String name) {
    return '\"$name\" حذف شود؟';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes دقیقه';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'فصل $season قسمت $episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'S$season:E$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'قسمت $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'قسمت $first-$last';
  }

  @override
  String get seriesNotFound => 'سریال پیدا نشد';

  @override
  String get errorLoadingSeries => 'خطا در بارگیری سری';

  @override
  String get downloadedEpisodes => 'قسمت های دانلود شده';

  @override
  String seasonNumber(int number) {
    return 'فصل $number';
  }

  @override
  String seasonChip(int number) {
    return 'فصل $number';
  }

  @override
  String get specials => 'ویژه';

  @override
  String get deleteSeason => 'حذف فصل';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'تمام قسمت های دانلود شده در $season حذف شود؟';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قسمت',
      one: '1 قسمت',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'مدیریت ذخیره سازی';

  @override
  String get storageBreakdown => 'خرابی ذخیره سازی';

  @override
  String get downloadedItems => 'موارد دانلود شده';

  @override
  String get activeDownloads => 'دانلودهای فعال';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد',
      one: '1 مورد',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used از $limit';
  }

  @override
  String get savedMediaSelectItems => 'انتخاب موارد';

  @override
  String get savedMediaNoDownloads => 'هنوز موردی ذخیره نشده است';

  @override
  String get savedMediaNoDownloadsDetail =>
      'دانلودهایی که شروع می‌کنید اینجا نمایش داده می‌شوند و بدون اتصال پخش می‌شوند.';

  @override
  String get savedMediaNoActiveDownloads => 'در حال حاضر دانلودی انجام نمی‌شود';

  @override
  String get savedMediaNoResults => 'هیچ دانلودی با این جستجو مطابقت ندارد';

  @override
  String get savedMediaPlayFromStart => 'پخش از ابتدا';

  @override
  String get savedMediaGoToDetails => 'مشاهده جزئیات';

  @override
  String get savedMediaDeleteDownload => 'حذف دانلود';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'حذف $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حذف $count قسمت',
      one: 'حذف 1 قسمت',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'باز کردن سریال';

  @override
  String get savedMediaPlayNextUnwatched => 'پخش قسمت بعدی تماشانشده';

  @override
  String get savedMediaRead => 'بخوانید';

  @override
  String get savedMediaCancelDownload => 'لغو دانلود';

  @override
  String get sortBySize => 'حجم';

  @override
  String get sortByName => 'نام';

  @override
  String get sortByDateAdded => 'تاریخ افزودن';

  @override
  String get storageLimit => 'محدودیت ذخیره سازی';

  @override
  String get noLimit => 'بدون محدودیت';

  @override
  String get deleteAllDownloads => 'حذف همه دانلودها';

  @override
  String get deleteAllDownloadsWarning =>
      'با این کار همه فایل های رسانه ای دانلود شده حذف می شوند و قابل بازگشت نیستند.';

  @override
  String get deleteAll => 'حذف همه';

  @override
  String get deleteSelected => 'حذف انتخاب شده';

  @override
  String deleteSelectedCount(int count) {
    return 'موارد دانلود شده $count حذف شود؟';
  }

  @override
  String get musicAndAudiobooks => 'موسیقی و کتاب های صوتی';

  @override
  String get images => 'تصاویر';

  @override
  String get database => 'پایگاه داده';

  @override
  String ofStorageLimit(String limit) {
    return 'محدودیت $limit';
  }

  @override
  String get settings => 'تنظیمات';

  @override
  String get settingsSearchHint => 'جستجوی تنظیمات';

  @override
  String get authentication => 'احراز هویت';

  @override
  String get autoLoginServerManagement => 'ورود خودکار، مدیریت سرور';

  @override
  String get pinCode => 'کد پین';

  @override
  String get setUpPinCodeProtection => 'حفاظت از کد پین را تنظیم کنید';

  @override
  String get parentalControls => 'کنترل های والدین';

  @override
  String get contentRatingRestrictions => 'محدودیت های رتبه بندی محتوا';

  @override
  String get bitRateResolutionBehavior => 'میزان بیت، وضوح، رفتار';

  @override
  String get languageSizeAppearance => 'زبان، اندازه، ظاهر';

  @override
  String get qualityStorage => 'کیفیت، ذخیره سازی';

  @override
  String get mediaRequestIntegration => 'ادغام درخواست رسانه';

  @override
  String get switchServer => 'سوئیچ سرور';

  @override
  String get signOut => 'از سیستم خارج شوید';

  @override
  String get versionLicenses => 'نسخه، مجوزها';

  @override
  String get account => 'حساب';

  @override
  String get signInAndSecurity => 'ورود به سیستم و امنیت';

  @override
  String get administration => 'اداره';

  @override
  String get serverSettingsUsersLibraries =>
      'تنظیمات سرور، کاربران، کتابخانه ها';

  @override
  String get customization => 'سفارشی سازی';

  @override
  String get themeAndLayout => 'تم و طرح';

  @override
  String get videoAndSubtitles => 'ویدئو و زیرنویس';

  @override
  String get pluginAndRequests => 'افزونه و درخواست ها';

  @override
  String get customizeAccountPlaybackInterface =>
      'حساب کاربری، پخش و رفتار رابط را سفارشی کنید';

  @override
  String optionsCount(int count) {
    return 'گزینه های $count';
  }

  @override
  String get themeAndAppearance => 'موضوع و ظاهر';

  @override
  String get focusBorderColor => 'فوکوس رنگ حاشیه';

  @override
  String get focusColorThemeDefault => 'پیش‌فرض پوسته';

  @override
  String get watchedIndicators => 'شاخص های تماشا شده';

  @override
  String get showPosterLabels => 'برچسب‌های پوستر';

  @override
  String get showPosterLabelsSubtitle =>
      'نمایش برچسب‌ها روی پوسترها، مانند 4K یا HDR.';

  @override
  String get always => 'همیشه';

  @override
  String get mixedRowsOnly => 'فقط ردیف‌های ترکیبی';

  @override
  String get hideUnwatched => 'پنهان کردن Unwatched';

  @override
  String get episodesOnly => 'فقط قسمت ها';

  @override
  String get never => 'هرگز';

  @override
  String get focusExpansionAnimation => 'انیمیشن گسترش تمرکز';

  @override
  String get desktopUiScale => 'مقیاس رابط کاربری دسکتاپ';

  @override
  String get scaleFocusedCards =>
      'کارت‌ها و کاشی‌های متمرکز یا شناور شده را مقیاس کنید';

  @override
  String get seriesThumbnails => 'ریز عکسهای سری';

  @override
  String get seriesThumbnailsDescription =>
      'فقط قسمت ها: از آثار هنری سری استفاده کنید که با هر نوع تصویر ردیف مطابقت دارد';

  @override
  String get homeRowInfoOverlay => 'پوشش اطلاعات ردیف صفحه اصلی';

  @override
  String get showTitleMetadataOnHomeRows =>
      'نمایش عنوان و ابرداده هنگام مرور ردیف‌های اصلی';

  @override
  String get clockDisplay => 'نمایشگر ساعت';

  @override
  String get inMenus => 'در منوها';

  @override
  String get inVideo => 'در ویدیو';

  @override
  String get seasonalEffects => 'جلوه های فصلی';

  @override
  String get seasonalEffectsDescription => 'جلوه های بصری و تزئینات فصلی';

  @override
  String get loadingAnimation => 'انیمیشن بارگذاری';

  @override
  String get loadingAnimationDescription =>
      'سفارشی‌سازی انیمیشن‌های بارگذاری در سراسر Moonfin';

  @override
  String get loadingAnimationConfiguration => 'پیکربندی انیمیشن بارگذاری';

  @override
  String get loadingAnimationImage => 'تصویر';

  @override
  String get loadingAnimationImageMoonfinLogo => 'لوگوی Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'چرخنده';

  @override
  String get loadingAnimationImageRunner => 'دونده';

  @override
  String get loadingAnimationImageMoonPhases => 'فازهای ماه';

  @override
  String get loadingAnimationImageMoonfinPhases => 'فازهای Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'فازهای Neonfin';

  @override
  String get loadingAnimationSize => 'اندازه انیمیشن';

  @override
  String get loadingAnimationSizeThumbnail => 'تصویر کوچک';

  @override
  String get loadingAnimationSizeSmall => 'کوچک';

  @override
  String get loadingAnimationSizeMedium => 'متوسط';

  @override
  String get loadingAnimationSizeLarge => 'بزرگ';

  @override
  String get loadingAnimationPosition => 'موقعیت انیمیشن';

  @override
  String get loadingAnimationPositionTopLeft => 'بالا-چپ';

  @override
  String get loadingAnimationPositionTopCenter => 'بالا-وسط';

  @override
  String get loadingAnimationPositionTopRight => 'بالا-راست';

  @override
  String get loadingAnimationPositionMiddleLeft => 'وسط چپ';

  @override
  String get loadingAnimationPositionMiddle => 'وسط';

  @override
  String get loadingAnimationPositionMiddleRight => 'وسط راست';

  @override
  String get loadingAnimationPositionBottomLeft => 'پایین-چپ';

  @override
  String get loadingAnimationPositionBottomCenter => 'پایین-وسط';

  @override
  String get loadingAnimationPositionBottomRight => 'پایین-راست';

  @override
  String get loadingAnimationPositionBouncing => 'متحرک';

  @override
  String get loadingAnimationSpeed => 'سرعت انیمیشن';

  @override
  String get loadingAnimationSpeedSlow => 'آهسته';

  @override
  String get loadingAnimationSpeedModerate => 'متوسط';

  @override
  String get loadingAnimationSpeedFast => 'سریع';

  @override
  String get loadingAnimationSpeedUltra => 'فوق‌سریع';

  @override
  String get showLoadingAnimationText => 'نمایش متن';

  @override
  String get loadingAnimationPreview => 'پیش‌نمایش';

  @override
  String get snow => 'برف';

  @override
  String get fireworks => 'آتش بازی';

  @override
  String get confetti => 'کانفتی';

  @override
  String get fallingLeaves => 'ریزش برگها';

  @override
  String get seasonalChristmas => 'کریسمس';

  @override
  String get seasonalPetals => 'گلبرگ‌های بهاری';

  @override
  String get seasonalFireflies => 'کرم‌های شب‌تاب';

  @override
  String get seasonalHalloween => 'هالووین';

  @override
  String get seasonalDensity => 'تراکم';

  @override
  String get seasonalDensityLight => 'سبک';

  @override
  String get seasonalDensityNormal => 'عادی';

  @override
  String get seasonalDensityHeavy => 'زیاد';

  @override
  String get seasonalFollower => 'دنبال‌کننده انتخاب';

  @override
  String get seasonalFollowerDescription =>
      'یک قطعه مناسبتی، مانند نشانگر احضار روح هالووین، انتخاب شما در خانه را دنبال می‌کند';

  @override
  String get seasonalFollowerPointerDescription =>
      'یک نماد مناسبتی، مانند پلانشت هالووین، جایگزین نشانگر ماوس در خانه می‌شود';

  @override
  String get seasonalRow => 'ردیف فصلی';

  @override
  String get seasonalRowDescription =>
      'نمایش ردیفی از فیلم‌های مناسبتی کتابخانه شما، به همراه پیشنهادهای Seerr در صورت در دسترس بودن.';

  @override
  String get seasonalRowSubtitle => 'فصلی';

  @override
  String get seasonalRowCountry => 'کشور';

  @override
  String get seasonalRowCountryAuto => 'خودکار';

  @override
  String get countryUnitedStates => 'ایالات متحده';

  @override
  String get countryCanada => 'کانادا';

  @override
  String get seasonalRowCountryOther => 'دیگر';

  @override
  String get seasonalRowHolidays => 'مناسبت‌ها';

  @override
  String get seasonalRowHolidaysHint =>
      'برای پنهان کردن ردیف یک مناسبت، تیک آن را بردارید.';

  @override
  String get seasonalRowAllYear => 'نمایش در طول سال';

  @override
  String get seasonalRowAllYearDescription =>
      'یک ردیف مناسبت را خارج از تاریخ آن هم نمایش می‌دهد؛ هر روز یک مناسبت انتخاب‌شده متفاوت.';

  @override
  String get holidayNewYear => 'سال نو';

  @override
  String get holidayValentines => 'روز ولنتاین';

  @override
  String get holidayEaster => 'عید پاک';

  @override
  String get holidayPride => 'ماه افتخار';

  @override
  String get holidayHalloween => 'هالووین';

  @override
  String get holidayThanksgiving => 'روز شکرگزاری';

  @override
  String get holidayChristmas => 'فیلم‌های کریسمس';

  @override
  String get holidayLunarNewYear => 'سال نو قمری';

  @override
  String get holidayDiwali => 'دیوالی';

  @override
  String get themeMusic => 'موسیقی تم';

  @override
  String get playThemeMusicOnDetailPages =>
      'موسیقی تم را در صفحات جزئیات پخش کنید';

  @override
  String get themeMusicVolume => 'حجم موسیقی تم';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'موسیقی تم در ردیف‌های صفحه اصلی';

  @override
  String get playWhenBrowsingHomeScreen => 'هنگام مرور صفحه اصلی بازی کنید';

  @override
  String get loopThemeMusic => 'تکرار موسیقی تم';

  @override
  String get loopThemeMusicSubtitle => 'تکرار قطعه به‌جای پخش یک‌باره آن';

  @override
  String get detailsBackgroundBlur => 'جزئیات تاری پس زمینه';

  @override
  String get detailsBackgroundOpacity => 'عدم شفافیت پس‌زمینه';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'مرور پس‌زمینه تاری';

  @override
  String get maxStreamingBitrate => 'حداکثر میزان بیت جریان';

  @override
  String get maxResolution => 'حداکثر وضوح';

  @override
  String get playerZoomMode => 'حالت زوم بازیکن';

  @override
  String get settingsScrollWheelAction => 'چرخ اسکرول ماوس';

  @override
  String get settingsScrollWheelActionDescription =>
      'انتخاب کنید چرخاندن چرخ ماوس روی ویدیو هنگام پخش چه کاری انجام دهد.';

  @override
  String get scrollWheelActionOff => 'خاموش';

  @override
  String get scrollWheelActionSeek => 'پرش (جلو / عقب)';

  @override
  String get scrollWheelActionVolume => 'میزان صدا';

  @override
  String get playerTooltipVolume => 'میزان صدا';

  @override
  String get fit => 'مناسب';

  @override
  String get autoCrop => 'برش خودکار';

  @override
  String get cropBlackBars => 'برش نوارهای سیاه';

  @override
  String get settingsCropBlackBarsDescription =>
      'شناسایی نوارهای سیاه تعبیه‌شده پس از شروع پخش، برش آن‌ها و پر کردن صفحه. برای برش مجدد از دکمه بزرگ‌نمایی پخش‌کننده استفاده کنید.';

  @override
  String get cropBlackBarsRecropInterval => 'بازه برش مجدد';

  @override
  String get cropBlackBarsOnce => 'یک بار در ابتدا';

  @override
  String get cropBlackBarsEverySecond => 'هر ثانیه';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'دنبال کردن تغییرات نسبت تصویر هنگام پخش.';

  @override
  String get playerRecroppingBlackBars => 'در حال برش مجدد نوارهای سیاه';

  @override
  String get playerBlackBarsCropped => 'نوارهای سیاه برش داده شدند';

  @override
  String get playerNoBlackBarsFound => 'نوار سیاهی یافت نشد';

  @override
  String get playerBlackBarsNotDetected =>
      'شناسایی نوارهای سیاه ممکن نشد. در صحنه روشن‌تری دوباره امتحان کنید';

  @override
  String get stretch => 'کشش';

  @override
  String get refreshRateSwitching => 'تغییر نرخ تازه سازی';

  @override
  String get disabled => 'غیرفعال';

  @override
  String get manual => 'دستی';

  @override
  String get autoDetect => 'تشخیص خودکار';

  @override
  String get scaleOnTv => 'مقیاس در تلویزیون';

  @override
  String get scaleOnDevice => 'مقیاس روی دستگاه';

  @override
  String get trickPlay => 'بازی ترفند';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'هنگام جستجو، تصاویر کوچک پیش‌نمایش را نشان دهید';

  @override
  String get trickplayDisplayStyleSingle => 'تصویر بندانگشتی تکی';

  @override
  String get trickplayDisplayStyleStrip => 'نوار فیلم';

  @override
  String get trickplayModeFull => 'تمام‌صفحه';

  @override
  String get trickplaySettingsPreviewHint =>
      'برای پیش‌نمایش جابه‌جایی در زمان، نوار لغزنده را بکشید';

  @override
  String get trickplayPreviewScale => 'اندازه پیش‌نمایش';

  @override
  String get trickplayVerticalOffset => 'فاصله از نوار پیشرفت';

  @override
  String get trickplayFollowScrubPosition => 'دنبال کردن موقعیت پیمایش';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'پیش‌نمایش به‌جای ثابت ماندن در مرکز، همراه با جابه‌جایی شما روی نوار پیشرفت حرکت می‌کند';

  @override
  String get trickplayPauseWhileScrubbing => 'توقف هنگام جلو و عقب بردن';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'هنگام جلو و عقب بردن، پخش متوقف می‌شود و با فشردن دکمه پخش ادامه می‌یابد. برای ادامه پخش و پرش مستقیم به نقطه جدید، این گزینه را خاموش کنید';

  @override
  String get showDescriptionOnPause => 'نمایش توضیحات در حالت مکث';

  @override
  String get dimVideoShowOverview =>
      'ویدیو را کم نور کنید و متن نمای کلی را در حالت توقف نمایش دهید';

  @override
  String get showChapterMarkers => 'نشانگرهای بخش';

  @override
  String get showChapterMarkersDescription =>
      'نشان دادن محل شروع هر بخش روی نوار زمان';

  @override
  String get osdLockButton => 'دکمه قفل OSD';

  @override
  String get osdLockButtonDescription =>
      'دکمه قفلی را نشان دهید که ورودی لمسی را تا فشار طولانی مسدود می‌کند';

  @override
  String get playerSwipeGestures => 'کشیدن انگشت برای صدا و روشنایی';

  @override
  String get playerSwipeGesturesDescription =>
      'برای تغییر روشنایی در سمت چپ و صدا در سمت راست، روی پخش‌کننده به بالا یا پایین بکشید';

  @override
  String get playerSwipeSeek => 'کشیدن برای جابه‌جایی زمان';

  @override
  String get playerSwipeSeekDescription =>
      'هنگام پنهان بودن کنترل‌ها، برای عقب یا جلو رفتن روی پخش‌کننده به چپ یا راست بکشید';

  @override
  String get invertGestureIndicators => 'معکوس کردن نشانگرهای حرکتی';

  @override
  String get invertGestureIndicatorsDescription =>
      'قرار دادن نشانگرهای تصویری روشنایی و صدا در همان سمت یا سمت مقابل محل کشیدن انگشت';

  @override
  String get gestureIndicatorSame => 'همان سمت';

  @override
  String get gestureIndicatorInverted => 'سمت مقابل';

  @override
  String get osdButtons => 'دکمه‌های پخش‌کننده';

  @override
  String get osdButtonsDescription =>
      'انتخاب کنید پخش‌کننده کدام دکمه‌ها را نمایش دهد';

  @override
  String get osdButtonsSectionDescription =>
      'کنترل‌های پخش همیشه نمایش داده می‌شوند. موارد زیر کاملاً به انتخاب شماست و هر نوع دستگاه فهرست مخصوص به خود را دارد.';

  @override
  String get detailButtons => 'دکمه‌های عملیات';

  @override
  String get detailButtonsDescription =>
      'انتخاب کنید صفحه جزئیات کدام دکمه‌ها را نمایش دهد';

  @override
  String get detailButtonsSectionDescription =>
      'دکمه پخش همیشه اول است و دکمه‌های قفل‌شده همیشه نمایش داده می‌شوند. سایر موارد به انتخاب شماست و هر نوع دستگاه فهرست مخصوص به خود را دارد.';

  @override
  String get actionButtonsOnScreen => 'دکمه‌های عملیات روی صفحه';

  @override
  String get actionButtonsOnScreenDescription =>
      'تعداد دکمه‌های عملیاتی نمایش‌داده‌شده پیش از انتقال به منوی «اقدامات بیشتر» را سفارشی کنید.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'سبک Stage حداکثر 5 دکمه، Quick Look تا 6 دکمه و Frost بسته به صفحه 5 یا 6 دکمه نمایش می‌دهد. بقیه دکمه‌ها در بخش «بیشتر» قرار می‌گیرند.';

  @override
  String get actionButtonsOnScreenAuto => 'خودکار (پیش‌فرض پوسته)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (فقط پخش)';

  @override
  String get actionButtonsOnScreenAll => 'همه (پیمایش افقی)';

  @override
  String get detailMetadata => 'ردیف فراداده';

  @override
  String get detailMetadataDescription =>
      'انتخاب و مرتب‌سازی فراداده‌های نمایش‌داده‌شده در صفحه جزئیات';

  @override
  String get detailMetadataSectionDescription =>
      'موارد فراداده را فعال یا غیرفعال کنید و ترتیب نمایش آن‌ها را در صفحه جزئیات مرتب کنید. هر نوع دستگاه فهرست مخصوص به خود را دارد.';

  @override
  String get detailMetadataYear => 'سال انتشار';

  @override
  String get detailMetadataParentalRating => 'رده‌بندی سنی';

  @override
  String get detailMetadataRuntimeAndSeasons => 'مدت‌زمان و فصل‌ها';

  @override
  String get detailMetadataStatus => 'وضعیت سریال';

  @override
  String get detailMetadataStatusSubtitle =>
      'نشان می‌دهد سریال در حال پخش، پایان‌یافته یا در انتظار فصل جدید است';

  @override
  String get detailMetadataGenres => 'ژانرها';

  @override
  String get detailMetadataSeerrAvailability => 'در دسترس بودن در Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'وضعیت درخواست و در دسترس بودن رسانه را از Seerr نمایش می‌دهد';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'قسمت‌های پیش‌رو';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'از Sonarr و TMDB برای نمایش تاریخ انتشارهای پیش‌رو استفاده می‌کند';

  @override
  String get detailSections => 'بخش‌ها';

  @override
  String get detailSectionsDescription =>
      'انتخاب کنید کدام بخش‌های صفحه جزئیات نمایش داده شوند';

  @override
  String get detailSectionsScreenDescription =>
      'فقط بخش‌هایی که سبک فعلی صفحه جزئیات می‌تواند نمایش دهد فهرست شده‌اند. پنهان کردن هر بخش، آن را در تمام سبک‌هایی که آن را دارند پنهان می‌کند.';

  @override
  String get detailSectionGroupHeader => 'سربرگ';

  @override
  String get detailSectionGroupSections => 'بخش‌ها';

  @override
  String get detailSectionGroupPerson => 'صفحات افراد';

  @override
  String get detailSectionGroupCollection => 'صفحات مجموعه';

  @override
  String get detailSectionGroupOther => 'دیگر';

  @override
  String get detailSectionLogo => 'لوگو';

  @override
  String get detailSectionLogoSubtitle =>
      'در صورت خاموش بودن، عنوان را به‌صورت متن نمایش می‌دهد';

  @override
  String get detailSectionTagline => 'شعار';

  @override
  String get detailSectionPoster => 'پوستر';

  @override
  String get detailSectionVersionBadge => 'برچسب نسخه';

  @override
  String get detailSectionUpNext => 'بعدی بالا';

  @override
  String get detailSectionLyrics => 'متن ترانه';

  @override
  String get detailSectionCast => 'ارسال به دستگاه';

  @override
  String get detailSectionCastSubtitle => 'همچنین در صفحات مجموعه';

  @override
  String get detailSectionCrew => 'کارگردانان و نویسندگان';

  @override
  String get detailSectionStudios => 'استودیوها';

  @override
  String get detailSectionChapters => 'فصل ها';

  @override
  String get detailSectionExtras => 'موارد اضافی';

  @override
  String get detailSectionCollections => 'مجموعه ها';

  @override
  String get detailSectionMoreLikeThis => 'بیشتر شبیه این';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'شامل آلبوم‌ها و هنرمندان مشابه';

  @override
  String get detailSectionMoreEpisodes => 'قسمت‌های بیشتر';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'در صفحات قسمت‌ها';

  @override
  String get detailSectionMediaInfo => 'اطلاعات رسانه';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'بررسی فایل، استریم‌ها و پخش مستقیم';

  @override
  String get detailSectionSeerrGenresTags => 'ژانرها و برچسب‌ها';

  @override
  String get detailSectionSeerrStats => 'آمار';

  @override
  String get detailSectionSeerrStreaming => 'سرویس‌های استریم';

  @override
  String get seerrStreamingOn => 'قابل استریم در';

  @override
  String get detailSectionSeerrRecommendations => 'توصیه ها';

  @override
  String get detailSectionSeerrSimilar => 'عناوین مشابه';

  @override
  String get detailSectionSeerrCollection => 'بنر مجموعه';

  @override
  String get detailSectionSeerrPersonAppearances => 'نقش‌آفرینی‌ها';

  @override
  String get detailSectionSeerrPersonCrew => 'نقش‌های عوامل';

  @override
  String get detailSectionPersonPagesSubtitle => 'در صفحات افراد';

  @override
  String get detailSectionBiography => 'بیوگرافی';

  @override
  String get detailSectionBirthplace => 'محل تولد';

  @override
  String get detailSectionPersonLinks => 'لینک‌ها';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb، TMDB و شبکه‌های اجتماعی';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'در صفحاتی نمایش داده می‌شود که سبک Minimalist به Spotlight واگذار می‌کند';

  @override
  String get detailSectionGuestAppearances => 'حضور مهمان';

  @override
  String get detailSectionMusicVideos => 'موزیک‌ویدیوها';

  @override
  String get detailSectionPlaylistOrder => 'ترتیب فهرست پخش';

  @override
  String get detailSectionBookGenres => 'ژانرهای کتاب';

  @override
  String get detailSectionPhotoExif => 'جزئیات عکس';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'بعدی: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'امروز';

  @override
  String get upcomingEpisodeTomorrow => 'فردا';

  @override
  String get radarrCalendarRow => 'فیلم‌های پیش‌رو (Radarr)';

  @override
  String get sonarrCalendarRow => 'سریال‌های پیش‌رو (Sonarr)';

  @override
  String get mergedCalendarRow => 'انتشارهای پیش‌رو';

  @override
  String get arrCalendarsRowSubtitle => 'تقویم‌های Radarr و Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'تقویم Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'تقویم Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days روز دیگر',
      one: 'فردا',
      zero: 'امروز',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'سینما';

  @override
  String get calendarReleaseDigital => 'دیجیتال';

  @override
  String get calendarReleasePhysical => 'فیزیکی';

  @override
  String get upcomingCalendars => 'تقویم‌های پیش‌رو';

  @override
  String get upcomingCalendarsDescription =>
      'انتخاب کنید ردیف‌های Radarr و Sonarr چه مواردی را نمایش دهند.';

  @override
  String get radarrCalendarShowCinema => 'نمایش اکران‌های سینمایی پیش‌رو';

  @override
  String get radarrCalendarShowDigital => 'نمایش انتشارهای دیجیتال پیش‌رو';

  @override
  String get radarrCalendarShowPhysical => 'نمایش انتشارهای فیزیکی پیش‌رو';

  @override
  String get calendarShowReleaseDate => 'نمایش تاریخ انتشار در صفحه خانه';

  @override
  String get radarrCalendarHideDownloaded =>
      'پنهان کردن فیلم‌های موجود در سرور';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'نمایش اطلاعات قسمت';

  @override
  String get sonarrCalendarHideDownloaded =>
      'پنهان کردن قسمت‌های موجود در سرور';

  @override
  String get mergeRadarrSonarrCalendars => 'ادغام تقویم‌های Sonarr و Radarr';

  @override
  String get moveUp => 'حرکت به بالا';

  @override
  String get moveDown => 'حرکت به پایین';

  @override
  String get buttonOrderHint =>
      'برای تغییر ترتیب از کلیدهای جهت‌دار استفاده کنید. در کنترل از راه دور، چپ و راست دکمه انتخاب‌شده را جابه‌جا می‌کند. غیرفعال کردن هر مورد آن را به پایین فهرست منتقل می‌کند.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'فقط زمانی نمایش داده می‌شود که در تماشای گروهی هستید';

  @override
  String get orientationLock => 'قفل چرخش صفحه';

  @override
  String get fullscreen => 'تمام‌صفحه';

  @override
  String get audioBehavior => 'رفتار صوتی';

  @override
  String get downmixToStereo => 'پایین میکس به استریو';

  @override
  String get defaultAudioLanguage => 'زبان صوتی پیش فرض';

  @override
  String get fallbackAudioLanguage => 'زبان صوتی جایگزین';

  @override
  String get preferDefaultAudioTrack => 'ترجیح ترک صوتی پیش‌فرض';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'پیش از تطبیق زبان‌ها، مسیری را که در فایل به‌عنوان پیش‌فرض مشخص شده انتخاب کنید.';

  @override
  String get preferAudioDescription => 'ترجیح ترک‌های توضیح صوتی';

  @override
  String get preferAudioDescriptionDescription =>
      'ترک‌های توضیح صوتی به ترک‌های عادی ترجیح داده شوند.';

  @override
  String get autoServerDefault => 'خودکار (پیش‌فرض سرور)';

  @override
  String get english => 'انگلیسی';

  @override
  String get spanish => 'اسپانیایی';

  @override
  String get french => 'فرانسوی';

  @override
  String get german => 'آلمانی';

  @override
  String get italian => 'ایتالیایی';

  @override
  String get portuguese => 'پرتغالی';

  @override
  String get japanese => 'ژاپنی';

  @override
  String get korean => 'کره ای';

  @override
  String get chinese => 'چینی';

  @override
  String get russian => 'روسی';

  @override
  String get arabic => 'عربی';

  @override
  String get hindi => 'هندی';

  @override
  String get dutch => 'هلندی';

  @override
  String get swedish => 'سوئدی';

  @override
  String get norwegian => 'نروژی';

  @override
  String get danish => 'دانمارکی';

  @override
  String get finnish => 'فنلاندی';

  @override
  String get polish => 'لهستانی';

  @override
  String get ac3Passthrough => 'عبور مستقیم AC3';

  @override
  String get dtsPassthrough => 'عبور مستقیم DTS';

  @override
  String get trueHdSupport => 'پشتیبانی TrueHD';

  @override
  String get enableDtsPassthrough =>
      'صدای بیت استریم DTS فقط به AVR. به پشتیبانی گیرنده و مسیر منبع DTS نیاز دارد';

  @override
  String get settingsAudioFallbackCodec => 'کدک بازگشتی صوتی';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'قالب مقصد را برای ترنسکد صدای چندکاناله انتخاب کنید؛ زمانی که جریان منبع قابل پخش مستقیم یا عبور مستقیم نیست.';

  @override
  String get transcodeAudioCodecs => 'کدک‌های صوتی برای بازرمزگذاری';

  @override
  String get transcodeAudioCodecsDescription =>
      'سرور به‌جای ارسال مستقیم، صدای این قالب‌ها را تبدیل می‌کند.';

  @override
  String get settingsAudioFallbackCodecAuto => 'تشخیص خودکار\n(توصیه‌شده)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(پیش‌فرض)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(فقط استریو)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(کارآمد)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(بدون افت کیفیت)';

  @override
  String get settingsMaxAudioChannels => 'حداکثر کانال‌های صوتی';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'حداکثر کانال‌های سیستم صوتی خود را تنظیم کنید. جریان‌های چندکاناله فراتر از این حد داون‌میکس یا ترنسکد می‌شوند.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'تشخیص خودکار\n(پیش‌فرض سخت‌افزار)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 مونو';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 استریو';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 فراگیر';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 چهارکاناله';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 فراگیر';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 فراگیر';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 فراگیر';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 فراگیر';

  @override
  String get settingsAudioPassthroughAdvanced => 'عبور (پیشرفته)';

  @override
  String get settingsAudioCodecPassthrough => 'رمز عبور عبور';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'فقط فرمت هایی را که سینک AVR یا HDMI شما پشتیبانی می کند، فعال کنید.';

  @override
  String get settingsAudioEac3Passthrough => 'عبور مستقیم EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'عبور مستقیم DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'عبور مستقیم DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'عبور';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'نحوه ارسال صدای فراگیر فشرده به تلویزیون یا رسیور.';

  @override
  String get settingsAudioDelayDecoded => 'تأخیر صدا (رمزگشایی‌شده)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'هنگامی که این دستگاه صدا را رمزگشایی می‌کند، روی همه ویدیوها اعمال می‌شود. مقدار منفی صدا را زودتر پخش می‌کند.';

  @override
  String get settingsAudioDelayPassthrough => 'تأخیر صدا (عبور مستقیم)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'هنگامی که صدا به‌صورت عبور مستقیم به تلویزیون یا گیرنده صوتی شما ارسال می‌شود، روی همه ویدیوها اعمال می‌شود. مقدار منفی صدا را زودتر پخش می‌کند.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'غیرفعال (همیشه در این دستگاه رمزگشایی شود)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'خودکار (مطابق با پشتیبانی تشخیص‌داده‌شده دستگاه)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'دستی (فرمت‌ها را در زیر انتخاب کنید)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'دستگاه Apple شما به‌طور خودکار تصمیم می‌گیرد کدام صدا بدون تغییر به گیرنده صوتی ارسال شود. DTS و TrueHD همیشه ابتدا روی دستگاه رمزگشایی می‌شوند.';

  @override
  String get settingsAudioPassthroughOutput => 'خروجی عبور مستقیم';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'تعیین می‌کند چه بخشی جریان بیت را برای اتصال HDMI بسته‌بندی کند. اگر عبور مستقیم در این دستگاه بی‌صدا است یا اختلال دارد، بسته‌بندی برنامه را امتحان کنید.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'خودکار، بسته‌بندی سیستم (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'بسته‌بندی برنامه (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'برنامه (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'بسته‌بندی برنامه فقط برای TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'برنامه (فقط TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'با بیشتر تلویزیون‌ها و گیرنده‌ها سازگار است. از اینجا شروع کنید.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'اگر عبور مستقیم با حالت خودکار بی‌صدا است یا اختلال دارد، این گزینه را امتحان کنید.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'اگر TrueHD در حالت خودکار بدون Atmos پخش می‌شود، اما فرمت‌های دیگر با بسته‌بندی برنامه اجرا نمی‌شوند، این گزینه را امتحان کنید.';

  @override
  String get settingsAudioPassthroughFallback => 'رمزگشایی عبور مستقیم بی‌صدا';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'اگر خروجی نتواند مسیر عبور مستقیم را پخش کند و بی‌صدا بماند، آن را روی همین دستگاه رمزگشایی کنید.';

  @override
  String get settingsDownmixToStereoDescription =>
      'ترکیب تمام صدای رمزگشایی‌شده به دو کانال.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'ارسال بیت‌استریم E-AC-3، شامل Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'ارسال بیت‌استریم DTS-HD، شامل DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'ارسال بیت‌استریم TrueHD، شامل Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'عبور مستقیم TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'قابلیت های صوتی شناسایی شده';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'هنوز عکس فوری قابلیت زمان اجرا در دسترس نیست.';

  @override
  String get settingsAudioRouteLabel => 'مسیر';

  @override
  String get settingsAudioDecodeLabel => 'رمزگشایی';

  @override
  String get settingsAudioPassthroughLabel => 'عبور';

  @override
  String get settingsAudioHdRoute => 'مسیر صوتی HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'بلوتوث';

  @override
  String get settingsAudioRouteSpeaker => 'بلندگو';

  @override
  String get settingsAudioRouteHeadphones => 'هدفون';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count کانال PCM';
  }

  @override
  String get nightMode => 'حالت شب';

  @override
  String get compressDynamicRange => 'فشرده سازی محدوده دینامیکی';

  @override
  String get advancedMpv => 'پیشرفته mpv';

  @override
  String get enableCustomMpvConf => 'سفارشی mpv.conf را فعال کنید';

  @override
  String get applyMpvConfBeforePlayback =>
      'قبل از شروع پخش، یک mpv.conf مشخص شده توسط کاربر را اعمال کنید';

  @override
  String get unsafeAdvancedMpvOptions => 'گزینه های پیشرفته ناامن mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'به مجموعه گسترده‌تری از گزینه‌های mpv اجازه دهید. ممکن است رفتار پخش را خراب کند.';

  @override
  String get hardwareDecoding => 'رمزگشایی سخت افزاری';

  @override
  String get hardwareDecodingSubtitle =>
      'ممکن است عملکرد را بهبود بخشد، اما می‌تواند باعث مشکلات پخش در برخی دستگاه‌ها شود.';

  @override
  String get nextUpAndQueuing => 'بعدی و صف';

  @override
  String get nextUpDisplay => 'نمایش بعدی بعدی';

  @override
  String get extended => 'تمدید شد';

  @override
  String get minimal => 'حداقل';

  @override
  String get nextUpTimeout => 'مهلت زمانی بعدی به بالا';

  @override
  String secondsValue(int value) {
    return '$value ثانیه';
  }

  @override
  String get mediaQueuing => 'صف رسانه ها';

  @override
  String get autoQueueNextEpisodes => 'صف خودکار قسمت های بعدی';

  @override
  String get stillWatchingPrompt => 'هنوز در حال تماشای اعلان';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'بعد از قسمت‌های $episodes / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'رزومه و رد شدن';

  @override
  String get resumeRewind => 'از سرگیری به عقب';

  @override
  String get unpauseRewind => 'لغو مکث به عقب';

  @override
  String get fiveSeconds => '5 ثانیه';

  @override
  String get tenSeconds => '10 ثانیه';

  @override
  String get fifteenSeconds => '15 ثانیه';

  @override
  String get thirtySeconds => '30 ثانیه';

  @override
  String get skipBackLength => 'رد شدن از طول پشت';

  @override
  String get skipForwardLength => 'از طول به جلو پرش کنید';

  @override
  String get customMpvConfPath => 'مسیر سفارشی mpv.conf';

  @override
  String get notSetMpvConf =>
      'تنظیم نشده است. Moonfin یک mpv.conf پیش‌فرض را در پوشه‌های برنامه/داده امتحان می‌کند.';

  @override
  String get selectMpvConf => 'mpv.conf را انتخاب کنید';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'تنظیمات سبک (اندازه، رنگ، افست) برای زیرنویس‌های متنی (SRT، VTT، TTML) اعمال می‌شود. زیرنویس‌های ASS/SSA از استایل تعبیه‌شده خود استفاده می‌کنند مگر اینکه «ASS/SSA Direct Play» خاموش باشد. زیرنویس‌های بیت مپ (PGS، DVB، VobSub) قابل تغییر نیستند.';

  @override
  String get defaultSubtitleLanguage => 'زبان پیش‌فرض زیرنویس';

  @override
  String get subtitleDownloadLanguages => 'زبان‌های دانلود زیرنویس';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'زبان‌هایی که هنگام دانلود زیرنویس جستجو می‌شوند، حداکثر 5 زبان. حالت خودکار یک زبان را بر اساس زبان پیش‌فرض زیرنویس یا ویدیو جستجو می‌کند.';

  @override
  String get preferredSecondarySubtitleLanguage => 'زبان ترجیحی زیرنویس دوم';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'نمایش هم‌زمان یک مسیر زیرنویس دوم. پس از فعال شدن، منوی زیرنویس ابتدا از شما می‌پرسد مسیر اصلی را می‌خواهید یا ثانویه';

  @override
  String get defaultToNoSubtitles => 'پیش‌فرض بدون زیرنویس است';

  @override
  String get turnOffSubtitlesByDefault =>
      'زیرنویس را به طور پیش فرض خاموش کنید';

  @override
  String get subtitleSize => 'اندازه زیرنویس';

  @override
  String get primarySubtitleSlot => 'مسیر اصلی';

  @override
  String get secondarySubtitleSlot => 'مسیر فرعی';

  @override
  String get secondarySubtitleTrack => 'زیرنویس ثانویه';

  @override
  String get secondaryDelayAdjustment => 'تنظیم تأخیر زیرنویس فرعی';

  @override
  String decreaseValue(String setting) {
    return 'کاهش $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'افزایش $setting';
  }

  @override
  String get textFillColor => 'رنگ پر کردن متن';

  @override
  String get backgroundColor => 'رنگ پس زمینه';

  @override
  String get textStrokeColor => 'رنگ ضربه ای متن';

  @override
  String get subtitleCustomization => 'سفارشی سازی زیرنویس';

  @override
  String get subtitleCustomizationDescription => 'ظاهر زیرنویس را سفارشی کنید';

  @override
  String get subtitleMode => 'حالت زیرنویس';

  @override
  String get subtitleModeFlagged => 'نشان‌دار';

  @override
  String get subtitleModeAlways => 'همیشه';

  @override
  String get subtitleModeForeign => 'زبان خارجی';

  @override
  String get subtitleModeForced => 'اجباری';

  @override
  String get subtitleModeFlaggedDescription =>
      'ترک‌هایی را پخش می‌کند که در فراداده فایل رسانه به‌عنوان «پیش‌فرض» یا «اجباری» نشان‌گذاری شده‌اند.';

  @override
  String get subtitleModeAlwaysDescription =>
      'هر بار که ویدیویی شروع می‌شود، زیرنویس‌ها را به‌طور خودکار بارگذاری و نمایش می‌دهد.';

  @override
  String get subtitleModeForeignDescription =>
      'اگر ترک صوتی پیش‌فرض به زبان خارجی باشد، زیرنویس‌ها را به‌طور خودکار روشن می‌کند.';

  @override
  String get subtitleModeForcedDescription =>
      'فقط زیرنویس‌هایی را بارگذاری می‌کند که صراحتاً با نشان فراداده «اجباری» برچسب خورده‌اند.';

  @override
  String get subtitleModeNoneDescription =>
      'بارگذاری خودکار زیرنویس را کاملاً غیرفعال می‌کند.';

  @override
  String get fallbackSubtitleLanguage => 'زبان زیرنویس جایگزین';

  @override
  String get subtitleStream => 'جریان زیرنویس';

  @override
  String get subtitlePreviewText => 'روباه قهوه ای سریع از روی سگ تنبل می پرد';

  @override
  String get verticalOffset => 'افست عمودی';

  @override
  String get pgsDirectPlay => 'پخش مستقیم PGS';

  @override
  String get directPlayPgsSubtitles => 'پخش مستقیم زیرنویس PGS';

  @override
  String get assSsaDirectPlay => 'پخش مستقیم ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles => 'پخش مستقیم زیرنویس ASS/SSA';

  @override
  String get white => 'سفید';

  @override
  String get black => 'مشکی';

  @override
  String get yellow => 'زرد';

  @override
  String get green => 'سبز';

  @override
  String get cyan => 'فیروزه ای';

  @override
  String get red => 'قرمز';

  @override
  String get transparent => 'شفاف';

  @override
  String get semiTransparentBlack => 'مشکی نیمه شفاف';

  @override
  String get semiTransparentWhite => 'سفید نیمه‌شفاف';

  @override
  String get lightGray => 'خاکستری روشن';

  @override
  String get darkGray => 'خاکستری تیره';

  @override
  String get blue => 'آبی';

  @override
  String get magenta => 'سرخابی';

  @override
  String get global => 'جهانی';

  @override
  String get desktop => 'دسکتاپ';

  @override
  String get mobile => 'موبایل';

  @override
  String get tv => 'تلویزیون';

  @override
  String loadedProfileSettings(String profile) {
    return 'تنظیمات نمایه $profile بارگیری شد.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'تنظیمات نمایه $profile بارگیری نشد.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'تنظیمات محلی را با نمایه $profile همگام‌سازی کرد.';
  }

  @override
  String get syncing => 'در حال همگام سازی...';

  @override
  String resetProfileTitle(String profile) {
    return 'بازنشانی $profile؟';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'این کار پروفایل $profile را از سرور حذف می‌کند و همه تنظیمات همگام‌سازی‌شده در این دستگاه را به پیش‌فرض بازمی‌گرداند.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'این کار همه پروفایل‌های ذخیره‌شده را از سرور حذف می‌کند و همه تنظیمات همگام‌سازی‌شده در این دستگاه را به پیش‌فرض بازمی‌گرداند.';

  @override
  String profileReset(String profile) {
    return 'پروفایل $profile به پیش‌فرض بازنشانی شد.';
  }

  @override
  String get resetRatingsTitle => 'بازنشانی امتیازها؟';

  @override
  String get resetRatingsDescription =>
      'این کار همه تنظیمات امتیازها را به پیش‌فرض بازمی‌گرداند، از جمله منابعی که نمایش داده می‌شوند و ترتیب نمایش آن‌ها.';

  @override
  String get ratingsReset => 'تنظیمات امتیازها به پیش‌فرض بازنشانی شد.';

  @override
  String failedToResetProfile(String profile) {
    return 'بازنشانی پروفایل $profile ناموفق بود.';
  }

  @override
  String get profileSyncHidden => 'همگام سازی نمایه پنهان شد';

  @override
  String get enablePluginSyncDescription =>
      'همگام‌سازی پلاگین سرور را در تنظیمات افزونه فعال کنید تا کنترل‌های نمایه را در اینجا نشان دهید.';

  @override
  String get quality => 'کیفیت';

  @override
  String get defaultDownloadQuality => 'کیفیت دانلود پیش فرض';

  @override
  String get network => 'شبکه';

  @override
  String get wifiOnlyDownloads => 'دانلودهای فقط وای فای';

  @override
  String get tvOfflineDownloads => 'فعال‌سازی دانلود آفلاین';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'نمایش گزینه‌های دانلود در صفحه هر مورد';

  @override
  String get reportDownloadsActivity => 'نمایش دانلودها در سرور';

  @override
  String get reportDownloadsActivitySubtitle =>
      'به مدیر سرور اجازه دهید دانلودهای ترنسکدشده شما را در داشبورد ببیند';

  @override
  String get onlyDownloadOnWifi => 'دانلود فقط زمانی که به WiFi متصل است';

  @override
  String get storage => 'ذخیره سازی';

  @override
  String get storageUsed => 'ذخیره سازی استفاده شده';

  @override
  String get manage => 'مدیریت کنید';

  @override
  String get calculating => 'در حال محاسبه...';

  @override
  String get downloadLocation => 'مکان دانلود';

  @override
  String get defaultLabel => 'پیش فرض';

  @override
  String get sdCard => 'کارت SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android فقط به Moonfin اجازه می‌دهد در پوشه‌های خودش بنویسد و این دستگاه حافظه جداشدنی ندارد. برای ذخیره دانلودها در محلی قابل دسترس برای برنامه‌های دیگر، گزینه «ذخیره در پوشه دانلودها» در بالا را فعال کنید.';

  @override
  String get saveToDownloadsFolder => 'در پوشه Downloads ذخیره کنید';

  @override
  String get downloadsVisibleToOtherApps =>
      'دانلودها/Moonfin — قابل مشاهده برای سایر برنامه ها';

  @override
  String get dangerZone => 'منطقه خطر';

  @override
  String get clearAllDownloads => 'پاک کردن همه دانلودها';

  @override
  String get original => 'اصل';

  @override
  String get changeDownloadLocation => 'مکان دانلود را تغییر دهید';

  @override
  String get changeDownloadLocationDescription =>
      'دانلودهای جدید در پوشه انتخابی ذخیره خواهند شد. دانلودهای موجود در مکان فعلی خود باقی می مانند و می توانند از تنظیمات فضای ذخیره سازی مدیریت شوند.';

  @override
  String get confirm => 'تایید کنید';

  @override
  String get cannotWriteToFolder =>
      'نمی توان در پوشه انتخابی نوشت. لطفاً مکان دیگری را انتخاب کنید یا اجازه ذخیره سازی بدهید.';

  @override
  String get saveToDownloadsFolderQuestion => 'در پوشه دانلودها ذخیره شود؟';

  @override
  String get saveToDownloadsFolderDescription =>
      'رسانه دانلود شده در Downloads/Moonfin در دستگاه شما ذخیره خواهد شد. این فایل ها برای سایر برنامه ها مانند گالری یا پخش کننده موسیقی شما قابل مشاهده خواهند بود.\n\nدانلودهای موجود در مکان فعلی خود باقی خواهند ماند.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'در حال بازرمزگذاری: زمان باقی‌مانده در دسترس نیست';

  @override
  String get enable => 'فعال کردن';

  @override
  String get clearAllDownloadsWarning =>
      'این کار همه رسانه های دانلود شده را حذف می کند و قابل واگرد نیست.';

  @override
  String get clearAll => 'پاک کردن همه';

  @override
  String get navigationStyle => 'سبک ناوبری';

  @override
  String get topBar => 'نوار بالا';

  @override
  String get leftSidebar => 'نوار کناری سمت چپ';

  @override
  String get showShuffleButton => 'نمایش دکمه زدن';

  @override
  String get showGenresButton => 'دکمه نمایش ژانرها';

  @override
  String get showFavoritesButton => 'دکمه نمایش موارد دلخواه';

  @override
  String get showLiveTvButton => 'نمایش دکمه تلویزیون زنده';

  @override
  String get showDownloadsButton => 'نمایش دکمه دانلودها';

  @override
  String get showLibrariesInButton => 'نمایش کتابخانه ها در نوار ابزار';

  @override
  String get showLibrariesIndividually => 'نمایش جداگانه کتابخانه‌ها';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'نمایش هر کتابخانه به‌صورت دکمه مجزا در نوار پیمایش به‌جای منوی کتابخانه‌ها';

  @override
  String get navbarAlwaysExpanded => 'همیشه نمایش برچسب‌های نوار ناوبری';

  @override
  String get showSeerrButton => 'نمایش دکمه Seerr';

  @override
  String get navbarOpacity => 'کدورت نوار ناوبری';

  @override
  String get navbarColor => 'رنگ نوار ناوبری';

  @override
  String get mediaBarOverlayColor => 'رنگ لایه رویی';

  @override
  String get mediaBarOverlayOpacity => 'کدری لایه رویی';

  @override
  String get gray => 'خاکستری';

  @override
  String get darkBlue => 'آبی تیره';

  @override
  String get purple => 'بنفش';

  @override
  String get teal => 'آبی رنگ';

  @override
  String get navy => 'نیروی دریایی';

  @override
  String get charcoal => 'زغال چوب';

  @override
  String get brown => 'قهوه ای';

  @override
  String get darkRed => 'قرمز تیره';

  @override
  String get darkGreen => 'سبز تیره';

  @override
  String get slate => 'تخته سنگ';

  @override
  String get indigo => 'نیل';

  @override
  String get libraryDisplay => 'نمایش کتابخانه';

  @override
  String get posterLabel => 'پوستر';

  @override
  String get thumbnailLabel => 'تصویر کوچک';

  @override
  String get bannerLabel => 'بنر';

  @override
  String get overridePerLibrarySettings => 'لغو تنظیمات هر کتابخانه';

  @override
  String get applyImageTypeToAllLibraries =>
      'نوع تصویر را برای همه کتابخانه ها اعمال کنید';

  @override
  String get multiServerLibraries => 'کتابخانه های چند سروری';

  @override
  String get showLibrariesFromAllServers =>
      'نمایش کتابخانه ها از همه سرورهای متصل';

  @override
  String get mergeLibrariesByType => 'ادغام کتابخانه‌های فیلم و سریال';

  @override
  String get mergeLibrariesByTypeDescription =>
      'وقتی کتابخانه‌های چندسروره فعال باشد، برای همه سرورها یک کتابخانه فیلم‌ها و یک کتابخانه سریال‌ها نمایش داده می‌شود. عنوانی که در چند سرور وجود دارد، فقط یک‌بار فهرست می‌شود.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'در $count سرور',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'روی $servers تغییر نکرد';
  }

  @override
  String get recentlyAddedAndReleased => 'به‌تازگی اضافه‌شده و منتشرشده';

  @override
  String get hideWatchedInRecentRows => 'پنهان کردن تماشاشده‌ها';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'پنهان کردن محتوای تماشاشده در ردیف‌های به‌تازگی اضافه‌شده و به‌تازگی منتشرشده صفحه خانه.';

  @override
  String get mergeRecentRowsByType => 'ادغام ردیف‌های اخیر بر اساس نوع';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'ترکیب کتابخانه‌های مجزای هم‌نوع برای ردیف‌های «اخیراً اضافه‌شده» و «اخیراً منتشرشده» در خانه.';

  @override
  String get libraryView => 'نمای کتابخانه';

  @override
  String get libraryStyle => 'سبک کتابخانه ویدیو';

  @override
  String get libraryStyleDescription =>
      'کلاسیک همان سربرگ اصلی با دکمه‌های آیکونی است. مدرن، جستجو و دکمه‌های برچسب‌دار مرتب‌سازی، گروه‌بندی و فیلتر را در یک نوار قرار می‌دهد. چسبیده، کنترل‌ها و حروف را به یک پنل کناری منتقل می‌کند.';

  @override
  String get libraryStyleDescriptionPhone =>
      'کلاسیک همان سربرگ اصلی با دکمه‌های آیکونی است. مدرن، گزینه‌های برچسب‌دار مرتب‌سازی، گروه‌بندی و فیلتر را زیر جستجو اضافه می‌کند. چسبیده، کنترل‌ها را در نواری در پایین صفحه نگه می‌دارد.';

  @override
  String get libraryStyleClassic => 'کلاسیک';

  @override
  String get libraryStyleModern => 'مدرن';

  @override
  String get libraryStyleDocked => 'ثابت در پایین';

  @override
  String get bookLibraryStyle => 'سبک کتابخانه کتاب‌ها';

  @override
  String get bookLibraryStyleDescription =>
      '«کلاسیک» قفسه‌های اصلی زیر یک عنوان ویژه است. «اتاق مطالعه» کتاب‌هایی را که در حال خواندنشان هستید روی کارت‌های بزرگ در صدر قرار می‌دهد. «کتاب‌فروشی» کل کتابخانه را در یک شبکه مرور می‌کند.';

  @override
  String get bookLibraryStyleClassic => 'کلاسیک';

  @override
  String get bookLibraryStyleReadingRoom => 'اتاق مطالعه';

  @override
  String get bookLibraryStyleBookstore => 'کتاب‌فروشی';

  @override
  String get musicLibraryStyle => 'سبک کتابخانه موسیقی';

  @override
  String get musicLibraryStyleDescription =>
      '«کلاسیک» ردیف‌های اصلی زیر کارت «ادامه سریع» است. «دسترسی سریع» با شبکه‌ای از آلبوم‌ها و فهرست‌های پخش اخیر شما شروع می‌شود. «فراگیر» با آلبومی که در حال گوش دادن به آن هستید آغاز می‌شود.';

  @override
  String get musicLibraryStyleClassic => 'کلاسیک';

  @override
  String get musicLibraryStyleQuickAccess => 'دسترسی سریع';

  @override
  String get musicLibraryStyleImmersive => 'فراگیر';

  @override
  String get jumpBackIn => 'ادامه گوش دادن';

  @override
  String get yourPlaylists => 'فهرست‌های پخش شما';

  @override
  String get fromThisAlbum => 'از این آلبوم';

  @override
  String get searchMusic => 'جستجوی موسیقی';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجموعه',
      one: '1 مجموعه',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count مورد در حال انجام';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مشاهده همه $count عنوان',
      one: 'مشاهده 1 عنوان',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'جستجوی کتاب‌ها';

  @override
  String get libraryShowLabel => 'نمایش';

  @override
  String get libraryAToZ => 'A تا Z';

  @override
  String get libraryJumpToLetter => 'رفتن به حرف';

  @override
  String get groupItemsIntoCollections => 'گروه‌بندی موارد در مجموعه‌ها';

  @override
  String get hideCollectionAssociatedItems =>
      'پنهان کردن موارد کتابخانه مرتبط با مجموعه هنگام مرور کتابخانه‌ها';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'اطلاعیه گروه‌بندی کتابخانه';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'برای استفاده از این تنظیم، لطفاً مطمئن شوید تنظیمات کتابخانه‌ای «گروه‌بندی فیلم‌ها در مجموعه‌ها» و/یا «گروه‌بندی سریال‌ها در مجموعه‌ها» در بخش تنظیمات نمایش کتابخانه، روی سرور Jellyfin یا Emby شما فعال باشند.';

  @override
  String get libraryVisibility => 'قابلیت مشاهده کتابخانه';

  @override
  String get libraryVisibilityDescription =>
      'قابلیت مشاهده صفحه اصلی در هر کتابخانه را تغییر دهید. برای اعمال تغییرات Moonfin را مجددا راه اندازی کنید.';

  @override
  String get showInNavigation => 'نمایش در ناوبری';

  @override
  String get showInLatestMedia => 'نمایش در آخرین رسانه';

  @override
  String get libraryOrder => 'ترتیب کتابخانه‌ها';

  @override
  String get libraryOrderSubtitle => 'ترتیب کتابخانه‌های خود را انتخاب کنید';

  @override
  String get libraryOrderDescription =>
      'کتابخانه‌های شما به این ترتیب در «رسانه‌های من»، ردیف‌های تازه‌افزوده‌شده و نوار ناوبری نمایش داده می‌شوند. این ترتیب در حساب سرور شما ذخیره می‌شود تا برنامه‌های دیگری که وارد آن‌ها می‌شوید نیز از آن استفاده کنند.';

  @override
  String get libraryOrderTvHint =>
      'برای جابه‌جایی کتابخانه انتخاب‌شده، چپ یا راست را فشار دهید.';

  @override
  String get libraryOrderSaveFailed => 'ذخیره ترتیب کتابخانه‌ها ممکن نشد';

  @override
  String get sourceLibraries => 'کتابخانه های منبع';

  @override
  String get sourceCollections => 'مجموعه های منبع';

  @override
  String get excludedGenres => 'ژانرهای حذف شده';

  @override
  String get selectAll => 'همه را انتخاب کنید';

  @override
  String itemsSelected(int count) {
    return '$count انتخاب شد';
  }

  @override
  String get mediaBar => 'نوار رسانه';

  @override
  String get mediaSources => 'منابع رسانه ای';

  @override
  String get behavior => 'رفتار';

  @override
  String get seconds => 'ثانیه';

  @override
  String get mediaBarMode => 'سبک نوار رسانه';

  @override
  String get mediaBarModeDescription =>
      'از بین سبک‌های مختلف نوار رسانه انتخاب کنید، یا نوار رسانه را خاموش کنید';

  @override
  String get peekHomeRows => 'نمایش بخشی از ردیف‌های خانه';

  @override
  String get peekHomeRowsDescription =>
      'نمایش نیمه بالایی ردیف اول در پایین نوار رسانه';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'خاموش';

  @override
  String get mediaBarModeBookshelf => 'قفسه کتاب';

  @override
  String get mediaBarModeGallery => 'گالری';

  @override
  String get mediaBarModeBanner => 'بنر';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'نوار رسانه را فعال کنید';

  @override
  String get showFeaturedContentSlideshow => 'نمایش اسلاید محتوای ویژه در خانه';

  @override
  String get contentType => 'نوع محتوا';

  @override
  String get mediaBarSourceType => 'منبع';

  @override
  String get mediaBarSourceRandom => 'تصادفی';

  @override
  String get mediaBarSortOrder => 'ترتیب مرتب‌سازی';

  @override
  String get mediaBarSortOrderDescription =>
      'ترتیب نمایش اسلایدهای انتخاب‌شده در نوار رسانه';

  @override
  String get mediaBarSortDefault => 'پیش‌فرض منبع';

  @override
  String get mediaBarSortRandom => 'تصادفی';

  @override
  String get mediaBarSortDateAddedNewest => 'تاریخ افزودن (جدیدترین اول)';

  @override
  String get mediaBarSortDateAddedOldest => 'تاریخ افزودن (قدیمی‌ترین اول)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'تاریخ انتشار (جدیدترین به قدیمی‌ترین)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'تاریخ انتشار (قدیمی‌ترین به جدیدترین)';

  @override
  String get mediaBarNewReleaseBanner => 'بنر انتشار جدید';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'مدت‌زمانی که یک قسمت پس از پخش همچنان جدید محسوب می‌شود.';

  @override
  String get mediaBarNewSeries => 'سریال جدید';

  @override
  String get mediaBarNewSeason => 'فصل جدید';

  @override
  String get mediaBarNewEpisode => 'قسمت جدید';

  @override
  String get mediaBarNewEpisodes => 'قسمت‌های جدید';

  @override
  String get mediaBarNewMovie => 'فیلم جدید';

  @override
  String get mediaBarNewReleasesSection => 'انتشارهای جدید';

  @override
  String get mediaBarSourceNewReleasesAll => 'انتشارهای جدید';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'برچسب‌گذاری سریال‌ها، فصل‌ها، قسمت‌ها و فیلم‌های جدید.';

  @override
  String get mediaBarNewReleaseKinds => 'برچسب‌ها';

  @override
  String get mediaBarNewEpisodeDays => 'بازه قسمت جدید';

  @override
  String get mediaBarNewMovieDays => 'بازه فیلم جدید';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'مدت‌زمانی که یک فیلم پس از انتشار، جدید باقی می‌ماند. فیلم‌های سینمایی معمولاً مدتی پس از انتشار به سرورها می‌رسند، بنابراین این بازه را طولانی‌تر از قسمت‌ها در نظر بگیرید.';

  @override
  String get mediaBarNewMovieDetail => 'نمایش شعار فیلم';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'زیر «فیلم جدید»، شعار فیلم نمایش داده می‌شود. اگر شعاری وجود نداشته باشد، برچسب به‌تنهایی نمایش داده می‌شود.';

  @override
  String get mediaBarFollowedFirst => 'سریال‌های دنبال‌شده در ابتدا';

  @override
  String get mediaBarFollowedFirstDescription =>
      'سریال‌هایی که شروع کرده‌اید یا به‌عنوان علاقه‌مندی علامت زده‌اید در ابتدا قرار می‌گیرند.';

  @override
  String get moviesAndTvShows => 'فیلم‌ها و نمایش‌های تلویزیونی';

  @override
  String get moviesOnly => 'فقط فیلم';

  @override
  String get tvShowsOnly => 'فقط برنامه های تلویزیونی';

  @override
  String get itemCount => 'تعداد آیتم ها';

  @override
  String get noneSelected => 'هیچ کدام انتخاب نشد';

  @override
  String get noneExcluded => 'هیچ کدام مستثنی نشده است';

  @override
  String get autoAdvance => 'پیشروی خودکار';

  @override
  String get autoAdvanceSlides => 'به صورت خودکار به اسلاید بعدی بروید';

  @override
  String get autoAdvanceInterval => 'فاصله پیشروی خودکار';

  @override
  String get trailerPreview => 'پیش نمایش تریلر';

  @override
  String get autoPlayTrailers =>
      'پخش خودکار تریلرها در نوار رسانه بعد از 3 ثانیه';

  @override
  String get trailerAudio => 'صدای تریلر';

  @override
  String get enableTrailerAudio => 'فعال کردن صدا برای تریلرها در نوار رسانه';

  @override
  String get trailerVolume => 'میزان صدای تریلر';

  @override
  String get trailerVolumeDescription => 'میزان صدای پخش تریلرها در نوار رسانه';

  @override
  String get trailerCaptions => 'زیرنویس تریلر';

  @override
  String get trailerCaptionsDescription => 'نمایش زیرنویس در تریلرهای YouTube';

  @override
  String get episodePreview => 'پیش نمایش قسمت';

  @override
  String get mediaPreview => 'پیش نمایش رسانه';

  @override
  String get episodePreviewDescription =>
      'یک پیش‌نمایش درون خطی 30 ثانیه‌ای روی کارت‌های متمرکز، شناور شده یا فشار داده شده طولانی پخش کنید.';

  @override
  String get mediaPreviewDescription =>
      'یک پیش‌نمایش درون خطی 30 ثانیه‌ای روی کارت‌های متمرکز، شناور شده یا فشار داده شده طولانی پخش کنید.';

  @override
  String get previewAudio => 'پیش نمایش صدا';

  @override
  String get enablePreviewAudio =>
      'صدا را برای پیش‌نمایش تریلر و قسمت فعال کنید';

  @override
  String get previewVolume => 'صدای پیش‌نمایش';

  @override
  String get previewVolumeDescription =>
      'میزان بلندی صدای پیش‌نمایش‌ها روی کارت‌ها';

  @override
  String get latestMedia => 'آخرین رسانه';

  @override
  String get recentlyReleased => 'به تازگی منتشر شده است';

  @override
  String get recentlyReleasedSeriesType =>
      'مرتب‌سازی سریال‌های تازه‌منتشرشده بر اساس';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'مرتب‌سازی ردیف‌های سریال‌های به‌تازگی منتشرشده در خانه بر اساس تاریخ پخش سریال، آخرین فصل یا آخرین قسمت';

  @override
  String get myMedia => 'رسانه من';

  @override
  String get myMediaSmall => 'رسانه من (کوچک)';

  @override
  String get continueWatching => 'به تماشای ادامه دهید';

  @override
  String get resumeAudio => 'از سرگیری صدا';

  @override
  String get resumeBooks => 'کتاب های رزومه';

  @override
  String get activeRecordings => 'ضبط های فعال';

  @override
  String get playlists => 'لیست های پخش';

  @override
  String get liveTV => 'تلویزیون زنده';

  @override
  String get favoriteChannels => 'کانال‌های مورد علاقه';

  @override
  String get resetToDefaults => 'به حالت پیش فرض بازنشانی کنید';

  @override
  String get homeRowPosterSize => 'اندازه پوستر ردیف خانه';

  @override
  String get configureImageTypeForEachRow =>
      'نوع تصویر را برای هر ردیف اصلی فعال پیکربندی کنید';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Continue Watching و Next Up را ادغام کنید';

  @override
  String get combineBothRows => 'هر دو ردیف را در یک بخش خانه ترکیب کنید';

  @override
  String get continueWatchingDefaultAction => 'اقدام پیش‌فرض';

  @override
  String get continueWatchingDefaultActionDescription =>
      'عملکرد هنگام انتخاب یک مورد از ادامه تماشا یا پخش بعدی';

  @override
  String get goToDetailsScreen => 'رفتن به جزئیات';

  @override
  String get playImmediately => 'پخش فوری';

  @override
  String get nextUpMaxDays => 'حداکثر روزها در پخش بعدی';

  @override
  String get nextUpMaxDaysDescription =>
      'مدت باقی ماندن یک سریال در پخش بعدی پس از آخرین تماشا';

  @override
  String daysValue(int days) {
    return '$days روز';
  }

  @override
  String get fullScreenRows => 'ردیف‌های گسترده صفحه اصلی';

  @override
  String get fullScreenRowsDescription =>
      'محدود کردن ردیف‌های صفحه اصلی به 1 ردیف در هر صفحه';

  @override
  String get homeRowsPadding => 'فاصله ردیف‌ها';

  @override
  String get homeRowsPaddingDescription =>
      'سفارشی‌سازی فاصله بین ردیف‌های صفحه خانه';

  @override
  String get homeRowsPaddingClassic => 'فاصله ردیف‌های کلاسیک';

  @override
  String get homeRowsPaddingModern => 'فاصله ردیف‌های مدرن';

  @override
  String get homeRowsGenresAndStudios => 'ژانرها و استودیوها';

  @override
  String get homeRowsExternalLists => 'فهرست‌های خارجی';

  @override
  String get homeRowsStreamingServices => 'سرویس‌های استریم';

  @override
  String get perRowSettings => 'تنظیمات هر ردیف';

  @override
  String get autoLogin => 'ورود خودکار';

  @override
  String get lastUser => 'آخرین کاربر';

  @override
  String get currentUser => 'کاربر فعلی';

  @override
  String get alwaysAuthenticate => 'همیشه احراز هویت';

  @override
  String get requirePasswordWithToken =>
      'نیاز به رمز عبور حتی با رمز ذخیره شده';

  @override
  String get confirmExit => 'خروج را تایید کنید';

  @override
  String get showConfirmationBeforeExiting => 'قبل از خروج تأیید را نشان دهید';

  @override
  String get blockContentWithRatings =>
      'مسدود کردن محتوای دارای رتبه‌بندی زیر:';

  @override
  String get noContentRatingsFound =>
      'هنوز هیچ رتبه بندی محتوایی در این سرور پیدا نشده است.';

  @override
  String get couldNotLoadServerRatings =>
      'رتبه‌بندی‌های سرور بارگیری نشد. نمایش فقط رتبه بندی های ذخیره شده';

  @override
  String get couldNotRefreshRatings =>
      'رتبه‌بندی‌ها از سرور بازخوانی نشد. نمایش رتبه بندی های ذخیره شده';

  @override
  String get enablePinCode => 'کد پین را فعال کنید';

  @override
  String get pinSynced => 'PIN همگام‌سازی شد';

  @override
  String get pinResetFailed =>
      'امکان پاک کردن PIN روی سرور وجود نداشت. اگر هنوز تنظیم شده است، از مدیر سرور بخواهید آن را حذف کند.';

  @override
  String get requirePinToAccess =>
      'برای دسترسی به حساب خود به یک پین نیاز دارید';

  @override
  String get changePin => 'پین را تغییر دهید';

  @override
  String get setNewPinCode => 'یک کد پین جدید تنظیم کنید';

  @override
  String get removePin => 'پین را بردارید';

  @override
  String get removePinProtection => 'حفاظت کد پین را بردارید';

  @override
  String get screensaver => 'محافظ صفحه نمایش';

  @override
  String get inAppScreensaver => 'محافظ صفحه نمایش درون برنامه ای';

  @override
  String get enableBuiltInScreensaver => 'محافظ صفحه نمایش داخلی را فعال کنید';

  @override
  String get mode => 'حالت';

  @override
  String get libraryArt => 'هنر کتابخانه';

  @override
  String get logo => 'لوگو';

  @override
  String get clock => 'ساعت';

  @override
  String get timeout => 'تایم اوت';

  @override
  String minutesShort(int minutes) {
    return '$minutes دقیقه';
  }

  @override
  String get dimmingLevel => 'سطح کم نور';

  @override
  String get screensaverDuringAudio => 'نمایش هنگام موسیقی و کتاب صوتی';

  @override
  String get screensaverDuringAudioDescription =>
      'اجازه می‌دهد محافظ صفحه هنگام پخش صدا شروع شود تا تصویر کاور ساعت‌ها روی صفحه ثابت نماند.';

  @override
  String get sleepAfterIdle => 'اجازه خواب تلویزیون پس از';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'پس از این مدت بدون فشردن دکمه، Moonfin بسته می‌شود تا محافظ صفحه و تایمر خواب خود تلویزیون فعال شوند. محتوای در حال مکث ابتدا متوقف می‌شود تا نقطه ادامه پخش آن حفظ شود.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'پس از این مدت بدون فشردن دکمه، صفحه به محافظ صفحه و تنظیمات خواب خود Apple TV واگذار می‌شود. Moonfin باز می‌ماند تا دقیقاً از همان جایی که رها کرده‌اید ادامه دهید.';

  @override
  String get maxAgeRating => 'حداکثر رده سنی';

  @override
  String get any => 'هر';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'نیاز به رتبه بندی سنی';

  @override
  String get onlyShowRatedContent => 'فقط محتوای دارای رتبه را نشان دهید';

  @override
  String get displayClockDuringScreensaver =>
      'نمایش ساعت در حین محافظ صفحه نمایش';

  @override
  String get clockModeStatic => 'ثابت';

  @override
  String get clockModeBouncing => 'متحرک';

  @override
  String get screensaverGeneralSettings => 'تنظیمات عمومی';

  @override
  String get screensaverVisualComponents => 'اجزای بصری';

  @override
  String get screensaverLibraryContent => 'محتوای کتابخانه';

  @override
  String get screensaverBackdrop => 'پس زمینه';

  @override
  String get screensaverBackdropBlack => 'مشکی';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'آرام';

  @override
  String get screensaverBackdropNeonPulse => 'نئون پالس';

  @override
  String get screensaverBackdropAurora => 'شفق قطبی';

  @override
  String get screensaverAdditionalComponent => 'عنصر اضافی';

  @override
  String get screensaverComponentMoonfinLogo => 'لوگوی Moonfin';

  @override
  String get screensaverComponentRunner => 'دونده';

  @override
  String get screensaverComponentMovement => 'حرکت اجزا';

  @override
  String get screensaverComponentPosition => 'موقعیت اجزا';

  @override
  String get screensaverComponentSize => 'اندازه اجزا';

  @override
  String get screensaverSourceLibrariesDefault => 'همه (پیش‌فرض)';

  @override
  String get rottenTomatoesCritics => 'گوجه فرنگی گندیده (منتقدان)';

  @override
  String get rottenTomatoesAudience => 'گوجه فرنگی پوسیده (مخاطب)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'متاکریتیک';

  @override
  String get metacriticUser => 'متاکریتیک (کاربر)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'جعبه نامه';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'رتبه بندی جامعه';

  @override
  String get ratings => 'رتبه بندی ها';

  @override
  String get additionalRatings => 'رتبه بندی های اضافی';

  @override
  String get mdblistWatchingNow => 'در حال تماشا در MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count در حال تماشا';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users نفر در حال تماشا · $movies فیلم · $shows سریال';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users نفر امروز تماشا کرده‌اند · $movies فیلم · $shows سریال';
  }

  @override
  String get showMdbListAndTmdbRatings => 'نمایش امتیازهای MDBList و TMDB';

  @override
  String get ratingLabels => 'برچسب های رتبه بندی';

  @override
  String get showLabelsNextToIcons =>
      'نشان دادن برچسب ها در کنار نمادهای رتبه بندی';

  @override
  String get ratingBadges => 'نشان های رتبه بندی';

  @override
  String get showDecorativeBadges =>
      'نشان‌های تزئینی را در پشت رتبه‌بندی‌ها نشان دهید';

  @override
  String get episodeRatings => 'رتبه بندی قسمت ها';

  @override
  String get showRatingsOnEpisodes => 'نمایش رتبه بندی در قسمت های جداگانه';

  @override
  String get ratingSources => 'منابع رتبه بندی';

  @override
  String get ratingSourcesDescription =>
      'منابع رتبه بندی نشان داده شده در سراسر برنامه را فعال کرده و مرتب کنید';

  @override
  String get pluginDetected => 'پلاگین شناسایی شد';

  @override
  String get pluginNotDetected => 'افزونه شناسایی نشد';

  @override
  String get pluginNotDetectedDescription =>
      'افزونه سرور در حال حاضر شناسایی نشده است. تنظیمات محلی همچنان از مقادیر ذخیره شده یا پیش فرض های داخلی خود استفاده می کنند.';

  @override
  String get moonbaseAddress => 'نشانی Moonbase';

  @override
  String get pluginConnected => 'متصل';

  @override
  String pluginConnectedVersion(String version) {
    return 'متصل، نسخه $version';
  }

  @override
  String get pluginSyncOn => 'همگام‌سازی فعال';

  @override
  String get pluginSyncOff => 'همگام‌سازی غیرفعال';

  @override
  String get syncProfileDescription =>
      'این دستگاه تا زمانی که پروفایل دیگری انتخاب نکنید، با پروفایل انتخابی شما همگام‌سازی می‌شود.';

  @override
  String get profileAppliesEverywhere => 'در همه‌جا اعمال می‌شود';

  @override
  String get profileOverridesGlobal => 'جایگزین تنظیمات سراسری';

  @override
  String get profileThisDevice => 'این دستگاه';

  @override
  String get profileLoad => 'بارگذاری';

  @override
  String get profileLoadSubtitle => 'از سرور به این دستگاه';

  @override
  String get profileSaveSubtitle => 'از این دستگاه به سرور';

  @override
  String resetNamedProfile(String profile) {
    return 'بازنشانی پروفایل $profile';
  }

  @override
  String get recentRequests => 'درخواست های اخیر';

  @override
  String get recentlyAdded => 'اخیرا اضافه شده است';

  @override
  String get trending => 'پرطرفدار';

  @override
  String get popularMovies => 'فیلم های محبوب';

  @override
  String get movieGenres => 'ژانرهای فیلم';

  @override
  String get upcomingMovies => 'فیلم های آینده';

  @override
  String get studios => 'استودیوها';

  @override
  String get popularSeries => 'سریال محبوب';

  @override
  String get seriesGenres => 'ژانرهای سریال';

  @override
  String get upcomingSeries => 'سری آینده';

  @override
  String get networks => 'شبکه ها';

  @override
  String get tags => 'برچسب ها';

  @override
  String get genresAndTags => 'ژانرها و برچسب‌ها';

  @override
  String get seerrDiscoveryRows => 'ردیف‌های کشف Seerr';

  @override
  String get seerrDiscoverSliders => 'اسلایدرهای کاوش Seerr';

  @override
  String get yourWatchlist => 'فهرست تماشای شما';

  @override
  String get resetRowsToDefaults => 'سطرها را به حالت پیش فرض بازنشانی کنید';

  @override
  String get enableSeerr => 'Seerr را فعال کنید';

  @override
  String get showSeerrInNavigation =>
      'نمایش Seerr در ناوبری (نیاز به افزونه سرور)';

  @override
  String get seerrUnavailable =>
      'در دسترس نیست زیرا پشتیبانی از افزونه سرور Seerr غیرفعال است.';

  @override
  String get nsfwFilter => 'فیلتر NSFW';

  @override
  String get hideAdultContent => 'محتوای بزرگسالان را در نتایج پنهان کنید';

  @override
  String get showMissingCollectionItems => 'نمایش موارد ناموجود مجموعه';

  @override
  String get showMissingCollectionItemsDesc =>
      'شامل موارد ناموجود در صفحات مجموعه';

  @override
  String get showSeerrAvailabilityBadges =>
      'نمایش برچسب‌های وضعیت موجودی Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'نمایش وضعیت Seerr روی پوسترها و فصل‌ها در سراسر برنامه';

  @override
  String get seerrBadgeStyle => 'سبک نشان';

  @override
  String get seerrBadgeStyleDescription =>
      'نشان، نقطه وضعیت Seerr را در گوشه قرار می‌دهد. بنر، وضعیت را در بالای پوستر نمایش می‌دهد.';

  @override
  String get seerrBadgeStyleBadge => 'نشان';

  @override
  String get seerrNotificationsSection => 'اعلان‌ها';

  @override
  String get seerrNotifyNewRequestsTitle => 'اعلان درخواست‌های جدید';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'وقتی کسی درخواستی ثبت می‌کند به من اطلاع بده';

  @override
  String get seerrNotifyLibraryAddedTitle => 'به‌روزرسانی درخواست‌ها';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'تأییدشده، ردشده و افزوده‌شده به کتابخانه شما';

  @override
  String get seerrNotifyIssuesTitle => 'به‌روزرسانی مشکلات';

  @override
  String get seerrNotifyIssuesSubtitle => 'مشکلات جدید، پاسخ‌ها و راه‌حل‌ها';

  @override
  String get seerrNotifyNewMediaTitle => 'افزوده‌شدن رسانه جدید';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'هر محتوای جدیدی که به کتابخانه سرور اضافه می‌شود';

  @override
  String get seerrTestNotification => 'ارسال اعلان آزمایشی';

  @override
  String get seerrTestNotificationDesc =>
      'بررسی ارسال اعلان‌های درون‌برنامه‌ای و پس‌زمینه';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString دستگاه',
      one: '1 دستگاه',
    );
    return 'به $_temp0 ارسال شد.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'اعلان درون‌برنامه‌ای ارسال شد. اعلان فوری سرور فعال نیست.';

  @override
  String get seerrTestNotificationFailed => 'ارسال اعلان آزمایشی ناموفق بود';

  @override
  String get seerrPushServerStatus => 'اعلان سرور';

  @override
  String get seerrPushDeviceStatus => 'اعلان دستگاه';

  @override
  String get seerrPushDeviceRegistered => 'ثبت‌شده';

  @override
  String get seerrPushDeviceNotRegistered => 'ثبت‌نشده';

  @override
  String get notificationsTitle => 'اعلان‌ها';

  @override
  String get notificationsSettingsSubtitle =>
      'هشدارهای سرور، ساعات سکوت و تاریخچه';

  @override
  String get notificationsSeerrLink =>
      'انتخاب هشدارهای دریافتی برای درخواست‌ها، مشکلات و کتابخانه';

  @override
  String get notificationsLibrarySection => 'کتابخانه';

  @override
  String get notificationsNewEpisodes => 'قسمت‌های جدید';

  @override
  String get notificationsNewEpisodesDescription =>
      'برای فیلم‌ها همیشه اعلان ارسال می‌شود. سریال‌هایی که تماشا می‌کنید شامل مواردی هستند که به علاقه‌مندی‌ها افزوده‌اید یا تماشای آن‌ها را شروع کرده‌اید.';

  @override
  String get notificationsNewEpisodesAll => 'همه سریال‌ها';

  @override
  String get notificationsNewEpisodesWatching =>
      'فقط سریال‌هایی که تماشا می‌کنم';

  @override
  String get notificationsRecordings => 'ضبط‌ها';

  @override
  String get notificationsRecordingsSubtitle =>
      'هنگامی که ضبط زمان‌بندی‌شده شما به پایان می‌رسد یا ناموفق می‌شود';

  @override
  String get notificationsOtherSection => 'دیگر';

  @override
  String get quietHours => 'ساعات سکوت';

  @override
  String get quietHoursSubtitle =>
      'نگه‌داشتن اعلان‌های تلفن و ارسال یک خلاصه در پایان ساعات سکوت';

  @override
  String get quietHoursStart => 'شروع';

  @override
  String get quietHoursEnd => 'پایان';

  @override
  String get notificationHistory => 'تاریخچه اعلان‌ها';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString مورد خوانده‌نشده',
      one: '1 مورد خوانده‌نشده',
      zero: 'بدون مورد خوانده‌نشده',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'هنوز اعلانی وجود ندارد';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString دستگاه',
      one: '1 دستگاه',
    );
    return 'به $_temp0 ارسال شد.';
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
      other: '$countString دستگاه دیگر ثبت نشده و حذف شد.',
      one: '1 دستگاه دیگر ثبت نشده و حذف شد.',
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
      other: 'دسترسی به $countString دستگاه ممکن نشد.',
      one: 'دسترسی به 1 دستگاه ممکن نشد.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'اعلان درون‌برنامه‌ای ارسال شد. هیچ دستگاهی برای اعلان فوری ثبت نشده است.';

  @override
  String get notificationChannelGeneral => 'عمومی';

  @override
  String get notificationChannelRequests => 'درخواست‌های جدید';

  @override
  String get notificationChannelRequestUpdates => 'به‌روزرسانی‌های درخواست';

  @override
  String get notificationChannelIssues => 'مشکلات';

  @override
  String get notificationChannelNewMedia => 'محتوای جدید';

  @override
  String get notificationChannelReminders => 'یادآورها';

  @override
  String get notificationChannelMessages => 'پیام‌های سرور';

  @override
  String get notificationChannelWatchParty => 'تماشای گروهی';

  @override
  String get notificationChannelRecordings => 'ضبط‌ها';

  @override
  String loggedInAs(String username) {
    return 'وارد شده به عنوان: $username';
  }

  @override
  String get discoverRows => 'صفحه کشف Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'ردیف‌هایی را که می‌خواهید در صفحه اصلی Seerr ببینید فعال کنید. برای تغییر ترتیب بکشید. ترتیب سفارشی با Moonbase همگام می‌شود.';

  @override
  String get discoverRowsDescription =>
      'ردیف‌هایی را که می‌خواهید در صفحه اصلی Seerr ببینید فعال کنید. برای تغییر ترتیب بکشید. ترتیب سفارشی با Moonbase همگام می‌شود.';

  @override
  String get enabled => 'فعال';

  @override
  String get hidden => 'پنهان شده است';

  @override
  String get aboutTitle => 'درباره';

  @override
  String versionValue(String version) {
    return 'نسخه $version';
  }

  @override
  String get openSourceLicenses => 'مجوزهای منبع باز';

  @override
  String get sourceCode => 'کد منبع';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'اکنون به‌روزرسانی‌ها را بررسی کنید';

  @override
  String get checksLatestDesktopRelease =>
      'آخرین نسخه دسکتاپ را برای این پلتفرم بررسی می کند';

  @override
  String get youAreUpToDate => 'شما به روز هستید.';

  @override
  String get couldNotCheckForUpdates =>
      'در حال حاضر نمی‌توان به‌روزرسانی‌ها را بررسی کرد.';

  @override
  String get noCompatibleUpdate =>
      'هیچ بسته به‌روزرسانی سازگار برای این پلتفرم یافت نشد.';

  @override
  String get updateChecksNotSupported =>
      'بررسی‌های به‌روزرسانی در این پلتفرم پشتیبانی نمی‌شوند.';

  @override
  String get updateNotificationsDisabled =>
      'اعلان‌های به‌روزرسانی غیرفعال هستند.';

  @override
  String get pleaseWaitBeforeChecking => 'لطفا قبل از بررسی مجدد صبر کنید.';

  @override
  String get latestUpdateAlreadyShown =>
      'آخرین به روز رسانی قبلا نشان داده شده بود.';

  @override
  String get updateAvailable => 'به روز رسانی موجود است.';

  @override
  String updateAvailableVersion(String version) {
    return 'به‌روزرسانی موجود است: v$version';
  }

  @override
  String get updateNotifications => 'به روز رسانی اعلان ها';

  @override
  String get showWhenUpdatesAvailable =>
      'نمایش زمانی که به‌روزرسانی‌ها در دسترس هستند';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version موجود است';
  }

  @override
  String get readReleaseNotes => 'یادداشت های انتشار را بخوانید';

  @override
  String get downloadingUpdate => 'در حال دانلود به روز رسانی...';

  @override
  String get updateDownloadFailed =>
      'دانلود آپدیت انجام نشد. لطفا دوباره امتحان کنید.';

  @override
  String get openReleasesPage => 'صفحه انتشار را باز کنید';

  @override
  String get navigation => 'ناوبری';

  @override
  String get watchedIndicatorsBackdrops => 'شاخص های تماشا، پس زمینه';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'رنگ فوکوس، نشانگرهای تماشا شده، پس زمینه';

  @override
  String get navbarStyleToolbarAppearance =>
      'سبک نوار ابزار، دکمه‌های نوار ابزار، ظاهر';

  @override
  String get featuredContentAppearance => 'محتوای ویژه، ظاهر';

  @override
  String gbValue(String value) {
    return '$value گیگابایت';
  }

  @override
  String mbValue(int value) {
    return '$value مگابایت';
  }

  @override
  String get imageCacheLimit => 'محدودیت حافظه پنهان تصاویر';

  @override
  String get clearImageCache => 'پاک کردن حافظه پنهان تصاویر';

  @override
  String get imageCacheCleared => 'حافظه پنهان تصاویر پاک شد';

  @override
  String get clear => 'پاک کردن';

  @override
  String get browse => 'مرور کنید';

  @override
  String get noResults => 'هیچ نتیجه ای وجود ندارد';

  @override
  String get seerrAvailableStatus => 'موجود است';

  @override
  String get seerrRequestedStatus => 'درخواست شده است';

  @override
  String get seerrDownloading => 'در حال دانلود';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'در حال دانلود · $done / $total';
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
    return 'در حال دانلود · $percent%';
  }

  @override
  String get seerrImportingStatus => 'در حال وارد کردن';

  @override
  String get seerrWaitingForImport => 'دانلودشده، در انتظار افزودن';

  @override
  String get seerrDownloadStalled => 'بدون پیشرفت';

  @override
  String get seerrDownloadFailed => 'دانلود ناموفق بود';

  @override
  String get seerrImportBlocked => 'افزودن مسدود شد';

  @override
  String get seerrNotFoundYet => 'هنوز پیدا نشده';

  @override
  String get seerrSearchingIndexers => 'در حال جستجو در نمایه‌سازها';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'هنوز پیدا نشده · آخرین جستجو $when';
  }

  @override
  String get seerrNotAvailableYet => 'هنوز در دسترس نیست';

  @override
  String seerrAvailableOn(String date) {
    return 'در دسترس از $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'قسمت بعدی $date';
  }

  @override
  String get seerrGetDifferentRelease => 'دریافت نسخه دیگر';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service نسخه $release را از برنامه دانلود حذف می‌کند، آن را مسدود می‌کند تا دوباره دریافت نشود و به‌دنبال نسخه دیگری می‌گردد.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'حذف شد. $service در حال جستجو برای نسخه دیگر است.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'حذف دانلود انجام نشد';

  @override
  String itemsCount(int count) {
    return '$count موارد';
  }

  @override
  String get seerrSettings => 'تنظیمات Seerr';

  @override
  String get requestMore => 'درخواست بیشتر';

  @override
  String get requestMore4k => 'درخواست بیشتر با کیفیت 4K';

  @override
  String get request => 'درخواست کنید';

  @override
  String get request4k => 'درخواست 4K';

  @override
  String get requested4k => '4K درخواست‌شده';

  @override
  String get cancelRequest => 'لغو درخواست';

  @override
  String get cancelRequest4k => 'لغو درخواست 4K';

  @override
  String get playInMoonfin => 'بازی در Moonfin';

  @override
  String get requestedByLabel => 'درخواست‌شده توسط';

  @override
  String requestedByName(String name) {
    return 'درخواست شده توسط $name';
  }

  @override
  String get manageRequests => 'مدیریت درخواست‌ها';

  @override
  String get watchlist => 'فهرست تماشا';

  @override
  String get onWatchlist => 'در فهرست تماشا';

  @override
  String get approve => 'تایید کنید';

  @override
  String get declineAction => 'رد کردن';

  @override
  String get similar => 'مشابه';

  @override
  String get recommendations => 'توصیه ها';

  @override
  String cancelRequestForTitle(String title) {
    return 'درخواست برای \"$title\" لغو شود؟';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'درخواست‌های $count برای \"$title\" لغو شود؟';
  }

  @override
  String get keep => 'نگه دارید';

  @override
  String get removeRequest => 'حذف درخواست';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'درخواست ناموفق شما برای «$title» حذف می‌شود. می‌توانید بعداً دوباره آن را درخواست کنید.';
  }

  @override
  String get removeFailedRequestRefused =>
      'درخواست حذف نشد. برای آن تلاش مجدد انجام شده یا بخشی از آن دریافت شده است.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'درخواست ناموفق $name برای «$title» حذف می‌شود. این کاربر می‌تواند بعداً دوباره آن را درخواست کند.';
  }

  @override
  String get removeFailedRequestError =>
      'حذف درخواست انجام نشد. دوباره تلاش کنید.';

  @override
  String get itemNotFoundInLibrary => 'موردی در کتابخانه Moonfin شما یافت نشد';

  @override
  String get errorSearchingLibrary => 'خطا در جستجوی کتابخانه';

  @override
  String budgetAmount(String amount) {
    return 'بودجه: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'درآمد: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'درخواست $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'درخواست $type با کیفیت 4K';
  }

  @override
  String get submitRequest => 'ارسال درخواست';

  @override
  String get allSeasons => 'تمام فصول';

  @override
  String get seerrSeriesContinuing =>
      'سریال در حال ادامه · امکان درخواست فصل‌های آینده';

  @override
  String get seerrSeriesMatchDescription =>
      'این سریال به‌طور خودکار تطبیق داده نشد. گزینه درست را از پایین انتخاب کنید.';

  @override
  String get seerrSeriesNoMatch =>
      'مورد منطبقی برای این سریال پیدا نشد؛ بنابراین امکان درخواست آن وجود ندارد.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr مورد منطبقی برای این سریال پیدا نکرد یا در دسترس نبود. دوباره تلاش کنید یا سریال را در Seerr بررسی کنید.';

  @override
  String get advancedOptions => 'گزینه های پیشرفته';

  @override
  String get noServiceServersConfigured => 'هیچ سرور سرویسی پیکربندی نشده است';

  @override
  String get server => 'سرور';

  @override
  String get qualityProfile => 'نمایه کیفیت';

  @override
  String get rootFolder => 'پوشه ریشه';

  @override
  String get showMore => 'نمایش بیشتر';

  @override
  String get appearances => 'نقش‌آفرینی‌ها';

  @override
  String get crewSection => 'خدمه';

  @override
  String get noRequests => 'بدون درخواست';

  @override
  String get pendingStatus => 'در انتظار';

  @override
  String get declinedStatus => 'رد کرد';

  @override
  String get partiallyAvailable => 'تا حدی در دسترس است';

  @override
  String get downloadingStatus => 'در حال دانلود';

  @override
  String get approvedStatus => 'تصویب شد';

  @override
  String get notRequestedStatus => 'درخواست نشده است';

  @override
  String get blocklistedStatus => 'فهرست مسدود شده';

  @override
  String get deletedStatus => 'حذف شد';

  @override
  String get failedStatus => 'ناموفق';

  @override
  String get processingStatus => 'در حال پردازش';

  @override
  String modifiedByName(String name) {
    return 'تغییر داده شده توسط $name';
  }

  @override
  String get completedStatus => 'تکمیل شد';

  @override
  String get requestErrorDuplicate => 'این عنوان قبلاً درخواست شده است';

  @override
  String get requestErrorQuota => 'به سقف درخواست رسیدید';

  @override
  String get requestErrorBlocklisted => 'این عنوان در فهرست مسدود است';

  @override
  String get requestErrorNoSeasons => 'فصلی برای درخواست باقی نمانده است';

  @override
  String get requestErrorPermission => 'شما اجازه ثبت این درخواست را ندارید';

  @override
  String get seerrRequestsTitle => 'درخواست‌ها';

  @override
  String get seerrIssuesTitle => 'مشکلات';

  @override
  String get sortNewest => 'جدیدترین';

  @override
  String get sortLastModified => 'آخرین تغییر';

  @override
  String get noIssues => 'هیچ مشکلی وجود ندارد';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining از $limit درخواست فیلم باقی مانده است';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining از $limit درخواست فصل باقی مانده است';
  }

  @override
  String partOfCollectionName(String name) {
    return 'بخشی از $name';
  }

  @override
  String get viewCollection => 'مشاهده مجموعه';

  @override
  String get requestCollection => 'درخواست مجموعه';

  @override
  String requestMoviesCount(int count) {
    return 'درخواست $count فیلم';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'در حال درخواست $current از $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count فیلم درخواست شد';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$ok فیلم از $total فیلم درخواست شد';
  }

  @override
  String get reportIssue => 'گزارش مشکل';

  @override
  String get issueTypeVideo => 'ویدیو';

  @override
  String get issueTypeAudio => 'صدا';

  @override
  String get issueTypeMetadata => 'جزئیات یا تصاویر';

  @override
  String get issueTypeVersion => 'نسخه یا ویرایش اشتباه';

  @override
  String get issueDetailsOptional => 'جزئیات (اختیاری)';

  @override
  String get issueDetailsRequiredHint =>
      'برای ثبت گزارش در دسته «سایر»، مشکل را توضیح دهید.';

  @override
  String issueDetailsTooLong(int max) {
    return 'حداکثر از $max نویسه استفاده کنید.';
  }

  @override
  String get issueReportPrivate =>
      'تنها شما و مدیران می‌توانید گزارش خود را ببینید.';

  @override
  String get issueReportSharedWithTracker =>
      'تنها شما و مدیران می‌توانید گزارش خود را در Silo ببینید. این گزارش همراه با نام شما به ابزار پیگیری مشکلاتی که مدیران استفاده می‌کنند نیز ارسال می‌شود.';

  @override
  String get issueReported => 'گزارش مشکل ثبت شد';

  @override
  String get issueStatusDismissed => 'رد شده';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count گزارش',
      one: '1 گزارش',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'گزارش‌شده توسط $name و $count نفر دیگر';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'دیدگاه‌ها همچنین به ابزار پیگیری مشکلاتی که مدیران سرور شما استفاده می‌کنند ارسال می‌شوند.';

  @override
  String get withdrawIssueAction => 'پس گرفتن گزارش مشکل';

  @override
  String get withdrawIssueConfirm =>
      'این گزارش مشکل پس گرفته شود؟ گزارش و دیدگاه‌های شما حذف خواهند شد.';

  @override
  String get deleteSiloIssueConfirm =>
      'این مشکل حذف شود؟ گزارش‌ها و خط زمانی آن حذف خواهند شد. هر نسخه‌ای در ردیاب مشکل باقی می‌ماند.';

  @override
  String get issueReportDisabled => 'بخش گزارش مشکل در این سرور غیرفعال است.';

  @override
  String get issueReportUnavailable => 'این عنوان دیگر در دسترس شما نیست.';

  @override
  String get issueReportQuota =>
      'تعداد مشکلات باز شما زیاد است. پس از برطرف شدن تعدادی از آن‌ها، می‌توانید گزارش جدید ثبت کنید.';

  @override
  String get issueReportLater =>
      'در حال حاضر نمی‌توانید مشکل بیشتری گزارش کنید. بعداً دوباره تلاش کنید.';

  @override
  String get issueReportFailed => 'گزارش این مشکل ثبت نشد. دوباره تلاش کنید.';

  @override
  String get issueActionFailed =>
      'به‌روزرسانی این مشکل انجام نشد. دوباره تلاش کنید.';

  @override
  String get whatsWrong => 'مشکل چیست؟';

  @override
  String get allEpisodes => 'همه قسمت‌ها';

  @override
  String get episode => 'قسمت';

  @override
  String get openStatus => 'باز';

  @override
  String get resolvedStatus => 'حل‌شده';

  @override
  String get resolveAction => 'حل کردن';

  @override
  String get reopenAction => 'بازگشایی';

  @override
  String reportedByName(String name) {
    return 'گزارش‌شده توسط $name';
  }

  @override
  String commentsCount(int count) {
    return '$count نظر';
  }

  @override
  String get addComment => 'افزودن نظر';

  @override
  String get deleteIssueConfirm => 'این مشکل حذف شود؟';

  @override
  String get submitReport => 'ثبت گزارش';

  @override
  String get tmdbScore => 'امتیاز TMDB';

  @override
  String get releaseDateLabel => 'تاریخ انتشار';

  @override
  String get firstAirDateLabel => 'اولین تاریخ هوا';

  @override
  String get revenueLabel => 'درآمد';

  @override
  String get runtimeLabel => 'زمان اجرا';

  @override
  String get budgetLabel => 'بودجه';

  @override
  String get originalLanguageLabel => 'زبان اصلی';

  @override
  String get seasonsLabel => 'فصل‌ها';

  @override
  String get episodesLabel => 'اپیزودها';

  @override
  String get access => 'دسترسی داشته باشید';

  @override
  String get add => 'افزودن';

  @override
  String get address => 'آدرس';

  @override
  String get analytics => 'تجزیه و تحلیل';

  @override
  String get catalog => 'کاتالوگ';

  @override
  String get content => 'محتوا';

  @override
  String get copy => 'کپی کنید';

  @override
  String get create => 'ایجاد کنید';

  @override
  String get disable => 'غیر فعال کردن';

  @override
  String get done => 'انجام شد';

  @override
  String get edit => 'ویرایش';

  @override
  String get encoding => 'رمزگذاری';

  @override
  String get error => 'خطا';

  @override
  String get forward => 'جلو';

  @override
  String get general => 'عمومی';

  @override
  String get go => 'برو';

  @override
  String get install => 'نصب کنید';

  @override
  String get installed => 'نصب شده است';

  @override
  String get interval => 'فاصله';

  @override
  String get name => 'نام';

  @override
  String get networking => 'شبکه سازی';

  @override
  String get next => 'بعدی';

  @override
  String get path => 'مسیر';

  @override
  String get paused => 'مکث کرد';

  @override
  String get permissions => 'مجوزها';

  @override
  String get processing => 'پردازش';

  @override
  String get profile => 'نمایه';

  @override
  String get provider => 'ارائه دهنده';

  @override
  String get refresh => 'تازه کردن';

  @override
  String get remote => 'کنترل از راه دور';

  @override
  String get rename => 'تغییر نام دهید';

  @override
  String get revoke => 'لغو';

  @override
  String get role => 'نقش';

  @override
  String get root => 'ریشه';

  @override
  String get run => 'اجرا کنید';

  @override
  String get search => 'جستجو';

  @override
  String get select => 'انتخاب کنید';

  @override
  String get send => 'ارسال کنید';

  @override
  String get sessions => 'جلسات';

  @override
  String get set => 'تنظیم کنید';

  @override
  String get status => 'وضعیت';

  @override
  String get stop => 'توقف';

  @override
  String get streaming => 'پخش جریانی';

  @override
  String get time => 'زمان';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'حذف نصب کنید';

  @override
  String get up => 'بالا';

  @override
  String get update => 'به روز رسانی';

  @override
  String get upload => 'آپلود کنید';

  @override
  String get unmute => 'باصدا کردن';

  @override
  String get mute => 'بی‌صدا';

  @override
  String get branding => 'برندسازی';

  @override
  String get adminDrawerDashboard => 'داشبورد';

  @override
  String get adminDrawerAnalytics => 'تجزیه و تحلیل';

  @override
  String get adminDrawerSettings => 'تنظیمات';

  @override
  String get adminDrawerBranding => 'برندسازی';

  @override
  String get adminDrawerUsers => 'کاربران';

  @override
  String get adminDrawerLibraries => 'کتابخانه‌ها';

  @override
  String get adminDrawerDisplay => 'نمایش';

  @override
  String get adminDrawerMetadata => 'فراداده';

  @override
  String get adminDrawerNfo => 'تنظیمات NFO';

  @override
  String get adminDrawerTranscoding => 'رمزگذاری';

  @override
  String get adminDrawerResume => 'ادامه';

  @override
  String get adminDrawerStreaming => 'پخش جریانی';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'دستگاه ها';

  @override
  String get adminDrawerActivity => 'فعالیت';

  @override
  String get adminDrawerNetworking => 'شبکه سازی';

  @override
  String get adminDrawerApiKeys => 'کلیدهای API';

  @override
  String get adminDrawerBackups => 'پشتیبان گیری';

  @override
  String get adminDrawerLogs => 'سیاههها';

  @override
  String get adminDrawerScheduledTasks => 'وظایف برنامه ریزی شده';

  @override
  String get adminDrawerPlugins => 'پلاگین ها';

  @override
  String get adminDrawerRepositories => 'مخازن';

  @override
  String get adminDrawerLiveTv => 'تلویزیون زنده';

  @override
  String get adminExitTooltip => 'خروج از مدیریت';

  @override
  String get adminPremiereNoteLiveTv =>
      'تلویزیون زنده به Emby Premiere نیاز دارد. بدون آن، سرور کانالی وارد نمی‌کند و هیچ برنامه‌ای ضبط نمی‌شود.';

  @override
  String get adminPremiereNoteBackups =>
      'پشتیبان‌گیری و بازیابی پس از پایان دوره آزمایشی به Emby Premiere نیاز دارد.';

  @override
  String get adminGeneralRunAtStartup => 'اجرای سرور هنگام راه‌اندازی';

  @override
  String get adminGeneralLaunchWebApp =>
      'باز کردن برنامه وب در مرورگر هنگام راه‌اندازی سرور';

  @override
  String get adminGeneralBannerText => 'متن بنر صفحه خانه';

  @override
  String get adminGeneralBannerTextHelp =>
      'در صفحه خانه برای همه کاربران نمایش داده می‌شود';

  @override
  String get adminGeneralSectionMaintenance => 'حالت تعمیر و نگهداری';

  @override
  String get adminGeneralMaintenanceMode =>
      'قرار دادن سرور در حالت تعمیر و نگهداری';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'کاربران فقط پیام تعمیر و نگهداری را می‌بینند.';

  @override
  String get adminGeneralMaintenanceMessage => 'پیام تعمیر و نگهداری';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'برای نمایش پیام عمومی به زبان هر کاربر، این بخش را خالی بگذارید.';

  @override
  String get adminGeneralSectionUpdates => 'به‌روزرسانی‌های خودکار';

  @override
  String get adminGeneralAutoUpdate => 'به‌روزرسانی خودکار سرور';

  @override
  String get adminGeneralAutoRestart =>
      'راه‌اندازی مجدد خودکار برای اعمال به‌روزرسانی‌ها';

  @override
  String get adminGeneralAutoRestartHelp =>
      'سرور فقط زمانی که هیچ کاربری فعال نیست راه‌اندازی مجدد می‌شود.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'پس از یک رویداد سیستم ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'پس از دوره آزمایشی رایگان 14 روزه به Emby Premiere نیاز دارد';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby از طریق افزونه «پشتیبان‌گیری و بازیابی» پشتیبان‌گیری می‌کند.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'افزونه «پشتیبان‌گیری و بازیابی» نصب نیست. برای پشتیبان‌گیری از این سرور، آن را از فهرست افزونه‌ها نصب کنید.';

  @override
  String get adminEmbyBackupNow => 'اکنون پشتیبان‌گیری کنید';

  @override
  String get adminEmbyFullBackup => 'پشتیبان‌گیری کامل';

  @override
  String get adminEmbyLightBackups => 'نسخه‌های پشتیبان پایگاه داده';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return '$name بازیابی شود؟ این کار کتابخانه‌ها، تنظیمات، کاربران و رمزهای عبور این سرور را جایگزین می‌کند و پس از پایان، سرور خاموش می‌شود. ممکن است لازم باشد خودتان دوباره آن را راه‌اندازی کنید.';
  }

  @override
  String get adminEmbyRestoreServerId => 'بازیابی شناسه سرور';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'اگر یک نسخه پشتیبان را روی بیش از یک سرور بازیابی می‌کنید، این گزینه را خاموش کنید.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'بازیابی انجام شد و سرور در حال خاموش شدن است. اگر به‌صورت خودکار راه‌اندازی مجدد نشد، آن را دوباره راه‌اندازی کنید.';

  @override
  String get adminHiddenRemotely =>
      'پنهان کردن در صفحه‌های ورود هنگام اتصال از راه دور';

  @override
  String get adminHiddenFromUnusedDevices =>
      'پنهان کردن در صفحه‌های ورود دستگاه‌هایی که هرگز در آن‌ها وارد نشده‌اند';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'تعداد ویدیوهایی را که این کاربر می‌تواند هم‌زمان پخش کند محدود می‌کند.';

  @override
  String get adminUnlimited => 'نامحدود';

  @override
  String get adminAutoRemoteQuality => 'کیفیت خودکار از راه دور (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'هنگام استفاده از راه دور و وقتی پخش‌کننده روی کیفیت خودکار است به کار می‌رود. برای تشخیص خودکار، این بخش را خالی بگذارید.';

  @override
  String get adminAllowCameraUpload => 'اجازه آپلود از دوربین';

  @override
  String get adminAllowSubtitleDownloading => 'اجازه دانلود زیرنویس';

  @override
  String get adminAllowMediaConversion => 'اجازه تبدیل رسانه';

  @override
  String get adminAllowSyncTranscoding => 'اجازه دانلودهای نیازمند بازرمزگذاری';

  @override
  String get adminAllowSharingPersonalItems =>
      'اجازه اشتراک‌گذاری فهرست‌های پخش با سایر کاربران';

  @override
  String get adminAllowPreferenceAccess =>
      'اجازه تغییر رمز عبور و تصویر پروفایل خود';

  @override
  String get adminTagMode => 'حالت برچسب';

  @override
  String get adminEmbyConnect => 'Emby وصل شوید';

  @override
  String get adminEmbyConnectUser => 'نام کاربری یا ایمیل Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'امکان ورود این کاربر را از هر برنامه Emby بدون نیاز به دانستن نشانی سرور فراهم می‌کند.';

  @override
  String get adminEmbyConnectLink => 'اتصال';

  @override
  String get adminEmbyConnectUnlink => 'لغو پیوند';

  @override
  String get adminEmbyConnectLinked => 'متصل به Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'دعوت‌نامه ارسال شد. اتصال پس از پذیرش آن برقرار می‌شود.';

  @override
  String get adminEmbyConnectUnlinked => 'اتصال Emby Connect حذف شد';

  @override
  String get adminEmbyConnectNotFound =>
      'هیچ حساب Emby Connect با این نام کاربری یا ایمیل وجود ندارد.';

  @override
  String get adminLibImportPlaylists => 'وارد کردن فایل‌های فهرست پخش';

  @override
  String get adminLibExcludeFromSearch => 'عدم نمایش در جستجوی سراسری';

  @override
  String get adminLibForcedSubtitlesOnly => 'دانلود فقط زیرنویس اجباری';

  @override
  String get adminLibImportCollections =>
      'وارد کردن مجموعه‌ها از دریافت‌کننده‌های فراداده';

  @override
  String get adminLibThumbnailInterval =>
      'فاصله زمانی تصویر بندانگشتی پیش‌نمایش';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'هر $count ثانیه';
  }

  @override
  String get adminLibThumbnailAtChapters => 'در نشانگرهای بخش';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'ذخیره تصاویر بندانگشتی پیش‌نمایش در پوشه‌های رسانه';

  @override
  String get adminLibrarySectionMarkers => 'نشانگرهای تیتراژ';

  @override
  String get adminLibIntroDetection => 'تشخیص تیتراژ';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'تشخیص تیتراژ هنگام اسکن کتابخانه';

  @override
  String get adminProviderEmbyGuide => 'داده‌های راهنمای پخش Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'یک فهرست کانال انتخاب کنید. اگر موردی نمایش داده نمی‌شود، کد پستی را بررسی کنید. این فهرست‌ها به Emby Premiere نیاز دارند.';

  @override
  String get adminLiveTvWakeServer => 'بیدار کردن سرور برای ضبط‌ها';

  @override
  String get adminDrawerLiveTvChannels => 'کانال‌های تلویزیون زنده';

  @override
  String get adminPageDescLiveTvChannels =>
      'فعال یا غیرفعال کردن کانال‌ها و تنظیم ترتیب آن‌ها';

  @override
  String get adminLiveTvChannelsEmpty =>
      'هنوز کانالی وجود ندارد. پس از راه‌اندازی تیونر و زمانی که سرور کانال‌های آن را وارد کند، اینجا نمایش داده می‌شوند.';

  @override
  String get adminTranscodingHwaAdvanced => 'پیشرفته';

  @override
  String get adminTranscodingHwaHelp =>
      'حالت پیشرفته به شما اجازه می‌دهد کدک‌های سخت‌افزاری را انتخاب و مرتب کنید.';

  @override
  String get adminTranscodingHwDecoders => 'رمزگشاهای سخت‌افزاری ترجیحی';

  @override
  String get adminTranscodingHwEncoders => 'رمزگذارهای سخت‌افزاری ترجیحی';

  @override
  String get adminTranscodingTempPathHelp =>
      'محل نگهداری فایل‌های کاری بازرمزگذار. برای استفاده از پوشه داده‌های سرور، آن را خالی بگذارید.';

  @override
  String get adminTranscodingThrottleHelp =>
      'پس از بافر شدن مقدار کافی، بازرمزگذاری را کند می‌کند تا مصرف CPU کاهش یابد.';

  @override
  String get adminTranscodingDownmixHelp =>
      'هنگام میکس کاهشی صدا، بلندی صدا را افزایش می‌دهد. مقدار 1 بلندی اصلی را حفظ می‌کند.';

  @override
  String get adminTranscodingFontExtraction => 'اجازه استخراج فونت هنگام پخش';

  @override
  String get adminTranscodingMaxResolution => 'حداکثر وضوح بازرمزگذاری';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'محدودیتی برای هر بازرمزگذاری، صرف‌نظر از کیفیتی که برنامه درخواست می‌کند.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'نگاشت تن در بازرمزگذاری نرم‌افزاری';

  @override
  String get adminTranscodingToneMapHardware =>
      'نگاشت تن در بازرمزگذاری سخت‌افزاری';

  @override
  String get adminTranscodingToneMapHelp =>
      'از تیره و کم‌رنگ شدن ویدیوی HDR هنگام بازرمزگذاری جلوگیری می‌کند.';

  @override
  String get adminNetworkingLocalAddress => 'نشانی IP محلی';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'نشانی محلی که سرور در اختیار برنامه‌ها قرار می‌دهد. برای تشخیص خودکار آن را خالی بگذارید.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS توسط پروکسی معکوس مدیریت می‌شود';

  @override
  String get adminNetworkingExternalDomain => 'دامنه خارجی';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'یک دامنه یا نام DNS پویا برای اتصال‌های از راه دور، بدون پروتکل یا پورت. گواهی سفارشی به آن نیاز دارد.';

  @override
  String get adminNetworkingUpnp => 'فعال‌سازی نگاشت خودکار پورت';

  @override
  String get adminNetworkingUpnpHelp =>
      'تلاش می‌کند پورت عمومی را با UPnP به پورت محلی نگاشت کند. برخی روترها از آن پشتیبانی نمی‌کنند.';

  @override
  String get adminNetworkingProxyHeaders =>
      'خواندن سرآیندهای پروکسی برای نشانی کلاینت‌ها';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'از سرآیندهایی مانند X-Forwarded-For برای یافتن نشانی هر کلاینت استفاده می‌کند. فقط پشت پروکسی معکوس آن را فعال کنید.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'فقط وقتی حاوی نشانی‌های از راه دور باشند';

  @override
  String get adminNetworkingIpv4Only =>
      'استفاده از IPv4 برای درخواست‌های خروجی';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'برای زمانی که ارائه‌دهندگان فراداده و سایر سرویس‌ها از طریق IPv6 در دسترس نیستند.';

  @override
  String get adminOnePerLine => 'هر مورد در یک خط';

  @override
  String get adminStreamingStreamLimit => 'حداکثر استریم‌های هم‌زمان ویدیو';

  @override
  String get adminStreamingStreamLimitHelp =>
      'تعداد ویدیوهایی که می‌توانند هم‌زمان در سرور پخش شوند. 0 به‌معنای نامحدود است.';

  @override
  String get adminSyncJobsConversions => 'عملیات تبدیل';

  @override
  String get adminSyncJobsDownloads => 'عملیات دانلود';

  @override
  String get adminSyncJobsEmpty => 'هیچ عملیاتی وجود ندارد';

  @override
  String get adminSyncJobCancel => 'لغو عملیات';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return '$name لغو و از فهرست حذف شود؟';
  }

  @override
  String get adminSyncJobConverting => 'در حال تبدیل';

  @override
  String get adminSyncJobReady => 'آماده انتقال';

  @override
  String get adminSyncJobTransferring => 'در حال انتقال';

  @override
  String get adminSyncJobCompletedWithError => 'با خطا تکمیل شد';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد',
      one: '1 مورد',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'پایگاه داده';

  @override
  String get adminPageDescDatabase => 'اندازه و نگهداری حافظه پنهان';

  @override
  String get adminDatabaseWarning =>
      'این‌ها گزینه‌های پیشرفته هستند. مگر در صورت نیاز به تغییر، آن‌ها را روی پیش‌فرض بگذارید.';

  @override
  String get adminDatabaseCacheSize => 'اندازه حافظه پنهان پایگاه داده (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'مقداری از هر فایل پایگاه داده که سرور در حافظه نگه می‌دارد. مقدار بیشتر می‌تواند سرور را سریع‌تر کند. پس از راه‌اندازی مجدد اعمال می‌شود.';

  @override
  String get adminDatabaseOptimize =>
      'بهینه‌سازی پایگاه داده هنگام خاموش شدن سرور';

  @override
  String get adminDatabaseOptimizeHelp =>
      'معمولاً کاری انجام نمی‌دهد، اما گاهی تحلیلی اجرا می‌کند که به کوئری‌های سرور کمک می‌کند. خاموش شدن سرور ممکن است بیشتر طول بکشد.';

  @override
  String get adminDatabaseAnalysisLimit => 'محدودیت ردیف تحلیل';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'تقریباً تعداد ردیف‌هایی که مرحله بهینه‌سازی از هر شاخص می‌خواند. ردیف بیشتر نتیجه بهتری دارد، اما ممکن است خاموش شدن را کندتر کند.';

  @override
  String get adminDatabaseVacuum => 'فشرده‌سازی پایگاه داده در راه‌اندازی بعدی';

  @override
  String get adminDatabaseVacuumHelp =>
      'فایل پایگاه داده را بازسازی می‌کند تا کمترین فضا را اشغال کند و ممکن است عملکرد را بهبود دهد. در حین اجرا، سرور قابل استفاده نیست و پیشرفتی نشان نمی‌دهد، بنابراین آن را به‌زور نبندید. پس از آن راه‌اندازی به‌طور خودکار غیرفعال می‌شود.';

  @override
  String get adminDrawerCinemaIntros => 'مقدمه‌های سینمایی';

  @override
  String get adminPageDescCinemaIntros => 'تریلرها و مقدمه‌های پیش از پخش';

  @override
  String get adminCinemaIntrosPlayBefore => 'پخش مقدمه پیش از';

  @override
  String get adminCinemaIntrosUpcoming => 'شامل تریلر فیلم‌های جدید و آینده';

  @override
  String get adminCinemaIntrosOlder => 'شامل تریلر فیلم‌های قدیمی‌تر';

  @override
  String get adminCinemaIntrosLibrary => 'شامل تریلر فیلم‌های کتابخانه‌های من';

  @override
  String get adminCinemaIntrosLibraryHelp => 'نیازمند تنظیم تریلرهای محلی است.';

  @override
  String get adminCinemaIntrosCount => 'تعداد تریلرها برای پخش';

  @override
  String get adminCinemaIntrosParental => 'کنترل والدین هوشمند';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'فقط تریلرهایی را انتخاب می‌کند که رده‌بندی سنی آن‌ها برابر یا پایین‌تر از محتوای در حال پخش باشد.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'پخش مقدمه فقط پیش از محتوای تماشانشده';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'پخش فقط تریلرهای مشابه محتوای در حال پخش';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'بر اساس ژانرها، برچسب‌ها، استودیوهای مشترک و موارد مشابه.';

  @override
  String get adminCinemaIntrosCustom => 'مقدمه‌های سفارشی';

  @override
  String get adminCinemaIntrosCustomPath => 'پوشه مقدمه‌های سفارشی';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'پوشه‌ای حاوی ویدیوها. یکی به‌صورت تصادفی انتخاب و پس از تریلرها پخش می‌شود.';

  @override
  String get adminCinemaIntrosCodecPath => 'پوشه مقدمه‌های کدک';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'پوشه‌ای حاوی ویدیوها. ویدیویی که نام فایل آن با کدک ویدیو، کدک صدا، پروفایل صدا یا یک برچسب مطابقت داشته باشد، پیش از فیلم اصلی پخش می‌شود.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To و سرور DLNA';

  @override
  String get adminDlnaPlayTo => 'فعال‌سازی DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby می‌تواند دستگاه‌های شبکه شما را پیدا و از راه دور کنترل کند.';

  @override
  String get adminDlnaServer => 'فعال‌سازی سرور DLNA';

  @override
  String get adminDlnaServerHelp =>
      'به سرور اجازه می‌دهد رسانه را برای دستگاه‌های DLNA استریم کند.';

  @override
  String get adminDlnaDefaultUser => 'کاربر پیش‌فرض';

  @override
  String get adminDlnaDefaultUserHelp =>
      'تعیین می‌کند دستگاه‌های متصل، کتابخانه‌های کدام کاربر را ببینند. پروفایل دستگاه می‌تواند این تنظیم را بازنویسی کند.';

  @override
  String get adminDlnaDebugLog => 'فعال‌سازی ثبت گزارش اشکال‌زدایی DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'فایل‌های گزارش حجیم ایجاد می‌کند. فقط هنگام عیب‌یابی آن را فعال کنید.';

  @override
  String get adminDrawerCameraUpload => 'آپلود از دوربین';

  @override
  String get adminPageDescCameraUpload => 'محل ذخیره عکس‌های گوشی‌ها';

  @override
  String get adminCameraUploadPath => 'پوشه آپلود از دوربین';

  @override
  String get adminCameraUploadPathHelp =>
      'برای استفاده از پوشه پیش‌فرض، آن را خالی بگذارید. پوشه سفارشی نیز باید به‌عنوان کتابخانه افزوده شود.';

  @override
  String get adminCameraUploadSubfolders => 'ساخت زیرپوشه برای هر دستگاه';

  @override
  String get adminDrawerConversions => 'تبدیل‌ها';

  @override
  String get adminPageDescConversions => 'رسانه‌های تبدیل‌شده و دانلودها';

  @override
  String get adminConversionsTempPath => 'پوشه فایل‌های موقت';

  @override
  String get adminConversionsTempPathHelp => 'محل نگهداری رسانه در حین تبدیل.';

  @override
  String get adminConversionsFullSpeed => 'تبدیل با حداکثر سرعت';

  @override
  String get adminConversionsFullSpeedHelp =>
      'برای کاهش فشار پردازشی، تبدیل‌ها به‌طور پیش‌فرض آهسته انجام می‌شوند.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'وضعیت مجوز و کلید';

  @override
  String get adminPremiereActive => 'Premiere روی این سرور فعال است.';

  @override
  String get adminPremiereInactive => 'این سرور کلید Premiere ندارد.';

  @override
  String get adminPremiereKeyInvalid =>
      'کلیدی تنظیم شده، اما فعال نیست. ممکن است نادرست وارد شده یا منقضی شده باشد.';

  @override
  String get adminPremiereCurrentKey => 'کلید فعلی';

  @override
  String get adminPremiereNewKey => 'کلید جدید';

  @override
  String get adminPremiereNewKeyHint =>
      'کلید موجود در ایمیل Emby Premiere خود را جای‌گذاری کنید.';

  @override
  String get adminPremiereSaveKey => 'ذخیره کلید';

  @override
  String get adminPremiereRemoveKey => 'حذف کلید';

  @override
  String get adminPremiereKeyRejected =>
      'Emby کلید را ذخیره کرد اما آن را نپذیرفت.';

  @override
  String get adminPremiereLoadFailed => 'وضعیت Premiere بارگذاری نشد';

  @override
  String get embyPremiereRequiredTitle => 'نیاز به Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'این قابلیت به اشتراک فعال Emby Premiere روی سرور نیاز دارد.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'این قابلیت به اشتراک فعال Emby Premiere نیاز دارد. Emby این تنظیم را نگه می‌دارد، اما تا زمان فعال شدن Premiere از آن استفاده نمی‌کند.';

  @override
  String get embyPremiereLearnMore => 'اطلاعات بیشتر';

  @override
  String get embyPremiereSaveAnyway => 'ذخیره در هر صورت';

  @override
  String get embyPremiereEnterKey => 'وارد کردن کلید';

  @override
  String get adminPremiereNote =>
      'به Emby Premiere نیاز دارد. سرور این تنظیم را نگه می‌دارد، اما تا زمان فعال شدن Premiere از آن استفاده نمی‌کند.';

  @override
  String adminExternalIdLabel(String name) {
    return 'شناسه $name';
  }

  @override
  String get adminExternalIdTypePerson => 'فرد';

  @override
  String get adminExternalIdTypeArtist => 'هنرمند';

  @override
  String get adminExternalIdTypeAlbumArtist => 'هنرمند آلبوم';

  @override
  String get adminExternalIdTypeOtherArtist => 'هنرمند دیگر';

  @override
  String get adminExternalIdTypeReleaseGroup => 'گروه انتشار';

  @override
  String get adminExternalIdTypeBook => 'کتاب';

  @override
  String get adminPlaybackHwAccelWarning =>
      'شتاب‌دهی سخت‌افزاری ممکن است در برخی سیستم‌ها ناپایدار باشد. سیستم‌عامل و درایورهای کارت گرافیک را به‌روز نگه دارید و اگر پخش ویدیو متوقف شد، این گزینه را دوباره روی «هیچ‌کدام» قرار دهید.';

  @override
  String get adminLibMetadataChangeHelp =>
      'تغییرات تنظیمات فراداده روی محتوای جدید اعمال می‌شود. برای به‌روزرسانی محتوای موجود، آن را از صفحه جزئیاتش تازه‌سازی کنید یا کتابخانه را تازه‌سازی کنید.';

  @override
  String get adminLibFetcherSettings => 'تنظیمات دریافت‌کننده';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'گزینه‌های تصویر برای $type';
  }

  @override
  String get adminLibFetchImages => 'دریافت تصاویر';

  @override
  String get adminLibMaxBackdrops => 'حداکثر تعداد پس‌زمینه برای هر مورد';

  @override
  String get adminLibMinBackdropWidth => 'حداقل عرض دانلود پس‌زمینه';

  @override
  String get adminImageTypeArt => 'تصویر بدون پس‌زمینه';

  @override
  String get adminImageTypeBox => 'جعبه';

  @override
  String get adminImageTypeBoxRear => 'جعبه (پشت)';

  @override
  String get adminImageTypeDisc => 'دیسک';

  @override
  String get adminImageTypeMenu => 'منو';

  @override
  String get adminActivityMediaDetails => 'جزئیات رسانه';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'مثلاً 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'زبان اصلی';

  @override
  String get adminMetadataFieldDateAdded => 'تاریخ افزودن';

  @override
  String get adminMetadataFieldArtists => 'هنرمندان';

  @override
  String get adminMetadataFieldAlbumArtists => 'هنرمندان آلبوم';

  @override
  String get adminMetadataFieldAlbum => 'آلبوم';

  @override
  String get adminMetadataFieldSeriesName => 'نام سریال';

  @override
  String get adminMetadataFieldEpisodeNumber => 'شماره قسمت';

  @override
  String get adminMetadataFieldSeasonNumber => 'شماره فصل';

  @override
  String get adminMetadataFieldTrackNumber => 'شماره قطعه';

  @override
  String get adminMetadataFieldDiscNumber => 'شماره دیسک';

  @override
  String get adminMetadataFieldAirTime => 'زمان پخش';

  @override
  String get adminMetadataFieldRuntime => 'مدت‌زمان به دقیقه';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'محل تولد';

  @override
  String get adminMetadataFieldBirthDate => 'تاریخ تولد';

  @override
  String get adminMetadataFieldBirthYear => 'سال تولد';

  @override
  String get adminMetadataFieldDeathDate => 'تاریخ درگذشت';

  @override
  String get adminMetadataFieldAspectRatio => 'نسبت تصویر اصلی';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'پخش پیش از فصل';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'پخش پس از فصل';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'پخش پیش از قسمت';

  @override
  String get adminMetadataNamesHelp =>
      'چند نام را با نقطه‌ویرگول (;) از هم جدا کنید.';

  @override
  String get adminMetadataSectionRatings => 'رتبه بندی ها';

  @override
  String get adminMetadataItemLocked =>
      'فراداده این مورد قفل است. پیش از شناسایی، قفل آن را باز کنید.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'نام یا شناسه خارجی را وارد کنید.';

  @override
  String get adminLibMetadataReaders => 'فراداده‌خوان‌ها';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'ارائه‌دهندگان موارد مشابه: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'ارائه‌دهندگان بخش‌های رسانه';

  @override
  String get adminLibEnableLibrary => 'فعال‌سازی کتابخانه';

  @override
  String get adminLibEnableLibraryHelp =>
      'غیرفعال‌سازی کتابخانه، آن را از دید همه کاربران پنهان می‌کند.';

  @override
  String get adminLibSaveLyricsWithMedia => 'ذخیره متن ترانه در پوشه‌های رسانه';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'استفاده از جداکننده سفارشی برچسب';

  @override
  String get adminLibCustomTagDelimiters => 'جداکننده سفارشی برچسب';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'نویسه‌هایی که به‌عنوان جداکننده برچسب‌ها استفاده می‌شوند.';

  @override
  String get adminLibDelimiterWhitelist => 'فهرست مجاز جداکننده‌ها';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'مواردی که از جداسازی برچسب‌ها مستثنا می‌شوند، در هر خط یک مورد.';

  @override
  String get adminLibDownloadLanguages => 'زبان‌های دانلود';

  @override
  String get adminLibraryFolderRequired =>
      'حداقل یک پوشه به این کتابخانه اضافه کنید.';

  @override
  String get adminRenameLibraryWarning =>
      'تغییر نام کتابخانه باعث از بین رفتن تمام فراداده‌های آن می‌شود. با احتیاط ادامه دهید.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'کتابخانه «$name» حذف شود؟ فایل‌های روی دیسک حذف نمی‌شوند.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'این مسیرهای رسانه از کتابخانه حذف می‌شوند:';

  @override
  String get adminRefreshMode => 'حالت تازه‌سازی';

  @override
  String get adminRefreshModeScan => 'اسکن فایل‌های جدید و به‌روزشده';

  @override
  String get adminRefreshModeMissing => 'جستجوی فراداده‌های ناموجود';

  @override
  String get adminReplaceTrickplayImages => 'جایگزینی تصاویر پیش‌نمایش موجود';

  @override
  String get adminRefreshDialogHelp =>
      'فراداده‌ها بر اساس تنظیمات و سرویس‌های اینترنتی فعال در داشبورد تازه‌سازی می‌شوند.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown از $total';
  }

  @override
  String get adminLiveTvTabSources => 'تیونرها و راهنمای پخش';

  @override
  String get adminLiveTvTabRecordings => 'ضبط‌ها';

  @override
  String get adminLiveTvAddTuner => 'افزودن دستگاه تیونر';

  @override
  String get adminLiveTvEditTuner => 'ویرایش دستگاه تیونر';

  @override
  String get adminLiveTvTunerType => 'نوع تیونر';

  @override
  String get adminLiveTvDetectDevices => 'شناسایی دستگاه‌های من';

  @override
  String get adminLiveTvNoNewDevices => 'دستگاه جدیدی یافت نشد';

  @override
  String get adminLiveTvDrmNote => 'کانال‌های دارای DRM درون‌ریزی نمی‌شوند.';

  @override
  String get adminLiveTvTunerSaved => 'تیونر ذخیره شد';

  @override
  String get adminLiveTvDeleteTuner => 'حذف دستگاه تیونر';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'آیا از حذف این دستگاه تیونر مطمئن هستید؟';

  @override
  String get adminLiveTvDeleteProvider => 'حذف ارائه‌دهنده راهنمای پخش';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'آیا از حذف این ارائه‌دهنده راهنمای پخش مطمئن هستید؟';

  @override
  String get adminLiveTvProviderSaved => 'ارائه‌دهنده راهنمای پخش ذخیره شد';

  @override
  String get adminLiveTvAddProvider => 'افزودن ارائه‌دهنده';

  @override
  String get adminLiveTvRefreshGuide => 'تازه‌سازی داده‌های راهنمای پخش';

  @override
  String get adminLiveTvMapChannels => 'نگاشت کانال‌ها';

  @override
  String get adminLiveTvNoTunerChannels => 'کانال تیونری یافت نشد';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'مسیر یا نشانی URL یک فایل XMLTV. سرور آن را می‌خواند و برای یافتن به‌روزرسانی‌ها بررسی می‌کند. ایجاد و به‌روزرسانی این فایل بر عهده شماست.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'ایجاد حساب کاربری در $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'وارد شوید';

  @override
  String get adminLiveTvSdLineup => 'چیدمان کانال‌ها';

  @override
  String get adminLiveTvSdSelectLineup =>
      'یک چیدمان کانال انتخاب کنید. اگر موردی نمایش داده نمی‌شود، نام کاربری، رمز عبور و کد پستی خود را بررسی کنید.';

  @override
  String get adminLiveTvGuideDays =>
      'تعداد روزهای داده راهنمای پخش برای دانلود';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'تعداد روزهای بیشتر به شما امکان می‌دهد برای زمان‌های دورتر برنامه‌ریزی کنید و فهرست برنامه‌های بیشتری ببینید، اما دانلود زمان بیشتری می‌برد. حالت خودکار مقداری را بر اساس تعداد کانال‌ها انتخاب می‌کند.';

  @override
  String get adminLiveTvRecordingPath => 'مسیر پیش‌فرض ضبط';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'محل ذخیره ضبط‌ها. در صورت خالی بودن، از پوشه داده‌های برنامه سرور استفاده می‌شود.';

  @override
  String get adminLiveTvStartWhenPossible => 'شروع در صورت امکان';

  @override
  String get adminLiveTvStopWhenPossible => 'توقف در صورت امکان';

  @override
  String get adminLiveTvMinutesBefore => 'دقیقه قبل';

  @override
  String get adminLiveTvMinutesAfter => 'دقیقه بعد';

  @override
  String get adminLiveTvSectionGuide => 'داده‌های راهنمای پخش';

  @override
  String get adminLiveTvSectionDefaultRecording => 'تنظیمات پیش‌فرض ضبط';

  @override
  String get adminLiveTvSectionMetadata => 'فراداده ضبط';

  @override
  String adminUserLastActivity(String time) {
    return 'آخرین فعالیت $time';
  }

  @override
  String get adminCurrentPassword => 'رمز عبور فعلی';

  @override
  String get adminChannelAccess => 'دسترسی به کانال‌ها';

  @override
  String get adminDeviceAccess => 'دسترسی به دستگاه‌ها';

  @override
  String get adminDeleteFromAllLibraries => 'همه کتابخانه‌ها';

  @override
  String get adminUserDisabledBanner =>
      'این کاربر غیرفعال است. برای اینکه دوباره بتواند وارد شود، گزینه «غیرفعال» را در بخش مجوزها خاموش کنید.';

  @override
  String get adminNewPasswordEmpty => 'رمز عبور جدید نمی‌تواند خالی باشد';

  @override
  String get adminScheduleStartBeforeEnd =>
      'زمان شروع باید پیش از زمان پایان باشد';

  @override
  String get adminDashboardAlerts => 'هشدارها';

  @override
  String get adminSessionGoHome => 'رفتن به صفحه خانه';

  @override
  String get adminPlayMethodRemux => 'در حال تغییر کانتینر';

  @override
  String get adminPlayMethodDirectStream => 'در حال استریم مستقیم';

  @override
  String get adminPlayMethodDirectPlay => 'در حال پخش مستقیم';

  @override
  String get adminLogLevelTrace => 'ردیابی';

  @override
  String get adminLogLevelDebug => 'اشکال‌زدایی';

  @override
  String get adminLogLevelInformation => 'اطلاعات';

  @override
  String get adminLogLevelWarning => 'هشدار';

  @override
  String get adminLogLevelError => 'خطا';

  @override
  String get adminLogLevelCritical => 'بحرانی';

  @override
  String get adminLogLevelNone => 'هیچ‌کدام';

  @override
  String get adminActivityAllUsers => 'همه کاربران';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'آخرین اجرا: $time، به مدت $duration.';
  }

  @override
  String get adminTaskResultFailed => 'ناموفق';

  @override
  String get adminTaskResultCancelled => 'لغوشده';

  @override
  String get adminTaskResultAborted => 'متوقف‌شده به‌دلیل خاموش شدن سرور';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds ثانیه';
  }

  @override
  String get adminDeleteTaskTrigger => 'حذف محرک وظیفه';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'آیا از حذف این محرک وظیفه مطمئن هستید؟';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'هر $minutes دقیقه';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'هر $hours ساعت';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes دقیقه';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours ساعت';
  }

  @override
  String get adminTimeLimitHours => 'محدودیت زمانی (ساعت)';

  @override
  String get adminTranscodingDecodingFor =>
      'فعال‌سازی رمزگشایی سخت‌افزاری برای';

  @override
  String get adminTranscodingThreadCountHelp =>
      'حداکثر تعداد رشته‌هایی که بازرمزگذاری می‌تواند استفاده کند. تعداد کمتر رشته‌ها، مصرف CPU را کاهش می‌دهد، اما ممکن است برای پخش روان بیش‌ازحد کند باشد.';

  @override
  String get adminTranscodingThreadMax => 'حداکثر';

  @override
  String get adminTranscodingFfmpegPath => 'مسیر FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'نسخه FFmpeg مورد استفاده سرور. این مورد روی سرور تنظیم می‌شود، نه اینجا.';

  @override
  String get adminTranscodingAudioSeek => 'روش جابه‌جایی زمانی صدا';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'نحوه مدیریت صدا توسط سرور هنگام جابه‌جایی زمانی در استریم HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'برش صدای کپی‌شده';

  @override
  String get adminTranscodingTranscodeAudio => 'بازرمزگذاری صدا';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'حداقل زمان برای ادامه پخش کتاب صوتی (دقیقه)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'هر کتاب صوتی که پیش از این زمان متوقف شود، پخش‌نشده محسوب می‌شود.';

  @override
  String get adminResumeAudiobookRemaining =>
      'دقایق باقی‌مانده برای ادامه پخش کتاب صوتی';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'هر کتاب صوتی که هنگام توقف، کمتر از این تعداد دقیقه از آن باقی مانده باشد، پخش‌شده محسوب می‌شود.';

  @override
  String get adminBrandingSplashSection => 'صفحه آغازین';

  @override
  String get adminBrandingSectionWebClient => 'کلاینت وب';

  @override
  String get adminBrandingSplashSizeHint =>
      'تصاویر سفارشی باید نسبت تصویر 16x9 و حداقل اندازه 1920x1080 داشته باشند.';

  @override
  String get adminNetworkingSectionServerAddress => 'تنظیمات نشانی سرور';

  @override
  String get adminNetworkingSectionHttps => 'تنظیمات HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess => 'تنظیمات دسترسی از راه‌دور';

  @override
  String get adminNetworkingSectionIpProtocols => 'پروتکل‌های IP';

  @override
  String get adminNetworkingSectionDiscovery => 'کشف شبکه';

  @override
  String get adminNetworkingSectionFirewall => 'تنظیمات فایروال و پروکسی';

  @override
  String get adminNetworkingLocalHttpPort => 'شماره پورت محلی HTTP';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'شماره پورت TCP برای سرور HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'شنود روی پورت HTTPS. برای اعمال این گزینه، باید گواهینامه معتبری نیز تنظیم شده باشد.';

  @override
  String get adminNetworkingLocalHttpsPort => 'شماره پورت محلی HTTPS';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'شماره پورت TCP برای سرور HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'یک زیرمسیر به URL سرور اضافه می‌کند، برای مثال https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'اتصال به نشانی شبکه محلی';

  @override
  String get adminNetworkingBindAddressHelp =>
      'نشانی IP محلی سرور HTTP را بازنویسی می‌کند. برای اتصال به همه نشانی‌ها، این فیلد را خالی بگذارید. تغییر آن نیازمند راه‌اندازی مجدد است.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'نشانی‌های IP یا مقادیر IP/netmask شبکه‌هایی که برای محدودیت‌های پهنای باند و دسترسی از راه‌دور، محلی محسوب می‌شوند. برای محلی در نظر گرفتن همه نشانی‌های RFC1918، این فیلد را خالی بگذارید.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'نشانی‌های IP یا نام میزبان پروکسی‌های پیش روی این سرور. برای خواندن هدرهای X-Forwarded-For لازم است. تغییر آن نیازمند راه‌اندازی مجدد است.';

  @override
  String get adminNetworkingCustomCertPath => 'مسیر گواهینامه SSL سفارشی';

  @override
  String get adminNetworkingCertPathHelp =>
      'مسیر فایل PKCS #12 شامل گواهینامه و کلید خصوصی، برای TLS روی دامنه سفارشی.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'اگر گواهینامه شما به رمز عبور نیاز دارد، آن را وارد کنید.';

  @override
  String get adminNetworkingAllowRemote => 'اجازه اتصال از راه‌دور به این سرور';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'در صورت غیرفعال بودن، همه اتصال‌های از راه‌دور مسدود می‌شوند.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'نشانی‌های IP یا مقادیر IP/netmask شبکه‌های از راه‌دور. برای مجاز کردن همه نشانی‌های از راه‌دور، این فیلد را خالی بگذارید.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'حالت فیلتر نشانی IP از راه‌دور';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'پورت عمومی نگاشت‌شده به پورت محلی HTTP.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'پورت عمومی نگاشت‌شده به پورت محلی HTTPS.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'فعال‌سازی کشف خودکار';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'به برنامه‌ها اجازه می‌دهد این سرور را روی پورت UDP شماره 7359 پیدا کنند.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'استفاده از URI منتشرشده یکسان برای دسترسی داخلی و خارجی به سرور';

  @override
  String get adminNetworkingPublishedUri => 'URI منتشرشده سرور';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'URI ارائه‌شده توسط سرور را بر اساس رابط شبکه یا نشانی IP کلاینت بازنویسی می‌کند.';

  @override
  String get adminNetworkingInternalUri => 'URI داخلی';

  @override
  String get adminNetworkingInternalUriHelp =>
      'URI منتشرشده سرور برای دسترسی داخلی.';

  @override
  String get adminNetworkingExternalUri => 'URI خارجی';

  @override
  String get adminNetworkingExternalUriHelp =>
      'URI منتشرشده سرور برای دسترسی خارجی.';

  @override
  String get adminNetworkingOtherPublishedUris => 'سایر URI‌های منتشرشده';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI‌های مخصوص یک زیرشبکه یا رابط شبکه، به‌صورت subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'ایجاد و بازیابی نسخه‌های لحظه‌ای از سرور. این نسخه‌ها می‌توانند شامل پایگاه داده، فراداده، زیرنویس و تصاویر پیش‌نمایش (trickplay) باشند.';

  @override
  String get adminBackupDisclaimer =>
      'بسته به حجم کتابخانه شما، پشتیبان‌گیری ممکن است مدتی طول بکشد.';

  @override
  String get adminBackupTasksWarningTitle =>
      'وظایف زمان‌بندی‌شده در حال اجرا هستند';

  @override
  String get adminBackupTasksWarning =>
      'پیش از ایجاد نسخه پشتیبان، این وظایف را متوقف کنید یا منتظر پایان آن‌ها بمانید.';

  @override
  String get adminBackupArchiveNotFound =>
      'سرور نتوانست این آرشیو پشتیبان را پیدا کند.';

  @override
  String get adminRestoreInProgress => 'در حال بازیابی';

  @override
  String get adminRestoreWaitingForServer =>
      'در انتظار آنلاین شدن دوباره سرور.';

  @override
  String get adminRestoreSucceeded => 'بازیابی تکمیل شد';

  @override
  String get adminLogWatch => 'تماشا';

  @override
  String get adminLogStopWatching => 'توقف تماشا';

  @override
  String get adminPluginInstallConfirmTitle => 'تأیید نصب افزونه';

  @override
  String get adminPluginInstallDisclaimer =>
      'نصب افزونه شخص ثالث با خطراتی همراه است. این افزونه ممکن است حاوی کد ناپایدار یا مخرب باشد و در هر زمان تغییر کند. تنها افزونه‌هایی را نصب کنید که به سازنده آن‌ها اعتماد دارید و از عملکردشان آگاه هستید؛ مواردی مانند ارسال درخواست به سرویس‌های خارجی، کند کردن اسکن کتابخانه یا افزودن پردازش در پس‌زمینه.';

  @override
  String get adminGroupOverview => 'نمای کلی';

  @override
  String get adminGroupLibrary => 'کتابخانه';

  @override
  String get adminGroupPlayback => 'پخش';

  @override
  String get adminGroupPeople => 'مردم';

  @override
  String get adminGroupSystem => 'سیستم';

  @override
  String get adminAreasLabel => 'بخش‌های مدیریت';

  @override
  String get adminPagesLabel => 'صفحات';

  @override
  String get adminPageDescDashboard => 'سلامت سرور، نشست‌ها و فعالیت‌های اخیر';

  @override
  String get adminPageDescAnalytics => 'حجم کتابخانه‌ها، کدک‌ها و فرمت‌ها';

  @override
  String get adminPageDescActivity => 'همه رویدادهای ثبت‌شده در سرور';

  @override
  String get adminPageDescTasks => 'اسکن‌ها، پاک‌سازی‌ها و محرک‌های آن‌ها';

  @override
  String get adminPageDescLibraries =>
      'پوشه‌ها، اسکنرها و دریافت‌کننده‌های فراداده';

  @override
  String get adminPageDescDisplay => 'نحوه نمایش کتابخانه‌ها به کاربران';

  @override
  String get adminPageDescMetadata => 'زبان، کشور و تصاویر پیش‌فرض';

  @override
  String get adminPageDescNfo => 'خواندن و ذخیره فایل‌های NFO سازگار با Kodi';

  @override
  String get adminPageDescLiveTv => 'تیونرها، داده‌های راهنمای پخش و ضبط‌ها';

  @override
  String get adminPageDescTranscoding =>
      'شتاب‌دهی سخت‌افزاری، کدگذارها و نگاشت تن';

  @override
  String get adminPageDescResume =>
      'زمان محسوب شدن موارد به‌عنوان شروع‌شده یا پخش‌شده';

  @override
  String get adminPageDescStreaming => 'محدودیت نرخ بیت از راه‌دور';

  @override
  String get adminPageDescTrickplay => 'تصاویر بندانگشتی پیش‌نمایش جابه‌جایی';

  @override
  String get adminPageDescUsers => 'حساب‌ها، دسترسی و کنترل والدین';

  @override
  String get adminPageDescDevices => 'دستگاه‌های واردشده و نام آن‌ها';

  @override
  String get adminPageDescApiKeys => 'کلیدهای برنامه‌ها و اسکریپت‌ها';

  @override
  String get adminPageDescSettings => 'نام سرور، زبان، مسیرها و عملکرد';

  @override
  String get adminPageDescBranding => 'پیام ورود، CSS سفارشی و صفحه آغازین';

  @override
  String get adminPageDescNetworking =>
      'پورت‌ها، HTTPS، LAN و دسترسی از راه‌دور';

  @override
  String get adminPageDescPlugins => 'افزونه‌های نصب‌شده و کاتالوگ';

  @override
  String get adminPageDescRepositories => 'منبع دریافت افزونه‌ها';

  @override
  String get adminPageDescBackups => 'ایجاد و بازیابی نسخه‌های پشتیبان سرور';

  @override
  String get adminPageDescLogs => 'فایل‌های گزارش سرور';

  @override
  String adminSearchSettingsHint(int count) {
    return 'جستجو در $count تنظیم';
  }

  @override
  String get adminSearchNoResults => 'هیچ تنظیمی مطابقت ندارد';

  @override
  String get adminSearchClear => 'پاک کردن جستجو';

  @override
  String get adminUnsavedChanges => 'تغییرات ذخیره‌نشده';

  @override
  String get adminDiscard => 'لغو تغییرات';

  @override
  String get adminLeaveTitle => 'تغییرات ذخیره‌نشده لغو شوند؟';

  @override
  String get adminLeaveMessage => 'تغییرات این صفحه هنوز ذخیره نشده‌اند.';

  @override
  String get adminKeepEditing => 'ادامه ویرایش';

  @override
  String get adminDashboardLoadFailed => 'داشبورد بارگیری نشد';

  @override
  String get adminMediaOverview => 'مروری بر رسانه ها';

  @override
  String get adminMediaTotalsError => 'مجموع رسانه سرور بارگیری نشد.';

  @override
  String get adminMediaOverviewSubtitle =>
      'یک مطالعه سریع در مورد مقدار محتوا در این سرور.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'به‌روزرسانی‌های افزونه موجود است: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'افزونه هایی که نیاز به راه اندازی مجدد دارند: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'کارهای برنامه ریزی شده ناموفق: $count';
  }

  @override
  String get analyticsMediaDistribution => 'توزیع رسانه ای';

  @override
  String get analyticsVideoCodecs => 'کدک های ویدیویی';

  @override
  String get analyticsAudioCodecs => 'کدک های صوتی';

  @override
  String get analyticsContainers => 'ظروف';

  @override
  String get analyticsTopGenres => 'ژانرهای برتر';

  @override
  String get analyticsReleaseYears => 'سال های انتشار';

  @override
  String get analyticsContentRatings => 'رتبه بندی محتوا';

  @override
  String get analyticsRuntimeBuckets => 'سطل های زمان اجرا';

  @override
  String get analyticsFileFormats => 'فرمت های فایل';

  @override
  String get analyticsNoData => 'داده ای موجود نیست.';

  @override
  String get adminServerInfo => 'اطلاعات سرور';

  @override
  String get adminRestartPending => 'راه اندازی مجدد در انتظار';

  @override
  String get adminServerPaths => 'مسیرهای سرور';

  @override
  String get adminServerActions => 'اقدامات سرور';

  @override
  String get adminRestartServer => 'سرور را مجددا راه اندازی کنید';

  @override
  String get adminShutdownServer => 'خاموش شدن سرور';

  @override
  String get adminLibraryScanStarted => 'اسکن کتابخانه شروع شد';

  @override
  String errorGeneric(String error) {
    return 'خطا: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'راه اندازی مجدد سرور در حال انجام است';

  @override
  String get adminServerRebootMessage =>
      'راه اندازی مجدد سرور در حال انجام است، لطفاً Moonfin را مجددا راه اندازی کنید';

  @override
  String get adminActiveSessions => 'جلسات فعال';

  @override
  String get adminSessionsLoadFailed => 'جلسات بارگیری نشد';

  @override
  String get adminNoActiveSessions => 'بدون جلسه فعال';

  @override
  String get adminRecentActivity => 'فعالیت اخیر';

  @override
  String get adminNoRecentActivity => 'هیچ فعالیت اخیری وجود ندارد';

  @override
  String adminCommandFailed(String error) {
    return 'دستور ناموفق بود: $error';
  }

  @override
  String get adminSendMessage => 'ارسال پیام';

  @override
  String get adminMessageTextHint => 'متن پیام';

  @override
  String get adminSetVolume => 'تنظیم صدا';

  @override
  String get sessionPrev => 'قبلی';

  @override
  String get sessionRewind => 'عقب';

  @override
  String get sessionForward => 'جلو';

  @override
  String get sessionNext => 'بعدی';

  @override
  String get sessionVolumeDown => 'جلد –';

  @override
  String get sessionVolumeUp => 'جلد +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'در حال پخش';

  @override
  String get volume => 'میزان صدا';

  @override
  String get actions => 'اقدامات';

  @override
  String get videoCodec => 'کدک ویدیویی';

  @override
  String get audioCodec => 'کدک صوتی';

  @override
  String get hwAccel => 'شتاب سخت‌افزاری';

  @override
  String get completion => 'تکمیل';

  @override
  String get adminClearDates => 'تاریخ ها را پاک کنید';

  @override
  String get adminActivitySeverityAll => 'همه سطوح اهمیت';

  @override
  String get adminActivityDateRange => 'بازه زمانی';

  @override
  String adminActivityLoadFailed(String error) {
    return 'گزارش فعالیت بارگیری نشد: $error';
  }

  @override
  String get adminNoActivityEntries => 'هیچ ورودی فعالیتی وجود ندارد';

  @override
  String get adminEditDeviceName => 'ویرایش نام دستگاه';

  @override
  String get adminCustomName => 'نام سفارشی';

  @override
  String get adminDeviceNameUpdated => 'نام دستگاه به روز شد';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'دستگاه به‌روزرسانی نشد: $error';
  }

  @override
  String get adminDeleteDevice => 'دستگاه را حذف کنید';

  @override
  String get adminDeviceDeleted => 'دستگاه حذف شد';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'دستگاه حذف نشد: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'دستگاه «$name» حذف شود؟ کاربر باید دوباره در این دستگاه وارد شود.';
  }

  @override
  String get adminDeleteAllDevices => 'حذف همه دستگاه‌ها';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count دستگاه حذف شود؟ کاربران متأثر باید دوباره وارد شوند. دستگاه فعلی شما تحت تأثیر قرار نمی‌گیرد.';
  }

  @override
  String get adminDevicesDeletedAll => 'دستگاه‌ها حذف شدند';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'برخی دستگاه‌ها حذف شدند؛ $count دستگاه حذف نشد.';
  }

  @override
  String get adminDevicesLoadFailed => 'دستگاه‌ها بارگیری نشد';

  @override
  String get adminSearchDevices => 'جستجوی دستگاه ها';

  @override
  String get adminThisDevice => 'این دستگاه';

  @override
  String get adminEditName => 'ویرایش نام';

  @override
  String get adminLibrariesLoadFailed => 'کتابخانه ها بارگیری نشد';

  @override
  String get adminNoLibraries => 'هیچ کتابخانه ای پیکربندی نشده است';

  @override
  String get adminScanAllLibraries => 'اسکن تمام کتابخانه ها';

  @override
  String get adminAddLibrary => 'افزودن کتابخانه';

  @override
  String adminScanFailed(String error) {
    return 'اسکن شروع نشد: $error';
  }

  @override
  String get adminRenameLibrary => 'تغییر نام کتابخانه';

  @override
  String get adminNewName => 'نام جدید';

  @override
  String adminLibraryRenamed(String name) {
    return 'کتابخانه به \"$name\" تغییر نام داد';
  }

  @override
  String adminRenameFailed(String error) {
    return 'تغییر نام انجام نشد: $error';
  }

  @override
  String get adminDeleteLibrary => 'حذف کتابخانه';

  @override
  String adminLibraryDeleted(String name) {
    return 'کتابخانه \"$name\" حذف شد';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'کتابخانه حذف نشد: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'مسیر اضافه نشد: $error';
  }

  @override
  String get adminRemovePath => 'مسیر را حذف کنید';

  @override
  String adminRemovePathConfirm(String path) {
    return '«$path» از این کتابخانه حذف شود؟';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'مسیر حذف نشد: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'کتابخانه بارگیری نشد';

  @override
  String get adminNoMediaPaths => 'هیچ مسیر رسانه ای پیکربندی نشده است';

  @override
  String get adminAddPath => 'اضافه کردن مسیر';

  @override
  String get adminBrowseFilesystem => 'مرور سیستم فایل سرور:';

  @override
  String get adminPreferredMetadataLanguage => 'زبان فراداده ترجیحی';

  @override
  String get adminMetadataLanguageHint => 'به عنوان مثال en, de, fr';

  @override
  String get adminMetadataCountryCode => 'کد کشور فراداده';

  @override
  String get adminMetadataCountryHint => 'به عنوان مثال ایالات متحده، DE، FR';

  @override
  String get adminLibraryTabPaths => 'مسیرها';

  @override
  String get adminLibraryTabOptions => 'گزینه‌ها';

  @override
  String get adminLibraryTabDownloaders => 'دانلودکننده‌ها';

  @override
  String get adminLibMetadataSavers => 'ذخیره‌کننده‌های فراداده';

  @override
  String get adminLibSubtitleDownloaders => 'دانلودکننده‌های زیرنویس';

  @override
  String get adminLibLyricDownloaders => 'دانلودکننده‌های متن ترانه';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'دانلودکننده‌های فراداده: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'دریافت‌کننده‌های تصویر: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'این سرور هیچ دانلودکننده‌ای برای این نوع کتابخانه ارائه نمی‌دهد.';

  @override
  String get adminLibrarySectionGeneral => 'عمومی';

  @override
  String get adminLibrarySectionMetadata => 'فراداده';

  @override
  String get adminLibrarySectionEmbedded => 'اطلاعات توکار';

  @override
  String get adminLibrarySectionSubtitles => 'زیرنویس‌ها';

  @override
  String get adminLibrarySectionImages => 'تصاویر';

  @override
  String get adminLibrarySectionSeries => 'سریال‌ها';

  @override
  String get adminLibrarySectionMusic => 'موسیقی';

  @override
  String get adminLibrarySectionMovies => 'فیلم‌ها';

  @override
  String get adminLibRealtimeMonitor => 'فعال کردن پایش بی‌درنگ';

  @override
  String get adminLibRealtimeMonitorHint =>
      'تغییرات فایل‌ها شناسایی و به‌طور خودکار پردازش می‌شوند.';

  @override
  String get adminLibEnablePhotos => 'نمایش عکس‌ها';

  @override
  String get adminLibSaveLocalMetadata => 'ذخیره آثار هنری در پوشه‌های رسانه';

  @override
  String get adminLibRefreshInterval => 'به‌روزرسانی خودکار فراداده';

  @override
  String get adminLibRefreshNever => 'هرگز';

  @override
  String get adminLibDefault => 'پیش‌فرض';

  @override
  String get adminLibDisplayTitle => 'نمایش';

  @override
  String get adminLibDisplaySection => 'نمایش کتابخانه';

  @override
  String get adminLibFolderView =>
      'نمایش نمای پوشه برای نشان دادن پوشه‌های رسانه ساده';

  @override
  String get adminLibSpecialsInSeasons =>
      'نمایش قسمت‌های ویژه در فصلی که پخش شده‌اند';

  @override
  String get adminLibGroupMovies => 'گروه‌بندی فیلم‌ها در مجموعه‌ها';

  @override
  String get adminLibGroupShows => 'گروه‌بندی سریال‌ها در مجموعه‌ها';

  @override
  String get adminLibExternalSuggestions => 'نمایش محتوای خارجی در پیشنهادها';

  @override
  String get adminLibDateAddedSection => 'رفتار تاریخ افزودن';

  @override
  String get adminLibDateAddedLabel => 'استفاده از تاریخ افزودن بر اساس';

  @override
  String get adminLibDateAddedImport => 'تاریخ پویش در کتابخانه';

  @override
  String get adminLibDateAddedFile => 'تاریخ ایجاد فایل';

  @override
  String get adminLibMetadataTitle => 'فراداده و تصاویر';

  @override
  String get adminLibMetadataLangSection => 'زبان ترجیحی فراداده';

  @override
  String get adminLibChaptersSection => 'فصل‌ها';

  @override
  String get adminLibDummyChapterDuration => 'مدت فصل ساختگی (ثانیه)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'طول فصل‌هایی که برای رسانه‌های بدون فصل ساخته می‌شوند. برای غیرفعال کردن روی 0 تنظیم کنید.';

  @override
  String get adminLibChapterImageResolution => 'وضوح تصویر فصل';

  @override
  String get adminLibNfoTitle => 'تنظیمات NFO';

  @override
  String get adminLibNfoHelp =>
      'فراداده NFO با Kodi و کلاینت‌های مشابه سازگار است. این تنظیمات برای همه کتابخانه‌هایی که فراداده NFO ذخیره می‌کنند اعمال می‌شود.';

  @override
  String get adminLibKodiUser =>
      'کاربری که داده‌های تماشای او در فایل‌های NFO ذخیره می‌شود';

  @override
  String get adminLibSaveImagePaths => 'ذخیره مسیر تصاویر در فایل‌های NFO';

  @override
  String get adminLibPathSubstitution =>
      'فعال کردن جایگزینی مسیر برای مسیرهای تصویر NFO';

  @override
  String get adminLibExtraThumbs =>
      'کپی تصاویر extrafanart در پوشه extrathumbs';

  @override
  String get adminLibNone => 'هیچ‌کدام';

  @override
  String adminLibRefreshDays(int days) {
    return '$days روز';
  }

  @override
  String get adminLibEmbeddedTitles => 'استفاده از عنوان‌های توکار';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'استفاده از عنوان‌های توکار برای موارد اضافی';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'استفاده از اطلاعات توکار قسمت';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'اجازه زیرنویس‌های توکار';

  @override
  String get adminLibEmbeddedAllowAll => 'اجازه همه';

  @override
  String get adminLibEmbeddedAllowText => 'فقط متنی';

  @override
  String get adminLibEmbeddedAllowImage => 'فقط تصویری';

  @override
  String get adminLibEmbeddedAllowNone => 'هیچ‌کدام';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'رد کردن دانلود در صورت وجود زیرنویس توکار';

  @override
  String get adminLibSkipIfAudioMatches =>
      'رد کردن دانلود اگر ترک صوتی با زبان دانلود مطابقت داشته باشد';

  @override
  String get adminLibRequirePerfectMatch => 'الزام تطابق کامل زیرنویس';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'ذخیره زیرنویس‌ها در پوشه‌های رسانه';

  @override
  String get adminLibChapterImageExtraction => 'استخراج تصاویر فصل';

  @override
  String get adminLibChapterImagesDuringScan =>
      'استخراج تصاویر فصل هنگام پویش کتابخانه';

  @override
  String get adminLibTrickplayExtraction =>
      'فعال کردن استخراج تصاویر Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'استخراج تصاویر Trickplay هنگام پویش کتابخانه';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'ذخیره تصاویر Trickplay در پوشه‌های رسانه';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'ادغام خودکار سریال‌هایی که در چند پوشه پراکنده‌اند';

  @override
  String get adminLibSeasonZeroName => 'نام نمایشی فصل صفر';

  @override
  String get adminLibLufsScan => 'فعال کردن پویش LUFS برای یکسان‌سازی صدا';

  @override
  String get adminLibPreferNonstandardArtist =>
      'ترجیح برچسب هنرمندان غیراستاندارد';

  @override
  String get adminLibAutoAddToCollection =>
      'افزودن خودکار فیلم‌ها به مجموعه‌ها';

  @override
  String get adminLibraryNameRequired => 'نام کتابخانه الزامی است';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'کتابخانه ایجاد نشد: $error';
  }

  @override
  String get adminLibraryName => 'نام کتابخانه';

  @override
  String get adminSelectedPaths => 'مسیرهای انتخاب شده:';

  @override
  String get adminCreateLibrary => 'ایجاد کتابخانه';

  @override
  String get paths => 'مسیرها:';

  @override
  String get adminDisableUser => 'کاربر را غیرفعال کنید';

  @override
  String get adminEnableUser => 'کاربر را فعال کنید';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name غیرفعال شود؟ آنها نمی توانند وارد سیستم شوند.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name فعال شود؟ آنها می توانند دوباره وارد سیستم شوند.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'کاربر \"$name\" غیرفعال شد';
  }

  @override
  String adminUserEnabled(String name) {
    return 'کاربر \"$name\" فعال شد';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'خط مشی کاربر به روز نشد: $error';
  }

  @override
  String get adminUsersLoadFailed => 'بارگیری کاربران انجام نشد';

  @override
  String get adminSearchUsers => 'جستجوی کاربران';

  @override
  String get adminEditUser => 'ویرایش کاربر';

  @override
  String get adminAddUser => 'افزودن کاربر';

  @override
  String adminUserCreateFailed(String error) {
    return 'کاربر ایجاد نشد: $error';
  }

  @override
  String get adminCreateUser => 'کاربر ایجاد کنید';

  @override
  String get adminPasswordOptional => 'رمز عبور (اختیاری)';

  @override
  String get adminUsernameRequired => 'نام کاربری نمی تواند خالی باشد';

  @override
  String adminSaveFailed(String error) {
    return 'ذخیره نشد: $error';
  }

  @override
  String get adminPasswordsMismatch => 'گذرواژه ها مطابقت ندارند';

  @override
  String adminFailed(String error) {
    return 'ناموفق: $error';
  }

  @override
  String get adminUserLoadFailed => 'کاربر بارگیری نشد';

  @override
  String get adminDeleteUser => 'حذف کاربر';

  @override
  String get admin => 'مدیر';

  @override
  String get adminFullAccessWarning =>
      'مدیران دسترسی کامل به سرور دارند. با احتیاط اعطا کنید.';

  @override
  String get administrator => 'مدیر';

  @override
  String get adminHiddenUser => 'کاربر پنهان';

  @override
  String get adminAllowMediaPlayback => 'اجازه پخش رسانه را بدهید';

  @override
  String get adminAllowAudioTranscoding => 'اجازه رمزگذاری صدا';

  @override
  String get adminAllowVideoTranscoding => 'اجازه رمزگذاری ویدیو';

  @override
  String get adminAllowRemuxing => 'اجازه ریمکس کردن';

  @override
  String get adminForceRemoteTranscoding => 'اجباری رمزگذاری منبع از راه دور';

  @override
  String get adminAllowContentDownloading => 'اجازه دانلود محتوا';

  @override
  String get adminAllowPublicSharing => 'اجازه اشتراک گذاری عمومی';

  @override
  String get adminAllowRemoteControl =>
      'اجازه کنترل از راه دور سایر کاربران را بدهید';

  @override
  String get adminAllowSharedDeviceControl => 'اجازه کنترل دستگاه مشترک';

  @override
  String get adminAllowRemoteAccess => 'اجازه دسترسی از راه دور';

  @override
  String get adminLeaveEmptyNoLimit => 'بدون محدودیت خالی بگذارید';

  @override
  String get adminMaxActiveSessions => 'حداکثر جلسات فعال';

  @override
  String get adminAllowLiveTvAccess => 'اجازه دسترسی به تلویزیون زنده';

  @override
  String get adminAllowLiveTvManagement => 'اجازه مدیریت تلویزیون زنده';

  @override
  String get adminAllowCollectionManagement => 'اجازه مدیریت مجموعه';

  @override
  String get adminAllowSubtitleManagement => 'اجازه مدیریت زیرنویس';

  @override
  String get adminAllowLyricManagement => 'اجازه مدیریت غزل';

  @override
  String get adminEnableAllLibraryAccess =>
      'دسترسی به تمام کتابخانه ها را فعال کنید';

  @override
  String get adminChangePassword => 'رمز عبور را تغییر دهید';

  @override
  String get adminNewPassword => 'رمز عبور جدید';

  @override
  String get adminConfirmPassword => 'رمز عبور را تایید کنید';

  @override
  String get adminSetPassword => 'رمز عبور را تنظیم کنید';

  @override
  String get adminResetPassword => 'بازنشانی رمز عبور';

  @override
  String get adminPasswordReset => 'بازنشانی رمز عبور';

  @override
  String get adminPasswordUpdated => 'رمز به روز شد';

  @override
  String get adminUserSettings => 'تنظیمات کاربر';

  @override
  String get adminLibraryAccess => 'دسترسی به کتابخانه';

  @override
  String get adminEnableAllDevices => 'دسترسی به همه دستگاه ها را فعال کنید';

  @override
  String get adminEnableAllChannels => 'دسترسی به همه کانال ها را فعال کنید';

  @override
  String get adminParentalControl => 'کنترل والدین';

  @override
  String get adminMaxParentalRating => 'حداکثر رده‌بندی سنی مجاز';

  @override
  String get adminMaxParentalRatingHint =>
      'محتوای با رده‌بندی بالاتر از این کاربر پنهان می‌شود.';

  @override
  String get adminParentalRatingNone => 'هیچ‌کدام';

  @override
  String get adminBlockUnratedItems =>
      'مسدود کردن مواردی که اطلاعات رده‌بندی ندارند یا رده‌بندی‌شان ناشناخته است';

  @override
  String get adminUnratedBook => 'کتاب‌ها';

  @override
  String get adminUnratedChannelContent => 'کانال‌ها';

  @override
  String get adminUnratedLiveTvChannel => 'تلویزیون زنده';

  @override
  String get adminUnratedMovie => 'فیلم‌ها';

  @override
  String get adminUnratedMusic => 'موسیقی';

  @override
  String get adminUnratedTrailer => 'تریلرها';

  @override
  String get adminUnratedSeries => 'سریال‌ها';

  @override
  String get adminAccessSchedules => 'زمان‌بندی‌های دسترسی';

  @override
  String get adminAccessSchedulesHint =>
      'دسترسی فقط در زمان‌های زمان‌بندی‌شده زیر مجاز است. وقتی زمان‌بندی‌ای تنظیم نشده باشد، دسترسی در تمام طول روز مجاز است.';

  @override
  String get adminAddSchedule => 'افزودن زمان‌بندی';

  @override
  String get adminScheduleDay => 'روز';

  @override
  String get adminScheduleStart => 'شروع';

  @override
  String get adminScheduleEnd => 'پایان';

  @override
  String get adminDayEveryday => 'هر روز';

  @override
  String get adminDayWeekday => 'روزهای هفته';

  @override
  String get adminDayWeekend => 'آخر هفته';

  @override
  String get adminDaySunday => 'یکشنبه';

  @override
  String get adminDayMonday => 'دوشنبه';

  @override
  String get adminDayTuesday => 'سه‌شنبه';

  @override
  String get adminDayWednesday => 'چهارشنبه';

  @override
  String get adminDayThursday => 'پنجشنبه';

  @override
  String get adminDayFriday => 'جمعه';

  @override
  String get adminDaySaturday => 'شنبه';

  @override
  String get adminAllowedTags => 'برچسب‌های مجاز';

  @override
  String get adminAllowedTagsHint =>
      'فقط محتوای دارای این برچسب‌ها نمایش داده می‌شود. برای اجازه به همه، خالی بگذارید.';

  @override
  String get adminBlockedTags => 'برچسب‌های مسدود';

  @override
  String get adminBlockedTagsHint =>
      'محتوای دارای این برچسب‌ها از این کاربر پنهان می‌شود.';

  @override
  String get adminAddTag => 'افزودن برچسب';

  @override
  String get adminAuthProvider => 'ارائه‌دهنده احراز هویت';

  @override
  String get adminPasswordResetProvider => 'ارائه‌دهنده بازنشانی رمز عبور';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'حداکثر تلاش‌های ناموفق ورود پیش از قفل شدن';

  @override
  String get adminLoginAttemptsHint =>
      'برای مقدار پیش‌فرض روی 0 و برای غیرفعال کردن قفل شدن روی -1 تنظیم کنید.';

  @override
  String get adminSyncPlayAccess => 'دسترسی SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin => 'اجازه ساخت و پیوستن به گروه‌ها';

  @override
  String get adminSyncPlayJoin => 'اجازه پیوستن به گروه‌ها';

  @override
  String get adminSyncPlayNone => 'بدون دسترسی';

  @override
  String get adminContentDeletionFolders => 'اجازه حذف محتوا از';

  @override
  String get adminResetPasswordWarning =>
      'با این کار رمز عبور حذف می شود. کاربر می تواند بدون رمز ورود وارد شود.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'سرور HTTP را برگرداند $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'آیا مطمئن هستید که می خواهید $name را حذف کنید؟';
  }

  @override
  String adminUserDeleted(String name) {
    return 'کاربر \"$name\" حذف شد';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'کاربر حذف نشد: $error';
  }

  @override
  String get adminCreateApiKey => 'کلید API ایجاد کنید';

  @override
  String get adminAppName => 'نام برنامه';

  @override
  String get adminApiKeyCreated => 'کلید API ایجاد شد';

  @override
  String get adminApiKeyCreatedNoToken =>
      'کلید با موفقیت ایجاد شد. سرور توکن را برنگرداند. کلیدهای API سرور را بررسی کنید.';

  @override
  String get adminKeyCopied => 'کلید در کلیپ بورد کپی شد';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'کلید ایجاد نشد: $error';
  }

  @override
  String get adminKeyTokenMissing => 'رمز کلید در پاسخ سرور وجود ندارد';

  @override
  String get adminRevokeApiKey => 'لغو کلید API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'کلید برای $name لغو شود؟';
  }

  @override
  String get adminApiKeyRevoked => 'کلید API باطل شد';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'کلید لغو نشد: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'کلیدهای API بارگیری نشد';

  @override
  String get adminApiKeysTitle => 'کلیدهای API';

  @override
  String get adminCreateKey => 'کلید ایجاد کنید';

  @override
  String get adminNoApiKeys => 'هیچ کلید API یافت نشد';

  @override
  String get adminUnknownApp => 'برنامه ناشناخته';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'رمز: $token\\nایجاد شده: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'ایجاد پشتیبان';

  @override
  String get adminBackupDatabase => 'پایگاه داده';

  @override
  String get adminBackupDatabaseAlways => 'همیشه گنجانده می‌شود';

  @override
  String get adminBackupMetadata => 'فراداده';

  @override
  String get adminBackupSubtitles => 'زیرنویس‌ها';

  @override
  String get adminBackupTrickplay => 'تصاویر Trickplay';

  @override
  String get adminCreatingBackup => 'در حال ایجاد پشتیبان...';

  @override
  String get adminBackupCreated => 'پشتیبان گیری با موفقیت ایجاد شد';

  @override
  String adminBackupCreateFailed(String error) {
    return 'پشتیبان‌گیری ایجاد نشد: $error';
  }

  @override
  String get adminBackupPathMissing => 'مسیر پشتیبان در پاسخ سرور وجود ندارد';

  @override
  String adminBackupManifest(String name) {
    return 'مانیفست: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'مانیفست بارگیری نشد: $error';
  }

  @override
  String get adminConfirmRestore => 'Restore را تایید کنید';

  @override
  String get adminRestoringBackup => 'در حال بازیابی نسخه پشتیبان...';

  @override
  String adminRestoreFailed(String error) {
    return 'پشتیبان‌گیری بازیابی نشد: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'پشتیبان‌گیری بارگیری نشد';

  @override
  String get adminCreateBackup => 'ایجاد پشتیبان';

  @override
  String get adminNoBackups => 'هیچ نسخه پشتیبان پیدا نشد';

  @override
  String get adminViewDetails => 'مشاهده جزئیات';

  @override
  String get restore => 'بازیابی کنید';

  @override
  String get adminLogsLoadFailed => 'گزارش‌های سرور بارگیری نشد';

  @override
  String get adminNoLogFiles => 'هیچ فایل گزارشی یافت نشد';

  @override
  String get adminLogCopied => 'گزارش در کلیپ بورد کپی شد';

  @override
  String get adminSaveLogFile => 'ذخیره فایل گزارش';

  @override
  String adminSavedTo(String path) {
    return 'ذخیره شده در $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'فایل ذخیره نشد: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName بارگیری نشد';
  }

  @override
  String get adminSearchInLog => 'جستجو در ورود';

  @override
  String get adminNoMatchingLines => 'بدون خطوط منطبق';

  @override
  String adminTasksLoadFailed(String error) {
    return 'وظایف بارگیری نشد: $error';
  }

  @override
  String get adminNoScheduledTasks => 'هیچ کار برنامه ریزی شده ای پیدا نشد';

  @override
  String get adminNoTasksMatchFilter => 'هیچ کاری با فیلتر فعلی مطابقت ندارد';

  @override
  String adminTaskStartFailed(String error) {
    return 'شروع کار ناموفق بود: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'کار متوقف نشد: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'کار بارگیری نشد: $error';
  }

  @override
  String get adminRunNow => 'اکنون اجرا کنید';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'ماشه حذف نشد: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'ماشه اضافه نشد: $error';
  }

  @override
  String get adminLastExecution => 'آخرین اعدام';

  @override
  String get adminTriggers => 'محرک ها';

  @override
  String get adminAddTrigger => 'ماشه را اضافه کنید';

  @override
  String get adminNoTriggers => 'هیچ محرکی پیکربندی نشده است';

  @override
  String get adminTriggerType => 'نوع ماشه';

  @override
  String get adminNoLimit => 'بدون محدودیت';

  @override
  String adminHours(String hours) {
    return '$hours ساعت(ها)';
  }

  @override
  String get adminDayOfWeek => 'روز هفته';

  @override
  String get adminSearchPlugins => 'جستجوی افزونه ها...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'تغییر پلاگین انجام نشد: $error';
  }

  @override
  String get adminUninstallPlugin => 'حذف نصب افزونه';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'آیا مطمئن هستید که می‌خواهید «$name» را حذف نصب کنید؟';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'پلاگین حذف نصب نشد: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'بسته نصب نشد: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'به روز رسانی نصب نشد: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'پلاگین ها بارگیری نشد: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'هیچ افزونه ای با جستجوی شما مطابقت ندارد';

  @override
  String get adminNoPluginsInstalled => 'هیچ پلاگینی نصب نشده است';

  @override
  String adminInstallUpdate(String version) {
    return 'نصب به‌روزرسانی (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'کاتالوگ بارگیری نشد: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'هیچ بسته ای با جستجوی شما مطابقت ندارد';

  @override
  String get adminNoPackagesAvailable => 'هیچ بسته ای موجود نیست';

  @override
  String get adminExperimentalIntegration => 'ادغام تجربی';

  @override
  String get adminExperimentalWarning =>
      'ادغام تنظیمات افزونه هنوز آزمایشی است. برخی از صفحات تنظیمات ممکن است به درستی ارائه نشوند.';

  @override
  String get continueAction => 'ادامه دهید';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" پس از راه اندازی مجدد سرور حذف خواهد شد';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'حذف نصب نشد: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'در حال به روز رسانی \"$name\" به v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'افزونه بارگیری نشد: $error';
  }

  @override
  String get adminPluginNotFound => 'افزونه پیدا نشد';

  @override
  String adminPluginVersion(String version) {
    return 'نسخه $version';
  }

  @override
  String get adminEnablePlugin => 'افزونه را فعال کنید';

  @override
  String get adminPluginSettingsPage => 'صفحه تنظیمات افزونه';

  @override
  String get adminRevisionHistory => 'تاریخچه تجدید نظر';

  @override
  String get adminNoChangelog => 'تغییراتی در دسترس نیست.';

  @override
  String get adminRemoveRepository => 'Repository را حذف کنید';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'آیا مطمئن هستید که می خواهید \"$name\" را حذف کنید؟';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'مخازن ذخیره نشد: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'بارگیری مخازن انجام نشد: $error';
  }

  @override
  String get adminRepositoryNameHint => 'به عنوان مثال Jellyfin پایدار';

  @override
  String get adminRepositoryUrl => 'URL مخزن';

  @override
  String get adminAddEntry => 'افزودن ورودی';

  @override
  String get adminInvalidUrl => 'URL نامعتبر است';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'بارگیری تنظیمات افزونه ممکن نیست: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri باز نشد';
  }

  @override
  String get adminOpenInBrowser => 'در مرورگر باز کنید';

  @override
  String get adminOpenExternally => 'خارجی باز کنید';

  @override
  String get adminGeneralSettings => 'تنظیمات عمومی';

  @override
  String get adminServerName => 'نام سرور';

  @override
  String get adminPreferredMetadataCountry => 'کشور فراداده ترجیحی';

  @override
  String get adminCachePath => 'مسیر کش';

  @override
  String get adminMetadataPath => 'مسیر فراداده';

  @override
  String get adminLibraryScanConcurrency => 'همزمانی اسکن کتابخانه';

  @override
  String get adminParallelImageEncodingLimit => 'محدودیت رمزگذاری تصویر موازی';

  @override
  String get adminSlowResponseThreshold => 'آستانه پاسخ آهسته (ms)';

  @override
  String get adminBrandingLoadFailed => 'تنظیمات نام تجاری بارگیری نشد';

  @override
  String get adminLoginDisclaimer => 'سلب مسئولیت ورود';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML در زیر فرم ورود نمایش داده می شود';

  @override
  String get adminCustomCss => 'CSS سفارشی';

  @override
  String get adminCustomCssHint => 'CSS سفارشی روی رابط وب اعمال می شود';

  @override
  String get adminEnableSplashScreen => 'روشن کردن صفحه نمایش را فعال کنید';

  @override
  String get adminStreamingLoadFailed => 'تنظیمات پخش جریانی بارگیری نشد';

  @override
  String get adminStreamingDescription =>
      'محدودیت‌های جهانی نرخ بیت جریان را برای اتصالات از راه دور تنظیم کنید.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'محدودیت نرخ بیت کلاینت راه دور (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'خالی یا 0 برای نامحدود بگذارید';

  @override
  String get adminPlaybackLoadFailed => 'تنظیمات پخش بارگیری نشد';

  @override
  String get adminHardwareAcceleration => 'شتاب سخت افزاری';

  @override
  String get adminVaapiDevice => 'دستگاه VA-API';

  @override
  String get adminEnableHardwareEncoding => 'رمزگذاری سخت افزاری را فعال کنید';

  @override
  String get adminEnableHardwareDecoding =>
      'فعال کردن رمزگشایی سخت افزاری برای:';

  @override
  String get adminEncodingThreads => 'رشته های رمزگذاری';

  @override
  String get adminAutomatic => '0 = خودکار';

  @override
  String get adminTranscodingTempPath => 'مسیر موقت رمزگذاری';

  @override
  String get adminEnableFallbackFont => 'فونت بازگشتی را فعال کنید';

  @override
  String get adminFallbackFontPath => 'مسیر فونت بازگشتی';

  @override
  String get adminAllowSegmentDeletion => 'اجازه حذف بخش';

  @override
  String get adminSegmentKeepSeconds => 'نگه داشتن بخش (ثانیه)';

  @override
  String get adminThrottleBuffering => 'بافر دریچه گاز';

  @override
  String get adminTrickplayLoadFailed => 'تنظیمات trickplay بارگیری نشد';

  @override
  String get adminEnableHardwareAcceleration => 'فعال کردن شتاب سخت افزاری';

  @override
  String get adminEnableKeyFrameExtraction => 'فعال کردن استخراج فقط قاب کلید';

  @override
  String get adminKeyFrameSubtitle => 'سریعتر اما دقت کمتر';

  @override
  String get adminScanBehavior => 'اسکن رفتار';

  @override
  String get adminProcessPriority => 'اولویت فرآیند';

  @override
  String get adminImageSettings => 'تنظیمات تصویر';

  @override
  String get adminIntervalMs => 'فاصله زمانی (میلی‌ثانیه)';

  @override
  String get adminCaptureFrameSubtitle =>
      'هر چند وقت یکبار از فریم ها عکس بگیرید';

  @override
  String get adminWidthResolutions => 'رزولوشن های عرض';

  @override
  String get adminTileWidth => 'عرض کاشی';

  @override
  String get adminTileHeight => 'ارتفاع کاشی';

  @override
  String get adminQualitySubtitle =>
      'مقادیر کمتر = کیفیت بهتر، فایل های بزرگتر';

  @override
  String get adminProcessThreads => 'رشته ها را پردازش کنید';

  @override
  String get adminResumeLoadFailed => 'تنظیمات رزومه بارگیری نشد';

  @override
  String get adminResumeDescription =>
      'زمانی که محتوا باید به‌عنوان نیمه پخش شده یا کامل پخش شده علامت‌گذاری شود، پیکربندی کنید.';

  @override
  String get adminMinResumePercentage => 'حداقل درصد رزومه';

  @override
  String get adminMinResumeSubtitle =>
      'برای صرفه جویی در پیشرفت، محتوا باید بیش از این درصد پخش شود';

  @override
  String get adminMaxResumePercentage => 'حداکثر درصد رزومه';

  @override
  String get adminMaxResumeSubtitle =>
      'پس از این درصد، محتوا به طور کامل پخش شده در نظر گرفته می شود';

  @override
  String get adminMinResumeDuration => 'حداقل مدت رزومه (ثانیه)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'موارد کوتاه‌تر از این قابل ازسرگیری نیستند';

  @override
  String get adminMinAudiobookResume => 'حداقل درصد رزومه کتاب صوتی';

  @override
  String get adminMaxAudiobookResume => 'حداکثر درصد رزومه کتاب صوتی';

  @override
  String get adminNetworkingLoadFailed => 'تنظیمات شبکه بارگیری نشد';

  @override
  String get adminNetworkingWarning =>
      'تغییرات در تنظیمات شبکه ممکن است نیاز به راه اندازی مجدد سرور داشته باشد.';

  @override
  String get adminEnableRemoteAccess => 'دسترسی از راه دور را فعال کنید';

  @override
  String get ports => 'پورت ها';

  @override
  String get adminHttpPort => 'پورت HTTP';

  @override
  String get adminHttpsPort => 'پورت HTTPS';

  @override
  String get adminPublicHttpsPort => 'پورت عمومی HTTPS';

  @override
  String get adminBaseUrl => 'URL پایه';

  @override
  String get adminBaseUrlHint => 'مثلاً /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS را فعال کنید';

  @override
  String get adminLocalNetwork => 'شبکه محلی';

  @override
  String get adminLocalNetworkAddresses => 'آدرس شبکه های محلی';

  @override
  String get adminKnownProxies => 'پروکسی های شناخته شده';

  @override
  String get adminRemoteIpFilter => 'فیلتر IP از راه دور';

  @override
  String get adminRemoteIpFilterEntries => 'فیلتر IP از راه دور';

  @override
  String get adminCertificatePath => 'مسیر گواهینامه';

  @override
  String get whitelist => 'لیست سفید';

  @override
  String get blacklist => 'لیست سیاه';

  @override
  String get notSet => 'تنظیم نشده است';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'ابرداده بارگیری نشد: $error';
  }

  @override
  String get adminRefreshMetadata => 'به‌روزرسانی فراداده';

  @override
  String get recursive => 'بازگشتی';

  @override
  String get adminReplaceAllMetadata => 'همه متادیتا را جایگزین کنید';

  @override
  String get adminMetadataRefreshRequested => 'به‌روزرسانی فراداده درخواست شد';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'فراداده بازخوانی نشد: $error';
  }

  @override
  String get adminNoRemoteMatches => 'هیچ منطبق از راه دور پیدا نشد';

  @override
  String get adminRemoteResults => 'نتایج از راه دور';

  @override
  String get adminRemoteMetadataApplied => 'ابرداده از راه دور اعمال شد';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'جستجوی راه دور ناموفق بود: $error';
  }

  @override
  String get adminUpdateContentType => 'نوع محتوا را به روز کنید';

  @override
  String get adminContentType => 'نوع محتوا';

  @override
  String get adminContentTypeUpdated => 'نوع محتوا به روز شد';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'نوع محتوا به‌روزرسانی نشد: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed => 'ویرایشگر فراداده بارگیری نشد';

  @override
  String get adminNoPeopleEntries => 'هیچ ورودی شخصی وجود ندارد';

  @override
  String get adminNoExternalIds => 'هیچ شناسه خارجی موجود نیست';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType تصویر به روز شد';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'تصویر دانلود نشد: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'فرمت تصویر پشتیبانی نشده';

  @override
  String get adminImageReadFailed => 'تصویر انتخابی خوانده نشد';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType تصویر آپلود شد';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'تصویر آپلود نشد: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'تصویر $imageType را حذف کنید';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'تصویر $imageType حذف شد';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'تصویر حذف نشد: $error';
  }

  @override
  String get adminAllProviders => 'همه ارائه دهندگان';

  @override
  String get adminNoRemoteImages => 'هیچ تصویری از راه دور پیدا نشد';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'کشف تیونر ناموفق بود: $error';
  }

  @override
  String get adminTunerTypeM3u => 'تیونر M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'فایل یا URL';

  @override
  String get adminTunerIpAddress => 'آدرس IP تیونر';

  @override
  String get adminTunerFriendlyName => 'نام نمایشی';

  @override
  String get adminTunerUserAgent => 'عامل کاربر';

  @override
  String get adminTunerCount => 'محدودیت اتصال هم‌زمان';

  @override
  String get adminTunerCountHelp =>
      'حداکثر تعداد جریان‌هایی که تیونر به‌طور هم‌زمان اجازه می‌دهد. برای نامحدود روی 0 تنظیم کنید.';

  @override
  String get adminTunerFallbackBitrate => 'حداکثر نرخ بیت پخش جریانی جایگزین';

  @override
  String get adminTunerImportFavoritesOnly => 'وارد کردن فقط کانال‌های دلخواه';

  @override
  String get adminTunerAllowHwTranscoding => 'اجازه ترنسکد سخت‌افزاری';

  @override
  String get adminTunerAllowFmp4 => 'اجازه کانتینر ترنسکد fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'اجازه اشتراک‌گذاری جریان';

  @override
  String get adminTunerEnableStreamLooping => 'فعال کردن تکرار جریان';

  @override
  String get adminTunerIgnoreDts => 'نادیده گرفتن DTS';

  @override
  String get adminTunerReadAtNativeFramerate => 'خواندن ورودی با نرخ فریم اصلی';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'فایل یا URL';

  @override
  String get adminXmltvMoviePrefix => 'پیشوند فیلم';

  @override
  String get adminXmltvMovieCategories => 'دسته‌بندی‌های فیلم';

  @override
  String get adminXmltvCategoriesHelp =>
      'چند دسته‌بندی را با خط عمودی از هم جدا کنید.';

  @override
  String get adminXmltvKidsCategories => 'دسته‌بندی‌های کودکان';

  @override
  String get adminXmltvNewsCategories => 'دسته‌بندی‌های اخبار';

  @override
  String get adminXmltvSportsCategories => 'دسته‌بندی‌های ورزشی';

  @override
  String get adminSdUsername => 'نام کاربری';

  @override
  String get adminSdPassword => 'رمز عبور';

  @override
  String get adminSdCountry => 'کشور';

  @override
  String get adminSdCountrySelect => 'یک کشور انتخاب کنید';

  @override
  String get adminSdPostalCode => 'کد پستی';

  @override
  String get adminEnableAllTuners => 'فعال کردن همه تیونرها';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'تنظیم کننده حذف نشد: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'ارائه دهنده حذف نشد: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'مسیر ضبط سریال';

  @override
  String get adminMovieRecordingPath => 'مسیر ضبط فیلم';

  @override
  String get adminGuideDaysAuto => 'خودکار';

  @override
  String get adminRecordingPostProcessor => 'مسیر برنامه پس‌پردازش';

  @override
  String get adminRecordingPostProcessorArgs => 'آرگومان‌های پس‌پردازنده';

  @override
  String get adminSaveRecordingNfo => 'ذخیره فراداده NFO ضبط';

  @override
  String get adminSaveRecordingImages => 'ذخیره تصاویر ضبط';

  @override
  String get adminLiveTvSectionPaths => 'مسیرهای ضبط';

  @override
  String get adminLiveTvSectionPostProcessing => 'پس‌پردازش';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'تنظیمات ذخیره نشد: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'مدیریت پخش زنده بارگیری نشد';

  @override
  String get adminTunerDevices => 'دستگاه های تیونر';

  @override
  String get adminNoTunerHosts => 'هیچ میزبان تیونری پیکربندی نشده است';

  @override
  String get adminGuideProviders => 'ارائه دهندگان راهنما';

  @override
  String get adminGuideRefreshStarted => 'به‌روزرسانی داده راهنما آغاز شد';

  @override
  String get adminGuideRefreshUnavailable =>
      'وظیفه به‌روزرسانی راهنما در این سرور در دسترس نیست.';

  @override
  String get adminNoListingProviders =>
      'هیچ ارائه دهنده فهرستی پیکربندی نشده است';

  @override
  String get adminSettingsSaved => 'تنظیمات ذخیره شد';

  @override
  String get adminBackupsNotAvailable =>
      'پشتیبان گیری در این ساخت سرور در دسترس نیست.';

  @override
  String get adminRestoreWarning1 =>
      'بازیابی همه داده های سرور فعلی را با داده های پشتیبان جایگزین می کند.';

  @override
  String get adminRestoreWarning2 =>
      'تنظیمات سرور فعلی، کاربران و داده های کتابخانه رونویسی خواهند شد.';

  @override
  String get adminRestoreWarning3 =>
      'سرور پس از بازیابی مجدد راه اندازی می شود.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'اکنون پشتیبان $name بازیابی شود؟';
  }

  @override
  String get adminBackupsTitle => 'پشتیبان گیری';

  @override
  String get adminUnknownDate => 'تاریخ نامعلوم';

  @override
  String get adminUnnamedBackup => 'پشتیبان گیری بدون نام';

  @override
  String get adminApply => 'اعمال';

  @override
  String get adminLogsTitle => 'گزارش های سرور';

  @override
  String get adminLogsNewestFirst => 'جدیدترین اول';

  @override
  String get adminLogsOldestFirst => 'قدیمی ترین اول';

  @override
  String get adminLogsJustNow => 'همین الان';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes دقیقه پیش';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours ساعت قبل';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days روز قبل';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName بارگیری نشد';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count مطابقت دارد';
  }

  @override
  String get adminLogViewerNoMatches => 'بدون خطوط منطبق';

  @override
  String get adminMetadataEditorTitle => 'ویرایشگر فراداده';

  @override
  String get adminMetadataIdentify => 'شناسایی';

  @override
  String get adminMetadataType => 'تایپ کنید';

  @override
  String get adminMetadataDetails => 'جزئیات';

  @override
  String get adminMetadataExternalIds => 'شناسه های خارجی';

  @override
  String get adminMetadataImages => 'تصاویر';

  @override
  String get adminMetadataFieldTitle => 'عنوان';

  @override
  String get adminMetadataFieldSortTitle => 'عنوان را مرتب کنید';

  @override
  String get adminMetadataFieldOriginalTitle => 'عنوان اصلی';

  @override
  String get adminMetadataFieldPremiereDate => 'تاریخ پخش (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'تاریخ پایان (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'سال تولید';

  @override
  String get adminMetadataFieldOfficialRating => 'رتبه بندی رسمی';

  @override
  String get adminMetadataFieldCommunityRating => 'رتبه بندی جامعه';

  @override
  String get adminMetadataFieldCriticRating => 'رتبه بندی منتقد';

  @override
  String get adminMetadataFieldCustomRating => 'رده‌بندی سنی سفارشی';

  @override
  String get adminMetadataFieldTagline => 'شعار';

  @override
  String get adminMetadataFieldOverview => 'نمای کلی';

  @override
  String get adminMetadataFieldDisplayOrder => 'ترتیب نمایش';

  @override
  String get adminMetadataDisplayOrderAired => 'زمان پخش';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'تاریخ پخش اصلی';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'مطلق';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'دیجیتال';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'خط داستانی';

  @override
  String get adminMetadataDisplayOrderProduction => 'تولید';

  @override
  String get adminMetadataDisplayOrderTv => 'تلویزیون';

  @override
  String get adminMetadataDisplayOrderAlternate => 'جایگزین';

  @override
  String get adminMetadataDisplayOrderRegional => 'منطقه‌ای';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'DVD جایگزین';

  @override
  String get adminMetadataDisplayOrderDateModified => 'تاریخ ویرایش';

  @override
  String get adminMetadataDisplayOrderSortName => 'نام مرتب‌سازی';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'تاریخ انتشار';

  @override
  String get adminMetadataSettings => 'تنظیمات فراداده';

  @override
  String get adminMetadataDownloadLanguage => 'زبان ترجیحی دانلود';

  @override
  String get adminMetadataCountryRegion => 'کشور/منطقه';

  @override
  String get adminMetadataInheritHelp =>
      'این گزینه را روی پیش‌فرض بگذارید تا از تنظیم مورد والد یا پیش‌فرض سرور پیروی کند.';

  @override
  String get adminMetadataField3DFormat => 'قالب سه‌بعدی';

  @override
  String get adminMetadataPersonKindActor => 'بازیگر';

  @override
  String get adminMetadataPersonKindDirector => 'کارگردان';

  @override
  String get adminMetadataPersonKindComposer => 'آهنگساز';

  @override
  String get adminMetadataPersonKindWriter => 'نویسنده';

  @override
  String get adminMetadataPersonKindGuestStar => 'بازیگر مهمان';

  @override
  String get adminMetadataPersonKindProducer => 'تهیه‌کننده';

  @override
  String get adminMetadataPersonKindConductor => 'رهبر ارکستر';

  @override
  String get adminMetadataPersonKindLyricist => 'ترانه‌سرا';

  @override
  String get adminMetadataPersonKindArranger => 'تنظیم‌کننده';

  @override
  String get adminMetadataPersonKindEngineer => 'مهندس صدا';

  @override
  String get adminMetadataPersonKindMixer => 'میکس‌کننده';

  @override
  String get adminMetadataPersonKindRemixer => 'ریمیکس‌کننده';

  @override
  String get adminMetadataPersonKindCreator => 'سازنده';

  @override
  String get adminMetadataPersonKindArtist => 'هنرمند';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'هنرمند آلبوم';

  @override
  String get adminMetadataPersonKindAuthor => 'نویسنده';

  @override
  String get adminMetadataPersonKindIllustrator => 'تصویرگر';

  @override
  String get adminMetadataPersonKindPenciller => 'طراح مدادی';

  @override
  String get adminMetadataPersonKindInker => 'مرکب‌زن';

  @override
  String get adminMetadataPersonKindColorist => 'رنگ‌آمیز';

  @override
  String get adminMetadataPersonKindLetterer => 'حروف‌چین';

  @override
  String get adminMetadataPersonKindCoverArtist => 'طراح جلد';

  @override
  String get adminMetadataPersonKindEditor => 'ویراستار';

  @override
  String get adminMetadataPersonKindTranslator => 'مترجم';

  @override
  String get adminMetadataPersonKindNarrator => 'راوی';

  @override
  String get adminMetadataAirDays => 'روزهای پخش';

  @override
  String get adminMetadataLockItem =>
      'این مورد را قفل کنید تا در آینده تغییری در فراداده آن ایجاد نشود';

  @override
  String get adminMetadataEnabledFields => 'فیلدهای فعال';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'تیک هر فیلد را بردارید تا قفل شود و از تغییر داده‌های آن جلوگیری شود.';

  @override
  String get adminMetadataLockFieldName => 'نام';

  @override
  String get adminMetadataLockFieldOverview => 'نمای کلی';

  @override
  String get adminMetadataLockFieldGenres => 'ژانرها';

  @override
  String get adminMetadataLockFieldOfficialRating => 'رده‌بندی سنی';

  @override
  String get adminMetadataLockFieldCast => 'مردم';

  @override
  String get adminMetadataLockFieldProductionLocations => 'مکان‌های تولید';

  @override
  String get adminMetadataLockFieldBirthLocation => 'محل تولد';

  @override
  String get adminMetadataLockFieldRuntime => 'زمان اجرا';

  @override
  String get adminMetadataLockFieldStudios => 'استودیوها';

  @override
  String get adminMetadataLockFieldTags => 'برچسب ها';

  @override
  String get adminMetadataGenres => 'ژانرها';

  @override
  String get adminMetadataTags => 'برچسب ها';

  @override
  String get adminMetadataStudios => 'استودیوها';

  @override
  String get adminMetadataPeople => 'مردم';

  @override
  String get adminMetadataAddGenre => 'اضافه کردن ژانر';

  @override
  String get adminMetadataAddTag => 'برچسب اضافه کنید';

  @override
  String get adminMetadataAddStudio => 'اضافه کردن استودیو';

  @override
  String get adminMetadataAddPerson => 'فرد را اضافه کنید';

  @override
  String get adminMetadataEditPerson => 'شخص را ویرایش کنید';

  @override
  String get adminMetadataRole => 'نقش';

  @override
  String get adminMetadataImagePrimary => 'اولیه';

  @override
  String get adminMetadataImageBackdrop => 'پس زمینه';

  @override
  String get adminMetadataImageLogo => 'لوگو';

  @override
  String get adminMetadataImageBanner => 'بنر';

  @override
  String get adminMetadataImageThumb => 'انگشت شست';

  @override
  String get adminMetadataProvider => 'ارائه دهنده';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType تصویر به روز شد';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType تصویر آپلود شد';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'تصویر $imageType حذف شد';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'تصویر دانلود نشد: $error';
  }

  @override
  String get adminMetadataImageReadFailed => 'تصویر انتخابی خوانده نشد';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'تصویر آپلود نشد: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'تصویر $imageType را حذف کنید';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'این تصویر فعلی را از آیتم حذف می کند.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'تصویر حذف نشد: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'تصویر $imageType را انتخاب کنید';
  }

  @override
  String get adminMetadataUpload => 'آپلود کنید';

  @override
  String get adminMetadataUpdate => 'به روز رسانی';

  @override
  String get adminMetadataRemoteImage => 'تصویر از راه دور';

  @override
  String get adminPluginsInstalled => 'نصب شده است';

  @override
  String get adminPluginsCatalog => 'کاتالوگ';

  @override
  String get adminPluginsActive => 'فعال';

  @override
  String get adminPluginsRestart => 'راه اندازی مجدد';

  @override
  String get adminPluginsRestartRequired => 'راه‌اندازی مجدد لازم است';

  @override
  String get adminPluginsNoSearchResults =>
      'هیچ افزونه ای با جستجوی شما مطابقت ندارد';

  @override
  String get adminPluginsNoneInstalled => 'هیچ پلاگینی نصب نشده است';

  @override
  String get adminPluginsNoneActive => 'افزونه فعالی وجود ندارد';

  @override
  String get adminPluginsNoneRequireRestart =>
      'هیچ افزونه‌ای به راه‌اندازی مجدد سرور نیاز ندارد';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'به‌روزرسانی موجود است: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'به روز رسانی موجود است';

  @override
  String get adminPluginsPendingRemoval =>
      'در انتظار حذف پس از راه اندازی مجدد';

  @override
  String get adminPluginsChangesPending => 'تغییرات در انتظار راه اندازی مجدد';

  @override
  String get adminPluginsEnable => 'فعال کردن';

  @override
  String get adminPluginsDisable => 'غیر فعال کردن';

  @override
  String get adminPluginsInstallUpdate => 'آپدیت را نصب کنید';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'نصب به‌روزرسانی (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'هیچ بسته ای با جستجوی شما مطابقت ندارد';

  @override
  String get adminPluginsCatalogEmpty => 'هیچ بسته ای موجود نیست';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" در حال نصب است...';
  }

  @override
  String get adminPluginDetailExperimental => 'ادغام تجربی';

  @override
  String get adminPluginDetailExperimentalContent =>
      'ادغام تنظیمات افزونه هنوز آزمایشی است. برخی از فیلدها یا طرح‌بندی‌ها ممکن است هنوز به درستی ارائه نشوند.';

  @override
  String get adminPluginDetailToggle404 =>
      'جابجایی افزونه انجام نشد. سرور نتوانست این نسخه افزونه را پیدا کند. افزونه‌های تازه‌سازی را امتحان کنید، سپس دوباره امتحان کنید.';

  @override
  String get adminPluginDetailToggleDioError =>
      'جابجایی افزونه انجام نشد. لطفا گزارش های سرور را برای جزئیات بررسی کنید.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name تنظیمات';
  }

  @override
  String get adminPluginDetailDetails => 'جزئیات';

  @override
  String get adminPluginDetailDeveloper => 'توسعه دهنده';

  @override
  String get adminPluginDetailRepository => 'مخزن';

  @override
  String get adminPluginDetailBundled => 'همراه';

  @override
  String get adminPluginDetailEnablePlugin => 'افزونه را فعال کنید';

  @override
  String get adminPluginDetailRestartRequired =>
      'برای اعمال تغییرات به راه اندازی مجدد سرور نیاز است.';

  @override
  String get adminPluginDetailRemovalPending =>
      'این افزونه پس از راه اندازی مجدد سرور حذف خواهد شد.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'این افزونه دچار مشکل شده است و ممکن است به درستی کار نکند.';

  @override
  String get adminPluginDetailNotSupported =>
      'این افزونه توسط نسخه سرور فعلی پشتیبانی نمی شود.';

  @override
  String get adminPluginDetailSuperseded =>
      'این افزونه با نسخه جدیدتر جایگزین شده است.';

  @override
  String adminReposLoadFailed(String error) {
    return 'بارگیری مخازن انجام نشد: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Repository را حذف کنید';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'آیا مطمئن هستید که می خواهید \"$name\" را حذف کنید؟';
  }

  @override
  String get adminReposRemove => 'حذف';

  @override
  String adminReposSaveFailed(String error) {
    return 'مخازن ذخیره نشد: $error';
  }

  @override
  String get adminReposEmpty => 'هیچ مخزن پیکربندی نشده است';

  @override
  String get adminReposEmptySubtitle =>
      'برای مرور افزونه های موجود، یک مخزن اضافه کنید';

  @override
  String get adminReposUnnamed => '(بی نام)';

  @override
  String get adminReposEditTitle => 'ویرایش مخزن';

  @override
  String get adminReposAddTitle => 'افزودن مخزن';

  @override
  String get adminReposUrl => 'URL مخزن';

  @override
  String get adminReposNameHint => 'به عنوان مثال Jellyfin پایدار';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL نامعتبر است';

  @override
  String get adminGeneralSettingsTitle => 'تنظیمات عمومی';

  @override
  String get adminGeneralMetadataLanguage => 'زبان فراداده ترجیحی';

  @override
  String get adminGeneralMetadataLanguageHint => 'به عنوان مثال en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'کشور فراداده ترجیحی';

  @override
  String get adminGeneralMetadataCountryHint =>
      'به عنوان مثال ایالات متحده، DE، FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'همزمانی اسکن کتابخانه';

  @override
  String get adminGeneralImageEncodingLimit => 'محدودیت رمزگذاری تصویر موازی';

  @override
  String get adminUnknownError => 'خطای ناشناخته';

  @override
  String get adminBrowse => 'مرور کنید';

  @override
  String get adminCloseBrowser => 'مرورگر را ببندید';

  @override
  String get adminNetworkingTitle => 'شبکه سازی';

  @override
  String get adminNetworkingRestartWarning =>
      'تغییرات در تنظیمات شبکه ممکن است نیاز به راه اندازی مجدد سرور داشته باشد.';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS را فعال کنید';

  @override
  String get adminNetworkingAddressHint => 'به عنوان مثال 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'پروکسی های شناخته شده';

  @override
  String get adminNetworkingProxyHint => 'به عنوان مثال 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'لیست سفید';

  @override
  String get adminNetworkingBlacklist => 'لیست سیاه';

  @override
  String get adminNetworkingAddEntry => 'افزودن ورودی';

  @override
  String get adminBrandingTitle => 'برندسازی';

  @override
  String get adminBrandingLoginDisclaimer => 'سلب مسئولیت ورود';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML در زیر فرم ورود نمایش داده می شود';

  @override
  String get adminBrandingCustomCss => 'CSS سفارشی';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS سفارشی روی رابط وب اعمال می شود';

  @override
  String get adminBrandingEnableSplash => 'روشن کردن صفحه نمایش را فعال کنید';

  @override
  String get adminBrandingSplashUpload => 'بارگذاری تصویر';

  @override
  String get adminBrandingSplashUploaded => 'صفحه شروع به‌روزرسانی شد';

  @override
  String get adminBrandingSplashUploadFailed => 'بارگذاری صفحه شروع ناموفق بود';

  @override
  String get adminBrandingSplashDeleted => 'صفحه شروع حذف شد';

  @override
  String get adminBrandingNoSplash => 'بدون صفحه شروع سفارشی';

  @override
  String get adminPlaybackHwAccel => 'شتاب سخت افزاری';

  @override
  String get adminPlaybackHwAccelLabel => 'شتاب سخت افزاری';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'رمزگذاری سخت افزاری را فعال کنید';

  @override
  String get adminPlaybackQsvDevice => 'دستگاه QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'فعال کردن رمزگشای پیشرفته NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'ترجیح رمزگشای سخت‌افزاری بومی سیستم';

  @override
  String get adminPlaybackColorDepth10Hevc => 'رمزگشایی 10-بیتی HEVC';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'رمزگشایی 10-بیتی VP9';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'رمزگشایی 8/10-بیتی HEVC RExt';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'رمزگشایی 12-بیتی HEVC RExt';

  @override
  String get adminPlaybackHwEncodingSection => 'کدگذاری سخت‌افزاری';

  @override
  String get adminPlaybackAllowHevcEncoding => 'اجازه کدگذاری HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'اجازه کدگذاری AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'فعال کردن کدگذار کم‌مصرف H.264 اینتل';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'فعال کردن کدگذار کم‌مصرف HEVC اینتل';

  @override
  String get adminPlaybackToneMapping => 'نگاشت تُن';

  @override
  String get adminPlaybackEnableTonemapping => 'فعال کردن نگاشت تُن';

  @override
  String get adminPlaybackEnableVppTonemapping => 'فعال کردن نگاشت تُن VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'فعال کردن نگاشت تُن VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'الگوریتم نگاشت تُن';

  @override
  String get adminPlaybackTonemappingMode => 'حالت نگاشت تُن';

  @override
  String get adminPlaybackTonemappingRange => 'محدوده نگاشت تُن';

  @override
  String get adminPlaybackTonemappingDesat => 'کاهش اشباع نگاشت تُن';

  @override
  String get adminPlaybackTonemappingPeak => 'اوج نگاشت تُن';

  @override
  String get adminPlaybackTonemappingParam => 'پارامتر نگاشت تُن';

  @override
  String get adminPlaybackVppTonemappingBrightness => 'روشنایی نگاشت تُن VPP';

  @override
  String get adminPlaybackVppTonemappingContrast => 'کنتراست نگاشت تُن VPP';

  @override
  String get adminPlaybackEncoderPreset => 'پیش‌تنظیم کدگذار';

  @override
  String get adminPlaybackH264Crf => 'CRF کدگذاری H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF کدگذاری H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'روش حذف درهم‌بافتگی';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'دو برابر کردن نرخ فریم هنگام حذف درهم‌بافتگی';

  @override
  String get adminPlaybackAudioSection => 'صدا';

  @override
  String get adminPlaybackEnableAudioVbr => 'فعال کردن کدگذاری VBR صدا';

  @override
  String get adminPlaybackDownmixBoost => 'تقویت داون‌میکس صدا';

  @override
  String get adminPlaybackDownmixAlgorithm => 'الگوریتم داون‌میکس استریو';

  @override
  String get adminPlaybackMaxMuxingQueue => 'حداکثر اندازه صف مالتی‌پلکس';

  @override
  String get adminPlaybackAutoOption => 'خودکار';

  @override
  String get adminPlaybackEncoding => 'رمزگذاری';

  @override
  String get adminPlaybackEncodingThreads => 'رشته های رمزگذاری';

  @override
  String get adminPlaybackFallbackFont => 'فونت بازگشتی را فعال کنید';

  @override
  String get adminPlaybackFallbackFontPath => 'مسیر فونت بازگشتی';

  @override
  String get adminPlaybackStreaming => 'پخش جریانی';

  @override
  String get adminResumeVideo => 'ویدئو';

  @override
  String get adminResumeAudiobooks => 'کتاب های صوتی';

  @override
  String get adminStreamingBitrateLimit =>
      'محدودیت نرخ بیت کلاینت راه دور (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'خالی یا 0 برای نامحدود بگذارید';

  @override
  String get adminTrickplayHwAccel => 'فعال کردن شتاب سخت افزاری';

  @override
  String get adminTrickplayHwEncoding => 'رمزگذاری سخت افزاری را فعال کنید';

  @override
  String get adminTrickplayKeyFrameOnly => 'فعال کردن استخراج فقط قاب کلید';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'سریعتر اما دقت کمتر';

  @override
  String get adminTrickplayNonBlocking => 'غیر مسدود کننده';

  @override
  String get adminTrickplayBlocking => 'مسدود کردن';

  @override
  String get adminTrickplayPriorityHigh => 'بالا';

  @override
  String get adminTrickplayPriorityAboveNormal => 'بالاتر از نرمال';

  @override
  String get adminTrickplayPriorityNormal => 'عادی';

  @override
  String get adminTrickplayPriorityBelowNormal => 'زیر نرمال';

  @override
  String get adminTrickplayPriorityIdle => 'بیکار';

  @override
  String get adminTrickplayImageSettings => 'تنظیمات تصویر';

  @override
  String get adminTrickplayInterval => 'فاصله زمانی (میلی‌ثانیه)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'هر چند وقت یکبار از فریم ها عکس بگیرید';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'عرض پیکسل جدا شده با کاما (به عنوان مثال 320)';

  @override
  String get adminTrickplayQuality => 'کیفیت';

  @override
  String get adminTrickplayQScale => 'مقیاس کیفیت';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'مقادیر کمتر = کیفیت بهتر، فایل های بزرگتر';

  @override
  String get adminTrickplayJpegQuality => 'کیفیت JPEG';

  @override
  String get adminTrickplayProcessing => 'پردازش';

  @override
  String get adminTasksEmpty => 'هیچ کار برنامه ریزی شده ای پیدا نشد';

  @override
  String get adminTasksNoFilterMatch => 'هیچ کاری با فیلتر فعلی مطابقت ندارد';

  @override
  String get adminTaskCancelling => 'در حال لغو...';

  @override
  String get adminTaskRunning => 'در حال دویدن...';

  @override
  String get adminTaskNeverRun => 'هرگز اجرا نکنید';

  @override
  String get adminTaskStop => 'توقف';

  @override
  String get adminRunningTasks => 'وظایف در حال اجرا';

  @override
  String get adminTaskRun => 'اجرا کنید';

  @override
  String get adminTaskDetailLastExecution => 'آخرین اعدام';

  @override
  String get adminTaskDetailStarted => 'شروع شد';

  @override
  String get adminTaskDetailEnded => 'پایان یافت';

  @override
  String get adminTaskDetailDuration => 'مدت زمان';

  @override
  String get adminTaskDetailErrorLabel => 'خطا:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'روزانه در $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'هر $day در $time';
  }

  @override
  String get adminTaskTriggerStartup => 'هنگام راه اندازی برنامه';

  @override
  String get adminTaskTriggerTypeDaily => 'روزانه';

  @override
  String get adminTaskTriggerTypeWeekly => 'هفتگی';

  @override
  String get adminTaskTriggerTypeInterval => 'در یک بازه زمانی';

  @override
  String get adminTaskTriggerIntervalLabel => 'فاصله';

  @override
  String get adminTaskTriggerEveryHour => 'هر ساعت';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ساعت',
      one: '1 ساعت',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'زمان';

  @override
  String get adminActivityJustNow => 'همین الان';

  @override
  String get adminActivityLastHour => 'ساعت گذشته';

  @override
  String get adminActivityToday => 'امروز';

  @override
  String get adminActivityYesterday => 'دیروز';

  @override
  String get adminActivityOlder => 'قدیمی تر';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days روز قبل';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours ساعت قبل';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes دقیقه پیش';
  }

  @override
  String get adminActivityNow => 'اکنون';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes دقیقه';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours ساعت';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days روز';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'تولید تصویر trickplay را برای ریز عکسهای پیش نمایش جستجو پیکربندی کنید.';

  @override
  String get adminNetworkingPublicHttpsPort => 'پورت عمومی HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'URL پایه';

  @override
  String get adminNetworkingBaseUrlHint => 'مثلاً /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'پورت عمومی HTTP';

  @override
  String get adminNetworkingRequireHttps => 'الزام HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'همه درخواست‌های راه دور به HTTPS هدایت می‌شوند. اگر سرور گواهی معتبر نداشته باشد، تأثیری ندارد.';

  @override
  String get adminNetworkingCertPassword => 'رمز عبور گواهی';

  @override
  String get adminNetworkingEnableIpv4 => 'فعال کردن IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'فعال کردن IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'شبکه‌های LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'فیلتر IP از راه دور';

  @override
  String get adminPlaybackVaapiDevice => 'دستگاه VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = خودکار';

  @override
  String get adminPlaybackTranscodeTempPath => 'مسیر موقت رمزگذاری';

  @override
  String get adminPlaybackSegmentDeletion => 'اجازه حذف بخش';

  @override
  String get adminPlaybackSegmentKeep => 'نگه داشتن بخش (ثانیه)';

  @override
  String get adminPlaybackThrottleBuffering => 'بافر دریچه گاز';

  @override
  String get adminPlaybackThrottleDelay => 'تأخیر محدودسازی (ثانیه)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'اجازه استخراج زیرنویس در لحظه';

  @override
  String get adminResumeMinPct => 'حداقل درصد رزومه';

  @override
  String get adminResumeMinPctSubtitle =>
      'برای صرفه جویی در پیشرفت، محتوا باید بیش از این درصد پخش شود';

  @override
  String get adminResumeMaxPct => 'حداکثر درصد رزومه';

  @override
  String get adminResumeMaxPctSubtitle =>
      'پس از این درصد، محتوا به طور کامل پخش شده در نظر گرفته می شود';

  @override
  String get adminResumeMinDuration => 'حداقل مدت رزومه (ثانیه)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'موارد کوتاه‌تر از این قابل ازسرگیری نیستند';

  @override
  String get adminTrickplayScanBehavior => 'اسکن رفتار';

  @override
  String get adminTrickplayProcessPriority => 'اولویت فرآیند';

  @override
  String get adminTrickplayTileWidth => 'عرض کاشی';

  @override
  String get adminTrickplayTileHeight => 'ارتفاع کاشی';

  @override
  String get adminTrickplayProcessThreads => 'رشته ها را پردازش کنید';

  @override
  String get adminTrickplayWidthResolutions => 'رزولوشن های عرض';

  @override
  String get adminMetadataDefault => 'پیش فرض';

  @override
  String get adminMetadataContentTypeUpdated => 'نوع محتوا به روز شد';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'نوع محتوا به‌روزرسانی نشد: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'آستانه پاسخ آهسته (ms)';

  @override
  String get adminGeneralEnableSlowResponse => 'فعال کردن هشدارهای پاسخ کند';

  @override
  String get adminGeneralQuickConnect => 'فعال کردن Quick Connect';

  @override
  String get adminGeneralSectionServer => 'سرور';

  @override
  String get adminGeneralSectionMetadata => 'فراداده';

  @override
  String get adminGeneralSectionPaths => 'مسیرها';

  @override
  String get adminGeneralSectionPerformance => 'کارایی';

  @override
  String get adminGeneralCachePath => 'مسیر کش';

  @override
  String get adminGeneralMetadataPath => 'مسیر فراداده';

  @override
  String get adminGeneralServerName => 'نام سرور';

  @override
  String get adminGeneralDisplayLanguage => 'زبان نمایش ترجیحی';

  @override
  String get adminSettingsLoadFailed => 'تنظیمات بارگیری نشد';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'نقشه‌برداری‌ها به‌روزرسانی نشد: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'محدودیت زمانی: $duration';
  }

  @override
  String get folders => 'پوشه ها';

  @override
  String get libraries => 'کتابخانه‌ها';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay غیرفعال شد';

  @override
  String get syncPlayDisabledMessage =>
      'برای استفاده از پخش همگام، SyncPlay را در تنظیمات فعال کنید.';

  @override
  String get syncPlayServerUnsupportedTitle => 'سرور پشتیبانی نمی شود';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay به سرور Jellyfin نیاز دارد. سرور فعلی آن را پشتیبانی نمی کند.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay گروه';

  @override
  String get syncPlayGroupTooltip => 'گروه SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# شرکت‌کننده',
      one: '# شرکت‌کننده',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'انتظار را نادیده بگیرید';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'وقتی این دستگاه در بافر است، گروه را بالا نگه ندارید';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'بدون منتظر ماندن اعضای کند به صورت محلی ادامه دهید';

  @override
  String get syncPlayRepeat => 'تکرار کنید';

  @override
  String get syncPlayRepeatSubtitle => 'تکرار یک مورد یا کل صف پخش';

  @override
  String get syncPlayRepeatOne => 'یکی';

  @override
  String get syncPlayShuffleSubtitle =>
      'پخش موارد صف به ترتیب یا به‌صورت تصادفی';

  @override
  String get syncPlayShuffleModeShuffled => 'به هم ریخته';

  @override
  String get syncPlayShuffleModeSorted => 'مرتب شده است';

  @override
  String get syncPlayParticipantYou => 'شما';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'هنوز موردی در صف پخش نیست';

  @override
  String get syncPlayOthersCanJoinHint =>
      'تا زمانی که این گروه فعال است، دیگران می‌توانند از صفحه SyncPlay خود به آن بپیوندند.';

  @override
  String get syncPlaySyncCurrentQueue => 'همگام سازی صف پخش فعلی';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'صف گروه را با چیزی که به صورت محلی پخش می شود جایگزین کنید';

  @override
  String get syncPlayLeaveGroup => 'ترک گروه';

  @override
  String get syncPlayGroupQueue => 'صف گروهی';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'مورد $index';
  }

  @override
  String get syncPlayPlayNow => 'اکنون بازی کنید';

  @override
  String get syncPlayCreateNewGroup => 'یک گروه جدید ایجاد کنید';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'تماشای هم‌زمان با همه کسانی که می‌پیوندند';

  @override
  String get syncPlayGroupName => 'نام گروه';

  @override
  String get syncPlayDefaultGroupName => 'گروه SyncPlay من';

  @override
  String get syncPlayCreateGroup => 'گروه ایجاد کنید';

  @override
  String get syncPlayAvailableGroups => 'گروه های موجود';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'گروه‌های در دسترس · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'هیچ گروهی در دسترس نیست';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'گروه‌هایی که دیگران روی این سرور می‌سازند اینجا نمایش داده می‌شوند.';

  @override
  String get syncPlayJoinGroupQuestion => 'به گروه SyncPlay بپیوندید؟';

  @override
  String get syncPlayJoinGroupWarning =>
      'پیوستن به یک گروه SyncPlay ممکن است جایگزین صف پخش فعلی شما شود. ادامه دهید؟';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'پیوستن به یک گروه ممکن است صف پخش فعلی شما را جایگزین کند.';

  @override
  String get syncPlayJoin => 'بپیوندید';

  @override
  String get syncPlayStateIdle => 'بیکار';

  @override
  String get syncPlayStateWaiting => 'در انتظار';

  @override
  String get syncPlayStatePaused => 'مکث کرد';

  @override
  String get syncPlayStatePlaying => 'در حال پخش';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName به گروه SyncPlay پیوست';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName گروه SyncPlay را ترک کرد';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'دسترسی SyncPlay رد شد';

  @override
  String get syncPlayAccessDeniedMessage =>
      'شما به یک یا چند مورد در این گروه SyncPlay دسترسی ندارید. از مالک گروه بخواهید مجوزهای کتابخانه را تأیید کند یا یک صف دیگر انتخاب کند.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'همگام سازی پخش با $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'جستجوی صوتی در دسترس نیست.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision پخش مستقیم ناموفق بود';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'پخش مستقیم برای این جریان Dolby Vision شروع نشد. دوباره سعی می‌کنید از رمز عبور سرور استفاده کنید؟';

  @override
  String get retryWithTranscode => 'با رمز عبور دوباره امتحان کنید';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision پشتیبانی نمی‌شود';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'این دستگاه نمی‌تواند محتوای Dolby Vision را مستقیماً رمزگشایی کند. از HDR10 بازگشتی استفاده کنید یا رمزگذاری سرور را درخواست کنید.';

  @override
  String get rememberMyChoice => 'انتخاب من را به خاطر بسپار';

  @override
  String get playHdr10Fallback => 'پخش مجدد HDR10';

  @override
  String get requestTranscode => 'درخواست ترانکد';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# ردیف کشف شد',
      one: '# ردیف کشف شد',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'مشاهده همه';

  @override
  String get noItems => 'هیچ موردی وجود ندارد';

  @override
  String get switchUser => 'تغییر کاربر';

  @override
  String get remoteControl => 'کنترل از راه دور';

  @override
  String get mediaBarLoading => 'در حال بارگیری نوار رسانه...';

  @override
  String get mediaBarError => 'نوار رسانه بارگیری نشد';

  @override
  String get offlineServerUnavailable =>
      'به اینترنت متصل است، اما سرور فعلی در دسترس نیست.';

  @override
  String get offlineNoInternet =>
      'شما آفلاین هستید. فقط محتوای دانلود شده در دسترس است.';

  @override
  String get offlineFileNotAvailable => 'فایل موجود نیست';

  @override
  String get offlineSwitchServer => 'سوئیچ سرور';

  @override
  String get offlineSavedMedia => 'رسانه ذخیره شده';

  @override
  String get offlineBannerTitle => 'آفلاین هستید';

  @override
  String get offlineBannerSubtitle => 'نمایش دانلودهای شما';

  @override
  String get serverUnreachableBannerTitle => 'دسترسی به سرور شما ممکن نیست';

  @override
  String get serverUnreachableBannerSubtitle =>
      'تا بازگشت سرور، پخش از دانلودها انجام می‌شود';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'پخش از راه دور';

  @override
  String castControlFailed(String error) {
    return 'کنترل بازیگران ناموفق بود: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind کنترل‌ها';
  }

  @override
  String get castDeviceVolume => 'میزان صدای دستگاه';

  @override
  String get castVolumeUnavailable => 'در دسترس نیست';

  @override
  String castStopKind(String kind) {
    return 'توقف $kind';
  }

  @override
  String get audioLabel => 'صوتی';

  @override
  String get subtitlesLabel => 'زیرنویس';

  @override
  String get pinConfirmTitle => 'پین را تایید کنید';

  @override
  String get pinSetTitle => 'پین را تنظیم کنید';

  @override
  String get pinEnterTitle => 'پین را وارد کنید';

  @override
  String get pinReenterToConfirm => 'برای تایید دوباره پین ​​خود را وارد کنید';

  @override
  String pinEnterNDigit(int length) {
    return 'یک پین رقمی $length وارد کنید';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'پین رقمی $length خود را وارد کنید';
  }

  @override
  String get kidsMode => 'حالت کودک';

  @override
  String get kidsModeSubtitle => 'ساده‌سازی برنامه و قفل کردن خروج با کد PIN';

  @override
  String get kidsModeExit => 'خروج از حالت کودک';

  @override
  String get kidsModeExitSubtitle =>
      'برای بازگردانی حالت کامل برنامه، PIN خود را وارد کنید';

  @override
  String get kidsModeNoPin =>
      'روی این دستگاه کد PIN برای حالت کودک وجود ندارد، بنابراین حالت کودک فعال می‌ماند. با پاک کردن داده‌های برنامه این حالت خاموش می‌شود.';

  @override
  String get kidsShowsTitle => 'سریال‌های من';

  @override
  String get kidsShowsSayIt => 'بگو';

  @override
  String get kidsShowsSpellIt => 'هجی کن';

  @override
  String get kidsShowsEmpty => 'هنوز سریالی اینجا نیست';

  @override
  String get kidsSpellPickLetter => 'یک حرف انتخاب کن';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'چیزی با نام «$letters» پیدا نشد';
  }

  @override
  String get kidsSpellTryAnother =>
      'یک حرف دیگر امتحان کن، یا یکی از این‌ها را انتخاب کن';

  @override
  String get kidsMoviesTitle => 'فیلم‌های من';

  @override
  String get kidsMoviesEmpty => 'هنوز فیلمی اینجا نیست';

  @override
  String get kidsGamesTitle => 'بازی‌های من';

  @override
  String get kidsGamesEmpty => 'هنوز بازی‌ای اینجا نیست';

  @override
  String kidsHomeGreeting(String name) {
    return 'سلام، $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'از $names بپرس';
  }

  @override
  String get kidsModeAskSubtitle =>
      'برای خاموش کردن حالت کودک به آن‌ها پیام می‌فرستد';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first یا $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'در انتظار پاسخ $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title گفت بله';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title گفت فعلاً نه';
  }

  @override
  String get kidsModeAskEnded => 'کسی پاسخ نداد. می‌توانی بعداً دوباره بپرسی.';

  @override
  String get kidsModeAskFailed => 'پیام ارسال نشد. دوباره امتحان کن.';

  @override
  String kidsAskTitle(String name) {
    return '$name می‌خواهد از حالت کودک خارج شود';
  }

  @override
  String kidsAskBody(String name) {
    return 'با تأیید، حالت کودک روی دستگاهی که $name از آن استفاده می‌کند خاموش می‌شود.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'حالت کودک برای $name در حال خاموش شدن است';
  }

  @override
  String kidsAskDenied(String name) {
    return 'حالت کودک برای $name روشن می‌ماند';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title قبلاً پاسخ داده است';
  }

  @override
  String get kidsAskGone => 'این درخواست به پایان رسیده است';

  @override
  String get kidsAskInKidsMode =>
      'این دستگاه در حالت کودک است، بنابراین یکی از بزرگ‌ترها باید روی دستگاه خود پاسخ دهد.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'برای تغییر کاربر به $name، کد PIN حالت کودک را وارد کنید';
  }

  @override
  String get kidsPlayerWords => 'نوشته‌های روی صفحه';

  @override
  String get kidsPlayerAlmostDone => 'تقریباً تمام شد!';

  @override
  String get pinIncorrect => 'پین نادرست';

  @override
  String pinTryAgainIn(String wait) {
    return 'تعداد تلاش‌ها بیش از حد مجاز است. پس از $wait دوباره تلاش کنید.';
  }

  @override
  String get pinMismatch => 'پین ها مطابقت ندارند';

  @override
  String get pinForgot => 'پین را فراموش کرده اید؟';

  @override
  String get pinClear => 'پاک کردن';

  @override
  String get pinBackspace => 'بک اسپیس';

  @override
  String get quickConnectAuthorized => 'درخواست Quick Connect تأیید شد.';

  @override
  String get quickConnectInvalidOrExpired =>
      'کد Quick Connect نامعتبر یا منقضی شده است.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect در این سرور پشتیبانی نمی شود.';

  @override
  String get quickConnectAuthorizeFailed =>
      'تأیید کد Quick Connect ناموفق بود.';

  @override
  String get quickConnectDisabled => 'Quick Connect در این سرور غیرفعال است.';

  @override
  String get quickConnectForbidden =>
      'حساب شما نمی‌تواند این درخواست Quick Connect را تأیید کند.';

  @override
  String get quickConnectNotFound =>
      'کد Quick Connect یافت نشد. کد جدیدی را امتحان کنید.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect ناموفق بود: $message';
  }

  @override
  String get quickConnectEnterCode => 'کد را وارد کنید';

  @override
  String get quickConnectAuthorize => 'مجاز کردن';

  @override
  String remoteCommandFailed(String error) {
    return 'دستور ناموفق بود: $error';
  }

  @override
  String get remoteControlTitle => 'کنترل از راه دور';

  @override
  String get remoteFailedToLoadSessions => 'جلسات بارگیری نشد';

  @override
  String get remoteNoSessions => 'بدون جلسات قابل کنترل';

  @override
  String get remoteStartPlayback => 'پخش را در دستگاه دیگری شروع کنید';

  @override
  String get unknownUser => 'ناشناس';

  @override
  String get unknownItem => 'ناشناس';

  @override
  String get remoteNothingPlaying => 'هیچ چیزی در این جلسه پخش نمی شود';

  @override
  String get castingStarted => 'ارسال محتوا در دستگاه انتخابی شروع شد';

  @override
  String castingFailed(String error) {
    return 'شروع ارسال ناموفق بود: $error';
  }

  @override
  String get noRemoteDevices => 'دستگاه پخش از راه دور موجود نیست.';

  @override
  String get noRemoteDevicesIos =>
      'دستگاه پخش از راه دور موجود نیست.\n\nدر iOS، اهداف AirPlay ممکن است در شبیه ساز در دسترس نباشند.';

  @override
  String get trackActionPlayNext => 'پخش بعدی';

  @override
  String get trackActionViewDetails => 'مشاهده جزئیات';

  @override
  String get trackActionAddToQueue => 'به صف اضافه کنید';

  @override
  String get trackActionAddToPlaylist => 'به لیست پخش اضافه کنید';

  @override
  String get trackActionCancelDownload => 'لغو دانلود';

  @override
  String get trackActionDeleteFromPlaylist => 'حذف از لیست پخش';

  @override
  String get trackActionMoveUp => 'حرکت به بالا';

  @override
  String get trackActionMoveDown => 'حرکت به پایین';

  @override
  String get trackActionRemoveFromFavorites => 'حذف از موارد دلخواه';

  @override
  String get trackActionAddToFavorites => 'به موارد دلخواه اضافه کنید';

  @override
  String get trackActionGoToAlbum => 'به آلبوم بروید';

  @override
  String get trackActionGoToArtist => 'به هنرمند بروید';

  @override
  String trackActionDownloading(String name) {
    return 'در حال دانلود $name...';
  }

  @override
  String get trackActionDeletedFile => 'فایل دانلود شده حذف شد';

  @override
  String get trackActionDeleteFileFailed => 'فایل دانلود شده حذف نشد';

  @override
  String get shuffleBy => 'مخلوط کردن توسط';

  @override
  String get shuffleLibrary => 'کتابخانه';

  @override
  String get shuffleGenre => 'ژانر';

  @override
  String get posterDisplayTitle => 'نمایش';

  @override
  String get posterImageType => 'نوع تصویر';

  @override
  String get imageTypePoster => 'پوستر';

  @override
  String get imageTypeThumbnail => 'تصویر کوچک';

  @override
  String get imageTypeBanner => 'بنر';

  @override
  String get playlistAddFailed => 'به لیست پخش اضافه نشد';

  @override
  String get playlistCreateFailed => 'لیست پخش ایجاد نشد';

  @override
  String get playlistNew => 'لیست پخش جدید';

  @override
  String get playlistCreate => 'ایجاد کنید';

  @override
  String get playlistCreateNew => 'ایجاد لیست پخش جدید';

  @override
  String get playlistNoneFound => 'هیچ لیست پخشی یافت نشد';

  @override
  String get addToPlaylist => 'به لیست پخش اضافه کنید';

  @override
  String get removeFromPlaylist => 'حذف از فهرست پخش';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return '$item از $playlist حذف شود؟';
  }

  @override
  String get removeFromPlaylistFailed => 'حذف از فهرست پخش ناموفق بود';

  @override
  String get lyricsNotAvailable => 'متن آهنگ موجود نیست';

  @override
  String get upNext => 'بالا بعدی';

  @override
  String get playNext => 'پخش بعدی';

  @override
  String get stillWatchingContent =>
      'پخش موقتاً متوقف شده است. هنوز هم تماشا می کنی؟';

  @override
  String get stillWatchingStop => 'توقف';

  @override
  String get stillWatchingContinue => 'ادامه دهید';

  @override
  String skipSegment(String segment) {
    return 'رد شدن از $segment';
  }

  @override
  String get liveTv => 'تلویزیون زنده';

  @override
  String get continueWatchingAndNextUp => 'ادامه تماشا و بعدی';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'در حال دانلود $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'در حال دانلود $fileName';
  }

  @override
  String get nextEpisode => 'قسمت بعدی';

  @override
  String get moreFromThisSeason => 'بیشتر از این فصل';

  @override
  String get playerTooltipPlaybackSpeed => 'سرعت پخش';

  @override
  String get playerTooltipCastControls => 'کنترل بازیگران';

  @override
  String get playerTooltipPlaybackQuality => 'میزان بیت';

  @override
  String get playerTooltipEnterFullscreen => 'تمام صفحه را وارد کنید';

  @override
  String get playerTooltipExitFullscreen => 'خروج از تمام صفحه';

  @override
  String get playerTooltipFloatOnTop => 'شناور در بالا';

  @override
  String get playerTooltipExitFloatOnTop => 'شناور در بالا را غیرفعال کنید';

  @override
  String get playerTooltipPictureInPicture => 'تصویر در تصویر';

  @override
  String get playerTooltipExitPictureInPicture => 'خروج از تصویر در تصویر';

  @override
  String get playerPlayingInPictureInPicture =>
      'در حال پخش در حالت تصویر در تصویر';

  @override
  String get playerTooltipLockLandscape => 'منظره قفل';

  @override
  String get playerTooltipUnlockOrientation => 'اجازه چرخش را بدهید';

  @override
  String get playerTooltipPrevious => 'قبلی';

  @override
  String get playerTooltipSeekBack => 'به دنبال عقب';

  @override
  String get playerTooltipSeekForward => 'به دنبال جلو بروید';

  @override
  String get playerTooltipMinimize => 'کوچک کردن پخش‌کننده';

  @override
  String get miniPlayerOpenPlayer => 'باز کردن پخش‌کننده';

  @override
  String get contextMenuMarkWatched => 'علامت گذاری به عنوان تماشا شده';

  @override
  String get contextMenuMarkUnwatched => 'علامت گذاری به عنوان Unwatched';

  @override
  String get contextMenuAddToFavorites => 'به موارد دلخواه اضافه کنید';

  @override
  String get contextMenuRemoveFromFavorites => 'حذف از موارد دلخواه';

  @override
  String get contextMenuGoToSeason => 'رفتن به فصل';

  @override
  String get contextMenuGoToSeries => 'به سریال بروید';

  @override
  String get contextMenuHideFromContinueWatching =>
      'پنهان کردن از «ادامه تماشا»';

  @override
  String get contextMenuHideFromNextUp => 'پنهان کردن از «بعدی»';

  @override
  String get contextMenuAddToCollection => 'افزودن به مجموعه';

  @override
  String get contextMenuRemoveFromCollection => 'حذف از مجموعه';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return '$item از $collection حذف شود؟ این مورد در کتابخانه شما باقی می‌ماند.';
  }

  @override
  String get removeFromCollectionFailed => 'حذف از مجموعه ناموفق بود';

  @override
  String get settingsAdministrationSubtitle =>
      'به پنل مدیریت سرور دسترسی پیدا کنید';

  @override
  String get settingsDynamicContent => 'محتوای پویا';

  @override
  String get settingsDynamicContentSubtitle => 'نوار رسانه و پوشش های بصری';

  @override
  String get settingsAboutSubtitle => 'نسخه برنامه، اطلاعات حقوقی و اعتبار';

  @override
  String get settingsSortServersBy => 'مرتب سازی سرورها بر اساس';

  @override
  String get settingsLastUsed => 'آخرین استفاده';

  @override
  String get settingsAlphabetical => 'حروف الفبا';

  @override
  String get settingsAllowSelfSignedCerts => 'اجازه گواهی‌های خودامضا';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'به سرورهایی که از گواهی‌های TLS خودامضا یا CA خصوصی استفاده می‌کنند اعتماد کنید. فقط برای سرورهایی که خودتان کنترل می‌کنید فعال کنید. این کار اعتبارسنجی گواهی را برای همه اتصال‌ها غیرفعال می‌کند.';

  @override
  String get untrustedServerCertificate =>
      'گواهی این سرور مورد اعتماد نیست. اگر این سرور متعلق به شماست و از گواهی خودامضا یا خصوصی استفاده می‌کند، می‌توانید از همین‌جا آن را مجاز کنید.';

  @override
  String get clientCertTitle => 'گواهی کلاینت';

  @override
  String clientCertHost(String host) {
    return 'گواهی برای $host';
  }

  @override
  String get clientCertChooseFile => 'انتخاب فایل';

  @override
  String get clientCertPassword => 'رمز عبور گواهی';

  @override
  String get clientCertStartUpload => 'ارسال از موبایل';

  @override
  String get clientCertUploadHint =>
      'این کد را با موبایل خود اسکن کنید یا نشانی را در مرورگر آن باز کنید، سپس فایل را انتخاب کرده و رمز عبور آن را وارد کنید.';

  @override
  String get clientCertStopUpload => 'توقف انتظار';

  @override
  String get clientCertNoFileData => 'خواندن فایل ممکن نشد. دوباره تلاش کنید.';

  @override
  String get clientCertPickFailed => 'باز کردن انتخاب‌گر فایل ممکن نشد.';

  @override
  String get clientCertUploadFailed =>
      'راه‌اندازی صفحه آپلود ممکن نشد. دوباره تلاش کنید.';

  @override
  String get clientCertNoSecureStorage =>
      'این دستگاه فضای ذخیره‌سازی امن ندارد، بنابراین ذخیره گواهی ممکن نیست. در Linux، بسته libsecret را نصب کرده و دوباره تلاش کنید.';

  @override
  String get clientCertDecodeFailed =>
      'این فایل به‌عنوان گواهی قابل خواندن نیست. مطمئن شوید پسوند آن .p12 یا .pfx باشد.';

  @override
  String get clientCertWrongPassword =>
      'این رمز عبور قفل گواهی را باز نمی‌کند.';

  @override
  String get clientCertRequired =>
      'این سرور به گواهی کلاینت (mTLS) نیاز دارد. برای ادامه، یک گواهی برای این میزبان اضافه کنید.';

  @override
  String clientCertExpired(String date) {
    return 'گواهی این سرور در تاریخ $date منقضی شده است. برای ادامه، آن را جایگزین کنید.';
  }

  @override
  String get clientCertAddButton => 'افزودن گواهی کلاینت';

  @override
  String get settingsClientCertificates => 'گواهی‌های کلاینت';

  @override
  String get settingsClientCertificatesSubtitle =>
      'گواهی‌هایی که این برنامه به سرورهای نیازمند گواهی کلاینت (mTLS) ارائه می‌دهد';

  @override
  String get clientCertSubject => 'موضوع';

  @override
  String clientCertExpires(String date) {
    return 'انقضا در $date';
  }

  @override
  String get clientCertReplace => 'جایگزینی';

  @override
  String get clientCertAdd => 'افزودن گواهی';

  @override
  String get clientCertAddHostPrompt => 'کدام میزبان سرور به گواهی نیاز دارد؟';

  @override
  String get itemBlockedByParentalControls => 'این مورد در دسترس نیست';

  @override
  String get blockedRatingsCeilingHint =>
      'مسدود کردن یک رده‌بندی سنی، همه رده‌بندی‌های بالاتر از آن را نیز مسدود می‌کند.';

  @override
  String get blockedRatingsUnrankedSection => 'فقط خودش را مسدود می‌کند';

  @override
  String get settingsHomePage => 'صفحه اصلی';

  @override
  String get settingsTwentyFourHourClock => 'ساعت 24 ساعته';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'هر جا که ساعت نشان داده می شود از قالب بندی 24 ساعته زمان استفاده کنید';

  @override
  String get settingsDateFormat => 'قالب تاریخ';

  @override
  String get settingsDateFormatDescription =>
      'برای تقویم و تاریخ انتشار، قالب ماه-روز، روز-ماه یا پیش‌فرض محلی را انتخاب کنید';

  @override
  String get dateFormatSystem => 'پیش‌فرض محلی';

  @override
  String get dateFormatMonthDay => 'ماه / روز (نوامبر 10)';

  @override
  String get dateFormatDayMonth => 'روز / ماه (10 نوامبر)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'دکمه shuffle را در نوار پیمایش نشان دهید';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'دکمه ژانرها را در نوار پیمایش نشان دهید';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'نمایش دکمه علاقه مندی ها در نوار ناوبری';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'نمایش دکمه تلویزیون زنده در نوار پیمایش در صورت وجود کتابخانه تلویزیون زنده در سرور';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'نمایش دکمه کتابخانه ها در نوار پیمایش';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'نمایش دکمه Seerr در نوار ناوبری';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'همیشه نمایش برچسب‌های متنی در نوار ناوبری بالا';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'قابلیت مشاهده صفحه اصلی در هر کتابخانه را تغییر دهید. برای اعمال تغییرات Moonfin را مجددا راه اندازی کنید.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'نوار رسانه و پیش‌نمایش‌های محلی';

  @override
  String get settingsVisualOverlays => 'پوشش های بصری';

  @override
  String get settingsSeasonalSurprise => 'سورپرایز فصلی';

  @override
  String get useNativeEmulator => 'شبیه‌سازی بومی';

  @override
  String get useNativeEmulatorSubtitle =>
      'اجرای بازی‌ها با هسته‌های بومی به‌جای پخش‌کننده وب EmulatorJS';

  @override
  String get emulatorCores => 'هسته‌های شبیه‌ساز';

  @override
  String get emulatorCoresSubtitle => 'دانلود سیستم‌ها برای اجرای بومی بازی‌ها';

  @override
  String get emulatorCoresDescription =>
      'سیستم‌هایی را که می‌خواهید نصب شوند انتخاب کنید. هسته‌ها توسط پروژه libretro ارائه می‌شوند و امکان اجرای بومی بازی‌ها را به‌جای نمایش در مرورگر فراهم می‌کنند.';

  @override
  String get emulatorCoreDownloading => 'در حال دانلود';

  @override
  String get emulatorCoreUnavailable => 'برای این دستگاه در دسترس نیست';

  @override
  String get emulatorCoreDownloadFailed =>
      'دانلود هسته ممکن نشد. اتصال خود را بررسی کرده و دوباره تلاش کنید.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'بازنشانی تنظیمات $system به پیش‌فرض';
  }

  @override
  String get emulatorCoreSettingsReset => 'تنظیمات به پیش‌فرض بازنشانی شد.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'بازنشانی تنظیمات ممکن نشد. اتصال خود را بررسی کرده و دوباره تلاش کنید.';

  @override
  String get downloadedGames => 'بازی‌های دانلودشده';

  @override
  String get downloadedGamesSubtitle =>
      'آزادسازی فضای اشغال‌شده توسط فایل‌های بازی';

  @override
  String get downloadedGamesDescription =>
      'بازی‌ها پیش از اجرا روی این دستگاه کپی می‌شوند. برای آزادسازی فضا، بازی‌هایی را که تمام کرده‌اید حذف کنید. فایل‌های ذخیره روی سرور نگه داشته می‌شوند و حذف نمی‌شوند.';

  @override
  String get downloadedGamesEmpty =>
      'هنوز هیچ بازی روی این دستگاه دانلود نشده است.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count بازی، $size';
  }

  @override
  String get removeAllDownloadedGames => 'حذف همه';

  @override
  String removeDownloadedGameConfirm(String title) {
    return '$title از این دستگاه حذف شود؟ دفعه بعدی که آن را اجرا کنید، دوباره دانلود می‌شود.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'همه بازی‌های دانلودشده از این دستگاه حذف شوند؟ دفعه بعدی که آن‌ها را اجرا کنید، دوباره دانلود می‌شوند.';

  @override
  String get settingsHigh => 'بالا';

  @override
  String get settingsLow => 'کم';

  @override
  String get settingsCustomPath => 'مسیر سفارشی';

  @override
  String get settingsEnterDownloadFolderPath => 'مسیر پوشه دانلود را وارد کنید';

  @override
  String get settingsConcurrentDownloads => 'دانلودهای همزمان';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'حداکثر تعداد موارد برای دانلود همزمان.';

  @override
  String get settingsAppInfo => 'اطلاعات برنامه';

  @override
  String get settingsReportAnIssue => 'گزارش یک مشکل';

  @override
  String get settingsReportAnIssueSubtitle =>
      'ردیاب مشکل را در GitHub باز کنید';

  @override
  String get settingsJoinDiscord => 'به Discord بپیوندید';

  @override
  String get settingsJoinDiscordSubtitle => 'با جامعه چت کنید';

  @override
  String get settingsJoinTheDiscord => 'به Discord بپیوندید';

  @override
  String get settingsSupportMoonfin => 'پشتیبانی Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'یک قهوه به توسعه دهنده اهدا کنید';

  @override
  String get settingsLegal => 'قانونی';

  @override
  String get settingsLicenses => 'مجوزها';

  @override
  String get settingsOpenSourceLicenseNotices => 'اعلامیه های مجوز منبع باز';

  @override
  String get settingsPrivacyPolicy => 'سیاست حفظ حریم خصوصی';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'چگونه Moonfin داده‌های شما را مدیریت می‌کند';

  @override
  String get settingsCheckForUpdates => 'به روز رسانی ها را بررسی کنید';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'آخرین نسخه Moonfin را بررسی کنید';

  @override
  String get settingsBoth => 'هر دو';

  @override
  String get settingsShuffleContentTypeFilter =>
      'فیلتر نوع محتوا را به هم بزنید';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'آهنگ های صوتی، پردازش، و گزینه های عبور';

  @override
  String get settingsAutomationAndQueueSubtitle => 'پخش و توالی خودکار';

  @override
  String get settingsSyncplaySubtitle => 'منطق همگام سازی برای جلسات گروهی';

  @override
  String get settingsSkipIntrosAndOutros => 'از معرفی و برون رفت بگذرید؟';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'بخش‌های $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'شمارش معکوس بخش رسانه';

  @override
  String get settingsProgressBar => 'نوار پیشرفت';

  @override
  String get settingsTimer => 'زمان‌شمار';

  @override
  String get settingsNone => 'هیچ‌کدام';

  @override
  String get settingsSkipButtonAutoHide => 'پنهان‌سازی خودکار دکمه رد کردن';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'پنهان کردن خودکار دکمه رد کردن تیتراژ آغازین و پایانی پس از چند ثانیه.';

  @override
  String get settingsPromptUser => 'کاربر سریع';

  @override
  String get settingsSkip => 'پرش کنید';

  @override
  String get settingsDoNothing => 'هیچ کاری نکن';

  @override
  String get settingsMaxBitrateDescription =>
      'نرخ بیت جریان را درپوش بگذارید. محتوای بالای این آستانه برای جابجایی رمزگذاری خواهد شد.';

  @override
  String get settingsMaxResolutionDescription =>
      'حداکثر وضوحی که بازیکن درخواست می کند را محدود کنید. محتوای با وضوح بالاتر رمزگذاری خواهد شد.';

  @override
  String get settingsPlayerZoomDescription =>
      'چگونه ویدئو باید مقیاس بندی شود تا متناسب با صفحه نمایش باشد.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'موتور پخش (تلویزیون اندروید)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'موتور پخش پیش‌فرض را در دستگاه‌های Android TV انتخاب کنید. تغییرات در جلسه پخش بعدی اعمال می شود.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (توصیه می‌شود)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (میراث)';

  @override
  String get settingsRedetectDisplay => 'تشخیص دوباره نمایشگر';

  @override
  String get settingsRedetectDisplayDescription =>
      'دوباره از تلویزیون بپرسید از چه قالب‌های HDR پشتیبانی می‌کند. اگر پس از روشن کردن دیرهنگام تلویزیون یا گیرنده، عناوین Dolby Vision یا HDR10 بازرمزگذاری می‌شوند، از این گزینه استفاده کنید.';

  @override
  String get settingsDisplayIsSdr => 'تلویزیون من HDR نیست';

  @override
  String get settingsDisplayIsSdrDescription =>
      'اعلام پشتیبانی از HDR برای این نمایشگر را متوقف می‌کند. تنها زمانی از این گزینه استفاده کنید که تشخیص خودکار همچنان HDR را گزارش می‌دهد در حالی که تلویزیون شما واقعاً قادر به نمایش آن نیست.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'نمایشگر دوباره تشخیص داده شد: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'هیچ قالب HDR تشخیص داده نشد';

  @override
  String get settingsDisplayMarkedSdr => 'نمایشگر به‌عنوان SDR ذخیره شد';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision بازگشت مجدد';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'رفتار برای عناوین Dolby Vision در دستگاه‌های بدون رمزگشایی Dolby Vision.';

  @override
  String get settingsAskEachTime => 'هر بار بپرسید';

  @override
  String get settingsPreferHdr10Fallback => 'بازگشت HDR10 را ترجیح دهید';

  @override
  String get settingsPreferServerTranscode => 'رمز عبور سرور را ترجیح دهید';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 پخش مستقیم';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'کنترل می‌کند که آیا Dolby Vision جریان‌های لایه بهبودیافته نمایه ۷ باید پخش را مستقیم کنند یا خیر.';

  @override
  String get settingsAutoAftkrtEnabled => 'خودکار';

  @override
  String get settingsEnabledOnThisDevice => 'فعال';

  @override
  String get settingsDisabledPreferTranscode => 'خاموش';

  @override
  String get settingsResumeRewindDescription =>
      'هنگام ازسرگیری پخش (از ادامه تماشا یا صفحه مورد رسانه)، چند ثانیه باید برگردانده شود؟';

  @override
  String get settingsUnpauseRewindDescription =>
      'هنگام از سرگیری پخش پس از فشار دادن دکمه مکث، چند ثانیه باید برگردانده شود؟';

  @override
  String get settingsSkipBackLengthDescription =>
      'پس از فشار دادن دکمه عقب، چند ثانیه به عقب پرش کنید.';

  @override
  String get settingsOneSecond => '1 ثانیه';

  @override
  String get settingsThreeSeconds => '3 ثانیه';

  @override
  String get settingsFortyFiveSeconds => '45 ثانیه';

  @override
  String get settingsSixtySeconds => '60 ثانیه';

  @override
  String get settingsSkipForwardLengthDescription =>
      'چند ثانیه بعد از فشار دادن دکمه سریع به جلو پرش به جلو.';

  @override
  String get settingsHideControlsAfter => 'پنهان کردن کنترل‌ها پس از';

  @override
  String get settingsHideControlsAfterDescription =>
      'مدت زمانی که کنترل‌های پخش‌کننده پس از آخرین فشردن دکمه، ضربه زدن یا حرکت ماوس روی صفحه باقی می‌مانند.';

  @override
  String get settingsHdrControlsDimming => 'کاهش نور کنترل‌ها در HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'رنگ سفید در کنار ویدیوی HDR بسیار روشن‌تر به نظر می‌رسد؛ بنابراین کنترل‌های پخش‌کننده هنگام پخش به این میزان کم‌نورتر می‌شوند.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'بیت استریم AC3 به رسیور خارجی';

  @override
  String get settingsCinemaMode => 'حالت سینما';

  @override
  String get settingsCinemaModeSubtitle =>
      'قبل از یک ویژگی اصلی، تریلر/پرول‌ها را پخش کنید';

  @override
  String get settingsCinemaModeEpisodes => 'حالت سینما برای قسمت‌ها';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'پیش از قسمت‌های سریال هم پیش‌نمایش پخش شود';

  @override
  String get settingsNextUpDisplayDescription =>
      'Extended یک کارت کامل با آثار هنری و توضیحات قسمت را نشان می دهد. Minimal یک پوشش جمع و جور شمارش معکوس را نشان می دهد. غیرفعال، درخواست را به طور کامل پنهان می کند.';

  @override
  String get settingsShort => 'کوتاه';

  @override
  String get settingsLong => 'طولانی';

  @override
  String get settingsVeryLong => 'خیلی طولانی';

  @override
  String get settingsVideoStartDelay => 'تاخیر شروع ویدیو';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value میلی‌ثانیه';
  }

  @override
  String get settingsLiveTvDirect => 'مستقیم تلویزیون زنده';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'پخش مستقیم را برای تلویزیون زنده فعال کنید';

  @override
  String get settingsOpenGroups => 'باز کردن گروه ها';

  @override
  String get settingsOpenGroupsSubtitle =>
      'گروه‌های SyncPlay را ایجاد، ملحق یا مدیریت کنید';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay فعال شد';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'ویژگی های تماشای گروهی را فعال کنید';

  @override
  String get settingsSyncplayButton => 'دکمه SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'دکمه SyncPlay را در نوار پیمایش نشان دهید';

  @override
  String get settingsSyncplayAdvancedCorrection => 'تصحیح پیشرفته';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'منطق همگام سازی دقیق را فعال کنید';

  @override
  String get settingsSyncplaySyncCorrection => 'تصحیح همگام سازی';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'پخش را به صورت خودکار تنظیم کنید تا در همگام بمانید';

  @override
  String get settingsSyncplaySpeedToSync => 'سرعت برای همگام سازی';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'از تنظیم سرعت پخش برای همگام سازی استفاده کنید';

  @override
  String get settingsSyncplaySkipToSync => 'پرش به همگام سازی';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'از جستجو برای همگام سازی استفاده کنید';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'حداقل تاخیر سرعت';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'حداکثر سرعت تاخیر';

  @override
  String get settingsSyncplaySpeedDuration => 'مدت زمان سرعت';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'حداقل تاخیر پرش';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay افست اضافی';

  @override
  String get onNow => 'در حال حاضر';

  @override
  String get collections => 'مجموعه ها';

  @override
  String get lastPlayed => 'آخرین بازی';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'جدیدترین $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return '$libraryName تازه‌منتشرشده';
  }

  @override
  String get autoplayNextEpisode => 'پخش خودکار قسمت بعدی';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'در صورت موجود بودن قسمت بعدی را به صورت خودکار پخش کنید.';

  @override
  String get skipSilenceTitle => 'از سکوت بگذر';

  @override
  String get skipSilenceSubtitle =>
      'هنگامی که جریان پشتیبانی می‌شود، به‌طور خودکار از بخش‌های صوتی بی‌صدا رد شوید.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'جلوه های صوتی خارجی را مجاز کنید';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'به برنامه‌های اکولایزر و افکت‌ها (مانند Wavelet) اجازه دهید به جلسات پخش Media3 متصل شوند.';

  @override
  String get disableTunnelingTitle => 'غیرفعال کردن تونل سازی';

  @override
  String get disableTunnelingSubtitle =>
      'اجباری پخش بدون تونل. برای دستگاه‌هایی با ناپیوستگی‌های صوتی/تصویری تونل‌سازی مفید است.';

  @override
  String get enableTunnelingTitle => 'فعال کردن تونل‌سازی';

  @override
  String get enableTunnelingSubtitle =>
      'پیشرفته. صدا و ویدیو را از یک مسیر سخت‌افزاری مشترک عبور می‌دهد. به‌طور پیش‌فرض خاموش است، زیرا در برخی دستگاه‌ها باعث قطعی صدا/تصویر می‌شود.';

  @override
  String get mapDolbyVisionP7Title => 'نمایه 7 Dolby Vision را به HEVC نگاشت';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'پخش Dolby Vision نمایه ۷ پخش جریانی به‌عنوان HDR10-سازگار HEVC در دستگاه‌های غیر DV.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'پخش Dolby Vision دارای HDR10+ به‌صورت HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'لایه Dolby Vision را از ویدیوهایی که HDR10+ هم دارند حذف می‌کند. اگر این ویدیوها با صدا اما صفحه سیاه پخش می‌شوند، این گزینه را روشن کنید.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'از سبک های زیرنویس تعبیه شده استفاده کنید';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'رنگ‌ها، فونت‌ها و موقعیت‌یابی تعبیه‌شده در آهنگ زیرنویس را اعمال کنید. غیرفعال کردن استفاده از تنظیمات برگزیده سبک شرح خود.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'از اندازه فونت زیرنویس تعبیه شده استفاده کنید';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'نکات اندازه فونت تعبیه شده در آهنگ زیرنویس را اعمال کنید. غیرفعال کردن استفاده از اندازه زیرنویس از تنظیمات برگزیده سبک.';

  @override
  String get showMediaDetailsOnLibraryPage => 'نمایش جزئیات رسانه';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'نمایش جزئیات مورد انتخاب‌شده در بالای صفحات کتابخانه.';

  @override
  String get libraryCardTitles => 'عنوان زیر پوسترها';

  @override
  String get libraryCardTitlesDescription =>
      'نمایش عنوان و جزئیات هر مورد زیر تصویر آن در شبکه‌های کتابخانه.';

  @override
  String get useDetailedSubHeadings => 'از عناوین فرعی تفصیلی استفاده کنید';

  @override
  String get useDetailedSubHeadingsDescription =>
      'نمایش زیر ردیف جزئی یا حداقل در صفحات کتابخانه.';

  @override
  String get savedThemesDeleteDialogTitle => 'تم ذخیره شده حذف شود؟';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return '\"$themeName\" از حافظه پنهان این دستگاه حذف شود؟';
  }

  @override
  String get themeStore => 'فروشگاه تم';

  @override
  String get themeStoreSubtitle => 'مرور و ذخیره تم‌های انجمن';

  @override
  String get themeStoreDescription =>
      'یک تم را ذخیره کنید تا مانند سایر تم‌های ذخیره‌شده از آن استفاده کنید.';

  @override
  String get themeStoreEmpty => 'در حال حاضر هیچ تمی در دسترس نیست.';

  @override
  String get themeStoreLoadFailed =>
      'بارگذاری فروشگاه تم ممکن نشد. اتصال خود را بررسی کرده و دوباره تلاش کنید.';

  @override
  String get themeStoreSave => 'ذخیره';

  @override
  String get themeStoreSaveAndApply => 'ذخیره و اعمال';

  @override
  String get themeStoreSaved => 'ذخیره شد';

  @override
  String get themeStoreInvalidMessage => 'این تم بارگذاری نشد.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'دانلود این پوسته ممکن نشد. اتصال خود را بررسی کنید و دوباره تلاش کنید.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '«$themeName» ذخیره شد.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" از این دستگاه حذف شد.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" حذف نشد.';
  }

  @override
  String get savedThemesTitle => 'تم های ذخیره شده';

  @override
  String get savedThemesEmpty => 'هیچ تم ذخیره شده ای برای این سرور پیدا نشد.';

  @override
  String get savedThemesListDescription =>
      'پوسته‌های سرور شما و پوسته‌هایی که از فروشگاه پوسته ذخیره کرده‌اید. تنها پوسته‌های فروشگاه پوسته از اینجا قابل حذف هستند.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • در حال حاضر فعال است';
  }

  @override
  String get savedThemesDeleteTooltip => 'حذف تم ذخیره شده';

  @override
  String get savedThemesManageSubtitle =>
      'مضامین بارگیری شده افزونه را در این دستگاه مدیریت کنید';

  @override
  String get themePreview => 'پیش‌نمایش';

  @override
  String get themePreviewKeep => 'نگه دارید';

  @override
  String get themePreviewRevert => 'بازگردانی';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName چیدمان اختصاصی دارد';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'از چیدمان آن روی این دستگاه هم استفاده شود؟ این موارد تغییر می‌کنند: $settings.';
  }

  @override
  String get themeLayoutUse => 'استفاده از چیدمان آن';

  @override
  String get themeLayoutKeepMine => 'حفظ تنظیمات من';

  @override
  String get themeLayoutRestore => 'بازگردانی چیدمان قبلی';

  @override
  String get themeLayoutScreens => 'چیدمان صفحه جزئیات';

  @override
  String get themeLayoutMediaBar => 'چیدمان نوار رسانه';

  @override
  String get themeScreenLayouts => 'استفاده از چیدمان پوسته';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName نوار رسانه را به‌جای حالت بالا با چیدمان اختصاصی خود نمایش می‌دهد';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName این صفحه را به‌جای سبک بالا با چیدمان اختصاصی خود نمایش می‌دهد';
  }

  @override
  String get themeEditor => 'ویرایشگر تم';

  @override
  String get themeEditorSubtitle =>
      'ویرایشگر تم Moonfin را در مرورگر خود باز کنید';

  @override
  String get homeScreen => 'صفحه اصلی';

  @override
  String get bottomBar => 'نوار پایین';

  @override
  String get homeRowsStyleClassic => 'کلاسیک';

  @override
  String get homeRowsStyleModern => 'مدرن';

  @override
  String get homeRowsStyleCarousel => 'کاروسل';

  @override
  String get homeRowsSection => 'ردیف های صفحه اصلی';

  @override
  String get rowsType => 'نوع ردیف';

  @override
  String get rowsTypeDescription =>
      'کلاسیک نوع تصویر هر ردیف و همپوشانی اطلاعات را حفظ می کند. مدرن از ردیف های پرتره به پس زمینه استفاده می کند.';

  @override
  String get modernCardsOnMyMediaRow => 'کارت‌های مدرن در ردیف رسانه‌های من';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'نمایش پوسترهای قابل شخصی‌سازی که هنگام فوکوس بزرگ می‌شوند. برای نمایش همیشگی تصویر بندانگشتی افقی، این گزینه را غیرفعال کنید.';

  @override
  String get homeRowsAllRows => 'همه ردیف‌ها';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'ردیف‌هایی که روی «پیروی از همه ردیف‌ها» تنظیم شده‌اند از این گزینه استفاده می‌کنند';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'تصویر کارت برای ردیف‌هایی که روی «پیروی از همه ردیف‌ها» تنظیم شده‌اند';

  @override
  String get homeRowTypeCarouselDescription => 'پنل جزئیات زیر ردیف';

  @override
  String get homeRowTypeModernDescription => 'خط اطلاعات کوتاه زیر کارت';

  @override
  String get homeRowTypeClassicDescription =>
      'انتخاب نوع تصویر، جزئیات در بالای خانه';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'کارت‌ها شکل خود را حفظ می‌کنند، بدون جزئیات';

  @override
  String get homeRowFollowAllRows => 'پیروی از همه ردیف‌ها';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'هم‌اکنون $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'پیروی از همه ردیف‌ها ($type)';
  }

  @override
  String get homeRowDetailsOn => 'جزئیات روشن';

  @override
  String get homeRowDetailsOff => 'جزئیات خاموش';

  @override
  String get homeRowDetailsCarouselDescription =>
      'نمایش جزئیات مورد انتخاب‌شده در پنل زیر ردیف';

  @override
  String get homeRowDetailsModernDescription =>
      'نمایش امتیازها و خلاصه داستان مورد انتخاب‌شده زیر کارت آن';

  @override
  String get homeRowDetailsClassicDescription =>
      'نمایش جزئیات مورد انتخاب‌شده در بالای خانه';

  @override
  String get homeRowImageTypeDescription => 'تصویر کارت برای این ردیف';

  @override
  String get homeRowOptions => 'گزینه‌ها';

  @override
  String get homeRowShowOnHome => 'نمایش در خانه';

  @override
  String get homeRowMusicNote =>
      'ردیف‌های موسیقی کاورهای مربعی خود را حفظ می‌کنند و جزئیات نمایش نمی‌دهند؛ بنابراین گزینه‌های «کاروسل»، «نوع تصویر» و «جزئیات» در اینجا ارائه نمی‌شوند.';

  @override
  String get homeRowMyMediaNote =>
      '«رسانه‌های من» کاشی‌های کتابخانه خود را حفظ می‌کند و جزئیات نمایش نمی‌دهد؛ بنابراین گزینه‌های «کاروسل»، «نوع تصویر» و «جزئیات» در اینجا ارائه نمی‌شوند.';

  @override
  String get homeRowMergedNextUpNote =>
      'با «ادامه تماشا» ادغام شده است و ظاهر این ردیف از آن پیروی می‌کند.';

  @override
  String get sortOrder => 'ترتیب مرتب‌سازی';

  @override
  String get ascending => 'صعودی';

  @override
  String get descending => 'نزولی';

  @override
  String get displayFavoritesRows => 'نمایش ردیف های مورد علاقه';

  @override
  String get displayFavoritesRowsSubtitle =>
      'نمایش فیلم‌ها، سریال‌ها و سایر ردیف‌های دلخواه در بخش‌های اصلی.';

  @override
  String get favoritesRowSorting => 'مرتب سازی ردیف های مورد علاقه';

  @override
  String get favoritesRowSortingDescription =>
      'ردیف های مورد علاقه را بر اساس تاریخ اضافه شدن، تاریخ انتشار، بر اساس حروف الفبا و موارد دیگر مرتب کنید.';

  @override
  String get favoritesRowSortOrderDescription =>
      'مرتب‌سازی ردیف‌های علاقه‌مندی‌ها به‌صورت صعودی یا نزولی.';

  @override
  String get displayCollectionsRows => 'نمایش ردیف های مجموعه ها';

  @override
  String get displayCollectionsRowsSubtitle =>
      'نمایش ردیف‌های مجموعه‌ها در بخش‌های اصلی.';

  @override
  String get collectionsRowSorting => 'مرتب سازی ردیف مجموعه ها';

  @override
  String get collectionsRowSortingDescription =>
      'ردیف‌های مجموعه‌ها را بر اساس تاریخ اضافه شدن، تاریخ انتشار، بر اساس حروف الفبا و موارد دیگر مرتب کنید.';

  @override
  String get collectionsRowSortOrderDescription =>
      'مرتب‌سازی ردیف‌های مجموعه‌ها به‌صورت صعودی یا نزولی.';

  @override
  String get collectionsRowShowEpisodes => 'نمایش قسمت‌های جداگانه';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'باز کردن سریال‌ها برای نمایش جداگانه هر قسمت.';

  @override
  String get displayGenresRows => 'نمایش ژانرهای ردیف';

  @override
  String get displayGenresRowsSubtitle =>
      'نمایش ردیف‌های ژانرها در بخش‌های اصلی.';

  @override
  String get genresRowSorting => 'ژانرها مرتب سازی ردیف';

  @override
  String get genresRowSortingDescription =>
      'ردیف‌های ژانرها را بر اساس تاریخ اضافه شدن، تاریخ انتشار، بر اساس حروف الفبا و موارد دیگر مرتب کنید.';

  @override
  String get genresRowSortOrderDescription =>
      'مرتب‌سازی ردیف‌های ژانرها به‌صورت صعودی یا نزولی.';

  @override
  String get genresRowItems => 'ژانر موارد ردیف';

  @override
  String get genresRowItemsDescription =>
      'نمایش فیلم، سریال یا هر دو در ردیف‌های ژانر.';

  @override
  String get displayStudiosRows => 'نمایش ردیف استودیو';

  @override
  String get displayStudiosRowsSubtitle =>
      'نمایش ردیف استودیو در بخش‌های خانه.';

  @override
  String get sinceYouWatched => 'چون تماشا کردید';

  @override
  String get sinceYouWatchedRowTitle => 'بر اساس تماشای شما';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'چون «$title» را تماشا کردید';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'ردیف «چون تماشا کردید» $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'نمایش ردیف‌های «چون تماشا کردید»';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'نمایش و سفارشی‌سازی ردیف‌های «چون تماشا کردید» در بخش‌های خانه.';

  @override
  String get sinceYouWatchedSource => 'منبع پیشنهادها';

  @override
  String get sinceYouWatchedSourceDescription =>
      'منبع پیشنهاد را انتخاب کنید (الگوریتم محلی سفارشی «پیشنهادهای Moonfin»، «پیشنهادهای سرور» از سرور رسانه شما یا معیارهای شباهت TMDb. توجه: پیشنهادهای آنلاین به یکپارچه‌سازی Seerr نیاز دارند).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'پیشنهادهای سرور';

  @override
  String get sinceYouWatchedSourceOnline => 'شباهت TMDb';

  @override
  String get sinceYouWatchedSourceType => 'نوع منبع';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'نوع موارد پیشنهادی را انتخاب کنید';

  @override
  String get sinceYouWatchedSourceItem => 'مورد منبع';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'انتخاب کنید پیشنهادها بر اساس کدام مورد منبع ارائه شوند';

  @override
  String get sinceYouWatchedRecentlyWatched => 'تماشاشده‌های اخیر';

  @override
  String get sinceYouWatchedNumRows => 'تعداد ردیف‌ها برای افزودن';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'تعداد ردیف‌های «چون تماشا کردید» را برای نمایش انتخاب کنید (1 تا 5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'شامل موارد قبلاً تماشاشده';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'شامل موارد تماشاشده در پیشنهادها';

  @override
  String get studiosRowSorting => 'مرتب‌سازی ردیف استودیوها';

  @override
  String get studiosRowSortingDescription =>
      'ردیف استودیو بر اساس نام، موارد اخیراً اضافه‌شده و غیره.';

  @override
  String get studiosRowSortOrderDescription =>
      'ترتیب مرتب‌سازی صعودی یا نزولی را انتخاب کنید.';

  @override
  String get selectStudiosToInclude => 'انتخاب استودیوها برای نمایش';

  @override
  String get selectStudiosToIncludeDescription =>
      'انتخاب کنید کدام استودیوها در ردیف خانه نمایش داده شوند.';

  @override
  String get selectAllStudios => 'همه را انتخاب کنید';

  @override
  String get deselectAllStudios => 'لغو انتخاب همه';

  @override
  String get tvStudiosFilter => 'استودیوهای تلویزیونی';

  @override
  String get movieStudiosFilter => 'استودیوهای فیلم';

  @override
  String get selectedStudiosFilter => 'استودیوهای انتخاب‌شده';

  @override
  String get unselectedStudiosFilter => 'استودیوهای انتخاب‌نشده';

  @override
  String get filtersHeader => 'فیلترها';

  @override
  String get showHeader => 'نمایش';

  @override
  String get displayPlaylistsRows => 'نمایش ردیف‌های لیست پخش';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'نمایش ردیف‌های لیست پخش در بخش‌های صفحه اصلی.';

  @override
  String get playlistsRowSorting => 'مرتب‌سازی ردیف لیست پخش';

  @override
  String get playlistsRowSortingDescription =>
      'ردیف‌های لیست پخش را بر اساس تاریخ افزودن، تاریخ انتشار، ترتیب الفبا و موارد دیگر مرتب کنید.';

  @override
  String get playlistsRowSortOrderDescription =>
      'مرتب‌سازی ردیف‌های فهرست پخش به‌صورت صعودی یا نزولی.';

  @override
  String get playlistsRowShowEpisodes => 'نمایش قسمت‌های جداگانه';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'باز کردن سریال‌ها برای نمایش جداگانه هر قسمت.';

  @override
  String get displayAudioRows => 'نمایش ردیف‌های صوتی';

  @override
  String get displayAudioRowsSubtitle =>
      'نمایش ردیف‌های صوتی در بخش‌های صفحه اصلی.';

  @override
  String get audioRowsSorting => 'مرتب‌سازی ردیف‌های صوتی';

  @override
  String get audioRowsSortingDescription =>
      'ردیف‌های صوتی را بر اساس تاریخ افزودن، تاریخ انتشار، ترتیب الفبا و موارد دیگر مرتب کنید.';

  @override
  String get audioRowsSortOrderDescription =>
      'مرتب‌سازی ردیف‌های صدا به‌صورت صعودی یا نزولی.';

  @override
  String get sorting => 'مرتب‌سازی';

  @override
  String get imdbRowsSorting => 'مرتب‌سازی ردیف‌های IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'مرتب‌سازی ردیف‌های IMDb بر اساس نام، تاریخ انتشار، امتیاز و موارد دیگر.';

  @override
  String get imdbRowsSortOrderDescription =>
      'مرتب‌سازی ردیف‌های IMDb به ترتیب صعودی یا نزولی.';

  @override
  String get tmdbRowsSorting => 'مرتب‌سازی ردیف‌های TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'ردیف‌های TMDB را بر اساس نام، تاریخ انتشار، امتیاز و موارد دیگر مرتب کنید.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'ردیف‌های TMDB را به‌صورت صعودی یا نزولی مرتب کنید.';

  @override
  String get seerrRowsSorting => 'مرتب‌سازی ردیف‌های Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'مرتب‌سازی ردیف‌های Seerr بر اساس نام، تاریخ انتشار، امتیاز و موارد دیگر.';

  @override
  String get seerrRowsSortOrderDescription =>
      'مرتب‌سازی ردیف‌های Seerr به ترتیب صعودی یا نزولی.';

  @override
  String get externalRowSortDefault => 'پیش‌فرض (ترتیب فهرست)';

  @override
  String get externalRowSortName => 'نام';

  @override
  String get externalRowSortReleaseDate => 'تاریخ انتشار';

  @override
  String get externalRowSortRating => 'امتیاز';

  @override
  String get externalRowSortPopularity => 'محبوبیت';

  @override
  String get externalRowSortShuffle => 'پخش تصادفی';

  @override
  String get audioPlaylists => 'لیست‌های پخش صوتی';

  @override
  String get appearance => 'ظاهر';

  @override
  String get layout => 'چیدمان';

  @override
  String get theme => 'تم';

  @override
  String get keyboard => 'صفحه‌کلید';

  @override
  String get navButtons => 'دکمه‌ها';

  @override
  String get rendering => 'رندرینگ';

  @override
  String get mpvConfiguration => 'پیکربندی MPV';

  @override
  String get cardSize => 'اندازه کارت';

  @override
  String get externalPlayerApp => 'برنامه پخش خارجی';

  @override
  String get externalPlayerAppDescription =>
      'پخش‌کننده خارجی را تنظیم کنید تا گزینه پخش با فشار طولانی فعال شود';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'نمایش انتخابگر برنامه هنگام شروع پخش.';

  @override
  String get loadingInstalledPlayers =>
      'در حال بارگیری پخش کننده های نصب شده...';

  @override
  String get connection => 'اتصال';

  @override
  String get locallyDecodedCodecs => 'کدک‌های رمزگشایی‌شده در دستگاه';

  @override
  String get transcodeTargetCodecs => 'کدک‌های مقصد بازرمزگذاری';

  @override
  String get passthrough => 'عبور';

  @override
  String get supportedOnThisDevice => 'در این دستگاه پشتیبانی می شود';

  @override
  String get notSupportedOnThisDevice => 'در این دستگاه پشتیبانی نمی شود';

  @override
  String get mediaPlayerBehavior => 'رفتار پخش کننده رسانه';

  @override
  String get playbackEnhancements => 'بهبودهای پخش';

  @override
  String get alwaysOn => 'همیشه روشن.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Skip Outro را با Next Up Display جایگزین کنید';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'به جای دکمه Skip Outro، روکش Next Up را نشان دهید.';

  @override
  String get playerRouting => 'مسیریابی بازیکن';

  @override
  String get preferSoftwareDecoders => 'رمزگشاهای نرم افزاری را ترجیح دهید';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'قبل از رمزگشاهای سخت افزاری از FFmpeg (صوتی) و libgav1 (AV1) استفاده کنید. در صورت خرابی گذر صوتی HDMI غیرفعال شود.';

  @override
  String get hevcSoftwareDirectPlay => 'پخش مستقیم HEVC (رمزگشایی نرم‌افزاری)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'محتوای HEVC تا 1080p را به‌جای درخواست بازرمزگذاری از سرور، از فایل اصلی پخش کنید. این Apple TV آن را به‌صورت نرم‌افزاری رمزگشایی می‌کند؛ بنابراین فایل‌های سنگین 10 بیتی یا با نرخ بیت بالا ممکن است دچار مکث و افت فریم شوند.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'پخش مستقیم 4K AV1 (رمزگشایی نرم‌افزاری)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'محتوای AV1 بالاتر از 1080p (شامل HDR10) را به‌جای درخواست بازرمزگذاری از سرور، از فایل اصلی پخش کنید. این دستگاه AV1 را به‌صورت نرم‌افزاری رمزگشایی می‌کند؛ بنابراین فایل‌های سنگین 4K یا با نرخ بیت بالا ممکن است دچار مکث و افت فریم شوند.';

  @override
  String get cadenceSlowdown => 'پخش روان 24 فریم بر ثانیه در تلویزیون 60 هرتز';

  @override
  String get cadenceSlowdownSubtitle =>
      'وقتی تطبیق نرخ فریم خاموش است، ویدیوی 24 فریم بر ثانیه را 0.1 درصد کندتر پخش می‌کند تا بدون افت فریم با تلویزیون هماهنگ شود. هنگام عبور مستقیم صدا به رسیور استفاده نمی‌شود.';

  @override
  String get upscaleLowResolutionVideo => 'ارتقای وضوح ویدیوهای زیر 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'ویدیوهای SD و 720p را متناسب با صفحه‌نمایش شما واضح‌تر می‌کند. به iOS، tvOS یا macOS 26 نیاز دارد و مصرف انرژی بیشتری دارد. HDR و Dolby Vision مثل همیشه پخش می‌شوند.';

  @override
  String get upscaleFullHdVideo => 'ارتقای وضوح ویدیوهای 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'ویدیوهای 1080p را در صفحه‌نمایش‌هایی با وضوح بالاتر از 1080p، مانند تلویزیون 4K، واضح‌تر می‌کند. به iOS، tvOS یا macOS 26 نیاز دارد و مصرف انرژی بیشتری دارد. در Apple TV، صدای Dolby Atmos در قالب Dolby Digital Plus به‌صورت صدای فراگیر معمولی پخش می‌شود.';

  @override
  String get upscaleAnimationLineArt => 'ارتقای وضوح انیمه (مخصوص طرح‌های خطی)';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'از مقیاس‌گذار مخصوص انیمیشن‌های ترسیمی برای آثار انیمیشنی و همه موارد دارای ژانر انیمه تا وضوح 1080p استفاده می‌کند. به iOS، tvOS یا macOS 26 نیاز دارد و مصرف انرژی بیشتری دارد.';

  @override
  String get hdrToneMapping => 'نگاشت تن HDR';

  @override
  String get hdrToneMappingDescription =>
      'این گزینه را روی حداکثر روشنایی صفحه‌نمایش خود تنظیم کنید تا عناوین HDR10 که با روشنایی بالاتری تولید شده‌اند، به‌جای صفحه‌نمایش، در Moonfin روی آن نگاشت تن شوند. به tvOS یا macOS 26 نیاز دارد. Dolby Vision و HDR10+ مثل همیشه پخش می‌شوند. در Apple TV، صدای Dolby Atmos در قالب Dolby Digital Plus به‌صورت صدای فراگیر معمولی پخش می‌شود.';

  @override
  String get binauralHeadphones => 'صدای سه‌بعدی دوگوشی برای هدفون';

  @override
  String get binauralHeadphonesSubtitle =>
      'صدای 5.1 و 7.1 را به‌صورت استریوی سه‌بعدی پخش می‌کند تا صدای فراگیر از اطراف شما شنیده شود. تنها هنگام اتصال هدفون فعال می‌شود.';

  @override
  String get atmosSpeakerLayout => 'چیدمان بلندگوهای Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'صدای Dolby Atmos را در ویدیوهایی که Apple TV خودش رمزگشایی می‌کند (مانند AV1) حفظ می‌کند. چیدمان بلندگوهای رسیور یا ساندبار خود را انتخاب کنید یا اگر از Atmos پشتیبانی نمی‌کند، آن را خاموش بگذارید.';

  @override
  String get loudnessTarget => 'سطح بلندی صدای هدف';

  @override
  String get loudnessTargetDescription =>
      'صدای فیلم‌ها و سریال‌های کم‌صدا را تا یک سطح یکنواخت افزایش می‌دهد و هیچ‌گاه صدایی را کم نمی‌کند. در زمان فعال بودن این گزینه، Atmos به‌صورت صدای فراگیر معمولی پخش می‌شود و عبور مستقیم غیرفعال است.';

  @override
  String get loudnessTargetStandard => 'استاندارد (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'بلند (-16 LUFS)';

  @override
  String get bufferAhead => 'بافر پیش‌رو';

  @override
  String get bufferAheadDescription =>
      'تعیین می‌کند ویدیو هنگام پخش تا چه مقدار جلوتر بارگذاری شود. مقدار بیشتر در اتصال‌های ضعیف کمک می‌کند، اما فضای ذخیره‌سازی بیشتری مصرف می‌کند. تلویزیون زنده و ویدیوهای بازرمزگذاری‌شده تحت تأثیر قرار نمی‌گیرند.';

  @override
  String get bufferAheadWholeVideo => 'کل ویدیو';

  @override
  String get cadenceTipTitle => 'فعال‌سازی تطبیق نرخ فریم';

  @override
  String get cadenceTipMessage =>
      'این ویدیو با نرخ نوسازی فعلی تلویزیون شما روان پخش نمی‌شود. در Apple TV خود، به مسیر تنظیمات > ویدیو و صدا > تطبیق محتوا بروید و تطبیق نرخ فریم را فعال کنید.';

  @override
  String get cadenceTipSlowdownHint =>
      'یا گزینه «پخش روان 24 فریم بر ثانیه در تلویزیون 60 هرتز» را در Moonfin، از مسیر پخش > کیفیت و رمزگشایی فعال کنید.';

  @override
  String get useExternalPlayer => 'از پخش کننده خارجی استفاده کنید';

  @override
  String get useExternalPlayerSubtitle =>
      'پخش ویدیو را در برنامه خارجی انتخابی خود در Android TV باز کنید.';

  @override
  String get externalPlayerLiveTvOnly => 'فقط تلویزیون زنده';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'از پخش‌کننده خارجی فقط برای تلویزیون زنده استفاده کنید و سایر موارد را در پخش‌کننده داخلی پخش کنید.';

  @override
  String get automaticQueuing => 'صف بندی خودکار';

  @override
  String get preferSdhSubtitles => 'زیرنویس SDH را ترجیح دهید';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'هنگام انتخاب خودکار، آهنگ‌های زیرنویس SDH/CC را اولویت‌بندی کنید.';

  @override
  String get preferTextSubtitles => 'اولویت با زیرنویس متنی';

  @override
  String get preferTextSubtitlesSubtitle =>
      'اولویت دادن به زیرنویس‌های متنی (SRT، VTT) نسبت به قالب‌های تصویری (PGS، VobSub).';

  @override
  String get preferExternalSubtitles => 'اولویت با زیرنویس خارجی';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'اولویت دادن به فایل‌های زیرنویس خارجی نسبت به مسیرهای جاسازی‌شده.';

  @override
  String get rewindSubtitles => 'زیرنویس هنگام عقب بردن کوتاه';

  @override
  String get rewindSubtitlesDescription =>
      'وقتی زیرنویس خاموش است، با عقب بردن به اندازه 30 ثانیه یا کمتر، زیرنویس نمایش داده می‌شود تا پخش به همان لحظه برسد.';

  @override
  String get quickSubtitleToggle => 'تغییر وضعیت سریع زیرنویس';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'وقتی دکمه‌های پخش پنهان هستند جهت بالا را فشار دهید یا دکمه CC کنترل از راه دور را کوتاه فشار دهید تا زیرنویس روشن یا خاموش شود. برای انتخاب مسیر، CC را فشار دهید و نگه دارید.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'برای روشن یا خاموش کردن زیرنویس، روی دکمه زیرنویس ضربه بزنید. برای انتخاب مسیر، آن را فشار دهید و نگه دارید.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'برای روشن یا خاموش کردن زیرنویس، کلید C را فشار دهید یا روی دکمه زیرنویس کلیک کنید. برای انتخاب مسیر، روی دکمه فشار دهید و نگه دارید.';

  @override
  String get quickSubtitleToggleToast => 'اعلان تغییر وضعیت زیرنویس';

  @override
  String get quickSubtitleToggleToastDescription =>
      'نمایش یک اعلان کوتاه هنگام روشن یا خاموش کردن سریع زیرنویس.';

  @override
  String get playerSubtitlesOff => 'زیرنویس: خاموش';

  @override
  String playerSubtitlesOn(String track) {
    return 'زیرنویس: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'زیرنویسی موجود نیست';

  @override
  String get webDiagnostics => 'تشخیص وب';

  @override
  String get webDiagnosticsTitle => 'Moonfin عیب‌یابی وب';

  @override
  String get webDiagnosticsIntro =>
      'از این صفحه برای تشخیص مشکلات اتصال مرورگر (CORS، محتوای مختلط و تنظیمات کشف) استفاده کنید.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'خطای محتوای مختلط شناسایی شد';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'تشخیص CORS/شکست قبل از پرواز';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin یک صفحه HTTPS را شناسایی کرد که سعی در فراخوانی URL سرور HTTP داشت. مرورگرها این درخواست را قبل از رسیدن به سرور شما مسدود می کنند.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin یک شکست درخواست در سطح مرورگر را شناسایی کرد که معمولاً به دلیل فقدان CORS یا سرصفحه‌های پیش از پرواز در سرور رسانه ایجاد می‌شود.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL هدف: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'جزئیات: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'زمینه زمان اجرا فعلی';

  @override
  String get webDiagnosticsOrigin => 'مبدا';

  @override
  String get webDiagnosticsScheme => 'طرح';

  @override
  String get webDiagnosticsPluginMode => 'حالت پلاگین';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC اسکن';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL سرور اجباری';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL سرور پیش فرض';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL پروکسی کشف';

  @override
  String get notConfigured => 'پیکربندی نشده است';

  @override
  String get webDiagnosticsMixedContent => 'محتوای ترکیبی';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'این صفحه از طریق HTTPS بارگیری می شود، اما یک یا چند URL پیکربندی شده HTTP هستند. مرورگرها صفحات HTTPS را از تماس با APIهای HTTP مسدود می کنند.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'رفع: سرور رسانه یا نقطه پایانی پراکسی خود را از طریق HTTPS ارائه دهید، یا Moonfin را از طریق HTTP فقط در شبکه‌های محلی مورد اعتماد بارگیری کنید.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'هیچ پیکربندی محتوای مختلط آشکاری از تنظیمات زمان اجرا فعلی شناسایی نشده است.';

  @override
  String get webDiagnosticsCorsChecklist => 'چک لیست CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• اجازه دادن به مبدأ مرورگر در Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• شامل مجوز، X-Emby-Authorization، و X-Emby-Token در Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Content-Range و Accept-Range را برای پخش جریانی و رفتار جستجو در معرض نمایش قرار دهید.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• بازگشت 204 به OPTIONS درخواست های قبل از پرواز.';

  @override
  String get webDiagnosticsHeaderSnippetTitle => 'نمونه سرصفحه (به سبک nginx)';

  @override
  String get note => 'توجه داشته باشید';

  @override
  String get webDiagnosticsNonWebNote =>
      'این مسیر تشخیصی برای ساخت وب در نظر گرفته شده است. اگر این مورد را در پلتفرم دیگری مشاهده می‌کنید، این بررسی‌ها ممکن است اعمال نشوند.';

  @override
  String get backToServerSelect => 'بازگشت به انتخاب سرور';

  @override
  String get signOutAllUsers => 'خروج از سیستم همه کاربران';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'اجازه میکروفون برای همیشه رد شده است. آن را در تنظیمات سیستم فعال کنید.';

  @override
  String get voiceSearchPermissionRequired =>
      'اجازه میکروفون برای جستجوی صوتی مورد نیاز است.';

  @override
  String get voiceSearchNoMatch => 'متوجه نشدم دوباره امتحان کنید.';

  @override
  String get voiceSearchNoSpeechDetected => 'گفتاری شناسایی نشد.';

  @override
  String get voiceSearchMicrophoneError => 'خطای میکروفون';

  @override
  String get voiceSearchNeedsInternet => 'جستجوی صوتی به اینترنت نیاز دارد.';

  @override
  String get voiceSearchServiceBusy =>
      'سرویس صوتی مشغول است. دوباره امتحان کنید.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'اجازه میکروفون برای همیشه رد شده است.';

  @override
  String get microphonePermissionDenied => 'اجازه میکروفون رد شده است.';

  @override
  String get speechRecognitionUnavailable =>
      'تشخیص گفتار در این دستگاه در دسترس نیست.';

  @override
  String get openIosRoutePicker => 'انتخابگر مسیر iOS را باز کنید';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay انتخابگر مسیر در این دستگاه در دسترس نیست.';

  @override
  String get videos => 'ویدیوها';

  @override
  String get programs => 'برنامه ها';

  @override
  String get songs => 'آهنگ ها';

  @override
  String get photoAlbums => 'آلبوم های عکس';

  @override
  String get photos => 'عکس ها';

  @override
  String get people => 'مردم';

  @override
  String get recentlyReleasedEpisodes => 'قسمت های اخیرا منتشر شده';

  @override
  String get watchAgain => 'دوباره تماشا کن';

  @override
  String get guestAppearances => 'حضور مهمان';

  @override
  String get appearancesSeerr => 'ظاهر (Seerr)';

  @override
  String get crewContributionsSeerr => 'مشارکت‌های عوامل (Seerr)';

  @override
  String get personWebsite => 'وب‌سایت رسمی';

  @override
  String get watchWithGroup => 'با گروه تماشا کنید';

  @override
  String get watchPartyGroupSubtitles => 'زیرنویس برای همه';

  @override
  String get watchPartyOwnSubtitles => 'انتخاب هر نفر';

  @override
  String get watchPartyLobby => 'در لابی';

  @override
  String get watchPartyUpNextLabel => 'پخش بعدی';

  @override
  String get watchPartyRoomSettings => 'تنظیمات اتاق';

  @override
  String get watchPartyCodeOrLink => 'کد اتاق یا لینک دعوت';

  @override
  String get watchPartyCopyInvite => 'کپی لینک دعوت';

  @override
  String get watchPartyInviteCopied => 'لینک دعوت کپی شد';

  @override
  String get watchPartyLetEveryoneVote => 'همه می‌توانند به فیلم‌ها رأی دهند';

  @override
  String get watchPartyVoteHelp =>
      'فیلم‌هایی برای رأی‌گیری همه اضافه کنید و سپس فیلم دلخواه خود را پخش کنید. انتخاب قسمت‌های سریال همچنان با شماست.';

  @override
  String get watchPartyGuestVoteHelp =>
      'به آنچه می‌خواهید تماشا کنید رأی دهید. میزبان یکی را پخش می‌کند.';

  @override
  String get watchPartySearchMovies => 'جستجوی فیلم‌ها';

  @override
  String get watchPartyNoSuggestions => 'هنوز فیلمی برای رأی‌گیری وجود ندارد.';

  @override
  String get watchPartySuggested => 'به رأی‌گیری تماشای گروهی اضافه شد';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رأی',
      one: '$count رأی',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'تماشای گروهی';

  @override
  String get watchPartyUnavailable =>
      'این سرور از تماشای گروهی پشتیبانی نمی‌کند.';

  @override
  String get watchPartyRoomCode => 'کد اتاق';

  @override
  String get watchPartyStart => 'شروع تماشای گروهی';

  @override
  String get watchPartyPickTitle =>
      'یک عنوان را باز کنید و «تماشا با گروه» را انتخاب کنید تا مشخص شود همه چه چیزی تماشا کنند.';

  @override
  String get watchPartyWaitingForHost => 'در انتظار انتخاب عنوان توسط میزبان.';

  @override
  String get watchPartyShareCode =>
      'دیگران با این کد از صفحه تماشای گروهی خود می‌پیوندند.';

  @override
  String get watchPartyReconnecting => 'در حال اتصال مجدد...';

  @override
  String get watchPartyOffline => 'آفلاین';

  @override
  String get watchPartyStartForEveryone => 'شروع برای همه';

  @override
  String watchPartyResumeAt(String time) {
    return 'ادامه از $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'شروع از ابتدا';

  @override
  String watchPartyResumeWhere(String name) {
    return 'ادامه از جایی که $name متوقف شد؛ عقب‌ترین نقطه‌ای که اعضای حاضر به آن رسیده‌اند.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'عقب‌ترین نقطه‌ای که یکی از حاضران به آن رسیده است.';

  @override
  String get watchPartyResumeYours =>
      'جایی که تماشا را رها کردید. همه از همان‌جا شروع می‌کنند.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نفر هنوز آن را شروع نکرده‌اند.',
      one: '1 نفر هنوز آن را شروع نکرده است.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'بازگشت به لابی';

  @override
  String get watchPartyGuestsCanPause => 'مهمان‌ها می‌توانند پخش و مکث کنند';

  @override
  String get watchPartyEnd => 'پایان برای همه';

  @override
  String get watchPartyEnded => 'تماشای گروهی به پایان رسید.';

  @override
  String get watchPartyStaged => 'برای تماشای گروهی انتخاب شد';

  @override
  String watchPartyUpNext(String title) {
    return 'پخش بعدی: $title';
  }

  @override
  String get watchParties => 'SyncPlay فعال شد';

  @override
  String get watchPartyStartWith => 'شروع تماشای گروهی با';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'گفتگو، واکنش‌ها و رأی‌گیری. روی Moonbase اجرا می‌شود.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'مختص خود Jellyfin. دوستان شما در سایر برنامه‌های Jellyfin هم می‌توانند بپیوندند.';

  @override
  String get watchPartyServiceNote =>
      'می‌توانید به اتاق‌های هر دو نوع بپیوندید. این گزینه فقط نوع اتاقی را که خودتان ایجاد می‌کنید تعیین می‌کند.';

  @override
  String get watchPartyDuringParty => 'در طول مهمانی';

  @override
  String get watchPartyChatOverlay => 'نمایش گفتگو روی ویدیو';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'پیام‌های جدید برای چند ثانیه نمایش داده می‌شوند';

  @override
  String get watchPartyAlerts => 'اعلان‌های مهمانی';

  @override
  String get watchPartyAlertsSubtitle =>
      'وقتی کسی در این سرور مهمانی شروع می‌کند، به من اطلاع دهید';

  @override
  String get watchPartyJoinWithCode => 'پیوستن با کد';

  @override
  String get watchPartyOnThisServer => 'در این سرور';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count اتاق در این سرور';
  }

  @override
  String get watchPartyRoomsHint =>
      'برای پیوستن باید به این محتوا دسترسی داشته باشید. با خروج آخرین نفر، اتاق بسته می‌شود.';

  @override
  String get watchPartyRoomsEmpty =>
      'مهمانی‌هایی که می‌توانید تماشا کنید اینجا نمایش داده می‌شوند. از کسی کد دارید؟ گزینه «پیوستن با کد» را انتخاب کنید.';

  @override
  String get watchPartyPasteHint =>
      'جای‌گذاری لینک دعوت در اینجا هم کار می‌کند. در گوشی، این لینک مستقیماً Moonfin را داخل مهمانی باز می‌کند.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نفر در حال تماشا',
      one: '$count نفر در حال تماشا',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'مهمانی $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'کنترل همگانی';

  @override
  String get watchPartyVotingNow => 'در حال رأی‌گیری برای انتخاب محتوا';

  @override
  String get watchPartyNeedsMoonbase =>
      'تماشای گروهی در این سرور به Moonbase نیاز دارد';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'از مدیر سرور بخواهید افزونه Moonbase را نصب کند. SyncPlay در Jellyfin بدون آن هم کار می‌کند.';

  @override
  String get watchPartyWrongPin => 'این PIN نادرست است. دوباره تلاش کنید.';

  @override
  String get watchPartyTooManyTries =>
      'تعداد تلاش‌ها بیش از حد مجاز است. یک دقیقه صبر کنید.';

  @override
  String get watchPartyFull => 'ظرفیت این تماشای گروهی تکمیل است.';

  @override
  String get watchPartyNoSuchCode => 'اتاقی با این کد وجود ندارد.';

  @override
  String get watchPartyNoAccess => 'به محتوای در حال پخش آن‌ها دسترسی ندارید.';

  @override
  String get watchPartyRemoved => 'میزبان شما را از تماشای گروهی حذف کرد.';

  @override
  String get watchPartyYours => 'تماشای گروهی شما';

  @override
  String get watchPartyInviteHint =>
      'آن را در هر گفتگویی جای‌گذاری کنید. این لینک صفحه‌ای را در همین سرور با دکمه «باز کردن در Moonfin» باز می‌کند.';

  @override
  String get watchPartySendInvite => 'ارسال دعوت‌نامه';

  @override
  String get watchPartyScanInvite =>
      'با گوشی خود اسکن کنید تا لینک دعوت را دریافت و از همان‌جا ارسال کنید. یا فقط کد را به اشتراک بگذارید.';

  @override
  String get watchPartyStartsTogether =>
      'پخش حداکثر 10 ثانیه منتظر پخش‌کننده همه می‌ماند و سپس با شمارش معکوس 3، 2، 1 آغاز می‌شود.';

  @override
  String get watchPartyStatusInSync => 'همگام';

  @override
  String get watchPartyStatusCatchingUp => 'در حال همگام شدن';

  @override
  String get watchPartyStatusBuffering => 'در حال بافر';

  @override
  String get watchPartyStatusNotWatching => 'در حال تماشا نیست';

  @override
  String get watchPartyStatusReady => 'آماده';

  @override
  String get watchPartyStatusJoining => 'در حال پیوستن';

  @override
  String get watchPartyHost => 'میزبان';

  @override
  String watchPartyWaitingFor(String name) {
    return 'در انتظار پخش‌کننده $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'در انتظار $count پخش‌کننده',
      one: 'در انتظار $count پخش‌کننده',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'در هر صورت تا $seconds ثانیه دیگر شروع می‌شود';
  }

  @override
  String get watchPartyStartingTogether => 'شروع هم‌زمان';

  @override
  String watchPartyToastPaused(String name) {
    return '$name پخش را متوقف کرد';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name پخش را ادامه داد';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name به زمان $time رفت';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name پیوست';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name گروه را ترک کرد';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name پخش را به $title تغییر داد';
  }

  @override
  String get watchPartyToastYouAreHost => 'اکنون شما میزبان هستید';

  @override
  String watchPartyToastNewHost(String name) {
    return 'اکنون $name میزبان است';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'اکنون همه می‌توانند پخش را کنترل کنند';

  @override
  String get watchPartyToastHostControls =>
      'اکنون فقط میزبان پخش را کنترل می‌کند';

  @override
  String get watchPartyOnlyHostControls =>
      'فقط میزبان می‌تواند پخش را کنترل کند.';

  @override
  String get watchPartyToastReconnecting =>
      'در حال اتصال مجدد به تماشای گروهی...';

  @override
  String get watchPartyToastReconnected => 'دوباره به مهمانی تماشا پیوستید';

  @override
  String watchPartyToastEnded(String name) {
    return '$name مهمانی را به پایان رساند';
  }

  @override
  String get watchPartyChat => 'گفتگو';

  @override
  String get watchPartySendToParty => 'ارسال به تماشای گروهی';

  @override
  String get watchPartyBackToClose => 'بازگشت برای بستن';

  @override
  String get watchPartyType => 'تایپ کنید';

  @override
  String get watchPartyReplyHaha => 'هاها';

  @override
  String get watchPartyReplyNoWay => 'امکان ندارد';

  @override
  String get watchPartyReplyPausePlease => 'لطفاً متوقف کنید';

  @override
  String get watchPartyReplyBrb => 'الان برمی‌گردم';

  @override
  String get watchPartyReplyAgain => 'دوباره!';

  @override
  String get watchPartyReactionLove => 'عشق';

  @override
  String get watchPartyReactionHaha => 'هاها';

  @override
  String get watchPartyReactionWow => 'واو';

  @override
  String get watchPartyReactionSad => 'غمگین';

  @override
  String get watchPartyReactionFire => 'آتش';

  @override
  String get watchPartyReactionPopcorn => 'پاپ‌کورن';

  @override
  String get watchPartyMakeHost => 'تعیین به‌عنوان میزبان';

  @override
  String get watchPartyEveryoneControls => 'همه می‌توانند پخش را کنترل کنند';

  @override
  String get watchPartyEveryoneControlsHint =>
      'همه می‌توانند پخش، مکث و رد کردن را کنترل کنند';

  @override
  String get watchPartyRoomPin => 'کد PIN اتاق';

  @override
  String get watchPartyRoomPinHint => 'درخواست PIN پیش از پیوستن هر فرد';

  @override
  String get watchPartyPinDigits => '4 تا 8 رقم';

  @override
  String get watchPartyLeave => 'ترک کردن';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'خروج · میزبان: $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name یک تماشای گروهی آغاز کرد';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count نفر در لابی',
      one: '$title · $count نفر در لابی',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'در ابتدای «مهمانی‌های تماشا» در خانه قرار دارد';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'این دعوت برای سروری است که هنوز اضافه نکرده‌اید ($address). برای پیوستن، آن را اضافه کنید و وارد شوید.';
  }

  @override
  String get disk => 'دیسک';

  @override
  String get openInBrowser => 'در مرورگر باز کنید';

  @override
  String get achievementBadges => 'نشان‌های دستاورد';

  @override
  String get achievementBadgesSubtitle =>
      'نشان‌ها، رتبه‌ها و مأموریت‌هایی که با تماشا کردن به دست می‌آورید';

  @override
  String get achievementsBadges => 'نشان‌ها';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked از $total نشان';
  }

  @override
  String get achievementsUnlockToasts => 'اعلان‌های باز شدن نشان';

  @override
  String get achievementsUnlockToastsSubtitle => 'نمایش اعلان هنگام کسب نشان';

  @override
  String get achievementsUnlockedNotification => 'دستاورد باز شد';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دستاورد باز شد',
      one: '$count دستاورد باز شد',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count بیشتر';
  }

  @override
  String get achievementsQuests => 'مأموریت‌ها';

  @override
  String achievementsQuestCount(int count) {
    return '$count مورد تکمیل‌شده';
  }

  @override
  String get achievementsLeaderboard => 'جدول رده‌بندی';

  @override
  String get achievementsLeaderboardSubtitle =>
      'جایگاه شما در مقایسه با سایر کاربران این سرور';

  @override
  String get achievementsRecap => 'مرور';

  @override
  String get achievementsRecapSubtitle => 'آنچه اخیراً تماشا کرده‌اید';

  @override
  String get achievementsLibraryCompletion => 'تکمیل کتابخانه';

  @override
  String achievementsLibraryCount(int count) {
    return '$count کتابخانه';
  }

  @override
  String achievementsScore(int score) {
    return '$score امتیاز';
  }

  @override
  String get achievementsScoreLabel => 'امتیاز';

  @override
  String get achievementsTopRank => 'به بالاترین رتبه رسیدید';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points امتیاز تا $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'تداوم $days روزه';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'بهترین: $days روز';
  }

  @override
  String get achievementsShowcase => 'ویترین';

  @override
  String get achievementsUnlocked => 'بازشده';

  @override
  String get achievementsLocked => 'قفل‌شده';

  @override
  String get achievementsNothingHere => 'هنوز چیزی اینجا نیست.';

  @override
  String get achievementsHiddenBadge => 'دستاورد پنهان';

  @override
  String achievementsUnlockedOn(String date) {
    return 'بازشده در $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points امتیاز';
  }

  @override
  String get achievementsDailyQuests => 'روزانه';

  @override
  String get achievementsWeeklyQuests => 'هفتگی';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'تعویض مأموریت‌های روزانه';

  @override
  String get achievementsRerollWeekly => 'تعویض مأموریت‌های هفتگی';

  @override
  String get achievementsRerollOffer => 'تعویض این مجموعه با مجموعه‌ای دیگر';

  @override
  String get achievementsRerollSpentDaily =>
      'امروز استفاده شده؛ نیمه‌شب به وقت UTC دوباره فعال می‌شود';

  @override
  String get achievementsRerollSpentWeekly =>
      'این هفته استفاده شده؛ دوشنبه به وقت UTC دوباره فعال می‌شود';

  @override
  String get achievementsRerollConfirm => 'این مأموریت‌ها تعویض شوند؟';

  @override
  String get achievementsRerollConfirmBody =>
      'روزانه یک بار و هفتگی یک بار امکان تعویض دارید؛ این کار آن را مصرف می‌کند.';

  @override
  String get achievementsRerollFailed => 'تعویض آن مأموریت‌ها ممکن نشد.';

  @override
  String get achievementsSuggested => 'موارد پیشنهادی برای تماشا';

  @override
  String get achievementsNoSuggestions => 'پیشنهادی برای این نشان وجود ندارد.';

  @override
  String get achievementsProgressLabel => 'پیشرفت';

  @override
  String get achievementsLoadout => 'تجهیزات';

  @override
  String get achievementsLoadoutSubtitle =>
      'امتیاز قابل استفاده و تقویت‌کننده‌های شما';

  @override
  String get achievementsAppearance => 'ظاهر';

  @override
  String get achievementsAppearanceSubtitle => 'آواتار و عنوان پروفایل شما';

  @override
  String get achievementsAvatars => 'آواتارها';

  @override
  String get achievementsTitles => 'عناوین';

  @override
  String get achievementsEquipped => 'در حال استفاده';

  @override
  String get achievementsOwned => 'در اختیار';

  @override
  String achievementsEarnedAt(int score) {
    return 'با رسیدن به امتیاز کل $score به دست می‌آید';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'این سرور آواتار یا عنوانی برای استفاده ندارد.';

  @override
  String get achievementsAppearanceFailed =>
      'تغییر ظاهر پروفایل امکان‌پذیر نبود.';

  @override
  String get achievementsPowerUps => 'تقویت‌کننده‌ها';

  @override
  String get achievementsStats => 'آمار';

  @override
  String get achievementsStatsSubtitle => 'رکوردهای شما و وضعیت سرور';

  @override
  String get achievementsStatsWatched => 'تماشا شده';

  @override
  String get achievementsStatsBests => 'بهترین رکوردها';

  @override
  String get achievementsStatsHabits => 'عادت‌ها';

  @override
  String get achievementsStatsVariety => 'تنوع';

  @override
  String get achievementsStatsServer => 'این سرور';

  @override
  String get achievementsStatsClock => 'زمان تماشا';

  @override
  String get achievementsStatItems => 'موارد تماشاشده';

  @override
  String get achievementsStatMovies => 'فیلم‌های تماشاشده';

  @override
  String get achievementsStatSeries => 'سریال‌های پایان‌یافته';

  @override
  String get achievementsStatHours => 'ساعت‌های تماشاشده';

  @override
  String get achievementsStatDays => 'روزهای تماشا';

  @override
  String get achievementsStatRewatches => 'دفعات تماشای دوباره';

  @override
  String get achievementsStatBestWatchStreak => 'بهترین تداوم تماشا';

  @override
  String get achievementsStatBestLoginStreak => 'بهترین تداوم ورود';

  @override
  String get achievementsStatMostEpisodes => 'بیشترین قسمت در یک روز';

  @override
  String get achievementsStatMostMovies => 'بیشترین فیلم در یک روز';

  @override
  String get achievementsStatLongestItem => 'طولانی‌ترین مورد';

  @override
  String get achievementsStatBestCombo => 'بهترین زنجیره';

  @override
  String get achievementsStatLateNight => 'نوبت‌های تماشای آخر شب';

  @override
  String get achievementsStatEarlyMorning => 'نوبت‌های تماشای صبح زود';

  @override
  String get achievementsStatWeekend => 'نشست‌های آخر هفته';

  @override
  String get achievementsStatDaysSignedIn => 'روزهای ورود';

  @override
  String get achievementsStatLibraries => 'کتابخانه‌های بازدیدشده';

  @override
  String get achievementsStatGenres => 'ژانرهای تماشاشده';

  @override
  String get achievementsStatDecades => 'دهه‌های تماشاشده';

  @override
  String get achievementsStatCountries => 'کشورهای تماشاشده';

  @override
  String get achievementsStatLanguages => 'زبان‌های تماشاشده';

  @override
  String get achievementsStatUsers => 'کاربران';

  @override
  String get achievementsStatBadgesUnlocked => 'نشان‌های بازشده';

  @override
  String get achievementsStatScoreEarned => 'امتیاز کسب‌شده';

  @override
  String get achievementsStatCommonBadge => 'رایج‌ترین نشان';

  @override
  String get achievementsActivity => 'فعالیت';

  @override
  String get achievementsActivitySubtitle => 'آنچه اخیراً در سرور باز شده است';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user نشان $badge را باز کرد';
  }

  @override
  String get achievementsShop => 'فروشگاه';

  @override
  String get achievementsShopSubtitle => 'خرید تقویت‌کننده‌های بیشتر با امتیاز';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'در حال حاضر موردی برای فروش موجود نیست.';

  @override
  String get achievementsBuyConfirm => 'این مورد خریداری شود؟';

  @override
  String get achievementsBuyConfirmBody =>
      'مستقیماً از بانک امتیاز شما کسر می‌شود.';

  @override
  String get achievementsBuyFailed => 'خرید این مورد انجام نشد.';

  @override
  String get achievementsScoreBank => 'موجودی امتیاز';

  @override
  String get achievementsBoost => 'تقویت XP';

  @override
  String get achievementsBoostBody =>
      'امتیاز را به مدت یک ساعت دوبرابر می‌کند. استفاده مجدد، این زمان را از نو آغاز می‌کند.';

  @override
  String get achievementsDoubleCredit => 'اعتبار دوبرابر';

  @override
  String get achievementsDoubleCreditBody =>
      'مورد بعدی که به پایان می‌رسانید، دو برابر برای نشان‌ها محاسبه می‌شود.';

  @override
  String get achievementsStreakFreeze => 'محافظ تداوم';

  @override
  String get achievementsStreakFreezeBody =>
      'یک روز ازدست‌رفته را پوشش می‌دهد. فقط یک عدد قابل ذخیره است.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عدد دارید',
      one: '1 عدد دارید',
      zero: 'ندارید',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'هم‌اکنون فعال';

  @override
  String get achievementsUsePowerUp => 'از این تقویت‌کننده استفاده می‌کنید؟';

  @override
  String get achievementsUsePowerUpBody => 'به‌محض تأیید مصرف می‌شود.';

  @override
  String get achievementsPowerUpFailed => 'استفاده از آن تقویت‌کننده ممکن نشد.';

  @override
  String get achievementsHours => 'ساعت‌ها';

  @override
  String get achievementsStreak => 'تداوم';

  @override
  String get achievementsPeriodWeek => 'هفته';

  @override
  String get achievementsPeriodMonth => 'ماه';

  @override
  String get achievementsPeriodYear => 'سال';

  @override
  String achievementsDaysWatched(int count) {
    return '$count روز تماشا';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count نشان کسب شد';
  }

  @override
  String get achievementsTopDirectors => 'کارگردانان برتر';

  @override
  String get achievementsTopActors => 'بازیگران برتر';

  @override
  String get achievementsLoadFailed => 'بارگذاری دستاوردهای شما ممکن نشد.';

  @override
  String get friends => 'دوستان';

  @override
  String get friendsSubtitle =>
      'مشاهده افراد آنلاین و گفتگو با کاربران این سرور';

  @override
  String get friendsShowButton => 'نمایش دکمه دوستان';

  @override
  String get friendsShowButtonSubtitle =>
      'دوستان و چت از افزونه Achievement Badges';

  @override
  String get friendsMessages => 'پیام‌ها';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پیام خوانده‌نشده',
      one: '1 پیام خوانده‌نشده',
      zero: 'بدون پیام خوانده‌نشده',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'درخواست‌های دوستی';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count درخواست در انتظار شما',
      one: '1 درخواست در انتظار شما',
      zero: 'درخواستی در انتظار نیست',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'افزودن دوستان';

  @override
  String get friendsAddSubtitle => 'یافتن افراد در این سرور';

  @override
  String get friendsPrivacy => 'حریم خصوصی';

  @override
  String get friendsPrivacySubtitle => 'آنچه دوستانتان می‌توانند ببینند';

  @override
  String get friendsOnline => 'آنلاین';

  @override
  String get friendsOffline => 'آفلاین';

  @override
  String get friendsNone =>
      'هنوز دوستی ندارید. برای دیدن دوستان، افراد را از این سرور اضافه کنید.';

  @override
  String friendsWatching(String title) {
    return 'در حال تماشای $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'آخرین مورد تماشاشده: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'آخرین بازدید $time';
  }

  @override
  String get friendsLoadFailed =>
      'بارگذاری این بخش ممکن نشد. اتصال خود را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get friendsActionFailed =>
      'انجام نشد. چند لحظه دیگر دوباره تلاش کنید.';

  @override
  String get friendsIncoming => 'در انتظار پاسخ شما';

  @override
  String get friendsOutgoing => 'ارسال‌شده توسط شما';

  @override
  String get friendsNoRequests => 'درخواست دوستی وجود ندارد.';

  @override
  String get friendsAccept => 'پذیرش';

  @override
  String get friendsDecline => 'رد کردن';

  @override
  String get friendsCancelRequest => 'لغو درخواست';

  @override
  String friendsRequestFrom(String name) {
    return '$name می‌خواهد با شما دوست شود';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'درخواستی را که برای $name فرستاده‌اید لغو می‌کنید؟';
  }

  @override
  String get friendsSearchHint => 'جستجوی افراد';

  @override
  String get friendsNoMatches => 'هیچ‌کس با این نام مطابقت ندارد.';

  @override
  String friendsRequestSent(String name) {
    return 'درخواست برای $name ارسال شد';
  }

  @override
  String get friendsSendRequest => 'افزودن به‌عنوان دوست';

  @override
  String get friendsSendMessage => 'ارسال پیام';

  @override
  String friendsOpenItem(String title) {
    return 'باز کردن $title';
  }

  @override
  String get friendsRemove => 'حذف دوست';

  @override
  String friendsRemoveBody(String name) {
    return '$name از فهرست دوستان شما حذف شود؟ بعداً می‌توانید دوباره او را اضافه کنید.';
  }

  @override
  String get friendsBlock => 'مسدود کردن';

  @override
  String get friendsUnblock => 'رفع مسدودیت';

  @override
  String friendsBlockBody(String name) {
    return '$name مسدود شود؟ هیچ‌کدام از شما نمی‌توانید به دیگری پیام مستقیم بدهید. گفتگوهای گروهی مشترک شما باز می‌مانند.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'مسدودیت $name رفع شود؟';
  }

  @override
  String get friendsBlocked => 'کاربران مسدودشده';

  @override
  String friendsProfileHidden(String name) {
    return 'پروفایل $name خصوصی است.';
  }

  @override
  String get friendsAppearOffline => 'نمایش به‌صورت آفلاین';

  @override
  String get friendsAppearOfflineSubtitle =>
      'دوستان همیشه شما را آفلاین می‌بینند';

  @override
  String get friendsHideNowPlaying => 'پنهان کردن آنچه تماشا می‌کنم';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'دوستان همچنان شما را آنلاین می‌بینند، اما نه آنچه در حال پخش است';

  @override
  String get friendsHideLastWatched => 'پنهان کردن آخرین مورد تماشاشده';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'در حالت آفلاین، دوستان آخرین مورد تماشاشده شما را نمی‌بینند';

  @override
  String get friendsMessageNotifications => 'اعلان‌های پیام';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'نمایش بنر هنگام دریافت پیام از دوستان';

  @override
  String get friendsMuteDuringPlayback => 'بی‌صدا کردن اعلان‌ها هنگام پخش';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'عدم نمایش بنر پیام‌ها هنگام پخش ویدیو یا بازی';

  @override
  String get friendsSaveFailed => 'ذخیره تنظیمات شما ممکن نشد.';

  @override
  String get chatNew => 'پیام جدید';

  @override
  String get chatNewSubtitle => 'شروع گفتگو با یک دوست';

  @override
  String get chatNewGroup => 'گروه جدید';

  @override
  String get chatNewGroupSubtitle => 'گفتگوی هم‌زمان با چند دوست';

  @override
  String get chatNone => 'هنوز پیامی وجود ندارد.';

  @override
  String get chatYou => 'شما';

  @override
  String chatYouSaid(String text) {
    return 'شما: $text';
  }

  @override
  String get chatPhoto => 'عکس';

  @override
  String get chatEmoji => 'ایموجی';

  @override
  String get chatEmojiSearch => 'جستجوی ایموجی';

  @override
  String get chatNoRecentEmoji => 'ایموجی اخیری وجود ندارد';

  @override
  String get chatViewPhoto => 'مشاهده عکس';

  @override
  String get chatHint => 'پیامی بنویسید';

  @override
  String get chatAttach => 'ارسال عکس';

  @override
  String get chatEdited => 'ویرایش‌شده';

  @override
  String get chatSeen => 'خوانده‌شده';

  @override
  String get chatSent => 'ارسال‌شده';

  @override
  String get chatEditing => 'در حال ویرایش پیام';

  @override
  String get chatMessageOptions => 'گزینه‌های پیام';

  @override
  String get chatDeleteBody => 'این پیام برای همه حذف شود؟';

  @override
  String get chatClear => 'پاک کردن گفتگو';

  @override
  String get chatClearBody => 'تمام پیام‌های این گفتگو برای همه اعضا حذف شوند؟';

  @override
  String get chatGroupInfo => 'اطلاعات گروه';

  @override
  String get chatGroupName => 'نام گروه';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      one: '1 عضو',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'مالک';

  @override
  String get chatAdmin => 'مدیر';

  @override
  String get chatMakeAdmin => 'تعیین به‌عنوان مدیر';

  @override
  String get chatRemoveAdmin => 'لغو مدیریت';

  @override
  String get chatRemoveMember => 'حذف از گروه';

  @override
  String get chatAddMember => 'افزودن افراد';

  @override
  String get chatNobodyToAdd => 'کسی برای افزودن باقی نمانده است.';

  @override
  String get chatLeave => 'ترک گروه';

  @override
  String get chatLeaveBody =>
      'این گروه را ترک می‌کنید؟ برای پیوستن دوباره، کسی باید شما را اضافه کند.';

  @override
  String get chatCreate => 'گروه ایجاد کنید';

  @override
  String get chatPickMembers => 'حداقل دو دوست انتخاب کنید';

  @override
  String chatNewMessageFrom(String name) {
    return 'پیام جدید از $name';
  }

  @override
  String get chatImageTooLarge => 'حجم این تصویر بیش از 8 مگابایت است.';

  @override
  String get chatImageUnsupported =>
      'فقط تصاویر با قالب PNG، JPEG، GIF و WebP قابل ارسال هستند.';

  @override
  String get embeddedBrowserNotAvailable =>
      'مرورگر تعبیه شده در این پلتفرم در دسترس نیست.';

  @override
  String get adminRestartServerConfirmation =>
      'آیا مطمئن هستید که می خواهید سرور را دوباره راه اندازی کنید؟';

  @override
  String get adminShutdownServerConfirmation =>
      'آیا مطمئن هستید که می خواهید سرور را خاموش کنید؟ شما باید آن را به صورت دستی راه اندازی مجدد کنید.';

  @override
  String get internal => 'داخلی';

  @override
  String get idle => 'بیکار';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'هیچ کاربری پیدا نشد';

  @override
  String get adminNoUsersMatchSearch => 'هیچ کاربری با جستجوی شما مطابقت ندارد';

  @override
  String get adminNoDevicesFound => 'دستگاهی پیدا نشد';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'هیچ دستگاهی با فیلترهای فعلی مطابقت ندارد';

  @override
  String get remoteAccess => 'دسترسی از راه دور';

  @override
  String get localOnly => 'فقط محلی';

  @override
  String get adminMediaAnalyticsLoadFailed => 'تجزیه و تحلیل رسانه بارگیری نشد';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'تجزیه و تحلیل ترکیبی در تمام کتابخانه های رسانه ای.';

  @override
  String get analyticsTopArtists => 'هنرمندان برتر';

  @override
  String get analyticsTopAuthors => 'نویسندگان برتر';

  @override
  String get analyticsTopContributors => 'مشارکت کنندگان برتر';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کتابخانه',
      one: '1 کتابخانه',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'هنوز مجموع رسانه های نمایه شده برای این انتخاب موجود نیست.';

  @override
  String get analyticsLibraryDetails => 'جزئیات کتابخانه';

  @override
  String get analyticsLibraryBreakdown => 'خرابی کتابخانه';

  @override
  String get analyticsNoLibrariesAvailable => 'هیچ کتابخانه ای در دسترس نیست.';

  @override
  String get analyticsLibraryShare => 'سهم موارد به تفکیک کتابخانه';

  @override
  String get analyticsTopRating => 'رایج‌ترین امتیاز';

  @override
  String get analyticsTypicalRuntime => 'مدت‌زمان معمول';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% از موارد';
  }

  @override
  String get adminServerAdministrationTitle => 'مدیریت سرور';

  @override
  String get adminServerPathData => 'داده ها';

  @override
  String get adminServerPathImageCache => 'حافظه پنهان تصویر';

  @override
  String get adminServerPathCache => 'حافظه پنهان';

  @override
  String get adminServerPathLogs => 'سیاههها';

  @override
  String get adminServerPathMetadata => 'فراداده';

  @override
  String get adminServerPathTranscode => 'رمز عبور';

  @override
  String get adminServerPathWeb => 'وب';

  @override
  String get adminNoServerPathsReturned =>
      'هیچ مسیر سروری توسط این سرور برگردانده نشده است.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% استفاده شده است';
  }

  @override
  String get userActivity => 'فعالیت کاربر';

  @override
  String get systemEvents => 'رویدادهای سیستم';

  @override
  String get needsAttention => 'نیاز به توجه دارد';

  @override
  String get homeVideos => 'فیلم های خانگی';

  @override
  String get mixedContent => 'محتوای ترکیبی';

  @override
  String get homeVideosAndPhotos => 'فیلم ها و عکس های صفحه اصلی';

  @override
  String get mixedMoviesAndShows => 'فیلم‌ها و نمایش‌های ترکیبی';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'هیچ ضبطی یافت نشد';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'هیچ صفحه تصویری در بایگانی .$extension یافت نشد.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'رندر جاسازی شده ناموفق بود ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'ارائه دهنده EPUB ناموفق بود ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'فایل محلی برای خواننده وجود ندارد: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status هنگام باز کردن داده‌های کتاب از $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'نقطه پایانی کتاب خواندنی موجود نیست';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'قالب آرشیو کمیک پشتیبانی نشده: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'افزونه استخراج CBR در این پلتفرم موجود نیست.';

  @override
  String get failedToExtractCbrArchive => 'بایگانی cbr. استخراج نشد.';

  @override
  String get cb7ExtractionUnavailable =>
      'استخراج CB7 در این پلتفرم در دسترس نیست.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'افزونه استخراج CB7 در این پلتفرم موجود نیست.';

  @override
  String get autoHdrSwitching => 'سوئیچینگ خودکار HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'به طور خودکار HDR را برای پخش ویدیوی HDR فعال کنید و حالت نمایش را در هنگام خروج بازیابی کنید.';

  @override
  String get whenFullscreen => 'وقتی تمام صفحه';

  @override
  String get changeArtwork => 'تغییر تصویر';

  @override
  String get missing => 'موجود نیست';

  @override
  String get clearAllArtworkButton => 'همه تصاویر پاک شوند؟';

  @override
  String get clearAllArtworkWarning =>
      'آیا مطمئن هستید که می‌خواهید همه تصاویر دانلودشده را پاک کنید؟';

  @override
  String get confirmClear => 'تأیید پاک کردن';

  @override
  String confirmClearMessage(String itemType) {
    return 'آیا مطمئن هستید که می‌خواهید این $itemType را پاک کنید؟';
  }

  @override
  String get uploadButton => 'بارگذاری شود؟';

  @override
  String get resolutionLabel => 'وضوح: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'فقط نمایش تصاویر به زبان رابط کاربری';

  @override
  String get confirmClearAll => 'تأیید پاک کردن همه';

  @override
  String get imageUploadSuccess => 'تصویر با موفقیت بارگذاری شد!';

  @override
  String imageUploadFailed(String error) {
    return 'بارگذاری تصویر ناموفق بود: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'تنظیم تصویر ناموفق بود: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'حذف تصویر ناموفق بود: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'پاک کردن همه تصاویر ناموفق بود: $error';
  }

  @override
  String get yes => 'بله';

  @override
  String get posterCategory => 'پوستر';

  @override
  String get backdropsCategory => 'پس‌زمینه‌ها';

  @override
  String get bannerCategory => 'بنر';

  @override
  String get logoCategory => 'لوگو';

  @override
  String get thumbnailCategory => 'تصویر بندانگشتی';

  @override
  String get artCategory => 'تصویر هنری';

  @override
  String get discArtCategory => 'تصویر دیسک';

  @override
  String get screenshotCategory => 'اسکرین‌شات';

  @override
  String get boxCoverCategory => 'جلد جعبه';

  @override
  String get boxRearCoverCategory => 'جلد پشت جعبه';

  @override
  String get menuArtCategory => 'تصویر منو';

  @override
  String get confirmItemPoster => 'پوستر';

  @override
  String get confirmItemBackdrop => 'پس‌زمینه';

  @override
  String get confirmItemBanner => 'بنر';

  @override
  String get confirmItemLogo => 'لوگو';

  @override
  String get confirmItemThumbnail => 'تصویر بندانگشتی';

  @override
  String get confirmItemArt => 'تصویر هنری';

  @override
  String get confirmItemDiscArt => 'تصویر دیسک';

  @override
  String get confirmItemScreenshot => 'اسکرین‌شات';

  @override
  String get confirmItemBoxCover => 'جلد جعبه';

  @override
  String get confirmItemBoxRearCover => 'جلد پشت جعبه';

  @override
  String get confirmItemMenuArt => 'تصویر منو';

  @override
  String get resolutionAll => 'همه';

  @override
  String get resolutionHigh => 'بالا (1080p+)';

  @override
  String get resolutionMedium => 'متوسط (720p)';

  @override
  String get resolutionLow => 'پایین (<720p)';

  @override
  String get sources => 'منابع';

  @override
  String get audiobookChapters => 'فصل‌ها';

  @override
  String get audiobookBookmarks => 'نشانک‌ها';

  @override
  String get audiobookNotes => 'یادداشت‌ها';

  @override
  String get audiobookQueue => 'صف پخش';

  @override
  String get audiobookTimeline => 'خط زمانی';

  @override
  String get audiobookTimelineEmpty => 'خط زمانی خالی است';

  @override
  String get audiobookFocusedTimeline => 'خط زمانی متمرکز';

  @override
  String get audiobookFullTimeline => 'خط زمانی کامل';

  @override
  String get audiobookExportBookmarks => 'برون‌بری نشانک‌ها';

  @override
  String get audiobookExportNotes => 'برون‌بری یادداشت‌ها';

  @override
  String get audiobookExportAll => 'برون‌بری همه';

  @override
  String audiobookExportSuccess(String path) {
    return 'برون‌بری شد در $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'برون‌بری ناموفق بود: $error';
  }

  @override
  String get audiobookLyrics => 'متن ترانه';

  @override
  String get audiobookAddBookmark => 'افزودن نشانک';

  @override
  String get audiobookAddNote => 'افزودن یادداشت';

  @override
  String get audiobookEditNote => 'ویرایش یادداشت';

  @override
  String get audiobookNoteHint => 'برای این لحظه یادداشتی بنویسید';

  @override
  String get audiobookSleepTimer => 'زمان‌سنج خواب';

  @override
  String get audiobookSleepOff => 'خاموش';

  @override
  String get audiobookSleepEndOfChapter => 'پایان فصل';

  @override
  String get audiobookSleepCustom => 'سفارشی';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining باقی‌مانده';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقیقه',
      one: '1 دقیقه',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'سرعت پخش';

  @override
  String get audiobookRemainingTime => 'باقی‌مانده';

  @override
  String get audiobookElapsedTime => 'سپری‌شده';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$seconds ثانیه عقب';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$seconds ثانیه جلو';
  }

  @override
  String get audiobookPreviousChapter => 'فصل قبلی';

  @override
  String get audiobookNextChapter => 'فصل بعدی';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'فصل $current از $total';
  }

  @override
  String get audiobookNoChapters => 'بدون فصل';

  @override
  String get audiobookNoBookmarks => 'هنوز نشانکی نیست';

  @override
  String get audiobookNoNotes => 'هنوز یادداشتی نیست';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'نشانک در $position افزوده شد';
  }

  @override
  String get audiobookSpeedReset => 'بازنشانی به 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'ذخیره';

  @override
  String get audiobookCancel => 'لغو';

  @override
  String get audiobookDelete => 'حذف';

  @override
  String get subtitlePreferencesDescription =>
      'تغییر حالت‌های زیرنویس، زبان‌های پیش‌فرض، ظاهر و گزینه‌های رندر.';

  @override
  String get subtitleRendering => 'رندر زیرنویس';

  @override
  String get displayOptions => 'گزینه‌های نمایش';

  @override
  String get releaseDateAscending => 'تاریخ انتشار (صعودی)';

  @override
  String get releaseDateDescending => 'تاریخ انتشار (نزولی)';

  @override
  String get groupContributions => 'گروه‌بندی مشارکت‌ها';

  @override
  String get groupMultipleRoles => 'گروه‌بندی چند نقش';

  @override
  String get libraryWriteAccessWarningTitle => 'هشدار دسترسی نوشتن در کتابخانه';

  @override
  String get libraryWriteAccessHowToFix => 'روش رفع این مشکل:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. به کاربر سرویس Jellyfin (مثلاً jellyfin یا PUID/PGID داکر) برای پوشه‌های کتابخانه رسانه خود روی سرور، مجوز نوشتن بدهید.\n\n2. یا به داشبورد Jellyfin -> کتابخانه‌ها بروید، این کتابخانه را ویرایش کنید و «ذخیره آثار هنری در پوشه‌های رسانه» را غیرفعال کنید تا آثار هنری در پایگاه داده داخلی Jellyfin ذخیره شوند.';

  @override
  String get dismiss => 'بستن';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'کتابخانه «$libraryName» شما طوری پیکربندی شده که آثار هنری را مستقیماً در پوشه‌های رسانه ذخیره کند («ذخیره آثار هنری در پوشه‌های رسانه» فعال است). با این حال، Jellyfin دسترسی نوشتن را آزمایش کرده و مجوز نوشتن فایل در این پوشه را ندارد:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'به نظر می‌رسد Jellyfin نتوانسته آثار هنری را به‌روزرسانی کند. کتابخانه شما طوری پیکربندی شده که آثار هنری را مستقیماً در پوشه‌های رسانه ذخیره کند («ذخیره آثار هنری در پوشه‌های رسانه» فعال است). این خطا معمولاً زمانی رخ می‌دهد که فرایند سرور Jellyfin مجوز نوشتن فایل در پوشه‌های رسانه شما را نداشته باشد.';

  @override
  String get replay => 'پخش دوباره';

  @override
  String get fileInformation => 'اطلاعات فایل';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'اندازه: $size  •  قالب: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'تاریخ افزودن: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'نمایش همه ($count) ترک صوتی';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'نمایش همه ($count) ترک زیرنویس';
  }

  @override
  String get checkingDirectPlay => 'در حال بررسی قابلیت پخش مستقیم...';

  @override
  String get directPlayCapabilityLabel => 'قابلیت پخش مستقیم: ';

  @override
  String get forced => 'اجباری';

  @override
  String get transcodeContainerNotSupported =>
      'قالب کانتینر توسط پخش‌کننده پشتیبانی نمی‌شود.';

  @override
  String get transcodeVideoCodecNotSupported => 'کدک ویدیو پشتیبانی نمی‌شود.';

  @override
  String get transcodeAudioCodecNotSupported => 'کدک صدا پشتیبانی نمی‌شود.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'قالب زیرنویس پشتیبانی نمی‌شود (نیاز به چاپ روی تصویر دارد).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'پروفایل صدا پشتیبانی نمی‌شود.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'پروفایل ویدیو پشتیبانی نمی‌شود.';

  @override
  String get transcodeVideoLevelNotSupported => 'سطح ویدیو پشتیبانی نمی‌شود.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'وضوح ویدیو توسط این دستگاه پشتیبانی نمی‌شود.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'عمق بیت ویدیو پشتیبانی نمی‌شود.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'نرخ فریم ویدیو پشتیبانی نمی‌شود.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'نرخ بیت فایل از حد پخش جریانی پخش‌کننده فراتر است.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'نرخ بیت ویدیو از حد پخش جریانی فراتر است.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'نرخ بیت صدا از حد پخش جریانی فراتر است.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'تعداد کانال‌های صوتی پشتیبانی نمی‌شود.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'کدک صدا ($codec) به‌طور مستقیم پشتیبانی نمی‌شود.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'نکته: اگر رسیور صوتی یا ساندبار شما از $codec پشتیبانی می‌کند، «عبور مستقیم صدا» را در تنظیمات صدا فعال کنید.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'تعداد کانال‌های صدا ($channels کانال) بیش از حد مجاز پخش‌کننده است.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'نکته: «حداکثر کانال‌های صدا» یا تبدیل چندکاناله صدا را در تنظیمات صدا تنظیم کنید.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'زیرنویس ASS/SSA به دلیل غیرفعال بودن پخش مستقیم، نیاز به بازرمزگذاری دارد.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'نکته: برای پخش مستقیم بدون بازرمزگذاری، «پخش مستقیم ASS/SSA» را در تنظیمات پخش فعال کنید.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'زیرنویس PGS به دلیل غیرفعال بودن پخش مستقیم به بازرمزگذاری نیاز دارد.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'نکته: برای پخش مستقیم بدون بازرمزگذاری، «پخش مستقیم PGS» را در تنظیمات پخش فعال کنید.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'قالب زیرنویس ($codec) به‌طور مستقیم پشتیبانی نمی‌شود و باید روی تصویر درج شود.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'نرخ بیت فایل ($fileBitrate) از محدودیت استریم تنظیم‌شده ($maxBitrate) بیشتر است.';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'نرخ بیت فایل ($fileBitrate) بیشتر از محدودیت استریم تعیین‌شده روی سرور ($maxBitrate) است.';
  }

  @override
  String get transcodeBitrateHint =>
      'نکته: برای امکان استریم مستقیم، «حداکثر نرخ بیت استریم» را در تنظیمات پخش افزایش دهید.';

  @override
  String get transcodeResolutionHint =>
      'نکته: برای امکان استریم مستقیم، «حداکثر وضوح» را در تنظیمات پخش افزایش دهید.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'دامنه دینامیکی ویدیو (مانند Dolby Vision / HDR) در این نمایشگر پشتیبانی نمی‌شود.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'پخش مستقیم لایه بهبود Dolby Vision Profile 7 غیرفعال است.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'نکته: اگر صفحه‌نمایش شما پشتیبانی می‌کند، «پخش مستقیم Dolby Vision Profile 7» را در تنظیمات پخش فعال کنید.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'طبق تنظیمات کاربر، برای حالت جایگزین Dolby Vision، بازرمزگذاری در اولویت است.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'نکته: برای جلوگیری از بازرمزگذاری، «حالت جایگزین Dolby Vision» را در تنظیمات پخش روی «پخش به‌صورت HDR10» تنظیم کنید.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'صفحه‌نمایش متصل، پشتیبانی از HDR یا Dolby Vision را گزارش نمی‌کند.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'صفحه‌نمایش متصل از HDR10 مورد نیاز برای حالت جایگزین Dolby Vision پشتیبانی نمی‌کند.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'نرخ نمونه‌برداری صدا پشتیبانی نمی‌شود.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'عمق بیت صدا پشتیبانی نمی‌شود.';

  @override
  String get transcodeRefFramesNotSupported =>
      'تعداد فریم‌های مرجع ویدیو از محدودیت پخش‌کننده بیشتر است.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'ویدیوی آنامورفیک پشتیبانی نمی‌شود.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'از ویدیوی درهم‌بافته پشتیبانی نمی‌شود.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'استریم صوتی ثانویه به بازرمزگذاری نیاز دارد.';

  @override
  String get transcodeDirectPlayError =>
      'پخش مستقیم برای این قالب رسانه‌ای پشتیبانی نمی‌شود.';

  @override
  String get sortServerOrder => 'ترتیب سرورها';

  @override
  String get sortAlphabetical => 'الفبایی';

  @override
  String get sortReleaseAscending => 'ترتیب انتشار (صعودی)';

  @override
  String get sortReleaseDescending => 'ترتیب انتشار (نزولی)';

  @override
  String get sortCustomDragDrop => 'سفارشی (کشیدن و رها کردن)';

  @override
  String sortCurrent(String option) {
    return 'مرتب‌سازی: $option';
  }

  @override
  String get playlistSortOptions => 'گزینه‌های مرتب‌سازی لیست پخش';

  @override
  String playlistSortPill(String sort) {
    return 'مرتب‌سازی: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'فیلتر: $filter';
  }

  @override
  String get resetSort => 'بازنشانی مرتب‌سازی';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'تماشای دوباره فصل $season قسمت $episode';
  }

  @override
  String get rewatchPlaylist => 'تماشای دوباره لیست پخش';

  @override
  String get noSubtitlesFound => 'زیرنویسی یافت نشد.';

  @override
  String get adminControls => 'کنترل‌های مدیر';

  @override
  String get impellerRendering => 'موتور رندر (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller موتور رندر مدرن GPU در Flutter است که انیمیشن‌های روان‌تر و پرش کمتری ارائه می‌دهد. در برخی تی‌وی‌باکس‌ها و GPUهای قدیمی ممکن است باعث اشکال تصویری یا ویدیوی سیاه شود؛ در این صورت آن را خاموش کنید. خودکار بهترین حالت پیش‌فرض را برای دستگاه شما انتخاب می‌کند. برای اعمال، Moonfin را دوباره راه‌اندازی کنید.';

  @override
  String get impellerAuto => 'خودکار';

  @override
  String get impellerOn => 'روشن';

  @override
  String get impellerOff => 'خاموش';

  @override
  String get impellerRestartTitle => 'راه‌اندازی مجدد لازم است';

  @override
  String get impellerRestartMessage =>
      'برای تغییر موتور رندر، Moonfin باید دوباره راه‌اندازی شود. اکنون برنامه را ببندید و سپس دوباره باز کنید تا اعمال شود.';

  @override
  String get impellerCloseNow => 'اکنون برنامه بسته شود';

  @override
  String get adminRefreshLibrary => 'به‌روزرسانی کتابخانه';

  @override
  String get adminRefreshAllLibraries => 'به‌روزرسانی همه کتابخانه‌ها';

  @override
  String get adminRepoSortDateOldest => 'تاریخ افزودن (قدیمی‌ترین اول)';

  @override
  String get adminRepoSortDateNewest => 'تاریخ افزودن (جدیدترین اول)';

  @override
  String get adminRepoSortNameAsc => 'الفبایی (الف تا ی)';

  @override
  String get adminRepoSortNameDesc => 'الفبایی (ی تا الف)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'در حال بارگذاری تحلیل‌های سرور... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'مطابق با منبع';

  @override
  String get imdbTop250Movies => '250 فیلم برتر IMDb';

  @override
  String get imdbTop250TvShows => '250 سریال برتر IMDb';

  @override
  String get imdbMostPopularMovies => 'محبوب‌ترین فیلم‌های IMDb';

  @override
  String get imdbMostPopularTvShows => 'محبوب‌ترین سریال‌های IMDb';

  @override
  String get imdbLowestRatedMovies => 'کم‌امتیازترین فیلم‌های IMDb';

  @override
  String get imdbTopEnglishMovies => 'برترین فیلم‌های انگلیسی‌زبان IMDb';

  @override
  String get addToWatchlist => 'افزودن به فهرست تماشا';

  @override
  String get removeFromWatchlist => 'حذف از فهرست تماشا';

  @override
  String get watchlistUpdateFailed => 'به‌روزرسانی فهرست تماشا ناموفق بود';

  @override
  String get adminSearchParameters => 'پارامترهای جستجو';

  @override
  String get adminCurrentMetadata => 'فراداده فعلی';

  @override
  String get adminLabelYear => 'سال';

  @override
  String get adminReplaceImages => 'جایگزینی تصاویر موجود';

  @override
  String get adminBackToSearch => 'بازگشت به معیارهای جستجو';

  @override
  String get grouping => 'گروه‌بندی';

  @override
  String get groupByType => 'گروه‌بندی بر اساس نوع';

  @override
  String get playlistTypes => 'انواع فهرست پخش';

  @override
  String get playlistTypeVideo => 'ویدئو';

  @override
  String get playlistTypeMusicVideo => 'موزیک‌ویدیو';

  @override
  String get playlistTypeAudio => 'صدا (موسیقی)';

  @override
  String get playlistTypeAudiobook => 'کتاب صوتی';

  @override
  String get playlistTypeBook => 'کتاب';

  @override
  String get playlistTypePhoto => 'عکس';

  @override
  String get playlistTypeMixed => 'ترکیبی';

  @override
  String get videoPlaylistsSection => 'فهرست‌های پخش ویدیو';

  @override
  String get musicVideoPlaylistsSection => 'فهرست‌های پخش موزیک‌ویدیو';

  @override
  String get audioPlaylistsSection => 'لیست‌های پخش صوتی';

  @override
  String get audiobookPlaylistsSection => 'فهرست‌های پخش کتاب صوتی';

  @override
  String get bookPlaylistsSection => 'فهرست‌های پخش کتاب';

  @override
  String get photoPlaylistsSection => 'فهرست‌های پخش عکس';

  @override
  String get mixedPlaylistsSection => 'فهرست‌های پخش ترکیبی';

  @override
  String get currentTime => 'زمان فعلی';

  @override
  String get playbackTimeDisplay => 'زمان نوار پیشرفت';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'انتخاب کنید کدام برچسب‌های زمانی در اطراف نوار پیشرفت پخش نمایش داده شوند.';

  @override
  String get playbackTimeTotal => 'مدت کل';

  @override
  String get playbackTimeRemaining => 'زمان باقی‌مانده';

  @override
  String get playbackTimeEndsAt => 'پایان در';

  @override
  String get playbackTimeElapsed => 'زمان سپری‌شده';

  @override
  String get playbackTimeVideoSection => 'پخش‌کننده ویدیو';

  @override
  String get playbackTimeMusicSection => 'پخش‌کننده موسیقی';

  @override
  String get playbackTimeSlotDescription =>
      'انتخاب کنید چه چیزی در اینجا نمایش داده شود یا آن را پنهان کنید.';

  @override
  String get playbackTimeAboveBarLeft => 'بالای نوار، چپ';

  @override
  String get playbackTimeAboveBarCenter => 'بالای نوار، مرکز';

  @override
  String get playbackTimeAboveBarRight => 'بالای نوار، راست';

  @override
  String get playbackTimeBelowBarLeft => 'زیر نوار، چپ';

  @override
  String get playbackTimeBelowBarCenter => 'زیر نوار، مرکز';

  @override
  String get playbackTimeBelowBarRight => 'زیر نوار، راست';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'انتخاب کنید چه چیزی در سمت راست نوار پیشرفت موسیقی نمایش داده شود.';

  @override
  String get groupByTitle => 'گروه‌بندی بر اساس';

  @override
  String get groupByDecade => 'دهه (سال)';

  @override
  String get groupByParentalRating => 'رده‌بندی سنی';

  @override
  String get groupByStudio => 'استودیو';

  @override
  String get showAlphabeticalFilters => 'نمایش الفبا';

  @override
  String get libraryFolderView => 'نمای پوشه‌ای';

  @override
  String get personalRatingStyle => 'سبک امتیاز شخصی';

  @override
  String get personalRatingThumbs => 'پسندیدن / نپسندیدن';

  @override
  String get personalRatingStars => '5 ستاره';

  @override
  String get personalRatingNumeric => 'امتیاز عددی از 10';

  @override
  String get personalRatingIntervals => 'گام‌های امتیازدهی';

  @override
  String get personalRatingIntervalWhole => 'کامل (1)';

  @override
  String get personalRatingIntervalHalf => 'نیم (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'ربع (0.25)';

  @override
  String get rate => 'امتیازدهی';

  @override
  String get like => 'پسندیدن';

  @override
  String get dislike => 'نپسندیدم';

  @override
  String get personalRatingClear => 'حذف امتیاز';

  @override
  String get personalRatingRated => 'امتیاز داده‌شده';

  @override
  String get personalRatingMine => 'امتیاز من';

  @override
  String get personalRatingSaveFailed => 'ذخیره امتیاز ممکن نشد';

  @override
  String get increase => 'افزایش';

  @override
  String get decrease => 'کاهش';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'در حال تماشا';

  @override
  String get filterUnreleased => 'منتشرنشده';

  @override
  String get filterTrailers => 'تریلرها';

  @override
  String get filterExtras => 'موارد اضافی';

  @override
  String get filterThemeSongs => 'موسیقی‌های تم';

  @override
  String get filterThemeVideos => 'ویدیوهای تم';

  @override
  String get source => 'منبع';

  @override
  String get years => 'سال‌ها';

  @override
  String get audioLanguage => 'زبان صدا';

  @override
  String get subtitleLanguage => 'زبان زیرنویس';

  @override
  String get clearFilters => 'پاک کردن فیلترها';

  @override
  String get seerrShortcutsRow => 'مرور Seerr';

  @override
  String get seerrReleased => 'منتشرشده';

  @override
  String get seerrMinRating => 'حداقل امتیاز';

  @override
  String get seerrMinVotes => 'حداقل تعداد رأی';

  @override
  String get seerrOriginalLanguage => 'زبان اصلی';

  @override
  String get seerrRuntime => 'زمان اجرا';

  @override
  String get seerrStatusReturning => 'در حال ادامه';

  @override
  String get seerrStatusPlanned => 'برنامه‌ریزی‌شده';

  @override
  String get seerrStatusInProduction => 'در حال تولید';

  @override
  String get seerrStatusCanceled => 'لغوشده';

  @override
  String get seerrStatusPilot => 'قسمت آزمایشی';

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
  String get subtitleHdrSeparate => 'سبک مجزای HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'رنگ سفید در HDR بسیار روشن‌تر از SDR است، بنابراین انتخاب سبک کم‌نورتر در اینجا از خیرگی چشم جلوگیری می‌کند';

  @override
  String get subtitleBold => 'متن ضخیم';

  @override
  String get subtitleStrokeWidth => 'ضخامت حاشیه متن';

  @override
  String get subtitleFont => 'فونت';

  @override
  String get subtitleFontDescription =>
      'فونت‌ها در اولین انتخاب از Google Fonts دانلود می‌شوند';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'دانلود $font انجام نشد';
  }

  @override
  String get subtitleShadow => 'سایه متن';

  @override
  String get subtitleShadowIntensity => 'شدت سایه';

  @override
  String get subtitleShadowOffset => 'فاصله سایه';

  @override
  String get subtitleShadowBlur => 'محوشدگی سایه';

  @override
  String get scrollSensitivity => 'حساسیت اسکرول';

  @override
  String get scrollSensitivitySubtitle => 'میزان پیمایش با هر چرخش غلتک ماوس';

  @override
  String get mediaDetailsAndSpoilers => 'جزئیات رسانه و افشای داستان';

  @override
  String get openTrailersExternally => 'باز کردن تریلرها در برنامه خارجی';

  @override
  String get openTrailersExternallySubtitle =>
      'تریلرها به‌جای پخش‌کننده داخلی در برنامه YouTube یا مرورگر باز می‌شوند';

  @override
  String get hideDetailsMediaDescription => 'پنهان کردن توضیحات رسانه';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'توضیحات فیلم یا قسمت را پنهان می‌کند.';

  @override
  String get toggleMediaDescriptionVisibility => 'تغییر نمایش توضیحات رسانه';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'پنهان کردن توضیحات رسانه در صفحات مختلف جزئیات.';

  @override
  String get mediaDescriptionVisibilityTitle => 'نمایش توضیحات رسانه';

  @override
  String get hideMediaDescriptionMovie => 'صفحات فیلم';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'پنهان کردن توضیحات در صفحات جزئیات فیلم';

  @override
  String get hideMediaDescriptionShow => 'صفحات سریال';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'پنهان کردن توضیحات در صفحات جزئیات سریال';

  @override
  String get hideMediaDescriptionSeason => 'صفحات فصل';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'پنهان کردن توضیحات در صفحات جزئیات فصل';

  @override
  String get hideMediaDescriptionEpisode => 'صفحات قسمت';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'پنهان کردن توضیحات در صفحات جزئیات قسمت، فهرست قسمت‌های فصل و کشوی پخش‌کننده';

  @override
  String get hideMediaDescriptionBoxSet => 'صفحات مجموعه';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'پنهان کردن توضیحات در صفحات مجموعه و باکس‌ست';

  @override
  String get detailUseSeriesThumbnails => 'استفاده از تصاویر بندانگشتی سریال';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'جایگزینی همه تصاویر بندانگشتی در صفحه جزئیات کلاسیک با تصویر بندانگشتی سریال';

  @override
  String get minimalistEpisodeDetails => 'جزئیات قسمت در سبک مینیمال';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'نمایش توضیحات، مدت زمان و پیشرفت هر قسمت روی کارت‌های قسمت در سبک مینیمال.';

  @override
  String get hideHomeMediaDescription => 'پنهان کردن توضیحات رسانه';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'توضیحات فیلم یا قسمت را پنهان می‌کند.';

  @override
  String get hideHomeWatchProgress => 'پنهان کردن پیشرفت تماشا';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'نوار پیشرفت روی پوستر مواردی را که تماشای آن‌ها را شروع کرده‌اید پنهان می‌کند.';

  @override
  String get hideHomeUnwatchedCount => 'پنهان کردن تعداد موارد تماشانشده';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'برچسب نمایش تعداد قسمت‌های باقی‌مانده برای تماشا را پنهان می‌کند.';

  @override
  String get continueWatchingAndNextUpHeader => 'ادامه تماشا و پخش بعدی';

  @override
  String get setupSkip => 'رد کردن راه‌اندازی';

  @override
  String get setupNavbarQuestion => 'نوار پیمایش کجا قرار بگیرد؟';

  @override
  String get setupMediaBarQuestion => 'ظاهر بالای صفحه خانه چگونه باشد؟';

  @override
  String get setupHomeRowsQuestion => 'ظاهر ردیف‌ها چگونه باشد؟';

  @override
  String get setupDetailQuestion =>
      'ظاهر فیلم یا سریال هنگام باز شدن چگونه باشد؟';

  @override
  String get setupTourQuestion =>
      'همه‌چیز آماده است. ببینید چه امکانات دیگری اینجاست.';

  @override
  String get setupPlaybackLanguages => 'زبان‌های پخش';

  @override
  String get setupOptional => 'اختیاری';

  @override
  String get setupStyleClassic => 'کلاسیک';

  @override
  String get setupStyleModern => 'مدرن';

  @override
  String get setupRowsClassicHint =>
      'فشرده. نمایش هم‌زمان ردیف‌های بیشتر در صفحه.';

  @override
  String get setupRowsModernHint => 'کارت‌های بزرگ‌تر با عنوان در زیر آن‌ها.';

  @override
  String get setupRowsCarouselHint =>
      'پوسترها همراه با یک پنل جزئیات بزرگ در پایین آن‌ها.';

  @override
  String get setupDetailClassicHint => 'همه موارد به‌صورت متمرکز در یک ستون.';

  @override
  String get setupDetailModernHint =>
      'سینمایی، با زبانه‌هایی برای بازیگران و محتوای ویژه.';

  @override
  String get setupStyleSpotlight => 'کانون';

  @override
  String get setupDetailSpotlightHint =>
      'تمرکز بر تصویر اصلی، با کارت‌های بازشو برای بازیگران و محتوای اضافی.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'تمام‌صفحه، با بخش‌های پشت‌سرهم به‌جای تب‌ها.';

  @override
  String get setupStyleMinimalist => 'مینیمال';

  @override
  String get setupDetailMinimalistHint => 'تصاویر، یک دکمه پخش و قسمت‌ها.';

  @override
  String get setupStyleStage => 'صحنه';

  @override
  String get setupDetailStageHint =>
      'پوستر در پیش‌زمینه، دکمه پخش در زیر آن و جزئیات در کنار آن.';

  @override
  String get setupStylePremiere => 'اولین نمایش';

  @override
  String get setupDetailPremiereHint =>
      'عنوان در مرکز روی تصویر پس‌زمینه تمام‌صفحه، همراه با سایر جزئیات در پایین صفحه.';

  @override
  String get setupStyleQuickLook => 'نگاه سریع';

  @override
  String get setupDetailQuickLookHint =>
      'پنل کشویی روی صفحه فعلی با گزینه پخش و اطلاعات پایه، و دسترسی به صفحه کامل تنها با یک دکمه.';

  @override
  String get setupStyleFrost => 'شیشه مات';

  @override
  String get setupDetailFrostHint =>
      'عنوان درون یک قاب شیشه‌ای روی تصویر محوشده، همراه با زبانه‌ها در زیر دکمه‌ها.';

  @override
  String get setupStyleMarquee => 'سردر';

  @override
  String get setupDetailMarqueeHint =>
      'زبانه‌های نورانی بالای عنوان، دکمه پخش بلیتی و هر بخش صفحه در زبانه مخصوص به خود.';

  @override
  String get marqueeNowShowing => 'در حال اکران';

  @override
  String get marqueeDirectorsWriters => 'کارگردانان و نویسندگان';

  @override
  String get marqueePartOf => 'بخشی از';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'قسمت $episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'پخش مستقیم در این دستگاه';

  @override
  String get marqueeEpisodeDetails => 'جزئیات قسمت';

  @override
  String get marqueeOpenSeason => 'باز کردن فصل';

  @override
  String get marqueeNowReading => 'در حال مطالعه';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series، کتاب $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'بخش $number از $count';
  }

  @override
  String get marqueePerson => 'فرد';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'در $count عنوان',
      one: 'در 1 عنوان',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'به‌زودی';

  @override
  String get marqueeNotInLibrary => 'در کتابخانه شما نیست';

  @override
  String marqueeRequestedOn(String date) {
    return 'درخواست‌شده در $date';
  }

  @override
  String get marqueeArtist => 'هنرمند';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد',
      one: '1 مورد',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فیلم',
      one: '1 فیلم',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position از $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count مورد در کتابخانه شما';
  }

  @override
  String get marqueeDirectPlayNo => 'بازرمزگذاری در این دستگاه';

  @override
  String get setupNavbarStyleQuestion => 'نوار پایین چه ظاهری داشته باشد؟';

  @override
  String get setupTopNavbarStyleQuestion => 'ظاهر نوار بالا چگونه باشد؟';

  @override
  String get setupSidebarStyleQuestion => 'ظاهر نوار کناری چگونه باشد؟';

  @override
  String get setupNavbarStyleDockHint =>
      'یک نوار کپسولی شناور با برچسب زیر هر زبانه.';

  @override
  String get setupNavbarStyleSplitHint =>
      'جستجو دکمه اختصاصی خود را دارد و نوار هنگام پیمایش کوچک می‌شود.';

  @override
  String get setupNavbarStyleStripHint => 'نواری تمام‌عرض در امتداد لبه پایین.';

  @override
  String get setupPickALook => 'یک ظاهر انتخاب کنید';

  @override
  String get setupTourMoreHeader => 'امکانات بیشتری در تنظیمات منتظر شماست';

  @override
  String get setupTourBulletRequests => 'درخواست‌های Seerr';

  @override
  String get setupTourBulletThemes => 'پوسته‌های سفارشی';

  @override
  String get setupTourBulletDownloads => 'دانلودهای آفلاین';

  @override
  String get setupTourBulletMore => 'و بسیاری موارد دیگر';

  @override
  String setupStepOf(int current, int total) {
    return 'مرحله $current از $total';
  }

  @override
  String get setupCurrent => 'فعلی';

  @override
  String get setupMoonbaseTitle => 'افزودن Moonbase به سرور';

  @override
  String get setupMoonbaseHint =>
      'افزونه رایگان سرور که قابلیت‌های بیشتری از Moonfin را فعال می‌کند';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase رایگان است و روی سرور شما اجرا می‌شود. با آن، Moonfin امکانات زیر را دارد:';

  @override
  String get setupMoonbaseAskAdmin =>
      'فقط مدیر سرور می‌تواند آن را نصب کند. این لینک را برای او ارسال کنید.';

  @override
  String get setupMoonbaseManualSteps =>
      'نصب آن روی سرور به چند مرحله نیاز دارد. تمام مراحل در این لینک قرار دارد.';

  @override
  String get setupMoonbaseInstalling => 'در حال نصب Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase نصب شد. پس از راه‌اندازی مجدد سرور فعال می‌شود و پخش هر محتوای فعلی متوقف خواهد شد.';

  @override
  String get setupMoonbaseRestarting =>
      'سرور در حال راه‌اندازی مجدد است. پس از آماده شدن، Moonbase فعال می‌شود.';

  @override
  String get moonbaseFeatureSync => 'همگام‌سازی تنظیمات در همه دستگاه‌های شما';

  @override
  String get moonbaseFeatureRatings => 'امتیازهای تکمیلی و نقدهای TMDB';

  @override
  String get moonbaseFeatureRows =>
      'ردیف‌های سفارشی از فهرست‌های مورد علاقه شما';

  @override
  String get moonbaseFeatureGames => 'بازی‌های کلاسیک با همگام‌سازی ذخیره‌ها';

  @override
  String get moonbaseFeatureCalendar => 'تقویم برنامه‌های پیش‌رو';

  @override
  String get moonbaseFeatureCollections => 'ترتیب دلخواه شما برای هر مجموعه';

  @override
  String get moonbaseFeatureMessages => 'پیام‌های مدیر سرور';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'نصب Moonbase ناموفق بود. $error';
  }

  @override
  String get setupTvHint =>
      'بالا و پایین برای پیش‌نمایش · OK برای انتخاب · دو بار بازگشت برای رد شدن';

  @override
  String get setupNavbarTopHint => 'زبانه‌ها در بالای صفحه.';

  @override
  String get setupNavbarLeftHint => 'نوار باریک آیکون‌ها در سمت چپ صفحه.';

  @override
  String get setupNavbarBottomHint =>
      'زبانه‌ها در امتداد لبه پایین، به‌راحتی در دسترس انگشت شست شما.';

  @override
  String get setupMediaBarMoonfinHint =>
      'تصویر بزرگ همراه با عنوان، جزئیات و خلاصه داستان روی آن.';

  @override
  String get setupMediaBarMakdHint => 'تصویر بزرگ همراه با لوگوی برجسته عنوان.';

  @override
  String get setupMediaBarBookshelfHint =>
      'عناوین به‌شکل عطف کتاب در قفسه و عنوان ویژه رو به بیرون.';

  @override
  String get setupMediaBarGalleryHint =>
      'عنوان ویژه به‌صورت بازشده و چند عنوان بعدی در کنار آن چیده شده‌اند.';

  @override
  String get setupMediaBarBannerHint =>
      'بنر کوتاه‌تر بالای ردیف‌ها تا تعداد بیشتری از آن‌ها در صفحه جا شود.';

  @override
  String get setupMediaBarAyaHint =>
      'نمایش اصلی تصاویر در یک کادر و ردیف‌های شما درست در زیر آن.';

  @override
  String get setupMediaBarOffHint =>
      'بدون بخش ویژه. خانه مستقیماً با ردیف‌های شما باز می‌شود.';

  @override
  String get runSetupAgain => 'اجرای دوباره مراحل راه‌اندازی';

  @override
  String get serverMessages => 'پیام‌ها';

  @override
  String get serverMessagesEmpty => 'هنوز پیامی از سرور شما دریافت نشده است';

  @override
  String get serverMessagesMarkAllRead => 'علامت‌گذاری همه به‌عنوان خوانده‌شده';

  @override
  String get serverMessagesShowButton => 'نمایش دکمه پیام‌ها';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'دکمه‌ای برای پیام‌های ارسال‌شده از سوی مدیر سرور به منو اضافه می‌کند';

  @override
  String get showBookDiscoverTab => 'نمایش کاوش در کتابخانه کتاب';

  @override
  String get showBookDiscoverTabDescription =>
      'مرور عناوین Open Library و LibriVox در کتابخانه‌های کتاب و کتاب صوتی';

  @override
  String get bookFoldersAsSeries =>
      'در نظر گرفتن پوشه‌های کتاب به‌عنوان مجموعه';

  @override
  String get bookFoldersAsSeriesDescription =>
      'به‌جای اتکا به فراداده تک‌تک کتاب‌ها، پوشه‌های دارای کتاب به‌عنوان مجموعه در نظر گرفته شوند';

  @override
  String get autoDownloadNewEpisodes => 'دانلود خودکار قسمت‌های جدید';

  @override
  String get autoDownloadStop => 'توقف دانلود خودکار';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'قسمت‌های جدید را دانلود می‌کند، حداکثر $count قسمت تماشا‌نشده به‌صورت هم‌زمان',
      one: 'قسمت‌های جدید را دانلود می‌کند، حداکثر 1 قسمت تماشا‌نشده به‌صورت هم‌زمان',
      zero: 'همه قسمت‌های جدید را دانلود می‌کند',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'روشن • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'کیفیت‌های بازرمزگذاری‌شده فقط زمانی که Moonfin باز است دانلود می‌شوند. کیفیت اصلی در پس‌زمینه نیز دانلود می‌شود.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'دانلودهای بازرمزگذاری‌شده پس از وقفه قابل ادامه نیستند و از ابتدا شروع می‌شوند. کیفیت اصلی قابلیت ادامه دارد.';

  @override
  String get autoDownloadForegroundOnly =>
      'فقط هنگام باز بودن Moonfin دانلود می‌شود';

  @override
  String get autoDownloadQualityTitle => 'کیفیت دانلود خودکار';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'دانلود خودکار برای $title فعال شد';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'دانلود خودکار برای $title متوقف شد';
  }

  @override
  String get smartDownloadsSection => 'دانلودهای هوشمند';

  @override
  String get smartDownloadsEnable => 'دانلود قسمت‌های بعدی';

  @override
  String get smartDownloadsEnableDescription =>
      'وقتی قسمتی را در هر دستگاهی تمام می‌کنید، Moonfin قسمت‌های بعدی را دانلود می‌کند. قسمت‌های دانلودشده پس از تماشا حذف می‌شوند.';

  @override
  String get smartDownloadsKeepReady => 'تعداد قسمت‌های دانلودشده برای نگهداری';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قسمت بعدی را دانلود‌شده نگه می‌دارد',
      one: 'قسمت بعدی را دانلود‌شده نگه می‌دارد',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'قسمت‌هایی که پیش‌تر دانلود شده‌اند روی دستگاه شما باقی می‌مانند. عدد جدید برای دانلودهای آینده اعمال می‌شود.';

  @override
  String get autoDownloadSection => 'دانلودهای خودکار';

  @override
  String get autoDownloadEnable => 'فعال‌سازی دانلودهای خودکار';

  @override
  String get autoDownloadEnableSubtitle =>
      'قسمت‌های جدید سریال‌هایی را که دنبال می‌کنید دانلود می‌کند. قسمت‌های موجود همچنان به‌صورت دستی قابل دانلود هستند.';

  @override
  String get autoDownloadKeepUnwatched => 'نگهداری قسمت‌های تماشانشده';

  @override
  String get autoDownloadKeepAll => 'همه';

  @override
  String get autoDownloadDelete => 'حذف قسمت‌های دانلودشده';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'زمان حذف قسمت‌های دانلودشده سریال‌های دنبال‌شده پس از تماشا';

  @override
  String get removeWatchedDownloads => 'حذف دانلودهای تماشاشده';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'زمان حذف قسمت‌ها و فیلم‌هایی که خودتان دانلود کرده‌اید. فقط مواردی که پس از فعال کردن این گزینه تماشا می‌کنید حذف می‌شوند';

  @override
  String get removeWatchedAsk => 'از من بپرسید';

  @override
  String get deleteFinishedDownloadTitle => 'این دانلود حذف شود؟';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'تماشای $title را به پایان رساندید. برای آزادسازی فضا دانلود آن را حذف کنید، یا آن را نگه دارید و دیگر پرسیده نشود.';
  }

  @override
  String get notNow => 'الان نه';

  @override
  String get keepDownloaded => 'نگهداری دانلود';

  @override
  String get keepDownloadedSubtitle =>
      'هرگز پس از تماشا به‌صورت خودکار حذف نشود';

  @override
  String get autoDownloadDeleteNever => 'هرگز';

  @override
  String get autoDownloadDeleteImmediately => 'بلافاصله پس از تماشا';

  @override
  String get autoDownloadDeleteAfterDay => '1 روز پس از تماشا';

  @override
  String get autoDownloadDeleteAfterWeek => '1 هفته پس از تماشا';

  @override
  String get autoDownloadBackgroundRefresh => 'بررسی در پس‌زمینه';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'اجازه به سیستم برای بررسی دوره‌ای قسمت‌های جدید هنگام بسته بودن Moonfin';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'تازه‌سازی برنامه در پس‌زمینه برای Moonfin غیرفعال است. آن را در تنظیمات iOS فعال کنید.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'استفاده در پس‌زمینه برای Moonfin در تنظیمات Android محدود شده است.';

  @override
  String get autoDownloadCheckNow => 'اکنون بررسی کنید';

  @override
  String get autoDownloadChecking => 'در حال بررسی...';

  @override
  String get autoDownloadNeverChecked => 'هنوز بررسی نشده است';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued قسمت در صف',
      one: '1 قسمت در صف',
      zero: 'مورد جدیدی نیست',
    );
    return 'آخرین بررسی $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'آخرین بررسی در $when ناموفق بود: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'سریال‌های دنبال‌شده';

  @override
  String get autoDownloadNoSubscriptions =>
      'یک سریال باز کنید و از منوی دانلود آن، «دانلود خودکار قسمت‌های جدید» را انتخاب کنید';

  @override
  String get autoDownloadRemove => 'توقف دنبال کردن';

  @override
  String get autoDownloadStorageFull => 'فضای ذخیره‌سازی کافی نیست';

  @override
  String get autoDownloadWaitingForWifi => 'در انتظار وای‌فای';

  @override
  String get downloadNotificationRunning => 'در حال دانلود';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'در حال دانلود ($done/$total)';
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
      other: 'دانلودها کامل شد',
      one: 'دانلود کامل شد',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name برای تماشای آفلاین ذخیره شد';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد برای دسترسی آفلاین ذخیره شد',
      one: '1 مورد برای دسترسی آفلاین ذخیره شد',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قسمت',
      one: '1 قسمت',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'دانلود ناموفق بود';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'پیام از راه دور';

  @override
  String get serverMessagesNotificationReceived => 'پیام دریافت شد';

  @override
  String get downloadStorageLimitReached =>
      'به سقف فضای ذخیره‌سازی رسیده‌اید. فضا را آزاد کنید یا سقف آن را افزایش دهید.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'فضای ذخیره‌سازی کافی نیست: $needed نیاز است، $free آزاد است';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'فضای ذخیره‌سازی برای قسمت‌های جدید کافی نیست';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قسمت در انتظار فضای خالی است.',
      one: '$name به $size فضا نیاز دارد.',
    );
    return '$_temp0 فضا آزاد کنید یا سقف دانلود را افزایش دهید.';
  }

  @override
  String get pageTransitions => 'انتقال صفحه';

  @override
  String get pageTransitionsSubtitle =>
      'مدت زمان محو شدن هنگام جابه‌جایی بین صفحات را تنظیم می‌کند';

  @override
  String get navigationSpeed => 'سرعت پیمایش';

  @override
  String get navigationSpeedSubtitle =>
      'سرعت حرکت نشانگر تمرکز بین موارد و ردیف‌ها را تنظیم می‌کند';

  @override
  String get modernCardsTransitionSpeed => 'سرعت جابه‌جایی کارت‌های مدرن';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'سرعت انیمیشن بزرگ شدن کارت‌های مدرن هنگام فوکوس را تنظیم می‌کند';

  @override
  String get animationSpeedExtraSlow => 'بسیار آهسته';

  @override
  String get animationSpeedSlow => 'آهسته';

  @override
  String get animationSpeedMedium => 'متوسط';

  @override
  String get animationSpeedFast => 'سریع';

  @override
  String get animationSpeedOff => 'خاموش';

  @override
  String get pageTransitionFadeNone => 'بدون محو شدن';

  @override
  String get pageTransitionFadeShort => 'محو شدن کوتاه';

  @override
  String get pageTransitionFadeMedium => 'محو شدن متوسط';

  @override
  String get pageTransitionFadeLong => 'محو شدن طولانی';

  @override
  String get siriRemoteSwipeSensitivity => 'حساسیت کشیدن روی تاچ‌پد';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'میزان حرکت تمرکز با هر بار کشیدن انگشت روی تاچ‌پد Siri Remote';

  @override
  String get appleTvHomeScreen => 'صفحه اصلی Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'آنچه صفحه اصلی Apple TV هنگام انتخاب شدن آیکون Moonfin بالای آن نمایش می‌دهد. این تنظیم روی همین دستگاه باقی می‌ماند.';

  @override
  String get topShelfLatestMedia => 'جدیدترین رسانه‌ها';

  @override
  String get topShelfAppBanner => 'بنر Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'جلوگیری از هم‌پوشانی ویدیو با Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'در حالت افقی، محفظه دوربین یکی از لبه‌های صفحه را می‌پوشاند. این گزینه تصویر را از آن دور نگه می‌دارد و فقط روی ویدیوهایی اثر می‌گذارد که عرض آن‌ها به آن لبه می‌رسد.';

  @override
  String get bottomNavbarStyle => 'ظاهر نوار پایین';

  @override
  String get bottomNavbarStyleDock => 'داک';

  @override
  String get bottomNavbarStyleSplit => 'مجزا';

  @override
  String get bottomNavbarStyleStrip => 'نواری';

  @override
  String get bottomNavbarTabs => 'زبانه‌های نوار پایین';

  @override
  String get bottomNavbarTabsDescription =>
      'حداکثر 3 زبانه را بین خانه و شما سنجاق کنید. سایر موارد در بخش مرکزی نوار پایین قرار دارند.';

  @override
  String get bottomNavbarTabsAutomatic => 'خودکار';

  @override
  String get bottomNavbarTabsPinned => 'سنجاق‌شده';

  @override
  String get bottomNavbarTabsAvailable => 'موجود است';

  @override
  String get bottomNavbarTabsReset => 'بازنشانی به حالت خودکار';

  @override
  String get bottomNavbarTabsLimit =>
      'می‌توانید حداکثر 3 زبانه را سنجاق کنید. برای سنجاق کردن مورد جدید، یکی را بردارید.';

  @override
  String get bottomNavbarTabTurnedOff => 'در بخش دکمه‌ها خاموش شده است';

  @override
  String get bottomNavbarSplitSearchNote =>
      'در ظاهر مجزا، جستجو همیشه دکمه اختصاصی خود را دارد.';

  @override
  String get bottomNavbarButtonsNote =>
      'این موارد مشخص می‌کنند چه گزینه‌هایی در بخش مرکزی نوار پایین نمایش داده شوند و کدام زبانه‌ها قابل سنجاق شدن به نوار پایین هستند. زبانه‌هایی که هم‌اکنون در نوار قرار دارند اینجا فهرست نمی‌شوند.';

  @override
  String get navYou => 'شما';

  @override
  String get cinemaSkipPrerolls => 'دکمه رد کردن در حالت سینما';

  @override
  String get cinemaSkipPrerollsDescription =>
      'نمایش دکمه رد کردن در طول تریلرها، تبلیغات و سایر بخش‌های پیش از پخش در حالت سینما.';

  @override
  String get detailsPage => 'صفحه جزئیات';

  @override
  String get storageAndDownloads => 'فضای ذخیره‌سازی و دانلودها';

  @override
  String get integrations => 'ادغام ها';

  @override
  String get settingsSync => 'همگام‌سازی تنظیمات';

  @override
  String get settingsSyncSubtitle =>
      'همگام‌سازی افزونه Moonbase و پروفایل‌های شخصی‌سازی';

  @override
  String get navigationBar => 'نوار پیمایش';

  @override
  String get homeRows => 'ردیف‌ها';

  @override
  String get arrangeRows => 'چیدمان ردیف‌ها';

  @override
  String get arrangeRowsSubtitle =>
      'ردیف‌ها را روشن یا خاموش کنید و با جهت‌های چپ و راست جابه‌جا کنید';

  @override
  String get homeRowsSubtitle =>
      'ردیف‌ها را روشن یا خاموش کنید و ترتیب آن‌ها را تغییر دهید';

  @override
  String get rowOptions => 'گزینه‌های ردیف';

  @override
  String get rowOptionsSubtitle => 'مرتب‌سازی و محتوای هر ردیف';

  @override
  String get imageTypePerRow => 'نوع تصویر برای هر ردیف';

  @override
  String get externalSources => 'منابع خارجی';

  @override
  String get qualityAndDecoding => 'کیفیت و رمزگشایی';

  @override
  String get qualityAndDecodingSubtitle =>
      'نرخ بیت، وضوح، رمزگشایی، HDR و Dolby Vision';

  @override
  String get skippingAndAutoplay => 'رد کردن و پخش خودکار';

  @override
  String get advancedPlayback => 'پخش پیشرفته';

  @override
  String get advancedPlaybackSubtitle =>
      'مسیریابی پخش‌کننده، پخش‌کننده‌های خارجی و mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'باز کردن در پخش‌کننده خارجی';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'استریم بازرمزگذاری‌شده: کیفیت بالا (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'استریم بازرمزگذاری‌شده: کیفیت متوسط (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'استریم بازرمزگذاری‌شده: کیفیت پایین (480p)';

  @override
  String get settingsAccountSubtitle =>
      'ورود، کد PIN، حالت کودک، کنترل والدین و همگام‌سازی تنظیمات';

  @override
  String get settingsGeneralSubtitle => 'زبان، ساعت، ورودی و عملکرد';

  @override
  String get settingsAppearanceSubtitle =>
      'پیمایش، صفحه خانه، کتابخانه‌ها، صفحه جزئیات و پوسته‌ها';

  @override
  String get settingsHomeScreenSubtitle =>
      'ردیف‌ها، نوار رسانه، ظاهر و منابع خارجی';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'نمایش، ترتیب و صفحات کتابخانه‌ها';

  @override
  String get settingsDetailsPageSubtitle =>
      'چیدمان، دکمه‌ها، بخش‌ها، امتیازها و موسیقی تم';

  @override
  String get settingsPlaybackSubtitle =>
      'پخش‌کننده، کیفیت، صدا، زیرنویس، رد کردن و تماشای گروهی';

  @override
  String get settingsStorageSubtitle =>
      'دانلودها، محل ذخیره‌سازی و حافظه پنهان تصاویر';

  @override
  String get settingsServicesSubtitle => 'Seerr و نشان‌های دستاورد';

  @override
  String get settingsSignInSection => 'ورود به حساب';

  @override
  String get settingsFamilySection => 'خانواده';

  @override
  String get settingsServersSection => 'سرورها';

  @override
  String get settingsLanguageSection => 'زبان';

  @override
  String get settingsInputSection => 'ورودی';

  @override
  String get settingsMotionSection => 'حرکت';

  @override
  String get settingsContentsSection => 'محتوا';

  @override
  String get settingsLooksSection => 'ظاهر';

  @override
  String get settingsAudioAndSubtitlesSection => 'صدا و زیرنویس';

  @override
  String get settingsSkippingAndQueueSection => 'رد کردن و صف پخش';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay فعال شد';

  @override
  String get settingsAdvancedSection => 'پیشرفته';

  @override
  String get settingsDecodingAndRenderingSection => 'رمزگشایی و رندر';

  @override
  String get settingsAudioStreamSection => 'استریم صدا';

  @override
  String get settingsAudioOutputSection => 'خروجی صدا';

  @override
  String get settingsPassthroughSettingsSection => 'تنظیمات عبور مستقیم صدا';

  @override
  String get settingsSeerrHomePageRowsSection => 'ردیف‌های صفحه اصلی Seerr';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'ردیف‌های سفارشی ذخیره‌شده صفحه اصلی';

  @override
  String get settingsRewatchSection => 'تماشای دوباره';

  @override
  String get favoritesSwitchViewSection => 'تغییر نما';

  @override
  String get playerSettingsSubtitle =>
      'کنترل‌ها، جابه‌جایی در پخش، دکمه‌های پخش‌کننده و تصاویر پیش‌نمایش';

  @override
  String get siloPasswordChangeTitle => 'رمز عبور جدیدی انتخاب کنید';

  @override
  String get siloPasswordChangeMessage =>
      'این حساب دارای رمز عبور موقت است. برای تکمیل ورود، رمز عبور جدیدی انتخاب کنید.';

  @override
  String get siloPasswordChangeNew => 'رمز عبور جدید';

  @override
  String get siloPasswordChangeConfirm => 'تأیید رمز عبور جدید';

  @override
  String get siloPasswordChangeSubmit => 'تغییر رمز عبور';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حداقل از $count نویسه استفاده کنید',
      one: 'حداقل از 1 نویسه استفاده کنید',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'این رمز عبور بیش از حد طولانی است';

  @override
  String get siloPasswordChangeMismatch => 'رمزهای عبور مطابقت ندارند';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'رمز عبوری متفاوت از رمز موقت انتخاب کنید';

  @override
  String get siloPasswordChangeFailed =>
      'تغییر رمز عبور انجام نشد. دوباره تلاش کنید.';

  @override
  String get siloPasswordChangeUnavailable =>
      'این حساب دارای رمز عبور موقت است و این سرور امکان تغییر آن را در اینجا نمی‌دهد. آن را در برنامه وب Silo تغییر دهید، سپس دوباره وارد شوید.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'رمز عبور شما تغییر کرد. با رمز عبور جدید وارد شوید.';

  @override
  String get siloServerRowSubtitle => 'از سرور شما';

  @override
  String get playlistSortReleaseDate => 'تاریخ انتشار';

  @override
  String get playlistSortCriticRating => 'امتیاز منتقدان';

  @override
  String get playlistSortRuntime => 'زمان اجرا';

  @override
  String get playlistSortLastPlayed => 'آخرین بازی';

  @override
  String get playlistSortPlayCount => 'تعداد پخش';

  @override
  String get playlistSortRandom => 'تصادفی';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فیلتر فعال',
      one: '1 فیلتر فعال',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'هیچ قطعه‌ای با فیلترهای فعال مطابقت ندارد';

  @override
  String get librarySortPlaylistOrder => 'ترتیب فهرست پخش';

  @override
  String get librarySortDateAdded => 'تاریخ افزودن';

  @override
  String get librarySortDateEpisodeAdded => 'تاریخ افزودن قسمت';

  @override
  String get librarySortParentalRating => 'رده‌بندی سنی';

  @override
  String get librarySortMyRating => 'امتیاز من';

  @override
  String get librarySortAlbumArtist => 'هنرمند آلبوم';

  @override
  String get librarySortAlbum => 'آلبوم';

  @override
  String get librarySortArtist => 'هنرمند';

  @override
  String get librarySortTrackNumber => 'شماره قطعه';

  @override
  String get librarySortGenre => 'ژانر';

  @override
  String get librarySortFoldersFirst => 'ابتدا پوشه‌ها';

  @override
  String get librarySortLength => 'مدت زمان';

  @override
  String get homeScreenBackdrop => 'پس‌زمینه صفحه خانه';

  @override
  String get homeScreenBackdropFullScreen => 'تمام‌صفحه';

  @override
  String get homeScreenBackdropCorner => 'گوشه';

  @override
  String get homeScreenBackdropTop => 'بالا';

  @override
  String get detailsScreenBackdrop => 'پس‌زمینه صفحه جزئیات';

  @override
  String get shuffleBackdrops => 'ترتیب تصادفی پس‌زمینه‌ها';

  @override
  String get shuffleBackdropsDescription =>
      'نمایش تصاویر پس‌زمینه به ترتیب سرور یا به‌صورت تصادفی';

  @override
  String get backdropDuration => 'مدت نمایش پس‌زمینه';

  @override
  String get detailsBackdropSize => 'اندازه تصویر پس‌زمینه';

  @override
  String get detailsBackdropFullScreen => 'تمام‌صفحه';

  @override
  String get detailsBackdropFit => 'مناسب';

  @override
  String get libraryBackdrops => 'پس‌زمینه‌های کتابخانه';

  @override
  String get playbackInfoChannel => 'کانال';

  @override
  String get playbackInfoProgram => 'برنامه';

  @override
  String get playbackInfoWhy => 'دلیل';

  @override
  String get playbackInfoServerCompatibilityCheck => 'بررسی سازگاری سرور';

  @override
  String get playbackInfoBitrateUnavailable => 'نرخ بیت در دسترس نیست';

  @override
  String get playbackInfoQualityLimit => 'سقف کیفیت';

  @override
  String get playbackInfoFrameRate => 'نرخ فریم';

  @override
  String get playbackInfoDelivery => 'نحوه ارائه';

  @override
  String get playbackInfoFile => 'فایل';

  @override
  String get playbackInfoTechnical => 'فنی';

  @override
  String get playbackInfoDevice => 'دستگاه';

  @override
  String get playbackInfoAudioRoute => 'مسیر خروجی صدا';

  @override
  String get playbackInfoSurround51 => 'فراگیر 5.1';

  @override
  String get playbackInfoSurround71 => 'فراگیر 7.1';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count کانال';
  }

  @override
  String get playbackInfoBurnedIn => 'حک‌شده در تصویر توسط سرور';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (اصلی $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (تبدیل‌شده از $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size، تبدیل‌شده از $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay => 'در حال پخش فایل اصلی بدون تغییر.';

  @override
  String get playbackInfoNoteDirectStream =>
      'سرور فایل را بدون تبدیل، دوباره بسته‌بندی می‌کند.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'سرور بدون تبدیل، کانال را منتقل می‌کند.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'سرآیند استریم';

  @override
  String get playbackInfoRateSourceMeasured => 'اندازه‌گیری‌شده';

  @override
  String get playbackInfoRateSourceServer => 'سرور';

  @override
  String get playbackInfoServerFrameRate => 'نرخ فریم سرور';

  @override
  String get playbackInfoScan => 'اسکن';

  @override
  String get playbackInfoProgressive => 'پیشرونده';

  @override
  String get playbackInfoInterlaced => 'درهم‌بافته';

  @override
  String get playbackInfoRepeatedFields => 'تله‌سین‌شده (فیلدهای تکراری)';

  @override
  String get playbackInfoHdmiOutput => 'خروجی HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'اصلاح‌های نرخ نمایش';

  @override
  String get playbackInfoAudioOutput => 'خروجی';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'عبور مستقیم صدا ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'رمزگشایی‌شده ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'سرور در حال تبدیل ویدیو است تا این دستگاه بتواند آن را پخش کند.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'سرور در حال تبدیل صدا است تا این دستگاه بتواند آن را پخش کند.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'سرور در حال تبدیل ویدیو و صدا است تا این دستگاه بتواند آن‌ها را پخش کند.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'سرور در حال تبدیل این فایل است تا این دستگاه بتواند آن را پخش کند.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'سرور برای رعایت محدودیت استریم در حال تبدیل ویدیو است.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'سرور برای رعایت محدودیت استریم در حال تبدیل صدا است.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'سرور برای رعایت محدودیت استریم در حال تبدیل ویدیو و صدا است.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'سرور برای رعایت محدودیت استریم در حال تبدیل این فایل است.';

  @override
  String get playbackInfoNoteOffline => 'در حال پخش نسخه دانلودشده.';

  @override
  String get playbackInfoWhyForced => 'بازرمزگذاری در تنظیمات اجباری شده است';

  @override
  String get playbackInfoWhyBitrate => 'نرخ بیت بیشتر از سقف استریم است';

  @override
  String get playbackInfoWhyContainer =>
      'این دستگاه نمی‌تواند این نوع فایل را پخش کند';

  @override
  String get playbackInfoWhyVideo =>
      'این دستگاه نمی‌تواند این فرمت ویدیویی را پخش کند';

  @override
  String get playbackInfoWhyHdr =>
      'این دستگاه نمی‌تواند این فرمت HDR را نمایش دهد';

  @override
  String get playbackInfoWhyAudio =>
      'این دستگاه نمی‌تواند این فرمت صوتی را پخش کند';

  @override
  String get playbackInfoWhySubtitles => 'زیرنویس روی ویدیو حک می‌شود';

  @override
  String get playbackInfoWhyOther => 'پخش مستقیم این فایل امکان‌پذیر نبود';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate بیشتر از محدودیت استریم $limit است';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'این دستگاه نمی‌تواند فایل‌های $container را باز کند';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'این دستگاه نمی‌تواند ویدیوی $codec را پخش کند';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'سرور نتوانست پروفایل $codec این استریم را تأیید کند.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'این دستگاه نمی‌تواند ویدیوی $codec $profile را پخش کند';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'این دستگاه نمی‌تواند ویدیوی $codec سطح $level را پخش کند';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'این دستگاه نمی‌تواند ویدیوی $bits بیتی را پخش کند';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'این دستگاه نمی‌تواند ویدیوی $resolution را پخش کند';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'این دستگاه نمی‌تواند ویدیوی $fps فریم بر ثانیه را پخش کند';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'این دستگاه نمی‌تواند ویدیوی درهم‌بافته را پخش کند';

  @override
  String get playbackInfoWhyAnamorphic =>
      'این دستگاه نمی‌تواند ویدیوی آنامورفیک را پخش کند';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'این دستگاه نمی‌تواند $range را نمایش دهد';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'این دستگاه نمی‌تواند صدای $format را پخش کند';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'این دستگاه نمی‌تواند $fullFormat را پخش کند';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'این دستگاه نمی‌تواند صدای $channels را پخش کند';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'این دستگاه نمی‌تواند صدای $rate کیلوهرتز را پخش کند';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'این دستگاه نمی‌تواند صدای $bits بیتی را پخش کند';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'مسیر صوتی در یک فایل جداگانه قرار دارد';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'این دستگاه فقط می‌تواند اولین مسیر صوتی را پخش کند';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'زیرنویس $format در حال حک شدن روی ویدیو است';
  }

  @override
  String get playbackInfoDroppedFrames => 'فریم‌های ازدست‌رفته';

  @override
  String get playFromServer => 'پخش از سرور';

  @override
  String get settingsApplePlayerUi => 'پخش‌کننده ویدیو';

  @override
  String get settingsApplePlayerUiStandard => 'استاندارد';

  @override
  String get settingsApplePlayerUiNative => 'سبک بومی Apple';

  @override
  String get playerTransportPosition => 'دکمه‌های پخش';

  @override
  String get playerTransportPositionDescription =>
      'نمایش دکمه‌های پخش، رد کردن و جابه‌جایی در مرکز ویدیو یا متصل به نوار پایین';

  @override
  String get playerTransportOnScreen => 'روی صفحه';

  @override
  String get playerTransportDocked => 'ثابت در پایین';

  @override
  String get incompleteRecording => 'ناقص';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded از $expected دقیقه';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'پخش کامل برای $dateTime زمان‌بندی شده است';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'نسخه کامل در $dateTime ضبط شد';
  }

  @override
  String get noCompleteShowingFound => 'پخش کاملی یافت نشد';

  @override
  String get keepAsComplete => 'نگهداری به‌عنوان کامل';

  @override
  String get keptAsComplete => 'به‌عنوان کامل علامت‌گذاری شد';

  @override
  String get unableToKeepAsComplete =>
      'علامت‌گذاری به‌عنوان تکمیل‌شده ممکن نشد';

  @override
  String recordPromptTitle(String name) {
    return 'ضبط $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'این برنامه $minutes دقیقه پیش شروع شده است، بنابراین ابتدای آن ضبط نمی‌شود.',
      one: 'این برنامه 1 دقیقه پیش شروع شده است، بنابراین ابتدای آن ضبط نمی‌شود.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'پخش آینده هم ضبط شود تا ضبط کاملی داشته باشید؟';

  @override
  String get recordPromptSearchLater =>
      'آیا برای داشتن یک ضبط کامل، نوبت پخش آینده هم به‌محض پیدا شدن به‌صورت خودکار ضبط شود؟';

  @override
  String get recordPromptNow => 'در حال حاضر';

  @override
  String get recordPromptLater => 'پخش آینده';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقیقه از پخش گذشته',
      one: '1 دقیقه از پخش گذشته',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'فقط بر اساس عنوان و توضیحات تطبیق داده شده است. بررسی کنید که همان برنامه باشد.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'توضیحات متفاوت است، بنابراین ممکن است برنامه دیگری باشد.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'همان قسمت (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'قبلاً برای ضبط زمان‌بندی شده';

  @override
  String get recordPromptTomorrow => 'فردا';

  @override
  String get recordNowOnly => 'فقط ضبط پخش فعلی';

  @override
  String recordNowAnd(String when) {
    return 'ضبط پخش فعلی و $when';
  }

  @override
  String get recordNowAndLater => 'ضبط پخش فعلی و آینده';

  @override
  String recordOnlyLater(String when) {
    return 'فقط ضبط $when';
  }

  @override
  String get recordLaterShowingOnly => 'فقط ضبط پخش آینده';

  @override
  String get laterShowingOnlyRequested => 'پخش آینده این برنامه ضبط خواهد شد.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'ثبت درخواست برای پخش آینده ممکن نشد، بنابراین چیزی ضبط نخواهد شد.';

  @override
  String get laterShowingRequested => 'ضبط شروع شد. پخش آینده نیز ضبط می‌شود.';

  @override
  String get unableToRequestLaterShowing =>
      'ضبط شروع شد، اما درخواست ضبط پخش آینده ناموفق بود.';

  @override
  String get siloCodeSignIn => 'ورود با کد';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'کد QR را با گوشی خود اسکن کنید، یا در هر دستگاهی که وارد حساب شده‌اید به $address بروید و این کد را وارد کنید:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'روی دستگاهی که با آن وارد حساب Silo شده‌اید، این کد را وارد کنید:';

  @override
  String get siloCodeSignInOpened =>
      'کد پیدا شد. ورود را در دستگاه دیگر خود تأیید کنید.';

  @override
  String get siloCodeSignInDenied => 'این درخواست ورود رد شد.';

  @override
  String get siloCodeSignInNewCode => 'دریافت کد جدید';

  @override
  String get siloCodeSignInOff => 'ورود با کد در این سرور غیرفعال است.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'این حساب دارای رمز عبور موقت است. برای تغییر آن، یک‌بار با رمز عبور وارد شوید.';

  @override
  String get siloApproveSignIn => 'تأیید ورود';

  @override
  String get siloApproveSignInHint => 'کد نمایش‌داده‌شده در دستگاه دیگر';

  @override
  String get siloApproveSignInApprove => 'تایید کنید';

  @override
  String get siloApproveSignInDone => 'تأیید شد. دستگاه دیگر در حال ورود است.';

  @override
  String get siloApproveSignInNoRequest =>
      'هیچ درخواست ورودی با این کد در انتظار نیست. کد را بررسی کنید یا در دستگاه دیگر کد جدیدی بگیرید.';

  @override
  String get siloNativeOfferTitle => 'اتصال مستقیم به Silo؟';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'این نشانی، سرویس سازگار با Jellyfin متعلق به $serverName است. Moonfin می‌تواند به‌طور مستقیم از طریق $address و با قابلیت‌های اختصاصی Silo به آن متصل شود.';
  }

  @override
  String get siloNativeOfferUse => 'استفاده از Silo';

  @override
  String get siloNativeOfferKeep => 'ادامه با Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'این سرور Silo به نسخه جدیدتری از Moonfin نیاز دارد. برای استفاده از آن، Moonfin را به‌روزرسانی کنید.';

  @override
  String get siloServerUpdateRequired =>
      'این سرور Silo برای این نسخه از Moonfin خیلی قدیمی است. برای استفاده از آن، Silo را به‌روزرسانی کنید.';

  @override
  String get siloTooManyAttempts =>
      'تعداد تلاش‌ها بیش از حد مجاز است. بعداً دوباره تلاش کنید.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'تعداد تلاش‌ها بیش از حد مجاز است. پس از $wait دوباره تلاش کنید.';
  }

  @override
  String get siloServerBusy =>
      'سرور شلوغ است یا هنوز در حال راه‌اندازی است. بعداً دوباره تلاش کنید.';

  @override
  String siloServerBusyWait(String wait) {
    return 'سرور شلوغ است یا هنوز در حال راه‌اندازی است. پس از $wait دوباره تلاش کنید.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ثانیه',
      one: '1 ثانیه',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقیقه',
      one: '1 دقیقه',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable => 'پخش در این سرور Silo در دسترس نیست.';

  @override
  String get siloPlaybackUpdateRequired =>
      'این سرور Silo برای پخش به نسخه جدیدتری از Moonfin نیاز دارد.';

  @override
  String get siloPlaybackEndedOnServer => 'پخش توسط سرور Silo متوقف شد.';

  @override
  String get siloPlaybackStoppedOnServer => 'پخش در سرور Silo متوقف شد.';

  @override
  String siloPinTitle(String name) {
    return 'PIN برای $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'باز کردن قفل';

  @override
  String get siloPinRemember => 'به خاطر سپردن PIN روی این دستگاه';

  @override
  String get siloPinWrong => 'این PIN نادرست است.';

  @override
  String get siloPinLocked =>
      'PIN بیش از حد اشتباه وارد شد. بعداً دوباره تلاش کنید.';

  @override
  String siloPinLockedWait(String wait) {
    return 'PIN بیش از حد اشتباه وارد شد. پس از $wait دوباره تلاش کنید.';
  }

  @override
  String get siloPinFailed => 'بررسی PIN انجام نشد. دوباره تلاش کنید.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تریلر',
      one: '1 تریلر',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'تریلر $number';
  }

  @override
  String get subtitled => 'زیرنویس‌دار';

  @override
  String get rommAccount => 'حساب RomM';

  @override
  String get rommAccountIntro =>
      'حساب RomM خود را متصل کنید تا از کتابخانه RomM خود بازی کنید و ذخیره‌هایتان در RomM باقی بماند.';

  @override
  String get rommLinkAccount => 'اتصال حساب RomM';

  @override
  String get rommLinkInstructions =>
      'برای اتصال حساب خود، وارد RomM شوید و این کد را وارد کنید.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'کد QR را با گوشی خود اسکن کنید، یا به $url بروید';
  }

  @override
  String get rommOpen => 'باز کردن RomM';

  @override
  String get rommWaitingForApproval => 'در انتظار تأیید کد در RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'متصل با نام کاربری $username';
  }

  @override
  String get rommLinked => 'حساب RomM شما متصل شد.';

  @override
  String get rommUnlinkNote =>
      'با قطع اتصال، Moonfin دیگر از کلید RomM شما استفاده نمی‌کند. این کلید تا زمانی که آن را از توکن‌های API خود در RomM حذف نکنید، همان‌جا باقی می‌ماند.';

  @override
  String get rommUnlink => 'لغو پیوند';

  @override
  String get rommLinkExpired =>
      'مهلت کد پیش از تأیید به پایان رسید. برای دریافت کد جدید، دوباره حساب را متصل کنید.';

  @override
  String get rommLinkDenied => 'درخواست اتصال در RomM رد شد.';

  @override
  String get rommUnreachable =>
      'Moonfin نتوانست به RomM متصل شود. لحظاتی دیگر دوباره تلاش کنید.';

  @override
  String get rommNotAvailable => 'این سرور کتابخانه RomM ندارد.';

  @override
  String get rommAccountLoadFailed => 'بارگذاری حساب RomM انجام نشد.';

  @override
  String get reviews => 'نقد و بررسی‌ها';

  @override
  String get detailSectionReviews => 'نقد و بررسی‌ها';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نقد',
      one: '1 نقد',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'مطالعه در TMDB';

  @override
  String get addServerButtonSubtitle =>
      'با نشانی، یا با حساب Plex یا Emby Connect';

  @override
  String get addServerChooseHow => 'روش اتصال موردنظر خود را انتخاب کنید.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin، Emby یا Silo در شبکه شما یا به‌صورت آنلاین';

  @override
  String get addServerPlexChoice =>
      'از حساب Plex خود برای یافتن سرورهای آن استفاده کنید';

  @override
  String get addServerAddressHelp =>
      'همان نشانی‌ای که در مرورگر باز می‌کنید، شامل پورت.';

  @override
  String get addServerDetectNote =>
      'با Jellyfin، Emby و Silo سازگار است. نشانی Plex صفحه ورود Plex را باز می‌کند.';

  @override
  String addServerChecking(String address) {
    return 'در حال بررسی $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'نشانی و پورت را بررسی کنید و مطمئن شوید سرور در حال اجراست.';

  @override
  String get addServerFound => 'سرور پیدا شد';

  @override
  String get addServerFoundNote =>
      'ادامه دهید تا مشخص کنید چه کسی وارد می‌شود.';

  @override
  String get addServerUseDifferentAddress => 'استفاده از نشانی دیگر';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count هنرمند',
      one: '1 هنرمند',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آهنگ',
      one: '1 آهنگ',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فهرست پخش',
      one: '1 فهرست پخش',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بار پخش',
      one: '1 بار پخش',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'همه هنرمندان';

  @override
  String get libraryZToA => 'Z تا A';

  @override
  String get musicSortYear => 'سال';

  @override
  String get musicFilter => 'فیلتر';

  @override
  String get musicGenreFilterTitle => 'فیلتر بر اساس ژانر';

  @override
  String get openAlbum => 'باز کردن آلبوم';

  @override
  String get openPlaylist => 'باز کردن فهرست پخش';

  @override
  String get allSongsAToZ => 'همه آهنگ‌ها از A تا Z';

  @override
  String get musicMix => 'میکس';

  @override
  String get musicMixEverything => 'همه‌چیز';

  @override
  String get musicMixEverythingSubtitle => '300 آهنگ تصادفی';

  @override
  String get mostPlayed => 'بیشترین پخش';

  @override
  String get musicMixMostPlayedSubtitle => '100 اثر برتر شما';

  @override
  String get musicMixFreshArrivals => 'تازه‌رسیده‌ها';

  @override
  String get musicMixFreshArrivalsSubtitle => 'جدیدترین 100 آهنگ';

  @override
  String get musicMixRediscover => 'کشف دوباره';

  @override
  String get musicMixRediscoverSubtitle =>
      'علاقه‌مندی‌هایی که اخیراً پخش نکرده‌اید';

  @override
  String get musicSortMostAlbums => 'بیشترین آلبوم';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'کتاب $index از $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count علاقه‌مندی',
      one: '1 علاقه‌مندی',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z تا A';

  @override
  String get bookSortMostTitles => 'بیشترین عنوان';

  @override
  String get bookSurpriseMe => 'انتخاب تصادفی';

  @override
  String get bookShuffleAudiobooks => 'پخش تصادفی کتاب‌های صوتی';

  @override
  String get bookStartReading => 'شروع مطالعه';

  @override
  String get bookOtherBooks => 'سایر کتاب‌ها';

  @override
  String get bookDiscoverSearchBooks => 'جستجو در Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'جستجو در LibriVox';

  @override
  String get bookDiscoverFeatured => 'ویژه';

  @override
  String get bookReaderControlsAutoHide =>
      'کنترل‌ها به‌طور خودکار پنهان می‌شوند';

  @override
  String get bookReaderControlsStayVisible => 'کنترل‌ها نمایان می‌مانند';

  @override
  String get settingsLivePreview => 'پیش‌نمایش زنده';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'در پیش‌نمایش $screen نمایش داده می‌شود';
  }

  @override
  String get settingsPreviewNotShown => 'در پیش‌نمایش نمایش داده نمی‌شود';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'آلبوم‌ها، هنرمندان و فهرست‌های پخش صوتی همگی خاموش هستند. برای نمایش یکی از آن‌ها، به ردیف‌ها بروید، $group را زیر $disabled باز کنید و آن را روشن کنید.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'برای نمایش آلبوم‌ها، هنرمندان یا فهرست‌های پخش صوتی در خانه، ابتدا $setting را روشن کنید. سپس به ردیف‌ها بروید، $group را زیر $disabled باز کنید و یکی را روشن کنید.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'ردیف مجموعه‌ها خاموش است. برای نمایش آن، به بخش «ردیف‌ها» بروید، $group را زیر $disabled باز کنید و آن را روشن کنید.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'برای دیدن ردیف مجموعه‌ها در خانه، ابتدا $setting را روشن کنید. سپس به بخش «ردیف‌ها» بروید، $group را زیر $disabled باز کنید و آن را روشن کنید.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'در حالت کودک این ردیف‌ها در خانه نمایش داده نمی‌شوند، بنابراین این تنظیمات تغییری ایجاد نمی‌کنند.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'یک ردیف در «ردیف‌ها»، زیر «$disabled» فعال کنید';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return '«$setting» را فعال کنید، سپس یک ردیف در «ردیف‌ها» فعال کنید';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'حالت کودک این مورد را از خانه پنهان می‌کند';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'موسیقی‌ای برای نمایش وجود ندارد، بنابراین این ردیف‌ها در خانه نمایش داده نمی‌شوند.';

  @override
  String get settingsPreviewRowsEmpty =>
      'محتوایی برای نمایش در این ردیف‌ها وجود ندارد، بنابراین خانه آن‌ها را نشان نمی‌دهد.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'مجموعه‌ای برای نمایش وجود ندارد، بنابراین این ردیف در خانه نمایش داده نمی‌شود.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'این تنظیم فقط ردیف‌های مربوط به مجموعه‌های تکی اضافه‌شده در «ردیف‌ها» را تغییر می‌دهد. ظاهر ردیف مجموعه‌ها تغییری نمی‌کند.';

  @override
  String get settingsPreviewSaved => 'ذخیره شد';

  @override
  String get smartSearch => 'جستجوی هوشمند';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'جستجوی هوشمند در $seerr';
  }

  @override
  String get calendar => 'تقویم';

  @override
  String get showCalendarButton => 'نمایش دکمه تقویم';

  @override
  String get showCalendarButtonSubtitle =>
      'نمایش تقویم قسمت‌ها و فیلم‌های پیش‌رو در نوار ناوبری';

  @override
  String get calendarFullCalendar => 'تقویم کامل';

  @override
  String get calendarUpcoming => 'پیش‌رو';

  @override
  String get calendarRecentlyAired => 'به‌تازگی پخش‌شده';

  @override
  String get calendarRemindMe => 'یادآوری به من';

  @override
  String get calendarReminderSet => 'یادآوری تنظیم شد';

  @override
  String get calendarReminderFailed => 'ذخیره یادآوری انجام نشد';

  @override
  String get calendarReadyToWatch => 'آماده تماشا';

  @override
  String get calendarComingUpThisWeek => 'پخش‌های این هفته';

  @override
  String get calendarNothingUpcoming => 'موردی در پیش نیست';

  @override
  String get calendarNothingRecent => 'اخیراً چیزی پخش نشده است';

  @override
  String get calendarEmptyDay => 'در این روز موردی وجود ندارد';

  @override
  String get calendarStartsIn => 'شروع در';

  @override
  String get calendarUnitDays => 'روز';

  @override
  String get calendarUnitHours => 'ساعت';

  @override
  String get calendarUnitMinutes => 'دقیقه';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day ساعت $time';
  }

  @override
  String get calendarAllDay => 'تمام روز';

  @override
  String get calendarBadgeSeriesPremiere => 'قسمت آغازین سریال';

  @override
  String get calendarBadgeSeasonPremiere => 'فصل جدید';

  @override
  String get calendarBadgeSeasonFinale => 'قسمت پایانی';

  @override
  String get calendarBadgeMidseasonFinale => 'پایان نیم‌فصل';

  @override
  String get calendarBadgeSeriesFinale => 'قسمت پایانی سریال';

  @override
  String get calendarBadgeNew => 'جدید';

  @override
  String get calendarStatusInLibrary => 'در کتابخانه';

  @override
  String get calendarNotMonitored => 'بدون پایش';

  @override
  String get calendarMovieDetails => 'جزئیات فیلم';

  @override
  String get calendarProblemAdminsOnly =>
      'دسترسی به تقویم در این سرور فقط برای مدیران مجاز است.';

  @override
  String get calendarProblemNeedsSeerr =>
      'پیش از بارگذاری تقویم، یک مدیر باید در Moonfin وارد Seerr شود.';

  @override
  String get calendarProblemNotConfigured =>
      'هنوز هیچ سرور Sonarr یا Radarr متصل نشده است.';

  @override
  String get calendarProblemFailed => 'بارگذاری تقویم ممکن نشد.';

  @override
  String get calendarSettingsSubtitle => 'سبک، فیلترها و عملکردهای تقویم';

  @override
  String get calendarSettingsView => 'مشاهده کنید';

  @override
  String get calendarSettingsStyle => 'سبک تقویم';

  @override
  String get calendarSettingsStyleDescription =>
      'مشخص می‌کند دکمه تقویم چه صفحه‌ای را باز کند. در هر دو حالت، تقویم کامل ماه با یک دکمه در دسترس است.';

  @override
  String get calendarSettingsStyleAgenda => 'برنامه روزانه';

  @override
  String get calendarSettingsStyleCountdown => 'شمارش معکوس';

  @override
  String get calendarSettingsWeekStart => 'روز شروع هفته';

  @override
  String get calendarSettingsWhatShows => 'موارد قابل نمایش';

  @override
  String get calendarSettingsScope => 'نمایش';

  @override
  String get calendarSettingsScopeDescription =>
      'گزینه «سریال‌های من» فقط سریال‌هایی را نگه می‌دارد که به علاقه‌مندی‌ها افزوده‌اید یا تماشای آن‌ها را شروع کرده‌اید';

  @override
  String get calendarSettingsScopeEverything => 'همه‌چیز';

  @override
  String get calendarSettingsScopeMyShows => 'سریال‌های من';

  @override
  String get calendarSettingsUnmonitored => 'نمایش موارد نظارت‌نشده';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'قسمت‌ها و فیلم‌هایی که در Sonarr و Radarr برای دانلود تنظیم نشده‌اند نیز نمایش داده می‌شوند';

  @override
  String get calendarSettingsSpecials => 'ویژه';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'قسمت‌های فصل 0، مانند محتوای ویژه و قسمت‌های مناسبتی';

  @override
  String get calendarSettingsBadges => 'برچسب‌های پخش نخست و پایانی';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'علامت‌گذاری قسمت‌های آغازین، پایانی و فصل‌های جدید';

  @override
  String get calendarSettingsColorBy => 'رنگ‌بندی بر اساس';

  @override
  String get calendarSettingsColorByDescription =>
      '«نوع»، قسمت‌ها را از فیلم‌ها متمایز می‌کند. «وضعیت» نشان می‌دهد کدام موارد در کتابخانه شماست، در راه است یا موجود نیست.';

  @override
  String get calendarSettingsColorByType => 'تایپ کنید';

  @override
  String get calendarSettingsImageType => 'تصویر کارت';

  @override
  String get calendarSettingsImageTypeDescription =>
      'تصویر نمایش‌داده‌شده در ردیف‌های شمارش معکوس';

  @override
  String get calendarSettingsSpoilerSafe => 'بدون اسپویل';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'پنهان کردن عنوان و تصویر قسمت‌هایی که هنوز تماشا نکرده‌اید';

  @override
  String get calendarSettingsActions => 'اقدامات';

  @override
  String get calendarSettingsSelectAction => 'انتخاب یک مورد';

  @override
  String get calendarSettingsSelectActionDescription =>
      'عملکرد دکمه OK یا لمس روی مواردی که هم‌اکنون در کتابخانه شما هستند';

  @override
  String get calendarSettingsSelectDetails => 'باز کردن جزئیات';

  @override
  String get calendarSettingsSelectPlay => 'پخش در صورت وجود در کتابخانه';

  @override
  String get calendarSettingsRequestButton => 'دکمه درخواست';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'نمایش دکمه درخواست Seerr روی فیلم‌ها و فصل‌های ناموجود';

  @override
  String get calendarSettingsReminders => 'یادآورها';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'نمایش گزینه «یادآوری به من» که با اضافه‌شدن یک عنوان به کتابخانه شما، اعلان ارسال می‌کند';

  @override
  String get calendarRowSeeAll => 'کارت «مشاهده همه»';

  @override
  String get calendarRowSeeAllSubtitle =>
      'نمایش کارتی در انتهای ردیف‌های «به‌زودی» برای باز کردن تقویم';

  @override
  String get showNextAirDate => 'تاریخ پخش بعدی در پایان';

  @override
  String get showNextAirDateSubtitle =>
      'وقتی قسمت بعدی هنوز در کتابخانه شما نیست، کارت پایان قسمت زمان پخش آن را نمایش می‌دهد';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours باز شد';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بار فشردن دیگر',
      one: '1 بار فشردن دیگر',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ضربه دیگر',
      one: '1 ضربه دیگر',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'پخش';

  @override
  String get afterHoursLeaderboards => 'جدول‌های امتیاز';

  @override
  String get afterHoursTop3 => '3 امتیاز برتر';

  @override
  String afterHoursScoresFrom(String server) {
    return 'امتیازها از $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'امتیازهای این دستگاه';

  @override
  String get afterHoursGameOver => 'پایان بازی';

  @override
  String afterHoursNewRank(int rank) {
    return 'رتبه جدید #$rank در جدول';
  }

  @override
  String get afterHoursPlayAgain => 'بازی دوباره';

  @override
  String get afterHoursBackToArcade => 'بازگشت به آرکید';

  @override
  String get afterHoursArcade => 'آرکید';

  @override
  String get afterHoursLandscapeNote => 'هنگام بازی به حالت افقی می‌چرخد';

  @override
  String get afterHoursTouch => 'لمسی';

  @override
  String get afterHoursNewTag => 'جدید';

  @override
  String get afterHoursNoScores => 'هنوز امتیازی ثبت نشده است';

  @override
  String get afterHoursPerfect => 'بی‌نقص';

  @override
  String get afterHoursBoxSet => 'مجموعه';

  @override
  String get afterHoursBufferRun => 'دوی بافر';

  @override
  String get afterHoursBufferRunGenre => 'دوندگی بی‌پایان با وارونگی گرانش';

  @override
  String get afterHoursBufferRunPitch =>
      'دونده صفحه بارگذاری بالاخره جایی برای دویدن پیدا کرد. با پرش دوتایی، جاذبه وارونه می‌شود و روی سقف می‌دود.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK پرش؛ دوباره در هوا وارونه شدن. پایین سر خوردن. روی سقف، بالا و پایین عوض می‌شوند.';

  @override
  String get afterHoursBufferRunTouch =>
      'ضربه برای پرش؛ ضربه در هوا برای وارونه‌شدن. برای سر خوردن، به سمتی که می‌دوید بکشید.';

  @override
  String get afterHoursFastForward => 'دور تند';

  @override
  String get afterHoursFastForwardGenre => 'دوندگی سه‌مسیره';

  @override
  String get afterHoursFastForwardPitch =>
      'دوی سرعت در سه راهروی لابی سینما. از روی موانع کوتاه بپرید و یادتان باشد چرخ‌دستی‌های پاپ‌کورن برای هیچ‌کس کنار نمی‌روند.';

  @override
  String get afterHoursFastForwardRemote =>
      'بالا و پایین برای تغییر مسیر. OK برای پرش.';

  @override
  String get afterHoursFastForwardTouch =>
      'برای تغییر لاین به بالا یا پایین بکشید. برای پرش ضربه بزنید.';

  @override
  String get afterHoursCableCrawl => 'خزش کابل';

  @override
  String get afterHoursCableCrawlGenre => 'خزش در شبکه';

  @override
  String get afterHoursCableCrawlPitch =>
      'کابل HDMI را پشت میز تلویزیون هدایت کنید و به سیگنال وصل کنید. هر خط سیگنال، کابل را بلندتر می‌کند.';

  @override
  String get afterHoursCableCrawlRemote =>
      'کلیدهای جهت‌نما برای چرخش. کابل هیچ‌وقت متوقف نمی‌شود.';

  @override
  String get afterHoursCableCrawlTouch => 'برای چرخش بکشید.';

  @override
  String get afterHoursCaseStack => 'برج قاب‌ها';

  @override
  String get afterHoursCaseStackGenre => 'برج‌سازی تک‌دکمه‌ای';

  @override
  String get afterHoursCaseStackPitch =>
      'برجی هم‌قد قفسه از قاب‌های Blu-ray بسازید که هرکدام عنوانی از کتابخانه خودتان است. هر لبه‌ای که بیرون بزند بریده می‌شود، پس آن‌ها را کاملاً دقیق روی هم بگذارید.';

  @override
  String get afterHoursCaseStackRemote => 'OK قاب را رها می‌کند.';

  @override
  String get afterHoursCaseStackTouch => 'برای رها کردن، هر جایی ضربه بزنید.';

  @override
  String get afterHoursPixelPurge => 'پاک‌سازی پیکسل';

  @override
  String get afterHoursPixelPurgeGenre => 'آجرشکن با راکت';

  @override
  String get afterHoursPixelPurgePitch =>
      'کدگذاری نامناسب، تصویر را پر از بلوک‌های مربعی کرده که هر ثانیه کمی پایین‌تر می‌آیند. دکمه پخش را از روی نوار زمان به سمت آن‌ها پرتاب کنید تا پیش از رسیدن به نوار، پاکشان کنید.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'دکمه‌های چپ و راست، لغزنده را جابه‌جا می‌کنند. توپ خودکار پرتاب می‌شود.';

  @override
  String get afterHoursPixelPurgeTouch => 'برای جابه‌جایی لغزنده، آن را بکشید.';

  @override
  String get afterHoursHowToPlay => 'روش بازی';

  @override
  String get afterHoursStart => 'شروع';

  @override
  String get afterHoursBackToGame => 'بازگشت به بازی';

  @override
  String get afterHoursEnemies => 'دشمنان';

  @override
  String get afterHoursObstacles => 'موانع';

  @override
  String get afterHoursPowerups => 'قدرت‌های ویژه';

  @override
  String get afterHoursCastShieldLine => 'سپری که جلوی یک ضربه را می‌گیرد.';

  @override
  String get afterHoursCastPointsLine => 'هرکدام 25 امتیاز.';

  @override
  String get afterHoursCastLagBat => 'خفاش تأخیر';

  @override
  String get afterHoursCastLagBatLine =>
      'هم‌سطح سر شیرجه می‌زند. از زیر آن بلغزید.';

  @override
  String get afterHoursCastGremlin => 'دیو برفک';

  @override
  String get afterHoursCastGremlinLine =>
      'روی کف یا سقف به سمت شما می‌پرد. از روی آن بپرید.';

  @override
  String get afterHoursCastCable => 'کلاف کابل';

  @override
  String get afterHoursCastCableLine =>
      'کوتاه روی کف یا سقف است. از روی آن بپرید.';

  @override
  String get afterHoursCastBanner => 'بنر بافر';

  @override
  String get afterHoursCastBannerLine =>
      'از زیر تابلو سر بخورید. میله‌اش آن‌طرف دیوار است.';

  @override
  String get afterHoursCastSkipIntro => 'رد کردن تیتراژ';

  @override
  String get afterHoursCastSkipIntroLine =>
      '3 ثانیه یورش که همه‌چیز را درهم می‌شکند.';

  @override
  String get afterHoursCastPopcorn => 'پاپ‌کورن';

  @override
  String get afterHoursCastRollingReel => 'حلقه فیلم رها';

  @override
  String get afterHoursCastRollingReelLine =>
      'در مسیرتان سریع‌تر از شما می‌غلتد. از رویش بپرید.';

  @override
  String get afterHoursCastUsher => 'راهنمای سالن';

  @override
  String get afterHoursCastUsherLine =>
      'به سمتتان می‌آید و یک بار مسیر عوض می‌کند.';

  @override
  String get afterHoursCastVelvetRope => 'طناب مخملی';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'کوتاه است. بپرید یا مسیر را عوض کنید.';

  @override
  String get afterHoursCastPopcornCart => 'گاری پاپ‌کورن';

  @override
  String get afterHoursCastPopcornCartLine =>
      'برای پریدن بلند است. مسیر را عوض کنید.';

  @override
  String get afterHoursCastFrontRowPass => 'کارت ردیف اول';

  @override
  String get afterHoursCastMagnet => 'آهن‌ربا';

  @override
  String get afterHoursCastMagnetLine =>
      'تا 8 ثانیه بلیط‌های همه مسیرها را جذب می‌کند.';

  @override
  String get afterHoursCastTicket => 'بلیط';

  @override
  String get afterHoursCastBug => 'حشره پارازیت';

  @override
  String get afterHoursCastBugLine => 'تصادفی پرسه می‌زند.';

  @override
  String get afterHoursCastTangle => 'گره کابل';

  @override
  String get afterHoursCastTangleLine => 'آهسته دنبال دوشاخه‌تان می‌آید.';

  @override
  String get afterHoursCastStatic => 'ثابت';

  @override
  String get afterHoursCastStaticLine =>
      'خانه مرده. با هر 3 سیگنال یکی ظاهر می‌شود.';

  @override
  String get afterHoursCastBrick => 'آداپتور برق';

  @override
  String get afterHoursCastBrickLine => 'یک بلوک 2×2 با هر 5 سیگنال.';

  @override
  String get afterHoursCastGhost => 'شبح';

  @override
  String get afterHoursCastGhostLine => '5 ثانیه عبور از همه‌چیز، جز لبه صفحه.';

  @override
  String get afterHoursCastSnip => 'قیچی';

  @override
  String get afterHoursCastSnipLine =>
      'کابل را نصف می‌کند و امتیاز اضافه می‌دهد.';

  @override
  String get afterHoursCastSignal => 'سیگنال';

  @override
  String get afterHoursCastSignalLine => 'امتیاز و 2 قطعه بیشتر.';

  @override
  String get afterHoursCastShelfCat => 'گربه قفسه';

  @override
  String get afterHoursCastShelfCatLine =>
      'به قاب ضربه می‌زند و سرعت لغزش آن را بیشتر می‌کند.';

  @override
  String get afterHoursCastBluCase => 'قاب Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'عنوانی از کتابخانه‌تان. لبه اضافه بریده می‌شود.';

  @override
  String get afterHoursCastSteelbook => 'قاب فلزی';

  @override
  String get afterHoursCastSteelbookLine =>
      'هر 10 قاب یک‌بار. خیلی سریع‌تر می‌لغزد.';

  @override
  String get afterHoursCastPerfect => 'فرود بی‌نقص';

  @override
  String get afterHoursCastPerfectLine =>
      'دقیق رویش بگذارید تا ستون کمی پهن‌تر شود.';

  @override
  String get afterHoursCastBoxSet => 'باکس‌ست';

  @override
  String get afterHoursCastBoxSetLine =>
      '3 فرود بی‌نقص پیاپی ستون را خیلی پهن‌تر می‌کند.';

  @override
  String get afterHoursCastDeadPixel => 'پیکسل سوخته';

  @override
  String get afterHoursCastDeadPixelLine =>
      'از بلوک‌های پاک‌شده می‌افتد؛ نوار پخش را کوچک می‌کند.';

  @override
  String get afterHoursCastMacroblock => 'ماکروبلوک';

  @override
  String get afterHoursCastMacroblockLine => 'با 1 ضربه پاک می‌شود.';

  @override
  String get afterHoursCastKeyframe => 'فریم کلیدی';

  @override
  String get afterHoursCastKeyframeLine =>
      'با 3 ضربه می‌شکند و قدرت ویژه می‌اندازد.';

  @override
  String get afterHoursCastHdrLine =>
      'پهنای نوار پخش تا 8 ثانیه دوبرابر می‌شود.';

  @override
  String get afterHoursCastBufferNet => 'بافر';

  @override
  String get afterHoursCastBufferNetLine =>
      'توری زیر نوار پخش؛ جلوی 1 خطا را می‌گیرد.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'ضربه برای پرش و دوباره در هوا برای وارونه‌شدن. برای سر خوردن به سمت خود بکشید.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'چپ و راست نوار پخش را جابه‌جا می‌کنند.';

  @override
  String get remoteMediaNotificationTitle => 'اعلان پخش از راه دور';

  @override
  String get remoteMediaNotificationSubtitle =>
      'نمایش کنترل‌های رسانه سیستم هنگام تماشا در دستگاه دیگر';

  @override
  String get remoteActivityWatching => 'در حال تماشا در Moonfin';

  @override
  String get remoteActivityListening => 'در حال گوش دادن در Moonfin';

  @override
  String get clickpadSeeking => 'اجازه پیمایش با کلیک‌پد';

  @override
  String get clickpadSeekingDescription =>
      'تعیین می‌کند چه زمانی چپ، راست و کشیدن روی تاچ‌پد باعث پیمایش می‌شوند. در غیر این صورت، اولین حرکت کنترل‌ها را نمایش می‌دهد.';

  @override
  String get clickpadSeekingControlsVisible => 'هنگام نمایش کنترل‌ها';

  @override
  String get clickpadSeekingPausedOnly => 'فقط هنگام مکث';

  @override
  String get topNavbarStyle => 'سبک نوار بالا';

  @override
  String get topNavbarStyleClassic => 'کلاسیک';

  @override
  String get topNavbarStyleTabline => 'زبانه خطی';

  @override
  String get topNavbarStyleAtlas => 'اطلس';

  @override
  String get topNavbarStyleClassicHint => 'نوار استاندارد';

  @override
  String get topNavbarStyleTablineHint =>
      'زبانه‌های متنی با خط زیرین، بدون قاب';

  @override
  String get topNavbarStyleAtlasHint =>
      'زبانه‌ها پنلی از میان‌برها و تصاویر هنری باز می‌کنند';

  @override
  String get sidebarStyle => 'سبک نوار کناری';

  @override
  String get sidebarStyleClassic => 'کلاسیک';

  @override
  String get sidebarStyleReel => 'گردونه';

  @override
  String get sidebarStyleMosaic => 'موزاییک';

  @override
  String get sidebarStyleClassicHint => 'نوار کناری استاندارد';

  @override
  String get sidebarStyleReelHint => 'گردونه‌ای که میان مقصدها می‌چرخد';

  @override
  String get sidebarStyleMosaicHint =>
      'پنلی از کاشی‌ها با تصاویر هنری کتابخانه‌ها';

  @override
  String navContinueIn(String section) {
    return 'ادامه در $section';
  }

  @override
  String navFeatured(String title) {
    return 'ویژه: $title';
  }

  @override
  String get navOpenMenu => 'باز کردن منو';

  @override
  String get navReelSwipeHint =>
      'برای چرخاندن بکشید و برای رفتن، به وسط ضربه بزنید';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'چون به $genres علاقه دارید';
  }

  @override
  String get siloSectionBecauseYouWatched => 'چون تماشا کردید';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'چون $title را تماشا کردید';
  }

  @override
  String get siloSectionForYou => 'برای شما';

  @override
  String get siloSectionHiddenGems => 'گنجینه‌های پنهان';

  @override
  String get siloSectionHighlyRatedInLibrary => 'پرامتیازترین‌های کتابخانه شما';

  @override
  String get siloSectionNextInYourSeries => 'قسمت بعدی سریال‌های شما';

  @override
  String get siloSectionPickedFromYourHistory => 'برگزیده از سابقه شما';

  @override
  String get siloSectionPopularOnServer => 'محبوب در این سرور';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'محبوب پروفایل‌های مشابه شما';

  @override
  String get siloSectionRandomPicks => 'انتخاب‌های تصادفی';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'کتاب‌های صوتی به‌تازگی اضافه‌شده';

  @override
  String get siloSectionRecentlyAddedEbooks =>
      'کتاب‌های الکترونیکی به‌تازگی اضافه‌شده';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'به‌تازگی اضافه‌شده در $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'مانگاهای به‌تازگی اضافه‌شده';

  @override
  String get siloSectionRecentlyAddedMovies => 'فیلم‌های به‌تازگی اضافه‌شده';

  @override
  String get siloSectionRecentlyAddedTv => 'سریال‌های به‌تازگی اضافه‌شده';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'کتاب‌های صوتی به‌تازگی منتشرشده';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'کتاب‌های الکترونیکی به‌تازگی منتشرشده';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'قسمت‌های به‌تازگی منتشرشده در $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'به‌تازگی منتشرشده در $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'مانگاهای به‌تازگی منتشرشده';

  @override
  String get siloSectionRecentlyReleasedMovies => 'فیلم‌های به‌تازگی منتشرشده';

  @override
  String get siloSectionRecommendedForYou => 'پیشنهادشده برای شما';

  @override
  String get siloSectionReturningShows => 'سریال‌های در حال بازگشت';

  @override
  String get siloSectionSeasonalChristmasClassics => 'آثار کلاسیک کریسمس';

  @override
  String get siloSectionSeasonalChristmasComedies => 'کمدی‌های کریسمس';

  @override
  String get siloSectionSeasonalChristmasFamily => 'کریسمس خانوادگی';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'علاقه‌مندی‌های کریسمس';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'کریسمس هالمارک';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'کمدی‌های عاشقانه کریسمس';

  @override
  String get siloSectionSeasonalEasterFaith => 'داستان‌های عید پاک';

  @override
  String get siloSectionSeasonalEasterFamily => 'فیلم‌های عید پاک';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'علاقه‌مندی‌های خانوادگی';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'شب فیلم خانوادگی';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'هالووین انیمیشنی';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'هالووین خانوادگی';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'علاقه‌مندی‌های هالووین';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'وحشت هالووین';

  @override
  String get siloSectionSeasonalHalloweenTv => 'سریال‌های هالووین';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'فیلم‌های سال نو';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'کارتون‌های صبح شنبه';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'علاقه‌مندی‌های صبح شنبه';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'صبح‌های شنبه دهه 90';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'فیلم‌های ایرلندی';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'سریال‌های ایرلندی';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'پرفروش‌های تابستانی';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'فیلم‌های کلاسیک تابستانی';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'نوستالژی تابستانی';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'فیلم‌های روز شکرگزاری';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'علاقه‌مندی‌های دلنشین';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'علاقه‌مندی‌های ولنتاین';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'داستان‌های عاشقانه کلاسیک';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'درام‌های عاشقانه';

  @override
  String get siloSectionSeasonalValentinesRomcoms => 'کمدی‌های عاشقانه ولنتاین';

  @override
  String get siloSectionSeasonalPicks => 'انتخاب‌های فصلی';

  @override
  String siloSectionTopGenre(String genre) {
    return 'برترین‌های $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'پیشنهادهای برتر امروز';

  @override
  String get siloSectionTopRated => 'بالاترین امتیاز';

  @override
  String get siloSectionTopRatedMovies => 'پرامتیازترین فیلم‌ها';

  @override
  String get siloSectionTopRatedTv => 'پرامتیازترین سریال‌ها';

  @override
  String get siloSectionTrendingOnServer => 'پرطرفدار در سرور';

  @override
  String get siloSectionTrendingThisWeek => 'پرطرفدار این هفته';

  @override
  String get recordingsScopeMine => 'ضبط‌های من';

  @override
  String get recordingsScopeEveryone => 'همه';

  @override
  String get myRecordings => 'ضبط‌های من';

  @override
  String get myRecordingsEmpty =>
      'ضبط‌هایی که زمان‌بندی می‌کنید اینجا نمایش داده می‌شوند.';

  @override
  String get addToMyRecordings => 'افزودن به ضبط‌های من';

  @override
  String get addedToMyRecordings => 'به ضبط‌های من افزوده شد';

  @override
  String get addSeriesToMyRecordings => 'افزودن سریال به ضبط‌های من';

  @override
  String ownerRecordingOne(String name) {
    return '$name در حال ضبط این برنامه است';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first و $second در حال ضبط این برنامه هستند';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کاربر دیگر در حال ضبط این برنامه هستند',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name هم منتظر این برنامه است';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first و $second هم منتظر این برنامه هستند';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کاربر دیگر نیز در انتظار این برنامه هستند',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name هم این برنامه را در ضبط‌های من دارد. لغو آن، ضبط را برای همه متوقف می‌کند.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first و $second هم این برنامه را در ضبط‌های من دارند. لغو آن، ضبط را برای همه متوقف می‌کند.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count کاربر دیگر نیز این برنامه را در «ضبط‌های من» دارند. لغو آن، ضبط را برای همه متوقف می‌کند.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name نیز این مورد را در «ضبط‌های من» دارد. با حذف آن، برای همه پاک می‌شود.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first و $second نیز این مورد را در «ضبط‌های من» دارند. با حذف آن، برای همه پاک می‌شود.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count کاربر دیگر نیز این برنامه را در «ضبط‌های من» دارند. با حذف آن، برای همه حذف می‌شود.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'نگه دارید';

  @override
  String get sharedCancelForEveryone => 'لغو برای همه';

  @override
  String get sharedDeleteForEveryone => 'حذف برای همه';

  @override
  String get sharedSeriesChange =>
      'کاربران دیگر نیز این سریال را ضبط می‌کنند. تغییرات برای همه اعمال می‌شود.';

  @override
  String get sharedKeepAsIs => 'بدون تغییر';

  @override
  String get sharedChangeForEveryone => 'تغییر برای همه';

  @override
  String get showOriginalTitle => 'نمایش عنوان اصلی';

  @override
  String get showOriginalTitleDetailsDescription =>
      'نمایش عنوان اصلی در صفحات جزئیات، زمانی که با عنوان بومی‌سازی‌شده متفاوت است';

  @override
  String get showOriginalTitleLibraryDescription =>
      'نمایش عنوان اصلی روی موارد کتابخانه، زمانی که با عنوان بومی‌سازی‌شده متفاوت است';

  @override
  String get originalTitleModeOff => 'خاموش';

  @override
  String get originalTitleModeReplace => 'نمایش عنوان اصلی';

  @override
  String get originalTitleModeSubtitle => 'نمایش به‌عنوان زیرعنوان';

  @override
  String get originalTitleModeParentheses => 'نمایش در پرانتز';

  @override
  String get readerLayoutSingle => 'تک‌صفحه‌ای';

  @override
  String get readerLayoutTwoPage => 'دوصفحه‌ای';

  @override
  String get readerLayoutVertical => 'عمودی';

  @override
  String get readerRightToLeft => 'راست به چپ (مانگا)';

  @override
  String get readerLeftToRight => 'چپ به راست';

  @override
  String get readerThumbnails => 'تصاویر بندانگشتی';

  @override
  String get readerHighlight => 'هایلایت';

  @override
  String get readerHighlightSaved => 'هایلایت ذخیره شد';

  @override
  String get readerTextSelected => 'متن انتخاب شد';

  @override
  String get readerSearchInDocument => 'جستجو در سند';

  @override
  String get readerContents => 'محتوا';

  @override
  String get readerHighlights => 'هایلایت‌ها';

  @override
  String get readerNoHighlights => 'هنوز هایلایتی وجود ندارد';

  @override
  String get readerSettings => 'تنظیمات مطالعه';

  @override
  String get readerThemeOriginal => 'اصل';

  @override
  String get readerThemePaper => 'کاغذ';

  @override
  String get readerThemeQuiet => 'آرام';

  @override
  String get readerThemeCalm => 'آرام';

  @override
  String get readerThemeNight => 'شب';

  @override
  String get readerFontSystem => 'سیستم';

  @override
  String get readerFontSerif => 'سریف';

  @override
  String get readerFontSans => 'سن‌سریف';

  @override
  String get readerFontMono => 'مونو';

  @override
  String get readerJustify => 'تراز دوطرفه';

  @override
  String get readerBold => 'ضخیم';

  @override
  String get readerScroll => 'پیمایش';

  @override
  String get readerInvertColors => 'معکوس کردن رنگ‌ها';

  @override
  String get readerMarkRead => 'علامت‌گذاری به‌عنوان خوانده‌شده';

  @override
  String get readerReload => 'بارگذاری مجدد';

  @override
  String get readerFontBook => 'کتاب';

  @override
  String get readerLinkFailed => 'باز کردن این پیوند ممکن نشد';

  @override
  String get readerFitPage => 'تطبیق با صفحه';

  @override
  String get readerFitWidth => 'تطبیق با عرض';

  @override
  String get readerFitHeight => 'تطبیق با ارتفاع';

  @override
  String get readerZoom => 'بزرگ‌نمایی';

  @override
  String get readerReadNextIssue => 'خواندن شماره بعدی';

  @override
  String get readerPdfWrongPassword =>
      'رمز عبور واردشده این PDF را باز نمی‌کند';

  @override
  String get shufflePickBadge => 'کمکم کنید انتخاب کنم';

  @override
  String shufflePickProgress(int current, int total) {
    return 'سؤال $current از $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current از $total';
  }

  @override
  String get shufflePickYourAnswers => 'پاسخ‌های شما';

  @override
  String get shufflePickChange => 'تغییر';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'سؤال $number';
  }

  @override
  String get shufflePickTypeTitle => 'فیلم یا سریال؟';

  @override
  String get shufflePickTypeSub => 'یکی را انتخاب کنید یا بگذارید هر دو باشد.';

  @override
  String get shufflePickMovie => 'فیلم';

  @override
  String get shufflePickShow => 'سریال';

  @override
  String get shufflePickEither => 'هر دو';

  @override
  String get shufflePickAnythingGoes => 'هر عنوانی باشد خوب است';

  @override
  String get shufflePickMovieOrShow => 'فیلم یا سریال';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString فیلم',
      one: '1 فیلم',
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
      other: '$countString سریال',
      one: '1 سریال',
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
      other: '$countString عنوان',
      one: '1 عنوان',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'کدام کتابخانه؟';

  @override
  String get shufflePickLibrarySubMovies =>
      'فقط کتابخانه‌های دارای فیلم نمایش داده می‌شوند.';

  @override
  String get shufflePickLibrarySubShows =>
      'فقط کتابخانه‌های دارای سریال نمایش داده می‌شوند.';

  @override
  String get shufflePickLibrarySubBoth =>
      'فقط کتابخانه‌های دارای فیلم یا سریال نمایش داده می‌شوند.';

  @override
  String get shufflePickAllLibraries => 'همه کتابخانه‌ها';

  @override
  String get shufflePickGenreTitle => 'ژانر خاصی در نظر دارید؟';

  @override
  String get shufflePickGenreSub => 'یکی را انتخاب کنید یا باز بگذارید.';

  @override
  String get shufflePickAnyGenre => 'هر ژانری';

  @override
  String get shufflePickTimeTitle => 'چقدر زمان دارید؟';

  @override
  String get shufflePickTimeSub =>
      'فقط فیلم‌های متناسب با این زمان را انتخاب می‌کنیم.';

  @override
  String get shufflePickTimeShort => 'کمتر از 90 دقیقه';

  @override
  String get shufflePickTimeShortHint => 'کوتاه و سریع';

  @override
  String get shufflePickTimeNormal => 'حدود 2 ساعت';

  @override
  String get shufflePickTimeNormalHint => 'یک شب فیلم معمولی';

  @override
  String get shufflePickTimeLong => 'یک اثر حماسی';

  @override
  String get shufflePickTimeLongHint => 'فیلم‌های طولانی هم عالی است';

  @override
  String get shufflePickDoesntMatter => 'فرقی نمی‌کند';

  @override
  String get shufflePickAnyLength => 'هر مدت‌زمانی';

  @override
  String get shufflePickSeenTitle => 'قبلاً دیده‌اید؟';

  @override
  String get shufflePickSeenSub =>
      'سراغ آثار جدید بروید یا به یکی از علاقه‌مندی‌های قدیمی برگردید.';

  @override
  String get shufflePickSomethingNew => 'عنوان جدید';

  @override
  String get shufflePickSomethingNewHint => 'تماشا نکرده‌ام';

  @override
  String get shufflePickRewatch => 'تماشای دوباره';

  @override
  String get shufflePickRewatchHint => 'یکی از علاقه‌مندی‌های قدیمی';

  @override
  String get shufflePickSeenOrNot => 'تماشاشده یا تماشانشده';

  @override
  String get shufflePickProgressTitle => 'عنوان جدید یا ادامه تماشا؟';

  @override
  String get shufflePickProgressSub =>
      'یک سریال جدید شروع کنید یا یکی را ادامه دهید.';

  @override
  String get shufflePickStartNew => 'شروع یک سریال جدید';

  @override
  String get shufflePickStartNewHint => 'سریال‌هایی که شروع نکرده‌اید';

  @override
  String get shufflePickKeepWatching => 'ادامه تماشا';

  @override
  String get shufflePickKeepWatchingHint => 'ادامه از جایی که متوقف شدید';

  @override
  String get shufflePickNewOrStarted => 'جدید یا شروع‌شده';

  @override
  String get shufflePickSurprise => 'غافلگیرم کنید';

  @override
  String get shufflePickPicked => 'انتخاب‌شده برای شما';

  @override
  String get shufflePickClosest => 'نزدیک‌ترین پیشنهاد';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'هیچ موردی با همه پاسخ‌ها مطابقت نداشت، بنابراین این پیشنهاد پاسخ‌های $answers شما را نادیده می‌گیرد.',
      one:
          'هیچ موردی با همه پاسخ‌ها مطابقت نداشت، بنابراین این پیشنهاد پاسخ $answers شما را نادیده می‌گیرد.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'سابقه تماشا';

  @override
  String get shufflePickRelaxProgress => 'جدید یا شروع‌شده';

  @override
  String get shufflePickRelaxTime => 'زمان';

  @override
  String get shufflePickRelaxGenre => 'ژانر';

  @override
  String get shufflePickRelaxLibrary => 'کتابخانه';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first و $second';
  }

  @override
  String get shufflePickMoreInfo => 'اطلاعات بیشتر';

  @override
  String get shufflePickNotThisOne => 'این یکی نه';

  @override
  String get shufflePickShuffleAgain => 'انتخاب تصادفی مجدد';

  @override
  String get shufflePickStartOver => 'شروع مجدد';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'پیشنهاد $current از $totalString مورد منطبق',
      one: 'پیشنهاد $current از 1 مورد منطبق',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'سایر گزینه‌های مناسب';

  @override
  String get shufflePickInProgress => 'در حال تماشا';

  @override
  String get shufflePickNothing => 'موردی برای انتخاب وجود ندارد';

  @override
  String get shufflePickLoadFailed => 'بارگذاری از سرور ممکن نشد.';

  @override
  String get subtitleSyncTitle => 'همگام‌سازی با صدا';

  @override
  String get subtitleSyncAction => 'همگام‌سازی';

  @override
  String get subtitleSyncReset => 'بازنشانی زمان‌بندی';

  @override
  String get subtitleSyncOriginalTiming => 'زمان‌بندی اصلی';

  @override
  String get subtitleSyncHint =>
      'سرور صدا را تحلیل می‌کند و زمان‌بندی زیرنویس را با آن هماهنگ می‌کند. این کار در ویدیوهای طولانی ممکن است چند دقیقه طول بکشد.';

  @override
  String get subtitleSyncQueued => 'در انتظار سرور';

  @override
  String get subtitleSyncAnalyzing => 'در حال گوش دادن به صدا';

  @override
  String get subtitleSyncMatching => 'در حال تطبیق زیرنویس';

  @override
  String get subtitleSyncAlreadySynced => 'زیرنویس هم‌اکنون با صدا هماهنگ است.';

  @override
  String get subtitleSyncNoMatch =>
      'این زیرنویس با صدا مطابقت ندارد. احتمالاً متعلق به نسخه دیگری است.';

  @override
  String get subtitleSyncNoAudio => 'سرور قادر به خواندن صدای این ویدیو نیست.';

  @override
  String get subtitleSyncUnavailable =>
      'سرور در حال حاضر نمی‌تواند زیرنویس را همگام‌سازی کند. بعداً دوباره تلاش کنید.';

  @override
  String get subtitleSyncChanged =>
      'زیرنویس هنگام همگام‌سازی تغییر کرد. دوباره تلاش کنید.';

  @override
  String get subtitleSyncFailed => 'همگام‌سازی زیرنویس انجام نشد.';

  @override
  String get subtitleSyncResetDone => 'زمان‌بندی اصلی بازیابی شد.';

  @override
  String get subtitleSyncError => 'دسترسی به همگام‌سازی زیرنویس سرور ممکن نشد.';

  @override
  String get subtitleSyncForbidden =>
      'این حساب امکان همگام‌سازی زیرنویس را ندارد.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'همگام‌سازی شد ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'سرور هنوز در حال همگام‌سازی است. زمان‌بندی جدید هنگام بارگذاری بعدی زیرنویس نمایش داده می‌شود.';

  @override
  String get favoriteMoviesRow => 'فیلم‌های مورد علاقه';

  @override
  String get favoriteSeriesRow => 'سریال‌های مورد علاقه';

  @override
  String get favoriteEpisodesRow => 'قسمت‌های مورد علاقه';

  @override
  String get favoritePeopleRow => 'افراد مورد علاقه';

  @override
  String get favoriteArtistsRow => 'هنرمندان مورد علاقه';

  @override
  String get favoriteMusicVideosRow => 'موزیک‌ویدیوهای مورد علاقه';

  @override
  String get favoriteAlbumsRow => 'آلبوم‌های مورد علاقه';

  @override
  String get favoriteSongsRow => 'آهنگ‌های مورد علاقه';

  @override
  String get imdbListsTitle => 'فهرست‌های IMDb';

  @override
  String get imdbListsSubtitle => 'مرتب‌سازی ردیف‌های جداول IMDb.';

  @override
  String get tmdbListsTitle => 'فهرست‌های TMDB';

  @override
  String get tmdbListsSubtitle => 'مرتب‌سازی ردیف‌های جداول TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'برای استفاده از این قابلیت، کلید TMDB API باید در تنظیمات Moonbase پیکربندی شود.';

  @override
  String get seerrRowsTitle => 'ردیف‌های Seerr';

  @override
  String get seerrRowsSubtitle => 'پیکربندی ردیف‌های کاوش Seerr.';

  @override
  String get customRowsTitle => 'ردیف‌های سفارشی';

  @override
  String get customRowsSubtitle =>
      'پیشرفته: ردیف‌های سفارشی صفحه خانه را از منابع مختلف پیکربندی کنید.';

  @override
  String get mediaTypeBadgesTitle => 'برچسب‌های نوع رسانه';

  @override
  String get mediaTypeBadgesSubtitle =>
      'نمایش برچسب‌های فیلم / سریال روی کارت‌های ردیف‌های خارجی صفحه خانه';

  @override
  String get refreshCustomRowsTitle => 'تازه‌سازی ردیف‌های سفارشی';

  @override
  String get refreshCustomRowsSubtitle =>
      'به‌روزرسانی کامل و اجباری حافظه پنهان ردیف‌های سفارشی.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'در حال تازه‌سازی ردیف‌های سفارشی';

  @override
  String get refreshCustomRowsProgressBody =>
      'در حال تازه‌سازی ردیف‌های سفارشی و به‌روزرسانی حافظه پنهان آن‌ها...';

  @override
  String get refreshCustomRowsDone => 'ردیف‌های سفارشی تازه‌سازی شد.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'تازه‌سازی ردیف‌های سفارشی ناموفق بود: $detail';
  }

  @override
  String get rewatchRowTitle => 'تماشای دوباره';

  @override
  String get displayRewatchRow => 'نمایش ردیف تماشای مجدد';

  @override
  String get displayRewatchRowSubtitle =>
      'نمایش ردیف تماشای مجدد در بخش‌های خانه.';

  @override
  String get rewatchSortDescription =>
      'انتخاب روش مرتب‌سازی برای موارد تکمیل‌شده';

  @override
  String get rewatchSortRecentlyWatched => 'تماشاشده‌های اخیر';

  @override
  String get rewatchSortRandom => 'تصادفی';

  @override
  String get rewatchIncludeMovies => 'شامل فیلم‌ها';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'نمایش فیلم‌های تماشاشده در ردیف تماشای مجدد';

  @override
  String get rewatchIncludeShows => 'شامل سریال‌ها';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'نمایش سریال‌های تماشاشده در ردیف تماشای مجدد';

  @override
  String get rewatchIncludeCollections => 'شامل مجموعه‌ها';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'نمایش مجموعه‌های تماشاشده در ردیف تماشای مجدد';

  @override
  String get homeRowKindCollections => 'ردیف مجموعه‌ها';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'ردیف مجموعه‌ها از $server';
  }

  @override
  String get homeRowKindGenres => 'ردیف ژانرها';

  @override
  String get homeRowKindPlaylists => 'ردیف فهرست‌های پخش';

  @override
  String get homeRowKindAudio => 'ردیف صوتی';

  @override
  String get stillWatchingPromptDescription =>
      'نمایش اعلان ادامه تماشا پس از X قسمت پیاپی.';

  @override
  String get audioRedetectTitle => 'تشخیص مجدد و اعمال تنظیمات پیشنهادی';

  @override
  String get audioRedetectSubtitle =>
      'اجرای مجدد تشخیص صدا و بازنشانی به تنظیمات پیشنهادی.';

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
