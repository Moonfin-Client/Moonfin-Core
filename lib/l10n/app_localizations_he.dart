// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'פילר';

  @override
  String get animeMarkerMixed => 'מעורב';

  @override
  String get animeMarkerAnimeCanon => 'קאנון אנימה';

  @override
  String get animeMarkerMangaCanon => 'קאנון מנגה';

  @override
  String get animeMarkerSubbed => 'עם כתוביות';

  @override
  String get animeMarkerDubbed => 'מדובב';

  @override
  String get animeMarkerSubbedAndDubbed => 'כתוביות/מדובב';

  @override
  String get animeMarkerSubbedShort => 'כתוביות';

  @override
  String get animeMarkerDubbedShort => 'דיבוב';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'כתוביות/דיבוב';

  @override
  String get animeMarkerPending => 'ממתין לאישור';

  @override
  String get animeMarkerRecap => 'תקציר הפרקים הקודמים';

  @override
  String get interfaceLanguage => 'שפת הממשק';

  @override
  String get systemLanguageDefault => 'ברירת המחדל של המערכת';

  @override
  String get signIn => 'היכנס';

  @override
  String get signingIn => 'מתחבר...';

  @override
  String get empty => 'ריק';

  @override
  String connectingToServer(String serverName) {
    return 'מתחבר אל $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'סיסמה';

  @override
  String get username => 'שם משתמש';

  @override
  String get email => 'אימייל';

  @override
  String get quickConnectInstruction =>
      'הזן את הקוד הזה בלוח המחוונים האינטרנטי של השרת שלך:';

  @override
  String get quickConnectScanHint => 'או סרוק זאת בטלפון שמחובר לשרת שלך';

  @override
  String get quickConnectTapOrScanHint =>
      'הקש לאישור בדפדפן, או סרוק באמצעות מכשיר אחר';

  @override
  String get timesUpTitle => 'נגמר הזמן';

  @override
  String get timesUpMessage => 'חשבון זה אינו זמין כרגע.';

  @override
  String timesUpMessageNamed(String name) {
    return 'החשבון של $name אינו זמין כרגע.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'נחזור בעוד $minutes דקות',
      one: 'נחזור בעוד דקה אחת',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'תוכל להשתמש בו שוב היום בשעה $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'תוכל להשתמש בו שוב מחר בשעה $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'תוכל להשתמש בו שוב ב-$day בשעה $time.';
  }

  @override
  String get waitingForAuthorization => 'ממתין לאישור...';

  @override
  String get back => 'חזרה';

  @override
  String get serverUnavailable => 'השרת אינו זמין';

  @override
  String get loginFailed => 'הכניסה נכשלה';

  @override
  String get loginForbidden =>
      'חשבון זה אינו יכול להתחבר כרגע. ייתכן שהוא מחוץ לשעות המותרות, נעול או מושבת. נסה שוב מאוחר יותר או פנה למנהל.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect אינו זמין: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect אינו זמין ($status): $detail';
  }

  @override
  String get whosWatching => 'מי צופה?';

  @override
  String get signedInOnThisDevice => 'מחובר במכשיר זה';

  @override
  String get pinRequired => 'נדרש קוד PIN';

  @override
  String get passwordRequired => 'נדרשת סיסמה';

  @override
  String continueAsUser(String name) {
    return 'המשך בתור $name';
  }

  @override
  String switchToUser(String name) {
    return 'עבור אל $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'מחובר בתור $user ב-$server';
  }

  @override
  String get accountActive => 'פעיל';

  @override
  String get profilePictureChange => 'שנה תמונה';

  @override
  String get profilePictureRemove => 'הסר תמונה';

  @override
  String get profilePictureEditHint => 'שנה תמונת פרופיל';

  @override
  String profilePictureUnsupported(String server) {
    return 'לא ניתן להשתמש בתמונה זו כתמונת פרופיל ב-$server';
  }

  @override
  String get profilePictureFailed => 'לא ניתן לעדכן את תמונת הפרופיל';

  @override
  String get avatarPickerTitle => 'בחר תמונת פרופיל';

  @override
  String get avatarPickerSubtitle => 'זאת תהיה תמונת הפרופיל שלך בשרת זה.';

  @override
  String get avatarPickerPeople => 'אנשים';

  @override
  String get avatarPickerAnimals => 'חיות';

  @override
  String get avatarPickerUse => 'השתמש בתמונה זו';

  @override
  String get avatarPickerUpdated => 'תמונת הפרופיל עודכנה';

  @override
  String get avatarPickerUploadPhoto => 'העלה תמונה';

  @override
  String get avatarPickerNow => 'עכשיו';

  @override
  String get avatarPickerNew => 'חדש';

  @override
  String get avatarPickerYourPicture => 'התמונה שלך כעת';

  @override
  String get avatarPickerKeepCurrent => 'שמור את התמונה הנוכחית שלך';

  @override
  String get addUser => 'הוסף משתמש';

  @override
  String get selectServer => 'בחר שרת';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin גרסה $version';
  }

  @override
  String get savedServers => 'שרתים שמורים';

  @override
  String get discoveredServers => 'שרתים שהתגלו';

  @override
  String get noneFound => 'אף אחד לא נמצא';

  @override
  String get unableToConnectToServer => 'לא מצליח להתחבר לשרת';

  @override
  String get addServer => 'הוסף שרת';

  @override
  String get embyConnect => 'Emby התחבר';

  @override
  String get removeServer => 'הסר את השרת';

  @override
  String removeServerConfirmation(String serverName) {
    return 'להסיר את \"$serverName\" מרשימת השרתים שלך?';
  }

  @override
  String get cancel => 'ביטול';

  @override
  String get remove => 'הסר';

  @override
  String get connectToServer => 'התחבר לשרת';

  @override
  String get serverAddress => 'כתובת שרת';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'התחבר';

  @override
  String get secureStorageUnavailable => 'אחסון מאובטח אינו זמין';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin לא הצליח לגשת למחזיק המפתחות של המערכת שלך. הכניסה יכולה להמשיך, אך ייתכן שאחסון אסימונים מאובטח לא יהיה זמין עד לביטול הנעילה של מחזיק המפתחות.';

  @override
  String get ok => 'אישור';

  @override
  String get settingsAppearanceTheme => 'ערכת נושא לאפליקציה';

  @override
  String get detailScreenStyle => 'סגנון מסך פרטים';

  @override
  String get detailScreenStyleSubtitle =>
      'איך סרט או סדרה נראים כשפותחים אותם.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'בשימוש עבור מוזיקה, ספרים ופלייליסטים כשהפריסה של $themeName פעילה';
  }

  @override
  String get detailScreenStyleMoonfin => 'קלאסי';

  @override
  String get detailScreenStyleModern => 'מודרני';

  @override
  String get detailScreenStyleSpotlight => 'זרקור';

  @override
  String get spotlightMoreActions => 'פעולות נוספות';

  @override
  String get spotlightCastCrewStudios => 'שחקנים, צוות ואולפנים';

  @override
  String get spotlightChaptersExtras => 'פרקים ותוספות';

  @override
  String get spotlightFileDetails => 'פרטי קובץ';

  @override
  String get spotlightSimilarRecommendations => 'דומים והמלצות';

  @override
  String get spotlightSeasonsEpisodes => 'עונות ופרקים';

  @override
  String get spotlightMoreEpisodes => 'פרקים נוספים';

  @override
  String get spotlightFilmography => 'פילמוגרפיה';

  @override
  String get spotlightCollectionsCard => 'אוספים';

  @override
  String get spotlightPlaylistOrder => 'סדר הפלייליסט';

  @override
  String get spotlightMoviesAndShows => 'סרטים וסדרות';

  @override
  String get spotlightSimilarSeerr => 'דומים (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'המלצות (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count אנשים',
      one: 'אדם אחד',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count עובדות',
      one: 'עובדה אחת',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תגיות',
      one: 'תגית אחת',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count אולפנים',
      one: 'אולפן אחד',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פרקים',
      one: 'פרק אחד',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תוספות',
      one: 'תוספת אחת',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count עונות',
      one: 'עונה אחת',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פרקים',
      one: 'פרק אחד',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count סרטים',
      one: 'סרט אחד',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count סדרות',
      one: 'סדרה אחת',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count רצועות',
      one: 'רצועה אחת',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פריטים',
      one: 'פריט אחד',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count אלבומים',
      one: 'אלבום אחד',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count אוספים',
      one: 'אוסף אחד',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count כותרים',
      one: 'כותר אחד',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'מינימליסטי';

  @override
  String get detailScreenStyleStage => 'במה';

  @override
  String get detailScreenStylePremiere => 'בכורה';

  @override
  String get detailScreenStyleQuickLook => 'הצצה מהירה';

  @override
  String get detailScreenStyleFrost => 'Frost';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'פתח עמוד מלא';

  @override
  String get quickLookBackToClose => 'חזרה לסגירה';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played מתוך $total';
  }

  @override
  String get expandedTabs => 'לשוניות מורחבות';

  @override
  String get expandedTabsSubtitle =>
      'הצג אוטומטית את תוכן הלשונית בעת מעבר בין לשוניות. כבה כדי לפתוח ולסגור כל לשונית ידנית.';

  @override
  String get showTechnicalDetails => 'הצג פרטים טכניים';

  @override
  String get showTechnicalDetailsSubtitle =>
      'הצג מידע על קודק, רזולוציה וזרם בתקציר הכרזה';

  @override
  String get detailShowFullDate => 'הצג תאריך מלא';

  @override
  String get detailShowFullDateSubtitle =>
      'הצג את תאריך היציאה או השידור המלא במקום רק את השנה בדפי פרטים';

  @override
  String get recommendationSystem => 'מערכת ההמלצות';

  @override
  String get recommendationSystemSubtitle =>
      'השתמש באלגוריתם הספרייה המקומית של המלצות Moonfin, בהמלצות שרת המדיה שלך, או במדדי הדמיון המקוונים של TMDb. הערה: המלצות מקוונות דורשות חיבור ל-Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'המלצות השרת';

  @override
  String get recommendationSystemTmdb => 'דמיון TMDb';

  @override
  String get recommendationSystemHybrid => 'משולב';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'החל מגבלת דירוג על המלצות';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'הגבל את ההצעות של Moonfin Recommends לפי דירוג ההורים של המדיה';

  @override
  String get interfaceStyle => 'סגנון הממשק';

  @override
  String get interfaceStyleSubtitle =>
      'אוטומטי מתאים את עצמו למכשיר שלך. בחר Apple או Material כדי לכפות מראה מסוים.';

  @override
  String get appIcon => 'סמל האפליקציה';

  @override
  String get appIconClassic => 'קלאסי';

  @override
  String get appIconDeepSea => 'מעמקי הים';

  @override
  String get appIconPearl => 'פנינה';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'דמדומים';

  @override
  String get appIconEmber => 'גחלת';

  @override
  String get appIconLagoon => 'לגונה';

  @override
  String get appIconGilded => 'מוזהב';

  @override
  String get appIconNeon => 'ניאון';

  @override
  String get appIconGraphite => 'גרפיט';

  @override
  String get appIconBlossom => 'פריחה';

  @override
  String get appIconStarlight => 'אור כוכבים';

  @override
  String get appIconAndroidCloses =>
      'Moonfin תיסגר כדי להחליף את הסמל שלה. פתח אותה שוב מהסמל החדש.';

  @override
  String get interfaceStyleAutomatic => 'אוטומטי';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'פריסת ממשק';

  @override
  String get interfaceLayoutSubtitle =>
      'עקוף את הפריסה שזוהתה אם המכשיר זוהה בצורה שגויה. הפעל מחדש את Moonfin כדי שהשינויים ייכנסו לתוקף.';

  @override
  String get interfaceLayoutAutomatic => 'אוטומטי';

  @override
  String get interfaceLayoutTv => 'טלוויזיה';

  @override
  String get interfaceLayoutDesktop => 'שולחן עבודה';

  @override
  String get interfaceLayoutPhone => 'טלפון';

  @override
  String get glassQuality => 'איכות הזכוכית';

  @override
  String get oledMode => 'מצב OLED';

  @override
  String get oledModeSubtitle =>
      'העמק גווני שחור והעשר את התמונות. מומלץ במיוחד למסכי OLED.';

  @override
  String get oledModeSubtle => 'עדין';

  @override
  String get oledModeVivid => 'חי';

  @override
  String get glassQualitySubtitle =>
      'אוטומטי בוחר את אפקט הזכוכית הטוב ביותר למכשיר זה. מלא כופה טשטוש אמיתי; מופחת משתמש בזכוכית קלת משקל שחוסכת בצריכת ה-GPU.';

  @override
  String get glassQualityAuto => 'אוטומטי';

  @override
  String get glassQualityFull => 'מלא';

  @override
  String get glassQualityReduced => 'מופחת';

  @override
  String get performanceMode => 'ביצועים';

  @override
  String get performanceModeSubtitle =>
      'מצב אוטומטי מודד את המכשיר ומפחית עומס במכשירים עם מעט זיכרון, שומר פחות תמונות בזיכרון ומשאיר טריילרים כתמונות סטילס. נכנס לתוקף מלא בהפעלה הבאה.';

  @override
  String get performanceModeAuto => 'אוטומטי';

  @override
  String get performanceModeStandard => 'רגיל';

  @override
  String get performanceModeReduced => 'מופחת';

  @override
  String get rendererMode => 'מנוע רינדור';

  @override
  String get rendererModeSubtitle =>
      'מצב אוטומטי משתמש ב-Impeller במכשירים שבהם הגרפיקה רצה חלק וב-Skia בכל השאר. בחר ב-Skia אם אנימציות או וידאו נראים לא תקין. נכנס לתוקף בהפעלה הבאה.';

  @override
  String get rendererModeAuto => 'אוטומטי';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'כבוי מכיוון שהביצועים מוגדרים למצב מופחת במכשיר זה';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'החל ערכת נושא מותאמת אישית ועבור בין ממשק בהשראת Apple או Material.';

  @override
  String get customThemeTitle => 'ערכת נושא מותאמת';

  @override
  String get customThemeSubtitle =>
      'ערכות נושא מותאמות משנות רכיבים חזותיים ברחבי Moonfin. בחר אחת מהאפשרויות כדי להתאים לסגנון שלך.';

  @override
  String get keyboardStyle => 'סגנון מקלדת';

  @override
  String get keyboardStyleDescription =>
      'מקלדת המערכת משתמשת במקלדת המובנית של הטלוויזיה. קלאסי היא המקלדת המקורית של Moonfin. זכוכית היא חלונית חלבית עם מקשים גדולים יותר. מעוגנת ממלאת את תחתית המסך ומציגה מה שאתה מקליד מעל המקשים.';

  @override
  String get keyboardStyleNative => 'מובנה';

  @override
  String get keyboardStyleClassic => 'קלאסי';

  @override
  String get keyboardStyleGlass => 'זכוכית';

  @override
  String get keyboardStyleDocked => 'מעוגן בצד';

  @override
  String get keyboardSpace => 'רווח';

  @override
  String get keyboardHoldForAccents => 'החזק לתווים מיוחדים';

  @override
  String get keyboardClose => 'סגור';

  @override
  String get controller => 'בקר משחק';

  @override
  String get gamepadNavigation => 'ניווט עם בקר משחק';

  @override
  String get gamepadNavigationDescription =>
      'אפשר לבקר משחק מחובר להזיז את המיקוד ולבחור פריטים';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle => 'ברירת המחדל הנקייה והמקורית של Moonfin.';

  @override
  String get themeNeonPulse => 'דופק ניאון';

  @override
  String get themeNeonPulseSubtitle =>
      'עיצוב גלי סינת\' עם זוהר מגנטה, טקסט בצבע ציאן וניגודיות כרום חזקה יותר';

  @override
  String get themeGlass => 'זכוכית';

  @override
  String get themeGlassSubtitle =>
      'עיצוב זכוכית נוזלית עם רקע מדורג נע, משטחים חלביים ונגיעת כחול של Apple';

  @override
  String get theme8BitHero => 'גיבור 8-ביט';

  @override
  String get theme8BitHeroSubtitle =>
      'עיצוב פיקסל-ארט רטרו עם פלטה עבה, מסגרות מרובעות, צללים חדים וגופן פיקסלים';

  @override
  String get embyConnectSignInSubtitle => 'היכנס עם חשבון Emby Connect שלך';

  @override
  String get emailOrUsername => 'אימייל או שם משתמש';

  @override
  String get selectAServer => 'בחר שרת';

  @override
  String get tryAgain => 'נסה שוב';

  @override
  String get noLinkedServers => 'אין שרתים מקושרים לחשבון Emby Connect זה';

  @override
  String get invalidEmbyConnectCredentials =>
      'אישורים לא חוקיים של Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'שם משתמש או סיסמה לא חוקיים של Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'השרת אינו תומך בחילופי Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'שגיאת רשת בעת יצירת קשר עם Emby Connect או עם השרת הנבחר';

  @override
  String get signInWithPlex => 'התחבר עם Plex';

  @override
  String get plexLinkInstructions =>
      'כנס אל plex.tv/link בכל מכשיר והזן קוד זה';

  @override
  String get plexOpenLink => 'פתח את plex.tv/link';

  @override
  String get plexWaitingForApproval => 'ממתין שתאשר את הקוד...';

  @override
  String get plexSignInWithPassword => 'התחבר עם סיסמה';

  @override
  String get plexVerificationCode => 'קוד אימות';

  @override
  String get plexNoServers => 'לא נמצאו שרתי Plex בחשבון זה';

  @override
  String get loadingLinkedServers => 'טוען שרתים מקושרים...';

  @override
  String get connectingToServerEllipsis => 'מתחבר לשרת...';

  @override
  String get noReachableAddress => 'לא סופקה כתובת נגישה';

  @override
  String get invalidServerExchangeResponse =>
      'תגובה לא חוקית מנקודת הקצה של החלפת שרת';

  @override
  String unableToConnectTo(String target) {
    return 'לא ניתן להתחבר אל $target';
  }

  @override
  String get exitApp => 'לצאת מ- Moonfin?';

  @override
  String get exitAppConfirmation => 'האם אתה בטוח שאתה רוצה לצאת?';

  @override
  String get exit => 'יציאה';

  @override
  String get gameMenu => 'תפריט';

  @override
  String get gamePaused => 'מושהה';

  @override
  String get gameSaveState => 'שמור מצב';

  @override
  String get games => 'משחקים';

  @override
  String get gameLoadState => 'טען מצב';

  @override
  String get gameFastForward => 'הרצה מהירה';

  @override
  String get gameOrientation => 'כיוון מסך במשחקים';

  @override
  String get gameOrientationSubtitle => 'כיוון המסך בזמן משחק';

  @override
  String get landscape => 'לרוחב';

  @override
  String get portrait => 'לאורך';

  @override
  String get gameEmulatorSettings => 'הגדרות אמולטור';

  @override
  String get gameNoCoreOptions => 'לליבה זו אין אפשרויות להתאמה.';

  @override
  String get gameHoldToOpenMenu => 'החזק כדי לפתוח את התפריט';

  @override
  String get gameKeepPlaying => 'המשך לשחק';

  @override
  String get gameSaveAndExit => 'שמור וצא';

  @override
  String get gameExitGame => 'צא מהמשחק';

  @override
  String get gameSavingBeforeExit => 'שומר…';

  @override
  String get gameSaveFailedStillPlaying =>
      'לא ניתן לשמור את המצב. המשחק ממשיך.';

  @override
  String get gamePlaybackUnsupported =>
      'הפעלת משחקים אינה נתמכת עדיין במכשיר זה.';

  @override
  String get noHomeRowsLoaded => 'לא ניתן היה לטעון שורות בית';

  @override
  String get noHomeRowsHint => 'נסה לרענן או לצמצם חלקי בית פעילים.';

  @override
  String get retryHomeRows => 'נסה שוב את שורות הבית';

  @override
  String get guide => 'מדריך';

  @override
  String get recordings => 'הקלטות';

  @override
  String get schedule => 'לוח שידורים';

  @override
  String get series => 'סדרות';

  @override
  String get noItemsFound => 'לא נמצאו פריטים';

  @override
  String get home => 'דף הבית';

  @override
  String get browseAll => 'עיין בהכל';

  @override
  String get genres => 'ז\'אנרים';

  @override
  String get collectionPlaceholder => 'פריטי אוסף יופיעו כאן';

  @override
  String get browseByLetter => 'דפדוף לפי אותיות';

  @override
  String get alphabeticalBrowsePlaceholder => 'עיון באלפביתי יופיע כאן';

  @override
  String get suggestions => 'הצעות';

  @override
  String get suggestionsPlaceholder => 'פריטים מוצעים יופיעו כאן';

  @override
  String get failedToLoadLibraries => 'טעינת הספריות נכשלה';

  @override
  String get noLibrariesFound => 'לא נמצאו ספריות';

  @override
  String get library => 'ספרייה';

  @override
  String get displaySettings => 'הגדרות תצוגה';

  @override
  String get allGenres => 'כל הז\'אנרים';

  @override
  String get noGenresFound => 'לא נמצאו ז\'אנרים';

  @override
  String failedToLoadFolderError(String error) {
    return 'טעינת התיקייה נכשלה: $error';
  }

  @override
  String get thisFolderIsEmpty => 'התיקיה הזו ריקה';

  @override
  String itemCountLabel(int count) {
    return '$count פריטים';
  }

  @override
  String get failedToLoadFavorites => 'טעינת המועדפים נכשלה';

  @override
  String get retry => 'נסה שוב';

  @override
  String get noFavoritesYet => 'עדיין אין מועדפים';

  @override
  String get favorites => 'מועדפים';

  @override
  String totalCountItems(int count) {
    return '$count פריטים';
  }

  @override
  String get continuing => 'ממשיכים';

  @override
  String get ended => 'הסתיים';

  @override
  String get seriesStatusUnreleased => 'טרם יצא';

  @override
  String get sortAndFilter => 'מיון וסנן';

  @override
  String get type => 'סוג';

  @override
  String get sortBy => 'מיין לפי';

  @override
  String get display => 'תצוגה';

  @override
  String get imageType => 'סוג תמונה';

  @override
  String get posterSize => 'גודל פוסטר';

  @override
  String get small => 'קטן';

  @override
  String get medium => 'בינוני';

  @override
  String get large => 'גדול';

  @override
  String get extraLarge => 'גדול במיוחד';

  @override
  String get uiScaleGrandparents => 'סבא וסבתא (גופן ענק)';

  @override
  String get uiScaleGreatGrandparents => 'סבא רבא וסבתא רבא';

  @override
  String get scrollDirection => 'כיוון גלילה';

  @override
  String get scrollDirectionVertical => 'אנכי';

  @override
  String get scrollDirectionHorizontal => 'אופקי';

  @override
  String libraryGenresTitle(String name) {
    return '$name — ז\'אנרים';
  }

  @override
  String get views => 'צפיות';

  @override
  String get albums => 'אלבומים';

  @override
  String get albumArtists => 'אמני אלבום';

  @override
  String get artists => 'אמנים';

  @override
  String get bookmarks => 'סימניות';

  @override
  String get noSavedBookmarks => 'אין עדיין סימניות שמורות עבור הכותר הזה.';

  @override
  String get openBook => 'פתח ספר';

  @override
  String get chapter => 'פרק';

  @override
  String get page => 'עמוד';

  @override
  String get bookmark => 'סימניה';

  @override
  String get justNow => 'ממש עכשיו';

  @override
  String minutesAgo(int count) {
    return 'לפני $count דק\'';
  }

  @override
  String hoursAgo(int count) {
    return 'לפני $count שע\'';
  }

  @override
  String daysAgo(int count) {
    return 'לפני $count ימים';
  }

  @override
  String get discoverySubjects => 'נושאי גילוי';

  @override
  String get apply => 'החל';

  @override
  String get openLink => 'פתח קישור';

  @override
  String get scanWithYourPhone => 'סרוק עם הטלפון שלך';

  @override
  String get audiobookGenres => 'ז\'אנרים של ספרי שמע';

  @override
  String get scrollLeft => 'גלול שמאלה';

  @override
  String get scrollRight => 'גלול ימינה';

  @override
  String get scrollToTop => 'גלול למעלה';

  @override
  String get couldNotLoadGenre => 'לא ניתן לטעון את הז\'אנר הזה כרגע.';

  @override
  String get continueReading => 'המשך קריאה';

  @override
  String get savedHighlights => 'הדגשות שמורות';

  @override
  String get continueListening => 'המשך להקשיב';

  @override
  String get listen => 'האזן';

  @override
  String get resume => 'המשך';

  @override
  String get failedToLoadLibrary => 'טעינת הספרייה נכשלה';

  @override
  String get popularNow => 'פופולרי עכשיו';

  @override
  String get savedForLater => 'נשמר למועד מאוחר יותר';

  @override
  String get topListens => 'האזנות מובילות';

  @override
  String get unreadDiscoveries => 'תגליות שלא נקראו';

  @override
  String get pickUpAgain => 'תרים שוב';

  @override
  String get bookHighlightsDescription =>
      'הספרים שלך עם דגשים, מועדפים או התקדמות הקריאה.';

  @override
  String get handPickedFromLibrary => 'נבחר ידנית מהספרייה שלך.';

  @override
  String get handPickedFromListeningQueue => 'נבחר ידנית מתוך תור ההאזנה שלך.';

  @override
  String get booksWithHighlights =>
      'ספרים עם דגשים, מועדפים או התקדמות בקריאה.';

  @override
  String get jumpBackNarration => 'קפוץ חזרה לקריינות מבלי לחפש את המקום שלך.';

  @override
  String get unreadBooksReady => 'ספרים שלא נקראו מוכנים לשעה השקטה הבאה.';

  @override
  String get quickAccessFavorites =>
      'גישה מהירה לספרים שאתה כל הזמן חוזר אליהם.';

  @override
  String get searchAudiobooks => 'חפש ספרי שמע';

  @override
  String get searchYourLibrary => 'חפש בספרייה שלך';

  @override
  String get pickUpStory => 'תמשיך את הסיפור מאיפה שהפסקת';

  @override
  String get savedPlacesChapters => 'המקומות השמורים והפרקים הלא גמורים שלך';

  @override
  String authorsCount(int count) {
    return '$count מחברים';
  }

  @override
  String genresCount(int count) {
    return '$count ז\'אנרים';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% הושלמו';
  }

  @override
  String get readyWhenYouAre => 'מוכן כשאתה';

  @override
  String get details => 'פרטים';

  @override
  String get listeningRoom => 'חדר האזנה';

  @override
  String get bookmarksAndProgress => 'סימניות והתקדמות';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count כותרים מסודרים לעיון שמתמקד בקריאה.';
  }

  @override
  String get titles => 'כותרים';

  @override
  String get allTitles => 'כל הכותרות';

  @override
  String get authors => 'מחברים';

  @override
  String get browseByAuthor => 'דפדוף לפי מחבר';

  @override
  String get browseByGenre => 'דפדף לפי ז\'אנר';

  @override
  String get discover => 'גלה';

  @override
  String get noBookmarkedItems => 'עדיין אין פריטים מסומנים';

  @override
  String get nothingMatchesSection =>
      'שום דבר עדיין לא תואם את הסעיף הזה. נסה כרטיסייה אחרת או חזור לאחר סיום סנכרון הספרייה.';

  @override
  String get audiobooks => 'ספרי שמע';

  @override
  String noLabelFound(String label) {
    return 'לא נמצאו $label';
  }

  @override
  String get folder => 'תיקיה';

  @override
  String get filters => 'מסננים';

  @override
  String get readingStatus => 'סטטוס קריאה';

  @override
  String get playedStatus => 'סטטוס שיחק';

  @override
  String get readStatus => 'קרא';

  @override
  String get watched => 'נצפה';

  @override
  String get unread => 'לא נקרא';

  @override
  String get unwatched => 'לא נצפה';

  @override
  String get seriesStatus => 'סטטוס סדרה';

  @override
  String get allLibraries => 'כל הספריות';

  @override
  String get books => 'ספרים';

  @override
  String get latestBooks => 'הספרים האחרונים';

  @override
  String get latestAudiobooks => 'ספרי השמע האחרונים';

  @override
  String get latestComics => 'קומיקס אחרונים';

  @override
  String get comics => 'קומיקס';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ספרים',
      two: 'שני ספרים',
      one: 'ספר אחד',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'ספר';

  @override
  String get bookFormatAudiobook => 'ספר שמע';

  @override
  String get bookFormatComic => 'קומיקס';

  @override
  String get noBooksFound => 'לא נמצאו ספרים';

  @override
  String get noBooksFoundDescription =>
      'ספרייה זו אינה מכילה עדיין ספרים, ספרי שמע או קומיקס.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% נקראו';
  }

  @override
  String bookTimeLeft(String time) {
    return 'נותרו $time';
  }

  @override
  String get bookHeroRead => 'קרא';

  @override
  String get bookHeroListen => 'האזן';

  @override
  String get author => 'סופר';

  @override
  String get unknownAuthor => 'מחבר לא ידוע';

  @override
  String get uncategorized => 'לא מסווג';

  @override
  String get overview => 'סקירה כללית';

  @override
  String get noLibrivoxDescription =>
      'לא סיפק עדיין תיאור על ידי LibriVox עבור כותר זה.';

  @override
  String get readers => 'קוראים';

  @override
  String get openLinks => 'פתח קישורים';

  @override
  String get librivoxPage => 'עמוד LibriVox';

  @override
  String get internetArchive => 'ארכיון אינטרנט';

  @override
  String get rssFeed => 'הזנת RSS';

  @override
  String get downloadZip => 'הורד את Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count חלקים';
  }

  @override
  String firstPublished(int year) {
    return 'פורסם לראשונה ב-$year';
  }

  @override
  String get noOpenLibraryOverview =>
      'אין עדיין סקירה כללית זמינה מ-Open Library עבור כותר זה.';

  @override
  String get subjects => 'נושאים';

  @override
  String get all => 'הכול';

  @override
  String booksCount(int count) {
    return '$count ספרים';
  }

  @override
  String get couldNotLoadSubject => 'לא ניתן לטעון נושא זה כעת.';

  @override
  String get audiobookDetails => 'פרטי ספר שמע';

  @override
  String authorsCountTitle(int count) {
    return '$count מחברים';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ספרי שמע',
      two: 'שני ספרי שמע',
      one: 'ספר שמע אחד',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'רשימת רצועות';

  @override
  String get itemListPlaceholder => 'רשימת הפריטים תופיע כאן';

  @override
  String get failedToLoad => 'הטעינה נכשלה';

  @override
  String get delete => 'מחק';

  @override
  String get save => 'שמור';

  @override
  String get moreLikeThis => 'עוד כאלה';

  @override
  String get castAndCrew => 'שחקנים וצוות';

  @override
  String get collection => 'אוסף';

  @override
  String get episodes => 'פרקים';

  @override
  String get nextUp => 'הבא למעלה';

  @override
  String get seasons => 'עונות';

  @override
  String get chapters => 'פרקים';

  @override
  String get features => 'תכונות';

  @override
  String get movies => 'סרטים';

  @override
  String get musicVideos => 'קליפים';

  @override
  String get other => 'אחר';

  @override
  String get discography => 'דיסקוגרפיה';

  @override
  String get similarArtists => 'אמנים דומים';

  @override
  String get tableOfContents => 'תוכן עניינים';

  @override
  String get tracklist => 'רשימת רצועות';

  @override
  String discNumber(int number) {
    return 'דיסק $number';
  }

  @override
  String get biography => 'ביוגרפיה';

  @override
  String get authorDetails => 'פרטי מחבר';

  @override
  String get noOverviewAvailable =>
      'אין עדיין סקירה כללית זמינה עבור הכותר הזה.';

  @override
  String get noBiographyAvailable => 'אין ביוגרפיה זמינה עבור מחבר זה.';

  @override
  String get unableToLoadAuthorDetails => 'לא ניתן לטעון את פרטי המחבר כרגע.';

  @override
  String published(int year) {
    return 'פורסם ב-$year';
  }

  @override
  String get publicationDateUnknown => 'תאריך פרסום לא ידוע';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count עונות',
      two: 'שתי עונות',
      one: 'עונה אחת',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'מסתיים ב-$time';
  }

  @override
  String get items => 'פריטים';

  @override
  String get extras => 'תוספות';

  @override
  String get additionalParts => 'חלקים נוספים';

  @override
  String get behindTheScenes => 'מאחורי הקלעים';

  @override
  String get deletedScenes => 'סצנות שנמחקו';

  @override
  String get featurettes => 'סרטונים נלווים';

  @override
  String get interviews => 'ראיונות';

  @override
  String get scenes => 'סצנות';

  @override
  String get shorts => 'סרטים קצרים';

  @override
  String get trailers => 'טריילרים';

  @override
  String timeRemaining(String time) {
    return 'נותרו $time';
  }

  @override
  String endsIn(String time) {
    return 'מסתיים בעוד $time';
  }

  @override
  String get view => 'תצוגה';

  @override
  String get resumeReading => 'המשך קריאה';

  @override
  String get read => 'קרא';

  @override
  String resumeFrom(String position) {
    return 'המשך מ-$position';
  }

  @override
  String get play => 'נגן';

  @override
  String get startOver => 'התחל מחדש';

  @override
  String get restart => 'הפעל מחדש';

  @override
  String get readOffline => 'קרא במצב לא מקוון';

  @override
  String get playOffline => 'שחק במצב לא מקוון';

  @override
  String get audio => 'שמע';

  @override
  String get subtitles => 'כתוביות';

  @override
  String get version => 'גרסה';

  @override
  String get cast => 'שדר';

  @override
  String get castMembers => 'שחקנים';

  @override
  String get trailer => 'טריילר';

  @override
  String get finished => 'הושלם';

  @override
  String get favorited => 'מועדף';

  @override
  String get favorite => 'מועדף';

  @override
  String get playlist => 'רשימת השמעה';

  @override
  String get downloaded => 'הורד';

  @override
  String get finalizingDownload => 'משלים…';

  @override
  String get queuedDownload => 'בתור';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'עוד $count בתור',
      one: 'עוד 1 בתור',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'הורד הכל';

  @override
  String get download => 'הורד';

  @override
  String get deleteDownloaded => 'מחק הורדה';

  @override
  String get goToSeries => 'לך לסדרה';

  @override
  String get goToAlbum => 'עבור לאלבום';

  @override
  String get goToArtist => 'עבור אל אמן';

  @override
  String get goToAlbumOrArtist => 'עבור לאלבום או לאמן';

  @override
  String get editMetadata => 'ערוך מטא נתונים';

  @override
  String get less => 'פחות';

  @override
  String get more => 'עוד';

  @override
  String get deleteItem => 'מחק פריט';

  @override
  String get deletePlaylist => 'מחק רשימת השמעה';

  @override
  String get deletePlaylistMessage => 'למחוק את הפלייליסט הזה מהשרת?';

  @override
  String get deleteItemMessage => 'למחוק את הפריט הזה מהשרת?';

  @override
  String get failedToDeletePlaylist => 'מחיקת הפלייליסט נכשלה';

  @override
  String get failedToDeleteItem => 'מחיקת הפריט נכשלה';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'פעולת המחיקה נכשלה עם השגיאה הבאה: $error';
  }

  @override
  String get renamePlaylist => 'שנה שם רשימת השמעה';

  @override
  String get playlistName => 'שם רשימת ההשמעה';

  @override
  String get deleteDownloadedAlbum => 'מחק את האלבום שהורד';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'למחוק את הרצועות שהורדו עבור \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'רצועות שהורדו נמחקו';

  @override
  String get downloadedTracksDeleteFailed =>
      'לא ניתן היה למחוק חלק מהרצועות שהורדו';

  @override
  String get noTracksLoaded => 'לא נטענו רצועות';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'לא נטענו $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'מוריד את $title ($count פריטים)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'האם למחוק את \"$name\" מהשרת? לא ניתן לבטל פעולה זו.';
  }

  @override
  String get itemDeleted => 'הפריט נמחק';

  @override
  String get noPlayableTrailerFound => 'לא נמצא טריילר שניתן לנגן.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'פורמט ספר לא נתמך: .$extension';
  }

  @override
  String get audioTrack => 'רצועת אודיו';

  @override
  String get noOtherAudioTracks => 'אין רצועות שמע נוספות';

  @override
  String get subtitleTrack => 'רצועת כתוביות';

  @override
  String get none => 'ללא';

  @override
  String get downloadSubtitlesLabel => 'הורד כתוביות...';

  @override
  String get searchOpenSubtitlesPlugin => 'חפש באמצעות OpenSubtitles';

  @override
  String get downloadSubtitles => 'הורד כתוביות';

  @override
  String get searchingSubtitles => 'מחפש כתוביות…';

  @override
  String get fetchingSubtitles => 'טוען כתוביות';

  @override
  String get downloadingSubtitle => 'מוריד כתובית…';

  @override
  String get selectedSubtitleInvalid => 'הכתובית שנבחרה אינה חוקית.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'הכתובית הורדה ונבחרה: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'הורדת כתוביות. עשוי לקחת רגע עד שיופיע בזמן שJellyfin מרענן את הפריט.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'לא נמצאו כתוביות מרוחקות עבור $language.';
  }

  @override
  String get selectVersion => 'בחר גרסה';

  @override
  String versionNumber(int number) {
    return 'גרסה $number';
  }

  @override
  String get downloadAllQuality => 'הורד הכל - איכות';

  @override
  String get downloadQuality => 'איכות הורדה';

  @override
  String get downloadQualityHigh => 'גבוהה';

  @override
  String get downloadQualityMedium => 'בינוני';

  @override
  String get downloadQualityLow => 'נמוכה';

  @override
  String get downloadQualityMobile => 'נייד';

  @override
  String get originalFileNoReencoding => 'קובץ מקורי, ללא קידוד מחדש';

  @override
  String get originalFilesNoReencoding => 'קבצים מקוריים, ללא קידוד מחדש';

  @override
  String get noEpisodesLoaded => 'לא נטענו פרקים';

  @override
  String get downloadScopeTitle => 'מה להוריד';

  @override
  String get downloadAllEpisodes => 'כל הפרקים';

  @override
  String get downloadUnwatchedEpisodes => 'כל הפרקים שלא נצפו';

  @override
  String get downloadAllMovies => 'כל הסרטים';

  @override
  String get downloadUnwatchedMovies => 'כל הסרטים שלא נצפו';

  @override
  String get downloadAllItems => 'כל הפריטים';

  @override
  String get downloadUnwatchedItems => 'כל הפריטים שלא נצפו';

  @override
  String get downloadScopeLoading => 'טוען פריטים...';

  @override
  String get downloadScopeLoadFailed => 'לא ניתן לטעון פריטים להורדה';

  @override
  String downloadEstimateTotal(String size) {
    return 'כ-$size בסך הכול';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received מתוך $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size בסך הכול';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count לא ידוע';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'מוריד את $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'מחק קבצים שהורדת';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'למחוק את הקבצים המקומיים של $typeLabel?\n\nפעולה זו תפנה שטח אחסון. תוכל להוריד אותם שוב מאוחר יותר.';
  }

  @override
  String get downloadedFilesDeleted => 'קבצים שהורדו נמחקו';

  @override
  String get failedToDeleteFiles => 'מחיקת הקבצים נכשלה';

  @override
  String get deleteFiles => 'מחק קבצים';

  @override
  String get director => 'במאי';

  @override
  String get starring => 'בכיכובם של';

  @override
  String get directors => 'במאים';

  @override
  String get writer => 'תסריטאי';

  @override
  String get writers => 'תסריטאים';

  @override
  String get episodeDirector => 'במאי הפרק';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (במאי הפרק)';
  }

  @override
  String get episodeWriter => 'תסריטאי הפרק';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (תסריטאי הפרק)';
  }

  @override
  String get guestStar => 'כוכב אורח';

  @override
  String guestStarWithRole(String role) {
    return '$role (כוכב אורח)';
  }

  @override
  String get studio => 'אולפן';

  @override
  String studioMoreCount(int count) {
    return '+$count נוספים';
  }

  @override
  String totalEpisodes(int count) {
    return '$count פרקים';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'פרק $number';
  }

  @override
  String chapterNumber(int number) {
    return 'פרק $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count רצועות',
      two: 'שתי רצועות',
      one: 'רצועה אחת',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פרקים',
      two: 'שני פרקים',
      one: 'פרק אחד',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'נולד ב-$date';
  }

  @override
  String died(String date) {
    return 'נפטר ב-$date';
  }

  @override
  String age(int age) {
    return 'גיל $age';
  }

  @override
  String get showLess => 'הצג פחות';

  @override
  String get readMore => 'קרא עוד';

  @override
  String get shuffle => 'ערבוב';

  @override
  String get shuffleAll => 'ערבב הכול';

  @override
  String get shuffleAllMusic => 'ערבב את כל המוזיקה';

  @override
  String get carSignInPrompt => 'היכנס ל-Moonfin בטלפון שלך';

  @override
  String get carServerUnreachable => 'לא ניתן להגיע לשרת שלך';

  @override
  String get carListenNow => 'האזן עכשיו';

  @override
  String get carRecentlyPlayed => 'נוגנו לאחרונה';

  @override
  String get carInstantMix => 'מיקס מיידי';

  @override
  String downloadsCount(int count) {
    return '$count הורדות';
  }

  @override
  String get perfectMatch => 'התאמה מושלמת';

  @override
  String get aiTranslated => 'מתורגם ע\"י AI';

  @override
  String get machineTranslated => 'תרגום מכונה';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'מונו';

  @override
  String get stereo => 'סטריאו';

  @override
  String remoteSubtitlePermissionError(String action) {
    return '$action של כתוביות מרוחקות מחייב הרשאת ניהול כתוביות של Jellyfin עבור משתמש זה.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'הפריט לא נמצא בשרת עבור $action של כתוביות מרוחקות.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return '$action של כתוביות מרוחקות נכשל: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return '$action של כתוביות מרוחקות נכשל (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'לא ניתן לבצע $action לכתוביות מרוחקות.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'כל הפרקים שהורדו עבור \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'כל הפרקים שהורדו בעונה זו';

  @override
  String get stillWatching => 'עדיין צופה?';

  @override
  String get unableToLoadTrailerStream => 'לא ניתן לטעון את זרם הטריילר.';

  @override
  String get trailerTimedOut => 'תם הזמן הקצוב של הטריילר בזמן הטעינה.';

  @override
  String get playbackFailedForTrailer => 'ההשמעה של הטריילר הזה נכשלה.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'העברה אינה זמינה במהלך הפעלה במצב לא מקוון.';

  @override
  String castActionFailed(String label, String error) {
    return 'פעולת $label נכשלה: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'הגדרת עוצמת הקול של ה-Cast נכשלה: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'פקדי $label';
  }

  @override
  String get deviceVolume => 'עוצמת הקול של המכשיר';

  @override
  String get unavailable => 'לא זמין';

  @override
  String get pause => 'השהה';

  @override
  String get syncPosition => 'מיקום סנכרון';

  @override
  String stopCast(String label) {
    return 'עצור את $label';
  }

  @override
  String get playerQueue => 'תור ניגון';

  @override
  String get playerPreviousQueueItem => 'הפריט הקודם בתור';

  @override
  String get playerNextQueueItem => 'הפריט הבא בתור';

  @override
  String get queueIsEmpty => 'התור ריק';

  @override
  String trackNumber(int number) {
    return 'רצועה $number';
  }

  @override
  String get remotePlayback => 'השמעה מרחוק';

  @override
  String get castingToGoogleCast => 'העברה ל-Google Cast';

  @override
  String get castingViaAirPlay => 'שידור באמצעות AirPlay';

  @override
  String get castingViaDlna => 'שידור באמצעות DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds שניות';
  }

  @override
  String get longPressToUnlock => 'לחץ לחיצה ארוכה כדי לפתוח';

  @override
  String get off => 'כבוי';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'אוטומטי';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'השהיית שמע';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'עיכוב כתוביות';

  @override
  String get reset => 'איפוס';

  @override
  String get unknown => 'לא ידוע';

  @override
  String get unknownSize => 'גודל לא ידוע';

  @override
  String get unknownCodec => 'קודק לא ידוע';

  @override
  String get playbackInformation => 'מידע השמעה';

  @override
  String get showMpvStats => 'הצג סטטיסטיקות mpv (Shift+I)';

  @override
  String get hideMpvStats => 'הסתר סטטיסטיקות mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'הצג סטטיסטיקות ניגון';

  @override
  String get hidePlaybackStats => 'הסתר סטטיסטיקות ניגון';

  @override
  String get playbackStatsNetworkActivity => 'פעילות רשת';

  @override
  String get playbackStatsBufferHealth => 'תקינות מאגר';

  @override
  String get playbackStatsBufferMemory => 'זיכרון מאגר';

  @override
  String get playbackStatsRebuffers => 'טעינות מחדש';

  @override
  String get keyboardShortcutsTitle => 'קיצורי מקלדת';

  @override
  String get keyboardShortcutsSubtitle =>
      'מקשים לאפליקציה, לנגן הווידאו ולקורא';

  @override
  String get keyboardShortcutsPlayerHint =>
      'לחץ על ? או F1 בזמן ניגון וידאו כדי לראות רשימה זו מבלי לצאת מהנגן.';

  @override
  String get keyboardShortcutsSectionApp => 'בכל מקום';

  @override
  String get keyboardShortcutsSectionAppScope => 'בכל מסך';

  @override
  String get keyboardShortcutsSectionPlayer => 'נגן וידאו';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'בזמן שווידאו פתוח, מנגן או מושהה';

  @override
  String get keyboardShortcutsSectionReader => 'קורא ספרים וקומיקס';

  @override
  String get keyboardShortcutsSectionReaderScope => 'בזמן קריאת ספר או קומיקס';

  @override
  String get keyNameArrowKeys => 'מקשי החיצים';

  @override
  String get keyNameSpace => 'רווח';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Backspace';

  @override
  String get keyNameDelete => 'מחק';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'דף הבית';

  @override
  String get keyNameEnd => 'End';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'גלגלת העכבר';

  @override
  String get shortcutMoveFocus => 'מעבר בין פריטים';

  @override
  String get shortcutActivate => 'פתיחת הפריט הנבחר';

  @override
  String get shortcutGoBack => 'חזרה אחורה';

  @override
  String get shortcutToggleFullscreen => 'הפעלה או כיבוי של מסך מלא';

  @override
  String get shortcutQuit => 'יציאה מ-Moonfin';

  @override
  String get shortcutPlayPause => 'ניגון או השהיה';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'הצגת פקדים, או ניגון/השהיה אם הם מוצגים';

  @override
  String get shortcutSeekBack => 'הרצה אחורה (החזק לדילוגים גדולים יותר)';

  @override
  String get shortcutSeekForward => 'הרצה קדימה (החזק לדילוגים גדולים יותר)';

  @override
  String get shortcutVolumeUp => 'הגברת עוצמת שמע';

  @override
  String get shortcutVolumeDown => 'הנמכת עוצמת שמע';

  @override
  String get shortcutMute => 'השתקה או ביטול השתקה';

  @override
  String get shortcutToggleSubtitles => 'הפעלה או כיבוי של כתוביות';

  @override
  String get shortcutSlower => 'האטה';

  @override
  String get shortcutFaster => 'האצה';

  @override
  String get shortcutPlaybackInfo => 'הצגת פרטי ניגון';

  @override
  String get shortcutMpvStats => 'הפעלה או כיבוי של סטטיסטיקות mpv';

  @override
  String get shortcutRecropBlackBars => 'חיתוך מחדש של שוליים שחורים';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'יציאה ממסך מלא, או עצירה אם לא במסך מלא';

  @override
  String get shortcutHideControls => 'הסתרת פקדים';

  @override
  String get shortcutStopPlayback => 'עצירת ניגון';

  @override
  String get shortcutNextItem => 'הפריט הבא';

  @override
  String get shortcutPreviousItem => 'הפריט הקודם';

  @override
  String get shortcutSkipSegment => 'דילוג על פתיח או כתוביות סיום כשמוצע';

  @override
  String get shortcutShowShortcuts => 'הצגת רשימה זו';

  @override
  String get shortcutNextPage => 'עמוד הבא';

  @override
  String get shortcutPreviousPage => 'עמוד קודם';

  @override
  String get shortcutScrollPage => 'גלילת העמוד (ספרים דיגיטליים)';

  @override
  String get shortcutFirstPage => 'עמוד ראשון, או תחילת הפרק';

  @override
  String get shortcutLastPage => 'עמוד אחרון, או סוף הפרק';

  @override
  String get shortcutZoom => 'הגדלה או הקטנה (קומיקס)';

  @override
  String get shortcutResetZoom => 'איפוס זום (קומיקס)';

  @override
  String get playback => 'השמעה';

  @override
  String get playMethod => 'שיטת ניגון';

  @override
  String get directPlay => 'ניגון ישיר';

  @override
  String get directStream => 'זרם ישיר';

  @override
  String get transcoding => 'המרת קידוד';

  @override
  String get transcodeReasons => 'סיבות להמרה';

  @override
  String get player => 'נגן';

  @override
  String get container => 'פורמט קובץ';

  @override
  String get bitrate => 'קצב סיביות';

  @override
  String get video => 'וידאו';

  @override
  String get resolution => 'רזולוציה';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'מנוע רינדור וידאו';

  @override
  String get videoRendererDescription =>
      'חלון מקורי מעניק תנועה חלקה ביותר ושולח HDR למסך ללא שינוי. נסה אפשרות אחרת אם הווידאו אינו פועל כראוי.';

  @override
  String get videoRendererNativeWindow => 'חלון מקורי (מומלץ)';

  @override
  String get videoRendererNativeHdrOnly => 'חלון מקורי ל-HDR בלבד';

  @override
  String get videoRendererInApp => 'בתוך האפליקציה (ישן)';

  @override
  String get track => 'רצועה';

  @override
  String get channels => 'ערוצים';

  @override
  String get format => 'פורמט';

  @override
  String get external => 'חיצוני';

  @override
  String get embedded => 'מוטבע';

  @override
  String castSessionError(String protocol) {
    return 'שגיאת הפעלה של $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'טעינת פרטי הספר נכשלה: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'עיבוד EPUB בתוך האפליקציה אינו זמין בפלטפורמה זו עדיין.';

  @override
  String get bookReadingUnavailableTitle => 'לא ניתן לקרוא ספרים ב-Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'פתח אותו ב-Moonfin בטלפון, בטאבלט או במחשב כדי לקרוא אותו. ספרי שמע עדיין מתנגנים כאן.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'פורמט זה (.$extension) עדיין לא ניתן להצגה בתוך האפליקציה.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'עיבוד מסמכים משובצים אינו זמין בפלטפורמה זו.';

  @override
  String get couldNotOpenExternalViewer =>
      'לא ניתן היה לפתוח את המציג החיצוני.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'פתיחת הקורא המובנה נכשלה: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'סימנייה כבר נשמרה ב-$label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'סימנייה נוספה: $label';
  }

  @override
  String get noBookmarksYet =>
      'עדיין אין סימניות.\nהקש על סמל הסימניה בזמן הקריאה כדי לשמור את המיקום שלך.';

  @override
  String get noTableOfContentsAvailable => 'אין תוכן עניינים זמין';

  @override
  String pageLabel(int number) {
    return 'עמוד $number';
  }

  @override
  String get position => 'מיקום';

  @override
  String get bookReader => 'קורא ספרים';

  @override
  String formatExtension(String extension) {
    return 'פורמט: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% נקראו';
  }

  @override
  String get updating => 'מעדכן...';

  @override
  String get markUnread => 'סמן לא נקרא';

  @override
  String get markAsRead => 'סמן כקריאה';

  @override
  String get reloadReader => 'טען מחדש את הקורא';

  @override
  String get noPagesFound => 'לא נמצאו דפים.';

  @override
  String get failedToDecodePageImage => 'פענוח תמונת העמוד נכשל.';

  @override
  String resetZoom(String zoom) {
    return 'אפס תקריב (${zoom}x)';
  }

  @override
  String get singlePage => 'עמוד בודד';

  @override
  String get twoPageSpread => 'פריסה של שני עמודים';

  @override
  String get addBookmark => 'הוסף סימניה';

  @override
  String get bookmarksEllipsis => 'סימניות...';

  @override
  String get markedAsRead => 'סומן כנקרא';

  @override
  String get markedAsUnread => 'סומן כלא נקרא';

  @override
  String failedToUpdateReadState(String error) {
    return 'עדכון מצב הקריאה נכשל: $error';
  }

  @override
  String get themeSystem => 'נושא: מערכת';

  @override
  String get themeLight => 'נושא: אור';

  @override
  String get themeDark => 'נושא: כהה';

  @override
  String get themeSepia => 'נושא: ספיה';

  @override
  String get invertColorsFixedLayout => 'היפוך צבעים (פריסה קבועה)';

  @override
  String get invertColorsPdf => 'הפוך צבעים (PDF)';

  @override
  String get preparingInAppReader => 'מכין קורא בתוך האפליקציה...';

  @override
  String get pdfDataNotAvailable => 'נתוני PDF אינם זמינים.';

  @override
  String get readerFallbackModeActive => 'מצב החזרה של הקורא פעיל';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'פלטפורמה זו אינה תומכת במנוע המסמכים המובנה עבור קובצי $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'השתמש ב-Reload Reader לאחר מעבר ליעד פלטפורמה נתמך (אנדרואיד, iOS, macOS).';

  @override
  String get openExternally => 'פתח חיצוני';

  @override
  String get noEpubChaptersFound => 'לא נמצאו פרקי EPUB.';

  @override
  String get readerNotReady => 'הקורא לא מוכן.';

  @override
  String get seriesRecordings => 'הקלטות סדרה';

  @override
  String get now => 'עכשיו';

  @override
  String get sports => 'ספורט';

  @override
  String get news => 'חדשות';

  @override
  String get kids => 'ילדים';

  @override
  String get premiere => 'בכורה';

  @override
  String get guideRepeatBadge => 'חזרה';

  @override
  String get guideTimeline => 'ציר זמן מדריך';

  @override
  String failedToLoadGuide(String error) {
    return 'טעינת לוח השידורים נכשלה: $error';
  }

  @override
  String get noChannelsFound => 'לא נמצאו ערוצים';

  @override
  String get noProgramData => 'אין נתוני תוכנית';

  @override
  String get liveBadge => 'שידור חי';

  @override
  String get liveTvJumpToLive => 'קפוץ לשידור חי';

  @override
  String guideNextProgram(String time, String title) {
    return 'הבא: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'נותרו $minutes דק\'';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'נותרו $hours שע\'';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'נותרו $hours שע\' $minutes דק\'';
  }

  @override
  String get movie => 'סרט';

  @override
  String get removedFromFavoriteChannels => 'הוסר מהערוצים המועדפים';

  @override
  String get addedToFavoriteChannels => 'נוסף לערוצים מועדפים';

  @override
  String get failedToUpdateFavoriteChannel => 'עדכון הערוץ המועדף נכשל';

  @override
  String get unfavoriteChannel => 'ערוץ לא אהוב';

  @override
  String get favoriteChannel => 'ערוץ אהוב';

  @override
  String get record => 'הקלט';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'הקלטת הסדרה הבאה: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'הקלטת הסדרה מתוזמנת, אך אין פרקים קרובים במדריך השידורים';

  @override
  String get seriesRecordingSkipsShowing => 'הקלטת הסדרה תדלג על שידור זה';

  @override
  String get seriesRecordingEpisodesQuestion => 'אילו פרקים להקליט?';

  @override
  String get seriesRecordingAllEpisodes => 'כל הפרקים';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'כל שידור, כולל שידורים חוזרים';

  @override
  String get seriesRecordingNotRecordedEpisodes => 'פרקים שטרם הוקלטו';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'מדלג על פרקים שכבר קיימים בספרייה ומקליט כל פרק פעם אחת';

  @override
  String get seriesRecordingNewEpisodesOnly => 'פרקים חדשים בלבד';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'שידורים ראשונים בלבד, ללא שידורים חוזרים';

  @override
  String get seriesRecordingSettings => 'הגדרות סדרה';

  @override
  String get seriesRecordingUpdated => 'הקלטת הסדרה עודכנה';

  @override
  String get failedToUpdateSeriesRecording => 'לא ניתן לעדכן את הקלטת הסדרה';

  @override
  String get recordCurrentEpisode => 'הקלט פרק זה';

  @override
  String get recordCurrentProgram => 'הקלט תוכנית זו';

  @override
  String get cancelCurrentRecording => 'בטל הקלטה זו';

  @override
  String get cancelRecordingAction => 'בטל הקלטה';

  @override
  String get programSetToRecord => 'התוכנית נקבעה להקלטה';

  @override
  String get recordingCancelled => 'ההקלטה בוטלה';

  @override
  String get unableToCreateRecording => 'לא ניתן ליצור הקלטה';

  @override
  String get recordSeries => 'הקלט סדרה';

  @override
  String get seriesSetToRecord => 'הסדרה הוגדרה להקלטה';

  @override
  String get seriesRecordingCancelled => 'הקלטת הסדרה בוטלה';

  @override
  String get unableToCreateSeriesRecording => 'לא ניתן ליצור הקלטת סדרה';

  @override
  String get watch => 'צפה';

  @override
  String get watchChannelLive => 'צפה בערוץ בשידור חי';

  @override
  String get liveTvWatchFromStart => 'צפה מההתחלה';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'תוכנית זו מוקלטת כעת, כך שניתן לצפות בה מההתחלה.';

  @override
  String get close => 'סגור';

  @override
  String failedToPlayChannel(String name) {
    return 'לא ניתן להפעיל את $name';
  }

  @override
  String get playbackStreamLost => 'הניגון נעצר ולא ניתן היה לשחזר אותו.';

  @override
  String get playbackVideoUnsupported =>
      'מכשיר זה אינו יכול לנגן את פורמט הווידאו הזה. נסה נגן חיצוני.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'מתחבר מחדש… ($attempt מתוך $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'מתאים את המסך ל-$fps fps…';
  }

  @override
  String get playerLoadingStream => 'טוען הזרמה...';

  @override
  String get playerStoppingPrevious => 'עוצר את ההפעלה הקודמת...';

  @override
  String get playerRestoringPosition => 'חוזר לנקודת העצירה...';

  @override
  String get failedToLoadRecordings => 'טעינת ההקלטות נכשלה';

  @override
  String get scheduledInNext24Hours => 'מתוכנן ב-24 השעות הבאות';

  @override
  String get recentRecordings => 'הקלטות אחרונות';

  @override
  String get tvSeries => 'סדרת טלוויזיה';

  @override
  String get failedToLoadSchedule => 'טעינת לוח הזמנים נכשלה';

  @override
  String get noScheduledRecordings => 'אין הקלטות מתוזמנות';

  @override
  String get cancelRecording => 'לבטל את ההקלטה?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'לבטל את ההקלטה המתוכננת של \"$name\"?';
  }

  @override
  String get no => 'לא';

  @override
  String get yesCancel => 'כן, בטל';

  @override
  String get failedToCancelRecording => 'ביטול ההקלטה נכשל';

  @override
  String get failedToLoadSeriesRecordings => 'טעינת הקלטות הסדרה נכשלה';

  @override
  String get noSeriesRecordings => 'אין הקלטות סדרה';

  @override
  String get cancelSeriesRecording => 'בטל את הקלטת הסדרה';

  @override
  String get cancelSeriesRecordingQuestion => 'לבטל את הקלטת הסדרה?';

  @override
  String stopRecordingName(String name) {
    return 'להפסיק את ההקלטה של \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording => 'ביטול הקלטת הסדרה נכשל';

  @override
  String get searchThisLibrary => 'חפש בספרייה זו...';

  @override
  String get searchEllipsis => 'חיפוש...';

  @override
  String noResultsForQuery(String query) {
    return 'אין תוצאות עבור \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'החיפוש נכשל: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'עדיין מחפש ב-$sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'סוג חשבון Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'מקומי';

  @override
  String get savedMedia => 'הורדות';

  @override
  String get tvShows => 'תוכניות טלוויזיה';

  @override
  String get music => 'מוזיקה';

  @override
  String get musicAlbums => 'אלבומי מוזיקה';

  @override
  String get noMediaInFilter => 'אין מדיה במסנן זה';

  @override
  String get noDownloadedMediaYet => 'עדיין לא הורדת מדיה';

  @override
  String get browseLibrary => 'עיין בספרייה';

  @override
  String get deleteDownload => 'מחק הורדה';

  @override
  String removeItemAndFiles(String name) {
    return 'להסיר את \"$name\" ואת הקבצים שלו?';
  }

  @override
  String tracksCount(int count) {
    return '$count רצועות';
  }

  @override
  String get album => 'אלבום';

  @override
  String get playAlbum => 'הפעל אלבום';

  @override
  String failedToLoadAlbum(String error) {
    return 'טעינת האלבום נכשלה: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'לא נמצאו רצועות שהורדו עבור $name.';
  }

  @override
  String get season => 'עונה';

  @override
  String get errorLoadingEpisodes => 'שגיאה בטעינת פרקים';

  @override
  String get noDownloadedEpisodes => 'אין פרקים שהורדו';

  @override
  String get deleteEpisode => 'מחק את הפרק';

  @override
  String removeName(String name) {
    return 'להסיר את \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes דק\'';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'ע$season פ$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'עונה $season פרקים $first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'פרק $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'פרקים $first-$last';
  }

  @override
  String get seriesNotFound => 'סדרה לא נמצאה';

  @override
  String get errorLoadingSeries => 'שגיאה בטעינת הסדרה';

  @override
  String get downloadedEpisodes => 'פרקים שהורדו';

  @override
  String seasonNumber(int number) {
    return 'עונה $number';
  }

  @override
  String seasonChip(int number) {
    return 'ע$number';
  }

  @override
  String get specials => 'מבצעים';

  @override
  String get deleteSeason => 'מחק עונה';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'למחוק את כל הפרקים שהורדו ב$season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פרקים',
      two: 'שני פרקים',
      one: 'פרק אחד',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'ניהול אחסון';

  @override
  String get storageBreakdown => 'התמוטטות אחסון';

  @override
  String get downloadedItems => 'פריטים שהורדו';

  @override
  String get activeDownloads => 'הורדות פעילות';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פריטים',
      one: 'פריט אחד',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used מתוך $limit';
  }

  @override
  String get savedMediaSelectItems => 'בחר פריטים';

  @override
  String get savedMediaNoDownloads => 'אין עדיין פריטים שמורים';

  @override
  String get savedMediaNoDownloadsDetail =>
      'הורדות שתתחיל יופיעו כאן ויתנגנו גם ללא חיבור.';

  @override
  String get savedMediaNoActiveDownloads => 'אין הורדות פעילות כרגע';

  @override
  String get savedMediaNoResults => 'אין הורדות התואמות לחיפוש זה';

  @override
  String get savedMediaPlayFromStart => 'נגן מההתחלה';

  @override
  String get savedMediaGoToDetails => 'עבור לפרטים';

  @override
  String get savedMediaDeleteDownload => 'מחק הורדה';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'מחק את $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'מחק $count פרקים',
      one: 'מחק פרק אחד',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'פתח סדרה';

  @override
  String get savedMediaPlayNextUnwatched => 'נגן את הפרק הבא שלא נצפה';

  @override
  String get savedMediaRead => 'קרא';

  @override
  String get savedMediaCancelDownload => 'בטל הורדה';

  @override
  String get sortBySize => 'גודל';

  @override
  String get sortByName => 'שם';

  @override
  String get sortByDateAdded => 'תאריך הוספה';

  @override
  String get storageLimit => 'מגבלת אחסון';

  @override
  String get noLimit => 'אין הגבלה';

  @override
  String get deleteAllDownloads => 'מחק את כל ההורדות';

  @override
  String get deleteAllDownloadsWarning =>
      'פעולה זו תסיר את כל קובצי המדיה שהורדת ולא ניתן לבטלה.';

  @override
  String get deleteAll => 'מחק הכל';

  @override
  String get deleteSelected => 'מחק את נבחרות';

  @override
  String deleteSelectedCount(int count) {
    return 'למחוק $count פריטים שהורדו?';
  }

  @override
  String get musicAndAudiobooks => 'מוזיקה וספרי שמע';

  @override
  String get images => 'תמונות';

  @override
  String get database => 'מסד נתונים';

  @override
  String ofStorageLimit(String limit) {
    return 'מתוך מגבלה של $limit';
  }

  @override
  String get settings => 'הגדרות';

  @override
  String get settingsSearchHint => 'חפש בהגדרות';

  @override
  String get authentication => 'אימות';

  @override
  String get autoLoginServerManagement => 'כניסה אוטומטית, ניהול שרתים';

  @override
  String get pinCode => 'קוד PIN';

  @override
  String get setUpPinCodeProtection => 'הגדר הגנת קוד PIN';

  @override
  String get parentalControls => 'בקרת הורים';

  @override
  String get contentRatingRestrictions => 'הגבלות על דירוג תוכן';

  @override
  String get bitRateResolutionBehavior => 'קצב סיביות, רזולוציה, התנהגות';

  @override
  String get languageSizeAppearance => 'שפה, גודל, מראה';

  @override
  String get qualityStorage => 'איכות, אחסון';

  @override
  String get mediaRequestIntegration => 'שילוב בקשות מדיה';

  @override
  String get switchServer => 'החלף שרת';

  @override
  String get signOut => 'צא';

  @override
  String get versionLicenses => 'גרסה, רישיונות';

  @override
  String get account => 'חשבון';

  @override
  String get signInAndSecurity => 'כניסה ואבטחה';

  @override
  String get administration => 'ניהול שרת';

  @override
  String get serverSettingsUsersLibraries => 'הגדרות שרת, משתמשים, ספריות';

  @override
  String get customization => 'התאמה אישית';

  @override
  String get themeAndLayout => 'נושא ופריסה';

  @override
  String get videoAndSubtitles => 'וידאו וכתוביות';

  @override
  String get pluginAndRequests => 'תוסף ובקשות';

  @override
  String get customizeAccountPlaybackInterface =>
      'התאם אישית חשבון, השמעה והתנהגות ממשק';

  @override
  String optionsCount(int count) {
    return '$count אפשרויות';
  }

  @override
  String get themeAndAppearance => 'נושא ומראה';

  @override
  String get focusBorderColor => 'צבע גבול פוקוס';

  @override
  String get focusColorThemeDefault => 'ברירת מחדל של ערכת הנושא';

  @override
  String get watchedIndicators => 'צפו באינדיקטורים';

  @override
  String get showPosterLabels => 'תוויות פוסטר';

  @override
  String get showPosterLabelsSubtitle =>
      'הצג תוויות על פוסטרים, כגון 4K או HDR.';

  @override
  String get always => 'תמיד';

  @override
  String get mixedRowsOnly => 'שורות מעורבות בלבד';

  @override
  String get hideUnwatched => 'הסתר ללא צפייה';

  @override
  String get episodesOnly => 'פרקים בלבד';

  @override
  String get never => 'אף פעם';

  @override
  String get focusExpansionAnimation => 'אנימציית הרחבת פוקוס';

  @override
  String get desktopUiScale => 'סולם ממשק משתמש שולחני';

  @override
  String get scaleFocusedCards => 'קנה מידה של קלפים ואריחים ממוקדים או מרחפים';

  @override
  String get seriesThumbnails => 'תמונות ממוזערות של סדרה';

  @override
  String get seriesThumbnailsDescription =>
      'בסדרות טלוויזיה, השתמש בתמונת הסדרה הראשית במקום בתמונה הממוזערת של הפרק.';

  @override
  String get homeRowInfoOverlay => 'שכבת-על מידע בשורה ביתית';

  @override
  String get showTitleMetadataOnHomeRows =>
      'הצג כותרת ומטא נתונים בעת גלישה בשורות הבית';

  @override
  String get clockDisplay => 'תצוגת שעון';

  @override
  String get inMenus => 'בתפריטים';

  @override
  String get inVideo => 'בווידאו';

  @override
  String get seasonalEffects => 'אפקטים עונתיים';

  @override
  String get seasonalEffectsDescription => 'אפקטים חזותיים וקישוטים עונתיים';

  @override
  String get loadingAnimation => 'אנימציית טעינה';

  @override
  String get loadingAnimationDescription =>
      'התאם אישית את אנימציות הטעינה ברחבי Moonfin';

  @override
  String get loadingAnimationConfiguration => 'הגדרות אנימציית טעינה';

  @override
  String get loadingAnimationImage => 'תמונה';

  @override
  String get loadingAnimationImageMoonfinLogo => 'לוגו Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'ספינר';

  @override
  String get loadingAnimationImageRunner => 'רץ';

  @override
  String get loadingAnimationImageMoonPhases => 'מופעי הירח';

  @override
  String get loadingAnimationImageMoonfinPhases => 'מופעי Moonfin';

  @override
  String get loadingAnimationImageNeonfinPhases => 'מופעי Neonfin';

  @override
  String get loadingAnimationSize => 'גודל אנימציה';

  @override
  String get loadingAnimationSizeThumbnail => 'תמונה ממוזערת';

  @override
  String get loadingAnimationSizeSmall => 'קטן';

  @override
  String get loadingAnimationSizeMedium => 'בינוני';

  @override
  String get loadingAnimationSizeLarge => 'גדול';

  @override
  String get loadingAnimationPosition => 'מיקום אנימציה';

  @override
  String get loadingAnimationPositionTopLeft => 'למעלה משמאל';

  @override
  String get loadingAnimationPositionTopCenter => 'למעלה במרכז';

  @override
  String get loadingAnimationPositionTopRight => 'למעלה מימין';

  @override
  String get loadingAnimationPositionMiddleLeft => 'באמצע משמאל';

  @override
  String get loadingAnimationPositionMiddle => 'אמצע';

  @override
  String get loadingAnimationPositionMiddleRight => 'באמצע מימין';

  @override
  String get loadingAnimationPositionBottomLeft => 'למטה משמאל';

  @override
  String get loadingAnimationPositionBottomCenter => 'למטה במרכז';

  @override
  String get loadingAnimationPositionBottomRight => 'למטה מימין';

  @override
  String get loadingAnimationPositionBouncing => 'מקפץ';

  @override
  String get loadingAnimationSpeed => 'מהירות אנימציה';

  @override
  String get loadingAnimationSpeedSlow => 'איטי';

  @override
  String get loadingAnimationSpeedModerate => 'מתון';

  @override
  String get loadingAnimationSpeedFast => 'מהיר';

  @override
  String get loadingAnimationSpeedUltra => 'אולטרה';

  @override
  String get showLoadingAnimationText => 'הצג טקסט';

  @override
  String get loadingAnimationPreview => 'תצוגה מקדימה';

  @override
  String get snow => 'שלג';

  @override
  String get fireworks => 'זיקוקים';

  @override
  String get confetti => 'קונפטי';

  @override
  String get fallingLeaves => 'עלים נושרים';

  @override
  String get seasonalChristmas => 'חג המולד';

  @override
  String get seasonalPetals => 'עלי כותרת באביב';

  @override
  String get seasonalFireflies => 'גחליליות';

  @override
  String get seasonalHalloween => 'ליל כל הקדושים';

  @override
  String get seasonalDensity => 'צפיפות';

  @override
  String get seasonalDensityLight => 'קל';

  @override
  String get seasonalDensityNormal => 'רגיל';

  @override
  String get seasonalDensityHeavy => 'כבד';

  @override
  String get seasonalFollower => 'עוקב מיקוד';

  @override
  String get seasonalFollowerDescription =>
      'אלמנט חג, כמו לוחית ליל כל הקדושים, עוקב אחר מה שאתה מסמן במסך הבית';

  @override
  String get seasonalFollowerPointerDescription =>
      'סמל חג, כמו מחוון ליל כל הקדושים, מחליף את סמן העכבר במסך הבית';

  @override
  String get seasonalRow => 'שורה עונתית';

  @override
  String get seasonalRowDescription =>
      'הצג שורה של סרטי חגים מהספרייה שלך, עם הצעות מ-Seerr כשזמינות.';

  @override
  String get seasonalRowSubtitle => 'עונתי';

  @override
  String get seasonalRowCountry => 'מדינה';

  @override
  String get seasonalRowCountryAuto => 'אוטומטי';

  @override
  String get countryUnitedStates => 'ארצות הברית';

  @override
  String get countryCanada => 'קנדה';

  @override
  String get seasonalRowCountryOther => 'אחר';

  @override
  String get seasonalRowHolidays => 'חגים';

  @override
  String get seasonalRowHolidaysHint =>
      'הסר סימון מחג כדי להסתיר את השורה שלו.';

  @override
  String get seasonalRowAllYear => 'הצג כל השנה';

  @override
  String get seasonalRowAllYearDescription =>
      'הצג שורת חג גם מחוץ לתאריכי החגים, חג מסומן אחר בכל יום.';

  @override
  String get holidayNewYear => 'ראש השנה האזרחית';

  @override
  String get holidayValentines => 'יום האהבה';

  @override
  String get holidayEaster => 'פסחא';

  @override
  String get holidayPride => 'גאווה';

  @override
  String get holidayHalloween => 'ליל כל הקדושים';

  @override
  String get holidayThanksgiving => 'חג ההודיה';

  @override
  String get holidayChristmas => 'סרטי חג המולד';

  @override
  String get holidayLunarNewYear => 'ראש השנה הסיני';

  @override
  String get holidayDiwali => 'דיוואלי';

  @override
  String get themeMusic => 'מוזיקת נושא';

  @override
  String get playThemeMusicOnDetailPages => 'נגן מוזיקת נושא בדפי פרטים';

  @override
  String get themeMusicVolume => 'עוצמת מוזיקת נושא';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'מוסיקת נושא בשורות הבית';

  @override
  String get playWhenBrowsingHomeScreen => 'הפעל בעת גלישה במסך הבית';

  @override
  String get loopThemeMusic => 'נגן מוזיקת נושא בלולאה';

  @override
  String get loopThemeMusicSubtitle => 'חזור על הרצועה במקום לנגן אותה פעם אחת';

  @override
  String get detailsBackgroundBlur => 'פרטים טשטוש רקע';

  @override
  String get detailsBackgroundOpacity => 'אטימות רקע';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'טשטוש רקע גלישה';

  @override
  String get maxStreamingBitrate => 'קצב העברת נתונים מקסימלי';

  @override
  String get maxResolution => 'רזולוציה מקסימלית';

  @override
  String get playerZoomMode => 'מצב זום לנגן';

  @override
  String get settingsScrollWheelAction => 'גלגלת עכבר';

  @override
  String get settingsScrollWheelActionDescription =>
      'בחר מה תעשה גלילת גלגל העכבר מעל הווידאו במהלך ההפעלה.';

  @override
  String get scrollWheelActionOff => 'כבוי';

  @override
  String get scrollWheelActionSeek => 'דילוג (קדימה / אחורה)';

  @override
  String get scrollWheelActionVolume => 'עוצמת קול';

  @override
  String get playerTooltipVolume => 'עוצמת קול';

  @override
  String get fit => 'התאמה למסך';

  @override
  String get autoCrop => 'מילוי מסך';

  @override
  String get cropBlackBars => 'חיתוך שוליים שחורים';

  @override
  String get settingsCropBlackBarsDescription =>
      'זיהוי שוליים שחורים מקודדים לאחר תחילת הניגון, חיתוכם ומילוי המסך. ניתן לחתוך מחדש מכפתור הזום בנגן.';

  @override
  String get cropBlackBarsRecropInterval => 'תדירות חיתוך מחדש';

  @override
  String get cropBlackBarsOnce => 'פעם אחת בהתחלה';

  @override
  String get cropBlackBarsEverySecond => 'כל שנייה';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'עקוב אחר שינויי יחס גובה-רוחב במהלך הניגון.';

  @override
  String get playerRecroppingBlackBars => 'חותך מחדש שוליים שחורים';

  @override
  String get playerBlackBarsCropped => 'השוליים השחורים נחתכו';

  @override
  String get playerNoBlackBarsFound => 'לא נמצאו שוליים שחורים';

  @override
  String get playerBlackBarsNotDetected =>
      'לא ניתן לזהות שוליים שחורים. נסה שוב בסצנה בהירה יותר';

  @override
  String get stretch => 'מתיחה';

  @override
  String get refreshRateSwitching => 'החלפת קצב רענון';

  @override
  String get disabled => 'מושבת';

  @override
  String get manual => 'ידני';

  @override
  String get autoDetect => 'זיהוי אוטומטי';

  @override
  String get scaleOnTv => 'קנה מידה בטלוויזיה';

  @override
  String get scaleOnDevice => 'קנה מידה במכשיר';

  @override
  String get trickPlay => 'תצוגת הרצה (Trickplay)';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'הצג תמונות ממוזערות של תצוגה מקדימה בעת הרצה';

  @override
  String get trickplayDisplayStyleSingle => 'תמונה ממוזערת בודדת';

  @override
  String get trickplayDisplayStyleStrip => 'רצועת תמונות';

  @override
  String get trickplayModeFull => 'מסך מלא';

  @override
  String get trickplaySettingsPreviewHint =>
      'גרור את המחוון לתצוגה מקדימה של הרצה';

  @override
  String get trickplayPreviewScale => 'גודל תצוגה מקדימה';

  @override
  String get trickplayVerticalOffset => 'מרחק מסרגל ההרצה';

  @override
  String get trickplayFollowScrubPosition => 'עקוב אחר מיקום ההרצה';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'התצוגה המקדימה זזה לאורך סרגל ההרצה בזמן הדילוג, במקום להישאר במרכז';

  @override
  String get trickplayPauseWhileScrubbing => 'השהה בעת הרצה';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'הניגון מושהה בזמן ההרצה וממשיך בלחיצה על נגן. כבה זאת כדי להמשיך לנגן ולקפוץ ישירות לנקודה החדשה';

  @override
  String get showDescriptionOnPause => 'הצג תיאור בהשהיה';

  @override
  String get dimVideoShowOverview =>
      'עמעום את הסרטון והצג טקסט סקירה בזמן השהייה';

  @override
  String get showChapterMarkers => 'סימוני פרקים';

  @override
  String get showChapterMarkersDescription =>
      'סמן על סרגל ההרצה היכן מתחיל כל פרק';

  @override
  String get osdLockButton => 'לחצן נעילה של OSD';

  @override
  String get osdLockButtonDescription =>
      'הצג לחצן נעילה שחוסם קלט מגע עד ללחיצה ארוכה';

  @override
  String get playerSwipeGestures => 'החלקות לעוצמת שמע ובהירות';

  @override
  String get playerSwipeGesturesDescription =>
      'החלק למעלה או למטה בנגן כדי לשנות בהירות בצד שמאל ועוצמת שמע בצד ימין';

  @override
  String get playerSwipeSeek => 'החלקה להרצה';

  @override
  String get playerSwipeSeekDescription =>
      'החלק שמאלה או ימינה בנגן כדי להריץ אחורה או קדימה כשהפקדים מוסתרים';

  @override
  String get invertGestureIndicators => 'היפוך מחווני מחוות';

  @override
  String get invertGestureIndicatorsDescription =>
      'הצג את מחווני הבהירות ועוצמת השמע באותו צד או בצד הנגדי של ההחלקה';

  @override
  String get gestureIndicatorSame => 'אותו צד';

  @override
  String get gestureIndicatorInverted => 'הפוך';

  @override
  String get osdButtons => 'כפתורי נגן';

  @override
  String get osdButtonsDescription => 'בחר אילו כפתורים הנגן מציג';

  @override
  String get osdButtonsSectionDescription =>
      'פקדי הניגון מוצגים תמיד. כל מה שמתחת תלוי בך, וכל סוג מכשיר שומר רשימה משלו.';

  @override
  String get detailButtons => 'כפתורי פעולה';

  @override
  String get detailButtonsDescription => 'בחר אילו כפתורים יופיעו במסך הפרטים';

  @override
  String get detailButtonsSectionDescription =>
      'כפתור הניגון תמיד ראשון והכפתורים הנעולים מוצגים תמיד. כל השאר תלוי בך, וכל סוג מכשיר שומר רשימה משלו.';

  @override
  String get actionButtonsOnScreen => 'כפתורי פעולה על המסך';

  @override
  String get actionButtonsOnScreenDescription =>
      'התאם אישית כמה כפתורי פעולה יופיעו לפני שיועברו לתפריט \'פעולות נוספות\'.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'סגנון במה מציג עד 5 כפתורים, הצצה מהירה עד 6, ו-Frost מציג 5 או 6 בהתאם למסך. השאר נמצאים תחת עוד.';

  @override
  String get actionButtonsOnScreenAuto => 'אוטומטי (ברירת מחדל של ערכת הנושא)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (ניגון בלבד)';

  @override
  String get actionButtonsOnScreenAll => 'הכול (גלילה אופקית)';

  @override
  String get detailMetadata => 'שורת מטא-דאטה';

  @override
  String get detailMetadataDescription =>
      'בחר וסדר אילו פרטי מטא-דאטה יופיעו במסך הפרטים';

  @override
  String get detailMetadataSectionDescription =>
      'הפעל או כבה פריטי מטא-דאטה וסדר את סדר הופעתם במסך הפרטים. כל סוג מכשיר שומר רשימה משלו.';

  @override
  String get detailMetadataYear => 'שנת יציאה';

  @override
  String get detailMetadataParentalRating => 'דירוג גיל';

  @override
  String get detailMetadataRuntimeAndSeasons => 'זמן צפייה ועונות';

  @override
  String get detailMetadataStatus => 'סטטוס סדרה';

  @override
  String get detailMetadataStatusSubtitle =>
      'מציג האם הסדרה ממשיכה, הסתיימה או חוזרת';

  @override
  String get detailMetadataGenres => 'ז\'אנרים';

  @override
  String get detailMetadataSeerrAvailability => 'זמינות ב-Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'מציג את סטטוס הבקשה וזמינות המדיה מתוך Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'פרקים קרובים';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'משתמש ב-Sonarr וב-TMDB כדי להציג תאריכי יציאה קרובים';

  @override
  String get detailSections => 'מקטעים';

  @override
  String get detailSectionsDescription => 'בחר אילו חלקים של מסך הפרטים להציג';

  @override
  String get detailSectionsScreenDescription =>
      'מוצגים רק המקטעים שסגנון מסך הפרטים הנוכחי יכול להציג. הסתרת מקטע תסתיר אותו בכל סגנון שבו הוא קיים.';

  @override
  String get detailSectionGroupHeader => 'כותרת עליונה';

  @override
  String get detailSectionGroupSections => 'מקטעים';

  @override
  String get detailSectionGroupPerson => 'עמודי שחקנים';

  @override
  String get detailSectionGroupCollection => 'עמודי אוספים';

  @override
  String get detailSectionGroupOther => 'אחר';

  @override
  String get detailSectionLogo => 'לוגו';

  @override
  String get detailSectionLogoSubtitle => 'מציג את שם הכותר כטקסט כשכבוי';

  @override
  String get detailSectionTagline => 'קו תג';

  @override
  String get detailSectionPoster => 'פוסטר';

  @override
  String get detailSectionVersionBadge => 'תגית גרסה';

  @override
  String get detailSectionUpNext => 'הבא למעלה';

  @override
  String get detailSectionLyrics => 'מילות השיר';

  @override
  String get detailSectionCast => 'שחקנים';

  @override
  String get detailSectionCastSubtitle => 'גם בעמודי אוספים';

  @override
  String get detailSectionCrew => 'במאים ותסריטאים';

  @override
  String get detailSectionStudios => 'אולפנים';

  @override
  String get detailSectionChapters => 'פרקים';

  @override
  String get detailSectionExtras => 'תוספות';

  @override
  String get detailSectionCollections => 'אוספים';

  @override
  String get detailSectionMoreLikeThis => 'עוד כאלה';

  @override
  String get detailSectionMoreLikeThisSubtitle => 'גם אלבומים ואמנים דומים';

  @override
  String get detailSectionMoreEpisodes => 'פרקים נוספים';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'בעמודי פרקים';

  @override
  String get detailSectionMediaInfo => 'פרטי מדיה';

  @override
  String get detailSectionMediaInfoSubtitle => 'בדיקת קובץ, הזרמות וניגון ישיר';

  @override
  String get detailSectionSeerrGenresTags => 'ז\'אנרים ותגיות';

  @override
  String get detailSectionSeerrStats => 'סטטיסטיקות';

  @override
  String get detailSectionSeerrStreaming => 'שירותי סטרימינג';

  @override
  String get seerrStreamingOn => 'זמין לצפייה ב-';

  @override
  String get detailSectionSeerrRecommendations => 'המלצות';

  @override
  String get detailSectionSeerrSimilar => 'כותרים דומים';

  @override
  String get detailSectionSeerrCollection => 'באנר אוסף';

  @override
  String get detailSectionSeerrPersonAppearances => 'הופעות';

  @override
  String get detailSectionSeerrPersonCrew => 'קרדיטים של צוות ההפקה';

  @override
  String get detailSectionPersonPagesSubtitle => 'בעמודי שחקנים';

  @override
  String get detailSectionBiography => 'ביוגרפיה';

  @override
  String get detailSectionBirthplace => 'מקום לידה';

  @override
  String get detailSectionPersonLinks => 'קישורים';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB ורשתות חברתיות';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'מוצג בעמודים שסגנון מינימליסטי מעביר לסגנון זרקור';

  @override
  String get detailSectionGuestAppearances => 'הופעות אורח';

  @override
  String get detailSectionMusicVideos => 'קליפים';

  @override
  String get detailSectionPlaylistOrder => 'סדר הפלייליסט';

  @override
  String get detailSectionBookGenres => 'ז\'אנרים של ספרים';

  @override
  String get detailSectionPhotoExif => 'פרטי תמונה';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'הבא: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'היום';

  @override
  String get upcomingEpisodeTomorrow => 'מחר';

  @override
  String get radarrCalendarRow => 'סרטים קרובים (Radarr)';

  @override
  String get sonarrCalendarRow => 'תוכניות טלוויזיה קרובות (Sonarr)';

  @override
  String get mergedCalendarRow => 'שחרורים קרובים';

  @override
  String get arrCalendarsRowSubtitle => 'לוחות שנה של Radarr ו-Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'לוח שנה של Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'לוח שנה של Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'בעוד $days ימים',
      one: 'מחר',
      zero: 'היום',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'קולנוע';

  @override
  String get calendarReleaseDigital => 'דיגיטלי';

  @override
  String get calendarReleasePhysical => 'פיזי';

  @override
  String get upcomingCalendars => 'לוחות שנה קרובים';

  @override
  String get upcomingCalendarsDescription =>
      'בחר מה שורות Radarr ו-Sonarr מציגות.';

  @override
  String get radarrCalendarShowCinema => 'הצג יציאות קרובות לקולנוע';

  @override
  String get radarrCalendarShowDigital => 'הצג שחרורים דיגיטליים קרובים';

  @override
  String get radarrCalendarShowPhysical => 'הצג שחרורים פיזיים קרובים';

  @override
  String get calendarShowReleaseDate => 'הצג תאריך יציאה במסך הבית';

  @override
  String get radarrCalendarHideDownloaded => 'הסתר סרטים שכבר קיימים בשרת';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'הצג פרטי פרק';

  @override
  String get sonarrCalendarHideDownloaded => 'הסתר פרקים שכבר קיימים בשרת';

  @override
  String get mergeRadarrSonarrCalendars =>
      'מזג את לוחות השנה של Sonarr ו-Radarr';

  @override
  String get moveUp => 'לזוז למעלה';

  @override
  String get moveDown => 'לזוז למטה';

  @override
  String get buttonOrderHint =>
      'השתמש בחיצים כדי לשנות את הסדר. בשלט, שמאלה וימינה מזיזים את הכפתור המסומן. כיבוי כפתור מוריד אותו מתחת לשאר.';

  @override
  String get buttonShownInSyncPlayGroup => 'מוצג רק כשאתה בצפייה משותפת';

  @override
  String get orientationLock => 'נעילת כיוון מסך';

  @override
  String get fullscreen => 'מסך מלא';

  @override
  String get audioBehavior => 'התנהגות שמע';

  @override
  String get downmixToStereo => 'Downmix לסטריאו';

  @override
  String get defaultAudioLanguage => 'שפת אודיו ברירת מחדל';

  @override
  String get fallbackAudioLanguage => 'שפת שמע חלופית';

  @override
  String get preferDefaultAudioTrack => 'העדף רצועת אודיו ברירת מחדל';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'בחר את הרצועה שהקובץ מסמן כברירת מחדל לפני התאמת שפות.';

  @override
  String get preferAudioDescription => 'העדף רצועות תיאור קולי';

  @override
  String get preferAudioDescriptionDescription =>
      'העדף רצועות תיאור קולי על פני רצועות רגילות.';

  @override
  String get autoServerDefault => 'אוטומטי (ברירת מחדל של שרת)';

  @override
  String get english => 'אנגלית';

  @override
  String get spanish => 'ספרדית';

  @override
  String get french => 'צרפתית';

  @override
  String get german => 'גרמנית';

  @override
  String get italian => 'איטלקית';

  @override
  String get portuguese => 'פורטוגזית';

  @override
  String get japanese => 'יפנית';

  @override
  String get korean => 'קוריאנית';

  @override
  String get chinese => 'סינית';

  @override
  String get russian => 'רוסית';

  @override
  String get arabic => 'ערבית';

  @override
  String get hindi => 'הינדי';

  @override
  String get dutch => 'הולנדית';

  @override
  String get swedish => 'שוודית';

  @override
  String get norwegian => 'נורבגית';

  @override
  String get danish => 'דנית';

  @override
  String get finnish => 'פינית';

  @override
  String get polish => 'פולנית';

  @override
  String get ac3Passthrough => 'העברה ישירה ל-AC3';

  @override
  String get dtsPassthrough => 'מעבר DTS';

  @override
  String get trueHdSupport => 'תמיכת TrueHD';

  @override
  String get enableDtsPassthrough =>
      'אודיו של Bitstream DTS ל-AVR בלבד; דורש תמיכה במקלט ומסלול מקור DTS';

  @override
  String get settingsAudioFallbackCodec => 'קודק אודיו חלופי';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'בחר את פורמט היעד להמרת אודיו רב-ערוצי כאשר לא ניתן להפעיל את זרם המקור ישירות או להעבירו במעבר.';

  @override
  String get transcodeAudioCodecs => 'קידוד מחדש של קודקי שמע';

  @override
  String get transcodeAudioCodecsDescription =>
      'השרת ממיר שמע בפורמטים אלה במקום לשלוח אותו כפי שהוא.';

  @override
  String get settingsAudioFallbackCodecAuto => 'זיהוי אוטומטי\n(מומלץ)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(ברירת מחדל)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(סטריאו בלבד)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(יעיל)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(ללא אובדן)';

  @override
  String get settingsMaxAudioChannels => 'מספר ערוצי אודיו מרבי';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'הגדר את מספר הערוצים המרבי של מערכת האודיו שלך. זרמים רב-ערוציים שחורגים מהמגבלה ימוזגו למטה או יומרו.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'זיהוי אוטומטי\n(ברירת מחדל של החומרה)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 מונו';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 סטריאו';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 סראונד';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 קוואדרופוני';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 סראונד';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 סראונד';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 סראונד';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 סראונד';

  @override
  String get settingsAudioPassthroughAdvanced => 'העברה ישירה (מתקדם)';

  @override
  String get settingsAudioCodecPassthrough => 'העברה ישירה לקודקים';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'הפעל רק פורמטים שה-AVR או יעד ה-HDMI שלך תומכים בהם.';

  @override
  String get settingsAudioEac3Passthrough => 'העברה ישירה ל-EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'העברה ישירה ל-DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'העברה ישירה ל-DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'העברה ישירה (Passthrough)';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'כיצד שמע היקפי דחוס מגיע לטלוויזיה או לרסיבר שלך.';

  @override
  String get settingsAudioDelayDecoded => 'השהיית שמע (מפוענח)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'חל על כל וידאו כשהמכשיר מפענח את השמע. ערך שלילי משמיע את הצליל מוקדם יותר.';

  @override
  String get settingsAudioDelayPassthrough => 'השהיית שמע (העברה ישירה)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'חל על כל וידאו כשהשמע מועבר ישירות לטלוויזיה או לרסיבר. ערך שלילי משמיע את הצליל מוקדם יותר.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'כבוי (פענח תמיד במכשיר זה)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'אוטומטי (לפי תמיכת המכשיר שזוהתה)';

  @override
  String get settingsAudioPassthroughModeManual => 'ידני (בחר פורמטים למטה)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'מכשיר ה-Apple שלך מחליט בעצמו איזה שמע מגיע לרסיבר ללא שינוי. DTS ו-TrueHD מפוענחים תמיד על המכשיר תחילה.';

  @override
  String get settingsAudioPassthroughOutput => 'פלט העברה ישירה';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'מי אורז את זרמי השמע עבור חיבור ה-HDMI. נסה את אורז האפליקציה אם ההעברה הישירה שקטה או מקרטעת במכשיר זה.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'אוטומטי, אורז מערכת (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'אורז אפליקציה (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'אפליקציה (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'אורז אפליקציה ל-TrueHD בלבד';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'אפליקציה (TrueHD בלבד)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'עובד עם רוב הטלוויזיות והרסיברים. מומלץ להתחיל מכאן.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'נסה זאת אם העברה ישירה שקטה או מקרטעת במצב אוטומטי.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'נסה זאת אם TrueHD מתנגן ללא Atmos במצב אוטומטי, אך פורמטים אחרים לא מתחילים עם אורז האפליקציה.';

  @override
  String get settingsAudioPassthroughFallback => 'פענח העברה ישירה שקטה';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'אם הפלט לא מצליח לנגן רצועת העברה ישירה ונשאר שקט, פענח אותה במכשיר זה במקום.';

  @override
  String get settingsDownmixToStereoDescription =>
      'המר את כל השמע המפוענח לשני ערוצים (סטריאו).';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'העברת Bitstream של E-AC-3, כולל Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'העברת Bitstream של DTS-HD, כולל DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'העברת Bitstream של TrueHD, כולל Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'העברה ישירה ל-TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'יכולות אודיו שזוהו';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'אין עדיין תמונת מצב של יכולות המכשיר.';

  @override
  String get settingsAudioRouteLabel => 'נתיב';

  @override
  String get settingsAudioDecodeLabel => 'פענוח';

  @override
  String get settingsAudioPassthroughLabel => 'העברה ישירה (Passthrough)';

  @override
  String get settingsAudioHdRoute => 'נתיב אודיו HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'רמקול';

  @override
  String get settingsAudioRouteHeadphones => 'אוזניות';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count ערוצי PCM';
  }

  @override
  String get nightMode => 'מצב לילה';

  @override
  String get compressDynamicRange => 'דחוס טווח דינמי';

  @override
  String get advancedMpv => 'mpv מתקדם';

  @override
  String get enableCustomMpvConf => 'אפשר מותאם אישית mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'החל mpv.conf שצוין על ידי המשתמש לפני תחילת ההשמעה';

  @override
  String get unsafeAdvancedMpvOptions => 'אפשרויות mpv מתקדמות לא בטוחות';

  @override
  String get unsafeMpvOptionsDescription =>
      'אפשר קבוצה רחבה יותר של אפשרויות mpv. עלול לשבור את התנהגות ההשמעה.';

  @override
  String get hardwareDecoding => 'פענוח חומרה';

  @override
  String get hardwareDecodingSubtitle =>
      'עשוי לשפר את הביצועים אך עלול לגרום לבעיות הפעלה במכשירים מסוימים.';

  @override
  String get nextUpAndQueuing => 'הבא ותור';

  @override
  String get nextUpDisplay => 'תצוגה הבאה';

  @override
  String get extended => 'מורחב';

  @override
  String get minimal => 'מינימלי';

  @override
  String get nextUpTimeout => 'פסק הזמן הבא';

  @override
  String secondsValue(int value) {
    return '$value שנ\'';
  }

  @override
  String get mediaQueuing => 'תור מדיה';

  @override
  String get autoQueueNextEpisodes => 'תור אוטומטית לתור לפרקים הבאים';

  @override
  String get stillWatchingPrompt => 'עדיין צופה ב-Prompt';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'אחרי $episodes פרקים / $hours שע\'';
  }

  @override
  String get resumeAndSkip => 'המשך ודלג';

  @override
  String get resumeRewind => 'המשך הרצה לאחור';

  @override
  String get unpauseRewind => 'בטל את ההשהיה הרצה לאחור';

  @override
  String get fiveSeconds => '5 שניות';

  @override
  String get tenSeconds => '10 שניות';

  @override
  String get fifteenSeconds => '15 שניות';

  @override
  String get thirtySeconds => '30 שניות';

  @override
  String get skipBackLength => 'דלג על אורך אחורה';

  @override
  String get skipForwardLength => 'דלג על אורך קדימה';

  @override
  String get customMpvConfPath => 'נתיב mpv.conf מותאם אישית';

  @override
  String get notSetMpvConf =>
      'לא מוגדר. Moonfin ינסה ברירת מחדל mpv.conf בתיקיות אפליקציות/נתונים.';

  @override
  String get selectMpvConf => 'בחר mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'הגדרות סגנון (גודל, צבע, היסט) חלות על כתוביות מבוססות טקסט (SRT, VTT, TTML). כתוביות ASS/SSA משתמשות בסגנון מוטבע משלהן, אלא אם \"השמעה ישירה של ASS/SSA\" כבויה. לא ניתן לשנות את הסגנון של כתוביות מפת סיביות (PGS, DVB, VobSub).';

  @override
  String get defaultSubtitleLanguage => 'שפת ברירת המחדל של כתוביות';

  @override
  String get subtitleDownloadLanguages => 'שפות להורדת כתוביות';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'שפות לחיפוש בעת הורדת כתוביות, עד 5. אוטומטי מחפש שפה אחת שנבחרת משפת הכתוביות ברירת המחדל שלך או מהווידאו.';

  @override
  String get preferredSecondarySubtitleLanguage => 'שפת כתוביות משנית מועדפת';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'הצג רצועת כתוביות שנייה במקביל. תפריט הכתוביות ישאל תחילה אם לבחור רצועה ראשית או משנית';

  @override
  String get defaultToNoSubtitles => 'ברירת המחדל היא ללא כתוביות';

  @override
  String get turnOffSubtitlesByDefault => 'כבה את הכתוביות כברירת מחדל';

  @override
  String get subtitleSize => 'גודל כתוביות';

  @override
  String get primarySubtitleSlot => 'רצועה ראשית';

  @override
  String get secondarySubtitleSlot => 'רצועה משנית';

  @override
  String get secondarySubtitleTrack => 'כתוביות משניות';

  @override
  String get secondaryDelayAdjustment => 'כוונון השהיה משני';

  @override
  String decreaseValue(String setting) {
    return 'הפחת $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'הגדל $setting';
  }

  @override
  String get textFillColor => 'צבע מילוי טקסט';

  @override
  String get backgroundColor => 'צבע רקע';

  @override
  String get textStrokeColor => 'צבע קו טקסט';

  @override
  String get subtitleCustomization => 'התאמה אישית של כתוביות';

  @override
  String get subtitleCustomizationDescription => 'התאם אישית את מראה הכתוביות';

  @override
  String get subtitleMode => 'מצב כתוביות';

  @override
  String get subtitleModeFlagged => 'מסומנות';

  @override
  String get subtitleModeAlways => 'תמיד';

  @override
  String get subtitleModeForeign => 'שפה זרה';

  @override
  String get subtitleModeForced => 'כפויות';

  @override
  String get subtitleModeFlaggedDescription =>
      'מפעיל רצועות המסומנות במטא-נתונים של קובץ המדיה כ\"ברירת מחדל\" או כ\"כפויות\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'טוען ומציג כתוביות אוטומטית בכל פעם שווידאו מתחיל.';

  @override
  String get subtitleModeForeignDescription =>
      'מפעיל כתוביות אוטומטית אם רצועת האודיו שנבחרה כברירת מחדל היא בשפה זרה.';

  @override
  String get subtitleModeForcedDescription =>
      'טוען רק כתוביות המתויגות במפורש בדגל המטא-נתונים forced.';

  @override
  String get subtitleModeNoneDescription =>
      'משבית לחלוטין את הטעינה האוטומטית של כתוביות.';

  @override
  String get fallbackSubtitleLanguage => 'שפת כתוביות חלופית';

  @override
  String get subtitleStream => 'זרם כתוביות';

  @override
  String get subtitlePreviewText => 'השועל החום המהיר קופץ מעל הכלב העצלן';

  @override
  String get verticalOffset => 'אופסט אנכי';

  @override
  String get pgsDirectPlay => 'ניגון ישיר ל-PGS';

  @override
  String get directPlayPgsSubtitles => 'ניגון ישיר של כתוביות PGS';

  @override
  String get assSsaDirectPlay => 'ניגון ישיר ל-ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles => 'השמעה ישירה של כתוביות ASS/SSA';

  @override
  String get white => 'לבן';

  @override
  String get black => 'שחור';

  @override
  String get yellow => 'צהוב';

  @override
  String get green => 'ירוק';

  @override
  String get cyan => 'ציאן';

  @override
  String get red => 'אדום';

  @override
  String get transparent => 'שקוף';

  @override
  String get semiTransparentBlack => 'שחור חצי שקוף';

  @override
  String get semiTransparentWhite => 'לבן חצי-שקוף';

  @override
  String get lightGray => 'אפור בהיר';

  @override
  String get darkGray => 'אפור כהה';

  @override
  String get blue => 'כחול';

  @override
  String get magenta => 'מג\'נטה';

  @override
  String get global => 'גלובלי';

  @override
  String get desktop => 'שולחן עבודה';

  @override
  String get mobile => 'נייד';

  @override
  String get tv => 'טלוויזיה';

  @override
  String loadedProfileSettings(String profile) {
    return 'הגדרות הפרופיל $profile נטענו.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'טעינת הגדרות הפרופיל $profile נכשלה.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'ההגדרות המקומיות סונכרנו לפרופיל $profile.';
  }

  @override
  String get syncing => 'מסנכרן...';

  @override
  String resetProfileTitle(String profile) {
    return 'לאפס את $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'פעולה זו תמחק את הפרופיל $profile מהשרת ותחזיר כל הגדרה מסונכרנת במכשיר זה לברירת המחדל.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'פעולה זו תמחק כל פרופיל שמור מהשרת ותחזיר כל הגדרה מסונכרנת במכשיר זה לברירת המחדל.';

  @override
  String profileReset(String profile) {
    return 'פרופיל $profile אופס לברירת המחדל.';
  }

  @override
  String get resetRatingsTitle => 'לאפס דירוגים?';

  @override
  String get resetRatingsDescription =>
      'פעולה זו תחזיר כל הגדרת דירוגים לברירת המחדל, כולל אילו מקורות מוצגים והסדר שלהם.';

  @override
  String get ratingsReset => 'הדירוגים אופסו לברירת המחדל.';

  @override
  String failedToResetProfile(String profile) {
    return 'איפוס פרופיל $profile נכשל.';
  }

  @override
  String get profileSyncHidden => 'סנכרון פרופיל מוסתר';

  @override
  String get enablePluginSyncDescription =>
      'הפעל את סנכרון תוסף שרת בהגדרות הפלאגין כדי להציג כאן בקרות פרופיל.';

  @override
  String get quality => 'איכות';

  @override
  String get defaultDownloadQuality => 'איכות הורדה כברירת מחדל';

  @override
  String get network => 'רשת';

  @override
  String get wifiOnlyDownloads => 'הורדות WiFi בלבד';

  @override
  String get tvOfflineDownloads => 'הפעל הורדות לצפייה לא מקוונת';

  @override
  String get tvOfflineDownloadsSubtitle => 'הצג פעולות הורדה בעמודי פריטים';

  @override
  String get reportDownloadsActivity => 'הצג הורדות בשרת';

  @override
  String get reportDownloadsActivitySubtitle =>
      'אפשר למנהל השרת לראות את ההורדות המומרות שלך בלוח הבקרה';

  @override
  String get onlyDownloadOnWifi => 'הורד רק כאשר אתה מחובר ל-WiFi';

  @override
  String get storage => 'אחסון';

  @override
  String get storageUsed => 'אחסון בשימוש';

  @override
  String get manage => 'ניהול';

  @override
  String get calculating => 'מחשב...';

  @override
  String get downloadLocation => 'מיקום הורדה';

  @override
  String get defaultLabel => 'ברירת מחדל';

  @override
  String get sdCard => 'כרטיס SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android מאפשר ל-Moonfin לכתוב רק לתיקיות שבבעלותו, ובמכשיר זה אין אחסון נשלף. הפעל שמירה לתיקיית ההורדות למעלה כדי לשמור הורדות במיקום שנגיש לאפליקציות אחרות.';

  @override
  String get saveToDownloadsFolder => 'שמור בתיקיית ההורדות';

  @override
  String get downloadsVisibleToOtherApps =>
      'הורדות/Moonfin — גלויות לאפליקציות אחרות';

  @override
  String get dangerZone => 'אזור הסכנה';

  @override
  String get clearAllDownloads => 'נקה את כל ההורדות';

  @override
  String get original => 'מקורי';

  @override
  String get changeDownloadLocation => 'שנה את מיקום ההורדה';

  @override
  String get changeDownloadLocationDescription =>
      'הורדות חדשות יישמרו בתיקייה שנבחרה. הורדות קיימות יישארו במיקומן הנוכחי וניתן לנהל אותן מהגדרות האחסון.';

  @override
  String get confirm => 'אישור';

  @override
  String get cannotWriteToFolder =>
      'לא ניתן לכתוב לתיקיה שנבחרה. אנא בחר מיקום אחר או הענק הרשאות אחסון.';

  @override
  String get saveToDownloadsFolderQuestion => 'לשמור בתיקיית הורדות?';

  @override
  String get saveToDownloadsFolderDescription =>
      'מדיה שהורדת תישמר להורדות/Moonfin במכשיר שלך. קבצים אלה יהיו גלויים לאפליקציות אחרות כגון הגלריה או נגן המוזיקה שלך.\n\nהורדות קיימות יישארו במיקומן הנוכחי.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'קידוד מחדש: זמן שנותר לא זמין';

  @override
  String get enable => 'הפעל';

  @override
  String get clearAllDownloadsWarning =>
      'פעולה זו תמחק את כל המדיה שהורדת ולא ניתן לבטל אותה.';

  @override
  String get clearAll => 'נקה הכל';

  @override
  String get navigationStyle => 'סגנון ניווט';

  @override
  String get topBar => 'בר עליון';

  @override
  String get leftSidebar => 'סרגל צד שמאל';

  @override
  String get showShuffleButton => 'הצג כפתור \'הפתע אותי\'';

  @override
  String get showGenresButton => 'לחצן הצג ז\'אנרים';

  @override
  String get showFavoritesButton => 'לחצן הצג מועדפים';

  @override
  String get showLiveTvButton => 'הצג כפתור שידור חי';

  @override
  String get showDownloadsButton => 'הצג כפתור הורדות';

  @override
  String get showLibrariesInButton => 'הצג ספריות בסרגל הכלים';

  @override
  String get showLibrariesIndividually => 'הצג ספריות בנפרד';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'הצג כל ספרייה ככפתור נפרד בסרגל הניווט במקום בתפריט הספריות';

  @override
  String get navbarAlwaysExpanded => 'הצג תמיד את תוויות סרגל הניווט';

  @override
  String get showSeerrButton => 'הצג את כפתור Seerr';

  @override
  String get navbarOpacity => 'אטימות Navbar';

  @override
  String get navbarColor => 'צבע Navbar';

  @override
  String get mediaBarOverlayColor => 'צבע שכבת-על';

  @override
  String get mediaBarOverlayOpacity => 'אטימות שכבת-על';

  @override
  String get gray => 'אפור';

  @override
  String get darkBlue => 'כחול כהה';

  @override
  String get purple => 'סגול';

  @override
  String get teal => 'צהבהב';

  @override
  String get navy => 'כחול נייבי';

  @override
  String get charcoal => 'אפור פחם';

  @override
  String get brown => 'חום';

  @override
  String get darkRed => 'אדום כהה';

  @override
  String get darkGreen => 'ירוק כהה';

  @override
  String get slate => 'אפור צפחה';

  @override
  String get indigo => 'אינדיגו';

  @override
  String get libraryDisplay => 'תצוגת ספרייה';

  @override
  String get posterLabel => 'פוסטר';

  @override
  String get thumbnailLabel => 'תמונה ממוזערת';

  @override
  String get bannerLabel => 'באנר';

  @override
  String get overridePerLibrarySettings => 'עוקף הגדרות לכל ספרייה';

  @override
  String get applyImageTypeToAllLibraries => 'החל סוג תמונה על כל הספריות';

  @override
  String get multiServerLibraries => 'ספריות מרובות שרתים';

  @override
  String get showLibrariesFromAllServers => 'הצג ספריות מכל השרתים המחוברים';

  @override
  String get mergeLibrariesByType => 'מזג ספריות סרטים ותוכניות טלוויזיה';

  @override
  String get mergeLibrariesByTypeDescription =>
      'כשספריות מרובות שרתים מופעלות, הצג ספריית סרטים אחת וספריית תוכניות טלוויזיה אחת לכל השרתים. כותר שקיים בכמה שרתים יופיע פעם אחת.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ב-$count שרתים',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'לא שונה ב-$servers';
  }

  @override
  String get recentlyAddedAndReleased => 'נוספו ויצאו לאחרונה';

  @override
  String get hideWatchedInRecentRows => 'הסתר פריטים שנצפו';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'הסתר תוכן שנצפה משורות \'נוספו לאחרונה\' ו\'יצאו לאחרונה\' במסך הבית.';

  @override
  String get mergeRecentRowsByType => 'מזג שורות אחרונות לפי סוג';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'אחד ספריות נפרדות מאותו סוג בשורות \'נוספו לאחרונה\' ו\'יצאו לאחרונה\'.';

  @override
  String get libraryView => 'תצוגת ספרייה';

  @override
  String get libraryStyle => 'סגנון ספריית וידאו';

  @override
  String get libraryStyleDescription =>
      'קלאסי הוא הכותרת המקורית עם כפתורי סמלים. מודרני מרכז חיפוש וכפתורי מיון, קיבוץ וסינון עם תוויות בשורה אחת. מעוגן בצד מעביר את הפקדים והאותיות לחלונית צד.';

  @override
  String get libraryStyleDescriptionPhone =>
      'קלאסי הוא הכותרת המקורית עם כפתורי סמלים. מודרני מוסיף תגיות מיון, קיבוץ וסינון עם תוויות מתחת לחיפוש. מעוגן בצד שומר את הפקדים בסרגל בתחתית המסך.';

  @override
  String get libraryStyleClassic => 'קלאסי';

  @override
  String get libraryStyleModern => 'מודרני';

  @override
  String get libraryStyleDocked => 'מעוגן בצד';

  @override
  String get bookLibraryStyle => 'סגנון ספריית ספרים';

  @override
  String get bookLibraryStyleDescription =>
      'קלאסי הם המדפים המקוריים מתחת לכותר מומלץ. חדר קריאה מציג בראש מה שאתה קורא בכרטיסיות גדולות. חנות ספרים מציגה את כל הספרייה ברשת.';

  @override
  String get bookLibraryStyleClassic => 'קלאסי';

  @override
  String get bookLibraryStyleReadingRoom => 'חדר קריאה';

  @override
  String get bookLibraryStyleBookstore => 'חנות ספרים';

  @override
  String get musicLibraryStyle => 'סגנון ספריית מוזיקה';

  @override
  String get musicLibraryStyleDescription =>
      'קלאסי הן השורות המקוריות מתחת לכרטיסיית \'חזור פנימה\'. גישה מהירה מתחילה ברשת של האלבומים והפלייליסטים האחרונים שלך. סוחף מתחיל באלבום שאתה מאזין לו.';

  @override
  String get musicLibraryStyleClassic => 'קלאסי';

  @override
  String get musicLibraryStyleQuickAccess => 'גישה מהירה';

  @override
  String get musicLibraryStyleImmersive => 'סוחף';

  @override
  String get jumpBackIn => 'חזור להאזנה';

  @override
  String get yourPlaylists => 'הפלייליסטים שלך';

  @override
  String get fromThisAlbum => 'מתוך אלבום זה';

  @override
  String get searchMusic => 'חפש מוזיקה';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count סדרות',
      one: 'סדרה אחת',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count בתהליך';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'עיין בכל $count הכותרים',
      one: 'עיין בכותר אחד',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'חפש ספרים';

  @override
  String get libraryShowLabel => 'סדרה';

  @override
  String get libraryAToZ => 'א\' עד ת\'';

  @override
  String get libraryJumpToLetter => 'קפוץ לאות';

  @override
  String get groupItemsIntoCollections => 'קבץ פריטים לאוספים';

  @override
  String get hideCollectionAssociatedItems =>
      'הסתר פריטי ספרייה המשויכים לאוסף בעת עיון בספריות';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'הודעה על קיבוץ ספריות';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'כדי להשתמש בהגדרה זו, ודא שהגדרות הספרייה \"קבץ סרטים לאוספים\" ו/או \"קבץ סדרות לאוספים\" מופעלות בהגדרות התצוגה של הספרייה בשרת Jellyfin או Emby שלך.';

  @override
  String get libraryVisibility => 'נראות הספרייה';

  @override
  String get libraryVisibilityDescription =>
      'החלף את נראות דף הבית לכל ספריה. הפעל מחדש את Moonfin כדי שהשינויים ייכנסו לתוקף.';

  @override
  String get showInNavigation => 'הצג בניווט';

  @override
  String get showInLatestMedia => 'הצג במדיה שנוספה/יצאה לאחרונה';

  @override
  String get libraryOrder => 'סדר הספריות';

  @override
  String get libraryOrderSubtitle => 'בחר את סדר הספריות שלך';

  @override
  String get libraryOrderDescription =>
      'הספריות שלך מופיעות בסדר זה תחת \'המדיה שלי\', שורות \'נוספו לאחרונה\' וסרגל הניווט. הסדר נשמר בחשבון השרת שלך, כך שגם אפליקציות אחרות שתתחבר אליהן ישתמשו בו.';

  @override
  String get libraryOrderTvHint =>
      'לחץ שמאלה או ימינה כדי להזיז את הספרייה המסומנת.';

  @override
  String get libraryOrderSaveFailed => 'לא ניתן לשמור את סדר הספריות';

  @override
  String get sourceLibraries => 'ספריות מקור';

  @override
  String get sourceCollections => 'אוספי מקור';

  @override
  String get excludedGenres => 'ז\'אנרים לא נכללים';

  @override
  String get selectAll => 'בחר הכל';

  @override
  String itemsSelected(int count) {
    return '$count נבחרו';
  }

  @override
  String get mediaBar => 'סרגל מדיה';

  @override
  String get mediaSources => 'מקורות מדיה';

  @override
  String get behavior => 'התנהגות';

  @override
  String get seconds => 'שניות';

  @override
  String get mediaBarMode => 'סגנון בר מדיה';

  @override
  String get mediaBarModeDescription =>
      'בחרו בין סגנונות שונים של סרגל מדיה, או כבו את סרגל המדיה';

  @override
  String get peekHomeRows => 'הצצה לשורות מסך הבית';

  @override
  String get peekHomeRowsDescription =>
      'הצג את החצי העליון של השורה הראשונה בתחתית סרגל המדיה';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'כבוי';

  @override
  String get mediaBarModeBookshelf => 'מדף ספרים';

  @override
  String get mediaBarModeGallery => 'גלריה';

  @override
  String get mediaBarModeBanner => 'באנר';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'הפעל את סרגל המדיה';

  @override
  String get showFeaturedContentSlideshow => 'הצג מצגת תוכן מוצג בבית';

  @override
  String get contentType => 'סוג תוכן';

  @override
  String get mediaBarSourceType => 'מקור';

  @override
  String get mediaBarSourceRandom => 'אקראי';

  @override
  String get mediaBarSortOrder => 'סדר מיון';

  @override
  String get mediaBarSortOrderDescription =>
      'הסדר שבו מוצגות השקופיות הנבחרות בסרגל המדיה';

  @override
  String get mediaBarSortDefault => 'ברירת מחדל של המקור';

  @override
  String get mediaBarSortRandom => 'אקראי';

  @override
  String get mediaBarSortDateAddedNewest => 'תאריך הוספה (החדש ביותר תחילה)';

  @override
  String get mediaBarSortDateAddedOldest => 'תאריך הוספה (הישן ביותר תחילה)';

  @override
  String get mediaBarSortReleaseDateNewest => 'תאריך יציאה (מהחדש לישן)';

  @override
  String get mediaBarSortReleaseDateOldest => 'תאריך יציאה (מהישן לחדש)';

  @override
  String get mediaBarNewReleaseBanner => 'באנר שחרור חדש';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'כמה זמן לאחר שידור פרק הוא עדיין נחשב חדש.';

  @override
  String get mediaBarNewSeries => 'סדרה חדשה';

  @override
  String get mediaBarNewSeason => 'עונה חדשה';

  @override
  String get mediaBarNewEpisode => 'פרק חדש';

  @override
  String get mediaBarNewEpisodes => 'פרקים חדשים';

  @override
  String get mediaBarNewMovie => 'סרט חדש';

  @override
  String get mediaBarNewReleasesSection => 'יצאו לאחרונה';

  @override
  String get mediaBarSourceNewReleasesAll => 'יצאו לאחרונה';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'סמן סדרות, עונות, פרקים וסרטים חדשים.';

  @override
  String get mediaBarNewReleaseKinds => 'תוויות';

  @override
  String get mediaBarNewEpisodeDays => 'חלון פרק חדש';

  @override
  String get mediaBarNewMovieDays => 'חלון סרט חדש';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'כמה זמן סרט נחשב חדש לאחר יציאתו. סרטי קולנוע מגיעים לשרתים לעיתים זמן מה לאחר היציאה, לכן מומלץ להגדיר טווח ארוך יותר מזה של פרקים.';

  @override
  String get mediaBarNewMovieDetail => 'הצג משפט מחץ';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'הצג את משפט המחץ של הסרט מתחת לתווית סרט חדש. אם אין, התווית תופיע לבדה.';

  @override
  String get mediaBarFollowedFirst => 'סדרות במעקב קודם';

  @override
  String get mediaBarFollowedFirstDescription =>
      'סדרות שהתחלת לצפות בהן או סימנת כמועדפות מופיעות ראשונות.';

  @override
  String get moviesAndTvShows => 'סרטים ותוכניות טלוויזיה';

  @override
  String get moviesOnly => 'סרטים בלבד';

  @override
  String get tvShowsOnly => 'תוכניות טלוויזיה בלבד';

  @override
  String get itemCount => 'ספירת פריטים';

  @override
  String get noneSelected => 'אף אחד לא נבחר';

  @override
  String get noneExcluded => 'אף אחד לא נכלל';

  @override
  String get autoAdvance => 'התקדמות אוטומטית';

  @override
  String get autoAdvanceSlides => 'התקדמות אוטומטית לשקופית הבאה';

  @override
  String get autoAdvanceInterval => 'מרווח קידום אוטומטי';

  @override
  String get trailerPreview => 'תצוגה מקדימה של טריילר';

  @override
  String get autoPlayTrailers =>
      'הפעל אוטומטית טריילרים בסרגל המדיה לאחר 3 שניות';

  @override
  String get trailerAudio => 'אודיו של טריילרים';

  @override
  String get enableTrailerAudio => 'הפעל אודיו לטריילרים בסרגל המדיה';

  @override
  String get trailerVolume => 'עוצמת טריילרים';

  @override
  String get trailerVolumeDescription => 'עוצמת הקול של טריילרים בסרגל המדיה';

  @override
  String get trailerCaptions => 'כתוביות בטריילרים';

  @override
  String get trailerCaptionsDescription => 'הצג כתוביות בטריילרים מ-YouTube';

  @override
  String get episodePreview => 'תצוגה מקדימה של פרק';

  @override
  String get mediaPreview => 'תצוגה מקדימה של מדיה';

  @override
  String get episodePreviewDescription =>
      'הפעל תצוגה מקדימה של 30 שניות מובנה בכרטיסים ממוקדים, מרחפים או בלחיצה ארוכה';

  @override
  String get mediaPreviewDescription =>
      'הפעל תצוגה מקדימה של 30 שניות מובנה בכרטיסים ממוקדים, מרחפים או בלחיצה ארוכה';

  @override
  String get previewAudio => 'תצוגה מקדימה של אודיו';

  @override
  String get enablePreviewAudio => 'אפשר שמע לתצוגות מקדימות של מדיה';

  @override
  String get previewVolume => 'עוצמת תצוגה מקדימה';

  @override
  String get previewVolumeDescription =>
      'עוצמת השמע שבה מתנגנות תצוגות מקדימות על כרטיסיות';

  @override
  String get latestMedia => 'המדיה האחרונה';

  @override
  String get recentlyReleased => 'שוחרר לאחרונה';

  @override
  String get recentlyReleasedSeriesType => 'מיון סדרות שיצאו לאחרונה לפי';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'מיין שורות סדרות שיצאו לאחרונה לפי סדרה, עונה אחרונה או תאריך שידור הפרק האחרון';

  @override
  String get myMedia => 'המדיה שלי';

  @override
  String get myMediaSmall => 'המדיה שלי (קטנה)';

  @override
  String get continueWatching => 'המשך לצפות';

  @override
  String get resumeAudio => 'המשך שמע';

  @override
  String get resumeBooks => 'ספרי קורות חיים';

  @override
  String get activeRecordings => 'הקלטות פעילות';

  @override
  String get playlists => 'רשימות השמעה';

  @override
  String get liveTV => 'טלוויזיה בשידור חי';

  @override
  String get favoriteChannels => 'ערוצים מועדפים';

  @override
  String get resetToDefaults => 'אפס לברירות המחדל';

  @override
  String get homeRowPosterSize => 'גודל פוסטר בשורה ביתית';

  @override
  String get configureImageTypeForEachRow =>
      'הגדר את סוג התמונה עבור כל שורת בית מופעלת';

  @override
  String get mergeContinueWatchingAndNextUp => 'מיזוג המשך צפייה והבא';

  @override
  String get combineBothRows => 'שלב את שתי השורות למקטע בית אחד';

  @override
  String get continueWatchingDefaultAction => 'פעולת ברירת מחדל';

  @override
  String get continueWatchingDefaultActionDescription =>
      'מה קורה בעת בחירת פריט ב\'המשך צפייה\' או \'הבא בתור\'';

  @override
  String get goToDetailsScreen => 'עבור לפרטים';

  @override
  String get playImmediately => 'נגן מיד';

  @override
  String get nextUpMaxDays => 'מספר ימים מרבי ב\'הבא בתור\'';

  @override
  String get nextUpMaxDaysDescription =>
      'כמה זמן סדרה נשארת ב\'הבא בתור\' לאחר הצפייה האחרונה בה';

  @override
  String daysValue(int days) {
    return '$days ימים';
  }

  @override
  String get fullScreenRows => 'שורות מורחבות במסך הבית';

  @override
  String get fullScreenRowsDescription =>
      'הגבל את שורות מסך הבית לשורה אחת לכל מסך';

  @override
  String get homeRowsPadding => 'ריווח שורות';

  @override
  String get homeRowsPaddingDescription =>
      'התאם אישית את הריווח בין שורות מסך הבית';

  @override
  String get homeRowsPaddingClassic => 'ריווח שורות קלאסי';

  @override
  String get homeRowsPaddingModern => 'ריווח שורות מודרני';

  @override
  String get homeRowsGenresAndStudios => 'ז\'אנרים ואולפנים';

  @override
  String get homeRowsExternalLists => 'רשימות חיצוניות';

  @override
  String get homeRowsStreamingServices => 'שירותי סטרימינג';

  @override
  String get perRowSettings => 'הגדרות לכל שורה';

  @override
  String get autoLogin => 'התחברות אוטומטית';

  @override
  String get lastUser => 'משתמש אחרון';

  @override
  String get currentUser => 'משתמש נוכחי';

  @override
  String get alwaysAuthenticate => 'אימות תמיד';

  @override
  String get requirePasswordWithToken => 'דרוש סיסמה גם עם אסימון מאוחסן';

  @override
  String get confirmExit => 'אשר יציאה';

  @override
  String get showConfirmationBeforeExiting => 'הצג אישור לפני היציאה';

  @override
  String get blockContentWithRatings => 'חסום תוכן עם הדירוגים הבאים:';

  @override
  String get noContentRatingsFound => 'עדיין לא נמצאו דירוגי תוכן בשרת זה.';

  @override
  String get couldNotLoadServerRatings =>
      'לא ניתן לטעון את דירוגי השרת. מציג דירוגים שמורים בלבד.';

  @override
  String get couldNotRefreshRatings =>
      'לא ניתן היה לרענן דירוגים מהשרת. מציג דירוגים שמורים.';

  @override
  String get enablePinCode => 'אפשר קוד PIN';

  @override
  String get pinSynced => 'קוד PIN מסונכרן';

  @override
  String get pinResetFailed =>
      'לא ניתן היה למחוק את קוד ה-PIN בשרת. אם הוא עדיין מוגדר, בקש ממנהל השרת להסיר אותו.';

  @override
  String get requirePinToAccess => 'דרוש PIN כדי לגשת לחשבון שלך';

  @override
  String get changePin => 'שנה PIN';

  @override
  String get setNewPinCode => 'הגדר קוד PIN חדש';

  @override
  String get removePin => 'הסר את ה-PIN';

  @override
  String get removePinProtection => 'הסר את הגנת קוד PIN';

  @override
  String get screensaver => 'שומר מסך';

  @override
  String get inAppScreensaver => 'שומר מסך בתוך האפליקציה';

  @override
  String get enableBuiltInScreensaver => 'הפעל את שומר המסך המובנה';

  @override
  String get mode => 'מצב';

  @override
  String get libraryArt => 'אמנות הספרייה';

  @override
  String get logo => 'לוגו';

  @override
  String get clock => 'שעון';

  @override
  String get timeout => 'פסק זמן';

  @override
  String minutesShort(int minutes) {
    return '$minutes דק\'';
  }

  @override
  String get dimmingLevel => 'רמת עמעום';

  @override
  String get screensaverDuringAudio => 'הצג במהלך מוזיקה וספרי שמע';

  @override
  String get screensaverDuringAudioDescription =>
      'אפשר לשומר המסך לפעול בזמן ניגון שמע, כדי שעטיפת האלבום לא תישאר על המסך שעות.';

  @override
  String get sleepAfterIdle => 'אפשר לטלוויזיה לעבור לשינה אחרי';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'סגור את Moonfin לאחר זמן זה ללא לחיצה על כפתור כדי ששומר המסך וטיימר השינה של הטלוויזיה יוכלו לפעול. תוכן מושהה נעצר קודם כדי לשמור את נקודת ההמשך.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'לאחר זמן זה ללא לחיצה על כפתור, השליטה במסך עוברת לשומר המסך ולהגדרת השינה של Apple TV. Moonfin נשאר פתוח, כך שתוכל להמשיך בדיוק מאיפה שהפסקת.';

  @override
  String get maxAgeRating => 'דירוג גיל מקסימלי';

  @override
  String get any => 'כלשהו';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'דורש דירוג גיל';

  @override
  String get onlyShowRatedContent => 'הצג רק תוכן מדורג';

  @override
  String get displayClockDuringScreensaver => 'הצג שעון במהלך שומר מסך';

  @override
  String get clockModeStatic => 'קבוע';

  @override
  String get clockModeBouncing => 'מקפץ';

  @override
  String get screensaverGeneralSettings => 'הגדרות כלליות';

  @override
  String get screensaverVisualComponents => 'רכיבים חזותיים';

  @override
  String get screensaverLibraryContent => 'תוכן הספרייה';

  @override
  String get screensaverBackdrop => 'רקע';

  @override
  String get screensaverBackdropBlack => 'שחור';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'רגוע';

  @override
  String get screensaverBackdropNeonPulse => 'דופק ניאון';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'רכיב נוסף';

  @override
  String get screensaverComponentMoonfinLogo => 'לוגו Moonfin';

  @override
  String get screensaverComponentRunner => 'רץ';

  @override
  String get screensaverComponentMovement => 'תנועת רכיב';

  @override
  String get screensaverComponentPosition => 'מיקום רכיב';

  @override
  String get screensaverComponentSize => 'גודל רכיב';

  @override
  String get screensaverSourceLibrariesDefault => 'הכול (ברירת מחדל)';

  @override
  String get rottenTomatoesCritics => 'עגבניות רקובות (מבקרים)';

  @override
  String get rottenTomatoesAudience => 'עגבניות רקובות (קהל)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (משתמש)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'אני ליסט';

  @override
  String get communityRating => 'דירוג קהילה';

  @override
  String get ratings => 'דירוגים';

  @override
  String get additionalRatings => 'דירוגים נוספים';

  @override
  String get mdblistWatchingNow => 'צופים ב-MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count צופים';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users צופים כעת · $movies סרטים · $shows סדרות';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users צפו היום · $movies סרטים · $shows סדרות';
  }

  @override
  String get showMdbListAndTmdbRatings => 'הצג דירוגי MDBList ו-TMDB';

  @override
  String get ratingLabels => 'תוויות דירוג';

  @override
  String get showLabelsNextToIcons => 'הצג תוויות לצד סמלי דירוג';

  @override
  String get ratingBadges => 'תגי דירוג';

  @override
  String get showDecorativeBadges => 'הצג תגים דקורטיביים מאחורי דירוגים';

  @override
  String get episodeRatings => 'דירוגי פרקים';

  @override
  String get showRatingsOnEpisodes => 'הצג דירוגים על פרקים בודדים';

  @override
  String get ratingSources => 'מקורות דירוג';

  @override
  String get ratingSourcesDescription =>
      'אפשר וסדר מחדש את מקורות הדירוג המוצגים בכל האפליקציה';

  @override
  String get pluginDetected => 'תוסף זוהה';

  @override
  String get pluginNotDetected => 'תוסף לא זוהה';

  @override
  String get pluginNotDetectedDescription =>
      'תוסף שרת אינו מזוהה כעת. הגדרות מקומיות עדיין משתמשות בערכים השמורים או בברירות המחדל המובנות שלהן.';

  @override
  String get moonbaseAddress => 'כתובת Moonbase';

  @override
  String get pluginConnected => 'מחובר';

  @override
  String pluginConnectedVersion(String version) {
    return 'מחובר, גרסה $version';
  }

  @override
  String get pluginSyncOn => 'סנכרון פעיל';

  @override
  String get pluginSyncOff => 'סנכרון כבוי';

  @override
  String get syncProfileDescription =>
      'מכשיר זה מסתנכרן עם הפרופיל שבחרת עד שתבחר אחר.';

  @override
  String get profileAppliesEverywhere => 'חל בכל מקום';

  @override
  String get profileOverridesGlobal => 'עוקף את ההגדרות הגלובליות';

  @override
  String get profileThisDevice => 'מכשיר זה';

  @override
  String get profileLoad => 'טען';

  @override
  String get profileLoadSubtitle => 'מהשרת למכשיר זה';

  @override
  String get profileSaveSubtitle => 'ממכשיר זה לשרת';

  @override
  String resetNamedProfile(String profile) {
    return 'אפס את פרופיל $profile';
  }

  @override
  String get recentRequests => 'בקשות אחרונות';

  @override
  String get recentlyAdded => 'נוספו לאחרונה';

  @override
  String get trending => 'מגמות';

  @override
  String get popularMovies => 'סרטים פופולריים';

  @override
  String get movieGenres => 'ז\'אנרים של סרטים';

  @override
  String get upcomingMovies => 'סרטים בקרוב';

  @override
  String get studios => 'אולפנים';

  @override
  String get popularSeries => 'סדרה פופולרית';

  @override
  String get seriesGenres => 'ז\'אנרים של סדרה';

  @override
  String get upcomingSeries => 'הסדרה הקרובה';

  @override
  String get networks => 'רשתות';

  @override
  String get tags => 'תגים';

  @override
  String get genresAndTags => 'ז\'אנרים ותגיות';

  @override
  String get seerrDiscoveryRows => 'שורות גילוי של Seerr';

  @override
  String get seerrDiscoverSliders => 'שורות גילוי של Seerr';

  @override
  String get yourWatchlist => 'רשימת הצפייה שלך';

  @override
  String get resetRowsToDefaults => 'אפס שורות לברירות המחדל';

  @override
  String get enableSeerr => 'הפעל את Seerr';

  @override
  String get showSeerrInNavigation => 'הצג Seerr בניווט (דורש תוסף שרת)';

  @override
  String get seerrUnavailable =>
      'לא זמין מכיוון שתמיכת תוסף השרת Seerr מושבתת.';

  @override
  String get nsfwFilter => 'מסנן NSFW';

  @override
  String get hideAdultContent => 'הסתר תוכן למבוגרים בתוצאות';

  @override
  String get showMissingCollectionItems => 'הצג פריטים חסרים באוספים';

  @override
  String get showMissingCollectionItemsDesc =>
      'כלול פריטים חסרים בעמודי אוספים';

  @override
  String get showSeerrAvailabilityBadges => 'הצג תגיות זמינות של Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'הצג את סטטוס Seerr על פוסטרים ועונות ברחבי האפליקציה';

  @override
  String get seerrBadgeStyle => 'סגנון תגית';

  @override
  String get seerrBadgeStyleDescription =>
      'תגית מציגה נקודת Seerr בפינה. באנר מציג את הסטטוס לרוחב החלק העליון של הפוסטר.';

  @override
  String get seerrBadgeStyleBadge => 'תגית';

  @override
  String get seerrNotificationsSection => 'התראות';

  @override
  String get seerrNotifyNewRequestsTitle => 'התראות על בקשות חדשות';

  @override
  String get seerrNotifyNewRequestsSubtitle => 'התריע לי כשמישהו שולח בקשה';

  @override
  String get seerrNotifyLibraryAddedTitle => 'עדכוני בקשות';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'אושרו, נדחו ונוספו לספרייה שלך';

  @override
  String get seerrNotifyIssuesTitle => 'עדכוני תקלות';

  @override
  String get seerrNotifyIssuesSubtitle => 'תקלות חדשות, תגובות ופתרונות';

  @override
  String get seerrNotifyNewMediaTitle => 'נוספה מדיה חדשה';

  @override
  String get seerrNotifyNewMediaSubtitle => 'כל תוכן חדש שנוסף לספריית השרת';

  @override
  String get seerrTestNotification => 'שלח התראת בדיקה';

  @override
  String get seerrTestNotificationDesc => 'אמת מסירת התראות באפליקציה וברקע';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString מכשירים',
      one: 'מכשיר אחד',
    );
    return 'נשלח אל $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'התראה בתוך האפליקציה נשלחה. התראות Push מהשרת אינן מופעלות.';

  @override
  String get seerrTestNotificationFailed => 'שליחת התראת הבדיקה נכשלה';

  @override
  String get seerrPushServerStatus => 'התראות שרת';

  @override
  String get seerrPushDeviceStatus => 'התראות מכשיר';

  @override
  String get seerrPushDeviceRegistered => 'רשום';

  @override
  String get seerrPushDeviceNotRegistered => 'לא רשום';

  @override
  String get notificationsTitle => 'התראות';

  @override
  String get notificationsSettingsSubtitle =>
      'התראות מהשרת שלך, שעות שקט והיסטוריה';

  @override
  String get notificationsSeerrLink =>
      'בחר אילו התראות על בקשות, תקלות וספרייה תקבל';

  @override
  String get notificationsLibrarySection => 'ספרייה';

  @override
  String get notificationsNewEpisodes => 'פרקים חדשים';

  @override
  String get notificationsNewEpisodesDescription =>
      'סרטים מתריעים תמיד. סדרות שאתה צופה בהן הן אלו שסימנת כמועדפות או התחלת לצפות בהן.';

  @override
  String get notificationsNewEpisodesAll => 'כל הסדרות';

  @override
  String get notificationsNewEpisodesWatching => 'רק סדרות שאני צופה בהן';

  @override
  String get notificationsRecordings => 'הקלטות';

  @override
  String get notificationsRecordingsSubtitle =>
      'כאשר הקלטה שתזמנת מסתיימת או נכשלת';

  @override
  String get notificationsOtherSection => 'אחר';

  @override
  String get quietHours => 'שעות שקט';

  @override
  String get quietHoursSubtitle =>
      'עכב התראות בטלפון ושלח סיכום אחד כשהן מסתיימות';

  @override
  String get quietHoursStart => 'מתחיל';

  @override
  String get quietHoursEnd => 'מסתיים';

  @override
  String get notificationHistory => 'היסטוריית התראות';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString שלא נקראו',
      one: '1 שלא נקראה',
      zero: 'אין שלא נקראו',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'אין התראות עדיין';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString מכשירים',
      one: 'מכשיר אחד',
    );
    return 'נשלח אל $_temp0.';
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
      other: '$countString מכשירים אינם רשומים עוד והוסרו.',
      one: 'מכשיר אחד אינו רשום עוד והוסר.',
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
      other: 'לא ניתן היה להגיע אל $countString מכשירים.',
      one: 'לא ניתן היה להגיע למכשיר אחד.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'התראה בתוך האפליקציה נשלחה. אין מכשירים רשומים להתראות Push.';

  @override
  String get notificationChannelGeneral => 'כללי';

  @override
  String get notificationChannelRequests => 'בקשות חדשות';

  @override
  String get notificationChannelRequestUpdates => 'עדכוני בקשות';

  @override
  String get notificationChannelIssues => 'תקלות';

  @override
  String get notificationChannelNewMedia => 'מדיה חדשה';

  @override
  String get notificationChannelReminders => 'תזכורות';

  @override
  String get notificationChannelMessages => 'הודעות שרת';

  @override
  String get notificationChannelWatchParty => 'צפייה משותפת';

  @override
  String get notificationChannelRecordings => 'הקלטות';

  @override
  String loggedInAs(String username) {
    return 'מחובר בתור: $username';
  }

  @override
  String get discoverRows => 'עמוד הגילוי של Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'הפעל את השורות שיוצגו בעמוד הראשי של Seerr. גרור כדי לשנות את הסדר. הסדר המותאם מסונכרן עם Moonbase.';

  @override
  String get discoverRowsDescription =>
      'הפעל את השורות שיוצגו בעמוד הראשי של Seerr. גרור כדי לשנות את הסדר. הסדר המותאם מסונכרן עם Moonbase.';

  @override
  String get enabled => 'מופעל';

  @override
  String get hidden => 'מוסתר';

  @override
  String get aboutTitle => 'אודות';

  @override
  String versionValue(String version) {
    return 'גרסה $version';
  }

  @override
  String get openSourceLicenses => 'רישיונות קוד פתוח';

  @override
  String get sourceCode => 'קוד מקור';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'בדוק אם יש עדכונים עכשיו';

  @override
  String get checksLatestDesktopRelease =>
      'בודק את המהדורה האחרונה של שולחן העבודה עבור פלטפורמה זו';

  @override
  String get youAreUpToDate => 'אתה מעודכן.';

  @override
  String get couldNotCheckForUpdates => 'לא ניתן לחפש עדכונים כרגע.';

  @override
  String get noCompatibleUpdate => 'לא נמצאה חבילת עדכון תואמת לפלטפורמה זו.';

  @override
  String get updateChecksNotSupported =>
      'בדיקות עדכונים אינן נתמכות בפלטפורמה זו.';

  @override
  String get updateNotificationsDisabled => 'הודעות עדכונים מושבתות.';

  @override
  String get pleaseWaitBeforeChecking => 'אנא המתן לפני שתבדוק שוב.';

  @override
  String get latestUpdateAlreadyShown => 'העדכון האחרון כבר הוצג.';

  @override
  String get updateAvailable => 'עדכון זמין.';

  @override
  String updateAvailableVersion(String version) {
    return 'עדכון זמין: v$version';
  }

  @override
  String get updateNotifications => 'עדכן הודעות';

  @override
  String get showWhenUpdatesAvailable => 'הצג מתי עדכונים זמינים';

  @override
  String updateAvailableTitle(String version) {
    return 'גרסה v$version זמינה';
  }

  @override
  String get readReleaseNotes => 'קרא את הערות הפרסום';

  @override
  String get downloadingUpdate => 'מוריד עדכון...';

  @override
  String get updateDownloadFailed => 'הורדת העדכון נכשלה. אנא נסה שוב.';

  @override
  String get openReleasesPage => 'פתח את דף הפרסומים';

  @override
  String get navigation => 'ניווט';

  @override
  String get watchedIndicatorsBackdrops => 'סימני צפייה ותמונות רקע';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'צבע מיקוד, סימני צפייה ותמונות רקע';

  @override
  String get navbarStyleToolbarAppearance =>
      'סגנון Navbar, לחצני סרגל הכלים, מראה';

  @override
  String get featuredContentAppearance => 'תוכן מומלץ, מראה';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'מגבלת מטמון תמונות';

  @override
  String get clearImageCache => 'נקה מטמון תמונות';

  @override
  String get imageCacheCleared => 'מטמון התמונות נוקה';

  @override
  String get clear => 'נקה';

  @override
  String get browse => 'עיון';

  @override
  String get noResults => 'אין תוצאות';

  @override
  String get seerrAvailableStatus => 'זמין';

  @override
  String get seerrRequestedStatus => 'התבקש';

  @override
  String get seerrDownloading => 'מוריד';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'מוריד · $done / $total';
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
    return 'מוריד · $percent%';
  }

  @override
  String get seerrImportingStatus => 'מייבא';

  @override
  String get seerrWaitingForImport => 'הורד, ממתין לייבוא';

  @override
  String get seerrDownloadStalled => 'תקוע';

  @override
  String get seerrDownloadFailed => 'ההורדה נכשלה';

  @override
  String get seerrImportBlocked => 'הייבוא חסום';

  @override
  String get seerrNotFoundYet => 'טרם נמצא';

  @override
  String get seerrSearchingIndexers => 'מחפש באינדקסרים';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'טרם נמצא · נסרק $when';
  }

  @override
  String get seerrNotAvailableYet => 'עדיין לא זמין';

  @override
  String seerrAvailableOn(String date) {
    return 'זמין ב-$date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'הפרק הבא ב-$date';
  }

  @override
  String get seerrGetDifferentRelease => 'חפש גרסה אחרת';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service יסיר את $release מתוכנת ההורדות, יחסום אותו כדי שלא יורד שוב, ויחפש גרסה אחרת.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'הוסר. $service מחפש גרסה אחרת.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'לא ניתן להסיר את ההורדה';

  @override
  String itemsCount(int count) {
    return '$count פריטים';
  }

  @override
  String get seerrSettings => 'הגדרות Seerr';

  @override
  String get requestMore => 'בקש עוד';

  @override
  String get requestMore4k => 'בקש עוד ב-4K';

  @override
  String get request => 'בקש';

  @override
  String get request4k => 'בקש 4K';

  @override
  String get requested4k => 'התבקש ב-4K';

  @override
  String get cancelRequest => 'בטל את הבקשה';

  @override
  String get cancelRequest4k => 'בטל בקשת 4K';

  @override
  String get playInMoonfin => 'שחקו ב- Moonfin';

  @override
  String get requestedByLabel => 'התבקש על ידי';

  @override
  String requestedByName(String name) {
    return 'התבקש על ידי $name';
  }

  @override
  String get manageRequests => 'נהל בקשות';

  @override
  String get watchlist => 'רשימת צפייה';

  @override
  String get onWatchlist => 'ברשימת הצפייה';

  @override
  String get approve => 'אשר';

  @override
  String get declineAction => 'דחה';

  @override
  String get similar => 'דומה';

  @override
  String get recommendations => 'המלצות';

  @override
  String cancelRequestForTitle(String title) {
    return 'לבטל את הבקשה עבור \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'לבטל $count בקשות עבור \"$title\"?';
  }

  @override
  String get keep => 'השאר';

  @override
  String get removeRequest => 'הסר בקשה';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'הבקשה שנכשלה עבור \"$title\" תימחק. תוכל לבקש זאת שוב מאוחר יותר.';
  }

  @override
  String get removeFailedRequestRefused =>
      'הבקשה לא הוסרה. נעשה ניסיון נוסף או שחלק ממנה כבר הגיע.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'הבקשה שנכשלה עבור \"$title\" מאת $name תימחק. ניתן יהיה לבקש זאת שוב מאוחר יותר.';
  }

  @override
  String get removeFailedRequestError => 'לא ניתן היה להסיר את הבקשה. נסה שוב.';

  @override
  String get itemNotFoundInLibrary => 'הפריט לא נמצא בספריית Moonfin שלך';

  @override
  String get errorSearchingLibrary => 'שגיאה בחיפוש הספרייה';

  @override
  String budgetAmount(String amount) {
    return 'תקציב: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'הכנסות: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'בקש $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'בקש $type ב-4K';
  }

  @override
  String get submitRequest => 'שלח בקשה';

  @override
  String get allSeasons => 'כל העונות';

  @override
  String get seerrSeriesContinuing => 'הסדרה ממשיכה · ניתן לבקש עונות עתידיות';

  @override
  String get seerrSeriesMatchDescription =>
      'לא הצלחנו להתאים סדרה זו אוטומטית. בחר את הסדרה הנכונה למטה.';

  @override
  String get seerrSeriesNoMatch =>
      'לא הצלחנו למצוא התאמה לסדרה זו, ולכן לא ניתן לבקש אותה.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr לא מצא התאמה לסדרה זו, או שלא ניתן להגיע אליו. נסה שוב, או בדוק את הסדרה ב-Seerr.';

  @override
  String get advancedOptions => 'אפשרויות מתקדמות';

  @override
  String get noServiceServersConfigured => 'לא הוגדרו שרתי שירות';

  @override
  String get server => 'שרת';

  @override
  String get qualityProfile => 'פרופיל איכות';

  @override
  String get rootFolder => 'תיקיית שורש';

  @override
  String get showMore => 'הצג עוד';

  @override
  String get appearances => 'הופעות';

  @override
  String get crewSection => 'צוות';

  @override
  String get noRequests => 'אין בקשות';

  @override
  String get pendingStatus => 'ממתין לאישור';

  @override
  String get declinedStatus => 'נדחה';

  @override
  String get partiallyAvailable => 'זמין חלקית';

  @override
  String get downloadingStatus => 'מוריד';

  @override
  String get approvedStatus => 'מאושר';

  @override
  String get notRequestedStatus => 'לא מתבקש';

  @override
  String get blocklistedStatus => 'ברשימת החסימה';

  @override
  String get deletedStatus => 'נמחק';

  @override
  String get failedStatus => 'נכשל';

  @override
  String get processingStatus => 'בעיבוד';

  @override
  String modifiedByName(String name) {
    return 'שונה על ידי $name';
  }

  @override
  String get completedStatus => 'הושלם';

  @override
  String get requestErrorDuplicate => 'כותר זה כבר התבקש';

  @override
  String get requestErrorQuota => 'הגעת למגבלת הבקשות';

  @override
  String get requestErrorBlocklisted => 'כותר זה נמצא ברשימת החסומים';

  @override
  String get requestErrorNoSeasons => 'לא נותרו עונות לבקש';

  @override
  String get requestErrorPermission => 'אין לך הרשאה לבצע בקשה זו';

  @override
  String get seerrRequestsTitle => 'בקשות';

  @override
  String get seerrIssuesTitle => 'תקלות';

  @override
  String get sortNewest => 'החדשים ביותר';

  @override
  String get sortLastModified => 'שונו לאחרונה';

  @override
  String get noIssues => 'אין תקלות';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'נותרו $remaining מתוך $limit בקשות סרטים';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'נותרו $remaining מתוך $limit בקשות עונות';
  }

  @override
  String partOfCollectionName(String name) {
    return 'חלק מ-$name';
  }

  @override
  String get viewCollection => 'הצג אוסף';

  @override
  String get requestCollection => 'בקש אוסף';

  @override
  String requestMoviesCount(int count) {
    return 'בקש $count סרטים';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'מבקש $current מתוך $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'התבקשו $count סרטים';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'התבקשו $ok מתוך $total סרטים';
  }

  @override
  String get reportIssue => 'דווח על תקלה';

  @override
  String get issueTypeVideo => 'וידאו';

  @override
  String get issueTypeAudio => 'אודיו';

  @override
  String get issueTypeMetadata => 'פרטים או תמונות';

  @override
  String get issueTypeVersion => 'גרסה או מהדורה שגויה';

  @override
  String get issueDetailsOptional => 'פרטים (אופציונלי)';

  @override
  String get issueDetailsRequiredHint =>
      'תאר את התקלה כדי לדווח עליה תחת \'אחר\'.';

  @override
  String issueDetailsTooLong(int max) {
    return 'השתמש ב-$max תווים או פחות.';
  }

  @override
  String get issueReportPrivate =>
      'רק אתה והמנהלים יכולים לראות את הדיווח שלך.';

  @override
  String get issueReportSharedWithTracker =>
      'רק אתה והמנהלים יכולים לראות את הדיווח שלך ב-Silo. הוא נשלח גם, עם שמך, למערכת ניהול התקלות של המנהלים.';

  @override
  String get issueReported => 'התקלה דווחה';

  @override
  String get issueStatusDismissed => 'נדחה';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דיווחים',
      one: 'דיווח אחד',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'דווח על ידי $name ועוד $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'תגובות נשלחות גם למערכת ניהול התקלות שבה משתמשים מנהלי השרת.';

  @override
  String get withdrawIssueAction => 'בטל דיווח';

  @override
  String get withdrawIssueConfirm =>
      'לבטל תקלה זו? הדיווח והתגובות שלך יימחקו.';

  @override
  String get deleteSiloIssueConfirm =>
      'למחוק תקלה זו? הדיווחים וציר הזמן שלה יימחקו. כל עותק במעקב התקלות יישאר.';

  @override
  String get issueReportDisabled => 'דיווח תקלות כבוי בשרת זה.';

  @override
  String get issueReportUnavailable => 'כותר זה אינו זמין עבורך עוד.';

  @override
  String get issueReportQuota =>
      'יש לך יותר מדי תקלות פתוחות. תוכל לדווח על נוספות לאחר שחלקן ייפתרו.';

  @override
  String get issueReportLater =>
      'לא ניתן לדווח על תקלות נוספות כרגע. נסה שוב מאוחר יותר.';

  @override
  String get issueReportFailed => 'לא ניתן לדווח על תקלה זו. נסה שוב.';

  @override
  String get issueActionFailed => 'לא ניתן לעדכן תקלה זו. נסה שוב.';

  @override
  String get whatsWrong => 'מה הבעיה?';

  @override
  String get allEpisodes => 'כל הפרקים';

  @override
  String get episode => 'פרק';

  @override
  String get openStatus => 'פתוח';

  @override
  String get resolvedStatus => 'נפתרה';

  @override
  String get resolveAction => 'פתור';

  @override
  String get reopenAction => 'פתח מחדש';

  @override
  String reportedByName(String name) {
    return 'דווח על ידי $name';
  }

  @override
  String commentsCount(int count) {
    return '$count תגובות';
  }

  @override
  String get addComment => 'הוסף תגובה';

  @override
  String get deleteIssueConfirm => 'למחוק את התקלה הזו?';

  @override
  String get submitReport => 'שלח דיווח';

  @override
  String get tmdbScore => 'ציון TMDB';

  @override
  String get releaseDateLabel => 'תאריך יציאה';

  @override
  String get firstAirDateLabel => 'תאריך שידור ראשון';

  @override
  String get revenueLabel => 'הכנסות';

  @override
  String get runtimeLabel => 'זמן צפייה';

  @override
  String get budgetLabel => 'תקציב';

  @override
  String get originalLanguageLabel => 'שפת מקור';

  @override
  String get seasonsLabel => 'עונות';

  @override
  String get episodesLabel => 'פרקים';

  @override
  String get access => 'גישה';

  @override
  String get add => 'הוסף';

  @override
  String get address => 'כתובת';

  @override
  String get analytics => 'אנליטיקס';

  @override
  String get catalog => 'קטלוג';

  @override
  String get content => 'תוכן';

  @override
  String get copy => 'העתק';

  @override
  String get create => 'יצירה';

  @override
  String get disable => 'השבת';

  @override
  String get done => 'סיום';

  @override
  String get edit => 'עריכה';

  @override
  String get encoding => 'קידוד';

  @override
  String get error => 'שגיאה';

  @override
  String get forward => 'קדימה';

  @override
  String get general => 'כללי';

  @override
  String get go => 'עבור';

  @override
  String get install => 'התקן';

  @override
  String get installed => 'מותקן';

  @override
  String get interval => 'מרווח';

  @override
  String get name => 'שם';

  @override
  String get networking => 'רשת';

  @override
  String get next => 'הבא';

  @override
  String get path => 'נתיב';

  @override
  String get paused => 'מושהה';

  @override
  String get permissions => 'הרשאות';

  @override
  String get processing => 'עיבוד';

  @override
  String get profile => 'פרופיל';

  @override
  String get provider => 'ספק';

  @override
  String get refresh => 'רענן';

  @override
  String get remote => 'שלט רחוק';

  @override
  String get rename => 'שנה שם';

  @override
  String get revoke => 'בטל הרשאה';

  @override
  String get role => 'תפקיד';

  @override
  String get root => 'שורש';

  @override
  String get run => 'הפעל';

  @override
  String get search => 'חיפוש';

  @override
  String get select => 'בחר';

  @override
  String get send => 'שלח';

  @override
  String get sessions => 'הפעלות';

  @override
  String get set => 'הגדר';

  @override
  String get status => 'סטטוס';

  @override
  String get stop => 'עצור';

  @override
  String get streaming => 'הזרמה';

  @override
  String get time => 'זמן';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'הסר את ההתקנה';

  @override
  String get up => 'למעלה';

  @override
  String get update => 'עדכן';

  @override
  String get upload => 'העלה';

  @override
  String get unmute => 'בטל השתקה';

  @override
  String get mute => 'השתק';

  @override
  String get branding => 'מיתוג';

  @override
  String get adminDrawerDashboard => 'לוח בקרה';

  @override
  String get adminDrawerAnalytics => 'אנליטיקס';

  @override
  String get adminDrawerSettings => 'הגדרות';

  @override
  String get adminDrawerBranding => 'מיתוג';

  @override
  String get adminDrawerUsers => 'משתמשים';

  @override
  String get adminDrawerLibraries => 'ספריות';

  @override
  String get adminDrawerDisplay => 'תצוגה';

  @override
  String get adminDrawerMetadata => 'מטא-נתונים';

  @override
  String get adminDrawerNfo => 'הגדרות NFO';

  @override
  String get adminDrawerTranscoding => 'המרת קידוד';

  @override
  String get adminDrawerResume => 'המשך';

  @override
  String get adminDrawerStreaming => 'הזרמה';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'מכשירים';

  @override
  String get adminDrawerActivity => 'פעילות';

  @override
  String get adminDrawerNetworking => 'רשת';

  @override
  String get adminDrawerApiKeys => 'מפתחות API';

  @override
  String get adminDrawerBackups => 'גיבויים';

  @override
  String get adminDrawerLogs => 'יומנים';

  @override
  String get adminDrawerScheduledTasks => 'משימות מתוזמנות';

  @override
  String get adminDrawerPlugins => 'תוספים';

  @override
  String get adminDrawerRepositories => 'מאגרים';

  @override
  String get adminDrawerLiveTv => 'טלוויזיה בשידור חי';

  @override
  String get adminExitTooltip => 'צא ממנהל המערכת';

  @override
  String get adminPremiereNoteLiveTv =>
      'שידור חי דורש Emby Premiere. בלעדיו השרת לא מייבא ערוצים ולא מקליט דבר.';

  @override
  String get adminPremiereNoteBackups =>
      'גיבוי ושחזור דורש Emby Premiere לאחר סיום תקופת הניסיון.';

  @override
  String get adminGeneralRunAtStartup => 'הפעל את השרת באתחול';

  @override
  String get adminGeneralLaunchWebApp =>
      'פתח את אפליקציית האינטרנט בדפדפן כשהשרת עולה';

  @override
  String get adminGeneralBannerText => 'טקסט באנר במסך הבית';

  @override
  String get adminGeneralBannerTextHelp => 'מוצג לכל משתמש במסך הבית שלו';

  @override
  String get adminGeneralSectionMaintenance => 'מצב תחזוקה';

  @override
  String get adminGeneralMaintenanceMode => 'העבר את השרת למצב תחזוקה';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'משתמשים רואים רק את הודעת התחזוקה.';

  @override
  String get adminGeneralMaintenanceMessage => 'הודעת תחזוקה';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'השאר ריק להודעה כללית בשפת כל משתמש.';

  @override
  String get adminGeneralSectionUpdates => 'עדכונים אוטומטיים';

  @override
  String get adminGeneralAutoUpdate => 'עדכן את השרת אוטומטית';

  @override
  String get adminGeneralAutoRestart => 'הפעל מחדש אוטומטית להחלת עדכונים';

  @override
  String get adminGeneralAutoRestartHelp =>
      'השרת מופעל מחדש רק כשאין משתמשים פעילים.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'לאחר אירוע מערכת ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'דורש Emby Premiere לאחר 14 ימי ניסיון חינם';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby מגבה באמצעות התוסף Backup & Restore שלו.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'התוסף Backup & Restore אינו מותקן. התקן אותו מקטלוג התוספים כדי לגבות שרת זה.';

  @override
  String get adminEmbyBackupNow => 'גבה עכשיו';

  @override
  String get adminEmbyFullBackup => 'גיבוי מלא';

  @override
  String get adminEmbyLightBackups => 'גיבויי מסד נתונים';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'לשחזר את $name? הפעולה מחליפה את הספריות, ההגדרות, המשתמשים והסיסמאות של שרת זה, והשרת יכבה בסיום. ייתכן שתצטרך להפעיל אותו מחדש בעצמך.';
  }

  @override
  String get adminEmbyRestoreServerId => 'שחזר את מזהה השרת';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'כבה אפשרות זו בעת שחזור אותו גיבוי על יותר משרת אחד.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'השחזור הושלם והשרת נכבה. הפעל אותו שוב אם אינו מופעל מחדש מעצמו.';

  @override
  String get adminHiddenRemotely => 'הסתר ממסכי התחברות בחיבור מרחוק';

  @override
  String get adminHiddenFromUnusedDevices =>
      'הסתר ממסכי התחברות במכשירים שלא התחברו מהם מעולם';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'מגביל כמה סרטונים משתמש זה יכול לנגן בו-זמנית.';

  @override
  String get adminUnlimited => 'ללא הגבלה';

  @override
  String get adminAutoRemoteQuality => 'איכות מרחוק אוטומטית (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'משמש בחיבור מרחוק כשהנגן מוגדר לאיכות אוטומטית. השאר ריק לזיהוי אוטומטי.';

  @override
  String get adminAllowCameraUpload => 'אפשר העלאה מהמצלמה';

  @override
  String get adminAllowSubtitleDownloading => 'אפשר הורדת כתוביות';

  @override
  String get adminAllowMediaConversion => 'אפשר המרת מדיה';

  @override
  String get adminAllowSyncTranscoding => 'אפשר הורדות שדורשות קידוד מחדש';

  @override
  String get adminAllowSharingPersonalItems =>
      'אפשר שיתוף פלייליסטים עם משתמשים אחרים';

  @override
  String get adminAllowPreferenceAccess =>
      'אפשר שינוי סיסמה ותמונת פרופיל אישיות';

  @override
  String get adminTagMode => 'מצב תגיות';

  @override
  String get adminEmbyConnect => 'Emby התחבר';

  @override
  String get adminEmbyConnectUser => 'שם משתמש או אימייל ב-Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'מאפשר למשתמש זה להתחבר מכל אפליקציית Emby בלי לדעת את כתובת השרת.';

  @override
  String get adminEmbyConnectLink => 'קשר';

  @override
  String get adminEmbyConnectUnlink => 'בטל קישור';

  @override
  String get adminEmbyConnectLinked => 'מקושר אל Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'ההזמנה נשלחה. הקישור יושלם לאחר שיאשר אותה.';

  @override
  String get adminEmbyConnectUnlinked => 'הקישור ל-Emby Connect הוסר';

  @override
  String get adminEmbyConnectNotFound =>
      'אין חשבון Emby Connect עם שם משתמש או אימייל זה.';

  @override
  String get adminLibImportPlaylists => 'ייבא קובצי פלייליסט';

  @override
  String get adminLibExcludeFromSearch => 'הוצא מהחיפוש הגלובלי';

  @override
  String get adminLibForcedSubtitlesOnly => 'הורד כתוביות מאולצות בלבד';

  @override
  String get adminLibImportCollections => 'ייבא אוספים ממורידי מטא-דאטה';

  @override
  String get adminLibThumbnailInterval => 'מרווח תמונות תצוגה מקדימה';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'כל $count שניות';
  }

  @override
  String get adminLibThumbnailAtChapters => 'בסמני פרקים';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'שמור תמונות תצוגה מקדימה בתיקיות המדיה';

  @override
  String get adminLibrarySectionMarkers => 'סמני פתיח';

  @override
  String get adminLibIntroDetection => 'זהה פתיחים';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'זהה פתיחים במהלך סריקת הספרייה';

  @override
  String get adminProviderEmbyGuide => 'Emby Guide Data';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'בחר חבילת ערוצים. אם לא מופיעות אפשרויות, בדוק את המיקוד. חבילות ערוצים דורשות Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'הער את השרת להקלטות';

  @override
  String get adminDrawerLiveTvChannels => 'ערוצי שידור חי';

  @override
  String get adminPageDescLiveTvChannels =>
      'הפעל וכבה ערוצים וקבע את הסדר שלהם';

  @override
  String get adminLiveTvChannelsEmpty =>
      'אין ערוצים עדיין. הם יופיעו כאן לאחר שיוגדר טיונר והשרת ייבא את הערוצים שלו.';

  @override
  String get adminTranscodingHwaAdvanced => 'מתקדם';

  @override
  String get adminTranscodingHwaHelp =>
      'מתקדם מאפשר לך לבחור ולסדר את מקודדי החומרה.';

  @override
  String get adminTranscodingHwDecoders => 'מפענחי חומרה מועדפים';

  @override
  String get adminTranscodingHwEncoders => 'מקודדי חומרה מועדפים';

  @override
  String get adminTranscodingTempPathHelp =>
      'היכן המקודד שומר את קובצי העבודה שלו. השאר ריק לשימוש בתיקיית הנתונים של השרת.';

  @override
  String get adminTranscodingThrottleHelp =>
      'מאט את הקידוד מחדש לאחר שנטען מספיק במאגר, כדי להפחית שימוש במעבד.';

  @override
  String get adminTranscodingDownmixHelp =>
      'מגביר את עוצמת הקול בעת מיקס-דאון של שמע. 1 שומר על עוצמת הקול המקורית.';

  @override
  String get adminTranscodingFontExtraction => 'אפשר חילוץ גופנים בזמן אמת';

  @override
  String get adminTranscodingMaxResolution => 'רזולוציית קידוד מחדש מרבית';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'מגבלה על כל קידוד מחדש, ללא קשר לאיכות שהאפליקציה מבקשת.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'מיפוי גוונים בקידוד מחדש בתוכנה';

  @override
  String get adminTranscodingToneMapHardware =>
      'מיפוי גוונים בקידוד מחדש בחומרה';

  @override
  String get adminTranscodingToneMapHelp =>
      'מונע מווידאו HDR להיראות עמום ודהוי בעת קידוד מחדש.';

  @override
  String get adminNetworkingLocalAddress => 'כתובת IP מקומית';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'הכתובת המקומית שהשרת מוסר לאפליקציות. השאר ריק לזיהוי אוטומטי.';

  @override
  String get adminNetworkingBehindProxy => 'HTTPS מטופל על ידי שרת פרוקסי הפוך';

  @override
  String get adminNetworkingExternalDomain => 'דומיין חיצוני';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'דומיין או שם DNS דינמי לחיבורים מרחוק, ללא הפרוטוקול או הפורט. נדרש עבור תעודה מותאמת אישית.';

  @override
  String get adminNetworkingUpnp => 'הפעל מיפוי פורטים אוטומטי';

  @override
  String get adminNetworkingUpnpHelp =>
      'מנסה למפות את הפורט הציבורי לפורט המקומי באמצעות UPnP. חלק מהנתבים אינם תומכים בכך.';

  @override
  String get adminNetworkingProxyHeaders =>
      'קרא כותרות פרוקסי עבור כתובות לקוח';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'משתמש בכותרות כמו X-Forwarded-For לזיהוי כתובת כל לקוח. הפעל זאת רק מאחורי פרוקסי הפוך.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'רק כשהן מכילות כתובות מרוחקות';

  @override
  String get adminNetworkingIpv4Only => 'השתמש ב-IPv4 עבור בקשות יוצאות';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'למקרים שבהם לא ניתן להגיע לספקי מטא-דאטה ושירותים אחרים דרך IPv6.';

  @override
  String get adminOnePerLine => 'אחד בכל שורה';

  @override
  String get adminStreamingStreamLimit => 'מקסימום הזרמות וידאו בו-זמניות';

  @override
  String get adminStreamingStreamLimitHelp =>
      'כמה סרטונים יכולים להתנגן בו-זמנית בכל השרת. 0 פירושו ללא הגבלה.';

  @override
  String get adminSyncJobsConversions => 'משימות המרה';

  @override
  String get adminSyncJobsDownloads => 'משימות הורדה';

  @override
  String get adminSyncJobsEmpty => 'אין משימות';

  @override
  String get adminSyncJobCancel => 'בטל משימה';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'לבטל את $name ולהסיר מהרשימה?';
  }

  @override
  String get adminSyncJobConverting => 'ממיר';

  @override
  String get adminSyncJobReady => 'מוכן להעברה';

  @override
  String get adminSyncJobTransferring => 'מעביר';

  @override
  String get adminSyncJobCompletedWithError => 'הושלם עם שגיאות';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פריטים',
      one: 'פריט אחד',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'מסד נתונים';

  @override
  String get adminPageDescDatabase => 'גודל מטמון ותחזוקה';

  @override
  String get adminDatabaseWarning =>
      'אלו אפשרויות מתקדמות. השאר אותן בברירת המחדל אלא אם יש לך סיבה לשנות אותן.';

  @override
  String get adminDatabaseCacheSize => 'גודל מטמון מסד הנתונים (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'כמה מכל קובץ מסד נתונים השרת שומר בזיכרון. ערך גבוה יותר יכול להאיץ את השרת. נכנס לתוקף לאחר הפעלה מחדש.';

  @override
  String get adminDatabaseOptimize =>
      'בצע אופטימיזציה למסד הנתונים בעת כיבוי השרת';

  @override
  String get adminDatabaseOptimizeHelp =>
      'בדרך כלל אפשרות זו אינה עושה דבר, אך מדי פעם היא מריצה ניתוח שמסייע לשאילתות השרת. הכיבוי עשוי להימשך זמן רב יותר.';

  @override
  String get adminDatabaseAnalysisLimit => 'מגבלת שורות לניתוח';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'כמה שורות בערך מכל אינדקס שלב האופטימיזציה קורא. יותר שורות עובדות טוב יותר אך עלולות להאט את הכיבוי.';

  @override
  String get adminDatabaseVacuum => 'דחוס את מסד הנתונים בהפעלה הבאה';

  @override
  String get adminDatabaseVacuumHelp =>
      'בונה מחדש את קובץ מסד הנתונים כך שיתפוס מינימום מקום, מה שיכול לשפר ביצועים. לא ניתן להשתמש בשרת בזמן הריצה ולא מוצגת התקדמות, לכן אל תסגור אותו בכוח. האפשרות נכבית אוטומטית לאחר אותה הפעלה.';

  @override
  String get adminDrawerCinemaIntros => 'פתיחי קולנוע';

  @override
  String get adminPageDescCinemaIntros => 'טריילרים ופתיחים לפני הניגון';

  @override
  String get adminCinemaIntrosPlayBefore => 'נגן פתיחים לפני';

  @override
  String get adminCinemaIntrosUpcoming => 'כלול טריילרים מסרטים חדשים ועתידיים';

  @override
  String get adminCinemaIntrosOlder => 'כלול טריילרים מסרטים ישנים יותר';

  @override
  String get adminCinemaIntrosLibrary => 'כלול טריילרים מסרטים בספריות שלי';

  @override
  String get adminCinemaIntrosLibraryHelp => 'דורש הגדרת טריילרים מקומיים.';

  @override
  String get adminCinemaIntrosCount => 'מספר טריילרים לניגון';

  @override
  String get adminCinemaIntrosParental => 'בקרת הורים חכמה';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'בוחר רק טריילרים בעלי דירוג זהה או נמוך יותר מהתוכן הנצפה.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'נגן פתיחים רק לפני תוכן שטרם נצפה';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'נגן רק טריילרים דומים לתוכן הנצפה';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'מבוסס על ז\'אנרים, תגיות, אולפנים משותפים וכדומה.';

  @override
  String get adminCinemaIntrosCustom => 'פתיחים מותאמים אישית';

  @override
  String get adminCinemaIntrosCustomPath => 'תיקיית פתיחים מותאמים אישית';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'תיקיית סרטוני וידאו. אחד נבחר באקראי ומתנגן לאחר הטריילרים.';

  @override
  String get adminCinemaIntrosCodecPath => 'תיקיית פתיחי מקודדים';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'תיקיית סרטוני וידאו. סרטון ששם הקובץ שלו תואם למקודד הווידאו, מקודד השמע, פרופיל השמע או תגית מתנגן לפני הסרט הראשי.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'הזרמה למכשירים ושרת DLNA';

  @override
  String get adminDlnaPlayTo => 'הפעל DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby יכול לאתר מכשירים ברשת שלך ולשלוט בהם מרחוק.';

  @override
  String get adminDlnaServer => 'הפעל את שרת ה-DLNA';

  @override
  String get adminDlnaServerHelp => 'מאפשר לשרת להזרים מדיה למכשירי DLNA.';

  @override
  String get adminDlnaDefaultUser => 'משתמש ברירת מחדל';

  @override
  String get adminDlnaDefaultUserHelp =>
      'אילו ספריות רואים מכשירים מחוברים. פרופיל מכשיר יכול לדרוס הגדרה זו.';

  @override
  String get adminDlnaDebugLog => 'הפעל רישום ניפוי שגיאות DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'יוצר קובצי יומן גדולים. הפעל זאת רק בעת פתרון תקלות.';

  @override
  String get adminDrawerCameraUpload => 'העלאת מצלמה';

  @override
  String get adminPageDescCameraUpload => 'היכן נשמרות תמונות מטלפונים';

  @override
  String get adminCameraUploadPath => 'תיקיית העלאת מצלמה';

  @override
  String get adminCameraUploadPathHelp =>
      'השאר ריק כדי להשתמש בתיקיית ברירת המחדל. יש להוסיף גם תיקייה מותאמת אישית כספרייה.';

  @override
  String get adminCameraUploadSubfolders => 'צור תת-תיקייה עבור כל מכשיר';

  @override
  String get adminDrawerConversions => 'המרות';

  @override
  String get adminPageDescConversions => 'מדיה מומרת והורדות';

  @override
  String get adminConversionsTempPath => 'תיקיית קבצים זמניים';

  @override
  String get adminConversionsTempPathHelp =>
      'היכן נשמרת המדיה בזמן שהיא עוברת המרה.';

  @override
  String get adminConversionsFullSpeed => 'המר במהירות מלאה';

  @override
  String get adminConversionsFullSpeedHelp =>
      'המרות פועלות לאט כברירת מחדל כדי לשמור על עומס נמוך.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'מצב רישיון ומפתח';

  @override
  String get adminPremiereActive => 'Premiere פעיל בשרת זה.';

  @override
  String get adminPremiereInactive => 'לשרת זה אין מפתח Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'הוגדר מפתח אך הוא אינו פעיל. ייתכן שהוקלד שגוי או שפג תוקפו.';

  @override
  String get adminPremiereCurrentKey => 'מפתח נוכחי';

  @override
  String get adminPremiereNewKey => 'מפתח חדש';

  @override
  String get adminPremiereNewKeyHint =>
      'הדבק את המפתח מהאימייל של Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'שמור מפתח';

  @override
  String get adminPremiereRemoveKey => 'הסר מפתח';

  @override
  String get adminPremiereKeyRejected => 'Emby שמר את המפתח אך לא קיבל אותו.';

  @override
  String get adminPremiereLoadFailed => 'לא ניתן לטעון את מצב Premiere';

  @override
  String get embyPremiereRequiredTitle => 'נדרש Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'פעולה זו דורשת מינוי Emby Premiere פעיל בשרת.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'פעולה זו דורשת מינוי Emby Premiere פעיל. Emby שומר את ההגדרה אך לא ישתמש בה עד ש-Premiere יהיה פעיל.';

  @override
  String get embyPremiereLearnMore => 'מידע נוסף';

  @override
  String get embyPremiereSaveAnyway => 'שמור בכל זאת';

  @override
  String get embyPremiereEnterKey => 'הזן מפתח';

  @override
  String get adminPremiereNote =>
      'דורש Emby Premiere. השרת שומר הגדרה זו אך לא ישתמש בה עד ש-Premiere יהיה פעיל.';

  @override
  String adminExternalIdLabel(String name) {
    return 'מזהה $name';
  }

  @override
  String get adminExternalIdTypePerson => 'אדם';

  @override
  String get adminExternalIdTypeArtist => 'אמן';

  @override
  String get adminExternalIdTypeAlbumArtist => 'אמן האלבום';

  @override
  String get adminExternalIdTypeOtherArtist => 'אמן אחר';

  @override
  String get adminExternalIdTypeReleaseGroup => 'קבוצת שחרור';

  @override
  String get adminExternalIdTypeBook => 'ספר';

  @override
  String get adminPlaybackHwAccelWarning =>
      'האצת חומרה עלולה להיות לא יציבה במערכות מסוימות. שמור על מערכת ההפעלה ומנהלי התקני הווידאו מעודכנים, והחזר הגדרה זו ל\"ללא\" אם הווידאו מפסיק להתנגן.';

  @override
  String get adminLibMetadataChangeHelp =>
      'שינויים בהגדרות מטא-נתונים חלים על תוכן חדש. כדי לעדכן תוכן קיים, רענן אותו מדף הפרטים שלו או רענן את הספרייה.';

  @override
  String get adminLibFetcherSettings => 'הגדרות מאחזר נתונים';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'אפשרויות תמונה עבור $type';
  }

  @override
  String get adminLibFetchImages => 'אחזר תמונות';

  @override
  String get adminLibMaxBackdrops => 'מספר מרבי של תמונות רקע לפריט';

  @override
  String get adminLibMinBackdropWidth => 'רוחב מינימלי להורדת תמונת רקע';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'אריזה';

  @override
  String get adminImageTypeBoxRear => 'אריזה (גב)';

  @override
  String get adminImageTypeDisc => 'דיסק';

  @override
  String get adminImageTypeMenu => 'תפריט';

  @override
  String get adminActivityMediaDetails => 'פרטי מדיה';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'לדוגמה: 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'שפת מקור';

  @override
  String get adminMetadataFieldDateAdded => 'תאריך הוספה';

  @override
  String get adminMetadataFieldArtists => 'אמנים';

  @override
  String get adminMetadataFieldAlbumArtists => 'אמני אלבום';

  @override
  String get adminMetadataFieldAlbum => 'אלבום';

  @override
  String get adminMetadataFieldSeriesName => 'שם הסדרה';

  @override
  String get adminMetadataFieldEpisodeNumber => 'מספר פרק';

  @override
  String get adminMetadataFieldSeasonNumber => 'מספר עונה';

  @override
  String get adminMetadataFieldTrackNumber => 'מספר רצועה';

  @override
  String get adminMetadataFieldDiscNumber => 'מספר דיסק';

  @override
  String get adminMetadataFieldAirTime => 'שעת שידור';

  @override
  String get adminMetadataFieldRuntime => 'זמן צפייה בדקות';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'מקום לידה';

  @override
  String get adminMetadataFieldBirthDate => 'תאריך לידה';

  @override
  String get adminMetadataFieldBirthYear => 'שנת לידה';

  @override
  String get adminMetadataFieldDeathDate => 'תאריך פטירה';

  @override
  String get adminMetadataFieldAspectRatio => 'יחס תצוגה מקורי';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'משודר לפני עונה';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'משודר אחרי עונה';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'משודר לפני פרק';

  @override
  String get adminMetadataNamesHelp => 'הפרד מספר שמות באמצעות נקודה-פסיק.';

  @override
  String get adminMetadataSectionRatings => 'דירוגים';

  @override
  String get adminMetadataItemLocked =>
      'המטא-נתונים של פריט זה נעולים. בטל את הנעילה לפני הזיהוי.';

  @override
  String get adminMetadataNameOrIdRequired => 'הזן שם או מזהה חיצוני.';

  @override
  String get adminLibMetadataReaders => 'קוראי מטא-נתונים';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'ספקי פריטים דומים: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'ספקי מקטעי מדיה';

  @override
  String get adminLibEnableLibrary => 'הפעל את הספרייה';

  @override
  String get adminLibEnableLibraryHelp =>
      'השבתת הספרייה מסתירה אותה מכל תצוגות המשתמשים.';

  @override
  String get adminLibSaveLyricsWithMedia => 'שמור מילות שירים בתיקיות המדיה';

  @override
  String get adminLibUseCustomTagDelimiters => 'השתמש במפריד תגיות מותאם אישית';

  @override
  String get adminLibCustomTagDelimiters => 'מפריד תגיות מותאם אישית';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'תווים שיש להתייחס אליהם כמפרידים בין תגיות.';

  @override
  String get adminLibDelimiterWhitelist => 'רשימת היתרים למפרידים';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'פריטים שיש להחריג מפיצול תגיות, אחד בכל שורה.';

  @override
  String get adminLibDownloadLanguages => 'שפות הורדה';

  @override
  String get adminLibraryFolderRequired => 'הוסף לפחות תיקייה אחת לספרייה זו.';

  @override
  String get adminRenameLibraryWarning =>
      'שינוי שם הספרייה יאבד את כל המטא-נתונים שלה. המשך בזהירות.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'להסיר את הספרייה \"$name\"? הקבצים בדיסק לא יימחקו.';
  }

  @override
  String get adminDeleteLibraryLocations => 'מיקומי מדיה אלה יוסרו מהספרייה:';

  @override
  String get adminRefreshMode => 'מצב רענון';

  @override
  String get adminRefreshModeScan => 'סרוק אחר קבצים חדשים ומעודכנים';

  @override
  String get adminRefreshModeMissing => 'חפש מטא-נתונים חסרים';

  @override
  String get adminReplaceTrickplayImages => 'החלף תמונות Trickplay קיימות';

  @override
  String get adminRefreshDialogHelp =>
      'המטא-נתונים מתרעננים בהתאם להגדרות ולשירותי האינטרנט המופעלים בלוח הבקרה.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown מתוך $total';
  }

  @override
  String get adminLiveTvTabSources => 'טיונרים ומדריך שידורים';

  @override
  String get adminLiveTvTabRecordings => 'הקלטות';

  @override
  String get adminLiveTvAddTuner => 'הוסף מכשיר טיונר';

  @override
  String get adminLiveTvEditTuner => 'ערוך מכשיר טיונר';

  @override
  String get adminLiveTvTunerType => 'סוג טיונר';

  @override
  String get adminLiveTvDetectDevices => 'זהה את המכשירים שלי';

  @override
  String get adminLiveTvNoNewDevices => 'לא נמצאו מכשירים חדשים';

  @override
  String get adminLiveTvDrmNote => 'ערוצים עם DRM לא ייובאו.';

  @override
  String get adminLiveTvTunerSaved => 'הטיונר נשמר';

  @override
  String get adminLiveTvDeleteTuner => 'מחק מכשיר טיונר';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'האם אתה בטוח שברצונך למחוק מכשיר טיונר זה?';

  @override
  String get adminLiveTvDeleteProvider => 'מחק ספק מדריך שידורים';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'האם אתה בטוח שברצונך למחוק ספק מדריך שידורים זה?';

  @override
  String get adminLiveTvProviderSaved => 'ספק מדריך השידורים נשמר';

  @override
  String get adminLiveTvAddProvider => 'הוסף ספק';

  @override
  String get adminLiveTvRefreshGuide => 'רענן נתוני מדריך';

  @override
  String get adminLiveTvMapChannels => 'מפה ערוצים';

  @override
  String get adminLiveTvNoTunerChannels => 'לא נמצאו ערוצי טיונר';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'נתיב או כתובת URL לקובץ XMLTV. השרת קורא אותו ובודק עדכונים. באחריותך ליצור ולעדכן את הקובץ.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'צור חשבון בכתובת $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'התחבר';

  @override
  String get adminLiveTvSdLineup => 'מערך ערוצים';

  @override
  String get adminLiveTvSdSelectLineup =>
      'בחר מערך ערוצים. אם לא מופיע אף אחד, בדוק את שם המשתמש, הסיסמה והמיקוד.';

  @override
  String get adminLiveTvGuideDays => 'מספר ימי נתוני מדריך להורדה';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'יותר ימים מאפשרים לתזמן רחוק יותר ולראות יותר תוכניות, אך ההורדה נמשכת זמן רב יותר. אוטומטי בוחר ערך לפי מספר הערוצים.';

  @override
  String get adminLiveTvRecordingPath => 'נתיב הקלטה ברירת מחדל';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'היכן נשמרות הקלטות. אם ריק, נעשה שימוש בתיקיית נתוני התוכנית של השרת.';

  @override
  String get adminLiveTvStartWhenPossible => 'התחל כשאפשר';

  @override
  String get adminLiveTvStopWhenPossible => 'עצור כשאפשר';

  @override
  String get adminLiveTvMinutesBefore => 'דקות לפני';

  @override
  String get adminLiveTvMinutesAfter => 'דקות אחרי';

  @override
  String get adminLiveTvSectionGuide => 'נתוני מדריך';

  @override
  String get adminLiveTvSectionDefaultRecording => 'הגדרות הקלטה ברירת מחדל';

  @override
  String get adminLiveTvSectionMetadata => 'מטא-נתוני הקלטה';

  @override
  String adminUserLastActivity(String time) {
    return 'פעילות אחרונה $time';
  }

  @override
  String get adminCurrentPassword => 'סיסמה נוכחית';

  @override
  String get adminChannelAccess => 'גישה לערוצים';

  @override
  String get adminDeviceAccess => 'גישה למכשירים';

  @override
  String get adminDeleteFromAllLibraries => 'כל הספריות';

  @override
  String get adminUserDisabledBanner =>
      'משתמש זה מושבת. כבה את האפשרות \"מושבת\" תחת הרשאות כדי לאפשר לו להתחבר שוב.';

  @override
  String get adminNewPasswordEmpty => 'הסיסמה החדשה אינה יכולה להיות ריקה';

  @override
  String get adminScheduleStartBeforeEnd =>
      'שעת ההתחלה חייבת להיות לפני שעת הסיום';

  @override
  String get adminDashboardAlerts => 'התראות';

  @override
  String get adminSessionGoHome => 'עבור למסך הבית';

  @override
  String get adminPlayMethodRemux => 'אריזה מחדש (Remux)';

  @override
  String get adminPlayMethodDirectStream => 'הזרמה ישירה';

  @override
  String get adminPlayMethodDirectPlay => 'ניגון ישיר';

  @override
  String get adminLogLevelTrace => 'Trace';

  @override
  String get adminLogLevelDebug => 'Debug';

  @override
  String get adminLogLevelInformation => 'מידע';

  @override
  String get adminLogLevelWarning => 'אזהרה';

  @override
  String get adminLogLevelError => 'שגיאה';

  @override
  String get adminLogLevelCritical => 'קריטי';

  @override
  String get adminLogLevelNone => 'ללא';

  @override
  String get adminActivityAllUsers => 'כל המשתמשים';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'הורץ לאחרונה $time, ונמשך $duration.';
  }

  @override
  String get adminTaskResultFailed => 'נכשל';

  @override
  String get adminTaskResultCancelled => 'בוטל';

  @override
  String get adminTaskResultAborted => 'הופסק עקב כיבוי השרת';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds שנ\'';
  }

  @override
  String get adminDeleteTaskTrigger => 'מחק מפעיל משימה';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'האם אתה בטוח שברצונך למחוק מפעיל משימה זה?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'כל $minutes דקות';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'כל $hours שעות';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes דקות';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours שעות';
  }

  @override
  String get adminTimeLimitHours => 'מגבלת זמן (שעות)';

  @override
  String get adminTranscodingDecodingFor => 'הפעל פענוח חומרה עבור';

  @override
  String get adminTranscodingThreadCountHelp =>
      'מספר התהליכונים המרבי שקידוד מחדש יכול להשתמש בו. פחות תהליכונים מפחיתים את השימוש ב-CPU אך עלולים להיות איטיים מדי לניגון חלק.';

  @override
  String get adminTranscodingThreadMax => 'מרבי';

  @override
  String get adminTranscodingFfmpegPath => 'נתיב FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'קובץ ה-FFmpeg שהשרת מריץ. ההגדרה נקבעת בשרת, לא כאן.';

  @override
  String get adminTranscodingAudioSeek => 'אסטרטגיית דילוג שמע';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'כיצד השרת מטפל בשמע בעת דילוג בזרם HLS.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'חתוך שמע מועתק';

  @override
  String get adminTranscodingTranscodeAudio => 'קידוד מחדש של שמע';

  @override
  String get adminResumeMinAudiobookMinutes => 'מינימום להמשך ספר שמע (דקות)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'ספרי שמע שנעצרו לפני זמן זה נחשבים כלא מנוגנים.';

  @override
  String get adminResumeAudiobookRemaining => 'דקות שנותרו להמשך ספר שמע';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'ספרי שמע שנעצרו כשנותרו פחות מדקות אלה נחשבים כמנוגנים.';

  @override
  String get adminBrandingSplashSection => 'מסך פתיחה';

  @override
  String get adminBrandingSectionWebClient => 'לקוח אינטרנט';

  @override
  String get adminBrandingSplashSizeHint =>
      'תמונות מותאמות אישית צריכות להיות ביחס גובה-רוחב של 16x9 ובגודל מינימלי של 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress => 'הגדרות כתובת שרת';

  @override
  String get adminNetworkingSectionHttps => 'הגדרות HTTPS';

  @override
  String get adminNetworkingSectionRemoteAccess => 'הגדרות גישה מרחוק';

  @override
  String get adminNetworkingSectionIpProtocols => 'פרוטוקולי IP';

  @override
  String get adminNetworkingSectionDiscovery => 'גילוי רשת';

  @override
  String get adminNetworkingSectionFirewall => 'הגדרות חומת אש ופרוקסי';

  @override
  String get adminNetworkingLocalHttpPort => 'מספר פורט HTTP מקומי';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'מספר פורט ה-TCP עבור שרת ה-HTTP.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'האזנה בפורט ה-HTTPS. יש להגדיר גם אישור תקף כדי שהשינוי ייכנס לתוקף.';

  @override
  String get adminNetworkingLocalHttpsPort => 'מספר פורט HTTPS מקומי';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'מספר פורט ה-TCP עבור שרת ה-HTTPS.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'מוסיף תת-תיקייה לכתובת ה-URL של השרת, לדוגמה https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'שיוך לכתובת רשת מקומית';

  @override
  String get adminNetworkingBindAddressHelp =>
      'עוקף את כתובת ה-IP המקומית של שרת ה-HTTP. השאר ריק כדי לשייך לכל הכתובות. שינוי מחייב הפעלה מחדש.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'כתובות IP או ערכי IP/netmask של רשתות הנחשבות מקומיות עבור מגבלות רוחב פס וגישה מרחוק. השאר ריק כדי להתייחס לכל כתובות RFC1918 כמקומיות.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'כתובות IP או שמות מארח של שרתי הפרוקסי שלפני שרת זה. נדרש לקריאת כותרות X-Forwarded-For. שינוי מחייב הפעלה מחדש.';

  @override
  String get adminNetworkingCustomCertPath => 'נתיב אישור SSL מותאם אישית';

  @override
  String get adminNetworkingCertPathHelp =>
      'נתיב לקובץ PKCS #12 הכולל אישור ומפתח פרטי, עבור TLS בדומיין מותאם אישית.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'הזן את הסיסמה אם האישור שלך דורש סיסמה.';

  @override
  String get adminNetworkingAllowRemote => 'אפשר חיבורים מרחוק לשרת זה';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'כאשר אפשרות זו כבויה, כל החיבורים מרחוק נחסמים.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'כתובות IP או ערכי IP/netmask של רשתות מרוחקות. השאר ריק כדי לאפשר כל כתובת מרוחקת.';

  @override
  String get adminNetworkingRemoteIpFilterMode => 'מצב סינון כתובות IP מרוחקות';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'הפורט הציבורי הממופה לפורט ה-HTTP המקומי.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'הפורט הציבורי הממופה לפורט ה-HTTPS המקומי.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'הפעל גילוי אוטומטי';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'מאפשר לאפליקציות למצוא שרת זה בפורט UDP 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'השתמש באותה כתובת URI מפורסמת של השרת לגישה פנימית וחיצונית';

  @override
  String get adminNetworkingPublishedUri => 'כתובת URI מפורסמת של השרת';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'עוקף את כתובת ה-URI שהשרת מפרסם, בהתאם לממשק או לכתובת ה-IP של הלקוח.';

  @override
  String get adminNetworkingInternalUri => 'כתובת URI פנימית';

  @override
  String get adminNetworkingInternalUriHelp =>
      'כתובת URI מפורסמת של השרת לגישה פנימית.';

  @override
  String get adminNetworkingExternalUri => 'כתובת URI חיצונית';

  @override
  String get adminNetworkingExternalUriHelp =>
      'כתובת URI מפורסמת של השרת לגישה חיצונית.';

  @override
  String get adminNetworkingOtherPublishedUris => 'כתובות URI מפורסמות אחרות';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'כתובות URI עבור תת-רשת או ממשק אחד, בפורמט subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'צור ושחזר תמונות מצב של השרת שלך. הן יכולות לכלול את מסד הנתונים, מטא-דאטה, כתוביות ותמונות תצוגה מקדימה להרצה.';

  @override
  String get adminBackupDisclaimer =>
      'בהתאם לגודל הספרייה שלך, הגיבוי עשוי להימשך זמן מה.';

  @override
  String get adminBackupTasksWarningTitle => 'משימות מתוזמנות פועלות כעת';

  @override
  String get adminBackupTasksWarning =>
      'עצור משימות אלה או המתן לסיומן לפני יצירת גיבוי.';

  @override
  String get adminBackupArchiveNotFound => 'השרת לא מצא את ארכיון הגיבוי הזה.';

  @override
  String get adminRestoreInProgress => 'השחזור מתבצע';

  @override
  String get adminRestoreWaitingForServer => 'ממתין שהשרת יחזור לפעול.';

  @override
  String get adminRestoreSucceeded => 'השחזור הושלם';

  @override
  String get adminLogWatch => 'צפה';

  @override
  String get adminLogStopWatching => 'הפסק צפייה';

  @override
  String get adminPluginInstallConfirmTitle => 'אשר התקנת תוסף';

  @override
  String get adminPluginInstallDisclaimer =>
      'התקנת תוסף צד שלישי כרוכה בסיכונים. הוא עלול להכיל קוד לא יציב או זדוני, ויכול להשתנות בכל עת. התקן תוספים רק ממפתחים שאתה סומך עליהם, והכר את מה שהם עשויים לעשות, כגון פנייה לשירותים חיצוניים, האטת סריקות ספרייה או הוספת פעילות רקע.';

  @override
  String get adminGroupOverview => 'סקירה כללית';

  @override
  String get adminGroupLibrary => 'ספרייה';

  @override
  String get adminGroupPlayback => 'השמעה';

  @override
  String get adminGroupPeople => 'אנשים';

  @override
  String get adminGroupSystem => 'מערכת';

  @override
  String get adminAreasLabel => 'אזורי ניהול';

  @override
  String get adminPagesLabel => 'עמודים';

  @override
  String get adminPageDescDashboard => 'תקינות השרת, הפעלות ופעילות אחרונה';

  @override
  String get adminPageDescAnalytics => 'גדלי ספריות, מקודדים ופורמטים';

  @override
  String get adminPageDescActivity => 'כל מה שקרה בשרת';

  @override
  String get adminPageDescTasks => 'סריקות, ניקויים וטריגרים';

  @override
  String get adminPageDescLibraries => 'תיקיות, סורקים ושולפי מטא-דאטה';

  @override
  String get adminPageDescDisplay => 'כיצד ספריות מוצגות למשתמשים';

  @override
  String get adminPageDescMetadata => 'שפת ברירת מחדל, מדינה ותמונות';

  @override
  String get adminPageDescNfo => 'קריאה ושמירה של קובצי Kodi NFO';

  @override
  String get adminPageDescLiveTv => 'מקלטים, מדריך שידורים והקלטות';

  @override
  String get adminPageDescTranscoding => 'האצת חומרה, מקודדים ומיפוי גוונים';

  @override
  String get adminPageDescResume => 'מתי פריטים נחשבים ככאלה שהוחלו או שנצפו';

  @override
  String get adminPageDescStreaming => 'מגבלת קצב סיביות מרחוק';

  @override
  String get adminPageDescTrickplay => 'תמונות ממוזערות לתצוגה מקדימה בהרצה';

  @override
  String get adminPageDescUsers => 'חשבונות, גישה ובקרת הורים';

  @override
  String get adminPageDescDevices => 'מכשירים מחוברים ושמותיהם';

  @override
  String get adminPageDescApiKeys => 'מפתחות לאפליקציות וסקריפטים';

  @override
  String get adminPageDescSettings => 'שם שרת, שפה, נתיבים וביצועים';

  @override
  String get adminPageDescBranding =>
      'הודעת התחברות, CSS מותאם אישית ומסך פתיחה';

  @override
  String get adminPageDescNetworking => 'פורטים, HTTPS, רשת מקומית וגישה מרחוק';

  @override
  String get adminPageDescPlugins => 'תוספים מותקנים והקטלוג';

  @override
  String get adminPageDescRepositories => 'המקורות מהם מגיעים תוספים';

  @override
  String get adminPageDescBackups => 'יצירה ושחזור של גיבויי שרת';

  @override
  String get adminPageDescLogs => 'קובצי יומן של השרת';

  @override
  String adminSearchSettingsHint(int count) {
    return 'חפש ב-$count הגדרות';
  }

  @override
  String get adminSearchNoResults => 'אין הגדרות תואמות';

  @override
  String get adminSearchClear => 'נקה חיפוש';

  @override
  String get adminUnsavedChanges => 'שינויים שלא נשמרו';

  @override
  String get adminDiscard => 'בטל שינויים';

  @override
  String get adminLeaveTitle => 'לבטל שינויים שלא נשמרו?';

  @override
  String get adminLeaveMessage => 'השינויים בעמוד זה עדיין לא נשמרו.';

  @override
  String get adminKeepEditing => 'המשך עריכה';

  @override
  String get adminDashboardLoadFailed => 'טעינת לוח המחוונים נכשלה';

  @override
  String get adminMediaOverview => 'סקירת מדיה';

  @override
  String get adminMediaTotalsError =>
      'לא ניתן היה לטעון את סכומי המדיה של השרת.';

  @override
  String get adminMediaOverviewSubtitle =>
      'קריאה מהירה על כמה תוכן יש בשרת הזה.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'עדכוני תוספים זמינים: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'תוספים הדורשים הפעלה מחדש: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'משימות מתוזמנות שנכשלו: $count';
  }

  @override
  String get analyticsMediaDistribution => 'הפצת מדיה';

  @override
  String get analyticsVideoCodecs => 'קודקים של וידאו';

  @override
  String get analyticsAudioCodecs => 'Codec אודיו';

  @override
  String get analyticsContainers => 'מיכלים';

  @override
  String get analyticsTopGenres => 'ז\'אנרים מובילים';

  @override
  String get analyticsReleaseYears => 'שנות שחרור';

  @override
  String get analyticsContentRatings => 'דירוגי תוכן';

  @override
  String get analyticsRuntimeBuckets => 'ריצה דליים';

  @override
  String get analyticsFileFormats => 'פורמטים של קבצים';

  @override
  String get analyticsNoData => 'אין נתונים זמינים.';

  @override
  String get adminServerInfo => 'מידע על השרת';

  @override
  String get adminRestartPending => 'הפעל מחדש בהמתנה';

  @override
  String get adminServerPaths => 'נתיבי שרת';

  @override
  String get adminServerActions => 'פעולות שרת';

  @override
  String get adminRestartServer => 'הפעל מחדש את השרת';

  @override
  String get adminShutdownServer => 'כיבוי שרת';

  @override
  String get adminLibraryScanStarted => 'סריקת הספרייה החלה';

  @override
  String errorGeneric(String error) {
    return 'שגיאה: $error';
  }

  @override
  String get adminServerRebootInProgress => 'אתחול השרת מתבצע';

  @override
  String get adminServerRebootMessage =>
      'אתחול השרת מתבצע, אנא הפעל מחדש את Moonfin';

  @override
  String get adminActiveSessions => 'הפעלות פעילות';

  @override
  String get adminSessionsLoadFailed => 'טעינת ההפעלות נכשלה';

  @override
  String get adminNoActiveSessions => 'אין הפעלות פעילות';

  @override
  String get adminRecentActivity => 'פעילות אחרונה';

  @override
  String get adminNoRecentActivity => 'אין פעילות אחרונה';

  @override
  String adminCommandFailed(String error) {
    return 'הפקודה נכשלה: $error';
  }

  @override
  String get adminSendMessage => 'שלח הודעה';

  @override
  String get adminMessageTextHint => 'טקסט הודעה';

  @override
  String get adminSetVolume => 'הגדר את עוצמת הקול';

  @override
  String get sessionPrev => 'הקודם';

  @override
  String get sessionRewind => 'החזר לאחור';

  @override
  String get sessionForward => 'קדימה';

  @override
  String get sessionNext => 'הבא';

  @override
  String get sessionVolumeDown => 'כרך -';

  @override
  String get sessionVolumeUp => 'כרך +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'מתנגן כעת';

  @override
  String get volume => 'עוצמת קול';

  @override
  String get actions => 'פעולות';

  @override
  String get videoCodec => 'Codec וידאו';

  @override
  String get audioCodec => 'Codec אודיו';

  @override
  String get hwAccel => 'האצת חומרה';

  @override
  String get completion => 'השלמה';

  @override
  String get adminClearDates => 'תאריכים ברורים';

  @override
  String get adminActivitySeverityAll => 'כל רמות החומרה';

  @override
  String get adminActivityDateRange => 'טווח תאריכים';

  @override
  String adminActivityLoadFailed(String error) {
    return 'טעינת יומן הפעילות נכשלה: $error';
  }

  @override
  String get adminNoActivityEntries => 'אין רשומות פעילות';

  @override
  String get adminEditDeviceName => 'ערוך את שם המכשיר';

  @override
  String get adminCustomName => 'שם מותאם אישית';

  @override
  String get adminDeviceNameUpdated => 'שם המכשיר עודכן';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'עדכון המכשיר נכשל: $error';
  }

  @override
  String get adminDeleteDevice => 'מחק מכשיר';

  @override
  String get adminDeviceDeleted => 'המכשיר נמחק';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'מחיקת המכשיר נכשלה: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'להסיר את המכשיר \"$name\"? המשתמש יצטרך להתחבר שוב במכשיר זה.';
  }

  @override
  String get adminDeleteAllDevices => 'מחק את כל המכשירים';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'להסיר $count מכשירים? המשתמשים המושפעים יצטרכו להתחבר שוב. המכשיר הנוכחי שלך לא יושפע.';
  }

  @override
  String get adminDevicesDeletedAll => 'המכשירים הוסרו';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'חלק מהמכשירים הוסרו; לא ניתן היה להסיר $count.';
  }

  @override
  String get adminDevicesLoadFailed => 'טעינת המכשירים נכשלה';

  @override
  String get adminSearchDevices => 'חפש מכשירים';

  @override
  String get adminThisDevice => 'המכשיר הזה';

  @override
  String get adminEditName => 'ערוך שם';

  @override
  String get adminLibrariesLoadFailed => 'טעינת הספריות נכשלה';

  @override
  String get adminNoLibraries => 'לא הוגדרו ספריות';

  @override
  String get adminScanAllLibraries => 'סרוק את כל הספריות';

  @override
  String get adminAddLibrary => 'הוסף ספרייה';

  @override
  String adminScanFailed(String error) {
    return 'לא ניתן היה להתחיל את הסריקה: $error';
  }

  @override
  String get adminRenameLibrary => 'שנה את שם הספרייה';

  @override
  String get adminNewName => 'שם חדש';

  @override
  String adminLibraryRenamed(String name) {
    return 'שם הספרייה שונה ל-\"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'שינוי השם נכשל: $error';
  }

  @override
  String get adminDeleteLibrary => 'מחק ספרייה';

  @override
  String adminLibraryDeleted(String name) {
    return 'הספרייה \"$name\" נמחקה';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'מחיקת הספרייה נכשלה: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'הוספת הנתיב נכשלה: $error';
  }

  @override
  String get adminRemovePath => 'הסר נתיב';

  @override
  String adminRemovePathConfirm(String path) {
    return 'להסיר את \"$path\" מספרייה זו?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'הסרת הנתיב נכשלה: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'טעינת הספרייה נכשלה';

  @override
  String get adminNoMediaPaths => 'לא הוגדרו נתיבי מדיה';

  @override
  String get adminAddPath => 'הוסף נתיב';

  @override
  String get adminBrowseFilesystem => 'עיין במערכת הקבצים של השרת:';

  @override
  String get adminPreferredMetadataLanguage => 'שפת מטא נתונים מועדפת';

  @override
  String get adminMetadataLanguageHint => 'למשל en, de, fr';

  @override
  String get adminMetadataCountryCode => 'קוד מדינה של מטא נתונים';

  @override
  String get adminMetadataCountryHint => 'למשל US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'נתיבים';

  @override
  String get adminLibraryTabOptions => 'אפשרויות';

  @override
  String get adminLibraryTabDownloaders => 'מנועי הורדה';

  @override
  String get adminLibMetadataSavers => 'שומרי מטא-נתונים';

  @override
  String get adminLibSubtitleDownloaders => 'מנועי הורדת כתוביות';

  @override
  String get adminLibLyricDownloaders => 'מנועי הורדת מילות שירים';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'מנועי הורדת מטא-נתונים: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'מאחזרי תמונות: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'השרת אינו מציע מנועי הורדה עבור סוג ספרייה זה.';

  @override
  String get adminLibrarySectionGeneral => 'כללי';

  @override
  String get adminLibrarySectionMetadata => 'מטא-נתונים';

  @override
  String get adminLibrarySectionEmbedded => 'מידע מוטמע';

  @override
  String get adminLibrarySectionSubtitles => 'כתוביות';

  @override
  String get adminLibrarySectionImages => 'תמונות';

  @override
  String get adminLibrarySectionSeries => 'סדרות';

  @override
  String get adminLibrarySectionMusic => 'מוזיקה';

  @override
  String get adminLibrarySectionMovies => 'סרטים';

  @override
  String get adminLibRealtimeMonitor => 'הפעל ניטור בזמן אמת';

  @override
  String get adminLibRealtimeMonitorHint =>
      'זהה שינויים בקבצים ועבד אותם אוטומטית.';

  @override
  String get adminLibEnablePhotos => 'הצג תמונות';

  @override
  String get adminLibSaveLocalMetadata => 'שמור עטיפות בתיקיות המדיה';

  @override
  String get adminLibRefreshInterval => 'רענון אוטומטי של מטא-נתונים';

  @override
  String get adminLibRefreshNever => 'אף פעם';

  @override
  String get adminLibDefault => 'ברירת מחדל';

  @override
  String get adminLibDisplayTitle => 'תצוגה';

  @override
  String get adminLibDisplaySection => 'תצוגת ספרייה';

  @override
  String get adminLibFolderView => 'הצג תצוגת תיקיות עבור תיקיות מדיה רגילות';

  @override
  String get adminLibSpecialsInSeasons => 'הצג פרקים מיוחדים בעונות שבהן שודרו';

  @override
  String get adminLibGroupMovies => 'קבץ סרטים לאוספים';

  @override
  String get adminLibGroupShows => 'קבץ סדרות לאוספים';

  @override
  String get adminLibExternalSuggestions => 'הצג תוכן חיצוני בהצעות';

  @override
  String get adminLibDateAddedSection => 'התנהגות תאריך ההוספה';

  @override
  String get adminLibDateAddedLabel => 'השתמש בתאריך ההוספה מתוך';

  @override
  String get adminLibDateAddedImport => 'התאריך שבו נסרק לספרייה';

  @override
  String get adminLibDateAddedFile => 'התאריך שבו נוצר הקובץ';

  @override
  String get adminLibMetadataTitle => 'מטא-נתונים ותמונות';

  @override
  String get adminLibMetadataLangSection => 'שפת מטא-נתונים מועדפת';

  @override
  String get adminLibChaptersSection => 'פרקים';

  @override
  String get adminLibDummyChapterDuration => 'משך פרק מדומה (שניות)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'אורך הפרקים שנוצרים עבור מדיה שאין בה פרקים. הגדר 0 כדי להשבית.';

  @override
  String get adminLibChapterImageResolution => 'רזולוציית תמונות הפרקים';

  @override
  String get adminLibNfoTitle => 'הגדרות NFO';

  @override
  String get adminLibNfoHelp =>
      'מטא-נתוני NFO תואמים ל-Kodi וללקוחות דומים. ההגדרות חלות על כל הספריות ששומרות מטא-נתוני NFO.';

  @override
  String get adminLibKodiUser => 'המשתמש שעבורו יישמרו נתוני הצפייה בקובצי NFO';

  @override
  String get adminLibSaveImagePaths => 'שמור נתיבי תמונות בתוך קובצי NFO';

  @override
  String get adminLibPathSubstitution =>
      'הפעל החלפת נתיבים עבור נתיבי תמונות ב-NFO';

  @override
  String get adminLibExtraThumbs =>
      'העתק תמונות extrafanart לתיקיית extrathumbs';

  @override
  String get adminLibNone => 'ללא';

  @override
  String adminLibRefreshDays(int days) {
    return '$days ימים';
  }

  @override
  String get adminLibEmbeddedTitles => 'השתמש בכותרים מוטמעים';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'השתמש בכותרים מוטמעים עבור תוספות';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'השתמש במידע מוטמע על פרקים';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'אפשר כתוביות מוטמעות';

  @override
  String get adminLibEmbeddedAllowAll => 'אפשר הכל';

  @override
  String get adminLibEmbeddedAllowText => 'טקסט בלבד';

  @override
  String get adminLibEmbeddedAllowImage => 'תמונה בלבד';

  @override
  String get adminLibEmbeddedAllowNone => 'ללא';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'דלג על ההורדה אם קיימות כתוביות מוטמעות';

  @override
  String get adminLibSkipIfAudioMatches =>
      'דלג על ההורדה אם רצועת האודיו תואמת לשפת ההורדה';

  @override
  String get adminLibRequirePerfectMatch => 'דרוש התאמת כתוביות מושלמת';

  @override
  String get adminLibSaveSubtitlesWithMedia => 'שמור כתוביות בתיקיות המדיה';

  @override
  String get adminLibChapterImageExtraction => 'חלץ תמונות פרקים';

  @override
  String get adminLibChapterImagesDuringScan =>
      'חלץ תמונות פרקים במהלך סריקת הספרייה';

  @override
  String get adminLibTrickplayExtraction => 'הפעל חילוץ תמונות Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'חלץ תמונות Trickplay במהלך סריקת הספרייה';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'שמור תמונות Trickplay בתיקיות המדיה';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'מזג אוטומטית סדרות המפוזרות בכמה תיקיות';

  @override
  String get adminLibSeasonZeroName => 'שם התצוגה של עונה אפס';

  @override
  String get adminLibLufsScan => 'הפעל סריקת LUFS לנרמול עוצמת האודיו';

  @override
  String get adminLibPreferNonstandardArtist => 'העדף תג אמנים לא סטנדרטי';

  @override
  String get adminLibAutoAddToCollection => 'הוסף סרטים לאוספים אוטומטית';

  @override
  String get adminLibraryNameRequired => 'נדרש שם הספרייה';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'יצירת הספרייה נכשלה: $error';
  }

  @override
  String get adminLibraryName => 'שם הספרייה';

  @override
  String get adminSelectedPaths => 'נתיבים נבחרים:';

  @override
  String get adminCreateLibrary => 'צור ספרייה';

  @override
  String get paths => 'נתיבים:';

  @override
  String get adminDisableUser => 'השבת את המשתמש';

  @override
  String get adminEnableUser => 'אפשר משתמש';

  @override
  String adminDisableUserConfirm(String name) {
    return 'להשבית את $name? הוא לא יוכל להתחבר.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'להפעיל את $name? הוא יוכל להתחבר שוב.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'המשתמש \"$name\" הושבת';
  }

  @override
  String adminUserEnabled(String name) {
    return 'המשתמש \"$name\" הופעל';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'עדכון מדיניות המשתמש נכשל: $error';
  }

  @override
  String get adminUsersLoadFailed => 'טעינת המשתמשים נכשלה';

  @override
  String get adminSearchUsers => 'חפש משתמשים';

  @override
  String get adminEditUser => 'ערוך משתמש';

  @override
  String get adminAddUser => 'הוסף משתמש';

  @override
  String adminUserCreateFailed(String error) {
    return 'יצירת המשתמש נכשלה: $error';
  }

  @override
  String get adminCreateUser => 'צור משתמש';

  @override
  String get adminPasswordOptional => 'סיסמא (אופציונלי)';

  @override
  String get adminUsernameRequired => 'שם משתמש לא יכול להיות ריק';

  @override
  String adminSaveFailed(String error) {
    return 'השמירה נכשלה: $error';
  }

  @override
  String get adminPasswordsMismatch => 'הסיסמאות אינן תואמות';

  @override
  String adminFailed(String error) {
    return 'נכשל: $error';
  }

  @override
  String get adminUserLoadFailed => 'טעינת המשתמש נכשלה';

  @override
  String get adminDeleteUser => 'מחק משתמש';

  @override
  String get admin => 'מנהל מערכת';

  @override
  String get adminFullAccessWarning => 'למנהלים יש גישה מלאה לשרת. תן בזהירות.';

  @override
  String get administrator => 'מנהל מערכת';

  @override
  String get adminHiddenUser => 'משתמש נסתר';

  @override
  String get adminAllowMediaPlayback => 'אפשר השמעת מדיה';

  @override
  String get adminAllowAudioTranscoding => 'אפשר המרת קידוד אודיו';

  @override
  String get adminAllowVideoTranscoding => 'אפשר המרת קידוד וידאו';

  @override
  String get adminAllowRemuxing => 'אפשר רימיקס';

  @override
  String get adminForceRemoteTranscoding => 'כפה המרת קידוד מקור מרחוק';

  @override
  String get adminAllowContentDownloading => 'אפשר הורדת תוכן';

  @override
  String get adminAllowPublicSharing => 'אפשר שיתוף ציבורי';

  @override
  String get adminAllowRemoteControl => 'אפשר שליטה מרחוק של משתמשים אחרים';

  @override
  String get adminAllowSharedDeviceControl => 'אפשר שליטה במכשיר משותף';

  @override
  String get adminAllowRemoteAccess => 'אפשר גישה מרחוק';

  @override
  String get adminLeaveEmptyNoLimit => 'השאר ריק ללא הגבלה';

  @override
  String get adminMaxActiveSessions => 'מקסימום הפעלות פעילות';

  @override
  String get adminAllowLiveTvAccess => 'אפשר גישה לטלוויזיה בשידור חי';

  @override
  String get adminAllowLiveTvManagement => 'אפשר ניהול טלוויזיה בשידור חי';

  @override
  String get adminAllowCollectionManagement => 'אפשר ניהול אוסף';

  @override
  String get adminAllowSubtitleManagement => 'אפשר ניהול כתוביות';

  @override
  String get adminAllowLyricManagement => 'אפשר ניהול מילים';

  @override
  String get adminEnableAllLibraryAccess => 'אפשר גישה לכל הספריות';

  @override
  String get adminChangePassword => 'שנה סיסמה';

  @override
  String get adminNewPassword => 'סיסמה חדשה';

  @override
  String get adminConfirmPassword => 'אשר את הסיסמה';

  @override
  String get adminSetPassword => 'הגדר סיסמה';

  @override
  String get adminResetPassword => 'אפס סיסמה';

  @override
  String get adminPasswordReset => 'איפוס סיסמה';

  @override
  String get adminPasswordUpdated => 'הסיסמה עודכנה';

  @override
  String get adminUserSettings => 'הגדרות משתמש';

  @override
  String get adminLibraryAccess => 'גישה לספרייה';

  @override
  String get adminEnableAllDevices => 'אפשר גישה לכל המכשירים';

  @override
  String get adminEnableAllChannels => 'אפשר גישה לכל הערוצים';

  @override
  String get adminParentalControl => 'בקרת הורים';

  @override
  String get adminMaxParentalRating => 'דירוג הורים מרבי מותר';

  @override
  String get adminMaxParentalRatingHint =>
      'תוכן בעל דירוג גבוה יותר יוסתר ממשתמש זה.';

  @override
  String get adminParentalRatingNone => 'ללא';

  @override
  String get adminBlockUnratedItems =>
      'חסום פריטים ללא מידע דירוג או עם דירוג לא מזוהה';

  @override
  String get adminUnratedBook => 'ספרים';

  @override
  String get adminUnratedChannelContent => 'ערוצים';

  @override
  String get adminUnratedLiveTvChannel => 'טלוויזיה בשידור חי';

  @override
  String get adminUnratedMovie => 'סרטים';

  @override
  String get adminUnratedMusic => 'מוזיקה';

  @override
  String get adminUnratedTrailer => 'טריילרים';

  @override
  String get adminUnratedSeries => 'סדרות';

  @override
  String get adminAccessSchedules => 'לוחות זמנים לגישה';

  @override
  String get adminAccessSchedulesHint =>
      'אפשר גישה רק בזמנים המתוזמנים שלהלן. כאשר לא הוגדר לוח זמנים, הגישה מותרת כל היום.';

  @override
  String get adminAddSchedule => 'הוסף לוח זמנים';

  @override
  String get adminScheduleDay => 'יום';

  @override
  String get adminScheduleStart => 'התחלה';

  @override
  String get adminScheduleEnd => 'סיום';

  @override
  String get adminDayEveryday => 'כל יום';

  @override
  String get adminDayWeekday => 'יום חול';

  @override
  String get adminDayWeekend => 'סוף שבוע';

  @override
  String get adminDaySunday => 'יום ראשון';

  @override
  String get adminDayMonday => 'יום שני';

  @override
  String get adminDayTuesday => 'יום שלישי';

  @override
  String get adminDayWednesday => 'יום רביעי';

  @override
  String get adminDayThursday => 'יום חמישי';

  @override
  String get adminDayFriday => 'יום שישי';

  @override
  String get adminDaySaturday => 'שבת';

  @override
  String get adminAllowedTags => 'תגיות מותרות';

  @override
  String get adminAllowedTagsHint =>
      'רק תוכן עם התגיות האלה יוצג. השאר ריק כדי לאפשר הכל.';

  @override
  String get adminBlockedTags => 'תגיות חסומות';

  @override
  String get adminBlockedTagsHint => 'תוכן עם התגיות האלה יוסתר ממשתמש זה.';

  @override
  String get adminAddTag => 'הוסף תגית';

  @override
  String get adminAuthProvider => 'ספק אימות';

  @override
  String get adminPasswordResetProvider => 'ספק איפוס סיסמה';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'מספר ניסיונות ההתחברות הכושלים המרבי לפני נעילה';

  @override
  String get adminLoginAttemptsHint =>
      'הגדר 0 לברירת המחדל, או -1 כדי להשבית את הנעילה.';

  @override
  String get adminSyncPlayAccess => 'גישה ל-SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin => 'אפשר יצירת קבוצות והצטרפות אליהן';

  @override
  String get adminSyncPlayJoin => 'אפשר הצטרפות לקבוצות';

  @override
  String get adminSyncPlayNone => 'אין גישה';

  @override
  String get adminContentDeletionFolders => 'אפשר מחיקת תוכן מתוך';

  @override
  String get adminResetPasswordWarning =>
      'פעולה זו תסיר את הסיסמה. המשתמש יוכל להיכנס ללא סיסמה.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'השרת החזיר HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'האם אתה בטוח שברצונך למחוק את $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'המשתמש \"$name\" נמחק';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'מחיקת המשתמש נכשלה: $error';
  }

  @override
  String get adminCreateApiKey => 'צור מפתח API';

  @override
  String get adminAppName => 'שם האפליקציה';

  @override
  String get adminApiKeyCreated => 'מפתח API נוצר';

  @override
  String get adminApiKeyCreatedNoToken =>
      'מפתח נוצר בהצלחה. השרת לא החזיר את האסימון. בדוק את מפתחות ה-API של השרת.';

  @override
  String get adminKeyCopied => 'המפתח הועתק ללוח';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'יצירת המפתח נכשלה: $error';
  }

  @override
  String get adminKeyTokenMissing => 'אסימון מפתח חסר בתגובת השרת';

  @override
  String get adminRevokeApiKey => 'בטל מפתח API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'לבטל את המפתח עבור $name?';
  }

  @override
  String get adminApiKeyRevoked => 'מפתח API בוטל';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'ביטול המפתח נכשל: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'טעינת מפתחות API נכשלה';

  @override
  String get adminApiKeysTitle => 'מפתחות API';

  @override
  String get adminCreateKey => 'צור מפתח';

  @override
  String get adminNoApiKeys => 'לא נמצאו מפתחות API';

  @override
  String get adminUnknownApp => 'אפליקציה לא ידועה';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'אסימון: $token\\nנוצר: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'צור גיבוי';

  @override
  String get adminBackupDatabase => 'מסד נתונים';

  @override
  String get adminBackupDatabaseAlways => 'תמיד נכלל';

  @override
  String get adminBackupMetadata => 'מטא נתונים';

  @override
  String get adminBackupSubtitles => 'כתוביות';

  @override
  String get adminBackupTrickplay => 'תמונות Trickplay';

  @override
  String get adminCreatingBackup => 'יוצר גיבוי...';

  @override
  String get adminBackupCreated => 'הגיבוי נוצר בהצלחה';

  @override
  String adminBackupCreateFailed(String error) {
    return 'יצירת הגיבוי נכשלה: $error';
  }

  @override
  String get adminBackupPathMissing => 'נתיב גיבוי חסר בתגובת השרת';

  @override
  String adminBackupManifest(String name) {
    return 'מניפסט: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'טעינת המניפסט נכשלה: $error';
  }

  @override
  String get adminConfirmRestore => 'אשר שחזור';

  @override
  String get adminRestoringBackup => 'משחזר גיבוי...';

  @override
  String adminRestoreFailed(String error) {
    return 'שחזור הגיבוי נכשל: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'טעינת הגיבויים נכשלה';

  @override
  String get adminCreateBackup => 'צור גיבוי';

  @override
  String get adminNoBackups => 'לא נמצאו גיבויים';

  @override
  String get adminViewDetails => 'הצג פרטים';

  @override
  String get restore => 'שחזר';

  @override
  String get adminLogsLoadFailed => 'טעינת יומני השרת נכשלה';

  @override
  String get adminNoLogFiles => 'לא נמצאו קבצי יומן';

  @override
  String get adminLogCopied => 'היומן הועתק ללוח';

  @override
  String get adminSaveLogFile => 'שמור קובץ יומן';

  @override
  String adminSavedTo(String path) {
    return 'נשמר אל $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'שמירת הקובץ נכשלה: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'טעינת $fileName נכשלה';
  }

  @override
  String get adminSearchInLog => 'חפש ביומן';

  @override
  String get adminNoMatchingLines => 'אין קווים תואמים';

  @override
  String adminTasksLoadFailed(String error) {
    return 'טעינת המשימות נכשלה: $error';
  }

  @override
  String get adminNoScheduledTasks => 'לא נמצאו משימות מתוזמנות';

  @override
  String get adminNoTasksMatchFilter => 'אין משימות שתואמות למסנן הנוכחי';

  @override
  String adminTaskStartFailed(String error) {
    return 'הפעלת המשימה נכשלה: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'עצירת המשימה נכשלה: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'טעינת המשימה נכשלה: $error';
  }

  @override
  String get adminRunNow => 'הרץ עכשיו';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'הסרת הטריגר נכשלה: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'הוספת הטריגר נכשלה: $error';
  }

  @override
  String get adminLastExecution => 'ביצוע אחרון';

  @override
  String get adminTriggers => 'טריגרים';

  @override
  String get adminAddTrigger => 'הוסף טריגר';

  @override
  String get adminNoTriggers => 'לא הוגדרו טריגרים';

  @override
  String get adminTriggerType => 'סוג טריגר';

  @override
  String get adminNoLimit => 'אין הגבלה';

  @override
  String adminHours(String hours) {
    return '$hours שעות';
  }

  @override
  String get adminDayOfWeek => 'יום בשבוע';

  @override
  String get adminSearchPlugins => 'חפש תוספים...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'החלפת מצב התוסף נכשלה: $error';
  }

  @override
  String get adminUninstallPlugin => 'הסר את ההתקנה של הפלאגין';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'האם להסיר את ההתקנה של \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'הסרת ההתקנה של התוסף נכשלה: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'התקנת החבילה נכשלה: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'התקנת העדכון נכשלה: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'טעינת התוספים נכשלה: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => 'אין תוספים שתואמים לחיפוש שלך';

  @override
  String get adminNoPluginsInstalled => 'לא מותקנים תוספים';

  @override
  String adminInstallUpdate(String version) {
    return 'התקן עדכון (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'טעינת הקטלוג נכשלה: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'אין חבילות שתואמות את החיפוש שלך';

  @override
  String get adminNoPackagesAvailable => 'אין חבילות זמינות';

  @override
  String get adminExperimentalIntegration => 'אינטגרציה נסיונית';

  @override
  String get adminExperimentalWarning =>
      'שילוב הגדרות הפלאגין עדיין ניסיוני. ייתכן שדפי הגדרות מסוימים לא יוצגו כהלכה.';

  @override
  String get continueAction => 'המשך';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" יוסר לאחר הפעלה מחדש של השרת';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'הסרת ההתקנה נכשלה: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'מעדכן את \"$name\" לגרסה v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'טעינת התוסף נכשלה: $error';
  }

  @override
  String get adminPluginNotFound => 'התוסף לא נמצא';

  @override
  String adminPluginVersion(String version) {
    return 'גרסה $version';
  }

  @override
  String get adminEnablePlugin => 'אפשר פלאגין';

  @override
  String get adminPluginSettingsPage => 'דף הגדרות הפלאגין';

  @override
  String get adminRevisionHistory => 'היסטוריית גרסאות';

  @override
  String get adminNoChangelog => 'אין יומן שינויים זמין.';

  @override
  String get adminRemoveRepository => 'הסר מאגר';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'האם להסיר את \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'שמירת המאגרים נכשלה: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'טעינת המאגרים נכשלה: $error';
  }

  @override
  String get adminRepositoryNameHint => 'למשל Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'כתובת האתר של מאגר';

  @override
  String get adminAddEntry => 'הוסף ערך';

  @override
  String get adminInvalidUrl => 'כתובת אתר לא חוקית';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'לא ניתן לטעון את הגדרות התוסף: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'לא ניתן לפתוח את $uri';
  }

  @override
  String get adminOpenInBrowser => 'פתח בדפדפן';

  @override
  String get adminOpenExternally => 'פתיחה חיצונית';

  @override
  String get adminGeneralSettings => 'הגדרות כלליות';

  @override
  String get adminServerName => 'שם השרת';

  @override
  String get adminPreferredMetadataCountry => 'ארץ מטא נתונים מועדפת';

  @override
  String get adminCachePath => 'נתיב מטמון';

  @override
  String get adminMetadataPath => 'נתיב מטא נתונים';

  @override
  String get adminLibraryScanConcurrency => 'סריקת ספרייה במקביל';

  @override
  String get adminParallelImageEncodingLimit => 'מגבלת קידוד תמונה מקבילה';

  @override
  String get adminSlowResponseThreshold => 'סף תגובה איטית (ms)';

  @override
  String get adminBrandingLoadFailed => 'טעינת הגדרות המיתוג נכשלה';

  @override
  String get adminLoginDisclaimer => 'כתב ויתור על כניסה';

  @override
  String get adminLoginDisclaimerHint => 'HTML מוצג מתחת לטופס ההתחברות';

  @override
  String get adminCustomCss => 'CSS מותאם אישית';

  @override
  String get adminCustomCssHint => 'CSS מותאם אישית הוחל על ממשק האינטרנט';

  @override
  String get adminEnableSplashScreen => 'אפשר מסך פתיחה';

  @override
  String get adminStreamingLoadFailed => 'טעינת הגדרות הסטרימינג נכשלה';

  @override
  String get adminStreamingDescription =>
      'הגדר מגבלות קצב סיביות גלובליות של סטרימינג עבור חיבורים מרוחקים.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'מגבלת קצב סיביות של לקוח מרוחק (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'השאר ריק או 0 ללא הגבלה';

  @override
  String get adminPlaybackLoadFailed => 'טעינת הגדרות ההשמעה נכשלה';

  @override
  String get adminHardwareAcceleration => 'האצת חומרה';

  @override
  String get adminVaapiDevice => 'מכשיר VA-API';

  @override
  String get adminEnableHardwareEncoding => 'אפשר קידוד חומרה';

  @override
  String get adminEnableHardwareDecoding => 'אפשר פענוח חומרה עבור:';

  @override
  String get adminEncodingThreads => 'שרשורי קידוד';

  @override
  String get adminAutomatic => '0 = אוטומטי';

  @override
  String get adminTranscodingTempPath => 'המרת נתיב טמפ\'';

  @override
  String get adminEnableFallbackFont => 'אפשר גופן חלופי';

  @override
  String get adminFallbackFontPath => 'נתיב גופן חלופי';

  @override
  String get adminAllowSegmentDeletion => 'אפשר מחיקת קטע';

  @override
  String get adminSegmentKeepSeconds => 'שמירה על פלח (שניות)';

  @override
  String get adminThrottleBuffering => 'חציצה של מצערת';

  @override
  String get adminTrickplayLoadFailed => 'טעינת הגדרות Trickplay נכשלה';

  @override
  String get adminEnableHardwareAcceleration => 'אפשר האצת חומרה';

  @override
  String get adminEnableKeyFrameExtraction => 'אפשר חילוץ של מסגרת מפתח בלבד';

  @override
  String get adminKeyFrameSubtitle => 'מהיר יותר אך דיוק נמוך יותר';

  @override
  String get adminScanBehavior => 'התנהגות סריקה';

  @override
  String get adminProcessPriority => 'עדיפות תהליך';

  @override
  String get adminImageSettings => 'הגדרות תמונה';

  @override
  String get adminIntervalMs => 'מרווח (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'באיזו תדירות ללכוד פריימים';

  @override
  String get adminWidthResolutions => 'רזולוציות רוחב';

  @override
  String get adminTileWidth => 'רוחב אריחים';

  @override
  String get adminTileHeight => 'גובה אריחים';

  @override
  String get adminQualitySubtitle =>
      'ערכים נמוכים יותר = איכות טובה יותר, קבצים גדולים יותר';

  @override
  String get adminProcessThreads => 'עיבוד חוטים';

  @override
  String get adminResumeLoadFailed => 'טעינת הגדרות קורות החיים נכשלה';

  @override
  String get adminResumeDescription =>
      'הגדר מתי יש לסמן תוכן כמופעל חלקית או מופעל במלואו.';

  @override
  String get adminMinResumePercentage => 'אחוז מינימלי של קורות חיים';

  @override
  String get adminMinResumeSubtitle =>
      'יש להפעיל תוכן מעבר לאחוז הזה כדי לשמור את ההתקדמות';

  @override
  String get adminMaxResumePercentage => 'אחוז קורות חיים מקסימלי';

  @override
  String get adminMaxResumeSubtitle => 'תוכן נחשב כנצפה במלואו לאחר אחוז זה';

  @override
  String get adminMinResumeDuration => 'משך קורות חיים מינימלי (שניות)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'פריטים קצרים מזה אינם ניתנים לחידוש';

  @override
  String get adminMinAudiobookResume => 'אחוז מינימלי של קורות חיים לספר אודיו';

  @override
  String get adminMaxAudiobookResume => 'אחוז קורות חיים מקסימלי לספרי אודיו';

  @override
  String get adminNetworkingLoadFailed => 'טעינת הגדרות הרשת נכשלה';

  @override
  String get adminNetworkingWarning =>
      'שינויים בהגדרות הרשת עשויים לדרוש הפעלה מחדש של השרת.';

  @override
  String get adminEnableRemoteAccess => 'אפשר גישה מרחוק';

  @override
  String get ports => 'נמלים';

  @override
  String get adminHttpPort => 'יציאת HTTP';

  @override
  String get adminHttpsPort => 'יציאת HTTPS';

  @override
  String get adminPublicHttpsPort => 'יציאת HTTPS ציבורית';

  @override
  String get adminBaseUrl => 'כתובת האתר הבסיסית';

  @override
  String get adminBaseUrlHint => 'למשל /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'הפעל HTTPS';

  @override
  String get adminLocalNetwork => 'רשת מקומית';

  @override
  String get adminLocalNetworkAddresses => 'כתובות רשת מקומיות';

  @override
  String get adminKnownProxies => 'פרוקסי ידועים';

  @override
  String get adminRemoteIpFilter => 'מסנן IP מרחוק';

  @override
  String get adminRemoteIpFilterEntries => 'מסנן IP מרחוק';

  @override
  String get adminCertificatePath => 'נתיב תעודה';

  @override
  String get whitelist => 'רשימת הלבנים';

  @override
  String get blacklist => 'רשימה שחורה';

  @override
  String get notSet => 'לא מוגדר';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'טעינת המטא נתונים נכשלה: $error';
  }

  @override
  String get adminRefreshMetadata => 'רענן מטא נתונים';

  @override
  String get recursive => 'רקורסיבי';

  @override
  String get adminReplaceAllMetadata => 'החלף את כל המטא נתונים';

  @override
  String get adminMetadataRefreshRequested => 'התבקש רענון מטא נתונים';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'רענון המטא נתונים נכשל: $error';
  }

  @override
  String get adminNoRemoteMatches => 'לא נמצאו התאמות מרחוק';

  @override
  String get adminRemoteResults => 'תוצאות מרחוק';

  @override
  String get adminRemoteMetadataApplied => 'הוחלו מטא נתונים מרוחקים';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'החיפוש המרוחק נכשל: $error';
  }

  @override
  String get adminUpdateContentType => 'עדכן את סוג התוכן';

  @override
  String get adminContentType => 'סוג תוכן';

  @override
  String get adminContentTypeUpdated => 'סוג התוכן עודכן';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'עדכון סוג התוכן נכשל: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed => 'טעינת עורך המטא נתונים נכשלה';

  @override
  String get adminNoPeopleEntries => 'אין כניסות של אנשים';

  @override
  String get adminNoExternalIds => 'אין זיהויים חיצוניים זמינים';

  @override
  String adminImageUpdated(String imageType) {
    return 'תמונת $imageType עודכנה';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'הורדת התמונה נכשלה: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'פורמט תמונה לא נתמך';

  @override
  String get adminImageReadFailed => 'קריאת התמונה שנבחרה נכשלה';

  @override
  String adminImageUploaded(String imageType) {
    return 'תמונת $imageType הועלתה';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'העלאת התמונה נכשלה: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'מחק את תמונת $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'תמונת $imageType נמחקה';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'מחיקת התמונה נכשלה: $error';
  }

  @override
  String get adminAllProviders => 'כל הספקים';

  @override
  String get adminNoRemoteImages => 'לא נמצאו תמונות מרוחקות';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'גילוי הטיונר נכשל: $error';
  }

  @override
  String get adminTunerTypeM3u => 'טיונר M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'קובץ או URL';

  @override
  String get adminTunerIpAddress => 'כתובת IP של הטיונר';

  @override
  String get adminTunerFriendlyName => 'שם ידידותי';

  @override
  String get adminTunerUserAgent => 'סוכן משתמש';

  @override
  String get adminTunerCount => 'מגבלת חיבורים בו-זמניים';

  @override
  String get adminTunerCountHelp =>
      'המספר המרבי של זרמים שהטיונר מאפשר בו-זמנית. הגדר 0 ללא הגבלה.';

  @override
  String get adminTunerFallbackBitrate => 'קצב סיביות מרבי חלופי להזרמה';

  @override
  String get adminTunerImportFavoritesOnly => 'ייבא רק ערוצים מועדפים';

  @override
  String get adminTunerAllowHwTranscoding => 'אפשר טרנסקודינג בחומרה';

  @override
  String get adminTunerAllowFmp4 => 'אפשר קונטיינר טרנסקודינג fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'אפשר שיתוף זרמים';

  @override
  String get adminTunerEnableStreamLooping => 'הפעל לולאת זרם';

  @override
  String get adminTunerIgnoreDts => 'התעלם מ-DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'קרא את הקלט בקצב הפריימים המקורי';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'קובץ או URL';

  @override
  String get adminXmltvMoviePrefix => 'קידומת סרטים';

  @override
  String get adminXmltvMovieCategories => 'קטגוריות סרטים';

  @override
  String get adminXmltvCategoriesHelp => 'הפרד בין קטגוריות מרובות בקו אנכי.';

  @override
  String get adminXmltvKidsCategories => 'קטגוריות ילדים';

  @override
  String get adminXmltvNewsCategories => 'קטגוריות חדשות';

  @override
  String get adminXmltvSportsCategories => 'קטגוריות ספורט';

  @override
  String get adminSdUsername => 'שם משתמש';

  @override
  String get adminSdPassword => 'סיסמה';

  @override
  String get adminSdCountry => 'מדינה';

  @override
  String get adminSdCountrySelect => 'בחר מדינה';

  @override
  String get adminSdPostalCode => 'מיקוד';

  @override
  String get adminEnableAllTuners => 'הפעל את כל הטיונרים';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'הסרת הטיונר נכשלה: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'הסרת הספק נכשלה: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'נתיב הקלטת סדרה';

  @override
  String get adminMovieRecordingPath => 'נתיב הקלטת סרטים';

  @override
  String get adminGuideDaysAuto => 'אוטומטי';

  @override
  String get adminRecordingPostProcessor => 'נתיב יישום לעיבוד מאוחר';

  @override
  String get adminRecordingPostProcessorArgs => 'ארגומנטים לעיבוד מאוחר';

  @override
  String get adminSaveRecordingNfo => 'שמור מטא נתוני NFO של ההקלטה';

  @override
  String get adminSaveRecordingImages => 'שמור תמונות של ההקלטה';

  @override
  String get adminLiveTvSectionPaths => 'נתיבי הקלטה';

  @override
  String get adminLiveTvSectionPostProcessing => 'עיבוד מאוחר';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'שמירת ההגדרות נכשלה: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'טעינת ניהול הטלוויזיה בשידור חי נכשלה';

  @override
  String get adminTunerDevices => 'התקני טיונר';

  @override
  String get adminNoTunerHosts => 'לא הוגדרו מארחי טיונר';

  @override
  String get adminGuideProviders => 'ספקי מדריכים';

  @override
  String get adminGuideRefreshStarted => 'רענון נתוני המדריך התחיל';

  @override
  String get adminGuideRefreshUnavailable =>
      'משימת רענון המדריך אינה זמינה בשרת זה.';

  @override
  String get adminNoListingProviders => 'לא הוגדרו ספקי רישום';

  @override
  String get adminSettingsSaved => 'ההגדרות נשמרו';

  @override
  String get adminBackupsNotAvailable => 'גיבויים אינם זמינים בבניית שרת זה.';

  @override
  String get adminRestoreWarning1 =>
      'השחזור יחליף את כל נתוני השרת הנוכחיים בנתוני הגיבוי.';

  @override
  String get adminRestoreWarning2 =>
      'הגדרות השרת הנוכחיות, המשתמשים ונתוני הספרייה יוחלפו.';

  @override
  String get adminRestoreWarning3 => 'השרת יופעל מחדש לאחר השחזור.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'לשחזר את הגיבוי $name עכשיו?';
  }

  @override
  String get adminBackupsTitle => 'גיבויים';

  @override
  String get adminUnknownDate => 'תאריך לא ידוע';

  @override
  String get adminUnnamedBackup => 'ללא שם גיבוי';

  @override
  String get adminApply => 'החל';

  @override
  String get adminLogsTitle => 'יומני שרת';

  @override
  String get adminLogsNewestFirst => 'הכי חדש ראשון';

  @override
  String get adminLogsOldestFirst => 'הישן ביותר ראשון';

  @override
  String get adminLogsJustNow => 'ממש עכשיו';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'לפני $minutes דק׳';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'לפני $hours שע׳';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'לפני $days ימים';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'טעינת $fileName נכשלה';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count התאמות';
  }

  @override
  String get adminLogViewerNoMatches => 'אין קווים תואמים';

  @override
  String get adminMetadataEditorTitle => 'עורך מטא נתונים';

  @override
  String get adminMetadataIdentify => 'זהה';

  @override
  String get adminMetadataType => 'סוג';

  @override
  String get adminMetadataDetails => 'פרטים';

  @override
  String get adminMetadataExternalIds => 'תעודות זהות חיצוניות';

  @override
  String get adminMetadataImages => 'תמונות';

  @override
  String get adminMetadataFieldTitle => 'כותרת';

  @override
  String get adminMetadataFieldSortTitle => 'מיון כותרת';

  @override
  String get adminMetadataFieldOriginalTitle => 'כותרת מקורית';

  @override
  String get adminMetadataFieldPremiereDate => 'תאריך בכורה (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'תאריך סיום (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'שנת ייצור';

  @override
  String get adminMetadataFieldOfficialRating => 'דירוג רשמי';

  @override
  String get adminMetadataFieldCommunityRating => 'דירוג קהילה';

  @override
  String get adminMetadataFieldCriticRating => 'דירוג מבקר';

  @override
  String get adminMetadataFieldCustomRating => 'דירוג מותאם אישית';

  @override
  String get adminMetadataFieldTagline => 'קו תג';

  @override
  String get adminMetadataFieldOverview => 'סקירה כללית';

  @override
  String get adminMetadataFieldDisplayOrder => 'סדר תצוגה';

  @override
  String get adminMetadataDisplayOrderAired => 'לפי שידור';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'תאריך שידור מקורי';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'מוחלט';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'דיגיטלי';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'קשת עלילתית';

  @override
  String get adminMetadataDisplayOrderProduction => 'הפקה';

  @override
  String get adminMetadataDisplayOrderTv => 'טלוויזיה';

  @override
  String get adminMetadataDisplayOrderAlternate => 'חלופי';

  @override
  String get adminMetadataDisplayOrderRegional => 'אזורי';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'DVD חלופי';

  @override
  String get adminMetadataDisplayOrderDateModified => 'תאריך שינוי';

  @override
  String get adminMetadataDisplayOrderSortName => 'שם למיון';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'תאריך יציאה';

  @override
  String get adminMetadataSettings => 'הגדרות מטא-דאטה';

  @override
  String get adminMetadataDownloadLanguage => 'שפת הורדה מועדפת';

  @override
  String get adminMetadataCountryRegion => 'מדינה/אזור';

  @override
  String get adminMetadataInheritHelp =>
      'השאר על ברירת מחדל כדי לרשת את ההגדרה מפריט האב או מברירת המחדל של השרת.';

  @override
  String get adminMetadataField3DFormat => 'פורמט 3D';

  @override
  String get adminMetadataPersonKindActor => 'שחקן';

  @override
  String get adminMetadataPersonKindDirector => 'במאי';

  @override
  String get adminMetadataPersonKindComposer => 'מלחין';

  @override
  String get adminMetadataPersonKindWriter => 'תסריטאי';

  @override
  String get adminMetadataPersonKindGuestStar => 'כוכב אורח';

  @override
  String get adminMetadataPersonKindProducer => 'מפיק';

  @override
  String get adminMetadataPersonKindConductor => 'מנצח';

  @override
  String get adminMetadataPersonKindLyricist => 'פזמונאי';

  @override
  String get adminMetadataPersonKindArranger => 'מעבד';

  @override
  String get adminMetadataPersonKindEngineer => 'מהנדס קול';

  @override
  String get adminMetadataPersonKindMixer => 'מיקסר';

  @override
  String get adminMetadataPersonKindRemixer => 'רמיקסר';

  @override
  String get adminMetadataPersonKindCreator => 'יוצר';

  @override
  String get adminMetadataPersonKindArtist => 'אמן';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'אמן אלבום';

  @override
  String get adminMetadataPersonKindAuthor => 'סופר';

  @override
  String get adminMetadataPersonKindIllustrator => 'מאייר';

  @override
  String get adminMetadataPersonKindPenciller => 'צייר עיפרון';

  @override
  String get adminMetadataPersonKindInker => 'צייר דיו';

  @override
  String get adminMetadataPersonKindColorist => 'צבעי';

  @override
  String get adminMetadataPersonKindLetterer => 'מעצב אותיות';

  @override
  String get adminMetadataPersonKindCoverArtist => 'אמן עטיפה';

  @override
  String get adminMetadataPersonKindEditor => 'עורך';

  @override
  String get adminMetadataPersonKindTranslator => 'מתרגם';

  @override
  String get adminMetadataPersonKindNarrator => 'קריין';

  @override
  String get adminMetadataAirDays => 'ימי שידור';

  @override
  String get adminMetadataLockItem =>
      'נעל פריט זה כדי למנוע שינויי מטא-דאטה עתידיים';

  @override
  String get adminMetadataEnabledFields => 'שדות פעילים';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'בטל סימון של שדה כדי לנעול אותו ולמנוע שינוי של הנתונים בו.';

  @override
  String get adminMetadataLockFieldName => 'שם';

  @override
  String get adminMetadataLockFieldOverview => 'סקירה כללית';

  @override
  String get adminMetadataLockFieldGenres => 'ז\'אנרים';

  @override
  String get adminMetadataLockFieldOfficialRating => 'סיווג גיל';

  @override
  String get adminMetadataLockFieldCast => 'אנשים';

  @override
  String get adminMetadataLockFieldProductionLocations => 'אתרי הפקה';

  @override
  String get adminMetadataLockFieldBirthLocation => 'מקום לידה';

  @override
  String get adminMetadataLockFieldRuntime => 'זמן צפייה';

  @override
  String get adminMetadataLockFieldStudios => 'אולפנים';

  @override
  String get adminMetadataLockFieldTags => 'תגים';

  @override
  String get adminMetadataGenres => 'ז\'אנרים';

  @override
  String get adminMetadataTags => 'תגים';

  @override
  String get adminMetadataStudios => 'אולפנים';

  @override
  String get adminMetadataPeople => 'אנשים';

  @override
  String get adminMetadataAddGenre => 'הוסף ז\'אנר';

  @override
  String get adminMetadataAddTag => 'הוסף תג';

  @override
  String get adminMetadataAddStudio => 'הוסף סטודיו';

  @override
  String get adminMetadataAddPerson => 'הוסף אדם';

  @override
  String get adminMetadataEditPerson => 'ערוך אדם';

  @override
  String get adminMetadataRole => 'תפקיד';

  @override
  String get adminMetadataImagePrimary => 'ראשי';

  @override
  String get adminMetadataImageBackdrop => 'רקע';

  @override
  String get adminMetadataImageLogo => 'לוגו';

  @override
  String get adminMetadataImageBanner => 'באנר';

  @override
  String get adminMetadataImageThumb => 'תמונה ממוזערת';

  @override
  String get adminMetadataProvider => 'ספק';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'תמונת $imageType עודכנה';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'תמונת $imageType הועלתה';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'תמונת $imageType נמחקה';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'הורדת התמונה נכשלה: $error';
  }

  @override
  String get adminMetadataImageReadFailed => 'קריאת התמונה שנבחרה נכשלה';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'העלאת התמונה נכשלה: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'מחק את תמונת $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'זה מסיר את התמונה הנוכחית מהפריט.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'מחיקת התמונה נכשלה: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'בחר תמונת $imageType';
  }

  @override
  String get adminMetadataUpload => 'העלה';

  @override
  String get adminMetadataUpdate => 'עדכן';

  @override
  String get adminMetadataRemoteImage => 'תמונה מרחוק';

  @override
  String get adminPluginsInstalled => 'מותקן';

  @override
  String get adminPluginsCatalog => 'קטלוג';

  @override
  String get adminPluginsActive => 'פעיל';

  @override
  String get adminPluginsRestart => 'הפעל מחדש';

  @override
  String get adminPluginsRestartRequired => 'נדרשת הפעלה מחדש';

  @override
  String get adminPluginsNoSearchResults => 'אין תוספים שתואמים לחיפוש שלך';

  @override
  String get adminPluginsNoneInstalled => 'לא מותקנים תוספים';

  @override
  String get adminPluginsNoneActive => 'אין תוספים פעילים';

  @override
  String get adminPluginsNoneRequireRestart =>
      'אין תוספים הדורשים הפעלה מחדש של השרת';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'עדכון זמין: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'עדכון זמין';

  @override
  String get adminPluginsPendingRemoval => 'ממתין להסרה לאחר הפעלה מחדש';

  @override
  String get adminPluginsChangesPending => 'שינויים ממתינים להפעלה מחדש';

  @override
  String get adminPluginsEnable => 'הפעל';

  @override
  String get adminPluginsDisable => 'השבת';

  @override
  String get adminPluginsInstallUpdate => 'התקן עדכון';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'התקן עדכון (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'אין חבילות שתואמות את החיפוש שלך';

  @override
  String get adminPluginsCatalogEmpty => 'אין חבילות זמינות';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" בהתקנה...';
  }

  @override
  String get adminPluginDetailExperimental => 'אינטגרציה נסיונית';

  @override
  String get adminPluginDetailExperimentalContent =>
      'שילוב הגדרות הפלאגין עדיין ניסיוני. ייתכן שחלק מהשדות או הפריסות עדיין לא יוצגו כראוי.';

  @override
  String get adminPluginDetailToggle404 =>
      'החלפת הפלאגין נכשלה. השרת לא הצליח למצוא את גרסת הפלאגין הזו. נסה לרענן תוספים ולאחר מכן נסה שוב.';

  @override
  String get adminPluginDetailToggleDioError =>
      'החלפת הפלאגין נכשלה. אנא בדוק את יומני השרת לפרטים.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'הגדרות $name';
  }

  @override
  String get adminPluginDetailDetails => 'פרטים';

  @override
  String get adminPluginDetailDeveloper => 'מפתח';

  @override
  String get adminPluginDetailRepository => 'מאגר';

  @override
  String get adminPluginDetailBundled => 'צרור';

  @override
  String get adminPluginDetailEnablePlugin => 'אפשר פלאגין';

  @override
  String get adminPluginDetailRestartRequired =>
      'נדרשת הפעלה מחדש של השרת כדי שהשינויים ייכנסו לתוקף.';

  @override
  String get adminPluginDetailRemovalPending =>
      'תוסף זה יוסר לאחר הפעלה מחדש של השרת.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'תוסף זה לא תקין וייתכן שלא יפעל כראוי.';

  @override
  String get adminPluginDetailNotSupported =>
      'תוסף זה אינו נתמך על ידי גרסת השרת הנוכחית.';

  @override
  String get adminPluginDetailSuperseded =>
      'תוסף זה הוחלף על ידי גרסה חדשה יותר.';

  @override
  String adminReposLoadFailed(String error) {
    return 'טעינת המאגרים נכשלה: $error';
  }

  @override
  String get adminReposRemoveTitle => 'הסר מאגר';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'האם להסיר את \"$name\"?';
  }

  @override
  String get adminReposRemove => 'הסר';

  @override
  String adminReposSaveFailed(String error) {
    return 'שמירת המאגרים נכשלה: $error';
  }

  @override
  String get adminReposEmpty => 'לא מוגדרים מאגרים';

  @override
  String get adminReposEmptySubtitle => 'הוסף מאגר כדי לעיין בתוספים זמינים';

  @override
  String get adminReposUnnamed => '(ללא שם)';

  @override
  String get adminReposEditTitle => 'ערוך מאגר';

  @override
  String get adminReposAddTitle => 'הוסף מאגר';

  @override
  String get adminReposUrl => 'כתובת האתר של מאגר';

  @override
  String get adminReposNameHint => 'למשל Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'כתובת אתר לא חוקית';

  @override
  String get adminGeneralSettingsTitle => 'הגדרות כלליות';

  @override
  String get adminGeneralMetadataLanguage => 'שפת מטא נתונים מועדפת';

  @override
  String get adminGeneralMetadataLanguageHint => 'למשל en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'ארץ מטא נתונים מועדפת';

  @override
  String get adminGeneralMetadataCountryHint => 'למשל US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'סריקת ספרייה במקביל';

  @override
  String get adminGeneralImageEncodingLimit => 'מגבלת קידוד תמונה מקבילה';

  @override
  String get adminUnknownError => 'שגיאה לא ידועה';

  @override
  String get adminBrowse => 'עיון';

  @override
  String get adminCloseBrowser => 'סגור את הדפדפן';

  @override
  String get adminNetworkingTitle => 'רשת';

  @override
  String get adminNetworkingRestartWarning =>
      'שינויים בהגדרות הרשת עשויים לדרוש הפעלה מחדש של השרת.';

  @override
  String get adminNetworkingEnableHttps => 'הפעל HTTPS';

  @override
  String get adminNetworkingAddressHint => 'למשל 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'פרוקסי ידועים';

  @override
  String get adminNetworkingProxyHint => 'למשל 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'רשימת הלבנים';

  @override
  String get adminNetworkingBlacklist => 'רשימה שחורה';

  @override
  String get adminNetworkingAddEntry => 'הוסף ערך';

  @override
  String get adminBrandingTitle => 'מיתוג';

  @override
  String get adminBrandingLoginDisclaimer => 'כתב ויתור על כניסה';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML מוצג מתחת לטופס ההתחברות';

  @override
  String get adminBrandingCustomCss => 'CSS מותאם אישית';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS מותאם אישית הוחל על ממשק האינטרנט';

  @override
  String get adminBrandingEnableSplash => 'אפשר מסך פתיחה';

  @override
  String get adminBrandingSplashUpload => 'העלה תמונה';

  @override
  String get adminBrandingSplashUploaded => 'מסך הפתיחה עודכן';

  @override
  String get adminBrandingSplashUploadFailed => 'העלאת מסך הפתיחה נכשלה';

  @override
  String get adminBrandingSplashDeleted => 'מסך הפתיחה הוסר';

  @override
  String get adminBrandingNoSplash => 'אין מסך פתיחה מותאם אישית';

  @override
  String get adminPlaybackHwAccel => 'האצת חומרה';

  @override
  String get adminPlaybackHwAccelLabel => 'האצת חומרה';

  @override
  String get adminPlaybackEnableHwEncoding => 'אפשר קידוד חומרה';

  @override
  String get adminPlaybackQsvDevice => 'התקן QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'הפעל מפענח NVDEC משופר';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'העדף מפענח חומרה מובנה של המערכת';

  @override
  String get adminPlaybackColorDepth10Hevc => 'פענוח HEVC ב-10 סיביות';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'פענוח VP9 ב-10 סיביות';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'פענוח HEVC RExt ב-8/10 סיביות';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'פענוח HEVC RExt ב-12 סיביות';

  @override
  String get adminPlaybackHwEncodingSection => 'קידוד בחומרה';

  @override
  String get adminPlaybackAllowHevcEncoding => 'אפשר קידוד HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'אפשר קידוד AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'הפעל מקודד H.264 חסכוני של Intel';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'הפעל מקודד HEVC חסכוני של Intel';

  @override
  String get adminPlaybackToneMapping => 'מיפוי גוונים';

  @override
  String get adminPlaybackEnableTonemapping => 'הפעל מיפוי גוונים';

  @override
  String get adminPlaybackEnableVppTonemapping => 'הפעל מיפוי גוונים VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'הפעל מיפוי גוונים VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'אלגוריתם מיפוי גוונים';

  @override
  String get adminPlaybackTonemappingMode => 'מצב מיפוי גוונים';

  @override
  String get adminPlaybackTonemappingRange => 'טווח מיפוי גוונים';

  @override
  String get adminPlaybackTonemappingDesat => 'הפחתת רוויה במיפוי גוונים';

  @override
  String get adminPlaybackTonemappingPeak => 'שיא מיפוי גוונים';

  @override
  String get adminPlaybackTonemappingParam => 'פרמטר מיפוי גוונים';

  @override
  String get adminPlaybackVppTonemappingBrightness => 'בהירות מיפוי גוונים VPP';

  @override
  String get adminPlaybackVppTonemappingContrast => 'ניגודיות מיפוי גוונים VPP';

  @override
  String get adminPlaybackEncoderPreset => 'הגדרה מראש של המקודד';

  @override
  String get adminPlaybackH264Crf => 'CRF לקידוד H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF לקידוד H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'שיטת ביטול שזירה';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'הכפל את קצב הפריימים בעת ביטול שזירה';

  @override
  String get adminPlaybackAudioSection => 'שמע';

  @override
  String get adminPlaybackEnableAudioVbr => 'הפעל קידוד שמע VBR';

  @override
  String get adminPlaybackDownmixBoost => 'הגברת דאונמיקס שמע';

  @override
  String get adminPlaybackDownmixAlgorithm => 'אלגוריתם דאונמיקס לסטריאו';

  @override
  String get adminPlaybackMaxMuxingQueue => 'גודל מרבי של תור ה-muxing';

  @override
  String get adminPlaybackAutoOption => 'אוטומטי';

  @override
  String get adminPlaybackEncoding => 'קידוד';

  @override
  String get adminPlaybackEncodingThreads => 'שרשורי קידוד';

  @override
  String get adminPlaybackFallbackFont => 'אפשר גופן חלופי';

  @override
  String get adminPlaybackFallbackFontPath => 'נתיב גופן חלופי';

  @override
  String get adminPlaybackStreaming => 'הזרמה';

  @override
  String get adminResumeVideo => 'וידאו';

  @override
  String get adminResumeAudiobooks => 'ספרי שמע';

  @override
  String get adminStreamingBitrateLimit =>
      'מגבלת קצב סיביות של לקוח מרוחק (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'השאר ריק או 0 ללא הגבלה';

  @override
  String get adminTrickplayHwAccel => 'אפשר האצת חומרה';

  @override
  String get adminTrickplayHwEncoding => 'אפשר קידוד חומרה';

  @override
  String get adminTrickplayKeyFrameOnly => 'אפשר חילוץ של מסגרת מפתח בלבד';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'מהיר יותר אך דיוק נמוך יותר';

  @override
  String get adminTrickplayNonBlocking => 'ללא חסימה';

  @override
  String get adminTrickplayBlocking => 'חסימה';

  @override
  String get adminTrickplayPriorityHigh => 'גבוה';

  @override
  String get adminTrickplayPriorityAboveNormal => 'מעל הרגיל';

  @override
  String get adminTrickplayPriorityNormal => 'רגיל';

  @override
  String get adminTrickplayPriorityBelowNormal => 'מתחת לנורמה';

  @override
  String get adminTrickplayPriorityIdle => 'בהמתנה';

  @override
  String get adminTrickplayImageSettings => 'הגדרות תמונה';

  @override
  String get adminTrickplayInterval => 'מרווח (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'באיזו תדירות ללכוד פריימים';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'רוחב פיקסלים מופרדים בפסיקים (למשל 320)';

  @override
  String get adminTrickplayQuality => 'איכות';

  @override
  String get adminTrickplayQScale => 'סולם איכות';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'ערכים נמוכים יותר = איכות טובה יותר, קבצים גדולים יותר';

  @override
  String get adminTrickplayJpegQuality => 'איכות JPEG';

  @override
  String get adminTrickplayProcessing => 'עיבוד';

  @override
  String get adminTasksEmpty => 'לא נמצאו משימות מתוזמנות';

  @override
  String get adminTasksNoFilterMatch => 'אין משימות שתואמות למסנן הנוכחי';

  @override
  String get adminTaskCancelling => 'מבטל...';

  @override
  String get adminTaskRunning => 'פועל...';

  @override
  String get adminTaskNeverRun => 'לעולם אל תברח';

  @override
  String get adminTaskStop => 'עצור';

  @override
  String get adminRunningTasks => 'משימות פעילות';

  @override
  String get adminTaskRun => 'הפעל';

  @override
  String get adminTaskDetailLastExecution => 'ביצוע אחרון';

  @override
  String get adminTaskDetailStarted => 'התחיל';

  @override
  String get adminTaskDetailEnded => 'הסתיים';

  @override
  String get adminTaskDetailDuration => 'משך';

  @override
  String get adminTaskDetailErrorLabel => 'שגיאה:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'מדי יום בשעה $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'כל $day בשעה $time';
  }

  @override
  String get adminTaskTriggerStartup => 'בעת הפעלת האפליקציה';

  @override
  String get adminTaskTriggerTypeDaily => 'יומי';

  @override
  String get adminTaskTriggerTypeWeekly => 'שבועי';

  @override
  String get adminTaskTriggerTypeInterval => 'במרווח';

  @override
  String get adminTaskTriggerIntervalLabel => 'מרווח';

  @override
  String get adminTaskTriggerEveryHour => 'כל שעה';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שעות',
      two: 'שעתיים',
      one: 'שעה אחת',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'זמן';

  @override
  String get adminActivityJustNow => 'ממש עכשיו';

  @override
  String get adminActivityLastHour => 'שעה אחרונה';

  @override
  String get adminActivityToday => 'היום';

  @override
  String get adminActivityYesterday => 'אתמול';

  @override
  String get adminActivityOlder => 'ישן יותר';

  @override
  String adminActivityDaysAgo(int days) {
    return 'לפני $days ימים';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'לפני $hours שע׳';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'לפני $minutes דק׳';
  }

  @override
  String get adminActivityNow => 'עכשיו';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes דק׳';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours שע׳';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days ימים';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'הגדר יצירת תמונות Trickplay לתמונות ממוזערות של תצוגה מקדימה בעת הרצה.';

  @override
  String get adminNetworkingPublicHttpsPort => 'יציאת HTTPS ציבורית';

  @override
  String get adminNetworkingBaseUrl => 'כתובת האתר הבסיסית';

  @override
  String get adminNetworkingBaseUrlHint => 'למשל /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'יציאת HTTP ציבורית';

  @override
  String get adminNetworkingRequireHttps => 'דרוש HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'הפנה את כל הבקשות המרוחקות ל-HTTPS. אין לכך השפעה אם לשרת אין תעודה תקפה.';

  @override
  String get adminNetworkingCertPassword => 'סיסמת התעודה';

  @override
  String get adminNetworkingEnableIpv4 => 'הפעל IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'הפעל IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'רשתות LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'מסנן IP מרחוק';

  @override
  String get adminPlaybackVaapiDevice => 'מכשיר VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = אוטומטי';

  @override
  String get adminPlaybackTranscodeTempPath => 'המרת נתיב טמפ\'';

  @override
  String get adminPlaybackSegmentDeletion => 'אפשר מחיקת קטע';

  @override
  String get adminPlaybackSegmentKeep => 'שמירה על פלח (שניות)';

  @override
  String get adminPlaybackThrottleBuffering => 'חציצה של מצערת';

  @override
  String get adminPlaybackThrottleDelay => 'השהיית ויסות (שניות)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'אפשר חילוץ כתוביות בזמן אמת';

  @override
  String get adminResumeMinPct => 'אחוז מינימלי של קורות חיים';

  @override
  String get adminResumeMinPctSubtitle =>
      'יש להפעיל תוכן מעבר לאחוז הזה כדי לשמור את ההתקדמות';

  @override
  String get adminResumeMaxPct => 'אחוז קורות חיים מקסימלי';

  @override
  String get adminResumeMaxPctSubtitle => 'תוכן נחשב כנצפה במלואו לאחר אחוז זה';

  @override
  String get adminResumeMinDuration => 'משך קורות חיים מינימלי (שניות)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'פריטים קצרים מזה אינם ניתנים לחידוש';

  @override
  String get adminTrickplayScanBehavior => 'התנהגות סריקה';

  @override
  String get adminTrickplayProcessPriority => 'עדיפות תהליך';

  @override
  String get adminTrickplayTileWidth => 'רוחב אריחים';

  @override
  String get adminTrickplayTileHeight => 'גובה אריחים';

  @override
  String get adminTrickplayProcessThreads => 'עיבוד חוטים';

  @override
  String get adminTrickplayWidthResolutions => 'רזולוציות רוחב';

  @override
  String get adminMetadataDefault => 'ברירת מחדל';

  @override
  String get adminMetadataContentTypeUpdated => 'סוג התוכן עודכן';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'עדכון סוג התוכן נכשל: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'סף תגובה איטית (ms)';

  @override
  String get adminGeneralEnableSlowResponse => 'הפעל אזהרות על תגובה איטית';

  @override
  String get adminGeneralQuickConnect => 'הפעל את Quick Connect';

  @override
  String get adminGeneralSectionServer => 'שרת';

  @override
  String get adminGeneralSectionMetadata => 'מטא נתונים';

  @override
  String get adminGeneralSectionPaths => 'נתיבים';

  @override
  String get adminGeneralSectionPerformance => 'ביצועים';

  @override
  String get adminGeneralCachePath => 'נתיב מטמון';

  @override
  String get adminGeneralMetadataPath => 'נתיב מטא נתונים';

  @override
  String get adminGeneralServerName => 'שם השרת';

  @override
  String get adminGeneralDisplayLanguage => 'שפת תצוגה מועדפת';

  @override
  String get adminSettingsLoadFailed => 'טעינת ההגדרות נכשלה';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'עדכון המיפויים נכשל: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'מגבלת זמן: $duration';
  }

  @override
  String get folders => 'תיקיות';

  @override
  String get libraries => 'ספריות';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay מושבת';

  @override
  String get syncPlayDisabledMessage =>
      'אפשר את SyncPlay בהגדרות כדי להשתמש בהפעלה מסונכרנת.';

  @override
  String get syncPlayServerUnsupportedTitle => 'השרת אינו נתמך';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay דורש שרת Jellyfin. השרת הנוכחי אינו תומך בו.';

  @override
  String get syncPlayGroupFallbackName => 'קבוצת SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'קבוצת SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משתתפים',
      one: 'משתתף $count',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'התעלם לחכות';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'אל תחזיק את הקבוצה למעלה בזמן שהמכשיר הזה מאחסן';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'המשך באופן מקומי מבלי לחכות לחברים איטיים';

  @override
  String get syncPlayRepeat => 'חזרה';

  @override
  String get syncPlayRepeatSubtitle => 'נגן שוב פריט אחד או את כל התור';

  @override
  String get syncPlayRepeatOne => 'אחד';

  @override
  String get syncPlayShuffleSubtitle => 'נגן את התור לפי הסדר או באקראי';

  @override
  String get syncPlayShuffleModeShuffled => 'ערבב';

  @override
  String get syncPlayShuffleModeSorted => 'ממוין';

  @override
  String get syncPlayParticipantYou => 'אתה';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'אין כלום בתור עדיין';

  @override
  String get syncPlayOthersCanJoinHint =>
      'אחרים יכולים להצטרף ממסך SyncPlay שלהם כל עוד הקבוצה הזו קיימת.';

  @override
  String get syncPlaySyncCurrentQueue => 'סנכרן את תור ההשמעה הנוכחי';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'החלף את התור הקבוצתי במה שמתנגן במקום';

  @override
  String get syncPlayLeaveGroup => 'עזוב את הקבוצה';

  @override
  String get syncPlayGroupQueue => 'תור לקבוצות';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'פריט $index';
  }

  @override
  String get syncPlayPlayNow => 'שחק עכשיו';

  @override
  String get syncPlayCreateNewGroup => 'צור קבוצה חדשה';

  @override
  String get syncPlayCreateGroupSubtitle => 'צפה יחד עם כל מי שמצטרף';

  @override
  String get syncPlayGroupName => 'שם הקבוצה';

  @override
  String get syncPlayDefaultGroupName => 'קבוצת SyncPlay שלי';

  @override
  String get syncPlayCreateGroup => 'צור קבוצה';

  @override
  String get syncPlayAvailableGroups => 'קבוצות זמינות';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'קבוצות זמינות · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'אין קבוצות זמינות';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'קבוצות שאנשים אחרים יוצרים בשרת זה יופיעו כאן.';

  @override
  String get syncPlayJoinGroupQuestion => 'להצטרף לקבוצת SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'הצטרפות לקבוצת SyncPlay עשויה להחליף את תור הניגון הנוכחי שלך. להמשיך?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'הצטרפות לקבוצה עשויה להחליף את תור הניגון הנוכחי שלך.';

  @override
  String get syncPlayJoin => 'הצטרף';

  @override
  String get syncPlayStateIdle => 'בהמתנה';

  @override
  String get syncPlayStateWaiting => 'ממתין';

  @override
  String get syncPlayStatePaused => 'מושהה';

  @override
  String get syncPlayStatePlaying => 'מתנגן';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName הצטרף לקבוצת SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName עזב את קבוצת SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'גישת SyncPlay נדחתה';

  @override
  String get syncPlayAccessDeniedMessage =>
      'אין לך גישה לפריט אחד או יותר בקבוצת SyncPlay זו. בקש מבעל הקבוצה לאמת את הרשאות הספרייה או לבחור תור אחר.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'מסנכרן את ההפעלה עם $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'חיפוש קולי אינו זמין.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'הפעלה ישירה של Dolby Vision נכשלה';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'הפעלה ישירה נכשלה עבור זרם Dolby Vision זה. לנסות שוב להשתמש בטרנסקוד השרת?';

  @override
  String get retryWithTranscode => 'נסה שוב עם ההמרה';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision לא נתמך';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'מכשיר זה אינו יכול לפענח תוכן Dolby Vision ישירות. השתמש ב-HDR10 fallback או בקש המרת קידוד שרת.';

  @override
  String get rememberMyChoice => 'זכור את הבחירה שלי';

  @override
  String get playHdr10Fallback => 'הפעל HDR10 חזרה';

  @override
  String get requestTranscode => 'בקש טרנסקוד';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# שורות התגלו',
      two: '# שורות התגלו',
      one: '# שורה התגלתה',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'ראה הכל';

  @override
  String get noItems => 'אין פריטים';

  @override
  String get switchUser => 'החלף משתמש';

  @override
  String get remoteControl => 'שלט רחוק';

  @override
  String get mediaBarLoading => 'טוען סרגל מדיה...';

  @override
  String get mediaBarError => 'טעינת סרגל המדיה נכשלה';

  @override
  String get offlineServerUnavailable =>
      'מחובר לאינטרנט, אך השרת הנוכחי אינו זמין.';

  @override
  String get offlineNoInternet => 'אתה במצב לא מקוון. רק תוכן שהורד זמין.';

  @override
  String get offlineFileNotAvailable => 'הקובץ אינו זמין';

  @override
  String get offlineSwitchServer => 'החלף שרת';

  @override
  String get offlineSavedMedia => 'הורדות';

  @override
  String get offlineBannerTitle => 'אתה במצב לא מקוון';

  @override
  String get offlineBannerSubtitle => 'מוצגות ההורדות שלך';

  @override
  String get serverUnreachableBannerTitle => 'לא ניתן להגיע לשרת שלך';

  @override
  String get serverUnreachableBannerSubtitle => 'מפעיל מההורדות עד שיחזור';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'השמעה מרחוק';

  @override
  String castControlFailed(String error) {
    return 'בקרת Cast נכשלה: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'בקרות $kind';
  }

  @override
  String get castDeviceVolume => 'עוצמת הקול של המכשיר';

  @override
  String get castVolumeUnavailable => 'לא זמין';

  @override
  String castStopKind(String kind) {
    return 'עצור $kind';
  }

  @override
  String get audioLabel => 'שמע';

  @override
  String get subtitlesLabel => 'כתוביות';

  @override
  String get pinConfirmTitle => 'אשר את ה-PIN';

  @override
  String get pinSetTitle => 'הגדר PIN';

  @override
  String get pinEnterTitle => 'הזן PIN';

  @override
  String get pinReenterToConfirm => 'הזן מחדש את ה-PIN שלך כדי לאשר';

  @override
  String pinEnterNDigit(int length) {
    return 'הזן PIN בן $length ספרות';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'הזן את ה-PIN בן $length הספרות שלך';
  }

  @override
  String get kidsMode => 'מצב ילדים';

  @override
  String get kidsModeSubtitle =>
      'פשט את האפליקציה ונעל את היציאה באמצעות קוד PIN';

  @override
  String get kidsModeExit => 'צא ממצב ילדים';

  @override
  String get kidsModeExitSubtitle =>
      'הזן את קוד ה-PIN כדי לחזור לאפליקציה המלאה';

  @override
  String get kidsModeNoPin =>
      'לא מוגדר קוד PIN למצב ילדים במכשיר זה, ולכן מצב הילדים נשאר פעיל. ניקוי נתוני האפליקציה יכבה אותו.';

  @override
  String get kidsShowsTitle => 'הסדרות שלי';

  @override
  String get kidsShowsSayIt => 'אמור את זה';

  @override
  String get kidsShowsSpellIt => 'איית את זה';

  @override
  String get kidsShowsEmpty => 'אין כאן סדרות עדיין';

  @override
  String get kidsSpellPickLetter => 'בחר אות';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'לא נמצא כלום בשם “$letters”';
  }

  @override
  String get kidsSpellTryAnother => 'נסה אות אחרת, או בחר אחת מאלה';

  @override
  String get kidsMoviesTitle => 'הסרטים שלי';

  @override
  String get kidsMoviesEmpty => 'אין כאן סרטים עדיין';

  @override
  String get kidsGamesTitle => 'המשחקים שלי';

  @override
  String get kidsGamesEmpty => 'אין כאן משחקים עדיין';

  @override
  String kidsHomeGreeting(String name) {
    return 'היי, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'בקש מ-$names';
  }

  @override
  String get kidsModeAskSubtitle => 'שולח להם הודעה לכבות את מצב הילדים';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first או $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'ממתין לתשובה מ-$names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title אישר';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title אמר שלא עכשיו';
  }

  @override
  String get kidsModeAskEnded => 'אף אחד לא ענה. אפשר לבקש שוב מאוחר יותר.';

  @override
  String get kidsModeAskFailed => 'ההודעה לא נשלחה. נסה שוב.';

  @override
  String kidsAskTitle(String name) {
    return '$name מבקש לצאת ממצב ילדים';
  }

  @override
  String kidsAskBody(String name) {
    return 'אישור הבקשה יכבה את מצב ילדים במכשיר שבו $name משתמש.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'מצב ילדים נכבה עבור $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'מצב ילדים נשאר פועל עבור $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title כבר ענה';
  }

  @override
  String get kidsAskGone => 'הבקשה הזו הסתיימה';

  @override
  String get kidsAskInKidsMode =>
      'מכשיר זה נמצא במצב ילדים, ולכן מבוגר צריך לענות מהמכשיר שלו.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'הזן את קוד ה-PIN של מצב ילדים כדי לעבור אל $name';
  }

  @override
  String get kidsPlayerWords => 'מילים על המסך';

  @override
  String get kidsPlayerAlmostDone => 'כמעט סיימנו!';

  @override
  String get pinIncorrect => 'PIN שגוי';

  @override
  String pinTryAgainIn(String wait) {
    return 'יותר מדי ניסיונות. נסה שוב בעוד $wait.';
  }

  @override
  String get pinMismatch => 'מספרי ה-PIN אינם תואמים';

  @override
  String get pinForgot => 'שכחת PIN?';

  @override
  String get pinClear => 'נקה';

  @override
  String get pinBackspace => 'מחיקה לאחור';

  @override
  String get quickConnectAuthorized => 'בקשת Quick Connect אושרה.';

  @override
  String get quickConnectInvalidOrExpired =>
      'קוד Quick Connect אינו חוקי או שפג תוקפו.';

  @override
  String get quickConnectNotSupported => 'Quick Connect אינו נתמך בשרת זה.';

  @override
  String get quickConnectAuthorizeFailed => 'אישור קוד Quick Connect נכשל.';

  @override
  String get quickConnectDisabled => 'Quick Connect מושבת בשרת זה.';

  @override
  String get quickConnectForbidden =>
      'החשבון שלך אינו יכול לאשר בקשת Quick Connect זו.';

  @override
  String get quickConnectNotFound => 'קוד Quick Connect לא נמצא. נסה קוד חדש.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect נכשל: $message';
  }

  @override
  String get quickConnectEnterCode => 'הזן קוד';

  @override
  String get quickConnectAuthorize => 'אשר';

  @override
  String remoteCommandFailed(String error) {
    return 'הפקודה נכשלה: $error';
  }

  @override
  String get remoteControlTitle => 'שלט רחוק';

  @override
  String get remoteFailedToLoadSessions => 'טעינת ההפעלות נכשלה';

  @override
  String get remoteNoSessions => 'אין הפעלות ניתנות לשליטה';

  @override
  String get remoteStartPlayback => 'התחל הפעלה במכשיר אחר';

  @override
  String get unknownUser => 'לא ידוע';

  @override
  String get unknownItem => 'לא ידוע';

  @override
  String get remoteNothingPlaying => 'שום דבר לא מתנגן בסשן הזה';

  @override
  String get castingStarted => 'ההעברה החלה במכשיר שנבחר';

  @override
  String castingFailed(String error) {
    return 'התחלת ה-Cast נכשלה: $error';
  }

  @override
  String get noRemoteDevices => 'אין התקני השמעה מרחוק זמינים.';

  @override
  String get noRemoteDevicesIos =>
      'אין התקני השמעה מרחוק זמינים.\n\nב-iOS, יעדי AirPlay עשויים להיות לא זמינים בסימולטור.';

  @override
  String get trackActionPlayNext => 'שחק הבא';

  @override
  String get trackActionViewDetails => 'הצג פרטים';

  @override
  String get trackActionAddToQueue => 'הוסף לתור';

  @override
  String get trackActionAddToPlaylist => 'הוסף לפלייליסט';

  @override
  String get trackActionCancelDownload => 'בטל הורדה';

  @override
  String get trackActionDeleteFromPlaylist => 'מחק מרשימת ההשמעה';

  @override
  String get trackActionMoveUp => 'לזוז למעלה';

  @override
  String get trackActionMoveDown => 'לזוז למטה';

  @override
  String get trackActionRemoveFromFavorites => 'הסר מהמועדפים';

  @override
  String get trackActionAddToFavorites => 'הוסף למועדפים';

  @override
  String get trackActionGoToAlbum => 'עבור לאלבום';

  @override
  String get trackActionGoToArtist => 'עבור אל אמן';

  @override
  String trackActionDownloading(String name) {
    return 'מוריד את $name...';
  }

  @override
  String get trackActionDeletedFile => 'נמחק קובץ שהורד';

  @override
  String get trackActionDeleteFileFailed => 'לא ניתן למחוק את הקובץ שהורד';

  @override
  String get shuffleBy => 'ערבב לפי';

  @override
  String get shuffleLibrary => 'ספרייה';

  @override
  String get shuffleGenre => 'ז\'אנר';

  @override
  String get posterDisplayTitle => 'תצוגה';

  @override
  String get posterImageType => 'סוג תמונה';

  @override
  String get imageTypePoster => 'פוסטר';

  @override
  String get imageTypeThumbnail => 'תמונה ממוזערת';

  @override
  String get imageTypeBanner => 'באנר';

  @override
  String get playlistAddFailed => 'ההוספה לפלייליסט נכשלה';

  @override
  String get playlistCreateFailed => 'יצירת רשימת השמעה נכשלה';

  @override
  String get playlistNew => 'רשימת השמעה חדשה';

  @override
  String get playlistCreate => 'יצירה';

  @override
  String get playlistCreateNew => 'צור רשימת השמעה חדשה';

  @override
  String get playlistNoneFound => 'לא נמצאו רשימות השמעה';

  @override
  String get addToPlaylist => 'הוסף לפלייליסט';

  @override
  String get removeFromPlaylist => 'הסר מהפלייליסט';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'להסיר את $item מהפלייליסט $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'ההסרה מהפלייליסט נכשלה';

  @override
  String get lyricsNotAvailable => 'אין מילים זמינות';

  @override
  String get upNext => 'למעלה הבא';

  @override
  String get playNext => 'שחק הבא';

  @override
  String get stillWatchingContent => 'ההשמעה הושהתה. אתה עדיין צופה?';

  @override
  String get stillWatchingStop => 'עצור';

  @override
  String get stillWatchingContinue => 'המשך';

  @override
  String skipSegment(String segment) {
    return 'דלג על $segment';
  }

  @override
  String get liveTv => 'טלוויזיה בשידור חי';

  @override
  String get continueWatchingAndNextUp => 'המשך בצפייה ובהמשך';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'מוריד $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'מוריד את $fileName';
  }

  @override
  String get nextEpisode => 'הפרק הבא';

  @override
  String get moreFromThisSeason => 'עוד מהעונה הזו';

  @override
  String get playerTooltipPlaybackSpeed => 'מהירות השמעה';

  @override
  String get playerTooltipCastControls => 'בקרות שידור';

  @override
  String get playerTooltipPlaybackQuality => 'קצב סיביות';

  @override
  String get playerTooltipEnterFullscreen => 'היכנס למסך מלא';

  @override
  String get playerTooltipExitFullscreen => 'צא ממסך מלא';

  @override
  String get playerTooltipFloatOnTop => 'צף למעלה';

  @override
  String get playerTooltipExitFloatOnTop => 'השבת את הציפה למעלה';

  @override
  String get playerTooltipPictureInPicture => 'תמונה בתוך תמונה';

  @override
  String get playerTooltipExitPictureInPicture => 'צא מתמונה בתוך תמונה';

  @override
  String get playerPlayingInPictureInPicture => 'מתנגן בתמונה בתוך תמונה';

  @override
  String get playerTooltipLockLandscape => 'מנעול נוף';

  @override
  String get playerTooltipUnlockOrientation => 'אפשר סיבוב';

  @override
  String get playerTooltipPrevious => 'הקודם';

  @override
  String get playerTooltipSeekBack => 'חפש בחזרה';

  @override
  String get playerTooltipSeekForward => 'חפש קדימה';

  @override
  String get playerTooltipMinimize => 'מזער נגן';

  @override
  String get miniPlayerOpenPlayer => 'פתח נגן';

  @override
  String get contextMenuMarkWatched => 'סמן כנצפית';

  @override
  String get contextMenuMarkUnwatched => 'סמן כלא נצפה';

  @override
  String get contextMenuAddToFavorites => 'הוסף למועדפים';

  @override
  String get contextMenuRemoveFromFavorites => 'הסר מהמועדפים';

  @override
  String get contextMenuGoToSeason => 'מעבר לעונה';

  @override
  String get contextMenuGoToSeries => 'לך לסדרה';

  @override
  String get contextMenuHideFromContinueWatching => 'הסתר מ\"המשך לצפות\"';

  @override
  String get contextMenuHideFromNextUp => 'הסתר מ\"הבא בתור\"';

  @override
  String get contextMenuAddToCollection => 'הוסף לאוסף';

  @override
  String get contextMenuRemoveFromCollection => 'הסר מהאוסף';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'להסיר את $item מתוך $collection? הפריט יישאר בספרייה שלך.';
  }

  @override
  String get removeFromCollectionFailed => 'ההסרה מהאוסף נכשלה';

  @override
  String get settingsAdministrationSubtitle => 'גש ללוח ניהול השרת';

  @override
  String get settingsDynamicContent => 'תוכן דינמי';

  @override
  String get settingsDynamicContentSubtitle => 'סרגל מדיה ושכבות-על חזותיות';

  @override
  String get settingsAboutSubtitle => 'גרסת האפליקציה, מידע משפטי וקרדיטים';

  @override
  String get settingsSortServersBy => 'מיין שרתים לפי';

  @override
  String get settingsLastUsed => 'בשימוש אחרון';

  @override
  String get settingsAlphabetical => 'אלפביתי';

  @override
  String get settingsAllowSelfSignedCerts => 'אפשר תעודות בחתימה עצמית';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'תן אמון בשרתים המשתמשים בתעודות TLS בחתימה עצמית או מרשות אישורים פרטית. הפעל רק עבור שרתים שבשליטתך. פעולה זו משביתה את אימות התעודות בכל החיבורים.';

  @override
  String get untrustedServerCertificate =>
      'האישור של שרת זה אינו מהימן. אם זה השרת שלך והוא משתמש באישור בחתימה עצמית או באישור פרטי, באפשרותך לאפשר אותו כאן.';

  @override
  String get clientCertTitle => 'אישור לקוח';

  @override
  String clientCertHost(String host) {
    return 'אישור עבור $host';
  }

  @override
  String get clientCertChooseFile => 'בחר קובץ';

  @override
  String get clientCertPassword => 'סיסמת אישור';

  @override
  String get clientCertStartUpload => 'שלח מהטלפון';

  @override
  String get clientCertUploadHint =>
      'סרוק קוד זה באמצעות הטלפון, או פתח את הכתובת בדפדפן שלו, ולאחר מכן בחר את הקובץ והזן את הסיסמה שלו.';

  @override
  String get clientCertStopUpload => 'הפסק להמתין';

  @override
  String get clientCertNoFileData => 'לא ניתן לקרוא את הקובץ. נסה שוב.';

  @override
  String get clientCertPickFailed => 'לא ניתן לפתוח את בורר הקבצים.';

  @override
  String get clientCertUploadFailed =>
      'לא ניתן להפעיל את עמוד ההעלאה. נסה שוב.';

  @override
  String get clientCertNoSecureStorage =>
      'למכשיר זה אין אחסון מאובטח, ולכן לא ניתן לשמור את האישור. ב-Linux, התקן את libsecret ונסה שוב.';

  @override
  String get clientCertDecodeFailed =>
      'לא ניתן לקרוא קובץ זה כאישור. ודא שמדובר בקובץ .p12 או .pfx.';

  @override
  String get clientCertWrongPassword => 'הסיסמה הזו אינה פותחת את האישור.';

  @override
  String get clientCertRequired =>
      'שרת זה דורש אישור לקוח (mTLS). הוסף אישור עבור מארח זה כדי להמשיך.';

  @override
  String clientCertExpired(String date) {
    return 'תוקף האישור עבור שרת זה פג בתאריך $date. החלף אותו כדי להמשיך.';
  }

  @override
  String get clientCertAddButton => 'הוסף אישור לקוח';

  @override
  String get settingsClientCertificates => 'אישורי לקוח';

  @override
  String get settingsClientCertificatesSubtitle =>
      'אישורים שאפליקציה זו מציגה לשרתים הדורשים אותם (mTLS)';

  @override
  String get clientCertSubject => 'נושא';

  @override
  String clientCertExpires(String date) {
    return 'פג תוקף ב-$date';
  }

  @override
  String get clientCertReplace => 'החלף';

  @override
  String get clientCertAdd => 'הוסף אישור';

  @override
  String get clientCertAddHostPrompt => 'איזה מארח שרת דורש אישור?';

  @override
  String get itemBlockedByParentalControls => 'פריט זה אינו זמין';

  @override
  String get blockedRatingsCeilingHint =>
      'חסימת דירוג חוסמת גם כל דירוג מחמיר יותר.';

  @override
  String get blockedRatingsUnrankedSection => 'חוסם רק את הדירוג הזה';

  @override
  String get settingsHomePage => 'עמוד הבית';

  @override
  String get settingsTwentyFourHourClock => 'שעון 24 שעות';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'השתמש בעיצוב זמן של 24 שעות בכל מקום שבו השעון מוצג';

  @override
  String get settingsDateFormat => 'פורמט תאריך';

  @override
  String get settingsDateFormatDescription =>
      'בחר בין חודש-יום, יום-חודש או ברירת המחדל של האזור עבור תאריכי לוח שנה ותאריכי יציאה';

  @override
  String get dateFormatSystem => 'ברירת מחדל של האזור';

  @override
  String get dateFormatMonthDay => 'חודש / יום (נוב\' 10)';

  @override
  String get dateFormatDayMonth => 'יום / חודש (10 נוב\')';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'הצג את כפתור \'הפתע אותי\' בסרגל הניווט';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'הצג את לחצן הז\'אנרים בסרגל הניווט';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'הצג את לחצן המועדפים בסרגל הניווט';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'הצג את כפתור הטלוויזיה החיה בסרגל הניווט כאשר לשרת יש ספריית שידור חי';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'הצג את לחצן הספריות בסרגל הניווט';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'הצג את לחצן Seerr בסרגל הניווט';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'הצג תמיד תוויות טקסט בסרגל הניווט העליון';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'החלף את נראות דף הבית לכל ספריה. הפעל מחדש את Moonfin כדי שהשינויים ייכנסו לתוקף.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'סרגל מדיה ותצוגות מקדימות מקומיות';

  @override
  String get settingsVisualOverlays => 'שכבות חזותיות';

  @override
  String get settingsSeasonalSurprise => 'הפתעה עונתית';

  @override
  String get useNativeEmulator => 'אמולציה מקורית';

  @override
  String get useNativeEmulatorSubtitle =>
      'שחק במשחקים באמצעות ליבות מקוריות במקום נגן האינטרנט EmulatorJS';

  @override
  String get emulatorCores => 'ליבות אמולטור';

  @override
  String get emulatorCoresSubtitle =>
      'הורד מערכות כדי לשחק במשחקים באופן מקורי';

  @override
  String get emulatorCoresDescription =>
      'בחר אילו מערכות להתקין. הליבות מסופקות על ידי פרויקט libretro ומאפשרות למשחקים לרוץ באופן מקורי במקום בתצוגת דפדפן.';

  @override
  String get emulatorCoreDownloading => 'מוריד';

  @override
  String get emulatorCoreUnavailable => 'לא זמין למכשיר זה';

  @override
  String get emulatorCoreDownloadFailed =>
      'לא ניתן להוריד את הליבה. בדוק את החיבור ונסה שוב.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'אפס את הגדרות $system לברירת המחדל';
  }

  @override
  String get emulatorCoreSettingsReset => 'ההגדרות אופסו לברירת המחדל.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'לא ניתן לאפס את ההגדרות. בדוק את החיבור ונסה שוב.';

  @override
  String get downloadedGames => 'משחקים שהורדו';

  @override
  String get downloadedGamesSubtitle => 'פנה מקום שתופסים קובצי משחקים';

  @override
  String get downloadedGamesDescription =>
      'משחקים מועתקים למכשיר זה לפני שהם מופעלים. הסר משחקים שסיימת כדי לפנות מקום. השמירות נשמרות בשרת ואינן נמחקות.';

  @override
  String get downloadedGamesEmpty => 'עדיין לא הורדו משחקים למכשיר זה.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count משחקים, $size';
  }

  @override
  String get removeAllDownloadedGames => 'הסר הכול';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'להסיר את $title ממכשיר זה? המשחק יורד מחדש בפעם הבאה שתשחק בו.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'להסיר את כל המשחקים שהורדו ממכשיר זה? הם יורדו מחדש בפעם הבאה שתשחק בהם.';

  @override
  String get settingsHigh => 'גבוה';

  @override
  String get settingsLow => 'נמוך';

  @override
  String get settingsCustomPath => 'נתיב מותאם אישית';

  @override
  String get settingsEnterDownloadFolderPath => 'הזן נתיב תיקיית הורדה';

  @override
  String get settingsConcurrentDownloads => 'הורדות במקביל';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'מספר פריטים מקסימלי להורדה בבת אחת.';

  @override
  String get settingsAppInfo => 'מידע על אפליקציה';

  @override
  String get settingsReportAnIssue => 'דווח על בעיה';

  @override
  String get settingsReportAnIssueSubtitle => 'פתח את מעקב הבעיות ב- GitHub';

  @override
  String get settingsJoinDiscord => 'הצטרף ל-Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'צ\'אט עם הקהילה';

  @override
  String get settingsJoinTheDiscord => 'הצטרף ל-Discord';

  @override
  String get settingsSupportMoonfin => 'תמכו ב- Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'תרום כוס קפה למפתח';

  @override
  String get settingsLegal => 'משפטי';

  @override
  String get settingsLicenses => 'רישיונות';

  @override
  String get settingsOpenSourceLicenseNotices => 'הודעות רישיון קוד פתוח';

  @override
  String get settingsPrivacyPolicy => 'מדיניות פרטיות';

  @override
  String get settingsPrivacyPolicySubtitle => 'כיצד Moonfin מטפל בנתונים שלך';

  @override
  String get settingsCheckForUpdates => 'בדוק אם קיימים עדכונים';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'בדוק את המהדורה האחרונה של Moonfin';

  @override
  String get settingsBoth => 'שניהם';

  @override
  String get settingsShuffleContentTypeFilter => 'ערבב מסנן סוג תוכן';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'אפשרויות רצועות שמע, עיבוד והעברה ישירה (Passthrough)';

  @override
  String get settingsAutomationAndQueueSubtitle => 'השמעה ורצף אוטומטיים';

  @override
  String get settingsSyncplaySubtitle =>
      'צפה עם חברים בשרת זה, כולם מסונכרנים יחד';

  @override
  String get settingsSkipIntrosAndOutros => 'לדלג על Intros ו-Outros?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'מקטעי $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'ספירה לאחור של מקטע מדיה';

  @override
  String get settingsProgressBar => 'סרגל התקדמות';

  @override
  String get settingsTimer => 'טיימר';

  @override
  String get settingsNone => 'ללא';

  @override
  String get settingsSkipButtonAutoHide => 'הסתרה אוטומטית של כפתור הדילוג';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'הסתר אוטומטית את כפתור הדילוג על פתיח וסיום לאחר מספר שניות.';

  @override
  String get settingsPromptUser => 'משתמש מהיר';

  @override
  String get settingsSkip => 'דלג';

  @override
  String get settingsDoNothing => 'אל תעשה כלום';

  @override
  String get settingsMaxBitrateDescription =>
      'הגבל את קצב הסיביות של הסטרימינג. תוכן מעל סף זה יועבר להמרה כדי להתאים.';

  @override
  String get settingsMaxResolutionDescription =>
      'הגבל את הרזולוציה המקסימלית שהשחקן יבקש. תוכן ברזולוציה גבוהה יותר יקודד למטה.';

  @override
  String get settingsPlayerZoomDescription =>
      'אופן התאמת הווידאו למסך. \'מילוי מסך\' מגדיל את התמונה עד שהיא ממלאת את המסך וחותך את הקצוות. הוא אינו מזהה פסים שחורים.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'מנוע השמעה (אנדרואיד TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'בחר את מנוע ההשמעה המוגדר כברירת מחדל במכשירי Android TV. השינויים חלים על הפעלת ההשמעה הבאה.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (מומלץ)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (מורשת)';

  @override
  String get settingsRedetectDisplay => 'זהה תצוגה מחדש';

  @override
  String get settingsRedetectDisplayDescription =>
      'שאל את הטלוויזיה שוב באילו פורמטי HDR היא תומכת. השתמש באפשרות זו אם כותרי Dolby Vision או HDR10 עוברים קידוד מחדש לאחר שהטלוויזיה או הרסיבר הודלקו מאוחר.';

  @override
  String get settingsDisplayIsSdr => 'הטלוויזיה שלי אינה תומכת ב-HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'הפסק לדווח על תמיכה ב-HDR עבור תצוגה זו. השתמש באפשרות זו רק אם הזיהוי ממשיך לדווח על HDR שהטלוויזיה שלך אינה יכולה להציג בפועל.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'התצוגה זוהתה מחדש: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'לא זוהו פורמטי HDR';

  @override
  String get settingsDisplayMarkedSdr => 'התצוגה נשמרה כ-SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision סתירה';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'התנהגות עבור כותרי Dolby Vision במכשירים ללא פענוח Dolby Vision.';

  @override
  String get settingsAskEachTime => 'תשאל כל פעם';

  @override
  String get settingsPreferHdr10Fallback => 'העדיפו HDR10 fallback';

  @override
  String get settingsPreferServerTranscode => 'העדיפו טרנסקוד שרת';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 הפעלה ישירה';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'קובע אם זרמים בשכבת שיפור בפרופיל Dolby Vision 7 צריכים לכוון הפעלה.';

  @override
  String get settingsAutoAftkrtEnabled => 'אוטומטי';

  @override
  String get settingsEnabledOnThisDevice => 'מופעל';

  @override
  String get settingsDisabledPreferTranscode => 'כבוי';

  @override
  String get settingsResumeRewindDescription =>
      'בעת חידוש השמעה (מתוך המשך צפייה או מדף פריט מדיה), כמה שניות יש להחזיר לאחור?';

  @override
  String get settingsUnpauseRewindDescription =>
      'בעת חידוש השמעה לאחר לחיצה על כפתור ההשהיה, כמה שניות יש להחזיר לאחור?';

  @override
  String get settingsSkipBackLengthDescription =>
      'כמה שניות לקפוץ אחורה לאחר לחיצה על כפתור ההרצה לאחור.';

  @override
  String get settingsOneSecond => 'שנייה אחת';

  @override
  String get settingsThreeSeconds => '3 שניות';

  @override
  String get settingsFortyFiveSeconds => '45 שניות';

  @override
  String get settingsSixtySeconds => '60 שניות';

  @override
  String get settingsSkipForwardLengthDescription =>
      'כמה שניות לקפוץ קדימה לאחר לחיצה על כפתור ההרצה קדימה.';

  @override
  String get settingsHideControlsAfter => 'הסתר פקדים אחרי';

  @override
  String get settingsHideControlsAfterDescription =>
      'משך הזמן שפקדי הנגן נשארים על המסך לאחר לחיצת הכפתור, ההקשה או תזוזת העכבר האחרונה.';

  @override
  String get settingsHdrControlsDimming => 'עמעם פקדים ב-HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'צבע לבן נראה בהיר הרבה יותר לצד וידאו HDR, ולכן פקדי הנגן מעומעמים במידה זו במהלך הניגון.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 למפענח חיצוני';

  @override
  String get settingsCinemaMode => 'מצב קולנוע';

  @override
  String get settingsCinemaModeSubtitle =>
      'שחק טריילרים/פררוולים לפני תכונה ראשית';

  @override
  String get settingsCinemaModeEpisodes => 'מצב קולנוע לפרקים';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'נגן גם קטעי פתיחה (Prerolls) לפני פרקי סדרות';

  @override
  String get settingsNextUpDisplayDescription =>
      'מורחב מציג כרטיס מלא עם גרפיקה ותיאור של פרק. Minimal מציג שכבת-על קומפקטית של ספירה לאחור. מושבת מסתיר את ההנחיה לחלוטין.';

  @override
  String get settingsShort => 'קצר';

  @override
  String get settingsLong => 'ארוך';

  @override
  String get settingsVeryLong => 'ארוך מאוד';

  @override
  String get settingsVideoStartDelay => 'עיכוב תחילת וידאו';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'ניגון ישיר לשידור חי';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'אפשר הפעלה ישירה עבור טלוויזיה בשידור חי';

  @override
  String get settingsOpenGroups => 'פתח צפיות משותפות';

  @override
  String get settingsOpenGroupsSubtitle =>
      'פתח צפייה משותפת או הצטרף לאחת פעילה';

  @override
  String get settingsSyncplayEnabled => 'צפיות משותפות';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'צפה עם חברים בשרת זה, כולם מסונכרנים יחד';

  @override
  String get settingsSyncplayButton => 'כפתור צפיות משותפות';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'הצג את כפתור הצפיות המשותפות בסרגל הניווט';

  @override
  String get settingsSyncplayAdvancedCorrection => 'תיקון מתקדם';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle => 'השהיות וקיזוז נוסף';

  @override
  String get settingsSyncplaySyncCorrection => 'תיקון סנכרון';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'שמור שמכשיר זה יישאר מסונכרן עם החדר';

  @override
  String get settingsSyncplaySpeedToSync => 'מהירות לסנכרון';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'נגן מעט מהר או לאט יותר כדי להשלים פער';

  @override
  String get settingsSyncplaySkipToSync => 'דלג לסנכרון';

  @override
  String get settingsSyncplaySkipToSyncSubtitle => 'קפוץ קדימה כשהפער גדול מדי';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'השהיית מהירות מינימלית';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'השהיית מהירות מרבית';

  @override
  String get settingsSyncplaySpeedDuration => 'מהירות משך';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'השהיית דילוג מינימלית';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay קיזוז נוסף';

  @override
  String get onNow => 'פועל עכשיו';

  @override
  String get collections => 'אוספים';

  @override
  String get lastPlayed => 'שיחק לאחרונה';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'נוספו לאחרונה ב-$libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return '$libraryName שיצאו לאחרונה';
  }

  @override
  String get autoplayNextEpisode => 'הפעלה אוטומטית של הפרק הבא';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'הפעל אוטומטית את הפרק הבא כשהוא זמין.';

  @override
  String get skipSilenceTitle => 'דלג על שקט';

  @override
  String get skipSilenceSubtitle =>
      'דלג אוטומטית על מקטעי שמע שקטים כשהזרם תומך בכך.';

  @override
  String get allowExternalAudioEffectsTitle => 'אפשר אפקטי שמע חיצוניים';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'אפשר לאפליקציות אקולייזר ואפקטים (למשל Wavelet) להתחבר להפעלות Media3.';

  @override
  String get disableTunnelingTitle => 'השבת מנהור';

  @override
  String get disableTunnelingSubtitle =>
      'אלץ הפעלה ללא מנהור. שימושי במכשירים שבהם המנהור גורם לקטיעות בשמע/וידאו.';

  @override
  String get enableTunnelingTitle => 'הפעל מנהור (Tunneling)';

  @override
  String get enableTunnelingSubtitle =>
      'מתקדם. מנתב שמע ווידאו דרך נתיב חומרה משולב. כבוי כברירת מחדל מכיוון שהוא גורם לנפילות שמע/וידאו בחלק מהמכשירים.';

  @override
  String get mapDolbyVisionP7Title => 'נגן תמיד Dolby Vision פרופיל 7 כ-HDR10';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'דלג על המרת פרופיל 8 והמר הזרמות Dolby Vision פרופיל 7 ל-HEVC תואם HDR10. השתמש בזה אם הזרמות מומרות נראות לא תקינות.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'נגן Dolby Vision עם HDR10+ כ-HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'הסר את שכבת ה-Dolby Vision מסרטוני וידאו שכוללים גם HDR10+. הפעל אפשרות זו אם סרטונים אלו מתנגנים עם שמע אך עם מסך שחור.';

  @override
  String get subtitlesUseEmbeddedStyles => 'השתמש בסגנונות כתוביות מוטמעים';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'החל צבעים, גופנים ומיקום המוטמעים ברצועת הכתוביות. השבת כדי להשתמש במקום זאת בהעדפות סגנון הכתוביות שלך.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'השתמש בגדלי גופן מוטמעים של כתוביות';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'החל רמזי גודל גופן המוטמעים ברצועת הכתוביות. השבת כדי להשתמש בגודל הכתוביות מהעדפות הסגנון שלך.';

  @override
  String get showMediaDetailsOnLibraryPage => 'הצג פרטי מדיה';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'הצג את פרטי הפריט הנבחר בראש דפי הספרייה.';

  @override
  String get libraryCardTitles => 'שמות מתחת לפוסטרים';

  @override
  String get libraryCardTitlesDescription =>
      'הצג את שם הפריט ופרטיו מתחת לתמונה שלו ברשתות הספרייה.';

  @override
  String get useDetailedSubHeadings => 'השתמש בכותרות משנה מפורטות';

  @override
  String get useDetailedSubHeadingsDescription =>
      'הצג שורת משנה מפורטת או מינימלית בדפי הספרייה.';

  @override
  String get savedThemesDeleteDialogTitle => 'למחוק את ערכת הנושא השמורה?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'להסיר את \"$themeName\" ממטמון המכשיר הזה?';
  }

  @override
  String get themeStore => 'חנות ערכות הנושא';

  @override
  String get themeStoreSubtitle => 'עיין ושמור ערכות נושא של הקהילה';

  @override
  String get themeStoreDescription =>
      'שמור ערכת נושא כדי להשתמש בה כמו בערכות השמורות האחרות שלך.';

  @override
  String get themeStoreEmpty => 'אין ערכות נושא זמינות כרגע.';

  @override
  String get themeStoreLoadFailed =>
      'לא ניתן היה לטעון את חנות ערכות הנושא. בדוק את החיבור ונסה שוב.';

  @override
  String get themeStoreSave => 'שמור';

  @override
  String get themeStoreSaveAndApply => 'שמור והחל';

  @override
  String get themeStoreSaved => 'נשמר';

  @override
  String get themeStoreInvalidMessage => 'לא ניתן היה לטעון את ערכת הנושא הזו.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'לא ניתן להוריד ערכת נושא זו. בדוק את החיבור ונסה שוב.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" נשמרה.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" נמחקה מהמכשיר הזה.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'לא ניתן היה למחוק את \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'ערכות נושא שמורות';

  @override
  String get savedThemesEmpty => 'לא נמצאו ערכות נושא שמורות עבור שרת זה.';

  @override
  String get savedThemesListDescription =>
      'ערכות עיצוב מהשרת שלך וערכות ששמרת מחנות ערכות העיצוב. ניתן למחוק כאן רק ערכות מחנות ערכות העיצוב.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • פעילה כעת';
  }

  @override
  String get savedThemesDeleteTooltip => 'מחק ערכת נושא שמורה';

  @override
  String get savedThemesManageSubtitle =>
      'נהל ערכות נושא של התוסף שהורדו למכשיר הזה';

  @override
  String get themePreview => 'תצוגה מקדימה';

  @override
  String get themePreviewKeep => 'השאר';

  @override
  String get themePreviewRevert => 'שחזר';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'ל-$themeName יש פריסה משלה';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'להשתמש בפריסה שלה גם במכשיר זה? היא משנה את: $settings.';
  }

  @override
  String get themeLayoutUse => 'השתמש בפריסה שלה';

  @override
  String get themeLayoutKeepMine => 'השאר את שלי';

  @override
  String get themeLayoutRestore => 'שחזר את הפריסה הקודמת שלי';

  @override
  String get themeLayoutScreens => 'פריסת עמוד פרטים';

  @override
  String get themeLayoutMediaBar => 'פריסת סרגל המדיה';

  @override
  String get themeScreenLayouts => 'השתמש בפריסת ערכת הנושא';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName מסדרת את סרגל המדיה בדרך שלה, במקום המצב שלמעלה';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName מסדרת את העמוד הזה בדרך שלה, במקום הסגנון שלמעלה';
  }

  @override
  String get themeEditor => 'עורך ערכות הנושא';

  @override
  String get themeEditorSubtitle => 'פתח את עורך ערכות הנושא של Moonfin בדפדפן';

  @override
  String get homeScreen => 'מסך הבית';

  @override
  String get bottomBar => 'הסרגל התחתון';

  @override
  String get homeRowsStyleClassic => 'קלאסי';

  @override
  String get homeRowsStyleModern => 'מודרני';

  @override
  String get homeRowsStyleCarousel => 'קרוסלה';

  @override
  String get homeRowsSection => 'שורות הבית';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'קלאסי שומר על סוג תמונה ושכבת מידע לכל שורה. מודרני משתמש בשורות מפוסטר לתמונת רקע. קרוסלה מוסיפה חלונית פרטים מתחת לכל שורה.';

  @override
  String get modernCardsOnMyMediaRow => 'כרטיסים מודרניים בשורת המדיה שלי';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'הצג פוסטרים מותאמים אישית שמתרחבים בעת מיקוד. השבת כדי להציג תמיד תמונה ממוזערת לרוחב.';

  @override
  String get homeRowsAllRows => 'כל השורות';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'שורות המוגדרות כ\'עקוב אחר כל השורות\' משתמשות בזה';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'תמונת כרטיסייה לשורות המוגדרות כ\'עקוב אחר כל השורות\'';

  @override
  String get homeRowTypeCarouselDescription => 'חלונית פרטים מתחת לשורה';

  @override
  String get homeRowTypeModernDescription => 'שורת מידע קצרה מתחת לכרטיסייה';

  @override
  String get homeRowTypeClassicDescription =>
      'בחר סוג תמונה, פרטים בחלק העליון של מסך הבית';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'הכרטיסיות שומרות על צורתן, ללא פרטים';

  @override
  String get homeRowFollowAllRows => 'עקוב אחר כל השורות';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '$type כרגע';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'עקוב אחר כל השורות ($type)';
  }

  @override
  String get homeRowDetailsOn => 'פרטים פועלים';

  @override
  String get homeRowDetailsOff => 'פרטים כבויים';

  @override
  String get homeRowDetailsCarouselDescription =>
      'הצג את פרטי הפריט המסומן בחלונית שמתחת לשורה';

  @override
  String get homeRowDetailsModernDescription =>
      'הצג את הדירוגים והתקציר של הפריט המסומן מתחת לכרטיסייה';

  @override
  String get homeRowDetailsClassicDescription =>
      'הצג את פרטי הפריט המסומן בחלק העליון של מסך הבית';

  @override
  String get homeRowImageTypeDescription => 'תמונת כרטיסייה לשורה זו';

  @override
  String get homeRowOptions => 'אפשרויות';

  @override
  String get homeRowShowOnHome => 'הצג במסך הבית';

  @override
  String get homeRowMusicNote =>
      'שורות מוזיקה שומרות על עטיפות מרובעות ואינן מציגות פרטים, ולכן קרוסלה, סוג תמונה ופרטים אינם מוצעים כאן.';

  @override
  String get homeRowMyMediaNote =>
      'המדיה שלי שומרת על אריחי הספריות ואינה מציגה פרטים, ולכן קרוסלה, סוג תמונה ופרטים אינם מוצעים כאן.';

  @override
  String get homeRowMergedNextUpNote =>
      'מוזג עם \'המשך צפייה\', שקובע את המראה של שורה זו.';

  @override
  String get sortOrder => 'סדר מיון';

  @override
  String get ascending => 'עולה';

  @override
  String get descending => 'יורד';

  @override
  String get displayFavoritesRows => 'הצג שורות מועדפים';

  @override
  String get displayFavoritesRowsSubtitle =>
      'הצג סרטים מועדפים, סדרות ושורות מועדפים אחרות במקטעי הבית.';

  @override
  String get favoritesRowSorting => 'מיון שורות המועדפים';

  @override
  String get favoritesRowSortingDescription =>
      'מיין את שורות המועדפים לפי תאריך הוספה, תאריך יציאה, סדר אלפביתי ועוד.';

  @override
  String get favoritesRowSortOrderDescription =>
      'מיין שורות מועדפים בסדר עולה או יורד.';

  @override
  String get displayCollectionsRows => 'הצג שורות אוספים';

  @override
  String get displayCollectionsRowsSubtitle => 'הצג שורות אוספים במקטעי הבית.';

  @override
  String get collectionsRowSorting => 'מיון שורות האוספים';

  @override
  String get collectionsRowSortingDescription =>
      'מיין את שורות האוספים לפי תאריך הוספה, תאריך יציאה, סדר אלפביתי ועוד.';

  @override
  String get collectionsRowSortOrderDescription =>
      'מיין שורות אוספים בסדר עולה או יורד.';

  @override
  String get collectionsRowShowEpisodes => 'הצג פרקים בודדים';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'הרחב סדרות טלוויזיה כדי להציג כל פרק בנפרד.';

  @override
  String get displayGenresRows => 'הצג שורות ז\'אנרים';

  @override
  String get displayGenresRowsSubtitle => 'הצג שורות ז\'אנרים במקטעי הבית.';

  @override
  String get genresRowSorting => 'מיון שורות הז\'אנרים';

  @override
  String get genresRowSortingDescription =>
      'מיין את שורות הז\'אנרים לפי תאריך הוספה, תאריך יציאה, סדר אלפביתי ועוד.';

  @override
  String get genresRowSortOrderDescription =>
      'מיין שורות ז\'אנרים בסדר עולה או יורד.';

  @override
  String get genresRowItems => 'פריטים בשורות הז\'אנרים';

  @override
  String get genresRowItemsDescription =>
      'הצג סרטים, סדרות או שניהם בשורות הז\'אנרים.';

  @override
  String get displayStudiosRows => 'הצג שורת אולפנים';

  @override
  String get displayStudiosRowsSubtitle =>
      'הצג את שורת האולפנים במקטעי מסך הבית.';

  @override
  String get sinceYouWatched => 'מכיוון שצפית';

  @override
  String get sinceYouWatchedRowTitle => 'מכיוון שצפית';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'מכיוון שצפית ב-\"$title\"';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'שורת \"כי צפית\" $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'הצג שורות \"כי צפית\"';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'הצגה והתאמה אישית של שורות \"כי צפית\" במדורי דף הבית.';

  @override
  String get sinceYouWatchedSource => 'מקור המלצות';

  @override
  String get sinceYouWatchedSourceDescription =>
      'בחר מקור המלצות (המלצות Moonfin באמצעות אלגוריתם מקומי מותאם, המלצות השרת משרת המדיה שלך, או מדדי דמיון של TMDb. הערה: המלצות מקוונות דורשות שילוב עם Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'המלצות השרת';

  @override
  String get sinceYouWatchedSourceOnline => 'דמיון TMDb';

  @override
  String get sinceYouWatchedSourceType => 'סוג מקור';

  @override
  String get sinceYouWatchedSourceTypeDescription => 'בחר סוג פריטים להמלצה';

  @override
  String get sinceYouWatchedSourceItem => 'פריט מקור';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'בחר על איזה פריט מקור לבסס את ההמלצות';

  @override
  String get sinceYouWatchedRecentlyWatched => 'נצפו לאחרונה';

  @override
  String get sinceYouWatchedNumRows => 'מספר שורות להוספה';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'בחר כמה שורות \"כי צפית\" להציג (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'כלול פריטים שנצפו בעבר';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'כלול פריטים שכבר נצפו בהמלצות';

  @override
  String get studiosRowSorting => 'מיון שורת אולפנים';

  @override
  String get studiosRowSortingDescription =>
      'מיון שורת האולפנים לפי שם, נוספו לאחרונה ועוד.';

  @override
  String get studiosRowSortOrderDescription => 'בחר סדר מיון עולה או יורד.';

  @override
  String get selectStudiosToInclude => 'בחר אולפנים להכללה';

  @override
  String get selectStudiosToIncludeDescription =>
      'בחר אילו אולפנים ייכללו בשורת דף הבית.';

  @override
  String get selectAllStudios => 'בחר הכל';

  @override
  String get deselectAllStudios => 'בטל בחירת הכל';

  @override
  String get tvStudiosFilter => 'אולפני טלוויזיה';

  @override
  String get movieStudiosFilter => 'אולפני קולנוע';

  @override
  String get selectedStudiosFilter => 'אולפנים נבחרים';

  @override
  String get unselectedStudiosFilter => 'אולפנים שלא נבחרו';

  @override
  String get filtersHeader => 'מסננים';

  @override
  String get showHeader => 'סדרה';

  @override
  String get displayPlaylistsRows => 'הצג שורות רשימות השמעה';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'הצג שורות רשימות השמעה במקטעי הבית.';

  @override
  String get playlistsRowSorting => 'מיון שורות רשימות ההשמעה';

  @override
  String get playlistsRowSortingDescription =>
      'מיין את שורות רשימות ההשמעה לפי תאריך הוספה, תאריך יציאה, סדר אלפביתי ועוד.';

  @override
  String get playlistsRowSortOrderDescription =>
      'מיין שורות פלייליסט בסדר עולה או יורד.';

  @override
  String get playlistsRowShowEpisodes => 'הצג פרקים בודדים';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'הרחב סדרות טלוויזיה כדי להציג כל פרק בנפרד.';

  @override
  String get displayAudioRows => 'הצג שורות שמע';

  @override
  String get displayAudioRowsSubtitle => 'הצג שורות שמע במקטעי הבית.';

  @override
  String get audioRowsSorting => 'מיון שורות השמע';

  @override
  String get audioRowsSortingDescription =>
      'מיין את שורות השמע לפי תאריך הוספה, תאריך יציאה, סדר אלפביתי ועוד.';

  @override
  String get audioRowsSortOrderDescription =>
      'מיין שורות שמע בסדר עולה או יורד.';

  @override
  String get sorting => 'מיון';

  @override
  String get imdbRowsSorting => 'מיון שורות IMDb';

  @override
  String get imdbRowsSortingDescription =>
      'מיין שורות IMDb לפי שם, תאריך יציאה, דירוג ועוד.';

  @override
  String get imdbRowsSortOrderDescription =>
      'מיין שורות IMDb בסדר עולה או יורד.';

  @override
  String get tmdbRowsSorting => 'מיון שורות TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'מיין שורות TMDB לפי שם, תאריך יציאה, דירוג ועוד.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'מיין שורות TMDB בסדר עולה או יורד.';

  @override
  String get seerrRowsSorting => 'מיון שורות Seerr';

  @override
  String get seerrRowsSortingDescription =>
      'מיין שורות Seerr לפי שם, תאריך יציאה, דירוג ועוד.';

  @override
  String get seerrRowsSortOrderDescription =>
      'מיין שורות Seerr בסדר עולה או יורד.';

  @override
  String get externalRowSortDefault => 'ברירת מחדל (סדר הרשימה)';

  @override
  String get externalRowSortName => 'שם';

  @override
  String get externalRowSortReleaseDate => 'תאריך יציאה';

  @override
  String get externalRowSortRating => 'דירוג';

  @override
  String get externalRowSortPopularity => 'פופולריות';

  @override
  String get externalRowSortShuffle => 'ערבוב';

  @override
  String get audioPlaylists => 'רשימות השמעה של שמע';

  @override
  String get appearance => 'מראה';

  @override
  String get layout => 'פריסה';

  @override
  String get theme => 'ערכת נושא';

  @override
  String get keyboard => 'מקלדת';

  @override
  String get navButtons => 'כפתורים';

  @override
  String get rendering => 'רינדור';

  @override
  String get mpvConfiguration => 'תצורת MPV';

  @override
  String get cardSize => 'גודל כרטיסייה';

  @override
  String get externalPlayerApp => 'אפליקציית נגן חיצוני';

  @override
  String get externalPlayerAppDescription =>
      'הגדר נגן חיצוני כדי לאפשר הפעלה בלחיצה ארוכה';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'הצג בורר אפליקציות בתחילת ההפעלה.';

  @override
  String get loadingInstalledPlayers => 'טוען נגנים מותקנים...';

  @override
  String get connection => 'חיבור';

  @override
  String get locallyDecodedCodecs => 'מקודדים המפוענחים מקומית';

  @override
  String get transcodeTargetCodecs => 'מקודדי יעד לקידוד מחדש';

  @override
  String get passthrough => 'העברה ישירה';

  @override
  String get supportedOnThisDevice => 'נתמך במכשיר זה';

  @override
  String get notSupportedOnThisDevice => 'לא נתמך במכשיר זה';

  @override
  String get mediaPlayerBehavior => 'התנהגות נגן המדיה';

  @override
  String get playbackEnhancements => 'שיפורי הפעלה';

  @override
  String get alwaysOn => 'תמיד פעיל.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'החלפת דילוג על הסיום בתצוגת הבא בתור';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'הצג את שכבת הבא בתור במקום את כפתור דילוג על הסיום.';

  @override
  String get playerRouting => 'ניתוב הנגן';

  @override
  String get preferSoftwareDecoders => 'העדף מפענחי תוכנה';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'השתמש ב-FFmpeg (שמע) וב-libgav1 (AV1) לפני מפענחי חומרה. השבת אם העברת השמע הישירה ב-HDMI מפסיקה לעבוד.';

  @override
  String get hevcSoftwareDirectPlay => 'ניגון ישיר של HEVC (פענוח תוכנה)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'נגן HEVC עד 1080p מהקובץ המקורי במקום לבקש מהשרת לבצע קידוד מחדש. מכשיר Apple TV זה מפענח זאת בתוכנה, כך שקובצי 10-bit כבדים או בעלי קצב סיביות גבוה עלולים לגמגם.';

  @override
  String get av1SoftwareUhdDirectPlay => 'ניגון ישיר של 4K AV1 (פענוח תוכנה)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'נגן AV1 מעל 1080p, כולל HDR10, מהקובץ המקורי במקום לבקש מהשרת לבצע קידוד מחדש. מכשיר זה מפענח AV1 בתוכנה, כך שקובצי 4K כבדים או בעלי קצב סיביות גבוה עלולים לגמגם.';

  @override
  String get cadenceSlowdown => 'החלקת 24 fps בטלוויזיית 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'כאשר התאמת קצב פריימים כבויה, נגן וידאו ב-24 fps לאט יותר ב-0.1% כדי שיתאים לטלוויזיה ללא השמטת פריימים. אינו בשימוש בעת העברה ישירה של שמע לרסיבר.';

  @override
  String get upscaleLowResolutionVideo => 'שדרוג רזולוציה לווידאו מתחת ל-1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'מחדד וידאו באיכות SD ו-720p להתאמה למסך שלך. דורש iOS, tvOS או macOS 26 וצורך יותר סוללה. HDR ו-Dolby Vision מתנגנים כרגיל.';

  @override
  String get upscaleFullHdVideo => 'שדרוג רזולוציה לווידאו 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'מחדד וידאו 1080p במסכים מעל 1080p, כמו טלוויזיית 4K. דורש iOS, tvOS או macOS 26 וצורך יותר סוללה. ב-Apple TV, שמע Dolby Atmos ב-Dolby Digital Plus מתנגן כסראונד רגיל.';

  @override
  String get upscaleAnimationLineArt => 'שדרוג רזולוציה לאנימה בקווי מתאר';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'משתמש במנגנון שדרוג ייעודי לאנימציה מצוירת בסדרות אנימציה ובתכנים מז\'אנר האנימה, עד 1080p. דורש iOS, tvOS או macOS 26 וצורך יותר סוללה.';

  @override
  String get hdrToneMapping => 'מיפוי גוונים ל-HDR';

  @override
  String get hdrToneMappingDescription =>
      'הגדר זאת לבהירות המרבית של המסך שלך, וכותרי HDR10 שעובדו בבהירות גבוהה יותר יעברו מיפוי גוונים ב-Moonfin במקום על ידי המסך. דורש tvOS או macOS 26. Dolby Vision ו-HDR10+ מתנגנים כרגיל. ב-Apple TV, שמע Dolby Atmos ב-Dolby Digital Plus מתנגן כסראונד רגיל.';

  @override
  String get binauralHeadphones => 'שמע בינאורלי לאוזניות';

  @override
  String get binauralHeadphonesSubtitle =>
      'מנגן שמע 5.1 ו-7.1 כסטריאו תלת-ממדי, כך שהצליל ההיקפי נשמע מכל עבר. בשימוש רק כאשר אוזניות מחוברות.';

  @override
  String get atmosSpeakerLayout => 'פריסת רמקולי Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'שומר על Dolby Atmos בווידאו שה-Apple TV מפענח בעצמו, כגון AV1. בחר את פריסת הרמקולים של הרסיבר או הסאונדבר שלך, או השאר כבוי אם אין תמיכה ב-Atmos.';

  @override
  String get loudnessTarget => 'יעד עוצמת שמע';

  @override
  String get loudnessTargetDescription =>
      'מגביר סרטים וסדרות בעלי מיקס שקט לעוצמת שמע אחידה. לעולם אינו מנמיך את העוצמה. כשהגדרה זו פעילה, Atmos מתנגן כסראונד רגיל והעברה ישירה כבויה.';

  @override
  String get loudnessTargetStandard => 'רגיל (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'חזק (-16 LUFS)';

  @override
  String get bufferAhead => 'טעינה מוקדמת למאגר';

  @override
  String get bufferAheadDescription =>
      'כמה קדימה הווידאו נטען בזמן הניגון. ערך גבוה יותר עוזר בחיבור חלש אך צורך יותר אחסון. שידור חי ווידאו בקידוד מחדש אינם מושפעים.';

  @override
  String get bufferAheadWholeVideo => 'כל הווידאו';

  @override
  String get cadenceTipTitle => 'הפעל התאמת קצב פריימים';

  @override
  String get cadenceTipMessage =>
      'וידאו זה אינו יכול להתנגן בצורה חלקה בקצב הרענון הנוכחי של הטלוויזיה שלך. ב-Apple TV, פתח הגדרות > וידאו ושמע > התאמת תוכן והפעל התאמת קצב פריימים.';

  @override
  String get cadenceTipSlowdownHint =>
      'או הפעל \"החלקת 24 fps בטלוויזיית 60 Hz\" ב-Moonfin תחת ניגון > איכות ופענוח.';

  @override
  String get useExternalPlayer => 'השתמש תמיד בנגן חיצוני';

  @override
  String get useExternalPlayerSubtitle =>
      'פתח הפעלת וידאו באפליקציה החיצונית שבחרת ב-Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'שידור חי בלבד';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'השתמש בנגן החיצוני עבור שידור חי והשאר את כל השאר בנגן המובנה.';

  @override
  String get automaticQueuing => 'הוספה אוטומטית לתור';

  @override
  String get preferSdhSubtitles => 'העדף כתוביות SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'תעדף רצועות כתוביות SDH/CC בבחירה אוטומטית.';

  @override
  String get preferTextSubtitles => 'העדף כתוביות טקסט';

  @override
  String get preferTextSubtitlesSubtitle =>
      'תעדף כתוביות מבוססות טקסט (SRT, VTT) על פני פורמטים מבוססי תמונה (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'העדף כתוביות חיצוניות';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'תעדף קובצי כתוביות חיצוניים על פני רצועות מוטמעות.';

  @override
  String get rewindSubtitles => 'כתוביות בהרצה קצרה אחורה';

  @override
  String get rewindSubtitlesDescription =>
      'כאשר הכתוביות כבויות, חזרה אחורה של 30 שניות או פחות תציג אותן עד שהניגון יגיע חזרה לנקודה הקודמת.';

  @override
  String get quickSubtitleToggle => 'החלפה מהירה של כתוביות';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'לחץ למעלה כשהפקדים מוסתרים או לחץ לחיצה קצרה על כפתור CC בשלט כדי להפעיל ולכבות כתוביות. לחץ לחיצה ארוכה על CC כדי לבחור רצועה.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'הקש על כפתור הכתוביות כדי להפעיל ולכבות כתוביות. לחץ לחיצה ארוכה כדי לבחור רצועה.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'לחץ על C או הקלק על כפתור הכתוביות כדי להפעיל ולכבות כתוביות. לחץ לחיצה ארוכה על הכפתור כדי לבחור רצועה.';

  @override
  String get quickSubtitleToggleToast => 'התראה על החלפת כתוביות';

  @override
  String get quickSubtitleToggleToastDescription =>
      'הצג התראה קצרה בעת הפעלה או כיבוי מהיר של כתוביות.';

  @override
  String get playerSubtitlesOff => 'כתוביות: כבוי';

  @override
  String playerSubtitlesOn(String track) {
    return 'כתוביות: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'אין כתוביות זמינות';

  @override
  String get webDiagnostics => 'אבחון ווב';

  @override
  String get webDiagnosticsTitle => 'אבחון ווב של Moonfin';

  @override
  String get webDiagnosticsIntro =>
      'השתמש בעמוד זה כדי לאבחן בעיות קישוריות בדפדפן (CORS, תוכן מעורב והגדרות איתור).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure => 'זוהה כשל תוכן מעורב';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'זוהה כשל CORS/Preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin זיהה עמוד HTTPS שמנסה לפנות לכתובת שרת HTTP. דפדפנים חוסמים בקשה זו עוד לפני שהיא מגיעה לשרת שלך.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin זיהה כשל בקשה ברמת הדפדפן, שנגרם בדרך כלל מכותרות CORS או preflight חסרות בשרת המדיה.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'כתובת יעד: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'פירוט: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'הקשר זמן הריצה הנוכחי';

  @override
  String get webDiagnosticsOrigin => 'מקור';

  @override
  String get webDiagnosticsScheme => 'סכמה';

  @override
  String get webDiagnosticsPluginMode => 'מצב תוסף';

  @override
  String get webDiagnosticsWebRtcScan => 'סריקת WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'כתובת שרת כפויה';

  @override
  String get webDiagnosticsDefaultServerUrl => 'כתובת שרת ברירת מחדל';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'כתובת פרוקסי לאיתור';

  @override
  String get notConfigured => 'לא מוגדר';

  @override
  String get webDiagnosticsMixedContent => 'תוכן מעורב';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'עמוד זה נטען דרך HTTPS, אך אחת או יותר מהכתובות המוגדרות הן HTTP. דפדפנים חוסמים פנייה של עמודי HTTPS לממשקי API מסוג HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'פתרון: הגש את שרת המדיה או את נקודת הקצה של הפרוקסי דרך HTTPS, או טען את Moonfin דרך HTTP ברשתות מקומיות מהימנות בלבד.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'לא זוהתה תצורת תוכן מעורב מובהקת מהגדרות זמן הריצה הנוכחיות.';

  @override
  String get webDiagnosticsCorsChecklist => 'רשימת בדיקה ל-CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• אפשר את מקור הדפדפן ב-Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• כלול את Authorization, X-Emby-Authorization ו-X-Emby-Token ב-Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• חשוף את Content-Range ואת Accept-Ranges עבור הזרמה ודילוג בזמן.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• החזר 204 לבקשות preflight מסוג OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'דוגמה לקטע כותרות (בסגנון nginx)';

  @override
  String get note => 'הערה';

  @override
  String get webDiagnosticsNonWebNote =>
      'מסלול אבחון זה מיועד לגרסאות ווב. אם אתה רואה אותו בפלטפורמה אחרת, ייתכן שהבדיקות אינן רלוונטיות.';

  @override
  String get backToServerSelect => 'חזרה לבחירת שרת';

  @override
  String get signOutAllUsers => 'נתק את כל המשתמשים';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'ההרשאה למיקרופון נדחתה לצמיתות. הפעל אותה בהגדרות המערכת.';

  @override
  String get voiceSearchPermissionRequired =>
      'נדרשת הרשאה למיקרופון לחיפוש קולי.';

  @override
  String get voiceSearchNoMatch => 'לא הצלחנו לקלוט. נסה שוב.';

  @override
  String get voiceSearchNoSpeechDetected => 'לא זוהה דיבור.';

  @override
  String get voiceSearchMicrophoneError => 'שגיאת מיקרופון.';

  @override
  String get voiceSearchNeedsInternet => 'חיפוש קולי דורש חיבור לאינטרנט.';

  @override
  String get voiceSearchServiceBusy => 'שירות הקול עסוק. נסה שוב.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'ההרשאה למיקרופון נדחתה לצמיתות.';

  @override
  String get microphonePermissionDenied => 'ההרשאה למיקרופון נדחתה.';

  @override
  String get speechRecognitionUnavailable => 'זיהוי דיבור אינו זמין במכשיר זה.';

  @override
  String get openIosRoutePicker => 'פתח את בורר המסלולים של iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'בורר המסלולים של AirPlay אינו זמין במכשיר זה.';

  @override
  String get videos => 'סרטונים';

  @override
  String get programs => 'תוכניות';

  @override
  String get songs => 'שירים';

  @override
  String get photoAlbums => 'אלבומי תמונות';

  @override
  String get photos => 'תמונות';

  @override
  String get people => 'אנשים';

  @override
  String get recentlyReleasedEpisodes => 'פרקים ששוחררו לאחרונה';

  @override
  String get watchAgain => 'צפה שוב';

  @override
  String get guestAppearances => 'הופעות אורח';

  @override
  String get appearancesSeerr => 'הופעות (Seerr)';

  @override
  String get crewContributionsSeerr => 'תרומות צוות (Seerr)';

  @override
  String get personWebsite => 'אתר רשמי';

  @override
  String get watchWithGroup => 'צפה עם קבוצה';

  @override
  String get watchPartyGroupSubtitles => 'כתוביות לכולם';

  @override
  String get watchPartyOwnSubtitles => 'בחירה אישית לכל אחד';

  @override
  String get watchPartyLobby => 'בלובי';

  @override
  String get watchPartyUpNextLabel => 'הבא בתור';

  @override
  String get watchPartyRoomSettings => 'הגדרות חדר';

  @override
  String get watchPartyCodeOrLink => 'קוד חדר או קישור הזמנה';

  @override
  String get watchPartyCopyInvite => 'העתק קישור הזמנה';

  @override
  String get watchPartyInviteCopied => 'קישור ההזמנה הועתק';

  @override
  String get watchPartyLetEveryoneVote => 'אפשר לכולם להצביע על סרטים';

  @override
  String get watchPartyVoteHelp =>
      'הוסף סרטים כדי שכולם יצביעו, ואז נגן את מי שתבחר. פרקי סדרות נשארים לבחירתך.';

  @override
  String get watchPartyGuestVoteHelp =>
      'הצבע למה שבא לך לראות. המארח ינגן את הבחירה.';

  @override
  String get watchPartySearchMovies => 'חפש סרטים';

  @override
  String get watchPartyNoSuggestions => 'אין עדיין סרטים להצבעה.';

  @override
  String get watchPartySuggested => 'נוסף להצבעת הצפייה המשותפת';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הצבעות',
      one: '$count הצבעה',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'צפייה משותפת';

  @override
  String get watchPartyUnavailable => 'שרת זה אינו תומך בצפייה משותפת.';

  @override
  String get watchPartyRoomCode => 'קוד חדר';

  @override
  String get watchPartyStart => 'התחל צפייה משותפת';

  @override
  String get watchPartyPickTitle =>
      'פתח כותר ובחר \'צפה עם הקבוצה\' כדי לבחור במה כולם יצפו.';

  @override
  String get watchPartyWaitingForHost => 'ממתין שהמארח יבחר משהו.';

  @override
  String get watchPartyShareCode =>
      'אחרים מצטרפים עם קוד זה ממסך הצפייה המשותפת שלהם.';

  @override
  String get watchPartyReconnecting => 'מתחבר מחדש...';

  @override
  String get watchPartyOffline => 'לא מחובר';

  @override
  String get watchPartyStartForEveryone => 'התחל עבור כולם';

  @override
  String watchPartyResumeAt(String time) {
    return 'המשך מ-$time';
  }

  @override
  String get watchPartyStartFromBeginning => 'התחל מההתחלה';

  @override
  String watchPartyResumeWhere(String name) {
    return 'המקום שבו $name עצר — הנקודה המוקדמת ביותר שמישהו כאן הגיע אליה.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'הנקודה המוקדמת ביותר שמישהו כאן הגיע אליה.';

  @override
  String get watchPartyResumeYours => 'מהמקום שבו עצרת. כולם יתחילו משם.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משתתפים עדיין לא התחילו לצפות.',
      one: 'משתתף אחד עדיין לא התחיל לצפות.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'חזרה ללובי';

  @override
  String get watchPartyGuestsCanPause => 'אורחים יכולים לנגן ולהשהות';

  @override
  String get watchPartyEnd => 'סיים עבור כולם';

  @override
  String get watchPartyEnded => 'הצפייה המשותפת הסתיימה.';

  @override
  String get watchPartyStaged => 'נבחר לצפייה המשותפת';

  @override
  String watchPartyUpNext(String title) {
    return 'הבא בתור: $title';
  }

  @override
  String get watchParties => 'צפיות משותפות';

  @override
  String get watchPartyStartWith => 'התחל צפיות משותפות עם';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'צ\'אט, תגובות והצבעות. פועל על Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'השירות המובנה של Jellyfin. חברים באפליקציות Jellyfin אחרות יכולים להצטרף.';

  @override
  String get watchPartyServiceNote =>
      'ניתן להצטרף לחדרים משני הסוגים. הגדרה זו קובעת רק איזה סוג ייפתח כשתתחיל צפייה משותפת.';

  @override
  String get watchPartyDuringParty => 'במהלך צפייה משותפת';

  @override
  String get watchPartyChatOverlay => 'הצג צ\'אט מעל הווידאו';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'הודעות חדשות מוצגות למשך מספר שניות';

  @override
  String get watchPartyAlerts => 'התראות צפייה משותפת';

  @override
  String get watchPartyAlertsSubtitle =>
      'התראה כשמישהו בשרת זה פותח צפייה משותפת';

  @override
  String get watchPartyJoinWithCode => 'הצטרף עם קוד';

  @override
  String get watchPartyOnThisServer => 'בשרת זה';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count בשרת זה';
  }

  @override
  String get watchPartyRoomsHint =>
      'נדרשת גישה לפריט כדי להצטרף. החדר נסגר כשהמשתתף האחרון עוזב.';

  @override
  String get watchPartyRoomsEmpty =>
      'צפיות משותפות שתוכל להצטרף אליהן מופיעות כאן. קיבלת קוד ממישהו? בחר \'הצטרף עם קוד\'.';

  @override
  String get watchPartyPasteHint =>
      'אפשר גם להדביק כאן קישור הזמנה. בטלפון, הקישור פותח את Moonfin ישירות לתוך הצפייה המשותפת.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count צופים',
      one: '$count צופה',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'הצפייה המשותפת של $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'כולם שולטים';

  @override
  String get watchPartyVotingNow => 'מצביעים במה לצפות';

  @override
  String get watchPartyNeedsMoonbase => 'צפיות משותפות דורשות Moonbase בשרת זה';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'בקש ממנהל השרת להתקין את תוסף Moonbase. ב-Jellyfin, שירות SyncPlay עדיין עובד בלעדיו.';

  @override
  String get watchPartyWrongPin => 'קוד ה-PIN לא עבד. נסה שוב.';

  @override
  String get watchPartyTooManyTries => 'יותר מדי ניסיונות. המתן דקה.';

  @override
  String get watchPartyFull => 'הצפייה המשותפת הזו מלאה.';

  @override
  String get watchPartyNoSuchCode => 'אין חדר עם הקוד הזה.';

  @override
  String get watchPartyNoAccess => 'אין לך גישה לתוכן שבו הם צופים.';

  @override
  String get watchPartyRemoved => 'המארח הסיר אותך מהצפייה המשותפת.';

  @override
  String get watchPartyYours => 'הצפייה המשותפת שלך';

  @override
  String get watchPartyInviteHint =>
      'הדבק בכל צ\'אט. הקישור פותח עמוד בשרת זה עם כפתור \"פתח ב-Moonfin\".';

  @override
  String get watchPartySendInvite => 'שלח את ההזמנה';

  @override
  String get watchPartyScanInvite =>
      'סרוק בטלפון כדי לקבל את קישור ההזמנה ולשלוח משם. או פשוט שתף את הקוד.';

  @override
  String get watchPartyStartsTogether =>
      'הניגון ממתין לנגנים של כולם עד 10 שניות לכל היותר, ואז סופר לאחור 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'מסונכרן';

  @override
  String get watchPartyStatusCatchingUp => 'משלים פער';

  @override
  String get watchPartyStatusBuffering => 'טוען מאגר';

  @override
  String get watchPartyStatusNotWatching => 'לא צופה';

  @override
  String get watchPartyStatusReady => 'מוכן';

  @override
  String get watchPartyStatusJoining => 'מצטרף';

  @override
  String get watchPartyHost => 'מארח';

  @override
  String watchPartyWaitingFor(String name) {
    return 'ממתין לנגן של $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ממתין ל-$count נגנים',
      one: 'ממתין ל-$count נגן',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'מתחיל בכל זאת בעוד $seconds שנ\'';
  }

  @override
  String get watchPartyStartingTogether => 'מתחילים יחד';

  @override
  String watchPartyToastPaused(String name) {
    return '$name השהה';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name המשיך';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name דילג אל $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name הצטרף';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name עזב';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name עבר אל $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'אתה המארח כעת';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name הוא המארח כעת';
  }

  @override
  String get watchPartyToastEveryoneControls => 'כולם יכולים לשלוט בניגון כעת';

  @override
  String get watchPartyToastHostControls => 'רק המארח שולט בניגון כעת';

  @override
  String get watchPartyOnlyHostControls => 'רק המארח יכול לשלוט בניגון.';

  @override
  String get watchPartyToastReconnecting => 'מתחבר מחדש לצפייה המשותפת...';

  @override
  String get watchPartyToastReconnected => 'חזרתי לצפייה המשותפת';

  @override
  String watchPartyToastEnded(String name) {
    return '$name סיים את הצפייה המשותפת';
  }

  @override
  String get watchPartyChat => 'צ\'אט';

  @override
  String get watchPartySendToParty => 'שלח לצפייה המשותפת';

  @override
  String get watchPartyBackToClose => 'חזרה לסגירה';

  @override
  String get watchPartyType => 'סוג';

  @override
  String get watchPartyReplyHaha => 'חחח';

  @override
  String get watchPartyReplyNoWay => 'אין מצב';

  @override
  String get watchPartyReplyPausePlease => 'עצור רגע בבקשה';

  @override
  String get watchPartyReplyBrb => 'מיד חוזר';

  @override
  String get watchPartyReplyAgain => 'שוב!';

  @override
  String get watchPartyReactionLove => 'אהבה';

  @override
  String get watchPartyReactionHaha => 'חחח';

  @override
  String get watchPartyReactionWow => 'וואו';

  @override
  String get watchPartyReactionSad => 'עצוב';

  @override
  String get watchPartyReactionFire => 'אש';

  @override
  String get watchPartyReactionPopcorn => 'פופקורן';

  @override
  String get watchPartyMakeHost => 'הפוך למארח';

  @override
  String get watchPartyEveryoneControls => 'כולם יכולים לשלוט בניגון';

  @override
  String get watchPartyEveryoneControlsHint => 'כל אחד יכול לנגן, להשהות ולדלג';

  @override
  String get watchPartyRoomPin => 'קוד PIN לחדר';

  @override
  String get watchPartyRoomPinHint => 'בקש קוד PIN לפני שמישהו מצטרף';

  @override
  String get watchPartyPinDigits => '4 עד 8 ספרות';

  @override
  String get watchPartyLeave => 'עזוב';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'עזוב · $name יארח';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name פתח צפייה משותפת';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count בלובי',
      one: '$title · $count בלובי',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome => 'זה הראשון תחת צפיות משותפות במסך הבית';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'הזמנה זו היא לשרת שטרם הוספת, $address. הוסף אותו והתחבר כדי להצטרף.';
  }

  @override
  String get disk => 'דיסק';

  @override
  String get openInBrowser => 'פתח בדפדפן';

  @override
  String get achievementBadges => 'תגי הישגים';

  @override
  String get achievementBadgesSubtitle =>
      'תגים, דרגות ומשימות שנצברים ממה שאתה צופה בו';

  @override
  String get achievementsBadges => 'תגים';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked מתוך $total תגים';
  }

  @override
  String get achievementsUnlockToasts => 'התראות על הישגים';

  @override
  String get achievementsUnlockToastsSubtitle => 'הצג התראה כשאתה פותח תג חדש';

  @override
  String get achievementsUnlockedNotification => 'הישג נפתח';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הישגים נפתחו',
      one: 'הישג $count נפתח',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count נוספים';
  }

  @override
  String get achievementsQuests => 'משימות';

  @override
  String achievementsQuestCount(int count) {
    return '$count הושלמו';
  }

  @override
  String get achievementsLeaderboard => 'טבלת מובילים';

  @override
  String get achievementsLeaderboardSubtitle =>
      'איך אתה מדורג מול משתמשים אחרים בשרת זה';

  @override
  String get achievementsRecap => 'תקציר הפרקים הקודמים';

  @override
  String get achievementsRecapSubtitle => 'מה שצפית בו לאחרונה';

  @override
  String get achievementsLibraryCompletion => 'השלמת ספרייה';

  @override
  String achievementsLibraryCount(int count) {
    return '$count ספריות';
  }

  @override
  String achievementsScore(int score) {
    return '$score נקודות';
  }

  @override
  String get achievementsScoreLabel => 'ניקוד';

  @override
  String get achievementsTopRank => 'הגעת לדרגה הגבוהה ביותר';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points נקודות עד $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'רצף של $days ימים';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'שיא: $days ימים';
  }

  @override
  String get achievementsShowcase => 'חלון ראווה';

  @override
  String get achievementsUnlocked => 'נפתח';

  @override
  String get achievementsLocked => 'נעול';

  @override
  String get achievementsNothingHere => 'אין כאן כלום עדיין.';

  @override
  String get achievementsHiddenBadge => 'הישג נסתר';

  @override
  String achievementsUnlockedOn(String date) {
    return 'נפתח ב-$date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points נק\'';
  }

  @override
  String get achievementsDailyQuests => 'יומי';

  @override
  String get achievementsWeeklyQuests => 'שבועי';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'הגרל מחדש משימות יומיות';

  @override
  String get achievementsRerollWeekly => 'הגרל מחדש משימות שבועיות';

  @override
  String get achievementsRerollOffer => 'החלף סט משימות זה באחר';

  @override
  String get achievementsRerollSpentDaily => 'נוצל היום, מתחדש בחצות UTC';

  @override
  String get achievementsRerollSpentWeekly => 'נוצל השבוע, מתחדש ביום שני UTC';

  @override
  String get achievementsRerollConfirm => 'להגריל מחדש את המשימות האלה?';

  @override
  String get achievementsRerollConfirmBody =>
      'יש לך הגרלה יומית אחת והגרלה שבועית אחת, ופעולה זו מנצלת אותה.';

  @override
  String get achievementsRerollFailed => 'לא ניתן להגריל מחדש משימות אלה.';

  @override
  String get achievementsSuggested => 'פריטים מומלצים לצפייה';

  @override
  String get achievementsNoSuggestions => 'אין מה להציע עבור תג זה.';

  @override
  String get achievementsProgressLabel => 'התקדמות';

  @override
  String get achievementsLoadout => 'ציוד וחיזוקים';

  @override
  String get achievementsLoadoutSubtitle => 'ניקוד לבזבוז והחיזוקים שברשותך';

  @override
  String get achievementsAppearance => 'מראה';

  @override
  String get achievementsAppearanceSubtitle => 'תמונת הפרופיל והתואר שלך';

  @override
  String get achievementsAvatars => 'תמונות פרופיל';

  @override
  String get achievementsTitles => 'כותרים';

  @override
  String get achievementsEquipped => 'פעיל בפרופיל';

  @override
  String get achievementsOwned => 'בבעלותך';

  @override
  String achievementsEarnedAt(int score) {
    return 'נפתח בצבירת $score נקודות';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'לשרת זה אין תמונות פרופיל או תארים זמינים.';

  @override
  String get achievementsAppearanceFailed => 'לא ניתן לשנות את מראה הפרופיל.';

  @override
  String get achievementsPowerUps => 'חיזוקים';

  @override
  String get achievementsStats => 'סטטיסטיקות';

  @override
  String get achievementsStatsSubtitle => 'השיאים שלך ומצב השרת';

  @override
  String get achievementsStatsWatched => 'נצפה';

  @override
  String get achievementsStatsBests => 'שיאים';

  @override
  String get achievementsStatsHabits => 'הרגלים';

  @override
  String get achievementsStatsVariety => 'גיוון';

  @override
  String get achievementsStatsServer => 'שרת זה';

  @override
  String get achievementsStatsClock => 'מתי אתה צופה';

  @override
  String get achievementsStatItems => 'פריטים שנצפו';

  @override
  String get achievementsStatMovies => 'סרטים שנצפו';

  @override
  String get achievementsStatSeries => 'סדרות שהושלמו';

  @override
  String get achievementsStatHours => 'שעות צפייה';

  @override
  String get achievementsStatDays => 'ימי צפייה';

  @override
  String get achievementsStatRewatches => 'צפיות חוזרות';

  @override
  String get achievementsStatBestWatchStreak => 'רצף הצפייה הארוך ביותר';

  @override
  String get achievementsStatBestLoginStreak => 'רצף ההתחברות הארוך ביותר';

  @override
  String get achievementsStatMostEpisodes => 'הכי הרבה פרקים ביום';

  @override
  String get achievementsStatMostMovies => 'הכי הרבה סרטים ביום';

  @override
  String get achievementsStatLongestItem => 'הפריט הארוך ביותר';

  @override
  String get achievementsStatBestCombo => 'הקומבו הטוב ביותר';

  @override
  String get achievementsStatLateNight => 'צפיות בשעות הלילה המאוחרות';

  @override
  String get achievementsStatEarlyMorning => 'צפיות בשעות הבוקר המוקדמות';

  @override
  String get achievementsStatWeekend => 'צפיות בסופי שבוע';

  @override
  String get achievementsStatDaysSignedIn => 'ימים מחובר';

  @override
  String get achievementsStatLibraries => 'ספריות שביקרת בהן';

  @override
  String get achievementsStatGenres => 'ז\'אנרים שצפית בהם';

  @override
  String get achievementsStatDecades => 'עשורים שצפית בהם';

  @override
  String get achievementsStatCountries => 'מדינות שצפית בהן';

  @override
  String get achievementsStatLanguages => 'שפות שצפית בהן';

  @override
  String get achievementsStatUsers => 'משתמשים';

  @override
  String get achievementsStatBadgesUnlocked => 'תגים שנפתחו';

  @override
  String get achievementsStatScoreEarned => 'ניקוד שנצבר';

  @override
  String get achievementsStatCommonBadge => 'התג הנפוץ ביותר';

  @override
  String get achievementsActivity => 'פעילות';

  @override
  String get achievementsActivitySubtitle => 'מה שנפתח בשרת לאחרונה';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user פתח את $badge';
  }

  @override
  String get achievementsShop => 'חנות';

  @override
  String get achievementsShopSubtitle => 'השתמש בניקוד לרכישת חיזוקים נוספים';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'אין פריטים למכירה כרגע.';

  @override
  String get achievementsBuyConfirm => 'לרכוש את זה?';

  @override
  String get achievementsBuyConfirmBody => 'הסכום יורד ישירות מבנק הניקוד שלך.';

  @override
  String get achievementsBuyFailed => 'לא ניתן לבצע את הרכישה.';

  @override
  String get achievementsScoreBank => 'בנק ניקוד';

  @override
  String get achievementsBoost => 'מאיץ XP';

  @override
  String get achievementsBoostBody =>
      'מכפיל את הניקוד לשעה. שימוש נוסף מאפס את השעה מחדש.';

  @override
  String get achievementsDoubleCredit => 'ניקוד כפול';

  @override
  String get achievementsDoubleCreditBody =>
      'הדבר הבא שתסיים לצפות בו נספר פעמיים לצורך תגים.';

  @override
  String get achievementsStreakFreeze => 'הקפאת רצף';

  @override
  String get achievementsStreakFreezeBody =>
      'מכסה יום אחד שפספסת. ניתן לשמור רק אחד במלאי.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ברשותך',
      one: '1 ברשותך',
      zero: 'אין ברשותך',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'פעיל כעת';

  @override
  String get achievementsUsePowerUp => 'להשתמש בחיזוק הזה?';

  @override
  String get achievementsUsePowerUpBody => 'הוא מנוצל מיד עם האישור.';

  @override
  String get achievementsPowerUpFailed => 'לא ניתן להשתמש בחיזוק זה.';

  @override
  String get achievementsHours => 'שעות';

  @override
  String get achievementsStreak => 'רצף';

  @override
  String get achievementsPeriodWeek => 'שבוע';

  @override
  String get achievementsPeriodMonth => 'חודש';

  @override
  String get achievementsPeriodYear => 'שנה';

  @override
  String achievementsDaysWatched(int count) {
    return '$count ימי צפייה';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count תגים הושגו';
  }

  @override
  String get achievementsTopDirectors => 'במאים מובילים';

  @override
  String get achievementsTopActors => 'שחקנים מובילים';

  @override
  String get achievementsLoadFailed => 'לא ניתן לטעון את ההישגים שלך.';

  @override
  String get friends => 'חברים';

  @override
  String get friendsSubtitle => 'ראה מי מחובר ושוחח עם אנשים בשרת זה';

  @override
  String get friendsShowButton => 'הצג כפתור חברים';

  @override
  String get friendsShowButtonSubtitle => 'חברים וצ\'אט מתוסף תגי ההישגים';

  @override
  String get friendsMessages => 'הודעות';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות שלא נקראו',
      one: 'הודעה אחת שלא נקראה',
      zero: 'אין הודעות שלא נקראו',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'בקשות חברות';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count בקשות ממתינות לך',
      one: 'בקשה אחת ממתינה לך',
      zero: 'אין בקשות ממתינות',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'הוסף חברים';

  @override
  String get friendsAddSubtitle => 'מצא אנשים בשרת זה';

  @override
  String get friendsPrivacy => 'פרטיות';

  @override
  String get friendsPrivacySubtitle => 'מה החברים שלך יכולים לראות';

  @override
  String get friendsOnline => 'מחובר';

  @override
  String get friendsOffline => 'לא מחובר';

  @override
  String get friendsNone =>
      'אין חברים עדיין. הוסף אנשים משרת זה כדי לראות אותם כאן.';

  @override
  String friendsWatching(String title) {
    return 'צופה ב-$title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'צפה לאחרונה ב-$title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'נראה לאחרונה $time';
  }

  @override
  String get friendsLoadFailed => 'לא ניתן לטעון זאת. בדוק את החיבור ונסה שוב.';

  @override
  String get friendsActionFailed => 'זה לא עבד. נסה שוב בעוד רגע.';

  @override
  String get friendsIncoming => 'ממתינות לך';

  @override
  String get friendsOutgoing => 'נשלחו על ידך';

  @override
  String get friendsNoRequests => 'אין בקשות חברות.';

  @override
  String get friendsAccept => 'אשר';

  @override
  String get friendsDecline => 'דחה';

  @override
  String get friendsCancelRequest => 'בטל בקשה';

  @override
  String friendsRequestFrom(String name) {
    return '$name רוצה להיות חבר שלך';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'לבטל את הבקשה ששלחת אל $name?';
  }

  @override
  String get friendsSearchHint => 'חפש אנשים';

  @override
  String get friendsNoMatches => 'אף אחד לא תואם לשם זה.';

  @override
  String friendsRequestSent(String name) {
    return 'בקשה נשלחה אל $name';
  }

  @override
  String get friendsSendRequest => 'הוסף כחבר';

  @override
  String get friendsSendMessage => 'שלח הודעה';

  @override
  String friendsOpenItem(String title) {
    return 'פתח את $title';
  }

  @override
  String get friendsRemove => 'הסר חבר';

  @override
  String friendsRemoveBody(String name) {
    return 'להסיר את $name מרשימת החברים שלך? תוכל להוסיף שוב מאוחר יותר.';
  }

  @override
  String get friendsBlock => 'חסום';

  @override
  String get friendsUnblock => 'בטל חסימה';

  @override
  String friendsBlockBody(String name) {
    return 'לחסום את $name? אף אחד מכם לא יוכל לשלוח הודעות ישירות לשני. צ\'אטים קבוצתיים משותפים יישארו פתוחים.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'לבטל את החסימה של $name?';
  }

  @override
  String get friendsBlocked => 'משתמשים חסומים';

  @override
  String friendsProfileHidden(String name) {
    return 'הפרופיל של $name פרטי.';
  }

  @override
  String get friendsAppearOffline => 'הצג כלא מקוון';

  @override
  String get friendsAppearOfflineSubtitle => 'חברים תמיד יראו אותך כלא מחובר';

  @override
  String get friendsHideNowPlaying => 'הסתר במה אני צופה';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'חברים עדיין יראו שאתה מחובר, אבל לא מה מתנגן';

  @override
  String get friendsHideLastWatched => 'הסתר צפייה אחרונה';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'חברים לא יראו מה צפית לאחרונה כשאתה לא מחובר';

  @override
  String get friendsMessageNotifications => 'התראות הודעות';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'הצג באנר כשחבר שולח לך הודעה';

  @override
  String get friendsMuteDuringPlayback => 'השתק בזמן ניגון';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'ללא באנרים של הודעות בזמן שווידאו או משחק פועל';

  @override
  String get friendsSaveFailed => 'לא ניתן לשמור את ההגדרות שלך.';

  @override
  String get chatNew => 'הודעה חדשה';

  @override
  String get chatNewSubtitle => 'התחל צ\'אט עם חבר';

  @override
  String get chatNewGroup => 'קבוצה חדשה';

  @override
  String get chatNewGroupSubtitle => 'שוחח עם כמה חברים במקביל';

  @override
  String get chatNone => 'אין הודעות עדיין.';

  @override
  String get chatYou => 'אתה';

  @override
  String chatYouSaid(String text) {
    return 'אתה: $text';
  }

  @override
  String get chatPhoto => 'תמונה';

  @override
  String get chatEmoji => 'אימוג\'י';

  @override
  String get chatEmojiSearch => 'חפש אימוג\'י';

  @override
  String get chatNoRecentEmoji => 'אין אימוג\'י אחרונים';

  @override
  String get chatViewPhoto => 'הצג תמונה';

  @override
  String get chatHint => 'כתוב הודעה';

  @override
  String get chatAttach => 'שלח תמונה';

  @override
  String get chatEdited => 'נערך';

  @override
  String get chatSeen => 'נראה';

  @override
  String get chatSent => 'נשלח';

  @override
  String get chatEditing => 'עריכת הודעה';

  @override
  String get chatMessageOptions => 'אפשרויות הודעה';

  @override
  String get chatDeleteBody => 'למחוק הודעה זו עבור כולם?';

  @override
  String get chatClear => 'נקה שיחה';

  @override
  String get chatClearBody => 'למחוק את כל ההודעות בצ\'אט זה עבור כל המשתתפים?';

  @override
  String get chatGroupInfo => 'פרטי קבוצה';

  @override
  String get chatGroupName => 'שם הקבוצה';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חברים',
      one: 'חבר אחד',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'בעלים';

  @override
  String get chatAdmin => 'מנהל מערכת';

  @override
  String get chatMakeAdmin => 'הפוך למנהל';

  @override
  String get chatRemoveAdmin => 'הסר מנהל';

  @override
  String get chatRemoveMember => 'הסר מהקבוצה';

  @override
  String get chatAddMember => 'הוסף אנשים';

  @override
  String get chatNobodyToAdd => 'לא נותר אף אחד להוסיף.';

  @override
  String get chatLeave => 'עזוב את הקבוצה';

  @override
  String get chatLeaveBody =>
      'לעזוב קבוצה זו? מישהו יצטרך להוסיף אותך מחדש כדי להצטרף שוב.';

  @override
  String get chatCreate => 'צור קבוצה';

  @override
  String get chatPickMembers => 'בחר לפחות שני חברים';

  @override
  String chatNewMessageFrom(String name) {
    return 'הודעה חדשה מ-$name';
  }

  @override
  String get chatImageTooLarge => 'התמונה גדולה מ-8 MB.';

  @override
  String get chatImageUnsupported =>
      'ניתן לשלוח רק תמונות PNG, JPEG, GIF ו-WebP.';

  @override
  String get embeddedBrowserNotAvailable =>
      'דפדפן מוטמע אינו זמין בפלטפורמה זו.';

  @override
  String get adminRestartServerConfirmation =>
      'האם אתה בטוח שברצונך להפעיל מחדש את השרת?';

  @override
  String get adminShutdownServerConfirmation =>
      'האם אתה בטוח שברצונך לכבות את השרת? תצטרך להפעיל אותו מחדש באופן ידני.';

  @override
  String get internal => 'פנימי';

  @override
  String get idle => 'לא פעיל';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'לא נמצאו משתמשים';

  @override
  String get adminNoUsersMatchSearch => 'אין משתמשים התואמים לחיפוש שלך';

  @override
  String get adminNoDevicesFound => 'לא נמצאו מכשירים';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'אין מכשירים התואמים למסננים הנוכחיים';

  @override
  String get remoteAccess => 'גישה מרחוק';

  @override
  String get localOnly => 'מקומי בלבד';

  @override
  String get adminMediaAnalyticsLoadFailed => 'טעינת ניתוח המדיה נכשלה';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'ניתוח משולב מכל ספריות המדיה.';

  @override
  String get analyticsTopArtists => 'אמנים מובילים';

  @override
  String get analyticsTopAuthors => 'סופרים מובילים';

  @override
  String get analyticsTopContributors => 'תורמים מובילים';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ספריות',
      two: 'שתי ספריות',
      one: 'ספרייה אחת',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'עדיין אין סיכומי מדיה מאונדקסת עבור בחירה זו.';

  @override
  String get analyticsLibraryDetails => 'פרטי הספרייה';

  @override
  String get analyticsLibraryBreakdown => 'פילוח לפי ספרייה';

  @override
  String get analyticsNoLibrariesAvailable => 'אין ספריות זמינות.';

  @override
  String get analyticsLibraryShare => 'חלוקת פריטים לפי ספרייה';

  @override
  String get analyticsTopRating => 'הדירוג הנפוץ ביותר';

  @override
  String get analyticsTypicalRuntime => 'זמן צפייה אופייני';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% מהפריטים';
  }

  @override
  String get adminServerAdministrationTitle => 'ניהול השרת';

  @override
  String get adminServerPathData => 'נתונים';

  @override
  String get adminServerPathImageCache => 'מטמון תמונות';

  @override
  String get adminServerPathCache => 'מטמון';

  @override
  String get adminServerPathLogs => 'יומנים';

  @override
  String get adminServerPathMetadata => 'מטא-נתונים';

  @override
  String get adminServerPathTranscode => 'המרת קידוד';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned => 'שרת זה לא החזיר נתיבי שרת.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% בשימוש';
  }

  @override
  String get userActivity => 'פעילות משתמשים';

  @override
  String get systemEvents => 'אירועי מערכת';

  @override
  String get needsAttention => 'דורש טיפול';

  @override
  String get homeVideos => 'סרטוני בית';

  @override
  String get mixedContent => 'תוכן מעורב';

  @override
  String get homeVideosAndPhotos => 'סרטוני בית ותמונות';

  @override
  String get mixedMoviesAndShows => 'סרטים וסדרות מעורבים';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'לא נמצאו הקלטות';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'לא נמצאו עמודי תמונה בארכיון .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'מנוע הרינדור המוטמע נכשל ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'מנוע הרינדור של EPUB נכשל ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'חסר קובץ מקומי עבור הקורא: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status בעת פתיחת נתוני הספר מ-$uri';
  }

  @override
  String get noReadableBookEndpointAvailable => 'לא זמינה נקודת קצה קריאה לספר';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'פורמט ארכיון קומיקס שאינו נתמך: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'תוסף החילוץ של CBR אינו זמין בפלטפורמה זו.';

  @override
  String get failedToExtractCbrArchive => 'חילוץ ארכיון .cbr נכשל.';

  @override
  String get cb7ExtractionUnavailable => 'חילוץ CB7 אינו זמין בפלטפורמה זו.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'תוסף החילוץ של CB7 אינו זמין בפלטפורמה זו.';

  @override
  String get autoHdrSwitching => 'מעבר אוטומטי ל-HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'הפעל אוטומטית HDR בהפעלת וידאו HDR ושחזר את מצב התצוגה ביציאה.';

  @override
  String get whenFullscreen => 'במסך מלא';

  @override
  String get changeArtwork => 'החלף גרפיקה';

  @override
  String get missing => 'חסר';

  @override
  String get clearAllArtworkButton => 'לנקות את כל הגרפיקה?';

  @override
  String get clearAllArtworkWarning =>
      'האם אתה בטוח שברצונך לנקות את כל הגרפיקה שהורדה?';

  @override
  String get confirmClear => 'אישור ניקוי';

  @override
  String confirmClearMessage(String itemType) {
    return 'האם אתה בטוח שברצונך לנקות את $itemType?';
  }

  @override
  String get uploadButton => 'להעלות?';

  @override
  String get resolutionLabel => 'רזולוציה: ';

  @override
  String get onlyShowInterfaceLanguage => 'הצג גרפיקה בשפת הממשק בלבד';

  @override
  String get confirmClearAll => 'אישור ניקוי הכול';

  @override
  String get imageUploadSuccess => 'התמונה הועלתה בהצלחה!';

  @override
  String imageUploadFailed(String error) {
    return 'העלאת התמונה נכשלה: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'הגדרת התמונה נכשלה: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'מחיקת התמונה נכשלה: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'ניקוי כל הגרפיקה נכשל: $error';
  }

  @override
  String get yes => 'כן';

  @override
  String get posterCategory => 'פוסטר';

  @override
  String get backdropsCategory => 'רקעים';

  @override
  String get bannerCategory => 'באנר';

  @override
  String get logoCategory => 'לוגו';

  @override
  String get thumbnailCategory => 'תמונה ממוזערת';

  @override
  String get artCategory => 'גרפיקה';

  @override
  String get discArtCategory => 'גרפיקת דיסק';

  @override
  String get screenshotCategory => 'צילום מסך';

  @override
  String get boxCoverCategory => 'עטיפת קופסה';

  @override
  String get boxRearCoverCategory => 'עטיפה אחורית של קופסה';

  @override
  String get menuArtCategory => 'גרפיקת תפריט';

  @override
  String get confirmItemPoster => 'הפוסטר';

  @override
  String get confirmItemBackdrop => 'הרקע';

  @override
  String get confirmItemBanner => 'הבאנר';

  @override
  String get confirmItemLogo => 'הלוגו';

  @override
  String get confirmItemThumbnail => 'התמונה הממוזערת';

  @override
  String get confirmItemArt => 'הגרפיקה';

  @override
  String get confirmItemDiscArt => 'גרפיקת הדיסק';

  @override
  String get confirmItemScreenshot => 'צילום המסך';

  @override
  String get confirmItemBoxCover => 'עטיפת הקופסה';

  @override
  String get confirmItemBoxRearCover => 'העטיפה האחורית של הקופסה';

  @override
  String get confirmItemMenuArt => 'גרפיקת התפריט';

  @override
  String get resolutionAll => 'הכול';

  @override
  String get resolutionHigh => 'גבוהה (1080p+)';

  @override
  String get resolutionMedium => 'בינונית (720p)';

  @override
  String get resolutionLow => 'נמוכה (מתחת ל-720p)';

  @override
  String get sources => 'מקורות';

  @override
  String get audiobookChapters => 'פרקים';

  @override
  String get audiobookBookmarks => 'סימניות';

  @override
  String get audiobookNotes => 'הערות';

  @override
  String get audiobookQueue => 'תור';

  @override
  String get audiobookTimeline => 'ציר זמן';

  @override
  String get audiobookTimelineEmpty => 'ציר הזמן ריק';

  @override
  String get audiobookFocusedTimeline => 'ציר זמן ממוקד';

  @override
  String get audiobookFullTimeline => 'ציר זמן מלא';

  @override
  String get audiobookExportBookmarks => 'ייצוא סימניות';

  @override
  String get audiobookExportNotes => 'ייצוא הערות';

  @override
  String get audiobookExportAll => 'ייצוא הכול';

  @override
  String audiobookExportSuccess(String path) {
    return 'הייצוא נשמר ב-$path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'הייצוא נכשל: $error';
  }

  @override
  String get audiobookLyrics => 'מילות השיר';

  @override
  String get audiobookAddBookmark => 'הוסף סימנייה';

  @override
  String get audiobookAddNote => 'הוסף הערה';

  @override
  String get audiobookEditNote => 'ערוך הערה';

  @override
  String get audiobookNoteHint => 'כתוב הערה לרגע הזה';

  @override
  String get audiobookSleepTimer => 'טיימר שינה';

  @override
  String get audiobookSleepOff => 'כבוי';

  @override
  String get audiobookSleepEndOfChapter => 'סוף הפרק';

  @override
  String get audiobookSleepCustom => 'מותאם אישית';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'נותרו $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דקות',
      two: 'שתי דקות',
      one: 'דקה אחת',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'מהירות הפעלה';

  @override
  String get audiobookRemainingTime => 'נותר';

  @override
  String get audiobookElapsedTime => 'חלף';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'אחורה $seconds שניות';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'קדימה $seconds שניות';
  }

  @override
  String get audiobookPreviousChapter => 'הפרק הקודם';

  @override
  String get audiobookNextChapter => 'הפרק הבא';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'פרק $current מתוך $total';
  }

  @override
  String get audiobookNoChapters => 'אין פרקים';

  @override
  String get audiobookNoBookmarks => 'אין עדיין סימניות';

  @override
  String get audiobookNoNotes => 'אין עדיין הערות';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'סימנייה נוספה ב-$position';
  }

  @override
  String get audiobookSpeedReset => 'איפוס ל-1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'שמור';

  @override
  String get audiobookCancel => 'בטל';

  @override
  String get audiobookDelete => 'מחק';

  @override
  String get subtitlePreferencesDescription =>
      'שנה מצבי כתוביות, שפות ברירת מחדל, מראה ואפשרויות רינדור.';

  @override
  String get subtitleRendering => 'רינדור כתוביות';

  @override
  String get displayOptions => 'אפשרויות תצוגה';

  @override
  String get releaseDateAscending => 'תאריך יציאה (מהישן לחדש)';

  @override
  String get releaseDateDescending => 'תאריך יציאה (מהחדש לישן)';

  @override
  String get groupContributions => 'קיבוץ תרומות';

  @override
  String get groupMultipleRoles => 'קבץ תפקידים מרובים';

  @override
  String get libraryWriteAccessWarningTitle => 'אזהרת הרשאת כתיבה לספרייה';

  @override
  String get libraryWriteAccessHowToFix => 'איך לתקן זאת:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. הענק הרשאות כתיבה למשתמש השירות של Jellyfin (למשל jellyfin או PUID/PGID של Docker) לתיקיות ספריית המדיה שלך בשרת.\n\n2. לחלופין, עבור אל לוח הבקרה של Jellyfin -> ספריות, ערוך את הספרייה הזו והשבת את \'שמירת גרפיקה בתיקיות המדיה\' כדי לאחסן את הגרפיקה במסד הנתונים הפנימי של Jellyfin.';

  @override
  String get dismiss => 'סגור';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'הספרייה \"$libraryName\" שלך מוגדרת לשמור גרפיקה ישירות בתיקיות המדיה (האפשרות \'שמירת גרפיקה בתיקיות המדיה\' מופעלת). עם זאת, Jellyfin בדק את הרשאות הכתיבה ואין לו הרשאה לכתוב קבצים לתיקייה הזו:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'נראה ש-Jellyfin לא הצליח לעדכן את הגרפיקה. הספרייה שלך מוגדרת לשמור גרפיקה ישירות בתיקיות המדיה (האפשרות \'שמירת גרפיקה בתיקיות המדיה\' מופעלת). שגיאה זו מתרחשת בדרך כלל כאשר לתהליך שרת Jellyfin אין הרשאה לכתוב קבצים לתיקיות המדיה שלך.';

  @override
  String get replay => 'הפעל שוב';

  @override
  String get fileInformation => 'פרטי הקובץ';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'גודל: $size  •  פורמט: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'תאריך הוספה: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'הצג את כל רצועות השמע ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'הצג את כל רצועות הכתוביות ($count)';
  }

  @override
  String get checkingDirectPlay => 'בודק יכולת הפעלה ישירה...';

  @override
  String get directPlayCapabilityLabel => 'יכולת הפעלה ישירה: ';

  @override
  String get forced => 'כפוי';

  @override
  String get transcodeContainerNotSupported =>
      'פורמט המכל אינו נתמך על ידי הנגן.';

  @override
  String get transcodeVideoCodecNotSupported => 'קודק הווידאו אינו נתמך.';

  @override
  String get transcodeAudioCodecNotSupported => 'קודק השמע אינו נתמך.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'פורמט הכתוביות אינו נתמך (נדרשת צריבה).';

  @override
  String get transcodeAudioProfileNotSupported => 'פרופיל השמע אינו נתמך.';

  @override
  String get transcodeVideoProfileNotSupported => 'פרופיל הווידאו אינו נתמך.';

  @override
  String get transcodeVideoLevelNotSupported => 'רמת הווידאו אינה נתמכת.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'רזולוציית הווידאו אינה נתמכת במכשיר זה.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'עומק הסיביות של הווידאו אינו נתמך.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'קצב הפריימים של הווידאו אינו נתמך.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'קצב הסיביות של הקובץ חורג ממגבלת ההזרמה.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'קצב הסיביות של הווידאו חורג ממגבלת ההזרמה.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'קצב הסיביות של השמע חורג ממגבלת ההזרמה.';

  @override
  String get transcodeAudioChannelsNotSupported => 'מספר ערוצי השמע אינו נתמך.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'קודק השמע ($codec) אינו נתמך ישירות.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'טיפ: אם הרסיבר או הסאונדבר שלך תומך ב-$codec, הפעל העברה ישירה (Passthrough) של שמע בהגדרות השמע.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'מספר ערוצי השמע (${channels}ch) חורג ממגבלת הנגן.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'טיפ: התאם את \"מספר ערוצי שמע מרבי\" או המרה מרובת-ערוצים בהגדרות השמע.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'כתוביות ASS/SSA דורשות קידוד מחדש מכיוון שניגון ישיר כבוי.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'טיפ: הפעל \"ניגון ישיר של ASS/SSA\" בהגדרות הניגון כדי לנגן ישירות ללא קידוד מחדש.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'כתוביות PGS דורשות קידוד מחדש מכיוון שניגון ישיר כבוי.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'טיפ: הפעל \"ניגון ישיר של PGS\" בהגדרות הניגון כדי לנגן ישירות ללא קידוד מחדש.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'פורמט הכתוביות ($codec) אינו נתמך ישירות וחייב להיות צרוב בווידאו.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'קצב הסיביות של הקובץ ($fileBitrate) חורג ממגבלת ההזרמה המוגדרת ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'קצב הסיביות של הקובץ ($fileBitrate) חורג ממגבלת ההזרמה שהוגדרה בשרת ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'טיפ: הגדל את \"קצב סיביות מרבי להזרמה\" בהגדרות הניגון כדי לאפשר הזרמה ישירה.';

  @override
  String get transcodeResolutionHint =>
      'טיפ: הגדל את \"רזולוציה מרבית\" בהגדרות הניגון כדי לאפשר הזרמה ישירה.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'הטווח הדינמי של הווידאו (למשל Dolby Vision / HDR) אינו נתמך במסך זה.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'ניגון ישיר של שכבת השיפור ב-Dolby Vision Profile 7 מושבת.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'טיפ: הפעל \"ניגון ישיר של Dolby Vision Profile 7\" בהגדרות הניגון אם המסך שלך תומך בכך.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'קידוד מחדש מועדף כחלופה ל-Dolby Vision לפי הגדרות המשתמש.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'טיפ: הגדר את \"חלופת Dolby Vision\" ל-\"נגן כ-HDR10\" בהגדרות הניגון כדי להימנע מקידוד מחדש.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'המסך המחובר אינו מדווח על תמיכה ב-HDR או ב-Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'למסך המחובר חסרה תמיכה ב-HDR10 הנדרשת כחלופה ל-Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'קצב הדגימה של השמע אינו נתמך.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'עומק הסיביות של השמע אינו נתמך.';

  @override
  String get transcodeRefFramesNotSupported =>
      'מספר פריימי הייחוס של הווידאו חורג ממגבלות הנגן.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'וידאו אנאמורפי אינו נתמך.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'וידאו שזור (Interlaced) אינו נתמך.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'רצועת השמע המשנית דורשת קידוד מחדש.';

  @override
  String get transcodeDirectPlayError => 'ניגון ישיר אינו נתמך בפורמט מדיה זה.';

  @override
  String get sortServerOrder => 'סדר השרת';

  @override
  String get sortAlphabetical => 'לפי סדר האלפבית';

  @override
  String get sortReleaseAscending => 'סדר יציאה (מהישן לחדש)';

  @override
  String get sortReleaseDescending => 'סדר יציאה (מהחדש לישן)';

  @override
  String get sortCustomDragDrop => 'מותאם אישית (גרירה ושחרור)';

  @override
  String sortCurrent(String option) {
    return 'מיון: $option';
  }

  @override
  String get playlistSortOptions => 'אפשרויות מיון של רשימת ההשמעה';

  @override
  String playlistSortPill(String sort) {
    return 'מיון: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'סינון: $filter';
  }

  @override
  String get resetSort => 'אפס מיון';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'צפה שוב בעונה $season פרק $episode';
  }

  @override
  String get rewatchPlaylist => 'צפה שוב ברשימת ההשמעה';

  @override
  String get noSubtitlesFound => 'לא נמצאו כתוביות.';

  @override
  String get adminControls => 'בקרות מנהל';

  @override
  String get impellerRendering => 'מנוע רינדור (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller הוא מנוע ה-GPU המודרני של Flutter, לאנימציות חלקות יותר ולפחות קפיצות. בחלק ממכשירי הטלוויזיה ובמעבדים גרפיים ישנים הוא עלול לגרום לתקלות תצוגה או לווידאו שחור; כבה אותו אם אתה נתקל בכך. אוטומטי בוחר את ברירת המחדל הטובה ביותר עבור המכשיר שלך. הפעל מחדש את Moonfin כדי להחיל.';

  @override
  String get impellerAuto => 'אוטומטי';

  @override
  String get impellerOn => 'פועל';

  @override
  String get impellerOff => 'כבוי';

  @override
  String get impellerRestartTitle => 'נדרשת הפעלה מחדש';

  @override
  String get impellerRestartMessage =>
      'יש להפעיל מחדש את Moonfin כדי לשנות את מנוע הרינדור. סגור את האפליקציה עכשיו ופתח אותה שוב כדי להחיל.';

  @override
  String get impellerCloseNow => 'סגור את האפליקציה עכשיו';

  @override
  String get adminRefreshLibrary => 'רענן ספרייה';

  @override
  String get adminRefreshAllLibraries => 'רענן את כל הספריות';

  @override
  String get adminRepoSortDateOldest => 'תאריך הוספה (הישן ביותר תחילה)';

  @override
  String get adminRepoSortDateNewest => 'תאריך הוספה (החדש ביותר תחילה)';

  @override
  String get adminRepoSortNameAsc => 'לפי סדר האלפבית (א-ת)';

  @override
  String get adminRepoSortNameDesc => 'לפי סדר האלפבית (ת-א)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'טוען ניתוח שרת... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'התאם למקור';

  @override
  String get imdbTop250Movies => '250 הסרטים המובילים ב-IMDb';

  @override
  String get imdbTop250TvShows => '250 סדרות הטלוויזיה המובילות ב-IMDb';

  @override
  String get imdbMostPopularMovies => 'הסרטים הפופולריים ביותר ב-IMDb';

  @override
  String get imdbMostPopularTvShows =>
      'סדרות הטלוויזיה הפופולריות ביותר ב-IMDb';

  @override
  String get imdbLowestRatedMovies => 'הסרטים בעלי הדירוג הנמוך ביותר ב-IMDb';

  @override
  String get imdbTopEnglishMovies =>
      'הסרטים באנגלית עם הדירוג הגבוה ביותר ב-IMDb';

  @override
  String get addToWatchlist => 'הוסף לרשימת הצפייה';

  @override
  String get removeFromWatchlist => 'הסר מרשימת הצפייה';

  @override
  String get watchlistUpdateFailed => 'לא ניתן היה לעדכן את רשימת הצפייה';

  @override
  String get adminSearchParameters => 'פרמטרי חיפוש';

  @override
  String get adminCurrentMetadata => 'מטא-דאטה נוכחיים';

  @override
  String get adminLabelYear => 'שנה';

  @override
  String get adminReplaceImages => 'החלף תמונות קיימות';

  @override
  String get adminBackToSearch => 'חזור לקריטריוני החיפוש';

  @override
  String get grouping => 'קיבוץ';

  @override
  String get groupByType => 'קבץ לפי סוג';

  @override
  String get playlistTypes => 'סוגי פלייליסטים';

  @override
  String get playlistTypeVideo => 'וידאו';

  @override
  String get playlistTypeMusicVideo => 'קליפ';

  @override
  String get playlistTypeAudio => 'שמע (מוזיקה)';

  @override
  String get playlistTypeAudiobook => 'ספר שמע';

  @override
  String get playlistTypeBook => 'ספר';

  @override
  String get playlistTypePhoto => 'תמונה';

  @override
  String get playlistTypeMixed => 'מעורב';

  @override
  String get videoPlaylistsSection => 'פלייליסטים של וידאו';

  @override
  String get musicVideoPlaylistsSection => 'פלייליסטים של קליפים';

  @override
  String get audioPlaylistsSection => 'רשימות השמעה של שמע';

  @override
  String get audiobookPlaylistsSection => 'פלייליסטים של ספרי שמע';

  @override
  String get bookPlaylistsSection => 'פלייליסטים של ספרים';

  @override
  String get photoPlaylistsSection => 'פלייליסטים של תמונות';

  @override
  String get mixedPlaylistsSection => 'פלייליסטים מעורבים';

  @override
  String get currentTime => 'השעה הנוכחית';

  @override
  String get playbackTimeDisplay => 'זמן בסרגל ההתקדמות';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'בחר אילו תוויות זמן יופיעו סביב סרגל התקדמות הניגון.';

  @override
  String get playbackTimeTotal => 'משך כולל';

  @override
  String get playbackTimeRemaining => 'זמן שנותר';

  @override
  String get playbackTimeEndsAt => 'מסתיים בשעה';

  @override
  String get playbackTimeElapsed => 'זמן שחלף';

  @override
  String get playbackTimeVideoSection => 'נגן וידאו';

  @override
  String get playbackTimeMusicSection => 'נגן מוזיקה';

  @override
  String get playbackTimeSlotDescription => 'בחר מה יוצג כאן, או הסתר זאת.';

  @override
  String get playbackTimeAboveBarLeft => 'מעל הסרגל, משמאל';

  @override
  String get playbackTimeAboveBarCenter => 'מעל הסרגל, במרכז';

  @override
  String get playbackTimeAboveBarRight => 'מעל הסרגל, מימין';

  @override
  String get playbackTimeBelowBarLeft => 'מתחת לסרגל, משמאל';

  @override
  String get playbackTimeBelowBarCenter => 'מתחת לסרגל, במרכז';

  @override
  String get playbackTimeBelowBarRight => 'מתחת לסרגל, מימין';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'בחר מה יוצג בצד ימין של סרגל התקדמות המוזיקה.';

  @override
  String get groupByTitle => 'קבץ לפי';

  @override
  String get groupByDecade => 'עשור (שנה)';

  @override
  String get groupByParentalRating => 'דירוג גיל';

  @override
  String get groupByStudio => 'אולפן';

  @override
  String get showAlphabeticalFilters => 'הצג אלפבית';

  @override
  String get libraryFolderView => 'תצוגת תיקיות';

  @override
  String get personalRatingStyle => 'סגנון דירוג אישי';

  @override
  String get personalRatingThumbs => 'אהבתי / לא אהבתי';

  @override
  String get personalRatingStars => '5 כוכבים';

  @override
  String get personalRatingNumeric => 'ציון מספרי מתוך 10';

  @override
  String get personalRatingIntervals => 'מרווחי דירוג';

  @override
  String get personalRatingIntervalWhole => 'שלם (1)';

  @override
  String get personalRatingIntervalHalf => 'חצי (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'רבע (0.25)';

  @override
  String get rate => 'דרג';

  @override
  String get like => 'אהבתי';

  @override
  String get dislike => 'לא אהבתי';

  @override
  String get personalRatingClear => 'נקה דירוג';

  @override
  String get personalRatingRated => 'דורג';

  @override
  String get personalRatingMine => 'הדירוג שלי';

  @override
  String get personalRatingSaveFailed => 'לא ניתן לשמור את הדירוג';

  @override
  String get increase => 'הגדל';

  @override
  String get decrease => 'הקטן';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'בתהליך';

  @override
  String get filterUnreleased => 'טרם יצא';

  @override
  String get filterTrailers => 'טריילרים';

  @override
  String get filterExtras => 'תוספות';

  @override
  String get filterThemeSongs => 'שירי נושא';

  @override
  String get filterThemeVideos => 'סרטוני נושא';

  @override
  String get source => 'מקור';

  @override
  String get years => 'שנים';

  @override
  String get audioLanguage => 'שפת שמע';

  @override
  String get subtitleLanguage => 'שפת כתוביות';

  @override
  String get clearFilters => 'נקה מסננים';

  @override
  String get seerrShortcutsRow => 'עיון ב-Seerr';

  @override
  String get seerrReleased => 'יצא לאור';

  @override
  String get seerrMinRating => 'דירוג מינימלי';

  @override
  String get seerrMinVotes => 'מספר הצבעות מינימלי';

  @override
  String get seerrOriginalLanguage => 'שפת מקור';

  @override
  String get seerrRuntime => 'זמן צפייה';

  @override
  String get seerrStatusReturning => 'חוזרת לעונה נוספת';

  @override
  String get seerrStatusPlanned => 'מתוכנן';

  @override
  String get seerrStatusInProduction => 'בהפקה';

  @override
  String get seerrStatusCanceled => 'בוטל';

  @override
  String get seerrStatusPilot => 'פיילוט';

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
  String get subtitleHdrSeparate => 'סגנון נפרד ל-HDR';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'לבן בהיר הרבה יותר ב-HDR מאשר ב-SDR, ולכן סגנון עמום יותר כאן מונע סנוור';

  @override
  String get subtitleBold => 'טקסט מודגש';

  @override
  String get subtitleStrokeWidth => 'עובי קו מתאר';

  @override
  String get subtitleFont => 'גופן';

  @override
  String get subtitleFontDescription =>
      'הגופנים יורדים מ-Google Fonts בפעם הראשונה שתבחר בהם';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'לא ניתן להוריד את הגופן $font';
  }

  @override
  String get subtitleShadow => 'צל טקסט';

  @override
  String get subtitleShadowIntensity => 'עוצמת צל';

  @override
  String get subtitleShadowOffset => 'קיזוז צל';

  @override
  String get subtitleShadowBlur => 'טשטוש צל';

  @override
  String get scrollSensitivity => 'רגישות גלילה';

  @override
  String get scrollSensitivitySubtitle =>
      'כמה רחוק גוללת כל לחיצה בגלגלת העכבר';

  @override
  String get mediaDetailsAndSpoilers => 'פרטי מדיה וספוילרים';

  @override
  String get openTrailersExternally => 'פתח טריילרים באפליקציה חיצונית';

  @override
  String get openTrailersExternallySubtitle =>
      'טריילרים נפתחים באפליקציית YouTube או בדפדפן במקום בנגן המובנה';

  @override
  String get hideDetailsMediaDescription => 'הסתר תיאור מדיה';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'הסתר את טקסט התיאור של הסרט או הפרק.';

  @override
  String get toggleMediaDescriptionVisibility => 'שליטה בנראות תיאורי מדיה';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'הסתר תיאורי מדיה מדפי פרטים שונים.';

  @override
  String get mediaDescriptionVisibilityTitle => 'נראות תיאור מדיה';

  @override
  String get hideMediaDescriptionMovie => 'עמודי סרטים';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'הסתר תיאורים בעמודי פרטי סרטים';

  @override
  String get hideMediaDescriptionShow => 'עמודי סדרות';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'הסתר תיאורים בעמודי פרטי סדרות';

  @override
  String get hideMediaDescriptionSeason => 'עמודי עונות';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'הסתר תיאורים בעמודי פרטי עונות';

  @override
  String get hideMediaDescriptionEpisode => 'עמודי פרקים';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'הסתר תיאורים בעמודי פרטי פרקים, ברשימות פרקי עונה ובמגירת הנגן';

  @override
  String get hideMediaDescriptionBoxSet => 'עמודי אוספים';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'הסתר תיאורים בעמודי אוספים ומארזים';

  @override
  String get detailUseSeriesThumbnails => 'השתמש בתמונות ממוזערות של הסדרה';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'החלף את כל התמונות הממוזערות בעמוד הפרטים הקלאסי בתמונה הממוזערת של הסדרה';

  @override
  String get minimalistEpisodeDetails => 'פרטי פרקים במינימליסטי';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'הצג את התיאור, זמן הצפייה וההתקדמות של כל פרק על כרטיסיות הפרקים במינימליסטי.';

  @override
  String get hideHomeMediaDescription => 'הסתר תיאור מדיה';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'הסתר את טקסט התיאור של הסרט או הפרק.';

  @override
  String get hideHomeWatchProgress => 'הסתר התקדמות צפייה';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'הסתר את סרגל ההתקדמות על פוסטרים שהתחלת לצפות בהם.';

  @override
  String get hideHomeUnwatchedCount => 'הסתר מספר שלא נצפו';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'הסתר את התגית המציגה כמה פרקים נותרו לצפייה.';

  @override
  String get continueWatchingAndNextUpHeader => 'המשך צפייה והבא בתור';

  @override
  String get setupSkip => 'דלג על ההגדרה';

  @override
  String get setupNavbarQuestion => 'היכן ימוקם סרגל הניווט?';

  @override
  String get setupMediaBarQuestion => 'איך ייראה החלק העליון של מסך הבית?';

  @override
  String get setupHomeRowsQuestion => 'איך ייראו השורות שלך?';

  @override
  String get setupDetailQuestion => 'איך סרט או סדרה ייראו כשפותחים אותם?';

  @override
  String get setupTourQuestion => 'הכול מוכן. הנה מה שעוד מחכה לך כאן.';

  @override
  String get setupPlaybackLanguages => 'שפות ניגון';

  @override
  String get setupOptional => 'אופציונלי';

  @override
  String get setupStyleClassic => 'קלאסי';

  @override
  String get setupStyleModern => 'מודרני';

  @override
  String get setupRowsClassicHint => 'דחוס. יותר שורות על המסך בו-זמנית.';

  @override
  String get setupRowsModernHint => 'כרטיסיות גדולות יותר עם שמות מתחתן.';

  @override
  String get setupRowsCarouselHint => 'פוסטרים עם חלונית פרטים גדולה מתחת.';

  @override
  String get setupDetailClassicHint => 'הכול ממורכז בעמודה אחת.';

  @override
  String get setupDetailModernHint => 'קולנועי, עם לשוניות לשחקנים ותוספות.';

  @override
  String get setupStyleSpotlight => 'זרקור';

  @override
  String get setupDetailSpotlightHint =>
      'תמונה ראשית תחילה, עם כרטיסיות קופצות לשחקנים ותוספות.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'מסך מלא, עם מקטעים מוערמים במקום לשוניות.';

  @override
  String get setupStyleMinimalist => 'מינימליסטי';

  @override
  String get setupDetailMinimalistHint =>
      'תמונת הכותר, כפתור ניגון אחד והפרקים.';

  @override
  String get setupStyleStage => 'במה';

  @override
  String get setupDetailStageHint =>
      'הפוסטר בחזית, עם כפתור ניגון מתחתיו והפרטים לצדו.';

  @override
  String get setupStylePremiere => 'בכורה';

  @override
  String get setupDetailPremiereHint =>
      'הכותר ממורכז מעל תמונת רקע במסך מלא, וכל השאר בהמשך העמוד.';

  @override
  String get setupStyleQuickLook => 'הצצה מהירה';

  @override
  String get setupDetailQuickLookHint =>
      'מגירה מעל המסך שבו היית, עם ניגון ופרטים בסיסיים, והעמוד המלא במרחק לחיצה.';

  @override
  String get setupStyleFrost => 'Frost';

  @override
  String get setupDetailFrostHint =>
      'הכותר בחלון זכוכית מעל רקע מטושטש, עם לשוניות מתחת לכפתורים.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'לשוניות מוארות מעל הכותר, כרטיס לניגון, וכל חלק בעמוד מאחורי לשונית משלו.';

  @override
  String get marqueeNowShowing => 'מוצג כעת';

  @override
  String get marqueeDirectorsWriters => 'במאים ותסריטאים';

  @override
  String get marqueePartOf => 'חלק מ-';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'פרק $episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'פ$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'ניגון ישיר במכשיר זה';

  @override
  String get marqueeEpisodeDetails => 'פרטי הפרק';

  @override
  String get marqueeOpenSeason => 'פתח עונה';

  @override
  String get marqueeNowReading => 'בקריאה כעת';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, ספר $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'פרק $number מתוך $count';
  }

  @override
  String get marqueePerson => 'אדם';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ב-$count כותרים',
      one: 'בכותר אחד',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'בקרוב';

  @override
  String get marqueeNotInLibrary => 'לא בספרייה שלך';

  @override
  String marqueeRequestedOn(String date) {
    return 'התבקש ב-$date';
  }

  @override
  String get marqueeArtist => 'אמן';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פריטים',
      one: 'פריט אחד',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count סרטים',
      one: 'סרט אחד',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position מתוך $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count בספרייה שלך';
  }

  @override
  String get marqueeDirectPlayNo => 'קידוד מחדש במכשיר זה';

  @override
  String get setupNavbarStyleQuestion => 'איך הסרגל התחתון צריך להיראות?';

  @override
  String get setupTopNavbarStyleQuestion => 'איך ייראה הסרגל העליון?';

  @override
  String get setupSidebarStyleQuestion => 'איך ייראה סרגל הצד?';

  @override
  String get setupNavbarStyleDockHint => 'גלולה צפה עם תוויות מתחת לכל לשונית.';

  @override
  String get setupNavbarStyleSplitHint =>
      'לחיפוש יש כפתור משלו, והסרגל מתכווץ בזמן גלילה.';

  @override
  String get setupNavbarStyleStripHint => 'סרגל ברוחב מלא לאורך הקצה התחתון.';

  @override
  String get setupPickALook => 'בחר מראה';

  @override
  String get setupTourMoreHeader => 'יש עוד אפשרויות שמחכות בהגדרות';

  @override
  String get setupTourBulletRequests => 'בקשות Seerr';

  @override
  String get setupTourBulletThemes => 'ערכות נושא מותאמות אישית';

  @override
  String get setupTourBulletDownloads => 'הורדות לצפייה לא מקוונת';

  @override
  String get setupTourBulletMore => 'ועוד הרבה';

  @override
  String setupStepOf(int current, int total) {
    return 'שלב $current מתוך $total';
  }

  @override
  String get setupCurrent => 'נוכחי';

  @override
  String get setupMoonbaseTitle => 'הוסף את Moonbase לשרת שלך';

  @override
  String get setupMoonbaseHint =>
      'תוסף שרת חינמי שפותח יכולות נוספות ב-Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase חינמי ורץ על השרת שלך. איתו, Moonfin מקבל:';

  @override
  String get setupMoonbaseAskAdmin =>
      'רק מנהל שרת יכול להתקין את זה. שלח לו קישור זה.';

  @override
  String get setupMoonbaseManualSteps =>
      'ההתקנה דורשת כמה שלבים בשרת שלך. כולם מופיעים בקישור זה.';

  @override
  String get setupMoonbaseInstalling => 'מתקין את Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase הותקן. הוא יופעל כשהשרת יופעל מחדש, מה שיעצור כל ניגון פעיל כרגע.';

  @override
  String get setupMoonbaseRestarting =>
      'השרת מופעל מחדש. Moonbase יופעל ברגע שהשרת יחזור.';

  @override
  String get moonbaseFeatureSync => 'הגדרות מסונכרנות בין המכשירים שלך';

  @override
  String get moonbaseFeatureRatings => 'דירוגים נוספים וביקורות מ-TMDB';

  @override
  String get moonbaseFeatureRows => 'שורות מותאמות אישית מהרשימות האהובות עליך';

  @override
  String get moonbaseFeatureGames => 'משחקי רטרו עם שמירות מסונכרנות';

  @override
  String get moonbaseFeatureCalendar => 'לוח שנה של מה שמגיע בקרוב';

  @override
  String get moonbaseFeatureCollections => 'סדר מותאם אישית לכל אוסף';

  @override
  String get moonbaseFeatureMessages => 'הודעות ממנהל השרת שלך';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'לא ניתן היה להתקין את Moonbase. $error';
  }

  @override
  String get setupTvHint =>
      'למעלה ולמטה לתצוגה מקדימה · אישור לבחירה · חזרה פעמיים לדילוג';

  @override
  String get setupNavbarTopHint => 'לשוניות לרוחב החלק העליון של המסך.';

  @override
  String get setupNavbarLeftHint => 'פס דק של סמלים בצד המסך.';

  @override
  String get setupNavbarBottomHint =>
      'לשוניות לאורך הקצה התחתון, בהישג יד של האגודל.';

  @override
  String get setupMediaBarMoonfinHint =>
      'תמונה גדולה עם השם, הפרטים והתקציר מעליה.';

  @override
  String get setupMediaBarMakdHint =>
      'תמונה גדולה המובלת על ידי לוגו כותר גדול.';

  @override
  String get setupMediaBarBookshelfHint =>
      'כותרים מסודרים על מדף כשדרות ספרים, כשהכותר המומלץ מופנה קדימה.';

  @override
  String get setupMediaBarGalleryHint =>
      'הכותר המומלץ פתוח, כשהבאים אחריו מסודרים לצדו.';

  @override
  String get setupMediaBarBannerHint =>
      'באנר נמוך יותר מעל השורות, כך שיותר שורות נכנסות למסך.';

  @override
  String get setupMediaBarAyaHint =>
      'התמונה במרכז בתוך חלונית ממוסגרת, עם השורות שלך ממש מתחתיה.';

  @override
  String get setupMediaBarOffHint =>
      'ללא אזור מומלצים. מסך הבית נפתח ישר אל השורות שלך.';

  @override
  String get runSetupAgain => 'הפעל הגדרה מחדש';

  @override
  String get serverMessages => 'הודעות';

  @override
  String get serverMessagesEmpty => 'אין עדיין הודעות מהשרת שלך';

  @override
  String get serverMessagesMarkAllRead => 'סמן הכול כנקרא';

  @override
  String get serverMessagesShowButton => 'הצג כפתור הודעות';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'מוסיף כפתור לתפריט עבור הודעות שנשלחו על ידי מנהל השרת';

  @override
  String get showBookDiscoverTab => 'הצג גילוי בספריית הספרים';

  @override
  String get showBookDiscoverTabDescription =>
      'עיין בכותרים מ-Open Library ו-LibriVox בספריות הספרים וספרי השמע שלך';

  @override
  String get bookFoldersAsSeries => 'התייחס לתיקיות ספרים כאל סדרות';

  @override
  String get bookFoldersAsSeriesDescription =>
      'התייחס לתיקיות המכילות ספרים כסדרות במקום להסתמך על המטא-דאטה של כל ספר בנפרד';

  @override
  String get autoDownloadNewEpisodes => 'הורדה אוטומטית של פרקים חדשים';

  @override
  String get autoDownloadStop => 'הפסק הורדה אוטומטית';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'מוריד פרקים חדשים, עד $count פרקים שלא נצפו בכל פעם',
      one: 'מוריד פרקים חדשים, עד פרק אחד שלא נצפה בכל פעם',
      zero: 'מוריד כל פרק חדש',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'פעיל • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'איכויות בקידוד מחדש יורדות רק בזמן ש-Moonfin פתוח. איכות מקורית יורדת גם ברקע.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'הורדות בקידוד מחדש לא יכולות להמשיך לאחר הפרעה ומתחילות מחדש מההתחלה. איכות מקורית יכולה להמשיך.';

  @override
  String get autoDownloadForegroundOnly => 'יורד רק בזמן ש-Moonfin פתוח';

  @override
  String get autoDownloadQualityTitle => 'איכות הורדה אוטומטית';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'הורדה אוטומטית הופעלה עבור $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'הורדה אוטומטית הופסקה עבור $title';
  }

  @override
  String get smartDownloadsSection => 'הורדות חכמות';

  @override
  String get smartDownloadsEnable => 'הורד את הפרקים הבאים';

  @override
  String get smartDownloadsEnableDescription =>
      'כשאתה מסיים פרק בכל מכשיר, Moonfin מוריד את הפרקים הבאים. פרקים שהוא מוריד נמחקים לאחר הצפייה.';

  @override
  String get smartDownloadsKeepReady => 'פרקים לשמירה בהורדות';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'שומר את $count הפרקים הבאים בהורדות',
      one: 'שומר את הפרק הבא בהורדות',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'פרקים שכבר הורדו נשארים במכשיר שלך. המספר החדש חל על הורדות עתידיות.';

  @override
  String get autoDownloadSection => 'הורדות אוטומטיות';

  @override
  String get autoDownloadEnable => 'הפעל הורדות אוטומטיות';

  @override
  String get autoDownloadEnableSubtitle =>
      'מוריד פרקים חדשים של הסדרות שאתה עוקב אחריהן. פרקים קיימים עדיין ניתן להוריד ידנית.';

  @override
  String get autoDownloadKeepUnwatched => 'שמור פרקים שלא נצפו';

  @override
  String get autoDownloadKeepAll => 'הכול';

  @override
  String get autoDownloadDelete => 'מחק פרקים שהורדו';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'מתי להסיר פרקים שהורדו עבור סדרות שאתה עוקב אחריהן, לאחר הצפייה בהם';

  @override
  String get removeWatchedDownloads => 'הסר הורדות שנצפו';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'מתי להסיר פרקים וסרטים שהורדת בעצמך. רק אלה שצפית בהם לאחר הפעלת הגדרה זו יוסרו';

  @override
  String get removeWatchedAsk => 'שאל אותי';

  @override
  String get deleteFinishedDownloadTitle => 'למחוק הורדה זו?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'סיימת את $title. מחק את ההורדה כדי לפנות מקום, או שמור אותה והפסק לשאול.';
  }

  @override
  String get notNow => 'לא עכשיו';

  @override
  String get keepDownloaded => 'שמור בהורדות';

  @override
  String get keepDownloadedSubtitle => 'לעולם אל תסיר אוטומטית לאחר הצפייה';

  @override
  String get autoDownloadDeleteNever => 'אף פעם';

  @override
  String get autoDownloadDeleteImmediately => 'מיד לאחר הצפייה';

  @override
  String get autoDownloadDeleteAfterDay => 'יום אחד לאחר הצפייה';

  @override
  String get autoDownloadDeleteAfterWeek => 'שבוע לאחר הצפייה';

  @override
  String get autoDownloadBackgroundRefresh => 'בדוק ברקע';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'אפשר למערכת לבדוק מעת לעת אם יש פרקים חדשים בזמן ש-Moonfin סגור';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'רענון יישומים ברקע מושבת עבור Moonfin. הפעל אותו בהגדרות iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'השימוש ברקע מוגבל עבור Moonfin בהגדרות Android.';

  @override
  String get autoDownloadCheckNow => 'בדוק עכשיו';

  @override
  String get autoDownloadChecking => 'בודק...';

  @override
  String get autoDownloadNeverChecked => 'טרם נבדק';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued פרקים בתור',
      one: 'פרק אחד בתור',
      zero: 'אין חדש',
    );
    return 'בדיקה אחרונה $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'בדיקה אחרונה $when נכשלה: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'סדרות במעקב';

  @override
  String get autoDownloadNoSubscriptions =>
      'פתח סדרה ובחר \"הורדה אוטומטית של פרקים חדשים\" מתפריט ההורדות שלה';

  @override
  String get autoDownloadRemove => 'הפסק מעקב';

  @override
  String get autoDownloadStorageFull => 'אין מספיק שטח אחסון';

  @override
  String get autoDownloadWaitingForWifi => 'ממתין ל-WiFi';

  @override
  String get downloadNotificationRunning => 'מוריד';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'מוריד ($done/$total)';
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
      other: 'ההורדות הושלמו',
      one: 'ההורדה הושלמה',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name נשמר לצפייה לא מקוונת';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פריטים נשמרו לצפייה לא מקוונת',
      one: 'פריט אחד נשמר לצפייה לא מקוונת',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פרקים',
      one: 'פרק אחד',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'ההורדה נכשלה';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'הודעה מרחוק';

  @override
  String get serverMessagesNotificationReceived => 'התקבלה הודעה';

  @override
  String get downloadStorageLimitReached =>
      'הגעת למגבלת האחסון. פנה מקום או הגדל את המגבלה.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'אין מספיק שטח אחסון: נדרש $needed, פנוי $free';
  }

  @override
  String get autoDownloadStorageFullTitle => 'אין מספיק שטח אחסון לפרקים חדשים';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פרקים ממתינים לשטח פנוי.',
      one: '$name דורש $size.',
    );
    return '$_temp0 פנה מקום או הגדל את מגבלת ההורדות.';
  }

  @override
  String get pageTransitions => 'מעברי עמודים';

  @override
  String get pageTransitionsSubtitle =>
      'מתאים את משך העמעום בעת מעבר בין עמודים';

  @override
  String get navigationSpeed => 'מהירות ניווט';

  @override
  String get navigationSpeedSubtitle =>
      'מתאים את מהירות תנועת סמן המיקוד בין פריטים ושורות';

  @override
  String get modernCardsTransitionSpeed => 'מהירות מעבר כרטיסיות מודרניות';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'מכוונן את מהירות האנימציה בעת הרחבת כרטיסיות מודרניות מסומנות';

  @override
  String get animationSpeedExtraSlow => 'איטי במיוחד';

  @override
  String get animationSpeedSlow => 'איטי';

  @override
  String get animationSpeedMedium => 'בינוני';

  @override
  String get animationSpeedFast => 'מהיר';

  @override
  String get animationSpeedOff => 'כבוי';

  @override
  String get pageTransitionFadeNone => 'ללא עמעום';

  @override
  String get pageTransitionFadeShort => 'עמעום קצר';

  @override
  String get pageTransitionFadeMedium => 'עמעום בינוני';

  @override
  String get pageTransitionFadeLong => 'עמעום ארוך';

  @override
  String get siriRemoteSwipeSensitivity => 'רגישות החלקה במשטח המגע';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'כמה רחוק זז המיקוד בכל החלקה על משטח המגע של Siri Remote';

  @override
  String get appleTvHomeScreen => 'מסך הבית של Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'מה מוצג במסך הבית של Apple TV מעל סמל Moonfin כשהוא נבחר. הגדרה זו נשמרת במכשיר זה בלבד.';

  @override
  String get topShelfLatestMedia => 'מדיה אחרונה';

  @override
  String get topShelfAppBanner => 'באנר Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland => 'הרחק וידאו מ-Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'במצב לרוחב מערך המצלמה מכסה קצה אחד של המסך. אפשרות זו מרחיקה את התמונה ממנו, ומשפיעה רק על וידאו רחב מספיק כדי להגיע לשם.';

  @override
  String get bottomNavbarStyle => 'סגנון סרגל תחתון';

  @override
  String get bottomNavbarStyleDock => 'עגינה';

  @override
  String get bottomNavbarStyleSplit => 'מפוצל';

  @override
  String get bottomNavbarStyleStrip => 'רצועה';

  @override
  String get bottomNavbarTabs => 'כרטיסיות סרגל תחתון';

  @override
  String get bottomNavbarTabsDescription =>
      'הצמד עד 3 כרטיסיות בין בית ל-שלי. כל השאר נמצא במרכז הסרגל התחתון.';

  @override
  String get bottomNavbarTabsAutomatic => 'אוטומטי';

  @override
  String get bottomNavbarTabsPinned => 'מוצמדות';

  @override
  String get bottomNavbarTabsAvailable => 'זמין';

  @override
  String get bottomNavbarTabsReset => 'אפס לאוטומטי';

  @override
  String get bottomNavbarTabsLimit =>
      'ניתן להצמיד עד 3 כרטיסיות. הסר אחת כדי להצמיד אחרת.';

  @override
  String get bottomNavbarTabTurnedOff => 'כבוי תחת כפתורים';

  @override
  String get bottomNavbarSplitSearchNote =>
      'בסגנון מפוצל, לחיפוש תמיד יש כפתור משלו.';

  @override
  String get bottomNavbarButtonsNote =>
      'אלה קובעים מה מופיע במרכז הסרגל התחתון ואילו כרטיסיות ניתן להצמיד לסרגל התחתון. כרטיסיות שכבר נמצאות בסרגל לא מופיעות כאן.';

  @override
  String get navYou => 'אתה';

  @override
  String get cinemaSkipPrerolls => 'כפתור דילוג במצב קולנוע';

  @override
  String get cinemaSkipPrerollsDescription =>
      'הצג כפתור דילוג במהלך טריילרים, פרסומות וקטעי פתיחה במצב קולנוע.';

  @override
  String get detailsPage => 'עמוד פרטים';

  @override
  String get storageAndDownloads => 'אחסון והורדות';

  @override
  String get integrations => 'אינטגרציות';

  @override
  String get settingsSync => 'סנכרון הגדרות';

  @override
  String get settingsSyncSubtitle =>
      'סנכרון תוסף Moonbase ופרופילי התאמה אישית';

  @override
  String get navigationBar => 'סרגל ניווט';

  @override
  String get homeRows => 'שורות';

  @override
  String get arrangeRows => 'סדר שורות';

  @override
  String get arrangeRowsSubtitle =>
      'הפעל או כבה שורות והזז אותן באמצעות שמאלה וימינה';

  @override
  String get homeRowsSubtitle => 'הפעל או כבה שורות ושנה את הסדר שלהן';

  @override
  String get rowOptions => 'אפשרויות שורה';

  @override
  String get rowOptionsSubtitle => 'מיון ותוכן עבור כל שורה';

  @override
  String get imageTypePerRow => 'סוג תמונה לכל שורה';

  @override
  String get externalSources => 'מקורות חיצוניים';

  @override
  String get qualityAndDecoding => 'איכות ופענוח';

  @override
  String get qualityAndDecodingSubtitle =>
      'קצב סיביות, רזולוציה, פענוח, HDR ו-Dolby Vision';

  @override
  String get skippingAndAutoplay => 'דילוגים והפעלה אוטומטית';

  @override
  String get advancedPlayback => 'ניגון מתקדם';

  @override
  String get advancedPlaybackSubtitle => 'ניתוב נגנים, נגנים חיצוניים ו-mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'פתיחה בנגן חיצוני';

  @override
  String get advancedPlaybackTranscodeHigh => 'המרת שידור: איכות גבוהה (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'המרת שידור: איכות בינונית (720p)';

  @override
  String get advancedPlaybackTranscodeLow => 'המרת שידור: איכות נמוכה (480p)';

  @override
  String get settingsAccountSubtitle =>
      'התחברות, קוד PIN, מצב ילדים, בקרת הורים וסנכרון הגדרות';

  @override
  String get settingsGeneralSubtitle => 'שפה, שעון, קלט וביצועים';

  @override
  String get settingsAppearanceSubtitle =>
      'ניווט, מסך בית, ספריות, עמוד פרטים וערכות נושא';

  @override
  String get settingsHomeScreenSubtitle =>
      'שורות, סרגל מדיה, מראה ומקורות חיצוניים';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'נראות ספריות, סדר ועמודי ספרייה';

  @override
  String get settingsDetailsPageSubtitle =>
      'פריסה, כפתורים, מקטעים, דירוגים ומוזיקת נושא';

  @override
  String get settingsPlaybackSubtitle =>
      'נגן, איכות, שמע, כתוביות, דילוג וצפייה משותפת';

  @override
  String get settingsStorageSubtitle => 'הורדות, מיקום אחסון ומטמון תמונות';

  @override
  String get settingsServicesSubtitle => 'Seerr ותגי הישגים';

  @override
  String get settingsSignInSection => 'התחברות';

  @override
  String get settingsFamilySection => 'משפחה';

  @override
  String get settingsServersSection => 'שרתים';

  @override
  String get settingsLanguageSection => 'שפה';

  @override
  String get settingsInputSection => 'קלט';

  @override
  String get settingsMotionSection => 'תנועה';

  @override
  String get settingsContentsSection => 'תוכן';

  @override
  String get settingsLooksSection => 'מראה';

  @override
  String get settingsAudioAndSubtitlesSection => 'שמע וכתוביות';

  @override
  String get settingsSkippingAndQueueSection => 'דילוגים ותור ניגון';

  @override
  String get settingsWatchTogetherSection => 'צפיות משותפות';

  @override
  String get settingsAdvancedSection => 'מתקדם';

  @override
  String get settingsDecodingAndRenderingSection => 'פענוח ועיבוד תמונה';

  @override
  String get settingsAudioStreamSection => 'רצועת שמע';

  @override
  String get settingsAudioOutputSection => 'פלט שמע';

  @override
  String get settingsPassthroughSettingsSection =>
      'הגדרות העברה ישירה (Passthrough)';

  @override
  String get settingsSeerrHomePageRowsSection => 'שורות Seerr בדף הבית';

  @override
  String get settingsSavedCustomHomeRowsSection => 'שורות מותאמות אישית שמורות';

  @override
  String get settingsRewatchSection => 'צפייה חוזרת';

  @override
  String get favoritesSwitchViewSection => 'החלף תצוגה';

  @override
  String get playerSettingsSubtitle =>
      'פקדים, הרצה, כפתורי נגן ותצוגת הרצה (Trickplay)';

  @override
  String get siloPasswordChangeTitle => 'בחר סיסמה חדשה';

  @override
  String get siloPasswordChangeMessage =>
      'לחשבון זה יש סיסמה זמנית. בחר סיסמה חדשה כדי לסיים את ההתחברות.';

  @override
  String get siloPasswordChangeNew => 'סיסמה חדשה';

  @override
  String get siloPasswordChangeConfirm => 'אמת סיסמה חדשה';

  @override
  String get siloPasswordChangeSubmit => 'שנה סיסמה';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'השתמש בלפחות $count תווים',
      one: 'השתמש בתו אחד לפחות',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'הסיסמה ארוכה מדי';

  @override
  String get siloPasswordChangeMismatch => 'הסיסמאות אינן תואמות';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'בחר סיסמה שונה מהסיסמה הזמנית';

  @override
  String get siloPasswordChangeFailed => 'לא ניתן לשנות את הסיסמה. נסה שוב.';

  @override
  String get siloPasswordChangeUnavailable =>
      'לחשבון זה יש סיסמה זמנית, והשרת הזה לא מאפשר לשנות אותה כאן. שנה אותה באפליקציית האינטרנט של Silo והתחבר שוב.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'הסיסמה שלך שונתה. התחבר עם הסיסמה החדשה.';

  @override
  String get siloServerRowSubtitle => 'מהשרת שלך';

  @override
  String get playlistSortReleaseDate => 'תאריך יציאה';

  @override
  String get playlistSortCriticRating => 'דירוג מבקרים';

  @override
  String get playlistSortRuntime => 'זמן צפייה';

  @override
  String get playlistSortLastPlayed => 'שיחק לאחרונה';

  @override
  String get playlistSortPlayCount => 'מספר השמעות';

  @override
  String get playlistSortRandom => 'אקראי';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מסננים פעילים',
      one: 'מסנן 1 פעיל',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks => 'אין רצועות התואמות למסננים הפעילים';

  @override
  String get librarySortPlaylistOrder => 'סדר הפלייליסט';

  @override
  String get librarySortDateAdded => 'תאריך הוספה';

  @override
  String get librarySortDateEpisodeAdded => 'תאריך הוספת הפרק';

  @override
  String get librarySortParentalRating => 'דירוג גיל';

  @override
  String get librarySortMyRating => 'הדירוג שלי';

  @override
  String get librarySortAlbumArtist => 'אמן האלבום';

  @override
  String get librarySortAlbum => 'אלבום';

  @override
  String get librarySortArtist => 'אמן';

  @override
  String get librarySortTrackNumber => 'מספר רצועה';

  @override
  String get librarySortGenre => 'ז\'אנר';

  @override
  String get librarySortFoldersFirst => 'תיקיות תחילה';

  @override
  String get librarySortLength => 'אורך';

  @override
  String get homeScreenBackdrop => 'תמונת רקע במסך הבית';

  @override
  String get homeScreenBackdropFullScreen => 'מסך מלא';

  @override
  String get homeScreenBackdropCorner => 'בפינה';

  @override
  String get homeScreenBackdropTop => 'למעלה';

  @override
  String get detailsScreenBackdrop => 'תמונת רקע במסך פרטים';

  @override
  String get shuffleBackdrops => 'ערבב תמונות רקע';

  @override
  String get shuffleBackdropsDescription =>
      'הצג תמונות רקע בסדר השרת או בסדר אקראי';

  @override
  String get backdropDuration => 'משך תצוגת רקע';

  @override
  String get detailsBackdropSize => 'גודל תמונת רקע';

  @override
  String get detailsBackdropFullScreen => 'מסך מלא';

  @override
  String get detailsBackdropFit => 'התאמה למסך';

  @override
  String get libraryBackdrops => 'תמונות רקע בספרייה';

  @override
  String get playbackInfoChannel => 'ערוץ';

  @override
  String get playbackInfoProgram => 'תוכנית';

  @override
  String get playbackInfoWhy => 'סיבה';

  @override
  String get playbackInfoServerCompatibilityCheck => 'בדיקת תאימות שרת';

  @override
  String get playbackInfoBitrateUnavailable => 'קצב סיביות לא זמין';

  @override
  String get playbackInfoQualityLimit => 'מגבלת איכות';

  @override
  String get playbackInfoFrameRate => 'קצב פריימים';

  @override
  String get playbackInfoDelivery => 'שיטת העברה';

  @override
  String get playbackInfoFile => 'קובץ';

  @override
  String get playbackInfoTechnical => 'טכני';

  @override
  String get playbackInfoDevice => 'מכשיר';

  @override
  String get playbackInfoAudioRoute => 'ניתוב שמע';

  @override
  String get playbackInfoSurround51 => 'סראונד 5.1';

  @override
  String get playbackInfoSurround71 => 'סראונד 7.1';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count ערוצים';
  }

  @override
  String get playbackInfoBurnedIn => 'צרובות בווידאו על ידי השרת';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (מקורי: $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (הומר מ-$source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, הומר מ-$source)';
  }

  @override
  String get playbackInfoNoteDirectPlay => 'מנגן את הקובץ המקורי כפי שהוא.';

  @override
  String get playbackInfoNoteDirectStream =>
      'השרת אורז מחדש את הקובץ ללא המרה.';

  @override
  String get playbackInfoNoteLiveRelay => 'השרת מעביר את הערוץ ללא המרה.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'כותרת זרם';

  @override
  String get playbackInfoRateSourceMeasured => 'נמדד';

  @override
  String get playbackInfoRateSourceServer => 'שרת';

  @override
  String get playbackInfoServerFrameRate => 'קצב פריימים של השרת';

  @override
  String get playbackInfoScan => 'סריקה';

  @override
  String get playbackInfoProgressive => 'פרוגרסיבי';

  @override
  String get playbackInfoInterlaced => 'שזור (Interlaced)';

  @override
  String get playbackInfoRepeatedFields => 'טלקינה (שדות חוזרים)';

  @override
  String get playbackInfoHdmiOutput => 'פלט HDMI';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'תיקוני קצב';

  @override
  String get playbackInfoAudioOutput => 'פלט';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'העברה ישירה ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'פוענח ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'השרת ממיר את הווידאו כדי שמכשיר זה יוכל לנגן אותו.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'השרת ממיר את השמע כדי שמכשיר זה יוכל לנגן אותו.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'השרת ממיר את הווידאו והשמע כדי שמכשיר זה יוכל לנגן אותם.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'השרת ממיר קובץ זה כדי שמכשיר זה יוכל לנגן אותו.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'השרת ממיר את הווידאו כדי להישאר מתחת למגבלת ההזרמה.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'השרת ממיר את השמע כדי להישאר מתחת למגבלת ההזרמה.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'השרת ממיר את הווידאו והשמע כדי להישאר מתחת למגבלת ההזרמה.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'השרת ממיר קובץ זה כדי להישאר מתחת למגבלת ההזרמה.';

  @override
  String get playbackInfoNoteOffline => 'מנגן עותק שהורד.';

  @override
  String get playbackInfoWhyForced => 'קידוד מחדש מאולץ בהגדרות';

  @override
  String get playbackInfoWhyBitrate => 'קצב הסיביות גבוה ממגבלת ההזרמה';

  @override
  String get playbackInfoWhyContainer => 'מכשיר זה אינו יכול לנגן סוג קובץ זה';

  @override
  String get playbackInfoWhyVideo => 'מכשיר זה אינו יכול לנגן פורמט וידאו זה';

  @override
  String get playbackInfoWhyHdr => 'מכשיר זה אינו יכול להציג פורמט HDR זה';

  @override
  String get playbackInfoWhyAudio => 'מכשיר זה אינו יכול לנגן פורמט שמע זה';

  @override
  String get playbackInfoWhySubtitles => 'הכתוביות צרובות בווידאו';

  @override
  String get playbackInfoWhyOther => 'לא ניתן היה לנגן את הקובץ ישירות';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate גבוה ממגבלת ההזרמה ($limit)';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'מכשיר זה אינו יכול לפתוח קובצי $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'מכשיר זה אינו יכול לנגן וידאו מסוג $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'השרת לא הצליח לאמת את פרופיל ה-$codec של זרם זה.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'מכשיר זה אינו יכול לנגן וידאו $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'מכשיר זה אינו יכול לנגן וידאו $codec ברמה $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'מכשיר זה אינו יכול לנגן וידאו של $bits סיביות';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'מכשיר זה אינו יכול לנגן וידאו ברזולוציית $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'מכשיר זה אינו יכול לנגן וידאו ב-$fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'מכשיר זה אינו יכול לנגן וידאו שזור (Interlaced)';

  @override
  String get playbackInfoWhyAnamorphic =>
      'מכשיר זה אינו יכול לנגן וידאו אנאמורפי';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'מכשיר זה אינו יכול להציג $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'מכשיר זה אינו יכול לנגן שמע מסוג $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'מכשיר זה אינו יכול לנגן $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'מכשיר זה אינו יכול לנגן שמע $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'מכשיר זה אינו יכול לנגן שמע בתדר $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'מכשיר זה אינו יכול לנגן שמע של $bits סיביות';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'רצועת השמע נמצאת בקובץ נפרד';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'מכשיר זה יכול לנגן רק את רצועת השמע הראשונה';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'כתוביות $format צרובות בווידאו';
  }

  @override
  String get playbackInfoDroppedFrames => 'פריימים שאבדו';

  @override
  String get playFromServer => 'נגן מהשרת';

  @override
  String get settingsApplePlayerUi => 'נגן וידאו';

  @override
  String get settingsApplePlayerUiStandard => 'רגיל';

  @override
  String get settingsApplePlayerUiNative => 'סגנון Apple מובנה';

  @override
  String get playerTransportPosition => 'כפתורי ניגון';

  @override
  String get playerTransportPositionDescription =>
      'הצג כפתורי ניגון, דילוג והרצה במרכז הווידאו או מעוגנים בסרגל התחתון';

  @override
  String get playerTransportOnScreen => 'על המסך';

  @override
  String get playerTransportDocked => 'מעוגן בצד';

  @override
  String get incompleteRecording => 'חלקי';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded מתוך $expected דק\'';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'שידור מלא מתוזמן ל-$dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'עותק מלא הוקלט ב-$dateTime';
  }

  @override
  String get noCompleteShowingFound => 'לא נמצא שידור מלא';

  @override
  String get keepAsComplete => 'שמור כהקלטה מלאה';

  @override
  String get keptAsComplete => 'סומן כהושלם';

  @override
  String get unableToKeepAsComplete => 'לא ניתן לסמן כהושלם';

  @override
  String recordPromptTitle(String name) {
    return 'הקלט את $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'שידור זה התחיל לפני $minutes דקות, כך שההקלטה תחמיץ את ההתחלה.',
      one: 'שידור זה התחיל לפני דקה אחת, כך שההקלטה תחמיץ את ההתחלה.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'להקליט גם את השידור העתידי כדי לקבל הקלטה מלאה?';

  @override
  String get recordPromptSearchLater =>
      'להקליט אוטומטית שידור עתידי ברגע שיימצא, כדי לקבל הקלטה מלאה?';

  @override
  String get recordPromptNow => 'עכשיו';

  @override
  String get recordPromptLater => 'שידור עתידי';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes דק\' כבר שודרו',
      one: 'דקה 1 כבר שודרה',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'הותאם לפי כותרת ותיאור בלבד. בדוק שמדובר באותה תוכנית.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'התיאורים שונים, כך שזו עשויה להיות תוכנית אחרת.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'אותו פרק (S${season}E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'כבר מוגדר להקלטה';

  @override
  String get recordPromptTomorrow => 'מחר';

  @override
  String get recordNowOnly => 'הקלט עכשיו בלבד';

  @override
  String recordNowAnd(String when) {
    return 'הקלט עכשיו וב-$when';
  }

  @override
  String get recordNowAndLater => 'הקלט עכשיו ובשידור עתידי';

  @override
  String recordOnlyLater(String when) {
    return 'הקלט ב-$when בלבד';
  }

  @override
  String get recordLaterShowingOnly => 'הקלט שידור עתידי בלבד';

  @override
  String get laterShowingOnlyRequested => 'השידור העתידי יוקלט.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'לא ניתן היה לבקש את השידור העתידי, ולכן דבר לא יוקלט.';

  @override
  String get laterShowingRequested => 'ההקלטה התחילה. גם שידור עתידי יוקלט.';

  @override
  String get unableToRequestLaterShowing =>
      'ההקלטה התחילה, אך לא ניתן היה לתזמן שידור עתידי.';

  @override
  String get siloCodeSignIn => 'התחבר עם קוד';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'סרוק את קוד ה-QR בטלפון שלך, או עבור אל $address בכל מכשיר מחובר והזן את הקוד הזה:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'הזן קוד זה ב-Silo במכשיר שבו אתה מחובר:';

  @override
  String get siloCodeSignInOpened =>
      'הקוד נמצא. אשר את ההתחברות במכשיר האחר שלך.';

  @override
  String get siloCodeSignInDenied => 'התחברות זו נדחתה.';

  @override
  String get siloCodeSignInNewCode => 'קבל קוד חדש';

  @override
  String get siloCodeSignInOff => 'התחברות עם קוד כבויה בשרת זה.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'לחשבון זה יש סיסמה זמנית. התחבר עם הסיסמה פעם אחת כדי להחליף אותה.';

  @override
  String get siloApproveSignIn => 'אשר התחברות';

  @override
  String get siloApproveSignInHint => 'הקוד שמוצג במכשיר האחר';

  @override
  String get siloApproveSignInApprove => 'אשר';

  @override
  String get siloApproveSignInDone => 'אושר. המכשיר האחר מתחבר כעת.';

  @override
  String get siloApproveSignInNoRequest =>
      'אין התחברות ממתינה עם קוד זה. בדוק אותו, או קבל קוד חדש במכשיר האחר.';

  @override
  String get siloNativeOfferTitle => 'להתחבר ישירות ל-Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'כתובת זו היא השירות תואם-Jellyfin של $serverName. Moonfin יכול להתחבר ישירות ל-Silo בכתובת $address, עם התכונות הייחודיות של Silo.';
  }

  @override
  String get siloNativeOfferUse => 'השתמש ב-Silo';

  @override
  String get siloNativeOfferKeep => 'הישאר עם Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'שרת Silo זה דורש גרסה חדשה יותר של Moonfin. עדכן את Moonfin כדי להשתמש בו.';

  @override
  String get siloServerUpdateRequired =>
      'שרת Silo זה ישן מדי עבור גרסה זו של Moonfin. עדכן את Silo כדי להשתמש בו.';

  @override
  String get siloTooManyAttempts => 'יותר מדי ניסיונות. נסה שוב מאוחר יותר.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'יותר מדי ניסיונות. נסה שוב בעוד $wait.';
  }

  @override
  String get siloServerBusy => 'השרת עמוס או עדיין עולה. נסה שוב מאוחר יותר.';

  @override
  String siloServerBusyWait(String wait) {
    return 'השרת עמוס או עדיין עולה. נסה שוב בעוד $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שניות',
      one: 'שנייה אחת',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דקות',
      one: 'דקה אחת',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable => 'הניגון אינו זמין בשרת Silo זה.';

  @override
  String get siloPlaybackUpdateRequired =>
      'שרת Silo זה דורש גרסה חדשה יותר של Moonfin כדי לנגן.';

  @override
  String get siloPlaybackEndedOnServer => 'הניגון הסתיים בשרת Silo.';

  @override
  String get siloPlaybackStoppedOnServer => 'הניגון נעצר בשרת Silo.';

  @override
  String siloPinTitle(String name) {
    return 'קוד PIN עבור $name';
  }

  @override
  String get siloPinHint => 'קוד PIN';

  @override
  String get siloPinUnlock => 'בטל נעילה';

  @override
  String get siloPinRemember => 'זכור קוד PIN במכשיר זה';

  @override
  String get siloPinWrong => 'קוד ה-PIN שגוי.';

  @override
  String get siloPinLocked => 'יותר מדי קודי PIN שגויים. נסה שוב מאוחר יותר.';

  @override
  String siloPinLockedWait(String wait) {
    return 'יותר מדי קודי PIN שגויים. נסה שוב בעוד $wait.';
  }

  @override
  String get siloPinFailed => 'לא ניתן היה לבדוק את קוד ה-PIN. נסה שוב.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count טריילרים',
      one: 'טריילר 1',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'טריילר $number';
  }

  @override
  String get subtitled => 'עם כתוביות';

  @override
  String get rommAccount => 'חשבון RomM';

  @override
  String get rommAccountIntro =>
      'קשר את חשבון ה-RomM שלך כדי לשחק מספריית ה-RomM שלך ולשמור את השמירות שלך ב-RomM.';

  @override
  String get rommLinkAccount => 'קשר חשבון RomM';

  @override
  String get rommLinkInstructions =>
      'התחבר ל-RomM והזן קוד זה כדי לקשר את החשבון שלך.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'סרוק את קוד ה-QR בטלפון שלך, או עבור אל $url';
  }

  @override
  String get rommOpen => 'פתח את RomM';

  @override
  String get rommWaitingForApproval => 'ממתין לאישור הקוד ב-RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'מקושר בתור $username';
  }

  @override
  String get rommLinked => 'חשבון ה-RomM שלך מקושר.';

  @override
  String get rommUnlinkNote =>
      'ניתוק הקישור מפסיק את השימוש של Moonfin במפתח ה-RomM שלך. המפתח נשאר ב-RomM עד שתסיר אותו מאסימוני ה-API שלך שם.';

  @override
  String get rommUnlink => 'בטל קישור';

  @override
  String get rommLinkExpired =>
      'תוקף הקוד פג לפני שאושר. קשר שוב כדי לקבל קוד חדש.';

  @override
  String get rommLinkDenied => 'הקישור נדחה ב-RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin לא הצליח להגיע ל-RomM. נסה שוב בעוד רגע.';

  @override
  String get rommNotAvailable => 'לשרת זה אין ספריית RomM.';

  @override
  String get rommAccountLoadFailed => 'לא ניתן לטעון את חשבון ה-RomM שלך.';

  @override
  String get reviews => 'ביקורות';

  @override
  String get detailSectionReviews => 'ביקורות';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ביקורות',
      one: 'ביקורת 1',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'קרא ב-TMDB';

  @override
  String get addServerButtonSubtitle =>
      'לפי כתובת, או באמצעות חשבון Plex או Emby Connect';

  @override
  String get addServerChooseHow => 'בחר כיצד ברצונך להתחבר.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby או Silo ברשת המקומית או באינטרנט';

  @override
  String get addServerPlexChoice =>
      'השתמש בחשבון ה-Plex שלך כדי למצוא את השרתים שלו';

  @override
  String get addServerAddressHelp => 'אותה כתובת שפותחים בדפדפן, כולל הפורט.';

  @override
  String get addServerDetectNote =>
      'עובד עם Jellyfin, Emby ו-Silo. כתובת Plex תפתח את ההתחברות ל-Plex.';

  @override
  String addServerChecking(String address) {
    return 'בודק את $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'בדוק את הכתובת והפורט, ושהשרת פועל.';

  @override
  String get addServerFound => 'השרת נמצא';

  @override
  String get addServerFoundNote => 'המשך כדי לבחור מי מתחבר.';

  @override
  String get addServerUseDifferentAddress => 'השתמש בכתובת אחרת';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count אמנים',
      one: 'אמן 1',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שירים',
      one: 'שיר 1',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פלייליסטים',
      one: 'פלייליסט 1',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count השמעות',
      one: 'השמעה 1',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'כל האמנים';

  @override
  String get libraryZToA => 'ת\' עד א\'';

  @override
  String get musicSortYear => 'שנה';

  @override
  String get musicFilter => 'סינון';

  @override
  String get musicGenreFilterTitle => 'סנן לפי ז\'אנר';

  @override
  String get openAlbum => 'פתח אלבום';

  @override
  String get openPlaylist => 'פתח פלייליסט';

  @override
  String get allSongsAToZ => 'כל השירים א\' עד ת\'';

  @override
  String get musicMix => 'מיקס';

  @override
  String get musicMixEverything => 'הכול';

  @override
  String get musicMixEverythingSubtitle => '300 שירים באקראי';

  @override
  String get mostPlayed => 'הכי מושמעים';

  @override
  String get musicMixMostPlayedSubtitle => '100 המובילים שלך';

  @override
  String get musicMixFreshArrivals => 'חדשים בספרייה';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 השירים החדשים ביותר';

  @override
  String get musicMixRediscover => 'גלה מחדש';

  @override
  String get musicMixRediscoverSubtitle => 'מועדפים שלא שמעת לאחרונה';

  @override
  String get musicSortMostAlbums => 'הכי הרבה אלבומים';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'ספר $index מתוך $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מועדפים',
      one: 'מועדף 1',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'ת\' עד א\'';

  @override
  String get bookSortMostTitles => 'הכי הרבה כותרים';

  @override
  String get bookSurpriseMe => 'הפתע אותי';

  @override
  String get bookShuffleAudiobooks => 'ערבב ספרי שמע';

  @override
  String get bookStartReading => 'התחל לקרוא';

  @override
  String get bookOtherBooks => 'ספרים נוספים';

  @override
  String get bookDiscoverSearchBooks => 'חפש ב-Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'חפש ב-LibriVox';

  @override
  String get bookDiscoverFeatured => 'מומלצים';

  @override
  String get bookReaderControlsAutoHide => 'הפקדים מוסתרים אוטומטית';

  @override
  String get bookReaderControlsStayVisible => 'הפקדים נשארים גלויים';

  @override
  String get settingsLivePreview => 'תצוגה מקדימה חיה';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'מוצג בתצוגה המקדימה של $screen';
  }

  @override
  String get settingsPreviewNotShown => 'לא מוצג בתצוגה המקדימה';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'אלבומים, אמנים ופלייליסטים של שמע כולם כבויים. כדי להציג אחד מהם, עבור אל שורות, פתח את $group תחת $disabled והפעל אותו.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'כדי לראות אלבומים, אמנים או פלייליסטים של שמע במסך הבית, הפעל תחילה את $setting. לאחר מכן עבור אל שורות, פתח את $group תחת $disabled והפעל אחד מהם.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'שורת האוספים כבויה. כדי להציג אותה, עבור אל \'שורות\', פתח את $group תחת $disabled והפעל אותה.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'כדי לראות את שורת האוספים במסך הבית, הפעל תחילה את $setting. לאחר מכן עבור אל \'שורות\', פתח את $group תחת $disabled והפעל אותה.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'מצב ילדים מסתיר שורות אלה ממסך הבית, ולכן הגדרות אלה אינן משנות זאת.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'הפעל שורה תחת \'שורות\', בקטע $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'הפעל את $setting, ואז הפעל שורה תחת \'שורות\'';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'מצב ילדים שומר את זה מחוץ למסך הבית';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'אין מוזיקה להצגה, ולכן מסך הבית מסתיר שורות אלה.';

  @override
  String get settingsPreviewRowsEmpty =>
      'אין מה להציג בשורות אלה, ולכן מסך הבית מדלג עליהן.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'אין אוספים להצגה, ולכן מסך הבית מסתיר שורה זו.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'שינוי זה משפיע רק על שורות של אוסף בודד שנוסף תחת \'שורות\'. שורת האוספים נשארת זהה.';

  @override
  String get settingsPreviewSaved => 'שמור';

  @override
  String get smartSearch => 'חיפוש חכם';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'חיפוש חכם ב-$seerr';
  }

  @override
  String get calendar => 'לוח שנה';

  @override
  String get showCalendarButton => 'הצג כפתור לוח שנה';

  @override
  String get showCalendarButtonSubtitle =>
      'הצג את לוח השנה של פרקים וסרטים קרובים בסרגל הניווט';

  @override
  String get calendarFullCalendar => 'לוח שנה מלא';

  @override
  String get calendarUpcoming => 'בקרוב';

  @override
  String get calendarRecentlyAired => 'שודרו לאחרונה';

  @override
  String get calendarRemindMe => 'הזכר לי';

  @override
  String get calendarReminderSet => 'תזכורת נקבעה';

  @override
  String get calendarReminderFailed => 'לא ניתן לשמור את התזכורת';

  @override
  String get calendarReadyToWatch => 'מוכן לצפייה';

  @override
  String get calendarComingUpThisWeek => 'מגיע השבוע';

  @override
  String get calendarNothingUpcoming => 'אין שידורים קרובים';

  @override
  String get calendarNothingRecent => 'שום דבר לא שודר לאחרונה';

  @override
  String get calendarEmptyDay => 'אין כלום ביום זה';

  @override
  String get calendarStartsIn => 'מתחיל בעוד';

  @override
  String get calendarUnitDays => 'ימים';

  @override
  String get calendarUnitHours => 'שע\'';

  @override
  String get calendarUnitMinutes => 'דק\'';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day בשעה $time';
  }

  @override
  String get calendarAllDay => 'כל היום';

  @override
  String get calendarBadgeSeriesPremiere => 'פרק בכורה של הסדרה';

  @override
  String get calendarBadgeSeasonPremiere => 'עונה חדשה';

  @override
  String get calendarBadgeSeasonFinale => 'פרק סיום';

  @override
  String get calendarBadgeMidseasonFinale => 'סיום אמצע עונה';

  @override
  String get calendarBadgeSeriesFinale => 'פרק סיום הסדרה';

  @override
  String get calendarBadgeNew => 'חדש';

  @override
  String get calendarStatusInLibrary => 'בספרייה';

  @override
  String get calendarNotMonitored => 'לא במעקב';

  @override
  String get calendarMovieDetails => 'פרטי הסרט';

  @override
  String get calendarProblemAdminsOnly => 'לוח השנה מוגבל למנהלים בשרת זה.';

  @override
  String get calendarProblemNeedsSeerr =>
      'מנהל צריך להתחבר ל-Seerr ב-Moonfin לפני שניתן יהיה לטעון את לוח השנה.';

  @override
  String get calendarProblemNotConfigured =>
      'עדיין לא מקושר שרת Sonarr או Radarr.';

  @override
  String get calendarProblemFailed => 'לא ניתן לטעון את לוח השנה.';

  @override
  String get calendarSettingsSubtitle => 'סגנון, מסננים ופעולות עבור לוח השנה';

  @override
  String get calendarSettingsView => 'תצוגה';

  @override
  String get calendarSettingsStyle => 'סגנון לוח שנה';

  @override
  String get calendarSettingsStyleDescription =>
      'מה כפתור לוח השנה פותח. התצוגה החודשית המלאה במרחק לחיצה אחת בשניהם.';

  @override
  String get calendarSettingsStyleAgenda => 'סדר יום';

  @override
  String get calendarSettingsStyleCountdown => 'ספירה לאחור';

  @override
  String get calendarSettingsWeekStart => 'השבוע מתחיל ב';

  @override
  String get calendarSettingsWhatShows => 'מה מוצג';

  @override
  String get calendarSettingsScope => 'סדרה';

  @override
  String get calendarSettingsScopeDescription =>
      '\'הסדרות שלי\' מציג רק סדרות שסימנת כמועדפות או שהתחלת לצפות בהן';

  @override
  String get calendarSettingsScopeEverything => 'הכול';

  @override
  String get calendarSettingsScopeMyShows => 'הסדרות שלי';

  @override
  String get calendarSettingsUnmonitored => 'כלול לא מנוטרים';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'הצג גם פרקים וסרטים ש-Sonarr ו-Radarr לא מוגדרים להוריד';

  @override
  String get calendarSettingsSpecials => 'מבצעים';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'פרקי עונה 0, כגון תוספות וספיישלים של חגים';

  @override
  String get calendarSettingsBadges => 'תגיות בכורה וסיום עונה';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'סמן בכורות, פרקי סיום ועונות חדשות';

  @override
  String get calendarSettingsColorBy => 'צבע לפי';

  @override
  String get calendarSettingsColorByDescription =>
      'סוג מבדיל בין פרקים לסרטים. סטטוס מציג מה בספרייה שלך, מה מגיע בקרוב ומה חסר.';

  @override
  String get calendarSettingsColorByType => 'סוג';

  @override
  String get calendarSettingsImageType => 'תמונת כרטיסייה';

  @override
  String get calendarSettingsImageTypeDescription =>
      'התמונה בשורות הספירה לאחור';

  @override
  String get calendarSettingsSpoilerSafe => 'ללא ספוילרים';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'הסתר שמות פרקים ותמונות מפרקים שעדיין לא הגעת אליהם';

  @override
  String get calendarSettingsActions => 'פעולות';

  @override
  String get calendarSettingsSelectAction => 'בחירת פריט';

  @override
  String get calendarSettingsSelectActionDescription =>
      'מה עושה לחיצה על אישור (OK) על פריט שכבר קיים בספרייה שלך';

  @override
  String get calendarSettingsSelectDetails => 'פתח פרטים';

  @override
  String get calendarSettingsSelectPlay => 'נגן אם קיים בספרייה';

  @override
  String get calendarSettingsRequestButton => 'כפתור בקשה';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'הצג את כפתור הבקשה של Seerr בסרטים ובעונות חסרים';

  @override
  String get calendarSettingsReminders => 'תזכורות';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'הצג \"הזכר לי\", השולח התראה כאשר כותר נוסף לספרייה שלך';

  @override
  String get calendarRowSeeAll => 'כרטיסיית \'הצג הכול\'';

  @override
  String get calendarRowSeeAllSubtitle =>
      'סיים את השורות הקרובות בכרטיסייה שפותחת את לוח השנה';

  @override
  String get showNextAirDate => 'תאריך שידור הפרק הבא בסיום';

  @override
  String get showNextAirDateSubtitle =>
      'כאשר הפרק הבא עדיין לא בספרייה שלך, כרטיסיית סיום הפרק מציגה מתי הוא ישודר';

  @override
  String get afterHoursTitle => 'לאחר שעות השידור (After Hours)';

  @override
  String get afterHoursUnlocked => 'After Hours נפתח';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'עוד $count לחיצות',
      one: 'עוד לחיצה 1',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'עוד $count הקשות',
      one: 'עוד הקשה 1',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'נגן';

  @override
  String get afterHoursLeaderboards => 'טבלאות שיאים';

  @override
  String get afterHoursTop3 => '3 המובילים';

  @override
  String afterHoursScoresFrom(String server) {
    return 'שיאים מ-$server';
  }

  @override
  String get afterHoursScoresOnDevice => 'שיאים במכשיר זה';

  @override
  String get afterHoursGameOver => 'המשחק נגמר';

  @override
  String afterHoursNewRank(int rank) {
    return 'מקום #$rank חדש בטבלה';
  }

  @override
  String get afterHoursPlayAgain => 'שחק שוב';

  @override
  String get afterHoursBackToArcade => 'חזרה לארקייד';

  @override
  String get afterHoursArcade => 'ארקייד';

  @override
  String get afterHoursLandscapeNote => 'עובר למצב לרוחב בזמן המשחק';

  @override
  String get afterHoursTouch => 'מגע';

  @override
  String get afterHoursNewTag => 'חדש';

  @override
  String get afterHoursNoScores => 'אין שיאים עדיין';

  @override
  String get afterHoursPerfect => 'מושלם';

  @override
  String get afterHoursBoxSet => 'מארז';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre => 'משחק ריצה אינסופי עם היפוך כבידה';

  @override
  String get afterHoursBufferRunPitch =>
      'הרץ ממסך הטעינה סוף סוף מקבל לאן לרוץ. קפיצה כפולה הופכת את הכבידה אל התקרה.';

  @override
  String get afterHoursBufferRunRemote =>
      'אישור קופץ, ולחיצה נוספת באוויר הופכת צד. למטה מחליק. על התקרה למעלה ולמטה מתחלפים.';

  @override
  String get afterHoursBufferRunTouch =>
      'הקש לקפיצה ושוב באוויר כדי להתהפך. החלק לכיוון הצד שלך כדי להחליק.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'משחק ריצה בשלושה נתיבים';

  @override
  String get afterHoursFastForwardPitch =>
      'ריצה מהירה בשלושה מעברים של לובי קולנוע. קפוץ מעל המכשולים הנמוכים, וזכור שעגלות הפופקורן לא זזות בשביל אף אחד.';

  @override
  String get afterHoursFastForwardRemote =>
      'למעלה ולמטה מחליפים נתיב. אישור קופץ.';

  @override
  String get afterHoursFastForwardTouch =>
      'החלק למעלה או למטה להחלפת נתיב. הקש כדי לקפוץ.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'משחק נחש על רשת';

  @override
  String get afterHoursCableCrawlPitch =>
      'כוון כבל HDMI מאחורי ארונית הטלוויזיה והתחבר לאות. כל פס קליטה מאריך אותו.';

  @override
  String get afterHoursCableCrawlRemote => 'החצים פונים. הכבל אף פעם לא עוצר.';

  @override
  String get afterHoursCableCrawlTouch => 'החלק כדי לפנות.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'משחק ערימה בכפתור אחד';

  @override
  String get afterHoursCaseStackPitch =>
      'בנה מגדל בגובה מדף מאריזות Blu-ray, כל אחת כותר מהספרייה שלך. כל מה שבולט מהקצה נחתך, אז נחת בדיוק במרכז.';

  @override
  String get afterHoursCaseStackRemote => 'אישור מפיל את הקופסה.';

  @override
  String get afterHoursCaseStackTouch => 'הקש בכל מקום כדי להפיל.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'שובר לבנים';

  @override
  String get afterHoursPixelPurgePitch =>
      'קידוד גרוע השאיר את התמונה מלאה בפיקסלים שבורים שמתקדמים מטה בכל שנייה. הקפץ את כפתור הניגון מסרגל ההרצה כדי לנקות אותם לפני שיגיעו אליו.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'שמאלה וימינה מזיזים את הסרגל. הכדור משוגר מעצמו.';

  @override
  String get afterHoursPixelPurgeTouch => 'גרור כדי להזיז את הסרגל.';

  @override
  String get afterHoursHowToPlay => 'איך משחקים';

  @override
  String get afterHoursStart => 'התחלה';

  @override
  String get afterHoursBackToGame => 'חזרה למשחק';

  @override
  String get afterHoursEnemies => 'אויבים';

  @override
  String get afterHoursObstacles => 'מכשולים';

  @override
  String get afterHoursPowerups => 'חיזוקים';

  @override
  String get afterHoursCastShieldLine => 'מגן שסופג פגיעה אחת.';

  @override
  String get afterHoursCastPointsLine => '25 נקודות ליחידה.';

  @override
  String get afterHoursCastLagBat => 'עטלף לאג';

  @override
  String get afterHoursCastLagBatLine => 'צולל בגובה הראש. החלק מתחתיו.';

  @override
  String get afterHoursCastGremlin => 'שדון סטטי';

  @override
  String get afterHoursCastGremlinLine =>
      'מקפץ לאורך הרצפה או התקרה לעברך. קפוץ מעליו.';

  @override
  String get afterHoursCastCable => 'סליל כבל';

  @override
  String get afterHoursCastCableLine => 'נמוך על הרצפה או התקרה. קפוץ מעליו.';

  @override
  String get afterHoursCastBanner => 'שלט טעינה';

  @override
  String get afterHoursCastBannerLine =>
      'החלק מתחת לשלט. העמוד שלו הוא קיר בצד השני.';

  @override
  String get afterHoursCastSkipIntro => 'דלג על הפתיח';

  @override
  String get afterHoursCastSkipIntroLine =>
      'שלוש שניות של זינוק שמנפץ כל מה שבדרך.';

  @override
  String get afterHoursCastPopcorn => 'פופקורן';

  @override
  String get afterHoursCastRollingReel => 'סליל משוחרר';

  @override
  String get afterHoursCastRollingReelLine =>
      'מתגלגל בנתיב שלך מהר יותר מהריצה שלך. קפוץ מעליו.';

  @override
  String get afterHoursCastUsher => 'סדרן';

  @override
  String get afterHoursCastUsherLine => 'צועד לעברך ומחליף נתיב פעם אחת.';

  @override
  String get afterHoursCastVelvetRope => 'חבל קטיפה';

  @override
  String get afterHoursCastVelvetRopeLine => 'נמוך. קפוץ מעליו או החלף נתיב.';

  @override
  String get afterHoursCastPopcornCart => 'עגלת פופקורן';

  @override
  String get afterHoursCastPopcornCartLine => 'גבוהה מדי לקפיצה. החלף נתיב.';

  @override
  String get afterHoursCastFrontRowPass => 'כרטיס שורה ראשונה';

  @override
  String get afterHoursCastMagnet => 'מגנט';

  @override
  String get afterHoursCastMagnetLine =>
      'מושך כרטיסים מכל הנתיבים למשך שמונה שניות.';

  @override
  String get afterHoursCastTicket => 'כרטיס';

  @override
  String get afterHoursCastBug => 'באג הפרעות';

  @override
  String get afterHoursCastBugLine => 'משוטט באקראי.';

  @override
  String get afterHoursCastTangle => 'סבך כבלים';

  @override
  String get afterHoursCastTangleLine => 'רודף באיטיות אחר התקע שלך.';

  @override
  String get afterHoursCastStatic => 'קבוע';

  @override
  String get afterHoursCastStaticLine => 'תא מת. מופיע אחד בכל אות שלישי.';

  @override
  String get afterHoursCastBrick => 'ספק כוח';

  @override
  String get afterHoursCastBrickLine => 'בלוק של 2 על 2 בכל אות חמישי.';

  @override
  String get afterHoursCastGhost => 'רוח רפאים';

  @override
  String get afterHoursCastGhostLine => 'חמש שניות של מעבר דרך הכול מלבד הקצה.';

  @override
  String get afterHoursCastSnip => 'גזירה';

  @override
  String get afterHoursCastSnipLine => 'חותך את הכבל לחצי לנקודות בונוס.';

  @override
  String get afterHoursCastSignal => 'אות';

  @override
  String get afterHoursCastSignalLine => 'נקודות, ועוד שני מקטעים.';

  @override
  String get afterHoursCastShelfCat => 'חתול מדף';

  @override
  String get afterHoursCastShelfCatLine =>
      'חובט בקופסה כשהיא מגיעה, כך שהיא מחליקה מהר יותר.';

  @override
  String get afterHoursCastBluCase => 'קופסת Blu-ray';

  @override
  String get afterHoursCastBluCaseLine => 'כותר מהספרייה שלך. החלק הבולט נחתך.';

  @override
  String get afterHoursCastSteelbook => 'סטילבוק (Steelbook)';

  @override
  String get afterHoursCastSteelbookLine =>
      'כל קופסה עשירית. מחליקה הרבה יותר מהר.';

  @override
  String get afterHoursCastPerfect => 'הנחתה מושלמת';

  @override
  String get afterHoursCastPerfectLine =>
      'הנחת אותה בול במרכז והערימה מתרחבת מעט.';

  @override
  String get afterHoursCastBoxSet => 'מארז';

  @override
  String get afterHoursCastBoxSetLine =>
      'שלוש הנחתות מושלמות ברצף מרחיבות אותו בהרבה.';

  @override
  String get afterHoursCastDeadPixel => 'פיקסל שרוף';

  @override
  String get afterHoursCastDeadPixelLine =>
      'נופל מבלוקים שנוקו. תפיסה שלו מכווצת את המחבט.';

  @override
  String get afterHoursCastMacroblock => 'מאקרובלוק';

  @override
  String get afterHoursCastMacroblockLine => 'פגיעה אחת מנקה אותו.';

  @override
  String get afterHoursCastKeyframe => 'פריים מפתח (Keyframe)';

  @override
  String get afterHoursCastKeyframeLine => 'סופג שלוש פגיעות ומפיל חיזוק.';

  @override
  String get afterHoursCastHdrLine => 'מחבט רחב פי שניים למשך שמונה שניות.';

  @override
  String get afterHoursCastBufferNet => 'מאגר';

  @override
  String get afterHoursCastBufferNetLine => 'רשת מתחת למחבט שמצילה מפספוס אחד.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'הקש לקפיצה ושוב באוויר להיפוך. החלק לכיוון שלך כדי להחליק.';

  @override
  String get afterHoursPixelPurgeCardRemote => 'שמאלה וימינה מזיזים את המחבט.';

  @override
  String get remoteMediaNotificationTitle => 'התראת ניגון מרחוק';

  @override
  String get remoteMediaNotificationSubtitle =>
      'הצג פקדי מדיה של המערכת בעת צפייה במכשיר אחר';

  @override
  String get remoteActivityWatching => 'צופה ב-Moonfin';

  @override
  String get remoteActivityListening => 'מאזין ב-Moonfin';

  @override
  String get clickpadSeeking => 'אפשר הרצה במשטח הלחיצה';

  @override
  String get clickpadSeekingDescription =>
      'מתי לחיצות שמאלה, ימינה והחלקות יכולות להריץ. אחרת הפעולה הראשונה רק מציגה את הפקדים.';

  @override
  String get clickpadSeekingControlsVisible => 'כשהפקדים מוצגים';

  @override
  String get clickpadSeekingPausedOnly => 'רק בזמן השהיה';

  @override
  String get topNavbarStyle => 'סגנון סרגל עליון';

  @override
  String get topNavbarStyleClassic => 'קלאסי';

  @override
  String get topNavbarStyleTabline => 'Tabline';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'הסרגל הסטנדרטי';

  @override
  String get topNavbarStyleTablineHint => 'לשוניות טקסט עם קו תחתון, ללא מסגרת';

  @override
  String get topNavbarStyleAtlasHint =>
      'לשוניות הפותחות חלונית עם קיצורי דרך ותמונות';

  @override
  String get sidebarStyle => 'סגנון סרגל צד';

  @override
  String get sidebarStyleClassic => 'קלאסי';

  @override
  String get sidebarStyleReel => 'גלגל (Reel)';

  @override
  String get sidebarStyleMosaic => 'פסיפס (Mosaic)';

  @override
  String get sidebarStyleClassicHint => 'סרגל הצד הסטנדרטי';

  @override
  String get sidebarStyleReelHint => 'גלגל שמסתובב בין היעדים';

  @override
  String get sidebarStyleMosaicHint => 'חלונית אריחים עם תמונות מהספרייה';

  @override
  String navContinueIn(String section) {
    return 'המשך ב-$section';
  }

  @override
  String navFeatured(String title) {
    return 'מומלץ: $title';
  }

  @override
  String get navOpenMenu => 'פתח תפריט';

  @override
  String get navReelSwipeHint => 'החלק כדי לסובב, הקש במרכז כדי לבחור';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'מכיוון שאתה אוהב $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'מכיוון שצפית';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'מכיוון שצפית ב-$title';
  }

  @override
  String get siloSectionForYou => 'בשבילך';

  @override
  String get siloSectionHiddenGems => 'פנינים נסתרות';

  @override
  String get siloSectionHighlyRatedInLibrary => 'מדורגים גבוה בספרייה שלך';

  @override
  String get siloSectionNextInYourSeries => 'הבא בסדרות שלך';

  @override
  String get siloSectionPickedFromYourHistory => 'נבחר מההיסטוריה שלך';

  @override
  String get siloSectionPopularOnServer => 'פופולרי בשרת זה';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'פרופילים דומים לך אהבו';

  @override
  String get siloSectionRandomPicks => 'בחירות אקראיות';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'ספרי שמע שנוספו לאחרונה';

  @override
  String get siloSectionRecentlyAddedEbooks => 'ספרים דיגיטליים שנוספו לאחרונה';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'נוספו לאחרונה ב-$library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'מאנגה שנוספה לאחרונה';

  @override
  String get siloSectionRecentlyAddedMovies => 'סרטים שנוספו לאחרונה';

  @override
  String get siloSectionRecentlyAddedTv => 'סדרות שנוספו לאחרונה';

  @override
  String get siloSectionRecentlyReleasedAudiobooks => 'ספרי שמע שיצאו לאחרונה';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'ספרים דיגיטליים שיצאו לאחרונה';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'פרקים שיצאו לאחרונה ב-$library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'יצאו לאחרונה ב-$library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'מאנגה שיצאה לאחרונה';

  @override
  String get siloSectionRecentlyReleasedMovies => 'סרטים שיצאו לאחרונה';

  @override
  String get siloSectionRecommendedForYou => 'מומלץ בשבילך';

  @override
  String get siloSectionReturningShows => 'סדרות חוזרות';

  @override
  String get siloSectionSeasonalChristmasClassics => 'קלאסיקות חג המולד';

  @override
  String get siloSectionSeasonalChristmasComedies => 'קומדיות חג המולד';

  @override
  String get siloSectionSeasonalChristmasFamily => 'חג המולד לכל המשפחה';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'מועדפי חג המולד';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'סרטי חג המולד של הולמרק';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'קומדיות רומנטיות לחג המולד';

  @override
  String get siloSectionSeasonalEasterFaith => 'סיפורי פסחא';

  @override
  String get siloSectionSeasonalEasterFamily => 'סרטי פסחא';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'מועדפים לכל המשפחה';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'ערב סרט משפחתי';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'ליל כל הקדושים מצויר';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'ליל כל הקדושים לכל המשפחה';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'מועדפי ליל כל הקדושים';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'אימה לליל כל הקדושים';

  @override
  String get siloSectionSeasonalHalloweenTv => 'סדרות לליל כל הקדושים';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'סרטי ראש השנה האזרחית';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'סרטים מצוירים של שבת בבוקר';

  @override
  String get siloSectionSeasonalSaturdayMorningModern => 'מועדפי שבת בבוקר';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'שבת בבוקר של שנות ה-90';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'קולנוע אירי';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'טלוויזיה אירית';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'שוברי קופות של הקיץ';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'סרטי קיץ קלאסיים';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'נוסטלגיית קיץ';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'סרטי חג ההודיה';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'סרטים שעושים טוב על הלב';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'מועדפי יום האהבה';

  @override
  String get siloSectionSeasonalValentinesLoveStories => 'סיפורי אהבה קלאסיים';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'דרמות רומנטיות';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'קומדיות רומנטיות ליום האהבה';

  @override
  String get siloSectionSeasonalPicks => 'בחירות עונתיות';

  @override
  String siloSectionTopGenre(String genre) {
    return 'המובילים ב-$genre';
  }

  @override
  String get siloSectionTopPicksToday => 'הבחירות המובילות היום';

  @override
  String get siloSectionTopRated => 'המדורגים ביותר';

  @override
  String get siloSectionTopRatedMovies => 'הסרטים המדורגים ביותר';

  @override
  String get siloSectionTopRatedTv => 'הסדרות המדורגות ביותר';

  @override
  String get siloSectionTrendingOnServer => 'חם בשרת';

  @override
  String get siloSectionTrendingThisWeek => 'חם השבוע';

  @override
  String get recordingsScopeMine => 'שלי';

  @override
  String get recordingsScopeEveryone => 'כולם';

  @override
  String get myRecordings => 'ההקלטות שלי';

  @override
  String get myRecordingsEmpty => 'הקלטות שתתזמן יופיעו כאן.';

  @override
  String get addToMyRecordings => 'הוסף להקלטות שלי';

  @override
  String get addedToMyRecordings => 'נוסף להקלטות שלי';

  @override
  String get addSeriesToMyRecordings => 'הוסף סדרה להקלטות שלי';

  @override
  String ownerRecordingOne(String name) {
    return '$name מקליט את זה';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first ו-$second מקליטים את זה';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משתמשים אחרים מקליטים זאת',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name ממתין גם כן לזה';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first ו-$second ממתינים גם כן לזה';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משתמשים אחרים ממתינים גם כן לזה',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'גם ל-$name יש זאת ב\"ההקלטות שלי\". ביטול יעצור את ההקלטה לכולם.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'גם ל-$first ו-$second יש זאת ב\"ההקלטות שלי\". ביטול יעצור את ההקלטה לכולם.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'גם ל-$count משתמשים אחרים יש זאת ב\"ההקלטות שלי\". ביטול יעצור את ההקלטה לכולם.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return 'גם ל-$name יש את זה בהקלטות שלי. מחיקה תסיר את זה עבור כולם.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return 'גם ל-$first ול-$second יש את זה בהקלטות שלי. מחיקה תסיר את זה עבור כולם.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'גם ל-$count משתמשים אחרים יש זאת ב\"ההקלטות שלי\". מחיקה תסיר זאת לכולם.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'השאר';

  @override
  String get sharedCancelForEveryone => 'בטל עבור כולם';

  @override
  String get sharedDeleteForEveryone => 'מחק עבור כולם';

  @override
  String get sharedSeriesChange =>
      'משתמשים אחרים מקליטים גם הם סדרה זו. השינויים יחולו על כולם.';

  @override
  String get sharedKeepAsIs => 'השאר כפי שהוא';

  @override
  String get sharedChangeForEveryone => 'שנה עבור כולם';

  @override
  String get showOriginalTitle => 'הצג כותרת מקורית';

  @override
  String get showOriginalTitleDetailsDescription =>
      'הצג את השם המקורי בדפי פרטים כאשר הוא שונה מהשם המתורגם';

  @override
  String get showOriginalTitleLibraryDescription =>
      'הצג את השם המקורי בפריטי הספרייה כאשר הוא שונה מהשם המתורגם';

  @override
  String get originalTitleModeOff => 'כבוי';

  @override
  String get originalTitleModeReplace => 'הצג כותרת מקורית';

  @override
  String get originalTitleModeSubtitle => 'הצג ככותרת משנה';

  @override
  String get originalTitleModeParentheses => 'הצג בסוגריים';

  @override
  String get readerLayoutSingle => 'עמוד יחיד';

  @override
  String get readerLayoutTwoPage => 'שני עמודים';

  @override
  String get readerLayoutVertical => 'אנכי';

  @override
  String get readerRightToLeft => 'מימין לשמאל (מאנגה)';

  @override
  String get readerLeftToRight => 'משמאל לימין';

  @override
  String get readerThumbnails => 'תמונות ממוזערות';

  @override
  String get readerHighlight => 'הדגש';

  @override
  String get readerHighlightSaved => 'ההדגשה נשמרה';

  @override
  String get readerTextSelected => 'טקסט נבחר';

  @override
  String get readerSearchInDocument => 'חפש במסמך';

  @override
  String get readerContents => 'תוכן';

  @override
  String get readerHighlights => 'הדגשות';

  @override
  String get readerNoHighlights => 'אין הדגשות עדיין';

  @override
  String get readerSettings => 'הגדרות קריאה';

  @override
  String get readerThemeOriginal => 'מקורי';

  @override
  String get readerThemePaper => 'נייר';

  @override
  String get readerThemeQuiet => 'שקט';

  @override
  String get readerThemeCalm => 'רגוע';

  @override
  String get readerThemeNight => 'לילה';

  @override
  String get readerFontSystem => 'מערכת';

  @override
  String get readerFontSerif => 'סריף (Serif)';

  @override
  String get readerFontSans => 'סנס (Sans)';

  @override
  String get readerFontMono => 'מונו';

  @override
  String get readerJustify => 'יישור דו-צדדי';

  @override
  String get readerBold => 'מודגש';

  @override
  String get readerScroll => 'גלילה';

  @override
  String get readerInvertColors => 'הפוך צבעים';

  @override
  String get readerMarkRead => 'סמן כנקרא';

  @override
  String get readerReload => 'טען מחדש';

  @override
  String get readerFontBook => 'ספר';

  @override
  String get readerLinkFailed => 'לא ניתן לפתוח קישור זה';

  @override
  String get readerFitPage => 'התאם לעמוד';

  @override
  String get readerFitWidth => 'התאם לרוחב';

  @override
  String get readerFitHeight => 'התאם לגובה';

  @override
  String get readerZoom => 'זום';

  @override
  String get readerReadNextIssue => 'קרא את הגיליון הבא';

  @override
  String get readerPdfWrongPassword => 'סיסמה זו לא פותחת את קובץ ה-PDF הזה';

  @override
  String get shufflePickBadge => 'עזור לי לבחור';

  @override
  String shufflePickProgress(int current, int total) {
    return 'שאלה $current מתוך $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current מתוך $total';
  }

  @override
  String get shufflePickYourAnswers => 'התשובות שלך';

  @override
  String get shufflePickChange => 'שנה';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'שאלה $number';
  }

  @override
  String get shufflePickTypeTitle => 'סרט או סדרה?';

  @override
  String get shufflePickTypeSub => 'בחר אחד, או השאר פתוח לשניהם.';

  @override
  String get shufflePickMovie => 'סרט';

  @override
  String get shufflePickShow => 'סדרה';

  @override
  String get shufflePickEither => 'לא משנה';

  @override
  String get shufflePickAnythingGoes => 'הכול הולך';

  @override
  String get shufflePickMovieOrShow => 'סרט או סדרה';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString סרטים',
      one: 'סרט 1',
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
      other: '$countString סדרות',
      one: 'סדרה 1',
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
      other: '$countString כותרים',
      one: 'כותר 1',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'איזו ספרייה?';

  @override
  String get shufflePickLibrarySubMovies => 'מוצגות רק ספריות עם סרטים.';

  @override
  String get shufflePickLibrarySubShows => 'מוצגות רק ספריות עם סדרות.';

  @override
  String get shufflePickLibrarySubBoth => 'מוצגות רק ספריות עם סרטים או סדרות.';

  @override
  String get shufflePickAllLibraries => 'כל הספריות';

  @override
  String get shufflePickGenreTitle => 'יש לך ז\'אנר בראש?';

  @override
  String get shufflePickGenreSub => 'בחר אחד, או השאר פתוח.';

  @override
  String get shufflePickAnyGenre => 'כל ז\'אנר';

  @override
  String get shufflePickTimeTitle => 'כמה זמן יש לך?';

  @override
  String get shufflePickTimeSub => 'נבחר רק סרטים שמתאימים לזמן שלך.';

  @override
  String get shufflePickTimeShort => 'פחות מ-90 דקות';

  @override
  String get shufflePickTimeShortHint => 'משהו קצר';

  @override
  String get shufflePickTimeNormal => 'בערך שעתיים';

  @override
  String get shufflePickTimeNormalHint => 'ערב סרט רגיל';

  @override
  String get shufflePickTimeLong => 'ארוך במיוחד';

  @override
  String get shufflePickTimeLongHint => 'גם סרטים ארוכים';

  @override
  String get shufflePickDoesntMatter => 'לא משנה';

  @override
  String get shufflePickAnyLength => 'כל אורך';

  @override
  String get shufflePickSeenTitle => 'ראית כבר?';

  @override
  String get shufflePickSeenSub => 'לך על משהו חדש, או חזור לאהוב ותיק.';

  @override
  String get shufflePickSomethingNew => 'משהו חדש';

  @override
  String get shufflePickSomethingNewHint => 'עדיין לא צפיתי';

  @override
  String get shufflePickRewatch => 'צפייה חוזרת';

  @override
  String get shufflePickRewatchHint => 'אהוב ותיק';

  @override
  String get shufflePickSeenOrNot => 'נצפה או לא';

  @override
  String get shufflePickProgressTitle => 'משהו חדש או להמשיך לצפות?';

  @override
  String get shufflePickProgressSub => 'התחל סדרה חדשה או המשך מהמקום שעצרת.';

  @override
  String get shufflePickStartNew => 'להתחיל משהו חדש';

  @override
  String get shufflePickStartNewHint => 'סדרות שעדיין לא התחלת';

  @override
  String get shufflePickKeepWatching => 'להמשיך לצפות';

  @override
  String get shufflePickKeepWatchingHint => 'המשך מהמקום שעצרת';

  @override
  String get shufflePickNewOrStarted => 'חדש או בתהליך';

  @override
  String get shufflePickSurprise => 'הפתע אותי';

  @override
  String get shufflePickPicked => 'נבחר בשבילך';

  @override
  String get shufflePickClosest => 'ההתאמה הקרובה ביותר';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'שום דבר לא התאים לכל התשובות, ולכן בחירה זו מתעלמת מתשובות ה-$answers שלך.',
      one:
          'שום דבר לא התאים לכל התשובות, ולכן בחירה זו מתעלמת מתשובת ה-$answers שלך.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'צפייה קודמת';

  @override
  String get shufflePickRelaxProgress => 'חדש או בתהליך';

  @override
  String get shufflePickRelaxTime => 'אורך';

  @override
  String get shufflePickRelaxGenre => 'ז\'אנר';

  @override
  String get shufflePickRelaxLibrary => 'ספרייה';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first ו-$second';
  }

  @override
  String get shufflePickMoreInfo => 'מידע נוסף';

  @override
  String get shufflePickNotThisOne => 'לא את זה';

  @override
  String get shufflePickShuffleAgain => 'ערבב שוב';

  @override
  String get shufflePickStartOver => 'התחל מחדש';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'בחירה $current מתוך $totalString התאמות',
      one: 'בחירה $current מתוך התאמה 1',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'מתאים גם כן';

  @override
  String get shufflePickInProgress => 'בתהליך';

  @override
  String get shufflePickNothing => 'אין מה לבחור ממנו';

  @override
  String get shufflePickLoadFailed => 'לא ניתן לטעון מהשרת.';

  @override
  String get subtitleSyncTitle => 'סנכרן לשמע';

  @override
  String get subtitleSyncAction => 'סנכרון';

  @override
  String get subtitleSyncReset => 'אפס תזמון';

  @override
  String get subtitleSyncOriginalTiming => 'תזמון מקורי';

  @override
  String get subtitleSyncHint =>
      'השרת מאזין לשמע ומזיז את הכתוביות כך שיתאימו. בסרטון ארוך זה עשוי לקחת כמה דקות.';

  @override
  String get subtitleSyncQueued => 'ממתין לשרת';

  @override
  String get subtitleSyncAnalyzing => 'מאזין לשמע';

  @override
  String get subtitleSyncMatching => 'מתאים את הכתוביות';

  @override
  String get subtitleSyncAlreadySynced => 'הכתוביות כבר מסונכרנות לשמע.';

  @override
  String get subtitleSyncNoMatch =>
      'הכתוביות האלה לא תואמות לשמע. הן כנראה מיועדות לגרסה אחרת.';

  @override
  String get subtitleSyncNoAudio =>
      'השרת לא מצליח לקרוא את השמע של הווידאו הזה.';

  @override
  String get subtitleSyncUnavailable =>
      'השרת לא יכול לסנכרן כתוביות כרגע. נסה שוב מאוחר יותר.';

  @override
  String get subtitleSyncChanged => 'הכתוביות השתנו במהלך הסנכרון. נסה שוב.';

  @override
  String get subtitleSyncFailed => 'לא ניתן היה לסנכרן את הכתוביות.';

  @override
  String get subtitleSyncResetDone => 'התזמון המקורי שוחזר.';

  @override
  String get subtitleSyncError =>
      'לא ניתן להתחבר לשירות סנכרון הכתוביות של השרת.';

  @override
  String get subtitleSyncForbidden => 'חשבון זה אינו מורשה לסנכרן כתוביות.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'מסונכרן ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'השרת עדיין מסנכרן. התזמון החדש יופיע בפעם הבאה שהכתוביות ייטענו.';

  @override
  String get favoriteMoviesRow => 'סרטים מועדפים';

  @override
  String get favoriteSeriesRow => 'סדרות מועדפות';

  @override
  String get favoriteEpisodesRow => 'פרקים מועדפים';

  @override
  String get favoritePeopleRow => 'אנשים מועדפים';

  @override
  String get favoriteArtistsRow => 'אמנים מועדפים';

  @override
  String get favoriteMusicVideosRow => 'קליפים מועדפים';

  @override
  String get favoriteAlbumsRow => 'אלבומים מועדפים';

  @override
  String get favoriteSongsRow => 'שירים מועדפים';

  @override
  String get imdbListsTitle => 'רשימות IMDb';

  @override
  String get imdbListsSubtitle => 'מיין את שורות הדירוג של IMDb.';

  @override
  String get tmdbListsTitle => 'רשימות TMDB';

  @override
  String get tmdbListsSubtitle => 'מיין את שורות הדירוג של TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'יש להגדיר מפתח API של TMDB בהגדרות Moonbase כדי להשתמש בתכונה זו.';

  @override
  String get seerrRowsTitle => 'שורות Seerr';

  @override
  String get seerrRowsSubtitle => 'הגדר את שורות הגילוי של Seerr.';

  @override
  String get customRowsTitle => 'שורות מותאמות אישית';

  @override
  String get customRowsSubtitle =>
      'מתקדם: הגדרת שורות מותאמות אישית למסך הבית ממגוון מקורות.';

  @override
  String get mediaTypeBadgesTitle => 'תגיות סוג מדיה';

  @override
  String get mediaTypeBadgesSubtitle =>
      'הצג תוויות סרט / סדרה על כרטיסיות משורות חיצוניות במסך הבית';

  @override
  String get refreshCustomRowsTitle => 'רענון שורות מותאמות אישית';

  @override
  String get refreshCustomRowsSubtitle =>
      'אילוץ עדכון מלא למטמון של השורות המותאמות אישית.';

  @override
  String get refreshCustomRowsProgressTitle => 'מרענן שורות מותאמות אישית';

  @override
  String get refreshCustomRowsProgressBody =>
      'מרענן את השורות המותאמות אישית שלך ומעדכן את המטמון שלהן...';

  @override
  String get refreshCustomRowsDone => 'השורות המותאמות אישית שלך רועננו.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'רענון השורות המותאמות אישית נכשל: $detail';
  }

  @override
  String get rewatchRowTitle => 'צפייה חוזרת';

  @override
  String get displayRewatchRow => 'הצג שורת צפייה חוזרת';

  @override
  String get displayRewatchRowSubtitle =>
      'הצג את שורת הצפייה החוזרת במקטעי מסך הבית.';

  @override
  String get rewatchSortDescription => 'בחר שיטת מיון לפריטים שהושלמו';

  @override
  String get rewatchSortRecentlyWatched => 'נצפו לאחרונה';

  @override
  String get rewatchSortRandom => 'אקראי';

  @override
  String get rewatchIncludeMovies => 'כלול סרטים';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'הצג סרטים שנצפו בשורת הצפייה החוזרת';

  @override
  String get rewatchIncludeShows => 'כלול סדרות';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'הצג סדרות שנצפו בשורת הצפייה החוזרת';

  @override
  String get rewatchIncludeCollections => 'כלול אוספים';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'הצג אוספים שנצפו בשורת הצפייה החוזרת';

  @override
  String get homeRowKindCollections => 'שורת אוספים';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'שורת אוספים מ-$server';
  }

  @override
  String get homeRowKindGenres => 'שורת ז\'אנרים';

  @override
  String get homeRowKindPlaylists => 'שורת פלייליסטים';

  @override
  String get homeRowKindAudio => 'שורת שמע';

  @override
  String get stillWatchingPromptDescription =>
      'שאל אם להמשיך לצפות לאחר X פרקים רצופים.';

  @override
  String get audioRedetectTitle => 'זיהוי מחדש והחלת ההגדרות המומלצות';

  @override
  String get audioRedetectSubtitle =>
      'ביצוע זיהוי שמע מחדש ואיפוס להגדרות המומלצות.';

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
