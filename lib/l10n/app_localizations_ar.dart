// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'حشو';

  @override
  String get animeMarkerMixed => 'مختلط';

  @override
  String get animeMarkerAnimeCanon => 'قصة الأنمي';

  @override
  String get animeMarkerMangaCanon => 'قصة المانغا';

  @override
  String get animeMarkerSubbed => 'مترجم';

  @override
  String get animeMarkerDubbed => 'مدبلج';

  @override
  String get animeMarkerSubbedAndDubbed => 'مترجم/مدبلج';

  @override
  String get animeMarkerSubbedShort => 'مترجم';

  @override
  String get animeMarkerDubbedShort => 'مدبلج';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'مترجم/مدبلج';

  @override
  String get animeMarkerPending => 'قيد الانتظار';

  @override
  String get animeMarkerRecap => 'ملخص';

  @override
  String get interfaceLanguage => 'لغة الواجهة';

  @override
  String get systemLanguageDefault => 'لغة النظام الافتراضية';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signingIn => 'جارٍ تسجيل الدخول...';

  @override
  String get empty => 'فارغ';

  @override
  String connectingToServer(String serverName) {
    return 'جارٍ الاتصال بـ $serverName';
  }

  @override
  String get quickConnect => 'الاتصال السريع';

  @override
  String get password => 'كلمة المرور';

  @override
  String get username => 'اسم المستخدم';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get quickConnectInstruction =>
      'أدخل هذا الرمز في لوحة تحكم الويب الخاصة بخادمك:';

  @override
  String get quickConnectScanHint =>
      'أو امسح هذا الرمز بهاتف مسجَّل عليه الدخول إلى خادمك';

  @override
  String get quickConnectTapOrScanHint =>
      'اضغط للموافقة عبر المتصفح، أو امسح الرمز بجهاز آخر';

  @override
  String get timesUpTitle => 'انتهى الوقت';

  @override
  String get timesUpMessage => 'هذا الحساب غير متاح حاليًا.';

  @override
  String timesUpMessageNamed(String name) {
    return 'حساب $name غير متاح حاليًا.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'العودة بعد $minutes دقيقة',
      many: 'العودة بعد $minutes دقيقة',
      few: 'العودة بعد $minutes دقائق',
      two: 'العودة بعد دقيقتين',
      one: 'العودة بعد دقيقة واحدة',
      zero: 'العودة خلال لحظات',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'يمكنك استخدامه مجددًا اليوم الساعة $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'يمكنك استخدامه مجددًا غدًا الساعة $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'يمكنك استخدامه مجددًا في $day الساعة $time.';
  }

  @override
  String get waitingForAuthorization => 'بانتظار التفويض...';

  @override
  String get back => 'رجوع';

  @override
  String get serverUnavailable => 'الخادم غير متاح';

  @override
  String get loginFailed => 'فشل تسجيل الدخول';

  @override
  String get loginForbidden =>
      'يتعذّر تسجيل الدخول بهذا الحساب حاليًا. قد يكون خارج الساعات المسموح بها أو مقفلًا أو معطّلًا. حاول مرة أخرى لاحقًا أو تواصل مع المسؤول.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'الاتصال السريع غير متاح: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'الاتصال السريع غير متاح ($status): $detail';
  }

  @override
  String get whosWatching => 'من يشاهد؟';

  @override
  String get signedInOnThisDevice => 'تم تسجيل الدخول على هذا الجهاز';

  @override
  String get pinRequired => 'رمز PIN مطلوب';

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';

  @override
  String continueAsUser(String name) {
    return 'المتابعة باسم $name';
  }

  @override
  String switchToUser(String name) {
    return 'التبديل إلى $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'تم تسجيل الدخول باسم $user على $server';
  }

  @override
  String get accountActive => 'نشط';

  @override
  String get profilePictureChange => 'تغيير الصورة';

  @override
  String get profilePictureRemove => 'إزالة الصورة';

  @override
  String get profilePictureEditHint => 'تغيير صورة الملف الشخصي';

  @override
  String profilePictureUnsupported(String server) {
    return 'لا يمكن استخدام هذه الصورة للملف الشخصي على $server';
  }

  @override
  String get profilePictureFailed => 'تعذّر تحديث صورة الملف الشخصي';

  @override
  String get avatarPickerTitle => 'اختر صورة رمزية';

  @override
  String get avatarPickerSubtitle =>
      'ستُعيَّن هذه الصورة لملفك الشخصي على هذا الخادم.';

  @override
  String get avatarPickerPeople => 'الأشخاص';

  @override
  String get avatarPickerAnimals => 'الحيوانات';

  @override
  String get avatarPickerUse => 'استخدام هذه الصورة الرمزية';

  @override
  String get avatarPickerUpdated => 'تم تحديث صورة الملف الشخصي';

  @override
  String get avatarPickerUploadPhoto => 'رفع صورة';

  @override
  String get avatarPickerNow => 'الحالية';

  @override
  String get avatarPickerNew => 'الجديدة';

  @override
  String get avatarPickerYourPicture => 'صورتك الحالية';

  @override
  String get avatarPickerKeepCurrent => 'الاحتفاظ بصورتك الحالية';

  @override
  String get addUser => 'إضافة مستخدم';

  @override
  String get selectServer => 'اختيار الخادم';

  @override
  String appVersionFooter(String version) {
    return 'إصدار Moonfin $version';
  }

  @override
  String get savedServers => 'الخوادم المحفوظة';

  @override
  String get discoveredServers => 'الخوادم المكتشفة';

  @override
  String get noneFound => 'لم يُعثر على خوادم';

  @override
  String get unableToConnectToServer => 'تعذّر الاتصال بالخادم';

  @override
  String get addServer => 'إضافة خادم';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'إزالة الخادم';

  @override
  String removeServerConfirmation(String serverName) {
    return 'هل تريد إزالة \"$serverName\" من خوادمك؟';
  }

  @override
  String get cancel => 'إلغاء';

  @override
  String get remove => 'إزالة';

  @override
  String get connectToServer => 'الاتصال بالخادم';

  @override
  String get serverAddress => 'عنوان الخادم';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'اتصال';

  @override
  String get secureStorageUnavailable => 'التخزين الآمن غير متاح';

  @override
  String get secureStorageUnavailableMessage =>
      'تعذّر على Moonfin الوصول إلى سلسلة مفاتيح النظام. يمكنك متابعة تسجيل الدخول، لكن قد لا يكون التخزين الآمن لرمز الدخول متاحًا حتى إلغاء قفل سلسلة المفاتيح.';

  @override
  String get ok => 'موافق';

  @override
  String get settingsAppearanceTheme => 'سمة التطبيق';

  @override
  String get detailScreenStyle => 'نمط شاشة التفاصيل';

  @override
  String get detailScreenStyleSubtitle =>
      'طريقة عرض الفيلم أو المسلسل عند فتحه.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'يُستخدم للموسيقى والكتب وقوائم التشغيل ما دام تخطيط $themeName مفعّلًا';
  }

  @override
  String get detailScreenStyleMoonfin => 'كلاسيكي';

  @override
  String get detailScreenStyleModern => 'عصري';

  @override
  String get detailScreenStyleSpotlight => 'الأبرز';

  @override
  String get spotlightMoreActions => 'المزيد من الإجراءات';

  @override
  String get spotlightCastCrewStudios => 'طاقم التمثيل والعمل والاستوديوهات';

  @override
  String get spotlightChaptersExtras => 'الفصول والمحتوى الإضافي';

  @override
  String get spotlightFileDetails => 'تفاصيل الملف';

  @override
  String get spotlightSimilarRecommendations => 'الأعمال المشابهة والتوصيات';

  @override
  String get spotlightSeasonsEpisodes => 'المواسم والحلقات';

  @override
  String get spotlightMoreEpisodes => 'المزيد من الحلقات';

  @override
  String get spotlightFilmography => 'قائمة الأعمال';

  @override
  String get spotlightCollectionsCard => 'المجموعات';

  @override
  String get spotlightPlaylistOrder => 'ترتيب قائمة التشغيل';

  @override
  String get spotlightMoviesAndShows => 'الأفلام والمسلسلات';

  @override
  String get spotlightSimilarSeerr => 'أعمال مشابهة (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'التوصيات (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شخص',
      many: '$count شخصًا',
      few: '$count أشخاص',
      two: 'شخصان',
      one: 'شخص واحد',
      zero: 'لا يوجد أشخاص',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حقيقة',
      many: '$count حقيقة',
      few: '$count حقائق',
      two: 'حقيقتان',
      one: 'حقيقة واحدة',
      zero: 'لا توجد حقائق',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وسم',
      many: '$count وسمًا',
      few: '$count وسوم',
      two: 'وسمان',
      one: 'وسم واحد',
      zero: 'لا توجد وسوم',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count استوديو',
      many: '$count استوديو',
      few: '$count استوديوهات',
      two: 'استوديوهان',
      one: 'استوديو واحد',
      zero: 'لا توجد استوديوهات',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فصل',
      many: '$count فصلًا',
      few: '$count فصول',
      two: 'فصلان',
      one: 'فصل واحد',
      zero: 'لا توجد فصول',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محتوى إضافي',
      many: '$count محتوًى إضافيًا',
      few: '$count محتويات إضافية',
      two: 'محتويان إضافيان',
      one: 'محتوى إضافي واحد',
      zero: 'لا توجد محتويات إضافية',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موسم',
      many: '$count موسمًا',
      few: '$count مواسم',
      two: 'موسمان',
      one: 'موسم واحد',
      zero: 'لا توجد مواسم',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حلقة',
      many: '$count حلقة',
      few: '$count حلقات',
      two: 'حلقتان',
      one: 'حلقة واحدة',
      zero: 'لا توجد حلقات',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فيلم',
      many: '$count فيلمًا',
      few: '$count أفلام',
      two: 'فيلمان',
      one: 'فيلم واحد',
      zero: 'لا توجد أفلام',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مسلسل',
      many: '$count مسلسلًا',
      few: '$count مسلسلات',
      two: 'مسلسلان',
      one: 'مسلسل واحد',
      zero: 'لا توجد مسلسلات',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مسار',
      many: '$count مسارًا',
      few: '$count مسارات',
      two: 'مساران',
      one: 'مسار واحد',
      zero: 'لا توجد مسارات',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ألبوم',
      many: '$count ألبومًا',
      few: '$count ألبومات',
      two: 'ألبومان',
      one: 'ألبوم واحد',
      zero: 'لا توجد ألبومات',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجموعة',
      many: '$count مجموعة',
      few: '$count مجموعات',
      two: 'مجموعتان',
      one: 'مجموعة واحدة',
      zero: 'لا توجد مجموعات',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عمل',
      many: '$count عملًا',
      few: '$count أعمال',
      two: 'عملان',
      one: 'عمل واحد',
      zero: 'لا توجد أعمال',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'نوفو';

  @override
  String get detailScreenStyleMinimalist => 'بسيط';

  @override
  String get detailScreenStyleStage => 'المسرح';

  @override
  String get detailScreenStylePremiere => 'العرض الأول';

  @override
  String get detailScreenStyleQuickLook => 'نظرة سريعة';

  @override
  String get detailScreenStyleFrost => 'صقيع';

  @override
  String get detailScreenStyleMarquee => 'عرض بارز';

  @override
  String get quickLookOpenFullPage => 'فتح الصفحة الكاملة';

  @override
  String get quickLookBackToClose => 'رجوع للإغلاق';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played من $total';
  }

  @override
  String get expandedTabs => 'تبويبات موسّعة';

  @override
  String get expandedTabsSubtitle =>
      'عرض محتوى التبويب تلقائيًا أثناء تصفح التبويبات. عطّل هذا الخيار لفتح كل تبويب وإغلاقه يدويًا.';

  @override
  String get showTechnicalDetails => 'إظهار التفاصيل التقنية';

  @override
  String get showTechnicalDetailsSubtitle =>
      'إظهار معلومات الترميز والدقة والبث في ملخص البانر';

  @override
  String get detailShowFullDate => 'إظهار التاريخ الكامل';

  @override
  String get detailShowFullDateSubtitle =>
      'إظهار تاريخ الإصدار أو العرض كاملًا بدلًا من السنة فقط في صفحات التفاصيل';

  @override
  String get recommendationSystem => 'نظام التوصيات';

  @override
  String get recommendationSystemSubtitle =>
      'استخدم خوارزمية «توصيات Moonfin» للمكتبة المحلية، أو «توصيات الخادم» من خادم الوسائط لديك، أو مقاييس التشابه من TMDb عبر الإنترنت. ملاحظة: تتطلب التوصيات عبر الإنترنت التكامل مع Seerr.';

  @override
  String get recommendationSystemMoonfin => 'توصيات Moonfin';

  @override
  String get recommendationSystemJellyfin => 'توصيات الخادم';

  @override
  String get recommendationSystemTmdb => 'تشابه TMDb';

  @override
  String get recommendationSystemHybrid => 'هجين';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'تطبيق حد التصنيف العمري على التوصيات';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'تقييد نتائج «توصيات Moonfin» وفق التصنيف العمري للمحتوى المعني';

  @override
  String get interfaceStyle => 'نمط الواجهة';

  @override
  String get interfaceStyleSubtitle =>
      'يتوافق النمط التلقائي مع جهازك. اختر Apple أو Material لفرض مظهر محدد.';

  @override
  String get appIcon => 'أيقونة التطبيق';

  @override
  String get appIconClassic => 'كلاسيكي';

  @override
  String get appIconDeepSea => 'أعماق البحر';

  @override
  String get appIconPearl => 'لؤلؤ';

  @override
  String get appIconAurora => 'الشفق القطبي';

  @override
  String get appIconDusk => 'غسق';

  @override
  String get appIconEmber => 'جمر';

  @override
  String get appIconLagoon => 'بحيرة مرجانية';

  @override
  String get appIconGilded => 'مذهّب';

  @override
  String get appIconNeon => 'نيون';

  @override
  String get appIconGraphite => 'غرافيت';

  @override
  String get appIconBlossom => 'زهر';

  @override
  String get appIconStarlight => 'ضوء النجوم';

  @override
  String get appIconAndroidCloses =>
      'سيُغلق Moonfin لتغيير أيقونته. أعد فتحه من الأيقونة الجديدة.';

  @override
  String get interfaceStyleAutomatic => 'تلقائي';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'تخطيط الواجهة';

  @override
  String get interfaceLayoutSubtitle =>
      'تجاوز التخطيط المكتشف عند التعرّف خطأً على هذا الجهاز. أعد تشغيل Moonfin لتطبيق التغييرات.';

  @override
  String get interfaceLayoutAutomatic => 'تلقائي';

  @override
  String get interfaceLayoutTv => 'تلفزيون';

  @override
  String get interfaceLayoutDesktop => 'سطح المكتب';

  @override
  String get interfaceLayoutPhone => 'الهاتف';

  @override
  String get glassQuality => 'جودة التأثير الزجاجي';

  @override
  String get oledMode => 'وضع OLED';

  @override
  String get oledModeSubtitle =>
      'تعميق اللون الأسود وإثراء الأعمال الفنية. مثالي لشاشات OLED.';

  @override
  String get oledModeSubtle => 'خفيف';

  @override
  String get oledModeVivid => 'زاهٍ';

  @override
  String get glassQualitySubtitle =>
      'يختار الوضع التلقائي أفضل تأثير زجاجي لهذا الجهاز. يفرض الوضع الكامل ضبابية حقيقية، في حين يستخدم الوضع المخفّض تأثيرًا زجاجيًا خفيفًا يوفّر طاقة GPU.';

  @override
  String get glassQualityAuto => 'تلقائي';

  @override
  String get glassQualityFull => 'كامل';

  @override
  String get glassQualityReduced => 'مخفّض';

  @override
  String get performanceMode => 'الأداء';

  @override
  String get performanceModeSubtitle =>
      'يقيّم الوضع التلقائي قدرات هذا الجهاز ويخفّف استهلاك الموارد على الأجهزة ذات الذاكرة المحدودة، فيحتفظ بعدد أقل من الصور في الذاكرة ويُبقي العروض التشويقية صورًا ثابتة. يسري التغيير بالكامل عند التشغيل التالي.';

  @override
  String get performanceModeAuto => 'تلقائي';

  @override
  String get performanceModeStandard => 'قياسي';

  @override
  String get performanceModeReduced => 'مخفّض';

  @override
  String get rendererMode => 'محرّك العرض';

  @override
  String get rendererModeSubtitle =>
      'يستخدم الوضع التلقائي Impeller على الأجهزة التي تشغّله معالجاتها الرسومية بسلاسة، وSkia على بقية الأجهزة. اختر Skia إذا لاحظت خللًا في عرض الحركات أو الفيديو. يسري التغيير عند التشغيل التالي.';

  @override
  String get rendererModeAuto => 'تلقائي';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'متوقف لأن وضع الأداء مضبوط على «مخفّض» لهذا الجهاز';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'طبّق سمة مخصصة بالكامل وبدّل بين واجهة مستخدم مستوحاة من Apple أو Material.';

  @override
  String get customThemeTitle => 'السمة المخصصة';

  @override
  String get customThemeSubtitle =>
      'تغيّر السمات المخصصة العناصر المرئية في Moonfin. اختر من هذه الخيارات ما يناسب ذوقك.';

  @override
  String get keyboardStyle => 'نمط لوحة المفاتيح';

  @override
  String get keyboardStyleDescription =>
      'يستخدم خيار «النظام» لوحة مفاتيح التلفاز نفسه، ويمثّل «كلاسيكي» لوحة مفاتيح Moonfin الأصلية، ويأتي «زجاجي» بلوحة ضبابية شبه شفافة ومفاتيح أكبر. أمّا «مثبّت بالأسفل» فيملأ أسفل الشاشة ويعرض ما تكتبه فوق المفاتيح.';

  @override
  String get keyboardStyleNative => 'النظام';

  @override
  String get keyboardStyleClassic => 'كلاسيكي';

  @override
  String get keyboardStyleGlass => 'زجاجي';

  @override
  String get keyboardStyleDocked => 'مثبّت';

  @override
  String get keyboardSpace => 'مسافة';

  @override
  String get keyboardHoldForAccents => 'اضغط مطولًا لعرض الحروف ذات العلامات';

  @override
  String get keyboardClose => 'إغلاق';

  @override
  String get controller => 'يد التحكم';

  @override
  String get gamepadNavigation => 'التنقل بيد التحكم';

  @override
  String get gamepadNavigationDescription =>
      'السماح ليد تحكم متصلة بالتنقل بين العناصر وتحديدها';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle => 'مظهر Moonfin الافتراضي الأصلي والبسيط.';

  @override
  String get themeNeonPulse => 'نبض النيون';

  @override
  String get themeNeonPulseSubtitle =>
      'تصميم Synthwave بتوهّج أرجواني فاقع ونصوص سماوية وتباين أقوى لعناصر الواجهة';

  @override
  String get themeGlass => 'زجاجي';

  @override
  String get themeGlassSubtitle =>
      'تصميم زجاجي سائل بخلفية متدرّجة متحرّكة وأسطح مصنفرة ولمسة زرقاء بأسلوب Apple';

  @override
  String get theme8BitHero => 'بطل 8 بت';

  @override
  String get theme8BitHeroSubtitle =>
      'تصميم بكسل كلاسيكي بلوحة ألوان جريئة وحدود مربّعة وظلال حادة وخط بكسلي';

  @override
  String get embyConnectSignInSubtitle => 'تسجيل الدخول بحسابك في Emby Connect';

  @override
  String get emailOrUsername => 'البريد الإلكتروني أو اسم المستخدم';

  @override
  String get selectAServer => 'اختيار خادم';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get noLinkedServers => 'لا توجد خوادم مرتبطة بحساب Emby Connect هذا';

  @override
  String get invalidEmbyConnectCredentials =>
      'بيانات دخول Emby Connect غير صالحة';

  @override
  String get invalidEmbyConnectLogin =>
      'اسم مستخدم Emby Connect أو كلمة مروره غير صحيحة';

  @override
  String get embyConnectExchangeNotSupported =>
      'لا يدعم الخادم تبادل بيانات Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'حدث خطأ في الشبكة أثناء الاتصال بـ Emby Connect أو بالخادم المحدد';

  @override
  String get signInWithPlex => 'تسجيل الدخول باستخدام Plex';

  @override
  String get plexLinkInstructions =>
      'انتقل إلى plex.tv/link على أي جهاز وأدخل هذا الرمز';

  @override
  String get plexOpenLink => 'فتح plex.tv/link';

  @override
  String get plexWaitingForApproval => 'بانتظار موافقتك على الرمز...';

  @override
  String get plexSignInWithPassword => 'تسجيل الدخول بكلمة مرور';

  @override
  String get plexVerificationCode => 'رمز التحقق';

  @override
  String get plexNoServers => 'لم يتم العثور على خوادم Plex في هذا الحساب';

  @override
  String get loadingLinkedServers => 'جارٍ تحميل الخوادم المرتبطة...';

  @override
  String get connectingToServerEllipsis => 'جارٍ الاتصال بالخادم...';

  @override
  String get noReachableAddress => 'لم يُقدَّم عنوان يمكن الوصول إليه';

  @override
  String get invalidServerExchangeResponse =>
      'استجابة غير صالحة من نقطة نهاية تبادل البيانات في الخادم';

  @override
  String unableToConnectTo(String target) {
    return 'تعذّر الاتصال بـ $target';
  }

  @override
  String get exitApp => 'هل تريد الخروج من Moonfin؟';

  @override
  String get exitAppConfirmation => 'هل تريد بالتأكيد الخروج؟';

  @override
  String get exit => 'خروج';

  @override
  String get gameMenu => 'القائمة';

  @override
  String get gamePaused => 'متوقف مؤقتًا';

  @override
  String get gameSaveState => 'حفظ الحالة';

  @override
  String get games => 'الألعاب';

  @override
  String get gameLoadState => 'تحميل الحالة';

  @override
  String get gameFastForward => 'تقديم سريع';

  @override
  String get gameOrientation => 'اتجاه شاشة اللعب';

  @override
  String get gameOrientationSubtitle => 'اتجاه الشاشة أثناء اللعب';

  @override
  String get landscape => 'أفقي';

  @override
  String get portrait => 'عمودي';

  @override
  String get gameEmulatorSettings => 'إعدادات المحاكي';

  @override
  String get gameNoCoreOptions =>
      'لا تتوفّر خيارات قابلة للتعديل في هذه النواة.';

  @override
  String get gameHoldToOpenMenu => 'اضغط مطوّلًا لفتح القائمة';

  @override
  String get gameKeepPlaying => 'متابعة اللعب';

  @override
  String get gameSaveAndExit => 'حفظ وخروج';

  @override
  String get gameExitGame => 'الخروج من اللعبة';

  @override
  String get gameSavingBeforeExit => 'جارٍ الحفظ…';

  @override
  String get gameSaveFailedStillPlaying =>
      'تعذّر حفظ الحالة. لا يزال اللعب مستمرًا.';

  @override
  String get gamePlaybackUnsupported =>
      'لا يدعم هذا الجهاز تشغيل الألعاب حتى الآن.';

  @override
  String get noHomeRowsLoaded => 'تعذّر تحميل صفوف الرئيسية';

  @override
  String get noHomeRowsHint => 'جرّب التحديث أو تقليل أقسام الرئيسية النشطة.';

  @override
  String get retryHomeRows => 'إعادة محاولة تحميل صفوف الرئيسية';

  @override
  String get guide => 'دليل القنوات';

  @override
  String get recordings => 'التسجيلات';

  @override
  String get schedule => 'الجدول الزمني';

  @override
  String get series => 'المسلسلات';

  @override
  String get noItemsFound => 'لم يُعثر على عناصر';

  @override
  String get home => 'الرئيسية';

  @override
  String get browseAll => 'تصفح الكل';

  @override
  String get genres => 'التصنيفات';

  @override
  String get collectionPlaceholder => 'ستظهر عناصر المجموعة هنا';

  @override
  String get browseByLetter => 'التصفح حسب الحرف';

  @override
  String get alphabeticalBrowsePlaceholder => 'سيظهر التصفح الأبجدي هنا';

  @override
  String get suggestions => 'الاقتراحات';

  @override
  String get suggestionsPlaceholder => 'ستظهر العناصر المقترحة هنا';

  @override
  String get failedToLoadLibraries => 'فشل تحميل المكتبات';

  @override
  String get noLibrariesFound => 'لم يُعثر على مكتبات';

  @override
  String get library => 'المكتبة';

  @override
  String get displaySettings => 'إعدادات العرض';

  @override
  String get allGenres => 'كل التصنيفات';

  @override
  String get noGenresFound => 'لم يُعثر على تصنيفات';

  @override
  String failedToLoadFolderError(String error) {
    return 'فشل تحميل المجلد: $error';
  }

  @override
  String get thisFolderIsEmpty => 'هذا المجلد فارغ';

  @override
  String itemCountLabel(int count) {
    return 'العناصر: $count';
  }

  @override
  String get failedToLoadFavorites => 'فشل تحميل المفضلة';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get noFavoritesYet => 'لا توجد عناصر في المفضلة بعد';

  @override
  String get favorites => 'المفضلة';

  @override
  String totalCountItems(int count) {
    return '$count من العناصر';
  }

  @override
  String get continuing => 'مستمر';

  @override
  String get ended => 'انتهى';

  @override
  String get seriesStatusUnreleased => 'لم يُعرَض بعد';

  @override
  String get sortAndFilter => 'فرز وتصفية';

  @override
  String get type => 'النوع';

  @override
  String get sortBy => 'فرز حسب';

  @override
  String get display => 'عرض';

  @override
  String get imageType => 'نوع الصورة';

  @override
  String get posterSize => 'حجم الملصق';

  @override
  String get small => 'صغير';

  @override
  String get medium => 'متوسط';

  @override
  String get large => 'كبير';

  @override
  String get extraLarge => 'كبير جدًا';

  @override
  String get uiScaleGrandparents => 'لكبار السن';

  @override
  String get uiScaleGreatGrandparents => 'آباء الأجداد';

  @override
  String get scrollDirection => 'اتجاه التمرير';

  @override
  String get scrollDirectionVertical => 'عمودي';

  @override
  String get scrollDirectionHorizontal => 'أفقي';

  @override
  String libraryGenresTitle(String name) {
    return '$name — التصنيفات';
  }

  @override
  String get views => 'طرق العرض';

  @override
  String get albums => 'الألبومات';

  @override
  String get albumArtists => 'فنانو الألبوم';

  @override
  String get artists => 'الفنانون';

  @override
  String get bookmarks => 'الإشارات المرجعية';

  @override
  String get noSavedBookmarks =>
      'لا توجد إشارات مرجعية محفوظة لهذا العنوان بعد.';

  @override
  String get openBook => 'فتح الكتاب';

  @override
  String get chapter => 'فصل';

  @override
  String get page => 'صفحة';

  @override
  String get bookmark => 'إشارة مرجعية';

  @override
  String get justNow => 'الآن';

  @override
  String minutesAgo(int count) {
    return 'منذ $count د';
  }

  @override
  String hoursAgo(int count) {
    return 'منذ $count س';
  }

  @override
  String daysAgo(int count) {
    return 'منذ $count ي';
  }

  @override
  String get discoverySubjects => 'موضوعات الاستكشاف';

  @override
  String get apply => 'تطبيق';

  @override
  String get openLink => 'فتح الرابط';

  @override
  String get scanWithYourPhone => 'امسح الرمز بهاتفك';

  @override
  String get audiobookGenres => 'تصنيفات الكتب الصوتية';

  @override
  String get scrollLeft => 'التمرير إلى اليسار';

  @override
  String get scrollRight => 'التمرير إلى اليمين';

  @override
  String get scrollToTop => 'التمرير إلى الأعلى';

  @override
  String get couldNotLoadGenre => 'تعذّر تحميل هذا التصنيف حاليًا.';

  @override
  String get continueReading => 'متابعة القراءة';

  @override
  String get savedHighlights => 'المقاطع المميّزة المحفوظة';

  @override
  String get continueListening => 'متابعة الاستماع';

  @override
  String get listen => 'استماع';

  @override
  String get resume => 'استئناف';

  @override
  String get failedToLoadLibrary => 'فشل تحميل المكتبة';

  @override
  String get popularNow => 'الرائج الآن';

  @override
  String get savedForLater => 'المحفوظ لوقت لاحق';

  @override
  String get topListens => 'الأكثر استماعًا';

  @override
  String get unreadDiscoveries => 'اكتشافات لم تقرأها بعد';

  @override
  String get pickUpAgain => 'أكمل ما بدأته';

  @override
  String get bookHighlightsDescription =>
      'كتبك المفضّلة أو التي تتضمن مقاطع مميّزة أو تقدمًا في القراءة.';

  @override
  String get handPickedFromLibrary => 'منتقاة بعناية من مكتبتك.';

  @override
  String get handPickedFromListeningQueue =>
      'منتقاة بعناية من قائمة انتظار الاستماع لديك.';

  @override
  String get booksWithHighlights =>
      'الكتب المفضّلة أو التي تتضمن مقاطع مميّزة أو تقدمًا في القراءة.';

  @override
  String get jumpBackNarration =>
      'عُد إلى السرد الصوتي مباشرة دون البحث عن موضع توقفك.';

  @override
  String get unreadBooksReady => 'كتب غير مقروءة جاهزة لساعتك الهادئة المقبلة.';

  @override
  String get quickAccessFavorites =>
      'وصول سريع إلى الكتب التي تعود إليها باستمرار.';

  @override
  String get searchAudiobooks => 'بحث في الكتب الصوتية';

  @override
  String get searchYourLibrary => 'ابحث في مكتبتك';

  @override
  String get pickUpStory => 'تابع القصة من حيث توقفت';

  @override
  String get savedPlacesChapters => 'مواضعك المحفوظة والفصول غير المكتملة';

  @override
  String authorsCount(int count) {
    return 'المؤلفون: $count';
  }

  @override
  String genresCount(int count) {
    return 'التصنيفات: $count';
  }

  @override
  String percentCompleted(int percent) {
    return 'اكتمل $percent%';
  }

  @override
  String get readyWhenYouAre => 'جاهز وقتما تشاء';

  @override
  String get details => 'التفاصيل';

  @override
  String get listeningRoom => 'غرفة الاستماع';

  @override
  String get bookmarksAndProgress => 'الإشارات المرجعية والتقدم';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count من العناوين مرتبة لتجربة تصفح تركّز على القراءة.';
  }

  @override
  String get titles => 'العناوين';

  @override
  String get allTitles => 'كل العناوين';

  @override
  String get authors => 'المؤلفون';

  @override
  String get browseByAuthor => 'تصفح حسب المؤلف';

  @override
  String get browseByGenre => 'تصفح حسب التصنيف';

  @override
  String get discover => 'استكشاف';

  @override
  String get noBookmarkedItems => 'لا توجد عناصر محفوظة بإشارة مرجعية بعد';

  @override
  String get nothingMatchesSection =>
      'لا يوجد محتوى يطابق هذا القسم بعد. جرّب تبويبًا آخر أو عُد بعد اكتمال مزامنة المكتبة.';

  @override
  String get audiobooks => 'الكتب الصوتية';

  @override
  String noLabelFound(String label) {
    return 'لم يُعثر على $label';
  }

  @override
  String get folder => 'مجلد';

  @override
  String get filters => 'المرشحات';

  @override
  String get readingStatus => 'حالة القراءة';

  @override
  String get playedStatus => 'حالة المشاهدة';

  @override
  String get readStatus => 'مقروء';

  @override
  String get watched => 'مُشاهَد';

  @override
  String get unread => 'غير مقروء';

  @override
  String get unwatched => 'غير مُشاهَد';

  @override
  String get seriesStatus => 'حالة المسلسل';

  @override
  String get allLibraries => 'جميع المكتبات';

  @override
  String get books => 'الكتب';

  @override
  String get latestBooks => 'أحدث الكتب';

  @override
  String get latestAudiobooks => 'أحدث الكتب الصوتية';

  @override
  String get latestComics => 'أحدث القصص المصورة';

  @override
  String get comics => 'قصص مصوّرة';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كتاب',
      many: '$count كتابًا',
      few: '$count كتب',
      two: 'كتابان',
      zero: 'لا توجد كتب',
      one: 'كتاب واحد',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'كتاب';

  @override
  String get bookFormatAudiobook => 'كتاب صوتي';

  @override
  String get bookFormatComic => 'قصة مصوّرة';

  @override
  String get noBooksFound => 'لم يُعثر على كتب';

  @override
  String get noBooksFoundDescription =>
      'لا تحتوي هذه المكتبة على أي كتب أو كتب صوتية أو قصص مصورة حتى الآن.';

  @override
  String bookPercentRead(int percent) {
    return 'قُرئ $percent%';
  }

  @override
  String bookTimeLeft(String time) {
    return 'المتبقي $time';
  }

  @override
  String get bookHeroRead => 'قراءة';

  @override
  String get bookHeroListen => 'استماع';

  @override
  String get author => 'المؤلف';

  @override
  String get unknownAuthor => 'مؤلف غير معروف';

  @override
  String get uncategorized => 'غير مصنّف';

  @override
  String get overview => 'نظرة عامة';

  @override
  String get noLibrivoxDescription =>
      'لم يوفّر LibriVox وصفًا لهذا العنوان بعد.';

  @override
  String get readers => 'القرّاء';

  @override
  String get openLinks => 'فتح الروابط';

  @override
  String get librivoxPage => 'صفحة LibriVox';

  @override
  String get internetArchive => 'أرشيف الإنترنت';

  @override
  String get rssFeed => 'خلاصة RSS';

  @override
  String get downloadZip => 'تنزيل ملف ZIP';

  @override
  String sectionCountLabel(int count) {
    return '$count من الأقسام';
  }

  @override
  String firstPublished(int year) {
    return 'نُشر لأول مرة عام $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'لا تتوفر نبذة من Open Library لهذا العنوان بعد.';

  @override
  String get subjects => 'الموضوعات';

  @override
  String get all => 'الكل';

  @override
  String booksCount(int count) {
    return 'الكتب: $count';
  }

  @override
  String get couldNotLoadSubject => 'تعذّر تحميل هذا الموضوع حاليًا.';

  @override
  String get audiobookDetails => 'تفاصيل الكتاب الصوتي';

  @override
  String authorsCountTitle(int count) {
    return 'المؤلفون ($count)';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كتاب صوتي',
      many: '$count كتابًا صوتيًا',
      few: '$count كتب صوتية',
      two: 'كتابان صوتيان',
      zero: 'لا توجد كتب صوتية',
      one: 'كتاب صوتي واحد',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'قائمة المسارات';

  @override
  String get itemListPlaceholder => 'ستظهر قائمة العناصر هنا';

  @override
  String get failedToLoad => 'فشل التحميل';

  @override
  String get delete => 'حذف';

  @override
  String get save => 'حفظ';

  @override
  String get moreLikeThis => 'محتوى مشابه';

  @override
  String get castAndCrew => 'طاقم التمثيل والعمل';

  @override
  String get collection => 'مجموعة';

  @override
  String get episodes => 'الحلقات';

  @override
  String get nextUp => 'التالي';

  @override
  String get seasons => 'المواسم';

  @override
  String get chapters => 'الفصول';

  @override
  String get features => 'المحتويات الإضافية';

  @override
  String get movies => 'أفلام';

  @override
  String get musicVideos => 'فيديوهات موسيقية';

  @override
  String get other => 'أخرى';

  @override
  String get discography => 'الأعمال الموسيقية';

  @override
  String get similarArtists => 'فنانون مشابهون';

  @override
  String get tableOfContents => 'جدول المحتويات';

  @override
  String get tracklist => 'قائمة المسارات';

  @override
  String discNumber(int number) {
    return 'القرص $number';
  }

  @override
  String get biography => 'السيرة الذاتية';

  @override
  String get authorDetails => 'تفاصيل المؤلف';

  @override
  String get noOverviewAvailable => 'لا تتوفر نبذة لهذا العنوان بعد.';

  @override
  String get noBiographyAvailable => 'لا تتوفر سيرة ذاتية لهذا المؤلف.';

  @override
  String get unableToLoadAuthorDetails => 'تعذّر تحميل تفاصيل المؤلف حاليًا.';

  @override
  String published(int year) {
    return 'نُشر عام $year';
  }

  @override
  String get publicationDateUnknown => 'تاريخ النشر غير معروف';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موسم',
      many: '$count موسمًا',
      few: '$count مواسم',
      two: 'موسمان',
      zero: 'لا توجد مواسم',
      one: 'موسم واحد',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'ينتهي الساعة $time';
  }

  @override
  String get items => 'العناصر';

  @override
  String get extras => 'إضافات';

  @override
  String get additionalParts => 'أجزاء إضافية';

  @override
  String get behindTheScenes => 'خلف الكواليس';

  @override
  String get deletedScenes => 'مشاهد محذوفة';

  @override
  String get featurettes => 'مقاطع تعريفية';

  @override
  String get interviews => 'مقابلات';

  @override
  String get scenes => 'المَشاهد';

  @override
  String get shorts => 'أفلام قصيرة';

  @override
  String get trailers => 'العروض التشويقية';

  @override
  String timeRemaining(String time) {
    return 'المتبقي: $time';
  }

  @override
  String endsIn(String time) {
    return 'ينتهي خلال $time';
  }

  @override
  String get view => 'عرض';

  @override
  String get resumeReading => 'استئناف القراءة';

  @override
  String get read => 'قراءة';

  @override
  String resumeFrom(String position) {
    return 'استئناف من $position';
  }

  @override
  String get play => 'تشغيل';

  @override
  String get startOver => 'البدء من جديد';

  @override
  String get restart => 'التشغيل من البداية';

  @override
  String get readOffline => 'قراءة دون اتصال';

  @override
  String get playOffline => 'تشغيل دون اتصال';

  @override
  String get audio => 'الصوت';

  @override
  String get subtitles => 'الترجمة';

  @override
  String get version => 'الإصدار';

  @override
  String get cast => 'بث';

  @override
  String get castMembers => 'طاقم التمثيل';

  @override
  String get trailer => 'العرض التشويقي';

  @override
  String get finished => 'مكتمل';

  @override
  String get favorited => 'في المفضلة';

  @override
  String get favorite => 'إضافة إلى المفضلة';

  @override
  String get playlist => 'قائمة التشغيل';

  @override
  String get downloaded => 'تم التنزيل';

  @override
  String get finalizingDownload => 'جارٍ إتمام التنزيل…';

  @override
  String get queuedDownload => 'في قائمة الانتظار';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر آخر في قائمة الانتظار',
      many: '$count عنصرًا آخر في قائمة الانتظار',
      few: '$count عناصر أخرى في قائمة الانتظار',
      two: 'عنصران آخران في قائمة الانتظار',
      one: 'عنصر آخر في قائمة الانتظار',
      zero: 'لا توجد عناصر أخرى في قائمة الانتظار',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'تنزيل الكل';

  @override
  String get download => 'تنزيل';

  @override
  String get deleteDownloaded => 'حذف التنزيلات';

  @override
  String get goToSeries => 'الانتقال إلى المسلسل';

  @override
  String get goToAlbum => 'الانتقال إلى الألبوم';

  @override
  String get goToArtist => 'الانتقال إلى الفنان';

  @override
  String get goToAlbumOrArtist => 'الانتقال إلى الألبوم أو الفنان';

  @override
  String get editMetadata => 'تعديل البيانات الوصفية';

  @override
  String get less => 'أقل';

  @override
  String get more => 'المزيد';

  @override
  String get deleteItem => 'حذف العنصر';

  @override
  String get deletePlaylist => 'حذف قائمة التشغيل';

  @override
  String get deletePlaylistMessage =>
      'هل تريد حذف قائمة التشغيل هذه من الخادم؟';

  @override
  String get deleteItemMessage => 'هل تريد حذف هذا العنصر من الخادم؟';

  @override
  String get failedToDeletePlaylist => 'فشل حذف قائمة التشغيل';

  @override
  String get failedToDeleteItem => 'فشل حذف العنصر';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'تعذّرت عملية الحذف بسبب الخطأ التالي: $error';
  }

  @override
  String get renamePlaylist => 'إعادة تسمية قائمة التشغيل';

  @override
  String get playlistName => 'اسم قائمة التشغيل';

  @override
  String get deleteDownloadedAlbum => 'حذف الألبوم المُنزَّل';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'هل تريد حذف المسارات المُنزَّلة لألبوم \"$title\"؟';
  }

  @override
  String get downloadedTracksDeleted => 'تم حذف المسارات المُنزَّلة';

  @override
  String get downloadedTracksDeleteFailed =>
      'تعذّر حذف بعض المسارات المُنزَّلة';

  @override
  String get noTracksLoaded => 'لا توجد مسارات محمّلة';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'لا توجد $itemLabel محمّلة';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'جارٍ تنزيل $title ($count من العناصر)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'هل تريد بالتأكيد حذف \"$name\" من الخادم؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get itemDeleted => 'تم حذف العنصر';

  @override
  String get noPlayableTrailerFound => 'لم يُعثر على عرض تشويقي قابل للتشغيل.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'صيغة الكتاب غير مدعومة: .$extension';
  }

  @override
  String get audioTrack => 'المسار الصوتي';

  @override
  String get noOtherAudioTracks => 'لا توجد مسارات صوتية أخرى';

  @override
  String get subtitleTrack => 'مسار الترجمة';

  @override
  String get none => 'بدون';

  @override
  String get downloadSubtitlesLabel => 'تنزيل الترجمة...';

  @override
  String get searchOpenSubtitlesPlugin => 'بحث عبر OpenSubtitles';

  @override
  String get downloadSubtitles => 'تنزيل الترجمة';

  @override
  String get searchingSubtitles => 'جارٍ البحث عن ترجمات…';

  @override
  String get fetchingSubtitles => 'جارٍ جلب الترجمة';

  @override
  String get downloadingSubtitle => 'جارٍ تنزيل الترجمة…';

  @override
  String get selectedSubtitleInvalid => 'الترجمة المحددة غير صالحة.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'تم تنزيل الترجمة واختيارها: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'تم تنزيل الترجمة. قد يستغرق ظهورها لحظات ريثما يحدّث Jellyfin العنصر.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'لم يُعثر على ترجمات عن بُعد للغة $language.';
  }

  @override
  String get selectVersion => 'اختيار الإصدار';

  @override
  String versionNumber(int number) {
    return 'النسخة $number';
  }

  @override
  String get downloadAllQuality => 'تنزيل الكل — الجودة';

  @override
  String get downloadQuality => 'جودة التنزيل';

  @override
  String get downloadQualityHigh => 'عالية';

  @override
  String get downloadQualityMedium => 'متوسط';

  @override
  String get downloadQualityLow => 'منخفضة';

  @override
  String get downloadQualityMobile => 'الهاتف المحمول';

  @override
  String get originalFileNoReencoding => 'الملف الأصلي، دون إعادة ترميز';

  @override
  String get originalFilesNoReencoding => 'الملفات الأصلية، دون إعادة ترميز';

  @override
  String get noEpisodesLoaded => 'لم تُحمَّل أي حلقات';

  @override
  String get downloadScopeTitle => 'اختر ما تريد تنزيله';

  @override
  String get downloadAllEpisodes => 'كل الحلقات';

  @override
  String get downloadUnwatchedEpisodes => 'كل الحلقات غير المُشاهَدة';

  @override
  String get downloadAllMovies => 'كل الأفلام';

  @override
  String get downloadUnwatchedMovies => 'كل الأفلام غير المُشاهَدة';

  @override
  String get downloadAllItems => 'كل العناصر';

  @override
  String get downloadUnwatchedItems => 'كل العناصر غير المُشاهَدة';

  @override
  String get downloadScopeLoading => 'جارٍ تحميل العناصر...';

  @override
  String get downloadScopeLoadFailed => 'تعذّر تحميل العناصر المراد تنزيلها';

  @override
  String downloadEstimateTotal(String size) {
    return 'الإجمالي ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received من $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'الإجمالي $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count غير معروف';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'جارٍ تنزيل $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'حذف الملفات المُنزَّلة';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'هل تريد حذف الملفات المحلية ($typeLabel)؟\n\nسيوفّر ذلك مساحة تخزين. يمكنك إعادة التنزيل لاحقًا.';
  }

  @override
  String get downloadedFilesDeleted => 'تم حذف الملفات المُنزَّلة';

  @override
  String get failedToDeleteFiles => 'تعذّر حذف الملفات';

  @override
  String get deleteFiles => 'حذف الملفات';

  @override
  String get director => 'المخرج';

  @override
  String get starring => 'بطولة';

  @override
  String get directors => 'المخرجون';

  @override
  String get writer => 'الكاتب';

  @override
  String get writers => 'الكتّاب';

  @override
  String get episodeDirector => 'مخرج الحلقة';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (مخرج الحلقة)';
  }

  @override
  String get episodeWriter => 'كاتب الحلقة';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (كاتب الحلقة)';
  }

  @override
  String get guestStar => 'ضيف شرف';

  @override
  String guestStarWithRole(String role) {
    return '$role (ضيف شرف)';
  }

  @override
  String get studio => 'الاستوديو';

  @override
  String studioMoreCount(int count) {
    return '+$count أخرى';
  }

  @override
  String totalEpisodes(int count) {
    return 'الحلقات: $count';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'الحلقة $number';
  }

  @override
  String chapterNumber(int number) {
    return 'الفصل $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مسار',
      many: '$count مسارًا',
      few: '$count مسارات',
      two: 'مساران',
      zero: 'لا توجد مسارات',
      one: 'مسار واحد',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فصل',
      many: '$count فصلًا',
      few: '$count فصول',
      two: 'فصلان',
      zero: 'لا توجد فصول',
      one: 'فصل واحد',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'الميلاد: $date';
  }

  @override
  String died(String date) {
    return 'الوفاة: $date';
  }

  @override
  String age(int age) {
    return 'العمر: $age';
  }

  @override
  String get showLess => 'عرض أقل';

  @override
  String get readMore => 'عرض المزيد';

  @override
  String get shuffle => 'تشغيل عشوائي';

  @override
  String get shuffleAll => 'تشغيل عشوائي للكل';

  @override
  String get shuffleAllMusic => 'تشغيل كل الموسيقى عشوائيًا';

  @override
  String get carSignInPrompt => 'سجّل الدخول إلى Moonfin على هاتفك';

  @override
  String get carServerUnreachable => 'تعذّر الوصول إلى الخادم';

  @override
  String get carListenNow => 'استمع الآن';

  @override
  String get carRecentlyPlayed => 'المُشغَّل مؤخرًا';

  @override
  String get carInstantMix => 'مزيج فوري';

  @override
  String downloadsCount(int count) {
    return 'التنزيلات: $count';
  }

  @override
  String get perfectMatch => 'تطابق تام';

  @override
  String get aiTranslated => 'مترجمة بالذكاء الاصطناعي';

  @override
  String get machineTranslated => 'ترجمة آلية';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate FPS';
  }

  @override
  String get mono => 'أحادي';

  @override
  String get stereo => 'ستيريو';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'تتطلب عملية $action للترجمة عن بُعد إذن إدارة الترجمة في Jellyfin لهذا المستخدم.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'تعذّر العثور على هذا العنصر في الخادم لإتمام عملية $action للترجمة عن بُعد.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'فشلت عملية $action للترجمة عن بُعد: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'فشلت عملية $action للترجمة عن بُعد (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'تعذّرت عملية $action للترجمات عن بُعد.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'كل الحلقات المُنزَّلة من \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'كل الحلقات المُنزَّلة في هذا الموسم';

  @override
  String get stillWatching => 'هل ما زلت تشاهد؟';

  @override
  String get unableToLoadTrailerStream => 'تعذّر تحميل بث العرض التشويقي.';

  @override
  String get trailerTimedOut => 'انتهت مهلة تحميل العرض التشويقي.';

  @override
  String get playbackFailedForTrailer => 'فشل تشغيل هذا العرض التشويقي.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'البث غير متاح أثناء التشغيل دون اتصال.';

  @override
  String castActionFailed(String label, String error) {
    return 'فشل إجراء $label: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'تعذّر ضبط مستوى صوت البث: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'عناصر تحكم $label';
  }

  @override
  String get deviceVolume => 'مستوى صوت الجهاز';

  @override
  String get unavailable => 'غير متاح';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get syncPosition => 'مزامنة الموضع';

  @override
  String stopCast(String label) {
    return 'إيقاف $label';
  }

  @override
  String get playerQueue => 'قائمة انتظار التشغيل';

  @override
  String get playerPreviousQueueItem => 'العنصر السابق في قائمة الانتظار';

  @override
  String get playerNextQueueItem => 'العنصر التالي في قائمة الانتظار';

  @override
  String get queueIsEmpty => 'قائمة الانتظار فارغة';

  @override
  String trackNumber(int number) {
    return 'المسار $number';
  }

  @override
  String get remotePlayback => 'التشغيل عن بُعد';

  @override
  String get castingToGoogleCast => 'البث إلى Google Cast';

  @override
  String get castingViaAirPlay => 'البث عبر AirPlay';

  @override
  String get castingViaDlna => 'البث عبر DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds ث';
  }

  @override
  String get longPressToUnlock => 'اضغط مطوّلًا لإلغاء القفل';

  @override
  String get off => 'إيقاف';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'تلقائي';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps ميجابت/ث';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps كيلوبت/ث';
  }

  @override
  String get audioDelay => 'تأخير الصوت';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'تأخير الترجمة';

  @override
  String get reset => 'إعادة تعيين';

  @override
  String get unknown => 'غير معروف';

  @override
  String get unknownSize => 'حجم غير معروف';

  @override
  String get unknownCodec => 'ترميز غير معروف';

  @override
  String get playbackInformation => 'معلومات التشغيل';

  @override
  String get showMpvStats => 'إظهار إحصاءات mpv (Shift+I)';

  @override
  String get hideMpvStats => 'إخفاء إحصاءات mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'إظهار إحصاءات التشغيل';

  @override
  String get hidePlaybackStats => 'إخفاء إحصاءات التشغيل';

  @override
  String get playbackStatsNetworkActivity => 'نشاط الشبكة';

  @override
  String get playbackStatsBufferHealth => 'حالة التخزين المؤقت';

  @override
  String get playbackStatsBufferMemory => 'ذاكرة التخزين المؤقت';

  @override
  String get playbackStatsRebuffers => 'مرات إعادة التخزين المؤقت';

  @override
  String get keyboardShortcutsTitle => 'اختصارات لوحة المفاتيح';

  @override
  String get keyboardShortcutsSubtitle =>
      'مفاتيح التطبيق ومشغّل الفيديو والقارئ';

  @override
  String get keyboardShortcutsPlayerHint =>
      'اضغط على ? أو F1 أثناء تشغيل الفيديو لعرض هذه القائمة دون مغادرة المشغّل.';

  @override
  String get keyboardShortcutsSectionApp => 'في كل مكان';

  @override
  String get keyboardShortcutsSectionAppScope => 'على أي شاشة';

  @override
  String get keyboardShortcutsSectionPlayer => 'مشغّل الفيديو';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'عندما يكون الفيديو مفتوحًا، سواء أكان قيد التشغيل أم متوقفًا مؤقتًا';

  @override
  String get keyboardShortcutsSectionReader => 'قارئ الكتب والقصص المصوّرة';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'أثناء قراءة كتاب أو قصة مصوّرة';

  @override
  String get keyNameArrowKeys => 'مفاتيح الأسهم';

  @override
  String get keyNameSpace => 'المسافة';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Backspace';

  @override
  String get keyNameDelete => 'حذف';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'البداية';

  @override
  String get keyNameEnd => 'End';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'عجلة التمرير';

  @override
  String get shortcutMoveFocus => 'التنقل بين العناصر';

  @override
  String get shortcutActivate => 'فتح العنصر المحدد';

  @override
  String get shortcutGoBack => 'العودة';

  @override
  String get shortcutToggleFullscreen => 'الدخول إلى ملء الشاشة أو الخروج منه';

  @override
  String get shortcutQuit => 'إنهاء Moonfin';

  @override
  String get shortcutPlayPause => 'تشغيل أو إيقاف مؤقت';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'إظهار عناصر التحكم، أو التشغيل/الإيقاف المؤقت إذا كانت ظاهرة';

  @override
  String get shortcutSeekBack => 'الترجيع (اضغط مطولًا لقفزات أكبر)';

  @override
  String get shortcutSeekForward => 'التقديم (اضغط مطولًا لقفزات أكبر)';

  @override
  String get shortcutVolumeUp => 'رفع مستوى الصوت';

  @override
  String get shortcutVolumeDown => 'خفض مستوى الصوت';

  @override
  String get shortcutMute => 'كتم الصوت أو إلغاء كتمه';

  @override
  String get shortcutToggleSubtitles => 'تشغيل الترجمة أو إيقافها';

  @override
  String get shortcutSlower => 'إبطاء التشغيل';

  @override
  String get shortcutFaster => 'تسريع التشغيل';

  @override
  String get shortcutPlaybackInfo => 'عرض معلومات التشغيل';

  @override
  String get shortcutMpvStats => 'إظهار إحصاءات mpv أو إخفاؤها';

  @override
  String get shortcutRecropBlackBars => 'إعادة قص الأشرطة السوداء';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'الخروج من ملء الشاشة، أو إيقاف التشغيل إن لم يكن وضع ملء الشاشة مفعّلًا';

  @override
  String get shortcutHideControls => 'إخفاء عناصر التحكم';

  @override
  String get shortcutStopPlayback => 'إيقاف التشغيل';

  @override
  String get shortcutNextItem => 'العنصر التالي';

  @override
  String get shortcutPreviousItem => 'العنصر السابق';

  @override
  String get shortcutSkipSegment =>
      'تخطي المقدمة أو شارة النهاية عند ظهور الخيار';

  @override
  String get shortcutShowShortcuts => 'عرض هذه القائمة';

  @override
  String get shortcutNextPage => 'الصفحة التالية';

  @override
  String get shortcutPreviousPage => 'الصفحة السابقة';

  @override
  String get shortcutScrollPage => 'تمرير الصفحة (الكتب الإلكترونية)';

  @override
  String get shortcutFirstPage => 'الصفحة الأولى، أو بداية الفصل';

  @override
  String get shortcutLastPage => 'الصفحة الأخيرة، أو نهاية الفصل';

  @override
  String get shortcutZoom => 'التكبير أو التصغير (القصص المصورة)';

  @override
  String get shortcutResetZoom => 'إعادة ضبط مستوى التكبير (القصص المصورة)';

  @override
  String get playback => 'التشغيل';

  @override
  String get playMethod => 'طريقة التشغيل';

  @override
  String get directPlay => 'التشغيل المباشر';

  @override
  String get directStream => 'التدفق المباشر';

  @override
  String get transcoding => 'تحويل الترميز';

  @override
  String get transcodeReasons => 'أسباب تحويل الترميز';

  @override
  String get player => 'المشغّل';

  @override
  String get container => 'الحاوية';

  @override
  String get bitrate => 'معدل البت';

  @override
  String get video => 'الفيديو';

  @override
  String get resolution => 'الدقة';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'عارض الفيديو';

  @override
  String get videoRendererDescription =>
      'توفّر النافذة الأصلية الحركة الأكثر سلاسة وتُرسل إشارة HDR إلى الشاشة دون تعديل. جرّب خيارًا آخر إذا لم يعمل الفيديو كما ينبغي.';

  @override
  String get videoRendererNativeWindow => 'النافذة الأصلية (مُوصى بها)';

  @override
  String get videoRendererNativeHdrOnly => 'النافذة الأصلية لمحتوى HDR فقط';

  @override
  String get videoRendererInApp => 'داخل التطبيق (الوضع القديم)';

  @override
  String get track => 'المسار';

  @override
  String get channels => 'القنوات';

  @override
  String get format => 'التنسيق';

  @override
  String get external => 'خارجي';

  @override
  String get embedded => 'مضمّن';

  @override
  String castSessionError(String protocol) {
    return 'خطأ في جلسة $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'فشل تحميل تفاصيل الكتاب: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'عرض ملفات EPUB داخل التطبيق غير متاح على هذه المنصة بعد.';

  @override
  String get bookReadingUnavailableTitle => 'لا يمكن قراءة الكتب على Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'افتحه في Moonfin على هاتف أو جهاز لوحي أو حاسوب لقراءته. لا يزال بإمكانك تشغيل الكتب الصوتية هنا.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'لا يمكن عرض هذه الصيغة (.$extension) داخل التطبيق بعد.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'العرض المضمّن للمستندات غير متاح على هذه المنصة.';

  @override
  String get couldNotOpenExternalViewer => 'تعذّر فتح العارض الخارجي.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'فشل فتح القارئ داخل التطبيق: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'الإشارة المرجعية محفوظة بالفعل عند $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'أُضيفت إشارة مرجعية: $label';
  }

  @override
  String get noBookmarksYet =>
      'لا توجد إشارات مرجعية بعد.\nاضغط على أيقونة الإشارة المرجعية أثناء القراءة لحفظ موضعك.';

  @override
  String get noTableOfContentsAvailable => 'لا يوجد جدول محتويات متاح';

  @override
  String pageLabel(int number) {
    return 'الصفحة $number';
  }

  @override
  String get position => 'الموضع';

  @override
  String get bookReader => 'قارئ الكتب';

  @override
  String formatExtension(String extension) {
    return 'التنسيق: .$extension';
  }

  @override
  String percentRead(String percent) {
    return 'قُرئ $percent%';
  }

  @override
  String get updating => 'جارٍ التحديث...';

  @override
  String get markUnread => 'تحديد كغير مقروء';

  @override
  String get markAsRead => 'تحديد كمقروء';

  @override
  String get reloadReader => 'إعادة تحميل القارئ';

  @override
  String get noPagesFound => 'لم يُعثر على صفحات.';

  @override
  String get failedToDecodePageImage => 'فشل فك ترميز صورة الصفحة.';

  @override
  String resetZoom(String zoom) {
    return 'إعادة ضبط مستوى التكبير (${zoom}x)';
  }

  @override
  String get singlePage => 'صفحة واحدة';

  @override
  String get twoPageSpread => 'صفحتان متقابلتان';

  @override
  String get addBookmark => 'إضافة إشارة مرجعية';

  @override
  String get bookmarksEllipsis => 'الإشارات المرجعية...';

  @override
  String get markedAsRead => 'تم التحديد كمقروء';

  @override
  String get markedAsUnread => 'تم التحديد كغير مقروء';

  @override
  String failedToUpdateReadState(String error) {
    return 'فشل تحديث حالة القراءة: $error';
  }

  @override
  String get themeSystem => 'السمة: النظام';

  @override
  String get themeLight => 'السمة: فاتحة';

  @override
  String get themeDark => 'السمة: داكنة';

  @override
  String get themeSepia => 'السمة: سيبيا';

  @override
  String get invertColorsFixedLayout => 'عكس الألوان (تخطيط ثابت)';

  @override
  String get invertColorsPdf => 'عكس الألوان (PDF)';

  @override
  String get preparingInAppReader => 'جارٍ إعداد القارئ داخل التطبيق...';

  @override
  String get pdfDataNotAvailable => 'بيانات PDF غير متاحة.';

  @override
  String get readerFallbackModeActive => 'الوضع الاحتياطي للقارئ نشط';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'لا يمكن لهذه المنصة تشغيل محرك المستندات المضمّن لملفات $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'استخدم «إعادة تحميل القارئ» بعد التبديل إلى منصة مدعومة (Android أو iOS أو macOS).';

  @override
  String get openExternally => 'فتح خارجيًا';

  @override
  String get noEpubChaptersFound => 'لم يُعثر على فصول EPUB.';

  @override
  String get readerNotReady => 'القارئ غير جاهز.';

  @override
  String get seriesRecordings => 'تسجيلات المسلسلات';

  @override
  String get now => 'الآن';

  @override
  String get sports => 'الرياضة';

  @override
  String get news => 'الأخبار';

  @override
  String get kids => 'الأطفال';

  @override
  String get premiere => 'العرض الأول';

  @override
  String get guideRepeatBadge => 'إعادة';

  @override
  String get guideTimeline => 'الجدول الزمني لدليل القنوات';

  @override
  String failedToLoadGuide(String error) {
    return 'فشل تحميل دليل القنوات: $error';
  }

  @override
  String get noChannelsFound => 'لم يُعثر على قنوات';

  @override
  String get noProgramData => 'لا توجد بيانات برامج';

  @override
  String get liveBadge => 'مباشر';

  @override
  String get liveTvJumpToLive => 'الانتقال إلى البث المباشر';

  @override
  String guideNextProgram(String time, String title) {
    return 'التالي: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'تتبقى $minutes د';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'تتبقى $hours س';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'تتبقى $hours س و$minutes د';
  }

  @override
  String get movie => 'فيلم';

  @override
  String get removedFromFavoriteChannels => 'تمت الإزالة من القنوات المفضلة';

  @override
  String get addedToFavoriteChannels => 'تمت الإضافة إلى القنوات المفضلة';

  @override
  String get failedToUpdateFavoriteChannel => 'فشل تحديث القناة المفضلة';

  @override
  String get unfavoriteChannel => 'إزالة القناة من المفضلة';

  @override
  String get favoriteChannel => 'إضافة القناة إلى المفضلة';

  @override
  String get record => 'تسجيل';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'التسجيل التالي للمسلسل: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'تسجيل المسلسل مجدول، لكن لا توجد حلقات قادمة في دليل القنوات';

  @override
  String get seriesRecordingSkipsShowing =>
      'سيتخطى تسجيل المسلسل موعد العرض هذا';

  @override
  String get seriesRecordingEpisodesQuestion => 'أي الحلقات يجب تسجيلها؟';

  @override
  String get seriesRecordingAllEpisodes => 'كل الحلقات';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'كل مواعيد العرض، بما في ذلك الإعادات';

  @override
  String get seriesRecordingNotRecordedEpisodes => 'الحلقات غير المسجَّلة بعد';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'يتخطى الحلقات الموجودة مسبقًا في مكتبتك ويسجّل كل حلقة مرة واحدة';

  @override
  String get seriesRecordingNewEpisodesOnly => 'الحلقات الجديدة فقط';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'العروض الأولى فقط، دون إعادات';

  @override
  String get seriesRecordingSettings => 'إعدادات المسلسل';

  @override
  String get seriesRecordingUpdated => 'تم تحديث تسجيل المسلسل';

  @override
  String get failedToUpdateSeriesRecording => 'تعذّر تحديث تسجيل المسلسل';

  @override
  String get recordCurrentEpisode => 'تسجيل هذه الحلقة';

  @override
  String get recordCurrentProgram => 'تسجيل هذا البرنامج';

  @override
  String get cancelCurrentRecording => 'إلغاء هذا التسجيل';

  @override
  String get cancelRecordingAction => 'إلغاء التسجيل';

  @override
  String get programSetToRecord => 'تمت جدولة تسجيل البرنامج';

  @override
  String get recordingCancelled => 'تم إلغاء التسجيل';

  @override
  String get unableToCreateRecording => 'تعذّر إنشاء التسجيل';

  @override
  String get recordSeries => 'تسجيل المسلسل';

  @override
  String get seriesSetToRecord => 'تمت جدولة تسجيل المسلسل';

  @override
  String get seriesRecordingCancelled => 'أُلغي تسجيل المسلسل';

  @override
  String get unableToCreateSeriesRecording => 'تعذّر إنشاء تسجيل المسلسل';

  @override
  String get watch => 'مشاهدة';

  @override
  String get watchChannelLive => 'مشاهدة القناة مباشرة';

  @override
  String get liveTvWatchFromStart => 'المشاهدة من البداية';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'جارٍ تسجيل هذا البرنامج، لذا يمكنك مشاهدته من البداية.';

  @override
  String get close => 'إغلاق';

  @override
  String failedToPlayChannel(String name) {
    return 'فشل تشغيل $name';
  }

  @override
  String get playbackStreamLost => 'توقف التشغيل وتعذّر استئنافه.';

  @override
  String get playbackVideoUnsupported =>
      'لا يدعم هذا الجهاز صيغة الفيديو هذه. جرّب مشغّلًا خارجيًا.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'تجري إعادة الاتصال… ($attempt من $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'تجري مطابقة معدل تحديث الشاشة مع $fps FPS…';
  }

  @override
  String get playerLoadingStream => 'جارٍ تحميل البث...';

  @override
  String get playerStoppingPrevious => 'جارٍ إيقاف التشغيل السابق...';

  @override
  String get playerRestoringPosition => 'تجري استعادة موضع التشغيل...';

  @override
  String get failedToLoadRecordings => 'تعذّر تحميل التسجيلات';

  @override
  String get scheduledInNext24Hours => 'المجدول خلال الساعات الـ24 القادمة';

  @override
  String get recentRecordings => 'التسجيلات الأخيرة';

  @override
  String get tvSeries => 'المسلسلات التلفزيونية';

  @override
  String get failedToLoadSchedule => 'فشل تحميل الجدول';

  @override
  String get noScheduledRecordings => 'لا توجد تسجيلات مجدولة';

  @override
  String get cancelRecording => 'هل تريد إلغاء التسجيل؟';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'هل تريد إلغاء التسجيل المجدول لـ \"$name\"؟';
  }

  @override
  String get no => 'لا';

  @override
  String get yesCancel => 'نعم، إلغاء';

  @override
  String get failedToCancelRecording => 'فشل إلغاء التسجيل';

  @override
  String get failedToLoadSeriesRecordings => 'فشل تحميل تسجيلات المسلسلات';

  @override
  String get noSeriesRecordings => 'لا توجد تسجيلات للمسلسلات';

  @override
  String get cancelSeriesRecording => 'إلغاء تسجيل المسلسل';

  @override
  String get cancelSeriesRecordingQuestion => 'هل تريد إلغاء تسجيل المسلسل؟';

  @override
  String stopRecordingName(String name) {
    return 'هل تريد إيقاف تسجيل \"$name\"؟';
  }

  @override
  String get failedToCancelSeriesRecording => 'فشل إلغاء تسجيل المسلسل';

  @override
  String get searchThisLibrary => 'ابحث في هذه المكتبة...';

  @override
  String get searchEllipsis => 'ابحث...';

  @override
  String noResultsForQuery(String query) {
    return 'لا توجد نتائج لـ \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'فشل البحث: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'لا يزال البحث جاريًا في $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'نوع حساب Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'محلي';

  @override
  String get savedMedia => 'التنزيلات';

  @override
  String get tvShows => 'المسلسلات';

  @override
  String get music => 'الموسيقى';

  @override
  String get musicAlbums => 'ألبومات الموسيقى';

  @override
  String get noMediaInFilter => 'لا توجد وسائط تطابق هذه التصفية';

  @override
  String get noDownloadedMediaYet => 'لا توجد وسائط منزّلة بعد';

  @override
  String get browseLibrary => 'تصفح المكتبة';

  @override
  String get deleteDownload => 'حذف التنزيل';

  @override
  String removeItemAndFiles(String name) {
    return 'هل تريد حذف \"$name\" وملفاته؟';
  }

  @override
  String tracksCount(int count) {
    return 'المسارات: $count';
  }

  @override
  String get album => 'الألبوم';

  @override
  String get playAlbum => 'تشغيل الألبوم';

  @override
  String failedToLoadAlbum(String error) {
    return 'تعذّر تحميل الألبوم: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'لا توجد مسارات منزّلة لـ $name.';
  }

  @override
  String get season => 'موسم';

  @override
  String get errorLoadingEpisodes => 'حدث خطأ أثناء تحميل الحلقات';

  @override
  String get noDownloadedEpisodes => 'لا توجد حلقات منزّلة';

  @override
  String get deleteEpisode => 'حذف الحلقة';

  @override
  String removeName(String name) {
    return 'هل تريد إزالة \"$name\"؟';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'م$season:ح$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'م$season:ح$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'الحلقة $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'الحلقات $first-$last';
  }

  @override
  String get seriesNotFound => 'لم يُعثر على المسلسل';

  @override
  String get errorLoadingSeries => 'حدث خطأ أثناء تحميل المسلسل';

  @override
  String get downloadedEpisodes => 'الحلقات المنزّلة';

  @override
  String seasonNumber(int number) {
    return 'الموسم $number';
  }

  @override
  String seasonChip(int number) {
    return 'م$number';
  }

  @override
  String get specials => 'الحلقات الخاصة';

  @override
  String get deleteSeason => 'حذف الموسم';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'هل تريد حذف جميع الحلقات المنزّلة في $season؟';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حلقة',
      many: '$count حلقة',
      few: '$count حلقات',
      two: 'حلقتان',
      zero: 'لا توجد حلقات',
      one: 'حلقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'إدارة التخزين';

  @override
  String get storageBreakdown => 'توزيع مساحة التخزين';

  @override
  String get downloadedItems => 'العناصر المنزّلة';

  @override
  String get activeDownloads => 'التنزيلات النشطة';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used من $limit';
  }

  @override
  String get savedMediaSelectItems => 'تحديد العناصر';

  @override
  String get savedMediaNoDownloads => 'لا توجد عناصر محفوظة بعد';

  @override
  String get savedMediaNoDownloadsDetail =>
      'ستظهر هنا التنزيلات التي تبدؤها ويمكنك تشغيلها دون اتصال.';

  @override
  String get savedMediaNoActiveDownloads => 'لا توجد تنزيلات جارية الآن';

  @override
  String get savedMediaNoResults => 'لا توجد تنزيلات تطابق هذا البحث';

  @override
  String get savedMediaPlayFromStart => 'التشغيل من البداية';

  @override
  String get savedMediaGoToDetails => 'الانتقال إلى التفاصيل';

  @override
  String get savedMediaDeleteDownload => 'حذف التنزيل';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'حذف $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حذف $count حلقة',
      many: 'حذف $count حلقة',
      few: 'حذف $count حلقات',
      two: 'حذف حلقتين',
      one: 'حذف حلقة واحدة',
      zero: 'لا توجد حلقات لحذفها',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'فتح المسلسل';

  @override
  String get savedMediaPlayNextUnwatched =>
      'تشغيل الحلقة التالية غير المُشاهَدة';

  @override
  String get savedMediaRead => 'قراءة';

  @override
  String get savedMediaCancelDownload => 'إلغاء التنزيل';

  @override
  String get sortBySize => 'الحجم';

  @override
  String get sortByName => 'الاسم';

  @override
  String get sortByDateAdded => 'تاريخ الإضافة';

  @override
  String get storageLimit => 'حد التخزين';

  @override
  String get noLimit => 'لا يوجد حد';

  @override
  String get deleteAllDownloads => 'حذف جميع التنزيلات';

  @override
  String get deleteAllDownloadsWarning =>
      'سيحذف هذا الإجراء جميع ملفات الوسائط المنزّلة، ولا يمكن التراجع عنه.';

  @override
  String get deleteAll => 'حذف الكل';

  @override
  String get deleteSelected => 'حذف المحدد';

  @override
  String deleteSelectedCount(int count) {
    return 'هل تريد حذف $count من العناصر المنزّلة؟';
  }

  @override
  String get musicAndAudiobooks => 'الموسيقى والكتب الصوتية';

  @override
  String get images => 'الصور';

  @override
  String get database => 'قاعدة البيانات';

  @override
  String ofStorageLimit(String limit) {
    return 'من حد $limit';
  }

  @override
  String get settings => 'الإعدادات';

  @override
  String get settingsSearchHint => 'البحث في الإعدادات';

  @override
  String get authentication => 'المصادقة';

  @override
  String get autoLoginServerManagement => 'تسجيل الدخول التلقائي وإدارة الخادم';

  @override
  String get pinCode => 'رمز PIN';

  @override
  String get setUpPinCodeProtection => 'إعداد الحماية برمز PIN';

  @override
  String get parentalControls => 'الرقابة الأبوية';

  @override
  String get contentRatingRestrictions => 'قيود التصنيف العمري للمحتوى';

  @override
  String get bitRateResolutionBehavior => 'معدل البت والدقة وسلوك التشغيل';

  @override
  String get languageSizeAppearance => 'اللغة والحجم والمظهر';

  @override
  String get qualityStorage => 'الجودة والتخزين';

  @override
  String get mediaRequestIntegration => 'تكامل طلبات الوسائط';

  @override
  String get switchServer => 'تبديل الخادم';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get versionLicenses => 'الإصدار والتراخيص';

  @override
  String get account => 'الحساب';

  @override
  String get signInAndSecurity => 'تسجيل الدخول والأمان';

  @override
  String get administration => 'الإدارة';

  @override
  String get serverSettingsUsersLibraries =>
      'إعدادات الخادم والمستخدمون والمكتبات';

  @override
  String get customization => 'التخصيص';

  @override
  String get themeAndLayout => 'السمة والتخطيط';

  @override
  String get videoAndSubtitles => 'الفيديو والترجمة';

  @override
  String get pluginAndRequests => 'المكوّن الإضافي والطلبات';

  @override
  String get customizeAccountPlaybackInterface =>
      'تخصيص الحساب والتشغيل وسلوك الواجهة';

  @override
  String optionsCount(int count) {
    return '$count من الخيارات';
  }

  @override
  String get themeAndAppearance => 'السمة والمظهر';

  @override
  String get focusBorderColor => 'لون إطار التركيز';

  @override
  String get focusColorThemeDefault => 'الافتراضي للسمة';

  @override
  String get watchedIndicators => 'مؤشرات المشاهدة';

  @override
  String get showPosterLabels => 'تسميات الملصقات';

  @override
  String get showPosterLabelsSubtitle =>
      'إظهار التسميات على الملصقات، مثل 4K أو HDR.';

  @override
  String get always => 'دائمًا';

  @override
  String get mixedRowsOnly => 'الصفوف المختلطة فقط';

  @override
  String get hideUnwatched => 'إخفاء غير المُشاهَد';

  @override
  String get episodesOnly => 'الحلقات فقط';

  @override
  String get never => 'أبدًا';

  @override
  String get focusExpansionAnimation => 'حركة التكبير عند التركيز';

  @override
  String get desktopUiScale => 'مقياس واجهة المستخدم';

  @override
  String get scaleFocusedCards =>
      'تكبير حجم البطاقات والمربعات عند التركيز عليها أو تمرير المؤشر فوقها';

  @override
  String get seriesThumbnails => 'عرض الصور المصغرة للمسلسلات';

  @override
  String get seriesThumbnailsDescription =>
      'للمسلسلات التلفزيونية، استخدم العمل الفني الرئيسي للمسلسل بدلًا من الصورة المصغرة للحلقة.';

  @override
  String get homeRowInfoOverlay => 'طبقة المعلومات في صفوف الرئيسية';

  @override
  String get showTitleMetadataOnHomeRows =>
      'إظهار العنوان والبيانات الوصفية عند تصفح صفوف الرئيسية';

  @override
  String get clockDisplay => 'عرض الساعة';

  @override
  String get inMenus => 'في القوائم';

  @override
  String get inVideo => 'في الفيديو';

  @override
  String get seasonalEffects => 'التأثيرات الموسمية';

  @override
  String get seasonalEffectsDescription => 'المؤثرات البصرية والزينة الموسمية';

  @override
  String get loadingAnimation => 'حركة التحميل';

  @override
  String get loadingAnimationDescription =>
      'تخصيص حركات التحميل المستخدمة في Moonfin';

  @override
  String get loadingAnimationConfiguration => 'إعدادات حركة التحميل';

  @override
  String get loadingAnimationImage => 'الصورة';

  @override
  String get loadingAnimationImageMoonfinLogo => 'شعار Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'مؤشر دوّار';

  @override
  String get loadingAnimationImageRunner => 'عدّاء';

  @override
  String get loadingAnimationImageMoonPhases => 'أطوار القمر';

  @override
  String get loadingAnimationImageMoonfinPhases => 'أطوار Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'أطوار Neonfin';

  @override
  String get loadingAnimationSize => 'حجم الحركة';

  @override
  String get loadingAnimationSizeThumbnail => 'مصغّر';

  @override
  String get loadingAnimationSizeSmall => 'صغير';

  @override
  String get loadingAnimationSizeMedium => 'متوسط';

  @override
  String get loadingAnimationSizeLarge => 'كبير';

  @override
  String get loadingAnimationPosition => 'موضع الحركة';

  @override
  String get loadingAnimationPositionTopLeft => 'أعلى اليسار';

  @override
  String get loadingAnimationPositionTopCenter => 'أعلى الوسط';

  @override
  String get loadingAnimationPositionTopRight => 'أعلى اليمين';

  @override
  String get loadingAnimationPositionMiddleLeft => 'وسط اليسار';

  @override
  String get loadingAnimationPositionMiddle => 'الوسط';

  @override
  String get loadingAnimationPositionMiddleRight => 'وسط اليمين';

  @override
  String get loadingAnimationPositionBottomLeft => 'أسفل اليسار';

  @override
  String get loadingAnimationPositionBottomCenter => 'أسفل الوسط';

  @override
  String get loadingAnimationPositionBottomRight => 'أسفل اليمين';

  @override
  String get loadingAnimationPositionBouncing => 'حركة ارتدادية';

  @override
  String get loadingAnimationSpeed => 'سرعة الحركة';

  @override
  String get loadingAnimationSpeedSlow => 'بطيء';

  @override
  String get loadingAnimationSpeedModerate => 'معتدل';

  @override
  String get loadingAnimationSpeedFast => 'سريع';

  @override
  String get loadingAnimationSpeedUltra => 'فائق';

  @override
  String get showLoadingAnimationText => 'إظهار النص';

  @override
  String get loadingAnimationPreview => 'معاينة';

  @override
  String get snow => 'ثلج';

  @override
  String get fireworks => 'الألعاب النارية';

  @override
  String get confetti => 'قصاصات الاحتفال';

  @override
  String get fallingLeaves => 'الأوراق المتساقطة';

  @override
  String get seasonalChristmas => 'عيد الميلاد';

  @override
  String get seasonalPetals => 'بتلات الربيع';

  @override
  String get seasonalFireflies => 'اليراعات';

  @override
  String get seasonalHalloween => 'الهالوين';

  @override
  String get seasonalDensity => 'الكثافة';

  @override
  String get seasonalDensityLight => 'خفيف';

  @override
  String get seasonalDensityNormal => 'عادي';

  @override
  String get seasonalDensityHeavy => 'كثيف';

  @override
  String get seasonalFollower => 'متتبّع التركيز';

  @override
  String get seasonalFollowerDescription =>
      'عنصر احتفالي، مثل مؤشر الهالوين، يتبع ما تختاره في الرئيسية';

  @override
  String get seasonalFollowerPointerDescription =>
      'يحلّ عنصر موسمي، مثل مؤشر بلانشيت في الهالوين، محلّ مؤشر الماوس في الرئيسية';

  @override
  String get seasonalRow => 'الصف الموسمي';

  @override
  String get seasonalRowDescription =>
      'إظهار صف لأفلام العطلات من مكتبتك، مع اقتراحات Seerr عند توفرها.';

  @override
  String get seasonalRowSubtitle => 'موسمي';

  @override
  String get seasonalRowCountry => 'الدولة';

  @override
  String get seasonalRowCountryAuto => 'تلقائي';

  @override
  String get countryUnitedStates => 'الولايات المتحدة';

  @override
  String get countryCanada => 'كندا';

  @override
  String get seasonalRowCountryOther => 'أخرى';

  @override
  String get seasonalRowHolidays => 'العطلات والمناسبات';

  @override
  String get seasonalRowHolidaysHint => 'ألغِ تحديد المناسبة لإخفاء صفها.';

  @override
  String get seasonalRowAllYear => 'إظهار طوال العام';

  @override
  String get seasonalRowAllYearDescription =>
      'إظهار صف للمناسبات خارج مواعيدها أيضًا، مع عرض مناسبة محددة مختلفة كل يوم.';

  @override
  String get holidayNewYear => 'رأس السنة';

  @override
  String get holidayValentines => 'عيد الحب';

  @override
  String get holidayEaster => 'عيد الفصح';

  @override
  String get holidayPride => 'الفخر';

  @override
  String get holidayHalloween => 'الهالوين';

  @override
  String get holidayThanksgiving => 'عيد الشكر';

  @override
  String get holidayChristmas => 'أفلام عيد الميلاد';

  @override
  String get holidayLunarNewYear => 'رأس السنة القمرية';

  @override
  String get holidayDiwali => 'ديوالي';

  @override
  String get themeMusic => 'موسيقى العمل';

  @override
  String get playThemeMusicOnDetailPages =>
      'تشغيل الموسيقى التصويرية في صفحات التفاصيل';

  @override
  String get themeMusicVolume => 'مستوى صوت موسيقى العمل';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'موسيقى العمل في صفوف الرئيسية';

  @override
  String get playWhenBrowsingHomeScreen => 'التشغيل أثناء تصفح الرئيسية';

  @override
  String get loopThemeMusic => 'تكرار موسيقى العمل';

  @override
  String get loopThemeMusicSubtitle => 'تكرار المسار بدلًا من تشغيله مرة واحدة';

  @override
  String get detailsBackgroundBlur => 'تمويه الخلفية';

  @override
  String get detailsBackgroundOpacity => 'عتامة الخلفية';

  @override
  String pixelValue(int value) {
    return '$value بكسل';
  }

  @override
  String get browsingBackgroundBlur => 'تمويه خلفية التصفح';

  @override
  String get maxStreamingBitrate => 'الحد الأقصى لمعدل البت أثناء البث';

  @override
  String get maxResolution => 'الحد الأقصى للدقة';

  @override
  String get playerZoomMode => 'وضع التكبير في المشغّل';

  @override
  String get settingsScrollWheelAction => 'عجلة تمرير الماوس';

  @override
  String get settingsScrollWheelActionDescription =>
      'اختر وظيفة عجلة الماوس عند تمريرها فوق الفيديو أثناء التشغيل.';

  @override
  String get scrollWheelActionOff => 'معطّل';

  @override
  String get scrollWheelActionSeek => 'التنقل الزمني (تقديم / ترجيع)';

  @override
  String get scrollWheelActionVolume => 'مستوى الصوت';

  @override
  String get playerTooltipVolume => 'مستوى الصوت';

  @override
  String get fit => 'ملاءمة';

  @override
  String get autoCrop => 'تكبير لملء الشاشة';

  @override
  String get cropBlackBars => 'قص الأشرطة السوداء';

  @override
  String get settingsCropBlackBarsDescription =>
      'اكتشاف الأشرطة السوداء المدمجة بعد بدء التشغيل وقصّها لملء الشاشة. يمكنك إعادة القص من زر التكبير في المشغّل.';

  @override
  String get cropBlackBarsRecropInterval => 'الفاصل الزمني لإعادة القص';

  @override
  String get cropBlackBarsOnce => 'مرة واحدة عند البدء';

  @override
  String get cropBlackBarsEverySecond => 'كل ثانية';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'متابعة تغيّرات نسبة العرض إلى الارتفاع أثناء التشغيل.';

  @override
  String get playerRecroppingBlackBars => 'تجري إعادة قص الأشرطة السوداء';

  @override
  String get playerBlackBarsCropped => 'تم قص الأشرطة السوداء';

  @override
  String get playerNoBlackBarsFound => 'لم يُعثر على أشرطة سوداء';

  @override
  String get playerBlackBarsNotDetected =>
      'تعذّر اكتشاف الأشرطة السوداء. حاول مرة أخرى في مشهد أكثر إضاءة';

  @override
  String get stretch => 'تمديد';

  @override
  String get refreshRateSwitching => 'تبديل معدل التحديث';

  @override
  String get disabled => 'معطّل';

  @override
  String get manual => 'يدوي';

  @override
  String get autoDetect => 'الكشف التلقائي';

  @override
  String get scaleOnTv => 'التحجيم على التلفاز';

  @override
  String get scaleOnDevice => 'التحجيم على الجهاز';

  @override
  String get trickPlay => 'معاينة الشريط الزمني';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'إظهار الصور المصغرة للمعاينة عند التقديم والترجيع';

  @override
  String get trickplayDisplayStyleSingle => 'صورة مصغرة واحدة';

  @override
  String get trickplayDisplayStyleStrip => 'شريط صور مصغرة';

  @override
  String get trickplayModeFull => 'ملء الشاشة';

  @override
  String get trickplaySettingsPreviewHint =>
      'اسحب شريط التمرير لمعاينة التقديم والترجيع';

  @override
  String get trickplayPreviewScale => 'حجم المعاينة';

  @override
  String get trickplayVerticalOffset => 'البُعد عن شريط التقدم';

  @override
  String get trickplayFollowScrubPosition => 'تتبّع موضع التمرير';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'تتحرك المعاينة على طول شريط التقدم أثناء التمرير بدلًا من بقائها في المنتصف';

  @override
  String get trickplayPauseWhileScrubbing =>
      'الإيقاف المؤقت أثناء التمرير على الشريط الزمني';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'يتوقف التشغيل مؤقتًا أثناء التقديم والترجيع ويُستأنف عند الضغط على تشغيل. أوقف هذا الخيار ليستمر التشغيل مع الانتقال مباشرةً إلى الموضع الجديد';

  @override
  String get showDescriptionOnPause => 'إظهار الوصف عند الإيقاف المؤقت';

  @override
  String get dimVideoShowOverview =>
      'تعتيم الفيديو وإظهار النبذة أثناء الإيقاف المؤقت';

  @override
  String get showChapterMarkers => 'علامات الفصول';

  @override
  String get showChapterMarkersDescription =>
      'تحديد موضع بداية كل فصل على الشريط الزمني';

  @override
  String get osdLockButton => 'زر قفل عناصر التحكم';

  @override
  String get osdLockButtonDescription =>
      'إظهار زر قفل يعطّل اللمس حتى الضغط عليه مطولًا';

  @override
  String get playerSwipeGestures => 'السحب لضبط الصوت والسطوع';

  @override
  String get playerSwipeGesturesDescription =>
      'اسحب لأعلى أو لأسفل في المشغّل لضبط السطوع على اليسار والصوت على اليمين';

  @override
  String get playerSwipeSeek => 'السحب للتقديم والترجيع';

  @override
  String get playerSwipeSeekDescription =>
      'اسحب لليسار أو لليمين في المشغّل للترجيع أو التقديم عند إخفاء عناصر التحكم';

  @override
  String get invertGestureIndicators => 'عكس مؤشرات الإيماءات';

  @override
  String get invertGestureIndicatorsDescription =>
      'عرض المؤشرات المرئية للسطوع والصوت في جانب السحب نفسه أو في الجانب المقابل من الشاشة';

  @override
  String get gestureIndicatorSame => 'الجانب نفسه';

  @override
  String get gestureIndicatorInverted => 'الجانب المقابل';

  @override
  String get osdButtons => 'أزرار المشغّل';

  @override
  String get osdButtonsDescription => 'اختر الأزرار التي يعرضها المشغّل';

  @override
  String get osdButtonsSectionDescription =>
      'تظهر عناصر التحكم في التشغيل دائمًا. أما كل ما يلي فمتروك لاختيارك، ولكل نوع من الأجهزة قائمته الخاصة.';

  @override
  String get detailButtons => 'أزرار الإجراءات';

  @override
  String get detailButtonsDescription =>
      'اختر الأزرار التي تعرضها شاشة التفاصيل';

  @override
  String get detailButtonsSectionDescription =>
      'يأتي زر التشغيل أولًا وتظهر الأزرار المقفلة دائمًا. أما ما عدا ذلك فمتروك لاختيارك، ولكل نوع من الأجهزة قائمته الخاصة.';

  @override
  String get actionButtonsOnScreen => 'أزرار الإجراءات على الشاشة';

  @override
  String get actionButtonsOnScreenDescription =>
      'تخصيص عدد أزرار الإجراءات الظاهرة قبل نقل الباقي إلى قائمة «المزيد من الإجراءات».';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'يعرض نمط Stage حتى 5 أزرار، وQuick Look حتى 6 أزرار، وFrost إما 5 أزرار أو 6 بحسب الشاشة. وتظهر البقية ضمن «المزيد».';

  @override
  String get actionButtonsOnScreenAuto => 'تلقائي (الافتراضي للسمة)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (تشغيل فقط)';

  @override
  String get actionButtonsOnScreenAll => 'الكل (تمرير أفقي)';

  @override
  String get detailMetadata => 'صف البيانات الوصفية';

  @override
  String get detailMetadataDescription =>
      'اختر البيانات الوصفية المعروضة في شاشة التفاصيل وأعد ترتيبها';

  @override
  String get detailMetadataSectionDescription =>
      'فعّل عناصر البيانات الوصفية أو عطّلها، ورتّب ظهورها في شاشة التفاصيل. لكل نوع من الأجهزة قائمته الخاصة.';

  @override
  String get detailMetadataYear => 'سنة الإصدار';

  @override
  String get detailMetadataParentalRating => 'التصنيف العمري';

  @override
  String get detailMetadataRuntimeAndSeasons => 'المدة والمواسم';

  @override
  String get detailMetadataStatus => 'حالة المسلسل';

  @override
  String get detailMetadataStatusSubtitle =>
      'يعرض ما إذا كان المسلسل مستمرًا أو منتهيًا أو عائدًا';

  @override
  String get detailMetadataGenres => 'التصنيفات';

  @override
  String get detailMetadataSeerrAvailability => 'التوفر في Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'يعرض حالة الطلب وتوفر الوسائط من Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'الحلقات القادمة';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'يستخدم Sonarr وTMDB لعرض تواريخ الإصدار القادمة';

  @override
  String get detailSections => 'الأقسام';

  @override
  String get detailSectionsDescription =>
      'اختر الأجزاء التي تُعرض في شاشة التفاصيل';

  @override
  String get detailSectionsScreenDescription =>
      'لا تُدرج هنا إلا الأقسام التي يدعمها نمط شاشة التفاصيل الحالي. وعند إخفاء أي قسم، يُخفى في جميع الأنماط التي تتضمنه.';

  @override
  String get detailSectionGroupHeader => 'الترويسة';

  @override
  String get detailSectionGroupSections => 'الأقسام';

  @override
  String get detailSectionGroupPerson => 'صفحات الأشخاص';

  @override
  String get detailSectionGroupCollection => 'صفحات المجموعات';

  @override
  String get detailSectionGroupOther => 'أخرى';

  @override
  String get detailSectionLogo => 'الشعار';

  @override
  String get detailSectionLogoSubtitle => 'يعرض العنوان كنص عند تعطيله';

  @override
  String get detailSectionTagline => 'العبارة الترويجية';

  @override
  String get detailSectionPoster => 'الملصق';

  @override
  String get detailSectionVersionBadge => 'شارة الإصدار';

  @override
  String get detailSectionUpNext => 'التالي';

  @override
  String get detailSectionLyrics => 'كلمات الأغاني';

  @override
  String get detailSectionCast => 'طاقم التمثيل';

  @override
  String get detailSectionCastSubtitle => 'في صفحات المجموعات أيضًا';

  @override
  String get detailSectionCrew => 'المخرجون والكتّاب';

  @override
  String get detailSectionStudios => 'الاستوديوهات';

  @override
  String get detailSectionChapters => 'الفصول';

  @override
  String get detailSectionExtras => 'إضافات';

  @override
  String get detailSectionCollections => 'المجموعات';

  @override
  String get detailSectionMoreLikeThis => 'محتوى مشابه';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'الألبومات والفنانون المشابهون أيضًا';

  @override
  String get detailSectionMoreEpisodes => 'المزيد من الحلقات';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'في صفحات الحلقات';

  @override
  String get detailSectionMediaInfo => 'معلومات الوسائط';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'الملف والتدفّقات وفحص التشغيل المباشر';

  @override
  String get detailSectionSeerrGenresTags => 'التصنيفات والوسوم';

  @override
  String get detailSectionSeerrStats => 'الإحصاءات';

  @override
  String get detailSectionSeerrStreaming => 'خدمات البث';

  @override
  String get seerrStreamingOn => 'يُبث على';

  @override
  String get detailSectionSeerrRecommendations => 'التوصيات';

  @override
  String get detailSectionSeerrSimilar => 'أعمال مشابهة';

  @override
  String get detailSectionSeerrCollection => 'بانر المجموعة';

  @override
  String get detailSectionSeerrPersonAppearances => 'المشاركات';

  @override
  String get detailSectionSeerrPersonCrew => 'أعمال ضمن طاقم العمل';

  @override
  String get detailSectionPersonPagesSubtitle => 'في صفحات الأشخاص';

  @override
  String get detailSectionBiography => 'السيرة الذاتية';

  @override
  String get detailSectionBirthplace => 'مكان الميلاد';

  @override
  String get detailSectionPersonLinks => 'الروابط';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb وTMDB وصفحات التواصل الاجتماعي';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'يظهر في الصفحات التي يحيلها نمط Minimalist إلى نمط Spotlight';

  @override
  String get detailSectionGuestAppearances => 'ظهور كضيف';

  @override
  String get detailSectionMusicVideos => 'فيديوهات موسيقية';

  @override
  String get detailSectionPlaylistOrder => 'ترتيب قائمة التشغيل';

  @override
  String get detailSectionBookGenres => 'تصنيفات الكتاب';

  @override
  String get detailSectionPhotoExif => 'تفاصيل الصورة';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'التالية: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'اليوم';

  @override
  String get upcomingEpisodeTomorrow => 'غدًا';

  @override
  String get radarrCalendarRow => 'الأفلام القادمة (Radarr)';

  @override
  String get sonarrCalendarRow => 'المسلسلات القادمة (Sonarr)';

  @override
  String get mergedCalendarRow => 'الإصدارات القادمة';

  @override
  String get arrCalendarsRowSubtitle => 'تقويما Radarr وSonarr';

  @override
  String get radarrCalendarRowSubtitle => 'تقويم Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'تقويم Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'بعد $days يوم',
      many: 'بعد $days يومًا',
      few: 'بعد $days أيام',
      two: 'بعد يومين',
      one: 'غدًا',
      zero: 'اليوم',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'السينما';

  @override
  String get calendarReleaseDigital => 'رقمي';

  @override
  String get calendarReleasePhysical => 'أقراص';

  @override
  String get upcomingCalendars => 'تقاويم الإصدارات القادمة';

  @override
  String get upcomingCalendarsDescription =>
      'اختر المحتوى الذي تعرضه صفوف Radarr وSonarr.';

  @override
  String get radarrCalendarShowCinema => 'إظهار الإصدارات السينمائية القادمة';

  @override
  String get radarrCalendarShowDigital => 'إظهار الإصدارات الرقمية القادمة';

  @override
  String get radarrCalendarShowPhysical => 'إظهار الإصدارات المادية القادمة';

  @override
  String get calendarShowReleaseDate =>
      'إظهار تاريخ الإصدار في الشاشة الرئيسية';

  @override
  String get radarrCalendarHideDownloaded =>
      'إخفاء الأفلام المتاحة بالفعل على الخادم';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'عرض معلومات الحلقة';

  @override
  String get sonarrCalendarHideDownloaded =>
      'إخفاء الحلقات المتاحة بالفعل على الخادم';

  @override
  String get mergeRadarrSonarrCalendars => 'دمج تقويمَي Sonarr وRadarr';

  @override
  String get moveUp => 'تحريك للأعلى';

  @override
  String get moveDown => 'تحريك للأسفل';

  @override
  String get buttonOrderHint =>
      'استخدم الأسهم لتغيير الترتيب. باستخدام جهاز التحكم عن بُعد، ينقل السهمان الأيسر والأيمن الزر المحدّد. عند تعطيل أي زر، ينتقل إلى أسفل القائمة.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'لا يظهر إلا أثناء مشاركتك في حفلة مشاهدة';

  @override
  String get orientationLock => 'قفل الاتجاه';

  @override
  String get fullscreen => 'ملء الشاشة';

  @override
  String get audioBehavior => 'طريقة تشغيل الصوت';

  @override
  String get downmixToStereo => 'تحويل الصوت إلى ستيريو';

  @override
  String get defaultAudioLanguage => 'لغة الصوت الافتراضية';

  @override
  String get fallbackAudioLanguage => 'لغة الصوت الاحتياطية';

  @override
  String get preferDefaultAudioTrack => 'تفضيل المسار الصوتي الافتراضي';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'اختيار المسار الذي يعيّنه الملف افتراضيًا قبل مطابقة اللغات.';

  @override
  String get preferAudioDescription => 'تفضيل مسارات الوصف الصوتي';

  @override
  String get preferAudioDescriptionDescription =>
      'تفضيل مسارات الوصف الصوتي على المسارات العادية.';

  @override
  String get autoServerDefault => 'تلقائي (الإعداد الافتراضي للخادم)';

  @override
  String get english => 'الإنجليزية';

  @override
  String get spanish => 'الإسبانية';

  @override
  String get french => 'الفرنسية';

  @override
  String get german => 'الألمانية';

  @override
  String get italian => 'الإيطالية';

  @override
  String get portuguese => 'البرتغالية';

  @override
  String get japanese => 'اليابانية';

  @override
  String get korean => 'الكورية';

  @override
  String get chinese => 'الصينية';

  @override
  String get russian => 'الروسية';

  @override
  String get arabic => 'العربية';

  @override
  String get hindi => 'الهندية';

  @override
  String get dutch => 'الهولندية';

  @override
  String get swedish => 'السويدية';

  @override
  String get norwegian => 'النرويجية';

  @override
  String get danish => 'الدنماركية';

  @override
  String get finnish => 'الفنلندية';

  @override
  String get polish => 'البولندية';

  @override
  String get ac3Passthrough => 'تمرير مباشر لـ AC3';

  @override
  String get dtsPassthrough => 'تمرير مباشر لـ DTS';

  @override
  String get trueHdSupport => 'دعم TrueHD';

  @override
  String get enableDtsPassthrough =>
      'تمرير مباشر لإشارة Bitstream الصوتية بصيغة DTS إلى جهاز AVR فقط؛ يتطلب دعم جهاز الاستقبال ومسارًا أصليًا بصيغة DTS';

  @override
  String get settingsAudioFallbackCodec => 'ترميز الصوت الاحتياطي';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'اختر الصيغة المستهدفة لتحويل ترميز الصوت متعدد القنوات عند تعذّر التشغيل المباشر أو التمرير المباشر للبث الأصلي.';

  @override
  String get transcodeAudioCodecs => 'ترميزات الصوت المطلوب تحويل ترميزها';

  @override
  String get transcodeAudioCodecsDescription =>
      'يحوّل الخادم الصوت بهذه الصيغ بدلًا من إرساله كما هو.';

  @override
  String get settingsAudioFallbackCodecAuto => 'الكشف التلقائي\n(موصى به)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(افتراضي)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(ستيريو فقط)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(عالي الكفاءة)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(بلا فقدان جودة)';

  @override
  String get settingsMaxAudioChannels => 'الحد الأقصى للقنوات الصوتية';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'اضبط الحد الأقصى لقنوات نظامك الصوتي. إذا تجاوز البث متعدد القنوات هذا الحد، تُدمَج قنواته أو يُحوَّل ترميزه.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'الكشف التلقائي\n(الإعداد الافتراضي للجهاز)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 أحادي';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 ستيريو';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 محيطي';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 رباعي القنوات';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 محيطي';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 محيطي';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 محيطي';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 محيطي';

  @override
  String get settingsAudioPassthroughAdvanced => 'التمرير المباشر (متقدم)';

  @override
  String get settingsAudioCodecPassthrough => 'التمرير المباشر للترميزات';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'لا تفعّل إلا الصيغ التي يدعمها جهاز استقبال AVR أو الجهاز المتصل عبر HDMI.';

  @override
  String get settingsAudioEac3Passthrough => 'تمرير مباشر لـ EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'تمرير مباشر لنواة DTS';

  @override
  String get settingsAudioDtsHdPassthrough => 'تمرير مباشر لـ DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'تمرير مباشر';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'طريقة وصول الصوت المحيطي المضغوط إلى التلفاز أو جهاز الاستقبال.';

  @override
  String get settingsAudioDelayDecoded => 'تأخير الصوت (بعد فك الترميز)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'يُطبَّق على كل فيديو عندما يفك هذا الجهاز ترميز الصوت. القيمة السالبة تقدِّم الصوت.';

  @override
  String get settingsAudioDelayPassthrough => 'تأخير الصوت (التمرير المباشر)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'يُطبَّق على كل فيديو عند التمرير المباشر للصوت إلى التلفاز أو جهاز الاستقبال. القيمة السالبة تقدِّم الصوت.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'معطّل (فك الترميز دائمًا على هذا الجهاز)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'تلقائي (بحسب الدعم المكتشَف للجهاز)';

  @override
  String get settingsAudioPassthroughModeManual => 'يدوي (اختر الصيغ أدناه)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'يحدّد جهاز Apple من تلقاء نفسه الصوت الذي يصل إلى جهاز الاستقبال دون تعديل. أما DTS وTrueHD فيُفكّ ترميزهما دائمًا على الجهاز أولًا.';

  @override
  String get settingsAudioPassthroughOutput => 'إخراج التمرير المباشر';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'الأداة التي تتولى تحزيم إشارات Bitstream لوصلة HDMI. جرّب محزّم التطبيق إذا كان التمرير المباشر صامتًا أو متقطعًا على هذا الجهاز.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'تلقائي، محزّم النظام (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'محزّم التطبيق (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'التطبيق (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'محزّم التطبيق لـ TrueHD فقط';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'التطبيق (TrueHD فقط)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'يعمل مع معظم أجهزة التلفاز والاستقبال. ابدأ بهذا الخيار.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'جرّب هذا الخيار إذا كان التمرير المباشر صامتًا أو متقطعًا مع الوضع التلقائي.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'جرّب هذا الخيار إذا كان TrueHD يعمل دون Atmos مع الوضع التلقائي، في حين لا يبدأ تشغيل الصيغ الأخرى مع محزّم التطبيق.';

  @override
  String get settingsAudioPassthroughFallback =>
      'فك ترميز التمرير المباشر الصامت';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'إذا تعذّر على مخرج الصوت تشغيل مسار التمرير المباشر وبقي صامتًا، فسيُفكّ ترميزه على هذا الجهاز بدلًا من ذلك.';

  @override
  String get settingsDownmixToStereoDescription =>
      'مزج الصوت كاملًا بعد فك ترميزه إلى قناتين صوتيتين.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'تمرير مباشر لإشارة Bitstream بصيغة E-AC-3، بما في ذلك Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'تمرير مباشر لإشارة Bitstream بصيغة DTS-HD، بما في ذلك DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'تمرير مباشر لإشارة Bitstream بصيغة TrueHD، بما في ذلك Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'تمرير مباشر لـ TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'القدرات الصوتية المكتشفة';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'لا تتوفر بيانات لقدرات التشغيل الحالية حتى الآن.';

  @override
  String get settingsAudioRouteLabel => 'المسار';

  @override
  String get settingsAudioDecodeLabel => 'فك الترميز';

  @override
  String get settingsAudioPassthroughLabel => 'تمرير مباشر';

  @override
  String get settingsAudioHdRoute => 'مسار صوت HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'بلوتوث';

  @override
  String get settingsAudioRouteSpeaker => 'مكبّر الصوت';

  @override
  String get settingsAudioRouteHeadphones => 'سماعات الرأس';

  @override
  String settingsAudioPcmChannels(int count) {
    return 'PCM (القنوات: $count)';
  }

  @override
  String get nightMode => 'الوضع الليلي';

  @override
  String get compressDynamicRange => 'ضغط النطاق الديناميكي';

  @override
  String get advancedMpv => 'إعدادات mpv المتقدمة';

  @override
  String get enableCustomMpvConf => 'تفعيل ملف mpv.conf مخصص';

  @override
  String get applyMpvConfBeforePlayback =>
      'تطبيق ملف mpv.conf يحدّده المستخدم قبل بدء التشغيل';

  @override
  String get unsafeAdvancedMpvOptions => 'خيارات mpv المتقدمة غير الآمنة';

  @override
  String get unsafeMpvOptionsDescription =>
      'السماح بمجموعة أوسع من خيارات mpv. قد يسبّب ذلك خللًا في التشغيل.';

  @override
  String get hardwareDecoding => 'فك الترميز بالأجهزة';

  @override
  String get hardwareDecodingSubtitle =>
      'قد يحسّن الأداء، لكنه قد يسبّب مشكلات في التشغيل على بعض الأجهزة.';

  @override
  String get nextUpAndQueuing => 'التالي وقائمة الانتظار';

  @override
  String get nextUpDisplay => 'طريقة عرض «التالي»';

  @override
  String get extended => 'موسّع';

  @override
  String get minimal => 'مبسّط';

  @override
  String get nextUpTimeout => 'مهلة عرض «التالي»';

  @override
  String secondsValue(int value) {
    return '$value ث';
  }

  @override
  String get mediaQueuing => 'قائمة انتظار الوسائط';

  @override
  String get autoQueueNextEpisodes =>
      'إضافة الحلقات التالية إلى قائمة الانتظار تلقائيًا';

  @override
  String get stillWatchingPrompt => 'تنبيه «هل ما زلت تشاهد؟»';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'بعد $episodes من الحلقات / $hours س';
  }

  @override
  String get resumeAndSkip => 'الاستئناف والتخطي';

  @override
  String get resumeRewind => 'الترجيع عند الاستئناف';

  @override
  String get unpauseRewind => 'الترجيع بعد الإيقاف المؤقت';

  @override
  String get fiveSeconds => '5 ثوانٍ';

  @override
  String get tenSeconds => '10 ثوانٍ';

  @override
  String get fifteenSeconds => '15 ثانية';

  @override
  String get thirtySeconds => '30 ثانية';

  @override
  String get skipBackLength => 'مدة التخطي للخلف';

  @override
  String get skipForwardLength => 'مدة التخطي للأمام';

  @override
  String get customMpvConfPath => 'مسار مخصص لملف mpv.conf';

  @override
  String get notSetMpvConf =>
      'غير محدد. سيحاول Moonfin استخدام ملف mpv.conf افتراضي في مجلدات التطبيق والبيانات.';

  @override
  String get selectMpvConf => 'اختيار ملف mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'تنطبق إعدادات التنسيق (الحجم واللون والإزاحة) على الترجمات النصية (SRT، VTT، TTML). تستخدم ترجمات ASS/SSA تنسيقها المضمّن ما لم يُوقَف خيار «التشغيل المباشر لـ ASS/SSA». لا يمكن إعادة تنسيق الترجمات النقطية (PGS، DVB، VobSub).';

  @override
  String get defaultSubtitleLanguage => 'لغة الترجمة الافتراضية';

  @override
  String get subtitleDownloadLanguages => 'لغات تنزيل الترجمة';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'لغات البحث عند تنزيل الترجمة، بحد أقصى 5 لغات. يبحث الخيار التلقائي عن لغة واحدة تُختار حسب لغة الترجمة الافتراضية أو لغة الفيديو.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'اللغة الثانوية المفضلة للترجمة';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'إظهار مسار ترجمة ثانٍ في الوقت نفسه. وعندئذٍ تطلب قائمة الترجمة اختيار المسار الأساسي أو الثانوي أولًا';

  @override
  String get defaultToNoSubtitles => 'بدون ترجمة افتراضيًا';

  @override
  String get turnOffSubtitlesByDefault => 'إيقاف الترجمة افتراضيًا';

  @override
  String get subtitleSize => 'حجم الترجمة';

  @override
  String get primarySubtitleSlot => 'المسار الأساسي';

  @override
  String get secondarySubtitleSlot => 'المسار الثانوي';

  @override
  String get secondarySubtitleTrack => 'الترجمة الثانوية';

  @override
  String get secondaryDelayAdjustment => 'ضبط التأخير الثانوي';

  @override
  String decreaseValue(String setting) {
    return 'تقليل $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'زيادة $setting';
  }

  @override
  String get textFillColor => 'لون تعبئة النص';

  @override
  String get backgroundColor => 'لون الخلفية';

  @override
  String get textStrokeColor => 'لون حدود النص';

  @override
  String get subtitleCustomization => 'تخصيص الترجمة';

  @override
  String get subtitleCustomizationDescription => 'تخصيص مظهر الترجمة';

  @override
  String get subtitleMode => 'وضع الترجمة';

  @override
  String get subtitleModeFlagged => 'المُؤَشَّر عليها';

  @override
  String get subtitleModeAlways => 'دائمًا';

  @override
  String get subtitleModeForeign => 'الأجنبية';

  @override
  String get subtitleModeForced => 'الإجبارية';

  @override
  String get subtitleModeFlaggedDescription =>
      'يشغّل المسارات الموسومة داخليًا في البيانات الوصفية لملف الوسائط بأنها «افتراضية» أو «إجبارية».';

  @override
  String get subtitleModeAlwaysDescription =>
      'يحمّل الترجمة ويعرضها تلقائيًا في كل مرة يبدأ فيها الفيديو.';

  @override
  String get subtitleModeForeignDescription =>
      'يفعّل الترجمة تلقائيًا إذا كان المسار الصوتي الافتراضي بلغة أجنبية.';

  @override
  String get subtitleModeForcedDescription =>
      'لا يحمّل إلا مسارات الترجمة الموسومة صراحةً بعلامة «إجبارية» في البيانات الوصفية.';

  @override
  String get subtitleModeNoneDescription =>
      'يعطّل التحميل التلقائي للترجمة تمامًا.';

  @override
  String get fallbackSubtitleLanguage => 'لغة الترجمة الاحتياطية';

  @override
  String get subtitleStream => 'مسار الترجمة';

  @override
  String get subtitlePreviewText => 'يقفز الثعلب البني السريع فوق الكلب الكسول';

  @override
  String get verticalOffset => 'إزاحة عمودية';

  @override
  String get pgsDirectPlay => 'التشغيل المباشر لـ PGS';

  @override
  String get directPlayPgsSubtitles => 'التشغيل المباشر لترجمات PGS';

  @override
  String get assSsaDirectPlay => 'التشغيل المباشر لـ ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles => 'التشغيل المباشر لترجمات ASS/SSA';

  @override
  String get white => 'أبيض';

  @override
  String get black => 'أسود';

  @override
  String get yellow => 'أصفر';

  @override
  String get green => 'أخضر';

  @override
  String get cyan => 'سماوي';

  @override
  String get red => 'أحمر';

  @override
  String get transparent => 'شفاف';

  @override
  String get semiTransparentBlack => 'أسود شبه شفاف';

  @override
  String get semiTransparentWhite => 'أبيض شبه شفاف';

  @override
  String get lightGray => 'رمادي فاتح';

  @override
  String get darkGray => 'رمادي داكن';

  @override
  String get blue => 'أزرق';

  @override
  String get magenta => 'أرجواني';

  @override
  String get global => 'عام';

  @override
  String get desktop => 'سطح المكتب';

  @override
  String get mobile => 'الهاتف المحمول';

  @override
  String get tv => 'التلفزيون';

  @override
  String loadedProfileSettings(String profile) {
    return 'تم تحميل إعدادات الملف الشخصي $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'تعذّر تحميل إعدادات الملف الشخصي $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'تمت مزامنة الإعدادات المحلية مع الملف الشخصي $profile.';
  }

  @override
  String get syncing => 'تتم المزامنة...';

  @override
  String resetProfileTitle(String profile) {
    return 'إعادة تعيين $profile؟';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'سيؤدي هذا إلى حذف الملف الشخصي $profile من الخادم وإعادة جميع الإعدادات المُزامَنة على هذا الجهاز إلى قيمها الافتراضية.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'سيؤدي هذا إلى حذف جميع الملفات الشخصية المحفوظة من الخادم وإعادة جميع الإعدادات المُزامَنة على هذا الجهاز إلى قيمها الافتراضية.';

  @override
  String profileReset(String profile) {
    return 'تمت إعادة تعيين الملف الشخصي $profile إلى الإعدادات الافتراضية.';
  }

  @override
  String get resetRatingsTitle => 'إعادة تعيين التقييمات؟';

  @override
  String get resetRatingsDescription =>
      'سيؤدي هذا إلى إعادة جميع إعدادات التقييمات إلى قيمها الافتراضية، بما في ذلك المصادر المعروضة وترتيب ظهورها.';

  @override
  String get ratingsReset =>
      'تمت إعادة تعيين التقييمات إلى الإعدادات الافتراضية.';

  @override
  String failedToResetProfile(String profile) {
    return 'تعذّرت إعادة تعيين الملف الشخصي $profile.';
  }

  @override
  String get profileSyncHidden => 'مزامنة الملف الشخصي مخفية';

  @override
  String get enablePluginSyncDescription =>
      'فعّل «مزامنة المكوّن الإضافي للخادم» في إعدادات المكوّن الإضافي لإظهار عناصر التحكم في الملف الشخصي هنا.';

  @override
  String get quality => 'الجودة';

  @override
  String get defaultDownloadQuality => 'جودة التنزيل الافتراضية';

  @override
  String get network => 'الشبكة';

  @override
  String get wifiOnlyDownloads => 'التنزيل عبر WiFi فقط';

  @override
  String get tvOfflineDownloads => 'تفعيل التنزيلات دون اتصال';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'إظهار خيارات التنزيل في صفحات العناصر';

  @override
  String get reportDownloadsActivity => 'إظهار التنزيلات على الخادم';

  @override
  String get reportDownloadsActivitySubtitle =>
      'السماح لمسؤول الخادم برؤية تنزيلاتك المحوَّل ترميزها في لوحة التحكم';

  @override
  String get onlyDownloadOnWifi => 'التنزيل عند الاتصال بشبكة WiFi فقط';

  @override
  String get storage => 'التخزين';

  @override
  String get storageUsed => 'مساحة التخزين المستخدمة';

  @override
  String get manage => 'إدارة';

  @override
  String get calculating => 'جارٍ الحساب...';

  @override
  String get downloadLocation => 'موقع التنزيل';

  @override
  String get defaultLabel => 'الافتراضي';

  @override
  String get sdCard => 'بطاقة SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'يسمح Android لتطبيق Moonfin بالكتابة في مجلداته الخاصة فقط، ولا يحتوي هذا الجهاز على وحدة تخزين قابلة للإزالة. فعّل خيار «حفظ في مجلد التنزيلات» أعلاه لتخزين التنزيلات في موقع يمكن للتطبيقات الأخرى الوصول إليه.';

  @override
  String get saveToDownloadsFolder => 'حفظ في مجلد التنزيلات';

  @override
  String get downloadsVisibleToOtherApps =>
      'Downloads/Moonfin — مرئي للتطبيقات الأخرى';

  @override
  String get dangerZone => 'منطقة الخطر';

  @override
  String get clearAllDownloads => 'مسح جميع التنزيلات';

  @override
  String get original => 'أصلي';

  @override
  String get changeDownloadLocation => 'تغيير موقع التنزيل';

  @override
  String get changeDownloadLocationDescription =>
      'ستُحفظ التنزيلات الجديدة في المجلد المحدد. أما التنزيلات الموجودة فستبقى في موقعها الحالي، ويمكن إدارتها من إعدادات التخزين.';

  @override
  String get confirm => 'تأكيد';

  @override
  String get cannotWriteToFolder =>
      'تعذّرت الكتابة في المجلد المحدد. يُرجى اختيار موقع آخر أو منح أذونات التخزين.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'هل تريد الحفظ في مجلد التنزيلات؟';

  @override
  String get saveToDownloadsFolderDescription =>
      'ستُحفظ الوسائط المُنزَّلة في مجلد Downloads/Moonfin على جهازك، وستكون هذه الملفات مرئية لتطبيقات أخرى مثل معرض الصور أو مشغّل الموسيقى.\n\nأما التنزيلات الموجودة فستبقى في موقعها الحالي.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'تحويل الترميز: الوقت المتبقي غير متاح';

  @override
  String get enable => 'تفعيل';

  @override
  String get clearAllDownloadsWarning =>
      'سيؤدي هذا إلى حذف جميع الوسائط المُنزَّلة، ولا يمكن التراجع عن هذا الإجراء.';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get navigationStyle => 'نمط التنقل';

  @override
  String get topBar => 'الشريط العلوي';

  @override
  String get leftSidebar => 'الشريط الجانبي الأيسر';

  @override
  String get showShuffleButton => 'إظهار زر «فاجئني»';

  @override
  String get showGenresButton => 'إظهار زر التصنيفات';

  @override
  String get showFavoritesButton => 'إظهار زر المفضلة';

  @override
  String get showLiveTvButton => 'إظهار زر البث التلفزيوني المباشر';

  @override
  String get showDownloadsButton => 'إظهار زر التنزيلات';

  @override
  String get showLibrariesInButton => 'إظهار زر المكتبات';

  @override
  String get showLibrariesIndividually => 'إظهار المكتبات منفصلة';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'إظهار كل مكتبة بزر مستقل في شريط التنقل بدلًا من إدراجها في قائمة المكتبات';

  @override
  String get navbarAlwaysExpanded => 'إظهار تسميات شريط التنقل دائمًا';

  @override
  String get showSeerrButton => 'إظهار زر Seerr';

  @override
  String get navbarOpacity => 'عتامة شريط التنقل';

  @override
  String get navbarColor => 'لون شريط التنقل';

  @override
  String get mediaBarOverlayColor => 'لون التراكب';

  @override
  String get mediaBarOverlayOpacity => 'عتامة التراكب';

  @override
  String get gray => 'رمادي';

  @override
  String get darkBlue => 'أزرق داكن';

  @override
  String get purple => 'بنفسجي';

  @override
  String get teal => 'أزرق مخضر';

  @override
  String get navy => 'كحلي';

  @override
  String get charcoal => 'فحمي';

  @override
  String get brown => 'بني';

  @override
  String get darkRed => 'أحمر داكن';

  @override
  String get darkGreen => 'أخضر داكن';

  @override
  String get slate => 'أردوازي';

  @override
  String get indigo => 'نيلي';

  @override
  String get libraryDisplay => 'عرض المكتبة';

  @override
  String get posterLabel => 'الملصق';

  @override
  String get thumbnailLabel => 'الصورة المصغرة';

  @override
  String get bannerLabel => 'بانر';

  @override
  String get overridePerLibrarySettings => 'تجاوز إعدادات كل مكتبة';

  @override
  String get applyImageTypeToAllLibraries =>
      'تطبيق نوع الصورة على جميع المكتبات';

  @override
  String get multiServerLibraries => 'مكتبات متعددة الخوادم';

  @override
  String get showLibrariesFromAllServers =>
      'إظهار المكتبات من جميع الخوادم المتصلة';

  @override
  String get mergeLibrariesByType =>
      'دمج مكتبات الأفلام والمسلسلات التلفزيونية';

  @override
  String get mergeLibrariesByTypeDescription =>
      'عند تفعيل المكتبات متعددة الخوادم، تُعرَض مكتبة أفلام واحدة ومكتبة مسلسلات تلفزيونية واحدة لجميع الخوادم، ويُدرَج أي عمل تضمه عدة خوادم مرة واحدة فقط.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'على $count خادم',
      many: 'على $count خادمًا',
      few: 'على $count خوادم',
      two: 'على خادمين',
      one: 'على خادم واحد',
      zero: 'غير متاح على أي خادم',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'لم يتغير على $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'المضاف والصادر مؤخرًا';

  @override
  String get hideWatchedInRecentRows => 'إخفاء المُشاهَد';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'إخفاء المحتوى المُشاهَد من صفوف المضاف مؤخرًا والصادر مؤخرًا في الرئيسية.';

  @override
  String get mergeRecentRowsByType => 'دمج صفوف المضاف مؤخرًا حسب النوع';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'دمج المكتبات المنفصلة من النوع نفسه في صفّي «المضاف مؤخرًا» و«الصادر مؤخرًا» بالرئيسية.';

  @override
  String get libraryView => 'عرض المكتبة';

  @override
  String get libraryStyle => 'نمط مكتبة الفيديو';

  @override
  String get libraryStyleDescription =>
      '«الكلاسيكي» هو الشريط العلوي الأصلي بأزرار الأيقونات. أما «الحديث» فيضع البحث وأزرار الفرز والتجميع والتصفية مع تسمياتها في شريط واحد، في حين ينقل «المُثبَّت» عناصر التحكم والأحرف إلى لوحة جانبية.';

  @override
  String get libraryStyleDescriptionPhone =>
      '«الكلاسيكي» هو الشريط العلوي الأصلي بأزرار الأيقونات. أما «الحديث» فيضيف شرائح الفرز والتجميع والتصفية مع تسمياتها أسفل البحث، في حين يُبقي «المُثبَّت» عناصر التحكم في شريط أسفل الشاشة.';

  @override
  String get libraryStyleClassic => 'كلاسيكي';

  @override
  String get libraryStyleModern => 'عصري';

  @override
  String get libraryStyleDocked => 'مثبّت';

  @override
  String get bookLibraryStyle => 'نمط مكتبة الكتب';

  @override
  String get bookLibraryStyleDescription =>
      '«الكلاسيكي» يعرض الأرفف الأصلية أسفل عنوان مميّز. «غرفة القراءة» تبرز ما تقرؤه حاليًا في بطاقات كبيرة. و«متجر الكتب» يتيح تصفّح المكتبة كاملة في شبكة.';

  @override
  String get bookLibraryStyleClassic => 'كلاسيكي';

  @override
  String get bookLibraryStyleReadingRoom => 'غرفة القراءة';

  @override
  String get bookLibraryStyleBookstore => 'متجر الكتب';

  @override
  String get musicLibraryStyle => 'نمط مكتبة الموسيقى';

  @override
  String get musicLibraryStyleDescription =>
      '«الكلاسيكي» يعرض الصفوف الأصلية أسفل بطاقة «تابع من حيث توقفت». «الوصول السريع» يبدأ بشبكة لأحدث ألبوماتك وقوائم تشغيلك. و«الغامر» يتصدّره الألبوم الذي تستمع إليه حاليًا.';

  @override
  String get musicLibraryStyleClassic => 'كلاسيكي';

  @override
  String get musicLibraryStyleQuickAccess => 'الوصول السريع';

  @override
  String get musicLibraryStyleImmersive => 'غامر';

  @override
  String get jumpBackIn => 'عُد من حيث توقفت';

  @override
  String get yourPlaylists => 'قوائم تشغيلك';

  @override
  String get fromThisAlbum => 'من هذا الألبوم';

  @override
  String get searchMusic => 'بحث في الموسيقى';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سلسلة',
      many: '$count سلسلة',
      few: '$count سلاسل',
      two: 'سلسلتان',
      one: 'سلسلة واحدة',
      zero: 'لا توجد سلاسل',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return 'قيد التقدم: $count';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تصفح جميع الأعمال ($count)',
      many: 'تصفح جميع الأعمال ($count)',
      few: 'تصفح جميع الأعمال ($count)',
      two: 'تصفح العملين',
      one: 'تصفح عمل واحد',
      zero: 'لا توجد أعمال للتصفح',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'بحث في الكتب';

  @override
  String get libraryShowLabel => 'إظهار';

  @override
  String get libraryAToZ => 'من أ إلى ي';

  @override
  String get libraryJumpToLetter => 'الانتقال إلى حرف';

  @override
  String get groupItemsIntoCollections => 'تجميع العناصر في مجموعات';

  @override
  String get hideCollectionAssociatedItems =>
      'إخفاء عناصر المكتبة المرتبطة بمجموعات عند تصفّح المكتبات';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'تنبيه بشأن تجميع المكتبة';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'لاستخدام هذا الإعداد، يُرجى التأكّد من تفعيل «تجميع الأفلام في مجموعات» أو «تجميع المسلسلات في مجموعات» أو كليهما ضمن إعدادات عرض مكتبتك على خادم Jellyfin أو Emby.';

  @override
  String get libraryVisibility => 'ظهور المكتبة';

  @override
  String get libraryVisibilityDescription =>
      'التحكم في إظهار كل مكتبة في الرئيسية. أعد تشغيل Moonfin لتطبيق التغييرات.';

  @override
  String get showInNavigation => 'إظهار في قائمة التنقل';

  @override
  String get showInLatestMedia => 'إظهار في الوسائط المضافة والصادرة مؤخرًا';

  @override
  String get libraryOrder => 'ترتيب المكتبات';

  @override
  String get libraryOrderSubtitle => 'اختر ترتيب مكتباتك';

  @override
  String get libraryOrderDescription =>
      'تظهر مكتباتك بهذا الترتيب في «وسائطي»، وصفوف المضاف مؤخرًا، وشريط التنقل. يُحفظ الترتيب في حسابك على الخادم، لذا تستخدمه التطبيقات الأخرى التي تسجّل الدخول إليها أيضًا.';

  @override
  String get libraryOrderTvHint =>
      'اضغط يسارًا أو يمينًا لتحريك المكتبة المحددة.';

  @override
  String get libraryOrderSaveFailed => 'تعذّر حفظ ترتيب المكتبات';

  @override
  String get sourceLibraries => 'مكتبات المصدر';

  @override
  String get sourceCollections => 'مجموعات المصدر';

  @override
  String get excludedGenres => 'التصنيفات المستبعدة';

  @override
  String get selectAll => 'تحديد الكل';

  @override
  String itemsSelected(int count) {
    return 'تم تحديد $count';
  }

  @override
  String get mediaBar => 'شريط الوسائط';

  @override
  String get mediaSources => 'مصادر الوسائط';

  @override
  String get behavior => 'السلوك';

  @override
  String get seconds => 'ثوانٍ';

  @override
  String get mediaBarMode => 'نمط شريط الوسائط';

  @override
  String get mediaBarModeDescription =>
      'اختر من بين أنماط شريط الوسائط المختلفة أو أوقفه';

  @override
  String get peekHomeRows => 'إظهار جزء من صفوف الرئيسية';

  @override
  String get peekHomeRowsDescription =>
      'إظهار النصف العلوي من الصف الأول عند الحافة السفلية لشريط الوسائط';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'إيقاف';

  @override
  String get mediaBarModeBookshelf => 'رف الكتب';

  @override
  String get mediaBarModeGallery => 'المعرض';

  @override
  String get mediaBarModeBanner => 'بانر';

  @override
  String get mediaBarModeAya => 'آيا';

  @override
  String get enableMediaBar => 'تفعيل شريط الوسائط';

  @override
  String get showFeaturedContentSlideshow =>
      'إظهار عرض شرائح المحتوى المميز في الرئيسية';

  @override
  String get contentType => 'نوع المحتوى';

  @override
  String get mediaBarSourceType => 'المصدر';

  @override
  String get mediaBarSourceRandom => 'عشوائي';

  @override
  String get mediaBarSortOrder => 'ترتيب الفرز';

  @override
  String get mediaBarSortOrderDescription =>
      'ترتيب عرض الشرائح المحددة في شريط الوسائط';

  @override
  String get mediaBarSortDefault => 'الترتيب الافتراضي للمصدر';

  @override
  String get mediaBarSortRandom => 'عشوائي';

  @override
  String get mediaBarSortDateAddedNewest => 'تاريخ الإضافة (الأحدث أولًا)';

  @override
  String get mediaBarSortDateAddedOldest => 'تاريخ الإضافة (الأقدم أولًا)';

  @override
  String get mediaBarSortReleaseDateNewest => 'تاريخ الإصدار (الأحدث أولًا)';

  @override
  String get mediaBarSortReleaseDateOldest => 'تاريخ الإصدار (الأقدم أولًا)';

  @override
  String get mediaBarNewReleaseBanner => 'بانر الإصدار الجديد';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'المدة التي تبقى خلالها الحلقة جديدة بعد عرضها.';

  @override
  String get mediaBarNewSeries => 'مسلسل جديد';

  @override
  String get mediaBarNewSeason => 'موسم جديد';

  @override
  String get mediaBarNewEpisode => 'حلقة جديدة';

  @override
  String get mediaBarNewEpisodes => 'حلقات جديدة';

  @override
  String get mediaBarNewMovie => 'فيلم جديد';

  @override
  String get mediaBarNewReleasesSection => 'الإصدارات الجديدة';

  @override
  String get mediaBarSourceNewReleasesAll => 'الإصدارات الجديدة';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'تمييز المسلسلات والمواسم والحلقات والأفلام الجديدة.';

  @override
  String get mediaBarNewReleaseKinds => 'التسميات';

  @override
  String get mediaBarNewEpisodeDays => 'مدة تمييز الحلقة الجديدة';

  @override
  String get mediaBarNewMovieDays => 'مدة تمييز الفيلم الجديد';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'المدة التي يبقى فيها الفيلم مميَّزًا بتسمية «فيلم جديد» بعد صدوره. غالبًا ما تصل الأفلام السينمائية إلى الخوادم بعد فترة من طرحها، لذا اختر مدة أطول من مدة الحلقات.';

  @override
  String get mediaBarNewMovieDetail => 'إظهار العبارة الترويجية';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'إظهار العبارة الترويجية للفيلم أسفل تسمية «فيلم جديد». وإذا لم تتوفر، تبقى التسمية وحدها.';

  @override
  String get mediaBarFollowedFirst => 'المسلسلات المتابَعة أولًا';

  @override
  String get mediaBarFollowedFirstDescription =>
      'تظهر المسلسلات التي بدأتها أو أضفتها إلى المفضلة أولًا.';

  @override
  String get moviesAndTvShows => 'الأفلام والمسلسلات التلفزيونية';

  @override
  String get moviesOnly => 'الأفلام فقط';

  @override
  String get tvShowsOnly => 'المسلسلات فقط';

  @override
  String get itemCount => 'عدد العناصر';

  @override
  String get noneSelected => 'لا شيء محدد';

  @override
  String get noneExcluded => 'لا شيء مستبعد';

  @override
  String get autoAdvance => 'الانتقال التلقائي';

  @override
  String get autoAdvanceSlides => 'الانتقال تلقائيًا إلى الشريحة التالية';

  @override
  String get autoAdvanceInterval => 'الفاصل الزمني للانتقال التلقائي';

  @override
  String get trailerPreview => 'معاينة العرض التشويقي';

  @override
  String get autoPlayTrailers =>
      'تشغيل العروض التشويقية تلقائيًا في شريط الوسائط بعد 3 ثوانٍ';

  @override
  String get trailerAudio => 'صوت العروض التشويقية';

  @override
  String get enableTrailerAudio => 'تفعيل صوت العروض التشويقية في شريط الوسائط';

  @override
  String get trailerVolume => 'مستوى صوت العروض التشويقية';

  @override
  String get trailerVolumeDescription =>
      'مستوى صوت العروض التشويقية في شريط الوسائط';

  @override
  String get trailerCaptions => 'ترجمة العروض التشويقية';

  @override
  String get trailerCaptionsDescription =>
      'إظهار الترجمة النصية في العروض التشويقية على YouTube';

  @override
  String get episodePreview => 'معاينة الحلقة';

  @override
  String get mediaPreview => 'معاينة الوسائط';

  @override
  String get episodePreviewDescription =>
      'تشغيل معاينة مدمجة مدتها 30 ثانية للبطاقات عند تحديدها أو تمرير المؤشر فوقها أو الضغط المطوّل عليها';

  @override
  String get mediaPreviewDescription =>
      'تشغيل معاينة مدمجة مدتها 30 ثانية للبطاقات عند تحديدها أو تمرير المؤشر فوقها أو الضغط المطوّل عليها';

  @override
  String get previewAudio => 'صوت المعاينة';

  @override
  String get enablePreviewAudio => 'تفعيل صوت معاينات الوسائط';

  @override
  String get previewVolume => 'مستوى صوت المعاينة';

  @override
  String get previewVolumeDescription =>
      'مستوى صوت معاينات الوسائط على البطاقات';

  @override
  String get latestMedia => 'الوسائط المضافة مؤخرًا';

  @override
  String get recentlyReleased => 'الصادر مؤخرًا';

  @override
  String get recentlyReleasedSeriesType => 'فرز المسلسلات الصادرة مؤخرًا حسب';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'فرز صفوف الرئيسية للمسلسلات الصادرة مؤخرًا حسب المسلسل أو أحدث موسم أو تاريخ بث أحدث حلقة';

  @override
  String get myMedia => 'وسائطي';

  @override
  String get myMediaSmall => 'وسائطي (صغير)';

  @override
  String get continueWatching => 'متابعة المشاهدة';

  @override
  String get resumeAudio => 'استئناف الصوتيات';

  @override
  String get resumeBooks => 'استئناف الكتب';

  @override
  String get activeRecordings => 'التسجيلات النشطة';

  @override
  String get playlists => 'قوائم التشغيل';

  @override
  String get liveTV => 'البث التلفزيوني المباشر';

  @override
  String get favoriteChannels => 'القنوات المفضلة';

  @override
  String get resetToDefaults => 'استعادة الإعدادات الافتراضية';

  @override
  String get homeRowPosterSize => 'حجم الملصقات في صفوف الرئيسية';

  @override
  String get configureImageTypeForEachRow =>
      'تحديد نوع الصورة لكل صف مفعّل في الرئيسية';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'دمج «متابعة المشاهدة» و«التالي»';

  @override
  String get combineBothRows => 'دمج الصفّين في قسم واحد بالرئيسية';

  @override
  String get continueWatchingDefaultAction => 'الإجراء الافتراضي';

  @override
  String get continueWatchingDefaultActionDescription =>
      'ما يحدث عند اختيار عنصر في «متابعة المشاهدة» أو «التالي»';

  @override
  String get goToDetailsScreen => 'الانتقال إلى التفاصيل';

  @override
  String get playImmediately => 'تشغيل فورًا';

  @override
  String get nextUpMaxDays => 'الحد الأقصى للأيام في «التالي»';

  @override
  String get nextUpMaxDaysDescription =>
      'المدة التي يبقى فيها المسلسل ضمن «التالي» بعد آخر مشاهدة';

  @override
  String daysValue(int days) {
    return '$days من الأيام';
  }

  @override
  String get fullScreenRows => 'صفوف الرئيسية الموسّعة';

  @override
  String get fullScreenRowsDescription =>
      'قصر صفوف الرئيسية على صف واحد في كل شاشة';

  @override
  String get homeRowsPadding => 'تباعد الصفوف';

  @override
  String get homeRowsPaddingDescription => 'تخصيص التباعد بين صفوف الرئيسية';

  @override
  String get homeRowsPaddingClassic => 'تباعد الصفوف الكلاسيكية';

  @override
  String get homeRowsPaddingModern => 'تباعد الصفوف الحديثة';

  @override
  String get homeRowsGenresAndStudios => 'التصنيفات والاستوديوهات';

  @override
  String get homeRowsExternalLists => 'القوائم الخارجية';

  @override
  String get homeRowsStreamingServices => 'خدمات البث';

  @override
  String get perRowSettings => 'إعدادات كل صف';

  @override
  String get autoLogin => 'تسجيل الدخول التلقائي';

  @override
  String get lastUser => 'آخر مستخدم';

  @override
  String get currentUser => 'المستخدم الحالي';

  @override
  String get alwaysAuthenticate => 'المصادقة دائمًا';

  @override
  String get requirePasswordWithToken =>
      'اشتراط كلمة المرور حتى مع وجود رمز دخول محفوظ';

  @override
  String get confirmExit => 'تأكيد الخروج';

  @override
  String get showConfirmationBeforeExiting => 'إظهار رسالة تأكيد قبل الخروج';

  @override
  String get blockContentWithRatings =>
      'حظر المحتوى ذي التصنيفات العمرية التالية:';

  @override
  String get noContentRatingsFound =>
      'لم يُعثَر على تصنيفات عمرية في هذا الخادم بعد.';

  @override
  String get couldNotLoadServerRatings =>
      'تعذّر تحميل تقييمات الخادم. تُعرَض التقييمات المحفوظة فقط.';

  @override
  String get couldNotRefreshRatings =>
      'تعذّر تحديث التقييمات من الخادم. تُعرَض التقييمات المحفوظة.';

  @override
  String get enablePinCode => 'تفعيل رمز PIN';

  @override
  String get pinSynced => 'تمت مزامنة رمز PIN';

  @override
  String get pinResetFailed =>
      'تعذّر مسح رمز PIN على الخادم. إذا كان لا يزال مضبوطًا، فاطلب من مسؤول الخادم إزالته.';

  @override
  String get requirePinToAccess => 'اشتراط رمز PIN للوصول إلى حسابك';

  @override
  String get changePin => 'تغيير رمز PIN';

  @override
  String get setNewPinCode => 'تعيين رمز PIN جديد';

  @override
  String get removePin => 'إزالة رمز PIN';

  @override
  String get removePinProtection => 'إزالة الحماية برمز PIN';

  @override
  String get screensaver => 'شاشة التوقف';

  @override
  String get inAppScreensaver => 'شاشة التوقف داخل التطبيق';

  @override
  String get enableBuiltInScreensaver => 'تفعيل شاشة التوقف المدمجة';

  @override
  String get mode => 'الوضع';

  @override
  String get libraryArt => 'الصور الفنية للمكتبة';

  @override
  String get logo => 'الشعار';

  @override
  String get clock => 'الساعة';

  @override
  String get timeout => 'المهلة';

  @override
  String minutesShort(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get dimmingLevel => 'مستوى التعتيم';

  @override
  String get screensaverDuringAudio => 'الإظهار أثناء الموسيقى والكتب الصوتية';

  @override
  String get screensaverDuringAudioDescription =>
      'السماح ببدء شاشة التوقف أثناء تشغيل الصوت، حتى لا تبقى صورة الغلاف ثابتة على الشاشة لساعات.';

  @override
  String get sleepAfterIdle => 'السماح للتلفاز بالسكون بعد';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'إغلاق Moonfin بعد مرور هذه المدة دون ضغط أي زر، حتى تتولى شاشة التوقف ومؤقت النوم في تلفازك المهمة. يُنهى تشغيل أي محتوى متوقف مؤقتًا أولًا للحفاظ على نقطة الاستئناف.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'بعد انقضاء هذه المدة دون الضغط على أي زر، يعود العرض إلى شاشة التوقف وإعداد السكون في جهاز Apple TV. ويبقى Moonfin مفتوحًا لتتابع من حيث توقفت.';

  @override
  String get maxAgeRating => 'الحد الأقصى للتصنيف العمري';

  @override
  String get any => 'أي';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'اشتراط التصنيف العمري';

  @override
  String get onlyShowRatedContent => 'عرض المحتوى المُقيَّم فقط';

  @override
  String get displayClockDuringScreensaver =>
      'عرض الساعة أثناء تشغيل شاشة التوقف';

  @override
  String get clockModeStatic => 'ثابت';

  @override
  String get clockModeBouncing => 'حركة ارتدادية';

  @override
  String get screensaverGeneralSettings => 'الإعدادات العامة';

  @override
  String get screensaverVisualComponents => 'العناصر المرئية';

  @override
  String get screensaverLibraryContent => 'محتوى المكتبة';

  @override
  String get screensaverBackdrop => 'الخلفية';

  @override
  String get screensaverBackdropBlack => 'أسود';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'هادئ';

  @override
  String get screensaverBackdropNeonPulse => 'نبض النيون';

  @override
  String get screensaverBackdropAurora => 'الشفق القطبي';

  @override
  String get screensaverAdditionalComponent => 'عنصر إضافي';

  @override
  String get screensaverComponentMoonfinLogo => 'شعار Moonfin';

  @override
  String get screensaverComponentRunner => 'عدّاء';

  @override
  String get screensaverComponentMovement => 'حركة العنصر';

  @override
  String get screensaverComponentPosition => 'موضع العنصر';

  @override
  String get screensaverComponentSize => 'حجم العنصر';

  @override
  String get screensaverSourceLibrariesDefault => 'الكل (الافتراضي)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (النقاد)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (الجمهور)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (المستخدمون)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'تقييم المجتمع';

  @override
  String get ratings => 'التقييمات';

  @override
  String get additionalRatings => 'تقييمات إضافية';

  @override
  String get mdblistWatchingNow => 'قيد المشاهدة على MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return 'المشاهدون: $count';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return 'المشاهدون الآن: $users · الأفلام: $movies · المسلسلات: $shows';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return 'مشاهدو اليوم: $users · الأفلام: $movies · المسلسلات: $shows';
  }

  @override
  String get showMdbListAndTmdbRatings => 'إظهار تقييمات MDBList وTMDB';

  @override
  String get ratingLabels => 'تسميات التقييم';

  @override
  String get showLabelsNextToIcons => 'إظهار التسميات بجوار أيقونات التقييم';

  @override
  String get ratingBadges => 'شارات التقييم';

  @override
  String get showDecorativeBadges => 'إظهار الشارات الزخرفية خلف التقييمات';

  @override
  String get episodeRatings => 'تقييمات الحلقات';

  @override
  String get showRatingsOnEpisodes => 'إظهار التقييمات على كل حلقة';

  @override
  String get ratingSources => 'مصادر التقييم';

  @override
  String get ratingSourcesDescription =>
      'تفعيل مصادر التقييم المعروضة في التطبيق وإعادة ترتيبها';

  @override
  String get pluginDetected => 'تم اكتشاف المكوّن الإضافي';

  @override
  String get pluginNotDetected => 'لم يُكتشف المكوّن الإضافي';

  @override
  String get pluginNotDetectedDescription =>
      'لم يُكتشف المكوّن الإضافي للخادم حاليًا. ولا تزال الإعدادات المحلية تستخدم قيمها المحفوظة أو القيم الافتراضية المدمجة.';

  @override
  String get moonbaseAddress => 'عنوان Moonbase';

  @override
  String get pluginConnected => 'متصل';

  @override
  String pluginConnectedVersion(String version) {
    return 'متصل، الإصدار $version';
  }

  @override
  String get pluginSyncOn => 'المزامنة مفعّلة';

  @override
  String get pluginSyncOff => 'المزامنة غير مفعّلة';

  @override
  String get syncProfileDescription =>
      'يتزامن هذا الجهاز مع الملف الشخصي الذي تختاره حتى تختار ملفًا آخر.';

  @override
  String get profileAppliesEverywhere => 'يُطبَّق في كل مكان';

  @override
  String get profileOverridesGlobal => 'يتجاوز الإعداد العام';

  @override
  String get profileThisDevice => 'هذا الجهاز';

  @override
  String get profileLoad => 'تحميل';

  @override
  String get profileLoadSubtitle => 'من الخادم إلى هذا الجهاز';

  @override
  String get profileSaveSubtitle => 'من هذا الجهاز إلى الخادم';

  @override
  String resetNamedProfile(String profile) {
    return 'إعادة ضبط ملف إعدادات $profile';
  }

  @override
  String get recentRequests => 'الطلبات الأخيرة';

  @override
  String get recentlyAdded => 'المضاف مؤخرًا';

  @override
  String get trending => 'الأكثر رواجًا';

  @override
  String get popularMovies => 'الأفلام الأكثر شعبية';

  @override
  String get movieGenres => 'تصنيفات الأفلام';

  @override
  String get upcomingMovies => 'الأفلام القادمة';

  @override
  String get studios => 'الاستوديوهات';

  @override
  String get popularSeries => 'المسلسلات الأكثر شعبية';

  @override
  String get seriesGenres => 'تصنيفات المسلسلات';

  @override
  String get upcomingSeries => 'المسلسلات القادمة';

  @override
  String get networks => 'الشبكات';

  @override
  String get tags => 'الوسوم';

  @override
  String get genresAndTags => 'التصنيفات والوسوم';

  @override
  String get seerrDiscoveryRows => 'صفوف استكشاف Seerr';

  @override
  String get seerrDiscoverSliders => 'أشرطة استكشاف Seerr';

  @override
  String get yourWatchlist => 'قائمة مشاهدتك';

  @override
  String get resetRowsToDefaults =>
      'إعادة تعيين الصفوف إلى الإعدادات الافتراضية';

  @override
  String get enableSeerr => 'تفعيل Seerr';

  @override
  String get showSeerrInNavigation =>
      'إظهار Seerr في قائمة التنقل (يتطلب المكوّن الإضافي للخادم)';

  @override
  String get seerrUnavailable =>
      'غير متاح لأن دعم Seerr معطّل في المكوّن الإضافي للخادم.';

  @override
  String get nsfwFilter => 'تصفية المحتوى غير اللائق';

  @override
  String get hideAdultContent => 'إخفاء محتوى البالغين من النتائج';

  @override
  String get showMissingCollectionItems =>
      'إظهار العناصر المفقودة في المجموعات';

  @override
  String get showMissingCollectionItemsDesc =>
      'تضمين العناصر غير المتاحة في صفحات المجموعات';

  @override
  String get showSeerrAvailabilityBadges => 'إظهار شارات التوفر من Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'إظهار حالة Seerr على الملصقات والمواسم في جميع أنحاء التطبيق';

  @override
  String get seerrBadgeStyle => 'نمط الشارة';

  @override
  String get seerrBadgeStyleDescription =>
      'تضع الشارة نقطة Seerr في إحدى الزوايا. أما البانر فيعرض الحالة على امتداد أعلى الملصق.';

  @override
  String get seerrBadgeStyleBadge => 'شارة';

  @override
  String get seerrNotificationsSection => 'الإشعارات';

  @override
  String get seerrNotifyNewRequestsTitle => 'إشعارات الطلبات الجديدة';

  @override
  String get seerrNotifyNewRequestsSubtitle => 'تنبيهي عندما يقدّم أحدهم طلبًا';

  @override
  String get seerrNotifyLibraryAddedTitle => 'تحديثات الطلبات';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'المقبولة والمرفوضة والمضافة إلى مكتبتك';

  @override
  String get seerrNotifyIssuesTitle => 'تحديثات المشكلات';

  @override
  String get seerrNotifyIssuesSubtitle => 'المشكلات الجديدة والردود والحلول';

  @override
  String get seerrNotifyNewMediaTitle => 'إضافة وسائط جديدة';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'أي محتوى جديد يُضاف إلى مكتبة الخادم';

  @override
  String get seerrTestNotification => 'إرسال إشعار تجريبي';

  @override
  String get seerrTestNotificationDesc =>
      'التحقق من وصول الإشعارات الفورية داخل التطبيق وفي الخلفية';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُرسل إلى $countString جهاز',
      many: 'أُرسل إلى $countString جهازًا',
      few: 'أُرسل إلى $countString أجهزة',
      two: 'أُرسل إلى جهازين',
      one: 'أُرسل إلى جهاز واحد',
      zero: 'لم يُرسل إلى أي جهاز',
    );
    return '$_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'أُرسل الإشعار داخل التطبيق. الإشعارات الفورية غير مفعّلة على الخادم.';

  @override
  String get seerrTestNotificationFailed => 'تعذّر إرسال الإشعار التجريبي';

  @override
  String get seerrPushServerStatus => 'إشعارات الخادم الفورية';

  @override
  String get seerrPushDeviceStatus => 'إشعارات الجهاز الفورية';

  @override
  String get seerrPushDeviceRegistered => 'مسجّل';

  @override
  String get seerrPushDeviceNotRegistered => 'غير مسجّل';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsSettingsSubtitle =>
      'تنبيهات الخادم، وساعات الهدوء، والسجل';

  @override
  String get notificationsSeerrLink =>
      'اختر ما يصلك من تنبيهات الطلبات والمشكلات والمكتبة';

  @override
  String get notificationsLibrarySection => 'المكتبة';

  @override
  String get notificationsNewEpisodes => 'حلقات جديدة';

  @override
  String get notificationsNewEpisodesDescription =>
      'تصلك إشعارات الأفلام دائمًا. أما المسلسلات التي تتابعها فهي التي أضفتها إلى المفضلة أو بدأت مشاهدتها.';

  @override
  String get notificationsNewEpisodesAll => 'كل المسلسلات';

  @override
  String get notificationsNewEpisodesWatching => 'المسلسلات التي أتابعها فقط';

  @override
  String get notificationsRecordings => 'التسجيلات';

  @override
  String get notificationsRecordingsSubtitle =>
      'عند اكتمال تسجيل مجدول أو فشله';

  @override
  String get notificationsOtherSection => 'أخرى';

  @override
  String get quietHours => 'ساعات الهدوء';

  @override
  String get quietHoursSubtitle =>
      'تأجيل إشعارات الهاتف وإرسال ملخص واحد عند انتهائها';

  @override
  String get quietHoursStart => 'تبدأ';

  @override
  String get quietHoursEnd => 'تنتهي';

  @override
  String get notificationHistory => 'سجل الإشعارات';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString إشعار غير مقروء',
      many: '$countString إشعارًا غير مقروء',
      few: '$countString إشعارات غير مقروءة',
      two: 'إشعاران غير مقروءين',
      one: 'إشعار واحد غير مقروء',
      zero: 'لا توجد إشعارات غير مقروءة',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'لا توجد إشعارات بعد';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُرسل إلى $countString جهاز',
      many: 'أُرسل إلى $countString جهازًا',
      few: 'أُرسل إلى $countString أجهزة',
      two: 'أُرسل إلى جهازين',
      one: 'أُرسل إلى جهاز واحد',
      zero: 'لم يُرسل إلى أي جهاز',
    );
    return '$_temp0.';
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
      other: 'لم يعد $countString جهاز مسجلًا، فأُزيلت.',
      many: 'لم يعد $countString جهازًا مسجلًا، فأُزيلت.',
      few: 'لم تعد $countString أجهزة مسجلة، فأُزيلت.',
      two: 'لم يعد جهازان مسجلَين، فأُزيلا.',
      one: 'لم يعد جهاز واحد مسجلًا، فأُزيل.',
      zero: 'لا توجد أجهزة غير مسجلة لإزالتها.',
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
      other: 'تعذّر الوصول إلى $countString جهاز.',
      many: 'تعذّر الوصول إلى $countString جهازًا.',
      few: 'تعذّر الوصول إلى $countString أجهزة.',
      two: 'تعذّر الوصول إلى جهازين.',
      one: 'تعذّر الوصول إلى جهاز واحد.',
      zero: 'لا توجد أجهزة تعذّر الوصول إليها.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'أُرسل الإشعار داخل التطبيق. لا توجد أجهزة مسجّلة لتلقي الإشعارات الفورية.';

  @override
  String get notificationChannelGeneral => 'عام';

  @override
  String get notificationChannelRequests => 'طلبات جديدة';

  @override
  String get notificationChannelRequestUpdates => 'تحديثات الطلبات';

  @override
  String get notificationChannelIssues => 'المشكلات';

  @override
  String get notificationChannelNewMedia => 'وسائط جديدة';

  @override
  String get notificationChannelReminders => 'تذكيرات';

  @override
  String get notificationChannelMessages => 'رسائل الخادم';

  @override
  String get notificationChannelWatchParty => 'حفلات المشاهدة';

  @override
  String get notificationChannelRecordings => 'التسجيلات';

  @override
  String loggedInAs(String username) {
    return 'تم تسجيل الدخول باسم: $username';
  }

  @override
  String get discoverRows => 'صفحة استكشاف Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'فعّل الصفوف التي تريد عرضها في صفحة Seerr الرئيسية. اسحب لإعادة الترتيب. يُزامَن الترتيب المخصص مع Moonbase.';

  @override
  String get discoverRowsDescription =>
      'فعّل الصفوف التي تريد عرضها في صفحة Seerr الرئيسية. اسحب لإعادة الترتيب. يُزامَن الترتيب المخصص مع Moonbase.';

  @override
  String get enabled => 'مفعّل';

  @override
  String get hidden => 'مخفي';

  @override
  String get aboutTitle => 'حول';

  @override
  String versionValue(String version) {
    return 'الإصدار $version';
  }

  @override
  String get openSourceLicenses => 'تراخيص البرمجيات مفتوحة المصدر';

  @override
  String get sourceCode => 'الشيفرة المصدرية';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'التحقق من التحديثات الآن';

  @override
  String get checksLatestDesktopRelease =>
      'يتحقق من أحدث إصدار لسطح المكتب على هذه المنصة';

  @override
  String get youAreUpToDate => 'لديك أحدث إصدار.';

  @override
  String get couldNotCheckForUpdates => 'تعذّر التحقق من التحديثات حاليًا.';

  @override
  String get noCompatibleUpdate =>
      'لم يُعثر على حزمة تحديث متوافقة مع هذه المنصة.';

  @override
  String get updateChecksNotSupported =>
      'التحقق من التحديثات غير مدعوم على هذه المنصة.';

  @override
  String get updateNotificationsDisabled => 'إشعارات التحديث معطّلة.';

  @override
  String get pleaseWaitBeforeChecking => 'يرجى الانتظار قبل التحقق مرة أخرى.';

  @override
  String get latestUpdateAlreadyShown => 'تم عرض أحدث تحديث بالفعل.';

  @override
  String get updateAvailable => 'يتوفر تحديث.';

  @override
  String updateAvailableVersion(String version) {
    return 'يتوفر تحديث: v$version';
  }

  @override
  String get updateNotifications => 'إشعارات التحديثات';

  @override
  String get showWhenUpdatesAvailable => 'إظهار إشعار عند توفر تحديثات';

  @override
  String updateAvailableTitle(String version) {
    return 'الإصدار $version متاح';
  }

  @override
  String get readReleaseNotes => 'قراءة ملاحظات الإصدار';

  @override
  String get downloadingUpdate => 'جارٍ تنزيل التحديث...';

  @override
  String get updateDownloadFailed =>
      'فشل تنزيل التحديث. يرجى المحاولة مرة أخرى.';

  @override
  String get openReleasesPage => 'فتح صفحة الإصدارات';

  @override
  String get navigation => 'التنقل';

  @override
  String get watchedIndicatorsBackdrops => 'مؤشرات المحتوى المُشاهَد والخلفيات';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'لون التركيز، ومؤشرات المحتوى المُشاهَد، والخلفيات';

  @override
  String get navbarStyleToolbarAppearance =>
      'نمط شريط التنقل، وأزرار شريط الأدوات، والمظهر';

  @override
  String get featuredContentAppearance => 'المحتوى المميز والمظهر';

  @override
  String gbValue(String value) {
    return '$value غيغابايت';
  }

  @override
  String mbValue(int value) {
    return '$value ميغابايت';
  }

  @override
  String get imageCacheLimit => 'حد ذاكرة التخزين المؤقت للصور';

  @override
  String get clearImageCache => 'مسح ذاكرة التخزين المؤقت للصور';

  @override
  String get imageCacheCleared => 'تم مسح ذاكرة التخزين المؤقت للصور';

  @override
  String get clear => 'مسح';

  @override
  String get browse => 'تصفح';

  @override
  String get noResults => 'لا توجد نتائج';

  @override
  String get seerrAvailableStatus => 'متاح';

  @override
  String get seerrRequestedStatus => 'تم الطلب';

  @override
  String get seerrDownloading => 'جارٍ التنزيل';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'جارٍ التنزيل · $done / $total';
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
    return 'جارٍ التنزيل · $percent%';
  }

  @override
  String get seerrImportingStatus => 'جارٍ الاستيراد';

  @override
  String get seerrWaitingForImport => 'تم التنزيل، بانتظار الاستيراد';

  @override
  String get seerrDownloadStalled => 'متعثر';

  @override
  String get seerrDownloadFailed => 'فشل التنزيل';

  @override
  String get seerrImportBlocked => 'الاستيراد محظور';

  @override
  String get seerrNotFoundYet => 'لم يُعثر عليه بعد';

  @override
  String get seerrSearchingIndexers => 'جارٍ البحث في المفهرِسات';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'لم يُعثر عليه بعد · آخر بحث $when';
  }

  @override
  String get seerrNotAvailableYet => 'غير متاح بعد';

  @override
  String seerrAvailableOn(String date) {
    return 'متاح في $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'الحلقة القادمة في $date';
  }

  @override
  String get seerrGetDifferentRelease => 'الحصول على إصدار آخر';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return 'سيُزيل $service الإصدار $release من عميل التنزيل، ويحظره لمنع تنزيله مجددًا، ويبحث عن إصدار آخر.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'تمت الإزالة. يبحث $service عن إصدار آخر.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'تعذّرت إزالة التنزيل';

  @override
  String itemsCount(int count) {
    return '$count من العناصر';
  }

  @override
  String get seerrSettings => 'إعدادات Seerr';

  @override
  String get requestMore => 'طلب المزيد';

  @override
  String get requestMore4k => 'طلب المزيد بدقة 4K';

  @override
  String get request => 'طلب';

  @override
  String get request4k => 'طلب بدقة 4K';

  @override
  String get requested4k => 'مطلوب بدقة 4K';

  @override
  String get cancelRequest => 'إلغاء الطلب';

  @override
  String get cancelRequest4k => 'إلغاء طلب 4K';

  @override
  String get playInMoonfin => 'تشغيل في Moonfin';

  @override
  String get requestedByLabel => 'بطلب من';

  @override
  String requestedByName(String name) {
    return 'بطلب من $name';
  }

  @override
  String get manageRequests => 'إدارة الطلبات';

  @override
  String get watchlist => 'قائمة المشاهدة';

  @override
  String get onWatchlist => 'في قائمة المشاهدة';

  @override
  String get approve => 'موافقة';

  @override
  String get declineAction => 'رفض';

  @override
  String get similar => 'محتوى مشابه';

  @override
  String get recommendations => 'التوصيات';

  @override
  String cancelRequestForTitle(String title) {
    return 'هل تريد إلغاء طلب \"$title\"؟';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'هل تريد إلغاء طلبات \"$title\" ($count)؟';
  }

  @override
  String get keep => 'الاحتفاظ به';

  @override
  String get removeRequest => 'إزالة الطلب';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'سيُحذف طلبك الفاشل لـ«$title». يمكنك إعادة طلبه لاحقًا.';
  }

  @override
  String get removeFailedRequestRefused =>
      'تعذّرت إزالة الطلب. أُعيدت محاولة تنفيذه أو وصل جزء منه.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'سيُحذف الطلب الفاشل لـ«$title» المقدّم من $name. يمكنه إعادة طلبه لاحقًا.';
  }

  @override
  String get removeFailedRequestError => 'تعذّرت إزالة الطلب. حاول مرة أخرى.';

  @override
  String get itemNotFoundInLibrary =>
      'لم يُعثر على العنصر في مكتبتك على Moonfin';

  @override
  String get errorSearchingLibrary => 'خطأ أثناء البحث في المكتبة';

  @override
  String budgetAmount(String amount) {
    return 'الميزانية: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'الإيرادات: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'طلب $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'طلب $type بدقة 4K';
  }

  @override
  String get submitRequest => 'إرسال الطلب';

  @override
  String get allSeasons => 'كل المواسم';

  @override
  String get seerrSeriesContinuing =>
      'المسلسل مستمر · يمكن طلب المواسم القادمة';

  @override
  String get seerrSeriesMatchDescription =>
      'تعذّرت مطابقة هذا المسلسل تلقائيًا. اختر المسلسل الصحيح أدناه.';

  @override
  String get seerrSeriesNoMatch =>
      'تعذّر العثور على مطابقة لهذا المسلسل، لذا لا يمكن طلبه.';

  @override
  String get seerrSeriesMatchFailed =>
      'تعذّر الوصول إلى Sonarr أو العثور على مطابقة لهذا المسلسل. حاول مرة أخرى، أو تحقق من المسلسل على Seerr.';

  @override
  String get advancedOptions => 'خيارات متقدمة';

  @override
  String get noServiceServersConfigured => 'لم يتم إعداد أي خادم للخدمات';

  @override
  String get server => 'الخادم';

  @override
  String get qualityProfile => 'ملف الجودة';

  @override
  String get rootFolder => 'المجلد الجذر';

  @override
  String get showMore => 'عرض المزيد';

  @override
  String get appearances => 'المشاركات';

  @override
  String get crewSection => 'طاقم العمل';

  @override
  String get noRequests => 'لا توجد طلبات';

  @override
  String get pendingStatus => 'قيد الانتظار';

  @override
  String get declinedStatus => 'مرفوض';

  @override
  String get partiallyAvailable => 'متاح جزئيًا';

  @override
  String get downloadingStatus => 'جارٍ التنزيل';

  @override
  String get approvedStatus => 'تمت الموافقة';

  @override
  String get notRequestedStatus => 'لم يُطلب';

  @override
  String get blocklistedStatus => 'في قائمة الحظر';

  @override
  String get deletedStatus => 'تم الحذف';

  @override
  String get failedStatus => 'فشل';

  @override
  String get processingStatus => 'قيد المعالجة';

  @override
  String modifiedByName(String name) {
    return 'عُدّل بواسطة $name';
  }

  @override
  String get completedStatus => 'مكتمل';

  @override
  String get requestErrorDuplicate => 'تم طلب هذا العمل بالفعل';

  @override
  String get requestErrorQuota => 'تم بلوغ حد الطلبات';

  @override
  String get requestErrorBlocklisted => 'هذا العمل مدرج في قائمة الحظر';

  @override
  String get requestErrorNoSeasons => 'لا توجد مواسم متبقية للطلب';

  @override
  String get requestErrorPermission => 'ليس لديك صلاحية لتقديم هذا الطلب';

  @override
  String get seerrRequestsTitle => 'الطلبات';

  @override
  String get seerrIssuesTitle => 'المشكلات';

  @override
  String get sortNewest => 'الأحدث';

  @override
  String get sortLastModified => 'آخر تعديل';

  @override
  String get noIssues => 'لا توجد مشكلات';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'طلبات الأفلام المتبقية: $remaining من $limit';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'طلبات المواسم المتبقية: $remaining من $limit';
  }

  @override
  String partOfCollectionName(String name) {
    return 'جزء من $name';
  }

  @override
  String get viewCollection => 'عرض المجموعة';

  @override
  String get requestCollection => 'طلب المجموعة';

  @override
  String requestMoviesCount(int count) {
    return 'طلب $count من الأفلام';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'جارٍ طلب $current من $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'تم طلب $count من الأفلام';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'تم طلب $ok من الأفلام (من أصل $total)';
  }

  @override
  String get reportIssue => 'الإبلاغ عن مشكلة';

  @override
  String get issueTypeVideo => 'الفيديو';

  @override
  String get issueTypeAudio => 'الصوت';

  @override
  String get issueTypeMetadata => 'التفاصيل أو الأعمال الفنية';

  @override
  String get issueTypeVersion => 'نسخة أو إصدار خاطئ';

  @override
  String get issueDetailsOptional => 'التفاصيل (اختياري)';

  @override
  String get issueDetailsRequiredHint =>
      'وضّح المشكلة للإبلاغ عنها ضمن «أخرى».';

  @override
  String issueDetailsTooLong(int max) {
    return 'استخدم $max من الأحرف أو أقل.';
  }

  @override
  String get issueReportPrivate => 'يظهر بلاغك لك وللمشرفين فقط.';

  @override
  String get issueReportSharedWithTracker =>
      'يظهر بلاغك في Silo لك وللمشرفين فقط. كما يُرسل مرفقًا باسمك إلى نظام تتبّع المشكلات الذي يستخدمه المشرفون.';

  @override
  String get issueReported => 'تم الإبلاغ عن المشكلة';

  @override
  String get issueStatusDismissed => 'مُستبعَدة';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بلاغ',
      many: '$count بلاغًا',
      few: '$count بلاغات',
      two: 'بلاغان',
      one: 'بلاغ واحد',
      zero: 'لا توجد بلاغات',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'أبلغ عنها $name و$count آخرين';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'تُرسل التعليقات أيضًا إلى نظام تتبّع المشكلات الذي يستخدمه مشرفو الخادم.';

  @override
  String get withdrawIssueAction => 'سحب البلاغ';

  @override
  String get withdrawIssueConfirm =>
      'هل تريد سحب هذا البلاغ؟ سيُحذف بلاغك وتعليقاتك.';

  @override
  String get deleteSiloIssueConfirm =>
      'حذف هذه المشكلة؟ ستُحذف بلاغاتها وخطها الزمني. أما أي نسخة في نظام تتبع المشكلات فتبقى كما هي.';

  @override
  String get issueReportDisabled => 'الإبلاغ عن المشكلات معطّل على هذا الخادم.';

  @override
  String get issueReportUnavailable => 'لم يعد هذا العمل متاحًا لك.';

  @override
  String get issueReportQuota =>
      'لديك عدد كبير من المشكلات المفتوحة. يمكنك الإبلاغ عن المزيد بعد حل بعضها.';

  @override
  String get issueReportLater =>
      'لا يمكنك الإبلاغ عن مزيد من المشكلات حاليًا. حاول مرة أخرى لاحقًا.';

  @override
  String get issueReportFailed =>
      'تعذّر الإبلاغ عن هذه المشكلة. حاول مرة أخرى.';

  @override
  String get issueActionFailed => 'تعذّر تحديث هذه المشكلة. حاول مرة أخرى.';

  @override
  String get whatsWrong => 'ما المشكلة؟';

  @override
  String get allEpisodes => 'كل الحلقات';

  @override
  String get episode => 'حلقة';

  @override
  String get openStatus => 'مفتوحة';

  @override
  String get resolvedStatus => 'تم الحل';

  @override
  String get resolveAction => 'حل المشكلة';

  @override
  String get reopenAction => 'إعادة فتح';

  @override
  String reportedByName(String name) {
    return 'بلاغ من $name';
  }

  @override
  String commentsCount(int count) {
    return '$count من التعليقات';
  }

  @override
  String get addComment => 'إضافة تعليق';

  @override
  String get deleteIssueConfirm => 'حذف هذه المشكلة؟';

  @override
  String get submitReport => 'إرسال البلاغ';

  @override
  String get tmdbScore => 'تقييم TMDB';

  @override
  String get releaseDateLabel => 'تاريخ الإصدار';

  @override
  String get firstAirDateLabel => 'تاريخ العرض الأول';

  @override
  String get revenueLabel => 'الإيرادات';

  @override
  String get runtimeLabel => 'المدة';

  @override
  String get budgetLabel => 'الميزانية';

  @override
  String get originalLanguageLabel => 'اللغة الأصلية';

  @override
  String get seasonsLabel => 'المواسم';

  @override
  String get episodesLabel => 'الحلقات';

  @override
  String get access => 'الوصول';

  @override
  String get add => 'إضافة';

  @override
  String get address => 'العنوان';

  @override
  String get analytics => 'التحليلات';

  @override
  String get catalog => 'الكتالوج';

  @override
  String get content => 'المحتوى';

  @override
  String get copy => 'نسخ';

  @override
  String get create => 'إنشاء';

  @override
  String get disable => 'تعطيل';

  @override
  String get done => 'تم';

  @override
  String get edit => 'تعديل';

  @override
  String get encoding => 'الترميز';

  @override
  String get error => 'خطأ';

  @override
  String get forward => 'تقديم';

  @override
  String get general => 'عام';

  @override
  String get go => 'انتقال';

  @override
  String get install => 'تثبيت';

  @override
  String get installed => 'تم التثبيت';

  @override
  String get interval => 'الفاصل الزمني';

  @override
  String get name => 'الاسم';

  @override
  String get networking => 'الشبكات';

  @override
  String get next => 'التالي';

  @override
  String get path => 'المسار';

  @override
  String get paused => 'متوقف مؤقتًا';

  @override
  String get permissions => 'الأذونات';

  @override
  String get processing => 'قيد المعالجة';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get provider => 'المزوّد';

  @override
  String get refresh => 'تحديث';

  @override
  String get remote => 'التحكم عن بُعد';

  @override
  String get rename => 'إعادة تسمية';

  @override
  String get revoke => 'إبطال';

  @override
  String get role => 'الدور';

  @override
  String get root => 'الجذر';

  @override
  String get run => 'تشغيل';

  @override
  String get search => 'بحث';

  @override
  String get select => 'تحديد';

  @override
  String get send => 'إرسال';

  @override
  String get sessions => 'الجلسات';

  @override
  String get set => 'تعيين';

  @override
  String get status => 'الحالة';

  @override
  String get stop => 'إيقاف';

  @override
  String get streaming => 'البث';

  @override
  String get time => 'الوقت';

  @override
  String get trickplay => 'معاينة الشريط الزمني';

  @override
  String get uninstall => 'إلغاء التثبيت';

  @override
  String get up => 'أعلى';

  @override
  String get update => 'تحديث';

  @override
  String get upload => 'رفع';

  @override
  String get unmute => 'إلغاء كتم الصوت';

  @override
  String get mute => 'كتم الصوت';

  @override
  String get branding => 'الهوية البصرية';

  @override
  String get adminDrawerDashboard => 'لوحة التحكم';

  @override
  String get adminDrawerAnalytics => 'التحليلات';

  @override
  String get adminDrawerSettings => 'الإعدادات';

  @override
  String get adminDrawerBranding => 'الهوية البصرية';

  @override
  String get adminDrawerUsers => 'المستخدمون';

  @override
  String get adminDrawerLibraries => 'المكتبات';

  @override
  String get adminDrawerDisplay => 'عرض';

  @override
  String get adminDrawerMetadata => 'البيانات الوصفية';

  @override
  String get adminDrawerNfo => 'إعدادات NFO';

  @override
  String get adminDrawerTranscoding => 'تحويل الترميز';

  @override
  String get adminDrawerResume => 'استئناف';

  @override
  String get adminDrawerStreaming => 'البث';

  @override
  String get adminDrawerTrickplay => 'معاينة الشريط الزمني';

  @override
  String get adminDrawerDevices => 'الأجهزة';

  @override
  String get adminDrawerActivity => 'النشاط';

  @override
  String get adminDrawerNetworking => 'الشبكات';

  @override
  String get adminDrawerApiKeys => 'مفاتيح API';

  @override
  String get adminDrawerBackups => 'النسخ الاحتياطية';

  @override
  String get adminDrawerLogs => 'السجلات';

  @override
  String get adminDrawerScheduledTasks => 'المهام المجدولة';

  @override
  String get adminDrawerPlugins => 'المكوّنات الإضافية';

  @override
  String get adminDrawerRepositories => 'المستودعات';

  @override
  String get adminDrawerLiveTv => 'البث التلفزيوني المباشر';

  @override
  String get adminExitTooltip => 'الخروج من لوحة الإدارة';

  @override
  String get adminPremiereNoteLiveTv =>
      'يتطلب البث التلفزيوني المباشر اشتراك Emby Premiere. ومن دونه لا يستورد الخادم القنوات ولا يسجّل شيئًا.';

  @override
  String get adminPremiereNoteBackups =>
      'تتطلب ميزة النسخ الاحتياطي والاستعادة اشتراك Emby Premiere بعد انتهاء الفترة التجريبية.';

  @override
  String get adminGeneralRunAtStartup => 'تشغيل الخادم عند بدء التشغيل';

  @override
  String get adminGeneralLaunchWebApp =>
      'فتح تطبيق الويب في المتصفح عند بدء تشغيل الخادم';

  @override
  String get adminGeneralBannerText => 'نص البانر في الشاشة الرئيسية';

  @override
  String get adminGeneralBannerTextHelp =>
      'يظهر لجميع المستخدمين في الشاشة الرئيسية';

  @override
  String get adminGeneralSectionMaintenance => 'وضع الصيانة';

  @override
  String get adminGeneralMaintenanceMode => 'تفعيل وضع الصيانة للخادم';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'لا يرى المستخدمون سوى رسالة الصيانة.';

  @override
  String get adminGeneralMaintenanceMessage => 'رسالة الصيانة';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'اترك الحقل فارغًا لعرض رسالة عامة بلغة كل مستخدم.';

  @override
  String get adminGeneralSectionUpdates => 'التحديثات التلقائية';

  @override
  String get adminGeneralAutoUpdate => 'تحديث الخادم تلقائيًا';

  @override
  String get adminGeneralAutoRestart =>
      'إعادة التشغيل تلقائيًا لتطبيق التحديثات';

  @override
  String get adminGeneralAutoRestartHelp =>
      'لا يُعاد تشغيل الخادم إلا عند عدم وجود مستخدمين نشطين.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'بعد حدث في النظام ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'يتطلب اشتراك Emby Premiere بعد فترة تجريبية مجانية مدتها 14 يومًا';

  @override
  String get adminEmbyBackupsHelp =>
      'يُجري Emby النسخ الاحتياطي عبر المكوّن الإضافي «النسخ الاحتياطي والاستعادة».';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'المكوّن الإضافي «النسخ الاحتياطي والاستعادة» غير مثبّت. ثبّته من كتالوج المكوّنات الإضافية لإجراء نسخ احتياطي لهذا الخادم.';

  @override
  String get adminEmbyBackupNow => 'إنشاء نسخة احتياطية الآن';

  @override
  String get adminEmbyFullBackup => 'نسخة احتياطية كاملة';

  @override
  String get adminEmbyLightBackups => 'النسخ الاحتياطية لقاعدة البيانات';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'استعادة $name؟ ستُستبدَل مكتبات هذا الخادم وإعداداته ومستخدموه وكلمات مرورهم، وسيُغلَق الخادم عند الانتهاء. قد تحتاج إلى إعادة تشغيله يدويًا.';
  }

  @override
  String get adminEmbyRestoreServerId => 'استعادة معرّف الخادم';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'عطّل هذا الخيار عند استعادة النسخة الاحتياطية نفسها على أكثر من خادم.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'اكتملت الاستعادة ويجري الآن إغلاق الخادم. شغّله مجددًا إذا لم يُعَد تشغيله تلقائيًا.';

  @override
  String get adminHiddenRemotely =>
      'إخفاء من شاشات تسجيل الدخول عند الاتصال عن بُعد';

  @override
  String get adminHiddenFromUnusedDevices =>
      'إخفاء من شاشات تسجيل الدخول على الأجهزة التي لم يسبق له الدخول منها';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'يحدّد عدد مقاطع الفيديو التي يمكن لهذا المستخدم تشغيلها في الوقت نفسه.';

  @override
  String get adminUnlimited => 'غير محدود';

  @override
  String get adminAutoRemoteQuality =>
      'الجودة التلقائية عن بُعد (ميجابت/ثانية)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'تُستخدم عن بُعد عند ضبط المشغل على الجودة التلقائية. اترك الحقل فارغًا لاكتشافها تلقائيًا.';

  @override
  String get adminAllowCameraUpload => 'السماح برفع ملفات الكاميرا';

  @override
  String get adminAllowSubtitleDownloading => 'السماح بتنزيل الترجمات';

  @override
  String get adminAllowMediaConversion => 'السماح بتحويل الوسائط';

  @override
  String get adminAllowSyncTranscoding =>
      'السماح بالتنزيلات التي تتطلب تحويل الترميز';

  @override
  String get adminAllowSharingPersonalItems =>
      'السماح بمشاركة قوائم التشغيل مع المستخدمين الآخرين';

  @override
  String get adminAllowPreferenceAccess =>
      'السماح بتغيير كلمة المرور وصورة الملف الشخصي';

  @override
  String get adminTagMode => 'وضع الوسوم';

  @override
  String get adminEmbyConnect => 'Emby Connect';

  @override
  String get adminEmbyConnectUser =>
      'اسم المستخدم أو البريد الإلكتروني في Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'يتيح لهذا المستخدم تسجيل الدخول من أي تطبيق لـ Emby دون معرفة عنوان الخادم.';

  @override
  String get adminEmbyConnectLink => 'ربط';

  @override
  String get adminEmbyConnectUnlink => 'إلغاء الربط';

  @override
  String get adminEmbyConnectLinked => 'مرتبط بـ Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'أُرسلت الدعوة. سيكتمل الربط فور قبولها.';

  @override
  String get adminEmbyConnectUnlinked => 'أُزيل ربط Emby Connect';

  @override
  String get adminEmbyConnectNotFound =>
      'لا يوجد حساب في Emby Connect يطابق اسم المستخدم أو البريد الإلكتروني المدخل.';

  @override
  String get adminLibImportPlaylists => 'استيراد ملفات قوائم التشغيل';

  @override
  String get adminLibExcludeFromSearch => 'استبعاد من البحث الشامل';

  @override
  String get adminLibForcedSubtitlesOnly => 'تنزيل الترجمة الإجبارية فقط';

  @override
  String get adminLibImportCollections =>
      'استيراد المجموعات من أدوات تنزيل البيانات الوصفية';

  @override
  String get adminLibThumbnailInterval => 'الفاصل الزمني لصور المعاينة المصغرة';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'كل $count ثانية';
  }

  @override
  String get adminLibThumbnailAtChapters => 'عند علامات الفصول';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'حفظ صور المعاينة المصغرة في مجلدات الوسائط';

  @override
  String get adminLibrarySectionMarkers => 'علامات المقدمة';

  @override
  String get adminLibIntroDetection => 'اكتشاف المقدمات';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'اكتشاف المقدمات أثناء فحص المكتبة';

  @override
  String get adminProviderEmbyGuide => 'بيانات دليل القنوات من Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'اختر باقة قنوات. إذا لم تظهر أي باقة، فتحقق من الرمز البريدي. تتطلب باقات القنوات اشتراك Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'إيقاظ الخادم للتسجيلات';

  @override
  String get adminDrawerLiveTvChannels => 'قنوات البث التلفزيوني المباشر';

  @override
  String get adminPageDescLiveTvChannels =>
      'تفعيل القنوات وتعطيلها وتحديد ترتيبها';

  @override
  String get adminLiveTvChannelsEmpty =>
      'لا توجد قنوات بعد. ستظهر هنا بمجرد إعداد موالف واستيراد قنواته إلى الخادم.';

  @override
  String get adminTranscodingHwaAdvanced => 'متقدم';

  @override
  String get adminTranscodingHwaHelp =>
      'يتيح لك الوضع المتقدم اختيار ترميزات الأجهزة وترتيبها.';

  @override
  String get adminTranscodingHwDecoders => 'مُفكِّكات ترميز الأجهزة المفضلة';

  @override
  String get adminTranscodingHwEncoders => 'مُرمِّزات الأجهزة المفضلة';

  @override
  String get adminTranscodingTempPathHelp =>
      'المكان الذي يحتفظ فيه محوّل الترميز بملفات العمل. اتركه فارغًا لاستخدام مجلد بيانات الخادم.';

  @override
  String get adminTranscodingThrottleHelp =>
      'يبطئ تحويل الترميز عند تخزين قدر كافٍ مؤقتًا لتقليل استهلاك CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'يرفع مستوى الصوت عند دمج القنوات الصوتية. القيمة 1 تحافظ على المستوى الأصلي.';

  @override
  String get adminTranscodingFontExtraction =>
      'السماح باستخراج الخطوط أثناء التشغيل';

  @override
  String get adminTranscodingMaxResolution => 'الحد الأقصى لدقة تحويل الترميز';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'حد أقصى لكل عملية تحويل ترميز، بغض النظر عن الجودة التي يطلبها التطبيق.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'تخطيط الدرجات اللونية في تحويل الترميز بالبرمجيات';

  @override
  String get adminTranscodingToneMapHardware =>
      'تخطيط الدرجات اللونية في تحويل الترميز بالأجهزة';

  @override
  String get adminTranscodingToneMapHelp =>
      'يمنع ظهور فيديو HDR خافتًا وباهتًا عند تحويل ترميزه.';

  @override
  String get adminNetworkingLocalAddress => 'عنوان IP المحلي';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'العنوان المحلي الذي يزوّد به الخادم التطبيقات. اتركه فارغًا لاكتشافه تلقائيًا.';

  @override
  String get adminNetworkingBehindProxy => 'يتولى وكيل عكسي معالجة HTTPS';

  @override
  String get adminNetworkingExternalDomain => 'النطاق الخارجي';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'نطاق أو اسم DNS ديناميكي للاتصالات عن بُعد، بدون البروتوكول أو المنفذ. تتطلبه الشهادة المخصصة.';

  @override
  String get adminNetworkingUpnp => 'تفعيل الربط التلقائي للمنافذ';

  @override
  String get adminNetworkingUpnpHelp =>
      'يحاول ربط المنفذ العام بالمنفذ المحلي عبر UPnP. لا تدعمه بعض أجهزة التوجيه.';

  @override
  String get adminNetworkingProxyHeaders =>
      'قراءة ترويسات الوكيل لمعرفة عناوين العملاء';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'يستخدم ترويسات مثل X-Forwarded-For لمعرفة عنوان كل عميل. فعّل هذا الخيار خلف وكيل عكسي فقط.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'فقط عندما تتضمن عناوين بعيدة';

  @override
  String get adminNetworkingIpv4Only => 'استخدام IPv4 للطلبات الصادرة';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'عند تعذّر الوصول إلى مزوّدي البيانات الوصفية والخدمات الأخرى عبر IPv6.';

  @override
  String get adminOnePerLine => 'عنصر واحد في كل سطر';

  @override
  String get adminStreamingStreamLimit =>
      'الحد الأقصى لعمليات بث الفيديو المتزامنة';

  @override
  String get adminStreamingStreamLimitHelp =>
      'عدد مقاطع الفيديو التي يمكن تشغيلها في وقت واحد عبر الخادم. القيمة 0 تعني عدم وجود حد.';

  @override
  String get adminSyncJobsConversions => 'مهام التحويل';

  @override
  String get adminSyncJobsDownloads => 'مهام التنزيل';

  @override
  String get adminSyncJobsEmpty => 'لا توجد مهام';

  @override
  String get adminSyncJobCancel => 'إلغاء المهمة';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'هل تريد إلغاء $name وإزالته من القائمة؟';
  }

  @override
  String get adminSyncJobConverting => 'جارٍ التحويل';

  @override
  String get adminSyncJobReady => 'جاهز للنقل';

  @override
  String get adminSyncJobTransferring => 'جارٍ النقل';

  @override
  String get adminSyncJobCompletedWithError => 'اكتمل بوجود أخطاء';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'قاعدة البيانات';

  @override
  String get adminPageDescDatabase => 'حجم ذاكرة التخزين المؤقت وصيانتها';

  @override
  String get adminDatabaseWarning =>
      'هذه خيارات متقدمة. اتركها على إعداداتها الافتراضية ما لم يكن لديك سبب لتغييرها.';

  @override
  String get adminDatabaseCacheSize =>
      'حجم ذاكرة التخزين المؤقت لقاعدة البيانات (ميجابايت)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'المقدار الذي يحتفظ به الخادم في الذاكرة من كل ملف لقاعدة البيانات. زيادته قد تجعل الخادم أسرع. يسري التغيير بعد إعادة التشغيل.';

  @override
  String get adminDatabaseOptimize =>
      'تحسين قاعدة البيانات عند إيقاف تشغيل الخادم';

  @override
  String get adminDatabaseOptimizeHelp =>
      'لا يفعل هذا الخيار شيئًا في العادة، لكنه يجري تحليلًا بين الحين والآخر لتحسين استعلامات الخادم. قد يستغرق إيقاف التشغيل وقتًا أطول.';

  @override
  String get adminDatabaseAnalysisLimit => 'الحد الأقصى لصفوف التحليل';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'العدد التقريبي للصفوف التي تقرؤها خطوة التحسين من كل فهرس. قراءة صفوف أكثر تعطي نتائج أفضل، لكنها قد تُبطئ إيقاف التشغيل.';

  @override
  String get adminDatabaseVacuum =>
      'تنظيف قاعدة البيانات وضغطها عند بدء التشغيل التالي';

  @override
  String get adminDatabaseVacuumHelp =>
      'يعيد بناء ملف قاعدة البيانات ليشغل أقل مساحة ممكنة، مما قد يحسّن الأداء. لا يمكن استخدام الخادم أثناء التنفيذ ولا يظهر أي مؤشر للتقدم، لذا لا تُغلقه قسرًا. يُلغى تفعيل هذا الخيار تلقائيًا بعد اكتمال بدء التشغيل.';

  @override
  String get adminDrawerCinemaIntros => 'المقدمات السينمائية';

  @override
  String get adminPageDescCinemaIntros =>
      'العروض التشويقية والمقدمات قبل التشغيل';

  @override
  String get adminCinemaIntrosPlayBefore => 'تشغيل المقدمات قبل';

  @override
  String get adminCinemaIntrosUpcoming =>
      'تضمين العروض التشويقية للأفلام الجديدة والقادمة';

  @override
  String get adminCinemaIntrosOlder => 'تضمين العروض التشويقية للأفلام الأقدم';

  @override
  String get adminCinemaIntrosLibrary =>
      'تضمين العروض التشويقية لأفلام مكتباتي';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'يتطلب إعداد العروض التشويقية المحلية.';

  @override
  String get adminCinemaIntrosCount => 'عدد العروض التشويقية المراد تشغيلها';

  @override
  String get adminCinemaIntrosParental => 'الرقابة الأبوية الذكية';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'لا يختار إلا العروض التشويقية التي يساوي تصنيفها العمري تصنيف المحتوى الجاري مشاهدته أو يقل عنه.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'تشغيل المقدمات قبل المحتوى غير المُشاهَد فقط';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'تشغيل العروض التشويقية المشابهة للمحتوى الجاري مشاهدته فقط';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'استنادًا إلى التصنيفات والوسوم والاستوديوهات المشتركة وغيرها.';

  @override
  String get adminCinemaIntrosCustom => 'المقدمات المخصصة';

  @override
  String get adminCinemaIntrosCustomPath => 'مجلد المقدمات المخصصة';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'مجلد يحتوي على مقاطع فيديو. يُختار أحدها عشوائيًا ويُشغَّل بعد العروض التشويقية.';

  @override
  String get adminCinemaIntrosCodecPath => 'مجلد مقدمات الترميز';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'مجلد يحتوي على مقاطع فيديو. يُشغَّل قبل العمل الرئيسي مقطع يطابق اسم ملفه ترميز الفيديو أو ترميز الصوت أو ملف تعريف الصوت أو أحد الوسوم.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'التشغيل على الأجهزة وخادم DLNA';

  @override
  String get adminDlnaPlayTo => 'تفعيل التشغيل على الأجهزة عبر DLNA';

  @override
  String get adminDlnaPlayToHelp =>
      'يمكن لـ Emby العثور على الأجهزة في شبكتك والتحكم فيها عن بُعد.';

  @override
  String get adminDlnaServer => 'تفعيل خادم DLNA';

  @override
  String get adminDlnaServerHelp => 'يتيح للخادم بث الوسائط إلى أجهزة DLNA.';

  @override
  String get adminDlnaDefaultUser => 'المستخدم الافتراضي';

  @override
  String get adminDlnaDefaultUserHelp =>
      'المستخدم الذي تظهر مكتباته للأجهزة المتصلة. يمكن لملف تعريف الجهاز تجاوز هذا الإعداد.';

  @override
  String get adminDlnaDebugLog => 'تفعيل سجل تصحيح أخطاء DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'ينشئ ملفات سجل كبيرة. فعّله أثناء استكشاف الأخطاء وإصلاحها فقط.';

  @override
  String get adminDrawerCameraUpload => 'رفع صور الكاميرا';

  @override
  String get adminPageDescCameraUpload => 'مكان حفظ الصور المرفوعة من الهواتف';

  @override
  String get adminCameraUploadPath => 'مجلد رفع صور الكاميرا';

  @override
  String get adminCameraUploadPathHelp =>
      'اتركه فارغًا لاستخدام المجلد الافتراضي. يجب أيضًا إضافة أي مجلد مخصص كمكتبة.';

  @override
  String get adminCameraUploadSubfolders => 'إنشاء مجلد فرعي لكل جهاز';

  @override
  String get adminDrawerConversions => 'التحويلات';

  @override
  String get adminPageDescConversions => 'الوسائط المحوّلة والتنزيلات';

  @override
  String get adminConversionsTempPath => 'مجلد الملفات المؤقتة';

  @override
  String get adminConversionsTempPathHelp => 'مكان حفظ الوسائط أثناء تحويلها.';

  @override
  String get adminConversionsFullSpeed => 'التحويل بالسرعة الكاملة';

  @override
  String get adminConversionsFullSpeedHelp =>
      'تُجرى عمليات التحويل ببطء افتراضيًا لتخفيف الحمل.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'حالة الترخيص ومفتاحه';

  @override
  String get adminPremiereActive => 'Premiere نشط على هذا الخادم.';

  @override
  String get adminPremiereInactive => 'لا يوجد مفتاح Premiere على هذا الخادم.';

  @override
  String get adminPremiereKeyInvalid =>
      'عُيّن مفتاح، لكنه غير نشط. قد يكون مكتوبًا خطأً أو منتهي الصلاحية.';

  @override
  String get adminPremiereCurrentKey => 'المفتاح الحالي';

  @override
  String get adminPremiereNewKey => 'المفتاح الجديد';

  @override
  String get adminPremiereNewKeyHint =>
      'ألصق المفتاح من رسالة Emby Premiere الإلكترونية.';

  @override
  String get adminPremiereSaveKey => 'حفظ المفتاح';

  @override
  String get adminPremiereRemoveKey => 'إزالة المفتاح';

  @override
  String get adminPremiereKeyRejected => 'حفظ Emby المفتاح لكنه لم يقبله.';

  @override
  String get adminPremiereLoadFailed => 'تعذر تحميل حالة Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere مطلوب';

  @override
  String get embyPremiereRequiredBody =>
      'يتطلب هذا اشتراكًا نشطًا في Emby Premiere على الخادم.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'يتطلب هذا اشتراكًا نشطًا في Emby Premiere. يحتفظ Emby بالإعداد، لكنه لن يستخدمه حتى يصبح Premiere نشطًا.';

  @override
  String get embyPremiereLearnMore => 'معرفة المزيد';

  @override
  String get embyPremiereSaveAnyway => 'حفظ على أي حال';

  @override
  String get embyPremiereEnterKey => 'إدخال المفتاح';

  @override
  String get adminPremiereNote =>
      'يتطلب Emby Premiere. يحتفظ الخادم بهذا الإعداد لكنه لن يستخدمه حتى يصبح Premiere نشطًا.';

  @override
  String adminExternalIdLabel(String name) {
    return 'معرّف $name';
  }

  @override
  String get adminExternalIdTypePerson => 'شخص';

  @override
  String get adminExternalIdTypeArtist => 'الفنان';

  @override
  String get adminExternalIdTypeAlbumArtist => 'فنان الألبوم';

  @override
  String get adminExternalIdTypeOtherArtist => 'فنان آخر';

  @override
  String get adminExternalIdTypeReleaseGroup => 'مجموعة الإصدارات';

  @override
  String get adminExternalIdTypeBook => 'كتاب';

  @override
  String get adminPlaybackHwAccelWarning =>
      'قد يكون التسريع بالأجهزة غير مستقر على بعض الأنظمة. احرص على تحديث نظام التشغيل وتعريفات الفيديو باستمرار، وأعد ضبط هذا الخيار إلى «بلا» إذا توقف الفيديو عن التشغيل.';

  @override
  String get adminLibMetadataChangeHelp =>
      'تسري التغييرات في إعدادات البيانات الوصفية على المحتوى الجديد. لتحديث المحتوى الحالي، حدّثه من صفحة تفاصيله أو حدّث المكتبة.';

  @override
  String get adminLibFetcherSettings => 'إعدادات الجلب';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'خيارات الصور لـ $type';
  }

  @override
  String get adminLibFetchImages => 'جلب الصور';

  @override
  String get adminLibMaxBackdrops => 'الحد الأقصى لعدد صور الخلفية لكل عنصر';

  @override
  String get adminLibMinBackdropWidth =>
      'الحد الأدنى لعرض صورة الخلفية عند التنزيل';

  @override
  String get adminImageTypeArt => 'العمل الفني الشفاف';

  @override
  String get adminImageTypeBox => 'غلاف العلبة';

  @override
  String get adminImageTypeBoxRear => 'غلاف العلبة (الخلفي)';

  @override
  String get adminImageTypeDisc => 'القرص';

  @override
  String get adminImageTypeMenu => 'القائمة';

  @override
  String get adminActivityMediaDetails => 'تفاصيل الوسائط';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'مثال: 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'اللغة الأصلية';

  @override
  String get adminMetadataFieldDateAdded => 'تاريخ الإضافة';

  @override
  String get adminMetadataFieldArtists => 'الفنانون';

  @override
  String get adminMetadataFieldAlbumArtists => 'فنانو الألبوم';

  @override
  String get adminMetadataFieldAlbum => 'الألبوم';

  @override
  String get adminMetadataFieldSeriesName => 'اسم المسلسل';

  @override
  String get adminMetadataFieldEpisodeNumber => 'رقم الحلقة';

  @override
  String get adminMetadataFieldSeasonNumber => 'رقم الموسم';

  @override
  String get adminMetadataFieldTrackNumber => 'رقم المقطع';

  @override
  String get adminMetadataFieldDiscNumber => 'رقم القرص';

  @override
  String get adminMetadataFieldAirTime => 'وقت العرض';

  @override
  String get adminMetadataFieldRuntime => 'مدة العرض بالدقائق';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'مكان الميلاد';

  @override
  String get adminMetadataFieldBirthDate => 'تاريخ الميلاد';

  @override
  String get adminMetadataFieldBirthYear => 'سنة الميلاد';

  @override
  String get adminMetadataFieldDeathDate => 'تاريخ الوفاة';

  @override
  String get adminMetadataFieldAspectRatio => 'نسبة العرض إلى الارتفاع الأصلية';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'يُعرض قبل الموسم';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'يُعرض بعد الموسم';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'يُعرض قبل الحلقة';

  @override
  String get adminMetadataNamesHelp =>
      'افصل بين الأسماء المتعددة بفاصلة منقوطة.';

  @override
  String get adminMetadataSectionRatings => 'التقييمات';

  @override
  String get adminMetadataItemLocked =>
      'البيانات الوصفية لهذا العنصر مقفلة. ألغِ قفلها قبل التعرّف عليه.';

  @override
  String get adminMetadataNameOrIdRequired => 'أدخل اسمًا أو معرّفًا خارجيًا.';

  @override
  String get adminLibMetadataReaders => 'قارئات البيانات الوصفية';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'مزوّدو العناصر المشابهة: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'مزوّدو مقاطع الوسائط';

  @override
  String get adminLibEnableLibrary => 'تفعيل المكتبة';

  @override
  String get adminLibEnableLibraryHelp =>
      'تعطيل المكتبة يُخفيها عن جميع واجهات العرض لدى المستخدمين.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'حفظ كلمات الأغاني في مجلدات الوسائط';

  @override
  String get adminLibUseCustomTagDelimiters => 'استخدام فاصل وسوم مخصّص';

  @override
  String get adminLibCustomTagDelimiters => 'فاصل الوسوم المخصّص';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'الأحرف التي تُعدّ فواصل بين الوسوم.';

  @override
  String get adminLibDelimiterWhitelist => 'القائمة البيضاء للفواصل';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'العناصر المستثناة من تقسيم الوسوم، عنصر واحد في كل سطر.';

  @override
  String get adminLibDownloadLanguages => 'لغات التنزيل';

  @override
  String get adminLibraryFolderRequired =>
      'أضف مجلدًا واحدًا على الأقل إلى هذه المكتبة.';

  @override
  String get adminRenameLibraryWarning =>
      'تؤدي إعادة تسمية المكتبة إلى فقدان جميع بياناتها الوصفية. تابع بحذر.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'هل تريد إزالة المكتبة «$name»؟ لن تُحذف الملفات الموجودة على القرص.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'ستُزال مواقع الوسائط هذه من المكتبة:';

  @override
  String get adminRefreshMode => 'وضع التحديث';

  @override
  String get adminRefreshModeScan => 'فحص الملفات الجديدة والمحدّثة';

  @override
  String get adminRefreshModeMissing => 'البحث عن البيانات الوصفية المفقودة';

  @override
  String get adminReplaceTrickplayImages =>
      'استبدال صور معاينة الشريط الزمني الحالية';

  @override
  String get adminRefreshDialogHelp =>
      'تُحدَّث البيانات الوصفية بناءً على الإعدادات وخدمات الإنترنت المفعّلة في لوحة التحكم.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown من $total';
  }

  @override
  String get adminLiveTvTabSources => 'الموالفات ودليل القنوات';

  @override
  String get adminLiveTvTabRecordings => 'التسجيلات';

  @override
  String get adminLiveTvAddTuner => 'إضافة جهاز موالف';

  @override
  String get adminLiveTvEditTuner => 'تعديل جهاز الموالف';

  @override
  String get adminLiveTvTunerType => 'نوع الموالف';

  @override
  String get adminLiveTvDetectDevices => 'اكتشاف أجهزتي';

  @override
  String get adminLiveTvNoNewDevices => 'لم يُعثر على أجهزة جديدة';

  @override
  String get adminLiveTvDrmNote => 'لن تُستورد القنوات المحمية بتقنية DRM.';

  @override
  String get adminLiveTvTunerSaved => 'تم حفظ الموالف';

  @override
  String get adminLiveTvDeleteTuner => 'حذف جهاز الموالف';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'هل أنت متأكد من حذف جهاز الموالف هذا؟';

  @override
  String get adminLiveTvDeleteProvider => 'حذف مزوّد دليل القنوات';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'هل أنت متأكد من حذف مزوّد دليل القنوات هذا؟';

  @override
  String get adminLiveTvProviderSaved => 'تم حفظ مزوّد دليل القنوات';

  @override
  String get adminLiveTvAddProvider => 'إضافة مزوّد';

  @override
  String get adminLiveTvRefreshGuide => 'تحديث بيانات دليل القنوات';

  @override
  String get adminLiveTvMapChannels => 'ربط القنوات';

  @override
  String get adminLiveTvNoTunerChannels => 'لم يُعثر على قنوات في الموالف';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'مسار أو عنوان URL لملف XMLTV. يقرؤه الخادم ويتحقق من تحديثاته. تقع عليك مسؤولية إنشاء الملف وتحديثه.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'إنشاء حساب على $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'تسجيل الدخول';

  @override
  String get adminLiveTvSdLineup => 'باقة القنوات';

  @override
  String get adminLiveTvSdSelectLineup =>
      'اختر باقة قنوات. إذا لم تظهر أي باقات، فتحقق من اسم المستخدم وكلمة المرور والرمز البريدي.';

  @override
  String get adminLiveTvGuideDays =>
      'عدد أيام البيانات المطلوب تنزيلها لدليل القنوات';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'يسمح لك تحديد عدد أكبر من الأيام بالجدولة لفترة أبعد وعرض المزيد من البرامج، لكن التنزيل يستغرق وقتًا أطول. يختار الوضع التلقائي قيمة بناءً على عدد القنوات.';

  @override
  String get adminLiveTvRecordingPath => 'مسار التسجيل الافتراضي';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'موقع حفظ التسجيلات. إذا تُرك فارغًا، فسيُستخدم مجلد بيانات البرنامج على الخادم.';

  @override
  String get adminLiveTvStartWhenPossible => 'البدء عند الإمكان';

  @override
  String get adminLiveTvStopWhenPossible => 'الإيقاف عند الإمكان';

  @override
  String get adminLiveTvMinutesBefore => 'دقائق قبل البدء';

  @override
  String get adminLiveTvMinutesAfter => 'دقائق بعد الانتهاء';

  @override
  String get adminLiveTvSectionGuide => 'بيانات دليل القنوات';

  @override
  String get adminLiveTvSectionDefaultRecording => 'إعدادات التسجيل الافتراضية';

  @override
  String get adminLiveTvSectionMetadata => 'البيانات الوصفية للتسجيلات';

  @override
  String adminUserLastActivity(String time) {
    return 'آخر نشاط $time';
  }

  @override
  String get adminCurrentPassword => 'كلمة المرور الحالية';

  @override
  String get adminChannelAccess => 'الوصول إلى القنوات';

  @override
  String get adminDeviceAccess => 'الوصول عبر الأجهزة';

  @override
  String get adminDeleteFromAllLibraries => 'كل المكتبات';

  @override
  String get adminUserDisabledBanner =>
      'هذا المستخدم معطّل. أوقف خيار «معطّل» ضمن «الصلاحيات» للسماح له بتسجيل الدخول مرة أخرى.';

  @override
  String get adminNewPasswordEmpty => 'لا يمكن ترك كلمة المرور الجديدة فارغة';

  @override
  String get adminScheduleStartBeforeEnd =>
      'يجب أن يكون وقت البدء قبل وقت الانتهاء';

  @override
  String get adminDashboardAlerts => 'التنبيهات';

  @override
  String get adminSessionGoHome => 'الانتقال إلى الشاشة الرئيسية';

  @override
  String get adminPlayMethodRemux => 'إعادة التغليف';

  @override
  String get adminPlayMethodDirectStream => 'البث المباشر';

  @override
  String get adminPlayMethodDirectPlay => 'التشغيل المباشر';

  @override
  String get adminLogLevelTrace => 'تتبّع';

  @override
  String get adminLogLevelDebug => 'تصحيح الأخطاء';

  @override
  String get adminLogLevelInformation => 'معلومات';

  @override
  String get adminLogLevelWarning => 'تحذير';

  @override
  String get adminLogLevelError => 'خطأ';

  @override
  String get adminLogLevelCritical => 'حرج';

  @override
  String get adminLogLevelNone => 'بدون';

  @override
  String get adminActivityAllUsers => 'جميع المستخدمين';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'آخر تشغيل $time، واستغرق $duration.';
  }

  @override
  String get adminTaskResultFailed => 'فشل';

  @override
  String get adminTaskResultCancelled => 'أُلغي';

  @override
  String get adminTaskResultAborted => 'أُوقف بسبب إغلاق الخادم';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds ث';
  }

  @override
  String get adminDeleteTaskTrigger => 'حذف مُحفّز المهمة';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'هل أنت متأكد من حذف مُحفّز المهمة هذا؟';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'كل $minutes دقيقة';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'كل $hours ساعات';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes دقيقة';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours ساعات';
  }

  @override
  String get adminTimeLimitHours => 'الحد الزمني (بالساعات)';

  @override
  String get adminTranscodingDecodingFor => 'تفعيل فك الترميز بالأجهزة لـ';

  @override
  String get adminTranscodingThreadCountHelp =>
      'الحد الأقصى لخيوط المعالجة التي يمكن استخدامها في تحويل الترميز. يؤدي تقليلها إلى خفض استهلاك CPU، لكن التحويل قد يصبح أبطأ من اللازم لضمان تشغيل سلس.';

  @override
  String get adminTranscodingThreadMax => 'الحد الأقصى';

  @override
  String get adminTranscodingFfmpegPath => 'مسار FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'برنامج FFmpeg الذي يشغّله الخادم. يُضبط على الخادم، وليس هنا.';

  @override
  String get adminTranscodingAudioSeek => 'آلية التقديم والترجيع في الصوت';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'كيفية تعامل الخادم مع الصوت عند التقديم أو الترجيع في بث HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'اقتطاع الصوت المنسوخ';

  @override
  String get adminTranscodingTranscodeAudio => 'تحويل ترميز الصوت';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'الحد الأدنى لاستئناف الكتاب الصوتي (بالدقائق)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'يُعدّ الكتاب الصوتي غير مُشغَّل إذا توقف تشغيله قبل هذه المدة.';

  @override
  String get adminResumeAudiobookRemaining =>
      'الدقائق المتبقية لاستئناف الكتاب الصوتي';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'يُعدّ الكتاب الصوتي مُشغَّلًا إذا توقف تشغيله وبقي منه أقل من هذا العدد من الدقائق.';

  @override
  String get adminBrandingSplashSection => 'شاشة البداية';

  @override
  String get adminBrandingSectionWebClient => 'عميل الويب';

  @override
  String get adminBrandingSplashSizeHint =>
      'ينبغي أن تكون الصور المخصصة بنسبة عرض إلى ارتفاع 16x9، وبأبعاد لا تقل عن 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress => 'إعدادات عنوان الخادم';

  @override
  String get adminNetworkingSectionHttps => 'إعدادات HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess => 'إعدادات الوصول عن بُعد';

  @override
  String get adminNetworkingSectionIpProtocols => 'بروتوكولات IP';

  @override
  String get adminNetworkingSectionDiscovery => 'اكتشاف الشبكة';

  @override
  String get adminNetworkingSectionFirewall =>
      'إعدادات جدار الحماية والخادم الوكيل';

  @override
  String get adminNetworkingLocalHttpPort => 'رقم منفذ HTTP المحلي';

  @override
  String get adminNetworkingLocalHttpPortHelp => 'رقم منفذ TCP لخادم HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'الاستماع على منفذ HTTPS. يجب أيضًا تعيين شهادة صالحة لتفعيل هذا الخيار.';

  @override
  String get adminNetworkingLocalHttpsPort => 'رقم منفذ HTTPS المحلي';

  @override
  String get adminNetworkingLocalHttpsPortHelp => 'رقم منفذ TCP لخادم HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'يضيف دليلًا فرعيًا إلى عنوان URL للخادم، على سبيل المثال https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'الربط بعنوان الشبكة المحلية';

  @override
  String get adminNetworkingBindAddressHelp =>
      'يتجاوز عنوان IP المحلي لخادم HTTP. اتركه فارغًا للربط بجميع العناوين. يتطلب التغيير إعادة التشغيل.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'عناوين IP أو مدخلات IP/netmask للشبكات التي تُعدّ محلية عند تطبيق حدود النطاق الترددي والوصول عن بُعد. اترك الحقل فارغًا لاعتبار جميع عناوين RFC1918 محلية.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'عناوين IP أو أسماء مضيفي الخوادم الوكيلة الموجودة أمام هذا الخادم، وهي مطلوبة لقراءة ترويسات X-Forwarded-For. يتطلب التغيير إعادة التشغيل.';

  @override
  String get adminNetworkingCustomCertPath => 'مسار شهادة SSL المخصصة';

  @override
  String get adminNetworkingCertPathHelp =>
      'مسار ملف PKCS #12 يحتوي على شهادة ومفتاح خاص لتفعيل TLS على نطاق مخصص.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'أدخل كلمة المرور إذا كانت شهادتك تتطلب ذلك.';

  @override
  String get adminNetworkingAllowRemote =>
      'السماح بالاتصالات بهذا الخادم عن بُعد';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'عند إيقاف هذا الخيار، تُحظر جميع الاتصالات عن بُعد.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'عناوين IP أو مدخلات IP/netmask للشبكات البعيدة. اترك الحقل فارغًا للسماح بجميع العناوين البعيدة.';

  @override
  String get adminNetworkingRemoteIpFilterMode => 'وضع تصفية عناوين IP البعيدة';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'المنفذ العام المرتبط بمنفذ HTTP المحلي.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'المنفذ العام المرتبط بمنفذ HTTPS المحلي.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'تفعيل الاكتشاف التلقائي';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'يتيح للتطبيقات العثور على هذا الخادم عبر منفذ UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'استخدام معرّف URI المنشور نفسه للخادم عند الوصول الداخلي والخارجي';

  @override
  String get adminNetworkingPublishedUri => 'معرّف URI المنشور للخادم';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'يتجاوز معرّف URI الذي يعلنه الخادم بناءً على الواجهة أو عنوان IP للعميل.';

  @override
  String get adminNetworkingInternalUri => 'معرّف URI الداخلي';

  @override
  String get adminNetworkingInternalUriHelp =>
      'معرّف URI المنشور للخادم عند الوصول الداخلي.';

  @override
  String get adminNetworkingExternalUri => 'معرّف URI الخارجي';

  @override
  String get adminNetworkingExternalUriHelp =>
      'معرّف URI المنشور للخادم عند الوصول الخارجي.';

  @override
  String get adminNetworkingOtherPublishedUris => 'معرّفات URI المنشورة الأخرى';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'معرّفات URI لشبكة فرعية أو واجهة واحدة، مكتوبة بصيغة subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'أنشئ لقطات لخادمك واستعدها. يمكن أن تتضمن قاعدة البيانات والبيانات الوصفية والترجمة وصور معاينة الشريط الزمني.';

  @override
  String get adminBackupDisclaimer =>
      'بحسب حجم مكتبتك، قد يستغرق النسخ الاحتياطي بعض الوقت.';

  @override
  String get adminBackupTasksWarningTitle => 'مهام مجدولة قيد التشغيل';

  @override
  String get adminBackupTasksWarning =>
      'أوقف هذه المهام أو انتظر انتهاءها قبل إنشاء نسخة احتياطية.';

  @override
  String get adminBackupArchiveNotFound =>
      'لم يتمكّن الخادم من العثور على أرشيف النسخة الاحتياطية هذا.';

  @override
  String get adminRestoreInProgress => 'الاستعادة قيد التنفيذ';

  @override
  String get adminRestoreWaitingForServer => 'بانتظار عودة الخادم للعمل.';

  @override
  String get adminRestoreSucceeded => 'اكتملت الاستعادة';

  @override
  String get adminLogWatch => 'مشاهدة';

  @override
  String get adminLogStopWatching => 'إيقاف المتابعة';

  @override
  String get adminPluginInstallConfirmTitle => 'تأكيد تثبيت المكوّن الإضافي';

  @override
  String get adminPluginInstallDisclaimer =>
      'ينطوي تثبيت مكوّن إضافي من طرف ثالث على مخاطر. فقد يحتوي على شيفرة برمجية غير مستقرة أو ضارة، وقد يتغيّر في أي وقت. لا تثبّت المكوّنات الإضافية إلا من مطوّرين تثق بهم، وتعرّف على ما يمكنها فعله، مثل الاستعلام من خدمات خارجية أو إبطاء عمليات فحص المكتبة أو إضافة مهام في الخلفية.';

  @override
  String get adminGroupOverview => 'نظرة عامة';

  @override
  String get adminGroupLibrary => 'المكتبة';

  @override
  String get adminGroupPlayback => 'التشغيل';

  @override
  String get adminGroupPeople => 'الأشخاص';

  @override
  String get adminGroupSystem => 'النظام';

  @override
  String get adminAreasLabel => 'أقسام الإدارة';

  @override
  String get adminPagesLabel => 'الصفحات';

  @override
  String get adminPageDescDashboard => 'سلامة الخادم والجلسات والنشاط الأخير';

  @override
  String get adminPageDescAnalytics => 'أحجام المكتبات والترميزات والصيغ';

  @override
  String get adminPageDescActivity => 'كل ما حدث على الخادم';

  @override
  String get adminPageDescTasks => 'عمليات الفحص والتنظيف ومشغّلاتها';

  @override
  String get adminPageDescLibraries =>
      'المجلدات وأدوات الفحص وجلب البيانات الوصفية';

  @override
  String get adminPageDescDisplay => 'طريقة عرض المكتبات للمستخدمين';

  @override
  String get adminPageDescMetadata => 'اللغة الافتراضية والبلد والصور';

  @override
  String get adminPageDescNfo => 'قراءة ملفات NFO بصيغة Kodi وحفظها';

  @override
  String get adminPageDescLiveTv => 'الموالفات وبيانات دليل القنوات والتسجيلات';

  @override
  String get adminPageDescTranscoding =>
      'تسريع الأجهزة وبرامج الترميز وتخطيط الدرجات اللونية';

  @override
  String get adminPageDescResume => 'متى يُحتسب بدء تشغيل العناصر أو اكتماله';

  @override
  String get adminPageDescStreaming => 'حد معدل البت للبث عن بُعد';

  @override
  String get adminPageDescTrickplay => 'الصور المصغرة لمعاينة التقديم والترجيع';

  @override
  String get adminPageDescUsers => 'الحسابات وصلاحيات الوصول والرقابة الأبوية';

  @override
  String get adminPageDescDevices => 'الأجهزة المسجّل دخولها وأسماؤها';

  @override
  String get adminPageDescApiKeys => 'مفاتيح التطبيقات والنصوص البرمجية';

  @override
  String get adminPageDescSettings => 'اسم الخادم واللغة والمسارات والأداء';

  @override
  String get adminPageDescBranding =>
      'رسالة تسجيل الدخول وأنماط CSS المخصصة وشاشة البداية';

  @override
  String get adminPageDescNetworking =>
      'المنافذ وبروتوكول HTTPS وشبكة LAN والوصول عن بُعد';

  @override
  String get adminPageDescPlugins => 'المكوّنات الإضافية المثبّتة والدليل';

  @override
  String get adminPageDescRepositories => 'مصادر المكوّنات الإضافية';

  @override
  String get adminPageDescBackups => 'إنشاء نسخ احتياطية للخادم واستعادتها';

  @override
  String get adminPageDescLogs => 'ملفات سجل الخادم';

  @override
  String adminSearchSettingsHint(int count) {
    return 'ابحث في $count من الإعدادات';
  }

  @override
  String get adminSearchNoResults => 'لا توجد إعدادات مطابقة';

  @override
  String get adminSearchClear => 'مسح البحث';

  @override
  String get adminUnsavedChanges => 'تغييرات غير محفوظة';

  @override
  String get adminDiscard => 'تجاهل';

  @override
  String get adminLeaveTitle => 'تجاهل التغييرات غير المحفوظة؟';

  @override
  String get adminLeaveMessage => 'لم تُحفظ التغييرات في هذه الصفحة بعد.';

  @override
  String get adminKeepEditing => 'متابعة التعديل';

  @override
  String get adminDashboardLoadFailed => 'تعذّر تحميل لوحة التحكم';

  @override
  String get adminMediaOverview => 'نظرة عامة على الوسائط';

  @override
  String get adminMediaTotalsError => 'تعذّر تحميل إجماليات وسائط الخادم.';

  @override
  String get adminMediaOverviewSubtitle =>
      'لمحة سريعة عن حجم المحتوى على هذا الخادم.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'تحديثات متاحة للمكوّنات الإضافية: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'المكوّنات الإضافية التي تتطلب إعادة التشغيل: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'المهام المجدولة التي فشلت: $count';
  }

  @override
  String get analyticsMediaDistribution => 'توزيع الوسائط';

  @override
  String get analyticsVideoCodecs => 'ترميزات الفيديو';

  @override
  String get analyticsAudioCodecs => 'ترميزات الصوت';

  @override
  String get analyticsContainers => 'حاويات';

  @override
  String get analyticsTopGenres => 'أبرز التصنيفات';

  @override
  String get analyticsReleaseYears => 'سنوات الإصدار';

  @override
  String get analyticsContentRatings => 'التصنيفات العمرية';

  @override
  String get analyticsRuntimeBuckets => 'فئات مدة التشغيل';

  @override
  String get analyticsFileFormats => 'صيغ الملفات';

  @override
  String get analyticsNoData => 'لا توجد بيانات متاحة.';

  @override
  String get adminServerInfo => 'معلومات الخادم';

  @override
  String get adminRestartPending => 'بانتظار إعادة التشغيل';

  @override
  String get adminServerPaths => 'مسارات الخادم';

  @override
  String get adminServerActions => 'إجراءات الخادم';

  @override
  String get adminRestartServer => 'إعادة تشغيل الخادم';

  @override
  String get adminShutdownServer => 'إيقاف تشغيل الخادم';

  @override
  String get adminLibraryScanStarted => 'بدأ فحص المكتبة';

  @override
  String errorGeneric(String error) {
    return 'خطأ: $error';
  }

  @override
  String get adminServerRebootInProgress => 'إعادة تشغيل الخادم قيد التنفيذ';

  @override
  String get adminServerRebootMessage =>
      'إعادة تشغيل الخادم قيد التنفيذ، يُرجى إعادة تشغيل Moonfin';

  @override
  String get adminActiveSessions => 'الجلسات النشطة';

  @override
  String get adminSessionsLoadFailed => 'تعذّر تحميل الجلسات';

  @override
  String get adminNoActiveSessions => 'لا توجد جلسات نشطة';

  @override
  String get adminRecentActivity => 'النشاط الأخير';

  @override
  String get adminNoRecentActivity => 'لا يوجد نشاط حديث';

  @override
  String adminCommandFailed(String error) {
    return 'فشل الأمر: $error';
  }

  @override
  String get adminSendMessage => 'إرسال رسالة';

  @override
  String get adminMessageTextHint => 'نص الرسالة';

  @override
  String get adminSetVolume => 'ضبط مستوى الصوت';

  @override
  String get sessionPrev => 'السابق';

  @override
  String get sessionRewind => 'ترجيع';

  @override
  String get sessionForward => 'تقديم';

  @override
  String get sessionNext => 'التالي';

  @override
  String get sessionVolumeDown => 'الصوت –';

  @override
  String get sessionVolumeUp => 'الصوت +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'قيد التشغيل الآن';

  @override
  String get volume => 'مستوى الصوت';

  @override
  String get actions => 'الإجراءات';

  @override
  String get videoCodec => 'ترميز الفيديو';

  @override
  String get audioCodec => 'ترميز الصوت';

  @override
  String get hwAccel => 'تسريع الأجهزة';

  @override
  String get completion => 'الاكتمال';

  @override
  String get adminClearDates => 'مسح التواريخ';

  @override
  String get adminActivitySeverityAll => 'كل مستويات الخطورة';

  @override
  String get adminActivityDateRange => 'نطاق التاريخ';

  @override
  String adminActivityLoadFailed(String error) {
    return 'تعذّر تحميل سجل النشاط: $error';
  }

  @override
  String get adminNoActivityEntries => 'لا توجد سجلات نشاط';

  @override
  String get adminEditDeviceName => 'تعديل اسم الجهاز';

  @override
  String get adminCustomName => 'الاسم المخصص';

  @override
  String get adminDeviceNameUpdated => 'تم تحديث اسم الجهاز';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'تعذّر تحديث الجهاز: $error';
  }

  @override
  String get adminDeleteDevice => 'حذف الجهاز';

  @override
  String get adminDeviceDeleted => 'تم حذف الجهاز';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'تعذّر حذف الجهاز: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'هل تريد إزالة الجهاز \"$name\"؟ سيحتاج المستخدم إلى تسجيل الدخول مرة أخرى على هذا الجهاز.';
  }

  @override
  String get adminDeleteAllDevices => 'حذف جميع الأجهزة';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'هل تريد إزالة $count من الأجهزة؟ سيحتاج المستخدمون المتأثرون إلى تسجيل الدخول مرة أخرى. لن يتأثر جهازك الحالي.';
  }

  @override
  String get adminDevicesDeletedAll => 'تمت إزالة الأجهزة';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'تمت إزالة بعض الأجهزة، وتعذّرت إزالة $count منها.';
  }

  @override
  String get adminDevicesLoadFailed => 'فشل تحميل الأجهزة';

  @override
  String get adminSearchDevices => 'البحث في الأجهزة';

  @override
  String get adminThisDevice => 'هذا الجهاز';

  @override
  String get adminEditName => 'تعديل الاسم';

  @override
  String get adminLibrariesLoadFailed => 'فشل تحميل المكتبات';

  @override
  String get adminNoLibraries => 'لا توجد مكتبات مُعدّة';

  @override
  String get adminScanAllLibraries => 'فحص جميع المكتبات';

  @override
  String get adminAddLibrary => 'إضافة مكتبة';

  @override
  String adminScanFailed(String error) {
    return 'فشل بدء الفحص: $error';
  }

  @override
  String get adminRenameLibrary => 'إعادة تسمية المكتبة';

  @override
  String get adminNewName => 'اسم جديد';

  @override
  String adminLibraryRenamed(String name) {
    return 'تمت إعادة تسمية المكتبة إلى \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'فشلت إعادة التسمية: $error';
  }

  @override
  String get adminDeleteLibrary => 'حذف المكتبة';

  @override
  String adminLibraryDeleted(String name) {
    return 'تم حذف المكتبة \"$name\"';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'فشل حذف المكتبة: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'فشلت إضافة المسار: $error';
  }

  @override
  String get adminRemovePath => 'إزالة المسار';

  @override
  String adminRemovePathConfirm(String path) {
    return 'هل تريد إزالة \"$path\" من هذه المكتبة؟';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'فشلت إزالة المسار: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'فشل تحميل المكتبة';

  @override
  String get adminNoMediaPaths => 'لا توجد مسارات وسائط مُعدّة';

  @override
  String get adminAddPath => 'إضافة مسار';

  @override
  String get adminBrowseFilesystem => 'تصفّح نظام ملفات الخادم:';

  @override
  String get adminPreferredMetadataLanguage => 'اللغة المفضلة للبيانات الوصفية';

  @override
  String get adminMetadataLanguageHint => 'مثال: en, de, fr';

  @override
  String get adminMetadataCountryCode => 'رمز البلد للبيانات الوصفية';

  @override
  String get adminMetadataCountryHint => 'مثال: US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'المسارات';

  @override
  String get adminLibraryTabOptions => 'الخيارات';

  @override
  String get adminLibraryTabDownloaders => 'أدوات التنزيل';

  @override
  String get adminLibMetadataSavers => 'أدوات حفظ البيانات الوصفية';

  @override
  String get adminLibSubtitleDownloaders => 'أدوات تنزيل الترجمة';

  @override
  String get adminLibLyricDownloaders => 'أدوات تنزيل كلمات الأغاني';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'أدوات تنزيل البيانات الوصفية: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'أدوات جلب الصور: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'لا يوفّر هذا الخادم أدوات تنزيل لهذا النوع من المكتبات.';

  @override
  String get adminLibrarySectionGeneral => 'عام';

  @override
  String get adminLibrarySectionMetadata => 'البيانات الوصفية';

  @override
  String get adminLibrarySectionEmbedded => 'المعلومات المضمّنة';

  @override
  String get adminLibrarySectionSubtitles => 'الترجمة';

  @override
  String get adminLibrarySectionImages => 'الصور';

  @override
  String get adminLibrarySectionSeries => 'المسلسلات';

  @override
  String get adminLibrarySectionMusic => 'موسيقى';

  @override
  String get adminLibrarySectionMovies => 'أفلام';

  @override
  String get adminLibRealtimeMonitor => 'تفعيل المراقبة الفورية';

  @override
  String get adminLibRealtimeMonitorHint =>
      'اكتشاف تغييرات الملفات ومعالجتها تلقائيًا.';

  @override
  String get adminLibEnablePhotos => 'عرض الصور';

  @override
  String get adminLibSaveLocalMetadata => 'حفظ الصور الفنية في مجلدات الوسائط';

  @override
  String get adminLibRefreshInterval => 'التحديث التلقائي للبيانات الوصفية';

  @override
  String get adminLibRefreshNever => 'أبدًا';

  @override
  String get adminLibDefault => 'الافتراضي';

  @override
  String get adminLibDisplayTitle => 'عرض';

  @override
  String get adminLibDisplaySection => 'عرض المكتبة';

  @override
  String get adminLibFolderView =>
      'عرض واجهة المجلدات لإظهار مجلدات الوسائط العادية';

  @override
  String get adminLibSpecialsInSeasons =>
      'عرض الحلقات الخاصة ضمن المواسم التي عُرضت فيها';

  @override
  String get adminLibGroupMovies => 'تجميع الأفلام في مجموعات';

  @override
  String get adminLibGroupShows => 'تجميع المسلسلات في مجموعات';

  @override
  String get adminLibExternalSuggestions =>
      'عرض المحتوى الخارجي ضمن الاقتراحات';

  @override
  String get adminLibDateAddedSection => 'طريقة تحديد تاريخ الإضافة';

  @override
  String get adminLibDateAddedLabel => 'استخدام تاريخ الإضافة من';

  @override
  String get adminLibDateAddedImport => 'تاريخ فحص العنصر وإضافته إلى المكتبة';

  @override
  String get adminLibDateAddedFile => 'تاريخ إنشاء الملف';

  @override
  String get adminLibMetadataTitle => 'البيانات الوصفية والصور';

  @override
  String get adminLibMetadataLangSection => 'اللغة المفضلة للبيانات الوصفية';

  @override
  String get adminLibChaptersSection => 'الفصول';

  @override
  String get adminLibDummyChapterDuration => 'مدة الفصل التلقائي (بالثواني)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'مدة الفصول المُنشأة للوسائط التي لا تحتوي على فصول. اضبطها على 0 للتعطيل.';

  @override
  String get adminLibChapterImageResolution => 'دقة صور الفصول';

  @override
  String get adminLibNfoTitle => 'إعدادات NFO';

  @override
  String get adminLibNfoHelp =>
      'بيانات NFO الوصفية متوافقة مع Kodi والتطبيقات المشابهة. تنطبق الإعدادات على جميع المكتبات التي تحفظ بيانات NFO الوصفية.';

  @override
  String get adminLibKodiUser =>
      'المستخدم الذي تُحفظ بيانات مشاهدته في ملفات NFO';

  @override
  String get adminLibSaveImagePaths => 'حفظ مسارات الصور داخل ملفات NFO';

  @override
  String get adminLibPathSubstitution => 'تفعيل استبدال المسار لمسارات صور NFO';

  @override
  String get adminLibExtraThumbs => 'نسخ صور extrafanart إلى مجلد extrathumbs';

  @override
  String get adminLibNone => 'بدون';

  @override
  String adminLibRefreshDays(int days) {
    return '$days يومًا';
  }

  @override
  String get adminLibEmbeddedTitles => 'استخدام العناوين المضمّنة';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'استخدام العناوين المضمّنة للمحتويات الإضافية';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'استخدام المعلومات المضمّنة للحلقات';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'السماح بالترجمات المضمّنة';

  @override
  String get adminLibEmbeddedAllowAll => 'السماح بالكل';

  @override
  String get adminLibEmbeddedAllowText => 'النصية فقط';

  @override
  String get adminLibEmbeddedAllowImage => 'المعتمدة على الصور فقط';

  @override
  String get adminLibEmbeddedAllowNone => 'بدون';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'تخطي التنزيل عند وجود ترجمات مضمّنة';

  @override
  String get adminLibSkipIfAudioMatches =>
      'تخطي التنزيل إذا كان المسار الصوتي مطابقًا للغة التنزيل';

  @override
  String get adminLibRequirePerfectMatch => 'اشتراط تطابق تام للترجمة';

  @override
  String get adminLibSaveSubtitlesWithMedia => 'حفظ الترجمات في مجلدات الوسائط';

  @override
  String get adminLibChapterImageExtraction => 'استخراج صور الفصول';

  @override
  String get adminLibChapterImagesDuringScan =>
      'استخراج صور الفصول أثناء فحص المكتبة';

  @override
  String get adminLibTrickplayExtraction =>
      'تفعيل استخراج صور معاينة الشريط الزمني';

  @override
  String get adminLibTrickplayDuringScan =>
      'استخراج صور معاينة الشريط الزمني أثناء فحص المكتبة';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'حفظ صور معاينة الشريط الزمني في مجلدات الوسائط';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'دمج المسلسلات الموزّعة على عدة مجلدات تلقائيًا';

  @override
  String get adminLibSeasonZeroName => 'الاسم المعروض للموسم صفر';

  @override
  String get adminLibLufsScan => 'تفعيل فحص LUFS لتسوية مستوى الصوت';

  @override
  String get adminLibPreferNonstandardArtist =>
      'تفضيل الوسم غير القياسي للفنانين';

  @override
  String get adminLibAutoAddToCollection =>
      'إضافة الأفلام إلى المجموعات تلقائيًا';

  @override
  String get adminLibraryNameRequired => 'اسم المكتبة مطلوب';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'فشل إنشاء المكتبة: $error';
  }

  @override
  String get adminLibraryName => 'اسم المكتبة';

  @override
  String get adminSelectedPaths => 'المسارات المحددة:';

  @override
  String get adminCreateLibrary => 'إنشاء مكتبة';

  @override
  String get paths => 'المسارات:';

  @override
  String get adminDisableUser => 'تعطيل المستخدم';

  @override
  String get adminEnableUser => 'تفعيل المستخدم';

  @override
  String adminDisableUserConfirm(String name) {
    return 'هل تريد تعطيل حساب $name؟ لن يتمكن من تسجيل الدخول.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'هل تريد تفعيل حساب $name؟ سيتمكن من تسجيل الدخول مرة أخرى.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'تم تعطيل المستخدم «$name»';
  }

  @override
  String adminUserEnabled(String name) {
    return 'تم تفعيل المستخدم «$name»';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'فشل تحديث سياسة المستخدم: $error';
  }

  @override
  String get adminUsersLoadFailed => 'فشل تحميل المستخدمين';

  @override
  String get adminSearchUsers => 'البحث عن المستخدمين';

  @override
  String get adminEditUser => 'تعديل المستخدم';

  @override
  String get adminAddUser => 'إضافة مستخدم';

  @override
  String adminUserCreateFailed(String error) {
    return 'فشل إنشاء المستخدم: $error';
  }

  @override
  String get adminCreateUser => 'إنشاء مستخدم';

  @override
  String get adminPasswordOptional => 'كلمة المرور (اختيارية)';

  @override
  String get adminUsernameRequired => 'لا يمكن ترك اسم المستخدم فارغًا';

  @override
  String adminSaveFailed(String error) {
    return 'فشل الحفظ: $error';
  }

  @override
  String get adminPasswordsMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String adminFailed(String error) {
    return 'فشل: $error';
  }

  @override
  String get adminUserLoadFailed => 'فشل تحميل المستخدم';

  @override
  String get adminDeleteUser => 'حذف المستخدم';

  @override
  String get admin => 'مسؤول';

  @override
  String get adminFullAccessWarning =>
      'يتمتع المسؤولون بوصول كامل إلى الخادم. امنح هذه الصلاحية بحذر.';

  @override
  String get administrator => 'المسؤول';

  @override
  String get adminHiddenUser => 'مستخدم مخفي';

  @override
  String get adminAllowMediaPlayback => 'السماح بتشغيل الوسائط';

  @override
  String get adminAllowAudioTranscoding => 'السماح بتحويل ترميز الصوت';

  @override
  String get adminAllowVideoTranscoding => 'السماح بتحويل ترميز الفيديو';

  @override
  String get adminAllowRemuxing => 'السماح بإعادة الدمج';

  @override
  String get adminForceRemoteTranscoding => 'فرض تحويل ترميز المصدر البعيد';

  @override
  String get adminAllowContentDownloading => 'السماح بتنزيل المحتوى';

  @override
  String get adminAllowPublicSharing => 'السماح بالمشاركة العامة';

  @override
  String get adminAllowRemoteControl =>
      'السماح بالتحكم في المستخدمين الآخرين عن بُعد';

  @override
  String get adminAllowSharedDeviceControl =>
      'السماح بالتحكم في الأجهزة المشتركة';

  @override
  String get adminAllowRemoteAccess => 'السماح بالوصول عن بُعد';

  @override
  String get adminLeaveEmptyNoLimit => 'اتركه فارغًا ليكون بلا حد';

  @override
  String get adminMaxActiveSessions => 'الحد الأقصى للجلسات النشطة';

  @override
  String get adminAllowLiveTvAccess =>
      'السماح بالوصول إلى البث التلفزيوني المباشر';

  @override
  String get adminAllowLiveTvManagement =>
      'السماح بإدارة البث التلفزيوني المباشر';

  @override
  String get adminAllowCollectionManagement => 'السماح بإدارة المجموعات';

  @override
  String get adminAllowSubtitleManagement => 'السماح بإدارة الترجمات';

  @override
  String get adminAllowLyricManagement => 'السماح بإدارة كلمات الأغاني';

  @override
  String get adminEnableAllLibraryAccess => 'تفعيل الوصول إلى جميع المكتبات';

  @override
  String get adminChangePassword => 'تغيير كلمة المرور';

  @override
  String get adminNewPassword => 'كلمة المرور الجديدة';

  @override
  String get adminConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get adminSetPassword => 'تعيين كلمة المرور';

  @override
  String get adminResetPassword => 'إعادة تعيين كلمة المرور';

  @override
  String get adminPasswordReset => 'تمت إعادة تعيين كلمة المرور';

  @override
  String get adminPasswordUpdated => 'تم تحديث كلمة المرور';

  @override
  String get adminUserSettings => 'إعدادات المستخدم';

  @override
  String get adminLibraryAccess => 'الوصول إلى المكتبات';

  @override
  String get adminEnableAllDevices => 'تفعيل الوصول إلى جميع الأجهزة';

  @override
  String get adminEnableAllChannels => 'تفعيل الوصول إلى جميع القنوات';

  @override
  String get adminParentalControl => 'الرقابة الأبوية';

  @override
  String get adminMaxParentalRating => 'أعلى تصنيف عمري مسموح به';

  @override
  String get adminMaxParentalRatingHint =>
      'سيُخفى المحتوى ذو التصنيف الأعلى عن هذا المستخدم.';

  @override
  String get adminParentalRatingNone => 'بدون';

  @override
  String get adminBlockUnratedItems =>
      'حظر العناصر غير المصنّفة أو ذات التصنيف غير المعروف';

  @override
  String get adminUnratedBook => 'الكتب';

  @override
  String get adminUnratedChannelContent => 'القنوات';

  @override
  String get adminUnratedLiveTvChannel => 'البث التلفزيوني المباشر';

  @override
  String get adminUnratedMovie => 'أفلام';

  @override
  String get adminUnratedMusic => 'موسيقى';

  @override
  String get adminUnratedTrailer => 'العروض التشويقية';

  @override
  String get adminUnratedSeries => 'المسلسلات';

  @override
  String get adminAccessSchedules => 'جداول الوصول';

  @override
  String get adminAccessSchedulesHint =>
      'السماح بالوصول خلال الأوقات المجدولة أدناه فقط. يُسمح بالوصول طوال اليوم إذا لم يُعيَّن جدول.';

  @override
  String get adminAddSchedule => 'إضافة جدول';

  @override
  String get adminScheduleDay => 'اليوم';

  @override
  String get adminScheduleStart => 'بدء';

  @override
  String get adminScheduleEnd => 'النهاية';

  @override
  String get adminDayEveryday => 'كل يوم';

  @override
  String get adminDayWeekday => 'أيام العمل';

  @override
  String get adminDayWeekend => 'عطلة نهاية الأسبوع';

  @override
  String get adminDaySunday => 'الأحد';

  @override
  String get adminDayMonday => 'الاثنين';

  @override
  String get adminDayTuesday => 'الثلاثاء';

  @override
  String get adminDayWednesday => 'الأربعاء';

  @override
  String get adminDayThursday => 'الخميس';

  @override
  String get adminDayFriday => 'الجمعة';

  @override
  String get adminDaySaturday => 'السبت';

  @override
  String get adminAllowedTags => 'الوسوم المسموح بها';

  @override
  String get adminAllowedTagsHint =>
      'يُعرض المحتوى الذي يحمل هذه الوسوم فقط. اتركه فارغًا للسماح بالكل.';

  @override
  String get adminBlockedTags => 'الوسوم المحظورة';

  @override
  String get adminBlockedTagsHint =>
      'يُخفى المحتوى الذي يحمل هذه الوسوم عن هذا المستخدم.';

  @override
  String get adminAddTag => 'إضافة وسم';

  @override
  String get adminAuthProvider => 'مزوّد المصادقة';

  @override
  String get adminPasswordResetProvider => 'مزوّد إعادة تعيين كلمة المرور';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'الحد الأقصى لمحاولات تسجيل الدخول الفاشلة قبل قفل الحساب';

  @override
  String get adminLoginAttemptsHint =>
      'اضبطه على 0 للقيمة الافتراضية، أو على -1 لتعطيل قفل الحساب.';

  @override
  String get adminSyncPlayAccess => 'الوصول إلى SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'السماح بإنشاء المجموعات والانضمام إليها';

  @override
  String get adminSyncPlayJoin => 'السماح بالانضمام إلى المجموعات';

  @override
  String get adminSyncPlayNone => 'بلا وصول';

  @override
  String get adminContentDeletionFolders => 'السماح بحذف المحتوى من';

  @override
  String get adminResetPasswordWarning =>
      'سيزيل هذا الإجراء كلمة المرور. سيتمكن المستخدم من تسجيل الدخول دون كلمة مرور.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'أرجع الخادم رمز الحالة HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'هل أنت متأكد من حذف حساب $name؟';
  }

  @override
  String adminUserDeleted(String name) {
    return 'تم حذف المستخدم «$name»';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'فشل حذف المستخدم: $error';
  }

  @override
  String get adminCreateApiKey => 'إنشاء مفتاح API';

  @override
  String get adminAppName => 'اسم التطبيق';

  @override
  String get adminApiKeyCreated => 'تم إنشاء مفتاح API';

  @override
  String get adminApiKeyCreatedNoToken =>
      'تم إنشاء المفتاح بنجاح. لم يُرجع الخادم الرمز المميز. تحقق من مفاتيح API في الخادم.';

  @override
  String get adminKeyCopied => 'تم نسخ المفتاح إلى الحافظة';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'فشل إنشاء المفتاح: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'الرمز المميز للمفتاح غير موجود في استجابة الخادم';

  @override
  String get adminRevokeApiKey => 'إبطال مفتاح API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'هل تريد إبطال مفتاح $name؟';
  }

  @override
  String get adminApiKeyRevoked => 'تم إبطال مفتاح API';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'فشل إبطال المفتاح: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'فشل تحميل مفاتيح API';

  @override
  String get adminApiKeysTitle => 'مفاتيح API';

  @override
  String get adminCreateKey => 'إنشاء مفتاح';

  @override
  String get adminNoApiKeys => 'لا توجد مفاتيح API';

  @override
  String get adminUnknownApp => 'تطبيق غير معروف';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'الرمز المميز: $token\\nتم الإنشاء: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'إنشاء نسخة احتياطية';

  @override
  String get adminBackupDatabase => 'قاعدة البيانات';

  @override
  String get adminBackupDatabaseAlways => 'مُضمّنة دائمًا';

  @override
  String get adminBackupMetadata => 'البيانات الوصفية';

  @override
  String get adminBackupSubtitles => 'الترجمة';

  @override
  String get adminBackupTrickplay => 'صور معاينة الشريط الزمني';

  @override
  String get adminCreatingBackup => 'جارٍ إنشاء نسخة احتياطية...';

  @override
  String get adminBackupCreated => 'تم إنشاء النسخة الاحتياطية بنجاح';

  @override
  String adminBackupCreateFailed(String error) {
    return 'فشل إنشاء نسخة احتياطية: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'لم تتضمن استجابة الخادم مسار النسخة الاحتياطية';

  @override
  String adminBackupManifest(String name) {
    return 'ملف البيان: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'فشل تحميل ملف البيان: $error';
  }

  @override
  String get adminConfirmRestore => 'تأكيد الاستعادة';

  @override
  String get adminRestoringBackup => 'تجري استعادة النسخة الاحتياطية...';

  @override
  String adminRestoreFailed(String error) {
    return 'فشلت استعادة النسخة الاحتياطية: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'فشل تحميل النسخ الاحتياطية';

  @override
  String get adminCreateBackup => 'إنشاء نسخة احتياطية';

  @override
  String get adminNoBackups => 'لا توجد نسخ احتياطية';

  @override
  String get adminViewDetails => 'عرض التفاصيل';

  @override
  String get restore => 'استعادة';

  @override
  String get adminLogsLoadFailed => 'فشل تحميل سجلات الخادم';

  @override
  String get adminNoLogFiles => 'لا توجد ملفات سجل';

  @override
  String get adminLogCopied => 'تم نسخ السجل إلى الحافظة';

  @override
  String get adminSaveLogFile => 'حفظ ملف السجل';

  @override
  String adminSavedTo(String path) {
    return 'تم الحفظ في $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'فشل حفظ الملف: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'فشل تحميل $fileName';
  }

  @override
  String get adminSearchInLog => 'بحث في السجل';

  @override
  String get adminNoMatchingLines => 'لا توجد أسطر مطابقة';

  @override
  String adminTasksLoadFailed(String error) {
    return 'فشل تحميل المهام: $error';
  }

  @override
  String get adminNoScheduledTasks => 'لا توجد مهام مجدولة';

  @override
  String get adminNoTasksMatchFilter =>
      'لا توجد مهام تطابق معيار التصفية الحالي';

  @override
  String adminTaskStartFailed(String error) {
    return 'فشل بدء المهمة: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'فشل إيقاف المهمة: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'فشل تحميل المهمة: $error';
  }

  @override
  String get adminRunNow => 'تشغيل الآن';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'فشلت إزالة المحفّز: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'فشلت إضافة المحفّز: $error';
  }

  @override
  String get adminLastExecution => 'آخر تنفيذ';

  @override
  String get adminTriggers => 'المحفّزات';

  @override
  String get adminAddTrigger => 'إضافة محفّز';

  @override
  String get adminNoTriggers => 'لا توجد محفّزات مُعدّة';

  @override
  String get adminTriggerType => 'نوع المحفّز';

  @override
  String get adminNoLimit => 'لا يوجد حد';

  @override
  String adminHours(String hours) {
    return '$hours ساعة';
  }

  @override
  String get adminDayOfWeek => 'يوم الأسبوع';

  @override
  String get adminSearchPlugins => 'ابحث في المكوّنات الإضافية...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'فشل تغيير حالة المكوّن الإضافي: $error';
  }

  @override
  String get adminUninstallPlugin => 'إلغاء تثبيت المكوّن الإضافي';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'هل أنت متأكد من إلغاء تثبيت \"$name\"؟';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'فشل إلغاء تثبيت المكوّن الإضافي: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'فشل تثبيت الحزمة: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'فشل تثبيت التحديث: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'فشل تحميل المكوّنات الإضافية: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => 'لا توجد مكوّنات إضافية تطابق بحثك';

  @override
  String get adminNoPluginsInstalled => 'لا توجد مكوّنات إضافية مثبّتة';

  @override
  String adminInstallUpdate(String version) {
    return 'تثبيت التحديث (الإصدار $version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'فشل تحميل الكتالوج: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'لا توجد حزم تطابق بحثك';

  @override
  String get adminNoPackagesAvailable => 'لا توجد حزم متاحة';

  @override
  String get adminExperimentalIntegration => 'تكامل تجريبي';

  @override
  String get adminExperimentalWarning =>
      'لا يزال تكامل إعدادات المكوّنات الإضافية تجريبيًا. قد لا تُعرَض بعض صفحات الإعدادات بشكل صحيح.';

  @override
  String get continueAction => 'متابعة';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'ستتم إزالة \"$name\" بعد إعادة تشغيل الخادم';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'فشل إلغاء التثبيت: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'جارٍ تحديث \"$name\" إلى الإصدار $version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'فشل تحميل المكوّن الإضافي: $error';
  }

  @override
  String get adminPluginNotFound => 'المكوّن الإضافي غير موجود';

  @override
  String adminPluginVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String get adminEnablePlugin => 'تفعيل المكوّن الإضافي';

  @override
  String get adminPluginSettingsPage => 'صفحة إعدادات المكوّن الإضافي';

  @override
  String get adminRevisionHistory => 'سجل المراجعات';

  @override
  String get adminNoChangelog => 'سجل التغييرات غير متاح.';

  @override
  String get adminRemoveRepository => 'إزالة المستودع';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'هل أنت متأكد من إزالة \"$name\"؟';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'فشل حفظ المستودعات: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'فشل تحميل المستودعات: $error';
  }

  @override
  String get adminRepositoryNameHint => 'مثال: Jellyfin المستقر';

  @override
  String get adminRepositoryUrl => 'عنوان URL للمستودع';

  @override
  String get adminAddEntry => 'إضافة عنصر';

  @override
  String get adminInvalidUrl => 'عنوان URL غير صالح';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'تعذّر تحميل إعدادات المكوّن الإضافي: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'تعذّر فتح $uri';
  }

  @override
  String get adminOpenInBrowser => 'فتح في المتصفح';

  @override
  String get adminOpenExternally => 'فتح في تطبيق خارجي';

  @override
  String get adminGeneralSettings => 'الإعدادات العامة';

  @override
  String get adminServerName => 'اسم الخادم';

  @override
  String get adminPreferredMetadataCountry => 'البلد المفضّل للبيانات الوصفية';

  @override
  String get adminCachePath => 'مسار ذاكرة التخزين المؤقت';

  @override
  String get adminMetadataPath => 'مسار البيانات الوصفية';

  @override
  String get adminLibraryScanConcurrency => 'عدد عمليات فحص المكتبة المتزامنة';

  @override
  String get adminParallelImageEncodingLimit =>
      'الحد الأقصى لترميز الصور بالتوازي';

  @override
  String get adminSlowResponseThreshold =>
      'عتبة الاستجابة البطيئة (مللي ثانية)';

  @override
  String get adminBrandingLoadFailed => 'فشل تحميل إعدادات العلامة التجارية';

  @override
  String get adminLoginDisclaimer => 'إخلاء المسؤولية عند تسجيل الدخول';

  @override
  String get adminLoginDisclaimerHint =>
      'محتوى HTML يظهر أسفل نموذج تسجيل الدخول';

  @override
  String get adminCustomCss => 'CSS مخصص';

  @override
  String get adminCustomCssHint => 'CSS مخصص يُطبَّق على واجهة الويب';

  @override
  String get adminEnableSplashScreen => 'تفعيل شاشة البداية';

  @override
  String get adminStreamingLoadFailed => 'فشل تحميل إعدادات البث';

  @override
  String get adminStreamingDescription =>
      'اضبط الحدود العامة لمعدل البت عند البث عبر الاتصالات البعيدة.';

  @override
  String get adminRemoteBitrateLimitMbps => 'حد معدل البت للعميل البعيد (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'اتركه فارغًا أو أدخل 0 لجعله غير محدود';

  @override
  String get adminPlaybackLoadFailed => 'فشل تحميل إعدادات التشغيل';

  @override
  String get adminHardwareAcceleration => 'التسريع بالأجهزة';

  @override
  String get adminVaapiDevice => 'جهاز VA-API';

  @override
  String get adminEnableHardwareEncoding => 'تفعيل الترميز بالأجهزة';

  @override
  String get adminEnableHardwareDecoding => 'تفعيل فك الترميز بالأجهزة لـ:';

  @override
  String get adminEncodingThreads => 'خيوط الترميز';

  @override
  String get adminAutomatic => '0 = تلقائي';

  @override
  String get adminTranscodingTempPath => 'المسار المؤقت لتحويل الترميز';

  @override
  String get adminEnableFallbackFont => 'تفعيل الخط الاحتياطي';

  @override
  String get adminFallbackFontPath => 'مسار الخط الاحتياطي';

  @override
  String get adminAllowSegmentDeletion => 'السماح بحذف المقاطع';

  @override
  String get adminSegmentKeepSeconds => 'مدة الاحتفاظ بالمقاطع (بالثواني)';

  @override
  String get adminThrottleBuffering => 'تقييد معدل التخزين المؤقت';

  @override
  String get adminTrickplayLoadFailed =>
      'تعذّر تحميل إعدادات معاينة الشريط الزمني';

  @override
  String get adminEnableHardwareAcceleration => 'تفعيل تسريع الأجهزة';

  @override
  String get adminEnableKeyFrameExtraction =>
      'تفعيل استخراج الإطارات المفتاحية فقط';

  @override
  String get adminKeyFrameSubtitle => 'أسرع ولكن بدقة أقل';

  @override
  String get adminScanBehavior => 'سلوك الفحص';

  @override
  String get adminProcessPriority => 'أولوية العملية';

  @override
  String get adminImageSettings => 'إعدادات الصور';

  @override
  String get adminIntervalMs => 'الفاصل الزمني (مللي ثانية)';

  @override
  String get adminCaptureFrameSubtitle => 'وتيرة التقاط الإطارات';

  @override
  String get adminWidthResolutions => 'مستويات الدقة الأفقية';

  @override
  String get adminTileWidth => 'عرض لوحة المصغرات';

  @override
  String get adminTileHeight => 'ارتفاع لوحة المصغرات';

  @override
  String get adminQualitySubtitle => 'القيم الأقل = جودة أفضل وملفات أكبر';

  @override
  String get adminProcessThreads => 'خيوط المعالجة';

  @override
  String get adminResumeLoadFailed => 'تعذّر تحميل إعدادات الاستئناف';

  @override
  String get adminResumeDescription =>
      'اضبط شروط تحديد المحتوى كمُشغَّل جزئيًا أو بالكامل.';

  @override
  String get adminMinResumePercentage => 'الحد الأدنى لنسبة الاستئناف';

  @override
  String get adminMinResumeSubtitle =>
      'يجب تجاوز هذه النسبة أثناء التشغيل لحفظ التقدم';

  @override
  String get adminMaxResumePercentage => 'الحد الأقصى لنسبة الاستئناف';

  @override
  String get adminMaxResumeSubtitle =>
      'يُعدّ المحتوى مُشغَّلًا بالكامل بعد تجاوز هذه النسبة';

  @override
  String get adminMinResumeDuration =>
      'الحد الأدنى للمدة القابلة للاستئناف (بالثواني)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'العناصر الأقصر من هذه المدة غير قابلة للاستئناف';

  @override
  String get adminMinAudiobookResume =>
      'الحد الأدنى لنسبة استئناف الكتب الصوتية';

  @override
  String get adminMaxAudiobookResume =>
      'الحد الأقصى لنسبة استئناف الكتب الصوتية';

  @override
  String get adminNetworkingLoadFailed => 'تعذّر تحميل إعدادات الشبكة';

  @override
  String get adminNetworkingWarning =>
      'قد يتطلب تعديل إعدادات الشبكة إعادة تشغيل الخادم.';

  @override
  String get adminEnableRemoteAccess => 'تفعيل الوصول عن بُعد';

  @override
  String get ports => 'المنافذ';

  @override
  String get adminHttpPort => 'منفذ HTTP';

  @override
  String get adminHttpsPort => 'منفذ HTTPS';

  @override
  String get adminPublicHttpsPort => 'منفذ HTTPS العام';

  @override
  String get adminBaseUrl => 'عنوان URL الأساسي';

  @override
  String get adminBaseUrlHint => 'مثال: /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'تفعيل HTTPS';

  @override
  String get adminLocalNetwork => 'الشبكة المحلية';

  @override
  String get adminLocalNetworkAddresses => 'عناوين الشبكة المحلية';

  @override
  String get adminKnownProxies => 'الخوادم الوكيلة المعروفة';

  @override
  String get adminRemoteIpFilter => 'تصفية عناوين IP البعيدة';

  @override
  String get adminRemoteIpFilterEntries => 'تصفية عناوين IP البعيدة';

  @override
  String get adminCertificatePath => 'مسار الشهادة';

  @override
  String get whitelist => 'القائمة البيضاء';

  @override
  String get blacklist => 'القائمة السوداء';

  @override
  String get notSet => 'غير مضبوط';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'تعذّر تحميل البيانات الوصفية: $error';
  }

  @override
  String get adminRefreshMetadata => 'تحديث البيانات الوصفية';

  @override
  String get recursive => 'تضمين المجلدات الفرعية';

  @override
  String get adminReplaceAllMetadata => 'استبدال جميع البيانات الوصفية';

  @override
  String get adminMetadataRefreshRequested => 'تم طلب تحديث البيانات الوصفية';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'فشل تحديث البيانات الوصفية: $error';
  }

  @override
  String get adminNoRemoteMatches => 'لم يُعثر على نتائج مطابقة عن بُعد';

  @override
  String get adminRemoteResults => 'نتائج البحث عن بُعد';

  @override
  String get adminRemoteMetadataApplied => 'تم تطبيق البيانات الوصفية عن بُعد';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'فشل البحث عن بُعد: $error';
  }

  @override
  String get adminUpdateContentType => 'تحديث نوع المحتوى';

  @override
  String get adminContentType => 'نوع المحتوى';

  @override
  String get adminContentTypeUpdated => 'تم تحديث نوع المحتوى';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'تعذّر تحديث نوع المحتوى: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'تعذّر تحميل محرر البيانات الوصفية';

  @override
  String get adminNoPeopleEntries => 'لا توجد بيانات أشخاص';

  @override
  String get adminNoExternalIds => 'لا توجد معرّفات خارجية متاحة';

  @override
  String adminImageUpdated(String imageType) {
    return 'تم تحديث صورة $imageType';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'تعذّر تنزيل الصورة: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'صيغة الصورة غير مدعومة';

  @override
  String get adminImageReadFailed => 'تعذّرت قراءة الصورة المحددة';

  @override
  String adminImageUploaded(String imageType) {
    return 'تم رفع صورة $imageType';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'تعذّر رفع الصورة: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'حذف صورة $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'تم حذف صورة $imageType';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'تعذّر حذف الصورة: $error';
  }

  @override
  String get adminAllProviders => 'جميع المزوّدين';

  @override
  String get adminNoRemoteImages => 'لم يُعثر على صور عن بُعد';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'فشل اكتشاف الموالف: $error';
  }

  @override
  String get adminTunerTypeM3u => 'موالف M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'ملف أو عنوان URL';

  @override
  String get adminTunerIpAddress => 'عنوان IP للموالف';

  @override
  String get adminTunerFriendlyName => 'الاسم الظاهر';

  @override
  String get adminTunerUserAgent => 'وكيل المستخدم';

  @override
  String get adminTunerCount => 'حد الاتصالات المتزامنة';

  @override
  String get adminTunerCountHelp =>
      'الحد الأقصى لعدد عمليات البث التي يسمح بها الموالف في وقت واحد. اضبطه على 0 لإتاحة عدد غير محدود.';

  @override
  String get adminTunerFallbackBitrate => 'الحد الأقصى الاحتياطي لمعدل بت البث';

  @override
  String get adminTunerImportFavoritesOnly => 'استيراد القنوات المفضلة فقط';

  @override
  String get adminTunerAllowHwTranscoding => 'السماح بتحويل الترميز بالأجهزة';

  @override
  String get adminTunerAllowFmp4 => 'السماح بحاوية fMP4 لتحويل الترميز';

  @override
  String get adminTunerAllowStreamSharing => 'السماح بمشاركة البث';

  @override
  String get adminTunerEnableStreamLooping => 'تفعيل تكرار البث';

  @override
  String get adminTunerIgnoreDts => 'تجاهل DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'قراءة المُدخل بمعدل الإطارات الأصلي';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'ملف أو عنوان URL';

  @override
  String get adminXmltvMoviePrefix => 'بادئة الأفلام';

  @override
  String get adminXmltvMovieCategories => 'فئات الأفلام';

  @override
  String get adminXmltvCategoriesHelp => 'افصل بين الفئات المتعددة بخط عمودي.';

  @override
  String get adminXmltvKidsCategories => 'فئات الأطفال';

  @override
  String get adminXmltvNewsCategories => 'فئات الأخبار';

  @override
  String get adminXmltvSportsCategories => 'فئات الرياضة';

  @override
  String get adminSdUsername => 'اسم المستخدم';

  @override
  String get adminSdPassword => 'كلمة المرور';

  @override
  String get adminSdCountry => 'الدولة';

  @override
  String get adminSdCountrySelect => 'اختر دولة';

  @override
  String get adminSdPostalCode => 'الرمز البريدي';

  @override
  String get adminEnableAllTuners => 'تفعيل جميع الموالفات';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'فشلت إزالة الموالف: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'فشلت إزالة المزوّد: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'مسار تسجيل المسلسلات';

  @override
  String get adminMovieRecordingPath => 'مسار تسجيل الأفلام';

  @override
  String get adminGuideDaysAuto => 'تلقائي';

  @override
  String get adminRecordingPostProcessor => 'مسار تطبيق المعالجة اللاحقة';

  @override
  String get adminRecordingPostProcessorArgs => 'معاملات المعالج اللاحق';

  @override
  String get adminSaveRecordingNfo => 'حفظ بيانات NFO الوصفية للتسجيلات';

  @override
  String get adminSaveRecordingImages => 'حفظ صور التسجيلات';

  @override
  String get adminLiveTvSectionPaths => 'مسارات التسجيل';

  @override
  String get adminLiveTvSectionPostProcessing => 'المعالجة اللاحقة';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'فشل حفظ الإعدادات: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'فشل تحميل إدارة البث التلفزيوني المباشر';

  @override
  String get adminTunerDevices => 'أجهزة الموالف';

  @override
  String get adminNoTunerHosts => 'لم يتم إعداد أي مضيف موالف';

  @override
  String get adminGuideProviders => 'مزوّدو دليل القنوات';

  @override
  String get adminGuideRefreshStarted => 'بدأ تحديث بيانات دليل القنوات';

  @override
  String get adminGuideRefreshUnavailable =>
      'مهمة تحديث دليل القنوات غير متاحة على هذا الخادم.';

  @override
  String get adminNoListingProviders => 'لم يتم إعداد أي مزوّد لقوائم البرامج';

  @override
  String get adminSettingsSaved => 'تم حفظ الإعدادات';

  @override
  String get adminBackupsNotAvailable =>
      'النسخ الاحتياطية غير متاحة في هذا الإصدار من الخادم.';

  @override
  String get adminRestoreWarning1 =>
      'عند الاستعادة، ستحلّ بيانات النسخة الاحتياطية محلّ جميع بيانات الخادم الحالية.';

  @override
  String get adminRestoreWarning2 =>
      'ستُستبدل إعدادات الخادم الحالية وحسابات المستخدمين وبيانات المكتبة.';

  @override
  String get adminRestoreWarning3 => 'سيُعاد تشغيل الخادم بعد الاستعادة.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'هل تريد استعادة النسخة الاحتياطية $name الآن؟';
  }

  @override
  String get adminBackupsTitle => 'النسخ الاحتياطية';

  @override
  String get adminUnknownDate => 'تاريخ غير معروف';

  @override
  String get adminUnnamedBackup => 'نسخة احتياطية بلا اسم';

  @override
  String get adminApply => 'تطبيق';

  @override
  String get adminLogsTitle => 'سجلات الخادم';

  @override
  String get adminLogsNewestFirst => 'الأحدث أولًا';

  @override
  String get adminLogsOldestFirst => 'الأقدم أولًا';

  @override
  String get adminLogsJustNow => 'الآن';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'منذ $minutes د';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'منذ $hours س';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'منذ $days ي';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'فشل تحميل $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return 'التطابقات: $count';
  }

  @override
  String get adminLogViewerNoMatches => 'لا توجد أسطر مطابقة';

  @override
  String get adminMetadataEditorTitle => 'محرّر البيانات الوصفية';

  @override
  String get adminMetadataIdentify => 'التعرّف على المحتوى';

  @override
  String get adminMetadataType => 'النوع';

  @override
  String get adminMetadataDetails => 'التفاصيل';

  @override
  String get adminMetadataExternalIds => 'المعرّفات الخارجية';

  @override
  String get adminMetadataImages => 'الصور';

  @override
  String get adminMetadataFieldTitle => 'العنوان';

  @override
  String get adminMetadataFieldSortTitle => 'عنوان الفرز';

  @override
  String get adminMetadataFieldOriginalTitle => 'العنوان الأصلي';

  @override
  String get adminMetadataFieldPremiereDate => 'تاريخ العرض الأول (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'تاريخ الانتهاء (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'سنة الإنتاج';

  @override
  String get adminMetadataFieldOfficialRating => 'التصنيف العمري الرسمي';

  @override
  String get adminMetadataFieldCommunityRating => 'تقييم المجتمع';

  @override
  String get adminMetadataFieldCriticRating => 'تقييم النقاد';

  @override
  String get adminMetadataFieldCustomRating => 'التصنيف العمري المخصّص';

  @override
  String get adminMetadataFieldTagline => 'العبارة الترويجية';

  @override
  String get adminMetadataFieldOverview => 'نظرة عامة';

  @override
  String get adminMetadataFieldDisplayOrder => 'ترتيب العرض';

  @override
  String get adminMetadataDisplayOrderAired => 'ترتيب البث';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'تاريخ البث الأصلي';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'مطلق';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'رقمي';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'مسار القصة';

  @override
  String get adminMetadataDisplayOrderProduction => 'ترتيب الإنتاج';

  @override
  String get adminMetadataDisplayOrderTv => 'تلفزيون';

  @override
  String get adminMetadataDisplayOrderAlternate => 'الترتيب البديل';

  @override
  String get adminMetadataDisplayOrderRegional => 'الترتيب الإقليمي';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'ترتيب DVD البديل';

  @override
  String get adminMetadataDisplayOrderDateModified => 'تاريخ التعديل';

  @override
  String get adminMetadataDisplayOrderSortName => 'اسم الفرز';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'تاريخ الإصدار';

  @override
  String get adminMetadataSettings => 'إعدادات البيانات الوصفية';

  @override
  String get adminMetadataDownloadLanguage => 'لغة التنزيل المفضلة';

  @override
  String get adminMetadataCountryRegion => 'البلد/المنطقة';

  @override
  String get adminMetadataInheritHelp =>
      'اترك هذا الخيار مضبوطًا على «الافتراضي» لوراثة الإعداد من العنصر الأصل أو من القيمة الافتراضية للخادم.';

  @override
  String get adminMetadataField3DFormat => 'صيغة العرض ثلاثي الأبعاد';

  @override
  String get adminMetadataPersonKindActor => 'ممثل';

  @override
  String get adminMetadataPersonKindDirector => 'المخرج';

  @override
  String get adminMetadataPersonKindComposer => 'ملحّن';

  @override
  String get adminMetadataPersonKindWriter => 'الكاتب';

  @override
  String get adminMetadataPersonKindGuestStar => 'ضيف شرف';

  @override
  String get adminMetadataPersonKindProducer => 'منتج';

  @override
  String get adminMetadataPersonKindConductor => 'قائد أوركسترا';

  @override
  String get adminMetadataPersonKindLyricist => 'كاتب كلمات';

  @override
  String get adminMetadataPersonKindArranger => 'موزّع موسيقي';

  @override
  String get adminMetadataPersonKindEngineer => 'مهندس صوت';

  @override
  String get adminMetadataPersonKindMixer => 'مهندس مكساج';

  @override
  String get adminMetadataPersonKindRemixer => 'موزّع ريمكس';

  @override
  String get adminMetadataPersonKindCreator => 'مبتكر';

  @override
  String get adminMetadataPersonKindArtist => 'الفنان';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'فنان الألبوم';

  @override
  String get adminMetadataPersonKindAuthor => 'المؤلف';

  @override
  String get adminMetadataPersonKindIllustrator => 'رسّام توضيحي';

  @override
  String get adminMetadataPersonKindPenciller => 'رسّام تخطيطي';

  @override
  String get adminMetadataPersonKindInker => 'مُحبّر';

  @override
  String get adminMetadataPersonKindColorist => 'ملوّن';

  @override
  String get adminMetadataPersonKindLetterer => 'خطّاط';

  @override
  String get adminMetadataPersonKindCoverArtist => 'فنان الغلاف';

  @override
  String get adminMetadataPersonKindEditor => 'محرّر';

  @override
  String get adminMetadataPersonKindTranslator => 'مترجم';

  @override
  String get adminMetadataPersonKindNarrator => 'راوٍ';

  @override
  String get adminMetadataAirDays => 'أيام البث';

  @override
  String get adminMetadataLockItem =>
      'قفل هذا العنصر لمنع أي تغييرات مستقبلية في البيانات الوصفية';

  @override
  String get adminMetadataEnabledFields => 'الحقول المفعّلة';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'ألغِ تحديد أي حقل لقفله ومنع تغيير بياناته.';

  @override
  String get adminMetadataLockFieldName => 'الاسم';

  @override
  String get adminMetadataLockFieldOverview => 'نظرة عامة';

  @override
  String get adminMetadataLockFieldGenres => 'التصنيفات';

  @override
  String get adminMetadataLockFieldOfficialRating => 'التصنيف العمري';

  @override
  String get adminMetadataLockFieldCast => 'الأشخاص';

  @override
  String get adminMetadataLockFieldProductionLocations => 'مواقع الإنتاج';

  @override
  String get adminMetadataLockFieldBirthLocation => 'مكان الميلاد';

  @override
  String get adminMetadataLockFieldRuntime => 'المدة';

  @override
  String get adminMetadataLockFieldStudios => 'الاستوديوهات';

  @override
  String get adminMetadataLockFieldTags => 'الوسوم';

  @override
  String get adminMetadataGenres => 'التصنيفات';

  @override
  String get adminMetadataTags => 'الوسوم';

  @override
  String get adminMetadataStudios => 'الاستوديوهات';

  @override
  String get adminMetadataPeople => 'الأشخاص';

  @override
  String get adminMetadataAddGenre => 'إضافة تصنيف';

  @override
  String get adminMetadataAddTag => 'إضافة وسم';

  @override
  String get adminMetadataAddStudio => 'إضافة استوديو';

  @override
  String get adminMetadataAddPerson => 'إضافة شخص';

  @override
  String get adminMetadataEditPerson => 'تعديل الشخص';

  @override
  String get adminMetadataRole => 'الدور';

  @override
  String get adminMetadataImagePrimary => 'أساسي';

  @override
  String get adminMetadataImageBackdrop => 'صورة الخلفية';

  @override
  String get adminMetadataImageLogo => 'الشعار';

  @override
  String get adminMetadataImageBanner => 'بانر';

  @override
  String get adminMetadataImageThumb => 'الصورة المصغرة';

  @override
  String get adminMetadataProvider => 'المزوّد';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'تم تحديث صورة $imageType';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'تم رفع صورة $imageType';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'تم حذف صورة $imageType';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'فشل تنزيل الصورة: $error';
  }

  @override
  String get adminMetadataImageReadFailed => 'تعذّرت قراءة الصورة المحددة';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'فشل رفع الصورة: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'حذف صورة $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'ستُزال الصورة الحالية من العنصر.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'فشل حذف الصورة: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'اختيار صورة $imageType';
  }

  @override
  String get adminMetadataUpload => 'رفع';

  @override
  String get adminMetadataUpdate => 'تحديث';

  @override
  String get adminMetadataRemoteImage => 'صورة خارجية';

  @override
  String get adminPluginsInstalled => 'تم التثبيت';

  @override
  String get adminPluginsCatalog => 'الكتالوج';

  @override
  String get adminPluginsActive => 'نشط';

  @override
  String get adminPluginsRestart => 'التشغيل من البداية';

  @override
  String get adminPluginsRestartRequired => 'يتطلب إعادة التشغيل';

  @override
  String get adminPluginsNoSearchResults => 'لا توجد مكوّنات إضافية تطابق بحثك';

  @override
  String get adminPluginsNoneInstalled => 'لا توجد مكوّنات إضافية مثبّتة';

  @override
  String get adminPluginsNoneActive => 'لا توجد مكوّنات إضافية نشطة';

  @override
  String get adminPluginsNoneRequireRestart =>
      'لا توجد مكوّنات إضافية تتطلب إعادة تشغيل الخادم';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'يتوفر تحديث: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'يتوفر تحديث';

  @override
  String get adminPluginsPendingRemoval => 'بانتظار الإزالة بعد إعادة التشغيل';

  @override
  String get adminPluginsChangesPending => 'تغييرات بانتظار إعادة التشغيل';

  @override
  String get adminPluginsEnable => 'تفعيل';

  @override
  String get adminPluginsDisable => 'تعطيل';

  @override
  String get adminPluginsInstallUpdate => 'تثبيت التحديث';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'تثبيت التحديث (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults => 'لا توجد حزم تطابق بحثك';

  @override
  String get adminPluginsCatalogEmpty => 'لا توجد حزم متاحة';

  @override
  String adminPluginsInstalling(String name) {
    return 'جارٍ تثبيت \"$name\"...';
  }

  @override
  String get adminPluginDetailExperimental => 'تكامل تجريبي';

  @override
  String get adminPluginDetailExperimentalContent =>
      'لا يزال تكامل إعدادات المكوّن الإضافي تجريبيًا. وقد لا تُعرض بعض الحقول أو التخطيطات بشكل صحيح بعد.';

  @override
  String get adminPluginDetailToggle404 =>
      'فشل تغيير حالة المكوّن الإضافي. تعذّر على الخادم العثور على هذا الإصدار منه. جرّب تحديث المكوّنات الإضافية ثم حاول مرة أخرى.';

  @override
  String get adminPluginDetailToggleDioError =>
      'فشل تغيير حالة المكوّن الإضافي. يُرجى مراجعة سجلات الخادم للاطلاع على التفاصيل.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'إعدادات $name';
  }

  @override
  String get adminPluginDetailDetails => 'التفاصيل';

  @override
  String get adminPluginDetailDeveloper => 'المطوّر';

  @override
  String get adminPluginDetailRepository => 'المستودع';

  @override
  String get adminPluginDetailBundled => 'مُضمَّن';

  @override
  String get adminPluginDetailEnablePlugin => 'تفعيل المكوّن الإضافي';

  @override
  String get adminPluginDetailRestartRequired =>
      'يجب إعادة تشغيل الخادم حتى تسري التغييرات.';

  @override
  String get adminPluginDetailRemovalPending =>
      'سيُزال هذا المكوّن الإضافي بعد إعادة تشغيل الخادم.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'تعرّض هذا المكوّن الإضافي لعطل وقد لا يعمل بشكل صحيح.';

  @override
  String get adminPluginDetailNotSupported =>
      'هذا المكوّن الإضافي غير مدعوم في إصدار الخادم الحالي.';

  @override
  String get adminPluginDetailSuperseded =>
      'حلّ إصدار أحدث محلّ هذا المكوّن الإضافي.';

  @override
  String adminReposLoadFailed(String error) {
    return 'فشل تحميل المستودعات: $error';
  }

  @override
  String get adminReposRemoveTitle => 'إزالة المستودع';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'هل تريد بالتأكيد إزالة \"$name\"؟';
  }

  @override
  String get adminReposRemove => 'إزالة';

  @override
  String adminReposSaveFailed(String error) {
    return 'فشل حفظ المستودعات: $error';
  }

  @override
  String get adminReposEmpty => 'لا توجد مستودعات مُعدَّة';

  @override
  String get adminReposEmptySubtitle =>
      'أضف مستودعًا لتصفّح المكوّنات الإضافية المتاحة';

  @override
  String get adminReposUnnamed => '(بدون اسم)';

  @override
  String get adminReposEditTitle => 'تعديل المستودع';

  @override
  String get adminReposAddTitle => 'إضافة مستودع';

  @override
  String get adminReposUrl => 'عنوان URL للمستودع';

  @override
  String get adminReposNameHint => 'مثل Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'عنوان URL غير صالح';

  @override
  String get adminGeneralSettingsTitle => 'الإعدادات العامة';

  @override
  String get adminGeneralMetadataLanguage => 'اللغة المفضلة للبيانات الوصفية';

  @override
  String get adminGeneralMetadataLanguageHint => 'مثل en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'البلد المفضل للبيانات الوصفية';

  @override
  String get adminGeneralMetadataCountryHint => 'مثل US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'عدد عمليات فحص المكتبة المتزامنة';

  @override
  String get adminGeneralImageEncodingLimit => 'حد الترميز المتوازي للصور';

  @override
  String get adminUnknownError => 'خطأ غير معروف';

  @override
  String get adminBrowse => 'تصفح';

  @override
  String get adminCloseBrowser => 'إغلاق المتصفح';

  @override
  String get adminNetworkingTitle => 'الشبكات';

  @override
  String get adminNetworkingRestartWarning =>
      'قد تتطلب التغييرات في إعدادات الشبكة إعادة تشغيل الخادم.';

  @override
  String get adminNetworkingEnableHttps => 'تفعيل HTTPS';

  @override
  String get adminNetworkingAddressHint => 'مثل 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'الخوادم الوكيلة المعروفة';

  @override
  String get adminNetworkingProxyHint => 'مثل 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'القائمة البيضاء';

  @override
  String get adminNetworkingBlacklist => 'القائمة السوداء';

  @override
  String get adminNetworkingAddEntry => 'إضافة عنصر';

  @override
  String get adminBrandingTitle => 'العلامة التجارية';

  @override
  String get adminBrandingLoginDisclaimer => 'إخلاء المسؤولية عند تسجيل الدخول';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'محتوى HTML يُعرض أسفل نموذج تسجيل الدخول';

  @override
  String get adminBrandingCustomCss => 'CSS مخصص';

  @override
  String get adminBrandingCustomCssHint => 'CSS مخصص يُطبّق على واجهة الويب';

  @override
  String get adminBrandingEnableSplash => 'تفعيل شاشة البداية';

  @override
  String get adminBrandingSplashUpload => 'رفع صورة';

  @override
  String get adminBrandingSplashUploaded => 'تم تحديث شاشة البداية';

  @override
  String get adminBrandingSplashUploadFailed => 'فشل رفع شاشة البداية';

  @override
  String get adminBrandingSplashDeleted => 'تمت إزالة شاشة البداية';

  @override
  String get adminBrandingNoSplash => 'لا توجد شاشة بداية مخصصة';

  @override
  String get adminPlaybackHwAccel => 'التسريع بالأجهزة';

  @override
  String get adminPlaybackHwAccelLabel => 'التسريع بالأجهزة';

  @override
  String get adminPlaybackEnableHwEncoding => 'تفعيل الترميز بالأجهزة';

  @override
  String get adminPlaybackQsvDevice => 'جهاز QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'تفعيل مفكك ترميز NVDEC المحسّن';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'تفضيل مفكك ترميز الأجهزة الأصلي في النظام';

  @override
  String get adminPlaybackColorDepth10Hevc => 'فك ترميز HEVC بعمق 10 بت';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'فك ترميز VP9 بعمق 10 بت';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'فك ترميز HEVC RExt بعمق 8/10 بت';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'فك ترميز HEVC RExt بعمق 12 بت';

  @override
  String get adminPlaybackHwEncodingSection => 'الترميز بالأجهزة';

  @override
  String get adminPlaybackAllowHevcEncoding => 'السماح بترميز HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'السماح بترميز AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'تفعيل مُرمِّز H.264 منخفض الطاقة من Intel';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'تفعيل مُرمِّز HEVC منخفض الطاقة من Intel';

  @override
  String get adminPlaybackToneMapping => 'تخطيط الدرجات اللونية';

  @override
  String get adminPlaybackEnableTonemapping => 'تفعيل تخطيط الدرجات اللونية';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'تفعيل تخطيط الدرجات اللونية عبر VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'تفعيل تخطيط الدرجات اللونية عبر VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'خوارزمية تخطيط الدرجات اللونية';

  @override
  String get adminPlaybackTonemappingMode => 'وضع تخطيط الدرجات اللونية';

  @override
  String get adminPlaybackTonemappingRange => 'نطاق تخطيط الدرجات اللونية';

  @override
  String get adminPlaybackTonemappingDesat =>
      'إزالة التشبّع في تخطيط الدرجات اللونية';

  @override
  String get adminPlaybackTonemappingPeak => 'ذروة تخطيط الدرجات اللونية';

  @override
  String get adminPlaybackTonemappingParam => 'مُعامل تخطيط الدرجات اللونية';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'سطوع تخطيط الدرجات اللونية عبر VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'تباين تخطيط الدرجات اللونية عبر VPP';

  @override
  String get adminPlaybackEncoderPreset => 'الإعداد المسبق للمُرمِّز';

  @override
  String get adminPlaybackH264Crf => 'قيمة CRF لترميز H.264';

  @override
  String get adminPlaybackH265Crf => 'قيمة CRF لترميز H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'طريقة إزالة التشابك';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'مضاعفة معدل الإطارات عند إزالة التشابك';

  @override
  String get adminPlaybackAudioSection => 'الصوت';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'تفعيل ترميز الصوت بمعدل بت متغير (VBR)';

  @override
  String get adminPlaybackDownmixBoost => 'تعزيز الصوت عند خفض المزج';

  @override
  String get adminPlaybackDownmixAlgorithm => 'خوارزمية خفض المزج إلى ستيريو';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'الحد الأقصى لحجم قائمة انتظار الدمج';

  @override
  String get adminPlaybackAutoOption => 'تلقائي';

  @override
  String get adminPlaybackEncoding => 'الترميز';

  @override
  String get adminPlaybackEncodingThreads => 'خيوط الترميز';

  @override
  String get adminPlaybackFallbackFont => 'تفعيل الخط الاحتياطي';

  @override
  String get adminPlaybackFallbackFontPath => 'مسار الخط الاحتياطي';

  @override
  String get adminPlaybackStreaming => 'البث';

  @override
  String get adminResumeVideo => 'فيديو';

  @override
  String get adminResumeAudiobooks => 'الكتب الصوتية';

  @override
  String get adminStreamingBitrateLimit => 'حد معدل البت للعميل البعيد (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'اتركه فارغًا أو أدخل 0 لجعله غير محدود';

  @override
  String get adminTrickplayHwAccel => 'تفعيل تسريع الأجهزة';

  @override
  String get adminTrickplayHwEncoding => 'تفعيل الترميز بالأجهزة';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'تفعيل استخراج الإطارات الرئيسية فقط';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'أسرع ولكن بدقة أقل';

  @override
  String get adminTrickplayNonBlocking => 'غير حاجب';

  @override
  String get adminTrickplayBlocking => 'حاجب';

  @override
  String get adminTrickplayPriorityHigh => 'عالية';

  @override
  String get adminTrickplayPriorityAboveNormal => 'فوق العادية';

  @override
  String get adminTrickplayPriorityNormal => 'عادي';

  @override
  String get adminTrickplayPriorityBelowNormal => 'دون العادية';

  @override
  String get adminTrickplayPriorityIdle => 'خامل';

  @override
  String get adminTrickplayImageSettings => 'إعدادات الصور';

  @override
  String get adminTrickplayInterval => 'الفاصل الزمني (مللي ثانية)';

  @override
  String get adminTrickplayIntervalSubtitle => 'وتيرة التقاط الإطارات';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'قيم العرض بالبكسل مفصولة بفواصل (مثل 320)';

  @override
  String get adminTrickplayQuality => 'الجودة';

  @override
  String get adminTrickplayQScale => 'مقياس الجودة';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'القيم الأقل = جودة أفضل وملفات أكبر';

  @override
  String get adminTrickplayJpegQuality => 'جودة JPEG';

  @override
  String get adminTrickplayProcessing => 'قيد المعالجة';

  @override
  String get adminTasksEmpty => 'لا توجد مهام مجدولة';

  @override
  String get adminTasksNoFilterMatch =>
      'لا توجد مهام تطابق عامل التصفية الحالي';

  @override
  String get adminTaskCancelling => 'جارٍ الإلغاء...';

  @override
  String get adminTaskRunning => 'جارٍ التشغيل...';

  @override
  String get adminTaskNeverRun => 'لم يسبق تشغيلها';

  @override
  String get adminTaskStop => 'إيقاف';

  @override
  String get adminRunningTasks => 'المهام قيد التشغيل';

  @override
  String get adminTaskRun => 'تشغيل';

  @override
  String get adminTaskDetailLastExecution => 'آخر تنفيذ';

  @override
  String get adminTaskDetailStarted => 'البدء';

  @override
  String get adminTaskDetailEnded => 'انتهى';

  @override
  String get adminTaskDetailDuration => 'المدة';

  @override
  String get adminTaskDetailErrorLabel => 'خطأ:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'يوميًا الساعة $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'كل $day الساعة $time';
  }

  @override
  String get adminTaskTriggerStartup => 'عند بدء تشغيل التطبيق';

  @override
  String get adminTaskTriggerTypeDaily => 'يوميًا';

  @override
  String get adminTaskTriggerTypeWeekly => 'أسبوعي';

  @override
  String get adminTaskTriggerTypeInterval => 'وفق فاصل زمني';

  @override
  String get adminTaskTriggerIntervalLabel => 'الفاصل الزمني';

  @override
  String get adminTaskTriggerEveryHour => 'كل ساعة';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ساعة',
      many: '$count ساعة',
      few: '$count ساعات',
      two: 'ساعتان',
      one: 'ساعة واحدة',
      zero: '$count ساعة',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'الوقت';

  @override
  String get adminActivityJustNow => 'الآن';

  @override
  String get adminActivityLastHour => 'آخر ساعة';

  @override
  String get adminActivityToday => 'اليوم';

  @override
  String get adminActivityYesterday => 'أمس';

  @override
  String get adminActivityOlder => 'أقدم';

  @override
  String adminActivityDaysAgo(int days) {
    return 'منذ $days ي';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'منذ $hours س';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'منذ $minutes د';
  }

  @override
  String get adminActivityNow => 'الآن';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes د';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours س';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days ي';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'اضبط إعدادات إنشاء صور معاينة الشريط الزمني لعرض الصور المصغرة عند التقديم والترجيع.';

  @override
  String get adminNetworkingPublicHttpsPort => 'منفذ HTTPS العام';

  @override
  String get adminNetworkingBaseUrl => 'عنوان URL الأساسي';

  @override
  String get adminNetworkingBaseUrlHint => 'مثل /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'منفذ HTTP العام';

  @override
  String get adminNetworkingRequireHttps => 'اشتراط HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'إعادة توجيه جميع الطلبات البعيدة إلى HTTPS. لا يسري ذلك إذا لم تتوفر شهادة صالحة على الخادم.';

  @override
  String get adminNetworkingCertPassword => 'كلمة مرور الشهادة';

  @override
  String get adminNetworkingEnableIpv4 => 'تفعيل IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'تفعيل IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'شبكات LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'تصفية عناوين IP البعيدة';

  @override
  String get adminPlaybackVaapiDevice => 'جهاز VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = تلقائي';

  @override
  String get adminPlaybackTranscodeTempPath => 'المسار المؤقت لتحويل الترميز';

  @override
  String get adminPlaybackSegmentDeletion => 'السماح بحذف المقاطع';

  @override
  String get adminPlaybackSegmentKeep => 'مدة الاحتفاظ بالمقطع (بالثواني)';

  @override
  String get adminPlaybackThrottleBuffering => 'تقييد التخزين المؤقت';

  @override
  String get adminPlaybackThrottleDelay => 'مهلة التقييد (بالثواني)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'السماح باستخراج الترجمة أثناء التشغيل';

  @override
  String get adminResumeMinPct => 'الحد الأدنى لنسبة الاستئناف';

  @override
  String get adminResumeMinPctSubtitle =>
      'يجب تشغيل المحتوى لأكثر من هذه النسبة لحفظ التقدم';

  @override
  String get adminResumeMaxPct => 'الحد الأقصى لنسبة الاستئناف';

  @override
  String get adminResumeMaxPctSubtitle =>
      'يُعدّ المحتوى مُشغَّلًا بالكامل بعد تجاوز هذه النسبة';

  @override
  String get adminResumeMinDuration => 'الحد الأدنى لمدة الاستئناف (بالثواني)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'العناصر الأقصر من هذه المدة غير قابلة للاستئناف';

  @override
  String get adminTrickplayScanBehavior => 'سلوك الفحص';

  @override
  String get adminTrickplayProcessPriority => 'أولوية العملية';

  @override
  String get adminTrickplayTileWidth => 'عرض الخلية';

  @override
  String get adminTrickplayTileHeight => 'ارتفاع الخلية';

  @override
  String get adminTrickplayProcessThreads => 'خيوط المعالجة';

  @override
  String get adminTrickplayWidthResolutions => 'درجات الدقة الأفقية';

  @override
  String get adminMetadataDefault => 'الافتراضي';

  @override
  String get adminMetadataContentTypeUpdated => 'تم تحديث نوع المحتوى';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'فشل تحديث نوع المحتوى: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'عتبة الاستجابة البطيئة (بالمللي ثانية)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'تفعيل تحذيرات الاستجابة البطيئة';

  @override
  String get adminGeneralQuickConnect => 'تفعيل الاتصال السريع';

  @override
  String get adminGeneralSectionServer => 'الخادم';

  @override
  String get adminGeneralSectionMetadata => 'البيانات الوصفية';

  @override
  String get adminGeneralSectionPaths => 'المسارات';

  @override
  String get adminGeneralSectionPerformance => 'الأداء';

  @override
  String get adminGeneralCachePath => 'مسار ذاكرة التخزين المؤقت';

  @override
  String get adminGeneralMetadataPath => 'مسار البيانات الوصفية';

  @override
  String get adminGeneralServerName => 'اسم الخادم';

  @override
  String get adminGeneralDisplayLanguage => 'لغة العرض المفضّلة';

  @override
  String get adminSettingsLoadFailed => 'فشل تحميل الإعدادات';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'فشل تحديث التعيينات: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'الحد الزمني: $duration';
  }

  @override
  String get folders => 'المجلدات';

  @override
  String get libraries => 'المكتبات';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay معطّل';

  @override
  String get syncPlayDisabledMessage =>
      'فعّل SyncPlay في الإعدادات لاستخدام التشغيل المتزامن.';

  @override
  String get syncPlayServerUnsupportedTitle => 'الخادم غير مدعوم';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'يتطلب SyncPlay خادم Jellyfin. الخادم الحالي لا يدعمه.';

  @override
  String get syncPlayGroupFallbackName => 'مجموعة SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'مجموعة SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مشارك',
      many: '$count مشاركًا',
      few: '$count مشاركين',
      two: 'مشاركان',
      one: 'مشارك واحد',
      zero: 'لا يوجد مشاركون',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'تجاهل الانتظار';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'لا تؤخّر المجموعة أثناء التحميل المؤقت على هذا الجهاز';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'متابعة التشغيل محليًا دون انتظار الأعضاء الأبطأ';

  @override
  String get syncPlayRepeat => 'تكرار';

  @override
  String get syncPlayRepeatSubtitle =>
      'تكرار عنصر واحد أو قائمة الانتظار كاملة';

  @override
  String get syncPlayRepeatOne => 'واحد';

  @override
  String get syncPlayShuffleSubtitle =>
      'تشغيل قائمة الانتظار بالترتيب أو عشوائيًا';

  @override
  String get syncPlayShuffleModeShuffled => 'عشوائي';

  @override
  String get syncPlayShuffleModeSorted => 'مرتّب';

  @override
  String get syncPlayParticipantYou => 'أنت';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'لا يوجد شيء في قائمة الانتظار بعد';

  @override
  String get syncPlayOthersCanJoinHint =>
      'يمكن للآخرين الانضمام من شاشة SyncPlay لديهم ما دامت هذه المجموعة قائمة.';

  @override
  String get syncPlaySyncCurrentQueue => 'مزامنة قائمة انتظار التشغيل الحالية';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'استبدال قائمة انتظار المجموعة بما يُشغَّل محليًا';

  @override
  String get syncPlayLeaveGroup => 'مغادرة المجموعة';

  @override
  String get syncPlayGroupQueue => 'قائمة انتظار المجموعة';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'العنصر $index';
  }

  @override
  String get syncPlayPlayNow => 'تشغيل الآن';

  @override
  String get syncPlayCreateNewGroup => 'إنشاء مجموعة جديدة';

  @override
  String get syncPlayCreateGroupSubtitle => 'شاهد مع كل من ينضم';

  @override
  String get syncPlayGroupName => 'اسم المجموعة';

  @override
  String get syncPlayDefaultGroupName => 'مجموعتي في SyncPlay';

  @override
  String get syncPlayCreateGroup => 'إنشاء مجموعة';

  @override
  String get syncPlayAvailableGroups => 'المجموعات المتاحة';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'المجموعات المتاحة · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'لا توجد مجموعات متاحة';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'ستظهر هنا المجموعات التي ينشئها الآخرون على هذا الخادم.';

  @override
  String get syncPlayJoinGroupQuestion => 'الانضمام إلى مجموعة SyncPlay؟';

  @override
  String get syncPlayJoinGroupWarning =>
      'قد يؤدي الانضمام إلى مجموعة SyncPlay إلى استبدال قائمة انتظار التشغيل الحالية. هل تريد المتابعة؟';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'عند الانضمام إلى مجموعة، قد تُستبدل قائمة انتظار التشغيل الحالية.';

  @override
  String get syncPlayJoin => 'انضمام';

  @override
  String get syncPlayStateIdle => 'خامل';

  @override
  String get syncPlayStateWaiting => 'في الانتظار';

  @override
  String get syncPlayStatePaused => 'متوقف مؤقتًا';

  @override
  String get syncPlayStatePlaying => 'قيد التشغيل';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return 'انضم $userName إلى مجموعة SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return 'غادر $userName مجموعة SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'تم رفض الوصول إلى SyncPlay';

  @override
  String get syncPlayAccessDeniedMessage =>
      'ليس لديك صلاحية الوصول إلى عنصر واحد أو أكثر في مجموعة SyncPlay هذه. اطلب من مالك المجموعة التحقق من أذونات المكتبة أو اختيار قائمة انتظار أخرى.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'تتم مزامنة التشغيل مع $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'البحث الصوتي غير متاح.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'فشل التشغيل المباشر لـ Dolby Vision';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'فشل بدء التشغيل المباشر لبث Dolby Vision هذا. هل تريد إعادة المحاولة باستخدام تحويل الترميز على الخادم؟';

  @override
  String get retryWithTranscode => 'إعادة المحاولة بتحويل الترميز';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision غير مدعوم';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'لا يمكن لهذا الجهاز فك ترميز محتوى Dolby Vision مباشرة. استخدم صيغة HDR10 البديلة أو اطلب تحويل الترميز على الخادم.';

  @override
  String get rememberMyChoice => 'تذكّر خياري';

  @override
  String get playHdr10Fallback => 'التشغيل بصيغة HDR10 البديلة';

  @override
  String get requestTranscode => 'طلب تحويل الترميز';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اكتُشف # صف',
      many: 'اكتُشف # صفًّا',
      few: 'اكتُشفت # صفوف',
      two: 'اكتُشف صفّان',
      one: 'اكتُشف صف واحد',
      zero: 'لم يُكتشف أي صف',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get noItems => 'لا توجد عناصر';

  @override
  String get switchUser => 'تبديل المستخدم';

  @override
  String get remoteControl => 'التحكم عن بُعد';

  @override
  String get mediaBarLoading => 'جارٍ تحميل شريط الوسائط...';

  @override
  String get mediaBarError => 'فشل تحميل شريط الوسائط';

  @override
  String get offlineServerUnavailable =>
      'متصل بالإنترنت، لكن الخادم الحالي غير متاح.';

  @override
  String get offlineNoInternet =>
      'أنت غير متصل بالإنترنت. لا يُتاح سوى المحتوى المُنزَّل.';

  @override
  String get offlineFileNotAvailable => 'الملف غير متاح';

  @override
  String get offlineSwitchServer => 'تبديل الخادم';

  @override
  String get offlineSavedMedia => 'التنزيلات';

  @override
  String get offlineBannerTitle => 'أنت غير متصل بالإنترنت';

  @override
  String get offlineBannerSubtitle => 'عرض تنزيلاتك';

  @override
  String get serverUnreachableBannerTitle => 'تعذّر الوصول إلى الخادم';

  @override
  String get serverUnreachableBannerSubtitle =>
      'التشغيل من التنزيلات حتى عودة الخادم';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'التشغيل عن بُعد';

  @override
  String castControlFailed(String error) {
    return 'فشل التحكم في البث: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'عناصر تحكم $kind';
  }

  @override
  String get castDeviceVolume => 'مستوى صوت الجهاز';

  @override
  String get castVolumeUnavailable => 'غير متاح';

  @override
  String castStopKind(String kind) {
    return 'إيقاف $kind';
  }

  @override
  String get audioLabel => 'الصوت';

  @override
  String get subtitlesLabel => 'الترجمة';

  @override
  String get pinConfirmTitle => 'تأكيد رمز PIN';

  @override
  String get pinSetTitle => 'تعيين رمز PIN';

  @override
  String get pinEnterTitle => 'أدخل رمز PIN';

  @override
  String get pinReenterToConfirm => 'أعد إدخال رمز PIN للتأكيد';

  @override
  String pinEnterNDigit(int length) {
    return 'أدخل رمز PIN مكوّنًا من $length أرقام';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'أدخل رمز PIN المكوّن من $length أرقام';
  }

  @override
  String get kidsMode => 'وضع الأطفال';

  @override
  String get kidsModeSubtitle => 'تبسيط التطبيق وقفل الخروج منه برمز PIN';

  @override
  String get kidsModeExit => 'الخروج من وضع الأطفال';

  @override
  String get kidsModeExitSubtitle => 'أدخل رمز PIN لاستعادة التطبيق كاملًا';

  @override
  String get kidsModeNoPin =>
      'لا يوجد رمز PIN لوضع الأطفال على هذا الجهاز، لذلك سيبقى وضع الأطفال مفعّلًا. يؤدي مسح بيانات التطبيق إلى إيقافه.';

  @override
  String get kidsShowsTitle => 'مسلسلاتي';

  @override
  String get kidsShowsSayIt => 'قل الاسم';

  @override
  String get kidsShowsSpellIt => 'تهجَّ الاسم';

  @override
  String get kidsShowsEmpty => 'لا توجد مسلسلات هنا بعد';

  @override
  String get kidsSpellPickLetter => 'اختر حرفًا';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'لا يوجد شيء باسم «$letters»';
  }

  @override
  String get kidsSpellTryAnother => 'جرّب حرفًا آخر، أو اختر أحد هذه الخيارات';

  @override
  String get kidsMoviesTitle => 'أفلامي';

  @override
  String get kidsMoviesEmpty => 'لا توجد أفلام هنا بعد';

  @override
  String get kidsGamesTitle => 'ألعابي';

  @override
  String get kidsGamesEmpty => 'لا توجد ألعاب هنا بعد';

  @override
  String kidsHomeGreeting(String name) {
    return 'مرحبًا، $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'اطلب الإذن من $names';
  }

  @override
  String get kidsModeAskSubtitle => 'يرسل إليهم رسالة لإيقاف وضع الأطفال';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first أو $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'بانتظار رد $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return 'رد من $title: نعم';
  }

  @override
  String kidsModeAskNo(String title) {
    return 'رد من $title: ليس الآن';
  }

  @override
  String get kidsModeAskEnded =>
      'لم يُجِب أحد. يمكنك طلب الإذن مرة أخرى لاحقًا.';

  @override
  String get kidsModeAskFailed => 'لم تصل الرسالة. حاول مرة أخرى.';

  @override
  String kidsAskTitle(String name) {
    return 'يريد $name الخروج من وضع الأطفال';
  }

  @override
  String kidsAskBody(String name) {
    return 'تؤدي الموافقة إلى إيقاف وضع الأطفال على الجهاز الذي يستخدمه $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'جارٍ إيقاف وضع الأطفال لدى $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'يبقى وضع الأطفال مفعّلًا لدى $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return 'تم الرد مسبقًا من $title';
  }

  @override
  String get kidsAskGone => 'انتهى هذا الطلب';

  @override
  String get kidsAskInKidsMode =>
      'هذا الجهاز في وضع الأطفال، لذا يجب على أحد البالغين الرد من جهازه الخاص.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'أدخل رمز PIN الخاص بوضع الأطفال للتبديل إلى $name';
  }

  @override
  String get kidsPlayerWords => 'الكلمات على الشاشة';

  @override
  String get kidsPlayerAlmostDone => 'أوشكنا على الانتهاء!';

  @override
  String get pinIncorrect => 'رمز PIN غير صحيح';

  @override
  String pinTryAgainIn(String wait) {
    return 'محاولات كثيرة جدًا. حاول مرة أخرى بعد $wait.';
  }

  @override
  String get pinMismatch => 'رمزا PIN غير متطابقين';

  @override
  String get pinForgot => 'هل نسيت رمز PIN؟';

  @override
  String get pinClear => 'مسح';

  @override
  String get pinBackspace => 'حذف';

  @override
  String get quickConnectAuthorized => 'تمت الموافقة على طلب الاتصال السريع.';

  @override
  String get quickConnectInvalidOrExpired =>
      'رمز الاتصال السريع غير صالح أو منتهي الصلاحية.';

  @override
  String get quickConnectNotSupported =>
      'الاتصال السريع غير مدعوم على هذا الخادم.';

  @override
  String get quickConnectAuthorizeFailed =>
      'تعذّرت الموافقة على رمز الاتصال السريع.';

  @override
  String get quickConnectDisabled => 'الاتصال السريع معطّل على هذا الخادم.';

  @override
  String get quickConnectForbidden =>
      'لا يمكن لحسابك الموافقة على طلب الاتصال السريع هذا.';

  @override
  String get quickConnectNotFound =>
      'لم يُعثر على رمز الاتصال السريع. جرّب رمزًا جديدًا.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'فشل الاتصال السريع: $message';
  }

  @override
  String get quickConnectEnterCode => 'أدخل الرمز';

  @override
  String get quickConnectAuthorize => 'موافقة';

  @override
  String remoteCommandFailed(String error) {
    return 'فشل الأمر: $error';
  }

  @override
  String get remoteControlTitle => 'التحكم عن بُعد';

  @override
  String get remoteFailedToLoadSessions => 'تعذّر تحميل الجلسات';

  @override
  String get remoteNoSessions => 'لا توجد جلسات يمكن التحكم فيها';

  @override
  String get remoteStartPlayback => 'ابدأ التشغيل على جهاز آخر';

  @override
  String get unknownUser => 'غير معروف';

  @override
  String get unknownItem => 'غير معروف';

  @override
  String get remoteNothingPlaying => 'لا يوجد محتوى قيد التشغيل في هذه الجلسة';

  @override
  String get castingStarted => 'بدأ البث إلى الجهاز المحدد';

  @override
  String castingFailed(String error) {
    return 'فشل بدء البث: $error';
  }

  @override
  String get noRemoteDevices => 'لا توجد أجهزة متاحة للتشغيل عن بُعد.';

  @override
  String get noRemoteDevicesIos =>
      'لا توجد أجهزة متاحة للتشغيل عن بُعد.\n\nعلى نظام iOS، قد لا تتوفر أجهزة AirPlay في المحاكي.';

  @override
  String get trackActionPlayNext => 'تشغيل التالي';

  @override
  String get trackActionViewDetails => 'عرض التفاصيل';

  @override
  String get trackActionAddToQueue => 'إضافة إلى قائمة الانتظار';

  @override
  String get trackActionAddToPlaylist => 'إضافة إلى قائمة التشغيل';

  @override
  String get trackActionCancelDownload => 'إلغاء التنزيل';

  @override
  String get trackActionDeleteFromPlaylist => 'إزالة من قائمة التشغيل';

  @override
  String get trackActionMoveUp => 'تحريك للأعلى';

  @override
  String get trackActionMoveDown => 'تحريك للأسفل';

  @override
  String get trackActionRemoveFromFavorites => 'إزالة من المفضلة';

  @override
  String get trackActionAddToFavorites => 'إضافة إلى المفضلة';

  @override
  String get trackActionGoToAlbum => 'الانتقال إلى الألبوم';

  @override
  String get trackActionGoToArtist => 'الانتقال إلى الفنان';

  @override
  String trackActionDownloading(String name) {
    return 'جارٍ تنزيل $name...';
  }

  @override
  String get trackActionDeletedFile => 'تم حذف الملف المُنزَّل';

  @override
  String get trackActionDeleteFileFailed => 'تعذّر حذف الملف المُنزَّل';

  @override
  String get shuffleBy => 'التشغيل العشوائي حسب';

  @override
  String get shuffleLibrary => 'المكتبة';

  @override
  String get shuffleGenre => 'التصنيف';

  @override
  String get posterDisplayTitle => 'عرض';

  @override
  String get posterImageType => 'نوع الصورة';

  @override
  String get imageTypePoster => 'الملصق';

  @override
  String get imageTypeThumbnail => 'الصورة المصغرة';

  @override
  String get imageTypeBanner => 'بانر';

  @override
  String get playlistAddFailed => 'فشلت الإضافة إلى قائمة التشغيل';

  @override
  String get playlistCreateFailed => 'فشل إنشاء قائمة التشغيل';

  @override
  String get playlistNew => 'قائمة تشغيل جديدة';

  @override
  String get playlistCreate => 'إنشاء';

  @override
  String get playlistCreateNew => 'إنشاء قائمة تشغيل جديدة';

  @override
  String get playlistNoneFound => 'لم يُعثر على قوائم تشغيل';

  @override
  String get addToPlaylist => 'إضافة إلى قائمة التشغيل';

  @override
  String get removeFromPlaylist => 'إزالة من قائمة التشغيل';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'هل تريد إزالة $item من $playlist؟';
  }

  @override
  String get removeFromPlaylistFailed => 'فشلت إزالة العنصر من قائمة التشغيل';

  @override
  String get lyricsNotAvailable => 'لا تتوفر كلمات الأغنية';

  @override
  String get upNext => 'التالي';

  @override
  String get playNext => 'تشغيل التالي';

  @override
  String get stillWatchingContent => 'أُوقف التشغيل مؤقتًا. هل ما زلت تشاهد؟';

  @override
  String get stillWatchingStop => 'إيقاف';

  @override
  String get stillWatchingContinue => 'متابعة';

  @override
  String skipSegment(String segment) {
    return 'تخطي $segment';
  }

  @override
  String get liveTv => 'البث التلفزيوني المباشر';

  @override
  String get continueWatchingAndNextUp => 'متابعة المشاهدة والتالي';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'جارٍ تنزيل $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'جارٍ تنزيل $fileName';
  }

  @override
  String get nextEpisode => 'الحلقة التالية';

  @override
  String get moreFromThisSeason => 'المزيد من هذا الموسم';

  @override
  String get playerTooltipPlaybackSpeed => 'سرعة التشغيل';

  @override
  String get playerTooltipCastControls => 'عناصر التحكم في البث';

  @override
  String get playerTooltipPlaybackQuality => 'معدل البت';

  @override
  String get playerTooltipEnterFullscreen => 'تفعيل وضع ملء الشاشة';

  @override
  String get playerTooltipExitFullscreen => 'الخروج من وضع ملء الشاشة';

  @override
  String get playerTooltipFloatOnTop => 'تثبيت النافذة في المقدمة';

  @override
  String get playerTooltipExitFloatOnTop => 'إلغاء تثبيت النافذة في المقدمة';

  @override
  String get playerTooltipPictureInPicture => 'صورة داخل صورة';

  @override
  String get playerTooltipExitPictureInPicture =>
      'الخروج من وضع صورة داخل صورة';

  @override
  String get playerPlayingInPictureInPicture =>
      'جارٍ التشغيل في وضع صورة داخل صورة';

  @override
  String get playerTooltipLockLandscape => 'قفل الوضع الأفقي';

  @override
  String get playerTooltipUnlockOrientation => 'السماح بالتدوير';

  @override
  String get playerTooltipPrevious => 'السابق';

  @override
  String get playerTooltipSeekBack => 'ترجيع';

  @override
  String get playerTooltipSeekForward => 'تقديم';

  @override
  String get playerTooltipMinimize => 'تصغير المشغّل';

  @override
  String get miniPlayerOpenPlayer => 'فتح المشغّل';

  @override
  String get contextMenuMarkWatched => 'تحديد كمُشاهَد';

  @override
  String get contextMenuMarkUnwatched => 'تحديد كغير مُشاهَد';

  @override
  String get contextMenuAddToFavorites => 'إضافة إلى المفضلة';

  @override
  String get contextMenuRemoveFromFavorites => 'إزالة من المفضلة';

  @override
  String get contextMenuGoToSeason => 'الانتقال إلى الموسم';

  @override
  String get contextMenuGoToSeries => 'الانتقال إلى المسلسل';

  @override
  String get contextMenuHideFromContinueWatching => 'إخفاء من متابعة المشاهدة';

  @override
  String get contextMenuHideFromNextUp => 'إخفاء من التالي';

  @override
  String get contextMenuAddToCollection => 'إضافة إلى مجموعة';

  @override
  String get contextMenuRemoveFromCollection => 'إزالة من المجموعة';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'هل تريد إزالة $item من $collection؟ سيبقى العنصر في مكتبتك.';
  }

  @override
  String get removeFromCollectionFailed => 'فشلت إزالة العنصر من المجموعة';

  @override
  String get settingsAdministrationSubtitle => 'الوصول إلى لوحة إدارة الخادم';

  @override
  String get settingsDynamicContent => 'المحتوى الديناميكي';

  @override
  String get settingsDynamicContentSubtitle =>
      'شريط الوسائط والتراكبات المرئية';

  @override
  String get settingsAboutSubtitle =>
      'إصدار التطبيق والمعلومات القانونية والشكر والتقدير';

  @override
  String get settingsSortServersBy => 'فرز الخوادم حسب';

  @override
  String get settingsLastUsed => 'آخر استخدام';

  @override
  String get settingsAlphabetical => 'أبجديًا';

  @override
  String get settingsAllowSelfSignedCerts => 'السماح بالشهادات الموقّعة ذاتيًا';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'الوثوق بالخوادم التي تستخدم شهادات TLS موقّعة ذاتيًا أو صادرة عن مرجع تصديق خاص. فعّل هذا الخيار للخوادم التي تتحكم فيها فقط. يعطّل ذلك التحقق من الشهادات لجميع الاتصالات.';

  @override
  String get untrustedServerCertificate =>
      'شهادة هذا الخادم غير موثوقة. إذا كان هذا الخادم تابعًا لك ويستخدم شهادة موقّعة ذاتيًا أو خاصة، فيمكنك السماح بها من هنا.';

  @override
  String get clientCertTitle => 'شهادة العميل';

  @override
  String clientCertHost(String host) {
    return 'شهادة لـ $host';
  }

  @override
  String get clientCertChooseFile => 'اختيار ملف';

  @override
  String get clientCertPassword => 'كلمة مرور الشهادة';

  @override
  String get clientCertStartUpload => 'إرسال من الهاتف';

  @override
  String get clientCertUploadHint =>
      'امسح هذا الرمز بهاتفك أو افتح العنوان في متصفحه، ثم اختر الملف وأدخل كلمة مروره.';

  @override
  String get clientCertStopUpload => 'إيقاف الانتظار';

  @override
  String get clientCertNoFileData => 'تعذّرت قراءة الملف. حاول مرة أخرى.';

  @override
  String get clientCertPickFailed => 'تعذّر فتح منتقي الملفات.';

  @override
  String get clientCertUploadFailed => 'تعذّر فتح صفحة الرفع. حاول مرة أخرى.';

  @override
  String get clientCertNoSecureStorage =>
      'لا يتوفر تخزين آمن على هذا الجهاز، لذا لا يمكن حفظ الشهادة. على نظام Linux، ثبّت libsecret وحاول مرة أخرى.';

  @override
  String get clientCertDecodeFailed =>
      'تعذّرت قراءة هذا الملف كشهادة. تأكد من أنه بصيغة .p12 أو .pfx.';

  @override
  String get clientCertWrongPassword =>
      'كلمة المرور المُدخَلة لا تفتح هذه الشهادة.';

  @override
  String get clientCertRequired =>
      'يتطلب هذا الخادم شهادة عميل (mTLS). أضف شهادة لهذا المضيف للمتابعة.';

  @override
  String clientCertExpired(String date) {
    return 'انتهت صلاحية شهادة هذا الخادم في $date. استبدلها للمتابعة.';
  }

  @override
  String get clientCertAddButton => 'إضافة شهادة عميل';

  @override
  String get settingsClientCertificates => 'شهادات العميل';

  @override
  String get settingsClientCertificatesSubtitle =>
      'الشهادات التي يقدّمها التطبيق للخوادم التي تتطلبها (mTLS)';

  @override
  String get clientCertSubject => 'صاحب الشهادة';

  @override
  String clientCertExpires(String date) {
    return 'تنتهي صلاحيتها في $date';
  }

  @override
  String get clientCertReplace => 'استبدال';

  @override
  String get clientCertAdd => 'إضافة شهادة';

  @override
  String get clientCertAddHostPrompt => 'ما مضيف الخادم الذي يتطلب شهادة؟';

  @override
  String get itemBlockedByParentalControls => 'هذا غير متاح';

  @override
  String get blockedRatingsCeilingHint =>
      'حظر أي تصنيف عمري يحظر أيضًا جميع التصنيفات الأشد منه.';

  @override
  String get blockedRatingsUnrankedSection => 'يحظر نفسه فقط';

  @override
  String get settingsHomePage => 'الرئيسية';

  @override
  String get settingsTwentyFourHourClock => 'نظام 24 ساعة';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'استخدام تنسيق الوقت بنظام 24 ساعة أينما تظهر الساعة';

  @override
  String get settingsDateFormat => 'تنسيق التاريخ';

  @override
  String get settingsDateFormatDescription =>
      'اختر بين شهر/يوم ويوم/شهر والإعداد الافتراضي للغة لتواريخ التقويم والإصدار';

  @override
  String get dateFormatSystem => 'الإعداد الافتراضي للغة';

  @override
  String get dateFormatMonthDay => 'الشهر / اليوم (نوفمبر 10)';

  @override
  String get dateFormatDayMonth => 'اليوم / الشهر (10 نوفمبر)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'إظهار زر «فاجئني» في شريط التنقل';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'إظهار زر التصنيفات في شريط التنقل';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'إظهار زر المفضلة في شريط التنقل';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'إظهار زر البث التلفزيوني المباشر في شريط التنقل عند توفر مكتبة بث تلفزيوني مباشر على الخادم';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'إظهار زر المكتبات في شريط التنقل';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'إظهار زر Seerr في شريط التنقل';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'إظهار التسميات النصية دائمًا في شريط التنقل العلوي';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'إظهار كل مكتبة أو إخفاؤها في الرئيسية. أعد تشغيل Moonfin لتطبيق التغييرات.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'شريط الوسائط والمعاينات المحلية';

  @override
  String get settingsVisualOverlays => 'التراكبات المرئية';

  @override
  String get settingsSeasonalSurprise => 'مفاجأة موسمية';

  @override
  String get useNativeEmulator => 'المحاكاة الأصلية';

  @override
  String get useNativeEmulatorSubtitle =>
      'تشغيل الألعاب عبر نوى أصلية بدلًا من مشغّل الويب EmulatorJS';

  @override
  String get emulatorCores => 'نوى المحاكي';

  @override
  String get emulatorCoresSubtitle =>
      'تنزيل الأنظمة لتشغيل الألعاب عبر المحاكاة الأصلية';

  @override
  String get emulatorCoresDescription =>
      'اختر الأنظمة التي تريد تثبيتها. يوفّر مشروع libretro هذه النوى لتشغيل الألعاب عبر المحاكاة الأصلية بدلًا من عرضها في المتصفح.';

  @override
  String get emulatorCoreDownloading => 'جارٍ التنزيل';

  @override
  String get emulatorCoreUnavailable => 'غير متاح لهذا الجهاز';

  @override
  String get emulatorCoreDownloadFailed =>
      'تعذّر تنزيل النواة. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'إعادة ضبط إعدادات $system إلى الوضع الافتراضي';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'تمت إعادة ضبط الإعدادات إلى الوضع الافتراضي.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'تعذّرت إعادة ضبط الإعدادات. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String get downloadedGames => 'الألعاب المُنزَّلة';

  @override
  String get downloadedGamesSubtitle =>
      'تحرير المساحة التي تشغلها ملفات الألعاب';

  @override
  String get downloadedGamesDescription =>
      'تُنسَخ الألعاب إلى هذا الجهاز قبل تشغيلها. أزِل الألعاب التي أنهيتها لتحرير المساحة. تبقى ملفات الحفظ على الخادم ولا تُحذف.';

  @override
  String get downloadedGamesEmpty => 'لم تُنزَّل أي لعبة إلى هذا الجهاز بعد.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return 'الألعاب: $count ($size)';
  }

  @override
  String get removeAllDownloadedGames => 'إزالة الكل';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'هل تريد إزالة لعبة $title من هذا الجهاز؟ سيُعاد تنزيلها عند لعبها مجددًا.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'هل تريد إزالة جميع الألعاب المُنزَّلة من هذا الجهاز؟ سيُعاد تنزيلها عند لعبها مجددًا.';

  @override
  String get settingsHigh => 'مرتفع';

  @override
  String get settingsLow => 'منخفض';

  @override
  String get settingsCustomPath => 'مسار مخصص';

  @override
  String get settingsEnterDownloadFolderPath => 'أدخل مسار مجلد التنزيل';

  @override
  String get settingsConcurrentDownloads => 'التنزيلات المتزامنة';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'الحد الأقصى لعدد العناصر التي يمكن تنزيلها في وقت واحد.';

  @override
  String get settingsAppInfo => 'معلومات التطبيق';

  @override
  String get settingsReportAnIssue => 'الإبلاغ عن مشكلة';

  @override
  String get settingsReportAnIssueSubtitle => 'فتح متتبع المشكلات على GitHub';

  @override
  String get settingsJoinDiscord => 'انضم إلى Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'الدردشة مع المجتمع';

  @override
  String get settingsJoinTheDiscord => 'انضم إلى Discord';

  @override
  String get settingsSupportMoonfin => 'دعم Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'تبرّع بفنجان قهوة للمطوّر';

  @override
  String get settingsLegal => 'معلومات قانونية';

  @override
  String get settingsLicenses => 'التراخيص';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'إشعارات التراخيص المفتوحة المصدر';

  @override
  String get settingsPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get settingsPrivacyPolicySubtitle => 'كيف يتعامل Moonfin مع بياناتك';

  @override
  String get settingsCheckForUpdates => 'التحقق من التحديثات';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'التحقق من أحدث إصدار لـ Moonfin';

  @override
  String get settingsBoth => 'كلاهما';

  @override
  String get settingsShuffleContentTypeFilter =>
      'تصفية نوع المحتوى للتشغيل العشوائي';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'المسارات الصوتية والمعالجة وخيارات التمرير المباشر';

  @override
  String get settingsAutomationAndQueueSubtitle => 'التشغيل التلقائي والمتتابع';

  @override
  String get settingsSyncplaySubtitle =>
      'شاهد مع أصدقائك على هذا الخادم، بتزامن تام للجميع';

  @override
  String get settingsSkipIntrosAndOutros => 'تخطي المقدمات ومقاطع النهاية؟';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'مقاطع $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'العد التنازلي لمقاطع الوسائط';

  @override
  String get settingsProgressBar => 'شريط التقدم';

  @override
  String get settingsTimer => 'المؤقّت';

  @override
  String get settingsNone => 'بدون';

  @override
  String get settingsSkipButtonAutoHide => 'إخفاء زر التخطي تلقائيًا';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'يُخفي زر تخطي المقدمة وشارة النهاية تلقائيًا بعد بضع ثوانٍ.';

  @override
  String get settingsPromptUser => 'سؤال المستخدم';

  @override
  String get settingsSkip => 'تخطي';

  @override
  String get settingsDoNothing => 'عدم اتخاذ إجراء';

  @override
  String get settingsMaxBitrateDescription =>
      'تحديد حد أقصى لمعدل البت للبث. سيتم تحويل ترميز المحتوى الذي يتجاوز هذا الحد ليناسبه.';

  @override
  String get settingsMaxResolutionDescription =>
      'حدّد أقصى دقة يطلبها المشغّل. سيُطبَّق تحويل الترميز على المحتوى الأعلى دقة لخفضها.';

  @override
  String get settingsPlayerZoomDescription =>
      'طريقة ملاءمة الفيديو لحجم الشاشة. يكبّر خيار «تكبير لملء الشاشة» الصورة حتى تملأ الشاشة ويقصّ الحواف. وهو لا يكتشف الأشرطة السوداء.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'محرك التشغيل (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'اختر محرك التشغيل الافتراضي على أجهزة Android TV. تسري التغييرات في جلسة التشغيل التالية.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (موصى به)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (قديم)';

  @override
  String get settingsRedetectDisplay => 'إعادة الكشف عن الشاشة';

  @override
  String get settingsRedetectDisplayDescription =>
      'إعادة التحقق من صيغ HDR التي يدعمها التلفاز. استخدم هذا الخيار إذا جرى تحويل ترميز أعمال Dolby Vision أو HDR10 بعد تشغيل التلفاز أو جهاز الاستقبال متأخرًا.';

  @override
  String get settingsDisplayIsSdr => 'تلفازي لا يدعم HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'إيقاف الإعلان عن دعم HDR لهذه الشاشة. استخدم هذا الخيار فقط إذا استمر الكشف في رصد HDR لا يمكن لتلفازك عرضه فعليًا.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'أُعيد الكشف عن الشاشة: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'لم يُكشف عن أي صيغ HDR';

  @override
  String get settingsDisplayMarkedSdr => 'حُفظت الشاشة على أنها SDR';

  @override
  String get settingsDolbyVisionFallback => 'الوضع الاحتياطي لـ Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'سلوك تشغيل أعمال Dolby Vision على الأجهزة التي لا تدعم فك ترميز Dolby Vision.';

  @override
  String get settingsAskEachTime => 'السؤال في كل مرة';

  @override
  String get settingsPreferHdr10Fallback => 'تفضيل HDR10 كبديل احتياطي';

  @override
  String get settingsPreferServerTranscode => 'تفضيل تحويل الترميز عبر الخادم';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'التشغيل المباشر لـ Dolby Vision (ملف التعريف 7)';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'يتحكم في السماح بالتشغيل المباشر لتدفقات طبقة التحسين في Dolby Vision (ملف التعريف 7).';

  @override
  String get settingsAutoAftkrtEnabled => 'تلقائي';

  @override
  String get settingsEnabledOnThisDevice => 'مفعّل';

  @override
  String get settingsDisabledPreferTranscode => 'إيقاف';

  @override
  String get settingsResumeRewindDescription =>
      'عند استئناف التشغيل (من «متابعة المشاهدة» أو صفحة عنصر الوسائط)، بكم ثانية يجب الرجوع إلى الوراء؟';

  @override
  String get settingsUnpauseRewindDescription =>
      'عند استئناف التشغيل بعد الضغط على زر الإيقاف المؤقت، كم ثانية يجب إرجاعها؟';

  @override
  String get settingsSkipBackLengthDescription =>
      'عدد الثواني للانتقال إلى الخلف بعد الضغط على زر الترجيع.';

  @override
  String get settingsOneSecond => 'ثانية واحدة';

  @override
  String get settingsThreeSeconds => '3 ثوانٍ';

  @override
  String get settingsFortyFiveSeconds => '45 ثانية';

  @override
  String get settingsSixtySeconds => '60 ثانية';

  @override
  String get settingsSkipForwardLengthDescription =>
      'عدد الثواني للانتقال إلى الأمام بعد الضغط على زر التقديم السريع.';

  @override
  String get settingsHideControlsAfter => 'إخفاء عناصر التحكم بعد';

  @override
  String get settingsHideControlsAfterDescription =>
      'مدة بقاء عناصر تحكم المشغل على الشاشة بعد آخر ضغطة زر أو نقرة أو حركة للفأرة.';

  @override
  String get settingsHdrControlsDimming => 'تعتيم عناصر التحكم في محتوى HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'يبدو اللون الأبيض أكثر سطوعًا بجانب فيديو HDR، لذا تُعتَّم عناصر التحكم في المشغل بهذه النسبة أثناء تشغيله.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'تمرير مباشر لإشارة Bitstream بصيغة AC3 إلى مفكك ترميز خارجي';

  @override
  String get settingsCinemaMode => 'وضع السينما';

  @override
  String get settingsCinemaModeSubtitle =>
      'تشغيل العروض التشويقية والمقاطع التمهيدية قبل المحتوى الرئيسي';

  @override
  String get settingsCinemaModeEpisodes => 'وضع السينما للحلقات';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'تشغيل المقاطع التمهيدية قبل حلقات المسلسلات أيضًا';

  @override
  String get settingsNextUpDisplayDescription =>
      'يعرض «موسّع» بطاقة كاملة تضم العمل الفني للحلقة ووصفها. ويعرض «مبسّط» واجهة عدّ تنازلي مدمجة. أما «معطّل» فيخفي التنبيه بالكامل.';

  @override
  String get settingsShort => 'قصير';

  @override
  String get settingsLong => 'طويل';

  @override
  String get settingsVeryLong => 'طويل جدًا';

  @override
  String get settingsVideoStartDelay => 'تأخير بدء الفيديو';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value مللي ثانية';
  }

  @override
  String get settingsLiveTvDirect => 'التشغيل المباشر للتلفزيون المباشر';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'تفعيل التشغيل المباشر للتلفزيون المباشر';

  @override
  String get settingsOpenGroups => 'فتح حفلات المشاهدة';

  @override
  String get settingsOpenGroupsSubtitle => 'ابدأ حفلة أو انضم إلى حفلة جارية';

  @override
  String get settingsSyncplayEnabled => 'حفلات المشاهدة';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'شاهد مع أصدقائك على هذا الخادم، بتزامن تام للجميع';

  @override
  String get settingsSyncplayButton => 'إظهار زر حفلات المشاهدة';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'إظهار زر حفلات المشاهدة في شريط التنقل';

  @override
  String get settingsSyncplayAdvancedCorrection => 'التصحيح المتقدم';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'التأخيرات والإزاحة الإضافية';

  @override
  String get settingsSyncplaySyncCorrection => 'تصحيح المزامنة';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'إبقاء هذا الجهاز متزامنًا مع الغرفة';

  @override
  String get settingsSyncplaySpeedToSync => 'تعديل السرعة للمزامنة';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'تسريع التشغيل أو إبطاؤه قليلًا للحاق بالآخرين';

  @override
  String get settingsSyncplaySkipToSync => 'التخطي للمزامنة';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'الانتقال للأمام عند اتساع فرق التزامن';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'الحد الأدنى لتأخير السرعة';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'الحد الأقصى لتأخير السرعة';

  @override
  String get settingsSyncplaySpeedDuration => 'مدة تعديل السرعة';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'الحد الأدنى لتأخير التخطي';

  @override
  String get settingsSyncplayExtraOffset => 'الإزاحة الإضافية لـ SyncPlay';

  @override
  String get onNow => 'يُعرض الآن';

  @override
  String get collections => 'المجموعات';

  @override
  String get lastPlayed => 'آخر تشغيل';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'المضاف مؤخرًا في $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'الصادر مؤخرًا في $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'التشغيل التلقائي للحلقة التالية';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'تشغيل الحلقة التالية تلقائيًا عند توفرها.';

  @override
  String get skipSilenceTitle => 'تخطي الصمت';

  @override
  String get skipSilenceSubtitle =>
      'تخطي المقاطع الصوتية الصامتة تلقائيًا عندما يدعم البث ذلك.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'السماح بالمؤثرات الصوتية الخارجية';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'السماح لتطبيقات معادل الصوت والمؤثرات (مثل Wavelet) بالارتباط بجلسات تشغيل Media3.';

  @override
  String get disableTunnelingTitle => 'تعطيل التشغيل النفقي';

  @override
  String get disableTunnelingSubtitle =>
      'فرض التشغيل غير النفقي. مفيد للأجهزة التي تواجه انقطاعات في الصوت أو الفيديو مع التشغيل النفقي.';

  @override
  String get enableTunnelingTitle => 'تفعيل التشغيل النفقي';

  @override
  String get enableTunnelingSubtitle =>
      'متقدم. يوجّه الصوت والفيديو عبر مسار عتادي مقترن. معطّل افتراضيًا لأنه يسبب انقطاعات في الصوت أو الفيديو على بعض الأجهزة.';

  @override
  String get mapDolbyVisionP7Title =>
      'تشغيل Dolby Vision (ملف التعريف 7) دائمًا بصيغة HDR10';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'تخطي التحويل إلى ملف التعريف 8 واستخلاص صيغة HEVC المتوافقة مع HDR10 من تدفقات Dolby Vision (ملف التعريف 7). استخدم هذا الخيار إذا بدت التدفقات المحوَّلة غير صحيحة.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'تشغيل محتوى Dolby Vision مع HDR10+ بصيغة HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'إزالة طبقة Dolby Vision من مقاطع الفيديو التي تتضمن HDR10+ أيضًا. فعّل هذا الخيار إذا كانت هذه المقاطع تعمل بصوت فقط مع شاشة سوداء.';

  @override
  String get subtitlesUseEmbeddedStyles => 'استخدام أنماط الترجمة المضمنة';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'تطبيق الألوان والخطوط والموضع المضمنة في مسار الترجمة. عطّل هذا الخيار لاستخدام تفضيلاتك لنمط الترجمة بدلًا من ذلك.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'استخدام أحجام خطوط الترجمة المضمنة';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'تطبيق قيم حجم الخط المضمنة في مسار الترجمة. عطّل هذا الخيار لاستخدام حجم الترجمة من تفضيلات النمط.';

  @override
  String get showMediaDetailsOnLibraryPage => 'إظهار تفاصيل الوسائط';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'إظهار تفاصيل العنصر المحدد في أعلى صفحات المكتبة.';

  @override
  String get libraryCardTitles => 'العناوين أسفل الملصقات';

  @override
  String get libraryCardTitlesDescription =>
      'إظهار عنوان كل عنصر وتفاصيله أسفل العمل الفني في شبكات المكتبة.';

  @override
  String get useDetailedSubHeadings => 'استخدام العناوين الفرعية التفصيلية';

  @override
  String get useDetailedSubHeadingsDescription =>
      'إظهار صف فرعي مفصّل أو مبسّط في صفحات المكتبة.';

  @override
  String get savedThemesDeleteDialogTitle => 'هل تريد حذف السمة المحفوظة؟';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'هل تريد إزالة \"$themeName\" من ذاكرة التخزين المؤقت لهذا الجهاز؟';
  }

  @override
  String get themeStore => 'متجر السمات';

  @override
  String get themeStoreSubtitle => 'تصفح سمات المجتمع واحفظها';

  @override
  String get themeStoreDescription =>
      'احفظ سمة لاستخدامها مثل باقي سماتك المحفوظة.';

  @override
  String get themeStoreEmpty => 'لا تتوفر أي سمات في الوقت الحالي.';

  @override
  String get themeStoreLoadFailed =>
      'تعذّر تحميل متجر السمات. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String get themeStoreSave => 'حفظ';

  @override
  String get themeStoreSaveAndApply => 'حفظ وتطبيق';

  @override
  String get themeStoreSaved => 'تم الحفظ';

  @override
  String get themeStoreInvalidMessage => 'تعذّر تحميل هذه السمة.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'تعذّر تنزيل هذه السمة. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'تم حفظ \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'تم حذف \"$themeName\" من هذا الجهاز.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'تعذر حذف \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'السمات المحفوظة';

  @override
  String get savedThemesEmpty => 'لم يُعثر على سمات محفوظة لهذا الخادم.';

  @override
  String get savedThemesListDescription =>
      'سمات خادمك والسمات التي حفظتها من متجر السمات. لا يمكن هنا حذف سوى سمات متجر السمات.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • نشط حاليًا';
  }

  @override
  String get savedThemesDeleteTooltip => 'حذف السمة المحفوظة';

  @override
  String get savedThemesManageSubtitle =>
      'إدارة سمات المكوّنات الإضافية المُنزَّلة على هذا الجهاز';

  @override
  String get themePreview => 'معاينة';

  @override
  String get themePreviewKeep => 'الاحتفاظ بها';

  @override
  String get themePreviewRevert => 'تراجع';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'لسمة $themeName تخطيطها الخاص';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'هل تريد استخدام تخطيطها على هذا الجهاز أيضًا؟ سيؤدي ذلك إلى تغيير: $settings.';
  }

  @override
  String get themeLayoutUse => 'استخدام تخطيطها';

  @override
  String get themeLayoutKeepMine => 'الاحتفاظ بتخطيطي';

  @override
  String get themeLayoutRestore => 'استعادة تخطيطي السابق';

  @override
  String get themeLayoutScreens => 'تخطيط صفحة التفاصيل';

  @override
  String get themeLayoutMediaBar => 'تخطيط شريط الوسائط';

  @override
  String get themeScreenLayouts => 'استخدام تخطيط السمة';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'تنسّق سمة $themeName شريط الوسائط بأسلوبها الخاص بدلًا من الوضع أعلاه';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'تنسّق سمة $themeName هذه الصفحة بأسلوبها الخاص بدلًا من النمط أعلاه';
  }

  @override
  String get themeEditor => 'محرر السمات';

  @override
  String get themeEditorSubtitle => 'افتح محرر سمات Moonfin في متصفحك';

  @override
  String get homeScreen => 'الشاشة الرئيسية';

  @override
  String get bottomBar => 'الشريط السفلي';

  @override
  String get homeRowsStyleClassic => 'كلاسيكي';

  @override
  String get homeRowsStyleModern => 'عصري';

  @override
  String get homeRowsStyleCarousel => 'عرض دوّار';

  @override
  String get homeRowsSection => 'صفوف الرئيسية';

  @override
  String get rowsType => 'نوع الصف';

  @override
  String get rowsTypeDescription =>
      'يحتفظ النمط الكلاسيكي بنوع الصورة وطبقة المعلومات لكل صف. ويستخدم النمط الحديث صفوفًا تتحول من الصورة العمودية إلى صورة الخلفية. أما نمط العرض الدوّار فيضيف لوحة تفاصيل أسفل كل صف.';

  @override
  String get modernCardsOnMyMediaRow => 'البطاقات الحديثة في صف «وسائطي»';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'عرض ملصقات قابلة للتخصيص تتوسع عند التركيز عليها. عطّل هذا الخيار لإظهار الصورة المصغرة الأفقية دائمًا.';

  @override
  String get homeRowsAllRows => 'كل الصفوف';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'ينطبق هذا على الصفوف التي تتبع «كل الصفوف»';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'صورة البطاقة للصفوف التي تتبع «كل الصفوف»';

  @override
  String get homeRowTypeCarouselDescription => 'لوحة التفاصيل أسفل الصف';

  @override
  String get homeRowTypeModernDescription => 'سطر معلومات مختصر أسفل البطاقة';

  @override
  String get homeRowTypeClassicDescription =>
      'اختر نوع الصورة مع عرض التفاصيل أعلى الرئيسية';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'تحتفظ البطاقات بشكلها دون تفاصيل';

  @override
  String get homeRowFollowAllRows => 'اتباع «كل الصفوف»';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '$type حاليًا';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'اتباع «كل الصفوف» ($type)';
  }

  @override
  String get homeRowDetailsOn => 'التفاصيل مفعّلة';

  @override
  String get homeRowDetailsOff => 'التفاصيل غير مفعّلة';

  @override
  String get homeRowDetailsCarouselDescription =>
      'إظهار تفاصيل العنصر المحدد في اللوحة أسفل الصف';

  @override
  String get homeRowDetailsModernDescription =>
      'إظهار تقييمات العنصر المحدد ونبذته أسفل بطاقته';

  @override
  String get homeRowDetailsClassicDescription =>
      'إظهار تفاصيل العنصر المحدد أعلى الرئيسية';

  @override
  String get homeRowImageTypeDescription => 'صورة البطاقة لهذا الصف';

  @override
  String get homeRowOptions => 'الخيارات';

  @override
  String get homeRowShowOnHome => 'إظهار في الرئيسية';

  @override
  String get homeRowMusicNote =>
      'تحتفظ صفوف الموسيقى بأغلفة مربعة ولا تعرض تفاصيل أبدًا، لذا لا تتوفر هنا خيارات العرض الدوّار ونوع الصورة والتفاصيل.';

  @override
  String get homeRowMyMediaNote =>
      'يحتفظ قسم «وسائطي» بمربعات المكتبات ولا يعرض تفاصيل أبدًا، لذا لا تتوفر هنا خيارات العرض الدوّار ونوع الصورة والتفاصيل.';

  @override
  String get homeRowMergedNextUpNote =>
      'مدمج مع «متابعة المشاهدة»، الذي يحدد مظهر هذا الصف.';

  @override
  String get sortOrder => 'ترتيب الفرز';

  @override
  String get ascending => 'تصاعدي';

  @override
  String get descending => 'تنازلي';

  @override
  String get displayFavoritesRows => 'عرض صفوف المفضلة';

  @override
  String get displayFavoritesRowsSubtitle =>
      'إظهار الأفلام والمسلسلات المفضلة وصفوف المفضلة الأخرى في أقسام الرئيسية.';

  @override
  String get favoritesRowSorting => 'فرز صف المفضلة';

  @override
  String get favoritesRowSortingDescription =>
      'فرز صفوف المفضلة حسب تاريخ الإضافة، وتاريخ الإصدار، والترتيب الأبجدي، وغير ذلك.';

  @override
  String get favoritesRowSortOrderDescription =>
      'فرز صفوف المفضلة بترتيب تصاعدي أو تنازلي.';

  @override
  String get displayCollectionsRows => 'عرض صفوف المجموعات';

  @override
  String get displayCollectionsRowsSubtitle =>
      'إظهار صفوف المجموعات في أقسام الرئيسية.';

  @override
  String get collectionsRowSorting => 'فرز صف المجموعات';

  @override
  String get collectionsRowSortingDescription =>
      'فرز صفوف المجموعات حسب تاريخ الإضافة، وتاريخ الإصدار، والترتيب الأبجدي، وغير ذلك.';

  @override
  String get collectionsRowSortOrderDescription =>
      'فرز صفوف المجموعات بترتيب تصاعدي أو تنازلي.';

  @override
  String get collectionsRowShowEpisodes => 'إظهار الحلقات الفردية';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'توسيع المسلسلات التلفزيونية لعرض كل حلقة على حدة.';

  @override
  String get displayGenresRows => 'عرض صفوف التصنيفات';

  @override
  String get displayGenresRowsSubtitle =>
      'إظهار صفوف التصنيفات في أقسام الرئيسية.';

  @override
  String get genresRowSorting => 'فرز صف التصنيفات';

  @override
  String get genresRowSortingDescription =>
      'فرز صفوف التصنيفات حسب تاريخ الإضافة، وتاريخ الإصدار، والترتيب الأبجدي، وغير ذلك.';

  @override
  String get genresRowSortOrderDescription =>
      'فرز صفوف التصنيفات بترتيب تصاعدي أو تنازلي.';

  @override
  String get genresRowItems => 'عناصر صف التصنيفات';

  @override
  String get genresRowItemsDescription =>
      'عرض الأفلام أو المسلسلات أو كليهما في صفوف التصنيفات.';

  @override
  String get displayStudiosRows => 'عرض صف الاستوديو';

  @override
  String get displayStudiosRowsSubtitle =>
      'إظهار صف الاستوديو في أقسام الرئيسية.';

  @override
  String get sinceYouWatched => 'لأنك شاهدت';

  @override
  String get sinceYouWatchedRowTitle => 'لأنك شاهدت';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'لأنك شاهدت \"$title\"';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'صف «لأنك شاهدت» $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'عرض صفوف «لأنك شاهدت»';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'عرض صفوف «لأنك شاهدت» وتخصيصها في أقسام الرئيسية.';

  @override
  String get sinceYouWatchedSource => 'مصدر التوصيات';

  @override
  String get sinceYouWatchedSourceDescription =>
      'اختر مصدر التوصيات (توصيات Moonfin بخوارزميتها المحلية المخصصة، أو توصيات الخادم من خادم الوسائط لديك، أو معايير التشابه من TMDb. ملاحظة: تتطلب التوصيات عبر الإنترنت التكامل مع Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'توصيات Moonfin';

  @override
  String get sinceYouWatchedSourceServer => 'توصيات الخادم';

  @override
  String get sinceYouWatchedSourceOnline => 'تشابه TMDb';

  @override
  String get sinceYouWatchedSourceType => 'نوع المصدر';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'اختر نوع العناصر للتوصيات';

  @override
  String get sinceYouWatchedSourceItem => 'عنصر المصدر';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'اختر العنصر الذي تُبنى عليه التوصيات';

  @override
  String get sinceYouWatchedRecentlyWatched => 'المُشاهَد مؤخرًا';

  @override
  String get sinceYouWatchedNumRows => 'عدد الصفوف التي تريد إضافتها';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'اختر عدد صفوف «لأنك شاهدت» التي تريد عرضها (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'تضمين المحتوى المُشاهَد سابقًا';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'تضمين العناصر المُشاهَدة في التوصيات';

  @override
  String get studiosRowSorting => 'فرز صف الاستوديوهات';

  @override
  String get studiosRowSortingDescription =>
      'فرز صف الاستوديوهات حسب الاسم والمضاف مؤخرًا والمزيد.';

  @override
  String get studiosRowSortOrderDescription =>
      'اختر ترتيب الفرز التصاعدي أو التنازلي.';

  @override
  String get selectStudiosToInclude => 'تحديد الاستوديوهات المراد تضمينها';

  @override
  String get selectStudiosToIncludeDescription =>
      'اختر الاستوديوهات التي تريد تضمينها في صف الرئيسية.';

  @override
  String get selectAllStudios => 'تحديد الكل';

  @override
  String get deselectAllStudios => 'إلغاء تحديد الكل';

  @override
  String get tvStudiosFilter => 'استوديوهات التلفزيون';

  @override
  String get movieStudiosFilter => 'استوديوهات الأفلام';

  @override
  String get selectedStudiosFilter => 'الاستوديوهات المحددة';

  @override
  String get unselectedStudiosFilter => 'الاستوديوهات غير المحددة';

  @override
  String get filtersHeader => 'المرشحات';

  @override
  String get showHeader => 'إظهار';

  @override
  String get displayPlaylistsRows => 'عرض صفوف قوائم التشغيل';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'إظهار صفوف قوائم التشغيل في أقسام الرئيسية.';

  @override
  String get playlistsRowSorting => 'فرز صف قوائم التشغيل';

  @override
  String get playlistsRowSortingDescription =>
      'فرز صفوف قوائم التشغيل حسب تاريخ الإضافة، وتاريخ الإصدار، والترتيب الأبجدي، وغير ذلك.';

  @override
  String get playlistsRowSortOrderDescription =>
      'فرز صفوف قوائم التشغيل بترتيب تصاعدي أو تنازلي.';

  @override
  String get playlistsRowShowEpisodes => 'إظهار الحلقات الفردية';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'توسيع المسلسلات التلفزيونية لعرض كل حلقة على حدة.';

  @override
  String get displayAudioRows => 'عرض صفوف الصوتيات';

  @override
  String get displayAudioRowsSubtitle => 'إظهار صفوف الصوت في أقسام الرئيسية.';

  @override
  String get audioRowsSorting => 'فرز صفوف الصوت';

  @override
  String get audioRowsSortingDescription =>
      'فرز صفوف الصوت حسب تاريخ الإضافة، وتاريخ الإصدار، والترتيب الأبجدي، وغير ذلك.';

  @override
  String get audioRowsSortOrderDescription =>
      'فرز صفوف الصوت بترتيب تصاعدي أو تنازلي.';

  @override
  String get sorting => 'الفرز';

  @override
  String get imdbRowsSorting => 'فرز صفوف IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'فرز صفوف IMDb حسب الاسم وتاريخ الإصدار والتقييم والمزيد.';

  @override
  String get imdbRowsSortOrderDescription =>
      'فرز صفوف IMDb بترتيب تصاعدي أو تنازلي.';

  @override
  String get tmdbRowsSorting => 'فرز صفوف TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'فرز صفوف TMDB حسب الاسم وتاريخ الإصدار والتقييم والمزيد.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'فرز صفوف TMDB بترتيب تصاعدي أو تنازلي.';

  @override
  String get seerrRowsSorting => 'فرز صفوف Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'فرز صفوف Seerr حسب الاسم وتاريخ الإصدار والتقييم والمزيد.';

  @override
  String get seerrRowsSortOrderDescription =>
      'فرز صفوف Seerr بترتيب تصاعدي أو تنازلي.';

  @override
  String get externalRowSortDefault => 'الافتراضي (ترتيب القائمة)';

  @override
  String get externalRowSortName => 'الاسم';

  @override
  String get externalRowSortReleaseDate => 'تاريخ الإصدار';

  @override
  String get externalRowSortRating => 'التقييم';

  @override
  String get externalRowSortPopularity => 'الشعبية';

  @override
  String get externalRowSortShuffle => 'تشغيل عشوائي';

  @override
  String get audioPlaylists => 'قوائم التشغيل الصوتية';

  @override
  String get appearance => 'المظهر';

  @override
  String get layout => 'التخطيط';

  @override
  String get theme => 'السمة';

  @override
  String get keyboard => 'لوحة المفاتيح';

  @override
  String get navButtons => 'الأزرار';

  @override
  String get rendering => 'التصيير';

  @override
  String get mpvConfiguration => 'تهيئة MPV';

  @override
  String get cardSize => 'حجم البطاقة';

  @override
  String get externalPlayerApp => 'تطبيق المشغل الخارجي';

  @override
  String get externalPlayerAppDescription =>
      'عيّن مشغّلًا خارجيًا لتفعيل خيار التشغيل بالضغط المطوّل';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'إظهار قائمة اختيار التطبيق عند بدء التشغيل.';

  @override
  String get loadingInstalledPlayers => 'جارٍ تحميل المشغلات المثبتة...';

  @override
  String get connection => 'الاتصال';

  @override
  String get locallyDecodedCodecs => 'الصيغ التي يُفك ترميزها محليًا';

  @override
  String get transcodeTargetCodecs => 'الصيغ المستهدفة لتحويل الترميز';

  @override
  String get passthrough => 'تمرير مباشر';

  @override
  String get supportedOnThisDevice => 'مدعوم على هذا الجهاز';

  @override
  String get notSupportedOnThisDevice => 'غير مدعوم على هذا الجهاز';

  @override
  String get mediaPlayerBehavior => 'سلوك مشغل الوسائط';

  @override
  String get playbackEnhancements => 'تحسينات التشغيل';

  @override
  String get alwaysOn => 'مفعّل دائمًا.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'عرض «التالي» بدلًا من «تخطي شارة النهاية»';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'إظهار بطاقة «التالي» بدلًا من زر «تخطي شارة النهاية».';

  @override
  String get playerRouting => 'توجيه المشغل';

  @override
  String get preferSoftwareDecoders => 'تفضيل مفككات الترميز البرمجية';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'استخدم FFmpeg (للصوت) وlibgav1 (لـ AV1) قبل اللجوء إلى فك الترميز بالأجهزة. عطّل هذا الخيار إذا توقف التمرير المباشر للصوت عبر HDMI.';

  @override
  String get hevcSoftwareDirectPlay =>
      'التشغيل المباشر لـ HEVC (فك الترميز بالبرمجيات)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'تشغيل HEVC بدقة تصل إلى 1080p من الملف الأصلي بدلًا من تحويل ترميزه على الخادم. يفك جهاز Apple TV هذا ترميزه برمجيًا، لذا قد يتقطع تشغيل الملفات الثقيلة بعمق 10 بت أو ذات معدل البت المرتفع.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'التشغيل المباشر لـ AV1 بدقة 4K (فك الترميز بالبرمجيات)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'تشغيل AV1 بدقة أعلى من 1080p، بما في ذلك HDR10، من الملف الأصلي بدلًا من تحويل ترميزه على الخادم. يفك هذا الجهاز ترميز AV1 برمجيًا، لذا قد يتقطع تشغيل ملفات 4K الثقيلة أو ذات معدل البت المرتفع.';

  @override
  String get cadenceSlowdown => 'تشغيل سلس بمعدل 24 FPS على تلفاز 60 هرتز';

  @override
  String get cadenceSlowdownSubtitle =>
      'عند إيقاف مطابقة معدل الإطارات، يُشغَّل فيديو 24 FPS بسرعة أقل بنسبة 0.1% ليتوافق مع التلفاز دون فقدان إطارات. لا يُستخدم هذا الخيار عند التمرير المباشر للصوت إلى جهاز استقبال.';

  @override
  String get upscaleLowResolutionVideo => 'رفع دقة الفيديو الأقل من 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'يزيد من وضوح فيديو SD و720p ليناسب شاشتك. يتطلب iOS أو tvOS أو macOS 26 ويستهلك طاقة أكبر. يستمر تشغيل HDR وDolby Vision كالمعتاد.';

  @override
  String get upscaleFullHdVideo => 'رفع دقة فيديو 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'يزيد من وضوح فيديو 1080p على الشاشات ذات الدقة الأعلى من 1080p، مثل تلفاز 4K. يتطلب iOS أو tvOS أو macOS 26 ويستهلك طاقة أكبر. أما على Apple TV، فيُشغَّل Dolby Atmos ضمن Dolby Digital Plus بصوت محيطي عادي.';

  @override
  String get upscaleAnimationLineArt => 'رفع دقة الأنمي بتقنية الرسوم الخطية';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'يستخدم معالج رفع دقة مخصصًا للرسوم الخطية مع أعمال الرسوم المتحركة وأي محتوى ضمن تصنيف الأنمي، بدقة تصل إلى 1080p. يتطلب iOS أو tvOS أو macOS 26 ويستهلك طاقة أكبر.';

  @override
  String get hdrToneMapping => 'تخطيط الدرجات اللونية لـ HDR';

  @override
  String get hdrToneMappingDescription =>
      'اضبط هذا الخيار على أقصى سطوع لشاشتك، فيتولى Moonfin، بدلًا من الشاشة، تخطيط الدرجات اللونية لأعمال HDR10 ذات السطوع الأعلى لتتوافق معه. يتطلب tvOS أو macOS 26. يستمر تشغيل Dolby Vision وHDR10+ كالمعتاد. أما على Apple TV، فيُشغَّل Dolby Atmos ضمن Dolby Digital Plus بصوت محيطي عادي.';

  @override
  String get binauralHeadphones => 'صوت ثنائي الأذن لسماعات الرأس';

  @override
  String get binauralHeadphonesSubtitle =>
      'يُشغّل صوت 5.1 و7.1 بنمط ستيريو ثلاثي الأبعاد، لتشعر بالصوت المحيطي من حولك. يُستخدم فقط عند توصيل سماعات الرأس.';

  @override
  String get atmosSpeakerLayout => 'توزيع سماعات Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'يحافظ على Dolby Atmos في الفيديوهات التي يفك Apple TV ترميزها بنفسه، مثل AV1. اختر توزيع السماعات الخاص بجهاز الاستقبال أو شريط الصوت، أو اترك الخيار متوقفًا إذا لم يدعم Atmos.';

  @override
  String get loudnessTarget => 'علو الصوت المستهدف';

  @override
  String get loudnessTargetDescription =>
      'يرفع صوت الأفلام والمسلسلات ذات المزج الصوتي المنخفض إلى مستوى متوازن، ولا يخفض أي صوت أبدًا. أثناء تفعيله، يُشغَّل Atmos بصوت محيطي عادي ويتوقف التمرير المباشر.';

  @override
  String get loudnessTargetStandard => 'قياسي (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'مرتفع (-16 LUFS)';

  @override
  String get bufferAhead => 'التخزين المؤقت المسبق';

  @override
  String get bufferAheadDescription =>
      'مقدار ما يُحمَّل مسبقًا من الفيديو أثناء التشغيل. تفيد القيمة الأعلى عند ضعف الاتصال، لكنها تستهلك مساحة تخزين أكبر. لا يتأثر البث التلفزيوني المباشر ولا الفيديوهات المحوَّل ترميزها.';

  @override
  String get bufferAheadWholeVideo => 'الفيديو بالكامل';

  @override
  String get cadenceTipTitle => 'تفعيل مطابقة معدل الإطارات';

  @override
  String get cadenceTipMessage =>
      'لا يمكن تشغيل هذا الفيديو بسلاسة بمعدل التحديث الحالي لتلفازك. على جهاز Apple TV، افتح الإعدادات > الفيديو والصوت > مطابقة المحتوى، ثم فعّل مطابقة معدل الإطارات.';

  @override
  String get cadenceTipSlowdownHint =>
      'أو فعّل خيار «تشغيل سلس بمعدل 24 FPS على تلفاز 60 هرتز» في Moonfin ضمن التشغيل > الجودة وفك الترميز.';

  @override
  String get useExternalPlayer => 'استخدام المشغل الخارجي دائمًا';

  @override
  String get useExternalPlayerSubtitle =>
      'تشغيل الفيديو في التطبيق الخارجي المحدد على Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'البث التلفزيوني المباشر فقط';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'استخدام المشغل الخارجي للبث التلفزيوني المباشر وإبقاء بقية المحتوى في المشغل المدمج.';

  @override
  String get automaticQueuing => 'الإضافة التلقائية إلى قائمة الانتظار';

  @override
  String get preferSdhSubtitles => 'تفضيل ترجمات SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'إعطاء الأولوية لمسارات ترجمة SDH/CC عند التحديد التلقائي.';

  @override
  String get preferTextSubtitles => 'تفضيل الترجمات النصية';

  @override
  String get preferTextSubtitlesSubtitle =>
      'إعطاء الأولوية للترجمات النصية (SRT وVTT) على الصيغ القائمة على الصور (PGS وVobSub).';

  @override
  String get preferExternalSubtitles => 'تفضيل الترجمات الخارجية';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'إعطاء الأولوية لملفات الترجمة الخارجية على المسارات المدمجة.';

  @override
  String get rewindSubtitles => 'الترجمة عند الترجيع القصير';

  @override
  String get rewindSubtitlesDescription =>
      'إذا كانت الترجمة غير مفعّلة، تظهر عند الترجيع 30 ثانية أو أقل حتى يعود التشغيل إلى موضعه السابق.';

  @override
  String get quickSubtitleToggle => 'تبديل الترجمة السريع';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'اضغط للأعلى عندما تكون عناصر التحكم مخفية، أو اضغط ضغطة قصيرة على زر CC في جهاز التحكم لتشغيل الترجمة أو إيقافها. اضغط مطوّلًا على زر CC لاختيار مسار.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'انقر على زر الترجمة لتشغيلها أو إيقافها. اضغط عليه مطوّلًا لاختيار مسار.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'اضغط على المفتاح C أو انقر على زر الترجمة لتشغيلها أو إيقافها. اضغط مطوّلًا على الزر لاختيار مسار.';

  @override
  String get quickSubtitleToggleToast => 'إشعار تبديل الترجمة';

  @override
  String get quickSubtitleToggleToastDescription =>
      'إظهار إشعار موجز عند التبديل السريع للترجمة.';

  @override
  String get playerSubtitlesOff => 'الترجمة: إيقاف';

  @override
  String playerSubtitlesOn(String track) {
    return 'الترجمة: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'لا تتوفر ترجمة';

  @override
  String get webDiagnostics => 'تشخيص الويب';

  @override
  String get webDiagnosticsTitle => 'تشخيص الويب في Moonfin';

  @override
  String get webDiagnosticsIntro =>
      'استخدم هذه الصفحة لتشخيص مشكلات اتصال المتصفح (CORS والمحتوى المختلط وإعدادات الاكتشاف).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'اكتُشِف فشل بسبب المحتوى المختلط';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'اكتُشِف فشل في CORS أو الطلب المسبق';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'اكتشف Moonfin صفحة HTTPS تحاول الاتصال بعنوان URL لخادم HTTP. تحظر المتصفحات هذا الطلب قبل وصوله إلى خادمك.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'اكتشف Moonfin فشل طلب على مستوى المتصفح، يحدث عادةً بسبب غياب ترويسات CORS أو الطلب المسبق في خادم الوسائط.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'عنوان URL المستهدف: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'التفاصيل: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'سياق وقت التشغيل الحالي';

  @override
  String get webDiagnosticsOrigin => 'الأصل';

  @override
  String get webDiagnosticsScheme => 'المخطط';

  @override
  String get webDiagnosticsPluginMode => 'وضع المكوّن الإضافي';

  @override
  String get webDiagnosticsWebRtcScan => 'فحص WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'عنوان URL المفروض للخادم';

  @override
  String get webDiagnosticsDefaultServerUrl => 'عنوان URL الافتراضي للخادم';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'عنوان URL لوكيل الاكتشاف';

  @override
  String get notConfigured => 'غير مهيّأ';

  @override
  String get webDiagnosticsMixedContent => 'المحتوى المختلط';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'حُمِّلت هذه الصفحة عبر HTTPS، لكن عنوان URL واحدًا أو أكثر من العناوين المهيّأة يستخدم HTTP. تحظر المتصفحات اتصال صفحات HTTPS بواجهات API عبر HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'الحل: وفّر الوصول إلى خادم الوسائط أو نقطة نهاية الوكيل عبر HTTPS، أو حمّل Moonfin عبر HTTP على الشبكات المحلية الموثوقة فقط.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'لم تُكتشف أي تهيئة واضحة للمحتوى المختلط في إعدادات وقت التشغيل الحالية.';

  @override
  String get webDiagnosticsCorsChecklist => 'قائمة التحقق من CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• السماح بأصل المتصفح في Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• تضمين Authorization وX-Emby-Authorization وX-Emby-Token في Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• إتاحة Content-Range وAccept-Ranges لدعم البث والتقديم والترجيع.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• إرجاع الرمز 204 استجابةً لطلبات OPTIONS المسبقة.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'مثال على مقتطف ترويسات (بنمط nginx)';

  @override
  String get note => 'ملاحظة';

  @override
  String get webDiagnosticsNonWebNote =>
      'مسار التشخيص هذا مخصص لإصدارات الويب. إذا ظهرت لك هذه الصفحة على منصة أخرى، فقد لا تنطبق هذه الفحوصات.';

  @override
  String get backToServerSelect => 'العودة إلى اختيار الخادم';

  @override
  String get signOutAllUsers => 'تسجيل الخروج لجميع المستخدمين';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'إذن الميكروفون مرفوض نهائيًا. فعّله من إعدادات النظام.';

  @override
  String get voiceSearchPermissionRequired =>
      'يتطلب البحث الصوتي إذن الميكروفون.';

  @override
  String get voiceSearchNoMatch => 'تعذّر فهم ما قلته. حاول مرة أخرى.';

  @override
  String get voiceSearchNoSpeechDetected => 'لم يُرصد أي كلام.';

  @override
  String get voiceSearchMicrophoneError => 'خطأ في الميكروفون.';

  @override
  String get voiceSearchNeedsInternet =>
      'يتطلب البحث الصوتي اتصالًا بالإنترنت.';

  @override
  String get voiceSearchServiceBusy => 'الخدمة الصوتية مشغولة. حاول مرة أخرى.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'إذن الميكروفون مرفوض نهائيًا.';

  @override
  String get microphonePermissionDenied => 'إذن الميكروفون مرفوض.';

  @override
  String get speechRecognitionUnavailable =>
      'التعرّف على الكلام غير متاح على هذا الجهاز.';

  @override
  String get openIosRoutePicker => 'فتح منتقي مسار البث في iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'منتقي مسار البث عبر AirPlay غير متاح على هذا الجهاز.';

  @override
  String get videos => 'فيديوهات';

  @override
  String get programs => 'البرامج';

  @override
  String get songs => 'الأغاني';

  @override
  String get photoAlbums => 'ألبومات الصور';

  @override
  String get photos => 'الصور';

  @override
  String get people => 'الأشخاص';

  @override
  String get recentlyReleasedEpisodes => 'الحلقات الصادرة مؤخرًا';

  @override
  String get watchAgain => 'شاهد مرة أخرى';

  @override
  String get guestAppearances => 'الظهور كضيف';

  @override
  String get appearancesSeerr => 'المشاركات (Seerr)';

  @override
  String get crewContributionsSeerr => 'مساهمات طاقم العمل (Seerr)';

  @override
  String get personWebsite => 'الموقع الرسمي';

  @override
  String get watchWithGroup => 'مشاهدة جماعية';

  @override
  String get watchPartyGroupSubtitles => 'الترجمة للجميع';

  @override
  String get watchPartyOwnSubtitles => 'اختيار كل شخص';

  @override
  String get watchPartyLobby => 'في غرفة الانتظار';

  @override
  String get watchPartyUpNextLabel => 'التالي';

  @override
  String get watchPartyRoomSettings => 'إعدادات الغرفة';

  @override
  String get watchPartyCodeOrLink => 'رمز الغرفة أو رابط الدعوة';

  @override
  String get watchPartyCopyInvite => 'نسخ رابط الدعوة';

  @override
  String get watchPartyInviteCopied => 'تم نسخ رابط الدعوة';

  @override
  String get watchPartyLetEveryoneVote => 'السماح للجميع بالتصويت على الأفلام';

  @override
  String get watchPartyVoteHelp =>
      'أضف أفلامًا ليصوّت عليها الجميع، ثم شغّل الفيلم الذي تريده. أما حلقات المسلسلات فتبقى من اختيارك.';

  @override
  String get watchPartyGuestVoteHelp =>
      'صوّت لما ترغب في مشاهدته. سيشغّل المضيف أحد الخيارات.';

  @override
  String get watchPartySearchMovies => 'البحث عن أفلام';

  @override
  String get watchPartyNoSuggestions => 'لا توجد أفلام للتصويت عليها بعد.';

  @override
  String get watchPartySuggested => 'أُضيف إلى تصويت حفلة المشاهدة';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صوت',
      many: '$count صوتًا',
      few: '$count أصوات',
      two: 'صوتان',
      one: 'صوت واحد',
      zero: 'لا توجد أصوات',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'حفلة مشاهدة';

  @override
  String get watchPartyUnavailable => 'لا يدعم هذا الخادم ميزة حفلة المشاهدة.';

  @override
  String get watchPartyRoomCode => 'رمز الغرفة';

  @override
  String get watchPartyStart => 'بدء حفلة مشاهدة';

  @override
  String get watchPartyPickTitle =>
      'افتح أي عمل واختر «المشاهدة مع المجموعة» لتحديد ما سيشاهده الجميع.';

  @override
  String get watchPartyWaitingForHost =>
      'في انتظار أن يختار المضيف ما ستشاهدونه.';

  @override
  String get watchPartyShareCode =>
      'يمكن للآخرين الانضمام بهذا الرمز من شاشة حفلة المشاهدة.';

  @override
  String get watchPartyReconnecting => 'تجري إعادة الاتصال...';

  @override
  String get watchPartyOffline => 'غير متصل';

  @override
  String get watchPartyStartForEveryone => 'البدء للجميع';

  @override
  String watchPartyResumeAt(String time) {
    return 'استئناف من $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'التشغيل من البداية';

  @override
  String watchPartyResumeWhere(String name) {
    return 'النقطة التي توقّف عندها $name، وهي الأقرب إلى البداية بين الجميع.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'أقرب نقطة إلى البداية وصل إليها أي شخص هنا.';

  @override
  String get watchPartyResumeYours =>
      'من حيث توقّفت. سيبدأ الجميع من هذه النقطة.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لم يبدأ $count شخص مشاهدته بعد.',
      many: 'لم يبدأ $count شخصًا مشاهدته بعد.',
      few: 'لم يبدأ $count أشخاص مشاهدته بعد.',
      two: 'لم يبدأ شخصان مشاهدته بعد.',
      one: 'لم يبدأ شخص واحد مشاهدته بعد.',
      zero: 'بدأ الجميع مشاهدته بالفعل.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'العودة إلى غرفة الانتظار';

  @override
  String get watchPartyGuestsCanPause =>
      'السماح للضيوف بالتشغيل والإيقاف المؤقت';

  @override
  String get watchPartyEnd => 'إنهاء للجميع';

  @override
  String get watchPartyEnded => 'انتهت حفلة المشاهدة.';

  @override
  String get watchPartyStaged => 'تم الاختيار لحفلة المشاهدة';

  @override
  String watchPartyUpNext(String title) {
    return 'التالي: $title';
  }

  @override
  String get watchParties => 'حفلات المشاهدة';

  @override
  String get watchPartyStartWith => 'بدء الحفلات باستخدام';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'دردشة وتفاعلات وتصويت. تعمل عبر Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'الميزة المدمجة في Jellyfin. يمكن للأصدقاء عبر تطبيقات Jellyfin الأخرى الانضمام.';

  @override
  String get watchPartyServiceNote =>
      'يمكنك الانضمام إلى غرف من كلا النوعين. يحدد هذا الخيار نوع الغرفة التي تبدؤها فقط.';

  @override
  String get watchPartyDuringParty => 'أثناء الحفلة';

  @override
  String get watchPartyChatOverlay => 'إظهار الدردشة فوق الفيديو';

  @override
  String get watchPartyChatOverlaySubtitle => 'تظهر الرسائل الجديدة لبضع ثوانٍ';

  @override
  String get watchPartyAlerts => 'تنبيهات الحفلة';

  @override
  String get watchPartyAlertsSubtitle =>
      'تنبيهي عندما يبدأ شخص ما حفلة على هذا الخادم';

  @override
  String get watchPartyJoinWithCode => 'الانضمام برمز';

  @override
  String get watchPartyOnThisServer => 'على هذا الخادم';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count على هذا الخادم';
  }

  @override
  String get watchPartyRoomsHint =>
      'تحتاج إلى صلاحية الوصول إلى العنصر للانضمام. تُغلق الغرفة عند مغادرة آخر شخص فيها.';

  @override
  String get watchPartyRoomsEmpty =>
      'تظهر هنا الحفلات التي يمكنك مشاهدتها. هل لديك رمز من شخص ما؟ اختر «الانضمام برمز».';

  @override
  String get watchPartyPasteHint =>
      'يمكنك أيضًا لصق رابط الدعوة هنا. على الهاتف، يفتح الرابط الحفلة في Moonfin مباشرةً.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يشاهدون',
      many: '$count يشاهدون',
      few: '$count يشاهدون',
      two: 'شخصان يشاهدان',
      one: 'شخص واحد يشاهد',
      zero: 'لا يشاهد أحد',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'حفلة $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'التحكم للجميع';

  @override
  String get watchPartyVotingNow => 'جارٍ التصويت لاختيار المحتوى';

  @override
  String get watchPartyNeedsMoonbase =>
      'تتطلب حفلات المشاهدة وجود Moonbase على هذا الخادم';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'اطلب من مدير الخادم تثبيت المكوّن الإضافي Moonbase. أما على Jellyfin، فيظل SyncPlay يعمل من دونه.';

  @override
  String get watchPartyWrongPin => 'رمز PIN غير صحيح. حاول مرة أخرى.';

  @override
  String get watchPartyTooManyTries => 'محاولات كثيرة جدًا. انتظر دقيقة واحدة.';

  @override
  String get watchPartyFull => 'حفلة المشاهدة مكتملة العدد.';

  @override
  String get watchPartyNoSuchCode => 'لا توجد غرفة بهذا الرمز.';

  @override
  String get watchPartyNoAccess => 'ليس لديك صلاحية الوصول إلى ما يشاهدونه.';

  @override
  String get watchPartyRemoved => 'أزالك المضيف من حفلة المشاهدة.';

  @override
  String get watchPartyYours => 'حفلة المشاهدة الخاصة بك';

  @override
  String get watchPartyInviteHint =>
      'ألصقه في أي محادثة. يفتح صفحة على هذا الخادم تتضمن زر «فتح في Moonfin».';

  @override
  String get watchPartySendInvite => 'إرسال الدعوة';

  @override
  String get watchPartyScanInvite =>
      'امسح الرمز بهاتفك للحصول على رابط الدعوة، ثم أرسله من هناك. أو شارك الرمز فقط.';

  @override
  String get watchPartyStartsTogether =>
      'ينتظر التشغيل مشغّلات الجميع لمدة 10 ثوانٍ بحد أقصى، ثم يبدأ العد التنازلي: 3، 2، 1.';

  @override
  String get watchPartyStatusInSync => 'متزامن';

  @override
  String get watchPartyStatusCatchingUp => 'جارٍ اللحاق بالتشغيل';

  @override
  String get watchPartyStatusBuffering => 'التخزين المؤقت';

  @override
  String get watchPartyStatusNotWatching => 'لا يشاهد';

  @override
  String get watchPartyStatusReady => 'جاهز';

  @override
  String get watchPartyStatusJoining => 'جارٍ الانضمام';

  @override
  String get watchPartyHost => 'المضيف';

  @override
  String watchPartyWaitingFor(String name) {
    return 'في انتظار مشغّل $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بانتظار $count مشغّل',
      many: 'بانتظار $count مشغّلًا',
      few: 'بانتظار $count مشغّلات',
      two: 'بانتظار مشغّلَين',
      one: 'بانتظار مشغّل واحد',
      zero: 'لا ننتظر أي مشغّل',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'سيبدأ على أي حال خلال $seconds ث';
  }

  @override
  String get watchPartyStartingTogether => 'البدء معًا';

  @override
  String watchPartyToastPaused(String name) {
    return 'أوقف $name التشغيل مؤقتًا';
  }

  @override
  String watchPartyToastResumed(String name) {
    return 'استأنف $name التشغيل';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return 'انتقل $name إلى $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return 'انضم $name';
  }

  @override
  String watchPartyToastLeft(String name) {
    return 'غادر $name';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return 'بدّل $name التشغيل إلى $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'أصبحت المضيف الآن';

  @override
  String watchPartyToastNewHost(String name) {
    return 'أصبح $name المضيف الآن';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'يمكن للجميع التحكم في التشغيل الآن';

  @override
  String get watchPartyToastHostControls => 'يتحكم المضيف وحده في التشغيل الآن';

  @override
  String get watchPartyOnlyHostControls => 'يمكن للمضيف فقط التحكم في التشغيل.';

  @override
  String get watchPartyToastReconnecting =>
      'تجري إعادة الاتصال بحفلة المشاهدة...';

  @override
  String get watchPartyToastReconnected => 'في حفلة المشاهدة مجددًا';

  @override
  String watchPartyToastEnded(String name) {
    return 'أنهى $name الحفلة';
  }

  @override
  String get watchPartyChat => 'الدردشة';

  @override
  String get watchPartySendToParty => 'إرسال إلى الحفلة';

  @override
  String get watchPartyBackToClose => 'رجوع للإغلاق';

  @override
  String get watchPartyType => 'كتابة';

  @override
  String get watchPartyReplyHaha => 'هاها';

  @override
  String get watchPartyReplyNoWay => 'مستحيل';

  @override
  String get watchPartyReplyPausePlease => 'إيقاف مؤقت من فضلك';

  @override
  String get watchPartyReplyBrb => 'سأعود حالًا';

  @override
  String get watchPartyReplyAgain => 'مرة أخرى!';

  @override
  String get watchPartyReactionLove => 'أحببته';

  @override
  String get watchPartyReactionHaha => 'هاها';

  @override
  String get watchPartyReactionWow => 'مذهل';

  @override
  String get watchPartyReactionSad => 'حزين';

  @override
  String get watchPartyReactionFire => 'نار';

  @override
  String get watchPartyReactionPopcorn => 'فشار';

  @override
  String get watchPartyMakeHost => 'تعيين كمضيف';

  @override
  String get watchPartyEveryoneControls => 'يمكن للجميع التحكم في التشغيل';

  @override
  String get watchPartyEveryoneControlsHint =>
      'يمكن لأي شخص التشغيل والإيقاف المؤقت والتخطي';

  @override
  String get watchPartyRoomPin => 'رمز PIN للغرفة';

  @override
  String get watchPartyRoomPinHint => 'طلب رمز PIN قبل انضمام أي شخص';

  @override
  String get watchPartyPinDigits => 'من 4 إلى 8 أرقام';

  @override
  String get watchPartyLeave => 'مغادرة';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'مغادرة · الاستضافة لـ $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return 'بدأ $name حفلة مشاهدة';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count شخص في قاعة الانتظار',
      many: '$title · $count شخصًا في قاعة الانتظار',
      few: '$title · $count أشخاص في قاعة الانتظار',
      two: '$title · شخصان في قاعة الانتظار',
      one: '$title · شخص واحد في قاعة الانتظار',
      zero: '$title · لا يوجد أحد في قاعة الانتظار',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome => 'في صدارة حفلات المشاهدة على الرئيسية';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'هذه الدعوة مخصصة لخادم لم تضفه بعد ($address). أضفه وسجّل الدخول للانضمام.';
  }

  @override
  String get disk => 'القرص';

  @override
  String get openInBrowser => 'فتح في المتصفح';

  @override
  String get achievementBadges => 'شارات الإنجازات';

  @override
  String get achievementBadgesSubtitle =>
      'الشارات والرتب والمهام المكتسبة مما تشاهده';

  @override
  String get achievementsBadges => 'الشارات';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return 'الشارات: $unlocked من $total';
  }

  @override
  String get achievementsUnlockToasts => 'إشعارات فتح الشارات';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'إظهار إشعار عند الحصول على شارة';

  @override
  String get achievementsUnlockedNotification => 'تم تحقيق إنجاز';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فُتح $count إنجاز',
      many: 'فُتح $count إنجازًا',
      few: 'فُتحت $count إنجازات',
      two: 'فُتح إنجازان',
      one: 'فُتح إنجاز واحد',
      zero: 'لم يُفتح أي إنجاز',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count أخرى';
  }

  @override
  String get achievementsQuests => 'المهام';

  @override
  String achievementsQuestCount(int count) {
    return 'مكتمل: $count';
  }

  @override
  String get achievementsLeaderboard => 'لوحة المتصدرين';

  @override
  String get achievementsLeaderboardSubtitle =>
      'مقارنة إحصاءاتك بالمستخدمين الآخرين على هذا الخادم';

  @override
  String get achievementsRecap => 'ملخص';

  @override
  String get achievementsRecapSubtitle => 'ما شاهدته مؤخرًا';

  @override
  String get achievementsLibraryCompletion => 'اكتمال المكتبة';

  @override
  String achievementsLibraryCount(int count) {
    return 'المكتبات: $count';
  }

  @override
  String achievementsScore(int score) {
    return '$score نقطة';
  }

  @override
  String get achievementsScoreLabel => 'النقاط';

  @override
  String get achievementsTopRank => 'وصلت إلى أعلى رتبة';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points نقطة للوصول إلى $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'أيام السلسلة المتواصلة: $days';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'الأفضل (بالأيام): $days';
  }

  @override
  String get achievementsShowcase => 'العرض المميز';

  @override
  String get achievementsUnlocked => 'مفتوح';

  @override
  String get achievementsLocked => 'مقفل';

  @override
  String get achievementsNothingHere => 'لا يوجد شيء هنا بعد.';

  @override
  String get achievementsHiddenBadge => 'إنجاز مخفي';

  @override
  String achievementsUnlockedOn(String date) {
    return 'تم الفتح في $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points نقطة';
  }

  @override
  String get achievementsDailyQuests => 'يومية';

  @override
  String get achievementsWeeklyQuests => 'أسبوعية';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'تبديل المهام اليومية';

  @override
  String get achievementsRerollWeekly => 'تبديل المهام الأسبوعية';

  @override
  String get achievementsRerollOffer => 'تبديل هذه المجموعة بأخرى';

  @override
  String get achievementsRerollSpentDaily =>
      'استُخدِم اليوم، ويتجدد عند منتصف الليل بتوقيت UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'استُخدِم هذا الأسبوع، ويتجدد يوم الإثنين بتوقيت UTC';

  @override
  String get achievementsRerollConfirm => 'هل تريد تبديل هذه المهام؟';

  @override
  String get achievementsRerollConfirmBody =>
      'تحصل على فرصة تبديل واحدة يوميًا وأخرى أسبوعيًا، وسيستهلك هذا الإجراء إحداها.';

  @override
  String get achievementsRerollFailed => 'تعذّر استبدال تلك المهام.';

  @override
  String get achievementsSuggested => 'عناصر مقترحة للمشاهدة';

  @override
  String get achievementsNoSuggestions => 'لا توجد اقتراحات لهذه الشارة.';

  @override
  String get achievementsProgressLabel => 'التقدم';

  @override
  String get achievementsLoadout => 'التجهيزات';

  @override
  String get achievementsLoadoutSubtitle =>
      'النقاط المتاحة للإنفاق والتعزيزات التي لديك';

  @override
  String get achievementsAppearance => 'المظهر';

  @override
  String get achievementsAppearanceSubtitle =>
      'الصورة الرمزية واللقب في ملفك الشخصي';

  @override
  String get achievementsAvatars => 'الصور الرمزية';

  @override
  String get achievementsTitles => 'الألقاب';

  @override
  String get achievementsEquipped => 'مُجهَّز';

  @override
  String get achievementsOwned => 'مملوك';

  @override
  String achievementsEarnedAt(int score) {
    return 'تُكتسب عند بلوغ $score من النقاط الإجمالية';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'لا يوفر هذا الخادم صورًا رمزية أو ألقابًا لاستخدامها.';

  @override
  String get achievementsAppearanceFailed => 'تعذّر تغيير مظهر الملف الشخصي.';

  @override
  String get achievementsPowerUps => 'المعزّزات';

  @override
  String get achievementsStats => 'الإحصاءات';

  @override
  String get achievementsStatsSubtitle => 'أرقامك القياسية وحالة الخادم';

  @override
  String get achievementsStatsWatched => 'مُشاهَد';

  @override
  String get achievementsStatsBests => 'الأرقام القياسية';

  @override
  String get achievementsStatsHabits => 'العادات';

  @override
  String get achievementsStatsVariety => 'التنوع';

  @override
  String get achievementsStatsServer => 'هذا الخادم';

  @override
  String get achievementsStatsClock => 'أوقات مشاهدتك';

  @override
  String get achievementsStatItems => 'العناصر المُشاهَدة';

  @override
  String get achievementsStatMovies => 'الأفلام المُشاهَدة';

  @override
  String get achievementsStatSeries => 'المسلسلات المكتملة';

  @override
  String get achievementsStatHours => 'ساعات المشاهدة';

  @override
  String get achievementsStatDays => 'أيام المشاهدة';

  @override
  String get achievementsStatRewatches => 'مرات إعادة المشاهدة';

  @override
  String get achievementsStatBestWatchStreak => 'أفضل سلسلة متواصلة للمشاهدة';

  @override
  String get achievementsStatBestLoginStreak =>
      'أفضل سلسلة متواصلة لتسجيل الدخول';

  @override
  String get achievementsStatMostEpisodes => 'أكبر عدد من الحلقات في يوم واحد';

  @override
  String get achievementsStatMostMovies => 'أكبر عدد من الأفلام في يوم واحد';

  @override
  String get achievementsStatLongestItem => 'أطول عنصر منفرد';

  @override
  String get achievementsStatBestCombo => 'أفضل تتابع';

  @override
  String get achievementsStatLateNight => 'جلسات آخر الليل';

  @override
  String get achievementsStatEarlyMorning => 'جلسات الصباح الباكر';

  @override
  String get achievementsStatWeekend => 'جلسات عطلة نهاية الأسبوع';

  @override
  String get achievementsStatDaysSignedIn => 'أيام تسجيل الدخول';

  @override
  String get achievementsStatLibraries => 'المكتبات التي زرتها';

  @override
  String get achievementsStatGenres => 'التصنيفات المُشاهَدة';

  @override
  String get achievementsStatDecades => 'عقود الأعمال المُشاهَدة';

  @override
  String get achievementsStatCountries => 'دول الأعمال المُشاهَدة';

  @override
  String get achievementsStatLanguages => 'لغات الأعمال المُشاهَدة';

  @override
  String get achievementsStatUsers => 'المستخدمون';

  @override
  String get achievementsStatBadgesUnlocked => 'الشارات المحققة';

  @override
  String get achievementsStatScoreEarned => 'النقاط المكتسبة';

  @override
  String get achievementsStatCommonBadge => 'الشارة الأكثر شيوعًا';

  @override
  String get achievementsActivity => 'النشاط';

  @override
  String get achievementsActivitySubtitle => 'ما فُتح على الخادم مؤخرًا';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return 'حقّق $user شارة $badge';
  }

  @override
  String get achievementsShop => 'المتجر';

  @override
  String get achievementsShopSubtitle => 'إنفاق النقاط على مزيد من التعزيزات';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'لا يوجد شيء للبيع حاليًا.';

  @override
  String get achievementsBuyConfirm => 'هل تريد شراء هذا؟';

  @override
  String get achievementsBuyConfirmBody => 'يُخصم مباشرةً من رصيد نقاطك.';

  @override
  String get achievementsBuyFailed => 'تعذّر شراء هذا العنصر.';

  @override
  String get achievementsScoreBank => 'رصيد النقاط';

  @override
  String get achievementsBoost => 'تعزيز نقاط الخبرة (XP)';

  @override
  String get achievementsBoostBody =>
      'يضاعف النقاط لمدة ساعة. عند استخدامه مجددًا، تبدأ الساعة من جديد.';

  @override
  String get achievementsDoubleCredit => 'احتساب مضاعف';

  @override
  String get achievementsDoubleCreditBody =>
      'يُحتسب العنصر التالي الذي تُنهيه مرتين ضمن شارات الإنجازات.';

  @override
  String get achievementsStreakFreeze => 'تجميد السلسلة المتواصلة';

  @override
  String get achievementsStreakFreezeBody =>
      'يعوّض يومًا واحدًا فائتًا. يمكن الاحتفاظ بواحد فقط.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لديك $count',
      many: 'لديك $count',
      few: 'لديك $count',
      two: 'لديك اثنان',
      one: 'لديك واحد',
      zero: 'لا يوجد لديك',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'نشط الآن';

  @override
  String get achievementsUsePowerUp => 'هل تريد استخدام هذا المعزّز؟';

  @override
  String get achievementsUsePowerUpBody => 'يُخصم فور تأكيدك.';

  @override
  String get achievementsPowerUpFailed => 'تعذّر استخدام هذا المعزّز.';

  @override
  String get achievementsHours => 'ساعات';

  @override
  String get achievementsStreak => 'سلسلة متواصلة';

  @override
  String get achievementsPeriodWeek => 'أسبوع';

  @override
  String get achievementsPeriodMonth => 'شهر';

  @override
  String get achievementsPeriodYear => 'سنة';

  @override
  String achievementsDaysWatched(int count) {
    return 'أيام المشاهدة: $count';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'الشارات المكتسبة: $count';
  }

  @override
  String get achievementsTopDirectors => 'أبرز المخرجين';

  @override
  String get achievementsTopActors => 'أبرز الممثلين';

  @override
  String get achievementsLoadFailed => 'تعذّر تحميل إنجازاتك.';

  @override
  String get friends => 'الأصدقاء';

  @override
  String get friendsSubtitle =>
      'اطّلع على المتصلين ودردش مع مستخدمي هذا الخادم';

  @override
  String get friendsShowButton => 'إظهار زر الأصدقاء';

  @override
  String get friendsShowButtonSubtitle =>
      'الأصدقاء والدردشة من المكوّن الإضافي «شارات الإنجازات»';

  @override
  String get friendsMessages => 'الرسائل';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة غير مقروءة',
      many: '$count رسالة غير مقروءة',
      few: '$count رسائل غير مقروءة',
      two: 'رسالتان غير مقروءتين',
      one: 'رسالة واحدة غير مقروءة',
      zero: 'لا توجد رسائل غير مقروءة',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'طلبات الصداقة';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طلب بانتظارك',
      many: '$count طلبًا بانتظارك',
      few: '$count طلبات بانتظارك',
      two: 'طلبان بانتظارك',
      one: 'طلب واحد بانتظارك',
      zero: 'لا توجد طلبات بانتظارك',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'إضافة أصدقاء';

  @override
  String get friendsAddSubtitle => 'البحث عن أشخاص على هذا الخادم';

  @override
  String get friendsPrivacy => 'الخصوصية';

  @override
  String get friendsPrivacySubtitle => 'ما يمكن لأصدقائك رؤيته';

  @override
  String get friendsOnline => 'متصل';

  @override
  String get friendsOffline => 'غير متصل';

  @override
  String get friendsNone =>
      'لا يوجد أصدقاء بعد. أضف أشخاصًا من هذا الخادم لرؤيتهم هنا.';

  @override
  String friendsWatching(String title) {
    return 'يشاهد $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'آخر مشاهدة: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'آخر ظهور $time';
  }

  @override
  String get friendsLoadFailed =>
      'تعذّر تحميل هذا المحتوى. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String get friendsActionFailed => 'لم تنجح العملية. حاول مرة أخرى بعد قليل.';

  @override
  String get friendsIncoming => 'بانتظارك';

  @override
  String get friendsOutgoing => 'مُرسَلة منك';

  @override
  String get friendsNoRequests => 'لا توجد طلبات صداقة.';

  @override
  String get friendsAccept => 'قبول';

  @override
  String get friendsDecline => 'رفض';

  @override
  String get friendsCancelRequest => 'إلغاء الطلب';

  @override
  String friendsRequestFrom(String name) {
    return 'يرغب $name في صداقتك';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'هل تريد التراجع عن الطلب الذي أرسلته إلى $name؟';
  }

  @override
  String get friendsSearchHint => 'بحث عن أشخاص';

  @override
  String get friendsNoMatches => 'لا يوجد أحد يطابق هذا الاسم.';

  @override
  String friendsRequestSent(String name) {
    return 'أُرسل الطلب إلى $name';
  }

  @override
  String get friendsSendRequest => 'إضافة صديق';

  @override
  String get friendsSendMessage => 'إرسال رسالة';

  @override
  String friendsOpenItem(String title) {
    return 'فتح $title';
  }

  @override
  String get friendsRemove => 'إزالة صديق';

  @override
  String friendsRemoveBody(String name) {
    return 'هل تريد إزالة $name من أصدقائك؟ يمكنك إعادة إضافته لاحقًا.';
  }

  @override
  String get friendsBlock => 'حظر';

  @override
  String get friendsUnblock => 'إلغاء الحظر';

  @override
  String friendsBlockBody(String name) {
    return 'هل تريد حظر $name؟ لن يتمكن أي منكما من مراسلة الآخر مباشرة. ستبقى المحادثات الجماعية المشتركة بينكما مفتوحة.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'هل تريد إلغاء حظر $name؟';
  }

  @override
  String get friendsBlocked => 'المستخدمون المحظورون';

  @override
  String friendsProfileHidden(String name) {
    return 'ملف $name الشخصي خاص.';
  }

  @override
  String get friendsAppearOffline => 'الظهور دون اتصال';

  @override
  String get friendsAppearOfflineSubtitle => 'يراك الأصدقاء دائمًا غير متصل';

  @override
  String get friendsHideNowPlaying => 'إخفاء ما أشاهده';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'لا يزال الأصدقاء يرونك متصلًا، لكن دون إظهار ما يُشغَّل';

  @override
  String get friendsHideLastWatched => 'إخفاء آخر ما شاهدته';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'لن يرى الأصدقاء آخر ما شاهدته وأنت غير متصل';

  @override
  String get friendsMessageNotifications => 'إشعارات الرسائل';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'إظهار بانر عندما يراسلك صديق';

  @override
  String get friendsMuteDuringPlayback => 'كتم الإشعارات أثناء التشغيل';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'عدم عرض إشعارات الرسائل المنبثقة أثناء تشغيل فيديو أو لعبة';

  @override
  String get friendsSaveFailed => 'تعذّر حفظ إعداداتك.';

  @override
  String get chatNew => 'رسالة جديدة';

  @override
  String get chatNewSubtitle => 'بدء دردشة مع صديق';

  @override
  String get chatNewGroup => 'مجموعة جديدة';

  @override
  String get chatNewGroupSubtitle => 'الدردشة مع عدة أصدقاء في وقت واحد';

  @override
  String get chatNone => 'لا توجد رسائل بعد.';

  @override
  String get chatYou => 'أنت';

  @override
  String chatYouSaid(String text) {
    return 'أنت: $text';
  }

  @override
  String get chatPhoto => 'صورة';

  @override
  String get chatEmoji => 'الرموز التعبيرية';

  @override
  String get chatEmojiSearch => 'ابحث عن رمز تعبيري';

  @override
  String get chatNoRecentEmoji => 'لا توجد رموز تعبيرية مستخدمة مؤخرًا';

  @override
  String get chatViewPhoto => 'عرض الصورة';

  @override
  String get chatHint => 'اكتب رسالة';

  @override
  String get chatAttach => 'إرسال صورة';

  @override
  String get chatEdited => 'تم التعديل';

  @override
  String get chatSeen => 'تمت المشاهدة';

  @override
  String get chatSent => 'تم الإرسال';

  @override
  String get chatEditing => 'جارٍ تعديل الرسالة';

  @override
  String get chatMessageOptions => 'خيارات الرسالة';

  @override
  String get chatDeleteBody => 'هل تريد حذف هذه الرسالة لدى الجميع؟';

  @override
  String get chatClear => 'مسح المحادثة';

  @override
  String get chatClearBody =>
      'هل تريد حذف جميع الرسائل في هذه المحادثة لدى الجميع؟';

  @override
  String get chatGroupInfo => 'معلومات المجموعة';

  @override
  String get chatGroupName => 'اسم المجموعة';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      many: '$count عضوًا',
      few: '$count أعضاء',
      two: 'عضوان',
      one: 'عضو واحد',
      zero: 'لا يوجد أعضاء',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'المالك';

  @override
  String get chatAdmin => 'مشرف';

  @override
  String get chatMakeAdmin => 'تعيين مشرفًا';

  @override
  String get chatRemoveAdmin => 'إزالة صلاحية المشرف';

  @override
  String get chatRemoveMember => 'إزالة من المجموعة';

  @override
  String get chatAddMember => 'إضافة أشخاص';

  @override
  String get chatNobodyToAdd => 'لم يبقَ أحد لإضافته.';

  @override
  String get chatLeave => 'مغادرة المجموعة';

  @override
  String get chatLeaveBody =>
      'هل تريد مغادرة هذه المجموعة؟ سيتعيّن على أحدهم إضافتك مجددًا للعودة إليها.';

  @override
  String get chatCreate => 'إنشاء مجموعة';

  @override
  String get chatPickMembers => 'اختر صديقين على الأقل';

  @override
  String chatNewMessageFrom(String name) {
    return 'رسالة جديدة من $name';
  }

  @override
  String get chatImageTooLarge => 'يتجاوز حجم هذه الصورة 8 ميجابايت.';

  @override
  String get chatImageUnsupported => 'يمكن إرسال صور PNG وJPEG وGIF وWebP فقط.';

  @override
  String get embeddedBrowserNotAvailable =>
      'المتصفح المضمّن غير متاح على هذه المنصة.';

  @override
  String get adminRestartServerConfirmation =>
      'هل أنت متأكد من رغبتك في إعادة تشغيل الخادم؟';

  @override
  String get adminShutdownServerConfirmation =>
      'هل أنت متأكد من رغبتك في إيقاف تشغيل الخادم؟ ستحتاج إلى إعادة تشغيله يدويًا.';

  @override
  String get internal => 'داخلي';

  @override
  String get idle => 'خامل';

  @override
  String get os => 'نظام التشغيل';

  @override
  String get adminNoUsersFound => 'لم يُعثر على مستخدمين';

  @override
  String get adminNoUsersMatchSearch => 'لا يوجد مستخدمون يطابقون بحثك';

  @override
  String get adminNoDevicesFound => 'لم يُعثر على أجهزة';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'لا توجد أجهزة تطابق المرشحات الحالية';

  @override
  String get remoteAccess => 'الوصول عن بُعد';

  @override
  String get localOnly => 'محلي فقط';

  @override
  String get adminMediaAnalyticsLoadFailed => 'فشل تحميل تحليلات الوسائط';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'تحليلات مجمّعة لجميع مكتبات الوسائط.';

  @override
  String get analyticsTopArtists => 'أبرز الفنانين';

  @override
  String get analyticsTopAuthors => 'أبرز المؤلفين';

  @override
  String get analyticsTopContributors => 'أبرز المساهمين';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مكتبة',
      many: '$count مكتبة',
      few: '$count مكتبات',
      two: 'مكتبتان',
      zero: 'لا توجد مكتبات',
      one: 'مكتبة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'لا تتوفر إجماليات للوسائط المفهرسة ضمن هذا التحديد بعد.';

  @override
  String get analyticsLibraryDetails => 'تفاصيل المكتبة';

  @override
  String get analyticsLibraryBreakdown => 'التوزيع حسب المكتبة';

  @override
  String get analyticsNoLibrariesAvailable => 'لا توجد مكتبات متاحة.';

  @override
  String get analyticsLibraryShare => 'نسبة العناصر حسب المكتبة';

  @override
  String get analyticsTopRating => 'التقييم الأكثر شيوعًا';

  @override
  String get analyticsTypicalRuntime => 'مدة التشغيل المعتادة';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% من العناصر';
  }

  @override
  String get adminServerAdministrationTitle => 'إدارة الخادم';

  @override
  String get adminServerPathData => 'البيانات';

  @override
  String get adminServerPathImageCache => 'ذاكرة التخزين المؤقت للصور';

  @override
  String get adminServerPathCache => 'ذاكرة التخزين المؤقت';

  @override
  String get adminServerPathLogs => 'السجلات';

  @override
  String get adminServerPathMetadata => 'البيانات الوصفية';

  @override
  String get adminServerPathTranscode => 'تحويل الترميز';

  @override
  String get adminServerPathWeb => 'الويب';

  @override
  String get adminNoServerPathsReturned => 'لم يُرجع هذا الخادم أي مسارات.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% مستخدم';
  }

  @override
  String get userActivity => 'نشاط المستخدم';

  @override
  String get systemEvents => 'أحداث النظام';

  @override
  String get needsAttention => 'يتطلب انتباهًا';

  @override
  String get homeVideos => 'فيديوهات منزلية';

  @override
  String get mixedContent => 'محتوى مختلط';

  @override
  String get homeVideosAndPhotos => 'مقاطع فيديو وصور منزلية';

  @override
  String get mixedMoviesAndShows => 'أفلام ومسلسلات مختلطة';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'لم يُعثر على تسجيلات';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'لم يُعثر على صفحات صور داخل أرشيف .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'فشل محرك العرض المضمّن ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'فشل محرك عرض EPUB ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'الملف المحلي للقارئ مفقود: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'خطأ HTTP $status أثناء فتح بيانات الكتاب من $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'لا توجد نقطة نهاية متاحة لقراءة الكتاب';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'تنسيق أرشيف القصص المصورة غير مدعوم: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'المكوّن الإضافي لاستخراج CBR غير متاح على هذه المنصة.';

  @override
  String get failedToExtractCbrArchive => 'فشل استخراج أرشيف .cbr.';

  @override
  String get cb7ExtractionUnavailable => 'استخراج CB7 غير متاح على هذه المنصة.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'المكوّن الإضافي لاستخراج CB7 غير متاح على هذه المنصة.';

  @override
  String get autoHdrSwitching => 'التبديل التلقائي لوضع HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'تفعيل HDR تلقائيًا عند تشغيل فيديو HDR واستعادة وضع العرض عند الخروج.';

  @override
  String get whenFullscreen => 'عند ملء الشاشة';

  @override
  String get changeArtwork => 'تغيير الصور الفنية';

  @override
  String get missing => 'مفقود';

  @override
  String get clearAllArtworkButton => 'مسح جميع الصور الفنية؟';

  @override
  String get clearAllArtworkWarning =>
      'هل تريد بالتأكيد مسح جميع الصور الفنية المُنزَّلة؟';

  @override
  String get confirmClear => 'تأكيد المسح';

  @override
  String confirmClearMessage(String itemType) {
    return 'هل تريد بالتأكيد مسح $itemType؟';
  }

  @override
  String get uploadButton => 'رفع؟';

  @override
  String get resolutionLabel => 'الدقة: ';

  @override
  String get onlyShowInterfaceLanguage => 'إظهار الصور الفنية بلغة الواجهة فقط';

  @override
  String get confirmClearAll => 'تأكيد مسح الكل';

  @override
  String get imageUploadSuccess => 'تم رفع الصورة بنجاح!';

  @override
  String imageUploadFailed(String error) {
    return 'تعذّر رفع الصورة: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'تعذّر تعيين الصورة: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'تعذّر حذف الصورة: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'تعذّر مسح جميع الصور الفنية: $error';
  }

  @override
  String get yes => 'نعم';

  @override
  String get posterCategory => 'الملصق';

  @override
  String get backdropsCategory => 'صور الخلفية';

  @override
  String get bannerCategory => 'بانر';

  @override
  String get logoCategory => 'الشعار';

  @override
  String get thumbnailCategory => 'الصورة المصغرة';

  @override
  String get artCategory => 'عمل فني';

  @override
  String get discArtCategory => 'صورة القرص';

  @override
  String get screenshotCategory => 'لقطة شاشة';

  @override
  String get boxCoverCategory => 'غلاف العلبة';

  @override
  String get boxRearCoverCategory => 'الغلاف الخلفي للعلبة';

  @override
  String get menuArtCategory => 'صورة القائمة';

  @override
  String get confirmItemPoster => 'الملصق';

  @override
  String get confirmItemBackdrop => 'صورة الخلفية';

  @override
  String get confirmItemBanner => 'البانر';

  @override
  String get confirmItemLogo => 'الشعار';

  @override
  String get confirmItemThumbnail => 'الصورة المصغرة';

  @override
  String get confirmItemArt => 'الصورة الفنية';

  @override
  String get confirmItemDiscArt => 'صورة القرص';

  @override
  String get confirmItemScreenshot => 'لقطة الشاشة';

  @override
  String get confirmItemBoxCover => 'غلاف العلبة';

  @override
  String get confirmItemBoxRearCover => 'الغلاف الخلفي للعلبة';

  @override
  String get confirmItemMenuArt => 'صورة القائمة';

  @override
  String get resolutionAll => 'الكل';

  @override
  String get resolutionHigh => 'عالية (1080p+)';

  @override
  String get resolutionMedium => 'متوسطة (720p)';

  @override
  String get resolutionLow => 'منخفضة (<720p)';

  @override
  String get sources => 'المصادر';

  @override
  String get audiobookChapters => 'الفصول';

  @override
  String get audiobookBookmarks => 'الإشارات المرجعية';

  @override
  String get audiobookNotes => 'الملاحظات';

  @override
  String get audiobookQueue => 'قائمة الانتظار';

  @override
  String get audiobookTimeline => 'الخط الزمني';

  @override
  String get audiobookTimelineEmpty => 'الخط الزمني فارغ';

  @override
  String get audiobookFocusedTimeline => 'الخط الزمني المركّز';

  @override
  String get audiobookFullTimeline => 'الخط الزمني الكامل';

  @override
  String get audiobookExportBookmarks => 'تصدير الإشارات المرجعية';

  @override
  String get audiobookExportNotes => 'تصدير الملاحظات';

  @override
  String get audiobookExportAll => 'تصدير الكل';

  @override
  String audiobookExportSuccess(String path) {
    return 'تم التصدير إلى $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'تعذّر التصدير: $error';
  }

  @override
  String get audiobookLyrics => 'كلمات الأغاني';

  @override
  String get audiobookAddBookmark => 'إضافة إشارة مرجعية';

  @override
  String get audiobookAddNote => 'إضافة ملاحظة';

  @override
  String get audiobookEditNote => 'تعديل الملاحظة';

  @override
  String get audiobookNoteHint => 'اكتب ملاحظة لهذه اللحظة';

  @override
  String get audiobookSleepTimer => 'مؤقت النوم';

  @override
  String get audiobookSleepOff => 'إيقاف';

  @override
  String get audiobookSleepEndOfChapter => 'نهاية الفصل';

  @override
  String get audiobookSleepCustom => 'مخصص';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'المتبقي $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      many: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      zero: '$count دقيقة',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'سرعة التشغيل';

  @override
  String get audiobookRemainingTime => 'المتبقي';

  @override
  String get audiobookElapsedTime => 'المنقضي';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'ترجيع $seconds ث';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'تقديم $seconds ث';
  }

  @override
  String get audiobookPreviousChapter => 'الفصل السابق';

  @override
  String get audiobookNextChapter => 'الفصل التالي';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'الفصل $current من $total';
  }

  @override
  String get audiobookNoChapters => 'لا توجد فصول';

  @override
  String get audiobookNoBookmarks => 'لا توجد إشارات مرجعية بعد';

  @override
  String get audiobookNoNotes => 'لا توجد ملاحظات بعد';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'تمت إضافة إشارة مرجعية عند $position';
  }

  @override
  String get audiobookSpeedReset => 'إعادة الضبط إلى 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'حفظ';

  @override
  String get audiobookCancel => 'إلغاء';

  @override
  String get audiobookDelete => 'حذف';

  @override
  String get subtitlePreferencesDescription =>
      'غيّر أوضاع الترجمة واللغات الافتراضية والمظهر وخيارات العرض.';

  @override
  String get subtitleRendering => 'تصيير الترجمة';

  @override
  String get displayOptions => 'خيارات العرض';

  @override
  String get releaseDateAscending => 'تاريخ الإصدار (تصاعديًا)';

  @override
  String get releaseDateDescending => 'تاريخ الإصدار (تنازليًا)';

  @override
  String get groupContributions => 'تجميع المساهمات';

  @override
  String get groupMultipleRoles => 'تجميع الأدوار المتعددة';

  @override
  String get libraryWriteAccessWarningTitle =>
      'تحذير بشأن صلاحية الكتابة في المكتبة';

  @override
  String get libraryWriteAccessHowToFix => 'لإصلاح هذه المشكلة:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. امنح صلاحيات الكتابة لمستخدم خدمة Jellyfin (مثل jellyfin أو PUID/PGID في Docker) على مجلدات مكتبة الوسائط في الخادم.\n\n2. أو انتقل إلى لوحة تحكم Jellyfin ← المكتبات، وعدّل هذه المكتبة، وعطّل خيار «حفظ الصور الفنية في مجلدات الوسائط» لتخزين الصور الفنية في قاعدة بيانات Jellyfin الداخلية.';

  @override
  String get dismiss => 'تجاهل';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'مكتبة \"$libraryName\" مضبوطة على حفظ الصور الفنية مباشرةً في مجلدات الوسائط (خيار «حفظ الصور الفنية في مجلدات الوسائط» مُفعّل). غير أن Jellyfin اختبر صلاحية الكتابة ولا يملك إذنًا بكتابة الملفات في هذا المجلد:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'يبدو أنه تعذّر على Jellyfin تحديث الصور الفنية. مكتبتك مضبوطة على حفظ الصور الفنية مباشرةً في مجلدات الوسائط (خيار «حفظ الصور الفنية في مجلدات الوسائط» مُفعّل). يحدث هذا الخطأ عادةً عندما لا يملك خادم Jellyfin إذنًا بكتابة الملفات في مجلدات الوسائط.';

  @override
  String get replay => 'إعادة المشاهدة';

  @override
  String get fileInformation => 'معلومات الملف';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'الحجم: $size  •  الصيغة: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'تاريخ الإضافة: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'إظهار جميع المسارات الصوتية ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'إظهار جميع مسارات الترجمة ($count)';
  }

  @override
  String get checkingDirectPlay => 'جارٍ التحقق من إمكانية التشغيل المباشر...';

  @override
  String get directPlayCapabilityLabel => 'إمكانية التشغيل المباشر: ';

  @override
  String get forced => 'الإجبارية';

  @override
  String get transcodeContainerNotSupported => 'لا يدعم المشغّل صيغة الحاوية.';

  @override
  String get transcodeVideoCodecNotSupported => 'ترميز الفيديو غير مدعوم.';

  @override
  String get transcodeAudioCodecNotSupported => 'ترميز الصوت غير مدعوم.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'صيغة الترجمة غير مدعومة (تتطلب الدمج).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'الملف التعريفي للصوت غير مدعوم.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'ملف ترميز الفيديو غير مدعوم.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'مستوى ترميز الفيديو غير مدعوم.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'دقة الفيديو غير مدعومة على هذا الجهاز.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'عمق ألوان الفيديو غير مدعوم.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'معدل إطارات الفيديو غير مدعوم.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'معدل البت في الملف يتجاوز حد البث.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'يتجاوز معدل بت الفيديو حد البث.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'معدل البت الصوتي يتجاوز حد البث.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'عدد القنوات الصوتية غير مدعوم.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'ترميز الصوت ($codec) غير مدعوم مباشرة.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'تلميح: إذا كان جهاز الاستقبال الصوتي أو شريط الصوت لديك يدعم $codec، ففعّل التمرير المباشر للصوت في إعدادات الصوت.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'عدد القنوات الصوتية ($channels) يتجاوز حد المشغّل.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'تلميح: اضبط «الحد الأقصى للقنوات الصوتية» أو إعداد دمج القنوات المتعددة في إعدادات الصوت.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'تتطلب ترجمة ASS/SSA تحويل الترميز لأن التشغيل المباشر معطّل.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'تلميح: فعّل «التشغيل المباشر لـ ASS/SSA» في إعدادات التشغيل ليعمل المحتوى مباشرةً دون تحويل الترميز.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'تتطلب ترجمة PGS تحويل الترميز لأن التشغيل المباشر معطّل.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'تلميح: فعّل «التشغيل المباشر لـ PGS» في إعدادات التشغيل ليعمل المحتوى مباشرةً دون تحويل الترميز.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'صيغة الترجمة ($codec) غير مدعومة مباشرة ويجب دمجها في الفيديو.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'يتجاوز معدل بت الملف ($fileBitrate) حد البث المحدّد ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'معدل البت في الملف ($fileBitrate) يتجاوز حد البث المحدد على الخادم ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'تلميح: ارفع «الحد الأقصى لمعدل البت للبث» في إعدادات التشغيل للسماح بالبث المباشر.';

  @override
  String get transcodeResolutionHint =>
      'تلميح: ارفع «الحد الأقصى للدقة» في إعدادات التشغيل للسماح بالبث المباشر.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'لا تدعم هذه الشاشة النطاق الديناميكي للفيديو (مثل Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'التشغيل المباشر لطبقة التحسين في الملف التعريفي 7 من Dolby Vision مُعطّل.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'تلميح: فعّل «التشغيل المباشر للملف التعريفي 7 من Dolby Vision» في إعدادات التشغيل إذا كانت شاشتك تدعمه.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'يُفضَّل تحويل الترميز في الوضع البديل لـ Dolby Vision وفقًا لإعدادات المستخدم.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'تلميح: اضبط «الوضع البديل لـ Dolby Vision» على «التشغيل بصيغة HDR10» في إعدادات التشغيل لتجنّب تحويل الترميز.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'لا تُشير الشاشة المتصلة إلى دعم HDR أو Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'تفتقر الشاشة المتصلة إلى دعم HDR10 المطلوب لاستخدام الوضع البديل لـ Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'معدل العينات للصوت غير مدعوم.';

  @override
  String get transcodeAudioBitDepthNotSupported => 'عمق البت الصوتي غير مدعوم.';

  @override
  String get transcodeRefFramesNotSupported =>
      'تتجاوز الإطارات المرجعية للفيديو حدود المشغّل.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'الفيديو الأنامورفي غير مدعوم.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'الفيديو المتداخل غير مدعوم.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'يتطلب المسار الصوتي الثانوي تحويل الترميز.';

  @override
  String get transcodeDirectPlayError =>
      'التشغيل المباشر غير مدعوم لصيغة الوسائط هذه.';

  @override
  String get sortServerOrder => 'ترتيب الخوادم';

  @override
  String get sortAlphabetical => 'أبجديًا';

  @override
  String get sortReleaseAscending => 'ترتيب الإصدار (تصاعديًا)';

  @override
  String get sortReleaseDescending => 'ترتيب الإصدار (تنازليًا)';

  @override
  String get sortCustomDragDrop => 'مخصص (سحب وإفلات)';

  @override
  String sortCurrent(String option) {
    return 'الفرز: $option';
  }

  @override
  String get playlistSortOptions => 'خيارات فرز قائمة التشغيل';

  @override
  String playlistSortPill(String sort) {
    return 'الفرز: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'التصفية: $filter';
  }

  @override
  String get resetSort => 'إعادة ضبط الفرز';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'إعادة مشاهدة م$season:ح$episode';
  }

  @override
  String get rewatchPlaylist => 'إعادة مشاهدة قائمة التشغيل';

  @override
  String get noSubtitlesFound => 'لم يُعثر على ترجمات.';

  @override
  String get adminControls => 'أدوات المسؤول';

  @override
  String get impellerRendering => 'محرك التصيير (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'يُعدّ Impeller محرك التصيير الحديث في Flutter المعتمد على GPU لتقديم رسوم متحركة أكثر سلاسةً وتقليل التقطّع. قد يسبّب خللًا في العرض أو شاشة سوداء عند تشغيل الفيديو على بعض أجهزة البث التلفزيوني ومعالجات GPU الأقدم؛ اضبطه على «إيقاف» إذا واجهت ذلك. يختار الوضع «التلقائي» أفضل إعداد افتراضي لجهازك. أعد تشغيل Moonfin لتطبيق التغيير.';

  @override
  String get impellerAuto => 'تلقائي';

  @override
  String get impellerOn => 'تشغيل';

  @override
  String get impellerOff => 'إيقاف';

  @override
  String get impellerRestartTitle => 'إعادة التشغيل مطلوبة';

  @override
  String get impellerRestartMessage =>
      'يحتاج Moonfin إلى إعادة التشغيل لتغيير محرك التصيير. أغلق التطبيق الآن، ثم أعد فتحه لتطبيق التغيير.';

  @override
  String get impellerCloseNow => 'إغلاق التطبيق الآن';

  @override
  String get adminRefreshLibrary => 'تحديث المكتبة';

  @override
  String get adminRefreshAllLibraries => 'تحديث جميع المكتبات';

  @override
  String get adminRepoSortDateOldest => 'تاريخ الإضافة (الأقدم أولًا)';

  @override
  String get adminRepoSortDateNewest => 'تاريخ الإضافة (الأحدث أولًا)';

  @override
  String get adminRepoSortNameAsc => 'أبجديًا (من A إلى Z)';

  @override
  String get adminRepoSortNameDesc => 'أبجديًا (من Z إلى A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'جارٍ تحميل تحليلات الخادم... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'مطابقة المصدر';

  @override
  String get imdbTop250Movies => 'أفضل 250 فيلمًا على IMDb';

  @override
  String get imdbTop250TvShows => 'أفضل 250 مسلسلًا على IMDb';

  @override
  String get imdbMostPopularMovies => 'أكثر الأفلام شعبية على IMDb';

  @override
  String get imdbMostPopularTvShows => 'أكثر المسلسلات شعبية على IMDb';

  @override
  String get imdbLowestRatedMovies => 'الأفلام الأقل تقييمًا على IMDb';

  @override
  String get imdbTopEnglishMovies =>
      'الأفلام الناطقة بالإنجليزية الأعلى تقييمًا على IMDb';

  @override
  String get addToWatchlist => 'إضافة إلى قائمة المشاهدة';

  @override
  String get removeFromWatchlist => 'إزالة من قائمة المشاهدة';

  @override
  String get watchlistUpdateFailed => 'تعذّر تحديث قائمة المشاهدة';

  @override
  String get adminSearchParameters => 'معايير البحث';

  @override
  String get adminCurrentMetadata => 'البيانات الوصفية الحالية';

  @override
  String get adminLabelYear => 'السنة';

  @override
  String get adminReplaceImages => 'استبدال الصور الحالية';

  @override
  String get adminBackToSearch => 'العودة إلى معايير البحث';

  @override
  String get grouping => 'التجميع';

  @override
  String get groupByType => 'تجميع حسب النوع';

  @override
  String get playlistTypes => 'أنواع قوائم التشغيل';

  @override
  String get playlistTypeVideo => 'فيديو';

  @override
  String get playlistTypeMusicVideo => 'فيديو موسيقي';

  @override
  String get playlistTypeAudio => 'صوت (موسيقى)';

  @override
  String get playlistTypeAudiobook => 'كتاب صوتي';

  @override
  String get playlistTypeBook => 'كتاب';

  @override
  String get playlistTypePhoto => 'صورة';

  @override
  String get playlistTypeMixed => 'مختلط';

  @override
  String get videoPlaylistsSection => 'قوائم تشغيل الفيديو';

  @override
  String get musicVideoPlaylistsSection => 'قوائم تشغيل الفيديوهات الموسيقية';

  @override
  String get audioPlaylistsSection => 'قوائم التشغيل الصوتية';

  @override
  String get audiobookPlaylistsSection => 'قوائم تشغيل الكتب الصوتية';

  @override
  String get bookPlaylistsSection => 'قوائم تشغيل الكتب';

  @override
  String get photoPlaylistsSection => 'قوائم تشغيل الصور';

  @override
  String get mixedPlaylistsSection => 'قوائم التشغيل المختلطة';

  @override
  String get currentTime => 'الوقت الحالي';

  @override
  String get playbackTimeDisplay => 'وقت شريط التقدم';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'اختر تسميات الوقت التي تظهر حول شريط تقدّم التشغيل.';

  @override
  String get playbackTimeTotal => 'المدة الإجمالية';

  @override
  String get playbackTimeRemaining => 'الوقت المتبقي';

  @override
  String get playbackTimeEndsAt => 'ينتهي الساعة';

  @override
  String get playbackTimeElapsed => 'الوقت المنقضي';

  @override
  String get playbackTimeVideoSection => 'مشغّل الفيديو';

  @override
  String get playbackTimeMusicSection => 'مشغّل الموسيقى';

  @override
  String get playbackTimeSlotDescription => 'اختر ما يُعرض هنا أو أخفِه.';

  @override
  String get playbackTimeAboveBarLeft => 'فوق الشريط، على اليسار';

  @override
  String get playbackTimeAboveBarCenter => 'فوق الشريط، في المنتصف';

  @override
  String get playbackTimeAboveBarRight => 'فوق الشريط، على اليمين';

  @override
  String get playbackTimeBelowBarLeft => 'أسفل الشريط، يسارًا';

  @override
  String get playbackTimeBelowBarCenter => 'أسفل الشريط، في المنتصف';

  @override
  String get playbackTimeBelowBarRight => 'أسفل الشريط، يمينًا';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'اختر ما يُعرض على الجانب الأيمن من شريط تقدّم الموسيقى.';

  @override
  String get groupByTitle => 'تجميع حسب';

  @override
  String get groupByDecade => 'العقد (السنة)';

  @override
  String get groupByParentalRating => 'التصنيف العمري';

  @override
  String get groupByStudio => 'الاستوديو';

  @override
  String get showAlphabeticalFilters => 'إظهار الأبجدية';

  @override
  String get libraryFolderView => 'عرض المجلدات';

  @override
  String get personalRatingStyle => 'نمط التقييم الشخصي';

  @override
  String get personalRatingThumbs => 'إعجاب / عدم إعجاب';

  @override
  String get personalRatingStars => '5 نجوم';

  @override
  String get personalRatingNumeric => 'تقييم رقمي من 10';

  @override
  String get personalRatingIntervals => 'تدرّج التقييم';

  @override
  String get personalRatingIntervalWhole => 'كامل (1)';

  @override
  String get personalRatingIntervalHalf => 'نصف (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'ربع (0.25)';

  @override
  String get rate => 'تقييم';

  @override
  String get like => 'إعجاب';

  @override
  String get dislike => 'عدم إعجاب';

  @override
  String get personalRatingClear => 'مسح التقييم';

  @override
  String get personalRatingRated => 'مُقيَّم';

  @override
  String get personalRatingMine => 'تقييمي';

  @override
  String get personalRatingSaveFailed => 'تعذّر حفظ التقييم';

  @override
  String get increase => 'زيادة';

  @override
  String get decrease => 'إنقاص';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'قيد المشاهدة';

  @override
  String get filterUnreleased => 'لم يُعرَض بعد';

  @override
  String get filterTrailers => 'العروض التشويقية';

  @override
  String get filterExtras => 'إضافات';

  @override
  String get filterThemeSongs => 'أغاني الشارة';

  @override
  String get filterThemeVideos => 'مقاطع فيديو الشارة';

  @override
  String get source => 'المصدر';

  @override
  String get years => 'السنوات';

  @override
  String get audioLanguage => 'لغة الصوت';

  @override
  String get subtitleLanguage => 'لغة الترجمة';

  @override
  String get clearFilters => 'مسح المرشحات';

  @override
  String get seerrShortcutsRow => 'تصفح Seerr';

  @override
  String get seerrReleased => 'تاريخ الإصدار';

  @override
  String get seerrMinRating => 'الحد الأدنى للتقييم';

  @override
  String get seerrMinVotes => 'الحد الأدنى لعدد الأصوات';

  @override
  String get seerrOriginalLanguage => 'اللغة الأصلية';

  @override
  String get seerrRuntime => 'المدة';

  @override
  String get seerrStatusReturning => 'عائد';

  @override
  String get seerrStatusPlanned => 'مخطَّط له';

  @override
  String get seerrStatusInProduction => 'قيد الإنتاج';

  @override
  String get seerrStatusCanceled => 'مُلغى';

  @override
  String get seerrStatusPilot => 'الحلقة التجريبية';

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
  String get subtitleHdrSeparate => 'نمط منفصل لـ HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'اللون الأبيض أكثر سطوعًا بكثير في HDR منه في SDR، لذا فإن النمط الخافت هنا يجنّبك الوهج';

  @override
  String get subtitleBold => 'نص عريض';

  @override
  String get subtitleStrokeWidth => 'سُمك حدود النص';

  @override
  String get subtitleFont => 'الخط';

  @override
  String get subtitleFontDescription =>
      'تُنزَّل الخطوط من Google Fonts عند اختيارها لأول مرة';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'تعذّر تنزيل $font';
  }

  @override
  String get subtitleShadow => 'ظل النص';

  @override
  String get subtitleShadowIntensity => 'شدة الظل';

  @override
  String get subtitleShadowOffset => 'إزاحة الظل';

  @override
  String get subtitleShadowBlur => 'تمويه الظل';

  @override
  String get scrollSensitivity => 'حساسية التمرير';

  @override
  String get scrollSensitivitySubtitle =>
      'مقدار التمرير مع كل درجة من عجلة الفأرة';

  @override
  String get mediaDetailsAndSpoilers => 'تفاصيل الوسائط وحرق الأحداث';

  @override
  String get openTrailersExternally => 'فتح العروض التشويقية في تطبيق خارجي';

  @override
  String get openTrailersExternallySubtitle =>
      'تُفتح العروض التشويقية في تطبيق YouTube أو المتصفح بدلًا من المشغّل المدمج';

  @override
  String get hideDetailsMediaDescription => 'إخفاء وصف الوسائط';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'إخفاء النص الوصفي للفيلم أو الحلقة.';

  @override
  String get toggleMediaDescriptionVisibility => 'تبديل ظهور وصف الوسائط';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'إخفاء أوصاف الوسائط في صفحات التفاصيل المختلفة.';

  @override
  String get mediaDescriptionVisibilityTitle => 'ظهور وصف الوسائط';

  @override
  String get hideMediaDescriptionMovie => 'صفحات الأفلام';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'إخفاء الأوصاف في صفحات تفاصيل الأفلام';

  @override
  String get hideMediaDescriptionShow => 'صفحات المسلسلات';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'إخفاء الأوصاف في صفحات تفاصيل المسلسلات التلفزيونية';

  @override
  String get hideMediaDescriptionSeason => 'صفحات المواسم';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'إخفاء الأوصاف في صفحات تفاصيل المواسم';

  @override
  String get hideMediaDescriptionEpisode => 'صفحات الحلقات';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'إخفاء الأوصاف في صفحات تفاصيل الحلقات وقوائم حلقات الموسم ودرج المشغل';

  @override
  String get hideMediaDescriptionBoxSet => 'صفحات المجموعات';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'إخفاء الأوصاف في صفحات المجموعات ومجموعات الأفلام';

  @override
  String get detailUseSeriesThumbnails => 'استخدام الصور المصغرة للمسلسلات';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'استبدال جميع الصور المصغرة في صفحة التفاصيل الكلاسيكية بالصورة المصغرة للمسلسل';

  @override
  String get minimalistEpisodeDetails => 'تفاصيل الحلقات في النمط البسيط';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'عرض وصف كل حلقة ومدتها وتقدم المشاهدة على بطاقات الحلقات في النمط البسيط.';

  @override
  String get hideHomeMediaDescription => 'إخفاء وصف الوسائط';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'إخفاء النص الوصفي للفيلم أو الحلقة.';

  @override
  String get hideHomeWatchProgress => 'إخفاء تقدم المشاهدة';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'إخفاء شريط التقدم على الملصقات التي بدأت مشاهدتها.';

  @override
  String get hideHomeUnwatchedCount => 'إخفاء عدد العناصر غير المُشاهَدة';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'إخفاء الشارة التي تعرض عدد الحلقات المتبقية للمشاهدة.';

  @override
  String get continueWatchingAndNextUpHeader => 'متابعة المشاهدة والتالي';

  @override
  String get setupSkip => 'تخطي الإعداد';

  @override
  String get setupNavbarQuestion => 'ما وجهة التنقل؟';

  @override
  String get setupMediaBarQuestion => 'كيف تريد عرض أعلى الشاشة الرئيسية؟';

  @override
  String get setupHomeRowsQuestion => 'كيف تريد عرض الصفوف؟';

  @override
  String get setupDetailQuestion => 'كيف تريد عرض الفيلم أو المسلسل عند فتحه؟';

  @override
  String get setupTourQuestion => 'كل شيء جاهز. إليك ما يتوفر هنا أيضًا.';

  @override
  String get setupPlaybackLanguages => 'لغات التشغيل';

  @override
  String get setupOptional => 'اختياري';

  @override
  String get setupStyleClassic => 'كلاسيكي';

  @override
  String get setupStyleModern => 'عصري';

  @override
  String get setupRowsClassicHint =>
      'مدمج. يعرض صفوفًا أكثر على الشاشة في وقت واحد.';

  @override
  String get setupRowsModernHint => 'بطاقات أكبر مع عرض العناوين أسفلها.';

  @override
  String get setupRowsCarouselHint => 'ملصقات وأسفلها لوحة تفاصيل كبيرة.';

  @override
  String get setupDetailClassicHint => 'جميع العناصر في المنتصف ضمن عمود واحد.';

  @override
  String get setupDetailModernHint =>
      'سينمائي، مع تبويبات لطاقم التمثيل والمحتوى الإضافي.';

  @override
  String get setupStyleSpotlight => 'الأبرز';

  @override
  String get setupDetailSpotlightHint =>
      'العرض الرئيسي في الصدارة، مع بطاقات منبثقة لطاقم التمثيل والمحتوى الإضافي.';

  @override
  String get setupStyleNouveau => 'نوفو';

  @override
  String get setupDetailNouveauHint =>
      'ملء الشاشة، مع ترتيب الأقسام عموديًا بدلًا من التبويبات.';

  @override
  String get setupStyleMinimalist => 'بسيط';

  @override
  String get setupDetailMinimalistHint =>
      'العمل الفني وزر تشغيل واحد والحلقات.';

  @override
  String get setupStyleStage => 'المسرح';

  @override
  String get setupDetailStageHint =>
      'الملصق في الواجهة، وزر التشغيل أسفله، والتفاصيل بجانبه.';

  @override
  String get setupStylePremiere => 'العرض الأول';

  @override
  String get setupDetailPremiereHint =>
      'العنوان في المنتصف فوق صورة خلفية بملء الشاشة، وبقية العناصر أسفل الصفحة.';

  @override
  String get setupStyleQuickLook => 'نظرة سريعة';

  @override
  String get setupDetailQuickLookHint =>
      'لوحة منزلقة فوق الشاشة الحالية تضم زر التشغيل والأساسيات، ويمكن فتح الصفحة الكاملة بضغطة زر.';

  @override
  String get setupStyleFrost => 'صقيع';

  @override
  String get setupDetailFrostHint =>
      'العنوان داخل نافذة زجاجية فوق العمل الفني المموّه، مع علامات تبويب أسفل الأزرار.';

  @override
  String get setupStyleMarquee => 'لافتة السينما';

  @override
  String get setupDetailMarqueeHint =>
      'تبويبات مضاءة فوق العنوان، وتذكرة للتشغيل، وكل قسم من الصفحة في تبويبه الخاص.';

  @override
  String get marqueeNowShowing => 'يُعرض الآن';

  @override
  String get marqueeDirectorsWriters => 'المخرجون والكتّاب';

  @override
  String get marqueePartOf => 'جزء من';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'ح$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'ح$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'التشغيل المباشر على هذا الجهاز';

  @override
  String get marqueeEpisodeDetails => 'تفاصيل الحلقة';

  @override
  String get marqueeOpenSeason => 'فتح الموسم';

  @override
  String get marqueeNowReading => 'قيد القراءة';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series، الكتاب $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'الفصل $number من $count';
  }

  @override
  String get marqueePerson => 'الشخص';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'في $count عمل',
      many: 'في $count عملًا',
      few: 'في $count أعمال',
      two: 'في عملين',
      one: 'في عمل واحد',
      zero: 'بلا أعمال',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'قريبًا';

  @override
  String get marqueeNotInLibrary => 'ليس في مكتبتك';

  @override
  String marqueeRequestedOn(String date) {
    return 'طُلِب في $date';
  }

  @override
  String get marqueeArtist => 'الفنان';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فيلم',
      many: '$count فيلمًا',
      few: '$count أفلام',
      two: 'فيلمان',
      one: 'فيلم واحد',
      zero: 'لا توجد أفلام',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position من $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count في مكتبتك';
  }

  @override
  String get marqueeDirectPlayNo => 'يتطلب تحويل الترميز على هذا الجهاز';

  @override
  String get setupNavbarStyleQuestion => 'كيف تفضّل شكل الشريط السفلي؟';

  @override
  String get setupTopNavbarStyleQuestion => 'كيف تريد عرض الشريط العلوي؟';

  @override
  String get setupSidebarStyleQuestion => 'كيف تريد عرض الشريط الجانبي؟';

  @override
  String get setupNavbarStyleDockHint =>
      'شريط عائم بحواف دائرية وتسميات أسفل كل تبويب.';

  @override
  String get setupNavbarStyleSplitHint =>
      'يُخصَّص للبحث زر مستقل، ويتقلّص الشريط أثناء التمرير.';

  @override
  String get setupNavbarStyleStripHint =>
      'شريط بعرض الشاشة على طول الحافة السفلية.';

  @override
  String get setupPickALook => 'اختر المظهر';

  @override
  String get setupTourMoreHeader => 'هناك المزيد بانتظارك في الإعدادات';

  @override
  String get setupTourBulletRequests => 'طلبات Seerr';

  @override
  String get setupTourBulletThemes => 'سمات مخصصة';

  @override
  String get setupTourBulletDownloads => 'التنزيلات دون اتصال';

  @override
  String get setupTourBulletMore => 'وغير ذلك الكثير';

  @override
  String setupStepOf(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String get setupCurrent => 'الحالي';

  @override
  String get setupMoonbaseTitle => 'إضافة Moonbase إلى خادمك';

  @override
  String get setupMoonbaseHint =>
      'مكوّن إضافي مجاني للخادم يتيح المزيد من مزايا Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'المكوّن الإضافي Moonbase مجاني ويعمل على خادمك، ومعه يحصل Moonfin على:';

  @override
  String get setupMoonbaseAskAdmin =>
      'يمكن لمسؤول الخادم فقط تثبيته. أرسل إليه هذا الرابط.';

  @override
  String get setupMoonbaseManualSteps =>
      'يتطلب التثبيت بضع خطوات على خادمك. تجدها جميعًا عبر هذا الرابط.';

  @override
  String get setupMoonbaseInstalling => 'جارٍ تثبيت Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'تم تثبيت Moonbase. سيبدأ العمل عند إعادة تشغيل الخادم، مما يوقف أي محتوى قيد التشغيل حاليًا.';

  @override
  String get setupMoonbaseRestarting =>
      'يُعاد تشغيل الخادم الآن. سيُفعَّل Moonbase فور عودته.';

  @override
  String get moonbaseFeatureSync => 'تمت مزامنة الإعدادات عبر أجهزتك';

  @override
  String get moonbaseFeatureRatings => 'تقييمات إضافية ومراجعات TMDB';

  @override
  String get moonbaseFeatureRows => 'صفوف مخصّصة من قوائمك المفضّلة';

  @override
  String get moonbaseFeatureGames => 'ألعاب كلاسيكية مع مزامنة ملفات الحفظ';

  @override
  String get moonbaseFeatureCalendar => 'تقويم المحتوى القادم';

  @override
  String get moonbaseFeatureCollections => 'ترتيبك الخاص لكل مجموعة';

  @override
  String get moonbaseFeatureMessages => 'رسائل من مشرف الخادم';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'تعذّر تثبيت Moonbase. $error';
  }

  @override
  String get setupTvHint =>
      'أعلى وأسفل للمعاينة · موافق للاختيار · رجوع مرتين للتخطي';

  @override
  String get setupNavbarTopHint => 'علامات تبويب أعلى الشاشة.';

  @override
  String get setupNavbarLeftHint => 'شريط أيقونات رفيع على الجانب الأيسر.';

  @override
  String get setupNavbarBottomHint =>
      'تبويبات على طول الحافة السفلية، يسهل الوصول إليها بإبهامك.';

  @override
  String get setupMediaBarMoonfinHint =>
      'عمل فني كبير يظهر فوقه العنوان والتفاصيل والنبذة.';

  @override
  String get setupMediaBarMakdHint => 'عمل فني كبير يتصدّره شعار عنوان بارز.';

  @override
  String get setupMediaBarBookshelfHint =>
      'العناوين مصفوفة على رف مثل كعوب الكتب، مع إظهار واجهة العنوان المميّز.';

  @override
  String get setupMediaBarGalleryHint =>
      'العنوان المميّز موسّع، وتصطف بجانبه العناوين التالية.';

  @override
  String get setupMediaBarBannerHint =>
      'بانر أقل ارتفاعًا فوق الصفوف ليظهر عدد أكبر منها على الشاشة.';

  @override
  String get setupMediaBarAyaHint =>
      'العمل الفني أولًا داخل لوحة بإطار، وصفوفك أسفلها مباشرة.';

  @override
  String get setupMediaBarOffHint =>
      'دون قسم مميز. تُفتح الرئيسية مباشرةً على صفوفك.';

  @override
  String get runSetupAgain => 'إعادة تشغيل الإعداد';

  @override
  String get serverMessages => 'الرسائل';

  @override
  String get serverMessagesEmpty => 'لا توجد رسائل من خادمك بعد';

  @override
  String get serverMessagesMarkAllRead => 'تحديد الكل كمقروء';

  @override
  String get serverMessagesShowButton => 'إظهار زر الرسائل';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'يضيف زرًا إلى القائمة لعرض الرسائل الواردة من مسؤول الخادم';

  @override
  String get showBookDiscoverTab => 'إظهار قسم استكشاف مكتبة الكتب';

  @override
  String get showBookDiscoverTabDescription =>
      'تصفح العناوين من Open Library وLibriVox ضمن مكتبات الكتب والكتب الصوتية لديك';

  @override
  String get bookFoldersAsSeries => 'اعتبار مجلدات الكتب سلاسل';

  @override
  String get bookFoldersAsSeriesDescription =>
      'معاملة المجلدات التي تحتوي على كتب كسلاسل بدلًا من الاعتماد على البيانات الوصفية لكل كتاب على حدة';

  @override
  String get autoDownloadNewEpisodes => 'التنزيل التلقائي للحلقات الجديدة';

  @override
  String get autoDownloadStop => 'إيقاف التنزيل التلقائي';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'تنزيل الحلقات الجديدة، بحد أقصى $count حلقة غير مُشاهَدة في الوقت نفسه',
      many:
          'تنزيل الحلقات الجديدة، بحد أقصى $count حلقة غير مُشاهَدة في الوقت نفسه',
      few:
          'تنزيل الحلقات الجديدة، بحد أقصى $count حلقات غير مُشاهَدة في الوقت نفسه',
      two:
          'تنزيل الحلقات الجديدة، بحد أقصى حلقتين غير مُشاهَدتين في الوقت نفسه',
      one: 'تنزيل الحلقات الجديدة، بحد أقصى حلقة واحدة غير مُشاهَدة في الوقت نفسه',
      zero: 'تنزيل كل حلقة جديدة',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'مُفعَّل • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'لا تُنزَّل الجودات التي حُوِّل ترميزها إلا عندما يكون Moonfin مفتوحًا. أما الجودة الأصلية فتُنزَّل في الخلفية أيضًا.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'لا يمكن استئناف التنزيلات التي حُوِّل ترميزها بعد انقطاعها، بل تبدأ من جديد. أما تنزيلات الجودة الأصلية فيمكن استئنافها.';

  @override
  String get autoDownloadForegroundOnly =>
      'التنزيل فقط عندما يكون Moonfin مفتوحًا';

  @override
  String get autoDownloadQualityTitle => 'جودة التنزيل التلقائي';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'تم تفعيل التنزيل التلقائي لـ $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'تم إيقاف التنزيل التلقائي لـ $title';
  }

  @override
  String get smartDownloadsSection => 'التنزيلات الذكية';

  @override
  String get smartDownloadsEnable => 'تنزيل الحلقات التالية';

  @override
  String get smartDownloadsEnableDescription =>
      'عند الانتهاء من مشاهدة حلقة على أي جهاز، ينزّل Moonfin الحلقات التالية. وتُحذف الحلقات التي ينزّلها بمجرد مشاهدتها.';

  @override
  String get smartDownloadsKeepReady => 'عدد الحلقات التي تبقى مُنزَّلة';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الاحتفاظ بـ $count حلقة تالية منزّلة',
      many: 'الاحتفاظ بـ $count حلقة تالية منزّلة',
      few: 'الاحتفاظ بـ $count حلقات تالية منزّلة',
      two: 'الاحتفاظ بالحلقتين التاليتين منزّلتين',
      one: 'الاحتفاظ بالحلقة التالية منزّلة',
      zero: 'عدم الاحتفاظ بأي حلقة منزّلة',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'تبقى الحلقات المُنزَّلة حاليًا على جهازك. ويُطبَّق العدد الجديد على التنزيلات القادمة.';

  @override
  String get autoDownloadSection => 'التنزيلات التلقائية';

  @override
  String get autoDownloadEnable => 'تفعيل التنزيلات التلقائية';

  @override
  String get autoDownloadEnableSubtitle =>
      'ينزّل الحلقات الجديدة من المسلسلات التي تتابعها. ويظل بالإمكان تنزيل الحلقات الحالية يدويًا.';

  @override
  String get autoDownloadKeepUnwatched => 'الاحتفاظ بالحلقات غير المُشاهَدة';

  @override
  String get autoDownloadKeepAll => 'الكل';

  @override
  String get autoDownloadDelete => 'حذف الحلقات المُنزَّلة';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'موعد إزالة الحلقات المُنزَّلة للمسلسلات التي تتابعها بعد مشاهدتها';

  @override
  String get removeWatchedDownloads => 'إزالة التنزيلات المُشاهَدة';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'موعد إزالة الحلقات والأفلام التي نزّلتها بنفسك. وتقتصر الإزالة على ما تشاهده بعد تفعيل هذا الخيار';

  @override
  String get removeWatchedAsk => 'اسألني';

  @override
  String get deleteFinishedDownloadTitle => 'حذف هذا التنزيل؟';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'أنهيت مشاهدة $title. احذف التنزيل لتوفير مساحة، أو احتفظ به ولن نسألك مجددًا.';
  }

  @override
  String get notNow => 'ليس الآن';

  @override
  String get keepDownloaded => 'الاحتفاظ بالتنزيل';

  @override
  String get keepDownloadedSubtitle =>
      'عدم إزالة هذا العنصر تلقائيًا بعد المشاهدة';

  @override
  String get autoDownloadDeleteNever => 'أبدًا';

  @override
  String get autoDownloadDeleteImmediately => 'فور المشاهدة';

  @override
  String get autoDownloadDeleteAfterDay => 'بعد يوم واحد من المشاهدة';

  @override
  String get autoDownloadDeleteAfterWeek => 'بعد أسبوع واحد من المشاهدة';

  @override
  String get autoDownloadBackgroundRefresh => 'التحقق في الخلفية';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'السماح للنظام بالتحقق من الحلقات الجديدة دوريًا عندما يكون Moonfin مغلقًا';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'تحديث التطبيقات في الخلفية معطّل لتطبيق Moonfin. فعّله من إعدادات iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'تم تقييد استخدام Moonfin في الخلفية ضمن إعدادات Android.';

  @override
  String get autoDownloadCheckNow => 'التحقق الآن';

  @override
  String get autoDownloadChecking => 'جارٍ التحقق...';

  @override
  String get autoDownloadNeverChecked => 'لم يتم التحقق بعد';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued حلقة في قائمة الانتظار',
      many: '$queued حلقة في قائمة الانتظار',
      few: '$queued حلقات في قائمة الانتظار',
      two: 'حلقتان في قائمة الانتظار',
      one: 'حلقة واحدة في قائمة الانتظار',
      zero: 'لا جديد',
    );
    return 'آخر فحص $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'فشل آخر تحقق ($when): $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'المسلسلات المُتابَعة';

  @override
  String get autoDownloadNoSubscriptions =>
      'افتح أي مسلسل واختر «التنزيل التلقائي للحلقات الجديدة» من قائمة التنزيل';

  @override
  String get autoDownloadRemove => 'إلغاء المتابعة';

  @override
  String get autoDownloadStorageFull => 'مساحة التخزين غير كافية';

  @override
  String get autoDownloadWaitingForWifi => 'بانتظار شبكة Wi-Fi';

  @override
  String get downloadNotificationRunning => 'جارٍ التنزيل';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'جارٍ التنزيل ($done/$total)';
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
      other: 'اكتملت التنزيلات',
      many: 'اكتملت التنزيلات',
      few: 'اكتملت التنزيلات',
      two: 'اكتمل التنزيلان',
      one: 'اكتمل التنزيل',
      zero: 'لا توجد تنزيلات مكتملة',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return 'تم حفظ $name للمشاهدة دون اتصال';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حُفظ $count عنصر للاستخدام دون اتصال',
      many: 'حُفظ $count عنصرًا للاستخدام دون اتصال',
      few: 'حُفظت $count عناصر للاستخدام دون اتصال',
      two: 'حُفظ عنصران للاستخدام دون اتصال',
      one: 'حُفظ عنصر واحد للاستخدام دون اتصال',
      zero: 'لم يُحفظ أي عنصر للاستخدام دون اتصال',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حلقة',
      many: '$count حلقة',
      few: '$count حلقات',
      two: 'حلقتان',
      one: 'حلقة واحدة',
      zero: 'لا توجد حلقات',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'فشل التنزيل';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'رسالة عن بُعد';

  @override
  String get serverMessagesNotificationReceived => 'تم تلقّي رسالة';

  @override
  String get downloadStorageLimitReached =>
      'تم الوصول إلى الحد الأقصى للتخزين. وفّر مساحة أو ارفع الحد.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'مساحة التخزين غير كافية: المطلوب $needed، المتاح $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'مساحة التخزين غير كافية للحلقات الجديدة';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حلقة بانتظار توفر مساحة.',
      many: '$count حلقة بانتظار توفر مساحة.',
      few: '$count حلقات بانتظار توفر مساحة.',
      two: 'حلقتان بانتظار توفر مساحة.',
      one: 'يحتاج $name إلى $size.',
      zero: 'لا توجد حلقات بانتظار توفر مساحة.',
    );
    return '$_temp0 وفّر مساحة أو ارفع حد التنزيل.';
  }

  @override
  String get pageTransitions => 'انتقالات الصفحات';

  @override
  String get pageTransitionsSubtitle =>
      'يضبط مدة التلاشي عند التنقل بين الصفحات';

  @override
  String get navigationSpeed => 'سرعة التنقل';

  @override
  String get navigationSpeedSubtitle =>
      'يضبط سرعة انتقال مؤشر التركيز بين العناصر والصفوف';

  @override
  String get modernCardsTransitionSpeed => 'سرعة انتقال البطاقات الحديثة';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'يضبط سرعة الحركة عند توسيع البطاقات الحديثة المحددة';

  @override
  String get animationSpeedExtraSlow => 'بطيء جدًا';

  @override
  String get animationSpeedSlow => 'بطيء';

  @override
  String get animationSpeedMedium => 'متوسط';

  @override
  String get animationSpeedFast => 'سريع';

  @override
  String get animationSpeedOff => 'إيقاف';

  @override
  String get pageTransitionFadeNone => 'بلا تلاشٍ';

  @override
  String get pageTransitionFadeShort => 'تلاشٍ قصير';

  @override
  String get pageTransitionFadeMedium => 'تلاشٍ متوسط';

  @override
  String get pageTransitionFadeLong => 'تلاشٍ طويل';

  @override
  String get siriRemoteSwipeSensitivity => 'حساسية السحب على لوحة اللمس';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'مقدار انتقال التركيز مع كل سحبة على لوحة اللمس في Siri Remote';

  @override
  String get appleTvHomeScreen => 'الشاشة الرئيسية في Apple TV';

  @override
  String get topShelf => 'الرف العلوي';

  @override
  String get topShelfDescription =>
      'ما تعرضه الشاشة الرئيسية في Apple TV فوق أيقونة Moonfin عند تحديدها. يبقى هذا الإعداد على هذا الجهاز فقط.';

  @override
  String get topShelfLatestMedia => 'أحدث الوسائط';

  @override
  String get topShelfAppBanner => 'بانر Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'إبقاء الفيديو بعيدًا عن Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'في الوضع الأفقي، تغطّي منطقة الكاميرا إحدى حافتي الشاشة. يُبقي هذا الخيار الصورة بعيدة عنها، ولا يظهر أثره إلا في الفيديو الذي يصل عرضه إلى تلك الحافة.';

  @override
  String get bottomNavbarStyle => 'نمط الشريط السفلي';

  @override
  String get bottomNavbarStyleDock => 'شريط عائم';

  @override
  String get bottomNavbarStyleSplit => 'منقسم';

  @override
  String get bottomNavbarStyleStrip => 'شريط ممتد';

  @override
  String get bottomNavbarTabs => 'تبويبات الشريط السفلي';

  @override
  String get bottomNavbarTabsDescription =>
      'ثبّت ما يصل إلى 3 تبويبات بين «الرئيسية» و«أنت». وتظهر بقية التبويبات في مركز الشريط السفلي.';

  @override
  String get bottomNavbarTabsAutomatic => 'تلقائي';

  @override
  String get bottomNavbarTabsPinned => 'المثبّتة';

  @override
  String get bottomNavbarTabsAvailable => 'متاحة';

  @override
  String get bottomNavbarTabsReset => 'إعادة الضبط إلى الوضع التلقائي';

  @override
  String get bottomNavbarTabsLimit =>
      'يمكنك تثبيت ما يصل إلى 3 تبويبات. أزل أحدها لتثبيت تبويب آخر.';

  @override
  String get bottomNavbarTabTurnedOff => 'مُعطّل ضمن «الأزرار»';

  @override
  String get bottomNavbarSplitSearchNote =>
      'في النمط المنقسم، يكون للبحث زر مستقل دائمًا.';

  @override
  String get bottomNavbarButtonsNote =>
      'تحدد هذه الخيارات ما يظهر في مركز الشريط السفلي والتبويبات التي يمكنك تثبيتها فيه. أما التبويبات الموجودة في الشريط فلا تُدرج هنا.';

  @override
  String get navYou => 'أنت';

  @override
  String get cinemaSkipPrerolls => 'زر التخطي في وضع السينما';

  @override
  String get cinemaSkipPrerollsDescription =>
      'إظهار زر «تخطي» أثناء العروض التشويقية والإعلانات والمقاطع التمهيدية الأخرى في وضع السينما.';

  @override
  String get detailsPage => 'صفحة التفاصيل';

  @override
  String get storageAndDownloads => 'التخزين والتنزيلات';

  @override
  String get integrations => 'التكاملات';

  @override
  String get settingsSync => 'مزامنة الإعدادات';

  @override
  String get settingsSyncSubtitle =>
      'مزامنة المكوّن الإضافي Moonbase وملفات التخصيص';

  @override
  String get navigationBar => 'شريط التنقل';

  @override
  String get homeRows => 'الصفوف';

  @override
  String get arrangeRows => 'ترتيب الصفوف';

  @override
  String get arrangeRowsSubtitle =>
      'تفعيل الصفوف وإيقافها وتحريكها بزرّي اليسار واليمين';

  @override
  String get homeRowsSubtitle => 'تفعيل الصفوف أو إيقافها وتغيير ترتيبها';

  @override
  String get rowOptions => 'خيارات الصف';

  @override
  String get rowOptionsSubtitle => 'الفرز والمحتوى لكل صف';

  @override
  String get imageTypePerRow => 'نوع الصورة لكل صف';

  @override
  String get externalSources => 'مصادر خارجية';

  @override
  String get qualityAndDecoding => 'الجودة وفك الترميز';

  @override
  String get qualityAndDecodingSubtitle =>
      'معدل البت، والدقة، وفك الترميز، وHDR، وDolby Vision';

  @override
  String get skippingAndAutoplay => 'التخطي والتشغيل التلقائي';

  @override
  String get advancedPlayback => 'التشغيل المتقدم';

  @override
  String get advancedPlaybackSubtitle =>
      'توجيه التشغيل، والمشغّلات الخارجية، وmpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'فتح في مشغّل خارجي';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'تحويل ترميز البث: جودة عالية (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'تحويل ترميز البث: جودة متوسطة (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'تحويل ترميز البث: جودة منخفضة (480p)';

  @override
  String get settingsAccountSubtitle =>
      'تسجيل الدخول، ورمز PIN، ووضع الأطفال، والرقابة الأبوية، ومزامنة الإعدادات';

  @override
  String get settingsGeneralSubtitle => 'اللغة والساعة والإدخال والأداء';

  @override
  String get settingsAppearanceSubtitle =>
      'التنقل، والشاشة الرئيسية، والمكتبات، وصفحة التفاصيل، والسمات';

  @override
  String get settingsHomeScreenSubtitle =>
      'الصفوف، وشريط الوسائط، والمظهر، والمصادر الخارجية';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'إظهار المكتبات وترتيبها وصفحاتها';

  @override
  String get settingsDetailsPageSubtitle =>
      'التخطيط والأزرار والأقسام والتقييمات وموسيقى الشارة';

  @override
  String get settingsPlaybackSubtitle =>
      'المشغّل، والجودة، والصوت، والترجمة، والتخطي، وحفلات المشاهدة';

  @override
  String get settingsStorageSubtitle =>
      'التنزيلات، وموقع التخزين، وذاكرة التخزين المؤقت للصور';

  @override
  String get settingsServicesSubtitle => 'شارات Seerr وشارات الإنجازات';

  @override
  String get settingsSignInSection => 'تسجيل الدخول';

  @override
  String get settingsFamilySection => 'العائلة';

  @override
  String get settingsServersSection => 'الخوادم';

  @override
  String get settingsLanguageSection => 'اللغة';

  @override
  String get settingsInputSection => 'الإدخال';

  @override
  String get settingsMotionSection => 'الحركة';

  @override
  String get settingsContentsSection => 'المحتويات';

  @override
  String get settingsLooksSection => 'المظهر';

  @override
  String get settingsAudioAndSubtitlesSection => 'الصوت والترجمة';

  @override
  String get settingsSkippingAndQueueSection => 'التخطي وقائمة الانتظار';

  @override
  String get settingsWatchTogetherSection => 'حفلات المشاهدة';

  @override
  String get settingsAdvancedSection => 'متقدم';

  @override
  String get settingsDecodingAndRenderingSection => 'فك الترميز والعرض';

  @override
  String get settingsAudioStreamSection => 'المسار الصوتي';

  @override
  String get settingsAudioOutputSection => 'إخراج الصوت';

  @override
  String get settingsPassthroughSettingsSection => 'إعدادات التمرير المباشر';

  @override
  String get settingsSeerrHomePageRowsSection => 'صفوف Seerr في الرئيسية';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'صفوف الرئيسية المخصصة المحفوظة';

  @override
  String get settingsRewatchSection => 'إعادة المشاهدة';

  @override
  String get favoritesSwitchViewSection => 'تبديل العرض';

  @override
  String get playerSettingsSubtitle =>
      'عناصر التحكم، والتقديم والترجيع، وأزرار المشغّل، ومعاينة الشريط الزمني';

  @override
  String get siloPasswordChangeTitle => 'اختر كلمة مرور جديدة';

  @override
  String get siloPasswordChangeMessage =>
      'يستخدم هذا الحساب كلمة مرور مؤقتة. اختر كلمة مرور جديدة لإكمال تسجيل الدخول.';

  @override
  String get siloPasswordChangeNew => 'كلمة المرور الجديدة';

  @override
  String get siloPasswordChangeConfirm => 'تأكيد كلمة المرور الجديدة';

  @override
  String get siloPasswordChangeSubmit => 'تغيير كلمة المرور';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'استخدم $count حرف على الأقل',
      many: 'استخدم $count حرفًا على الأقل',
      few: 'استخدم $count أحرف على الأقل',
      two: 'استخدم حرفين على الأقل',
      one: 'استخدم حرفًا واحدًا على الأقل',
      zero: 'استخدم حرفًا واحدًا على الأقل',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'كلمة المرور طويلة جدًا';

  @override
  String get siloPasswordChangeMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'اختر كلمة مرور مختلفة عن المؤقتة';

  @override
  String get siloPasswordChangeFailed =>
      'تعذّر تغيير كلمة المرور. حاول مرة أخرى.';

  @override
  String get siloPasswordChangeUnavailable =>
      'يستخدم هذا الحساب كلمة مرور مؤقتة، ولا يتيح هذا الخادم تغييرها من هنا. غيّرها في تطبيق الويب الخاص بـ Silo، ثم أعد تسجيل الدخول.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'تم تغيير كلمة المرور. سجّل الدخول بكلمة المرور الجديدة.';

  @override
  String get siloServerRowSubtitle => 'من خادمك';

  @override
  String get playlistSortReleaseDate => 'تاريخ الإصدار';

  @override
  String get playlistSortCriticRating => 'تقييم النقاد';

  @override
  String get playlistSortRuntime => 'المدة';

  @override
  String get playlistSortLastPlayed => 'آخر تشغيل';

  @override
  String get playlistSortPlayCount => 'عدد مرات التشغيل';

  @override
  String get playlistSortRandom => 'عشوائي';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرشّح نشط',
      many: '$count مرشّحًا نشطًا',
      few: '$count مرشّحات نشطة',
      two: 'مرشّحان نشطان',
      one: 'مرشّح واحد نشط',
      zero: 'لا توجد مرشّحات نشطة',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'لا توجد مقاطع تطابق عوامل التصفية النشطة';

  @override
  String get librarySortPlaylistOrder => 'ترتيب قائمة التشغيل';

  @override
  String get librarySortDateAdded => 'تاريخ الإضافة';

  @override
  String get librarySortDateEpisodeAdded => 'تاريخ إضافة الحلقة';

  @override
  String get librarySortParentalRating => 'التصنيف العمري';

  @override
  String get librarySortMyRating => 'تقييمي';

  @override
  String get librarySortAlbumArtist => 'فنان الألبوم';

  @override
  String get librarySortAlbum => 'الألبوم';

  @override
  String get librarySortArtist => 'الفنان';

  @override
  String get librarySortTrackNumber => 'رقم المقطع';

  @override
  String get librarySortGenre => 'التصنيف';

  @override
  String get librarySortFoldersFirst => 'المجلدات أولًا';

  @override
  String get librarySortLength => 'المدة';

  @override
  String get homeScreenBackdrop => 'خلفية الشاشة الرئيسية';

  @override
  String get homeScreenBackdropFullScreen => 'ملء الشاشة';

  @override
  String get homeScreenBackdropCorner => 'الزاوية';

  @override
  String get homeScreenBackdropTop => 'الأعلى';

  @override
  String get detailsScreenBackdrop => 'خلفية شاشة التفاصيل';

  @override
  String get shuffleBackdrops => 'عرض صور الخلفية عشوائيًا';

  @override
  String get shuffleBackdropsDescription =>
      'عرض صور الخلفية بترتيب الخادم أو بترتيب عشوائي';

  @override
  String get backdropDuration => 'مدة عرض الخلفية';

  @override
  String get detailsBackdropSize => 'حجم صورة الخلفية';

  @override
  String get detailsBackdropFullScreen => 'ملء الشاشة';

  @override
  String get detailsBackdropFit => 'ملاءمة';

  @override
  String get libraryBackdrops => 'خلفيات المكتبة';

  @override
  String get playbackInfoChannel => 'القناة';

  @override
  String get playbackInfoProgram => 'البرنامج';

  @override
  String get playbackInfoWhy => 'السبب';

  @override
  String get playbackInfoServerCompatibilityCheck => 'فحص توافق الخادم';

  @override
  String get playbackInfoBitrateUnavailable => 'معدل البت غير متاح';

  @override
  String get playbackInfoQualityLimit => 'حد الجودة';

  @override
  String get playbackInfoFrameRate => 'معدل الإطارات';

  @override
  String get playbackInfoDelivery => 'طريقة الإرسال';

  @override
  String get playbackInfoFile => 'ملف';

  @override
  String get playbackInfoTechnical => 'تقني';

  @override
  String get playbackInfoDevice => 'الجهاز';

  @override
  String get playbackInfoAudioRoute => 'مخرج الصوت';

  @override
  String get playbackInfoSurround51 => 'صوت محيطي 5.1';

  @override
  String get playbackInfoSurround71 => 'صوت محيطي 7.1';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count قنوات';
  }

  @override
  String get playbackInfoBurnedIn => 'مدمجة في الفيديو بواسطة الخادم';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (الأصلي: $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (محوَّل من $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size، محوَّل من $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay => 'جارٍ تشغيل الملف الأصلي كما هو.';

  @override
  String get playbackInfoNoteDirectStream =>
      'يعيد الخادم تغليف الملف دون تحويله.';

  @override
  String get playbackInfoNoteLiveRelay => 'يعيد الخادم بث القناة دون تحويلها.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'ترويسة البث';

  @override
  String get playbackInfoRateSourceMeasured => 'مُقاس';

  @override
  String get playbackInfoRateSourceServer => 'الخادم';

  @override
  String get playbackInfoServerFrameRate => 'معدل إطارات الخادم';

  @override
  String get playbackInfoScan => 'المسح';

  @override
  String get playbackInfoProgressive => 'تدريجي';

  @override
  String get playbackInfoInterlaced => 'متداخل';

  @override
  String get playbackInfoRepeatedFields => 'تليسين (حقول مكررة)';

  @override
  String get playbackInfoHdmiOutput => 'مخرج HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'تصحيحات معدل الإطارات';

  @override
  String get playbackInfoAudioOutput => 'الإخراج';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'تمرير مباشر ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'مفكوك الترميز ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'يحوّل الخادم الفيديو ليتمكن هذا الجهاز من تشغيله.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'يحوّل الخادم الصوت ليتمكن هذا الجهاز من تشغيله.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'يحوّل الخادم الفيديو والصوت ليتمكن هذا الجهاز من تشغيلهما.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'يحوّل الخادم هذا الملف ليتمكن هذا الجهاز من تشغيله.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'يحوّل الخادم ترميز الفيديو للبقاء ضمن حد البث.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'يحوّل الخادم ترميز الصوت للبقاء ضمن حد البث.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'يحوّل الخادم ترميز الفيديو والصوت للبقاء ضمن حد البث.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'يحوّل الخادم ترميز هذا الملف للبقاء ضمن حد البث.';

  @override
  String get playbackInfoNoteOffline => 'جارٍ تشغيل نسخة منزّلة.';

  @override
  String get playbackInfoWhyForced => 'تحويل الترميز إجباري في الإعدادات';

  @override
  String get playbackInfoWhyBitrate => 'معدل البت يتجاوز حد البث';

  @override
  String get playbackInfoWhyContainer =>
      'لا يدعم هذا الجهاز تشغيل هذا النوع من الملفات';

  @override
  String get playbackInfoWhyVideo =>
      'لا يدعم هذا الجهاز تشغيل صيغة الفيديو هذه';

  @override
  String get playbackInfoWhyHdr => 'لا يدعم هذا الجهاز عرض صيغة HDR هذه';

  @override
  String get playbackInfoWhyAudio => 'لا يدعم هذا الجهاز تشغيل صيغة الصوت هذه';

  @override
  String get playbackInfoWhySubtitles => 'جارٍ دمج الترجمة في الفيديو';

  @override
  String get playbackInfoWhyOther => 'تعذّر تشغيل الملف مباشرةً';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return 'معدل البت $bitrate يتجاوز حد البث ($limit)';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'لا يمكن لهذا الجهاز فتح ملفات $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'لا يدعم هذا الجهاز تشغيل فيديو $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'تعذّر على الخادم التحقق من ملف تعريف $codec لهذا البث.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'لا يدعم هذا الجهاز تشغيل فيديو $codec بنمط $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'لا يدعم هذا الجهاز تشغيل فيديو $codec من المستوى $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'لا يدعم هذا الجهاز تشغيل الفيديو بعمق $bits بت';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'لا يدعم هذا الجهاز تشغيل فيديو بدقة $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'لا يدعم هذا الجهاز تشغيل فيديو بمعدل $fps FPS';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'لا يدعم هذا الجهاز تشغيل الفيديو المتشابك';

  @override
  String get playbackInfoWhyAnamorphic =>
      'لا يدعم هذا الجهاز تشغيل الفيديو الأنامورفي';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'لا يدعم هذا الجهاز عرض $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'لا يدعم هذا الجهاز تشغيل صوت $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'لا يدعم هذا الجهاز تشغيل $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'لا يدعم هذا الجهاز تشغيل صوت $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'لا يدعم هذا الجهاز تشغيل صوت بتردد $rate كيلوهرتز';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'لا يدعم هذا الجهاز تشغيل الصوت بعمق $bits بت';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'المسار الصوتي في ملف منفصل';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'لا يمكن لهذا الجهاز سوى تشغيل المسار الصوتي الأول';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'جارٍ دمج ترجمة $format في صورة الفيديو';
  }

  @override
  String get playbackInfoDroppedFrames => 'الإطارات المفقودة';

  @override
  String get playFromServer => 'تشغيل من الخادم';

  @override
  String get settingsApplePlayerUi => 'مشغّل الفيديو';

  @override
  String get settingsApplePlayerUiStandard => 'قياسي';

  @override
  String get settingsApplePlayerUiNative => 'نمط Apple الأصلي';

  @override
  String get playerTransportPosition => 'أزرار التشغيل';

  @override
  String get playerTransportPositionDescription =>
      'إظهار أزرار التشغيل والتخطي والتقديم والترجيع في منتصف الفيديو أو مثبّتة في الشريط السفلي';

  @override
  String get playerTransportOnScreen => 'على الشاشة';

  @override
  String get playerTransportDocked => 'مثبّت';

  @override
  String get incompleteRecording => 'غير مكتمل';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded من $expected دقيقة';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'موعد عرض كامل مجدول في $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'نسخة كاملة سُجّلت في $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'لم يُعثر على موعد عرض كامل';

  @override
  String get keepAsComplete => 'الاحتفاظ به كمكتمل';

  @override
  String get keptAsComplete => 'تم التحديد كمكتمل';

  @override
  String get unableToKeepAsComplete => 'تعذّر التحديد كمكتمل';

  @override
  String recordPromptTitle(String name) {
    return 'تسجيل $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'بدأ موعد العرض هذا منذ $minutes دقيقة، لذا لن يشمل التسجيل بدايته.',
      many:
          'بدأ موعد العرض هذا منذ $minutes دقيقة، لذا لن يشمل التسجيل بدايته.',
      few: 'بدأ موعد العرض هذا منذ $minutes دقائق، لذا لن يشمل التسجيل بدايته.',
      two: 'بدأ موعد العرض هذا منذ دقيقتين، لذا لن يشمل التسجيل بدايته.',
      one: 'بدأ موعد العرض هذا منذ دقيقة واحدة، لذا لن يشمل التسجيل بدايته.',
      zero: 'بدأ موعد العرض للتو، لذا قد لا يشمل التسجيل بدايته.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'هل تريد أيضًا تسجيل موعد العرض القادم للحصول على تسجيل كامل؟';

  @override
  String get recordPromptSearchLater =>
      'هل تريد أيضًا تسجيل موعد عرض قادم تلقائيًا عند العثور عليه، للحصول على تسجيل كامل؟';

  @override
  String get recordPromptNow => 'الآن';

  @override
  String get recordPromptLater => 'موعد عرض قادم';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'مضت $minutes دقيقة من البث',
      many: 'مضت $minutes دقيقة من البث',
      few: 'مضت $minutes دقائق من البث',
      two: 'مضت دقيقتان من البث',
      one: 'مضت دقيقة واحدة من البث',
      zero: 'لم يبدأ البث بعد',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'تمت المطابقة وفق العنوان والوصف فقط. تحقّق من أنه البرنامج نفسه.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'تختلف الأوصاف، لذا قد يكون هذا برنامجًا مختلفًا.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'الحلقة نفسها (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'مُجدوَل للتسجيل بالفعل';

  @override
  String get recordPromptTomorrow => 'غدًا';

  @override
  String get recordNowOnly => 'التسجيل الآن فقط';

  @override
  String recordNowAnd(String when) {
    return 'التسجيل الآن وتسجيل عرض $when';
  }

  @override
  String get recordNowAndLater => 'التسجيل الآن وفي موعد العرض القادم';

  @override
  String recordOnlyLater(String when) {
    return 'التسجيل $when فقط';
  }

  @override
  String get recordLaterShowingOnly => 'تسجيل موعد العرض القادم فقط';

  @override
  String get laterShowingOnlyRequested => 'سيُسجَّل موعد العرض القادم.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'تعذّر طلب موعد العرض القادم، لذا لن يُسجَّل أي شيء.';

  @override
  String get laterShowingRequested =>
      'بدأ التسجيل. سيُسجَّل موعد عرض قادم أيضًا.';

  @override
  String get unableToRequestLaterShowing =>
      'بدأ التسجيل، لكن تعذّر طلب موعد عرض قادم.';

  @override
  String get siloCodeSignIn => 'تسجيل الدخول برمز';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'امسح رمز QR بهاتفك، أو انتقل إلى $address على أي جهاز سجّلت الدخول فيه وأدخل هذا الرمز:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'أدخل هذا الرمز في Silo على جهاز سجّلت الدخول فيه:';

  @override
  String get siloCodeSignInOpened =>
      'تم العثور على الرمز. وافق على تسجيل الدخول من جهازك الآخر.';

  @override
  String get siloCodeSignInDenied => 'رُفض طلب تسجيل الدخول هذا.';

  @override
  String get siloCodeSignInNewCode => 'الحصول على رمز جديد';

  @override
  String get siloCodeSignInOff => 'تسجيل الدخول برمز مُعطّل على هذا الخادم.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'يستخدم هذا الحساب كلمة مرور مؤقتة. سجّل الدخول بكلمة المرور مرة واحدة لتغييرها.';

  @override
  String get siloApproveSignIn => 'الموافقة على تسجيل دخول';

  @override
  String get siloApproveSignInHint => 'الرمز الظاهر على الجهاز الآخر';

  @override
  String get siloApproveSignInApprove => 'موافقة';

  @override
  String get siloApproveSignInDone =>
      'تمت الموافقة. جارٍ تسجيل الدخول على الجهاز الآخر.';

  @override
  String get siloApproveSignInNoRequest =>
      'لا يوجد طلب تسجيل دخول بانتظار الموافقة بهذا الرمز. تحقّق منه، أو احصل على رمز جديد من الجهاز الآخر.';

  @override
  String get siloNativeOfferTitle => 'هل تريد الاتصال بـ Silo مباشرة؟';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'يمثّل هذا العنوان الخدمة المتوافقة مع Jellyfin لخادم $serverName. يمكن لـ Moonfin الاتصال بـ Silo مباشرة عبر $address للاستفادة من ميزات Silo الأصلية.';
  }

  @override
  String get siloNativeOfferUse => 'استخدام Silo';

  @override
  String get siloNativeOfferKeep => 'الإبقاء على Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'يتطلب خادم Silo هذا إصدارًا أحدث من Moonfin. حدّث Moonfin لاستخدامه.';

  @override
  String get siloServerUpdateRequired =>
      'خادم Silo هذا أقدم من أن يتوافق مع هذا الإصدار من Moonfin. حدّث Silo لاستخدامه.';

  @override
  String get siloTooManyAttempts => 'محاولات كثيرة جدًا. حاول مرة أخرى لاحقًا.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'محاولات كثيرة جدًا. حاول مرة أخرى بعد $wait.';
  }

  @override
  String get siloServerBusy =>
      'الخادم مشغول أو لم يكتمل تشغيله بعد. حاول مرة أخرى لاحقًا.';

  @override
  String siloServerBusyWait(String wait) {
    return 'الخادم مشغول أو لم يكتمل تشغيله بعد. حاول مرة أخرى بعد $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ثانية',
      many: '$count ثانية',
      few: '$count ثوانٍ',
      two: 'ثانيتين',
      one: 'ثانية واحدة',
      zero: 'أقل من ثانية',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      many: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتين',
      one: 'دقيقة واحدة',
      zero: 'أقل من دقيقة',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable => 'التشغيل غير متاح على خادم Silo هذا.';

  @override
  String get siloPlaybackUpdateRequired =>
      'يتطلب خادم Silo هذا إصدارًا أحدث من Moonfin للتشغيل.';

  @override
  String get siloPlaybackEndedOnServer => 'تم إنهاء التشغيل على خادم Silo.';

  @override
  String get siloPlaybackStoppedOnServer => 'أُوقف التشغيل على خادم Silo.';

  @override
  String siloPinTitle(String name) {
    return 'رمز PIN الخاص بـ $name';
  }

  @override
  String get siloPinHint => 'رمز PIN';

  @override
  String get siloPinUnlock => 'إلغاء القفل';

  @override
  String get siloPinRemember => 'تذكّر رمز PIN على هذا الجهاز';

  @override
  String get siloPinWrong => 'رمز PIN غير صحيح.';

  @override
  String get siloPinLocked =>
      'تم إدخال رمز PIN خاطئ مرات كثيرة جدًا. حاول مرة أخرى لاحقًا.';

  @override
  String siloPinLockedWait(String wait) {
    return 'تم إدخال رمز PIN خاطئ مرات كثيرة جدًا. حاول مرة أخرى بعد $wait.';
  }

  @override
  String get siloPinFailed => 'تعذّر التحقق من رمز PIN. حاول مرة أخرى.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عرض تشويقي',
      many: '$count عرضًا تشويقيًا',
      few: '$count عروض تشويقية',
      two: 'عرضان تشويقيان',
      one: 'عرض تشويقي واحد',
      zero: 'لا توجد عروض تشويقية',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'العرض التشويقي $number';
  }

  @override
  String get subtitled => 'مُترجَم';

  @override
  String get rommAccount => 'حساب RomM';

  @override
  String get rommAccountIntro =>
      'اربط حسابك في RomM للعب من مكتبتك والاحتفاظ بملفات الحفظ فيه.';

  @override
  String get rommLinkAccount => 'ربط حساب RomM';

  @override
  String get rommLinkInstructions =>
      'سجّل الدخول إلى RomM وأدخل هذا الرمز لربط حسابك.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'امسح رمز QR بهاتفك، أو انتقل إلى $url';
  }

  @override
  String get rommOpen => 'فتح RomM';

  @override
  String get rommWaitingForApproval => 'بانتظار موافقتك على الرمز في RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'مرتبط باسم $username';
  }

  @override
  String get rommLinked => 'تم ربط حسابك في RomM.';

  @override
  String get rommUnlinkNote =>
      'يوقف إلغاء الربط استخدام Moonfin لمفتاح RomM الخاص بك. ويبقى المفتاح في RomM حتى تزيله من رموز API.';

  @override
  String get rommUnlink => 'إلغاء الربط';

  @override
  String get rommLinkExpired =>
      'انتهت صلاحية الرمز قبل الموافقة عليه. أعد الربط للحصول على رمز جديد.';

  @override
  String get rommLinkDenied => 'رُفض الربط في RomM.';

  @override
  String get rommUnreachable =>
      'تعذّر على Moonfin الوصول إلى RomM. حاول مرة أخرى بعد قليل.';

  @override
  String get rommNotAvailable => 'لا يحتوي هذا الخادم على مكتبة RomM.';

  @override
  String get rommAccountLoadFailed => 'تعذّر تحميل حسابك في RomM.';

  @override
  String get reviews => 'المراجعات';

  @override
  String get detailSectionReviews => 'المراجعات';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مراجعة',
      many: '$count مراجعة',
      few: '$count مراجعات',
      two: 'مراجعتان',
      one: 'مراجعة واحدة',
      zero: 'لا توجد مراجعات',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'قراءة على TMDB';

  @override
  String get addServerButtonSubtitle =>
      'عبر العنوان، أو باستخدام حساب Plex أو Emby Connect';

  @override
  String get addServerChooseHow => 'اختر طريقة الاتصال المناسبة.';

  @override
  String get addServerAddressChoice =>
      'خادم Jellyfin أو Emby أو Silo على شبكتك أو عبر الإنترنت';

  @override
  String get addServerPlexChoice => 'استخدم حسابك على Plex للعثور على خوادمه';

  @override
  String get addServerAddressHelp =>
      'العنوان نفسه الذي تفتحه في المتصفح، بما في ذلك رقم المنفذ.';

  @override
  String get addServerDetectNote =>
      'يعمل مع Jellyfin وEmby وSilo. عند إدخال عنوان Plex، تُفتح شاشة تسجيل الدخول إلى Plex.';

  @override
  String addServerChecking(String address) {
    return 'جارٍ التحقق من $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'تحقّق من العنوان والمنفذ، ومن أن الخادم يعمل.';

  @override
  String get addServerFound => 'تم العثور على خادم';

  @override
  String get addServerFoundNote => 'تابع لاختيار مَن سيسجّل الدخول.';

  @override
  String get addServerUseDifferentAddress => 'استخدام عنوان آخر';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فنان',
      many: '$count فنانًا',
      few: '$count فنانين',
      two: 'فنانان',
      one: 'فنان واحد',
      zero: 'لا يوجد فنانون',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أغنية',
      many: '$count أغنية',
      few: '$count أغانٍ',
      two: 'أغنيتان',
      one: 'أغنية واحدة',
      zero: 'لا توجد أغانٍ',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قائمة تشغيل',
      many: '$count قائمة تشغيل',
      few: '$count قوائم تشغيل',
      two: 'قائمتا تشغيل',
      one: 'قائمة تشغيل واحدة',
      zero: 'لا توجد قوائم تشغيل',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرة تشغيل',
      many: '$count مرة تشغيل',
      few: '$count مرات تشغيل',
      two: 'مرتا تشغيل',
      one: 'مرة تشغيل واحدة',
      zero: 'لم يُشغَّل بعد',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'كل الفنانين';

  @override
  String get libraryZToA => 'من ي إلى أ';

  @override
  String get musicSortYear => 'السنة';

  @override
  String get musicFilter => 'تصفية';

  @override
  String get musicGenreFilterTitle => 'تصفية حسب التصنيف';

  @override
  String get openAlbum => 'فتح الألبوم';

  @override
  String get openPlaylist => 'فتح قائمة التشغيل';

  @override
  String get allSongsAToZ => 'كل الأغاني من أ إلى ي';

  @override
  String get musicMix => 'مزيج';

  @override
  String get musicMixEverything => 'كل شيء';

  @override
  String get musicMixEverythingSubtitle => '300 أغنية عشوائية';

  @override
  String get mostPlayed => 'الأكثر تشغيلًا';

  @override
  String get musicMixMostPlayedSubtitle => 'أفضل 100 أغنية لديك';

  @override
  String get musicMixFreshArrivals => 'وصل حديثًا';

  @override
  String get musicMixFreshArrivalsSubtitle => 'أحدث 100 أغنية';

  @override
  String get musicMixRediscover => 'اكتشف مجددًا';

  @override
  String get musicMixRediscoverSubtitle => 'عناصر مفضّلة لم تشغّلها مؤخرًا';

  @override
  String get musicSortMostAlbums => 'الأكثر ألبوماتٍ';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'الكتاب $index من $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر مفضّل',
      many: '$count عنصرًا مفضّلًا',
      few: '$count عناصر مفضّلة',
      two: 'عنصران مفضّلان',
      one: 'عنصر مفضّل واحد',
      zero: 'لا توجد عناصر مفضّلة',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'من ي إلى أ';

  @override
  String get bookSortMostTitles => 'الأكثر أعمالًا';

  @override
  String get bookSurpriseMe => 'فاجئني';

  @override
  String get bookShuffleAudiobooks => 'تشغيل عشوائي للكتب الصوتية';

  @override
  String get bookStartReading => 'بدء القراءة';

  @override
  String get bookOtherBooks => 'كتب أخرى';

  @override
  String get bookDiscoverSearchBooks => 'بحث في Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'بحث في LibriVox';

  @override
  String get bookDiscoverFeatured => 'مميز';

  @override
  String get bookReaderControlsAutoHide => 'تختفي عناصر التحكم تلقائيًا';

  @override
  String get bookReaderControlsStayVisible => 'تبقى عناصر التحكم ظاهرة';

  @override
  String get settingsLivePreview => 'معاينة مباشرة';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'يظهر في معاينة $screen';
  }

  @override
  String get settingsPreviewNotShown => 'لا يظهر في المعاينة';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'الألبومات والفنانون وقوائم التشغيل الصوتية معطّلة جميعها. لإظهار أحدها، انتقل إلى الصفوف، وافتح $group ضمن $disabled، ثم فعّله.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'لإظهار الألبومات أو الفنانين أو قوائم التشغيل الصوتية في الرئيسية، فعّل $setting أولًا. ثم انتقل إلى الصفوف، وافتح $group ضمن $disabled، وفعّل أحدها.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'صف المجموعات معطّل. لإظهاره، انتقل إلى «الصفوف»، وافتح $group ضمن $disabled، ثم فعّله.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'لعرض صف المجموعات في الرئيسية، فعّل $setting أولًا. ثم انتقل إلى «الصفوف»، وافتح $group ضمن $disabled، وفعّله.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'يُخفي وضع الأطفال هذه الصفوف من الرئيسية، لذا لا تؤثّر هذه الإعدادات في ظهورها.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'فعّل صفًا في «الصفوف»، ضمن $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'فعّل $setting، ثم فعّل صفًا في «الصفوف»';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'يُخفي وضع الأطفال هذا العنصر من الرئيسية';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'لا توجد موسيقى لعرضها، لذا لا تعرض الرئيسية هذه الصفوف.';

  @override
  String get settingsPreviewRowsEmpty =>
      'لا يوجد محتوى لعرضه في هذه الصفوف، لذا لا تظهر في الرئيسية.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'لا توجد مجموعات لعرضها، لذا لا تعرض الرئيسية هذا الصف.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'لا يغيّر هذا الإعداد إلا صفوف المجموعة الفردية المضافة في «الصفوف». يبقى صف المجموعات كما هو.';

  @override
  String get settingsPreviewSaved => 'محفوظ';

  @override
  String get smartSearch => 'البحث الذكي';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'البحث الذكي على $seerr';
  }

  @override
  String get calendar => 'التقويم';

  @override
  String get showCalendarButton => 'إظهار زر التقويم';

  @override
  String get showCalendarButtonSubtitle =>
      'إظهار تقويم الحلقات والأفلام القادمة في شريط التنقل';

  @override
  String get calendarFullCalendar => 'التقويم الكامل';

  @override
  String get calendarUpcoming => 'القادم';

  @override
  String get calendarRecentlyAired => 'عُرض مؤخرًا';

  @override
  String get calendarRemindMe => 'ذكّرني';

  @override
  String get calendarReminderSet => 'تم ضبط التذكير';

  @override
  String get calendarReminderFailed => 'تعذّر حفظ التذكير';

  @override
  String get calendarReadyToWatch => 'جاهز للمشاهدة';

  @override
  String get calendarComingUpThisWeek => 'القادم هذا الأسبوع';

  @override
  String get calendarNothingUpcoming => 'لا يوجد شيء قادم';

  @override
  String get calendarNothingRecent => 'لم يُعرض شيء مؤخرًا';

  @override
  String get calendarEmptyDay => 'لا يوجد شيء في هذا اليوم';

  @override
  String get calendarStartsIn => 'يبدأ خلال';

  @override
  String get calendarUnitDays => 'أيام';

  @override
  String get calendarUnitHours => 'ساعة';

  @override
  String get calendarUnitMinutes => 'دقيقة';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day الساعة $time';
  }

  @override
  String get calendarAllDay => 'طوال اليوم';

  @override
  String get calendarBadgeSeriesPremiere => 'العرض الأول للمسلسل';

  @override
  String get calendarBadgeSeasonPremiere => 'موسم جديد';

  @override
  String get calendarBadgeSeasonFinale => 'الحلقة الأخيرة';

  @override
  String get calendarBadgeMidseasonFinale => 'ختام منتصف الموسم';

  @override
  String get calendarBadgeSeriesFinale => 'خاتمة المسلسل';

  @override
  String get calendarBadgeNew => 'جديد';

  @override
  String get calendarStatusInLibrary => 'في المكتبة';

  @override
  String get calendarNotMonitored => 'غير مُتابَع';

  @override
  String get calendarMovieDetails => 'تفاصيل الفيلم';

  @override
  String get calendarProblemAdminsOnly => 'يقتصر التقويم على مشرفي هذا الخادم.';

  @override
  String get calendarProblemNeedsSeerr =>
      'يجب على المسؤول تسجيل الدخول إلى Seerr في Moonfin قبل تحميل التقويم.';

  @override
  String get calendarProblemNotConfigured =>
      'لم يتم ربط أي خادم Sonarr أو Radarr بعد.';

  @override
  String get calendarProblemFailed => 'تعذّر تحميل التقويم.';

  @override
  String get calendarSettingsSubtitle =>
      'النمط وعوامل التصفية وإجراءات التقويم';

  @override
  String get calendarSettingsView => 'عرض';

  @override
  String get calendarSettingsStyle => 'نمط التقويم';

  @override
  String get calendarSettingsStyleDescription =>
      'ما يفتحه زر التقويم. يتوفر عرض الشهر الكامل بضغطة زر واحدة في كلتا الحالتين.';

  @override
  String get calendarSettingsStyleAgenda => 'جدول المواعيد';

  @override
  String get calendarSettingsStyleCountdown => 'العد التنازلي';

  @override
  String get calendarSettingsWeekStart => 'بداية الأسبوع';

  @override
  String get calendarSettingsWhatShows => 'المحتوى المعروض';

  @override
  String get calendarSettingsScope => 'إظهار';

  @override
  String get calendarSettingsScopeDescription =>
      'تحتفظ قائمة «مسلسلاتي» بالمسلسلات التي أضفتها إلى المفضلة أو بدأت مشاهدتها';

  @override
  String get calendarSettingsScopeEverything => 'كل شيء';

  @override
  String get calendarSettingsScopeMyShows => 'مسلسلاتي';

  @override
  String get calendarSettingsUnmonitored => 'تضمين العناصر غير المُتابَعة';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'إدراج الحلقات والأفلام غير المُعدّة للتنزيل في Sonarr وRadarr أيضًا';

  @override
  String get calendarSettingsSpecials => 'الحلقات الخاصة';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'حلقات الموسم 0، مثل المحتويات الإضافية والحلقات الخاصة بالمناسبات';

  @override
  String get calendarSettingsBadges => 'وسوم العرض الأول والحلقة الأخيرة';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'تمييز العروض الأولى والحلقات الختامية والمواسم الجديدة';

  @override
  String get calendarSettingsColorBy => 'التلوين حسب';

  @override
  String get calendarSettingsColorByDescription =>
      'يميّز النوع بين الحلقات والأفلام. تُظهر الحالة ما هو متاح في مكتبتك أو قادم أو مفقود.';

  @override
  String get calendarSettingsColorByType => 'النوع';

  @override
  String get calendarSettingsImageType => 'صورة البطاقة';

  @override
  String get calendarSettingsImageTypeDescription =>
      'العمل الفني في صفوف العد التنازلي';

  @override
  String get calendarSettingsSpoilerSafe => 'خالٍ من حرق الأحداث';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'إخفاء عناوين الحلقات ولقطاتها للمسلسلات التي لم تواكبها بعد';

  @override
  String get calendarSettingsActions => 'الإجراءات';

  @override
  String get calendarSettingsSelectAction => 'تحديد عنصر';

  @override
  String get calendarSettingsSelectActionDescription =>
      'الإجراء عند الضغط على زر «موافق» أو النقر على عنصر في مكتبتك بالفعل';

  @override
  String get calendarSettingsSelectDetails => 'فتح التفاصيل';

  @override
  String get calendarSettingsSelectPlay => 'التشغيل عند التوفر في المكتبة';

  @override
  String get calendarSettingsRequestButton => 'زر الطلب';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'إظهار زر الطلب عبر Seerr للأفلام والمواسم غير المتوفرة';

  @override
  String get calendarSettingsReminders => 'التذكيرات';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'إظهار زر «ذكّرني» لإرسال إشعار عند إضافة العمل إلى مكتبتك';

  @override
  String get calendarRowSeeAll => 'بطاقة «عرض الكل»';

  @override
  String get calendarRowSeeAllSubtitle =>
      'إنهاء صفوف المحتوى القادم ببطاقة تفتح التقويم';

  @override
  String get showNextAirDate => 'تاريخ العرض القادم في النهاية';

  @override
  String get showNextAirDateSubtitle =>
      'عندما لا تكون الحلقة التالية في مكتبتك بعد، تعرض بطاقة نهاية الحلقة موعد عرضها';

  @override
  String get afterHoursTitle => 'بعد ساعات العمل';

  @override
  String get afterHoursUnlocked => 'تم فتح «بعد ساعات العمل»';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تبقّت $count ضغطة',
      many: 'تبقّت $count ضغطة',
      few: 'تبقّت $count ضغطات',
      two: 'تبقّت ضغطتان',
      one: 'تبقّت ضغطة واحدة',
      zero: 'لم تتبقَّ أي ضغطة',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تبقّت $count نقرة',
      many: 'تبقّت $count نقرة',
      few: 'تبقّت $count نقرات',
      two: 'تبقّت نقرتان',
      one: 'تبقّت نقرة واحدة',
      zero: 'لم تتبقَّ أي نقرة',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'لعب';

  @override
  String get afterHoursLeaderboards => 'لوحات الصدارة';

  @override
  String get afterHoursTop3 => 'أفضل 3 نتائج';

  @override
  String afterHoursScoresFrom(String server) {
    return 'نتائج $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'النتائج على هذا الجهاز';

  @override
  String get afterHoursGameOver => 'انتهت اللعبة';

  @override
  String afterHoursNewRank(int rank) {
    return 'ترتيب جديد: #$rank في لوحة الصدارة';
  }

  @override
  String get afterHoursPlayAgain => 'إعادة اللعب';

  @override
  String get afterHoursBackToArcade => 'العودة إلى صالة الألعاب';

  @override
  String get afterHoursArcade => 'الأركيد';

  @override
  String get afterHoursLandscapeNote =>
      'تتحول الشاشة إلى الوضع الأفقي أثناء اللعب';

  @override
  String get afterHoursTouch => 'اللمس';

  @override
  String get afterHoursNewTag => 'جديد';

  @override
  String get afterHoursNoScores => 'لا توجد نتائج بعد';

  @override
  String get afterHoursPerfect => 'مثالي';

  @override
  String get afterHoursBoxSet => 'مجموعة أفلام';

  @override
  String get afterHoursBufferRun => 'سباق التخزين المؤقت';

  @override
  String get afterHoursBufferRunGenre => 'جري لا نهائي بعكس الجاذبية';

  @override
  String get afterHoursBufferRunPitch =>
      'أصبح للعدّاء في شاشة التحميل أخيرًا مكان يركض إليه. بقفزة مزدوجة، تقلبه الجاذبية إلى السقف.';

  @override
  String get afterHoursBufferRunRemote =>
      'اضغط موافق للقفز، ومجددًا في الهواء لتبديل الجهة. اضغط أسفل للانزلاق. وعلى السقف يتبادل زرا أعلى وأسفل وظيفتيهما.';

  @override
  String get afterHoursBufferRunTouch =>
      'انقر للقفز، وانقر مجددًا في الهواء لقلب الجاذبية. اسحب نحو جهة الجري للانزلاق.';

  @override
  String get afterHoursFastForward => 'التقديم السريع';

  @override
  String get afterHoursFastForwardGenre => 'جري في ثلاثة مسارات';

  @override
  String get afterHoursFastForwardPitch =>
      'انطلاقة سريعة عبر ثلاثة ممرات في بهو السينما. اقفز فوق العوائق المنخفضة، وتذكّر أن عربات الفشار لا تُفسح الطريق لأحد.';

  @override
  String get afterHoursFastForwardRemote =>
      'السهمان العلوي والسفلي لتغيير المسار. زر موافق للقفز.';

  @override
  String get afterHoursFastForwardTouch =>
      'اسحب للأعلى أو للأسفل لتغيير المسار. انقر للقفز.';

  @override
  String get afterHoursCableCrawl => 'زحف الكابل';

  @override
  String get afterHoursCableCrawlGenre => 'زاحف الشبكة';

  @override
  String get afterHoursCableCrawlPitch =>
      'وجّه كابل HDMI خلف خزانة التلفاز وأوصله بالإشارة. كل شريط إشارة يزيد طوله.';

  @override
  String get afterHoursCableCrawlRemote =>
      'الأسهم للانعطاف. الكابل لا يتوقف أبدًا.';

  @override
  String get afterHoursCableCrawlTouch => 'اسحب للانعطاف.';

  @override
  String get afterHoursCaseStack => 'تكديس العلب';

  @override
  String get afterHoursCaseStackGenre => 'تكديس بزر واحد';

  @override
  String get afterHoursCaseStackPitch =>
      'ابنِ برجًا بارتفاع الرف من علب Blu-ray، تمثل كل علبة عملًا من مكتبتك. سيُقصّ أي جزء يتجاوز الحافة، لذا أسقطها بدقة تامة.';

  @override
  String get afterHoursCaseStackRemote => 'زر موافق لإسقاط العلبة.';

  @override
  String get afterHoursCaseStackTouch => 'انقر في أي مكان للإسقاط.';

  @override
  String get afterHoursPixelPurge => 'تطهير البكسلات';

  @override
  String get afterHoursPixelPurgeGenre => 'كسر الكتل بالمضرب';

  @override
  String get afterHoursPixelPurgePitch =>
      'ملأ الترميز السيئ الصورة بتشوهات مربعة تزحف للأسفل قليلًا كل ثانية. اجعل زر التشغيل يرتد عن شريط التقديم لمحوها قبل أن تصل إليه.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'اليسار واليمين لتحريك شريط التقديم. تنطلق الكرة تلقائيًا.';

  @override
  String get afterHoursPixelPurgeTouch => 'اسحب لتحريك شريط التقديم.';

  @override
  String get afterHoursHowToPlay => 'طريقة اللعب';

  @override
  String get afterHoursStart => 'بدء';

  @override
  String get afterHoursBackToGame => 'العودة إلى اللعبة';

  @override
  String get afterHoursEnemies => 'الأعداء';

  @override
  String get afterHoursObstacles => 'العقبات';

  @override
  String get afterHoursPowerups => 'التعزيزات';

  @override
  String get afterHoursCastShieldLine => 'درع يتحمّل ضربة واحدة.';

  @override
  String get afterHoursCastPointsLine => '25 نقطة لكل حبة.';

  @override
  String get afterHoursCastLagBat => 'خفاش التأخير';

  @override
  String get afterHoursCastLagBatLine => 'ينقضّ على ارتفاع الرأس. انزلق تحته.';

  @override
  String get afterHoursCastGremlin => 'عفريت التشويش';

  @override
  String get afterHoursCastGremlinLine =>
      'يقفز نحوك على الأرضية أو السقف. اقفز فوقه.';

  @override
  String get afterHoursCastCable => 'لفافة الكابل';

  @override
  String get afterHoursCastCableLine =>
      'منخفضة على الأرضية أو السقف. اقفز فوقها.';

  @override
  String get afterHoursCastBanner => 'بانر التخزين المؤقت';

  @override
  String get afterHoursCastBannerLine =>
      'انزلق أسفل اللافتة. عمودها يُشكّل جدارًا على الجانب الآخر.';

  @override
  String get afterHoursCastSkipIntro => 'تخطي المقدمة';

  @override
  String get afterHoursCastSkipIntroLine =>
      'اندفاع لمدة ثلاث ثوانٍ يحطّم أي شيء.';

  @override
  String get afterHoursCastPopcorn => 'فشار';

  @override
  String get afterHoursCastRollingReel => 'بكرة فيلم منفلتة';

  @override
  String get afterHoursCastRollingReelLine =>
      'تتدحرج في مسارك أسرع من ركضك. اقفز فوقها.';

  @override
  String get afterHoursCastUsher => 'مُرشِد القاعة';

  @override
  String get afterHoursCastUsherLine => 'يسير نحوك ويغيّر مساره مرة واحدة.';

  @override
  String get afterHoursCastVelvetRope => 'حبل مخملي';

  @override
  String get afterHoursCastVelvetRopeLine => 'منخفض. اقفز فوقه أو غيّر مسارك.';

  @override
  String get afterHoursCastPopcornCart => 'عربة الفشار';

  @override
  String get afterHoursCastPopcornCartLine =>
      'مرتفعة جدًا ولا يمكن القفز فوقها. غيّر مسارك.';

  @override
  String get afterHoursCastFrontRowPass => 'بطاقة الصف الأول';

  @override
  String get afterHoursCastMagnet => 'مغناطيس';

  @override
  String get afterHoursCastMagnetLine =>
      'يجذب التذاكر من كل مسار لمدة ثماني ثوانٍ.';

  @override
  String get afterHoursCastTicket => 'تذكرة';

  @override
  String get afterHoursCastBug => 'حشرة التشويش';

  @override
  String get afterHoursCastBugLine => 'تتجول عشوائيًا.';

  @override
  String get afterHoursCastTangle => 'عقدة الأسلاك';

  @override
  String get afterHoursCastTangleLine => 'تطارد قابسك ببطء.';

  @override
  String get afterHoursCastStatic => 'تشويش';

  @override
  String get afterHoursCastStaticLine =>
      'خلية معطّلة. تظهر واحدة كل ثلاث إشارات.';

  @override
  String get afterHoursCastBrick => 'محوّل طاقة';

  @override
  String get afterHoursCastBrickLine => 'كتلة بحجم 2×2 تظهر كل خمس إشارات.';

  @override
  String get afterHoursCastGhost => 'شبح';

  @override
  String get afterHoursCastGhostLine =>
      'خمس ثوانٍ تتيح لك المرور عبر كل شيء عدا الحافة.';

  @override
  String get afterHoursCastSnip => 'قصّ';

  @override
  String get afterHoursCastSnipLine => 'يقصّ نصف الكابل مقابل نقاط إضافية.';

  @override
  String get afterHoursCastSignal => 'إشارة';

  @override
  String get afterHoursCastSignalLine => 'نقاط، ومقطعان إضافيان.';

  @override
  String get afterHoursCastShelfCat => 'قطّ الرف';

  @override
  String get afterHoursCastShelfCatLine =>
      'يضرب العلبة فور دخولها فتنزلق بسرعة أكبر.';

  @override
  String get afterHoursCastBluCase => 'علبة Blu-ray';

  @override
  String get afterHoursCastBluCaseLine =>
      'عمل من مكتبتك. يُقصّ الجزء الزائد منه.';

  @override
  String get afterHoursCastSteelbook => 'علبة معدنية';

  @override
  String get afterHoursCastSteelbookLine =>
      'واحدة كل عشر علب. تنزلق بسرعة أكبر بكثير.';

  @override
  String get afterHoursCastPerfect => 'إسقاط مثالي';

  @override
  String get afterHoursCastPerfectLine =>
      'أسقطها بدقة تامة ليزداد عرض البرج قليلًا.';

  @override
  String get afterHoursCastBoxSet => 'مجموعة أفلام';

  @override
  String get afterHoursCastBoxSetLine =>
      'ثلاثة إسقاطات مثالية متتالية تجعله أعرض بكثير.';

  @override
  String get afterHoursCastDeadPixel => 'بكسل معطّل';

  @override
  String get afterHoursCastDeadPixelLine =>
      'يسقط من الكتل المُزالة. التقاطه يُقلّص شريط التمرير.';

  @override
  String get afterHoursCastMacroblock => 'كتلة ماكرو';

  @override
  String get afterHoursCastMacroblockLine => 'ضربة واحدة تزيلها.';

  @override
  String get afterHoursCastKeyframe => 'إطار مفتاحي';

  @override
  String get afterHoursCastKeyframeLine => 'يتطلب ثلاث ضربات ويُسقط تعزيزًا.';

  @override
  String get afterHoursCastHdrLine => 'شريط تمرير بعرض مضاعف لمدة ثماني ثوانٍ.';

  @override
  String get afterHoursCastBufferNet => 'مخزن مؤقت';

  @override
  String get afterHoursCastBufferNetLine =>
      'شبكة أسفل شريط التمرير تنقذك من إخفاق واحد.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'انقر للقفز، ومجددًا في الهواء لقلب الجاذبية. اسحب نحو جهة الجري للانزلاق.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'زرا يسار ويمين لتحريك شريط التمرير.';

  @override
  String get remoteMediaNotificationTitle => 'إشعار التشغيل عن بُعد';

  @override
  String get remoteMediaNotificationSubtitle =>
      'إظهار عناصر التحكم بالوسائط في النظام عند المشاهدة على جهاز آخر';

  @override
  String get remoteActivityWatching => 'المشاهدة على Moonfin';

  @override
  String get remoteActivityListening => 'الاستماع على Moonfin';

  @override
  String get clickpadSeeking => 'السماح بالتقديم والترجيع عبر لوحة النقر';

  @override
  String get clickpadSeekingDescription =>
      'تحديد متى يُسمح بالتقديم والترجيع عند الضغط يسارًا أو يمينًا أو السحب على لوحة اللمس. وبخلاف ذلك، يُظهر الإجراء الأول عناصر التحكم.';

  @override
  String get clickpadSeekingControlsVisible => 'عند ظهور عناصر التحكم';

  @override
  String get clickpadSeekingPausedOnly => 'أثناء الإيقاف المؤقت فقط';

  @override
  String get topNavbarStyle => 'نمط الشريط العلوي';

  @override
  String get topNavbarStyleClassic => 'كلاسيكي';

  @override
  String get topNavbarStyleTabline => 'تبويبات خطّية';

  @override
  String get topNavbarStyleAtlas => 'أطلس';

  @override
  String get topNavbarStyleClassicHint => 'الشريط القياسي';

  @override
  String get topNavbarStyleTablineHint =>
      'تبويبات نصية بخط سفلي، دون خلفية بيضاوية';

  @override
  String get topNavbarStyleAtlasHint =>
      'تفتح التبويبات لوحة تضم اختصارات وأعمالًا فنية';

  @override
  String get sidebarStyle => 'نمط الشريط الجانبي';

  @override
  String get sidebarStyleClassic => 'كلاسيكي';

  @override
  String get sidebarStyleReel => 'بكرة';

  @override
  String get sidebarStyleMosaic => 'فسيفساء';

  @override
  String get sidebarStyleClassicHint => 'الشريط الجانبي القياسي';

  @override
  String get sidebarStyleReelHint => 'عجلة دوّارة للتنقل بين الأقسام';

  @override
  String get sidebarStyleMosaicHint =>
      'لوحة مربعات تعرض الأعمال الفنية للمكتبات';

  @override
  String navContinueIn(String section) {
    return 'المتابعة في $section';
  }

  @override
  String navFeatured(String title) {
    return 'مميز: $title';
  }

  @override
  String get navOpenMenu => 'فتح القائمة';

  @override
  String get navReelSwipeHint => 'اسحب لتدويرها، وانقر في المنتصف للانتقال';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'لأنك تحب $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'لأنك شاهدت';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'لأنك شاهدت $title';
  }

  @override
  String get siloSectionForYou => 'خصيصًا لك';

  @override
  String get siloSectionHiddenGems => 'جواهر خفية';

  @override
  String get siloSectionHighlyRatedInLibrary => 'الأعلى تقييمًا في مكتبتك';

  @override
  String get siloSectionNextInYourSeries => 'التالي في مسلسلاتك';

  @override
  String get siloSectionPickedFromYourHistory => 'مختارة من سجلك';

  @override
  String get siloSectionPopularOnServer => 'رائج على هذا الخادم';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'نال إعجاب ملفات شخصية مشابهة لك';

  @override
  String get siloSectionRandomPicks => 'مختارات عشوائية';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'الكتب الصوتية المضافة مؤخرًا';

  @override
  String get siloSectionRecentlyAddedEbooks =>
      'الكتب الإلكترونية المضافة مؤخرًا';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'المضاف مؤخرًا في $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'المانجا المضافة مؤخرًا';

  @override
  String get siloSectionRecentlyAddedMovies => 'الأفلام المضافة مؤخرًا';

  @override
  String get siloSectionRecentlyAddedTv => 'المسلسلات المضافة مؤخرًا';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'الكتب الصوتية الصادرة مؤخرًا';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'الكتب الإلكترونية الصادرة مؤخرًا';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'الحلقات الصادرة مؤخرًا في $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'الصادر مؤخرًا في $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'المانجا الصادرة مؤخرًا';

  @override
  String get siloSectionRecentlyReleasedMovies => 'الأفلام الصادرة مؤخرًا';

  @override
  String get siloSectionRecommendedForYou => 'توصيات لك';

  @override
  String get siloSectionReturningShows => 'المسلسلات العائدة';

  @override
  String get siloSectionSeasonalChristmasClassics => 'كلاسيكيات عيد الميلاد';

  @override
  String get siloSectionSeasonalChristmasComedies => 'كوميديا عيد الميلاد';

  @override
  String get siloSectionSeasonalChristmasFamily => 'عيد الميلاد للعائلة';

  @override
  String get siloSectionSeasonalChristmasFavorites =>
      'أعمال عيد الميلاد المفضلة';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'عيد الميلاد من Hallmark';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'كوميديا عيد الميلاد الرومانسية';

  @override
  String get siloSectionSeasonalEasterFaith => 'قصص عيد الفصح';

  @override
  String get siloSectionSeasonalEasterFamily => 'أفلام عيد الفصح';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites => 'مفضلات العائلة';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'سهرة أفلام عائلية';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'رسوم متحركة للهالوين';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'الهالوين للعائلة';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'مفضلات الهالوين';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'رعب الهالوين';

  @override
  String get siloSectionSeasonalHalloweenTv => 'مسلسلات الهالوين';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'أفلام رأس السنة';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons => 'رسوم صباح السبت';

  @override
  String get siloSectionSeasonalSaturdayMorningModern => 'مفضلات صباح السبت';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'صباح السبت في التسعينيات';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'الأفلام الإيرلندية';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'المسلسلات الإيرلندية';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'أضخم أفلام الصيف';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'أفلام الصيف الكلاسيكية';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'حنين إلى الصيف';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'أفلام عيد الشكر';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'مفضلات تبعث على البهجة';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'مفضلات عيد الحب';

  @override
  String get siloSectionSeasonalValentinesLoveStories => 'قصص حب كلاسيكية';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'الدراما الرومانسية';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'كوميديا رومانسية لعيد الحب';

  @override
  String get siloSectionSeasonalPicks => 'مختارات موسمية';

  @override
  String siloSectionTopGenre(String genre) {
    return 'أبرز $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'أبرز مختارات اليوم';

  @override
  String get siloSectionTopRated => 'الأعلى تقييمًا';

  @override
  String get siloSectionTopRatedMovies => 'الأفلام الأعلى تقييمًا';

  @override
  String get siloSectionTopRatedTv => 'المسلسلات الأعلى تقييمًا';

  @override
  String get siloSectionTrendingOnServer => 'الأكثر رواجًا على الخادم';

  @override
  String get siloSectionTrendingThisWeek => 'الأكثر رواجًا هذا الأسبوع';

  @override
  String get recordingsScopeMine => 'الخاصة بي';

  @override
  String get recordingsScopeEveryone => 'الجميع';

  @override
  String get myRecordings => 'تسجيلاتي';

  @override
  String get myRecordingsEmpty => 'ستظهر التسجيلات التي تجدولها هنا.';

  @override
  String get addToMyRecordings => 'إضافة إلى تسجيلاتي';

  @override
  String get addedToMyRecordings => 'أُضيف إلى تسجيلاتي';

  @override
  String get addSeriesToMyRecordings => 'إضافة المسلسل إلى تسجيلاتي';

  @override
  String ownerRecordingOne(String name) {
    return 'يسجّل $name هذا العنصر';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return 'يسجّل $first و$second هذا العنصر';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مستخدم آخر يسجّلون هذا',
      many: '$count مستخدمًا آخر يسجّلون هذا',
      few: '$count مستخدمين آخرين يسجّلون هذا',
      two: 'مستخدمان آخران يسجّلان هذا',
      one: 'مستخدم واحد آخر يسجّل هذا',
      zero: 'لا يوجد مستخدمون آخرون يسجّلون هذا',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name ينتظر هذا أيضًا';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first و$second ينتظران هذا أيضًا';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مستخدم آخر ينتظرون هذا أيضًا',
      many: '$count مستخدمًا آخر ينتظرون هذا أيضًا',
      few: '$count مستخدمين آخرين ينتظرون هذا أيضًا',
      two: 'مستخدمان آخران ينتظران هذا أيضًا',
      one: 'مستخدم واحد آخر ينتظر هذا أيضًا',
      zero: 'لا يوجد مستخدمون آخرون ينتظرون هذا أيضًا',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'هذا أيضًا في «تسجيلاتي» لدى $name. سيؤدي الإلغاء إلى إيقافه للجميع.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'هذا أيضًا في «تسجيلاتي» لدى $first و$second. سيؤدي الإلغاء إلى إيقافه للجميع.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'يحتفظ $count مستخدم آخر بهذا أيضًا في «تسجيلاتي». سيؤدي الإلغاء إلى إيقافه للجميع.',
      many:
          'يحتفظ $count مستخدمًا آخر بهذا أيضًا في «تسجيلاتي». سيؤدي الإلغاء إلى إيقافه للجميع.',
      few:
          'يحتفظ $count مستخدمين آخرين بهذا أيضًا في «تسجيلاتي». سيؤدي الإلغاء إلى إيقافه للجميع.',
      two: 'يحتفظ مستخدمان آخران بهذا أيضًا في «تسجيلاتي». سيؤدي الإلغاء إلى إيقافه للجميع.',
      one: 'يحتفظ مستخدم واحد آخر بهذا أيضًا في «تسجيلاتي». سيؤدي الإلغاء إلى إيقافه للجميع.',
      zero: 'لا يحتفظ أي مستخدم آخر بهذا أيضًا في «تسجيلاتي». سيؤدي الإلغاء إلى إيقافه للجميع.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return 'هذا العنصر موجود أيضًا في «تسجيلاتي» لدى $name. سيزيله الحذف للجميع.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return 'هذا العنصر موجود أيضًا في «تسجيلاتي» لدى $first و$second. سيزيله الحذف للجميع.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'يحتفظ $count مستخدم آخر بهذا أيضًا في «تسجيلاتي». سيؤدي الحذف إلى إزالته للجميع.',
      many:
          'يحتفظ $count مستخدمًا آخر بهذا أيضًا في «تسجيلاتي». سيؤدي الحذف إلى إزالته للجميع.',
      few:
          'يحتفظ $count مستخدمين آخرين بهذا أيضًا في «تسجيلاتي». سيؤدي الحذف إلى إزالته للجميع.',
      two: 'يحتفظ مستخدمان آخران بهذا أيضًا في «تسجيلاتي». سيؤدي الحذف إلى إزالته للجميع.',
      one: 'يحتفظ مستخدم واحد آخر بهذا أيضًا في «تسجيلاتي». سيؤدي الحذف إلى إزالته للجميع.',
      zero: 'لا يحتفظ أي مستخدم آخر بهذا أيضًا في «تسجيلاتي». سيؤدي الحذف إلى إزالته للجميع.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'الاحتفاظ';

  @override
  String get sharedCancelForEveryone => 'إلغاء للجميع';

  @override
  String get sharedDeleteForEveryone => 'حذف للجميع';

  @override
  String get sharedSeriesChange =>
      'يسجّل مستخدمون آخرون هذا المسلسل أيضًا. تسري التغييرات على الجميع.';

  @override
  String get sharedKeepAsIs => 'الإبقاء عليه كما هو';

  @override
  String get sharedChangeForEveryone => 'تغيير للجميع';

  @override
  String get showOriginalTitle => 'إظهار العنوان الأصلي';

  @override
  String get showOriginalTitleDetailsDescription =>
      'عرض العنوان الأصلي في صفحات التفاصيل عند اختلافه عن العنوان باللغة المحلية';

  @override
  String get showOriginalTitleLibraryDescription =>
      'عرض العنوان الأصلي على عناصر المكتبة عند اختلافه عن العنوان باللغة المحلية';

  @override
  String get originalTitleModeOff => 'إيقاف';

  @override
  String get originalTitleModeReplace => 'إظهار العنوان الأصلي';

  @override
  String get originalTitleModeSubtitle => 'إظهار كعنوان فرعي';

  @override
  String get originalTitleModeParentheses => 'إظهار بين قوسين';

  @override
  String get readerLayoutSingle => 'صفحة واحدة';

  @override
  String get readerLayoutTwoPage => 'صفحتان';

  @override
  String get readerLayoutVertical => 'عمودي';

  @override
  String get readerRightToLeft => 'من اليمين إلى اليسار (مانغا)';

  @override
  String get readerLeftToRight => 'من اليسار إلى اليمين';

  @override
  String get readerThumbnails => 'الصور المصغرة';

  @override
  String get readerHighlight => 'تمييز';

  @override
  String get readerHighlightSaved => 'تم حفظ التمييز';

  @override
  String get readerTextSelected => 'تم تحديد النص';

  @override
  String get readerSearchInDocument => 'ابحث في المستند';

  @override
  String get readerContents => 'المحتويات';

  @override
  String get readerHighlights => 'التمييزات';

  @override
  String get readerNoHighlights => 'لا توجد تمييزات بعد';

  @override
  String get readerSettings => 'إعدادات القراءة';

  @override
  String get readerThemeOriginal => 'أصلي';

  @override
  String get readerThemePaper => 'ورقي';

  @override
  String get readerThemeQuiet => 'خافت';

  @override
  String get readerThemeCalm => 'هادئ';

  @override
  String get readerThemeNight => 'ليلي';

  @override
  String get readerFontSystem => 'النظام';

  @override
  String get readerFontSerif => 'بزوائد';

  @override
  String get readerFontSans => 'بدون زوائد';

  @override
  String get readerFontMono => 'أحادي العرض';

  @override
  String get readerJustify => 'ضبط النص';

  @override
  String get readerBold => 'عريض';

  @override
  String get readerScroll => 'التمرير';

  @override
  String get readerInvertColors => 'عكس الألوان';

  @override
  String get readerMarkRead => 'تحديد كمقروء';

  @override
  String get readerReload => 'إعادة تحميل';

  @override
  String get readerFontBook => 'الكتاب';

  @override
  String get readerLinkFailed => 'تعذّر فتح هذا الرابط';

  @override
  String get readerFitPage => 'ملاءمة الصفحة';

  @override
  String get readerFitWidth => 'ملاءمة العرض';

  @override
  String get readerFitHeight => 'ملاءمة الارتفاع';

  @override
  String get readerZoom => 'تكبير';

  @override
  String get readerReadNextIssue => 'قراءة العدد التالي';

  @override
  String get readerPdfWrongPassword => 'كلمة المرور هذه لا تفتح ملف PDF';

  @override
  String get shufflePickBadge => 'ساعدني في الاختيار';

  @override
  String shufflePickProgress(int current, int total) {
    return 'السؤال $current من $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current من $total';
  }

  @override
  String get shufflePickYourAnswers => 'إجاباتك';

  @override
  String get shufflePickChange => 'تغيير';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'السؤال $number';
  }

  @override
  String get shufflePickTypeTitle => 'فيلم أم مسلسل؟';

  @override
  String get shufflePickTypeSub => 'اختر أحدهما، أو اترك الاختيار مفتوحًا.';

  @override
  String get shufflePickMovie => 'فيلم';

  @override
  String get shufflePickShow => 'مسلسل';

  @override
  String get shufflePickEither => 'أيّ منهما';

  @override
  String get shufflePickAnythingGoes => 'كل الخيارات متاحة';

  @override
  String get shufflePickMovieOrShow => 'فيلم أو مسلسل';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString فيلم',
      many: '$countString فيلمًا',
      few: '$countString أفلام',
      two: 'فيلمان',
      one: 'فيلم واحد',
      zero: 'لا توجد أفلام',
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
      other: '$countString مسلسل',
      many: '$countString مسلسلًا',
      few: '$countString مسلسلات',
      two: 'مسلسلان',
      one: 'مسلسل واحد',
      zero: 'لا توجد مسلسلات',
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
      other: '$countString عمل',
      many: '$countString عملًا',
      few: '$countString أعمال',
      two: 'عملان',
      one: 'عمل واحد',
      zero: 'لا توجد أعمال',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'أي مكتبة؟';

  @override
  String get shufflePickLibrarySubMovies =>
      'لا تُعرض إلا المكتبات التي تضم أفلامًا.';

  @override
  String get shufflePickLibrarySubShows =>
      'لا تُعرض إلا المكتبات التي تضم مسلسلات.';

  @override
  String get shufflePickLibrarySubBoth =>
      'لا تُعرض إلا المكتبات التي تضم أفلامًا أو مسلسلات.';

  @override
  String get shufflePickAllLibraries => 'كل المكتبات';

  @override
  String get shufflePickGenreTitle => 'هل تفكّر في تصنيف معيّن؟';

  @override
  String get shufflePickGenreSub => 'اختر تصنيفًا، أو اترك الاختيار مفتوحًا.';

  @override
  String get shufflePickAnyGenre => 'أي تصنيف';

  @override
  String get shufflePickTimeTitle => 'كم لديك من الوقت؟';

  @override
  String get shufflePickTimeSub => 'لن نختار إلا أفلامًا تناسب وقتك.';

  @override
  String get shufflePickTimeShort => 'أقل من 90 دقيقة';

  @override
  String get shufflePickTimeShortHint => 'مشاهدة سريعة';

  @override
  String get shufflePickTimeNormal => 'نحو ساعتين';

  @override
  String get shufflePickTimeNormalHint => 'سهرة أفلام معتادة';

  @override
  String get shufflePickTimeLong => 'فيلم ملحمي';

  @override
  String get shufflePickTimeLongHint => 'لا مانع من الأفلام الطويلة';

  @override
  String get shufflePickDoesntMatter => 'لا يهم';

  @override
  String get shufflePickAnyLength => 'أي مدة';

  @override
  String get shufflePickSeenTitle => 'هل شاهدته من قبل؟';

  @override
  String get shufflePickSeenSub => 'اكتفِ بالجديد، أو عُد إلى عمل مفضّل قديم.';

  @override
  String get shufflePickSomethingNew => 'عمل جديد';

  @override
  String get shufflePickSomethingNewHint => 'لم أشاهده من قبل';

  @override
  String get shufflePickRewatch => 'إعادة مشاهدة';

  @override
  String get shufflePickRewatchHint => 'عمل مفضّل قديم';

  @override
  String get shufflePickSeenOrNot => 'مُشاهَد أم لا';

  @override
  String get shufflePickProgressTitle => 'عمل جديد أم متابعة المشاهدة؟';

  @override
  String get shufflePickProgressSub => 'ابدأ مسلسلًا جديدًا أو تابع آخر بدأته.';

  @override
  String get shufflePickStartNew => 'بدء مسلسل جديد';

  @override
  String get shufflePickStartNewHint => 'مسلسلات لم تبدأها بعد';

  @override
  String get shufflePickKeepWatching => 'متابعة المشاهدة';

  @override
  String get shufflePickKeepWatchingHint => 'أكمل من حيث توقفت';

  @override
  String get shufflePickNewOrStarted => 'جديد أم قيد المشاهدة';

  @override
  String get shufflePickSurprise => 'فاجئني';

  @override
  String get shufflePickPicked => 'اخترناه لك';

  @override
  String get shufflePickClosest => 'الأقرب تطابقًا';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'لم يطابق أي عمل جميع إجاباتك، لذا يتجاهل هذا الاقتراح إجاباتك عن $answers.',
      many:
          'لم يطابق أي عمل جميع إجاباتك، لذا يتجاهل هذا الاقتراح إجاباتك عن $answers.',
      few:
          'لم يطابق أي عمل جميع إجاباتك، لذا يتجاهل هذا الاقتراح إجاباتك عن $answers.',
      two:
          'لم يطابق أي عمل جميع إجاباتك، لذا يتجاهل هذا الاقتراح إجابتيك عن $answers.',
      one:
          'لم يطابق أي عمل جميع إجاباتك، لذا يتجاهل هذا الاقتراح إجابتك عن $answers.',
      zero: 'لم يطابق أي عمل جميع إجاباتك.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'حالة المشاهدة';

  @override
  String get shufflePickRelaxProgress => 'جديد أم قيد المشاهدة';

  @override
  String get shufflePickRelaxTime => 'المدة';

  @override
  String get shufflePickRelaxGenre => 'التصنيف';

  @override
  String get shufflePickRelaxLibrary => 'المكتبة';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first و$second';
  }

  @override
  String get shufflePickMoreInfo => 'مزيد من المعلومات';

  @override
  String get shufflePickNotThisOne => 'ليس هذا';

  @override
  String get shufflePickShuffleAgain => 'اختيار عشوائي آخر';

  @override
  String get shufflePickStartOver => 'البدء من جديد';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'الاقتراح $current من أصل $totalString نتيجة مطابقة',
      many: 'الاقتراح $current من أصل $totalString نتيجة مطابقة',
      few: 'الاقتراح $current من أصل $totalString نتائج مطابقة',
      two: 'الاقتراح $current من أصل نتيجتين مطابقتين',
      one: 'الاقتراح $current من أصل نتيجة مطابقة واحدة',
      zero: 'لا توجد نتائج مطابقة',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'خيارات مناسبة أيضًا';

  @override
  String get shufflePickInProgress => 'قيد المشاهدة';

  @override
  String get shufflePickNothing => 'لا توجد خيارات متاحة';

  @override
  String get shufflePickLoadFailed => 'تعذّر التحميل من الخادم.';

  @override
  String get subtitleSyncTitle => 'مزامنة مع الصوت';

  @override
  String get subtitleSyncAction => 'مزامنة';

  @override
  String get subtitleSyncReset => 'إعادة ضبط التوقيت';

  @override
  String get subtitleSyncOriginalTiming => 'التوقيت الأصلي';

  @override
  String get subtitleSyncHint =>
      'يستمع الخادم إلى الصوت ويضبط توقيت الترجمة لتتطابق معه. قد يستغرق ذلك بضع دقائق في الفيديوهات الطويلة.';

  @override
  String get subtitleSyncQueued => 'في انتظار الخادم';

  @override
  String get subtitleSyncAnalyzing => 'جارٍ الاستماع إلى الصوت';

  @override
  String get subtitleSyncMatching => 'تجري مطابقة الترجمة';

  @override
  String get subtitleSyncAlreadySynced => 'الترجمة متطابقة مع الصوت بالفعل.';

  @override
  String get subtitleSyncNoMatch =>
      'هذه الترجمة لا تتطابق مع الصوت. يُرجَّح أنها لإصدار آخر.';

  @override
  String get subtitleSyncNoAudio => 'يتعذّر على الخادم قراءة صوت هذا الفيديو.';

  @override
  String get subtitleSyncUnavailable =>
      'يتعذّر على الخادم مزامنة الترجمة الآن. حاول مرة أخرى لاحقًا.';

  @override
  String get subtitleSyncChanged =>
      'تغيّرت الترجمة أثناء مزامنتها. حاول مرة أخرى.';

  @override
  String get subtitleSyncFailed => 'تعذّرت مزامنة الترجمة.';

  @override
  String get subtitleSyncResetDone => 'تمت استعادة التوقيت الأصلي.';

  @override
  String get subtitleSyncError => 'تعذّر الوصول إلى مزامنة الترجمة على الخادم.';

  @override
  String get subtitleSyncForbidden =>
      'لا يملك هذا الحساب صلاحية مزامنة الترجمة.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'تمت المزامنة ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'لا يزال الخادم يزامن الترجمة. سيظهر التوقيت الجديد عند تحميلها في المرة القادمة.';

  @override
  String get favoriteMoviesRow => 'الأفلام المفضلة';

  @override
  String get favoriteSeriesRow => 'المسلسلات المفضلة';

  @override
  String get favoriteEpisodesRow => 'الحلقات المفضلة';

  @override
  String get favoritePeopleRow => 'الأشخاص المفضلون';

  @override
  String get favoriteArtistsRow => 'الفنانون المفضلون';

  @override
  String get favoriteMusicVideosRow => 'مقاطع الفيديو الموسيقية المفضلة';

  @override
  String get favoriteAlbumsRow => 'الألبومات المفضلة';

  @override
  String get favoriteSongsRow => 'الأغاني المفضلة';

  @override
  String get imdbListsTitle => 'قوائم IMDb';

  @override
  String get imdbListsSubtitle => 'فرز صفوف قوائم IMDb.';

  @override
  String get tmdbListsTitle => 'قوائم TMDB';

  @override
  String get tmdbListsSubtitle => 'فرز صفوف قوائم TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'يجب ضبط مفتاح API لـ TMDB في إعدادات Moonbase لاستخدام هذه الميزة.';

  @override
  String get seerrRowsTitle => 'صفوف Seerr';

  @override
  String get seerrRowsSubtitle => 'إعداد صفوف الاستكشاف في Seerr.';

  @override
  String get customRowsTitle => 'صفوف مخصّصة';

  @override
  String get customRowsSubtitle =>
      'متقدم: إعداد صفوف الرئيسية المخصصة من مصادر متنوعة.';

  @override
  String get mediaTypeBadgesTitle => 'شارات نوع الوسائط';

  @override
  String get mediaTypeBadgesSubtitle =>
      'إظهار تسميات «فيلم / مسلسل» على بطاقات صفوف الرئيسية الخارجية';

  @override
  String get refreshCustomRowsTitle => 'تحديث الصفوف المخصصة';

  @override
  String get refreshCustomRowsSubtitle =>
      'فرض تحديث كامل لذاكرة التخزين المؤقت للصفوف المخصصة.';

  @override
  String get refreshCustomRowsProgressTitle => 'جارٍ تحديث الصفوف المخصصة';

  @override
  String get refreshCustomRowsProgressBody =>
      'جارٍ تحديث صفوفك المخصصة وذاكرة التخزين المؤقت...';

  @override
  String get refreshCustomRowsDone => 'تم تحديث صفوفك المخصصة.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'تعذّر تحديث الصفوف المخصصة: $detail';
  }

  @override
  String get rewatchRowTitle => 'إعادة المشاهدة';

  @override
  String get displayRewatchRow => 'عرض صف إعادة المشاهدة';

  @override
  String get displayRewatchRowSubtitle =>
      'إظهار صف إعادة المشاهدة في أقسام الرئيسية.';

  @override
  String get rewatchSortDescription => 'اختر طريقة فرز العناصر المكتملة';

  @override
  String get rewatchSortRecentlyWatched => 'المُشاهَد مؤخرًا';

  @override
  String get rewatchSortRandom => 'عشوائي';

  @override
  String get rewatchIncludeMovies => 'تضمين الأفلام';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'إظهار الأفلام المُشاهَدة في صف إعادة المشاهدة';

  @override
  String get rewatchIncludeShows => 'تضمين المسلسلات';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'إظهار المسلسلات المُشاهَدة في صف إعادة المشاهدة';

  @override
  String get rewatchIncludeCollections => 'تضمين المجموعات';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'إظهار المجموعات المُشاهَدة في صف إعادة المشاهدة';

  @override
  String get homeRowKindCollections => 'صف المجموعات';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'صف المجموعات من $server';
  }

  @override
  String get homeRowKindGenres => 'صف التصنيفات';

  @override
  String get homeRowKindPlaylists => 'صف قوائم التشغيل';

  @override
  String get homeRowKindAudio => 'صف صوتي';

  @override
  String get stillWatchingPromptDescription =>
      'إظهار رسالة «متابعة المشاهدة» بعد X من الحلقات المتتالية.';

  @override
  String get audioRedetectTitle => 'إعادة الكشف وتطبيق الإعدادات الموصى بها';

  @override
  String get audioRedetectSubtitle =>
      'إعادة كشف الصوت واستعادة الإعدادات الموصى بها.';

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
